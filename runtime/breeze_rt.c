#define _GNU_SOURCE 1
// Native ABI. Collect at compiler safe points, never inside an allocation.
#include <ctype.h>
#include <limits.h>
#include <math.h>
#include <stdbool.h>
#include <stdint.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#if defined(BR_NET) && defined(_WIN32)
#include <winsock2.h>
#include <ws2tcpip.h>
#endif
#include "platform.h"
#include "json.h"
typedef struct Cell *V;
enum Kind { NUM, BBOOL, TEXT, LIST, MAP, TAG, VECTOR, INTEGER };
struct Cell {
  V next;
  int type, mark;
  double x;
  union {
    int64_t integer;
    size_t *index; // MAP only. Slots contain insertion-order offsets plus one.
  };
  char *s;
  size_t n;
  union {
    struct {
      size_t cap;
      V *data;
    };
    char small[16];
    struct {
      V parent;
      size_t offset;
    } view;
  };
  bool borrowed, stack_value;
  unsigned char packed; // LIST numeric element kind + 1, or zero for references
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
static struct Cell flags[2] = {{.type = BBOOL}, {.type = BBOOL, .x = 1}};
static struct Cell ascii[128];
static char chars[128][2];
static V character(unsigned char c) {
  chars[c][0] = (char)c;
  ascii[c].type = TEXT;
  ascii[c].n = c != 0;
  ascii[c].s = chars[c];
  return &ascii[c];
}

static size_t nroots;
V br_error;
static V cli;
static bool streaming;
extern V event_packet(V);

static size_t active_cells, allocations, collections, gc_floor = 262144,
                                                      gc_due = 262144;
static size_t peak_cells, last_freed;
static V create(int kind) {
  allocations++;
  if (++active_cells > peak_cells)
    peak_cells = active_cells;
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
// The compiler allocates one record per live native invocation. Links are
// bidirectional because a waiting task may resume before another task exits.
typedef struct Frame {
  struct Frame *prev, *next;
  size_t count;
  V slots[];
} Frame;
static Frame *frames_gc;
void br_enter(Frame *f, size_t count) {
  f->prev = NULL;
  f->next = frames_gc;
  if (frames_gc)
    frames_gc->prev = f;
  frames_gc = f;
  f->count = count;
  memset(f->slots, 0, count * sizeof(V));
}
void br_leave(Frame *f) {
  if (f->prev)
    f->prev->next = f->next;
  else
    frames_gc = f->next;
  if (f->next)
    f->next->prev = f->prev;
}
static V *pending;
static size_t pending_n, pending_cap;
static void mark(V v) {
  if (!v || v->mark)
    return;
  v->mark = 1;
  if (pending_n == pending_cap) {
    pending_cap = pending_cap ? pending_cap * 2 : 256;
    pending = realloc(pending, pending_cap * sizeof(V));
    if (!pending)
      abort();
  }
  pending[pending_n++] = v;
}
#ifdef BR_TASKS
static void mark_jobs(void);
#endif
static void collect(bool all) {
  size_t before = active_cells;
  if (!all) {
    mark(cli);
    mark(br_error);
#ifdef BR_TASKS
    mark_jobs();
#endif
    for (size_t i = 0; i < nroots; i++)
      mark(*roots[i]);
    for (Frame *f = frames_gc; f; f = f->next)
      for (size_t i = 0; i < f->count; i++)
        mark(f->slots[i]);
    // Iterative traversal also handles deep or cyclic graphs. Stack records
    // are outside the arena, so reset their mark explicitly after tracing.
    for (size_t i = 0; i < pending_n; i++) {
      V v = pending[i];
      if (v->type == TEXT) {
        if (v->borrowed)
          mark(v->view.parent);
      } else if (!v->packed) {
        for (size_t j = 0; j < v->n; j++)
          mark(v->data[j]);
      }
    }
    while (pending_n) {
      V v = pending[--pending_n];
      if (v->stack_value)
        v->mark = 0;
    }
  }
  V *p = &arena;
  while (*p) {
    V v = *p;
    if (v->mark) {
      v->mark = 0;
      p = &v->next;
    } else {
      *p = v->next;
      active_cells--;
      if (v->type == MAP)
        free(v->index);
      if (v->type != TEXT)
        free(v->data);
      if (v->s && v->s != v->small && !v->borrowed)
        free(v->s);
      v->next = reusable;
      reusable = v;
    }
  }
  collections++;
  last_freed = before - active_cells;
  allocations = 0;
  gc_due = active_cells > gc_floor ? active_cells : gc_floor;
}
void br_poll(void) {
  if (allocations >= gc_due)
    collect(false);
}
static V num(double x) {
  V v = create(NUM);
  v->x = x;
  return v;
}
static V br_boolean(bool x) { return &flags[x]; }
bool truth(V v) { return v && (v->type != BBOOL || v->x != 0); }
static V owned(char *s) {
  V v = create(TEXT);
  v->s = s;
  v->n = strlen(s);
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
  if (v->s == s)
    return v;
  if (v->s && v->s != s)
    return text(s);
  v->type = TEXT;
  v->s = s;
  v->n = strlen(s);
  return v;
}
V br_num(double x) { return num(x); }
double br_float(V v) { return v ? v->x : 0; }
V br_bool(bool b) { return br_boolean(b); }
static const char *frames[64];
static unsigned frame_count;
void br_trace(const char *where) {
  if (frame_count < 64)
    frames[frame_count++] = where;
}
static V error(const char *msg) {
  if (!br_error)
    frame_count = 0;
  if (!br_error)
    br_error = text(msg);
  return NULL;
}
int64_t br_int(V v) {
  return !v ? 0 : v->type == INTEGER ? v->integer : (int64_t)v->x;
}
V br_integer(int64_t n) {
  V v = create(INTEGER);
  v->integer = n;
  v->x = (double)n;
  return v;
}
int64_t br_divisor(int64_t a, int64_t b) {
  if (!b || (a == INT64_MIN && b == -1)) {
    error("invalid integer division");
    return 1;
  }
  return b;
}
unsigned char br_byte(V v, int64_t i) {
  return v && i >= 0 && (size_t)i < v->n ? (unsigned char)v->s[i] : 0;
}
static const char *str(V v) {
  if (v && v->type == INTEGER && !v->s) {
    v->s = malloc(32);
    snprintf(v->s, 32, "%lld", (long long)v->integer);
  }
  if (!v)
    return "none";
  if (v->type == BBOOL)
    return v->x ? "true" : "false";
  if (v->type == TEXT && v->borrowed) {
    char *copy = strndup(v->s, v->n);
    v->s = copy;
    v->borrowed = false;
  }
  if (v->type == NUM && !v->s) {
    v->s = malloc(48);
    snprintf(v->s, 48, "%.15g", v->x);
  }
  if (v->s)
    return v->s;
  return "[object]";
}
const char *br_cstr(V v) { return str(v); }
V br_string(const char *s) { return text(s ? s : ""); }
// Views keep the backing cell alive. Only C APIs requiring a terminator
// materialize.
static V slice_text(V a, size_t from, size_t n) {
  if (!n)
    return character(0);
  if (n == 1 && (unsigned char)a->s[from] < 128)
    return character(a->s[from]);
  if (!from && n == a->n)
    return a;
  V v = create(TEXT);
  v->s = a->s + from;
  v->n = n;
  v->borrowed = true;
  v->view.parent = a->borrowed ? a->view.parent : a;
  v->view.offset = (a->borrowed ? a->view.offset : 0) + from;
  return v;
}
size_t br_size(V v) { return v->n; }
static V br_concat_bytes(V a, const char *suffix, size_t m) {
  size_t n = a->n;
  if (m >= SIZE_MAX - n)
    abort();
  V v = create(TEXT);
  v->n = n + m;
  v->s = v->n < sizeof(v->small) ? v->small : malloc(v->n + 1);
  memcpy(v->s, a->s, n);
  memcpy(v->s + n, suffix, m);
  v->s[v->n] = 0;
  return v;
}
V br_prefix(V prefix, V s, int64_t from, int64_t to) {
  if (from < 0 || to < from || (uint64_t)to > s->n)
    return error("invalid slice");
  return br_concat_bytes(prefix, s->s + from, to - from);
}
V br_slice(V s, int64_t from, int64_t to) {
  if (from < 0 || to < from || (uint64_t)to > s->n)
    return error("invalid slice");
  return slice_text(s, from, to - from);
}
V *br_items(V v) { return v->data; }
static void reserve(V v, size_t n) {
  if (n <= v->cap)
    return;
  if (n > SIZE_MAX / sizeof(V))
    abort();
  V *next = realloc(v->data, n * sizeof(V));
  if (!next)
    abort();
  v->data = next;
  v->cap = n;
}
// Numeric lists keep contiguous int64_t or double storage. Box only when
// crossing into generic operations. A list from older IR can still be boxed.
enum { PACK_INT = 1, PACK_REAL = 2 };
_Static_assert(sizeof(V) == sizeof(double) && sizeof(V) == sizeof(int64_t),
               "Breeze native requires a 64-bit host");
V br_packed(int kind) {
  V v = create(LIST);
  v->packed = kind;
  return v;
}
static V item_at(V v, size_t i) {
  if (v->packed == PACK_INT)
    return br_integer(((int64_t *)v->data)[i]);
  if (v->packed == PACK_REAL)
    return num(((double *)v->data)[i]);
  return v->data[i];
}
static void put_item(V v, size_t i, V x) {
  if (v->packed == PACK_INT)
    ((int64_t *)v->data)[i] = br_int(x);
  else if (v->packed == PACK_REAL)
    ((double *)v->data)[i] = br_float(x);
  else
    v->data[i] = x;
}
static bool valid_index(V v, double i) {
  if (i >= 0 && i < v->n && i == floor(i))
    return true;
  error("list index out of bounds");
  return false;
}
int64_t br_read_int(V v, double i) {
  if (!valid_index(v, i))
    return 0;
  return v->packed == PACK_INT ? ((int64_t *)v->data)[(size_t)i]
                               : br_int(item_at(v, i));
}
double br_read_real(V v, double i) {
  if (!valid_index(v, i))
    return 0;
  return v->packed == PACK_REAL ? ((double *)v->data)[(size_t)i]
                                : br_float(item_at(v, i));
}
V br_copy(V src);
static V push(V v, V x) {
  if (x && x->stack_value)
    x = br_copy(x);
  if (v->n == v->cap) {
    reserve(v, v->cap ? v->cap * 2 : 8);
  }
  put_item(v, v->n++, x);
  return v;
}
void br_push_int(V v, int64_t n) {
  if (v->packed != PACK_INT) {
    push(v, br_integer(n));
    return;
  }
  if (v->n == v->cap)
    reserve(v, v->cap ? 2 * v->cap : 8);
  ((int64_t *)v->data)[v->n++] = n;
}
void br_push_real(V v, double x) {
  if (v->packed != PACK_REAL) {
    push(v, num(x));
    return;
  }
  if (v->n == v->cap)
    reserve(v, v->cap ? 2 * v->cap : 8);
  ((double *)v->data)[v->n++] = x;
}
// Value records use caller-owned inline member storage. Copies crossing
// a return or collection boundary get independent storage in the arena.
V br_stack(void *storage, V src) {
  if (!src)
    return NULL;
  V obj = storage;
  *obj = (struct Cell){.type = MAP,
                       .stack_value = true,
                       .n = src->n,
                       .cap = src->n,
                       .data = (V *)(obj + 1)};
  if (src->n)
    memcpy(obj->data, src->data, src->n * sizeof(V));
  return obj;
}
V br_copy(V src) {
  if (!src)
    return NULL;
  V obj = create(MAP);
  size_t cap = 8;
  while (cap < src->n)
    cap *= 2;
  reserve(obj, cap);
  obj->n = src->n;
  if (src->n)
    memcpy(obj->data, src->data, src->n * sizeof(V));
  return obj;
}
typedef V (*Callback)(V, V);
V br_lambda(Callback fn, V env) {
  V closure = create(LIST);
  closure->integer = (intptr_t)fn;
  return push(closure, env);
}
V br_apply(V fn, V arg) {
  if (!fn || !fn->integer)
    return error("missing callback");
  return ((Callback)(intptr_t)fn->integer)(fn->data[0], arg);
}
V br_transform(V list, V fn, bool filter) {
  V result = br_packed(filter ? list->packed : 0);
  // A callback can allocate, yield or explicitly collect.
  _Alignas(Frame) unsigned char storage[sizeof(Frame) + 2 * sizeof(V)];
  Frame *scope = (Frame *)storage;
  br_enter(scope, 2);
  scope->slots[0] = result;
  size_t count = list->n;
  reserve(result, count);
  for (size_t i = 0; i < count && i < list->n; i++) {
    V item = scope->slots[1] = item_at(list, i);
    V value = br_apply(fn, item);
    if (br_error)
      break;
    if (!filter || truth(value))
      push(result, filter ? item : value);
  }
  br_leave(scope);
  return br_error ? NULL : result;
}
static bool eq(V a, V b) {
  if (a == b)
    return true;
  if (a && b && (a->type == INTEGER || b->type == INTEGER))
    return a->type == b->type
               ? a->integer == b->integer
               : ((a->type == NUM || b->type == NUM) && a->x == b->x);
  if (!a || !b || a->type != b->type)
    return false;
  if (a->type == TEXT)
    return a->n == b->n && !memcmp(a->s, b->s, a->n);
  if (a->type == TAG)
    return strcmp(a->s, b->s) == 0;
  return (a->type == NUM || a->type == BBOOL) && a->x == b->x;
}
// Preserve insertion order for keys(), snapshots and deterministic codegen.
// Small records use a scan. Larger maps keep a separate open-addressed index.
enum { HASH_MIN = 12 };
static uint64_t key_hash(V k) {
  if (!k)
    return 0;
  uint64_t h = 14695981039346656037ULL;
  if (k->type == TEXT || k->type == TAG) {
    size_t n = k->type == TEXT ? k->n : strlen(k->s);
    for (size_t i = 0; i < n; i++)
      h = (h ^ (unsigned char)k->s[i]) * 1099511628211ULL;
  } else {
    // eq accepts mixed integers/doubles and signed zero.
    double d = k->x == 0 ? 0 : k->x;
    memcpy(&h, &d, sizeof h);
  }
  h ^= h >> 33;
  h *= UINT64_C(0xff51afd7ed558ccd);
  return h ^ (h >> 33);
}
static size_t bucket(V map, V key) {
  size_t mask = map->cap - 1, at = key_hash(key) & mask;
  while (map->index[at] && !eq(map->data[map->index[at] - 1], key))
    at = (at + 1) & mask;
  return at;
}
static void reindex(V map) {
  free(map->index);
  map->index = NULL;
  if (map->n < 2 * HASH_MIN || map->stack_value)
    return;
  // Map capacity is twice the maximum key count and a power of two.
  map->index = calloc(map->cap, sizeof(size_t));
  if (!map->index)
    abort();
  for (size_t i = 0; i < map->n; i += 2)
    map->index[bucket(map, map->data[i])] = i + 1;
}
static long indexof(V v, V k) {
  if (v->type == MAP) {
    if (v->index) {
      size_t offset = v->index[bucket(v, k)];
      return offset ? (long)offset : -1;
    }
    for (size_t i = 0; i < v->n; i += 2)
      if (eq(v->data[i], k))
        return i + 1;
    return -1;
  }
  if (!k || k->x < 0 || k->x >= v->n || k->x != floor(k->x))
    return -1;
  return (long)k->x;
}
// The offset is a hint. Verify it before using it so inheritance and
// foreign records with a different member order keep name-based semantics.
V br_member(V v, size_t pos, V key) {
  if (pos + 1 < v->n && eq(v->data[pos], key))
    return v->data[pos + 1];
  long i = indexof(v, key);
  return i < 0 ? NULL : v->data[i];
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
    reserve(out, strlen(s));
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
#if !defined(BR_GL) && !defined(BR_COCOA)
static void window_run(void) {
  fprintf(stderr, "This build has no window backend.\n");
  exit(1);
}
static bool window_key(const char *key) {
  return getenv("BRZ_HEADLESS_FRAMES") && !strcmp(key, "space");
}
static void window_box(double x, double y, double w, double h, const char *s) {}
static void window_label(const char *s, double x, double y, double size,
                         const char *c) {}
#else
extern void window_run(void);
extern bool window_key(const char *);
extern void window_box(double, double, double, double, const char *);
extern void window_label(const char *, double, double, double, const char *);
#endif
struct BrRect {
  double x, y, w, h;
};
struct Solid {
  struct BrRect r;
  char *name;
  bool contact;
};
static struct BrRect body;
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
      struct BrRect r = s->r;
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
    for (unsigned i = 0; i < frame_count; i++)
      fprintf(stderr, "  at %s\n", frames[i]);
    exit(1);
  }
}
#ifdef BR_TASKS
#include "tasks.h"
#else
#define release_io() ((void)0)
#define acquire_io() ((void)0)
#endif
void breeze_frame(double dt) {
#ifdef BR_TASKS
  enter();
#endif
  event_update(num(dt));
  report();
  step(dt);
  report();
  event_draw();
  report();
#ifdef BR_TASKS
  if (!busy)
    collect(false);
  leave();
#else
  collect(false);
#endif
}
enum Opcode {
#define OP(tag, spelling) tag,
#include "ops.def"
#undef OP
};
#define X(v) ((v) ? (v)->x : 0)
#ifdef BR_GL
#include "graphics.h"
#endif
#ifdef BR_AUDIO
#include "audio.h"
#endif
#ifdef BR_NET
#include "net.h"
#endif
V rt(int op, V a, V b, V c, V d, V e, V f) {
  if (op == BR_gc_cells)
    return br_integer(active_cells);
  if (op == BR_gc_peak)
    return br_integer(peak_cells);
  if (op == BR_gc_bytes)
    return br_integer(active_cells * sizeof(struct Cell));
  if (op == BR_gc_cycles)
    return br_integer(collections);
  if (op == BR_gc_reclaim) {
    collect(false);
    return br_integer(last_freed);
  }
  if (op == BR_gc_limit) {
    if (br_int(a) <= 0)
      return error("GC threshold must be positive");
    gc_floor = gc_due = br_int(a);
    return NULL;
  }
  // Literal tags and empty enum variants share the interned text pool.
  if (op == BR_text)
    return literal_string((char *)a);
  if (op == BR_tag_is)
    return br_boolean(a == b || !strcmp(str(a), str(b)));
#ifdef BR_AUDIO
  if (op >= BR_load_sound && op <= BR_music_volume)
    return audio_op(op, a, b, c);
#endif
#ifdef BR_NET
  if (op >= BR_net_request && op <= BR_ws_recv)
    return net_op(op, a, b, c, d);
#endif
  if (op == BR_json_quote)
    return owned(quote_json(str(a)));
  if (op == BR_json_unquote) {
    const char *raw = str(a);
    for (const char *p = raw; *p; p++) {
      if ((unsigned char)*p < 32)
        return error("raw JSON control character");
      if (*p == '\\' && p[1]) {
        if (!strncmp(p + 1, "u0000", 5))
          return error("embedded NUL in JSON");
        p++;
      }
    }
    return owned(decode_json(raw, raw + strlen(raw)));
  }
  if (op == BR_load_data || op == BR_save_data) {
    if (op == BR_load_data) {
      struct stat st;
      if (stat(str(a), &st))
        return text("");
    }
    op = op == BR_load_data ? BR_read_file : BR_write_file;
  }
  if (op == BR_asset) {
    FILE *in = fopen(str(a), "rb");
    if (!in)
      return error(str(a));
    const char *alphabet =
        "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    fseek(in, 0, SEEK_END);
    long len = ftell(in);
    rewind(in);
    if (len < 0 || len > 64 * 1024 * 1024) {
      fclose(in);
      return error("invalid texture size");
    }
    char *out = malloc(24 + 4 * ((len + 2) / 3));
    strcpy(out, "data:image/png;base64,");
    char *p = out + strlen(out);
    for (long i = 0; i < len; i += 3) {
      unsigned x = (unsigned)fgetc(in) << 16;
      if (i + 1 < len)
        x |= (unsigned)fgetc(in) << 8;
      if (i + 2 < len)
        x |= (unsigned)fgetc(in);
      for (int j = 0; j < 4; j++)
        *p++ = (i + j > len) ? '=' : alphabet[(x >> (18 - 6 * j)) & 63];
    }
    *p = 0;
    fclose(in);
    return owned(out);
  }
  if (op == BR_texture)
    return a;
  if (op == BR_drawtext)
    op = BR_label;
  if (op >= BR_camera && op <= BR_drawtext) {
#ifdef BR_GL
    graphics(op, a, b, c, d, e, f);
#endif
    return NULL;
  }
  if (op == BR_number)
    return num(strtod((char *)a, NULL));
  if (op == BR_bool)
    return br_boolean(!strcmp((char *)a, "true"));
  if (op == BR_equal)
    return br_boolean(eq(a, b));
  if (op == BR_unequal)
    return br_boolean(!eq(a, b));
  if (op == BR_not)
    return br_boolean(!truth(a));
  if (op == BR_list)
    return create(LIST);
  if (op == BR_map)
    return create(MAP);
  if (op == BR_variant) {
    V v = owned(strdup(str(a)));
    v->type = TAG;
    v->n = 0;
    return v;
  }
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
  if (op == BR_host)
    return text(host_target());
  if (op == BR_time)
    return num(seconds());
  if (op == BR_exe_dir) {
    char buf[PATH_MAX];
    return program_dir(buf) ? text(buf) : error("cannot locate executable");
  }
  if (op == BR_temp_dir) {
    char buf[PATH_MAX];
    return scratch(buf) ? text(buf)
                        : error("cannot create temporary directory");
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
    return br_boolean(grounded);
  if (op == BR_body_x)
    return num(body.x);
  if (op == BR_body_y)
    return num(body.y);
  if (!a)
    return error("unexpected none");
  if (op == BR_held)
    return br_boolean(window_key(str(a)));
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
    body = (struct BrRect){X(a), X(b), X(c), X(d)};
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
    return a->n ? item_at(a, --a->n) : error("empty list");
  if ((op == BR_get) || (op == BR_field) || (op == BR_has) || (op == BR_put) ||
      (op == BR_erase)) {
    long i = indexof(a, b);
    if (op == BR_has)
      return br_boolean(i >= 0);
    if (op == BR_put) {
      if (i >= 0)
        put_item(a, i, c);
      else if (a->type == MAP) {
        if (a->stack_value)
          return error("unknown struct field");
        size_t old = a->cap;
        push(push(a, b), c);
        if (a->index && a->cap == old)
          a->index[bucket(a, b)] = a->n - 1;
        else if (a->n >= 2 * HASH_MIN)
          reindex(a);
      } else
        return error("list index out of bounds");
      return NULL;
    }
    if (op == BR_erase) {
      if (i >= 0) {
        memmove(a->data + i - 1, a->data + i + 1, (a->n - i - 1) * sizeof(V));
        a->n -= 2;
        if (a->index)
          reindex(a);
      }
      return NULL;
    }
    if (i < 0)
      return (op == BR_get) ? error(a->type == LIST ? "list index out of bounds"
                                                    : "missing index")
                            : NULL;
    return item_at(a, i);
  }
  if (op == BR_remove) {
    for (size_t i = 0; i < a->n; i++) {
      bool matches;
      if (a->packed == PACK_INT) {
        int64_t n = ((int64_t *)a->data)[i];
        matches = b->type == INTEGER ? n == b->integer : (double)n == b->x;
      } else if (a->packed == PACK_REAL) {
        matches = ((double *)a->data)[i] == b->x;
      } else {
        matches = eq(a->data[i], b);
      }
      if (matches) {
        a->n--;
        memmove(a->data + i, a->data + i + 1, (a->n - i) * sizeof(V));
        break;
      }
    }
    return NULL;
  }
  if ((op == BR_keys) || (op == BR_snapshot)) {
    V list = create(LIST);
    reserve(list, a->n);
    if (op == BR_snapshot) {
      list->packed = a->packed;
      list->n = a->n;
      if (a->n)
        memcpy(list->data, a->data, sizeof(V) * a->n);
      return list;
    }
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
    return num(a->type == TEXT ? a->n : a->type == MAP ? a->n / 2 : a->n);
  if ((op == BR_add) && a->type == TEXT) {
    size_t n = a->n, m = b->n;
    if (!m)
      return a;
    if (!n)
      return b;
    return br_concat_bytes(a, b->s, m);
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
    return br_boolean(X(a) < X(b));
  if (op == BR_greater)
    return br_boolean(X(a) > X(b));
  if (op == BR_le)
    return br_boolean(X(a) <= X(b));
  if (op == BR_ge)
    return br_boolean(X(a) >= X(b));
  if (op == BR_abs)
    return num(fabs(X(a)));
  if (op == BR_floor)
    return num(floor(X(a)));
  if (op == BR_sin)
    return num(sin(X(a)));
  if (op == BR_random)
    return num(X(a) +
               (X(b) - X(a)) * ((double)rand() / ((double)RAND_MAX + 1)));
  const char *s = a->type == TEXT ? a->s : str(a);
  size_t n = a->type == TEXT ? a->n : strlen(s);
  if (op == BR_byte_count)
    return num(n);
  if (op == BR_decimal)
    return num(strtod(str(a), NULL));
  if (op == BR_is_alpha)
    return br_boolean(n == 1 && isalpha((unsigned char)*s));
  if (op == BR_is_digit)
    return br_boolean(n == 1 && isdigit((unsigned char)*s));
  if (op == BR_char_at)
    return X(b) >= 0 && X(b) < n ? slice_text(a, (size_t)X(b), 1) : text("");
  if (op == BR_slice) {
    long i = X(b), j = X(c);
    if (i < 0 || j < i || (size_t)j > n)
      return error("invalid slice");
    return slice_text(a, i, j - i);
  }
  if (op == BR_trim) {
    while (n && isspace((unsigned char)*s)) {
      s++;
      n--;
    }
    while (n && isspace((unsigned char)s[n - 1]))
      n--;
    return slice_text(a, s - a->s, n);
  }
  s = str(a);
  if (op == BR_contains)
    return br_boolean(strstr(s, str(b)) != NULL);
  if (op == BR_starts_with)
    return br_boolean(strncmp(s, str(b), strlen(str(b))) == 0);
  if (op == BR_ends_with) {
    size_t m = strlen(str(b));
    return br_boolean(m <= n && !strcmp(s + n - m, str(b)));
  }
  if (op == BR_split)
    return split(s, str(b));
  if (op == BR_replace)
    return join(split(s, str(b)), str(c));
  if (op == BR_file_exists) {
    struct stat st;
    return br_boolean(!stat(s, &st) && S_ISREG(st.st_mode));
  }
  if (op == BR_absolute) {
    char path[PATH_MAX];
    return text(absolute_path(s, path) ? path : s);
  }
  if (op == BR_run_command) {
    return num(exec_shell(s));
  }
  if (op == BR_read_file) {
    release_io();
    FILE *f = fopen(s, "rb");
    if (!f) {
      acquire_io();
      return error(s);
    }
    if (fseek(f, 0, SEEK_END) || ftell(f) < 0) {
      fclose(f);
      acquire_io();
      return error(s);
    }
    size_t size = ftell(f);
    rewind(f);
    char *buf = malloc(size + 1);
    size_t used = fread(buf, 1, size, f);
    buf[used] = 0;
    fclose(f);
    acquire_io();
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
#ifdef _WIN32
  _setmode(_fileno(stdin), _O_BINARY);
  _setmode(_fileno(stdout), _O_BINARY);
#endif
  srand((unsigned)(uint64_t)(seconds() * 1e6));
  const char *setting = getenv("BRZ_GC_THRESHOLD");
  if (setting && *setting && strspn(setting, "0123456789") == strlen(setting)) {
    size_t threshold = strtoull(setting, NULL, 10);
    if (threshold)
      gc_floor = gc_due = threshold;
  }
  cli = create(LIST);
  for (int i = 1; i < argc; i++)
    push(cli, text(argv[i]));
#ifdef BR_TASKS
  task_init();
#endif
  br_init();
  report();
  event_start();
  report();
  while (streaming) {
    V packet = rt(BR_read_packet, NULL, NULL, NULL, NULL, NULL, NULL);
    if (!packet->s[0])
      break;
    event_packet(packet);
    report();
    collect(false);
  }
#ifdef BR_TASKS
  if (!br_game())
    while (jobs)
      br_wait(1);
  leave();
#endif
  if (br_game()) {
    const char *limit = getenv("BRZ_HEADLESS_FRAMES");
    if (limit) {
      for (int i = 0; i < atoi(limit); i++)
        breeze_frame(1. / 60);
    } else
      window_run();
  }
#ifdef BR_TASKS
  enter();
  if (jobs)
    return 0;
#endif
  collect(true);
  free(pending);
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
