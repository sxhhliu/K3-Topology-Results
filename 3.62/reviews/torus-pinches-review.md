# Heegaard Floer homology under torus pinches and knot exterior replacements

**22 / 33 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-torus-pinches)** · [PDF](../torus-pinches.pdf) · [LaTeX](../torus-pinches.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 66–117](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L117) · [Cone model · 锥模型 · 154–221](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L154-L221) · [Sorting square · 排序方块 · 242–270](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L242-L270) · [Pinch comparison · 压缩比较 · 296–378](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L296-L378)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Suppose two rational homology solid tori are glued to form a rational homology sphere. If one piece is a graph manifold, replacing it with a solid torus whose meridian follows its rational longitude cannot increase any normalized truncated reduced Floer rank. The other piece need not be a graph manifold.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L72) | 1 | [358–377](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L377) | Resolve the longitudinal case before applying the graph decomposition. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L87-L99) | 2 | [402–410](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L402-L410) · [434–440](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L434-L440) | Track the splitting through the pairing and determine which grading is forgotten. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L107-L113) | 3 | [525–531](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L525-L531) | Check all three values of $\tau$ and the action of $U$ on the remainder. |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L489-L497) | 14 | [499–509](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L499-L509) | Use both localization hypotheses and the Alexander grading range. |

### How the proof works

The bordered model encodes each truncated rank as a cost on a sequence. A square of chain complexes compares two rows with their pointwise minimum and maximum. Summing these local moves sorts the columns. A uniform bound on the tails is needed before passing from finite sorting to the full sequences.

### Check and result

At adjacent changes $j=i+1$ the nonidentity multipliers still have disjoint supports. Each chain group sees an identity pair of parallel maps, giving the exact sequence without inverting $U$. In the resulting long exact sequence, the sum of the outer dimensions minus the middle dimension is twice the rank of the connecting map, so the sign of the cost comparison is fixed.

<a id="test-en"></a>

### Additional check

**Source lines** [148–164](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L148-L164) · [194–195](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L194-L195) · [358–364](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L364)

There are three different exteriors here. In $M(f)$ the knot $\eta$ is rationally essential, so its meridian $\mu$ is the rational longitude of its exterior. Surgery along $N\mu+\lambda$ is used there to make $f$ nonlongitudinal for $M_N$. The limit is taken instead in the exteriors in $Y(\mathbf x)$ and $Z$. Filling each of those along $\mu$ recovers a rational homology sphere. Thus the direction of the limit is nonlongitudinal in both places, and homogeneity gives $J_c(N\mu+\lambda)/N\to J_c(\mu)$ by continuity there. The completed pairing is a separate issue.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/reviews/torus-pinches-review.md#en) · 26 December 2026

**Source note.** For the output boundary count in Zemke II (9.2), the argument uses the explicit gluing and both identified tori disappear.

At [134–177](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L134-L177) substitute $(p,q)=(q_i,p_i)$ in Zemke I, p. 184. The second arrow changes the residue by $q_i$ and contributes $T^{\lfloor(j+q_i)/p_i\rfloor}$, including for negative numerators. The old monomial of bidegree $(i,j)$ becomes $U^iT^{j-i}$. Thus at $i<a$ the two cutoffs are $j-i\ge a-i$ and $j-i\le i-a$. In the closed product over degrees, at a fixed output power of $U$ the first substitution fixes the possible $u$-exponents up to a finite bound and the second bounds the $v$-exponents. The opposite one-sided bounds on the corresponding arrow coefficients leave finite sums at each fixed $T$-degree. No product of two arbitrary bilateral series is needed.

At [179–194](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L179-L194) the connected sums are taken on distinguished components of framed links in $S^3$. The two one-step inputs allow at most two consecutive arrows. The identity operation on p. 56 of Zemke II keeps exactly one order of each matching pair. This gives $V,T^{k_b}H$. Both glued tori disappear, so the proof uses the explicit closure in place of the output count printed in (9.2). Proposition 15.3 retains the right action, by $uv$ and $U$ respectively. Multiplication by $U^c$ is injective on the chain spaces. The homology of the quotient therefore counts both kernel and cokernel, yielding $ch_X+2K_c(X)$.

At [349–363](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L349-L363) the apparent continuity issue is resolved by changing the exterior. In $M(f)$ the class of $\eta$ pairs nontrivially with a rational surface, killing its meridian in the exterior. Hence $N\mu+\lambda$ is nonlongitudinal there. In the exteriors of $\eta$ in $Y$ and $Z$, filling along $\mu$ recovers rational homology spheres. These are precisely the two nonlongitudinal directions to which continuity applies after division by $N$. At [369–377](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L369-L377) the induction concerns only the removed graph manifold $B$. The knot-exterior comparisons do not settle general degree-one monotonicity.

