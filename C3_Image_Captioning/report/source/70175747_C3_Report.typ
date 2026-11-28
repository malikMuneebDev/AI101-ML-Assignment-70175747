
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
  #text(size: 12.5pt, weight: "bold")[Task C3: Image Captioning with CNN Encoders and Merge LSTM Decoders] \
  #v(2pt)
  #text(size: 9.5pt)[Muhammad Muneeb #h(8pt)|#h(8pt) Roll No: 70175747 #h(8pt)|#h(8pt) Section: Section A] \
  #text(size: 8.2pt)[Repository: #underline[https://github.com/malikMuneebDev/AI101-ML-Assignment-70175747] #h(6pt)|#h(6pt) Instructor: Dr. Muhammad Awais]
]
#v(3pt)

#show: columns.with(2, gutter: 12pt)

= 1. Introduction
Image captioning synthesizes computer vision and natural language processing to generate coherent descriptive sentences from visual scenes. In this investigation, we benchmark deep sequence generation on the Flickr8k corpus (8,091 images, 40,455 captions). We enforce strict image-level partitioning (6,000 train, 1,000 val, 1,091 test images) ensuring zero reference leakage. We evaluate a "Merge" architecture pairing CNN feature extractors with an LSTM text decoder, comparing MobileNetV2 (Model 1) against ResNet-18 (Model 2) under Greedy, Beam ($k=3$), and Beam ($k=5$) decoding. Model 1 with Beam search ($k=3$) achieves *52.53% BLEU-1* and *10.36% BLEU-4*, establishing that beam decoding improves $n$-gram precision at the cost of lexical diversity.

= 2. Problem Statement
Given an input RGB image $bold(I) in bb(R)^(3 times H times W)$, a frozen CNN encoder extracts a latent feature representation $bold(v) = phi(bold(I))$. The decoder models the conditional probability $P(bold(y)|bold(v)) = product_(t=1)^T P(y_t | y_(<t), bold(v))$ to output word tokens $bold(y) = (y_1, dots, y_T)$. Evaluation tracks corpus *BLEU-1* through *BLEU-4* against all five ground-truth references, distinct word counts, and qualitative error typology.

= 3. Dataset Used
We utilize the Flickr8k dataset [1], containing 8,091 everyday photographs depicting human activities, animals, and urban scenes. Each image possesses five crowd-sourced reference captions. *Crucially, partitioning is strictly performed by image identifier*, preventing captions of the same image from appearing in both training and test sets.

= 4. Dataset Statistics
#figure(
  table(
    columns: (1.4fr, 1.2fr),
    inset: 3pt,
    align: (left, right),
    stroke: 0.5pt + luma(180),
    table.header([*Property*], [*Value*]),
    [Images / Captions], [8,091 / 40,455 (5 per image)],
    [Image Split (Train / Val / Test)], [6,000 / 1,000 / 1,091],
    [Raw Vocabulary Size], [{VOCAB_RAW:,} unique words],
    [Filtered Vocabulary (freq $>= 5$)], [{VOCAB_FILT:,} words],
    [Caption Length (Mean / Median / P95)], [10.8 / 10 / 18 words]
  ),
  caption: [Summary statistics of the Flickr8k corpus.]
)

#figure(
  image("/C3_Image_Captioning/figures/figure1_eda.png", width: 100%),
  caption: [Flickr8k corpus statistics: Caption token length distribution, top 15 frequent words, and vocabulary pruning.]
)

Frequent tokens are heavily skewed toward common nouns and verbs ("a", "in", "dog", "man", "running", "playing"), reflecting ubiquitous photography subjects.

= 5. Methodology
== 5.1 Architecture & Encoders
We implement the "Merge" architecture [2] where visual and textual modalities remain decoupled until late fusion:
- *Encoder:* Frozen ImageNet-pretrained CNN. Model 1 employs *MobileNetV2* ($bold(v) in bb(R)^(1280)$); Model 2 utilizes *ResNet-18* ($bold(v) in bb(R)^(512)$).
- *Decoder:* Image features pass through a dense projection $bb(R)^(256)$; caption token prefixes are mapped through a 128-dim embedding into an LSTM (hidden state $bb(R)^(256)$).
- *Fusion:* Projected visual and linguistic states are concatenated ($bb(R)^(512)$) and mapped through a feedforward classifier with softmax over the vocabulary ({VOCAB_FILT:,} tokens).

