# Task C3 Dataset Documentation: Flickr8k Image Captioning

## Source & License
- **Dataset:** Flickr8k (`adityajn105/flickr8k` on Kaggle).
- **Origin:** M. Hodosh, P. Young, and J. Hockenmaier, "Framing Image Description as a Ranking Task: Data, Models and Evaluation Metrics," *JAIR 2013*.
- **Scale:** 8,091 images paired with 5 crowdsourced captions each (40,455 captions total).

## Image-Level Splitting Protocol (Zero-Leakage)
Splitting must occur at the image level rather than caption level so all five ground-truth captions stay in the same split:
- **Training Set:** 6,000 images (30,000 captions)
- **Validation Set:** 1,000 images (5,000 captions)
- **Test Set:** 1,091 images (5,455 captions)

## Vocabulary & Preprocessing
- **Raw Vocabulary:** 8,828 unique words.
- **Minimum-Frequency Threshold (>= 5):** 2,991 vocabulary tokens.
- **Caption Statistics:** Mean length 10.8 tokens, median 10 tokens, 95th percentile 18 tokens.
- **Feature Extraction:** Pretrained MobileNetV2 (1280-dim) and ResNet-18 (512-dim) cached locally.
