# K3 Topology Results

**Wenbiao Liu**<br>
School of Mathematical Sciences, East China Normal University · 华东师范大学数学科学学院<br>
[52300155012@stu.ecnu.edu.cn](mailto:52300155012@stu.ecnu.edu.cn)

> [!IMPORTANT]
> **Please do not cite these manuscripts or their review reports at this stage.**<br>
> **现阶段请勿引用这些论文及审查报告。**

**24 manuscripts · 19 problems · 348 pages · 24 bilingual reviews**<br>
**24 篇论文 · 19 个题号 · 348 页 · 24 份双语审查报告**

[English](#english) · [中文](#chinese) · [Index / 论文目录](#index) · [Collaboration / 合作核读](#collaboration)

<a id="english"></a>

## About this collection

These research drafts address questions in [*K3: A New Problem List in Low-Dimensional Topology*](https://doi.org/10.1090/surv/295), edited by R. İnanç Baykur, Robion C. Kirby and Daniel Ruberman. Some papers answer a specific question. Others settle a restricted case or prove a related theorem. Each summary gives the scope of the result claimed in that manuscript.

**Review status.** I have had ChatGPT 6.3 check each paper three times. No human has yet worked through and understood the proofs in full, and the arguments have not been formalized in Lean. The accompanying AI-assisted reports identify steps to inspect, calculations to reproduce and points that still need human judgment. They do not certify correctness or constitute peer review. Each manuscript describes the use of AI in its preparation.

**Publication plans.** I am sharing these drafts so that we can study and check them together. Once the arguments have been fully understood and checked by human readers and any necessary corrections have been made, I plan to post the revised papers on arXiv or another mathematics platform. Please wait for those versions before citing the work.

<a id="chinese"></a>

## 项目与核查说明

本仓库收录围绕《K3 低维拓扑问题集》开展的研究。部分论文回答了原题中的具体问题，部分解决特定情形，另一些研究相关定理。目录逐篇说明结论范围，每个题号使用一个文件夹，同题的独立论文分别列出。

**审查进度**　我已请 ChatGPT 6.3 对每篇论文核查三遍。目前尚无人完整读懂并逐步核对全部证明，也没有进行 Lean 形式化验证。随文的 AI 辅助审查报告列出了可复算的细节、证明中的关键环节和仍待人工判断之处。它们不能保证全文无误，也不代表已完成同行评审。论文中另有 AI 使用声明。

**公开计划**　现阶段公开这些研究稿，是为了邀请大家一起理解、核对和改进证明。待人工完整理解并核验论证、完成必要修订后，我计划将核定版本上传到 arXiv 等数学平台。请等待核定版本发布后再引用。

<a id="collaboration"></a>

## Read and work together · 合作核读

I welcome collaborators, including readers who would like to understand just one lemma. Please send [an email](mailto:52300155012@stu.ecnu.edu.cn) with the problem number, paper title, theorem or line range, and your calculation, question or proposed correction. A counterexample, a missing hypothesis, a clearer proof or a reference to earlier work would all be valuable.

欢迎大家共同研究，也欢迎从读懂一条引理开始。来信请注明题号、论文标题、定理编号或源码行号，附上具体疑问或复算过程。反例、遗漏的假设、更清晰的证明和先行文献线索都很有帮助。合作邮箱为 [52300155012@stu.ecnu.edu.cn](mailto:52300155012@stu.ecnu.edu.cn)。

<a id="index"></a>

## Manuscripts by mathematical value · 按数学价值排列的论文

The order reflects my assessment of the scope of each result, the difficulty of the main step, the sharpness of the conclusions and the usefulness of the method elsewhere. It does not measure confidence in a proof. Each review links to the exact TeX revision checked.

以下按结论范围、核心难点、结论的锐性和方法的可迁移性综合排序。名次仅表示本批论文之间的数学价值判断，与证明的可靠程度分开。审查报告中的行号链接固定到受核版本。

[01–06](#paper-01) · [07–12](#paper-07) · [13–18](#paper-13) · [19–24](#paper-19)

<a id="paper-01"></a>

### 01 · K3 3.37 · Sharp linear dimensions of Seifert and geometric three-manifold groups

The optimal uniform dimensions of faithful representations of compact Seifert three-manifold groups are ten over the reals and seven over the complex numbers. The real maximum occurs precisely for fibrations over $S^2(2,3,7)$, with a gap down to eight.

紧 Seifert 三维流形群及闭几何三维流形群的最优统一实维数为十，复维数为七。实维数十恰对应底轨形为 $S^2(2,3,7)$ 的 Seifert 纤维化，其他情形至多为八。

[PDF · 18 pp.](./3.37/sharp-linear-dimensions.pdf) · [LaTeX](./3.37/sharp-linear-dimensions.tex) · [Proof review / 审查报告](./3.37/sharp-linear-dimensions-review.md) · [Folder / 题号](./3.37/)

<a id="paper-02"></a>

### 02 · K3 2.28 · Simultaneous pseudo-Anosov realization for right-angled Artin groups

One quasi-isometric embedding into a mapping class group makes any prescribed finite set of nonidentity elements of a right-angled Artin group pseudo-Anosov, provided none is conjugate into a nontrivial join subgroup. We also bound the required genus.

给定直角 Artin 群中任意有限批不共轭进非平凡 join 子群的非单位元，存在同一个拟等距嵌入使它们全为伪 Anosov。固定定义图时，所需曲面属有关于二进制音节总长度的多项式上界。

[PDF · 21 pp.](./2.28/simultaneous-realization.pdf) · [LaTeX](./2.28/simultaneous-realization.tex) · [Proof review / 审查报告](./2.28/simultaneous-realization-review.md) · [Folder / 题号](./2.28/)

<a id="paper-03"></a>

### 03 · K3 1.83 · Free subgroups and coverings of open virtual strings

A free group of countably infinite rank lies in the common kernel of the $u$-polynomial and all coverings of degree at least two. It is a retract of the subgroup represented by diagrams with all arrow indices odd.

开虚弦协边群中，$u$ 多项式及所有非平凡覆盖的共同核含可数秩自由群。在可用全奇指标图表示的子群上还得到收缩。

[PDF · 7 pp.](./1.83/open-virtual-strings.pdf) · [LaTeX](./1.83/open-virtual-strings.tex) · [Proof review / 审查报告](./1.83/open-virtual-strings-review.md) · [Folder / 题号](./1.83/)

<a id="paper-04"></a>

### 04 · K3 1.64 · Positive factorizations of braid lifts and the covering degree

We separate covering degrees that are incomparable under divisibility and determine the minimum number of strands for nonquasipositive knot examples with arbitrarily long positive allowable factorizations in prescribed covers.

在有限覆盖次数集上指定按整除关系向下封闭的正分解失败集。对各指定次数均有任意长正允许分解的非拟正结例，最少股数依最小次数分别为五、四、三。

[PDF · 19 pp.](./1.64/braid-lifts.pdf) · [LaTeX](./1.64/braid-lifts.tex) · [Proof review / 审查报告](./1.64/braid-lifts-review.md) · [Folder / 题号](./1.64/)

<a id="paper-05"></a>

### 05 · K3 3.62 · A finite set of Dehn fillings determines ungraded Heegaard Floer homology

For a rational homology solid torus, finitely many fillings determine the ungraded minus Heegaard Floer modules of all its rational homology sphere fillings. A single finite fan controls every truncation order.

有理同调实心环面的有限个填充决定全部有理同调球填充的无分次负型 Heegaard Floer 模。一个共同有限扇控制所有截断阶。

[PDF · 9 pp.](./3.62/finite-dehn-fillings.pdf) · [LaTeX](./3.62/finite-dehn-fillings.tex) · [Proof review / 审查报告](./3.62/finite-dehn-fillings-review.md) · [Folder / 题号](./3.62/)

<a id="paper-06"></a>

### 06 · K3 3.62 · Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds

For maps between Seifert rational homology spheres, we compare truncated reduced Floer ranks at orders $Dc$ and $c$, where $D$ is the absolute degree. The dilation by $D$ is sharp.

对 Seifert 有理同调球间绝对度为 $D>0$ 的映射，源端 $Dc$ 阶截断秩控制目标端 $c$ 阶。给出各阶最优比值及何时可取到。

[PDF · 12 pp.](./3.62/seifert-degree-bounds.pdf) · [LaTeX](./3.62/seifert-degree-bounds.tex) · [Proof review / 审查报告](./3.62/seifert-degree-bounds-review.md) · [Folder / 题号](./3.62/)

<a id="paper-07"></a>

### 07 · K3 2.48 · Triple cup products and isotopy of product tori in symmetric products of surfaces

An integral triple cup form distinguishes homotopy and isotopy questions for product tori. For deficient rank at fixed homology span, smooth isotopy has a parity obstruction in genus four and rank three.

用整三重杯积区分曲面对称积中乘积环面的同伦、光滑同位和 Lagrangian 同位。在亏秩情形，属四秩三出现额外的奇偶障碍。

[PDF · 25 pp.](./2.48/symmetric-product-tori.pdf) · [LaTeX](./2.48/symmetric-product-tori.tex) · [Proof review / 审查报告](./2.48/symmetric-product-tori-review.md) · [Folder / 题号](./2.48/)

<a id="paper-08"></a>

### 08 · K3 2.11 · Simple elevations of closed curves: typical degree and prescribed winding

For primitive closed geodesics sampled uniformly up to length $T$ on a fixed closed negatively curved surface, the least degree of a simple elevation has order $T/\log T$ both in mean and with high probability.

固定负曲率闭曲面上，典型闭测地线的最小简单提升度为 $T/\log T$ 量级。另在有限正则覆盖中实现任意指定的至少二次绕行。

[PDF · 13 pp.](./2.11/simple-elevations.pdf) · [LaTeX](./2.11/simple-elevations.tex) · [Proof review / 审查报告](./2.11/simple-elevations-review.md) · [Folder / 题号](./2.11/)

<a id="paper-09"></a>

### 09 · K3 1.54 · Intervals in the ribbon concordance order

Every suspension of a nonempty finite simplicial complex occurs up to homotopy as the order complex of an open ribbon concordance interval. Both endpoints can be prime fibered ribbon knots.

任意非空有限单纯复形的悬挂都能作为带状协和偏序中某个开区间的序复形的同伦型，且两端可以都是素纤维带状结。

[PDF · 16 pp.](./1.54/ribbon-intervals.pdf) · [LaTeX](./1.54/ribbon-intervals.tex) · [Proof review / 审查报告](./1.54/ribbon-intervals-review.md) · [Folder / 题号](./1.54/)

<a id="paper-10"></a>

### 10 · K3 2.39 · Normal cores of quasiconformal subgroups of big mapping class groups

On an infinite-type Riemann surface, the normal core of the quasiconformal subgroup consists of compactly supported classes when both cusps and funnels occur, and of classes with finite-type support otherwise.

在无限型黎曼曲面上分类拟共形子群的正规核。尖点和漏斗端同时出现时得到紧支撑类，其余情形得到有限型支撑类。

[PDF · 16 pp.](./2.39/quasiconformal-normal-cores.pdf) · [LaTeX](./2.39/quasiconformal-normal-cores.tex) · [Proof review / 审查报告](./2.39/quasiconformal-normal-cores-review.md) · [Folder / 题号](./2.39/)

<a id="paper-11"></a>

### 11 · K3 1.54 · Direct summands and genus in topological knot concordance

On a free direct summand of the topological knot concordance group, concordance genus and concordance $\mathbb Z$-genus agree with the same weighted $\ell^1$ norm.

拓扑结协和群有一个自由直和因子，协和亏格和协和 $\mathbb Z$ 亏格在其上等于同一个带权 $\ell^1$ 范数。每个正整数权重都能出现无穷多次。

[PDF · 19 pp.](./1.54/concordance-genus.pdf) · [LaTeX](./1.54/concordance-genus.tex) · [Proof review / 审查报告](./1.54/concordance-genus-review.md) · [Folder / 题号](./1.54/)

<a id="paper-12"></a>

### 12 · K3 1.54 · Ribbon distance and Seifert forms

Every nonempty upper set in a smooth concordance class has the same countable universal homogeneous integer ultrametric. Finite integer ultrametrics occur on antichains with identical Seifert matrices.

在一个光滑结协和类中，每个非空上集配上带状距离，都等距于同一个可数普适齐性整数超度量空间。任意有限整数超度量还能由具有相同 Seifert 矩阵的反链实现。

[PDF · 12 pp.](./1.54/ribbon-distance.pdf) · [LaTeX](./1.54/ribbon-distance.tex) · [Proof review / 审查报告](./1.54/ribbon-distance-review.md) · [Folder / 题号](./1.54/)

<a id="paper-13"></a>

### 13 · K3 3.62 · Heegaard Floer homology under torus pinches and knot exterior replacements

Replacing a graph manifold piece of a rational homology sphere by a solid torus with the same rational longitude cannot increase any normalized truncated reduced Floer rank. The retained piece is arbitrary.

将一个有理同调球沿环面切开，若被替换的一侧为图流形，换成有相同有理经度的实心环面后，各阶归一化的截断约化 Floer 秩均不增。保留侧可以任意。

[PDF · 17 pp.](./3.62/torus-pinches.pdf) · [LaTeX](./3.62/torus-pinches.tex) · [Proof review / 审查报告](./3.62/torus-pinches-review.md) · [Folder / 题号](./3.62/)

<a id="paper-14"></a>

### 14 · K3 1.49 · Integral S-equivalence of freely periodic knots in a fixed quotient class

Fix a free cyclic action on the three-sphere and a generator in the homology of its quotient. Connected lifts of knots in that class realize every algebraic concordance class exactly when the group order is odd.

固定三维球面的自由循环作用及商空间一阶同调的一个生成元。代表此类的商结的连通提升能实现全部代数协和类，当且仅当作用阶为奇数。

[PDF · 12 pp.](./1.49/freely-periodic-knots.pdf) · [LaTeX](./1.49/freely-periodic-knots.tex) · [Proof review / 审查报告](./1.49/freely-periodic-knots-review.md) · [Folder / 题号](./1.49/)

<a id="paper-15"></a>

### 15 · K3 1.85 · Rotation arcs on canonical components of Montesinos knots

For three-tangle Montesinos knots with hyperbolic base triangle and odd denominators of greatest common divisor one, the canonical character curve is defined over the rationals and contains an arc of rotation characters.

对底三角形双曲、三个分母均为奇数且整体互素的由三个有理缠结构成的 Montesinos 结，规范特征曲线定义在有理数域上并含旋转特征弧。三个分母允许两两有公因子。

[PDF · 20 pp.](./1.85/montesinos-rotation-arcs.pdf) · [LaTeX](./1.85/montesinos-rotation-arcs.tex) · [Proof review / 审查报告](./1.85/montesinos-rotation-arcs-review.md) · [Folder / 题号](./1.85/)

<a id="paper-16"></a>

### 16 · K3 1.75 · Conformal balancing and knot energies with great-circle critical set

On the round three-sphere, smooth self-repulsive energies can approximate the Möbius energy uniformly, agree with all its variations at great circles, and have only great circles as critical curves.

在圆三维球面上构造仅以大圆为临界曲线的光滑自排斥结能量。它们可以一致任意逼近 Möbius 能量，并在每个大圆处保持所有阶变分。

[PDF · 7 pp.](./1.75/knot-energies.pdf) · [LaTeX](./1.75/knot-energies.tex) · [Proof review / 审查报告](./1.75/knot-energies-review.md) · [Folder / 题号](./1.75/)

<a id="paper-17"></a>

### 17 · K3 2.44 · A local obstruction to hyperbolizing abelian covers of surface bundles

A local obstruction at neighboring hyperbolic blocks detects covers with no complete hyperbolic metric. It yields a classification of the free abelian covers of the double of the magic manifold.

相邻双曲块给出覆盖不可双曲化的局部障碍。应用包括 magic manifold 加倍后的自由阿贝尔覆盖分类，以及一族可约映射环面的例外提升。

[PDF · 11 pp.](./2.44/abelian-covers.pdf) · [LaTeX](./2.44/abelian-covers.tex) · [Proof review / 审查报告](./2.44/abelian-covers-review.md) · [Folder / 题号](./2.44/)

<a id="paper-18"></a>

### 18 · K3 2.21 · Shortest positive factorizations of boundary multitwists with many boundary components

For $g\geq 3$ and $2g-2 < b \leq 4g+4$, we determine the shortest positive factorizations of the boundary multitwist, including all 71 exceptions to the general formula.

对属 $g\ge3$ 且边界数满足 $2g-2<b\le4g+4$ 的曲面，确定边界多扭转的最短正分解，包括通式的全部 71 个例外。

[PDF · 13 pp.](./2.21/boundary-multitwists.pdf) · [LaTeX](./2.21/boundary-multitwists.tex) · [Proof review / 审查报告](./2.21/boundary-multitwists-review.md) · [Folder / 题号](./2.21/)

<a id="paper-19"></a>

### 19 · K3 2.44 · Prescribed deck groups for fibered covers of closed hyperbolic three-manifolds

For each closed orientable hyperbolic three-manifold and each generator bound, one fibered finite cover realizes every infinite group within that bound as a deck group, with connected inverse image of the fiber.

对固定闭定向双曲三维流形和生成元个数上界，可先选一个有限纤维覆盖，再把满足上界的每个无限群实现为其某个正则覆盖的甲板群。

[PDF · 6 pp.](./2.44/fibered-deck-groups.pdf) · [LaTeX](./2.44/fibered-deck-groups.tex) · [Proof review / 审查报告](./2.44/fibered-deck-groups-review.md) · [Folder / 题号](./2.44/)

<a id="paper-20"></a>

### 20 · K3 4.35 · Optimal relative realization of 2-knot Alexander modules

Given a smooth 2-knot $J$ and an exact sequence $0 \to A(J) \to E \to B \to 0$ with $B$ an integer-torsion-free knot module, a ribbon concordance from $J$ realizes the sequence with one birth per generator in a minimal generating set of $B$. This is optimal. The group inclusion can admit a retraction exactly when the sequence splits.

固定光滑二结 $J$ 和正合列 $0\to A(J)\to E\to B\to0$，其中结模 $B$ 无整数挠。以带状协和实现两条指定映射，最少出生数等于 $B$ 的最小模生成元数。

[PDF · 15 pp.](./4.35/relative-alexander-modules.pdf) · [LaTeX](./4.35/relative-alexander-modules.tex) · [Proof review / 审查报告](./4.35/relative-alexander-modules-review.md) · [Folder / 题号](./4.35/)

<a id="paper-21"></a>

### 21 · K3 1.33 · HOMFLY-PT homology and split concordance subgroups of mixed three-braids

For a two-parameter family of mixed three-braids, we compute reduced HOMFLY–PT homology in all three gradings and find free direct summands in smooth concordance at each positive four-ball genus.

计算混合三股辫族的有理约化 HOMFLY–PT 三分次同调。固定任一正四维球亏格，参数行的充分大尾段给出光滑协和群的自由直和因子。

[PDF · 24 pp.](./1.33/mixed-three-braids.pdf) · [LaTeX](./1.33/mixed-three-braids.tex) · [Proof review / 审查报告](./1.33/mixed-three-braids-review.md) · [Folder / 题号](./1.33/)

<a id="paper-22"></a>

### 22 · K3 2.9 · Relations in every degree for the quasipositive braid monoid

On three or more strands, every presentation of the quasipositive monoid on all positive half-twists requires infinitely many simultaneous conjugacy classes of relations in every degree at least two.

取全部正半扭转为生成元，三股及以上的拟正辫幺半群在每个至少为二的次数均需无穷多个关系的同时共轭轨道。

[PDF · 8 pp.](./2.9/quasipositive-relations.pdf) · [LaTeX](./2.9/quasipositive-relations.tex) · [Proof review / 审查报告](./2.9/quasipositive-relations-review.md) · [Folder / 题号](./2.9/)

<a id="paper-23"></a>

### 23 · K3 1.76 · Isometric retracts and geodesics in Reidemeister graphs

Every knot type admits integer lattices of arbitrary finite rank as isometric retracts of both Reidemeister graphs. Other examples prescribe how many moves of each type occur on every shortest path.

每种结型的平面和球面 Reidemeister 图都含任意有限秩整数格的等距收缩像。另在指定乘积中确定任意两点间每条最短路的各类移动次数。

[PDF · 17 pp.](./1.76/reidemeister-graphs.pdf) · [LaTeX](./1.76/reidemeister-graphs.tex) · [Proof review / 审查报告](./1.76/reidemeister-graphs-review.md) · [Folder / 题号](./1.76/)

<a id="paper-24"></a>

### 24 · K3 2.13 · Disk surgery on four-valent graphs and a sharp three-face threshold

For cellular four-valent graphs of vanishing mod-two class on a fixed closed oriented surface of positive genus, two faces give infinitely many isolated vertices. With any fixed number of faces at least three, the surgery graph is connected.

在正属闭定向曲面上，模二总同调类为零的胞腔四价图在两面时存在无穷多个孤立顶点，固定任意至少三个面时手术图连通。

[PDF · 11 pp.](./2.13/disk-surgery.pdf) · [LaTeX](./2.13/disk-surgery.tex) · [Proof review / 审查报告](./2.13/disk-surgery-review.md) · [Folder / 题号](./2.13/)

[Back to index · 返回目录](#index)

## Reproduce a PDF · 复现 PDF

Each source is self-contained. With a full TeX Live installation, open the relevant problem folder and run pdfLaTeX three times on the chosen source to resolve the cross-references.

每篇论文均为单文件 LaTeX 工程。安装完整 TeX Live 后，进入对应题号目录，对所选文件连续运行三遍 pdfLaTeX，即可生成同名 PDF 并解析交叉引用。例如在 3.37 目录中运行以下命令。

~~~sh
pdflatex -no-shell-escape -halt-on-error sharp-linear-dimensions.tex
pdflatex -no-shell-escape -halt-on-error sharp-linear-dimensions.tex
pdflatex -no-shell-escape -halt-on-error sharp-linear-dimensions.tex
~~~

The hashes in each report identify the distributed files. Build dates and TeX versions can change the bytes of a freshly compiled PDF.

各报告中的哈希值标识仓库所附文件。编译日期或 TeX 版本变化可能使重新生成的 PDF 字节不同。
