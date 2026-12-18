// One mutator owns the Breeze heap. Timed waits and blocking I/O release it.
// Workers retain their native stacks, including live Breeze references.
#pragma once
#ifdef _WIN32
static CRITICAL_SECTION actor;
#define enter() EnterCriticalSection(&actor)
#define leave() LeaveCriticalSection(&actor)
#define worker DWORD WINAPI
static void pause_ms(double ms) { Sleep((DWORD)ms); }
#else
#include <pthread.h>
#include <errno.h>
static pthread_mutex_t actor = PTHREAD_MUTEX_INITIALIZER;
#define enter() pthread_mutex_lock(&actor)
#define leave() pthread_mutex_unlock(&actor)
#define worker void *
static void pause_ms(double ms) {
  struct timespec delay = {(time_t)(ms / 1000),
                           (long)(fmod(ms, 1000) * 1000000)};
  while (nanosleep(&delay, &delay) && errno == EINTR) {
  }
}
#endif
typedef void (*Entry)(V);
typedef struct Job {
  Entry invoke;
  V args;
  double period;
  bool single;
  struct Job *next;
} Job;
static Job *jobs;
static unsigned busy;
static void mark_jobs(void) {
  for (Job *job = jobs; job; job = job->next) mark(job->args);
}
static bool timers = true;
static void task_init(void) {
#ifdef _WIN32
  InitializeCriticalSection(&actor);
#endif
  enter();
}
static void release_io(void) { leave(); }
static void acquire_io(void) { enter(); }
void br_wait(double ms) {
  if (!isfinite(ms) || ms < 0 || ms > 2147483647) {
    error("invalid wait duration");
    return;
  }
  leave();
  pause_ms(ms);
  enter();
}
void br_stop(void) { timers = false; }
static worker run_task(void *ptr) {
  Job *job = ptr;
  enter();
  for (;;) {
    if (job->period > 0) {
      double until = seconds() + job->period / 1000;
      while (timers && seconds() < until)
        br_wait(fmax(1, fmin(25, (until - seconds()) * 1000)));
      if (!timers)
        break;
      busy++;
    }
    job->invoke(job->args);
    report();
    busy--;
    if (job->period <= 0)
      break;
    if (!busy && !br_game())
      collect(false);
  }
  Job **cursor = &jobs;
  while (*cursor != job)
    cursor = &(*cursor)->next;
  *cursor = job->next;
  free(job);
  leave();
  return 0;
}
void br_submit(Entry invoke, V args, double period, bool single) {
  if (single)
    for (Job *j = jobs; j; j = j->next)
      if (j->invoke == invoke)
        return;
  if (!isfinite(period) || period < 0 || busy >= 256) {
    error("invalid interval or task limit reached");
    return;
  }
  Job *job = malloc(sizeof *job);
  *job = (Job){invoke, args, period, single, jobs};
  jobs = job;
  if (period <= 0)
    busy++;
#ifdef _WIN32
  HANDLE thread = CreateThread(NULL, 0, run_task, job, 0, NULL);
  if (thread) {
    CloseHandle(thread);
    return;
  }
#else
  pthread_t thread;
  if (!pthread_create(&thread, NULL, run_task, job)) {
    pthread_detach(thread);
    return;
  }
#endif
  if (period <= 0)
    busy--;
  jobs = job->next;
  free(job);
  error("could not start worker");
}
