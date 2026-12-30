# Direct summands and genus in topological knot concordance

**20 / 33 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-concordance-genus)** · [PDF](../concordance-genus.pdf) · [LaTeX](../concordance-genus.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/reviews/concordance-genus-review.md#en) · 26 December 2026

At [129–142](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L129-L142) Gilmer records the earlier Casson–Gordon triples and metabolizer condition. The equivariant reduction and weighted generator bound in [210–224](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L210-L224) need their own proof. For the double cover use the original Casson–Gordon conclusion retained in the correction on p. 511 of Cochran–Orr–Teichner. No uniform Seifert metabolizer across covers is needed. At [230–236](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L230-L236) and [325–337](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L325-L337) specialization at $t=-1$ modulo three gives $2D\le n_{\mathrm{Nak}}(Z)\le u_a(Z)\le 2g_{\mathbb Z}(Z)\le2g_3(Z)$, writing $n_{\mathrm{Nak}}$ for the Alexander generator number. The connected sum surface has genus $D$. Arbitrary signs are allowed here.

At [363–406](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L363-L406) the degree $3s$ is a prime power. Framed embedded duals lifting to the second derived cover satisfy Miller–Powell's geometric hypothesis by the proof of COT 8.8. Choose one invariant metabolizer before the nontrivial character of 5-power order. The coefficient enlargement may depend on that character. Localizing makes $u-1$ invertible, so filling preserves length. The self-conjugate prime stays irreducible after enlargement, forcing even valuation of a norm. The trivial character is treated separately by restriction of scalars. At [409–415](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L409-L415) and [598–616](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L598-L616) the two distinct block types cost $4sW_s$ together. Coprimality gives $2g_3(Z)\ge\sum_s4sW_s$, while $4sW_s\le2s n_{\mathrm{Nak}}(Z)$ gives only $g_{\mathbb Z}(Z)\ge\max_s W_s$ under changes by the stated subgroup.

At [255–282](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L255-L282) the branched cover has rational homology sphere boundary. Lee gives the subquotient $M^\perp/M$, generated by at most $2g$ elements. No orthogonal splitting is required. The two second homology dimensions of the auxiliary bordism are $4g$, bounding the defect by $8g$. The closed comparison uses a unitary rank-one specialization. For nonnegative coefficients $\dim M\ge D-g$ and the coordinate kernel has dimension at most $D-\ell$. Thus $8g\ge L(\ell-g)$, which survives taking multiples. Mirroring handles nonpositive coefficients. This last estimate has no mixed-sign conclusion.

**Sources**  [Gilmer, §2, pp. 310–311](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/gilmer3.pdf#page=6) · [Cochran–Orr–Teichner, proof of Thm. 8.8, p. 503, correction p. 511](https://math.berkeley.edu/~teichner/Papers/COT1.pdf#page=71) · [Feller–Lewark, Thm. 1.1](https://arxiv.org/pdf/1905.08305#page=1) · [Miller–Powell, Def. 6.2, Lemma 6.5, Thm. 6.10](https://msp.org/agt/2018/18-6/agt-v18-n6-p09-p.pdf#page=39) · [Lee v2, Lemma 3.1, p. 13](https://arxiv.org/pdf/2610.40183v2#page=13) · [Friedl–Nagel–Orson–Powell, Thm. 8.6(2), p. 63](https://nyjm.albany.edu/m/2025/6p.pdf#page=63)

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

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/reviews/concordance-genus-review.md#zh) · 2026 年 12 月 26 日

[129–142](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L129-L142) Gilmer 记录了 Casson–Gordon 的三元组和代谢子条件。等变约化及 [210–224](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L210-L224) 的加权生成元界需本稿另证。二重覆盖只用 Cochran–Orr–Teichner 第 511 页更正中保留的原始 Casson–Gordon 结论，无须跨覆盖选同一 Seifert 代谢子。[230–236](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L230-L236)、[325–337](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L325-L337) 在模三、$t=-1$ 处特化，记 Alexander 模生成元数为 $n_{\mathrm{Nak}}$，得 $2D\le n_{\mathrm{Nak}}(Z)\le u_a(Z)\le 2g_{\mathbb Z}(Z)\le2g_3(Z)$。连通和曲面的属为 $D$，这里系数可任意取符号。

[363–406](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L363-L406) 覆盖次数 $3s$ 为素数幂。由 COT 定理 8.8 的证明，带标架的嵌入对偶曲面提升至第二导出覆盖，满足 Miller–Powell 的几何假设。先选同一个甲板不变代谢子，再取消去它的非平凡五幂阶特征，扩域可依赖该特征。局部化后 $u-1$ 可逆，填充保长度。自共轭素因子扩域后仍不可约，范数在其上的赋值为偶数。平凡特征另用限制标量。[409–415](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L409-L415)、[598–616](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L598-L616) 两类不同块合计需要 $4sW_s$ 维。互素性给 $2g_3(Z)\ge\sum_s4sW_s$，而 $4sW_s\le2s n_{\mathrm{Nak}}(Z)$ 对允许的换代表仅给出 $g_{\mathbb Z}(Z)\ge\max_s W_s$。

[255–282](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/concordance-genus.tex#L255-L282) 分支覆盖的边界为有理同调球，Lee 给出至多需 $2g$ 个生成元的子商 $M^\perp/M$，无须正交分裂。辅助配边普通和扭曲二阶同调维数均为 $4g$，故亏损至多 $8g$。闭流形比较在酉秩一特化后使用。系数非负时 $\dim M\ge D-g$，坐标核维数至多 $D-\ell$，故 $8g\ge L(\ell-g)$，对各倍数均成立。非正情形取反向镜像。最后的四球属估计未涵盖异号和。

**原文定位**  [Gilmer, §2, pp. 310–311](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/gilmer3.pdf#page=6) · [Cochran–Orr–Teichner, proof of Thm. 8.8, p. 503, correction p. 511](https://math.berkeley.edu/~teichner/Papers/COT1.pdf#page=71) · [Feller–Lewark, Thm. 1.1](https://arxiv.org/pdf/1905.08305#page=1) · [Miller–Powell, Def. 6.2, Lemma 6.5, Thm. 6.10](https://msp.org/agt/2018/18-6/agt-v18-n6-p09-p.pdf#page=39) · [Lee v2, Lemma 3.1, p. 13](https://arxiv.org/pdf/2610.40183v2#page=13) · [Friedl–Nagel–Orson–Powell, Thm. 8.6(2), p. 63](https://nyjm.albany.edu/m/2025/6p.pdf#page=63)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L648) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/concordance-genus.tex#L652)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 19 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 19 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>b1e48dff2b85a086b8b5522cebd79af8277162542d6590c970471fe824c0ce92</code> |
| TeX | <code>82198f39af355f5f6c6694a2a3ae68485b59ffa98d009cc6b9d4a203d8dd00f0</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 19](../../2.39/reviews/quasiconformal-normal-cores-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 21](../../1.54/reviews/ribbon-distance-review.md)
