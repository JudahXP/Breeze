param([string]$MsysRoot = "C:\msys64")
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")
$env:Path = "$MsysRoot\clang64\bin;$MsysRoot\usr\bin;$env:Path"
New-Item -ItemType Directory -Force build | Out-Null
& clang --target=x86_64-w64-windows-gnu -O3 -Wno-override-module bootstrap/brz.ll runtime/breeze_rt.c -o build/bootstrap-brz.exe
if ($LASTEXITCODE) { throw "Could not compile the LLVM bootstrap. Check MSYS2 CLANG64." }
& .\build\bootstrap-brz.exe build compiler/main.brz -o brz.exe
if ($LASTEXITCODE) { throw "Breeze self-build failed" }
& .\brz.exe --version
if ($LASTEXITCODE) { throw "Could not launch brz.exe" }
