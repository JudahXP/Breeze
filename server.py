"""Breeze Language Server. Full document sync over JSON-RPC stdio."""

import json
import re
import sys
from pathlib import Path
from urllib.parse import urlparse, unquote
from compiler import Compiler, API
from features import STRINGS
from project import Project

WORDS = "let on start update collide draw fn function class init if else for in while repeat loop times return print add to remove from trigger set enum match case import none number string text bool void vec2 vec3 list map true false str".split()


def span(line, start, end):
    return {
        "start": {"line": line, "character": start},
        "end": {"line": line, "character": end},
    }


def send(**message):
    data = json.dumps(dict(jsonrpc="2.0", **message)).encode()
    sys.stdout.buffer.write(f"Content-Length: {len(data)}\r\n\r\n".encode() + data)
    sys.stdout.buffer.flush()


def members(c, t):
    t = t.rstrip("?")
    if t.startswith("list<"):
        return ["length", "push", "pop", "remove"]
    if t.startswith("map<"):
        return ["length", "has", "keys", "remove"]
    if t == "text":
        return ["length", *STRINGS]
    if t in ("vec2", "vec3"):
        return [*("xy" if t == "vec2" else "xyz"), "distance", "length", "normalized"]
    if t in c.enums:
        return c.enums[t]
    if t in c.classes:
        return [*c.classes[t]["fields"], *c.classes[t]["methods"]]
    return []


class Server:
    def __init__(self):
        self.docs = {}

    def analyze(self, path):
        p = Project(self.docs)
        c = Compiler("check")
        diagnostics = []
        try:
            c.compile(p.load(path))
        except (ValueError, OSError, RecursionError) as e:
            file, line = p.locations.get(c.line, (path, 1))
            message = re.sub("^line [0-9]+: ", "", str(e))
            if file != path:
                message = f"{file.name}:{line} {message}"
                line = 1
            text = (self.docs[path].split("\n") + [""])[line - 1]
            diagnostics.append(
                dict(
                    range=span(
                        line - 1, len(text) - len(text.lstrip()), max(len(text), 1)
                    ),
                    severity=1,
                    source="brz",
                    message=message,
                )
            )
        return p, c, diagnostics

    def handle(self, method, params):
        if method == "initialize":
            return {
                "capabilities": {
                    "textDocumentSync": 1,
                    "hoverProvider": True,
                    "definitionProvider": True,
                    "completionProvider": {"triggerCharacters": ["."]},
                }
            }
        if not method.startswith("textDocument/"):
            return
        doc = params["textDocument"]
        uri = doc["uri"]
        path = Path(unquote(urlparse(uri).path)).resolve()
        if method.endswith("didClose"):
            self.docs.pop(path, None)
            send(
                method="textDocument/publishDiagnostics",
                params=dict(uri=uri, diagnostics=[]),
            )
            return
        if method.endswith(("didOpen", "didChange")):
            self.docs[path] = (
                doc["text"] if "text" in doc else params["contentChanges"][-1]["text"]
            )
            for opened in self.docs:
                diagnostics = self.analyze(opened)[2]
                send(
                    method="textDocument/publishDiagnostics",
                    params=dict(uri=opened.as_uri(), diagnostics=diagnostics),
                )
            return
        if path not in self.docs:
            return
        p, c, _ = self.analyze(path)
        pos = params["position"]
        line = self.docs[path].split("\n")[pos["line"]]
        col = pos["character"]
        prefix = line[:col]
        dot = re.search(r"(\w+)\.\w*$", prefix)
        receiver = dot[1] if dot else ""
        typ = c.symbols.get(receiver, receiver)
        if receiver in ("this", "self"):
            for row in self.docs[path].split("\n")[: pos["line"]]:
                if row.startswith("class "):
                    typ = row[6:-1]
        if method.endswith("completion"):
            names = (
                members(c, typ)
                if dot
                else [*WORDS, *c.symbols, *c.classes, *c.enums, *c.events, *c.functions]
            )
            return [
                {"label": name, "detail": c.symbols.get(name, "Breeze")}
                for name in sorted(set(names))
            ]
        word = next(
            (m[0] for m in re.finditer(r"\w+", line) if m.start() <= col <= m.end()), ""
        )
        if not word:
            return
        if method.endswith("definition"):
            owner = ""
            for i, row in enumerate(p.lines, 1):
                if row and not row[0].isspace():
                    owner = row[6:-1] if row.startswith("class ") else ""
                if dot and owner != typ:
                    continue
                match = re.match(
                    r"\s*(?:(?:fn|function|let|on|class|enum|for) +|(?=\w+\s*:))("
                    + re.escape(word)
                    + r")\b",
                    row,
                )
                if match:
                    file, n = p.locations[i]
                    return dict(uri=file.as_uri(), range=span(n - 1, *match.span(1)))
            return
        detail = c.symbols.get(word)
        if typ in c.classes:
            fields = c.classes[typ]["fields"]
            if word in fields:
                detail = fields[word][0]
            if word in c.classes[typ]["methods"]:
                detail = "method → " + c.classes[typ]["methods"][word][0]
        if word in c.functions:
            sig = c.functions[word]
            detail = "(" + ", ".join(sig[1:]) + ") → " + sig[0]
        if word in c.classes:
            detail = "class"
        if word in c.events:
            detail = "event"
        if word in c.enums:
            detail = "enum"
        if detail:
            return {"contents": {"kind": "plaintext", "value": word + " : " + detail}}


def serve():
    server = Server()
    stream = sys.stdin.buffer
    while True:
        headers = {}
        while True:
            line = stream.readline()
            if not line:
                return
            if not line.strip():
                break
            k, v = line.split(b":", 1)
            headers[k.lower()] = v.strip()
        msg = json.loads(stream.read(int(headers[b"content-length"])))
        if msg.get("method") == "exit":
            return
        try:
            result = server.handle(msg.get("method", ""), msg.get("params") or {})
            if "id" in msg:
                send(id=msg["id"], result=result)
        except Exception as err:
            if "id" in msg:
                send(id=msg["id"], error={"code": -32603, "message": str(err)})
            else:
                print(err, file=sys.stderr)
