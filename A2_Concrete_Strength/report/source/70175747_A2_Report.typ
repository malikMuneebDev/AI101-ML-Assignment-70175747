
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
  #text(size: 13pt, weight: "bold")[Task A2: Predicting Concrete Compressive Strength] \
  #v(2pt)
  #text(size: 10pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.5pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(4pt)

#show: columns.with(2, gutter: 14pt)

= 1. Introduction
Concrete compressive strength verification traditionally requires destructive hydraulic compression testing after an extensive 28-day water-curing cycle. Accurate empirical prediction of compressive strength directly from mixture proportions and curing duration eliminates operational delays, prevents material waste, and enhances structural safety. In this investigation, we compare five regression paradigms---Ordinary Least Squares, Polynomial Ridge Regression, Random Forest, Gradient Tree Boosting, and a Multi-Layer Perceptron (MLP)---on 1,030 standardized concrete batches. By incorporating domain-derived features ($w/c$ ratio and $log("age")$), Gradient Boosting achieved a test RMSE of *4.316 MPa* and $R^2$ of *0.925*, delivering a *45.9%* error reduction over the standard linear baseline.

= 2. Problem Statement
Formally, given an input vector $bold(x) in bb(R)^d$ specifying the mix proportions of cement, blast-furnace slag, fly ash, water, superplasticizer, coarse aggregate, fine aggregate ($"kg/m"^3$), and curing age (days), we formulate a supervised regression task to learn $f: bold(x) |-> y$, where $y in bb(R)^+$ denotes the 28-day equivalent compressive strength in MPa. The optimization objectives are *Root Mean Squared Error (RMSE)*, *Mean Absolute Error (MAE)*, and the *Coefficient of Determination ($R^2$)*.

= 3. Dataset Used
We utilize the Concrete Compressive Strength dataset from the UCI Machine Learning Repository (Dataset ID: 165) donated by Prof. I-Cheng Yeh [1]. The dataset contains 1,030 concrete mixtures across 8 quantitative input ingredients. The target compressive strength spans from 2.33 MPa to 82.60 MPa ($mu = 35.82, sigma = 16.71$). There are zero missing entries. Two domain-engineered features were added prior to modeling: Abram's water/cement ratio ($w/c = "water"/"cement"$) and logarithmic curing duration ($log("age")$).

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.5fr, 1.2fr),
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Samples (Cleaned)], [1,030],
    [Features (Raw / Engineered)], [8 / 10],
    [Target Range (MPa)], [2.33 -- 82.60],
    [Target Mean $plus.minus$ Std (MPa)], [35.82 $plus.minus$ 16.71],
    [Missing Values (%)], [0.0%],
    [Train / Test Split], [824 (80%) / 206 (20%)]
  ),
  caption: [Summary statistics of Concrete Strength dataset.]
)

#v(2pt)
#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [EDA: Age skewness (3.27), strength vs age, and w/c ratio.]
)

Exploratory data analysis confirms severe positive skewness in curing age ($"skew" = 3.27$), with clusters at 7, 14, 28, 56, and 90 days. Concrete strength displays rapid early gain before asymptotically plateauing, violating linear assumptions.

= 5. Methodology
== 5.1 Learning Setting
We address a supervised continuous regression task. Model architectures were chosen to benchmark increasing functional complexity: (i) OLS Linear Regression as the parametric linear baseline; (ii) Degree-2 Polynomial Ridge Regression to evaluate second-order interaction terms; (iii) Random Forest to assess bagged non-linear partitioning; (iv) Gradient Tree Boosting to evaluate sequentially boosted trees; and (v) an MLP neural network with ReLU activations.

== 5.2 Data Split Approach
An 80/20 train/test split was performed with fixed random seed 42 (824 training mixes, 206 test mixes). All standardisation (`StandardScaler`) was strictly nested inside Scikit-Learn `Pipeline` objects to prevent data leakage from the test split. Model hyperparameters were tuned using 5-fold cross-validation exclusively on the training set.

