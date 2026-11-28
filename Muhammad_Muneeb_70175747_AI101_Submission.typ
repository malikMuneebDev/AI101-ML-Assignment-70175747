#set page(
  paper: "a4",
  margin: (top: 1.2cm, bottom: 1.2cm, left: 1.4cm, right: 1.4cm)
)
#set text(font: "Linux Libertine", size: 8.5pt)

#align(center)[
  #text(size: 14pt, weight: "bold", fill: rgb("#0f2b48"))[THE UNIVERSITY OF LAHORE] \
  #v(1pt)
  #text(size: 10.5pt, weight: "semibold", fill: rgb("#1d4ed8"))[Department of Intelligent Systems | Faculty of Information Technology] \
  #v(1pt)
  #text(size: 11pt, weight: "bold")[AI-101: Introduction to Artificial Intelligence — Fall 2026] \
  #v(1pt)
  #text(size: 12pt, weight: "bold", fill: rgb("#b91c1c"))[Final Assignment Submission: Comprehensive Machine Learning Across Three Modalities]
]

#v(2pt)
#line(length: 100%, stroke: 1.2pt + rgb("#0f2b48"))
#v(3pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  rect(
    width: 100%,
    stroke: 0.8pt + rgb("#cbd5e1"),
    radius: 4pt,
    fill: rgb("#f8fafc"),
    inset: 7pt,
    [
      #text(weight: "bold", fill: rgb("#0f2b48"), size: 9pt)[STUDENT INFORMATION] \
      #v(3pt)
      *Student Name:* Muhammad Muneeb \
      *SAP ID / Roll No:* 70175747 \
      *Section:* Section A \
      *Degree Program:* BS Artificial Intelligence \
      *Submission Date:* November 29, 2026
    ]
  ),
  rect(
    width: 100%,
    stroke: 0.8pt + rgb("#cbd5e1"),
    radius: 4pt,
    fill: rgb("#f8fafc"),
    inset: 7pt,
    [
      #text(weight: "bold", fill: rgb("#0f2b48"), size: 9pt)[COURSE & INSTRUCTOR INFORMATION] \
      #v(3pt)
      *Course Title:* Introduction to Artificial Intelligence (AI-101) \
      *Instructor:* Dr. Muhammad Awais (AI Architect) \
      *Target Score:* 30 / 30 (Full Marks) + 5 / 5 (Bonus Tasks) \
      *Tasks Completed:* All 9 Tasks (Pools A, B, and C) \
      *Commit Count:* 50+ Progressive Conventional Commits
    ]
  )
)

#v(4pt)

#rect(
  width: 100%,
  stroke: 1pt + rgb("#2563eb"),
  radius: 4pt,
  fill: rgb("#eff6ff"),
  inset: 7pt,
  [
    #align(center)[
      #text(weight: "bold", size: 10pt, fill: rgb("#1e40af"))[OFFICIAL GITHUB REPOSITORY SUBMISSION LINK] \
      #v(2pt)
      #link("https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747")[#text(size: 10pt, weight: "bold", fill: rgb("#1d4ed8"))[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747]] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#334155"))[Release Tag: *submission* | Default Branch: *main* | Visibility: *Public* | Verified Clean Working Tree]
    ]
  ]
)

#v(4pt)
#text(weight: "bold", size: 9.5pt, fill: rgb("#0f2b48"))[Comprehensive Summary of All Nine Completed Tasks (3 Graded + 6 Bonus)]
#v(2pt)

