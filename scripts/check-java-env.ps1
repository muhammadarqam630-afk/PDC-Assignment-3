$ErrorActionPreference = 'Stop'
if (-not $env:JAVA_HOME -or -not $env:MPJ_HOME) { throw 'Set JAVA_HOME and MPJ_HOME first.' }
foreach ($p in @((Join-Path $env:JAVA_HOME 'bin\java.exe'),(Join-Path $env:JAVA_HOME 'bin\javac.exe'),(Join-Path $env:MPJ_HOME 'lib\mpj.jar'),(Join-Path $env:MPJ_HOME 'bin\mpjrun.bat'))) {
 if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing: $p" }
 Write-Host "Found: $p"
}
foreach ($name in @('java.exe','javac.exe')) {
 $command = Get-Command $name -ErrorAction Stop
 $expected = Join-Path $env:JAVA_HOME "bin\$name"
 if ($command.Source -ne $expected) { Write-Warning "$name on PATH differs from JAVA_HOME: $($command.Source)" }
 & $command.Source -version
 if ($LASTEXITCODE -ne 0) { throw "$name version check failed" }
}
Write-Host 'PASS: Java and MPJ files found.' -ForegroundColor Green