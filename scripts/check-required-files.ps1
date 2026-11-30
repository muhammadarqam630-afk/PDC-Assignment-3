$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$required = @('README.md','cluster/machines','docs/question-1.md','docs/question-2.md','docs/question-3.md','docs/question-4.md','docs/eclipse-portability.md','scripts/compile-java.bat','scripts/build-native.ps1','scripts/import-native-source.ps1','tests/run-all.ps1','tests/run-cross-device.ps1','tests/evidence-multicore.md','tests/evidence-niodev.md','tests/evidence-native.md','tests/evidence-hybdev.md')
foreach ($name in @('HelloMPJ','HeapDemo','ArgumentDemo','PingPong','ScatterGather')) { $required += "workspace/PDC_Assignment3/src/$name.java" }
$missing = @($required | Where-Object { -not (Test-Path -LiteralPath (Join-Path $root $_) -PathType Leaf) })
if ($missing.Count) { throw ('Missing files: ' + ($missing -join ', ')) }
Write-Host "PASS: $($required.Count) required repository files found." -ForegroundColor Green
