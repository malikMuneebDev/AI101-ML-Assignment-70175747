# Dataset: Dry Bean Variety Recognition

- **Source:** UCI Machine Learning Repository (Dataset ID: 602)
- **URL:** [https://archive.ics.uci.edu/dataset/602/dry+bean+dataset](https://archive.ics.uci.edu/dataset/602/dry+bean+dataset)
- **Donors:** Murat Koklu and Ilker Ali Ozkan (Selcuk University, Turkey)
- **Instances:** 13,611 grains of registered dry bean varieties
- **Classes (7):**
  1. `Dermason` (3,546)
  2. `Sira` (2,636)
  3. `Seker` (2,027)
  4. `Horoz` (1,928)
  5. `Cali` (1,630)
  6. `Barbunya` (1,322)
  7. `Bombay` (522)
- **Features:** 16 geometric shape features and aspect descriptors extracted via computer vision:
  `Area`, `Perimeter`, `MajorAxisLength`, `MinorAxisLength`, `AspectRatio`, `Eccentricity`,
  `ConvexArea`, `EquivDiameter`, `Extent`, `Solidity`, `roundness`, `Compactness`,
  `ShapeFactor1`, `ShapeFactor2`, `ShapeFactor3`, `ShapeFactor4`.

## How to Load
The dataset can be fetched via `ucimlrepo`:
```python
from ucimlrepo import fetch_ucirepo
bean = fetch_ucirepo(id=602)
X = bean.data.features
y = bean.data.targets
```
