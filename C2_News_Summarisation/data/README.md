# Task C2 Dataset Documentation: XSum (Extreme Summarisation)

## Source & Provenance
- **Dataset:** `EdinburghNLP/xsum` via Hugging Face `datasets`.
- **Reference:** S. Narayan, S. B. Cohen, and M. Lapata, "Don't Give Me the Details, Just the Summary! Topic-Driven Abstractive Summarization," *EMNLP 2018*.
- **Collection:** 226,711 BBC news articles (2010--2017) accompanied by single-sentence professional summaries written by journalists.

## Subsampling Protocol (Course Specification)
To satisfy rigorous academic evaluation within compute constraints, official splits were sampled using seed 42:
- **Training Subset:** 20,000 articles (from 204,045)
- **Validation Subset:** 1,000 articles (from 11,332)
- **Test Subset:** 1,000 articles (from 11,334)

## Dataset Statistics & Extreme Abstractiveness
- **Mean / Median Article Length:** 371.1 / 299 words (95th percentile: 909 words).
- **Mean / Median Summary Length:** 21.6 / 21 words (95th percentile: 30 words).
- **Compression Ratio:** 18.0x mean compression.
- **Novel Bigrams in Ground-Truth Summaries:** **83.7%**. Unlike CNN/DailyMail where summaries quote verbatim sentences, XSum requires high-level semantic synthesis, causing extractive heuristics (Lead-1) to fail.
