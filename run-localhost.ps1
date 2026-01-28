# Runs this static site on http://localhost:<port>
# Usage (PowerShell, from this folder):
#   .\run-localhost.ps1
#   .\run-localhost.ps1 -Port 5173
#
# If PowerShell blocks scripts, run this once in the same terminal, then rerun:
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

param(
  [int]$Port = 8000
)

$ErrorActionPreference = 'Stop'

Set-Location -LiteralPath $PSScriptRoot

if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'index.html'))) {
  throw "Couldn't find index.html in $PSScriptRoot. Put this script next to index.html."
}

$pythonCmd =
  if (Get-Command py -ErrorAction SilentlyContinue) { 'py' }
  elseif (Get-Command python -ErrorAction SilentlyContinue) { 'python' }
  elseif (Get-Command python3 -ErrorAction SilentlyContinue) { 'python3' }
  else { $null }

if (-not $pythonCmd) {
  throw "Python not found. Install Python 3, then rerun. (Windows: https://www.python.org/downloads/)"
}

Write-Host "Serving from: $PSScriptRoot" -ForegroundColor Cyan
Write-Host "Local URL:     http://localhost:$Port/" -ForegroundColor Green
Write-Host "Stop server:   Ctrl+C" -ForegroundColor Yellow

Start-Process "http://localhost:$Port/"

& $pythonCmd -m http.server $Port --bind 127.0.0.1

