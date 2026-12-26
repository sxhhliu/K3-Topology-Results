# Triple cup products and isotopy of product tori in symmetric products of surfaces

**13 / 30 · K3 2.48 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-13)** · [PDF](../symmetric-product-tori.pdf) · [LaTeX](../symmetric-product-tori.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–95](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L69-L95) · [Compression · 压缩 · 257–356](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L257-L356) · [Frames · 标架 · 544–573](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L544-L573) · [Parity · 奇偶性 · 578–619](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L578-L619)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

An integral triple cup form distinguishes homotopy and isotopy questions for product tori. For deficient rank at fixed homology span, smooth isotopy has a parity obstruction in genus four and rank three.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L69-L86) | 2 | [188–210](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L188-L210) · [343–355](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L343-L355) · [489–500](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L489-L500) · [572–620](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L572-L620) | Preserve the necessary-only entries at full rank. Check the parity exception at $(4,3)$. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L90-L97) | 2 | [364–388](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L364-L388) | Verify the genus-two kernel for the smooth and symplectic actions separately. |

### How the proof works

The first comparison is equality of marked homology sublattices. Equal rank alone is insufficient. Compression reduces the deficient-rank case to framed cores. The integral degree-three obstruction persists for totally real immersions, whereas the real frame projection can retain only parity in the exceptional dimension.

### Check and result

In genus four and rank three an even nonzero value passes the smooth test but fails the Lagrangian test. For the mod-two count, the slice with $0<\alpha<\pi$ singles out just one of $t=\pm\alpha$ on the chosen sheet. The clean diagonal contribution must be treated separately. The use of $2c_2=\theta^2$ to obtain vanishing here depends on torsion-freeness in degree four.

<a id="test-en"></a>

### Additional check

**Source lines** [263–284](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L263-L284) · [307–340](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L307-L340)

The constant node line contributes no first Chern class. Subtracting one degree per cap in the determinant term gives $s_i=(1+\lambda H_0)D_i/D_0-\lambda(h_i+m_i+k_i-1)$. In the nonseparating case $h_1=h-1,m_1=n-1,k_1=2$, so the bracket is $h+n-1=H_0$ and $s_1=1$. In the separating case $s_i\to1/2$ on the active factors, hence every $\lambda/s_i$ can be made small at once. This checks the coefficients. The transport step also uses a restriction identity.

### Check against the original source

[Perutz, published Theorem 3.10 (3)–(5)](https://msp.org/gt/2007/11-2/gt-v11-n2-p04-s.pdf#page=48) identifies the Lagrangian correspondence, embedding and circle projection. Pulling the difference of the forms back to the correspondence gives $\Omega|_V=\rho^*\Omega_{\rm crit}$. The [preprint numbers this result 3.13](https://arxiv.org/pdf/math/0606061#page=50). Applying it requires the appropriate Kähler form on the relative Hilbert scheme. The choice of metric near the protected configurations is part of the manuscript's argument.

### What to verify next

Check transport for one fixed taming form at sufficiently small positive parameter. In full rank and genus at least three, vanishing is only necessary for the two isotopy columns. The homotopy classification does not supply the converse there.

Compare the cited input or precedent in [Perutz](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L698) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

用整三重杯积区分曲面对称积中乘积环面的同伦、光滑同位和 Lagrangian 同位。在亏秩情形，属四秩三出现额外的奇偶障碍。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L69-L86) | 2 | [188–210](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L188-L210) · [343–355](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L343-L355) · [489–500](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L489-L500) · [572–620](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L572-L620) | 满秩时保留仅有必要性的两格，另查 $(4,3)$ 的奇偶例外。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L90-L97) | 2 | [364–388](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L364-L388) | 在亏格二分别核对光滑和辛作用的核。 |

### 证明如何推进

先比较带标记同调子格是否相等，仅有相同秩不够。压缩把亏秩问题化为带标架核心的比较。全实浸入问题保留三次整障碍，投影到实标架后，例外维数可只保留奇偶性。

### 复核过程与结果

属四秩三时，非零偶值通过光滑同位判据，却不能通过 Lagrangian 判据。模二计数中，$0<\alpha<\pi$ 的切片在指定的片上只取到 $t=\pm\alpha$ 中的一个。对角线的干净相交贡献须另算。这里用 $2c_2=\theta^2$ 推消失还依赖四次上同调无挠。

<a id="test-zh"></a>

### 补充核查

**源码行号** [263–284](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L263-L284) · [307–340](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L307-L340)

节点处的常值线不贡献第一陈类。行列式项中每个帽点扣一次次数，得到 $s_i=(1+\lambda H_0)D_i/D_0-\lambda(h_i+m_i+k_i-1)$。非分离时 $h_1=h-1,m_1=n-1,k_1=2$，括号内等于 $h+n-1=H_0$，故 $s_1=1$。分离时各有效因子的 $s_i\to1/2$，所以可使所有 $\lambda/s_i$ 同时充分小。这核对了系数。运输步骤还用到了下述限制恒等式。

### 对照文献原文

[Perutz 期刊版定理 3.10 第 (3)–(5) 项](https://msp.org/gt/2007/11-2/gt-v11-n2-p04-s.pdf#page=48)给出 Lagrangian 对应、嵌入及圆丛投影。将两个形式之差拉回该对应便得 $\Omega|_V=\rho^*\Omega_{\rm crit}$。[预印本的编号为 3.13](https://arxiv.org/pdf/math/0606061#page=50)。应用时须先在相对 Hilbert 概形上取得符合要求的 Kähler 形式。受保护构形附近的度量选择属于本稿自己的论证。

### 请优先复查

请在足够小的正参数下核对同一个驯服形式上的搬运。满秩且属至少三时，消失对两类同位仅为必要条件，同伦分类不能补出逆向结论。

请对照文中引用的 [Perutz](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L698)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L660) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L663)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 25 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 25 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>5a3d96c3f034b7786cfb45b524ca77f224c7b6821377e61730afc655654aa445</code> |
| TeX | <code>aecb60450642eeb395451dba28082d0011fcf39a05ecfdd7f1900199aa415912</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 12](../../3.62/reviews/seifert-degree-bounds-review.md) · [Next · 下一篇 · 14](../../2.11/reviews/simple-elevations-review.md)
