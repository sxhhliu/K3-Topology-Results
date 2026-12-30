# Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds

**15 / 33 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-seifert-degree-bounds)** · [PDF](../seifert-degree-bounds.pdf) · [LaTeX](../seifert-degree-bounds.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 51–79](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L51-L79) · [Local degrees · 局部次数 · 248–275](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L248-L275) · [Multiplicity · 重数 · 289–338](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L289-L338) · [Sharpness · 锐性 · 339–422](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L339-L422)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. [Partial Lean verification](../lean/README.md#seifert) covers selected steps only. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For maps between Seifert rational homology spheres, we compare truncated reduced Floer ranks at orders $Dc$ and $c$, where $D$ is the absolute degree. The dilation by $D$ is sharp.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L53-L63) | 1 | [244–246](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L244-L246) · [329–337](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L329-L337) | Distinguish the degree-one normalization from the general multiplicity estimate. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L71-L77) | 2 | [341–363](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L341-L363) · [397–405](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L397-L405) | Test strictness below $Dc$ separately from attainment at and above it. |

### How the proof works

The rank comparison sums over all spin-c structures. The proof passes from graded roots to a counting problem, groups signed local degrees and controls their multiplicities. The degree-one result includes division by the order of first homology. The arbitrary-degree comparison uses unnormalized ranks.

### Check and result

For $w<0$ the negative contribution is bounded by $1+\kappa(\lvert w\rvert-1)/m$. Since $\kappa\le m$, this is at most $\lvert w\rvert$, including $w=-1$. If $u<Dc$, each cyclic block satisfies $\min(u,\ell)\ge u\min(Dc,\ell)/(Dc)$. This gives the lower estimate for the ratio but does not prove sharpness.

<a id="test-en"></a>

### Additional check

**Source lines** [128–138](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L128-L138) · [352–387](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L352-L387)

An independent two-state calculation used the floor formula for $d(t)$ before simplifying it. Start at $(x,y)=(0,0)$. At each step $d$ replace the pair simultaneously by $(\min(x,y)+d^-,\min(x+u,y)+d^+)$ and take the smaller final entry. For all twelve pairs $1\le D\le4$, $1\le c\le3$, with $p=D+1,M=2c$, the source through $u=Dc$ and the $D$ residue subsequences through $u=c$ agreed with the formulas. At $D=c=2$ the source gave $94,176,246,304$. Each subsequence gave $88,152$. Their sums recover the second and fourth entries. This tests the finite rows, conditional on the graded-root interpretation.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/reviews/seifert-degree-bounds-review.md#en) · 26 December 2026

At [99–120](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L99-L120) the normalized negative Euler number gives a negative definite star, hence an almost rational graph. Némethi's reduced condition is $d_b(-i)\le0$ for $i>0$ and $b_0\ge0$. His increment for $HF^+(-X)$ is the displayed floor formula. Proposition 3.5.2 assigns a finite block its merger height minus its birth height. The comparison of different manifolds requires the paper's further argument.

At [341–347](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L341-L347) zero residues maximize each fixed-time drop. Any positive-to-negative pair forces a negative entry of the zero row. No positive entry lies strictly between time zero and its first negative time, since translation would give an earlier negative. This produces a lifetime one, including a tie. With $K_c(Z)>0$ the excess is at least $Dc-u$ for $u<Dc$. Cumulative inequalities cannot be differenced termwise.

At [349–394](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L349-L394) all three multiplicities are coprime to $D$, so the fibre action is free. The first $Dv$ semigroup elements are multiples of $p$ and give each residue $v$ times. Successive blocks contribute $D(F-2p(u-1))$ to the $u$th difference. Direct binary minimization for $(D,p,M,c)=(3,4,2,1)$ gave $K_3(Y)=K_1(Z)=567=3\cdot189$, then $K_9(Y)=1095>1089=3\cdot363=K_3(Z)$ outside the range. At [397–405](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L397-L405) the ratio tends to $u/(Dc)$ below threshold. Above it the only possible drop occurs at $s$, a multiple of $D$, giving one surviving pair. The general map factorization was not re-audited here.

**Sources**  [Némethi, Prop. 3.5.2, p. 1002, Thm. 8.3, p. 1019](https://arxiv.org/pdf/math/0310083#page=12) · [Némethi, Props. 11.5–11.6, Cor. 11.7, pp. 1033–1035](https://arxiv.org/pdf/math/0310083#page=43) · [Némethi, §§11.12–11.13, pp. 1037–1038](https://arxiv.org/pdf/math/0310083#page=47)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明。已有[局部 Lean 形式化](../lean/README.md#seifert)，尚未覆盖全文。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对 Seifert 有理同调球间绝对度为 $D>0$ 的映射，源端 $Dc$ 阶截断秩控制目标端 $c$ 阶。给出各阶最优比值及何时可取到。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L53-L63) | 1 | [244–246](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L244-L246) · [329–337](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L329-L337) | 区别一次映射的归一化估计与一般次数的重数估计。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L71-L77) | 2 | [341–363](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L341-L363) · [397–405](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L397-L405) | 分开检查低于 $Dc$ 时的严格性与达到或超过阈值时的取等。 |

### 证明如何推进

秩对全部 spin-c 结构求和。证明先把分次根转成计数问题，再将带符号的局部次数分组并控制重数。度一结果可除以一阶同调群阶数。任意度比较使用未归一化的秩。

### 复核过程与结果

当 $w<0$ 时，负项总量至多 $1+\kappa(\lvert w\rvert-1)/m$。由 $\kappa\le m$ 可压到 $\lvert w\rvert$，包括 $w=-1$。当 $u<Dc$，每块满足 $\min(u,\ell)\ge u\min(Dc,\ell)/(Dc)$，只给比值下界，尚不足以证明锐性。

<a id="test-zh"></a>

### 补充核查

**源码行号** [128–138](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L128-L138) · [352–387](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L352-L387)

直接使用化简前的取整公式生成 $d(t)$。从 $(x,y)=(0,0)$ 开始，每遇到一步 $d$，同步更新为 $(\min(x,y)+d^-,\min(x+u,y)+d^+)$，末端取较小值。令 $1\le D\le4$、$1\le c\le3$、$p=D+1,M=2c$。十二组中，源行算到 $u=Dc$，按模 $D$ 拆出的各行算到 $u=c$，均与公式一致。$D=c=2$ 时源行为 $94,176,246,304$，两个子行各为 $88,152$，相加恰为源行第二、四项。这只检验有限行的计算，仍依赖分次根的解释。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/reviews/seifert-degree-bounds-review.md#zh) · 2026 年 12 月 26 日

[99–120](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L99-L120) 规范化后负 Euler 数给出负定星形图，满足几乎有理条件。Némethi 的代表约束是 $i>0$ 时 $d_b(-i)\le0$ 且 $b_0\ge0$。其 $HF^+(-X)$ 增量正是文中取整式。命题3.5.2给出有限块长度为合并高度减出生高度。流形间比较仍需本文后续推导。

[341–347](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L341-L347) 固定间隔的降幅在全零余数时最大。正负对迫使零行出现负项，零时刻与首个负项之间若有正项，平移即产生更早的负项。因此至少有一个长度一的块，等高时也成立。假设 $K_c(Z)>0$，则 $u<Dc$ 时交叉相乘的余量至少 $Dc-u$。累计不等式不能逐项差分。

[349–394](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L349-L394) 三个重数均与 $D$ 互素，纤维作用自由。半群前 $Dv$ 项为 $p$ 的倍数，每个余数恰出现 $v$ 次。第 $u$ 次差分为 $D(F-2p(u-1))$。独立二元优化复算 $(D,p,M,c)=(3,4,2,1)$ 得 $K_3(Y)=K_1(Z)=567=3\cdot189$，越界后 $K_9(Y)=1095>1089=3\cdot363=K_3(Z)$。[397–405](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/seifert-degree-bounds.tex#L397-L405) 阈值以下比值趋于 $u/(Dc)$，以上例子的唯一降幅间隔为 $D$ 的倍数 $s$，商中保留唯一一对。本次未重审一般映射分解。

**原文定位**  [Némethi, Prop. 3.5.2, p. 1002, Thm. 8.3, p. 1019](https://arxiv.org/pdf/math/0310083#page=12) · [Némethi, Props. 11.5–11.6, Cor. 11.7, pp. 1033–1035](https://arxiv.org/pdf/math/0310083#page=43) · [Némethi, §§11.12–11.13, pp. 1037–1038](https://arxiv.org/pdf/math/0310083#page=47)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L423) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L426)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 12 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 12 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>293bf66a89eb6f8664e340b4315675b8ff3bdefbb3171839e739c57d17c76a2a</code> |
| TeX | <code>b410dba7793ed9674fcfa94d55bef550dfc3a2286bcb931beedb0df5d1150d30</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 14](../../3.62/reviews/finite-dehn-fillings-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 16](../../2.48/reviews/symmetric-product-tori-review.md)
