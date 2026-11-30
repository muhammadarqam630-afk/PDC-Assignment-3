$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$documents = @(Get-Item (Join-Path $root 'README.md')) + @(Get-ChildItem (Join-Path $root 'docs') -Filter '*.md' -Recurse -File)
$missing = @(); $count = 0
foreach ($doc in $documents) {
  $inFence = $false
  foreach ($line in (Get-Content -LiteralPath $doc.FullName)) {
    if ($line -match '^\s*(```|~~~)') { $inFence = -not $inFence; continue }
    if ($inFence) { continue }
    foreach ($m in [regex]::Matches($line, '\[[^\]]*\]\((?<target>[^)\s]+)\)')) {
      $target = $m.Groups['target'].Value.Trim('<','>')
      if ($target -match '^(#|/|[A-Za-z][A-Za-z0-9+.-]*:)') { continue }
      $target = [uri]::UnescapeDataString(($target -split '#',2)[0])
      if (-not $target) { continue }
      $count++
      if (-not (Test-Path -LiteralPath (Join-Path $doc.DirectoryName $target))) { $missing += "$($doc.Name): $target" }
    }
  }
}
if ($missing.Count) { $missing | Write-Host; throw 'Broken relative documentation links found' }
Write-Host "PASS: $count relative inline Markdown links checked." -ForegroundColor Green
