# Ribbon distance and Seifert forms

**12 / 24 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-12)** · [PDF](ribbon-distance.pdf) · [LaTeX](ribbon-distance.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 93–198](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L93-L198) · [Tensor product · 张量积 · 280–369](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L280-L369) · [Cables · 卫星构造 · 464–538](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L464-L538) · [Upper sets · 上集 · 864–928](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L864-L928)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Every nonempty upper set in a smooth concordance class has the same countable universal homogeneous integer ultrametric. Finite integer ultrametrics occur on antichains with identical Seifert matrices.

### How the proof works

A connected summand common to two knots can mask a difference if one only records the longest torsion bar. The argument uses a family of Laurent polynomials indexed by the cutoff. Multiplicativity and cancellation at every cutoff recover the graded data needed for the lower bound.

### Check and result

Tensoring two elementary pairs of lengths $n\le\ell$ gives two bars of length $n$ after a basis change. Their terminal degrees are $e+e'$ and $e+e'-\ell$. For cutoff $d<n$ the contribution is $z^{e+e'}(1+z^{-n})(1+z^{-\ell})$. Both bars disappear for $d\ge n$. Omitting the second bar would destroy the product formula.

### What to verify next

Check the mirror grading conventions, the small cable calculation at $p=2$, and the extension from finite patterns to every nonempty upper set. A finite antichain realization alone does not imply homogeneity.

Compare the cited input or precedent in [Ozsváth–Szabó](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L980) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在一个光滑结协和类中，每个非空上集配上带状距离，都等距于同一个可数普适齐性整数超度量空间。任意有限整数超度量还能由具有相同 Seifert 矩阵的反链实现。

### 证明如何推进

两结若有共同连和项，仅看最长挠条会遮住差异。证明使用按截断阶编号的一族 Laurent 多项式，逐阶运用乘法性和消去律，再恢复下界所需的分次数据。

### 复核过程与结果

两个长度为 $n\le\ell$ 的基本对作张量积，换基后得到两条长度为 $n$ 的条，终点次数为 $e+e'$ 与 $e+e'-\ell$。当 $d<n$ 时贡献为 $z^{e+e'}(1+z^{-n})(1+z^{-\ell})$。当 $d\ge n$ 时两条都消失。漏掉第二条会破坏乘法公式。

### 请优先复查

请核对镜像分次约定、$p=2$ 的小参数计算和从有限模式推广到每个非空上集的步骤。仅有有限反链实现尚不能推出齐性。

请对照文中引用的 [Ozsváth–Szabó](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L980)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L929) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L935)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 12 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 12 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>d17b9478f479c3c76e2cd2679ecfa40339ac216fa222905b6adaf11e67a38cd0</code> |
| TeX | <code>c62e8fba615b51d6cf22fe189f6e53fda657416a6f19e3847f3fa6123707bde4</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 11](../1.54/concordance-genus-review.md) · [Next · 下一篇 · 13](../3.62/torus-pinches-review.md)
