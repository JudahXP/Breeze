#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
bootstrap/build.sh
for stage in brz-stage2 brz-stage3; do
  echo "Testing $stage"
  export BRZ="$PWD/$stage"
  python3 tests/test.py
  python3 tests/test03.py
  python3 tests/test04.py
  python3 tests/test05.py
  python3 tests/test06.py
  python3 tests/network06.py
  python3 tests/test07.py
  python3 tests/test08.py
  bash tests/unity.sh
done
./brz test
python3 tests/benchmark.py
