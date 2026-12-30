# Ribbon distance and Seifert forms

**21 / 33 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-ribbon-distance)** · [PDF](../ribbon-distance.pdf) · [LaTeX](../ribbon-distance.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/reviews/ribbon-distance-review.md#en) · 26 December 2026

**Source note.** The opening display of Ozsváth–Szabó v4, Theorem 7.1, repeats the first input. The component formula resolves it.

At [340–369](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L340-L369) the opening displays of Ozsváth–Szabó 7.1 in v4 repeat the first input in the second tensor factor. The subsequent summand formula and proof specify the two different knots. Proposition 3.7 states a hat duality. Its reversed diagram with fixed basepoints transposes disk counts and preserves their multiplicities, giving the needed duality on the free associated graded complex. For $\partial x=U^ny$ with degrees $e-n,e$, the dual differential runs from degree $-e$ to a generator of degree $n-e$. Reversing knot and Seifert surface together introduces no additional Alexander shift by Proposition 3.9 and p. 62.

At [478–538](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L478-L538) Petkova's grading correction vanishes for $n=\tau=0$. For $p=2$ one square has twelve generators. In the order $A_1,\ldots,A_4,E_1^1,\ldots,E_1^4,G_1^1,\ldots,G_1^4$ the first column is $G_1^4+UE_1^2+U^2A_2$. Its second differential vanishes in characteristic two. Independent Smith reduction over $\mathbb F_2[U]$ gives nonzero entries $1,1,U,U,U^2,U^2$. The long terminal degrees are $-2t,1-2t$ for $t=\pm1$. The positive list is $-2,-1,2,3$ and the dual list $-1,0,3,4$.

At [757–790](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L757-L790) the two alternating run lists each contain one copy of each length from one to $p$ for $k=1$. Hence $N_{p-1}(B_{p,1})=3^2$. At [864–909](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L864-L909) an upper set contains a common upper bound of each pair, so intrinsic distances are finite. From every center successive additions remain in the set, and the factors $9^a$ distinguish the terms even for unrestricted paths. Every radius $p$ ball therefore has countably infinitely many children in either metric. Labeling the basepoint branch by zero realizes all finite-support sequences. A finite partial isometry extends by matching children inside one ball and fixing its exterior. This proves equal isometry types without pointwise equality of the two distances.

**Sources**  [Ozsváth–Szabó v4, Props. 3.7, 3.9, pp. 18–20, p. 62](https://arxiv.org/pdf/math/0209056v4#page=18) · [Thm. 7.1 and proof, pp. 43–44](https://arxiv.org/pdf/math/0209056v4#page=43) · [Petkova, §5, pp. 396–397, 403](https://ems.press/content/serial-article-files/36782#page=20) · [Juhász–Miller–Zemke, Prop. 4.1, proof of Lemma 5.1, §§4–6](https://arxiv.org/pdf/1904.02735#page=10)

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

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/reviews/ribbon-distance-review.md#zh) · 2026 年 12 月 26 日

**引文说明**　Ozsváth–Szabó 第四版定理 7.1 开头重复第一输入，按分量公式辨明。

[340–369](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L340-L369) Ozsváth–Szabó 第四版定理 7.1 开头几个公式的第二个张量因子重复写了第一个输入。紧随的分量公式和证明明确使用两个不同的结。命题 3.7 陈述帽型对偶，证明中固定基点、反转图面使盘计数转置，基点重数保持，故可在所需的伴随分次自由复形上逐项对偶。若 $\partial x=U^ny$，两生成元次数为 $e-n,e$，则对偶微分从次数 $-e$ 指向次数 $n-e$ 的生成元。由命题 3.9 和第 62 页，同时反转结与 Seifert 面不再产生 Alexander 位移。

[478–538](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L478-L538) 当 $n=\tau=0$，Petkova 的绝对分次修正为零。$p=2$ 时每个方块有十二个生成元，依次为 $A_1,\ldots,A_4,E_1^1,\ldots,E_1^4,G_1^1,\ldots,G_1^4$，微分首列为 $G_1^4+UE_1^2+U^2A_2$，再次微分在特征二为零。独立在 $\mathbb F_2[U]$ 上求 Smith 标准形，非零项为 $1,1,U,U,U^2,U^2$。两长对的终点次数为 $-2t,1-2t$，代入 $t=\pm1$ 得正侧 $-2,-1,2,3$，对偶侧 $-1,0,3,4$。

[757–790](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L757-L790) 当 $k=1$，交替的两列游程长度均从一到 $p$ 各一次，故 $N_{p-1}(B_{p,1})=3^2$。[864–909](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-distance.tex#L864-L909) 上集中任意两点有共同上界，内在距离有限。从任一中心逐次加和都留在上集内，因子 $9^a$ 连允许任意路径时也能区分各项。两种度量下每个半径 $p$ 球都有可数无穷多个子球。基点分支标零可实现每个有限支撑序列。对有限部分等距映射，在一个大球内逐层延拓子球配对，球外取恒等即可。两种度量的等距类型相同，未主张逐对距离相等。

**原文定位**  [Ozsváth–Szabó v4, Props. 3.7, 3.9, pp. 18–20, p. 62](https://arxiv.org/pdf/math/0209056v4#page=18) · [Thm. 7.1 and proof, pp. 43–44](https://arxiv.org/pdf/math/0209056v4#page=43) · [Petkova, §5, pp. 396–397, 403](https://ems.press/content/serial-article-files/36782#page=20) · [Juhász–Miller–Zemke, Prop. 4.1, proof of Lemma 5.1, §§4–6](https://arxiv.org/pdf/1904.02735#page=10)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L929) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-distance.tex#L935)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 12 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 12 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>d17b9478f479c3c76e2cd2679ecfa40339ac216fa222905b6adaf11e67a38cd0</code> |
| TeX | <code>c62e8fba615b51d6cf22fe189f6e53fda657416a6f19e3847f3fa6123707bde4</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 20](../../1.54/reviews/concordance-genus-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 22](../../3.62/reviews/torus-pinches-review.md)
