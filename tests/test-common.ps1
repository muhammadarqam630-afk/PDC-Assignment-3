$ErrorActionPreference = 'Stop'
$script:Repo = Split-Path -Parent $PSScriptRoot
function Invoke-MpjTest([string]$Command) {
    $out = [IO.Path]::GetTempFileName()
    $err = [IO.Path]::GetTempFileName()
    try {
        $p = Start-Process -FilePath $env:ComSpec -ArgumentList "/d /c $Command" -WorkingDirectory $script:Repo -RedirectStandardOutput $out -RedirectStandardError $err -PassThru -NoNewWindow
        if (-not $p.WaitForExit(120000)) {
            & taskkill.exe /PID $p.Id /T /F | Out-Host
            throw "Timed out: $Command"
        }
        $p.Refresh()
        $lines = @(Get-Content -LiteralPath $out)
        $errors = @(Get-Content -LiteralPath $err)
        if ($p.ExitCode -ne 0 -or ($errors -join "`n") -match 'Exception|Error:|fatal' -or ($lines -join "`n") -match 'Exception|not recognized|Could not find or load') {
            $lines | Out-Host; $errors | Out-Host
            throw "Execution failed: $Command (exit $($p.ExitCode))"
        }
        return $lines
    } finally {
        Remove-Item -LiteralPath $out,$err -ErrorAction SilentlyContinue
    }
}
function Assert-Line($Lines,[string]$Expected) {
    if (@($Lines | Where-Object { $_.Trim() -ceq $Expected }).Count -ne 1) {
        $Lines | Out-Host
        throw "Expected exactly one line: $Expected"
    }
}
