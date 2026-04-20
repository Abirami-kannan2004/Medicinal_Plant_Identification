# step2_train.py
# Extract Xception features + Train XGBoost classifier
# Command: python step2_train.py

import os, json, pickle
import numpy as np
from PIL import Image
from tqdm import tqdm
from config import *

print("=" * 55)
print("  Step 2 - Xception + XGBoost Training")
print("=" * 55)

# Setup GPU memory growth
import tensorflow as tf
gpus = tf.config.list_physical_devices('GPU')
if gpus:
    for gpu in gpus:
        tf.config.experimental.set_memory_growth(gpu, True)
    print(f"\nGPU found: {len(gpus)} device(s)")
else:
    print("\nNo GPU found - using CPU (will be slow)")

from tensorflow.keras.applications import Xception
from tensorflow.keras.applications.xception import preprocess_input
from tensorflow.keras.models import Model

# Load class indices
class_idx_path = os.path.join(SAVED_MODEL_PATH, 'class_indices.json')
if not os.path.exists(class_idx_path):
    print("\nERROR: class_indices.json not found!")
    print("  Please run step1_preprocess.py first.")
    exit(1)

with open(class_idx_path) as f:
    class_indices = json.load(f)
class_names = sorted(class_indices, key=class_indices.get)
print(f"Loaded {len(class_names)} classes")

# Build Xception feature extractor
print("\nLoading Xception model (ImageNet weights)...")
base_model = Xception(
    weights='imagenet',
    include_top=False,
    pooling='avg',
    input_shape=(299, 299, 3)
)
base_model.trainable = False
feature_extractor = Model(inputs=base_model.input, outputs=base_model.output)
print(f"Xception ready — output shape: {feature_extractor.output_shape}")

# Feature extraction function
def extract_features(directory, class_names, extractor):
    all_features, all_labels = [], []
    for label_idx, cls in enumerate(tqdm(class_names, desc=f"Extracting [{os.path.basename(directory)}]")):
        cls_path = os.path.join(directory, cls)
        if not os.path.isdir(cls_path):
            continue
        files = [f for f in os.listdir(cls_path)
                  if f.lower().endswith(('.jpg','.jpeg','.png'))]
        batch_imgs = []
        for i, fname in enumerate(files):
            try:
                img = Image.open(os.path.join(cls_path, fname)).convert('RGB').resize((299, 299))
                batch_imgs.append(preprocess_input(np.array(img, dtype=np.float32)))
            except:
                continue
            if len(batch_imgs) == BATCH_SIZE or i == len(files) - 1:
                if batch_imgs:
                    feats = extractor.predict(np.array(batch_imgs), verbose=0)
                    all_features.extend(feats)
                    all_labels.extend([label_idx] * len(batch_imgs))
                    batch_imgs = []
    return np.array(all_features), np.array(all_labels)

TRAIN_DIR = os.path.join(SPLIT_PATH, 'train')
VAL_DIR   = os.path.join(SPLIT_PATH, 'val')
TEST_DIR  = os.path.join(SPLIT_PATH, 'test')

# Extract features
print("\nExtracting features (this takes 20-40 min on GPU)...")
X_train, y_train = extract_features(TRAIN_DIR, class_names, feature_extractor)
print(f"  Train: {X_train.shape}")

X_val, y_val = extract_features(VAL_DIR, class_names, feature_extractor)
print(f"  Val  : {X_val.shape}")

X_test, y_test = extract_features(TEST_DIR, class_names, feature_extractor)
print(f"  Test : {X_test.shape}")

# Save features (so you don't re-extract if something goes wrong)
print("\nSaving features...")
np.save(os.path.join(SAVED_MODEL_PATH, 'X_train.npy'), X_train)
np.save(os.path.join(SAVED_MODEL_PATH, 'y_train.npy'), y_train)
np.save(os.path.join(SAVED_MODEL_PATH, 'X_val.npy'),   X_val)
np.save(os.path.join(SAVED_MODEL_PATH, 'y_val.npy'),   y_val)
np.save(os.path.join(SAVED_MODEL_PATH, 'X_test.npy'),  X_test)
np.save(os.path.join(SAVED_MODEL_PATH, 'y_test.npy'),  y_test)
print("Features saved!")

# Save Xception model
feature_extractor.save(os.path.join(SAVED_MODEL_PATH, 'xception_features.h5'))
print("xception_features.h5 saved!")

# Train XGBoost
print("\nTraining XGBoost classifier...")
from xgboost import XGBClassifier
from sklearn.metrics import accuracy_score

xgb_model = XGBClassifier(
    n_estimators     = XGB_N_ESTIMATORS,
    max_depth        = XGB_MAX_DEPTH,
    learning_rate    = XGB_LR,
    subsample        = 0.8,
    colsample_bytree = 0.8,
    eval_metric      = 'mlogloss',
    tree_method      = 'gpu_hist',   # uses NVIDIA GPU
    random_state     = 42,
    n_jobs           = -1,
    verbosity        = 1
)

xgb_model.fit(
    X_train, y_train,
    eval_set=[(X_val, y_val)],
    verbose=50
)

# Accuracy check
train_acc = accuracy_score(y_train, xgb_model.predict(X_train))
val_acc   = accuracy_score(y_val,   xgb_model.predict(X_val))
test_acc  = accuracy_score(y_test,  xgb_model.predict(X_test))

print("\n" + "=" * 40)
print(f"  Train Accuracy : {train_acc*100:.2f}%")
print(f"  Val   Accuracy : {val_acc*100:.2f}%")
print(f"  Test  Accuracy : {test_acc*100:.2f}%")
print("=" * 40)

# Save XGBoost model
xgb_path = os.path.join(SAVED_MODEL_PATH, 'xgboost_classifier.pkl')
with open(xgb_path, 'wb') as f:
    pickle.dump(xgb_model, f)
print(f"\nXGBoost model saved!")
print("\nStep 2 complete! Now run: python step3_evaluate.py")
