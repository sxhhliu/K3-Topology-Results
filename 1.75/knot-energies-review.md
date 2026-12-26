# Conformal balancing and knot energies with great-circle critical set

**16 / 24 · K3 1.75 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-16)** · [PDF](knot-energies.pdf) · [LaTeX](knot-energies.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 44–87](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L44-L87) · [Convexity · 凸性 · 122–154](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L122-L154) · [Perturbation · 扰动 · 196–228](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L196-L228) · [Criticality · 临界性 · 251–288](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L251-L288)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On the round three-sphere, smooth self-repulsive energies can approximate the Möbius energy uniformly, agree with all its variations at great circles, and have only great circles as critical curves.

### How the proof works

The construction uses a bounded perturbation that is flat at zero curvature. Flatness gives agreement of all jets on great circles. Excluding other critical points needs a separate strict directional derivative along a conformal one-parameter subgroup.

### Check and result

For $a>0$ the second derivative of $a^2\exp(-1/(2a^2))$ is $\exp(-1/(2a^2))(2+a^{-2}+a^{-4})>0$. Together with the boost identity this gives $H''\ge3H$ for the flat functional. Even when $J_e=0$, the factor $1/(1+J_e^2)$ is one, so the derivative is positive whenever the curvature is not identically zero.

### What to verify next

Check smooth dependence at curvature zeros and the symmetry retained after choosing the direction. The critical-point statement does not imply convergence of a negative gradient flow to great circles.

Compare the cited input or precedent in [Freedman–He–Wang](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L319) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在圆三维球面上构造仅以大圆为临界曲线的光滑自排斥结能量。它们可以一致任意逼近 Möbius 能量，并在每个大圆处保持所有阶变分。

### 证明如何推进

扰动有界，并在曲率为零处平坦。这保证两种能量在大圆处的全部阶变分相同。排除其他临界点还需沿一个共形单参数子群证明严格的方向导数估计。

### 复核过程与结果

当 $a>0$ 时，$a^2\exp(-1/(2a^2))$ 的二阶导为 $\exp(-1/(2a^2))(2+a^{-2}+a^{-4})>0$。结合共形流的恒等式，平坦泛函满足 $H''\ge3H$。即使 $J_e=0$，因子 $1/(1+J_e^2)$ 仍为一，曲率不恒为零时方向导数仍严格为正。

### 请优先复查

请检查曲率零点处的光滑依赖和选定方向后保留的对称性。临界点分类不能推出负梯度流收敛到大圆。

请对照文中引用的 [Freedman–He–Wang](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L319)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L307) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.75/knot-energies.tex#L310)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 7 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 7 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>9b86549d45890c64af42eeb13fdf1f3beff9287c0adc7980ffa26f5c3748ab30</code> |
| TeX | <code>8206ed6adb48429294b3f9571a2c456e2a2202939606436d30943c25eb5ea2af</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 15](../1.85/montesinos-rotation-arcs-review.md) · [Next · 下一篇 · 17](../2.44/abelian-covers-review.md)
