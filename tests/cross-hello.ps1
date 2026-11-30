param([ValidateSet('multicore','niodev','native','hybdev')][string]$Device = 'multicore')
. "$PSScriptRoot/test-common.ps1"
$lines = Invoke-MpjTest "scripts\run-mpj.bat 4 $Device HelloMPJ"
foreach ($rank in 0..3) {
    $result = ($rank + 10) * 2
    Assert-Line $lines "Rank: $rank | Total processes: 4 | Result: $result"
}
Write-Host "PASS: hello ($Device)" -ForegroundColor Green
