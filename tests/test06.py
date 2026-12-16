"""Run without external services or a physical sound device."""
import os
from pathlib import Path
import shutil
import signal
import subprocess
import tempfile
import time

root = Path.cwd()
brz = Path(os.environ.get('BRZ','./brz')).resolve()
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    env = dict(os.environ, HOME=tmp, SDL_AUDIODRIVER='dummy')
    def run(*args, cwd=work, failed=False):
        p = subprocess.run([brz,*args], text=True, capture_output=True, cwd=cwd, env=env, timeout=25)
        assert bool(p.returncode) == failed, (args,p.stdout,p.stderr)
        return p.stderr if failed else p.stdout

    test = work/'sample.brz'
    test.write_text(r'''import "std/json"
import "std/math"
import "std/time"
import "std/random"
on start:
    let tree = json_parse("{\"items\":[-3.2e2,true,null,\"café\\n\\u263a\"]}")
    let entries = get_list(get_map(tree)["items"])
    print get_number(entries[0])
    print get_bool(entries[1])
    print get_string(entries[3])
    print get_list(get_map(json_parse(json_stringify(tree)))["items"])[2].kind
    print random_int(1,2) + lerp(2,4,0.5)
    for bad in ["[1,]","01","{","true false","1e","[}"]:
        try:
            let unexpected = json_parse(bad)
            print unexpected.kind
        catch problem:
            print "caught"
''')
    assert run('run',test).splitlines()==['-320','true','café','☺','null','4']+['caught']*6
    test.write_text('fn bad(i: number) -> number:\n    let data = [1]\n    return data[i]\non start:\n    print bad(3)\n')
    trace=run('run',test,failed=True)
    assert "out of bounds" in trace and "sample.brz:3" in trace and "sample.brz:5" in trace,trace
    test.write_text('on start:\n    throw "problem"\n')
    assert 'sample.brz:2' in run('run',test,failed=True)

    for kind in ('cli','game','3d'):
        run('new','demo'+kind,'--template',kind)
        project = work/('demo'+kind)
        run('build',cwd=project)
        run('test','tests/smoke.brz',cwd=project)
    lib = work/'helpers'
    lib.mkdir()
    (lib/'lib.brz').write_text('fn answer() -> number:\n    return 42\n')
    run('add','../helpers/',cwd=project)
    (project/'src/main.brz').write_text('import "helpers"\non start:\n    print answer()\n')
    assert run('run',cwd=project)=='42\n'
    lock=(project/'breeze.lock').read_text()
    (work/'.breeze/packages').rename(work/'old')
    run('install',cwd=project)
    assert run('run',cwd=project)=='42\n' and lock==(project/'breeze.lock').read_text()

    # Rebuild a changed import after an invalid edit. Stop the entire watcher session.
    tool=work/'brz'
    shutil.copy2(brz,tool)
    src=project/'src/main.brz'
    other=project/'src/version.brz'
    src.write_text('import "version.brz"\non start:\n    write_file("version",current())\n')
    version=project/'version'
    log=work/'dev.log'
    def wait_for(condition):
        for _ in range(150):
            if condition():return
            time.sleep(.1)
        raise AssertionError(log.read_text())
    def edit(n):
        other.write_text(f'fn current() -> text:\n    return "{n}"\n')
    edit(1)
    with log.open('w') as output:
        child=subprocess.Popen([tool,'dev',src],cwd=project,env=env,start_new_session=True,stdout=output,stderr=output)
        try:
            wait_for(lambda:version.exists() and version.read_text()=='1')
            other.write_text('bad declaration')
            wait_for(lambda:'line 1' in log.read_text())
            edit(2)
            wait_for(lambda:version.read_text()=='2')
        finally:
            os.killpg(child.pid,signal.SIGTERM)
            child.wait(timeout=10)

    shutil.copytree(root/'examples/assets',work/'assets')
    test.write_text('''on start:
    let sample: Sound = load_sound("assets/hit.wav")
    play_sound(sample,0.2)
    play_sound(sample,0.8)
    play_sound(load_sound("assets/miss.mp3"),0.4)
    play_music("assets/loop.ogg",true,0.6)
    music_volume(0.2)
    stop_music()
    print "ok"
''')
    assert run('run',test)=='ok\n'
    for name in ('NeonSynth','NetChat'):
        src=root/f'examples/{name}.brz'
        run('build',src,'-o',root/'build'/name)
        run('unity',src,'-o',root/f'build/{name}.cs')
    page=root/'build/NeonSynth.html'
    run('web',root/'examples/NeonSynth.brz','-o',page)
    subprocess.run([root/'build/NeonSynth'],env=dict(env,BRZ_HEADLESS_FRAMES='330'),cwd=work,check=True,timeout=12)
    script=page.read_text().split('<script>')[1].split('</script>')[0]
    harness="""
const document={querySelector:()=>({getContext:()=>({})})},addEventListener=()=>{},requestAnimationFrame=()=>{};
const AudioContext=class {},fetch=()=>new Promise(()=>{}),localStorage=new Map();
localStorage.setItem=localStorage.set;localStorage.getItem=localStorage.get;
"""
    after="""
keys.add("space");event_update(0);keys.clear();
for(let i=0;i<59;i++)event_update(1/60);
keys.add("space");event_update(1/60);
if(JSON.parse(localStorage.get("neonsynth.json")).best!==2)throw Error('score');
"""
    subprocess.run(['node','-e',harness+script+after],check=True)
print('JSON, trace, std, new/add/install, reload recovery, audio and high scores passed')
