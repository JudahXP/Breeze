import subprocess, tempfile, os
from pathlib import Path

os.chdir(Path(__file__).resolve().parents[1])


def brz(*args, error=None, tool=None):
    p = subprocess.run([tool or os.environ.get("BRZ","./brz"), *args], text=True, capture_output=True)
    if error:
        assert (
            p.returncode and error in p.stderr and "Traceback" not in p.stderr
        ), p.stderr
    else:
        assert not p.returncode, p.stderr
    return p.stdout


assert brz("run", "examples/hello.brz").splitlines() == [
    f"{i} squared is {i*i}" for i in range(1, 6)
]
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "test.brz"
    for statement, error in [
        ("print missing", "unknown variable"),
        ("let x: bool = 1", "expected bool"),
        ("if true:", "expected indented body"),
        ("abs()", "abs expects"),
        ('print __import__("os")', "unknown function"),
        ('print 1 + "2"', "invalid binary"),
        ("move(1,2,3)", "move requires Unity"),
    ]:
        path.write_text("on start:\n    " + statement)
        brz("run", path, error="line 2: " + error)
    path.write_text(
        'on start:\n    if true and not false:\n        print "# ok" # comment'
    )
    assert brz("run", path) == "# ok\n"
brz("web", "examples/Slipstream.brz", "-o", "build/Slipstream.html")
for name in ("Spinner", "Slipstream"):
    brz("unity", f"examples/{name}.brz", "-o", f"build/{name}.cs")
subprocess.run(["node", "tests/game.js"], check=True)
print("Compiler checks passed")

assert brz("run", "examples/arena.brz") == "Slime HP 40\nBat HP 0\nVictory!\n40\n"
brz("web", "examples/Pulse.brz", "-o", "build/Pulse.html")
for name in ["Pulse", "LegacyArena", "Hello"]:
    src = (
        "arena" if name == "LegacyArena" else name if name == "Pulse" else name.lower()
    )
    brz("unity", f"examples/{src}.brz", "-o", f"build/{name}.cs")
subprocess.run(["node", "tests/pulse.js"], check=True)
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "Sample.brz"
    head = "class Box:\n    size: number\n    fn read() -> number:\n        return self.size\non ping(x: number):\n    print x\non start:\n    let item = Box()\n"
    for line, message in [
        ("item.size = false", "expected number"),
        ("item.unknown()", "has no method"),
        ("print item.bad", "has no field"),
        ("item.read(2)", "read expects"),
        ("trigger ping(false)", "ping expects"),
        ("trigger missing", "unknown custom event"),
        ("let bad = Box(1)", "Box expects"),
        ("apply_force(1,2,3)", "web or unity"),
    ]:
        path.write_text(head + "    " + line)
        if line.startswith("apply_force"):
            # The 0.3 console restriction now only applies to the legacy seed.
            brz("run",path,error=message,tool="./bootstrap/seed")
            assert brz("run",path)==""
        else:
            brz("run", path, error=message)
    path.write_text(head + "    trigger ping(item.read())")
    assert brz("run", path) == "0\n"
    path.write_text('on collide:\n    print "hit"')
    brz("unity", path)
    assert "event_collide();" in path.with_suffix(".cs").read_text()
    path.write_text('on start:\n    print "ok"')
    brz("web", path)
    assert "stepPhysics" not in path.with_suffix(".html").read_text()
import json

extension = Path("vscode-breeze")
for file in extension.rglob("*.json"):
    json.loads(file.read_text())
manifest = json.loads((extension / "package.json").read_text())
assert manifest["contributes"]["languages"][0]["extensions"] == [".brz"]
print("Breeze 0.2 tests passed")
