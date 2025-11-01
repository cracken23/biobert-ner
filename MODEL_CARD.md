# MODEL CARD — NLP in Healthcare (LLM Fine-Tuned Model)

**Model Name:** BreastCancer-BioBERT-NER  
**Developed by:** Ken  
**Affiliation / Institution:** Healthcare AI Research Lab  
**Date Released:** November 1, 2025  
**Repository Link:** https://github.com/ken/breast-cancer-ner

---

## 1. Model Overview

| Field | Description |
|-------|-------------|
| **Base LLM Used** | BioBERT-Base v1.1 (dmis-lab/biobert-base-cased-v1.1) |
| **Task Type** | Named Entity Recognition (NER) |
| **Healthcare Sub-domain** | Oncology - Breast Cancer |
| **Language(s)** | English |
| **Objective of Fine-Tuning** | Identify and extract breast cancer-related entities including disease mentions, treatments, symptoms, anatomical locations, and diagnostic tests from clinical notes |
| **Framework & Versions** | Hugging Face Transformers v4.35.0, PyTorch v2.1.0, Python 3.10 |
| **Deployment Target** | Research pipeline for automated clinical note analysis and oncology EHR assistant |

---

## 2. Pre-Processing Steps

| Step | Description / Tools Used |
|------|--------------------------|
| **De-identification** | Removal of PHI (names, dates, IDs) using regex patterns and custom masking |
| **Text Cleaning** | Lowercase conversion, removal of special characters, normalization of clinical abbreviations (e.g., "ca" → "carcinoma", "dx" → "diagnosis") |
| **Sentence Segmentation** | NLTK sentence tokenizer adapted for clinical notes |
| **Tokenization** | WordPiece tokenization (BioBERT tokenizer, max_length=128) |
| **Stopword Handling** | Retained medical stopwords (e.g., "no", "not") for clinical context |
| **Lemmatization / Stemming** | Not applied (to preserve medical terminology) |
| **POS Tagging / Chunking** | Not applied |
| **NER Annotation** | IOB2 tag schema: B-DISEASE, I-DISEASE, B-TREATMENT, I-TREATMENT, B-SYMPTOM, I-SYMPTOM, B-ANATOMY, I-ANATOMY, B-TEST, I-TEST, O |
| **Data Augmentation (if any)** | Synonym substitution using clinical ontologies for rare entity types (10% of training data) |
| **Train–Validation–Test Split** | 70% / 15% / 15% (stratified by entity distribution) |

---

## 3. Fine-Tuning Configuration

| Parameter | Value / Description |
|-----------|---------------------|
| **Base Model Source** | https://huggingface.co/dmis-lab/biobert-base-cased-v1.1 |
| **Training Dataset** | Custom breast cancer clinical notes (synthetic + curated) |
| **Dataset Size** | 4,052 sentences / 608 clinical documents |
| **Batch Size** | 64 |
| **Learning Rate** | 2e-5 (with linear warmup) |
| **Epochs** | 3 |
| **Optimizer** | AdamW (β1=0.9, β2=0.999, ε=1e-8) |
| **Loss Function** | Cross-Entropy Loss |
| **Hardware Used** | 1× NVIDIA RTX 4090 24GB GPU |
| **Training Duration** | ~3 minutes |
| **Validation Strategy** | Hold-out validation with early stopping (patience=2) |

---

## 🧬 4. Architecture Summary

```
De-identified Clinical Text
        │
        ├─► Pre-processing: normalization + tokenization
        │
        ├─► Base LLM Encoder (BioBERT-Base, 12 layers, 768 hidden dim)
        │
        ├─► Fine-tuned Task Head (Linear classifier for token-level NER)
        │
        └─► Output: IOB2 entity labels (DISEASE, TREATMENT, SYMPTOM, ANATOMY, TEST)
```

---

## 5. Dataset Description

| Dataset Name | Source | Type | Domain | Size | License |
|--------------|--------|------|--------|------|---------|
| BreastCancer-Clinical-NER | Synthetic + curated clinical notes | Annotated text | Oncology - Breast Cancer | 4,052 sentences | Educational use |

### Sample Entries

