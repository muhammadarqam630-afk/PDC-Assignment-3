. "$PSScriptRoot/test-common.ps1"
$lines = Invoke-MpjTest 'scripts\run-pingpong.bat multicore'
foreach ($n in 0..9) {
    $next = $n + 1
    Assert-Line $lines "Process 0 sends: $n"
    Assert-Line $lines "Process 1 receives: $n"
    Assert-Line $lines "Process 1 sends: $next"
    Assert-Line $lines "Process 0 receives: $next"
}
foreach ($rank in 0..1) { Assert-Line $lines "Process $rank finished with counter: 10" }
foreach ($count in 1,4) {
    $lines = Invoke-MpjTest "scripts\run-mpj.bat $count multicore PingPong"
    Assert-Line $lines 'Error: Exactly two processes required.'
}
Write-Host 'PASS: PingPong exchanges and invalid process counts' -ForegroundColor Green
