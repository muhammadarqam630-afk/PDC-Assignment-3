. "$PSScriptRoot/test-common.ps1"
$lines = Invoke-MpjTest 'scripts\run-scatter-gather.bat multicore'
Assert-Line $lines ('Original Array: [' + ((1..16) -join ', ') + ']')
foreach ($rank in 0..3) {
    $start = $rank * 4 + 1
    $inputValues = $start..($start+3)
    $outputValues = @($inputValues | ForEach-Object { $_ * 2 })
    Assert-Line $lines "Rank $rank received: [$($inputValues -join ', ')]"
    Assert-Line $lines "Rank $rank doubled: [$($outputValues -join ', ')]"
}
Assert-Line $lines ('Final Gathered Array: [' + ((1..16 | ForEach-Object { $_ * 2 }) -join ', ') + ']')
foreach ($count in 2,8) {
    $lines = Invoke-MpjTest "scripts\run-mpj.bat $count multicore ScatterGather"
    Assert-Line $lines 'Error: Exactly four processes required.'
}
Write-Host 'PASS: Scatter Gather data and invalid process counts' -ForegroundColor Green
