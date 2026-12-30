# A finite set of Dehn fillings determines ungraded Heegaard Floer homology

**14 / 33 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-finite-dehn-fillings)** · [PDF](../finite-dehn-fillings.pdf) · [LaTeX](../finite-dehn-fillings.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

Work over $\mathbb F_2[t,t^{-1}]$ and multiply the free chain complex by $a=t^n-1$. In total homology each free generator contributes $n$ through the cokernel alone. A torsion block with invariant factor $P$ contributes $\deg\gcd(P,a)$ in the kernel and again in the cokernel. For $P=(t+1)^3$ the two contributions together are $4,2,6$ at $n=2,3,4$. This checks the factor two even for repeated roots. The follow-up identifies the required cyclic coefficient system in the triangle.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/reviews/finite-dehn-fillings-review.md#en) · 26 December 2026

**Source note.** The two surgery formulations at line 155 should be distinguished.

At [154–166](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L154-L166) take Nahm's meridian $v$, framing $-x$ and $(p,q)=(n,1)$, interchanging the outer slopes if needed. The surgeries are $M(x),M(nv-x)$ and the third term uses the core class on $M(v)$. Nahm allows a knot in any closed oriented target. Clarify the antecedent of “that formulation” in line 155. The framed-link presentation belongs to Manolescu–Ozsváth and is unnecessary for applying Nahm. Their p. 129 gives the exponent $n_w-n_z$. When $H^1=0$ the twist is trivial even for a torsion core. The snake lemma at [131–151](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L131-L151) avoids exactness assumptions on tensor reduction.

At [181–203](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L181-L203) mixed signs on a generator of the periodic domains bound its coefficient for fixed ends and $n_w<c$. Each Laurent torsion factor $P$ contributes $\deg\gcd(P,t^n-1)$ twice, from kernel and cokernel. This counts repeated factors. The ordinary specialization can exceed the generic dimension.

At [207–220](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L207-L220) the nontorsion case is bounded by twice the ordinary plus dimension. In a torsion structure the fully twisted infinity action is trivial, while the core sends a generator to $t^d$ with $d\ne0$. Inverting $t^d-1$ kills infinity homology. Bounded truncations exclude a free completed summand, giving $R_c=2\sum_i\min(c,\ell_i)$. No absolute grading or independent verification of the analytic triangle proof is supplied.

**Sources**  [Nahm, Thm. 1.1(1), p. 3, §3.4 (3.6), p. 17](https://arxiv.org/pdf/2601.06654v1#page=3) · [Manolescu–Ozsváth, §11.3, Props. 11.5–11.6, pp. 128–131](https://arxiv.org/pdf/1011.1317#page=129) · [Ozsváth–Szabó, Thms. 5.2, 10.12, pp. 25, 78](https://arxiv.org/pdf/math/0105202#page=78) · [Ozsváth–Szabó, Remark 4.11, Lemma 5.4, pp. 38, 45](https://arxiv.org/pdf/math/0101206#page=38)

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

在 $\mathbb F_2[t,t^{-1}]$ 上用 $a=t^n-1$ 乘自由链复形。对总同调，自由生成元只在余核中贡献 $n$，不变因子为 $P$ 的挠块在核和余核中各贡献 $\deg\gcd(P,a)$。取 $P=(t+1)^3$，当 $n=2,3,4$ 时总贡献分别为 $4,2,6$。这检验了重根情形下的因子二。应用于填充所需的循环系数系统见下文复审。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/reviews/finite-dehn-fillings-review.md#zh) · 2026 年 12 月 26 日

**引文说明**　建议区分第 155 行两种手术表述的出处。

[154–166](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L154-L166) 在 Nahm 定理中取子午线 $v$、标架 $-x$、$(p,q)=(n,1)$，必要时交换外侧斜率。两手术为 $M(x),M(nv-x)$，第三项按 $M(v)$ 的芯结类扭曲。Nahm 允许任意闭定向目标。第 155 行的指代宜修明。Nahm 不需要链环呈示，整同调球内的带标架链环表述属于 Manolescu–Ozsváth，后者第129页给出指数 $n_w-n_z$。当 $H^1=0$ 时芯结有挠也不妨碍扭曲平凡。[131–151](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L131-L151) 用蛇引理，无须假设张量约化保持正合。

[181–203](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L181-L203) 周期域生成元有正负两种系数，固定端点且 $n_w<c$ 即限制其倍数。每个 Laurent 挠因子 $P$ 的核与余核各贡献 $\deg\gcd(P,t^n-1)$，重根按重数计算。普通特化维数可以严格增大。

[207–220](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.62/finite-dehn-fillings.tex#L207-L220) 非挠结构由普通加型维数的两倍控制。挠结构的全扭无穷型群环作用平凡，芯结却把生成元送到 $t^d$，$d\ne0$。逆转 $t^d-1$ 即消去无穷型同调。截断维数有界排除完备同调的自由项，得 $R_c=2\sum_i\min(c,\ell_i)$。未恢复绝对分次，未独立重证手术三角的分析部分。

**原文定位**  [Nahm, Thm. 1.1(1), p. 3, §3.4 (3.6), p. 17](https://arxiv.org/pdf/2601.06654v1#page=3) · [Manolescu–Ozsváth, §11.3, Props. 11.5–11.6, pp. 128–131](https://arxiv.org/pdf/1011.1317#page=129) · [Ozsváth–Szabó, Thms. 5.2, 10.12, pp. 25, 78](https://arxiv.org/pdf/math/0105202#page=78) · [Ozsváth–Szabó, Remark 4.11, Lemma 5.4, pp. 38, 45](https://arxiv.org/pdf/math/0101206#page=38)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L336) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L339)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 9 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 9 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>a96165a76041f2aefab85e812daefd3146b36b561036a18440cf78ad6729eb65</code> |
| TeX | <code>543ced148a3dfc05ffb205c175cbcdc92f49703bfdb628ab92fc7cb6aafbcdec</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 13](../../1.18/reviews/meridional-subgroups-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 15](../../3.62/reviews/seifert-degree-bounds-review.md)
