@echo off
echo ========================================
echo Starting AGRI.AI Application
echo ========================================
echo.

REM Check if models exist, if not retrain them
if not exist "ML_MODEL\API\classifier.pkl" (
    echo Models not found. Retraining models...
    cd ML_MODEL
    python retrain_models.py
    cd ..
    echo.
)

echo Starting Crop Recommendation API on port 8000...
start "Crop API" cmd /k "cd ML_MODEL\API && python app.py"
timeout /t 3 /nobreak >nul

echo Starting Fertilizer Recommendation API on port 8001...
start "Fertilizer API" cmd /k "cd ML_MODEL\FertAPI && python app.py"
timeout /t 3 /nobreak >nul

echo Starting React Frontend on port 3000...
start "React App" cmd /k "cd croprecommender && npm start"

echo.
echo ========================================
echo All services are starting...
echo ========================================
echo.
echo Crop API:        http://127.0.0.1:8000
echo Fertilizer API:  http://127.0.0.1:8001
echo Frontend:        http://localhost:3000
echo.
echo Press any key to stop all services...
pause >nul

echo.
echo Stopping all services...
taskkill /FI "WindowTitle eq Crop API*" /T /F >nul 2>&1
taskkill /FI "WindowTitle eq Fertilizer API*" /T /F >nul 2>&1
taskkill /FI "WindowTitle eq React App*" /T /F >nul 2>&1

echo All services stopped.
