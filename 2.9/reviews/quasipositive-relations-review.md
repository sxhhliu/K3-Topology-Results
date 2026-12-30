# Relations in every degree for the quasipositive braid monoid

**31 / 33 · K3 2.9 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-quasipositive-relations)** · [PDF](../quasipositive-relations.pdf) · [LaTeX](../quasipositive-relations.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/reviews/quasipositive-relations-review.md#en) · 26 December 2026

At [173–191](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L173-L191) the four dot products lie in $[-1,1)$ and force $\operatorname{tr}(AB)=1$. For $k<p$ the broken path in the unit three-sphere has length $k\pi/p<\pi$ equal to the distance, so its vertices are exactly $A^j$. At [212–251](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L212-L251) subtracting the prescribed central height gives $-\sin(\alpha/2)\sin(\beta/2)|c-d|^2/\sin((\alpha+\beta)/2)$. The coefficient of the squared distance is strictly negative at each step before six. A zero total forces a common center. The planar example has squared separation three and height defect $-\sqrt3/2$.

At [268–316](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L268-L316) a proper nonempty prefix $S$ satisfies $x<S(x)<A^k(x)<x+1$ because its suffix strictly advances every point. Every prefix is therefore canonical. The half-trace decreases with center distance. If both endpoints of the center path are elliptic, an initial sum greater than one cannot end on the canonical branch without an integral turn. Sum one is excluded by the half-trace bound. Thus equality at $k/p$ forces equality at every step. At [320–344](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L320-L344) the two words agree by $Dh^t=j$ and $y^tD=a$, whereas every shorter replacement preserves the all-$A$ condition.

At [357–410](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L357-L410) Orevkov's combinatorial proof works on the given factors. Any factor positive in the highest generator forces the product into the same positive stratum, impossible in the smaller braid group. Once a factor lies in the smaller group, its permutation fixes the added strand. Forgetting that strand retains an embedded arc between the old endpoints, hence a positive half-twist. Iterate for every intermediate word. The trace $2-tq^2(1+tq^2)^2$ gains only $n-2$ on the complementary quotient. At [64–113](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L64-L113) Guynee starts with finitely many relation orbits and uses a Hurwitz move. For $p>2$ this move is itself permitted here. The new obstruction concerns all lower degrees simultaneously, including infinitely many orbits.

**Sources**  [Guynee v1, Thms. 1.1–1.2 and Lemma 2.1, pp. 2–4](https://arxiv.org/pdf/2610.12808v1#page=2) · [Orevkov, §3.3, combinatorial proof of Thm. 3.1, author copy p. 7](https://www.math.univ-toulouse.fr/~orevkov/wim.pdf#page=7)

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

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/reviews/quasipositive-relations-review.md#zh) · 2026 年 12 月 26 日

[173–191](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L173-L191) 四个内积皆在 $[-1,1)$ 内，且给出 $\operatorname{tr}(AB)=1$。当 $k<p$ 时，单位三维球面上的折线路长 $k\pi/p<\pi$ 恰等于端点距离，故各顶点只能是 $A^j$。[212–251](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L212-L251) 减去指定提升的中心高度得到 $-\sin(\alpha/2)\sin(\beta/2)|c-d|^2/\sin((\alpha+\beta)/2)$。未满六步时距离平方的系数严格为负，总和为零迫使同心。平面反例中距离平方为三，高度差为 $-\sqrt3/2$。

[268–316](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L268-L316) 非空真前缀 $S$ 的后缀逐点严格向前，故 $x<S(x)<A^k(x)<x+1$，每个前缀都是规范提升。半迹随中心距离减小而增大。中心变动路径两端椭圆时，初始转数和若大于一，必须越过整数才能进入规范分支，而沿路半迹界排除此事。等于一也被半迹界排除。末端转数等于 $k/p$ 迫使逐步取等。[320–344](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L320-L344) 两字相等来自 $Dh^t=j$ 与 $y^tD=a$，而所有较短替换均保持逐字母映到 $A$ 的性质。

[357–410](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L357-L410) Orevkov 的组合证明直接作用于给定的因子。若某因子在最高生成元上为正，整个积也落入同一正层，与积在小辫群中矛盾。因子一旦属于小辫群，其置换固定新增股。忘掉该股仍留下旧端点之间的嵌入弧，故仍为正半扭转。可对每个中间字逐股重复。迹 $2-tq^2(1+tq^2)^2$ 在商空间上仅增加 $n-2$。[64–113](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.9/quasipositive-relations.tex#L64-L113) Guynee 从有限多个关系轨道出发，用一次 Hurwitz 移动得到等积词。当 $p>2$ 时这一移动本身已获准使用，本稿同时允许所有较低次数的关系，包括无穷多个轨道。

**原文定位**  [Guynee v1, Thms. 1.1–1.2 and Lemma 2.1, pp. 2–4](https://arxiv.org/pdf/2610.12808v1#page=2) · [Orevkov, §3.3, combinatorial proof of Thm. 3.1, author copy p. 7](https://www.math.univ-toulouse.fr/~orevkov/wim.pdf#page=7)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L593) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L601)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 8 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 8 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>ab48d26176ae259f0603747be9802c0346341746dcd8100d2dc3c2a7e940edf2</code> |
| TeX | <code>dc7fb4865ed15fd1d643349e8dd901f9b3ae64cec141b895cbfe366b2aa2ca9d</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 30](../../1.33/reviews/mixed-three-braids-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 32](../../1.76/reviews/reidemeister-graphs-review.md)
