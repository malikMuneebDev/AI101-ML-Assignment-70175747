
#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.5cm, left: 1.4cm, right: 1.4cm)
)
#set text(
  font: "Times New Roman",
  size: 9.1pt,
  lang: "en"
)
#set par(justify: true, leading: 0.48em)

#align(center)[
  #text(size: 13pt, weight: "bold")[Task B3: Predicting E-Commerce Clothing Review Star Ratings Under Severe Class Imbalance] \
  #v(2pt)
  #text(size: 10pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.5pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(4pt)

#show: columns.with(2, gutter: 14pt)

= 1. Introduction
Customer review star ratings provide essential quantitative feedback in e-commerce ecosystems, yet ratings exhibit extreme positive skew—satisfied customers write five-star reviews far more frequently than dissatisfied ones. Predicting exact ordinal star ratings ($1$--$5$) from unstructured review text and garment metadata tests model sensitivity to minority classes. In this study, we benchmark 5-class ordinal rating prediction and 3-class sentiment re-framing across 22,641 women's clothing reviews. *Crucially, we enforce a strict zero-leakage protocol by discarding `Recommended IND`*, as recommendation status trivially encodes rating polarity. Cost-sensitive Logistic Regression improves Macro-F1 from 0.403 (unweighted) to *0.458* while minimizing Ordinal MAE to *0.498*.

= 2. Problem Statement
Given a customer review combining unstructured text $bold(x)_"text"$ (title concatenated with body) and structured covariates $bold(x)_"struct"$ (age, helpful feedback count, review length, apparel division, department, and class), we learn $f: (bold(x)_"struct", bold(x)_"text") |-> y in \{1, 2, 3, 4, 5\}$. Evaluation tracks *Accuracy*, *Macro-F1*, *Weighted-F1*, *Per-Class Recall*, and *Ordinal MAE* ($1/N sum |y_i - hat(y)_i|$). Additionally, we re-frame $y$ into 3 sentiment strata: Negative ($1$--$2$), Neutral ($3$), and Positive ($4$--$5$).

= 3. Dataset Used
We analyze the Kaggle Women's E-Commerce Clothing Reviews dataset [1]. Of 23,486 raw records, 845 rows lack `Review Text` and are dropped, yielding 22,641 usable reviews. To strictly eliminate leakage, the binary field `Recommended IND` is purged prior to modeling.

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.5fr, 1.2fr),
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Raw / Cleaned Reviews], [23,486 / 22,641],
    [Class 1 / 2 / 3], [821 (3.6%) / 1,549 (6.8%) / 2,823 (12.5%)],
    [Class 4 / 5], [4,908 (21.7%) / 12,540 (55.4%)],
    [Leakage Field Dropped], [`Recommended IND`],
    [Train / Val / Test (70/15/15)], [15,848 / 3,396 / 3,397]
  ),
  caption: [Summary statistics of cleaned Women's Clothing Reviews dataset.]
)

#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [EDA: Rating imbalance (55.4% 5-star), review word count distribution, and TF-IDF distinctive unigrams.]
)

EDA reveals stark positive skewness (5-star reviews outnumber 1-star by 15:1). Furthermore, 1-star and 2-star reviews show higher median length as dissatisfied buyers elaborate on sizing or fabric defects, whereas 5-star reviews feature concise praise terms ("perfection", "compliments", "flattering").

= 5. Methodology
== 5.1 Learning Setting & Feature Engineering
We evaluate supervised multi-class classification across five pipelines: Majority Dummy, Logistic Regression (Unweighted vs. Balanced), Linear SVM (Balanced SGD hinge loss), and LightGBM GBDT. Text (`Title + Review Text`) is encoded via 5,000-dim sublinear TF-IDF (1--2 n-grams, English stop-words removed). Numeric covariates (`Age`, `log1p(Positive Feedback Count)`, character length, word count) are standardized; `Division`, `Department`, and `Class` are one-hot encoded.

