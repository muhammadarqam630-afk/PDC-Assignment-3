param([ValidateSet('multicore','niodev','native','hybdev')][string]$Device = 'multicore')
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$revision = & git rev-parse HEAD
if ($LASTEXITCODE -ne 0) { throw 'Cannot identify tested revision' }
$lines = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File tests/run-cross-device.ps1 -Device $Device 2>&1
$exitCode = $LASTEXITCODE
$lines | ForEach-Object { Write-Host $_ }
if ($exitCode -ne 0 -or -not ($lines -contains "PASS: all three applications ($Device)")) { throw "Regression failed: $Device" }
$path = "tests/evidence-$Device.md"
if (Test-Path $path) { throw "Evidence already exists: $path; review before replacing" }
$body = @("# Regression evidence: $Device", '', "UTC: $([DateTime]::UtcNow.ToString('o'))", "Tested revision: $revision", "Exit code: $exitCode", '', '~~~text') + @($lines | ForEach-Object { $_.ToString() }) + @('~~~')
[IO.File]::WriteAllLines((Join-Path (Get-Location).Path $path),[string[]]$body,(New-Object System.Text.UTF8Encoding($false)))
Write-Host "Saved $path. Review before committing."
