$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
& "$PSScriptRoot\check-native-env.ps1"
& "$PSScriptRoot\import-native-source.ps1"
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
if (-not (Test-Path $vswhere)) { throw 'Visual Studio Installer not found.' }
$msbuild = & $vswhere -latest -products '*' -requires Microsoft.Component.MSBuild Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find 'MSBuild\**\Bin\MSBuild.exe' | Select-Object -First 1
if (-not $msbuild) { throw 'MSBuild with C++ tools not found.' }
$project = Join-Path $root 'native\nativempjdev\nativempjdev.vcxproj'
$solutionDir = (Split-Path $project -Parent) + '\'
& $msbuild $project '/t:Rebuild' '/p:Configuration=Release' '/p:Platform=x64' "/p:SolutionDir=$solutionDir" '/m'
if ($LASTEXITCODE -ne 0) { throw "MSBuild failed: $LASTEXITCODE" }
$dll = Join-Path $solutionDir 'x64\Release\nativempjdev.dll'
if (-not (Test-Path $dll -PathType Leaf)) { throw "Expected DLL missing: $dll" }
Get-FileHash -Algorithm SHA256 $dll
Write-Host 'Native DLL build verified.' -ForegroundColor Green