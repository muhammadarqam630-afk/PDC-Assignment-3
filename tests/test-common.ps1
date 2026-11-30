$ErrorActionPreference = 'Stop'
$script:Repo = Split-Path -Parent $PSScriptRoot
function Invoke-MpjTest([string]$Command) {
    $info = New-Object System.Diagnostics.ProcessStartInfo
    $info.FileName = $env:ComSpec
    $info.Arguments = "/d /c $Command"
    $info.WorkingDirectory = $script:Repo
    $info.UseShellExecute = $false
    $info.RedirectStandardOutput = $true
    $info.RedirectStandardError = $true
    $info.CreateNoWindow = $true
    $p = New-Object System.Diagnostics.Process
    $p.StartInfo = $info
    try {
        if (-not $p.Start()) { throw "Could not start: $Command" }
        $stdout = $p.StandardOutput.ReadToEndAsync()
        $stderr = $p.StandardError.ReadToEndAsync()
        if (-not $p.WaitForExit(120000)) {
            & taskkill.exe /PID $p.Id /T /F | Out-Host
            throw "Timed out: $Command"
        }
        $exitCode = $p.ExitCode
        if (-not $stdout.Wait(5000) -or -not $stderr.Wait(5000)) {
            throw "Output streams did not close: $Command"
        }
        $lines = @($stdout.Result -split '\r?\n')
        $errors = $stderr.Result
        if ($exitCode -ne 0 -or $errors -match 'Exception|Error:|fatal' -or ($lines -join "`n") -match 'Exception|not recognized|Could not find or load') {
            $lines | Out-Host
            $errors | Out-Host
            throw "Execution failed: $Command (exit $exitCode)"
        }
        return $lines
    } finally {
        $p.Dispose()
    }
}
function Assert-Line($Lines,[string]$Expected) {
    if (@($Lines | Where-Object { $_.Trim() -ceq $Expected }).Count -ne 1) {
        $Lines | Out-Host
        throw "Expected exactly one line: $Expected"
    }
}
