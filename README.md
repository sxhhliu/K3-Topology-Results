# K3 Topology Results

**[Mathematics homepage](https://sxhhliu.github.io/K3-Topology-Results/) · [数学研究主页](https://sxhhliu.github.io/K3-Topology-Results/zh/) · [Version records / 版本存证](./records/README.md)**

**Wenbiao Liu**<br>
School of Mathematical Sciences, East China Normal University · 华东师范大学数学科学学院<br>
[52300155012@stu.ecnu.edu.cn](mailto:52300155012@stu.ecnu.edu.cn)

> [!IMPORTANT]
> **Research drafts awaiting full human verification · 研究稿尚待人工完整核验**
>
> Please do not rely on these drafts or their reviews as established mathematical results. If you use an idea, construction or argument, please acknowledge the paper by title, name Wenbiao Liu, and link the exact public version you consulted. Identify any unverified claim as provisional. Please wait for a verified version before citing a result as proved.
>
> 这些稿件及审查报告尚不能作为已确立的数学结论使用。若采用其中的思想、构造或论证，请注明具体篇名、Wenbiao Liu 及所用公开版本的固定链接，并标明相关主张仍待核验。请在核定版公布后再将结论作为已证定理引用。
>
> The original 24 manuscripts each underwent three checks by ChatGPT 6.3. The six HexagonMath preprints received separate AI-assisted proof reviews. Two papers have [partial Lean checks](./3.62/lean/). No paper has been verified in full. The review reports retain the notices in force when they were written. The guidance above explains how to credit ideas while verification continues.
>
> 原有 24 篇稿件均已由 ChatGPT 6.3 核查三遍。另六篇 HexagonMath 预印本已分别补充 AI 辅助证明审查报告。目前尚无人完整读懂并逐步核验这些证明。两篇论文已有[部分 Lean 验证](./3.62/lean/)，尚无全文形式化的论文。审查报告保留撰写时的提示，核验期间使用研究思路时，请按上文说明注明来源。

> Three further drafts have separate AI-assisted reviews covering the main arguments and open checks. See the entries under K3 1.24, 2.28 and 3.12.
>
> 本次新增三篇稿件，分别归在 K3 1.24、2.28 和 3.12。每篇附双语核查记录，列明主要论证与待核项。

**33 manuscripts · 24 problems · 514 pages · 6 HexagonMath preprints · 33 bilingual reviews**<br>
**33 篇论文 · 24 个题号 · 514 页 · 6 篇 HexagonMath 预印本 · 33 份双语审查报告**

[English](#english) · [中文](#chinese) · [Reading guide / 核读指南](#guide) · [Topics / 按主题选读](#topics) · [Index / 论文目录](#index) · [Collaboration / 合作核读](#collaboration)

### Find a version · 查找公开版本

Search the [paper index](https://sxhhliu.github.io/K3-Topology-Results/#papers) by title, problem number or topic. Each paper page gives its scope, PDF, TeX, proof review and dated versions. A single K3 problem can have several independent papers. Use the full title and the version link when discussing a proof.

[中文论文目录](https://sxhhliu.github.io/K3-Topology-Results/zh/#papers)支持按题名、题号和主题检索。每篇都有独立页面，列出摘要、PDF、TeX、审查报告和版本记录。同一题号可有多篇独立论文，核对证明时请使用完整篇名和对应版本链接。

| Public record · 公开记录 | UTC date / time · 日期与时间 | Evidence · 依据 |
|---|---|---|
| Six earlier HexagonMath versions · 六篇较早的 HexagonMath 版本 | 2026-12-18 – 2026-12-20 | [Individual v1 dates / 逐篇日期](./records/README.md#papers) |
| First 24 PDF and TeX pairs on GitHub · 首批 24 篇入库 | 2026-12-26 05:45:26 UTC | [Initial main branch / 主分支初始版本](https://github.com/sxhhliu/K3-Topology-Results/tree/ee23fd3f71fa9803022beb6200db2f3b22a63f60) |
| Author and affiliation added to the 24 · 首批 24 篇补入署名与单位 | 2026-12-26 06:27:21 UTC | [Files at the recorded push / 推送时的文件](https://github.com/sxhhliu/K3-Topology-Results/tree/54d0e2623584b47f61d3aaf99afdf2f55f45cd40) |
| Six HexagonMath papers added to GitHub · 另六篇收入 GitHub | 2026-12-26 08:09:09 UTC | [All 30 papers / 30 篇合辑](https://github.com/sxhhliu/K3-Topology-Results/tree/22c26b59e80a523c1d779a54f11fe19fc164c2e0) |
| Three further papers · 新增三篇 | 2026-12-30 07:57:21 UTC | [Bylined papers and reviews / 署名稿与审查记录](https://github.com/sxhhliu/K3-Topology-Results/tree/f0fce9bb415c7a33a29032b51b32945e99873f78) |

The GitHub times come from repository activity. The [version register](./records/README.md) separates those times from Git commit dates and HexagonMath dates. It includes permanent file links and SHA-256 checksums. These records document versions and do not settle priority or correctness.

GitHub 时间取自仓库活动记录。[逐篇存证表](./records/README.md)分别列出仓库活动时间、Git 提交时间和 HexagonMath 日期，并附固定版本链接与 SHA-256 校验值。时间记录可用于核对版本，不能单独裁定学术优先权或证明正确性。

<a id="english"></a>

## About this collection

These research drafts address questions in [*K3: A New Problem List in Low-Dimensional Topology*](https://doi.org/10.1090/surv/295), edited by R. İnanç Baykur, Robion C. Kirby and Daniel Ruberman ([editors’ PDF · 编者公开版](https://bpb-us-e2.wpmucdn.com/websites.umass.edu/dist/b/22144/files/2026/04/K3-problem-list-watermarked.pdf)). Some manuscripts propose an answer to a specific question. Others treat a restricted case or a related theorem. Each summary gives the scope of the result claimed in that manuscript.

**Public versions.** Six entries link to the corresponding HexagonMath preprints. The copies here add author and contact details and a disclosure to the public mathematical text. The links identify the precise work and version, including when a different paper concerns the same problem.

**Review status.** Each report links the numbered theorems to the signed source and gives calculations, boundary cases and points for human review. These checks do not certify correctness or constitute peer review. Each manuscript describes the use of AI in its preparation.

**Follow-up on the first 30 reports · 26 December 2026**<br>
The linked notes address the earlier proof questions in rank order. For example, see the smooth boundary argument in [05](./3.12/reviews/uniform-area-gap-review.md#audit-en), the parallelism lemma in [11](./1.89/reviews/long-links-review.md#audit-en) and the surgery conventions in [14](./3.62/reviews/finite-dehn-fillings-review.md#audit-en). Full-text or priority comparisons remain open in [08](./1.83/reviews/open-virtual-strings-review.md#audit-en), [13](./1.18/reviews/meridional-subgroups-review.md#audit-en), [18](./1.54/reviews/ribbon-intervals-review.md#audit-en), [19](./2.39/reviews/quasiconformal-normal-cores-review.md#audit-en), [27](./2.21/reviews/boundary-multitwists-review.md#audit-en), [29](./4.35/reviews/relative-alexander-modules-review.md#audit-en), [33](./2.13/reviews/disk-surgery-review.md#audit-en). The papers and their ranking are unchanged.

**Publication plans.** I am sharing these drafts so that we can study and check them together. Once the arguments have been fully understood and checked by human readers and any necessary corrections have been made, I plan to post the revised papers on arXiv or another mathematics platform. Until then, please distinguish credit for an idea from reliance on a verified theorem.

<a id="chinese"></a>

## 项目与核查说明

本仓库收录围绕《K3 低维拓扑问题集》开展的研究。部分稿件提出针对原题的解答，部分讨论特定情形，另一些研究相关定理。目录逐篇说明结论范围，每个题号使用一个文件夹，同题的独立论文分别列出。

**公开版本**　六篇预印本的条目附有对应的 HexagonMath 原文链接。仓库版保留公开稿的数学正文，补入署名、联系信息和版本及 AI 使用说明。平台链接只标注在对应论文名下，同题独立续篇分别列出。

**审查进度**　每份报告将编号定理链接到署名版源码，并列出可复算的细节、边界情形和仍待人工判断之处。它们不能保证全文无误，也不代表已完成同行评审。论文中另有 AI 使用声明。

**原 30 篇待核项复审 · 2026 年 12 月 26 日**<br>
按原排名逐项补充了推导和原文定位。可直接查阅[第 05 篇的光滑边界补证](./3.12/reviews/uniform-area-gap-review.md#audit-zh)、[第 11 篇的边界平行引理](./1.89/reviews/long-links-review.md#audit-zh)、[第 14 篇的手术约定](./3.62/reviews/finite-dehn-fillings-review.md#audit-zh)。仍有全文或优先权对照缺口的报告为[08](./1.83/reviews/open-virtual-strings-review.md#audit-zh)、[13](./1.18/reviews/meridional-subgroups-review.md#audit-zh)、[18](./1.54/reviews/ribbon-intervals-review.md#audit-zh)、[19](./2.39/reviews/quasiconformal-normal-cores-review.md#audit-zh)、[27](./2.21/reviews/boundary-multitwists-review.md#audit-zh)、[29](./4.35/reviews/relative-alexander-modules-review.md#audit-zh)、[33](./2.13/reviews/disk-surgery-review.md#audit-zh)。论文和排名均未改变。

**公开计划**　现阶段公开这些研究稿，是为了邀请大家一起理解、核对和改进证明。待人工完整理解并核验论证、完成必要修订后，我计划将核定版本上传到 arXiv 等数学平台。核验期间欢迎交流和注明思路来源。

<a id="guide"></a>

## How to check a proof · 如何参与证明核查

**Files by problem.** Open a PDF to read the paper or its matching TeX file for the source. Each `reviews/` folder contains the bilingual proof reports for that problem. Where available, `lean/` contains the proof sources, instructions and checks.

**按题号查阅。** 各题目录直接列出 PDF 与同名 TeX 文件。双语审查报告统一放在 `reviews/`，已有的 Lean 证明、使用说明和核验脚本统一放在 `lean/`。

| Lean 4 · K3 3.62 | Verified scope · 已核验范围 |
|---|---|
| [14 · Dehn fillings / Dehn 填充](./3.62/lean/README.md#fillings) | Recovering generic length multiplicities from rank data under the stated hypotheses.<br>在指定秩公式假设下恢复长度重数并证明算法终止。 |
| [15 · Seifert degree bounds / Seifert 映射次数界](./3.62/lean/README.md#seifert) | Binary optimization, path window limits and sampling, with selected arithmetic estimates.<br>二元最优化、路径模型的窗口极限和抽样定理，以及部分算术估计。 |

**Start with one theorem.** Choose any of the 33 papers in the [ranked index](#index) and open its proof review. In each language the table links the statement and the main steps of the argument to the exact LaTeX lines. The page number gives the start of the statement in the PDF. The first 30 reports cover 99 numbered or lettered theorems. The three new reports map the main claims and their proof routes. Auxiliary lemmas, propositions and corollaries are additional dependencies.

**先选一条定理。** 从[按数学价值排列的目录](#index)任选一篇，打开对应的审查报告。中英文部分各有一张表，定理编号和证明行号分别链接到受核 LaTeX 原文，页码指向定理在 PDF 中的起始页。原 30 篇的表格列出 99 条定理。本批三篇另列主要命题及证明入口。引用的引理、命题和推论仍需一并检查。

| What to read | 阅读位置 | What it tells you · 可据此判断的内容 |
|---|---|---|
| Claim and proof outline | 所核命题与证明思路 | Which hypotheses the proof uses and how its main steps fit together.<br>结论需要哪些假设，主要步骤如何衔接。 |
| Theorem table | 定理与证明定位表 | Where to read the exact quantifiers and the critical implications. A row is a reading guide, not a verdict.<br>定位准确量词和关键推理。列入表格不代表这条定理已通过完整验证。 |
| Calculations and tests | 复算与补充核查 | Which signs, boundary cases or finite examples were actually checked. A finite test cannot prove a universal statement.<br>哪些符号、边界或有限算例已实际复算。有限例子不能证明全称命题。 |
| Proof and source follow-up | 待核项复审与原文对照 | Each follow-up links to the prior checklist and the relevant proof lines. The source notes distinguish theorems checked in the original from indirect evidence.<br>每篇复审链接到旧清单和相应证明行，区分已核的原始定理、间接证据及缺失全文。 |

**A first calculation.** In [paper 15](./3.62/reviews/seifert-degree-bounds-review.md#test-en), try the two-state recurrence with $D=c=2$. Compare the two residue subsequences with the original row. For a geometric example, [paper 32](./1.76/reviews/reidemeister-graphs-review.md#test-en) describes how to trace four strands and test a sign in the crossing table.

**可以从一个小例子开始。** 在[第 15 篇](./3.62/reviews/seifert-degree-bounds-review.md#test-zh)取 $D=c=2$，按两状态递推复算两个剩余类的子行，再与源行比较。喜欢几何图形的读者可从[第 32 篇](./1.76/reviews/reidemeister-graphs-review.md#test-zh)入手，追踪四条股并核对交叉数表的符号。

<a id="topics"></a>

## Papers by topic · 按主题选读

Numbers are links to the entries below. Several problems have multiple papers. Please identify the particular manuscript when writing.

编号链接到下方相应条目。同一题号可能有多篇独立稿，交流时请注明具体篇名。

| Topic · 主题 | Papers in value order · 按数学价值选读 |
|---|---|
| Three-manifolds and covers · 三维流形与覆盖 | [01 Area and entropy · 面积与熵](#paper-01) · [03 Graph manifold groups · 图流形群](#paper-03) · [05 Area gap · 面积间隙](#paper-05) · [06 Linear dimension · 线性维数](#paper-06) · [26 Abelian covers · 阿贝尔覆盖](#paper-26) · [28 Deck groups · 甲板变换群](#paper-28) |
| Surfaces and mapping classes · 曲面与映射类 | [02 Denominators and axes · 分母与轴幂](#paper-02) · [07 Simultaneous realization · 同时实现](#paper-07) · [09 Nine-vertex obstruction · 九顶点障碍](#paper-09) · [12 Extremal dilatation · 极小伸缩率](#paper-12) · [16 Symmetric products · 对称积](#paper-16) · [17 Simple elevations · 简单提升](#paper-17) · [19 Normal cores · 正规核](#paper-19) · [27 Multitwists · 多重扭转](#paper-27) |
| Floer homology and K3 3.62 · Floer 同调与 3.62 | [14 Dehn fillings · Dehn 填充](#paper-14) · [15 Mapping degree · 映射度](#paper-15) · [22 Torus pinches · 环面压缩](#paper-22) |
| Concordance and K3 1.54 · 协和与 1.54 | [18 Intervals · 区间](#paper-18) · [20 Concordance genus · 协和亏格](#paper-20) · [21 Ribbon distance · 带状距离](#paper-21) |
| Braids and factorizations · 辫子与分解 | [10 Braid lifts · 辫子提升](#paper-10) · [30 Mixed three-braids · 混合三股辫](#paper-30) · [31 Relations · 关系](#paper-31) |
| Knots, characters and modules · 结、特征与模 | [04 Jones fillings · 琼斯多项式与填充](#paper-04) · [11 Long links · 长链环](#paper-11) · [13 Meridional subgroups · 子午线子群](#paper-13) · [23 Free periods · 自由周期](#paper-23) · [24 Rotation arcs · 旋转表示弧](#paper-24) · [25 Knot energies · 结能量](#paper-25) · [29 Alexander modules · Alexander 模](#paper-29) |
| Diagrams and graph moves · 图示与图变换 | [08 Open virtual strings · 开虚弦](#paper-08) · [32 Reidemeister graphs · Reidemeister 图](#paper-32) · [33 Disk surgery · 盘手术](#paper-33) |

<a id="collaboration"></a>

## Read and work together · 合作核读

I welcome collaborators, including readers who would like to understand just one lemma. Please send [an email](mailto:52300155012@stu.ecnu.edu.cn) with the problem number, paper title, theorem or line range, and your calculation, question or proposed correction. A counterexample, a missing hypothesis, a clearer proof or a reference to earlier work would all be valuable.

欢迎大家共同研究，也欢迎从读懂一条引理开始。来信请注明题号、论文标题、定理编号或源码行号，附上具体疑问或复算过程。反例、遗漏的假设、更清晰的证明和先行文献线索都很有帮助。合作邮箱为 [52300155012@stu.ecnu.edu.cn](mailto:52300155012@stu.ecnu.edu.cn)。

**For a reproducible correction**, a useful subject line is `K3 3.37 | Theorem B | case r = 9`. Include the version or the fixed source link, the first inference you cannot justify and what you obtain instead. Partial checks are welcome, including a calculation that agrees with the paper. Please label the precise case you checked.

**建议的来信标题** 如 `K3 3.37 | Theorem B | r = 9`。请附上版本或固定源码链接，指出第一处无法确认的推理和你得到的结果。只复核一部分也很有价值。若复算相符，也欢迎告知核对过的具体范围。

<a id="index"></a>

## Manuscripts by mathematical value · 按数学价值排列的论文

This index follows the relative order of the manuscripts in the current project assessment. Only papers in this repository are numbered. The assessment weighs scope, difficulty, sharpness and reuse of the methods. The ranking expresses a judgment of mathematical value. Proof status is recorded separately.

本目录沿用项目最新数学价值排序中各篇的相对次序，仅对本仓库收录的论文连续编号。排序综合考虑结论范围、核心难点、结论的锐性及方法的可迁移性。各条摘要介绍论文主张，证明核验进度单独说明。

[01–06](#paper-01) · [07–12](#paper-07) · [13–18](#paper-13) · [19–24](#paper-19) · [25–30](#paper-25) · [31–33](#paper-31)

<a id="paper-01"></a>
<a id="manuscript-sharp-area-gaps"></a>

### 01 · K3 3.12 · Sharp area gaps for incompressible surfaces and minimal surface entropy

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/sharp-area-gaps/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/sharp-area-gaps/) · [Version history / 版本存证](./records/README.md#sharp-area-gaps)

Under a Ricci lower bound, the paper compares two sharp rates for the area gap of incompressible surfaces. It also studies splitting at the limiting area and separates two notions of minimal surface entropy.

在 Ricci 曲率下界下，研究不可压曲面面积间隙的两种锐阶、极限情形的分裂刚性，以及普通极小曲面熵与等分布极小曲面熵的分离。

[PDF · 22 pp.](./3.12/sharp-area-gaps.pdf) · [LaTeX](./3.12/sharp-area-gaps.tex) · [Proof review / 审查报告](./3.12/reviews/sharp-area-gaps-review.md) · [Theorem table](./3.12/reviews/sharp-area-gaps-review.md#map-en) · [定理核读表](./3.12/reviews/sharp-area-gaps-review.md#map-zh) · [Follow-up](./3.12/reviews/sharp-area-gaps-review.md#audit-en) · [待核项复审](./3.12/reviews/sharp-area-gaps-review.md#audit-zh) · [Folder / 题号](./3.12/)

<a id="paper-02"></a>
<a id="manuscript-denominators-and-axes"></a>

### 02 · K3 2.28 · Denominators and powers preserving axes in crossing graphs of graph products

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/denominators-and-axes/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/denominators-and-axes/) · [Version history / 版本存证](./records/README.md#denominators-and-axes)

For actions of graph products on crossing graphs, the paper compares a translation length denominator with the least power preserving a geodesic line. One graph realizes an interval of denominators of quadratic size.

在图积对交叉图的作用中比较平移长度分母与保测地线的最小幂，并在同一张定义图上同时实现连续的二次规模分母。

[PDF · 18 pp.](./2.28/denominators-and-axes.pdf) · [LaTeX](./2.28/denominators-and-axes.tex) · [Proof review / 审查报告](./2.28/reviews/denominators-and-axes-review.md) · [Theorem table](./2.28/reviews/denominators-and-axes-review.md#map-en) · [定理核读表](./2.28/reviews/denominators-and-axes-review.md#map-zh) · [Follow-up](./2.28/reviews/denominators-and-axes-review.md#audit-en) · [待核项复审](./2.28/reviews/denominators-and-axes-review.md#audit-zh) · [Folder / 题号](./2.28/)

<a id="paper-03"></a>
<a id="manuscript-uniform-linearity"></a>

### 03 · K3 3.37 · Uniform linearity of graph manifold groups

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/uniform-linearity/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/uniform-linearity/) · [Version history / 版本存证](./records/README.md#uniform-linearity)

For compact connected orientable irreducible graph manifolds with empty or toroidal boundary, the paper constructs faithful real representations of dimension 1372. It also examines which coefficient fields admit a uniform dimension bound.

对边界为空或由环面组成的紧致、连通、可定向且不可约的图流形，文章构造其基本群的 1372 维忠实实表示，并研究哪些系数域允许统一的维数上界。

[PDF · 20 pp.](./3.37/uniform-linearity.pdf) · [LaTeX](./3.37/uniform-linearity.tex) · [HexagonMath · 2612.04159v1](https://hexagonmath.org/2612.04159v1) · [Proof review / 审查报告](./3.37/reviews/uniform-linearity-review.md) · [Theorem table](./3.37/reviews/uniform-linearity-review.md#map-en) · [定理核读表](./3.37/reviews/uniform-linearity-review.md#map-zh) · [Follow-up](./3.37/reviews/uniform-linearity-review.md#audit-en) · [待核项复审](./3.37/reviews/uniform-linearity-review.md#audit-zh) · [Folder / 题号](./3.37/)

<a id="paper-04"></a>
<a id="manuscript-jones-fillings"></a>

### 04 · K3 1.24 · Jones polynomials distinguish determinant-one fillings of two-bridge quotient tangles

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/jones-fillings/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/jones-fillings/) · [Version history / 版本存证](./records/README.md#jones-fillings)

For a fixed strong inversion of a nontrivial two-bridge knot, the ordinary Jones polynomial separates the determinant-one fillings of its quotient tangle. A further bound counts coincidences at each odd determinant.

固定非平凡二桥结的任一强反演，普通 Jones 多项式区分其商缠结的全部行列式一填充。另对一般强反演给出奇行列式的重合计数界。

[PDF · 22 pp.](./1.24/jones-fillings.pdf) · [LaTeX](./1.24/jones-fillings.tex) · [Proof review / 审查报告](./1.24/reviews/jones-fillings-review.md) · [Theorem table](./1.24/reviews/jones-fillings-review.md#map-en) · [定理核读表](./1.24/reviews/jones-fillings-review.md#map-zh) · [Follow-up](./1.24/reviews/jones-fillings-review.md#audit-en) · [待核项复审](./1.24/reviews/jones-fillings-review.md#audit-zh) · [Folder / 题号](./1.24/)

<a id="paper-05"></a>
<a id="manuscript-uniform-area-gap"></a>

### 05 · K3 3.12 · A uniform area gap for incompressible surfaces in hyperbolic three-manifolds

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/uniform-area-gap/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/uniform-area-gap/) · [Version history / 版本存证](./records/README.md#uniform-area-gap)

For a complete two-sided stable minimal surface of finite area without boundary in a complete hyperbolic three-manifold, the paper gives the strict lower bound $(1+10257/2000000)\pi|\chi|$, slightly stronger than $(196\pi/195)|\chi|$. It also treats smooth $\pi_1$-injective maps from closed surfaces of negative Euler characteristic.

在完备双曲三维流形中，完备、双侧、无边界且面积有限的稳定极小曲面的面积严格大于 $(1+10257/2000000)\pi|\chi|$，略强于 $(196\pi/195)|\chi|$。文章也处理负欧拉示性数闭曲面的光滑 $\pi_1$ 单射映射。

[PDF · 14 pp.](./3.12/uniform-area-gap.pdf) · [LaTeX](./3.12/uniform-area-gap.tex) · [HexagonMath · 2612.04717v1](https://hexagonmath.org/2612.04717v1) · [Verification scripts / 验算脚本](./3.12/anc/) · [Proof review / 审查报告](./3.12/reviews/uniform-area-gap-review.md) · [Theorem table](./3.12/reviews/uniform-area-gap-review.md#map-en) · [定理核读表](./3.12/reviews/uniform-area-gap-review.md#map-zh) · [Follow-up](./3.12/reviews/uniform-area-gap-review.md#audit-en) · [待核项复审](./3.12/reviews/uniform-area-gap-review.md#audit-zh) · [Folder / 题号](./3.12/)

<a id="paper-06"></a>
<a id="manuscript-sharp-linear-dimensions"></a>

### 06 · K3 3.37 · Sharp linear dimensions of Seifert and geometric three-manifold groups

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/sharp-linear-dimensions/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/sharp-linear-dimensions/) · [Version history / 版本存证](./records/README.md#sharp-linear-dimensions)

The optimal uniform dimensions of faithful representations of compact Seifert and closed geometric three-manifold groups are ten over the reals and seven over the complex numbers. The real maximum occurs precisely for fibrations over $S^2(2,3,7)$, with a gap down to eight.

紧 Seifert 三维流形群及闭几何三维流形群的最优统一实维数为十，复维数为七。实维数十恰对应底轨形为 $S^2(2,3,7)$ 的 Seifert 纤维化，其他情形至多为八。

[PDF · 18 pp.](./3.37/sharp-linear-dimensions.pdf) · [LaTeX](./3.37/sharp-linear-dimensions.tex) · [Proof review / 审查报告](./3.37/reviews/sharp-linear-dimensions-review.md) · [Theorem table](./3.37/reviews/sharp-linear-dimensions-review.md#map-en) · [定理核读表](./3.37/reviews/sharp-linear-dimensions-review.md#map-zh) · [Follow-up](./3.37/reviews/sharp-linear-dimensions-review.md#audit-en) · [待核项复审](./3.37/reviews/sharp-linear-dimensions-review.md#audit-zh) · [Folder / 题号](./3.37/)

<a id="paper-07"></a>
<a id="manuscript-simultaneous-realization"></a>

### 07 · K3 2.28 · Simultaneous pseudo-Anosov realization for right-angled Artin groups

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/simultaneous-realization/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/simultaneous-realization/) · [Version history / 版本存证](./records/README.md#simultaneous-realization)

One quasi-isometric embedding into a mapping class group makes any prescribed finite set of nonidentity elements of a right-angled Artin group pseudo-Anosov, provided none is conjugate into a nontrivial join subgroup. We also bound the required genus.

给定直角 Artin 群中任意有限批不共轭进非平凡 join 子群的非单位元，存在同一个拟等距嵌入使它们全为伪 Anosov。固定定义图时，所需曲面属有关于二进制音节总长度的多项式上界。

[PDF · 21 pp.](./2.28/simultaneous-realization.pdf) · [LaTeX](./2.28/simultaneous-realization.tex) · [Proof review / 审查报告](./2.28/reviews/simultaneous-realization-review.md) · [Theorem table](./2.28/reviews/simultaneous-realization-review.md#map-en) · [定理核读表](./2.28/reviews/simultaneous-realization-review.md#map-zh) · [Follow-up](./2.28/reviews/simultaneous-realization-review.md#audit-en) · [待核项复审](./2.28/reviews/simultaneous-realization-review.md#audit-zh) · [Folder / 题号](./2.28/)

<a id="paper-08"></a>
<a id="manuscript-open-virtual-strings"></a>

### 08 · K3 1.83 · Free subgroups and coverings of open virtual strings

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/open-virtual-strings/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/open-virtual-strings/) · [Version history / 版本存证](./records/README.md#open-virtual-strings)

A free group of countably infinite rank lies in the common kernel of the $u$-polynomial and all coverings of degree at least two. It is a retract of the subgroup represented by diagrams with all arrow indices odd.

开虚弦协边群中，$u$ 多项式及所有非平凡覆盖的共同核含可数秩自由群。在可用全奇指标图表示的子群上还得到收缩。

[PDF · 7 pp.](./1.83/open-virtual-strings.pdf) · [LaTeX](./1.83/open-virtual-strings.tex) · [Proof review / 审查报告](./1.83/reviews/open-virtual-strings-review.md) · [Theorem table](./1.83/reviews/open-virtual-strings-review.md#map-en) · [定理核读表](./1.83/reviews/open-virtual-strings-review.md#map-zh) · [Follow-up](./1.83/reviews/open-virtual-strings-review.md#audit-en) · [待核项复审](./1.83/reviews/open-virtual-strings-review.md#audit-zh) · [Folder / 题号](./1.83/)

<a id="paper-09"></a>
<a id="manuscript-nine-vertex-obstruction"></a>

### 09 · K3 2.28 · A nine-vertex obstruction to preserving loxodromics in mapping class groups

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/nine-vertex-obstruction/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/nine-vertex-obstruction/) · [Version history / 版本存证](./records/README.md#nine-vertex-obstruction)

The paper constructs a nine-vertex graph for which every embedding of its right-angled Artin group into a finite-type mapping class group sends some loxodromic element to a reducible mapping class. Three test words suffice for each fixed target surface.

文章构造一个九顶点图，使其直角 Artin 群到有限型曲面映射类群的每个嵌入都把某个 loxodromic 元送到可约映射类。目标曲面固定后，三个测试词就足以检测这一障碍。

[PDF · 13 pp.](./2.28/nine-vertex-obstruction.pdf) · [LaTeX](./2.28/nine-vertex-obstruction.tex) · [HexagonMath · 2612.04709v1](https://hexagonmath.org/2612.04709v1) · [Proof review / 审查报告](./2.28/reviews/nine-vertex-obstruction-review.md) · [Theorem table](./2.28/reviews/nine-vertex-obstruction-review.md#map-en) · [定理核读表](./2.28/reviews/nine-vertex-obstruction-review.md#map-zh) · [Follow-up](./2.28/reviews/nine-vertex-obstruction-review.md#audit-en) · [待核项复审](./2.28/reviews/nine-vertex-obstruction-review.md#audit-zh) · [Folder / 题号](./2.28/)

<a id="paper-10"></a>
<a id="manuscript-braid-lifts"></a>

### 10 · K3 1.64 · Positive factorizations of braid lifts and the covering degree

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/braid-lifts/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/braid-lifts/) · [Version history / 版本存证](./records/README.md#braid-lifts)

For a finite set of covering degrees, every downward-closed failure pattern can be realized by pure braids on sufficiently many strands. A separate theorem gives the minimum strand count for nonquasipositive knot examples with arbitrarily long positive allowable factorizations in all prescribed covers.

对有限个覆盖次数，任一按整除关系向下封闭的正分解失败集，都能由股数充分大的纯辫实现。另一定理研究在所有指定次数下都能作任意长正允许分解的非拟正结例。最小覆盖次数为二、三、至少四时，最少股数依次为五、四、三。

[PDF · 19 pp.](./1.64/braid-lifts.pdf) · [LaTeX](./1.64/braid-lifts.tex) · [Proof review / 审查报告](./1.64/reviews/braid-lifts-review.md) · [Theorem table](./1.64/reviews/braid-lifts-review.md#map-en) · [定理核读表](./1.64/reviews/braid-lifts-review.md#map-zh) · [Follow-up](./1.64/reviews/braid-lifts-review.md#audit-en) · [待核项复审](./1.64/reviews/braid-lifts-review.md#audit-zh) · [Folder / 题号](./1.64/)

<a id="paper-11"></a>
<a id="manuscript-long-links"></a>

### 11 · K3 1.89 · Spaces of long links and knot exteriors

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/long-links/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/long-links/) · [Version history / 版本存证](./records/README.md#long-links)

Each path component of the space of smooth, labelled, parametrized long links fixed outside a box in three-space has the homotopy type of a finite product of long-knot components. The paper identifies the factors using knot exteriors inside the link exterior.

三维空间中，考虑固定盒外取标准形式、有标号且参数化的光滑长链环。其空间的每个道路连通分支，都与有限个长结空间分支的乘积同伦等价。从链环外部中选出的各个结外部，分别决定这些乘积因子。

[PDF · 14 pp.](./1.89/long-links.pdf) · [LaTeX](./1.89/long-links.tex) · [HexagonMath · 2612.03843v1](https://hexagonmath.org/2612.03843v1) · [Proof review / 审查报告](./1.89/reviews/long-links-review.md) · [Theorem table](./1.89/reviews/long-links-review.md#map-en) · [定理核读表](./1.89/reviews/long-links-review.md#map-zh) · [Follow-up](./1.89/reviews/long-links-review.md#audit-en) · [待核项复审](./1.89/reviews/long-links-review.md#audit-zh) · [Folder / 题号](./1.89/)

<a id="paper-12"></a>
<a id="manuscript-extremal-dilatation"></a>

### 12 · K3 2.40 · Extremal dilatation and nonattainment on surfaces of infinite type

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/extremal-dilatation/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/extremal-dilatation/) · [Version history / 版本存证](./records/README.md#extremal-dilatation)

For a mapping class acting on a quasiconformal component of Teichmüller space, the paper uses all iterates of a single representative to test whether the infimal dilatation is attained. It constructs an example with unattained infimum in which every dilatation sublevel set is uniformly thick.

文章用同一代表的全部迭代刻画映射类在 Teichmüller 空间拟共形分支上的伸缩率下确界何时取到，并构造下确界不取到、每个伸缩率次水平集却都一致厚的例子。

[PDF · 29 pp.](./2.40/extremal-dilatation.pdf) · [LaTeX](./2.40/extremal-dilatation.tex) · [HexagonMath · 2612.04739v1](https://hexagonmath.org/2612.04739v1) · [Proof review / 审查报告](./2.40/reviews/extremal-dilatation-review.md) · [Theorem table](./2.40/reviews/extremal-dilatation-review.md#map-en) · [定理核读表](./2.40/reviews/extremal-dilatation-review.md#map-zh) · [Follow-up](./2.40/reviews/extremal-dilatation-review.md#audit-en) · [待核项复审](./2.40/reviews/extremal-dilatation-review.md#audit-zh) · [Folder / 题号](./2.40/)

*The second local draft was posted as HexagonMath v1. 本地第 2 版对应 HexagonMath 公开的 v1。*

<a id="paper-13"></a>
<a id="manuscript-meridional-subgroups"></a>

### 13 · K3 1.18 · Persistent meridional subgroups of Montesinos knot groups

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/meridional-subgroups/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/meridional-subgroups/) · [Version history / 版本存证](./records/README.md#meridional-subgroups)

Intervals of two to $n-2$ tangles in a Montesinos knot presentation with $n\ge 4$ nonintegral rational tangles define subgroups that embed with infinite index after every nonmeridional filling. Containment up to conjugacy records the nesting of the intervals.

对由 $n\ge 4$ 个非整有理缠结构成的 Montesinos 结表示，长度从 2 到 $n-2$ 的区间给出一族子群。每次非子午线填充后，这些子群都以无穷指数嵌入，其相差共轭的包含关系恰好反映区间的嵌套关系。

[PDF · 14 pp.](./1.18/meridional-subgroups.pdf) · [LaTeX](./1.18/meridional-subgroups.tex) · [HexagonMath · 2612.04161v1](https://hexagonmath.org/2612.04161v1) · [Proof review / 审查报告](./1.18/reviews/meridional-subgroups-review.md) · [Theorem table](./1.18/reviews/meridional-subgroups-review.md#map-en) · [定理核读表](./1.18/reviews/meridional-subgroups-review.md#map-zh) · [Follow-up](./1.18/reviews/meridional-subgroups-review.md#audit-en) · [待核项复审](./1.18/reviews/meridional-subgroups-review.md#audit-zh) · [Folder / 题号](./1.18/)

<a id="paper-14"></a>
<a id="manuscript-finite-dehn-fillings"></a>

### 14 · K3 3.62 · A finite set of Dehn fillings determines ungraded Heegaard Floer homology

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/finite-dehn-fillings/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/finite-dehn-fillings/) · [Version history / 版本存证](./records/README.md#finite-dehn-fillings)

For a rational homology solid torus, finitely many fillings determine the ungraded $HF^-$ modules over $\mathbb F_2[U]$, summed over all spin-c structures, for every rational homology sphere filling. One finite fan controls all truncation orders.

对有理同调实心环面，有限个填充决定所有有理同调球填充的无分次 $HF^-$ 模。系数环为 $\mathbb F_2[U]$，对全部 spin-c 结构求直和。同一个有限扇控制所有截断阶。

[PDF · 9 pp.](./3.62/finite-dehn-fillings.pdf) · [LaTeX](./3.62/finite-dehn-fillings.tex) · [Proof review / 审查报告](./3.62/reviews/finite-dehn-fillings-review.md) · [Theorem table](./3.62/reviews/finite-dehn-fillings-review.md#map-en) · [定理核读表](./3.62/reviews/finite-dehn-fillings-review.md#map-zh) · [Follow-up](./3.62/reviews/finite-dehn-fillings-review.md#audit-en) · [待核项复审](./3.62/reviews/finite-dehn-fillings-review.md#audit-zh) · [Lean · 部分核验](./3.62/lean/README.md#fillings) · [Folder / 题号](./3.62/)

<a id="paper-15"></a>
<a id="manuscript-seifert-degree-bounds"></a>

### 15 · K3 3.62 · Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/seifert-degree-bounds/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/seifert-degree-bounds/) · [Version history / 版本存证](./records/README.md#seifert-degree-bounds)

For maps between Seifert rational homology spheres, we compare truncated reduced Floer ranks at orders $Dc$ and $c$, where $D$ is the absolute degree. The dilation by $D$ is sharp.

对 Seifert 有理同调球间绝对度为 $D>0$ 的映射，源端 $Dc$ 阶截断秩控制目标端 $c$ 阶。给出各阶最优比值及何时可取到。

[PDF · 12 pp.](./3.62/seifert-degree-bounds.pdf) · [LaTeX](./3.62/seifert-degree-bounds.tex) · [Proof review / 审查报告](./3.62/reviews/seifert-degree-bounds-review.md) · [Theorem table](./3.62/reviews/seifert-degree-bounds-review.md#map-en) · [定理核读表](./3.62/reviews/seifert-degree-bounds-review.md#map-zh) · [Follow-up](./3.62/reviews/seifert-degree-bounds-review.md#audit-en) · [待核项复审](./3.62/reviews/seifert-degree-bounds-review.md#audit-zh) · [Lean · 部分核验](./3.62/lean/README.md#seifert) · [Folder / 题号](./3.62/)

<a id="paper-16"></a>
<a id="manuscript-symmetric-product-tori"></a>

### 16 · K3 2.48 · Triple cup products and isotopy of product tori in symmetric products of surfaces

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/symmetric-product-tori/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/symmetric-product-tori/) · [Version history / 版本存证](./records/README.md#symmetric-product-tori)

An integral triple cup form distinguishes homotopy and isotopy questions for product tori. For deficient rank at fixed homology span, smooth isotopy has a parity obstruction in genus four and rank three.

用整三重杯积区分曲面对称积中乘积环面的同伦、光滑同位和 Lagrangian 同位。在亏秩情形，属四秩三出现额外的奇偶障碍。

[PDF · 25 pp.](./2.48/symmetric-product-tori.pdf) · [LaTeX](./2.48/symmetric-product-tori.tex) · [Proof review / 审查报告](./2.48/reviews/symmetric-product-tori-review.md) · [Theorem table](./2.48/reviews/symmetric-product-tori-review.md#map-en) · [定理核读表](./2.48/reviews/symmetric-product-tori-review.md#map-zh) · [Follow-up](./2.48/reviews/symmetric-product-tori-review.md#audit-en) · [待核项复审](./2.48/reviews/symmetric-product-tori-review.md#audit-zh) · [Folder / 题号](./2.48/)

<a id="paper-17"></a>
<a id="manuscript-simple-elevations"></a>

### 17 · K3 2.11 · Simple elevations of closed curves: typical degree and prescribed winding

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/simple-elevations/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/simple-elevations/) · [Version history / 版本存证](./records/README.md#simple-elevations)

For primitive closed geodesics sampled uniformly in length balls or fixed-width windows on a closed oriented negatively curved surface, the typical minimum cover degree for a simple elevation has order $T/\log T$. For each primitive class and each $m\ge2$, a finite regular cover realizes winding exactly $m$ with all elevations simple and nonseparating.

在闭定向负曲率曲面上，从长度球或固定宽度的窗口中均匀抽取本原闭测地线，其典型最小简单提升度为 $T/\log T$ 量级。另对每个本原类及每个整数 $m\ge2$，存在有限正则覆盖，使所有提升均恰好绕行 $m$ 次且为非分离简单闭曲线。

[PDF · 13 pp.](./2.11/simple-elevations.pdf) · [LaTeX](./2.11/simple-elevations.tex) · [Proof review / 审查报告](./2.11/reviews/simple-elevations-review.md) · [Theorem table](./2.11/reviews/simple-elevations-review.md#map-en) · [定理核读表](./2.11/reviews/simple-elevations-review.md#map-zh) · [Follow-up](./2.11/reviews/simple-elevations-review.md#audit-en) · [待核项复审](./2.11/reviews/simple-elevations-review.md#audit-zh) · [Folder / 题号](./2.11/)

<a id="paper-18"></a>
<a id="manuscript-ribbon-intervals"></a>

### 18 · K3 1.54 · Intervals in the ribbon concordance order

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/ribbon-intervals/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/ribbon-intervals/) · [Version history / 版本存证](./records/README.md#ribbon-intervals)

The unreduced suspension of any finite simplicial complex with at least one vertex occurs up to homotopy as the order complex of an open ribbon concordance interval. All knots in the corresponding closed interval can be prime fibered ribbon knots.

任意至少有一个顶点的有限单纯复形，其非约化悬挂都能作为带状协和偏序中某个开区间的序复形的同伦型。相应闭区间中的所有结均可取为素纤维带状结。

[PDF · 16 pp.](./1.54/ribbon-intervals.pdf) · [LaTeX](./1.54/ribbon-intervals.tex) · [Proof review / 审查报告](./1.54/reviews/ribbon-intervals-review.md) · [Theorem table](./1.54/reviews/ribbon-intervals-review.md#map-en) · [定理核读表](./1.54/reviews/ribbon-intervals-review.md#map-zh) · [Follow-up](./1.54/reviews/ribbon-intervals-review.md#audit-en) · [待核项复审](./1.54/reviews/ribbon-intervals-review.md#audit-zh) · [Folder / 题号](./1.54/)

<a id="paper-19"></a>
<a id="manuscript-quasiconformal-normal-cores"></a>

### 19 · K3 2.39 · Normal cores of quasiconformal subgroups of big mapping class groups

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/quasiconformal-normal-cores/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/quasiconformal-normal-cores/) · [Version history / 版本存证](./records/README.md#quasiconformal-normal-cores)

On an infinite-type Riemann surface, the normal core of the quasiconformal subgroup consists of compactly supported classes when both cusps and funnels occur, and of classes with finite-type support otherwise.

在无限型黎曼曲面上分类拟共形子群的正规核。尖点和漏斗端同时出现时得到紧支撑类，其余情形得到有限型支撑类。

[PDF · 16 pp.](./2.39/quasiconformal-normal-cores.pdf) · [LaTeX](./2.39/quasiconformal-normal-cores.tex) · [Proof review / 审查报告](./2.39/reviews/quasiconformal-normal-cores-review.md) · [Theorem table](./2.39/reviews/quasiconformal-normal-cores-review.md#map-en) · [定理核读表](./2.39/reviews/quasiconformal-normal-cores-review.md#map-zh) · [Follow-up](./2.39/reviews/quasiconformal-normal-cores-review.md#audit-en) · [待核项复审](./2.39/reviews/quasiconformal-normal-cores-review.md#audit-zh) · [Folder / 题号](./2.39/)

<a id="paper-20"></a>
<a id="manuscript-concordance-genus"></a>

### 20 · K3 1.54 · Direct summands and genus in topological knot concordance

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/concordance-genus/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/concordance-genus/) · [Version history / 版本存证](./records/README.md#concordance-genus)

On a free direct summand of the topological knot concordance group, concordance genus and concordance $\mathbb Z$-genus agree with the same weighted $\ell^1$ norm.

拓扑结协和群有一个自由直和因子，协和亏格和协和 $\mathbb Z$ 亏格在其上等于同一个带权 $\ell^1$ 范数。每个正整数权重都能出现无穷多次。

[PDF · 19 pp.](./1.54/concordance-genus.pdf) · [LaTeX](./1.54/concordance-genus.tex) · [Proof review / 审查报告](./1.54/reviews/concordance-genus-review.md) · [Theorem table](./1.54/reviews/concordance-genus-review.md#map-en) · [定理核读表](./1.54/reviews/concordance-genus-review.md#map-zh) · [Follow-up](./1.54/reviews/concordance-genus-review.md#audit-en) · [待核项复审](./1.54/reviews/concordance-genus-review.md#audit-zh) · [Folder / 题号](./1.54/)

<a id="paper-21"></a>
<a id="manuscript-ribbon-distance"></a>

### 21 · K3 1.54 · Ribbon distance and Seifert forms

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/ribbon-distance/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/ribbon-distance/) · [Version history / 版本存证](./records/README.md#ribbon-distance)

Every nonempty upper set in a smooth concordance class has the same countable universal homogeneous integer ultrametric. Finite integer ultrametrics occur on antichains with identical Seifert matrices.

在一个光滑结协和类中，每个非空上集配上带状距离，都等距于同一个可数普适齐性整数超度量空间。任意有限整数超度量还能由具有相同 Seifert 矩阵的反链实现。

[PDF · 12 pp.](./1.54/ribbon-distance.pdf) · [LaTeX](./1.54/ribbon-distance.tex) · [Proof review / 审查报告](./1.54/reviews/ribbon-distance-review.md) · [Theorem table](./1.54/reviews/ribbon-distance-review.md#map-en) · [定理核读表](./1.54/reviews/ribbon-distance-review.md#map-zh) · [Follow-up](./1.54/reviews/ribbon-distance-review.md#audit-en) · [待核项复审](./1.54/reviews/ribbon-distance-review.md#audit-zh) · [Folder / 题号](./1.54/)

<a id="paper-22"></a>
<a id="manuscript-torus-pinches"></a>

### 22 · K3 3.62 · Heegaard Floer homology under torus pinches and knot exterior replacements

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/torus-pinches/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/torus-pinches/) · [Version history / 版本存证](./records/README.md#torus-pinches)

Suppose two rational homology solid tori are glued to form a rational homology sphere. If one piece is a graph manifold, replacing it with a solid torus whose meridian follows its rational longitude cannot increase any normalized truncated reduced Floer rank. The other piece need not be a graph manifold.

设两个有理同调实心环面粘合得到有理同调球。若一侧是图流形，将这一侧换成子午线沿原有理纵线粘合的实心环面后，各阶归一化截断约化 Floer 秩均不增。保留侧无须是图流形。

[PDF · 17 pp.](./3.62/torus-pinches.pdf) · [LaTeX](./3.62/torus-pinches.tex) · [Proof review / 审查报告](./3.62/reviews/torus-pinches-review.md) · [Theorem table](./3.62/reviews/torus-pinches-review.md#map-en) · [定理核读表](./3.62/reviews/torus-pinches-review.md#map-zh) · [Follow-up](./3.62/reviews/torus-pinches-review.md#audit-en) · [待核项复审](./3.62/reviews/torus-pinches-review.md#audit-zh) · [Folder / 题号](./3.62/)

<a id="paper-23"></a>
<a id="manuscript-freely-periodic-knots"></a>

### 23 · K3 1.49 · Integral S-equivalence of freely periodic knots in a fixed quotient class

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/freely-periodic-knots/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/freely-periodic-knots/) · [Version history / 版本存证](./records/README.md#freely-periodic-knots)

Fix a free cyclic action on the three-sphere and a generator in the homology of its quotient. Connected lifts of knots in that class realize every algebraic concordance class exactly when the group order is odd.

固定三维球面的自由循环作用及商空间一阶同调的一个生成元。代表此类的商结的连通提升能实现全部代数协和类，当且仅当作用阶为奇数。

[PDF · 12 pp.](./1.49/freely-periodic-knots.pdf) · [LaTeX](./1.49/freely-periodic-knots.tex) · [Proof review / 审查报告](./1.49/reviews/freely-periodic-knots-review.md) · [Theorem table](./1.49/reviews/freely-periodic-knots-review.md#map-en) · [定理核读表](./1.49/reviews/freely-periodic-knots-review.md#map-zh) · [Follow-up](./1.49/reviews/freely-periodic-knots-review.md#audit-en) · [待核项复审](./1.49/reviews/freely-periodic-knots-review.md#audit-zh) · [Folder / 题号](./1.49/)

<a id="paper-24"></a>
<a id="manuscript-montesinos-rotation-arcs"></a>

### 24 · K3 1.85 · Rotation arcs on canonical components of Montesinos knots

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/montesinos-rotation-arcs/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/montesinos-rotation-arcs/) · [Version history / 版本存证](./records/README.md#montesinos-rotation-arcs)

For three-tangle Montesinos knots with hyperbolic base triangle and odd denominators of greatest common divisor one, the canonical character curve is defined over the rationals and contains an arc of rotation characters.

对底三角形双曲、三个分母均为奇数且整体互素的由三个有理缠结构成的 Montesinos 结，规范特征曲线定义在有理数域上并含旋转特征弧。三个分母允许两两有公因子。

[PDF · 20 pp.](./1.85/montesinos-rotation-arcs.pdf) · [LaTeX](./1.85/montesinos-rotation-arcs.tex) · [Proof review / 审查报告](./1.85/reviews/montesinos-rotation-arcs-review.md) · [Theorem table](./1.85/reviews/montesinos-rotation-arcs-review.md#map-en) · [定理核读表](./1.85/reviews/montesinos-rotation-arcs-review.md#map-zh) · [Follow-up](./1.85/reviews/montesinos-rotation-arcs-review.md#audit-en) · [待核项复审](./1.85/reviews/montesinos-rotation-arcs-review.md#audit-zh) · [Folder / 题号](./1.85/)

<a id="paper-25"></a>
<a id="manuscript-knot-energies"></a>

### 25 · K3 1.75 · Conformal balancing and knot energies with great-circle critical set

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/knot-energies/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/knot-energies/) · [Version history / 版本存证](./records/README.md#knot-energies)

On the round three-sphere, smooth self-repulsive energies can approximate the Möbius energy uniformly, agree with all its variations at great circles, and have only great circles as critical curves.

在圆三维球面上构造仅以大圆为临界曲线的光滑自排斥结能量。它们可以一致任意逼近 Möbius 能量，并在每个大圆处保持所有阶变分。

[PDF · 7 pp.](./1.75/knot-energies.pdf) · [LaTeX](./1.75/knot-energies.tex) · [Proof review / 审查报告](./1.75/reviews/knot-energies-review.md) · [Theorem table](./1.75/reviews/knot-energies-review.md#map-en) · [定理核读表](./1.75/reviews/knot-energies-review.md#map-zh) · [Follow-up](./1.75/reviews/knot-energies-review.md#audit-en) · [待核项复审](./1.75/reviews/knot-energies-review.md#audit-zh) · [Folder / 题号](./1.75/)

<a id="paper-26"></a>
<a id="manuscript-abelian-covers"></a>

### 26 · K3 2.44 · A local obstruction to hyperbolizing abelian covers of surface bundles

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/abelian-covers/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/abelian-covers/) · [Version history / 版本存证](./records/README.md#abelian-covers)

A local obstruction at neighboring hyperbolic blocks detects covers with no complete hyperbolic metric. It yields a classification of the free abelian covers of the double of the magic manifold.

相邻双曲块给出覆盖不可双曲化的局部障碍。应用包括 magic manifold 加倍后的自由阿贝尔覆盖分类，以及一族可约映射环面的例外提升。

[PDF · 11 pp.](./2.44/abelian-covers.pdf) · [LaTeX](./2.44/abelian-covers.tex) · [Proof review / 审查报告](./2.44/reviews/abelian-covers-review.md) · [Theorem table](./2.44/reviews/abelian-covers-review.md#map-en) · [定理核读表](./2.44/reviews/abelian-covers-review.md#map-zh) · [Follow-up](./2.44/reviews/abelian-covers-review.md#audit-en) · [待核项复审](./2.44/reviews/abelian-covers-review.md#audit-zh) · [Folder / 题号](./2.44/)

<a id="paper-27"></a>
<a id="manuscript-boundary-multitwists"></a>

### 27 · K3 2.21 · Shortest positive factorizations of boundary multitwists with many boundary components

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/boundary-multitwists/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/boundary-multitwists/) · [Version history / 版本存证](./records/README.md#boundary-multitwists)

For $g\ge 3$ and $2g-2 < b \le 4g+4$, the paper determines the minimum length of a positive factorization of the boundary multitwist, with 71 exceptions to the general formula. Twists must be about essential nonperipheral curves. Both separating and nonseparating curves are allowed.

当亏格 $g\ge3$ 且边界数满足 $2g-2<b\le4g+4$ 时，给出边界多重扭转的正分解最短长度及通式的 71 个例外。扭转曲线必须本质且不平行于边界，允许分离和非分离曲线。

[PDF · 13 pp.](./2.21/boundary-multitwists.pdf) · [LaTeX](./2.21/boundary-multitwists.tex) · [Proof review / 审查报告](./2.21/reviews/boundary-multitwists-review.md) · [Theorem table](./2.21/reviews/boundary-multitwists-review.md#map-en) · [定理核读表](./2.21/reviews/boundary-multitwists-review.md#map-zh) · [Follow-up](./2.21/reviews/boundary-multitwists-review.md#audit-en) · [待核项复审](./2.21/reviews/boundary-multitwists-review.md#audit-zh) · [Folder / 题号](./2.21/)

<a id="paper-28"></a>
<a id="manuscript-fibered-deck-groups"></a>

### 28 · K3 2.44 · Prescribed deck groups for fibered covers of closed hyperbolic three-manifolds

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/fibered-deck-groups/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/fibered-deck-groups/) · [Version history / 版本存证](./records/README.md#fibered-deck-groups)

For each closed orientable hyperbolic three-manifold and each generator bound, one fibered finite cover realizes every infinite group within that bound as a deck group, with connected inverse image of the fiber.

对固定闭定向双曲三维流形和生成元个数上界，可先选一个有限纤维覆盖，再把满足上界的每个无限群实现为其某个正则覆盖的甲板群。

[PDF · 6 pp.](./2.44/fibered-deck-groups.pdf) · [LaTeX](./2.44/fibered-deck-groups.tex) · [Proof review / 审查报告](./2.44/reviews/fibered-deck-groups-review.md) · [Theorem table](./2.44/reviews/fibered-deck-groups-review.md#map-en) · [定理核读表](./2.44/reviews/fibered-deck-groups-review.md#map-zh) · [Follow-up](./2.44/reviews/fibered-deck-groups-review.md#audit-en) · [待核项复审](./2.44/reviews/fibered-deck-groups-review.md#audit-zh) · [Folder / 题号](./2.44/)

<a id="paper-29"></a>
<a id="manuscript-relative-alexander-modules"></a>

### 29 · K3 4.35 · Optimal relative realization of 2-knot Alexander modules

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/relative-alexander-modules/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/relative-alexander-modules/) · [Version history / 版本存证](./records/README.md#relative-alexander-modules)

Given a smooth 2-knot $J$ and an exact sequence $0 \to A(J) \to E \to B \to 0$ with $B$ an integer-torsion-free knot module, a ribbon concordance from $J$ realizes the sequence with one birth per generator in a minimal generating set of $B$. This is optimal. The group inclusion can admit a retraction exactly when the sequence splits.

固定光滑二结 $J$ 和正合列 $0\to A(J)\to E\to B\to0$，其中结模 $B$ 无整数挠。以带状协和实现两条指定映射，最少出生数等于 $B$ 的最小模生成元数。

[PDF · 15 pp.](./4.35/relative-alexander-modules.pdf) · [LaTeX](./4.35/relative-alexander-modules.tex) · [Proof review / 审查报告](./4.35/reviews/relative-alexander-modules-review.md) · [Theorem table](./4.35/reviews/relative-alexander-modules-review.md#map-en) · [定理核读表](./4.35/reviews/relative-alexander-modules-review.md#map-zh) · [Follow-up](./4.35/reviews/relative-alexander-modules-review.md#audit-en) · [待核项复审](./4.35/reviews/relative-alexander-modules-review.md#audit-zh) · [Folder / 题号](./4.35/)

<a id="paper-30"></a>
<a id="manuscript-mixed-three-braids"></a>

### 30 · K3 1.33 · HOMFLY-PT homology and split concordance subgroups of mixed three-braids

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/mixed-three-braids/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/mixed-three-braids/) · [Version history / 版本存证](./records/README.md#mixed-three-braids)

For a two-parameter family of mixed three-braids, we compute reduced HOMFLY–PT homology in all three gradings and find free direct summands in smooth concordance at each positive four-ball genus.

计算混合三股辫族的有理约化 HOMFLY–PT 三分次同调。固定任一正四维球亏格，参数行的充分大尾段给出光滑协和群的自由直和因子。

[PDF · 24 pp.](./1.33/mixed-three-braids.pdf) · [LaTeX](./1.33/mixed-three-braids.tex) · [Proof review / 审查报告](./1.33/reviews/mixed-three-braids-review.md) · [Theorem table](./1.33/reviews/mixed-three-braids-review.md#map-en) · [定理核读表](./1.33/reviews/mixed-three-braids-review.md#map-zh) · [Follow-up](./1.33/reviews/mixed-three-braids-review.md#audit-en) · [待核项复审](./1.33/reviews/mixed-three-braids-review.md#audit-zh) · [Folder / 题号](./1.33/)

<a id="paper-31"></a>
<a id="manuscript-quasipositive-relations"></a>

### 31 · K3 2.9 · Relations in every degree for the quasipositive braid monoid

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/quasipositive-relations/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/quasipositive-relations/) · [Version history / 版本存证](./records/README.md#quasipositive-relations)

On three or more strands, every presentation of the quasipositive monoid on all positive half-twists requires infinitely many simultaneous conjugacy classes of relations in every degree at least two.

取全部正半扭转为生成元，三股及以上的拟正辫幺半群在每个至少为二的次数均需无穷多个关系的同时共轭轨道。

[PDF · 8 pp.](./2.9/quasipositive-relations.pdf) · [LaTeX](./2.9/quasipositive-relations.tex) · [Proof review / 审查报告](./2.9/reviews/quasipositive-relations-review.md) · [Theorem table](./2.9/reviews/quasipositive-relations-review.md#map-en) · [定理核读表](./2.9/reviews/quasipositive-relations-review.md#map-zh) · [Follow-up](./2.9/reviews/quasipositive-relations-review.md#audit-en) · [待核项复审](./2.9/reviews/quasipositive-relations-review.md#audit-zh) · [Folder / 题号](./2.9/)

<a id="paper-32"></a>
<a id="manuscript-reidemeister-graphs"></a>

### 32 · K3 1.76 · Isometric retracts and geodesics in Reidemeister graphs

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/reidemeister-graphs/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/reidemeister-graphs/) · [Version history / 版本存证](./records/README.md#reidemeister-graphs)

Every knot type admits integer lattices of arbitrary finite rank as isometric retracts of both Reidemeister graphs. Other examples prescribe how many moves of each type occur on every shortest path.

每种结型的平面和球面 Reidemeister 图都含任意有限秩整数格的等距收缩像。另在指定乘积中确定任意两点间每条最短路的各类移动次数。

[PDF · 17 pp.](./1.76/reidemeister-graphs.pdf) · [LaTeX](./1.76/reidemeister-graphs.tex) · [Proof review / 审查报告](./1.76/reviews/reidemeister-graphs-review.md) · [Theorem table](./1.76/reviews/reidemeister-graphs-review.md#map-en) · [定理核读表](./1.76/reviews/reidemeister-graphs-review.md#map-zh) · [Follow-up](./1.76/reviews/reidemeister-graphs-review.md#audit-en) · [待核项复审](./1.76/reviews/reidemeister-graphs-review.md#audit-zh) · [Folder / 题号](./1.76/)

<a id="paper-33"></a>
<a id="manuscript-disk-surgery"></a>

### 33 · K3 2.13 · Disk surgery on four-valent graphs and a sharp three-face threshold

[Paper page](https://sxhhliu.github.io/K3-Topology-Results/papers/disk-surgery/) · [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/papers/disk-surgery/) · [Version history / 版本存证](./records/README.md#disk-surgery)

For cellular four-valent graphs of vanishing mod-two class on a fixed closed oriented surface of positive genus, two faces give infinitely many isolated vertices. With any fixed number of faces at least three, the surgery graph is connected.

在正属闭定向曲面上，模二总同调类为零的胞腔四价图在两面时存在无穷多个孤立顶点，固定任意至少三个面时手术图连通。

[PDF · 11 pp.](./2.13/disk-surgery.pdf) · [LaTeX](./2.13/disk-surgery.tex) · [Proof review / 审查报告](./2.13/reviews/disk-surgery-review.md) · [Theorem table](./2.13/reviews/disk-surgery-review.md#map-en) · [定理核读表](./2.13/reviews/disk-surgery-review.md#map-zh) · [Follow-up](./2.13/reviews/disk-surgery-review.md#audit-en) · [待核项复审](./2.13/reviews/disk-surgery-review.md#audit-zh) · [Folder / 题号](./2.13/)

[Back to index · 返回目录](#index)
