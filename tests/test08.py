"""Native 0.8 stress tests. Run with the checkout compiler or BRZ."""
import os
from pathlib import Path
import subprocess
import tempfile

compiler = Path(os.environ.get("BRZ", "./brz")).resolve()
env = dict(os.environ, BRZ_GC_THRESHOLD="16")


def run(*args, error=None):
    proc = subprocess.run([compiler, *args], capture_output=True, text=True,
                          timeout=90, env=env)
    if error:
        assert proc.returncode and error in proc.stderr, (args, proc.stderr)
    else:
        assert not proc.returncode, (args, proc.stderr)
    return proc.stdout.strip()


with tempfile.TemporaryDirectory() as tmp:
    dest = Path(tmp) / "check"
    for flags in [[], ["-O0"]]:
        assert run("run", "tests/runtime08.brz", "-o", dest, *flags) == "runtime OK"
        ir = dest.with_suffix(".ll").read_text()
        for op in ["call ptr @br_packed", "call void @br_push_int",
                   "call double @br_read_real", "call void @br_poll"]:
            assert op in ir, op
    assert run("run", "tests/tasks08.brz", "-o", dest) == "alive 42!"
    src = Path(tmp) / "case.brz"
    src.write_text('import "std/memory"\non start:\n    set_gc_threshold(0)\n')
    run("run", src, "-o", dest, error="threshold must be positive")
    run("web", src, error="require a native target")
    src.write_text('on start:\n    let hp: int = "hello"\n')
    run("check", src, error="BZ1002")
    src.write_text('on start:\n    print missing\n')
    run("check", src, error="BZ1003")
    src.write_text('''on start:
    let s = "Breeze"
    let a: int = 1
    let b: int = 4
    print "ok:" + s.slice(a, b)
    print "nested:" + s.slice(a, b).trim()
    try:
        print "bad:" + s.slice(b, a)
    catch message:
        print message
''')
    assert run("run", src, "-o", dest).splitlines() == ["ok:ree", "nested:ree", "invalid slice"]
    assert "call ptr @br_prefix" in dest.with_suffix(".ll").read_text()
    src.write_text("on start:\n    let i: int = 0\n    while i < 8:\n        i += 1\n    print i % 3\n")
    assert run("run", src, "-o", dest) == "2"
    ir = dest.with_suffix(".ll").read_text()
    assert "call void @br_poll" not in ir and "call i64 @br_divisor" not in ir
    # Different output names used to leak into the ELF symbol table.
    objects = [Path(tmp) / name for name in ("stage2.o", "stage3.o")]
    for obj in objects:
        run("build", src, "--target", "linux-x64", "--emit-object", "-o", obj)
    assert objects[0].read_bytes() == objects[1].read_bytes()
    src.write_text("on start:\n    let i: int = 8\n    print i % 0\n")
    run("run", src, "-o", dest, error="invalid integer division")
    run("build", "compiler/main.brz", "--emit-llvm", "-o", dest)
    assert dest.read_bytes().split(b"\n", 2)[2] == Path("bootstrap/brz.ll").read_bytes()
print("Native map order, packed lists, collection, tasks, diagnostics and bootstrap stress passed")
