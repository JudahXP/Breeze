"""Offline UDP, TCP, WebSocket and HTTP integration against loopback only."""
import base64
import hashlib
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import subprocess
import tempfile
import threading

class Echo(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, *args):
        pass

    def do_GET(self):
        if self.path == "/ws":
            key = self.headers["Sec-WebSocket-Key"] + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"
            self.send_response(101)
            self.send_header("Upgrade", "websocket")
            self.send_header("Connection", "Upgrade")
            self.send_header("Sec-WebSocket-Accept", base64.b64encode(hashlib.sha1(key.encode()).digest()).decode())
            self.end_headers()
            header = self.rfile.read(2)
            assert header[0] == 129 and header[1] == 132
            mask = self.rfile.read(4)
            data = bytes(b ^ mask[i] for i,b in enumerate(self.rfile.read(4)))
            assert data == b"ping"
            self.wfile.write(bytes([129,4])+b"pong")
            self.close_connection = True
        else:
            self.reply(b"online")

    def do_POST(self):
        assert self.headers["Content-Type"] == "application/json"
        self.reply(self.rfile.read(int(self.headers["Content-Length"])))

    def reply(self, data):
        self.send_response(200)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

with ThreadingHTTPServer(("127.0.0.1",0), Echo) as server, tempfile.TemporaryDirectory() as tmp:
    threading.Thread(target=server.serve_forever,daemon=True).start()
    src=Path(tmp)/"sockets.brz"
    src.write_text(r'''import "std/net"
on start:
    let sock = udp_bind(0)
    print udp_recv(sock) == ""
    print udp_send(sock,"127.0.0.1",socket_port(sock),"hello")
    let msg = ""
    while msg == "":
        msg = udp_recv(sock)
    print msg
    socket_close(sock)
    let server = tcp_listen(0)
    let client = tcp_connect("127.0.0.1",socket_port(server))
    let peer = tcp_accept(server)
    while peer == 0:
        peer = tcp_accept(server)
    while not socket_ready(client):
        msg = ""
    print tcp_send(client,"abc")
    msg = ""
    while msg == "":
        msg = tcp_recv(peer)
    print msg
    socket_close(peer)
    socket_close(server)
    socket_close(client)
    let response = http_get("http://127.0.0.1:PORT/")
    print response.status
    print response.body
    print http_post("http://127.0.0.1:PORT/","{}","application/json").body
    let ws = ws_connect("ws://127.0.0.1:PORT/ws")
    print ws_send(ws,"ping")
    msg = ""
    while msg == "":
        msg = ws_recv(ws)
    print msg
    socket_close(ws)
'''.replace("PORT",str(server.server_port)))
    output = subprocess.check_output([os.environ.get('BRZ','./brz'),'run',src,'-o',Path(tmp)/'sockets'],text=True,timeout=20)
    assert output.splitlines()==["true","5","hello","3","abc","200","online","{}","4","pong"],output
    server.shutdown()
    print("Loopback UDP, TCP, HTTP GET/POST and WebSocket passed")
