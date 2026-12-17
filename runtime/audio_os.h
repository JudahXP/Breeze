// Portable PCM16 mixer. Clip data is immutable after decoding.
#pragma once
#include <stdatomic.h>
typedef struct {
  char *path;
  unsigned char *data;
  size_t frames;
  unsigned channels, rate;
} Wave;
typedef struct {
  Wave *wave;
  double pos, gain;
  bool loop;
} Voice;
static Voice voices[33];
static Wave waves[256];
static int wave_count;
static atomic_flag mixing = ATOMIC_FLAG_INIT;
static void lock_audio(void) {
  while (atomic_flag_test_and_set(&mixing)) {
  }
}
static void unlock_audio(void) { atomic_flag_clear(&mixing); }
static uint32_t le32(const unsigned char *p) {
  return p[0] | p[1] << 8 | p[2] << 16 | (uint32_t)p[3] << 24;
}
static Wave *decode_wave(const char *path) {
  for (int i = 0; i < wave_count; i++)
    if (!strcmp(waves[i].path, path))
      return &waves[i];
  if (wave_count == 256)
    return NULL;
  unsigned char *bytes = NULL;
  size_t n = 0;
  if (!strncmp(path, "data:audio/", 11)) {
    const char *s = strstr(path, ";base64,");
    if (!s)
      return NULL;
    s += 8;
    bytes = malloc(strlen(s) + 1);
    const char *alphabet =
        "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    unsigned acc = 0, bits = 0;
    for (; *s && *s != '='; s++) {
      const char *digit = strchr(alphabet, *s);
      if (!digit)
        break;
      acc = (acc << 6) | (digit - alphabet);
      bits += 6;
      if (bits >= 8) {
        bits -= 8;
        bytes[n++] = acc >> bits;
      }
    }
  } else {
    FILE *file = fopen(path, "rb");
    if (!file)
      return NULL;
    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    rewind(file);
    if (size > 0 && size < 128 * 1024 * 1024) {
      bytes = malloc(size);
      n = fread(bytes, 1, size, file);
    }
    fclose(file);
  }
  if (n >= 44 && !memcmp(bytes, "RIFF", 4) && !memcmp(bytes + 8, "WAVE", 4)) {
    unsigned rate = 0, channels = 0;
    for (size_t off = 12; off + 8 <= n;) {
      unsigned char *p = bytes + off;
      size_t len = le32(p + 4);
      if (len > n - off - 8)
        break;
      if (!memcmp(p, "fmt ", 4) && len >= 16 && p[8] == 1 && !p[9] &&
          p[22] == 16 && !p[23]) {
        channels = p[10];
        rate = le32(p + 12);
      }
      if (!memcmp(p, "data", 4) && rate && rate <= 384000 &&
          (channels == 1 || channels == 2) && len >= channels * 2) {
        memmove(bytes, p + 8, len);
        waves[wave_count] =
            (Wave){strdup(path), bytes, len / (channels * 2), channels, rate};
        return &waves[wave_count++];
      }
      off += 8 + len + (len & 1);
    }
  }
  free(bytes);
  return NULL;
}
#define FRAMES 512
static void mix_pcm(int16_t *out) {
  lock_audio();
  for (int i = 0; i < FRAMES; i++) {
    double acc[2] = {0};
    for (int j = 0; j < 33; j++) {
      Voice *v = voices + j;
      Wave *w = v->wave;
      if (!w)
        continue;
      if (v->pos >= w->frames) {
        if (!v->loop) {
          v->wave = NULL;
          continue;
        }
        v->pos = fmod(v->pos, w->frames);
      }
      for (int c = 0; c < 2; c++) {
        unsigned char *p =
            w->data + 2 * ((size_t)v->pos * w->channels + c % w->channels);
        acc[c] += v->gain * (int16_t)(p[0] | p[1] << 8);
      }
      v->pos += w->rate / 44100.;
    }
    for (int c = 0; c < 2; c++)
      *out++ = (int16_t)fmax(-32768, fmin(32767, acc[c]));
  }
  unlock_audio();
}
#if defined(__APPLE__)
#include <AudioToolbox/AudioToolbox.h>
static void fill_queue(void *ctx, AudioQueueRef q, AudioQueueBufferRef buffer) {
  mix_pcm(buffer->mAudioData);
  buffer->mAudioDataByteSize = 4 * FRAMES;
  AudioQueueEnqueueBuffer(q, buffer, 0, NULL);
}
static bool start_output(void) {
  AudioStreamBasicDescription fmt = {44100,
                                     kAudioFormatLinearPCM,
                                     kLinearPCMFormatFlagIsSignedInteger |
                                         kAudioFormatFlagIsPacked,
                                     4,
                                     1,
                                     4,
                                     2,
                                     16,
                                     0};
  AudioQueueRef q;
  if (AudioQueueNewOutput(&fmt, fill_queue, NULL, NULL, NULL, 0, &q))
    return false;
  for (int i = 0; i < 3; i++) {
    AudioQueueBufferRef b;
    if (AudioQueueAllocateBuffer(q, 4 * FRAMES, &b))
      return false;
    fill_queue(NULL, q, b);
  }
  return AudioQueueStart(q, NULL) == 0;
}
#elif defined(_WIN32)
#include <mmsystem.h>
static HWAVEOUT player;
static DWORD WINAPI play_pcm(void *arg) {
  WAVEHDR headers[3] = {0};
  int16_t blocks[3][FRAMES * 2];
  for (int i = 0; i < 3; i++) {
    headers[i].lpData = (LPSTR)blocks[i];
    headers[i].dwBufferLength = 4 * FRAMES;
    if (waveOutPrepareHeader(player, &headers[i], sizeof(WAVEHDR)))
      return 1;
  }
  for (int n = 0;; n = (n + 1) % 3) {
    while (headers[n].dwFlags & WHDR_INQUEUE)
      Sleep(1);
    mix_pcm(blocks[n]);
    if (waveOutWrite(player, &headers[n], sizeof(WAVEHDR)))
      return 1;
  }
}
static bool start_output(void) {
  WAVEFORMATEX fmt = {WAVE_FORMAT_PCM, 2, 44100, 176400, 4, 16, 0};
  if (waveOutOpen(&player, WAVE_MAPPER, &fmt, 0, 0, CALLBACK_NULL))
    return false;
  HANDLE h = CreateThread(NULL, 0, play_pcm, NULL, 0, NULL);
  if (h)
    CloseHandle(h);
  return h != NULL;
}
#else
#include <dlfcn.h>
#include <pthread.h>
static long (*pcm_write)(void *, const void *, unsigned long);
static int (*pcm_recover)(void *, int, int);
static void *play_pcm(void *device) {
  int16_t block[FRAMES * 2];
  for (;;) {
    mix_pcm(block);
    int pos = 0;
    while (pos < FRAMES) {
      long n = pcm_write(device, block + 2 * pos, FRAMES - pos);
      if (n < 0) {
        if (pcm_recover(device, n, 1) < 0)
          return NULL;
      } else
        pos += n;
    }
  }
}
static bool start_output(void) {
  void *lib = dlopen("libasound.so.2", RTLD_NOW), *device = NULL;
  if (!lib)
    return false;
  int (*open_pcm)(void **, const char *, int, int) = dlsym(lib, "snd_pcm_open");
  int (*configure)(void *, int, int, unsigned, unsigned, int, unsigned) =
      dlsym(lib, "snd_pcm_set_params");
  pcm_write = dlsym(lib, "snd_pcm_writei");
  pcm_recover = dlsym(lib, "snd_pcm_recover");
  if (!open_pcm || !configure || !pcm_write || !pcm_recover ||
      open_pcm(&device, "default", 0, 0) < 0)
    return false;
  // ALSA S16_LE and RW_INTERLEAVED
  if (configure(device, 2, 3, 2, 44100, 1, 45000) < 0)
    return false;
  pthread_t thread;
  if (pthread_create(&thread, NULL, play_pcm, device))
    return false;
  pthread_detach(thread);
  return true;
}
#endif
static V audio_op(int op, V a, V b, V c) {
  static bool started;
  if (op == BR_stop_music || op == BR_music_volume) {
    lock_audio();
    if (op == BR_stop_music)
      voices[0].wave = NULL;
    else
      voices[0].gain = fmax(0, fmin(1, X(a)));
    unlock_audio();
    return NULL;
  }
  Wave *wave = decode_wave(str(a));
  if (!wave)
    return error(
        "system audio expects PCM16 WAV, install SDL2_mixer for OGG or MP3");
  if (op == BR_load_sound)
    return a;
  bool music = op == BR_play_music;
  lock_audio();
  int index = 0;
  if (!music)
    for (index = 1; index < 33 && voices[index].wave; index++) {
    }
  if (index < 33)
    voices[index] = (Voice){wave, 0, fmax(0, fmin(1, music ? X(c) : X(b))),
                            music && truth(b)};
  unlock_audio();
  if (!started && !getenv("BRZ_HEADLESS_FRAMES")) {
    started = start_output();
    if (!started)
      return error("system audio unavailable");
  }
  return NULL;
}
