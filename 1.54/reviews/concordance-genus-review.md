# Direct summands and genus in topological knot concordance

**17 / 30 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-17)** · [PDF](../concordance-genus.pdf) · [LaTeX](../concordance-genus.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–115](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L69-L115) · [Reduction · 约化 · 135–161](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L135-L161) · [Radicals · 根基 · 184–224](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L184-L224) · [Integral coordinates · 整坐标 · 351–415](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L351-L415)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On a free direct summand of the topological knot concordance group, concordance genus and concordance $\mathbb Z$-genus agree with the same weighted $\ell^1$ norm.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L69-L92) | 1 | [325–338](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L325-L338) | Compare the signed coordinate lower bound with the surface upper bound. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L101-L115) | 2 | [598–617](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L598-L617) | Distinguish sums over layers from bounds available one layer at a time. |
| [2.6](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L210-L222) | 5 | [223–225](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L223-L225) | Check block cancellation, the section of the forgetful map and the subquotient bound. |

### How the proof works

The splitting requires integer coordinates on the ambient group in addition to a family attaining a genus bound. A cancellation lemma for linking forms equipped with functions is crucial. An admissible subgroup of two reduced objects meets neither axis, so it is a graph. Its projections could still have radicals.

### Check and result

For an element $r$ of a projected radical, translation by its graph gives a constant increment of the function along $x+jr$. Summing over a period gives zero. As the order of $r$ is invertible in the coefficient field, the increment vanishes. The radical is then admissible and hence zero. The argument fails in matching characteristic.

<a id="test-en"></a>

### Additional check

**Source lines** [223–236](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L223-L236) · [325–338](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L325-L338) · [609–616](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L609-L616)

For a finite abelian $3$-group $A$, the number of cyclic factors is both $\dim A[3]$ and $\dim A/3A$ over $\mathbb F_3$. Use the first description for subgroups and the second for quotients. Thus a subquotient cannot increase the number of generators. In the double-cover calculation $t-1$ is invertible on the Alexander module, so imposing $t^2=1$ leaves $t=-1$. Modulo three each module generator supplies at most one dimension. With the signed block estimate this gives $2D\le d_3\le n_{\mathrm{Nak}}\le u_a\le2g_{\mathbb Z}\le2g_3$, where $d_3$ is the mod-three dimension of the branched double cover. The signature input remains essential.

### What to verify next

Check the conversion of the local coordinates into the two genus lower bounds, including the hypotheses of the norm estimate. The formulas concern the constructed summand, not arbitrary concordance classes.

Compare the cited input or precedent in [Gilmer](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L663) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

拓扑结协和群有一个自由直和因子，协和亏格和协和 $\mathbb Z$ 亏格在其上等于同一个带权 $\ell^1$ 范数。每个正整数权重都能出现无穷多次。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L69-L92) | 1 | [325–338](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L325-L338) | 比较带符号坐标下界与曲面上界。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L101-L115) | 2 | [598–617](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L598-L617) | 区分跨层总和与每次仅对一层成立的估计。 |
| [2.6](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L210-L222) | 5 | [223–225](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L223-L225) | 核对块抵消、遗忘映射的截面及子商估计。 |

### 证明如何推进

直和分裂需要定义在整个群上的整坐标，还需要构造取到亏格界的族。带函数的链接型消去引理是关键。两个约化对象的可容许子群与两轴都只交于零，故为图像，但投影限制仍可能退化。

### 复核过程与结果

对投影根基中的 $r$，用相应图像元素平移，沿 $x+jr$ 的函数增量恒定。绕一周期求和为零。由于 $r$ 的阶在系数域可逆，增量必为零，根基因而可容许，只能为零。同特征时该论证失效。

<a id="test-zh"></a>

### 补充核查

**源码行号** [223–236](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L223-L236) · [325–338](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L325-L338) · [609–616](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L609-L616)

对有限阿贝尔 $3$ 群 $A$，循环直和项数同时等于 $\mathbb F_3$ 上的 $\dim A[3]$ 与 $\dim A/3A$。对子群用前者，对商群用后者，故子商不会增加生成元数。双覆盖计算中 $t-1$ 在 Alexander 模上可逆，施加 $t^2=1$ 后只剩 $t=-1$。模三后每个模生成元最多贡献一维。结合带符号块估计得到 $2D\le d_3\le n_{\mathrm{Nak}}\le u_a\le2g_{\mathbb Z}\le2g_3$，其中 $d_3$ 为二重分支覆盖的一阶模三同调维数。这仍依赖签名估计。

### 请优先复查

请检查局部坐标如何给出两种亏格下界，尤其是范数估计的假设。公式的作用范围是所构造的直和因子。

请对照文中引用的 [Gilmer](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L663)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L648) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L652)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 19 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 19 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>b1e48dff2b85a086b8b5522cebd79af8277162542d6590c970471fe824c0ce92</code> |
| TeX | <code>82198f39af355f5f6c6694a2a3ae68485b59ffa98d009cc6b9d4a203d8dd00f0</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 16](../../2.39/reviews/quasiconformal-normal-cores-review.md) · [Next · 下一篇 · 18](ribbon-distance-review.md)
