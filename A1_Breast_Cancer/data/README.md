# Dataset: Breast Cancer Wisconsin (Diagnostic)

- **Source:** UCI Machine Learning Repository (Dataset ID: 17) / Scikit-Learn Built-in Dataset
- **URL:** [https://archive.ics.uci.edu/dataset/17/breast+cancer+wisconsin+diagnostic](https://archive.ics.uci.edu/dataset/17/breast+cancer+wisconsin+diagnostic)
- **Creators:** Dr. William H. Wolberg, W. Nick Street, Olvi L. Mangasarian (University of Wisconsin)
- **Instances:** 569 (212 Malignant, 357 Benign)
- **Features:** 30 continuous real-valued nuclear shape features computed from digitized images of fine needle aspirates (FNA).
- **Target:** Diagnosis (`M` = malignant [encoded as 1], `B` = benign [encoded as 0]).

## How to Load
The dataset can be loaded programmatically without requiring manual file downloads:
```python
from sklearn.datasets import load_breast_cancer
data = load_breast_cancer(as_frame=True)
X = data.data
y = data.target
```
Or via `ucimlrepo`:
```python
from ucimlrepo import fetch_ucirepo
cancer = fetch_ucirepo(id=17)
X = cancer.data.features
y = cancer.data.targets
```
