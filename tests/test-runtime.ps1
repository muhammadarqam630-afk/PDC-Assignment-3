. "$PSScriptRoot/test-common.ps1"
$lines = Invoke-MpjTest 'scripts\run-arguments.bat'
foreach ($rank in 0..3) {
    foreach ($case in @(@{Base=100;Multiplier=5},@{Base=20;Multiplier=3})) {
        $b = $case.Base; $m = $case.Multiplier; $r = ($b + $rank) * $m
        Assert-Line $lines "Rank: $rank | Size: 4 | Base: $b | Multiplier: $m | Result: $r"
    }
}
Assert-Line $lines 'Please provide two numbers.'
$lines = Invoke-MpjTest 'scripts\run-heap.bat'
foreach ($rank in 0..3) {
    $pattern = '^Rank: ' + $rank + ' \| Allocated Heap: (\d+) MB \| Maximum Heap: (\d+) MB$'
    $values = @(foreach ($line in $lines) { if ($line.Trim() -match $pattern) { [int]$Matches[2] } })
    if ($values.Count -ne 2 -or $values[0] -lt 450 -or $values[0] -gt 512 -or $values[1] -lt 900 -or $values[1] -gt 1024) { $lines | Out-Host; throw "Unexpected heap limits for rank $rank" }
}
Write-Host 'PASS: arguments and heap configurations' -ForegroundColor Green
