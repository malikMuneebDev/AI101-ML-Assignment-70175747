# AI-101 Machine Learning Assignment: Three Data Modalities
**Department of Intelligent Systems, The University of Lahore**  
**Course:** Introduction to Artificial Intelligence (AI-101) | Fall 2026  
**Instructor:** Dr. Muhammad Awais, AI Architect  

---

## Student Information

| Field | Detail |
| :--- | :--- |
| **Student Name** | Muhammad Muneeb |
| **Roll Number / SAP ID** | 70175747 |
| **Section** | Section A |
| **Repository URL** | [https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747](https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747) |

---

## Tasks Overview & Index

This repository contains implementations, executed Jupyter notebooks, figures, and 2-page IEEE-style scientific reports for **all 9 tasks** across the three data modalities (3 graded tasks + 6 bonus tasks for full marks):

### 1. Three Graded Tasks (One per Pool)
- **Pool A (Numerical):** `A2` — Predicting Concrete Compressive Strength
- **Pool B (Mixed Numerical + Text):** `B1` — Detecting Fraudulent Job Postings
- **Pool C (Sequence-to-Sequence):** `C1` — English-to-Urdu Neural Machine Translation

### 2. Six Bonus Tasks (Attempting All 9 Tasks for +5 Bonus)
- **Pool A:** `A1` — Breast Cancer Diagnosis from Cell-Nucleus Measurements
- **Pool A:** `A3` — Dry Bean Variety Recognition from Shape Features
- **Pool B:** `B2` — Predicting Wine Critic Scores from Tasting Notes and Metadata
- **Pool B:** `B3` — Predicting Star Ratings of E-Commerce Clothing Reviews
- **Pool C:** `C2` — Abstractive News Summarisation of BBC News Articles (XSum)
- **Pool C:** `C3` — Image Captioning with CNN Encoder and LSTM Decoder (Flickr8k)

---

## Directory Navigation

| Task ID | Task Description | Modality | Primary Metric | Notebook Link | Report PDF Link |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **A1** | Breast Cancer Diagnosis | Numerical | Recall, F1, ROC-AUC | [A1 Notebook](./A1_Breast_Cancer/A1_notebook.ipynb) | [70175747_A1_Report.pdf](./A1_Breast_Cancer/report/70175747_A1_Report.pdf) |
| **A2 (Graded)** | Concrete Compressive Strength | Numerical | RMSE, MAE, R² | [A2 Notebook](./A2_Concrete_Strength/A2_notebook.ipynb) | [70175747_A2_Report.pdf](./A2_Concrete_Strength/report/70175747_A2_Report.pdf) |
| **A3** | Dry Bean Variety Recognition | Numerical | Macro-F1 | [A3 Notebook](./A3_Dry_Bean/A3_notebook.ipynb) | [70175747_A3_Report.pdf](./A3_Dry_Bean/report/70175747_A3_Report.pdf) |
| **B1 (Graded)** | Fraudulent Job Postings | Numerical + Text | F1 (fraud), PR-AUC | [B1 Notebook](./B1_Fake_Job_Postings/B1_notebook.ipynb) | [70175747_B1_Report.pdf](./B1_Fake_Job_Postings/report/70175747_B1_Report.pdf) |
| **B2** | Wine Critic Scores | Numerical + Text | MAE, RMSE, R² | [B2 Notebook](./B2_Wine_Reviews/B2_notebook.ipynb) | [70175747_B2_Report.pdf](./B2_Wine_Reviews/report/70175747_B2_Report.pdf) |
| **B3** | Clothing Review Star Ratings | Numerical + Text | Macro-F1, Ordinal MAE | [B3 Notebook](./B3_Clothing_Reviews/B3_notebook.ipynb) | [70175747_B3_Report.pdf](./B3_Clothing_Reviews/report/70175747_B3_Report.pdf) |
| **C1 (Graded)** | English-to-Urdu Translation | Seq2Seq (Text→Text) | sacreBLEU, chrF | [C1 Notebook](./C1_English_Urdu_Translation/C1_notebook.ipynb) | [70175747_C1_Report.pdf](./C1_English_Urdu_Translation/report/70175747_C1_Report.pdf) |
| **C2** | News Summarisation (XSum) | Seq2Seq (Text→Text) | ROUGE-1/2/L | [C2 Notebook](./C2_News_Summarisation/C2_notebook.ipynb) | [70175747_C2_Report.pdf](./C2_News_Summarisation/report/70175747_C2_Report.pdf) |
| **C3** | Image Captioning (Flickr8k) | Seq2Seq (Image→Text)| BLEU-1..4 | [C3 Notebook](./C3_Image_Captioning/C3_notebook.ipynb) | [70175747_C3_Report.pdf](./C3_Image_Captioning/report/70175747_C3_Report.pdf) |

---

## Environment Setup & Reproduction

### 1. Requirements Installation
Create a Python 3.11+ virtual environment and install dependencies:
```bash
python -m venv venv
# On Windows:
venv\Scripts\activate
# On Linux/macOS:
source venv/bin/activate

pip install -r requirements.txt
```

### 2. Running the Notebooks
Each folder contains a fully self-contained notebook that downloads/loads the required datasets, runs EDA, executes pipelines without data leakage, trains and tunes models, and generates evaluation plots into `figures/`.

Launch Jupyter:
```bash
jupyter notebook
```
Navigate to any task directory (e.g., `A2_Concrete_Strength/A2_notebook.ipynb`) and select **Kernel -> Restart & Run All**.

---

## Academic Integrity & Compliance
- **No Data Leakage:** All scalers, encoders, and vectorizers are fitted strictly on the training partition.
- **Reproducibility:** Fixed random seeds (`seed=42`) used throughout all tasks.
- **AI Use Disclosure:** Detailed in [AI_DISCLOSURE.md](./AI_DISCLOSURE.md) and inside every task's 2-page report.
