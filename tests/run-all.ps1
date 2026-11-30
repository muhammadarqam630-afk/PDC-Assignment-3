. "$PSScriptRoot/test-common.ps1"
Invoke-MpjTest 'scripts\compile-java.bat' | Out-Host
foreach ($test in 'test-hello.ps1','test-runtime.ps1','test-pingpong.ps1','test-scatter-gather.ps1') {
    & (Join-Path $PSScriptRoot $test)
}
Write-Host 'PASS: all four automated test groups' -ForegroundColor Green
