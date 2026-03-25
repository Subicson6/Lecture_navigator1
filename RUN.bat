@echo off
echo ========================================
echo  Lecture Navigator - Starting App
echo ========================================
echo.

REM Check if setup was done
if not exist "backend\.venv" (
    echo ERROR: Backend not set up!
    echo Please run SETUP.bat first.
    echo.
    pause
    exit
)

if not exist "frontend1\node_modules" (
    echo ERROR: Frontend not set up!
    echo Please run SETUP.bat first.
    echo.
    pause
    exit
)

if not exist "backend\.env" (
    echo ERROR: backend\.env file not found!
    echo Please copy backend\.env.example to backend\.env
    echo and add your API keys.
    echo.
    pause
    exit
)

echo Starting Backend Server...
start "Backend Server" cmd /k "cd backend && .venv\Scripts\activate && uvicorn app.main:app --reload"

echo Waiting for backend to start...
timeout /t 5 /nobreak > nul

echo Starting Frontend Server...
start "Frontend Server" cmd /k "cd frontend1 && npm run dev"

echo.
echo ========================================
echo  Application Started!
echo ========================================
echo.
echo Backend:  http://127.0.0.1:8000
echo Frontend: http://localhost:5173
echo.
echo Two windows will open - DO NOT CLOSE THEM
echo Close this window when you're done using the app
echo.
pause

echo.
echo Stopping servers...
taskkill /FI "WindowTitle eq Backend Server*" /T /F > nul 2>&1
taskkill /FI "WindowTitle eq Frontend Server*" /T /F > nul 2>&1
echo Servers stopped.
