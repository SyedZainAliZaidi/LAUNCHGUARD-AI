# LaunchGuard AI Platform Runner
$rootDir = $PSScriptRoot

Write-Host "=====================================================================" -ForegroundColor Cyan
Write-Host " Launching LaunchGuard AI Security Platform" -ForegroundColor Green
Write-Host "=====================================================================" -ForegroundColor Cyan

# 1. Start Backend in separate window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$rootDir\backend'; `$env:PYTHONPATH='$rootDir\backend'; Write-Host 'Starting FastAPI Backend on http://localhost:8000...' -ForegroundColor Green; python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"

# 2. Start Frontend in separate window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$rootDir\frontend'; if (-not (Test-Path 'node_modules')) { Write-Host 'Installing frontend dependencies...' -ForegroundColor Yellow; npm install --legacy-peer-deps }; Write-Host 'Starting Next.js Frontend on http://localhost:3000...' -ForegroundColor Green; npm run dev"

Write-Host "`nLaunchGuard AI processes started in new windows:" -ForegroundColor Cyan
Write-Host "  * Backend Swagger API: http://localhost:8000/docs" -ForegroundColor Yellow
Write-Host "  * Frontend Web UI:     http://localhost:3000" -ForegroundColor Yellow
