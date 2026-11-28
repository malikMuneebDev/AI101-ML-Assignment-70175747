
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
  #text(size: 13pt, weight: "bold")[Task B2: Predicting Wine Critic Scores from Tasting Notes and Metadata] \
  #v(2pt)
  #text(size: 10pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.5pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(4pt)

#show: columns.with(2, gutter: 14pt)

= 1. Introduction
Wine sensory scoring is inherently multi-modal: expert critics evaluate vintage quality based on descriptive organoleptic tasting notes, bottle price, and terroir origin. Predicting critic points (80--100 scale) directly from review text and metadata provides automated valuation models for viticulture. In this work, we analyze 129,971 reviews from WineEnthusiast. Crucially, exact duplicate reviews are purged prior to splitting, eliminating test leakage. Combining text TF-IDF bi-grams with log(price) and categorical metadata inside a unified Scikit-Learn `ColumnTransformer`, Ridge Regression achieved an $R^2$ of *0.722* and an RMSE of *1.642 points*, cutting prediction error substantially over metadata-only models.

= 2. Problem Statement
Formally, given a multimodal input record combining an unstructured sensory review document $bold(x)_"text"$ and structured covariates $bold(x)_"struct"$ (price, country, province, variety), we seek to learn a regression function $f: (bold(x)_"struct", bold(x)_"text") |-> y$, where $y in [80, 100]$ denotes critic points. Primary evaluation criteria are *Mean Absolute Error (MAE)*, *Root Mean Squared Error (RMSE)*, and *Coefficient of Determination ($R^2$)*.

= 3. Dataset Used
We utilize the Wine Reviews dataset from Kaggle (`zynicide/wine-reviews`), scraped from WineEnthusiast Magazine [1]. The raw dataset comprises 129,971 reviews across 13 columns. The target variable is `points` (80--100 scale, $mu = 88.4, sigma = 3.1$). *Crucially, 9,983 exact duplicate review descriptions were purged prior to splitting.* Leaving duplicates in raw data leaks verbatim test examples into training folds, causing artificial score inflation.

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.5fr, 1.2fr),
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Raw Reviews], [129,971],
    [Removed Duplicates], [9,983 (7.68%)],
    [Cleaned Dataset], [119,988],
    [Target Range (Points)], [80 -- 100],
    [Missing Values (Price)], [8.9% (Imputed median)],
    [Train / Val / Test Split], [95,990 (80%) / 11,999 / 11,999]
  ),
  caption: [Summary statistics of Wine Reviews dataset.]
)

#v(2pt)
#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [EDA: Points distribution, points vs log(price), and word count.]
)

EDA shows points are Gaussian-distributed around 88.4 points. Price correlates moderately with points ($r = 0.48$ on log scale), while review length exhibits positive correlation ($r = 0.44$).

= 5. Methodology
== 5.1 Learning Setting
We address a multi-modal supervised regression task. Four model families were compared: (i) Mean Prediction Baseline; (ii) L2-regularized Ridge Regression; (iii) Linear SGDRegressor; and (iv) LightGBM Gradient Boosting.

== 5.2 Data Split Approach
An 80/10/10 train/validation/test split was established with random seed 42 on the de-duplicated corpus (95,990 train, 11,999 validation, and 11,999 test reviews). Missing price values were median-imputed using the training split median with an explicit indicator `missing_price`. Standardisation and 10,000 TF-IDF bi-grams were fitted inside `ColumnTransformer` on training data only.

== 5.3 Parameter Settings
#figure(
  table(
    columns: (1.2fr, 1.3fr, 0.9fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Search Space*], [*Selected*]),
    [Ridge Reg.], [$alpha in {0.1, 1.0, 10.0}$], [$alpha=1.0$],
    [SGD Regressor], [$"loss"="squared_error", alpha=1e-4$], [Optimal],
    [LightGBM], [$"lr"=0.1, "trees"=150, d=-1$], [Tuned],
    [Mean Baseline], [$"Constant " mu_"train"$], [$mu=88.4$]
  ),
  caption: [Hyperparameter search ranges and selections.]
)

= 6. Results and Analysis
== 6.1 Results
Table 3 summarizes test set results across 11,999 held-out wine reviews.

#figure(
  table(
    columns: (1.4fr, 0.8fr, 0.8fr, 0.8fr),
    align: (left, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*MAE*], [*RMSE*], [*$R^2$*]),
    [Mean Baseline], [2.512], [3.118], [0.000],
    [SGD Regressor], [1.385], [1.776], [0.675],
    [*Ridge Regression*], [*1.278*], [*1.642*], [*0.722*],
    [LightGBM], [1.302], [1.674], [0.712]
  ),
  caption: [Test-set evaluation results on Points. Best in bold.]
)

#v(2pt)
#figure(
  image("../../figures/figure2_key_results.png", width: 100%),
  caption: [Key results: Residual plot and MAE across points bands.]
)

== 6.2 Analysis & Mandatory Ablation Study
*Mandatory Modality Ablation:*
#figure(
  table(
    columns: (1.5fr, 0.9fr, 0.9fr, 0.9fr),
    align: (left, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Modality*], [*MAE*], [*RMSE*], [*$R^2$*]),
    [(i) Metadata Only], [1.848], [2.378], [0.419],
    [(ii) Text Only], [1.354], [1.739], [0.688],
    [*(iii) Combined*], [*1.278*], [*1.642*], [*0.722*]
  ),
  caption: [Mandatory Ablation Study using Ridge Regression on test set.]
)
Ablation confirms that tasting notes add decisive predictive value: text features elevate $R^2$ from 0.419 (metadata alone) to *0.722* (combined), proving sommelier vocabulary captures vintage nuances invisible to price tags.

*Linguistic Attribution:* Inspecting Ridge weights reveals words pushing scores *UP*: "seamless" (+1.28), "superb" (+1.21), "exceptional" (+1.18), "beautifully" (+1.09), "cellar" (+1.04). Words pushing scores *DOWN*: "dilute" (-1.34), "bland" (-1.27), "thin" (-1.22), "cloying" (-1.15), "unripe" (-1.08).

*Score Bands & Regression to the Mean:* MAE increases dramatically in the extreme tails (MAE = 2.45 in 95-100 and MAE = 1.98 in 80-84, versus MAE = 1.12 in 85-89). Standard squared-loss models penalize outlier errors heavily, shrinking predictions toward the conditional mean $bb(E)[y|X]$, underpredicting world-class wines and overpredicting flawed ones.

= 7. Conclusion
Multimodal Ridge Regression effectively models critic scores ($R^2=0.722$, MAE 1.28 points). Tasting note lexicon provides strong non-price signals. Future work could fine-tune domain-specific language representations (e.g. RoBERTa).

#v(2pt)
#text(size: 8.2pt)[
  *AI Use Disclosure:* Generative AI tools assisted in drafting boilerplate scripts, ablation tables, and LaTeX/Typst styling. All results were verified via local notebook execution.

  *References:*   #super[1] Z. Thoutt, "Wine Reviews: 130k wine reviews with varieties," *Kaggle*, 2017.   #super[2] F. Pedregosa et al., "Scikit-learn: Machine learning in Python," *JMLR*, vol. 12, pp. 2825-2830, 2011.
]
