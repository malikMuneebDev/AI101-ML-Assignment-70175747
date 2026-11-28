# Dataset: Real or Fake Job Postings (EMSCAD)

- **Source:** Kaggle (`shivamb/real-or-fake-fake-jobposting-prediction`) / Employment Scam Aegean Dataset (EMSCAD)
- **URL:** [https://www.kaggle.com/datasets/shivamb/real-or-fake-fake-jobposting-prediction](https://www.kaggle.com/datasets/shivamb/real-or-fake-fake-jobposting-prediction)
- **Donors:** University of the Aegean, Laboratory of Information & Communication Systems Security (ICBSS)
- **Instances:** 17,880 total job postings (17,014 legitimate, 866 fraudulent ≈ 4.84%)
- **Attributes (17 inputs + 1 target):**
  - **Text Fields:** `title`, `company_profile`, `description`, `requirements`, `benefits`
  - **Categorical Fields:** `employment_type`, `required_experience`, `required_education`, `industry`, `function`, `location`
  - **Binary Flags:** `telecommuting`, `has_company_logo`, `has_questions`
  - **Target:** `fraudulent` (0 = Real, 1 = Fake / Fraudulent)

## How to Load
The dataset can be downloaded using the Kaggle API or `kagglehub`:
```python
import kagglehub
path = kagglehub.dataset_download("shivamb/real-or-fake-fake-jobposting-prediction")
# Reads fake_job_postings.csv
```
Or directly from the official Kaggle dataset page.
