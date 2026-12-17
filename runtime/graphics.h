// SDL2 owns the platform window and a compatibility-profile GL context.
// Coordinates are right-handed with +Y up. Angles in the public API are
// degrees.
#pragma once
#define SDL_MAIN_HANDLED
#define GL_SILENCE_DEPRECATION
#include <SDL.h>
#include <SDL_image.h>
#include <SDL_ttf.h>
#include <SDL_opengl.h>

typedef struct {
  double x, y, z;
} BrPoint;
static BrPoint point(V v) {
  return (BrPoint){v->data[0]->x, v->data[1]->x, v->n > 2 ? v->data[2]->x : 0};
}
static BrPoint sub(BrPoint a, BrPoint b) {
  return (BrPoint){a.x - b.x, a.y - b.y, a.z - b.z};
}
static BrPoint cross(BrPoint a, BrPoint b) {
  return (BrPoint){a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z,
                 a.x * b.y - a.y * b.x};
}
static BrPoint unit(BrPoint v) {
  double n = sqrt(v.x * v.x + v.y * v.y + v.z * v.z);
  if (n < 1e-9)
    n = 1;
  return (BrPoint){v.x / n, v.y / n, v.z / n};
}
static bool drawing;
static const Uint8 *keyboard;
static BrPoint light = {-.45, .9, .5};
static const double pi = 3.141592653589793;
static void tint(const char *s) {
  unsigned long rgb = strtoul(*s == '#' ? s + 1 : s, NULL, 16);
  glColor3ub(rgb >> 16, rgb >> 8, rgb);
}
static void overlay(void) {
  glDisable(GL_DEPTH_TEST);
  glDisable(GL_LIGHTING);
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity();
  glOrtho(0, 960, 540, 0, -1, 1);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity();
}
static void view(BrPoint eye, BrPoint aim, double fov) {
  BrPoint z = unit(sub(eye, aim)),
        x = unit(
            cross(fabs(z.y) > .999 ? (BrPoint){0, 0, 1} : (BrPoint){0, 1, 0}, z)),
        y = cross(z, x);
  double m[16] = {x.x, y.x, z.x, 0, x.y, y.y, z.y, 0,
                  x.z, y.z, z.z, 0, 0,   0,   0,   1};
  double top = .1 * tan(fov * pi / 360), right = top * 960. / 540;
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity();
  glFrustum(-right, right, -top, top, .1, 500);
  glMatrixMode(GL_MODELVIEW);
  glLoadMatrixd(m);
  glTranslated(-eye.x, -eye.y, -eye.z);
  glEnable(GL_DEPTH_TEST);
  glEnable(GL_LIGHTING);
  glEnable(GL_LIGHT0);
  glEnable(GL_COLOR_MATERIAL);
  glEnable(GL_NORMALIZE);
  GLfloat ambient[] = {.34, .34, .38, 1}, diffuse[] = {.76, .76, .75, 1};
  glLightModelfv(GL_LIGHT_MODEL_AMBIENT, ambient);
  glLightfv(GL_LIGHT0, GL_DIFFUSE, diffuse);
}
static void triangle(BrPoint a, BrPoint b, BrPoint c) {
  BrPoint n = unit(cross(sub(b, a), sub(c, a)));
  glNormal3d(n.x, n.y, n.z);
  glVertex3d(a.x, a.y, a.z);
  glVertex3d(b.x, b.y, b.z);
  glVertex3d(c.x, c.y, c.z);
}
static void cube(void) {
  const BrPoint p[] = {{-1, -1, -1}, {1, -1, -1}, {1, 1, -1}, {-1, 1, -1},
                     {-1, -1, 1},  {1, -1, 1},  {1, 1, 1},  {-1, 1, 1}};
  const int q[][4] = {{4, 5, 6, 7}, {1, 0, 3, 2}, {0, 4, 7, 3},
                      {5, 1, 2, 6}, {3, 7, 6, 2}, {0, 1, 5, 4}};
  glScaled(.5, .5, .5);
  glBegin(GL_TRIANGLES);
  for (int i = 0; i < 6; i++) {
    const int *f = q[i];
    triangle(p[f[0]], p[f[1]], p[f[2]]);
    triangle(p[f[0]], p[f[2]], p[f[3]]);
  }
  glEnd();
}
static void sphere(void) {
  for (int j = 0; j < 16; j++) {
    glBegin(GL_TRIANGLE_STRIP);
    for (int i = 0; i <= 24; i++)
      for (int k = 0; k < 2; k++) {
        double a = 2 * pi * i / 24, b = pi * ((j + k) / 16. - .5);
        double x = cos(a) * cos(b), y = sin(b), z = sin(a) * cos(b);
        glNormal3d(x, y, z);
        glVertex3d(x, y, z);
      }
    glEnd();
  }
}
typedef struct {
  GLuint id;
  int w, h, size;
  char *key;
} Image;
static Image cache[128];
static int replacement;
static TTF_Font *font;
static const char *font_path;
static SDL_Surface *image_file(const char *path) {
  if (strncmp(path, "data:image/png;base64,", 22))
    return IMG_Load(path);
  const char *chars =
      "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  const char *p = path + 22;
  unsigned char *bytes = malloc(strlen(p) + 1);
  unsigned bits = 0, n = 0, len = 0;
  for (; *p && *p != '='; p++) {
    const char *pos = strchr(chars, *p);
    if (!pos)
      break;
    bits = (bits << 6) | (unsigned)(pos - chars);
    n += 6;
    if (n >= 8) {
      n -= 8;
      bytes[len++] = bits >> n;
    }
  }
  SDL_Surface *surf = IMG_Load_RW(SDL_RWFromConstMem(bytes, len), 1);
  free(bytes);
  return surf;
}
static Image *texture(const char *key, int size) {
  for (int i = 0; i < 128; i++)
    if (cache[i].key && size == cache[i].size && !strcmp(cache[i].key, key))
      return &cache[i];
  SDL_Surface *surface = NULL;
  if (size) {
    if (!font)
      font = TTF_OpenFont(font_path, 32);
    if (!font) {
      error("No suitable font. Set BRZ_FONT to a readable TTF file.");
      return NULL;
    }
    TTF_SetFontSize(font, size);
    surface =
        TTF_RenderUTF8_Blended(font, key, (SDL_Color){255, 255, 255, 255});
  } else
    surface = image_file(key);
  if (!surface) {
    error(SDL_GetError());
    return NULL;
  }
  SDL_Surface *pixels =
      SDL_ConvertSurfaceFormat(surface, SDL_PIXELFORMAT_RGBA32, 0);
  SDL_FreeSurface(surface);
  if (!pixels) {
    error(SDL_GetError());
    return NULL;
  }
  Image *img = &cache[(replacement++) % 128];
  if (img->id)
    glDeleteTextures(1, &img->id);
  free(img->key);
  img->key = strdup(key);
  img->size = size;
  img->w = pixels->w;
  img->h = pixels->h;
  glGenTextures(1, &img->id);
  glBindTexture(GL_TEXTURE_2D, img->id);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER,
                  size ? GL_LINEAR : GL_NEAREST);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER,
                  size ? GL_LINEAR : GL_NEAREST);
  glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, img->w, img->h, 0, GL_RGBA,
               GL_UNSIGNED_BYTE, pixels->pixels);
  SDL_FreeSurface(pixels);
  return img;
}
static void sprite(Image *img, double x, double y, double w, double h,
                   double angle, const char *color) {
  if (!img)
    return;
  overlay();
  tint(color);
  glEnable(GL_TEXTURE_2D);
  glBindTexture(GL_TEXTURE_2D, img->id);
  glTranslated(x + w / 2, y + h / 2, 0);
  glRotated(angle, 0, 0, 1);
  glScaled(w / 2, h / 2, 1);
  glBegin(GL_QUADS);
  glTexCoord2d(0, 0);
  glVertex2d(-1, -1);
  glTexCoord2d(1, 0);
  glVertex2d(1, -1);
  glTexCoord2d(1, 1);
  glVertex2d(1, 1);
  glTexCoord2d(0, 1);
  glVertex2d(-1, 1);
  glEnd();
  glDisable(GL_TEXTURE_2D);
}
void window_label(const char *s, double x, double y, double size,
                  const char *color) {
  if (!drawing || !*s)
    return;
  Image *img = texture(s, (int)fmax(1, size));
  if (img)
    sprite(img, x, y, img->w, img->h, 0, color);
}
void window_box(double x, double y, double w, double h, const char *s) {
  if (!drawing)
    return;
  overlay();
  tint(s);
  glRectd(x, y, x + w, y + h);
}
static void graphics(int op, V a, V b, V c, V d, V e, V f) {
  if (!drawing)
    return;
  if (op == BR_sprite) {
    sprite(texture(str(a), 0), X(b), X(c), X(d), X(e), X(f), "ffffff");
    return;
  }
  if (op == BR_camera) {
    view(point(a), point(b), X(c));
    return;
  }
  if (op == BR_light) {
    light = unit(point(a));
    return;
  }
  GLfloat direction[] = {light.x, light.y, light.z, 0};
  glLightfv(GL_LIGHT0, GL_POSITION, direction);
  BrPoint p = point(op == BR_mesh ? b : a);
  glPushMatrix();
  glTranslated(p.x, p.y, p.z);
  if (op == BR_cube || op == BR_mesh) {
    BrPoint size = point(op == BR_mesh ? c : b), r = point(op == BR_mesh ? d : c);
    glRotated(r.z, 0, 0, 1);
    glRotated(r.y, 0, 1, 0);
    glRotated(r.x, 1, 0, 0);
    glScaled(size.x, size.y, size.z);
    tint(str(op == BR_mesh ? e : d));
    if (op == BR_cube)
      cube();
    else {
      glBegin(GL_TRIANGLES);
      for (size_t i = 0; i + 2 < a->n; i += 3)
        triangle(point(a->data[i]), point(a->data[i + 1]),
                 point(a->data[i + 2]));
      glEnd();
    }
  } else if (op == BR_sphere) {
    tint(str(c));
    glScaled(X(b), X(b), X(b));
    sphere();
  } else if (op == BR_plane) {
    BrPoint size = point(b);
    tint(str(c));
    glScaled(size.x / 2, 1, size.y / 2);
    glBegin(GL_QUADS);
    glNormal3d(0, 1, 0);
    glVertex3d(-1, 0, -1);
    glVertex3d(-1, 0, 1);
    glVertex3d(1, 0, 1);
    glVertex3d(1, 0, -1);
    glEnd();
  }
  glPopMatrix();
}
bool window_key(const char *s) {
  if (!keyboard)
    return getenv("BRZ_HEADLESS_FRAMES") && !strcmp(s, "space");
  SDL_Scancode k = SDL_GetScancodeFromName(s);
  return k != SDL_SCANCODE_UNKNOWN && keyboard[k];
}
void window_run(void) {
  SDL_SetMainReady();
  if (SDL_Init(SDL_INIT_VIDEO) || TTF_Init()) {
    fprintf(stderr, "%s\n", SDL_GetError());
    exit(1);
  }
  font_path = getenv("BRZ_FONT");
  if (!font_path) {
#ifdef __APPLE__
    font_path = "/System/Library/Fonts/Supplemental/Arial Bold.ttf";
#elif defined(_WIN32)
    font_path = "C:/Windows/Fonts/arialbd.ttf";
#else
    font_path = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf";
#endif
  }
  SDL_GL_SetAttribute(SDL_GL_CONTEXT_MAJOR_VERSION, 2);
  SDL_GL_SetAttribute(SDL_GL_CONTEXT_MINOR_VERSION, 1);
  SDL_GL_SetAttribute(SDL_GL_DEPTH_SIZE, 24);
  SDL_GL_SetAttribute(SDL_GL_DOUBLEBUFFER, 1);
  SDL_Window *w =
      SDL_CreateWindow("Breeze", SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,
                       960, 540, SDL_WINDOW_OPENGL);
  SDL_GLContext ctx = w ? SDL_GL_CreateContext(w) : NULL;
  if (!ctx) {
    fprintf(stderr, "Breeze OpenGL: %s\n", SDL_GetError());
    exit(1);
  }
  SDL_GL_SetSwapInterval(1);
  glViewport(0, 0, 960, 540);
  glEnable(GL_BLEND);
  glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
  keyboard = SDL_GetKeyboardState(NULL);
  unsigned frames = 0;
  bool run = true;
  double prev = seconds();
  drawing = true;
  const char *limit = getenv("BRZ_WINDOW_FRAMES");
  while (run) {
    SDL_Event ev;
    while (SDL_PollEvent(&ev))
      if (ev.type == SDL_QUIT)
        run = false;
    if (keyboard[SDL_SCANCODE_ESCAPE])
      run = false;
    double now = seconds();
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
    breeze_frame(fmin(.05, now - prev));
    prev = now;
    GLenum status = glGetError();
    if (status) {
      fprintf(stderr, "OpenGL error %u\n", status);
      exit(1);
    }
    if (limit && ++frames >= (unsigned)atoi(limit)) {
      const char *dump = getenv("BRZ_FRAME_PNG");
      if (dump) {
        SDL_Surface *pic = SDL_CreateRGBSurfaceWithFormat(
            0, 960, 540, 32, SDL_PIXELFORMAT_RGBA32);
        for (int row = 0; row < 540; row++)
          glReadPixels(0, 539 - row, 960, 1, GL_RGBA, GL_UNSIGNED_BYTE,
                       (char *)pic->pixels + row * pic->pitch);
        if (IMG_SavePNG(pic, dump))
          fprintf(stderr, "%s\n", SDL_GetError());
        SDL_FreeSurface(pic);
      }
      fprintf(stderr, "OpenGL rendered %u frames\n", frames);
      run = false;
    }
    SDL_GL_SwapWindow(w);
  }
  for (int i = 0; i < 128; i++)
    free(cache[i].key);
  if (font)
    TTF_CloseFont(font);
  SDL_GL_DeleteContext(ctx);
  SDL_DestroyWindow(w);
  TTF_Quit();
  IMG_Quit();
  SDL_QuitSubSystem(SDL_INIT_VIDEO);
}
