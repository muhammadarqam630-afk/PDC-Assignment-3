$ErrorActionPreference = 'Stop'
Push-Location (Split-Path -Parent $PSScriptRoot)
try {
    function Check-Git { & git @args; if ($LASTEXITCODE -ne 0) { throw 'Git command failed.' } }
    Check-Git fetch origin
    $branch = (Check-Git branch --show-current).Trim()
    if ($branch -ne 'arqam/assignment-3') { throw 'Unexpected submission branch.' }
    $local = (Check-Git rev-parse HEAD).Trim()
    $remote = (Check-Git rev-parse "origin/$branch").Trim()
    Write-Host "Branch: $branch"
    Write-Host "Total history: $(Check-Git rev-list --count HEAD)"
    Write-Host "Non-merge history: $(Check-Git rev-list --count --no-merges HEAD)"
    Check-Git shortlog -sn HEAD
    if ($local -ne $remote) { throw 'Remote and local HEAD differ.' }
    if (Check-Git status --porcelain) { throw 'Working tree is not clean.' }
    Write-Host 'PASS: clean synchronized branch.' -ForegroundColor Green
} finally { Pop-Location }
