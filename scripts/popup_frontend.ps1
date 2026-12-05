# ====================================================================
# NEUROSONIC FRONTEND STARTUP
# Hap nje dritare te re PowerShell per Frontend Server
# ====================================================================

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$ProjectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$PythonExe = Join-Path $ProjectRoot ".venv\Scripts\python.exe"
if (-not (Test-Path $PythonExe)) {
    $PythonExe = (Get-Command python -ErrorAction Stop).Source
}
$port = 5500

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  NEUROSONIC FRONTEND - Duke u nisur..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Frontend Server: http://localhost:$port" -ForegroundColor Green
Write-Host "Dashboard (recommended): http://localhost:8000/neurosonic_dashboard.html" -ForegroundColor Green
Write-Host "Dashboard (frontend):    http://localhost:$port/neurosonic_dashboard.html" -ForegroundColor DarkGray
Write-Host ""

# Shko ne projekt
Set-Location $ProjectRoot

# Nise Python HTTP server per frontend
Write-Host "🚀 Duke nisur Frontend Server..." -ForegroundColor Green
$env:PYTHONUTF8 = "1"
& $PythonExe -m http.server $port --bind 0.0.0.0

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Gabim! Frontend server nuk u nis." -ForegroundColor Red
    Write-Host "Shtypni ENTER per te mbyllur..." -ForegroundColor Yellow
    Read-Host
}