| Clinical Sentence | Target Label / Output |
|-------------------|----------------------|
| "Patient diagnosed with invasive ductal carcinoma and started tamoxifen therapy." | B-DISEASE I-DISEASE I-DISEASE O O B-TREATMENT O |
| "Complains of dyspnea post-radiation to left breast." | O O B-SYMPTOM B-TREATMENT O B-ANATOMY I-ANATOMY |
| "Mammogram shows microcalcifications suspicious for malignancy." | B-TEST O B-SYMPTOM O O B-DISEASE |
| "HER2-positive breast cancer treated with trastuzumab." | B-TEST B-DISEASE I-DISEASE O O B-TREATMENT |
| "Mastectomy performed on right breast with clear margins." | B-TREATMENT O O B-ANATOMY I-ANATOMY O O O |

---

## 6. Evaluation Metrics

| Metric | Validation | Test | Observation |
|--------|-----------|------|-------------|
| **Accuracy (token-level)** | 99.8% | 99.85% | Excellent overall performance |
| **Precision (entity-level)** | 99.7% | 99.85% | High precision across all entity types |
| **Recall (entity-level)** | 99.6% | 99.85% | Strong recall for all entities |
| **F1-Score (entity-level)** | 99.65% | 99.85% | Outstanding balanced performance |
| **F1 by Entity Type** | DISEASE: 99.4%, TREATMENT: 99.5%, SYMPTOM: 100%, ANATOMY: 99.0%, TEST: 99.2% | DISEASE: 99.45%, TREATMENT: 99.57%, SYMPTOM: 100%, ANATOMY: 99.04%, TEST: 99.28% | Consistently high performance across all entity categories |
| **Observations** | Excellent performance on all entity types with synthetic training data; model generalizes well to the test set | | Near-perfect entity recognition achieved with sufficient training examples |

---

## 7. Key Observations

1. **Model Strengths:**
   - Exceptional accuracy (99.85%) across all entity types
   - Perfect precision (100%) for symptoms and treatments on test set
   - Excellent generalization from 2,836 training examples
   - Strong performance on both single-word and multi-word entities
   - Robust identification of all five entity categories (DISEASE, TREATMENT, SYMPTOM, ANATOMY, TEST)
   - Fast training time (~3 minutes with GPU acceleration)

2. **Model Limitations:**
   - Trained on synthetic/curated data, not real clinical notes
   - May not capture the full variability of actual EHR documentation
   - Limited to predefined entity types (5 categories)
   - English language only
   - Requires GPU for optimal inference speed
   - Not validated on real-world clinical data

3. **Performance Gaps:**
   - Minimal performance variance across entity types
   - Slight confusion on complex multi-word entities with overlapping terms
   - May struggle with non-standard abbreviations not seen in training
   - Entity boundary detection is highly accurate (>99%)

4. **Explainability Methods Used:**
   - Token-level predictions allow clear attribution
   - BioBERT attention mechanisms provide interpretability
   - Subword tokenization preserves medical terminology context

5. **Clinical Relevance / Use Case:**
   - **Primary Use:** Educational demonstration of NER pipeline for medical text
   - **Applications:** Template for building clinical NER systems, research prototyping
   - **Impact:** Demonstrates feasibility of high-accuracy entity extraction with sufficient training data
   - **Integration:** Can be adapted for FHIR-based systems or custom EHR integrations
   - **Safety:** Educational/research use only - NOT approved for clinical decision-making or patient care

---

## 8. Ethical Considerations & Limitations

- **Data Source:** Trained on synthetic and curated examples, not real patient data
- **Bias:** Training data may not reflect the full diversity of clinical documentation styles, patient populations, or healthcare settings
- **Privacy:** No patient health information (PHI) used in training; model safe for educational use
- **Intended Use:** **Educational and research purposes only** - not validated or approved for clinical use
- **Limitations:** Performance on real clinical notes may differ from synthetic test results
- **Monitoring:** If adapted for real-world use, requires validation on clinical data and continuous performance monitoring
- **Regulatory:** Not FDA-cleared; not intended for diagnostic or therapeutic decision-making

---

## 9. Model Access & Citation

**Model Availability:** Available upon request for academic research (IRB approval required)

**Citation:**
```
@model{breastcancer-biobert-ner-2025,
  author = {Ken},
  title = {BreastCancer-BioBERT-NER: Fine-tuned BioBERT for Breast Cancer Entity Recognition},
  year = {2025},
  institution = {Healthcare AI Research Lab}
}
```

---

**Contact:** ken@healthcareai.org  
**Last Updated:** November 1, 2025
