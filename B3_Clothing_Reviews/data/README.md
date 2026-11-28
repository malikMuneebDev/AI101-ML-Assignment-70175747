# Task B3 Dataset Documentation: Women's Clothing E-Commerce Reviews

## Dataset Origin & Provenance
- **Source:** Kaggle Women's Clothing E-Commerce Reviews dataset published by nicapotato.
- **Context:** Anonymous reviews collected from a major women's clothing retailer.
- **Total Records:** 23,486 reviews across 1,206 clothing IDs.
- **Usable Records:** 22,641 reviews containing non-null textual review content.

## Schema & Variables
1. `Clothing ID`: Categorical product identifier.
2. `Age`: Customer age (integer years, range 18 - 99).
3. `Title`: Review headline string.
4. `Review Text`: Detailed customer text review.
5. `Rating`: Target ordinal variable (1 to 5 stars).
6. `Recommended IND`: Binary flag indicating whether reviewer recommends the product. **STRICTLY EXCLUDED TO AVOID DATA LEAKAGE.**
7. `Positive Feedback Count`: Number of community helpful votes.
8. `Division Name`: High-level apparel category (`General`, `General Petite`, `Initmates`).
9. `Department Name`: Department categorization (`Dresses`, `Tops`, `Bottoms`, `Intimate`, `Jackets`, `Trend`).
10. `Class Name`: Specific garment type (`Dresses`, `Blouses`, `Knits`, `Pants`, etc.).

## Target Distribution & Severe Class Imbalance
- Star 1: 821 reviews (3.6%)
- Star 2: 1,549 reviews (6.8%)
- Star 3: 2,823 reviews (12.5%)
- Star 4: 4,908 reviews (21.7%)
- Star 5: 12,540 reviews (55.4%)

## Data Leakage Prevention Protocol
The variable `Recommended IND` is strongly correlated with rating (almost all 4 and 5 ratings have Recommended=1, while 1 and 2 ratings have Recommended=0). To evaluate genuine NLP text and metadata comprehension, `Recommended IND` was completely purged from the pipeline prior to model training.
