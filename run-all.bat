@echo off
title LaunchGuard AI - Platform Launcher
echo =====================================================================
echo  Launching LaunchGuard AI: Full-Stack Pre-Launch Security Platform
echo =====================================================================
start "LaunchGuard Backend API" "%~dp0run-backend.bat"
start "LaunchGuard Next.js Frontend" "%~dp0run-frontend.bat"
echo.
echo Both services have been launched in separate terminal windows!
echo Backend Swagger API:  http://localhost:8000/docs
echo Frontend Web UI:      http://localhost:3000
echo.
pause
