#!/bin/bash
# Quick start script for Breast Cancer NER project

echo "=========================================="
echo "Breast Cancer NER - Quick Start"
echo "=========================================="
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python not found. Please install Python 3.10+"
    exit 1
fi

echo "✓ Python found"

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "=========================================="
echo "Setup complete! Running pipeline..."
echo "=========================================="
echo ""

# Step 1: Preprocess
echo "Step 1/3: Preprocessing data..."
cd src
python3 preprocess.py
if [ $? -ne 0 ]; then
    echo "❌ Preprocessing failed!"
    exit 1
fi

# Step 2: Train (small version for demo)
echo ""
echo "Step 2/3: Training model (this may take a while)..."
python3 train.py
if [ $? -ne 0 ]; then
    echo "❌ Training failed!"
    exit 1
fi

# Step 3: Evaluate (only if model exists)
echo ""
if [ -d "../models/biobert-ner" ]; then
    echo "Step 3/3: Evaluating model..."
    python3 evaluate.py
    if [ $? -ne 0 ]; then
        echo "⚠️ Evaluation failed, but model was trained successfully"
    fi
else
    echo "⚠️ Model not found. Skipping evaluation."
    echo "Please check if training completed successfully."
fi

echo ""
echo "=========================================="
echo "✓ Complete! Check the results above."
echo "=========================================="
echo ""
echo "Next steps:"
echo "  - Review MODEL_CARD.md for detailed documentation"
echo "  - Run 'python3 src/predict.py' for interactive predictions"
echo "  - Open notebooks/demo.ipynb for Jupyter tutorial"
echo ""
