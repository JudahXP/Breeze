// Host services used by generated code. Windows uses the MSYS2 CLANG64
// toolchain.
#pragma once
#include <time.h>
#ifdef _WIN32
#include <windows.h>
#include <io.h>
#include <process.h>
#include <fcntl.h>
#include <direct.h>
#undef TEXT
static char *br_strndup(const char *p, size_t n) {
  char *s = malloc(n + 1);
  memcpy(s, p, n);
  s[n] = 0;
  return s;
}
#define strndup br_strndup
#define strncasecmp _strnicmp
#ifndef PATH_MAX
#define PATH_MAX 4096
#endif
static char *forward(char *path) {
  for (char *s = path; *s; s++)
    if (*s == '\\')
      *s = '/';
  return path;
}
static char *absolute_path(const char *path, char *buf) {
  return _fullpath(buf, path, PATH_MAX) ? forward(buf) : NULL;
}
static int exec_shell(const char *cmd) {
  // Avoid a second round of quoting through cmd.exe.
  char dir[MAX_PATH], path[MAX_PATH];
  if (!GetTempPathA(sizeof dir, dir) || !GetTempFileNameA(dir, "brz", 0, path))
    return 1;
  FILE *out = fopen(path, "wb");
  if (!out) {
    DeleteFileA(path);
    return 1;
  }
  fputs(cmd, out);
  fclose(out);
  char arg[2 * MAX_PATH];
  snprintf(arg, sizeof arg, "\"%s\"", forward(path));
  int rc = (int)_spawnlp(_P_WAIT, "sh.exe", "sh.exe", arg, NULL);
  DeleteFileA(path);
  return rc < 0 ? 1 : rc;
}
static const char *host_target(void) { return "windows-x64"; }
static double seconds(void) {
  LARGE_INTEGER ticks, freq;
  QueryPerformanceCounter(&ticks);
  QueryPerformanceFrequency(&freq);
  return (double)ticks.QuadPart / freq.QuadPart;
}
#else
#include <sys/wait.h>
#include <unistd.h>
#ifdef __APPLE__
#include <mach-o/dyld.h>
#endif
static char *absolute_path(const char *path, char *buf) {
  return realpath(path, buf);
}
static int exec_shell(const char *cmd) {
  int rc = system(cmd);
  return rc >= 0 && WIFEXITED(rc) ? WEXITSTATUS(rc) : 1;
}
static const char *host_target(void) {
#ifdef __APPLE__
#if defined(__aarch64__) || defined(__arm64__)
  return "macos-arm64";
#else
  return "macos-x64";
#endif
#elif defined(__linux__) && defined(__aarch64__)
  return "linux-arm64";
#elif defined(__linux__) && defined(__x86_64__)
  return "linux-x64";
#else
#error Unsupported Breeze host
#endif
}
static double seconds(void) {
  struct timespec now;
  clock_gettime(CLOCK_MONOTONIC, &now);
  return now.tv_sec + now.tv_nsec * 1e-9;
}
#endif
static char *program_dir(char *buf) {
#ifdef _WIN32
  DWORD n = GetModuleFileNameA(NULL, buf, PATH_MAX);
  if (!n || n >= PATH_MAX)
    return NULL;
  forward(buf);
#elif defined(__APPLE__)
  char path[PATH_MAX];
  uint32_t n = sizeof path;
  if (_NSGetExecutablePath(path, &n) || !realpath(path, buf))
    return NULL;
#else
  ssize_t n = readlink("/proc/self/exe", buf, PATH_MAX - 1);
  if (n <= 0)
    return NULL;
  buf[n] = 0;
#endif
  char *sep = strrchr(buf, '/');
  if (!sep)
    return NULL;
  *sep = 0;
  return buf;
}
static char *scratch(char *buf) {
#ifdef _WIN32
  char dir[MAX_PATH];
  if (!GetTempPathA(sizeof dir, dir) || !GetTempFileNameA(dir, "brz", 0, buf))
    return NULL;
  if (!DeleteFileA(buf) || !CreateDirectoryA(buf, NULL))
    return NULL;
  return forward(buf);
#else
  strcpy(buf, "/tmp/breeze.XXXXXX");
  return mkdtemp(buf);
#endif
}
