param([string]$MsysRoot = "C:\msys64", [string]$Prefix = "$HOME\.breeze")
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$bin = Join-Path $Prefix "bin"
$extensions = Join-Path $HOME ".vscode\extensions"
New-Item -ItemType Directory -Force $bin,$extensions | Out-Null
Push-Location $root
try {
    & "$PSScriptRoot\build_windows.ps1" -MsysRoot $MsysRoot
    Copy-Item brz.exe $bin -Force
    Copy-Item runtime,std,vscode-breeze $Prefix -Recurse -Force
    Copy-Item examples,tests $bin -Recurse -Force
    Copy-Item vscode-breeze $extensions -Recurse -Force
    $oldPath = [Environment]::GetEnvironmentVariable("Path","User")
    $entries = @($bin,"$MsysRoot\clang64\bin","$MsysRoot\usr\bin") + ($oldPath -split ";")
    $newPath = ($entries | Where-Object { $_ } | Select-Object -Unique) -join ";"
    [Environment]::SetEnvironmentVariable("Path",$newPath,"User")
    $env:Path = "$bin;$env:Path"
    & "$bin\brz.exe" --version
    Write-Host "Installed in $Prefix. Restart your terminal and reload VS Code."
} finally { Pop-Location }
