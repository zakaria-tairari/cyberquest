@echo off
title CyberQuest AI

echo.
echo  ==========================================
echo   CYBERQUEST AI — RPG CYBER TRAINING
echo  ==========================================
echo.

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js v22.5 or later is required.
    echo         Download it from https://nodejs.org
    pause
    exit /b 1
)

node -e "const [major,minor]=process.versions.node.split('.').map(Number); if (major < 22 || (major === 22 && minor < 5)) process.exit(1)"
if %errorlevel% neq 0 (
    echo [ERROR] Node.js v22.5 or later is required. Current version:
    node --version
    pause
    exit /b 1
)

if not exist "node_modules" (
    echo [SETUP] Installing dependencies...
    npm install
    if errorlevel 1 exit /b 1
)

if not exist "data" mkdir data
if "%PORT%"=="" set PORT=3000

echo [OK] Starting CyberQuest AI on http://localhost:%PORT%
echo [OK] Press Ctrl+C to stop.
start "" "http://localhost:%PORT%"
node server.js
pause
