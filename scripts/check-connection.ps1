# Read-only connectivity diagnostic for Samsung Tizen.
# No credentials or private addresses are stored.

param(
    [Parameter(Mandatory=$true)]
    [string]$TVAddress
)

$parsed = $null

if (-not [System.Net.IPAddress]::TryParse(
    $TVAddress, [ref]$parsed
)) {
    throw "Invalid IP address."
}

if ($parsed.AddressFamily -ne
    [System.Net.Sockets.AddressFamily]::InterNetwork) {
    throw "An IPv4 address is required."
}

Write-Host "=== TIZEN CONNECTIVITY CHECK ===" -ForegroundColor Cyan

$result = Test-NetConnection `
    -ComputerName $TVAddress `
    -Port 26101 `
    -WarningAction SilentlyContinue

if ($result.TcpTestSucceeded) {
    Write-Host "SDB TCP port reachable." -ForegroundColor Green
} else {
    Write-Host "SDB TCP port unreachable." -ForegroundColor Yellow
}

$sdb = "C:\tizen-studio\tools\sdb.exe"

if (Test-Path $sdb) {
    Write-Host "SDB executable found." -ForegroundColor Green
    & $sdb version
} else {
    Write-Host "SDB executable not found." -ForegroundColor Yellow
}
