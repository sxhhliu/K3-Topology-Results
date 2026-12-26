# Ribbon distance and Seifert forms

**12 / 24 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-12)** · [PDF](../ribbon-distance.pdf) · [LaTeX](../ribbon-distance.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 93–198](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L93-L198) · [Tensor product · 张量积 · 280–369](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L280-L369) · [Cables · 卫星构造 · 464–538](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L464-L538) · [Upper sets · 上集 · 864–928](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L864-L928)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Every nonempty upper set in a smooth concordance class has the same countable universal homogeneous integer ultrametric. Finite integer ultrametrics occur on antichains with identical Seifert matrices.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L93-L122) | 1 | [681–741](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L681-L741) | Check that every pair has both a realizing path and a matching obstruction. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L166-L179) | 2 | [793–862](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L793-L862) | Check order reflection as well as the upper and lower distance estimates. |
| [1.4](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L188-L198) | 3 | [866–909](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L866-L909) | Check countable branching at every scale and surjectivity of the coding. |

### How the proof works

A connected summand common to two knots can mask a difference if one only records the longest torsion bar. The argument uses a family of Laurent polynomials indexed by the cutoff. Multiplicativity and cancellation at every cutoff recover the graded data needed for the lower bound.

### Check and result

Tensoring two elementary pairs of lengths $n\le\ell$ gives two bars of length $n$ after a basis change. Their terminal degrees are $e+e'$ and $e+e'-\ell$. For cutoff $d<n$ the contribution is $z^{e+e'}(1+z^{-n})(1+z^{-\ell})$. Both bars disappear for $d\ge n$. Omitting the second bar would destroy the product formula.

<a id="test-en"></a>

### Additional check

**Source lines** [494–537](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L494-L537) · [875–909](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L875-L909)

At $p=2$ the range $1\le i\le p-2$ is empty. After the unit pairs are removed, $A_4,\gamma$ start two length-two pairs and $E_1^1,E_1^3$ start two length-one pairs, accounting for $3p-2=4$ pairs. At the two levels the long generators have degrees $-2,-1,2,3$. The dual degrees $2-e$ sort to $-1,0,3,4$, agreeing with the shift by one. Separately, each addition of $B_{p,1}$ stays in the upper set and multiplies $N_{p-1}$ by nine. This gives distinct subballs at every scale if the path obstruction applies in the full class.

### What to verify next

Check the mirror grading conventions, the small cable calculation at $p=2$, and the extension from finite patterns to every nonempty upper set. A finite antichain realization alone does not imply homogeneity.

Compare the cited input or precedent in [Ozsváth–Szabó](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L980) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在一个光滑结协和类中，每个非空上集配上带状距离，都等距于同一个可数普适齐性整数超度量空间。任意有限整数超度量还能由具有相同 Seifert 矩阵的反链实现。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L93-L122) | 1 | [681–741](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L681-L741) | 逐对配齐实现距离的路径与相应障碍。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L166-L179) | 2 | [793–862](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L793-L862) | 除距离上下界外还要验证像中的序关系能推出原序关系。 |
| [1.4](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L188-L198) | 3 | [866–909](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L866-L909) | 逐尺度核对可数无穷分支与编码满射性。 |

### 证明如何推进

两结若有共同连和项，仅看最长挠条会遮住差异。证明使用按截断阶编号的一族 Laurent 多项式，逐阶运用乘法性和消去律，再恢复下界所需的分次数据。

### 复核过程与结果

两个长度为 $n\le\ell$ 的基本对作张量积，换基后得到两条长度为 $n$ 的条，终点次数为 $e+e'$ 与 $e+e'-\ell$。当 $d<n$ 时贡献为 $z^{e+e'}(1+z^{-n})(1+z^{-\ell})$。当 $d\ge n$ 时两条都消失。漏掉第二条会破坏乘法公式。

<a id="test-zh"></a>

### 补充核查

**源码行号** [494–537](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L494-L537) · [875–909](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L875-L909)

取 $p=2$ 时 $1\le i\le p-2$ 为空。消去单位对后，$A_4,\gamma$ 给两对长度二的链，$E_1^1,E_1^3$ 给两对长度一的链，共 $3p-2=4$ 对。两层中长链生成元的次数为 $-2,-1,2,3$，对偶取 $2-e$ 后按序为 $-1,0,3,4$，与整体平移一格一致。另在上集中每次添加 $B_{p,1}$ 仍留在上集且使 $N_{p-1}$ 乘九。只要路径障碍对整个类有效，这就给出每个尺度上互异的子球。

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

[Previous · 上一篇 · 11](concordance-genus-review.md) · [Next · 下一篇 · 13](../../3.62/reviews/torus-pinches-review.md)
