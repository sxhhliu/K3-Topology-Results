# A finite set of Dehn fillings determines ungraded Heegaard Floer homology

**11 / 30 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-11)** · [PDF](../finite-dehn-fillings.pdf) · [LaTeX](../finite-dehn-fillings.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 67–95](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L67-L95) · [Longitude · 经度 · 179–222](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L179-L222) · [Common fan · 共同扇 · 223–280](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L223-L280) · [Finite tests · 有限判据 · 281–335](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L281-L335)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. [Partial Lean verification](../lean/README.md#fillings) covers selected steps only. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For a rational homology solid torus, finitely many fillings determine the ungraded $HF^-$ modules over $\mathbb F_2[U]$, summed over all spin-c structures, for every rational homology sphere filling. One finite fan controls all truncation orders.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L67-L69) | 1 | [267–279](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L267-L279) | Recover block multiplicities by finite differences on the same cones. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L83-L95) | 2 | [243–265](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L243-L265) · [267–279](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L267-L279) | Bound both coordinates of possible breaks and rule out a longer unseen block. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L109-L115) | 2 | [188–204](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L188-L204) · [225–234](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L225-L234) | Check both limiting slopes before claiming a homogeneous seminorm. |

### How the proof works

Each cyclic block of length $\ell$ contributes $\min(c,\ell)$ at truncation $c$. The first difference counts blocks of length at least $c$. Subtracting the next difference recovers the multiplicity at $c$. This reconstruction requires a common list of slopes for all orders.

### Check and result

For adjacent integral affine pieces meeting at a reduced fraction $q/p$, the crossing equation forces $p$ to divide the slope jump. Thus $p\le 2S$. The intercept estimate gives $\lvert q\rvert\le 2B+Th$. For $c>T$ use $g_c\ge g_T$ with unchanged tail slope. If $S=0$ use the separate direct-sum formula.

<a id="test-en"></a>

### Additional check

**Source lines** [181–204](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L181-L204)

Work over $\mathbb F_2[t,t^{-1}]$ and multiply the free chain complex by $a=t^n-1$. In total homology each free generator contributes $n$ through the cokernel alone. A torsion block with invariant factor $P$ contributes $\deg\gcd(P,a)$ in the kernel and again in the cokernel. For $P=(t+1)^3$ the two contributions together are $4,2,6$ at $n=2,3,4$. This checks the factor two even for repeated roots. Applying the result to fillings still requires the correct cyclic coefficient system in the triangle.

### What to verify next

Audit the exact triangle with cyclic coefficients and the generic local system at the rational longitude. Ordinary longitude rank cannot replace the twisted block data. Absolute gradings are not recovered.

Compare the cited input or precedent in [Nahm](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L346) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明。已有[局部 Lean 形式化](../lean/README.md#fillings)，尚未覆盖全文。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对有理同调实心环面，有限个填充决定所有有理同调球填充的无分次 $HF^-$ 模。系数环为 $\mathbb F_2[U]$，对全部 spin-c 结构求直和。同一个有限扇控制所有截断阶。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L67-L69) | 1 | [267–279](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L267-L279) | 在同一组锥上用有限差分恢复块重数。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L83-L95) | 2 | [243–265](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L243-L265) · [267–279](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L267-L279) | 控制折点的两个坐标，排除未观测到的更长块。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L109-L115) | 2 | [188–204](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L188-L204) · [225–234](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L225-L234) | 先核对两个极限斜率，再确认齐次半范数。 |

### 证明如何推进

长度为 $\ell$ 的循环块在阶 $c$ 的贡献为 $\min(c,\ell)$。一阶差分数出长度至少为 $c$ 的块，再减去下一阶差分就得到恰长 $c$ 的重数。关键是所有截断阶共用有限斜率清单。

### 复核过程与结果

整系数仿射片在既约分数 $q/p$ 相接，交点方程使分母整除斜率跳跃，故 $p\le2S$。截距估计给 $\lvert q\rvert\le2B+Th$。当 $c>T$ 时，$g_c\ge g_T$ 且尾部斜率不变。若 $S=0$，须改用单独的直和公式。

<a id="test-zh"></a>

### 补充核查

**源码行号** [181–204](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L181-L204)

在 $\mathbb F_2[t,t^{-1}]$ 上用 $a=t^n-1$ 乘自由链复形。对总同调，自由生成元只在余核中贡献 $n$，不变因子为 $P$ 的挠块在核和余核中各贡献 $\deg\gcd(P,a)$。取 $P=(t+1)^3$，当 $n=2,3,4$ 时总贡献分别为 $4,2,6$。这检验了重根情形下的因子二。用于填充时，还须核准手术三角形的循环系数系统。

### 请优先复查

请核对循环系数正合三角和有理经度处的一般局部系统。普通经度秩不能代替扭系数块数据，重建也不包含绝对分次。

请对照文中引用的 [Nahm](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L346)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L336) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L339)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 9 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 9 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>a96165a76041f2aefab85e812daefd3146b36b561036a18440cf78ad6729eb65</code> |
| TeX | <code>543ced148a3dfc05ffb205c175cbcdc92f49703bfdb628ab92fc7cb6aafbcdec</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 10](../../1.18/reviews/meridional-subgroups-review.md) · [Next · 下一篇 · 12](seifert-degree-bounds-review.md)
