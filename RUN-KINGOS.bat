@echo off
chcp 65001 >nul
title KINGOS Windows Shell
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  start "KINGOS Local Server" /min py -m http.server 8080
  timeout /t 2 /nobreak >nul
  start "" http://localhost:8080
  exit /b
)
where python >nul 2>nul
if %errorlevel%==0 (
  start "KINGOS Local Server" /min python -m http.server 8080
  timeout /t 2 /nobreak >nul
  start "" http://localhost:8080
  exit /b
)
echo Python 3 is required. Install it from https://www.python.org/downloads/
pause
