# Conformal balancing and knot energies with great-circle critical set

**25 / 33 · K3 1.75 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-knot-energies)** · [PDF](../knot-energies.pdf) · [LaTeX](../knot-energies.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 44–87](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L44-L87) · [Convexity · 凸性 · 122–154](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L122-L154) · [Perturbation · 扰动 · 196–228](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L196-L228) · [Criticality · 临界性 · 251–288](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L251-L288)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On the round three-sphere, smooth self-repulsive energies can approximate the Möbius energy uniformly, agree with all its variations at great circles, and have only great circles as critical curves.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L44-L51) | 1 | [251–272](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L251-L272) | Check strict increase away from great circles and equality of jets on them. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L62-L68) | 2 | [122–144](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L122-L144) | Test the differential inequality and the optimal constant on round circles. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L79-L87) | 2 | [175–186](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L175-L186) | Verify existence, uniqueness and the domain of the balancing map. |

### How the proof works

The construction uses a bounded perturbation that is flat at zero curvature. Flatness gives agreement of all jets on great circles. Excluding other critical points needs a separate strict directional derivative along a conformal one-parameter subgroup.

### Check and result

For $a>0$ the second derivative of $a^2\exp(-1/(2a^2))$ is $\exp(-1/(2a^2))(2+a^{-2}+a^{-4})>0$. Together with the boost identity this gives $H''\ge3H$ for the flat functional. Even when $J_e=0$, the factor $1/(1+J_e^2)$ is one, so the derivative is positive whenever the curvature is not identically zero.

<a id="test-en"></a>

### Additional check

**Source lines** [93–100](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L93-L100) · [251–272](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L251-L272)

