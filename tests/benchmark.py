"""Reproducible end-to-end lexer timing, including process startup but not compilation."""

import statistics
import subprocess
import tempfile
import time
from pathlib import Path

with tempfile.TemporaryDirectory() as folder:
    source = Path(folder) / "sample.brz"
    source.write_bytes(Path("examples/Pulse.brz").read_bytes() * 100)
    commands = [
        ["build/MiniTokenizer"],
        ["./brz", "run", "examples/MiniTokenizer.brz", "--"],
    ]
    counts = set()
    for command in commands:
        elapsed = []
        for _ in range(8):
            start = time.perf_counter()
            count = int(subprocess.check_output([*command, source, "--count"]))
            elapsed.append((time.perf_counter() - start) * 1000)
            counts.add(count)
        print(
            command[0],
            source.stat().st_size,
            "bytes",
            count,
            "tokens",
            round(statistics.median(elapsed[1:]), 2),
            "ms median",
        )
    assert len(counts) == 1
