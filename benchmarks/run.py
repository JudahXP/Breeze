"""Run from the repository root. Timings include startup, never the build."""
import argparse
import os
from pathlib import Path
import platform
import shutil
import statistics
import subprocess
import sys
import tempfile
import time

parser = argparse.ArgumentParser()
parser.add_argument('--compare', action='store_true', help='include Lua, CPython and Mono')
parser.add_argument('--baseline', type=Path, help='path to a 0.7 compiler')
parser.add_argument('--lto', action='store_true')
opts = parser.parse_args()
brz = Path(os.environ.get('BRZ', './brz')).resolve()
expected = dict(Maps=134184960, Lists=19999900000, Math=1263606197,
                Physics=370552, Objects=1250075000)
print(platform.platform(), platform.machine())


def measure(name, command, answer=None):
    times = []
    for n in range(8):
        start = time.perf_counter()
        result = subprocess.check_output(command, timeout=90).strip()
        elapsed = 1000 * (time.perf_counter() - start)
        if answer is not None and result != str(answer).encode():
            raise ValueError((name, result, answer))
        if n:
            times.append(elapsed)
    print(f'{name:32} {statistics.median(times):8.2f} ms')
    return result.decode()


def build(compiler, source, path):
    args = [compiler, 'build', source, '-o', path]
    if opts.lto and compiler == brz:
        args.append('--lto')
    subprocess.check_output(args, timeout=90)
    return [path.with_suffix('.exe') if os.name == 'nt' else path]


with tempfile.TemporaryDirectory() as tmp:
    folder = Path(tmp)
    fixture = folder / 'sample.brz'
    fixture.write_bytes(Path('examples/Pulse.brz').read_bytes() * 100)
    assert fixture.stat().st_size == 270400
    compilers = [brz]
    if opts.baseline:
        compilers.insert(0, opts.baseline.resolve())
    reference = None
    for index, compiler in enumerate(compilers):
        version = subprocess.check_output([compiler, '--version'], text=True).strip()
        binary = folder / f'run{index}'
        tokenizer = build(compiler, 'examples/MiniTokenizer.brz', binary)
        stream = subprocess.check_output([*tokenizer, fixture])
        if reference is None:
            reference = stream
        assert reference == stream and len(stream.splitlines()) == 64900
        measure(version + ' MiniTokenizer', [*tokenizer, fixture, '--count'], 64900)
        for case, answer in expected.items():
            cmd = build(compiler, f'benchmarks/{case}.brz', binary)
            measure(version + ' ' + case, cmd, answer)
        measure(version + ' compile Pulse IR',
                [compiler, 'build', 'examples/Pulse.brz', '--emit-llvm', '-o', folder/'pulse.ll'])
    memory = build(brz, 'benchmarks/Memory.brz', folder/'heap')
    peak, live, cycles = map(int, measure('Allocation churn', memory).split())
    assert cycles > 0 and peak < 10000
    print(f'Peak {peak} cells, {live} after collection, {cycles} collections')
    if opts.compare:
        for tool in ['lua', 'mcs', 'mono']:
            if not shutil.which(tool):
                parser.error(f'--compare requires {tool} on PATH')
        exe = folder / 'Tokenizer.exe'
        subprocess.run(['mcs', '-optimize+', '-out:' + str(exe), 'benchmarks/Tokenizer.cs'], check=True)
        for name, cmd in [('Python', [sys.executable, 'benchmarks/tokenizer.py']),
                          ('Lua', ['lua', 'benchmarks/tokenizer.lua']),
                          ('C# (Mono)', ['mono', exe])]:
            assert subprocess.check_output([*cmd, fixture]) == reference, name
            measure(name + ' MiniTokenizer', [*cmd, fixture, '--count'], 64900)