== 5.3 Parameter Settings
#figure(
  table(
    columns: (1.2fr, 1.3fr, 0.9fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Search Space*], [*Selected*]),
    [Poly + Ridge], [$"deg" in {1, 2}, alpha in {0.1, 1, 10, 50}$], [$"deg"=2, alpha=10.0$],
    [Random Forest], [$"trees" in {50, 100, 200}, d in {5, 10, oo}$], [$"trees"=200, d=15$],
    [Gradient Boost], [$"lr"=0.08, d=4, n=150$], [Default / Tuned],
    [MLP Regressor], [$"layers"=(64, 32), "relu", "adam"$], [Early stopping]
  ),
  caption: [Hyperparameter search ranges and selections.]
)

= 6. Results and Analysis
== 6.1 Results
Performance metrics evaluated on the identical held-out test partition (206 samples) are presented in Table 3.

#figure(
  table(
    columns: (1.4fr, 0.8fr, 0.8fr, 0.8fr),
    align: (left, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*MAE (MPa)*], [*RMSE (MPa)*], [*$R^2$*]),
    [Linear Reg. (Raw)], [6.164], [7.978], [0.744],
    [Linear Reg. (Eng.)], [5.666], [7.351], [0.783],
    [Poly + Ridge], [4.947], [6.467], [0.832],
    [Random Forest], [3.284], [5.086], [0.896],
    [*Gradient Boost*], [*2.809*], [*4.316*], [*0.925*],
    [MLP Regressor], [4.693], [6.196], [0.846]
  ),
  caption: [Test-set evaluation results. Best value in bold.]
)

#v(2pt)
#figure(
  image("../../figures/figure2_key_results.png", width: 100%),
  caption: [Key results: Predicted vs Actual and Residual plots for GBDT.]
)

== 6.2 Analysis
*Under-performance of Linear Baseline:* The raw linear model performed poorly ($R^2 = 0.744, "RMSE" = 7.978$ MPa) because chemical hydration violates the fundamental assumption of linear additivity. The true physical relationship between compressive strength and curing time is logarithmic ($"Strength" prop log("age")$), while strength scales inversely with the water-to-cement ratio ($"Strength" prop 1/(w/c)$).

*Impact of Feature Engineering:* Adding $log("age")$ and $w/c$ directly improved Linear Regression ($R^2$ raised from 0.744 to 0.783, RMSE dropped from 7.978 to 7.351 MPa). While tree ensembles can capture non-linear steps, explicit ratio features reduced variance and tree depth requirements, enabling Gradient Boosting to reach $R^2 = 0.925$.

*Error Distribution & Feature Attribution:* Residual analysis reveals that the largest prediction errors cluster at extreme young ages ($< 7$ days) where hydration reactions are highly temperature and humidity dependent. Feature importance confirms that curing age (35.2%), cement content (24.1%), and water/cement ratio (18.6%) dominate the predictive physics.

= 7. Conclusion
Ensemble gradient boosting combined with physically grounded feature engineering delivers accurate, reliable predictions ($R^2 = 0.925$, RMSE 4.316 MPa). Linear models fail due to non-linear hydration kinetics. Future work could integrate cement mineralogy phases ($C_3 S, C_2 S$).

#v(2pt)
#text(size: 8.2pt)[
  *AI Use Disclosure:* Generative AI tools assisted in drafting boilerplate pipelines, hyperparameter search grids, and LaTeX/Typst formatting. All results were verified via local notebook execution.

  *References:*   #super[1] I-C. Yeh, "Modeling of strength of high-performance concrete using artificial neural networks," *Cem. Concr. Res.*, vol. 28, no. 12, pp. 1797-1808, 1998.   #super[2] F. Pedregosa et al., "Scikit-learn: Machine learning in Python," *JMLR*, vol. 12, pp. 2825-2830, 2011.
]
