$ErrorActionPreference = 'Stop'
if (-not $env:MPJ_HOME) { throw 'MPJ_HOME is not configured.' }
$root = Split-Path -Parent $PSScriptRoot
$built = Join-Path $root 'native\nativempjdev\x64\Release\nativempjdev.dll'
$deployed = Join-Path $env:MPJ_HOME 'lib\nativempjdev.dll'
$a = (Get-FileHash -LiteralPath $built -Algorithm SHA256).Hash
$b = (Get-FileHash -LiteralPath $deployed -Algorithm SHA256).Hash
Write-Host "Built:    $a"
Write-Host "Deployed: $b"
if ($a -ne $b) { throw 'DLL checksums differ.' }
Write-Host 'PASS: DLL checksums match.' -ForegroundColor Green
