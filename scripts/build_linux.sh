#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p build
"${CC:-clang}" -O3 -Wno-override-module bootstrap/brz.ll runtime/breeze_rt.c -lm -o build/bootstrap-brz
./build/bootstrap-brz build compiler/main.brz -o brz
./brz --version
