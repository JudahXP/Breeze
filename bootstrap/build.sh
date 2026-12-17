#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
clang -Wno-override-module -O3 bootstrap/seed06.ll runtime/breeze_rt.c -lm -o brz-stage0
./brz-stage0 build compiler/main.brz -o brz-stage1
./brz-stage1 build compiler/main.brz -o brz-stage2
./brz-stage2 build compiler/main.brz -o brz-stage3
cmp brz-stage2.ll brz-stage3.ll
cmp brz-stage2 brz-stage3
shasum -a 256 brz-stage2 brz-stage3
mkdir -p build
cp brz-stage3 build/verified-brz
mv build/verified-brz brz
sed '/^target /d' brz-stage3.ll > bootstrap/brz.ll
