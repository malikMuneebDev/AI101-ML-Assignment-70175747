# Dataset: Concrete Compressive Strength

- **Source:** UCI Machine Learning Repository (Dataset ID: 165)
- **URL:** [https://archive.ics.uci.edu/dataset/165/concrete+compressive+strength](https://archive.ics.uci.edu/dataset/165/concrete+compressive+strength)
- **Donor:** Prof. I-Cheng Yeh (Department of Information Management, Chung-Hua University, Taiwan)
- **Instances:** 1,030 experimental concrete mixes
- **Features:** 8 quantitative input variables:
  1. `Cement` (kg in a m³ mixture)
  2. `Blast Furnace Slag` (kg in a m³ mixture)
  3. `Fly Ash` (kg in a m³ mixture)
  4. `Water` (kg in a m³ mixture)
  5. `Superplasticizer` (kg in a m³ mixture)
  6. `Coarse Aggregate` (kg in a m³ mixture)
  7. `Fine Aggregate` (kg in a m³ mixture)
  8. `Age` (days from 1 to 365)
- **Target:** `Concrete compressive strength` (MPa)

## How to Load
The dataset can be loaded programmatically using `ucimlrepo`:
```python
from ucimlrepo import fetch_ucirepo
concrete = fetch_ucirepo(id=165)
X = concrete.data.features
y = concrete.data.targets
```
Or downloaded directly from the UCI archive URL.
