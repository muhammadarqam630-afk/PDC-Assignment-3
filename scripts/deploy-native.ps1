$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
if (-not $env:MPJ_HOME) { throw 'Set MPJ_HOME first' }
$src = Join-Path $root 'native\nativempjdev\x64\Release\nativempjdev.dll'
$dst = Join-Path $env:MPJ_HOME 'lib\nativempjdev.dll'
if (-not (Test-Path $src -PathType Leaf)) { throw 'Build Release x64 in Visual Studio first.' }
if (Test-Path $dst) {
 if ((Get-FileHash $src).Hash -eq (Get-FileHash $dst).Hash) { Write-Host 'DLL already deployed and verified.'; return }
 $backup = "$dst.$([DateTime]::Now.ToString('yyyyMMddHHmmssfff')).backup"
 Copy-Item -LiteralPath $dst -Destination $backup
}
Copy-Item -LiteralPath $src -Destination $dst -Force
if ((Get-FileHash $src).Hash -ne (Get-FileHash $dst).Hash) { throw 'Deployment hash mismatch' }
Write-Host 'DLL deployed and SHA256 verified.'