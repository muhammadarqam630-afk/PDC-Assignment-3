$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
foreach ($name in @('HelloMPJ','HeapDemo','ArgumentDemo','PingPong','ScatterGather')) {
 $p = Join-Path $root "workspace\PDC_Assignment3\src\$name.java"
 if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing: $p" }
 if (-not (Select-String -LiteralPath $p -Pattern "\bclass\s+$name\b" -Quiet)) { throw "Expected class missing in $p" }
 Write-Host "Found: $name.java"
}
$machine = Join-Path $root 'cluster\machines'
if (-not (Test-Path -LiteralPath $machine -PathType Leaf)) { throw 'Missing machines file' }
$hosts = @(Get-Content -LiteralPath $machine | ForEach-Object { $_.Trim() } | Where-Object { $_ -and -not $_.StartsWith('#') })
if ($hosts.Count -eq 0) { throw 'Machines file is empty' }
Write-Host "Configured hosts: $($hosts -join ', ')"
Write-Host 'PASS: Project source and machine configuration found.' -ForegroundColor Green