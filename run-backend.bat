@echo off
title LaunchGuard AI - Backend API
cd /d "%~dp0backend"
set PYTHONPATH=%~dp0backend
echo [LaunchGuard AI] Starting FastAPI backend on http://localhost:8000 ...
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
pause
