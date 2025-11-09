# AGRI.AI - Setup and Installation Guide

This guide provides step-by-step instructions to set up and run the AGRI.AI project on your local machine.

## Prerequisites

Before you begin, ensure you have the following installed:
- **Python 3.8+** (tested with Python 3.14)
- **Node.js 14+** (tested with Node.js v22.21.0)
- **npm** (comes with Node.js)

## Project Structure

```
AGRI.AI/
├── croprecommender/          # React frontend application
├── ML_MODEL/
│   ├── API/                  # Crop Recommendation API
│   ├── FertAPI/              # Fertilizer Recommendation API
│   ├── dataset.csv           # Crop recommendation dataset
│   └── retrain_models.py     # Script to retrain ML models
└── README.md
```

## Quick Start (Recommended)

### One-Command Installation and Setup

**For Windows:**
```bash
install.bat
```

**For Linux/Mac:**
```bash
chmod +x install.sh start.sh
./install.sh
```

This will automatically:
1. Install all Python dependencies
2. Train the ML models
3. Install all Node.js dependencies

## Manual Installation Steps (Alternative)

If you prefer to install manually or the automated script fails:

### 1. Install Python Dependencies

The project uses FastAPI for the backend APIs. Install the required packages:

```bash
cd ML_MODEL/API
pip install numpy scipy scikit-learn matplotlib pandas fastapi uvicorn
```

**Note for Windows users:** The original `requirements.txt` includes `uvloop` and `httptools` which are Unix-only packages. These are optional performance enhancements and not required for the application to run on Windows.

### 2. Retrain ML Models

Due to scikit-learn version compatibility issues, you need to retrain the models with your current version:

```bash
cd ML_MODEL
python retrain_models.py
```

This script will:
- Load the crop recommendation dataset
- Train a Decision Tree classifier for crop prediction
- Create a fertilizer dataset (if not present)
- Train a Decision Tree classifier for fertilizer prediction
- Save both models as `.pkl` files

Expected output:
```
Retraining Crop Recommendation Model...
Crop model trained! Accuracy: 0.9864
Model saved to ./API/classifier.pkl

Retraining Fertilizer Recommendation Model...
Fertilizer model trained! Accuracy: 0.xxxx
Model saved to ./FertAPI/Fertclassifier.pkl

Model retraining complete!
```

### 3. Install Frontend Dependencies

Navigate to the React application directory and install dependencies:

```bash
cd croprecommender
npm install
```

This will install all required packages including React, React Scripts, and Tailwind CSS.

## Running the Application

### One-Command Start (Recommended)

**For Windows:**
```bash
.\start.bat
```

**For Linux/Mac:**
```bash
./start.sh
```

This single command will:
- Start the Crop Recommendation API on port 8000
- Start the Fertilizer Recommendation API on port 8001
- Start the React Frontend on port 3000
- Open the application in your browser

**To stop all services:**
- **Windows:** Press any key in the terminal
- **Linux/Mac:** Press CTRL+C

### Manual Start (Alternative)

If you prefer to run services manually, open three terminal windows:

#### Terminal 1: Start Crop Recommendation API

```bash
cd ML_MODEL/API
python app.py
```

The API will start on **http://127.0.0.1:8000**

#### Terminal 2: Start Fertilizer Recommendation API

```bash
cd ML_MODEL/FertAPI
python app.py
```

The API will start on **http://127.0.0.1:8001**

#### Terminal 3: Start React Frontend

```bash
cd croprecommender
npm start
```

The application will automatically open in your browser at **http://localhost:3000**

## Verifying the Installation

### Check API Endpoints

**Crop Recommendation API:**
```bash
curl http://127.0.0.1:8000
```
Expected response: `{"message":"Hello, World"}`

**Fertilizer Recommendation API:**
```bash
curl http://127.0.0.1:8001
```
Expected response: `{"message":"Hello, World"}`

### Test the Frontend

Open your browser and navigate to http://localhost:3000. You should see the AGRI.AI homepage with three main features:
1. Crop Recommendation System
2. Fertilizer Suggestion System
3. Disease Detection System

## API Documentation

### Crop Recommendation API

**Endpoint:** `POST http://127.0.0.1:8000/predict`

**Request Body:**
```json
{
  "N": 90,
  "P": 42,
  "K": 43,
  "temperature": 20.87,
  "humidity": 82.00,
  "ph": 6.50,
  "rainfall": 202.93
}
```

**Response:**
```json
{
  "result": "Rice is the best crop to be cultivated right there"
}
```

### Fertilizer Recommendation API

**Endpoint:** `POST http://127.0.0.1:8001/predict`

**Request Body:**
```json
{
  "Temparature": 26,
  "Humidity": 52,
  "Moisture": 38,
  "Nitrogen": 37,
  "Potassium": 0,
  "Phosphorous": 0,
  "Soil_Type": "Sandy",
  "Crop_Type": "Maize"
}
```

**Response:**
```json
{
  "result": "Urea is the best Fertilizer to used right there"
}
```

## Troubleshooting

### Port Already in Use

If you get an error that port 8000 or 8001 is already in use:

**Windows:**
```bash
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

**Linux/Mac:**
```bash
lsof -ti:8000 | xargs kill -9
```

### scikit-learn Version Mismatch

If you see warnings about incompatible scikit-learn versions, run the retraining script:
```bash
cd ML_MODEL
python retrain_models.py
```

### Module Not Found Errors

Ensure all dependencies are installed:
```bash
pip install numpy scipy scikit-learn matplotlib pandas fastapi uvicorn
cd croprecommender
npm install
```

### React App Won't Start

Clear the npm cache and reinstall:
```bash
cd croprecommender
rm -rf node_modules package-lock.json
npm install
npm start
```

## Development Notes

### Model Training

The ML models use Decision Tree classifiers:
- **Crop Recommendation:** Trained on soil nutrients and environmental data
- **Fertilizer Recommendation:** Trained on soil type, crop type, and nutrient levels

### Dataset Information

- **Crop Dataset:** Contains 2200 samples with 7 features (N, P, K, temperature, humidity, pH, rainfall)
- **Fertilizer Dataset:** Generated dataset with 100 samples including soil type, crop type, and nutrient information

### Technology Stack

**Frontend:**
- React 18.2.0
- Tailwind CSS 3.3.3
- Vercel Analytics

**Backend:**
- FastAPI
- Uvicorn (ASGI server)
- scikit-learn (Machine Learning)
- pandas & numpy (Data processing)

## Known Issues

1. **Accessibility Warnings:** The React app has some accessibility warnings related to anchor tags without href attributes. These are non-blocking warnings.

2. **Fertilizer Model Accuracy:** The fertilizer model uses a generated dataset and may have lower accuracy. For production use, replace with real-world data.

3. **Disease Detection:** The disease detection feature requires additional setup and is not covered in this guide.

## Contributing

When contributing to this project:
1. Always retrain models after updating datasets
2. Test all three services before committing
3. Update this guide if you change the setup process

## License

See the main README.md for license information.

## Support

For issues or questions:
- Check the troubleshooting section above
- Review the main README.md
- Check the original repository for updates

---

**Last Updated:** November 9, 2025
