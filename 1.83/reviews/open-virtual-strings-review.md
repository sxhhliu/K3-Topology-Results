# Free subgroups and coverings of open virtual strings

**08 / 33 · K3 1.83 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-open-virtual-strings)** · [PDF](../open-virtual-strings.pdf) · [LaTeX](../open-virtual-strings.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 46–108](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L46-L108) · [Disk pairing · 盘配对 · 177–239](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L177-L239) · [Generators · 生成元 · 242–301](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L242-L301) · [Characters · 整值同态 · 398–469](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L398-L469)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

A free group of countably infinite rank lies in the common kernel of the $u$-polynomial and all coverings of degree at least two. It is a retract of the subgroup represented by diagrams with all arrow indices odd.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L78-L82) | 1 | [249–264](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L249-L264) · [280–301](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L280-L301) | Verify that reading one level recovers every free generator in the stated subgroup. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L88-L93) | 1 | [351–385](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L351-L385) · [441–470](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L441-L470) | Check additivity across the cut and finite support of the character vector. |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L177-L180) | 3 | [181–240](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L181-L240) | Use the separation assumption before reducing the boundary word. |

### How the proof works

For a slice diagram, the selected translates of the boundary curve bound disjoint embedded disks. Pulling these disks back to a disk map gives disjoint arcs in the parameter disk. The boundary signs pair inverse letters. A pair of smallest span is adjacent, and deleting it preserves the noncrossing pairing.

### Check and result

For $m=4$ the even arrows have indices $3,1,-1,-3$ and the odd arrows have indices $1,1,-1,-1$. The signed counts cancel. A third covering keeps two even arrows in the order $1,2,1,2$. In general the surviving arrows have two identical ordered runs, giving the reflection pairing. The empty case is immediate.

<a id="test-en"></a>

### Additional check

**Source lines** [339–385](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L339-L385)

For arrows in distinct blocks the cross term is $b(e,f)=\delta_f n(e)-\delta_e n(f)$. Substituting $e-\delta_e s$ and $f-\delta_f s$ cancels it because $b(s,f)=-n(f)$. Take arrows $(0,3),(1,5),(2,4)$ on the interval. Their indices are $2,-1,-1$. The first arrow pairs with the others by $2,1$. Moving the cut just past endpoint zero subtracts $s$ from its corrected class, changing the pairings to $1,0$. Thus $\lambda_{2,1}$ changes from three to one. Additivity for open diagrams does not imply invariance under moving the cut.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.83/reviews/open-virtual-strings-review.md#en) · 26 December 2026

**Source limit.** The 2026 free-knot article was available only in preview.

At [160–239](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.83/open-virtual-strings.tex#L160-L239) symmetry and $(S-S)\cap S=\varnothing$ exclude index zero. Distinct nonzero translates meeting the central lift cannot meet each other, since their difference would also lie in $S$. Null-homotopy and Dehn's lemma supply disks. Innermost circles of intersection with earlier disks can be removed in turn. Transverse inverse-image arcs pair opposite letters and an innermost pair cancels.

At [339–393](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.83/open-virtual-strings.tex#L339-L393) across blocks $b(e,f)=\delta_fn(e)-\delta_en(f)$, so replacing $e$ by $e-\delta_e s$ and similarly for $f$ cancels both terms. Moving the cut forward across a tail of absolute index $p$ subtracts $s$ from $V_p$, hence adds $q u_q$ to $\lambda_{p,q}$ for $p\ne q$. A head gives the opposite sign. The isotropic filling groups entire absolute-index classes. The group retraction applies on the all-odd subgroup, with the ambient splitting on abelianization.

Bouchebaba had answered noncommutativity. The determinant vanishes on the common kernel, and the later linking identity does not supply the disjoint pairing. The accessible Manturov preprint concerns invariance of long free knots. Comparison with the full 2026 article is still open.

**Sources**  [Hatcher, Cor. 3.2](https://pi.math.cornell.edu/~hatcher/3M/3Mfds.pdf#page=60) · [Turaev, Lemma 4.2.1, Thm. 8.1.2](https://doi.org/10.5802/aif.2086) · [Chen, Def. 6.18](https://math.mcmaster.ca/~boden/students/Chen-PhD.pdf#page=88) · [Bouchebaba, Thm. B, §3 (1)](https://doi.org/10.5281/zenodo.25584149) · [Bouchebaba, Thm. 3](https://doi.org/10.5281/zenodo.25589635) · [Manturov preprint, Thms. 2–3](https://arxiv.org/pdf/2012.15571#page=7) · [2026 article, preview only](https://doi.org/10.1142/S0218216526500148)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

开虚弦协边群中，$u$ 多项式及所有非平凡覆盖的共同核含可数秩自由群。在可用全奇指标图表示的子群上还得到收缩。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L78-L82) | 1 | [249–264](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L249-L264) · [280–301](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L280-L301) | 检验在指定子群上按层读取能还原每个自由生成元。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L88-L93) | 1 | [351–385](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L351-L385) · [441–470](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L441-L470) | 核对切口处的可加性与特征向量的有限支撑。 |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L177-L180) | 3 | [181–240](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L181-L240) | 先用分离条件，再约化边界词。 |

