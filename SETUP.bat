@echo off
echo ========================================
echo  Lecture Navigator - Automatic Setup
echo ========================================
echo.
echo This will install all dependencies...
echo Please wait, this may take 5-10 minutes.
echo.
pause

echo.
echo [1/4] Setting up Backend Python environment...
cd backend
python -m venv .venv
call .venv\Scripts\activate
pip install -r requirements.txt
cd ..

echo.
echo [2/4] Setting up Frontend Node environment...
cd frontend1
call npm install
cd ..

echo.
echo [3/4] Checking for .env file...
if not exist "backend\.env" (
    echo WARNING: backend\.env file not found!
    echo Please copy backend\.env.example to backend\.env
    echo and add your API keys before running the app.
    echo.
)

echo.
echo ========================================
echo  Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Edit backend\.env file with your API keys
echo 2. Double-click RUN.bat to start the application
echo.
pause
