# flask_api/predict.py
import os, json, pickle
import numpy as np
from PIL import Image
from tensorflow.keras.models import load_model
from tensorflow.keras.applications.xception import preprocess_input

# ── Paths — update if needed ──
SAVED_MODEL_DIR  = r'E:\plant_training\output\saved_model'

XCEPTION_PATH    = os.path.join('xception_features.h5')
XGBOOST_PATH     = os.path.join('xgboost_classifier.pkl')
CLASS_IDX_PATH   = os.path.join('class_indices.json')

# ── Load models once at startup ──
print('⏳ Loading models...')
feature_extractor = load_model(XCEPTION_PATH)

with open(XGBOOST_PATH, 'rb') as f:
    xgb_model = pickle.load(f)

with open(CLASS_IDX_PATH) as f:
    class_indices = json.load(f)

class_names = sorted(class_indices, key=class_indices.get)
print(f'✅ Models loaded — {len(class_names)} classes')


def preprocess_image(image_path: str) -> np.ndarray:
    """Load image, resize to 299x299, apply Xception preprocessing."""
    img = Image.open(image_path).convert('RGB')
    img = img.resize((299, 299))
    img_array = np.array(img, dtype=np.float32)
    img_array = preprocess_input(img_array)
    return np.expand_dims(img_array, axis=0)  # shape: (1, 299, 299, 3)


def predict_single(image_path: str, top_k: int = 3) -> dict:
    """
    Predict plant from a single image.
    Returns dict with top-k predictions + confidence scores.
    """
    try:
        img_array = preprocess_image(image_path)

        # Step 1: Extract features using Xception
        features = feature_extractor.predict(img_array, verbose=0)  # (1, 2048)

        # Step 2: Classify using XGBoost
        proba   = xgb_model.predict_proba(features)[0]
        top_idx = np.argsort(proba)[::-1][:top_k]

        plants = []
        for idx in top_idx:
            plants.append({
                'name'      : class_names[idx],
                'confidence': float(round(proba[idx], 4))
            })

        return {
            'success'        : True,
            'total_detected' : 1,
            'plants'         : plants,
            'message'        : 'Prediction successful'
        }

    except Exception as e:
        return {
            'success'        : False,
            'total_detected' : 0,
            'plants'         : [],
            'message'        : str(e)
        }


def predict_multi(image_path: str, confidence_threshold: float = 0.10) -> dict:
    """
    Multi-plant prediction — returns all plants above confidence threshold.
    Used when user captures multiple plants in one photo.
    """
    try:
        img_array = preprocess_image(image_path)
        features  = feature_extractor.predict(img_array, verbose=0)
        proba     = xgb_model.predict_proba(features)[0]

        # Get all classes above threshold
        detected = []
        for idx, conf in enumerate(proba):
            if conf >= confidence_threshold:
                detected.append({
                    'name'      : class_names[idx],
                    'confidence': float(round(conf, 4))
                })

        # Sort by confidence descending
        detected = sorted(detected, key=lambda x: x['confidence'], reverse=True)

        # Cap at max 3 plants
        detected = detected[:3]

        return {
            'success'        : True,
            'total_detected' : len(detected),
            'plants'         : detected,
            'message'        : f'{len(detected)} plant(s) detected'
        }

    except Exception as e:
        return {
            'success'        : False,
            'total_detected' : 0,
            'plants'         : [],
            'message'        : str(e)
        }