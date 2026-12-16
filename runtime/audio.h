// SDL_mixer owns decoding, resampling, streaming and the output thread.
#pragma once
#ifndef SDL_MAIN_HANDLED
#define SDL_MAIN_HANDLED
#endif
#include <SDL.h>
#include <SDL_mixer.h>
static struct {
  char *key;
  Mix_Chunk *clip;
} sounds[256];
static int loaded_sounds;
static bool audio_open;
static Mix_Music *track;
static void *music_bytes;
static void stop_track(void) {
  if (track) {
    Mix_HaltMusic();
    Mix_FreeMusic(track);
    track = NULL;
  }
  free(music_bytes);
  music_bytes = NULL;
}
static void audio_shutdown(void) {
  if (!audio_open)
    return;
  stop_track();
  Mix_HaltChannel(-1);
  for (int i = 0; i < loaded_sounds; i++) {
    Mix_FreeChunk(sounds[i].clip);
    free(sounds[i].key);
  }
  Mix_CloseAudio();
  Mix_Quit();
  SDL_QuitSubSystem(SDL_INIT_AUDIO);
  audio_open = false;
}
static SDL_RWops *sound_input(const char *path, void **memory) {
  if (strncmp(path, "data:audio/", 11))
    return SDL_RWFromFile(path, "rb");
  const char *s = strstr(path, ";base64,");
  if (!s)
    return NULL;
  s += 8;
  unsigned char *bytes = malloc(strlen(s) + 1);
  *memory = bytes;
  const char *chars =
      "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  unsigned acc = 0, bits = 0, count = 0;
  for (; *s && *s != '='; s++) {
    const char *digit = strchr(chars, *s);
    if (!digit)
      return NULL;
    acc = (acc << 6) | (unsigned)(digit - chars);
    bits += 6;
    if (bits >= 8) {
      bits -= 8;
      bytes[count++] = acc >> bits;
    }
  }
  return SDL_RWFromConstMem(bytes, count);
}
static int gain(double volume) {
  return (int)(MIX_MAX_VOLUME * fmax(0, fmin(1, volume)));
}
static V audio_op(int op, V a, V b, V c) {
  if (!audio_open) {
    SDL_SetMainReady();
    if (SDL_InitSubSystem(SDL_INIT_AUDIO))
      return error(SDL_GetError());
    Mix_Init(MIX_INIT_OGG | MIX_INIT_MP3);
    if (Mix_OpenAudio(44100, MIX_DEFAULT_FORMAT, 2, 1024))
      return error(Mix_GetError());
    audio_open = true;
    atexit(audio_shutdown);
    Mix_AllocateChannels(48);
  }
  if (op == BR_load_sound) {
    const char *path = str(a);
    for (int i = 0; i < loaded_sounds; i++)
      if (!strcmp(path, sounds[i].key))
        return num(i);
    if (loaded_sounds == 256)
      return error("sound cache full");
    void *memory = NULL;
    SDL_RWops *io = sound_input(path, &memory);
    Mix_Chunk *clip = io ? Mix_LoadWAV_RW(io, 1) : NULL;
    free(memory);
    if (!clip)
      return error(Mix_GetError());
    sounds[loaded_sounds].key = strdup(path);
    sounds[loaded_sounds].clip = clip;
    return num(loaded_sounds++);
  }
  if (op == BR_play_sound) {
    int i = (int)X(a);
    if (!a || i < 0 || i >= loaded_sounds)
      return error("invalid Sound");
    for (int channel = 0; channel < 48; channel++)
      if (!Mix_Playing(channel)) {
        Mix_Volume(channel, gain(X(b)));
        if (Mix_PlayChannel(channel, sounds[i].clip, 0) < 0)
          return error(Mix_GetError());
        break;
      }
  }
  if (op == BR_stop_music || op == BR_play_music)
    stop_track();
  if (op == BR_music_volume)
    Mix_VolumeMusic(gain(X(a)));
  if (op == BR_play_music) {
    SDL_RWops *io = sound_input(str(a), &music_bytes);
    track = io ? Mix_LoadMUS_RW(io, 1) : NULL;
    Mix_VolumeMusic(gain(X(c)));
    if (!track || Mix_PlayMusic(track, truth(b) ? -1 : 0))
      return error(Mix_GetError());
  }
  return NULL;
}
