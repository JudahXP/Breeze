// Breeze native value ABI. A process arena is swept at frame boundaries.
// Only slots registered by br_init survive the sweep, including object cycles.
#include <ctype.h>
#include <limits.h>
#include <mach-o/dyld.h>
#include <math.h>
#include <stdbool.h>
#include <stdint.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/wait.h>
typedef struct Cell *V;
enum Kind { NUM, BOOL, TEXT, LIST, MAP, TAG, VECTOR };
struct Cell {
  V next;
  int type, mark;
  double x;
  char *s;
  size_t n, cap;
  V *data;
};
static V arena, **roots;
// Batch small allocations into pages. Sweep unreachable cells onto a freelist.
enum { PAGE_SIZE = 2048 };
struct Page {
  struct Page *prev;
  size_t used;
  struct Cell cells[PAGE_SIZE];
};
static struct Page *pages;
static V reusable;
static struct Cell flags[2] = {{.type = BOOL}, {.type = BOOL, .x = 1}};
static struct Cell ascii[128];
static char chars[128][2];
static V character(unsigned char c) {
  chars[c][0] = (char)c;
  ascii[c].type = TEXT;
  ascii[c].s = chars[c];
  return &ascii[c];
}

static size_t nroots;
V br_error;
static V cli;
static bool streaming;
extern V event_packet(V);
extern char *br_json(const char *, const char *);
static V create(int kind) {
  V v = reusable;
  if (v) {
    reusable = v->next;
    memset(v, 0, sizeof *v);
  } else {
    if (!pages || pages->used == PAGE_SIZE) {
      struct Page *page = calloc(1, sizeof *page);
      if (!page)
        abort();
      page->prev = pages;
      pages = page;
    }
    v = &pages->cells[pages->used++];
  }
  v->type = kind;
  v->next = arena;
  arena = v;
  return v;
}
V root(V *slot) {
  roots = realloc(roots, (nroots + 1) * sizeof *roots);
  roots[nroots++] = slot;
  return NULL;
}
static void mark(V v) {
  if (!v || v->mark)
    return;
  v->mark = 1;
  for (size_t i = 0; i < v->n; i++)
    mark(v->data[i]);
}
static void collect(bool all) {
  if (!all) {
    mark(cli);
    mark(br_error);
    for (size_t i = 0; i < nroots; i++)
      mark(*roots[i]);
  }
  V *p = &arena;
  while (*p) {
    V v = *p;
    if (v->mark) {
      v->mark = 0;
      p = &v->next;
    } else {
      *p = v->next;
      free(v->data);
      free(v->s);
      v->next = reusable;
      reusable = v;
    }
  }
}
static V num(double x) {
  V v = create(NUM);
  v->x = x;
  return v;
}
static V boolean(bool x) { return &flags[x]; }
bool truth(V v) { return v && (v->type != BOOL || v->x != 0); }
static V owned(char *s) {
  V v = create(TEXT);
  v->s = s;
  return v;
}
static V text(const char *s) {
  if ((unsigned char)*s < 128 && (!*s || !s[1]))
    return character(*s);
  return owned(strdup(s));
}
static V literal_string(char *s) {
  // LLVM literals have static storage. Avoid duplicating them per loop
  // iteration.
  static struct Cell pool[8192];
  size_t pos = ((uintptr_t)s * 2654435761u) % 8192;
  V v = &pool[pos];
  if (v->s && v->s != s)
    return text(s);
  v->type = TEXT;
  v->s = s;
  return v;
}
V br_num(double x) { return num(x); }
double br_float(V v) { return v ? v->x : 0; }
V br_bool(bool b) { return boolean(b); }
static V error(const char *msg) {
  if (!br_error)
    br_error = text(msg);
  return NULL;
}
static const char *str(V v) {
  if (!v)
    return "none";
  if (v->type == BOOL)
    return v->x ? "true" : "false";
  if (v->type == NUM && !v->s)
    asprintf(&v->s, "%.15g", v->x);
  if (v->s)
    return v->s;
  return "[object]";
}
static V push(V v, V x) {
  if (v->n == v->cap) {
    v->cap = v->cap ? v->cap * 2 : 4;
    v->data = realloc(v->data, v->cap * sizeof(V));
  }
  v->data[v->n++] = x;
  return v;
}
static bool eq(V a, V b) {
  if (a == b)
    return true;
  if (!a || !b || a->type != b->type)
    return false;
  if (a->type == TEXT || a->type == TAG)
    return strcmp(a->s, b->s) == 0;
  return (a->type == NUM || a->type == BOOL) && a->x == b->x;
}
static long indexof(V v, V k) {
  if (v->type == MAP) {
    for (size_t i = 0; i < v->n; i += 2)
      if (eq(v->data[i], k))
        return i + 1;
    return -1;
  }
  if (!k || k->x < 0 || k->x >= v->n || k->x != floor(k->x))
    return -1;
  return (long)k->x;
}
static V join(V v, const char *sep) {
  size_t len = 1, sl = strlen(sep);
  for (size_t i = 0; i < v->n; i++)
    len += strlen(str(v->data[i])) + sl;
  char *s = malloc(len), *p = s;
  for (size_t i = 0; i < v->n; i++) {
    if (i) {
      memcpy(p, sep, sl);
      p += sl;
    }
    const char *x = str(v->data[i]);
    size_t n = strlen(x);
    memcpy(p, x, n);
    p += n;
  }
  *p = 0;
  return owned(s);
}
static V split(const char *s, const char *sep) {
  V out = create(LIST);
  size_t n = strlen(sep);
  if (!n) {
    while (*s) {
      const char *p = s++;
      while ((*s & 192) == 128)
        s++;
      push(out, s - p == 1 && (unsigned char)*p < 128
                    ? character(*p)
                    : owned(strndup(p, s - p)));
    }
    return out;
  }
  const char *p;
  while ((p = strstr(s, sep))) {
    push(out, owned(strndup(s, p - s)));
    s = p + n;
  }
  return push(out, text(s));
}
extern V br_init(void), event_start(void), event_update(V), event_draw(void),
    event_collide(V);
