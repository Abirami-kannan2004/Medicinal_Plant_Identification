# flask_api/app.py
import os, uuid
from flask import Flask, request, jsonify
from werkzeug.utils import secure_filename
from predict import predict_single, predict_multi
from plant_info import get_plant_info

app = Flask(__name__)

# ── Config ──
UPLOAD_FOLDER   = os.path.join(os.path.dirname(__file__), 'uploads')
ALLOWED_EXTS    = {'jpg', 'jpeg', 'png'}
MAX_CONTENT_LENGTH = 10 * 1024 * 1024  # 10 MB max

os.makedirs(UPLOAD_FOLDER, exist_ok=True)
app.config['UPLOAD_FOLDER']      = UPLOAD_FOLDER
app.config['MAX_CONTENT_LENGTH'] = MAX_CONTENT_LENGTH


def allowed_file(filename: str) -> bool:
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTS


def build_plant_response(plant_pred: dict) -> dict:
    """Merge model prediction with plant info from database."""
    name = plant_pred['name']
    info = get_plant_info(name) or {}
    return {
        'name'          : name,
        'scientific_name': info.get('scientific', ''),
        'name_tamil'    : info.get('tamil', ''),
        'name_hindi'    : info.get('hindi', ''),
        'confidence'    : plant_pred['confidence'],
        'appearance'    : info.get('appearance', ''),
        'remedy'        : info.get('remedy', ''),
        'medicinal_uses': info.get('uses', []),
        'diseases'      : info.get('treats', []),
        'similar_plants': info.get('similar', []),
        'description'   : info.get('appearance', ''),
    }


# ─────────────────────────────────────────
#  POST /predict  — single plant
# ─────────────────────────────────────────
@app.route('/predict', methods=['POST'])
def predict():
    if 'image' not in request.files:
        return jsonify({'success': False, 'message': 'No image uploaded'}), 400

    file = request.files['image']
    if file.filename == '' or not allowed_file(file.filename):
        return jsonify({'success': False, 'message': 'Invalid file type'}), 400

    # Save uploaded image
    ext      = file.filename.rsplit('.', 1)[1].lower()
    filename = f'{uuid.uuid4()}.{ext}'
    filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
    file.save(filepath)

    try:
        result = predict_single(filepath, top_k=3)

        if result['success']:
            # Enrich top prediction with plant info
            plants = [build_plant_response(p) for p in result['plants']]
            return jsonify({
                'success'        : True,
                'total_detected' : 1,
                'plants'         : plants,
                'message'        : 'Prediction successful'
            })
        else:
            return jsonify(result), 500

    finally:
        # Clean up uploaded file
        if os.path.exists(filepath):
            os.remove(filepath)


# ─────────────────────────────────────────
#  POST /predict_multi  — multi-plant detection
# ─────────────────────────────────────────
@app.route('/predict_multi', methods=['POST'])
def predict_multi_route():
    if 'image' not in request.files:
        return jsonify({'success': False, 'message': 'No image uploaded'}), 400

    file = request.files['image']
    if file.filename == '' or not allowed_file(file.filename):
        return jsonify({'success': False, 'message': 'Invalid file type'}), 400

    ext      = file.filename.rsplit('.', 1)[1].lower()
    filename = f'{uuid.uuid4()}.{ext}'
    filepath = os.path.join(app.config['UPLOAD_FOLDER'], filename)
    file.save(filepath)

    try:
        result = predict_multi(filepath, confidence_threshold=0.10)

        if result['success']:
            plants = [build_plant_response(p) for p in result['plants']]
            return jsonify({
                'success'        : True,
                'total_detected' : len(plants),
                'plants'         : plants,
                'message'        : f"{len(plants)} plant(s) detected"
            })
        else:
            return jsonify(result), 500

    finally:
        if os.path.exists(filepath):
            os.remove(filepath)


# ─────────────────────────────────────────
#  GET /health  — check if API is running
# ─────────────────────────────────────────
@app.route('/health', methods=['GET'])
def health():
    return jsonify({
        'status' : 'running',
        'message': 'VanaOshadhi API is live 🌿'
    })


if __name__ == '__main__':
    print('🌿 VanaOshadhi Flask API starting...')
    print('   Local  : http://localhost:5000')
    print('   Health : http://localhost:5000/health')
    app.run(debug=True, host='0.0.0.0', port=5000)
