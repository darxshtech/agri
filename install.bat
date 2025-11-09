@echo off
echo ========================================
echo Installing AGRI.AI Dependencies
echo ========================================
echo.

echo [1/3] Installing Python dependencies...
pip install numpy scipy scikit-learn matplotlib pandas fastapi uvicorn
if %errorlevel% neq 0 (
    echo Error: Failed to install Python dependencies
    pause
    exit /b 1
)
echo.

echo [2/3] Training ML models...
cd ML_MODEL
python retrain_models.py
if %errorlevel% neq 0 (
    echo Error: Failed to train models
    cd ..
    pause
    exit /b 1
)
cd ..
echo.

echo [3/3] Installing Node.js dependencies...
cd croprecommender
call npm install
if %errorlevel% neq 0 (
    echo Error: Failed to install Node.js dependencies
    cd ..
    pause
    exit /b 1
)
cd ..
echo.

echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo You can now run the application with:
echo   start.bat
echo.
pause
