// Walk a dotted JSON path without building a DOM. Used by the LSP transport.
#pragma once
static const char *skip_space(const char *p) {
  while (isspace((unsigned char)*p))
    p++;
  return p;
}
static const char *skip_json(const char *p) {
  p = skip_space(p);
  int depth = 0;
  bool quoted = false;
  while (*p) {
    char ch = *p;
    if (quoted) {
      if (ch == '\\' && p[1])
        p++;
      else if (ch == '"')
        quoted = false;
    } else if (ch == '"')
      quoted = true;
    else if (ch == '[' || ch == '{')
      depth++;
    else if (ch == ']' || ch == '}') {
      if (!depth)
        break;
      depth--;
    } else if (!depth && (ch == ',' || ch == ':' || isspace((unsigned char)ch)))
      break;
    p++;
  }
  return p;
}
static char *decode_json(const char *start, const char *end) {
  char *s = malloc(end - start + 1), *out = s;
  for (const char *p = start; p < end; p++) {
    if (*p != '\\' || p + 1 == end) {
      *out++ = *p;
      continue;
    }
    char c = *++p;
    if (c == 'u' && end - p >= 5) {
      char code[5] = {0};
      memcpy(code, p + 1, 4);
      p += 4;
      unsigned x = strtoul(code, NULL, 16);
      if (x >= 0xd800 && x <= 0xdbff && end - p >= 7 && p[1] == '\\' &&
          p[2] == 'u') {
        memcpy(code, p + 3, 4);
        unsigned lo = strtoul(code, NULL, 16);
        if (lo >= 0xdc00 && lo <= 0xdfff) {
          x = 0x10000 + (x - 0xd800) * 1024 + lo - 0xdc00;
          p += 6;
        }
      }
      if (x < 128) {
        *out++ = x;
        continue;
      }
      if (x >= 65536) {
        *out++ = 240 | (x >> 18);
        *out++ = 128 | ((x >> 12) & 63);
      } else if (x >= 2048)
        *out++ = 224 | (x >> 12);
      if (x >= 2048)
        *out++ = 128 | ((x >> 6) & 63);
      else
        *out++ = 192 | (x >> 6);
      *out++ = 128 | (x & 63);
    } else
      *out++ = c == 'n'   ? '\n'
               : c == 't' ? '\t'
               : c == 'r' ? '\r'
               : c == 'b' ? '\b'
               : c == 'f' ? '\f'
                          : c;
  }
  *out = 0;
  return s;
}
static char *br_json(const char *data, const char *key) {
  const char *p = skip_space(data), *part = key;
  while (*part) {
    const char *dot = strchr(part, '.');
    size_t n = dot ? (size_t)(dot - part) : strlen(part);
    bool array = *p == '[', found = false;
    if (!array && *p != '{')
      return strdup("");
    p = skip_space(p + 1);
    for (int i = 0; *p && *p != '}' && *p != ']'; i++) {
      if (array)
        found = i == atoi(part);
      else {
        const char *end = skip_json(p);
        found = (size_t)(end - p) == n + 2 && !memcmp(p + 1, part, n);
        p = skip_space(end);
        if (*p != ':')
          break;
        p = skip_space(p + 1);
      }
      if (found)
        break;
      p = skip_space(skip_json(p));
      if (*p != ',')
        break;
      p = skip_space(p + 1);
    }
    if (!found)
      return strdup("");
    part += n + (dot != NULL);
  }
  const char *end = skip_json(p);
  if (*p == '"' && end - p >= 2 && strcmp(key, "id"))
    return decode_json(p + 1, end - 1);
  return strndup(p, end - p);
}
static char *quote_json(const char *s) {
  char *out = malloc(6 * strlen(s) + 3), *p = out;
  *p++ = '"';
  for (; *s; s++) {
    unsigned char c = *s;
    if (c < 32) {
      sprintf(p, "\\u%04x", c);
      p += 6;
    } else {
      if (c == '"' || c == '\\')
        *p++ = '\\';
      *p++ = c;
    }
  }
  *p++ = '"';
  *p = 0;
  return out;
}
