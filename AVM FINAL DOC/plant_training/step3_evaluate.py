# step3_evaluate.py
# Evaluate model — accuracy, F1, confusion matrix
# Command: python step3_evaluate.py

import os, json, pickle
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.metrics import (
    accuracy_score, precision_score, recall_score,
    f1_score, classification_report, confusion_matrix
)
from config import *

print("=" * 55)
print("  Step 3 - Model Evaluation")
print("=" * 55)

# Load everything
with open(os.path.join(SAVED_MODEL_PATH, 'class_indices.json')) as f:
    class_indices = json.load(f)
class_names = sorted(class_indices, key=class_indices.get)

X_test  = np.load(os.path.join(SAVED_MODEL_PATH, 'X_test.npy'))
y_test  = np.load(os.path.join(SAVED_MODEL_PATH, 'y_test.npy'))
X_train = np.load(os.path.join(SAVED_MODEL_PATH, 'X_train.npy'))
y_train = np.load(os.path.join(SAVED_MODEL_PATH, 'y_train.npy'))

with open(os.path.join(SAVED_MODEL_PATH, 'xgboost_classifier.pkl'), 'rb') as f:
    xgb_model = pickle.load(f)

print(f"\nLoaded {len(class_names)} classes")
print(f"Test set: {X_test.shape[0]} images")

# Metrics
y_pred       = xgb_model.predict(X_test)
y_pred_train = xgb_model.predict(X_train)

train_acc = accuracy_score(y_train, y_pred_train)
test_acc  = accuracy_score(y_test,  y_pred)
precision = precision_score(y_test, y_pred, average='weighted', zero_division=0)
recall    = recall_score(y_test, y_pred, average='weighted', zero_division=0)
f1        = f1_score(y_test, y_pred, average='weighted', zero_division=0)

print("\n" + "=" * 50)
print("       MODEL PERFORMANCE SUMMARY")
print("=" * 50)
print(f"  Train Accuracy : {train_acc*100:.2f}%")
print(f"  Test  Accuracy : {test_acc*100:.2f}%")
print(f"  Precision      : {precision*100:.2f}%")
print(f"  Recall         : {recall*100:.2f}%")
print(f"  F1-Score       : {f1*100:.2f}%")
print("=" * 50)

# Per-class report
report = classification_report(y_test, y_pred, target_names=class_names, digits=4, zero_division=0)
print("\nPer-class Report:")
print(report)

# Save report
report_path = os.path.join(SAVED_MODEL_PATH, 'evaluation_report.txt')
with open(report_path, 'w') as f:
    f.write('ML Based Identification of Medicinal Plants\n')
    f.write('=' * 60 + '\n')
    f.write(f'Train Accuracy : {train_acc*100:.2f}%\n')
    f.write(f'Test  Accuracy : {test_acc*100:.2f}%\n')
    f.write(f'Precision      : {precision*100:.2f}%\n')
    f.write(f'Recall         : {recall*100:.2f}%\n')
    f.write(f'F1-Score       : {f1*100:.2f}%\n')
    f.write('=' * 60 + '\n\n')
    f.write(report)
print(f"Report saved: {report_path}")

# Confusion matrix
print("\nGenerating confusion matrix...")
cm = confusion_matrix(y_test, y_pred)
plt.figure(figsize=(22, 18))
sns.heatmap(cm, annot=True, fmt='d', cmap='Greens',
            xticklabels=class_names, yticklabels=class_names, linewidths=0.4)
plt.title('Confusion Matrix - Medicinal Plant Identification', fontsize=16, pad=20)
plt.ylabel('True Label', fontsize=12)
plt.xlabel('Predicted Label', fontsize=12)
plt.xticks(rotation=90, fontsize=7)
plt.yticks(rotation=0,  fontsize=7)
plt.tight_layout()
cm_path = os.path.join(SAVED_MODEL_PATH, 'confusion_matrix.png')
plt.savefig(cm_path, dpi=150, bbox_inches='tight')
plt.show()
print(f"Confusion matrix saved: {cm_path}")

# F1 per class bar chart
f1_per_class = f1_score(y_test, y_pred, average=None, zero_division=0)
sorted_idx   = np.argsort(f1_per_class)[::-1]
colors = ['#52B788' if s >= 0.85 else '#E9850A' if s >= 0.70 else '#E53935'
          for s in f1_per_class[sorted_idx]]

plt.figure(figsize=(18, 7))
plt.bar(range(len(class_names)), f1_per_class[sorted_idx],
        color=colors, edgecolor='white', linewidth=0.5)
plt.xticks(range(len(class_names)),
           [class_names[i] for i in sorted_idx], rotation=90, fontsize=8)
plt.axhline(y=0.85, color='green',  linestyle='--', alpha=0.5, label='85%')
plt.axhline(y=0.70, color='orange', linestyle='--', alpha=0.5, label='70%')
plt.ylim(0, 1.05)
plt.ylabel('F1-Score', fontsize=12)
plt.title('Per-Class F1-Score', fontsize=14)
plt.legend()
plt.tight_layout()
f1_path = os.path.join(SAVED_MODEL_PATH, 'f1_per_class.png')
plt.savefig(f1_path, dpi=150, bbox_inches='tight')
plt.show()
print(f"F1 chart saved: {f1_path}")

# Top and bottom 5
print("\nTOP 5 - Best classes:")
print("-" * 50)
for i in np.argsort(f1_per_class)[::-1][:5]:
    print(f"  {class_names[i]:<42} F1: {f1_per_class[i]:.4f}")

print("\nBOTTOM 5 - Needs more data:")
print("-" * 50)
for i in np.argsort(f1_per_class)[:5]:
    print(f"  {class_names[i]:<42} F1: {f1_per_class[i]:.4f}")

print("\nStep 3 complete!")
print("Now copy these 3 files to flask_api/saved_model/:")
print(f"  {SAVED_MODEL_PATH}/xception_features.h5")
print(f"  {SAVED_MODEL_PATH}/xgboost_classifier.pkl")
print(f"  {SAVED_MODEL_PATH}/class_indices.json")
print("\nThen run: python flask_api/app.py")
