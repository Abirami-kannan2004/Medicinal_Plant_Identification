# check_gpu.py
# Run this FIRST to verify GPU is working before training
# Command: python check_gpu.py

import sys

print("=" * 55)
print("  GPU & Environment Checker")
print("=" * 55)

# ── Python version ──
print(f"\n Python  : {sys.version.split()[0]}")

# ── TensorFlow ──
try:
    import tensorflow as tf
    print(f" TF      : {tf.__version__}")
    gpus = tf.config.list_physical_devices('GPU')
    if gpus:
        for gpu in gpus:
            print(f" GPU     : {gpu.name}  ✅ FOUND")
        # Allow memory growth to avoid OOM errors
        for gpu in gpus:
            tf.config.experimental.set_memory_growth(gpu, True)
        print(" Memory growth set ✅")
    else:
        print(" GPU     : NOT FOUND ❌")
        print("           Training will use CPU (slow)")
        print("           Check CUDA + cuDNN installation")
except ImportError:
    print(" TF      : NOT installed")
    print("           Run: pip install tensorflow==2.10.0")

# ── CUDA check ──
try:
    import subprocess
    result = subprocess.run(['nvidia-smi'], capture_output=True, text=True)
    if result.returncode == 0:
        lines = result.stdout.strip().split('\n')
        for line in lines:
            if 'NVIDIA' in line or 'GeForce' in line or 'RTX' in line or 'GTX' in line:
                print(f" nvidia-smi: {line.strip()}")
    else:
        print(" nvidia-smi: not found — install NVIDIA drivers")
except:
    print(" nvidia-smi: could not run")

# ── XGBoost ──
try:
    import xgboost as xgb
    print(f" XGBoost : {xgb.__version__}  ✅")
except ImportError:
    print(" XGBoost : NOT installed")
    print("           Run: pip install xgboost")

# ── Other packages ──
packages = ['numpy', 'PIL', 'sklearn', 'matplotlib', 'seaborn', 'flask', 'tqdm']
missing  = []
for pkg in packages:
    try:
        mod = __import__(pkg if pkg != 'PIL' else 'PIL')
        print(f" {pkg:<10}: ✅")
    except ImportError:
        print(f" {pkg:<10}: ❌ missing")
        missing.append(pkg)

print()
if missing:
    print(f"⚠️  Missing packages: {', '.join(missing)}")
    print("   Run: pip install -r requirements.txt")
else:
    print("✅ All packages installed!")
    print("✅ Ready to train! Run: python step1_preprocess.py")
print("=" * 55)
