#!/bin/bash

echo "========================================"
echo "Installing AGRI.AI Dependencies"
echo "========================================"
echo ""

echo "[1/3] Installing Python dependencies..."
pip install numpy scipy scikit-learn matplotlib pandas fastapi uvicorn
if [ $? -ne 0 ]; then
    echo "Error: Failed to install Python dependencies"
    exit 1
fi
echo ""

echo "[2/3] Training ML models..."
cd ML_MODEL
python retrain_models.py
if [ $? -ne 0 ]; then
    echo "Error: Failed to train models"
    cd ..
    exit 1
fi
cd ..
echo ""

echo "[3/3] Installing Node.js dependencies..."
cd croprecommender
npm install
if [ $? -ne 0 ]; then
    echo "Error: Failed to install Node.js dependencies"
    cd ..
    exit 1
fi
cd ..
echo ""

echo "========================================"
echo "Installation Complete!"
echo "========================================"
echo ""
echo "You can now run the application with:"
echo "  ./start.sh"
echo ""
