"""ASCII scanner for the shared MiniTokenizer fixture."""
import re
import sys
from pathlib import Path

source = Path(sys.argv[1]).read_bytes()
scanner = re.compile(rb'#[^\n]*|[\t-\r ]+|(?P<word>[a-zA-Z_][a-zA-Z_0-9]*)|'
                     rb'(?P<integer>[0-9]+)|(?P<string>"(?:\\.|[^"\\])*")|(?P<symbol>.)')
tokens = [m.lastgroup.encode() + b' ' + m[0] for m in scanner.finditer(source) if m.lastgroup]
if '--count' in sys.argv:
    print(len(tokens))
else:
    sys.stdout.buffer.write(b'\n'.join(tokens) + b'\n')