== 5.2 Data Split & Leakage Control
A stratified 70/15/15 split preserves exact star distributions across training (15,848), validation (3,396), and test (3,397) sets. All scalers, one-hot encoders, and TF-IDF vocabularies are fitted strictly on training data.

= 6. Results and Analysis
== 6.1 5-Class Classification Benchmark
#figure(
  table(
    columns: (1.6fr, 0.65fr, 0.75fr, 0.7fr, 0.65fr),
    align: (left, center, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Acc*], [*Macro-F1*], [*W-F1*], [*MAE*]),
    [Majority Dummy], [0.554], [0.143], [0.395], [0.816],
    [LogReg (Unweighted)], [0.639], [0.403], [0.606], [0.477],
    [*LogReg (Balanced)*], [*0.608*], [*0.458*], [*0.623*], [*0.498*],
    [Linear SVM (Bal. SGD)], [0.634], [0.444], [0.623], [0.494],
    [LightGBM (Balanced)], [0.608], [0.437], [0.616], [0.505]
  ),
  caption: [Test-set 5-star evaluation (N=3,397). Balanced models recover minority recall.]
)

#figure(
  image("../../figures/figure2_key_results.png", width: 100%),
  caption: [Normalized 5x5 confusion matrix (LR Balanced) and Modality Ablation comparison.]
)

Unweighted Logistic Regression attains 63.9% overall accuracy solely by favoring 4- and 5-star predictions, yielding low minority recalls (1-star: 14.6%, 2-star: 14.7%). Applying inverse-frequency class weights (`class_weight='balanced'`) boosts 1-star recall to *42.3%*, 2-star recall to *32.8%*, and 3-star recall to *40.8%*, elevating Macro-F1 from 0.403 to *0.458*.

== 6.2 Mandatory Modality Ablation & 3-Class Re-framing
#figure(
  table(
    columns: (1.6fr, 0.7fr, 0.8fr, 0.75fr, 0.7fr),
    align: (left, center, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Modality (LR Balanced)*], [*Acc*], [*Macro-F1*], [*W-F1*], [*MAE*]),
    [(i) Metadata Only], [0.273], [0.198], [0.318], [1.550],
    [(ii) Text Only], [0.608], [0.457], [0.621], [0.500],
    [*(iii) Combined Fusion*], [*0.608*], [*0.458*], [*0.623*], [*0.498*]
  ),
  caption: [Mandatory Ablation Study isolating Metadata vs. Text vs. Combined.]
)

Metadata alone carries weak rating signal (Macro-F1 0.198), whereas TF-IDF review text drives core separability (0.457). Fusing both modalities maximizes Macro-F1 (*0.458*). When re-framed into 3 coarse sentiment classes (Negative 1--2, Neutral 3, Positive 4--5), balanced Logistic Regression achieves *79.4% accuracy* and *0.619 Macro-F1*, with per-class recalls of 55.5% (Neg), 52.1% (Neu), and 87.1% (Pos).

== 6.3 Error Analysis
Figure 2 demonstrates strong diagonal/near-diagonal structure: errors occur predominantly between adjacent ordinal stars ($|y - hat(y)| = 1$). Star 3 reviews represent the hardest boundary, often containing mixed sentiment ("cute fabric but runs small").

= 7. Conclusion
Enforcing zero leakage (`Recommended IND` excluded) and class-balanced optimization enables robust recovery of dissatisfied reviews without sacrificing ordinal calibration (MAE 0.498). Future directions include fine-tuning ordinal transformers (e.g., DeBERTa) with cumulative link loss.

#v(2pt)
#text(size: 8.2pt)[
  *AI Use Disclosure:* Generative AI assisted with experiment scripting and Typst formatting. All metrics and splits were executed locally.

  *References:*   #super[1] nicapotato, "Women's E-Commerce Clothing Reviews," *Kaggle*, 2018.   #super[2] F. Pedregosa et al., "Scikit-learn," *JMLR*, 2011.   #super[3] G. Ke et al., "LightGBM," *NeurIPS*, 2017.
]