**Sources**  [Zemke I v6, Def. 7.3, Prop. 8.8, Thm. 15.1, Props. 15.3 and 18.5, pp. 59, 76, 148, 151, 184–185](https://arxiv.org/pdf/2109.11520v6#page=59) · [Zemke II v1, Cor. 6.2, Remark 7.3, Thm. 9.4 and proof, Thm. B.1, pp. 35, 39, 55–57, 80](https://arxiv.org/pdf/2308.15658v1#page=55)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

设两个有理同调实心环面粘合得到有理同调球。若一侧是图流形，将这一侧换成子午线沿原有理纵线粘合的实心环面后，各阶归一化截断约化 Floer 秩均不增。保留侧无须是图流形。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L72) | 1 | [358–377](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L377) | 先处理纵线例外，再用图流形分解。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L87-L99) | 2 | [402–410](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L402-L410) · [434–440](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L434-L440) | 追踪配对后的直和分解，并确认结论遗忘的分次。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L107-L113) | 3 | [525–531](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L525-L531) | 分别检验 $\tau$ 的三个取值及 $U$ 在余项上的作用。 |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L489-L497) | 14 | [499–509](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L499-L509) | 同时使用两个局部化假设与 Alexander 分次区间。 |

### 证明如何推进

带边界模型把各阶截断秩编码为序列的代价。用链复形方块将两行与逐点最小、最大行比较。将局部操作叠加后得到逐列排序。从有限排序返回完整序列前必须统一控制两端。

### 复核过程与结果

即使 $j=i+1$，两处非恒等乘子的支撑仍不交。每个链群都遇到一对恒等平行箭头，不需将 $U$ 逆化就能得到正合列。相应长正合列中，两端维数和减去中间维数等于连接映射秩的两倍，从而确定比较方向。

<a id="test-zh"></a>

### 补充核查

**源码行号** [148–164](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L148-L164) · [194–195](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L194-L195) · [358–364](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L364)

这里出现三个不同的外部空间。在 $M(f)$ 中 $\eta$ 有理本质，其子午线 $\mu$ 是外部的有理纵线。在这里沿 $N\mu+\lambda$ 手术是为了使 $f$ 对 $M_N$ 成为非纵线。真正取极限的是 $\eta$ 在 $Y(\mathbf x)$ 和 $Z$ 中的外部，两者沿 $\mu$ 填充都恢复有理同调球。因此两个极限方向均为非纵线，由齐次性及该处连续性得到 $J_c(N\mu+\lambda)/N\to J_c(\mu)$。完成化配对的适用性仍应单独核验。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/reviews/torus-pinches-review.md#zh) · 2026 年 12 月 26 日

**引文说明**　Zemke II 式 (9.2) 的输出边界计数须对照显式粘合，两条参与粘合的环面均消失。

[134–177](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L134-L177) 在 Zemke I 第 184 页代入 $(p,q)=(q_i,p_i)$。第二支把余数平移 $q_i$，并乘 $T^{\lfloor(j+q_i)/p_i\rfloor}$，负分子也须向下取整。旧双次数 $(i,j)$ 的单项式变为 $U^iT^{j-i}$。在 $i<a$ 时，两种截断条件分别为 $j-i\ge a-i$ 与 $j-i\le i-a$。闭合后按次数取直积。固定输出的 $U$ 次数，第一种代换限制 $u$ 的指数，第二种限制 $v$ 的指数。对应箭头系数在另一方向有单侧界，故再固定 $T$ 次数就只剩有限项，无须将两个任意双向级数相乘。

[179–194](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L179-L194) 在 $S^3$ 的带标架链环上沿指定分量作连通和，符合原定理的环境要求。两个单步输入至多有两支连续箭头。Zemke II 第 56 页的恒等模运算对同型箭头恰保留一种次序，得到 $V,T^{k_b}H$。两条被粘的边界环面都消失，稿件用显式闭合绕开了原式 (9.2) 的输出因子计数问题。命题 15.3 保留右作用，两端分别乘 $uv$ 与 $U$。链层乘 $U^c$ 单射，商复形同调同时计核与余核，故得 $ch_X+2K_c(X)$。

[349–363](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L349-L363) 经度例外靠更换外部处理。在 $M(f)$ 中，$\eta$ 与某个有理曲面交数非零，故其子午线在外部有理同调中消失，$N\mu+\lambda$ 为非经度。在 $Y,Z$ 内分别挖去 $\eta$，沿 $\mu$ 填回均为有理同调球。除以 $N$ 后只在这两个非经度方向用连续性。[369–377](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/torus-pinches.tex#L369-L377) 树归纳只要求被替换的 $B$ 为图流形。另证的结外部比较仍未解决任意度一映射的单调性。

**原文定位**  [Zemke I v6, Def. 7.3, Prop. 8.8, Thm. 15.1, Props. 15.3 and 18.5, pp. 59, 76, 148, 151, 184–185](https://arxiv.org/pdf/2109.11520v6#page=59) · [Zemke II v1, Cor. 6.2, Remark 7.3, Thm. 9.4 and proof, Thm. B.1, pp. 35, 39, 55–57, 80](https://arxiv.org/pdf/2308.15658v1#page=55)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L583) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L586)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 17 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 17 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>75d6edeea885c4dcde0622b2ec4153f2c3e745bc70f4f21dd4e8399209cb6750</code> |
| TeX | <code>2ece2357d8eb94390eaee6140b8c840db0246767a43794cf4483757122770f97</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 21](../../1.54/reviews/ribbon-distance-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 23](../../1.49/reviews/freely-periodic-knots-review.md)