== 5.2 Parameter Settings
#figure(
  table(
    columns: (1.1fr, 1.4fr, 0.9fr),
    inset: 3pt,
    align: (left, left, left),
    stroke: 0.5pt + luma(180),
    table.header([*Model*], [*Encoder & Hidden Dimensions*], [*Decoding Schemes*]),
    [Model 1 (Merge)], [MobileNetV2 (1280), Emb=128, LSTM=256, Adam $1.8 times 10^(-3)$], [Greedy, Beam ($k=3, 5$)],
    [Model 2 (Merge)], [ResNet-18 (512), Emb=128, LSTM=256, Adam $1.8 times 10^(-3)$], [Greedy, Beam ($k=3, 5$)]
  ),
  caption: [Model architectures and hyperparameter configurations.]
)

= 6. Results and Analysis
== 6.1 Quantitative Corpus Evaluation
#figure(
  table(
    columns: (1.5fr, 0.65fr, 0.65fr, 0.65fr, 0.65fr, 0.7fr),
    inset: 3pt,
    align: (left, center, center, center, center, center),
    stroke: 0.5pt + luma(180),
    table.header([*Model & Decoding*], [*B-1*], [*B-2*], [*B-3*], [*B-4*], [*Distinct*]),
    [M1 (MobileNet) Greedy], [44.10], [27.87], [14.51], [8.25], [28],
    [M1 (MobileNet) Beam 3], [*52.53*], [*33.80*], [*18.05*], [*10.36*], [36],
    [M1 (MobileNet) Beam 5], [53.87], [34.59], [19.14], [11.15], [39],
    [M2 (ResNet-18) Greedy], [56.05], [31.72], [15.92], [9.06], [12],
    [M2 (ResNet-18) Beam 3], [52.43], [30.37], [16.38], [9.18], [16],
    [M2 (ResNet-18) Beam 5], [52.99], [31.22], [17.40], [10.39], [16]
  ),
  caption: [Corpus BLEU-1..4 and vocabulary diversity on test images (N=300).]
)

#figure(
  image("/C3_Image_Captioning/figures/figure2_key_results.png", width: 100%),
  caption: [Test BLEU scores across decoding strategies (left) and training loss curves (right).]
)

== 6.2 Analysis & Diagnostic Questions
1. *Beam Search vs. Genericity:* Beam search ($k=3$) substantially improves BLEU-1 (+8.4%) and BLEU-4 (+2.1%) over greedy decoding by exploring jointly optimal token sequences. However, vocabulary diversity declines from 28 distinct words (greedy) to 36 (beam 3) and 39 (beam 5). Beam search disproportionately prunes low-frequency descriptive words in favor of high-probability generic phrasing.
2. *Repetitive Bias:* Models frequently emit generic templates ("a dog running through the grass" or "a person in a red shirt"). Maximum likelihood training on cross-entropy penalizes rare synonyms, incentivizing the network to converge toward corpus modal verbs and subjects.
3. *Error Typology:* Inspection reveals three dominant failure modes: (i) *Counting failures* (generating "two dogs" when three are present); (ii) *Color hallucination* (misattributing jacket colors); and (iii) *Action ambiguity* (confusing sitting with lying down).

== 6.3 Qualitative Case Study
#figure(
  image("/C3_Image_Captioning/figures/figure3_examples.png", width: 100%),
  caption: [Qualitative evaluation across six test images: Three accurate captions (top row) and three failure cases exhibiting hallucination or misclassification (bottom row).]
)

= 7. Conclusion
The "Merge" architecture effectively fuses deep CNN spatial representations with recurrent text decoders. While beam decoding ($k=3$) optimizes corpus BLEU, it exacerbates caption homogeneity. Integrating attention mechanisms (Show, Attend and Tell) or training with CIDEr reinforcement learning offers promising paths toward richer descriptive detail.

#v(1pt)
#text(size: 7.8pt)[
  *AI Use Disclosure:* Generative AI tools assisted with PyTorch sequence formatting, BLEU evaluation scripts, and Typst layout. All empirical metrics and figures were produced locally.

  *References:*   #super[1] M. Hodosh et al., "Framing Image Description as a Ranking Task," *JAIR*, 2013.   #super[2] M. Tanti et al., "Where to Put the Image in an Image Caption Generator," *CS&L*, 2018.   #super[3] K. Papineni et al., "BLEU: A Method for Automatic Evaluation of Machine Translation," *ACL*, 2002.
]
