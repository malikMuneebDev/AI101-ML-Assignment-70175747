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
  #text(size: 13pt, weight: "bold")[Task A1: Breast Cancer Diagnosis from Cell-Nucleus Measurements] \
  #v(2pt)
  #text(size: 10pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.5pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(4pt)

#show: columns.with(2, gutter: 14pt)

= 1. Introduction
Breast cancer diagnosis via fine-needle aspiration (FNA) cytology is a high-stakes clinical problem where classification errors carry asymmetric medical costs. Missing an active malignancy (false negative) delays crucial surgical or pharmacological intervention, leading to poor clinical prognoses, whereas a false alarm (false positive) merely warrants confirmatory secondary biopsy. In this study, we benchmark four supervised classification models---Logistic Regression, Support Vector Machine (RBF kernel), Random Forest, and Gradient Boosting---on 569 digitized nuclear morphology samples. Under a leakage-free standardisation protocol, the tuned Support Vector Machine and Random Forest classifiers both achieved *97.37%* test accuracy and *100.0%* precision on malignant samples, with Logistic Regression reaching a maximum ROC-AUC of *0.9960*.

= 2. Problem Statement
Formally, given an input feature vector $bold(x) in bb(R)^30$ measuring cell nucleus geometry, we aim to learn an optimal decision hypothesis $f: bold(x) |-> y$, where $y in {0, 1}$ indicates benign ($0$) or malignant ($1$) pathology. The target metric is *Recall* on the malignant class ($"Recall" = "TP"/("TP"+"FN")$) along with *F1-Score* and *ROC-AUC*, subject to the clinical constraint that false negatives must be minimized during patient triage.

= 3. Dataset Used
We use the Breast Cancer Wisconsin (Diagnostic) dataset from the UCI Machine Learning Repository (Dataset ID: 17) [1]. Collected at the University of Wisconsin Hospitals by Wolberg, Street, and Mangasarian, instances represent digitized FNA biopsies of breast masses. Ten nuclear properties are recorded: radius, texture, perimeter, area, smoothness, compactness, concavity, concave points, symmetry, and fractal dimension. Each property is summarized across three statistics: mean, standard error (SE), and worst value (mean of three largest values), yielding 30 continuous real-valued inputs. Zero missing values exist across all 569 instances. The target is encoded such that malignant is positive ($1$) and benign is negative ($0$).

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.5fr, 1.2fr),
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Samples (Cleaned)], [569],
    [Features (Numeric / Categorical)], [30 / 0],
    [Target Classes], [Malignant (1) / Benign (0)],
    [Class Balance (M / B)], [212 (37.3%) / 357 (62.7%)],
    [Missing Values (%)], [0.0%],
    [Train / Test Split], [455 (80%) / 114 (20%)]
  ),
  caption: [Dataset statistics for Wisconsin Breast Cancer.]
)

#v(2pt)
#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [EDA: Class balance and correlation matrix of nuclear mean features.]
)

Exploratory analysis demonstrates heavy collinearity among geometric properties: radius, perimeter, and area exhibit pairwise Pearson correlations exceeding $r = 0.98$, reflecting deterministic geometric dependencies ($P = 2 pi r, A = pi r^2$).

= 5. Methodology
== 5.1 Learning Setting
We formulate the task as supervised binary classification. We contrast four model paradigms: (i) L2-penalized Logistic Regression as a convex linear baseline; (ii) Support Vector Machine with an RBF kernel to capture non-linear margins in high-dimensional space; (iii) Random Forest to assess bagged decorrelated decision trees; and (iv) Gradient Boosting to evaluate sequentially boosted shallow trees.

== 5.2 Data Split Approach
To avoid data snooping and information leakage, a stratified 80/20 train/test split was established with random seed 42 (yielding 455 training and 114 test instances). Feature standardisation (`StandardScaler`) was strictly enclosed inside Scikit-Learn `Pipeline` objects, ensuring scaling parameters ($mu, sigma$) were fitted exclusively on training folds. Hyperparameter tuning was conducted via 5-fold stratified cross-validation on the training set.

