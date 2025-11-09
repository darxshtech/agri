#!/bin/bash

echo "========================================"
echo "Starting AGRI.AI Application"
echo "========================================"
echo ""

# Check if models exist, if not retrain them
if [ ! -f "ML_MODEL/API/classifier.pkl" ]; then
    echo "Models not found. Retraining models..."
    cd ML_MODEL
    python retrain_models.py
    cd ..
    echo ""
fi

# Function to cleanup background processes on exit
cleanup() {
    echo ""
    echo "Stopping all services..."
    kill $CROP_PID $FERT_PID $REACT_PID 2>/dev/null
    echo "All services stopped."
    exit 0
}

# Trap CTRL+C and call cleanup
trap cleanup INT TERM

echo "Starting Crop Recommendation API on port 8000..."
cd ML_MODEL/API
python app.py &
CROP_PID=$!
cd ../..
sleep 2

echo "Starting Fertilizer Recommendation API on port 8001..."
cd ML_MODEL/FertAPI
python app.py &
FERT_PID=$!
cd ../..
sleep 2

echo "Starting React Frontend on port 3000..."
cd croprecommender
npm start &
REACT_PID=$!
cd ..

echo ""
echo "========================================"
echo "All services are running!"
echo "========================================"
echo ""
echo "Crop API:        http://127.0.0.1:8000"
echo "Fertilizer API:  http://127.0.0.1:8001"
echo "Frontend:        http://localhost:3000"
echo ""
echo "Press CTRL+C to stop all services..."
echo ""

# Wait for all background processes
wait
