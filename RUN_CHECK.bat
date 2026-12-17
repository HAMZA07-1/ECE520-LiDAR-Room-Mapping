@echo off
rem Double-click to run the full demo health check. Log: build\demo_check.log
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0demo_check.ps1"
echo.
pause
