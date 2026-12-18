"""Breeze 0.7 end-to-end tests. All HTTP traffic is local."""
import os
from pathlib import Path
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import re
import subprocess
import tempfile
import threading
import time

root = Path.cwd()
tool = Path(os.environ.get("BRZ", "./brz")).resolve()

def call(*args, cwd=root, error=None):
    p = subprocess.run([tool, *args], text=True, capture_output=True, cwd=cwd, timeout=30)
    if error:
        assert p.returncode and error in p.stderr, (p.stdout,p.stderr)
    else:
        assert not p.returncode, (p.stdout,p.stderr)
    return p.stdout.strip()

class Local(BaseHTTPRequestHandler):
    def log_message(self,*args):
        pass
    def do_GET(self):
        time.sleep(.12)
        self.send_response(200)
        self.send_header("Content-Length","2")
        self.end_headers()
        self.wfile.write(b'ok')

with tempfile.TemporaryDirectory() as temp:
    directory=Path(temp)
    src=directory/'sample.brz'
    src.write_text('''import "std/collections"
import "std/fs"
import "std/path"
import "std/log"
import "std/string"

struct Pair<T>:
    value: T
class Wrap<T>:
    item: T
fn tuple_test() -> (int, text):
    return (42,"answer")
fn apply(callback: fn<int,int>, value: int) -> int:
    return callback(value)
fn identity(a: int, b: long, c: byte, d: char, e: float, f: double, g: bool) -> int:
    if g:
        return a + b + c + d
    return 0
on start:
    let p = Pair<int>()
    p.value = 12
    let q = p
    q.value = 17
    print p.value
    let item = Wrap<text>()
    item.item = "generic"
    print item.item
    let (answer, label) = tuple_test()
    print label
    print answer
    const n: int = 2
    let times = (x: int) => x * n
    print apply(times,9)
    let data: list<int> = [2,3,4]
    print first<int>(data.map(times).filter((x: int) => x >= 6))
    print identity(1,2,3,4,0.5,0.5,true)
    info(repeat_text(basename(path_join("a","b")),2))
    print read_or("absent.txt","missing")
''')
    assert call("run",src,cwd=directory).splitlines()==['12','generic','answer','42','18','6','10','[info] bb','missing']
    ir=(directory/'build/sample.ll').read_text()
    assert re.search(r'define i64 @f_identity\(i64 .*i64 .*i8 .*i8 .*float .*double .*i1 ',ir)
    assert 'alloca [' in ir and '@br_stack' in ir
    for bad,reason in [
        ('on start:\n    const x = 42\n    x = 0','invalid assignment'),
        ('class A:\n    private x: int\non start:\n    print A().x','private member'),
        ('class A:\n    protected fn x():\n        print 1\non start:\n    A().x()','protected member'),
        ('interface A:\n    fn get() -> int\nclass B implements A:\n    x: int','missing implementation'),
        ('class A:\n    override fn missing():\n        print 1','invalid override')]:
        src.write_text(bad+'\n')
        call('check',src,error=reason)
    src.write_text('# Add one\nfn plus(n:int)->int:\n    let unused=0  \n    return n+1\n    print 3\n')
    warnings=call('lint',src)
    assert all(s in warnings for s in ['unused variable','style','unreachable'])
    original = src.read_bytes()
    call('fmt','--check',src,error='needs formatting')
    assert src.read_bytes() == original
    call('fmt',src)
    assert not call('fmt','--check',src)
    assert not call('fmt',src,'--check')
    assert 'let unused = 0' in src.read_text()
    assert not call('fmt',src)
    call('doc',src,cwd=directory)
    assert 'Add one' in (directory/'API.md').read_text()
    assert 'clang available' in call('doctor')
    call('check','examples')
    for demo in ['AsyncDemo','CInteropDemo','WasmDemo']:
        program=root/f'examples/{demo}.brz'
        result=call('run',program,cwd=directory).splitlines()
        if demo=='CInteropDemo':
            assert result==['Breeze / C','12','5']
            assert 'declare double @sqrt(double)' in (directory/'build/CInteropDemo.ll').read_text()
        if demo=='AsyncDemo':
            assert sorted(result)==['42','Loading scores','Two ticks']
            call('unity',program,'-o','build/AsyncDemo.cs')
            call('web',program,'-o','build/AsyncDemo.html')
    call('build','examples/WasmDemo.brz','--target','wasm')
    assert Path('build/WasmDemo.wasm').read_bytes().startswith(b'\0asm')
    js=Path('build/WasmDemo.html').read_text().split('<script>')[1].split('</script>')[0]
    mock='const document={querySelector:()=>({getContext:()=>({}),before:()=>{},style:{}}),createElement:()=>({})},addEventListener=()=>{},requestAnimationFrame=()=>{};'
    output=subprocess.check_output(['node','-e',mock+js],text=True)
    assert '338350' in output
    with ThreadingHTTPServer(('127.0.0.1',0),Local) as server:
        threading.Thread(target=server.serve_forever,daemon=True).start()
        src.write_text('''import "std/http"
let ticking = false
every 10 ms:
    ticking = true
    stop_timers()
on start:
    let response = await http_get("http://127.0.0.1:PORT/")
    print ticking
    print http_ok(response)
    print response.body
    let data = await read_file_async("sample.brz")
    print data.length > 0
'''.replace('PORT',str(server.server_port)))
        for options in [[],['--portable']]:
            assert call('run',src,*options,cwd=directory).splitlines()==['true','true','ok','true']
        server.shutdown()
    src.write_text('on start:\n    let s = load_sound("hit.wav")\n    play_sound(s, 0.5)\n')
    (directory/'hit.wav').write_bytes(Path('examples/assets/hit.wav').read_bytes())
    call('build',src,'--portable',cwd=directory)
    subprocess.run([directory/'build/sample'],env=dict(os.environ,BRZ_HEADLESS_FRAMES='1'),check=True)
print('Scalars, structs, generics, access, callbacks, async, FFI, Wasm, system transports and CLI passed')
