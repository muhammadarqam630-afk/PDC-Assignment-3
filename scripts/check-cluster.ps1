$ErrorActionPreference = 'Stop'
if (-not $env:MPJ_HOME) { throw 'Set MPJ_HOME first' }
$daemon = Join-Path $env:MPJ_HOME 'bin\mpjdaemon.bat'
if (-not (Test-Path -LiteralPath $daemon)) { throw 'Missing daemon launcher' }
& $daemon -status
if ($LASTEXITCODE -ne 0) { throw 'Daemon status command failed' }
Write-Host 'Review the daemon status above before running niodev or hybdev.'
Write-Host 'Local listening sockets on the default daemon port (40055):'
Get-NetTCPConnection -State Listen -LocalPort 40055 -ErrorAction SilentlyContinue | Format-Table LocalAddress,LocalPort,OwningProcess