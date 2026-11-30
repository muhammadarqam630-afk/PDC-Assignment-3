$ErrorActionPreference = 'Stop'
foreach ($v in @('JAVA_HOME','MPJ_HOME','MSMPI_INC','MSMPI_LIB64')) {
 $value = [Environment]::GetEnvironmentVariable($v)
 if (-not $value -or -not (Test-Path $value)) { throw "Missing environment directory: $v" }
 Write-Host "$v = $value"
}
foreach ($p in @((Join-Path $env:JAVA_HOME 'include\jni.h'),(Join-Path $env:JAVA_HOME 'include\win32\jni_md.h'),(Join-Path $env:MSMPI_INC 'mpi.h'),(Join-Path $env:MSMPI_LIB64 'msmpi.lib'),(Join-Path $env:MPJ_HOME 'lib\mpj.jar'))) {
 if (-not (Test-Path $p -PathType Leaf)) { throw "Missing $p" }
 Write-Host "Found $p"
}
Get-Command mpiexec.exe -ErrorAction Stop | Select-Object -ExpandProperty Source
Write-Host 'Native build prerequisites found.'