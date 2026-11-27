@echo off
title LaunchGuard AI - Next.js Frontend
cd /d "%~dp0frontend"
echo [LaunchGuard AI] Checking frontend dependencies...
if not exist node_modules (
    echo [LaunchGuard AI] Installing npm dependencies...
    call npm install --legacy-peer-deps
)
echo [LaunchGuard AI] Launching Next.js frontend on http://localhost:3000 ...
call npm run dev
pause
