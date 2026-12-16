"""Exercise the standalone compiler, including failures and native frame callbacks."""
from pathlib import Path
import os, shutil, subprocess, tempfile

root=Path(__file__).resolve().parents[1]
compiler=Path(os.environ.get("BRZ",root/"brz")).resolve()
with tempfile.TemporaryDirectory() as temp:
    cwd=Path(temp)
    tool=cwd/"brz"
    shutil.copy2(compiler,tool)
    env=dict(os.environ,PATH="/usr/bin:/bin",BRZ_HEADLESS_FRAMES="240")
    def call(*args, error=None):
        p=subprocess.run([tool,*args],cwd=cwd,env=env,text=True,capture_output=True,timeout=35)
        if error:
            assert p.returncode and error in p.stderr,(args,p.stderr)
        else:
            assert not p.returncode and not p.stderr,(args,p.stderr)
        return p.stdout
    assert call("--version").strip()=="Breeze 0.5.0"
    src=cwd/"case.brz"
    src.write_text("""class Node:
    value: number
    next: Node? = none
    kids: list<Node>
    init(n: number):
        self.value = n
    fn sum() -> number:
        let total = self.value
        if self.next != none:
            total += self.next.sum()
        return total

fn raise_error():
    throw "caught"

on start:
    let first = Node(8)
    let second = Node(13)
    first.next = second
    second.kids.push(first)
    print first.sum()
    print second.kids.length
    try:
        raise_error()
    catch message:
        print message
    try:
        print read_file("no-such-file.brz")
    catch problem:
        print "missing"
""")
    assert call("run",src)=="21\n1\ncaught\nmissing\n"
    assert not list(cwd.rglob("*.rs"))
    ir=(cwd/"build/case.ll").read_text()
    assert "fadd double" in ir and "define ptr @f_Node_sum" in ir
    recursive=root/"tests/recursive.brz"
    assert call("run",recursive)=="42\nrecover\n"
    call("unity",recursive,"-o",root/"build/Recursive.cs")
    call("web",recursive,"-o",cwd/"test.html")
    script=(cwd/"test.html").read_text().split("<script>")[1].split("</script>")[0]
    mock="const document={querySelector:()=>({getContext:()=>({})})},addEventListener=()=>{},requestAnimationFrame=()=>{};"
    assert subprocess.check_output(["node","-e",mock+script],text=True)=="42\nrecover\n"
    src.write_text(recursive.read_text().replace('Expr.Number(10)','Expr.Number("bad")'))
    call("build",src,error="expected number")
    src.write_text('import "bad.brz"\non start:\n    print 1')
    (cwd/"bad.brz").write_text("fn oops():\n    print missing")
    call("build",src,error="bad.brz: line 2: unknown variable")
    for game in ["Pulse.brz","Slipstream.brz","Arena/Game.brz"]:
        call("run",root/"examples"/game)
    call("run",root/"examples/MiniTokenizer.brz","--",root/"examples/hello.brz","--count")
    assert call("build",root/"compiler/main.brz","-o","rebuilt").strip()=="rebuilt"
    assert (cwd/"rebuilt").read_bytes()==compiler.read_bytes()
print("Standalone rebuild, recursive types, errors, LLVM, browser and native game tests passed")