extern int br_game(void);
extern void window_run(void);
extern bool window_key(const char *);
extern void window_box(double, double, double, double, const char *);
extern void window_label(const char *, double, double, double, const char *);
struct Rect {
  double x, y, w, h;
};
struct Solid {
  struct Rect r;
  char *name;
  bool contact;
};
static struct Rect body;
static struct Solid *solids;
static size_t nsolids;
static double vx, vy, gravity = 9.81;
static bool grounded;
static void step(double dt) {
  int steps = (int)ceil(dt * 120);
  if (!steps || body.w == 0)
    return;
  dt /= steps;
  for (int j = 0; j < steps; j++) {
    double oldx = body.x, oldy = body.y;
    vy -= gravity * dt;
    body.x += vx * dt;
    body.y += vy * dt;
    grounded = false;
    for (size_t i = 0; i < nsolids; i++) {
      struct Solid *s = solids + i;
      struct Rect r = s->r;
      double w = (r.w + body.w) / 2, h = (r.h + body.h) / 2;
      bool hit = false;
      if (fabs(body.x - r.x) < w) {
        if (oldy >= r.y + h && body.y <= r.y + h) {
          body.y = r.y + h;
          grounded = true;
          vy = 0;
          hit = true;
        }
        if (oldy <= r.y - h && body.y >= r.y - h) {
          body.y = r.y - h;
          vy = 0;
          hit = true;
        }
      }
      if (fabs(body.y - r.y) < h) {
        if (oldx <= r.x - w && body.x >= r.x - w) {
          body.x = r.x - w;
          vx = 0;
          hit = true;
        }
        if (oldx >= r.x + w && body.x <= r.x + w) {
          body.x = r.x + w;
          vx = 0;
          hit = true;
        }
      }
      bool enter = hit && !s->contact;
      s->contact = hit;
      if (enter)
        event_collide(text(s->name));
    }
  }
}
static void report(void) {
  if (br_error) {
    fprintf(stderr, "%s\n", str(br_error));
    exit(1);
  }
}
void breeze_frame(double dt) {
  event_update(num(dt));
  report();
  step(dt);
  report();
  event_draw();
  report();
  collect(false);
}
enum Opcode {
#define OP(tag, spelling) tag,
#include "ops.def"
#undef OP
};
#define X(v) ((v) ? (v)->x : 0)
V rt(int op, V a, V b, V c, V d, V e) {
  if (op == BR_text)
    return literal_string((char *)a);
  if (op == BR_number)
    return num(strtod((char *)a, NULL));
  if (op == BR_bool)
    return boolean(!strcmp((char *)a, "true"));
  if (op == BR_equal)
    return boolean(eq(a, b));
  if (op == BR_unequal)
    return boolean(!eq(a, b));
  if (op == BR_not)
    return boolean(!truth(a));
  if (op == BR_list)
    return create(LIST);
  if (op == BR_map)
    return create(MAP);
  if (op == BR_variant) {
    V v = owned(strdup(str(a)));
    v->type = TAG;
    return v;
  }
  if (op == BR_tag_is)
    return boolean(!strcmp(str(a), str(b)));
  if (op == BR_args)
    return cli;
  if (op == BR_print) {
    puts(str(a));
    return NULL;
  }
  if (op == BR_warn) {
    fprintf(stderr, "%s\n", str(a));
    return NULL;
  }
  if (op == BR_exit)
    exit((int)X(a));
  if (op == BR_fail)
    return error(str(a));
  if (op == BR_str)
    return text(str(a));
  if (op == BR_exe_dir) {
    char path[PATH_MAX], buf[PATH_MAX];
    uint32_t n = sizeof path;
    if (_NSGetExecutablePath(path, &n) || !realpath(path, buf))
      return error("cannot locate executable");
    *strrchr(buf, '/') = 0;
    return text(buf);
  }
  if (op == BR_temp_dir) {
    char dir[]="/tmp/breeze.XXXXXX";
    return mkdtemp(dir) ? text(dir) : error("cannot create temporary directory");
  }
  if (op == BR_json_field)
    return owned(br_json(str(a), str(b)));
  if (op == BR_listen) {
    streaming = true;
    return NULL;
  }
  if (op == BR_read_packet) {
    char line[1024];
    size_t len = 0;
    while (fgets(line, sizeof line, stdin)) {
      if (*line == '\r' || *line == '\n')
        break;
      if (!strncasecmp(line, "Content-Length:", 15))
        len = strtoul(line + 15, NULL, 10);
    }
    if (len > 32000000 || !len)
      return text("");
    char *s = calloc(len + 1, 1);
    if (fread(s, 1, len, stdin) != len)
      s[0] = 0;
    return owned(s);
  }
  if (op == BR_send_packet) {
    printf("Content-Length: %zu\r\n\r\n%s", strlen(str(a)), str(a));
    fflush(stdout);
    return NULL;
  }
  if (op == BR_is_grounded)
    return boolean(grounded);
  if (op == BR_body_x)
    return num(body.x);
  if (op == BR_body_y)
    return num(body.y);
  if (!a)
    return error("unexpected none");
  if (op == BR_held)
    return boolean(window_key(str(a)));
  if (op == BR_box) {
    window_box(X(a), X(b), X(c), X(d), str(e));
    return NULL;
  }
  if (op == BR_clear) {
    window_box(0, 0, 960, 540, str(a));
    return NULL;
  }
  if (op == BR_label) {
    window_label(str(a), X(b), X(c), X(d), str(e));
    return NULL;
  }
  if (op == BR_body) {
    body = (struct Rect){X(a), X(b), X(c), X(d)};
    vx = vy = 0;
    return NULL;
  }
  if (op == BR_platform) {
    solids = realloc(solids, (nsolids + 1) * sizeof *solids);
    solids[nsolids++] =
        (struct Solid){{X(b), X(c), X(d), X(e)}, strdup(str(a)), false};
    return NULL;
  }
  if (op == BR_set_gravity) {
    gravity = X(a);
    return NULL;
  }
  if (op == BR_set_velocity) {
    vx = X(a);
    vy = X(b);
    return NULL;
  }
  if (op == BR_apply_force) {
    vx += X(a);
    vy += X(b);
    return NULL;
  }
  if (op == BR_push) {
    push(a, b);
    return NULL;
  }
  if (op == BR_pop)
    return a->n ? a->data[--a->n] : error("empty list");
  if ((op == BR_get) || (op == BR_field) || (op == BR_has) || (op == BR_put) ||
      (op == BR_erase)) {
    long i = indexof(a, b);
    if (op == BR_has)
      return boolean(i >= 0);
    if (op == BR_put) {
      if (i >= 0)
        a->data[i] = c;
      else if (a->type == MAP)
        push(push(a, b), c);
      else
        return error("list index out of bounds");
      return NULL;
    }
    if (op == BR_erase) {
      if (i >= 0) {
        memmove(a->data + i - 1, a->data + i + 1, (a->n - i - 1) * sizeof(V));
        a->n -= 2;
      }
      return NULL;
    }
    if (i < 0)
      return (op == BR_get) ? error("missing index") : NULL;
    return a->data[i];
  }
  if (op == BR_remove) {
    for (size_t i = 0; i < a->n; i++)
      if (eq(a->data[i], b)) {
        a->n--;
        memmove(a->data + i, a->data + i + 1, (a->n - i) * sizeof(V));
        break;
      }
    return NULL;
  }
  if ((op == BR_keys) || (op == BR_snapshot)) {
    V list = create(LIST);
    for (size_t i = 0; i < a->n; i += (op == BR_keys) ? 2 : 1)
      push(list, a->data[i]);
    return list;
  }
  if (op == BR_join_text)
    return join(a, str(b));
  if ((op == BR_vec2) || (op == BR_vec3)) {
    V v = push(push(create(VECTOR), a), b);
    if (c)
      push(v, c);
    return v;
  }
  if (a->type == VECTOR) {
    if ((op == BR_x) || (op == BR_y) || (op == BR_z))
      return a->data[op - BR_x];
    double total = 0;
    for (size_t i = 0; i < a->n; i++) {
      double delta = a->data[i]->x - ((op == BR_distance) ? b->data[i]->x : 0);
      total += delta * delta;
    }
    if ((op == BR_length) || (op == BR_distance))
      return num(sqrt(total));
    V out = create(VECTOR);
    for (size_t i = 0; i < a->n; i++) {
      double x = a->data[i]->x,
             y = b && b->type == VECTOR ? b->data[i]->x : X(b);
      push(out, num((op == BR_normalized) ? (total ? x / sqrt(total) : 0)
                    : (op == BR_add)      ? x + y
                    : (op == BR_subtract) ? x - y
                    : (op == BR_multiply) ? x * y
                                          : x / y));
    }
    return out;
  }
  if (op == BR_length)
    return num(a->type == TEXT  ? strlen(a->s)
               : a->type == MAP ? a->n / 2
                                : a->n);
  if ((op == BR_add) && a->type == TEXT) {
    const char *right = str(b);
    size_t n = strlen(a->s), m = strlen(right);
    char *out = malloc(n + m + 1);
    memcpy(out, a->s, n);
    memcpy(out + n, right, m + 1);
    return owned(out);
  }
  if (op == BR_add)
    return num(X(a) + X(b));
  if (op == BR_subtract)
    return num(X(a) - X(b));
  if (op == BR_multiply)
    return num(X(a) * X(b));
  if (op == BR_divide)
    return num(X(a) / X(b));
  if (op == BR_modulo)
    return num(fmod(X(a), X(b)));
  if (op == BR_neg)
    return num(-X(a));
  if (op == BR_less)
    return boolean(X(a) < X(b));
  if (op == BR_greater)
    return boolean(X(a) > X(b));
  if (op == BR_le)
    return boolean(X(a) <= X(b));
  if (op == BR_ge)
    return boolean(X(a) >= X(b));
  if (op == BR_abs)
    return num(fabs(X(a)));
  if (op == BR_floor)
    return num(floor(X(a)));
  if (op == BR_sin)
    return num(sin(X(a)));
  if (op == BR_random)
    return num(X(a) + (X(b) - X(a)) * arc4random() / 4294967296.);
  const char *s = str(a);
  size_t n = strlen(s);
  if (op == BR_byte_count)
    return num(n);
  if (op == BR_decimal)
    return num(strtod(s, NULL));
  if (op == BR_is_alpha)
    return boolean(n == 1 && isalpha((unsigned char)*s));
  if (op == BR_is_digit)
    return boolean(n == 1 && isdigit((unsigned char)*s));
  if (op == BR_char_at)
    return X(b) >= 0 && X(b) < n ? owned(strndup(s + (size_t)X(b), 1))
                                 : text("");
  if (op == BR_slice) {
    long i = X(b), j = X(c);
    if (i < 0 || j < i || (size_t)j > n)
      return error("invalid slice");
    return owned(strndup(s + i, j - i));
  }
  if (op == BR_trim) {
    while (n && isspace((unsigned char)*s)) {
      s++;
      n--;
    }
    while (n && isspace((unsigned char)s[n - 1]))
      n--;
    if (s == a->s && !s[n])
      return a;
    return owned(strndup(s, n));
  }
  if (op == BR_contains)
    return boolean(strstr(s, str(b)) != NULL);
  if (op == BR_starts_with)
    return boolean(strncmp(s, str(b), strlen(str(b))) == 0);
  if (op == BR_ends_with) {
    size_t m = strlen(str(b));
    return boolean(m <= n && !strcmp(s + n - m, str(b)));
  }
  if (op == BR_split)
    return split(s, str(b));
  if (op == BR_replace)
    return join(split(s, str(b)), str(c));
  if (op == BR_file_exists) {
    struct stat st;
    return boolean(!stat(s, &st) && S_ISREG(st.st_mode));
  }
  if (op == BR_absolute) {
    char path[PATH_MAX];
    return text(realpath(s, path) ? path : s);
  }
  if (op == BR_run_command) {
    int rc = system(s);
    return num(rc >= 0 && WIFEXITED(rc) ? WEXITSTATUS(rc) : 1);
  }
  if (op == BR_read_file) {
    FILE *f = fopen(s, "rb");
    if (!f)
      return error(s);
    if (fseek(f, 0, SEEK_END) || ftell(f) < 0) {
      fclose(f);
      return error(s);
    }
    size_t size = ftell(f);
    rewind(f);
    char *buf = malloc(size + 1);
    size_t used = fread(buf, 1, size, f);
    buf[used] = 0;
    fclose(f);
    return owned(buf);
  }
  if (op == BR_write_file) {
    FILE *f = fopen(s, "wb");
    if (!f)
      return error(s);
    int rc = fputs(str(b), f);
    if (fclose(f) || rc < 0)
      return error(s);
    return NULL;
  }
  return error("unsupported operation");
}
int main(int argc, char **argv) {
  cli = create(LIST);
  for (int i = 1; i < argc; i++)
    push(cli, text(argv[i]));
  br_init();
  report();
  event_start();
  report();
  while (streaming) {
    V packet = rt(BR_read_packet, NULL, NULL, NULL, NULL, NULL);
    if (!packet->s[0])
      break;
    event_packet(packet);
    report();
    collect(false);
  }
  if (br_game()) {
    const char *limit = getenv("BRZ_HEADLESS_FRAMES");
    if (limit) {
      for (int i = 0; i < atoi(limit); i++)
        breeze_frame(1. / 60);
    } else
      window_run();
  }
  collect(true);
  free(roots);
  while (pages) {
    struct Page *prev = pages->prev;
    free(pages);
    pages = prev;
  }
  for (size_t i = 0; i < nsolids; i++)
    free(solids[i].name);
  free(solids);
  return 0;
}
