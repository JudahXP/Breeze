"""Import expansion with one source location per line for diagnostics and LSP."""

import re
from pathlib import Path


def manifest():
    source = Path("breeze.toml").read_text(encoding="utf8")
    result = {}
    for line in source.splitlines():
        if (
            not line.strip()
            or line.lstrip().startswith("#")
            or line.strip() == "[project]"
        ):
            continue
        m = re.fullmatch(
            r"""\s*(name|entry|version|target)\s*=\s*("[^"]*"|'[^']*')\s*(?:#.*)?""",
            line,
        )
        if not m:
            raise ValueError("invalid breeze.toml entry: " + line)
        result[m[1]] = m[2][1:-1]
    if "entry" not in result:
        raise ValueError("breeze.toml needs entry")
    return result


class Project:
    def __init__(self, buffers=None):
        self.buffers = buffers or {}
        self.locations = {}
        self.lines = []
        self.visited = set()

    def load(self, path, stack=()):
        path = path.resolve()
        if path in stack:
            raise ValueError(
                "import cycle: " + " -> ".join(p.name for p in (*stack, path))
            )
        if path.suffix != ".brz":
            raise ValueError("expected a .brz file")
        if path in self.visited:
            return
        self.visited.add(path)
        text = (
            self.buffers[path]
            if path in self.buffers
            else path.read_text(encoding="utf-8-sig")
        )
        for i, line in enumerate(text.splitlines(), 1):
            m = re.fullmatch(r'import +"([^"]+)"\s*(?:#.*)?', line)
            if m:
                self.load(path.parent / m[1], (*stack, path))
            else:
                self.lines.append(line)
                self.locations[len(self.lines)] = (path, i)
        return "\n".join(self.lines)