### 证明如何推进

对切片图，所选边界曲线的平移像围出互不相交的嵌入盘。拉回到参数盘后得到互不相交的弧，端点符号使配对字母互逆。跨度最小的一对必相邻，删除后仍是无交叉配对。

### 复核过程与结果

取 $m=4$，偶端点箭的指标为 $3,1,-1,-3$，奇端点箭为 $1,1,-1,-1$，正负计数抵消。三重覆盖留下顺序为 $1,2,1,2$ 的两支箭。一般剩余端点由两个同序段组成，反射提供配对，空图另行成立。

<a id="test-zh"></a>

### 补充核查

**源码行号** [339–385](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L339-L385)

分属两块的箭头满足 $b(e,f)=\delta_f n(e)-\delta_e n(f)$。代入 $e-\delta_e s$ 和 $f-\delta_f s$，由 $b(s,f)=-n(f)$ 恰好抵消。用区间上的三箭 $(0,3),(1,5),(2,4)$ 核对符号，指标为 $2,-1,-1$，第一箭与另两箭的配对为 $2,1$。切口刚越过端点零时，第一箭的修正类减去 $s$，配对变为 $1,0$，故 $\lambda_{2,1}$ 从三变一。开图的可加性不蕴含任意换切口不变。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.83/reviews/open-virtual-strings-review.md#zh) · 2026 年 12 月 26 日

**原文缺口**　2026 年自由结论文只有预览，不能将旧预印本视作同版。

[160–239](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.83/open-virtual-strings.tex#L160-L239) 对称性与 $(S-S)\cap S=\varnothing$ 排除零指标。与中央提升相交的不同非零平移若互交，下标差也在 $S$，矛盾。零伦配合 Dehn 引理给出盘，依次沿与旧盘的最内交圈作手术消交。横截逆像弧配对逆字母，最内一对先消去。

[339–393](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.83/open-virtual-strings.tex#L339-L393) 跨块交数 $b(e,f)=\delta_fn(e)-\delta_en(f)$。两箭分别减去相应的 $\delta s$ 后两项抵消。切口向前越过绝对指标为 $p$ 的尾，$V_p$ 减去 $s$，故 $p\ne q$ 时 $\lambda_{p,q}$ 增加 $q u_q$，越头反号。零配对填充可按绝对指标整块合并。群收缩适用于全奇子群，全群的分裂只在阿贝尔化后取得。

Bouchebaba 已证明非交换性。其行列式在公共核上为零，后稿的链接恒等式也未给出上述不交配对。已读 Manturov 预印本处理长自由结等价下的不变性。2026 年论文全文仍待对照。

**原文定位**  [Hatcher, Cor. 3.2](https://pi.math.cornell.edu/~hatcher/3M/3Mfds.pdf#page=60) · [Turaev, Lemma 4.2.1, Thm. 8.1.2](https://doi.org/10.5802/aif.2086) · [Chen, Def. 6.18](https://math.mcmaster.ca/~boden/students/Chen-PhD.pdf#page=88) · [Bouchebaba, Thm. B, §3 (1)](https://doi.org/10.5281/zenodo.25584149) · [Bouchebaba, Thm. 3](https://doi.org/10.5281/zenodo.25589635) · [Manturov preprint, Thms. 2–3](https://arxiv.org/pdf/2012.15571#page=7) · [2026 article, preview only](https://doi.org/10.1142/S0218216526500148)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L497) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.83/open-virtual-strings.tex#L506)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 7 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 7 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>ef740f12711eb9d5af0580e884969637e42e40c892a539c8fec714f917955a82</code> |
| TeX | <code>10a46866a2ed44fa6624372345760c4da4b5ff971aeb4f31100fbf4edcc9eadd</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 07](../../2.28/reviews/simultaneous-realization-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 09](../../2.28/reviews/nine-vertex-obstruction-review.md)
