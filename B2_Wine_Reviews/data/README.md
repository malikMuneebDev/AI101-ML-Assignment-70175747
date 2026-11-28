# Dataset: Wine Reviews (WineEnthusiast)

- **Source:** Kaggle (`zynicide/wine-reviews`)
- **File:** `winemag-data-130k-v2.csv`
- **Donor:** Scraped from WineEnthusiast Magazine
- **Instances:** ≈ 129,971 raw reviews across 13 columns (contains ~9,983 duplicate reviews that must be removed prior to partitioning).
- **Target:** `points` (critic rating on a 80–100 scale, mean ≈ 88.4)
- **Features:**
  - `description`: Free-text tasting notes (~40 words per review)
  - `price`: Numeric bottle price in USD (partially missing)
  - `country`, `province`, `variety`, `winery`, `taster_name`: Categorical metadata

## How to Load
The dataset can be downloaded using `kagglehub`:
```python
import kagglehub
path = kagglehub.dataset_download("zynicide/wine-reviews")
# Loads winemag-data-130k-v2.csv
```
Or directly from the official Kaggle dataset page.