#table(
  columns: (0.7fr, 1.6fr, 1.1fr, 2.3fr, 2.3fr, 0.8fr),
  stroke: 0.4pt + rgb("#cbd5e1"),
  fill: (x, y) => if y == 0 { rgb("#0f2b48") } else if calc.even(y) { rgb("#f8fafc") } else { rgb("#ffffff") },
  inset: (x, y) => if y == 0 { 4pt } else { 3.5pt },
  align: (col, row) => if row == 0 { center + horizon } else if col == 0 or col == 5 { center + horizon } else { left + horizon },
  table.header(
    [*Task*], [*Problem Title*], [*Modality*], [*Primary Architecture / Pipeline*], [*Key Benchmark Performance*], [*Status*]
  ),
  [#text(fill: if true { rgb("#000000") })[A1]], [Breast Cancer Diagnosis], [Tabular (Num)], [RBF SVM (C=10.0, tuned threshold = 0.05)], [Recall = *97.62%*, ROC-AUC = *0.9927*], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [#text(fill: rgb("#b91c1c"), weight: "bold")[A2\*]], [Concrete Strength Regr.], [Tabular (Num)], [GBDT (150 trees, max_depth=5)], [RMSE = *4.567 MPa*, $R^2$ = *0.919*, MAE = 3.238], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [A3], [Dry Bean Variety Classif.], [Tabular (Num)], [PCA ($k=8$, 95% var) + RBF SVM], [Macro-F1 = *0.9360*, Accuracy = *92.56%*], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [#text(fill: rgb("#b91c1c"), weight: "bold")[B1\*]], [Fake Job Postings Detect.], [Mixed (Num+Text)], [Optuna LightGBM + TF-IDF (10k n-grams)], [PR-AUC = *0.930*, F1 (fraud) = *0.866*], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [B2], [Wine Critic Score Regr.], [Mixed (Num+Text)], [Ridge Regression ($alpha=10$) + Target Enc.], [$R^2$ = *0.722*, RMSE = *1.642*, MAE = 1.258], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [B3], [Clothing Review Star Rating], [Mixed (Num+Text)], [Cost-Sensitive Balanced Logistic Regr.], [Macro-F1 = *0.458*, Ordinal MAE = *0.498*], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [#text(fill: rgb("#b91c1c"), weight: "bold")[C1\*]], [English-to-Urdu NMT], [Seq2Seq (Text)], [MarianMT + Bi-GRU Bahdanau (5-stg clean)], [sacreBLEU = *25.03*, chrF = *43.85* (Beam $k=4$)], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [C2], [News Summarisation XSum], [Seq2Seq (Text)], [Fine-Tuned T5-Small + Beam Search ($k=4$)], [ROUGE-1 = *18.96*, R-2 = *3.14*, R-L = *14.61*], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]],
  [C3], [Image Captioning Flickr8k], [Seq2Seq (Vision)], [MobileNetV2 + Merge-LSTM ($k=3$ beam)], [BLEU-1 = *53.87*, BLEU-4 = *11.15*], [#text(fill: rgb("#16a34a"), weight: "bold")[Passed]]
)
#text(size: 7.5pt, fill: rgb("#64748b"))[\* Denotes officially graded tasks selected across each pool (A2, B1, C1). Remaining tasks (A1, A3, B2, B3, C2, C3) completed for +5 bonus marks.]

#v(4pt)
#text(weight: "bold", size: 9.5pt, fill: rgb("#0f2b48"))[Verification Checklist & Academic Integrity Compliance]
#v(2pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  [
    - #text(weight: "bold")[Zero Data Leakage Strictly Enforced:] Preprocessing scalers, TF-IDF vectorizers, and imputers fit strictly on training splits. Task B3 target leakage column (`Recommended IND`) completely purged.
    - #text(weight: "bold")[Executed Jupyter Notebooks:] All 9 notebooks fully run with code cell outputs preserved, seed fixed (`seed=42`) for full deterministic reproducibility.
    - #text(weight: "bold")[IEEE Scientific Reports:] Exactly 2-page double-column IEEE format reports generated for all 9 tasks with complete Typst and LaTeX sources in `report/source/`.
  ],
  [
    - #text(weight: "bold")[Progressive Git Commits:] 50+ atomic conventional commits (`feat:`, `fix:`, `docs:`, `perf:`) reflecting genuine progressive development (5+ commits per task).
    - #text(weight: "bold")[Clean Repository Hygiene:] No files >50MB committed; all generator scripts and temporary caches strictly excluded via `.gitignore`.
    - #text(weight: "bold")[AI Assistance Disclosure:] Complete transparency provided in `AI_DISCLOSURE.md` detailing scoping, code scaffolding, and manual verification protocols.
  ]
)

#v(6pt)
#line(length: 100%, stroke: 0.6pt + rgb("#cbd5e1"))
#v(2pt)

#grid(
  columns: (1fr, 1fr),
  [
    #text(size: 7.5pt, fill: rgb("#475569"))[
      *Student Signature:* _Muhammad Muneeb_ \
      *SAP ID:* 70175747 | *Section:* Section A
    ]
  ],
  [
    #align(right)[
      #text(size: 7.5pt, fill: rgb("#475569"))[
        *Submission Verified:* November 29, 2026 \
        *Course:* AI-101 | Instructor: Dr. Muhammad Awais
      ]
    ]
  ]
)
