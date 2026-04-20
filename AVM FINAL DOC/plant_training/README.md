# 🌿 Medicinal Plant Model — VS Code Setup Guide
# Windows + NVIDIA GPU

## Folder Structure
```
plant_training/
├── config.py              ← CHANGE YOUR PATH HERE (only this file!)
├── check_gpu.py           ← Run first to verify GPU
├── step1_preprocess.py    ← Resize + split dataset
├── step2_train.py         ← Xception + XGBoost training
├── step3_evaluate.py      ← Accuracy, F1, confusion matrix
├── requirements.txt       ← pip install
└── saved_model/           ← model files saved here after training
```

---

## One-time Setup (do this on friend's laptop)

### Step 1 — Install Python 3.9
Download from: https://www.python.org/downloads/release/python-3913/
- Check "Add Python to PATH" during install

### Step 2 — Install CUDA 11.2 + cuDNN 8.1
(Required for TensorFlow GPU on Windows)
- CUDA  : https://developer.nvidia.com/cuda-11.2.0-download-archive
- cuDNN : https://developer.nvidia.com/rdp/cudnn-archive (need free account)
- After installing, restart PC

### Step 3 — Open project in VS Code
```
File → Open Folder → select plant_training folder
```

### Step 4 — Open terminal in VS Code
```
Terminal → New Terminal
```

### Step 5 — Create virtual environment
```bash
python -m venv venv
venv\Scripts\activate
```
You should see (venv) in your terminal now.

### Step 6 — Install all packages
```bash
pip install -r requirements.txt
```

---

## Training Steps

### Step 1 — Set your dataset path
Open `config.py` and change line:
```python
DATASET_PATH = 'D:/medicinal_plants/dataset'
#               ↑ Change to your actual path
```

HOW TO GET PATH IN WINDOWS:
1. Open File Explorer
2. Go to your dataset folder
3. Click the address bar at top
4. Copy the path shown

### Step 2 — Check GPU is working
```bash
python check_gpu.py
```
Should show your GPU name with ✅

### Step 3 — Preprocess dataset
```bash
python step1_preprocess.py
```
Takes: ~10-15 minutes
Does: Resize all images to 299x299, split 80/10/10

### Step 4 — Train the model
```bash
python step2_train.py
```
Takes: ~30-60 minutes on NVIDIA GPU
Does: Xception feature extraction + XGBoost training
Saves: xception_features.h5, xgboost_classifier.pkl

### Step 5 — Evaluate model
```bash
python step3_evaluate.py
```
Takes: ~2-3 minutes
Does: Generates accuracy report + confusion matrix images

---

## After Training — Connect to Flutter App

### Step 1 — Copy model files
Copy these 3 files to `flask_api/saved_model/`:
- xception_features.h5
- xgboost_classifier.pkl
- class_indices.json

### Step 2 — Run Flask API on your laptop
```bash
cd flask_api
pip install -r requirements.txt
python app.py
```

### Step 3 — Start Ngrok tunnel
```bash
ngrok http 5000
# Copy the https://xxxx.ngrok.io URL
```

### Step 4 — Update Flutter app
In `lib/utils/app_theme.dart`:
```dart
static const String baseUrl = 'https://xxxx.ngrok.io';
```

---
Team: Meenakrishna B · Vishali K · Abirami K
