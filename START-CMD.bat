@echo off
chcp 65001 >nul
title Nur Islam - Local Server
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8000
    py -m http.server 8000
    goto :end
)

where python >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8000
    python -m http.server 8000
    goto :end
)

echo Python was not found.
echo Install Python 3, then run this file again.
pause

:end
