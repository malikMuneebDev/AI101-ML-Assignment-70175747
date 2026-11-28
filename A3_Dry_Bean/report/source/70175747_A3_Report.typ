
#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.5cm, left: 1.4cm, right: 1.4cm)
)
#set text(
  font: "Times New Roman",
  size: 9.2pt,
  lang: "en"
)
#set par(justify: true, leading: 0.50em)

#align(center)[
  #text(size: 13pt, weight: "bold")[Task A3: Dry Bean Variety Recognition from Shape Features] \
  #v(2pt)
  #text(size: 10pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.5pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(4pt)

#show: columns.with(2, gutter: 14pt)

= 1. Introduction
Automated seed sorting and seed variety identification are indispensable for certified agricultural production and quality assurance in bulk grain processing. Manual sorting of dry beans is labor-intensive, subjective, and prone to fatigue due to morphometric overlap between closely related cultivars. In this investigation, we train and benchmark four multi-class classification frameworks---Multinomial Logistic Regression, Random Forest, Support Vector Machine (RBF kernel), and an MLP Neural Network---to categorize 13,611 grains into seven registered Turkish varieties. Our primary finding is that the tuned RBF Support Vector Machine achieved a test-set *Macro-F1 of 0.9348* and an *Accuracy of 93.39%*, successfully addressing class imbalance and achieving over 98% of peak performance with only $k=8$ PCA components.

= 2. Problem Statement
Formally, given a feature vector $bold(x) in bb(R)^16$ describing geometric shape and form factors extracted from grain imagery, we formulate a 7-class supervised classification task to learn $f: bold(x) |-> y$, where $y in {0, 1, ..., 6}$ designates one of the seven dry bean varieties: *Barbunya, Bombay, Cali, Dermason, Horoz, Seker*, or *Sira*. Given severe class imbalance ranging from 522 samples (Bombay) to 3,546 samples (Dermason), the primary metric of success is *Macro-Averaged F1-Score (Macro-F1)*, accompanied by Weighted-F1 and Accuracy.

= 3. Dataset Used
We utilize the Dry Bean Dataset from the UCI Machine Learning Repository (Dataset ID: 602) donated by Koklu and Ozkan [1]. The dataset comprises 13,611 grain images acquired via high-resolution computer vision. Each grain is described by 16 numeric features: 12 dimensional attributes (Area, Perimeter, MajorAxisLength, MinorAxisLength, AspectRatio, Eccentricity, ConvexArea, EquivDiameter, Extent, Solidity, roundness, Compactness) and 4 specialized shape factors ($"SF"_1, ..., "SF"_4$). There are zero missing entries.

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.5fr, 1.2fr),
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Samples (Cleaned)], [13,611],
    [Features (Numeric / Categorical)], [16 / 0],
    [Target Classes (Varieties)], [7 registered cultivars],
    [Class Distribution], [Dermason 3546, Sira 2636,],
    [], [Seker 2027, Horoz 1928,],
    [], [Cali 1630, Barbunya 1322,],
    [], [Bombay 522],
    [Missing Values (%)], [0.0%],
    [Train / Val / Test Split], [9,527 (70%) / 2,042 / 2,042]
  ),
  caption: [Summary statistics of Dry Bean dataset.]
)

#v(2pt)
#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [EDA: Class frequency distribution and 2-D PCA projection.]
)

Exploratory analysis demonstrates substantial collinearity: Area, ConvexArea, and Perimeter exhibit pairwise correlations exceeding $r = 0.99$. 2-D PCA projection reveals distinct clusters for Bombay and Horoz, while Dermason and Sira show extensive spatial overlap.

= 5. Methodology
== 5.1 Learning Setting
We adopt a multi-class supervised learning formulation. Four model families were compared: (i) Multinomial Logistic Regression as the convex linear benchmark; (ii) Random Forest to evaluate bagged orthogonal tree partitions; (iii) Support Vector Machine with an RBF kernel to capture non-linear decision hyperplanes; and (iv) an MLP neural network with two hidden layers.

== 5.2 Data Split Approach
To avoid information leakage, a stratified 70/15/15 train/validation/test split was established with random seed 42 (9,527 train, 2,042 validation, and 2,042 test grains). `StandardScaler` was strictly fitted on the training split only and applied to validation/test partitions.

