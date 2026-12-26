# Integral S-equivalence of freely periodic knots in a fixed quotient class

**14 / 24 · K3 1.49 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-14)** · [PDF](freely-periodic-knots.pdf) · [LaTeX](freely-periodic-knots.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 89–146](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L89-L146) · [Surgery · 手术 · 234–347](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L234-L347) · [Transfer · 转移 · 572–657](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L572-L657) · [Lift pairing · 提升配对 · 660–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L660-L674)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Fix a free cyclic action on the three-sphere and a generator in the homology of its quotient. Connected lifts of knots in that class realize every algebraic concordance class exactly when the group order is odd.

### How the proof works

For order $2m+1$, transfer produces $m+1$ positive copies and $m$ inverse copies at the level of integral S-equivalence. Their algebraic concordance difference is one copy. The geometric surgery step must keep the quotient class fixed. The even-order obstruction is separate.

### Check and result

The change-of-basis matrix has determinant $S$, possibly a nonunit. Cancel $S^{2n}$ first in the determinant identity. Only then use the matrix in the localization. Since $\Delta_J(1)=1$, the relation $\Delta_J(s)=1+(s-1)h(s)$ makes $-h(s)$ an inverse to $s-1$ on a module annihilated by $\Delta_J(s)$. This justifies descent on the indicated cokernels.

### What to verify next

Check the linking signs in the surgery formula and the lift of each attaching circle. The algebraic statement gives neither ordinary smooth sliceness nor an equivariant slice disk.

Compare the cited input or precedent in [Bayer-Fluckiger–Lenstra](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L947) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

固定三维球面的自由循环作用及商空间一阶同调的一个生成元。代表此类的商结的连通提升能实现全部代数协和类，当且仅当作用阶为奇数。

### 证明如何推进

作用阶为 $2m+1$ 时，转移在整 S 等价层面产生 $m+1$ 份正项和 $m$ 份逆项，代数协和中净增一份。几何手术还必须保持指定商类。偶数阶的障碍另证。

### 复核过程与结果

换基矩阵行列式 $S$ 未必是单位。应先在行列式等式中消去 $S^{2n}$，再在局部化环使用该矩阵。由 $\Delta_J(1)=1$，可写 $\Delta_J(s)=1+(s-1)h(s)$。在被 $\Delta_J(s)$ 零化的模上，$-h(s)$ 已是 $s-1$ 的逆，故能回到所需的整余核。

### 请优先复查

请核对手术公式中的链接数符号和逐条附着圈的提升。本篇代数结论不能推出普通光滑切片性或等变切片盘的存在。

请对照文中引用的 [Bayer-Fluckiger–Lenstra](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L947)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L938) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L946)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 12 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 12 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>9b7fa4d2d5351b2827d69fbf1d4894af70eff36728c805f433c79beca41d9e94</code> |
| TeX | <code>c00190de7ef5cd7a70761dd30669719605ff644297a35cead9424caab685544a</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 13](../3.62/torus-pinches-review.md) · [Next · 下一篇 · 15](../1.85/montesinos-rotation-arcs-review.md)
