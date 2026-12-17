// System transports for HTTP when libcurl isn't installed.
#pragma once
#ifdef __APPLE__
#include <CoreFoundation/CoreFoundation.h>
#include <CFNetwork/CFNetwork.h>
static CFStringRef utf8(const char *p) {
  return CFStringCreateWithCString(NULL, p, kCFStringEncodingUTF8);
}
static int system_request(const char *method, const char *url, const char *data,
                          const char *mime, Payload *out) {
  CFURLRef dest = CFURLCreateWithBytes(NULL, (const UInt8 *)url, strlen(url),
                                       kCFStringEncodingUTF8, NULL);
  if (!dest)
    return 0;
  CFStringRef verb = utf8(method);
  CFHTTPMessageRef request =
      CFHTTPMessageCreateRequest(NULL, verb, dest, kCFHTTPVersion1_1);
  CFRelease(verb);
  CFRelease(dest);
  if (!request)
    return 0;
  if (!strcmp(method, "POST")) {
    CFDataRef bytes = CFDataCreate(NULL, (const UInt8 *)data, strlen(data));
    CFStringRef type = utf8(mime);
    CFHTTPMessageSetHeaderFieldValue(request, CFSTR("Content-Type"), type);
    CFHTTPMessageSetBody(request, bytes);
    CFRelease(type);
    CFRelease(bytes);
  }
  CFReadStreamRef stream = CFReadStreamCreateForHTTPRequest(NULL, request);
  CFRelease(request);
  if (!stream)
    return 0;
  int status = 0;
  if (CFReadStreamOpen(stream)) {
    char buf[8192];
    CFIndex n;
    while ((n = CFReadStreamRead(stream, (UInt8 *)buf, sizeof buf)) > 0)
      if (!append_bytes(buf, 1, n, out))
        break;
    CFHTTPMessageRef response = (CFHTTPMessageRef)CFReadStreamCopyProperty(
        stream, kCFStreamPropertyHTTPResponseHeader);
    if (response) {
      if (!n)
        status = CFHTTPMessageGetResponseStatusCode(response);
      CFRelease(response);
    }
    CFReadStreamClose(stream);
  }
  CFRelease(stream);
  return status;
}
#elif defined(_WIN32)
#include <winhttp.h>
static int system_request(const char *method, const char *url, const char *data,
                          const char *mime, Payload *out) {
  WCHAR uri[8192], host[256], path[8192], header[512];
  if (!MultiByteToWideChar(CP_UTF8, 0, url, -1, uri, 8192))
    return 0;
  URL_COMPONENTS u = {0};
  u.dwStructSize = sizeof u;
  u.lpszHostName = host;
  u.dwHostNameLength = 256;
  u.lpszUrlPath = path;
  u.dwUrlPathLength = 8192;
  if (!WinHttpCrackUrl(uri, 0, 0, &u))
    return 0;
  HINTERNET session =
      WinHttpOpen(L"Breeze", WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, NULL, NULL, 0);
  if (!session)
    return 0;
  HINTERNET conn = WinHttpConnect(session, host, u.nPort, 0);
  bool post = !strcmp(method, "POST");
  HINTERNET req =
      conn ? WinHttpOpenRequest(
                 conn, post ? L"POST" : L"GET", path, NULL, NULL, NULL,
                 u.nScheme == INTERNET_SCHEME_HTTPS ? WINHTTP_FLAG_SECURE : 0)
           : NULL;
  DWORD status = 0, size = sizeof status, len = (DWORD)strlen(data);
  wcscpy(header, L"Content-Type: ");
  if (req && MultiByteToWideChar(CP_UTF8, 0, mime, -1, header + 14, 498) &&
      WinHttpSendRequest(req, post ? header : NULL, post ? (DWORD)-1 : 0,
                         (void *)data, len, len, 0) &&
      WinHttpReceiveResponse(req, NULL)) {
    WinHttpQueryHeaders(req,
                        WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER,
                        NULL, &status, &size, NULL);
    char buf[8192];
    DWORD n = 0;
    while (WinHttpReadData(req, buf, sizeof buf, &n) && n)
      if (!append_bytes(buf, 1, n, out)) {
        status = 0;
        break;
      }
  }
  if (req)
    WinHttpCloseHandle(req);
  if (conn)
    WinHttpCloseHandle(conn);
  WinHttpCloseHandle(session);
  return status;
}
#else
#include <netdb.h>
static int system_request(const char *method, const char *url, const char *data,
                          const char *mime, Payload *out) {
  // POSIX has no TLS API. Never downgrade https.
  if (strncmp(url, "http://", 7))
    return 0;
  const char *path = strchr(url + 7, '/');
  size_t n = path ? (size_t)(path - url - 7) : strlen(url + 7);
  if (!n || n >= 256)
    return 0;
  char host[256];
  memcpy(host, url + 7, n);
  host[n] = 0;
  char *port = strchr(host, ':');
  if (port)
    *port++ = 0;
  else
    port = "80";
  struct addrinfo hints = {.ai_socktype = SOCK_STREAM}, *addresses = NULL;
  if (getaddrinfo(host, port, &hints, &addresses))
    return 0;
  int fd = -1;
  for (struct addrinfo *r = addresses; r; r = r->ai_next) {
    fd = socket(r->ai_family, r->ai_socktype, r->ai_protocol);
    if (fd < 0)
      continue;
    struct timeval timeout = {15, 0};
    setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &timeout, sizeof timeout);
    setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &timeout, sizeof timeout);
    if (!connect(fd, r->ai_addr, r->ai_addrlen))
      break;
    close(fd);
    fd = -1;
  }
  freeaddrinfo(addresses);
  if (fd < 0)
    return 0;
  char *wire = NULL;
  int len = asprintf(
      &wire,
      "%s %s HTTP/1.0\r\nHost: %.*s\r\nConnection: close\r\nContent-Type: "
      "%s\r\nContent-Length: %zu\r\n\r\n%s",
      method, path ? path : "/", (int)n, url + 7, mime, strlen(data), data);
  int pos = 0;
  while (pos < len) {
    int count = send(fd, wire + pos, len - pos, 0);
    if (count <= 0)
      break;
    pos += count;
  }
  free(wire);
  char block[8192];
  int got;
  while ((got = recv(fd, block, sizeof block, 0)) > 0)
    if (!append_bytes(block, 1, got, out))
      break;
  close(fd);
  int status = 0;
  if (got != 0 || !out->bytes ||
      sscanf(out->bytes, "HTTP/%*s %d", &status) != 1)
    return 0;
  char *body_start = strstr(out->bytes, "\r\n\r\n");
  if (!body_start)
    return 0;
  *body_start = 0;
  if (strcasestr(out->bytes, "transfer-encoding: chunked"))
    return 0;
  memmove(out->bytes, body_start + 4, strlen(body_start + 4) + 1);
  return status;
}
#endif
static V http_request(const char *method, const char *url, const char *data,
                      const char *mime) {
  if ((strncmp(url, "http://", 7) && strncmp(url, "https://", 8)) ||
      strpbrk(url, "\r\n") || strpbrk(mime, "\r\n") ||
      (strcmp(method, "GET") && strcmp(method, "POST")))
    return error("invalid HTTP request");
  Payload payload = {0};
  release_io();
  int status = system_request(method, url, data, mime, &payload);
  acquire_io();
  V result = create(MAP);
  push(push(result, text("done")), br_boolean(true));
  push(push(result, text("status")), num(status));
  push(push(result, text("error")),
       text(status ? "" : "system HTTP request failed or unsupported"));
  push(push(result, text("body")),
       status && payload.bytes ? owned(payload.bytes) : text(""));
  if (!status)
    free(payload.bytes);
  return result;
}
