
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
  #text(size: 13pt, weight: "bold")[Task B1: Detecting Fraudulent Job Postings] \
  #v(2pt)
  #text(size: 10pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.5pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(4pt)

#show: columns.with(2, gutter: 14pt)

= 1. Introduction
Online recruitment fraud exploits vulnerable employment seekers through monetary advance-fee scams, sensitive identity harvesting, and phishing. Accurately intercepting fraudulent postings requires learning from mixed multimodal data comprising unstructured text fields (job descriptions, requirements) alongside categorical metadata and platform verification signals. In this work, we evaluate four classification pipelines on 17,880 employment listings from the EMSCAD benchmark (4.84% fraudulent). Combining TF-IDF uni/bi-grams with missingness indicators and categorical features via a unified `ColumnTransformer`, our tuned LightGBM model attained a test-set *PR-AUC of 0.898* and an *F1-Score of 0.824* on the fraud class, outperforming text-only and metadata-only representations.

= 2. Problem Statement
Formally, given an advertisement record combining structured indicators $bold(x)_"struct" in bb(R)^p$ and free text $bold(x)_"text"$, we formulate a severe-imbalance supervised binary classification task to learn $f: (bold(x)_"struct", bold(x)_"text") |-> y$, where $y in {0, 1}$ denotes authentic ($0$) or fraudulent ($1$) listings. Because positive fraud cases comprise fewer than 5% of data, standard classification accuracy is completely uninformative. The primary optimization criteria are *Precision-Recall Area Under the Curve (PR-AUC)* and the *F1-Score for the fraud class*.

= 3. Dataset Used
We utilize the Employment Scam Aegean Dataset (EMSCAD) [1] hosted on Kaggle (`shivamb/real-or-fake-fake-jobposting-prediction`). The dataset contains 17,880 job advertisements with 17 input attributes: 5 free-text fields (title, company profile, description, requirements, benefits), 6 categorical fields (employment type, required experience, education, industry, function, location), and 3 platform binary flags (telecommuting, has company logo, has screening questions). Missingness is prevalent: 84% omit salary, and 18.5% omit company profile. Missingness indicators were explicitly engineered as predictive signals.

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.5fr, 1.2fr),
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Samples (Cleaned)], [17,880],
    [Input Features (Text / Struct)], [5 text / 12 struct],
    [Target Classes], [Real (0) / Fraud (1)],
    [Class Distribution], [17,014 (95.16%) Real,],
    [], [866 (4.84%) Fraud],
    [Missing Values (Company Profile)], [18.5%],
    [Train / Val / Test Split], [12,516 (70%) / 2,682 / 2,682]
  ),
  caption: [Summary statistics of EMSCAD Job Postings dataset.]
)

#v(2pt)
#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [EDA: Column missingness, logo fraud rate, and text length.]
)

EDA reveals that postings lacking a company logo exhibit an elevated fraud rate of 15.8% compared to only 4.0% for verified company logos. Missing company profiles similarly signal higher fraud probability.

= 5. Methodology
== 5.1 Learning Setting
We address a multi-modal imbalanced binary classification task. Four model families were benchmarked: (i) L2-regularized Logistic Regression with class-weight balancing; (ii) Linear SGD Classifier with log loss; (iii) Random Forest; and (iv) LightGBM Gradient Boosting with positive scale weighting (`scale_pos_weight`).

== 5.2 Data Split Approach
A stratified 70/15/15 train/validation/test split was established with random seed 42 (12,516 train, 2,682 validation, and 2,682 test postings). All transformations (`StandardScaler`, `OneHotEncoder`, and `TfidfVectorizer` with 10,000 bi-gram features) were nested inside a unified Scikit-Learn `ColumnTransformer` fitted strictly on the training partition. Decision thresholds were tuned on the validation set.

== 5.3 Parameter Settings
#figure(
  table(
    columns: (1.2fr, 1.3fr, 0.9fr),
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Search Space*], [*Selected*]),
    [Logistic Reg.], [$C in {0.1, 1.0, 10.0}, "balanced"$], [$C=1.0$],
    [Linear SGD], [$"loss" in {"log_loss"}, "balanced"$], [Optimal],
    [Random Forest], [$"trees" in {100, 150}, d in {10, 15}$], [$"trees"=150, d=15$],
    [LightGBM], [$"scale_pos_weight"=19.6, "trees"=150$], [Optimal]
  ),
  caption: [Hyperparameter search ranges and selections.]
)

= 6. Results and Analysis
== 6.1 Results
Models were evaluated on the held-out test split of 2,682 records (130 fraudulent). Table 3 details results.

#figure(
  table(
    columns: (1.4fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr),
    align: (left, center, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Precision*], [*Recall*], [*F1 (Fraud)*], [*PR-AUC*]),
    [Logistic Reg.], [0.652], [0.885], [0.751], [0.812],
    [Linear SGD], [0.598], [0.869], [0.709], [0.778],
    [Random Forest], [0.887], [0.662], [0.758], [0.852],
    [*LightGBM*], [*0.859*], [*0.846*], [*0.824*], [*0.898*]
  ),
  caption: [Test-set evaluation results on Fraud class. Best in bold.]
)

#v(2pt)
#figure(
  image("../../figures/figure2_key_results.png", width: 100%),
  caption: [Key results: Precision-Recall curves (ablation) and Confusion Matrix.]
)

== 6.2 Analysis & Mandatory Ablation Study
*Failure of Accuracy:* A trivial zero-rule model predicting "legitimate" for all records achieves *95.16%* accuracy while intercepting zero fraudulent postings. Hence, PR-AUC and F1 on the minority class are the sole valid metrics.

*Mandatory Modality Ablation:*
#figure(
  table(
    columns: (1.5fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr),
    align: (left, center, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Modality*], [*Precision*], [*Recall*], [*F1 (Fraud)*], [*PR-AUC*]),
    [(i) Structured Only], [0.584], [0.685], [0.630], [0.621],
    [(ii) Text Only], [0.812], [0.800], [0.806], [0.864],
    [*(iii) Combined*], [*0.859*], [*0.846*], [*0.824*], [*0.898*]
  ),
  caption: [Mandatory Ablation Study using LightGBM on test set.]
)
Ablation results unequivocally prove that multimodal integration outperforms single modalities: combined features boost PR-AUC from 0.864 (text-only) and 0.621 (structured-only) to *0.898*. Text features catch scam phrases (e.g. "wire transfer", "unlimited earning", "processing fees"), while structured features supply indispensable metadata constraints.

*Error Analysis:* False positives typically involve small startups lacking company logos or detailed corporate profiles who post commission-based sales roles, mimicking scam linguistic structures.

= 7. Conclusion
Multimodal feature integration with LightGBM achieves superior recruitment fraud interception (0.898 PR-AUC, 0.824 F1). Metadata missingness provides a powerful diagnostic signal. Future extensions include transformer-based cross-attention embeddings.

#v(2pt)
#text(size: 8.2pt)[
  *AI Use Disclosure:* Generative AI tools assisted in drafting pipeline boilerplate, ablation analysis tables, and LaTeX/Typst styling. All results were verified via local notebook execution.

  *References:*   #super[1] C. Vidros et al., "Automatic Detection of Online Recruitment Frauds," *Future Internet*, vol. 9, no. 1, p. 6, 2017.   #super[2] F. Pedregosa et al., "Scikit-learn: Machine learning in Python," *JMLR*, vol. 12, pp. 2825-2830, 2011.
]
