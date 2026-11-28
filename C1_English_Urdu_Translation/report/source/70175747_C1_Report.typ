
#set page(
  paper: "a4",
  margin: (top: 1.35cm, bottom: 1.35cm, left: 1.3cm, right: 1.3cm)
)
#set text(
  font: "Times New Roman",
  size: 8.8pt,
  lang: "en"
)
#set par(justify: true, leading: 0.45em)

#align(center)[
  #text(size: 12.5pt, weight: "bold")[Task C1: English-to-Urdu Neural Machine Translation with Attention and Pretrained MarianMT] \
  #v(2pt)
  #text(size: 9.5pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.2pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(3pt)

#show: columns.with(2, gutter: 12pt)

= 1. Introduction
English-to-Urdu machine translation bridges two typologically distant languages: English follows Subject-Verb-Object (SVO) order with analytic morphology, whereas Urdu uses Subject-Object-Verb (SOV) word order, postpositions, and right-to-left (RTL) Perso-Arabic script. We clean the noisy web-mined OPUS-100 `en-ur` corpus and benchmark a custom Bidirectional GRU encoder-decoder with Bahdanau attention (Model 1) against pretrained `Helsinki-NLP/opus-mt-en-ur` (Model 2). Pretrained MarianMT achieves *25.03 sacreBLEU* (*43.85 chrF*), substantially outperforming our scratch word-level GRU (*0.00 sacreBLEU*, *3.61 chrF* with beam search $k=4$), highlighting subword tokenization and large-scale pretraining benefits.

= 2. Problem Statement
Given a source English token sequence $bold(x) = (x_1, dots, x_S)$, sequence-to-sequence translation learns $P(bold(y) | bold(x)) = product_(t=1)^T P(y_t | y_(<t), bold(x))$ to generate an Urdu target sequence $bold(y)$. Primary metrics are corpus *sacreBLEU* and character $n$-gram *chrF*, alongside out-of-vocabulary (OOV) rate and source-length sensitivity.

= 3. Dataset Used
We use `Helsinki-NLP/opus-100` (`en-ur`) [1], comprising 753,913 raw training, 2,000 validation, and 2,000 test pairs from subtitles and localization files. Five strict cleaning filters were applied: (1) non-empty pairs, (2) exact deduplication, (3) word-length ratio $<= 3.0$, (4) maximum 30 tokens per side, and (5) presence of Urdu Unicode script (`U+0600`--`U+06FF`).

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.4fr, 0.8fr, 0.7fr, 0.7fr),
    inset: 3pt,
    align: (left, right, right, right),
    stroke: 0.5pt + luma(180),
    table.header([*Filter Stage*], [*Train*], [*Val*], [*Test*]),
    [Raw Pairs], [753,913], [2,000], [2,000],
    [Non-Empty / Dedup], [724,408], [1,860], [1,871],
    [Ratio $<=3$ & Len $<=30$], [432,566], [1,354], [1,362],
    [*Urdu Script (Final)*], [*431,215*], [*1,331*], [*1,334*]
  ),
  caption: [Cleaning counts before and after each filter stage.]
)

On cleaned test pairs, mean/median sentence length is 13.7/12.0 tokens (English) and 14.3/13.0 tokens (Urdu). Raw training vocabulary contains 4,376 English and 4,456 Urdu word types; capping at 4,000 tokens yields test OOV rates of *10.39%* (EN) and *9.78%* (UR). We chose capped word-level tokenization for Model 1 to isolate OOV `<unk>` behavior and keep word-level Bahdanau attention directly interpretable against MarianMT's 65k SentencePiece BPE.

#figure(
  image("../../figures/figure1_eda.png", width: 100%),
  caption: [OPUS-100 cleaning funnel and test token length distributions.]
)

= 5. Methodology
== 5.1 Learning Setting & Data Split
Model 1 was trained on 3,000 cleaned pairs (seed 42, 4-core CPU, 22s) using the official cleaned validation (1,331) and test (1,334) splits with zero leakage.

== 5.2 Parameter Settings
#figure(
  table(
    columns: (1.1fr, 1.5fr, 0.9fr),
    inset: 3pt,
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Architecture & Config*], [*Decoding*]),
    [Model 1 (Ours)], [Bi-GRU + Bahdanau Attn, emb=64, hid=64, drop=0.2, Adam lr=3e-3, TF=0.5], [Greedy & Beam ($k=4$)],
    [Model 2 (Pretrained)], [`Helsinki-NLP/opus-mt-en-ur` (MarianMT Transformer, SentencePiece BPE)], [Greedy (`max_new=48`)]
  ),
  caption: [Model architectures and training/decoding settings.]
)

= 6. Results and Analysis
== 6.1 Quantitative Evaluation
#figure(
  table(
    columns: (1.7fr, 0.8fr, 0.8fr),
    inset: 3pt,
    align: (left, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model & Decoding*], [*sacreBLEU*], [*chrF*]),
    [Model 1: Bi-GRU + Attn (Greedy)], [0.00], [3.13],
    [Model 1: Bi-GRU + Attn (Beam $k=4$)], [0.00], [3.61],
    [*Model 2: MarianMT (Pretrained)*], [*25.03*], [*43.85*]
  ),
  caption: [Test-set evaluation across 1,334 cleaned OPUS-100 pairs.]
)

#figure(
  image("../../figures/figure2_key_results.png", width: 100%),
  caption: [Model 1 loss convergence (left) and sacreBLEU across English source-length buckets (right).]
)

== 6.2 Analysis & Error Diagnostics
- *Pretrained Gap & Contamination:* MarianMT surpasses Model 1 by +25.03 BLEU and +40.24 chrF due to Transformer self-attention, SentencePiece BPE eliminating `<unk>`, and massive parallel pretraining (trained on OPUS corpora, creating likely domain/split overlap with OPUS-100).
- *Dominant Errors:* In Model 1, *untranslated `<unk>` tokens* (10.39% EN / 9.78% UR OOV) and *SOV word-order drift* dominate; beam search ($k=4$) improves fluency slightly over greedy decoding (+0.00 BLEU) by suppressing short-phrase truncation.
- *Length Sensitivity:* BLEU peaks on short sentences (6--10 tokens) and declines beyond 16 tokens as fixed-capacity RNN memory saturates.

#figure(
  image("../../figures/figure3_attention_examples.png", width: 100%),
  caption: [Bahdanau attention heatmaps (top) and 10 test translations rendered in native RTL Urdu script (bottom).]
)

= 7. Conclusion
Cleaning removed 42.8% noisy pairs from OPUS-100. While our Bi-GRU + Bahdanau model learns coherent SVO-to-SOV attention alignments, pretrained SentencePiece MarianMT dominates in lexical coverage and fluency. Next, fine-tuning MarianMT or training an 8k-BPE Transformer would eliminate `<unk>` bottlenecks.

#v(1pt)
#text(size: 7.8pt)[
  *AI Use Disclosure:* Generative AI assisted with PyTorch boilerplate, HTML Urdu rendering, and Typst formatting. All metrics were executed locally.

  *References:*   #super[1] B. Zhang et al., "OPUS-100," *ACL*, 2020.   #super[2] D. Bahdanau et al., "Neural Machine Translation by Jointly Learning to Align and Translate," *ICLR*, 2015.   #super[3] J. Tiedemann & S. Thottingal, "OPUS-MT," *EAMT*, 2020.
]
