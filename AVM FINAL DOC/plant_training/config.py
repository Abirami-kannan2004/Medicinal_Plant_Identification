# config.py
# ══════════════════════════════════════════════════════════
#  CHANGE ONLY THIS FILE — all other files read from here
# ══════════════════════════════════════════════════════════

import os

# ─────────────────────────────────────────────────────────
# ⚠️  STEP 1: SET YOUR DATASET PATH HERE
#
# This is the folder that contains all your plant subfolders.
#
# Example folder structure:
#   D:/medicinal_plants/dataset/
#       ├── Ocimum tenuiflorum/
#       │       ├── img001.jpg
#       │       ├── img002.jpg
#       │       └── ...
#       ├── Azadirachta indica/
#       │       ├── img001.jpg
#       │       └── ...
#       └── ... (all 38 plant folders)
#
# HOW TO GET THE PATH IN WINDOWS:
#   1. Open File Explorer
#   2. Navigate to your dataset folder
#   3. Click the address bar at the top
#   4. Copy the path shown  (e.g. D:\medicinal_plants\dataset)
#   5. Paste it below — use forward slashes /  OR  double backslashes \\
#
# EXAMPLES:
#   DATASET_PATH = 'D:/medicinal_plants/dataset'
#   DATASET_PATH = 'E:/PlantProject/data'
#   DATASET_PATH = 'C:/Users/YourName/Desktop/plant_data'
# ─────────────────────────────────────────────────────────

DATASET_PATH = 'E:/plant_training/data_for_MAV'
#               ↑ CHANGE THIS TO YOUR ACTUAL DATASET FOLDER PATH

# ─────────────────────────────────────────────────────────
# Output folders — auto created, no need to change
# All processed files and models will be saved here
# ─────────────────────────────────────────────────────────
BASE_OUTPUT  = 'E:/plant_training/output'
#               ↑ CHANGE THIS if you want output saved elsewhere

PROCESSED_PATH   = os.path.join(BASE_OUTPUT, 'processed')
SPLIT_PATH       = os.path.join(BASE_OUTPUT, 'split')
SAVED_MODEL_PATH = os.path.join(BASE_OUTPUT, 'saved_model')
TEST_IMAGES_PATH = os.path.join(BASE_OUTPUT, 'test_images')

# ─────────────────────────────────────────────────────────
# Training settings — you can change these if needed
# ─────────────────────────────────────────────────────────
IMG_SIZE    = (299, 299)   # Xception input size — don't change
BATCH_SIZE  = 32           # Reduce to 16 if you get memory errors
TRAIN_RATIO = 0.80         # 80% for training
VAL_RATIO   = 0.10         # 10% for validation
# TEST = remaining 10%

# XGBoost settings
XGB_N_ESTIMATORS = 300
XGB_MAX_DEPTH    = 6
XGB_LR           = 0.1

# ─────────────────────────────────────────────────────────
# Create output folders automatically
# ─────────────────────────────────────────────────────────
for folder in [PROCESSED_PATH, SPLIT_PATH, SAVED_MODEL_PATH, TEST_IMAGES_PATH]:
    os.makedirs(folder, exist_ok=True)