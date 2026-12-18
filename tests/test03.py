import json
import os
import shutil
import subprocess
import tempfile
from pathlib import Path

root = Path(__file__).resolve().parents[1]
os.chdir(root)
cli = os.environ.get("BRZ",str(root / "brz"))


def brz(*args, cwd=root, error=None, env=None):
    p = subprocess.run([cli, *args], cwd=cwd, text=True, capture_output=True, env=env)
    if error:
        assert (
            p.returncode and error in p.stderr and "Traceback" not in p.stderr
        ), p.stderr
    else:
        assert not p.returncode, p.stderr
    return p.stdout


def lsp(folder):
    library = folder / "lib.brz"
    main = folder / "main.brz"
    library.write_text(
        "class Ship:\n    hp: number = 2\n    fn fly():\n        print self.hp\n"
    )
    text = 'import "lib.brz"\non start:\n    let unit = Ship()\n    print unit.hp'
    doc = {"uri": main.as_uri()}

    def message(method, idx=None, **params):
        packet = dict(jsonrpc="2.0", method=method, params=params)
        if idx is not None:
            packet["id"] = idx
        data = json.dumps(packet).encode()
        return f"Content-Length: {len(data)}\r\n\r\n".encode() + data

    data = message("initialize", 0)
    data += message("textDocument/didOpen", textDocument=dict(**doc, text=text))
    for i, (method, line, col) in enumerate(
        [
            ("hover", 3, 12),
            ("definition", 2, 16),
            ("completion", 3, 15),
            ("completion", 2, 4),
        ],
        1,
    ):
        data += message(
            "textDocument/" + method,
            i,
            textDocument=doc,
            position=dict(line=line, character=col),
        )
    for bad in ["print missing", "let n: number = false", "if true:", "unit."]:
        data += message(
            "textDocument/didChange",
            textDocument=doc,
            contentChanges=[{"text": text + "\n    " + bad}],
        )
    data += message(
        "textDocument/completion",
        5,
        textDocument=doc,
        position=dict(line=4, character=9),
    )
    data += message("shutdown", 6) + message("exit")
    out = subprocess.run(
        [cli, "lsp"], input=data, capture_output=True, check=True, timeout=10
    )
    assert not out.stderr, out.stderr
    left = out.stdout
    results = {}
    diags = []
    while left:
        head, left = left.split(b"\r\n\r\n", 1)
        length = int(head.split(b":")[1])
        msg = json.loads(left[:length])
        left = left[length:]
        if "id" in msg:
            results[msg["id"]] = msg["result"]
        else:
            diags.append(msg["params"]["diagnostics"])
    assert not diags[0] and all(
        d[0]["range"]["start"]["line"] == 4 for d in diags[1:]
    ), diags
    assert "Ship" in results[1]["contents"]["value"]
    assert results[2]["uri"] == library.as_uri()
    for i in (3, 5):
        assert {"hp", "fly"} <= {x["label"] for x in results[i]}
    assert {"Ship", "vec2", "map", "read_file", "std/memory"} <= {x["label"] for x in results[4]}
    print("LSP diagnostics, completions, hover and imported definition passed")


with tempfile.TemporaryDirectory() as temp:
    folder = Path(temp).resolve()
    lsp(folder)
    src = folder / "main.brz"
    for snippet, error in [
        ('let data: list<number> = ["x"]', "expected number"),
        ("let data = []", "needs a type"),
        ("let t: text? = none\n    print t.trim()", "no method"),
        ("print vec2(1, 2).z", "no field"),
        ('let m = {"k": 1}\n    print m[5]', "expected text"),
    ]:
        src.write_text("on start:\n    " + snippet)
        brz("run", src, error=error)
    src.write_text(
        "enum X:\n    A\n    B\non start:\n    match X.A:\n        case X.A:\n            print 1"
    )
    brz("run", src, error="non-exhaustive")
    src.write_text('import "b.brz"')
    (folder / "b.brz").write_text('import "main.brz"')
    brz("run", src, error="import cycle")
    src.write_text('on start:\n    print "OK"')
    (folder / "breeze.toml").write_text(
        'entry = "main.brz"\nname = "Sample"\ntarget = "console"'
    )
    assert brz("run", cwd=folder) == "OK\n"
    brz("build", cwd=folder)
    assert subprocess.check_output(["node", folder / "build/Sample.js"]) == b"OK\n"
    env = dict(os.environ, PATH=str(folder))
    missing = subprocess.run(
        [shutil.which("python3"), root/"bootstrap/seed", "build", src, "--native"],
        env=env,
        capture_output=True,
        text=True,
    )
    assert "rustc missing" in missing.stderr
    brz("build",src,"--native",env=env,error="clang missing")
    brz("build",src,"--native",cwd=folder,env=dict(os.environ,PATH="/usr/bin:/bin"))
    assert (folder/"build/main.ll").exists() and not (folder/"build/main.rs").exists()
    expected = "5 15 3 100 false red 5 5 0.5 ready es 40 2 : true 4 7".split()
    fixture = root / "tests/features.brz"
    for flags in ([], ["--native"]):
        assert (
            brz("run", fixture, *flags, "--", folder / "out.txt", cwd=folder).split()
            == expected
        )
        assert (folder / "out.txt").read_text() == "a:4"
        assert brz("run", root / "examples/arena.brz", *flags, cwd=folder).endswith(
            "Victory!\n40\n"
        )
    brz("unity", fixture, "-o", root / "build/Checks.cs")
    brz("web", fixture, error="unavailable in browsers")
    entry = root / "examples/MiniTokenizer.brz"
    brz("build", entry, "--native")
    brz("unity", entry, "-o", "build/MiniTokenizer.cs")
    for program in (
        "examples/hello.brz",
        "examples/Pulse.brz",
        "examples/MiniTokenizer.brz",
    ):
        native = subprocess.check_output(["build/MiniTokenizer", program], text=True)
        assert native == brz("run", entry, "--", program) and "word " in native
    print("Native, console, collections, math, modules and tokenizer passed")
arena = root / "examples/Arena"
brz("build", cwd=arena)
shutil.copyfile(arena / "build/Arena.html", root / "build/Arena.html")
brz("unity", arena / "Game.brz", "-o", "build/Arena.cs")
subprocess.run(["node", "tests/arena.js"], check=True)
subprocess.run(["node", "--check", "vscode-breeze/extension.js"], check=True)
