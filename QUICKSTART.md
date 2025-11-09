# AGRI.AI - Quick Start Guide

## 🚀 Get Started in 2 Steps

### Step 1: Install Dependencies

**Windows:**
```bash
install.bat
```

**Linux/Mac:**
```bash
chmod +x install.sh start.sh
./install.sh
```

### Step 2: Run the Application

**Windows:**
```bash
start.bat
```

**Linux/Mac:**
```bash
./start.sh
```

That's it! The application will open automatically at http://localhost:3000

## 📋 What Gets Started

- **Crop Recommendation API** → http://127.0.0.1:8000
- **Fertilizer Recommendation API** → http://127.0.0.1:8001
- **React Frontend** → http://localhost:3000

## 🛑 Stopping the Application

- **Windows:** Press any key in the terminal
- **Linux/Mac:** Press CTRL+C

## 📚 Need More Details?

See [SETUP_GUIDE.md](SETUP_GUIDE.md) for:
- Manual installation steps
- API documentation
- Troubleshooting
- Development notes

## ⚠️ Prerequisites

Make sure you have installed:
- Python 3.8+ 
- Node.js 14+
- npm

## 🐛 Common Issues

**Port already in use?**
```bash
# Windows
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:8000 | xargs kill -9
```

**Models not working?**
```bash
cd ML_MODEL
python retrain_models.py
```

---

For complete documentation, see [SETUP_GUIDE.md](SETUP_GUIDE.md)
