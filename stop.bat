@echo off
REM Stop script for Windows
REM This script stops both the Rails backend and Angular frontend servers

echo Stopping Restaurant App...

REM Get the directory where the script is located
cd /d "%~dp0"

REM Kill processes on port 3010 (Rails)
echo Stopping Rails server on port 3010...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :3010 ^| findstr LISTENING') do (
    taskkill /F /PID %%a >nul 2>&1
    if %%a neq "" (
        echo Killed process %%a on port 3010
    )
)

REM Kill processes on port 3011 (Angular)
echo Stopping Angular server on port 3011...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :3011 ^| findstr LISTENING') do (
    taskkill /F /PID %%a >nul 2>&1
    if %%a neq "" (
        echo Killed process %%a on port 3011
    )
)

REM Also try to kill node and ruby processes that might be related
REM (This is a fallback - be careful as it might kill other node/ruby processes)
echo Checking for remaining processes...
tasklist /FI "IMAGENAME eq node.exe" 2>nul | find /I /N "node.exe">nul
if "%ERRORLEVEL%"=="0" (
    echo Note: There may be other Node.js processes running
)

tasklist /FI "IMAGENAME eq ruby.exe" 2>nul | find /I /N "ruby.exe">nul
if "%ERRORLEVEL%"=="0" (
    echo Note: There may be other Ruby processes running
)

echo.
echo Servers stopped!
echo.
pause

