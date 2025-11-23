@echo off
REM Start script for Windows
REM This script starts both the Rails backend and Angular frontend servers

echo Starting Restaurant App...

REM Get the directory where the script is located
cd /d "%~dp0"

REM Create a directory for PID files
if not exist "tmp\pids" mkdir tmp\pids

REM Check if servers are already running
netstat -ano | findstr :3010 >nul 2>&1
if %errorlevel% == 0 (
    echo Warning: Port 3010 (Rails) is already in use
)

netstat -ano | findstr :3011 >nul 2>&1
if %errorlevel% == 0 (
    echo Warning: Port 3011 (Angular) is already in use
)

REM Start Rails backend server
echo Starting Rails backend on port 3010...
cd backend
start "Rails Server" /min cmd /c "bundle exec rails server -p 3010 > ..\tmp\rails.log 2>&1"
cd ..

REM Wait a moment for Rails to start
timeout /t 3 /nobreak >nul

REM Start Angular frontend server
echo Starting Angular frontend on port 3011...
cd frontend
start "Angular Server" /min cmd /c "npm start -- --port 3011 > ..\tmp\angular.log 2>&1"
cd ..

REM Wait for servers to be ready
echo Waiting for servers to start...
timeout /t 5 /nobreak >nul

REM Open browser
echo Opening browser at http://localhost:3011...
timeout /t 2 /nobreak >nul
start http://localhost:3011

echo.
echo Servers started!
echo Rails backend: http://localhost:3010
echo Angular frontend: http://localhost:3011
echo To stop the servers, run: stop.bat
echo Logs are available in: tmp\rails.log and tmp\angular.log
echo.
pause

