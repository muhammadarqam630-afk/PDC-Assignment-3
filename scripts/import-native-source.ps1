$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
if (-not $env:MPJ_HOME) { throw 'Set MPJ_HOME first' }
$src = Join-Path $env:MPJ_HOME 'src\mpjdev\natmpjdev\lib'
$dst = Join-Path $root 'native\source'
$names = @('Comm','Group','Intercomm','Intracomm','NativeRecvRequest','NativeSendRequest')
$files = @('CMakeLists.txt','mpjdev_natmpjdev_shared.h')
foreach ($n in $names) { $files += "mpjdev_natmpjdev_$n.c"; $files += "mpjdev_natmpjdev_$n.h" }
foreach ($f in $files) { if (-not (Test-Path (Join-Path $src $f) -PathType Leaf)) { throw "Missing source: $f" } }
New-Item -ItemType Directory -Path $dst -Force | Out-Null
foreach ($f in $files) {
 $a = Join-Path $src $f; $b = Join-Path $dst $f
 if (Test-Path $b) { if ((Get-FileHash $a).Hash -ne (Get-FileHash $b).Hash) { throw "Different local file: $b" } }
 else { Copy-Item -LiteralPath $a -Destination $b }
}
Write-Host 'Verified all 14 native build inputs.'