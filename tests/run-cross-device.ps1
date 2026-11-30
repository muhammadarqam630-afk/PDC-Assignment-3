param([ValidateSet('multicore','niodev','native','hybdev')][string]$Device = 'multicore')
. "$PSScriptRoot/test-common.ps1"
Invoke-MpjTest 'scripts\compile-java.bat' | Out-Null
foreach ($name in 'hello','pingpong','scatter-gather') {
    & "$PSScriptRoot/cross-$name.ps1" -Device $Device
}
Write-Host "PASS: all three applications ($Device)" -ForegroundColor Green