== 5.3 Parameter Settings
#figure(
  table(
    columns: (1.2fr, 1.3fr, 0.9fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Search Space*], [*Selected*]),
    [Logistic Reg.], [$C in {0.01, 0.1, 1.0, 10.0}$], [$C = 1.0$],
    [SVM (RBF)], [$C in {0.1, 1.0, 10.0}, gamma in {"scale", 0.01}$], [$C=1.0, gamma="scale"$],
    [Random Forest], [$"trees" in {50, 100, 200}, d in {3, 5, 8, oo}$], [$"trees"=100, d=8$],
    [Gradient Boost], [$"learning_rate"=0.1, d=3, "n"=100$], [Default]
  ),
  caption: [Hyperparameter search space and optimal values.]
)

= 6. Results and Analysis
== 6.1 Results
All models were evaluated on the identical held-out test split of 114 samples (42 malignant, 72 benign).

#figure(
  table(
    columns: (1.2fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr),
    align: (left, center, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Accuracy*], [*Recall*], [*F1-Score*], [*ROC-AUC*]),
    [Logistic Reg.], [0.9649], [0.9286], [0.9512], [*0.9960*],
    [*SVM (RBF)*], [*0.9737*], [*0.9286*], [*0.9630*], [0.9927],
    [*Random Forest*], [*0.9737*], [*0.9286*], [*0.9630*], [0.9950],
    [Gradient Boost], [0.9649], [0.9048], [0.9500], [0.9947]
  ),
  caption: [Test-set evaluation results. Best values in bold.]
)

#v(2pt)
#figure(
  image("../../figures/figure2_key_results.png", width: 100%),
  caption: [Key results: Test ROC curves and Confusion Matrix for SVM.]
)

== 6.2 Analysis
*Model Superiority & Accuracy Hazards:* Accuracy is highly deceptive in oncology triage. A dummy model predicting the majority class (benign) achieves 62.7% accuracy while yielding zero recall on malignant patients. SVM (RBF) and Random Forest demonstrated the highest F1-scores (*0.9630*) with perfect precision (*1.0000*), producing zero false positive alarms on the test set.

*Decision Threshold Tuning:* In clinical practice, threshold calibration allows shifting operating points along the ROC curve. Lowering the decision threshold from $t=0.50$ down to $t=0.05$ boosts malignant recall to *97.62%* (41 out of 42 malignant tumors correctly flagged), reducing false negatives from 3 to 1. This safety margin costs 24.07% in precision (dropping to 75.93%), which is clinically preferable as false positives simply proceed to harmless confirmatory testing.

*Feature Importance & Collinearity:* Feature importance and coefficients identify worst concave points, worst radius, and worst texture as the strongest diagnostic markers. When ablating the 6 collinear perimeter and area features, Logistic Regression accuracy and recall remained invariant at *96.49%* and *92.86%*, confirming that radius sufficiently encapsulates cell nucleus scale.

= 7. Conclusion
Standardized SVM (RBF) and Random Forest models provide robust diagnostic sensitivity with zero false alarms at default thresholds. Threshold modulation enables near-perfect sensitivity for high-risk triage. Future work could incorporate deep learning representations directly on whole-slide biopsy images.

#v(2pt)
#text(size: 8.2pt)[
  *AI Use Disclosure:* Generative AI tools were used for code boilerplate, plotting assistance, and LaTeX/Typst styling. All code was verified by running locally.

  *References:* \
  #super[1] W. H. Wolberg et al., "Breast Cancer Wisconsin (Diagnostic)," UCI ML Repository, 1995. \
  #super[2] F. Pedregosa et al., "Scikit-learn: Machine learning in Python," JMLR, vol. 12, pp. 2825-2830, 2011.
]
