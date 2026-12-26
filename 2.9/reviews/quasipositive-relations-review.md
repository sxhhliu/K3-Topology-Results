# Relations in every degree for the quasipositive braid monoid

**22 / 24 · K3 2.9 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-22)** · [PDF](../quasipositive-relations.pdf) · [LaTeX](../quasipositive-relations.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 82–112](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L82-L112) · [Central height · 中心高度 · 222–251](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L222-L251) · [Trace calculation · 迹计算 · 439–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L439-L517) · [Factorizations · 分解 · 528–592](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L528-L592)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On three or more strands, every presentation of the quasipositive monoid on all positive half-twists requires infinitely many simultaneous conjugacy classes of relations in every degree at least two.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L82-L87) | 1 | [308–316](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L308-L316) · [383–411](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L383-L411) | Check short products and the effect of adding strands on each factorization. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L132-L139) | 2 | [447–518](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L447-L518) | Keep the ordered matrices at $-1$ fixed and use traces at $2$ to separate products. |

### How the proof works

Fix a product with two length-$p$ factorizations that cannot be joined by shorter replacements. Every derivation stays in the same product fibre and has constant length. A step must therefore replace the whole word. One conjugacy orbit of relations yields just one conjugacy class of products, so infinitely many pairwise nonconjugate products force infinitely many orbits.

### Check and result

For the Euclidean case $p=6$, planar rotations alone lose the central height. Translating the first centre to zero gives $\lvert e\rvert=\lvert d\rvert\sin(\beta/2)/\sin((\alpha+\beta)/2)$. Substitution in the two heights recovers the negative correction. A separate trace calculation at $z=2$ agreed in all 66 cases $2\le p\le12$ and $0\le r\le5$.

<a id="test-en"></a>

### Additional check

**Source lines** [283–316](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L283-L316) · [388–397](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L388-L397)

In the hyperbolic case let $S$ be a nonempty proper prefix and $H$ the remaining suffix. Monotonicity gives $x<S(x)<S(H(x))=A^k(x)<x+1$ when $k<p$. Each prefix thus stays on the required branch. The half-trace decreases strictly as the centers move apart. Along the elliptic path the lifted angle cannot cross an integer. Each new factor adds at least $1/p$ to the translation number. The final value $k/p$ forces equality at every step and hence a common center. This argument uses $k<p$ throughout.

### Check against the original source

[Orevkov, combinatorial proof of Theorem 3.1](https://www.math.univ-toulouse.fr/~orevkov/wim.pdf#page=7) starts with the given factorization. Positivity excludes a factor involving the last strand in the maximal order class. The conjugacy argument then puts each half-twist in the smaller group. This factorwise conclusion is what allows the iteration along a replacement path. The equality of the two monoids in the theorem statement alone would not suffice.

### What to verify next

Check the shorter-product rigidity argument in each geometry and stability on adding strands. Guynee's earlier answer to the original question is credited in the paper. The review concerns the stronger assertion in every degree.

Compare the cited input or precedent in [Guynee](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L625) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

取全部正半扭转为生成元，三股及以上的拟正辫幺半群在每个至少为二的次数均需无穷多个关系的同时共轭轨道。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L82-L87) | 1 | [308–316](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L308-L316) · [383–411](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L383-L411) | 核准短乘积刚性及增股对给定分解中每一个因子的影响。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L132-L139) | 2 | [447–518](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L447-L518) | 固定 $-1$ 处的有序矩阵组，在 $2$ 处用迹区分乘积。 |

### 证明如何推进

固定一个有两种长度 $p$ 分解、且短替换不能连通它们的乘积。推导始终留在同一乘积纤维，字长不变，故至少一步须替换全字。一个关系同时共轭轨道只产生一个乘积共轭类，无穷多个两两不共轭的乘积便迫出无穷多个轨道。

### 复核过程与结果

欧氏情形 $p=6$ 中，仅看平面旋转会丢掉中心高度。将首个中心移至零，得到 $\lvert e\rvert=\lvert d\rvert\sin(\beta/2)/\sin((\alpha+\beta)/2)$，代回两个高度可恢复负修正项。另在 $z=2$ 处复算 $2\le p\le12,0\le r\le5$ 的 66 个迹，均一致。

<a id="test-zh"></a>

### 补充核查

**源码行号** [283–316](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L283-L316) · [388–397](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L388-L397)

双曲情形取非空真前缀 $S$ 与余下后缀 $H$。当 $k<p$，保序性给出 $x<S(x)<S(H(x))=A^k(x)<x+1$，故每个前缀都在所需分支上。中心距离增大时半迹严格递减，沿椭圆路径提升角不能穿越整数。每增加一个因子，平移数至少增加 $1/p$。终值为 $k/p$，迫使每步取等，故中心重合。这里全程使用了 $k<p$。

### 对照文献原文

[Orevkov 定理 3.1 的组合证明](https://www.math.univ-toulouse.fr/~orevkov/wim.pdf#page=7)从给定分解出发，用正性排除落在涉及末股的最高序类中的因子，再用共轭论证把每个半扭转放回较小的辫群。沿替换路径迭代时需要这个逐因子结论，单凭定理陈述中的幺半群等式还不够。

### 请优先复查

请分几何类型核对短乘积刚性，并检查增加股数时的稳定性。论文已将原问题的先行解答归于 Guynee。这里核对的是每个次数分别成立的加强。

请对照文中引用的 [Guynee](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L625)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L593) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L601)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 8 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 8 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>ab48d26176ae259f0603747be9802c0346341746dcd8100d2dc3c2a7e940edf2</code> |
| TeX | <code>dc7fb4865ed15fd1d643349e8dd901f9b3ae64cec141b895cbfe366b2aa2ca9d</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 21](../../1.33/reviews/mixed-three-braids-review.md) · [Next · 下一篇 · 23](../../1.76/reviews/reidemeister-graphs-review.md)
