// The public handles are generation-tagged indices, never raw descriptors.
#pragma once
#ifdef BR_SYSTEM_NET
typedef void CURL;
#else
#include <curl/curl.h>
#endif
#ifdef _WIN32
typedef SOCKET BrSocket;
#define INVALID_FD INVALID_SOCKET
#define close_fd closesocket
static bool pending_io(void) {
  int n = WSAGetLastError();
  return n == WSAEWOULDBLOCK || n == WSAEINPROGRESS;
}
static bool nonblock(BrSocket fd) {
  u_long on = 1;
  return ioctlsocket(fd, FIONBIO, &on) == 0;
}
#else
#include <sys/socket.h>
#include <arpa/inet.h>
#include <fcntl.h>
#include <errno.h>
#include <signal.h>
typedef int BrSocket;
#define INVALID_FD (-1)
#define close_fd close
static bool pending_io(void) {
  return errno == EINPROGRESS || errno == EAGAIN || errno == EWOULDBLOCK;
}
static bool nonblock(BrSocket fd) {
  return fcntl(fd, F_SETFL, fcntl(fd, F_GETFL) | O_NONBLOCK) == 0;
}
#endif
typedef struct {
  char *bytes;
  size_t n;
} Payload;
static size_t append_bytes(char *data, size_t size, size_t count, void *user) {
  Payload *p = user;
  size_t n = size * count;
  if (n > 16 * 1024 * 1024 - p->n)
    return 0;
  char *buffer = realloc(p->bytes, p->n + n + 1);
  if (!buffer)
    return 0;
  p->bytes = buffer;
  memcpy(buffer + p->n, data, n);
  p->n += n;
  buffer[p->n] = 0;
  return n;
}
#ifdef BR_SYSTEM_NET
#include "http_os.h"
#else
static V http_request(const char *method, const char *url,
                      const char *body_text, const char *mime) {
  CURL *client = curl_easy_init();
  if (!client)
    return error("HTTP init failed");
  Payload payload = {0};
  struct curl_slist *headers = NULL;
  curl_easy_setopt(client, CURLOPT_URL, url);
  curl_easy_setopt(client, CURLOPT_PROTOCOLS_STR, "http,https");
  curl_easy_setopt(client, CURLOPT_TIMEOUT, 15L);
  curl_easy_setopt(client, CURLOPT_WRITEFUNCTION, append_bytes);
  curl_easy_setopt(client, CURLOPT_WRITEDATA, &payload);
  if (!strcmp(method, "POST")) {
    if (strpbrk(mime, "\r\n") || strlen(mime) > 240) {
      curl_easy_cleanup(client);
      return error("invalid content type");
    }
    char header[256];
    snprintf(header, sizeof header, "Content-Type: %s", mime);
    headers = curl_slist_append(NULL, header);
    curl_easy_setopt(client, CURLOPT_HTTPHEADER, headers);
    curl_easy_setopt(client, CURLOPT_POSTFIELDS, body_text);
  }
  release_io();
  CURLcode rc = curl_easy_perform(client);
  acquire_io();
  long status = 0;
  curl_easy_getinfo(client, CURLINFO_RESPONSE_CODE, &status);
  curl_slist_free_all(headers);
  curl_easy_cleanup(client);
  V response = create(MAP);
  push(push(response, text("status")), num(status));
  push(push(response, text("done")), br_boolean(true));
  push(push(response, text("error")), text(rc ? curl_easy_strerror(rc) : ""));
  push(push(response, text("body")),
       payload.bytes ? owned(payload.bytes) : text(""));
  return response;
}
#endif
enum SocketKind { FREE_SLOT, UDP_SOCKET, LISTENER, STREAM_SOCKET, WEB_SOCKET };
typedef struct {
  int type;
  unsigned id;
  BrSocket fd;
  CURL *ws;
  Payload partial;
  bool connecting;
} Endpoint;
static Endpoint endpoints[128];
static void close_endpoint(Endpoint *s) {
#ifndef BR_SYSTEM_NET
  if (s->ws)
    curl_easy_cleanup(s->ws);
  else
#endif
      if (s->type)
    close_fd(s->fd);
  free(s->partial.bytes);
  unsigned next = s->id + 128;
  *s = (Endpoint){.id = next};
}
static void net_shutdown(void) {
  for (int i = 1; i < 128; i++)
    if (endpoints[i].type)
      close_endpoint(&endpoints[i]);
#ifndef BR_SYSTEM_NET
  curl_global_cleanup();
#endif
#ifdef _WIN32
  WSACleanup();
#endif
}
static struct sockaddr_in address(const char *host, double port) {
  struct sockaddr_in addr = {0};
  addr.sin_family = AF_INET;
  if (port < 0 || port > 65535 || port != floor(port))
    error("invalid port");
  else
    addr.sin_port = htons((unsigned short)port);
  if (!strcmp(host, "localhost"))
    host = "127.0.0.1";
  if (inet_pton(AF_INET, host, &addr.sin_addr) != 1)
    error("expected IPv4 address or localhost");
  return addr;
}
static V register_fd(BrSocket fd, int kind, CURL *ws, bool connecting) {
  if (!ws && !nonblock(fd)) {
    close_fd(fd);
    return error("nonblocking mode unavailable");
  }
  for (unsigned i = 1; i < 128; i++)
    if (!endpoints[i].type) {
      Endpoint *s = &endpoints[i];
      if (!s->id)
        s->id = i;
      s->type = kind;
      s->fd = fd;
      s->ws = ws;
      s->connecting = connecting;
      return num(s->id);
    }
#ifndef BR_SYSTEM_NET
  if (ws)
    curl_easy_cleanup(ws);
  else
#endif
    close_fd(fd);
  return error("socket limit reached");
}
static V net_op(int op, V a, V b, V c, V d) {
  static bool initialized;
  if (!initialized) {
#ifdef _WIN32
    WSADATA data;
    if (WSAStartup(MAKEWORD(2, 2), &data))
      return error("Winsock startup failed");
#else
    signal(SIGPIPE, SIG_IGN);
#endif
#ifndef BR_SYSTEM_NET
    if (curl_global_init(CURL_GLOBAL_DEFAULT))
      return error("curl init failed");
#endif
    initialized = true;
    atexit(net_shutdown);
  }
  if (op == BR_net_request)
    return http_request(str(a), str(b), str(c), str(d));
#ifdef BR_SYSTEM_NET
  if (op >= BR_ws_connect)
    return error("WebSockets require libcurl");
#else
  if (op == BR_ws_connect) {
    CURL *ws = curl_easy_init();
    if (!ws)
      return error("WebSocket init failed");
    if (curl_easy_setopt(ws, CURLOPT_PROTOCOLS_STR, "ws,wss")) {
      curl_easy_cleanup(ws);
      return error("libcurl needs WebSocket support");
    }
    curl_easy_setopt(ws, CURLOPT_URL, str(a));
    curl_easy_setopt(ws, CURLOPT_CONNECT_ONLY, 2L);
    curl_easy_setopt(ws, CURLOPT_TIMEOUT, 10L);
    CURLcode rc = curl_easy_perform(ws);
    if (rc) {
      curl_easy_cleanup(ws);
      return error(curl_easy_strerror(rc));
    }
    return register_fd(INVALID_FD, WEB_SOCKET, ws, false);
  }
#endif
  if (op == BR_udp_bind || op == BR_tcp_listen || op == BR_tcp_connect) {
    bool client = op == BR_tcp_connect, udp = op == BR_udp_bind;
    struct sockaddr_in addr =
        address(client ? str(a) : "0.0.0.0", client ? X(b) : X(a));
    if (br_error)
      return NULL;
    BrSocket fd = socket(AF_INET, udp ? SOCK_DGRAM : SOCK_STREAM, 0);
    if (fd == INVALID_FD)
      return error("socket creation failed");
    if (!nonblock(fd)) {
      close_fd(fd);
      return error("nonblocking mode unavailable");
    }
    if (client) {
      int rc = connect(fd, (struct sockaddr *)&addr, sizeof addr);
      if (rc && !pending_io()) {
        close_fd(fd);
        return error("TCP connection failed");
      }
      return register_fd(fd, STREAM_SOCKET, NULL, rc != 0);
    }
    if (bind(fd, (struct sockaddr *)&addr, sizeof addr) ||
        (!udp && listen(fd, 16))) {
      close_fd(fd);
      return error("socket bind/listen failed");
    }
    return register_fd(fd, udp ? UDP_SOCKET : LISTENER, NULL, false);
  }
  if (!(X(a) > 0 && X(a) <= UINT32_MAX && floor(X(a)) == X(a)))
    return error("invalid socket");
  unsigned id = (unsigned)X(a);
  Endpoint *s = &endpoints[id % 128];
  if (!s->type || id != s->id)
    return error("closed socket");
  BrSocket fd = s->fd;
  if (op == BR_socket_close) {
    close_endpoint(s);
    return NULL;
  }
  if (op == BR_socket_ready) {
    if (!s->connecting)
      return br_boolean(true);
    struct sockaddr_in addr;
    socklen_t len = sizeof addr;
    int err = 0;
    socklen_t elen = sizeof err;
    if (getsockopt(fd, SOL_SOCKET, SO_ERROR, (void *)&err, &elen) || err)
      return error("connection failed");
    s->connecting = getpeername(fd, (struct sockaddr *)&addr, &len) != 0;
    return br_boolean(!s->connecting);
  }
  if (op == BR_socket_port && s->type != WEB_SOCKET) {
    struct sockaddr_in addr;
    socklen_t len = sizeof addr;
    if (getsockname(fd, (struct sockaddr *)&addr, &len))
      return error("socket address unavailable");
    return num(ntohs(addr.sin_port));
  }
  if (op == BR_tcp_accept && s->type == LISTENER) {
    BrSocket peer = accept(fd, NULL, NULL);
    if (peer == INVALID_FD)
      return pending_io() ? num(0) : error("accept failed");
    return register_fd(peer, STREAM_SOCKET, NULL, false);
  }
  char buffer[65536];
#ifndef BR_SYSTEM_NET
  if (op == BR_ws_send && s->ws) {
    size_t sent = 0;
    const char *data = str(b);
    CURLcode rc =
        curl_ws_send(s->ws, data, strlen(data), &sent, 0, CURLWS_TEXT);
    return rc && rc != CURLE_AGAIN ? error(curl_easy_strerror(rc)) : num(sent);
  }

  if (op == BR_ws_recv && s->ws) {
    size_t n = 0;
    const struct curl_ws_frame *meta = NULL;
    CURLcode rc = curl_ws_recv(s->ws, buffer, sizeof buffer, &n, &meta);
    if (rc == CURLE_AGAIN)
      return text("");
    if (rc)
      return error(curl_easy_strerror(rc));
    if (meta->flags & CURLWS_CLOSE)
      return error("WebSocket closed");
    if (meta->flags & (CURLWS_PING | CURLWS_PONG))
      return text("");
    if (append_bytes(buffer, 1, n, &s->partial) != n)
      return error("message too large");
    if (meta->bytesleft || (meta->flags & CURLWS_CONT))
      return text("");
    char *message = s->partial.bytes;
    s->partial = (Payload){0};
    return message ? owned(message) : text("");
  }
#endif
  if ((op == BR_tcp_recv && s->type == STREAM_SOCKET) ||
      (op == BR_udp_recv && s->type == UDP_SOCKET)) {
    int n = recv(fd, buffer, sizeof buffer - 1, 0);
    if (n < 0)
      return pending_io() ? text("") : error("receive failed");
    if (!n && op == BR_tcp_recv)
      return error("peer disconnected");
    buffer[n] = 0;
    return text(buffer);
  }
  int sent;
  if (op == BR_udp_send && s->type == UDP_SOCKET) {
    struct sockaddr_in dest = address(str(b), X(c));
    if (br_error)
      return NULL;
    const char *data = str(d);
    sent = sendto(fd, data, strlen(data), 0, (struct sockaddr *)&dest,
                  sizeof dest);
  } else if (op == BR_tcp_send && s->type == STREAM_SOCKET) {
    const char *data = str(b);
    sent = send(fd, data, strlen(data), 0);
  } else
    return error("wrong socket kind");
  if (sent < 0)
    return pending_io() ? num(0) : error("send failed");
  return num(sent);
}