For a latitude $x=ce+\sqrt{1-c^2}\,y$ with $0<c<1$ and $y$ a great circle perpendicular to $e$, arclength differentiation gives $K=c^2/(1-c^2)$ and $u=z=c$. Thus $J_e=Lc[2(1+K)F'(K)-F(K)]$ for length $L$. The bracket equals $e^{-1/K}(3K^2+6K+2)$ and is positive. This tests the sign of the perturbation using an explicit family. At $c=0$ all derivatives of the extension of $F$ vanish. The prescribed boost used to test criticality is distinct from a gradient flow of the energy.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/reviews/knot-energies-review.md#en) · 26 December 2026

At [127–153](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L127-L153) the power integrand needs only two derivatives for $p\ge2$. For the smooth perturbation put $K=|k|^2$. Every derivative of $K^2e^{-1/K}$ for $K>0$ is an exponential times a Laurent polynomial and tends to zero at $0$. The radial derivative of $G$ equals $(3+2/|v|^2)G$ away from zero and extends by zero. Convexity and $W''=W$ give the factor three without differentiating $|k|$ at a zero.

FHW treat Euclidean curves, with a loss of four if the image passes through infinity. At [204–248](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L204-L248) the compact chord calculation has no such end. The opposite corrections in $1/A_++1/A_-$ cancel, giving $2L/\eta-4+O(\eta)$ after integration. At [252–275](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L252-L275) the perturbation uses $k\cdot e$ and $x\cdot e$. Reparametrization, orientation reversal and orthogonal transformations fixing $e$ preserve it. Sending $e$ to $-e$ negates it. The boost derivative is positive off great circles, where all perturbation jets vanish. In fact [281–285](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L281-L285) gives $E(G_{-t})<4<E(G_t)$ for $t>0$. A negative gradient trajectory from the lower value cannot end at a great circle, nor can a positive gradient trajectory from the higher value. Part (b) remains open for a different functional.

**Sources**  [Freedman–He–Wang, Thm. 2.1(i)–(ii), scan p. 11](https://www.math.stonybrook.edu/~bishop/classes/math638.F20/Freedman-Mobius-energy.pdf#page=11)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在圆三维球面上构造仅以大圆为临界曲线的光滑自排斥结能量。它们可以一致任意逼近 Möbius 能量，并在每个大圆处保持所有阶变分。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L44-L51) | 1 | [251–272](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L251-L272) | 核对大圆以外的严格递增性和大圆上的各阶导数。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L62-L68) | 2 | [122–144](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L122-L144) | 以圆检验微分不等式及最优常数。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L79-L87) | 2 | [175–186](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L175-L186) | 核对平衡映射的存在性、唯一性和定义域。 |

### 证明如何推进

扰动有界，并在曲率为零处平坦。这保证两种能量在大圆处的全部阶变分相同。排除其他临界点还需沿一个共形单参数子群证明严格的方向导数估计。

### 复核过程与结果

当 $a>0$ 时，$a^2\exp(-1/(2a^2))$ 的二阶导为 $\exp(-1/(2a^2))(2+a^{-2}+a^{-4})>0$。结合共形流的恒等式，平坦泛函满足 $H''\ge3H$。即使 $J_e=0$，因子 $1/(1+J_e^2)$ 仍为一，曲率不恒为零时方向导数仍严格为正。

<a id="test-zh"></a>

### 补充核查

**源码行号** [93–100](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L93-L100) · [251–272](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L251-L272)

取纬圆 $x=ce+\sqrt{1-c^2}\,y$，其中 $0<c<1$，$y$ 是垂直于 $e$ 的大圆。对弧长求导得 $K=c^2/(1-c^2)$、$u=z=c$。设曲线长为 $L$，则 $J_e=Lc[2(1+K)F'(K)-F(K)]$，方括号内恰为正数 $e^{-1/K}(3K^2+6K+2)$。这个显式族检验了扰动符号。$c=0$ 时延拓后的 $F$ 各阶导数皆为零。检验临界性所用的指定共形流与能量本身的梯度流须分清。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/reviews/knot-energies-review.md#zh) · 2026 年 12 月 26 日

[127–153](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L127-L153) 幂函数估计在 $p\ge2$ 时只需二阶可微。光滑扰动用 $K=|k|^2$。在 $K>0$ 处，$K^2e^{-1/K}$ 的每阶导数都是指数函数乘 Laurent 多项式，在零点极限全为零。$G$ 的径向导数在非零处为 $(3+2/|v|^2)G$，在零点延拓为零。用凸性和 $W''=W$ 得系数三，无须在零点直接微分 $|k|$。

FHW 讨论欧氏曲线，像通过无穷远点时能量减四。[204–248](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L204-L248) 的紧球面弦长论证没有这一端。$1/A_++1/A_-$ 的两个修正项相消，积分为 $2L/\eta-4+O(\eta)$。[252–275](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L252-L275) 用到 $k\cdot e$ 与 $x\cdot e$。重参数化、曲线反向和固定 $e$ 的正交变换保留扰动，把 $e$ 变到 $-e$ 则改变扰动符号。沿选定共形流的导数在非大圆上为正，大圆上扰动的全部阶导数消失。进一步由 [281–285](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.75/knot-energies.tex#L281-L285) 得 $t>0$ 时 $E(G_{-t})<4<E(G_t)$。由能量单调性，低值一侧的负梯度轨迹和高值一侧的正梯度轨迹均不能收敛到大圆。另选泛函的第 (b) 问仍开放。

**原文定位**  [Freedman–He–Wang, Thm. 2.1(i)–(ii), scan p. 11](https://www.math.stonybrook.edu/~bishop/classes/math638.F20/Freedman-Mobius-energy.pdf#page=11)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L307) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L310)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 7 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 7 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>9b86549d45890c64af42eeb13fdf1f3beff9287c0adc7980ffa26f5c3748ab30</code> |
| TeX | <code>8206ed6adb48429294b3f9571a2c456e2a2202939606436d30943c25eb5ea2af</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 24](../../1.85/reviews/montesinos-rotation-arcs-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 26](../../2.44/reviews/abelian-covers-review.md)