== 5.3 Parameter Settings
#figure(
  table(
    columns: (1.2fr, 1.3fr, 0.9fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Search Space*], [*Selected*]),
    [Logistic Reg.], [$"weight" in {"None", "balanced"}$], [$"balanced"$],
    [SVM (RBF)], [$C in {0.1, 1.0, 10.0}, gamma="scale"$], [$C=10.0$],
    [Random Forest], [$"trees" in {50, 100, 200}, d in {10, 15, oo}$], [$"trees"=200, d=15$],
    [MLP Classifier], [$"layers"=(128, 64), "adam", "relu"$], [Early stopping]
  ),
  caption: [Hyperparameter search ranges and selections.]
)

= 6. Results and Analysis
== 6.1 Results
Evaluation on the identical held-out test split (2,042 samples) is reported in Table 3.

#figure(
  table(
    columns: (1.4fr, 0.8fr, 0.8fr, 0.8fr),
    align: (left, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Accuracy*], [*Macro-F1*], [*Weighted-F1*]),
    [Logistic Reg. (None)], [0.9231], [0.9255], [0.9232],
    [Logistic Reg. (Bal.)], [0.9212], [0.9287], [0.9216],
    [Random Forest], [0.9236], [0.9288], [0.9238],
    [*SVM (RBF Kernel)*], [*0.9339*], [*0.9348*], [*0.9340*],
    [MLP Classifier], [0.9295], [0.9317], [0.9298]
  ),
  caption: [Test-set evaluation results. Best value in bold.]
)

#v(2pt)
#figure(
  image("../../figures/figure2_confusion_matrix.png", width: 100%),
  caption: [Key results: 7x7 Confusion Matrix for best SVM (RBF) model.]
)

== 6.2 Analysis
*Confusion Analysis:* As shown in the confusion matrix, the most pronounced misclassifications occur between *Sira* and *Dermason* (63 true Sira misclassified as Dermason, 42 true Dermason misclassified as Sira). This occurs because both varieties share near-identical compactness ($approx 0.80$) and roundness ($approx 0.89$), differing primarily in subtle area shifts. *Barbunya* and *Cali* also show minor mutual confusion due to their shared kidney-shaped elongation.

*Class Weighting Trade-Off:* Comparing `class_weight=None` against `class_weight='balanced'` in Logistic Regression demonstrates that class weighting increases Macro-F1 from 0.9255 to *0.9287* by raising minority Bombay recall from 97.4% to 100%, with an acceptable marginal cost of 0.19% in overall accuracy.

*PCA Dimensionality Reduction:*
#figure(
  image("../../figures/figure3_pca_macro_f1.png", width: 95%),
  caption: [Test Macro-F1 score vs number of PCA components (k).]
)
Evaluating the best SVM model on $k in {2, 4, 8, 16}$ PCA components yields Macro-F1 scores of 0.8354 ($k=2$), 0.9103 ($k=4$), 0.9281 ($k=8$), and 0.9348 ($k=16$). Remarkably, just *8 PCA components* capture 99.28% of full-feature Macro-F1, comfortably satisfying the 98% retention threshold while halving model input dimensions.

= 7. Conclusion
Non-linear margin separation with an RBF Support Vector Machine provides superior variety recognition across all seven bean cultivars. Sira and Dermason exhibit the primary morphometric confusion. Dimensionality reduction confirms that 8 orthogonal PCA components preserve full diagnostic fidelity.

#v(2pt)
#text(size: 8.2pt)[
  *AI Use Disclosure:* Generative AI tools assisted in drafting boilerplate scripts, dimensionality sweep plotting, and LaTeX/Typst styling. All code and figures were verified locally.

  *References:*   #super[1] M. Koklu and I. A. Ozkan, "Multiclass classification of dry beans using computer vision and machine learning techniques," *Comput. Electron. Agric.*, vol. 174, p. 105507, 2020.   #super[2] F. Pedregosa et al., "Scikit-learn: Machine learning in Python," *JMLR*, vol. 12, pp. 2825-2830, 2011.
]
