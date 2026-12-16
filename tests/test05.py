"""Cross-target object emission, portable bootstrap and game regressions."""
import os
import subprocess
import tempfile
from pathlib import Path

tool = os.environ.get("BRZ", "./brz")
def brz(*args):
    return subprocess.check_output([tool, *args], text=True, timeout=40)

with tempfile.TemporaryDirectory() as temp:
    folder = Path(temp)
    src = folder / "timer.brz"
    src.write_text("on start:\n    let now = seconds()\n    print seconds() >= now\n")
    for flag in ["--debug", "-O0", "-O3"]:
        assert brz("run", src, "--target", "auto", flag, "-o", folder/"clock") == "true\n"
    for name, triple, magic in [
        ("macos-arm64", "arm64-apple", "cffaedfe0c000001"),
        ("macos-x64", "x86_64-apple", "cffaedfe07000001"),
        ("linux-x64", "x86_64-unknown-linux", "7f454c46"),
        ("linux-arm64", "aarch64-unknown-linux", "7f454c46"),
        ("windows-x64", "x86_64-w64-windows", "6486"),
    ]:
        obj = folder / (name + ".o")
        brz("build", "examples/Vortex3D.brz", "--target", name, "--emit-object", "-o", obj)
        data = obj.read_bytes()
        assert data.startswith(bytes.fromhex(magic)), name
        if name.startswith("linux"):
            assert data[18] == (183 if "arm64" in name else 62)
        ir = Path(str(obj)+".ll").read_text()
        assert "target datalayout" in ir and 'target triple = "' + triple in ir
    portable = folder / "compiler.ll"
    brz("build", "compiler/main.brz", "--emit-llvm", "-o", portable)
    assert portable.read_bytes().split(b"\n", 2)[2] == Path("bootstrap/brz.ll").read_bytes()

mock = """
const document={querySelector:()=>({getContext:()=>({})})};
const addEventListener=()=>{},requestAnimationFrame=()=>{};
class Image {}
const tick=n=>{for(let i=0;i<n;i++)event_update(1/60)};
const check=require('node:assert/strict');
"""
for name, test in {
    "Vortex3D": """
        keys.add('space'); tick(1); keys.clear(); tick(120); check(!b_playing);
        keys.add('space'); tick(1); keys.clear(); keys.add('right'); tick(18);
        keys.clear(); tick(105); check(b_playing && b_score===1);
    """,
    "SpriteRunner": """
        check(b_hero.startsWith('data:image/png;base64,'));
        keys.add('space'); tick(1); keys.clear(); tick(120); check(!b_running);
        keys.add('space'); tick(1); keys.clear(); tick(84);
        keys.add('space'); tick(70); check(b_running && b_points===1);
    """,
}.items():
    src = "examples/"+name+".brz"
    brz("build", src)
    subprocess.run(["build/"+name], check=True, timeout=10,
                   env=dict(os.environ, BRZ_HEADLESS_FRAMES="360"))
    brz("unity", src, "-o", "build/"+name+".cs")
    page = Path("build/"+name+".html")
    brz("web", src, "-o", page)
    script = page.read_text().split("<script>")[1].split("</script>")[0]
    subprocess.run(["node", "-e", mock+script+test], check=True, timeout=10)
print("Five target objects, bootstrap IR, debug modes, collisions, restarts and scoring passed")
