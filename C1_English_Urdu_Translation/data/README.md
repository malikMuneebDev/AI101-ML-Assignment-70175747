# Task C1 Dataset Documentation: OPUS-100 English-Urdu Parallel Corpus

## Source & License
- **Dataset:** `Helsinki-NLP/opus-100` (`en-ur` configuration) via Hugging Face `datasets`.
- **Origin:** Multi-domain parallel corpus (OpenSubtitles, GNOME/KDE localization, religious & web texts).
- **Load Command:** `load_dataset("Helsinki-NLP/opus-100", "en-ur")`

## Cleaning Pipeline Counts
| Filter Step | Train | Validation | Test |
| :--- | ---: | ---: | ---: |
| Raw Pairs | 753,913 | 2,000 | 2,000 |
| Non-Empty | 753,913 | 2,000 | 2,000 |
| Exact Deduplication | 724,408 | 1,860 | 1,871 |
| Length Ratio <= 3.0 | 719,690 | 1,829 | 1,842 |
| Max Tokens <= 30 | 432,566 | 1,354 | 1,362 |
| Target Urdu Script (`U+0600-U+06FF`) | 431,215 | 1,331 | 1,334 |

## Compute & Subsampling Note
Model 1 (Bi-GRU + Bahdanau Attention) was trained on 3,000 stratified-random cleaned training pairs (seed=42) on a 4-core CPU and evaluated against pretrained `Helsinki-NLP/opus-mt-en-ur` on the full 1,334 cleaned test pairs.
