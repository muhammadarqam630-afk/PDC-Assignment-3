$ErrorActionPreference = 'Stop'
$ports = 8000,8002,8004,8006
foreach ($port in $ports) {
    $listeners = @(Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue)
    if ($listeners.Count -eq 0) { Write-Host "Port ${port}: no listener found"; continue }
    foreach ($listener in $listeners) {
        $owner = Get-Process -Id $listener.OwningProcess -ErrorAction SilentlyContinue
        Write-Host "Port $port : $($listener.LocalAddress), PID $($listener.OwningProcess), $($owner.ProcessName)"
    }
}
