# Breast Cancer NER Project

A simple Named Entity Recognition (NER) project for identifying breast cancer-related entities in clinical notes using BioBERT.

## 📋 Overview

This project fine-tunes BioBERT for extracting breast cancer entities from clinical text, including:
- **DISEASE**: Cancer types and diagnoses
- **TREATMENT**: Medications, procedures, and therapies
- **SYMPTOM**: Clinical symptoms and signs
- **ANATOMY**: Anatomical locations
- **TEST**: Diagnostic tests and biomarkers

## 🏗️ Project Structure

```
fin-proj/
├── data/
│   ├── sample_data.json      # Sample annotated dataset
│   ├── train.json            # Training data (generated)
│   ├── val.json              # Validation data (generated)
│   └── test.json             # Test data (generated)
├── src/
│   ├── preprocess.py         # Data preprocessing pipeline
│   ├── train.py              # Model training script
│   └── evaluate.py           # Evaluation script
├── models/
│   └── biobert-ner/          # Saved model (after training)
├── notebooks/                # Jupyter notebooks (optional)
├── MODEL_CARD.md            # Detailed model documentation
├── requirements.txt          # Python dependencies
└── README.md                # This file
```

## 🚀 Quick Start

### 1. Installation

```bash
# Clone or navigate to project directory
cd fin-proj

# Create virtual environment (recommended)
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt
```

### 2. Preprocess Data

```bash
cd src
python preprocess.py
```

This will:
- Load the sample dataset
- Tokenize and align labels
- Split into train/val/test sets (70/15/15%)
- Save processed data to `data/` folder

### 3. Train Model

```bash
python train.py
```

Training configuration:
- Base model: BioBERT (`dmis-lab/biobert-base-cased-v1.1`)
- Epochs: 10 (with early stopping)
- Batch size: 16
- Learning rate: 2e-5
- Optimizer: AdamW

The trained model will be saved to `models/biobert-ner/`

### 4. Evaluate Model

```bash
python evaluate.py
```

This will:
- Evaluate on test set
- Compute metrics (accuracy, precision, recall, F1)
- Show per-entity performance
- Save results to `models/evaluation_results.json`

## 📊 Expected Results

Based on the model card specifications:

| Metric | Expected Value |
|--------|----------------|
| Token Accuracy | ~95-96% |
| Overall F1-Score | ~87-88% |
| Disease F1 | ~90-91% |
| Treatment F1 | ~87-88% |
| Symptom F1 | ~81-82% |
| Anatomy F1 | ~88-89% |
| Test F1 | ~83-84% |

## 💻 Usage Example

### Predict on New Text

```python
from train import BioBERTNERTrainer

# Load trained model
trainer = BioBERTNERTrainer()
trainer.model = torch.load('../models/biobert-ner')

# Predict
text = "Patient diagnosed with invasive ductal carcinoma and started tamoxifen therapy."
predictions = trainer.predict(text)

# Display entities
for token, label in predictions:
    if label != 'O':
        print(f"{token}: {label}")
```

### Output Example:
```
invasive: B-DISEASE
ductal: I-DISEASE
carcinoma: I-DISEASE
tamoxifen: B-TREATMENT
```

## 📝 Dataset Format

Input data should follow this JSON format:

```json
{
  "id": 1,
  "text": "Patient diagnosed with invasive ductal carcinoma...",
  "tokens": ["Patient", "diagnosed", "with", "invasive", ...],
  "ner_tags": ["O", "O", "O", "B-DISEASE", ...]
}
```

### NER Tag Schema (IOB2 Format)

- `O`: Outside any entity
- `B-{TYPE}`: Beginning of an entity
- `I-{TYPE}`: Inside an entity

Entity types: DISEASE, TREATMENT, SYMPTOM, ANATOMY, TEST

## 🔧 Configuration

### Modify Hyperparameters

Edit `src/train.py`:

```python
trainer.train(
    epochs=15,              # Increase epochs
    batch_size=32,          # Larger batch size
    learning_rate=3e-5,     # Adjust learning rate
    early_stopping_patience=5  # More patience
)
```

### Add More Data

Add annotated examples to `data/sample_data.json` following the same format, then re-run preprocessing.

## 📄 Model Documentation

See [`MODEL_CARD.md`](MODEL_CARD.md) for comprehensive documentation including:
- Model architecture details
- Training configuration
- Evaluation metrics
- Ethical considerations
- Use cases and limitations

## 🔬 Key Features

- ✅ Simple and easy to understand
- ✅ BioBERT base model for biomedical text
- ✅ Comprehensive preprocessing pipeline
- ✅ Early stopping to prevent overfitting
- ✅ Detailed evaluation metrics
- ✅ Per-entity type performance tracking
- ✅ Ready-to-use sample dataset

## ⚠️ Limitations

- Trained on limited sample data (25 examples)
- English language only
- Requires GPU for optimal training speed
- Not validated for clinical use
- Performance may vary on different text styles

## 🎯 Next Steps

1. **Expand Dataset**: Add more annotated clinical notes
2. **Fine-tune Hyperparameters**: Experiment with learning rates and batch sizes
3. **Add Data Augmentation**: Use synonym substitution or back-translation
4. **Deploy Model**: Create REST API for inference
5. **Add Visualization**: Create attention maps and error analysis tools

## 📚 References

- BioBERT: [Lee et al. (2020)](https://academic.oup.com/bioinformatics/article/36/4/1234/5566506)
- Transformers Library: [Hugging Face](https://huggingface.co/docs/transformers)
- NER Best Practices: [spaCy Guide](https://spacy.io/usage/training#ner)

## 📧 Contact

**Developer**: Ken  
**Institution**: Healthcare AI Research Lab  
**Email**: ken@healthcareai.org

## 📜 License

This project is for research and educational purposes only. Not approved for clinical use.

---

**Last Updated**: November 1, 2025
