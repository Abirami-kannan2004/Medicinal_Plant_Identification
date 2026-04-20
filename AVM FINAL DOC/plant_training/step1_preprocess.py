# step1_preprocess.py
# Resize all images to 299x299 and split into train/val/test
# Command: python step1_preprocess.py

import os, json, shutil, random
from PIL import Image
from tqdm import tqdm
from config import *

print("=" * 55)
print("  Step 1 - Data Preprocessing")
print("=" * 55)

# Check dataset folder
if not os.path.exists(DATASET_PATH):
    print(f"\nERROR: Dataset folder not found!")
    print(f"  Path: {DATASET_PATH}")
    print(f"\n  Open config.py and change DATASET_PATH")
    print(f"  to your actual dataset folder path.")
    exit(1)

classes = sorted([
    f for f in os.listdir(DATASET_PATH)
    if os.path.isdir(os.path.join(DATASET_PATH, f))
])

if len(classes) == 0:
    print(f"\nERROR: No subfolders found in: {DATASET_PATH}")
    exit(1)

print(f"\nDataset found: {DATASET_PATH}")
print(f"Total classes: {len(classes)}")

# Show all classes and counts
print(f"\n{'CLASS NAME':<45} {'IMAGES':>7}")
print("-" * 55)
total_images = 0
for cls in classes:
    cls_path = os.path.join(DATASET_PATH, cls)
    count = len([f for f in os.listdir(cls_path)
                 if f.lower().endswith(('.jpg','.jpeg','.png'))])
    total_images += count
    flag = "" if count >= 50 else "  <- low"
    print(f"  {cls:<43} {count:>5}{flag}")
print("-" * 55)
print(f"  {'TOTAL':<43} {total_images:>5}\n")

# Resize all images to 299x299
print("Resizing all images to 299x299...")
resized = 0
errors  = 0

for cls in tqdm(classes, desc="Resizing"):
    src_dir = os.path.join(DATASET_PATH, cls)
    dst_dir = os.path.join(PROCESSED_PATH, cls)
    os.makedirs(dst_dir, exist_ok=True)

    for fname in os.listdir(src_dir):
        if not fname.lower().endswith(('.jpg','.jpeg','.png')):
            continue
        src_file = os.path.join(src_dir, fname)
        dst_file = os.path.join(dst_dir, os.path.splitext(fname)[0] + '.jpg')
        try:
            img = Image.open(src_file).convert('RGB')
            img = img.resize(IMG_SIZE, Image.LANCZOS)
            img.save(dst_file, 'JPEG', quality=90)
            resized += 1
        except Exception as e:
            errors += 1

print(f"\nResized : {resized} images")
if errors:
    print(f"Errors  : {errors} images (skipped)")

# Train / Val / Test Split
print(f"\nSplitting (Train {int(TRAIN_RATIO*100)}% / Val {int(VAL_RATIO*100)}% / Test 10%)...")
random.seed(42)

for split in ['train', 'val', 'test']:
    os.makedirs(os.path.join(SPLIT_PATH, split), exist_ok=True)

split_counts = {'train': 0, 'val': 0, 'test': 0}

for cls in tqdm(sorted(os.listdir(PROCESSED_PATH)), desc="Splitting"):
    cls_path = os.path.join(PROCESSED_PATH, cls)
    if not os.path.isdir(cls_path):
        continue

    images = [f for f in os.listdir(cls_path)
               if f.lower().endswith(('.jpg','.jpeg','.png'))]
    random.shuffle(images)

    n       = len(images)
    n_train = int(n * TRAIN_RATIO)
    n_val   = int(n * VAL_RATIO)

    splits_map = {
        'train': images[:n_train],
        'val'  : images[n_train:n_train + n_val],
        'test' : images[n_train + n_val:]
    }

    for split_name, files in splits_map.items():
        dst_dir = os.path.join(SPLIT_PATH, split_name, cls)
        os.makedirs(dst_dir, exist_ok=True)
        for f in files:
            shutil.copy(os.path.join(cls_path, f), os.path.join(dst_dir, f))
        split_counts[split_name] += len(files)

print("\nSplit Summary:")
print(f"  Train : {split_counts['train']} images")
print(f"  Val   : {split_counts['val']} images")
print(f"  Test  : {split_counts['test']} images")

# Save class_indices.json
train_path    = os.path.join(SPLIT_PATH, 'train')
class_names   = sorted(os.listdir(train_path))
class_indices = {name: idx for idx, name in enumerate(class_names)}

save_path = os.path.join(SAVED_MODEL_PATH, 'class_indices.json')
with open(save_path, 'w') as f:
    json.dump(class_indices, f, indent=2)

print(f"\nSaved class_indices.json ({len(class_names)} classes)")
print("\nStep 1 complete! Now run: python step2_train.py")
