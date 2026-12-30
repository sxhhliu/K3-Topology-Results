# Triple cup products and isotopy of product tori in symmetric products of surfaces

**16 / 33 · K3 2.48 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-symmetric-product-tori)** · [PDF](../symmetric-product-tori.pdf) · [LaTeX](../symmetric-product-tori.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/reviews/symmetric-product-tori-review.md#en) · 26 December 2026

At [263–284](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L263-L284) the degree-$n!$ pullback gives $[\Delta]/2=(h+n-1)\eta-\theta$. Smoothing the normalized quotient area form and correcting its class near the diagonal preserves the prescribed configurations. For varying complex structures choose a trivialization fixed near the end configurations. A finite cover of the parameter interval at $\lambda=0$ gives a common positive upper bound by openness of tameness. Parameterwise convex combinations preserve the class and both Lagrangian conditions. If $\phi_s^*\omega_s=\omega_0$, concatenate $\phi_s^{-1}T_\alpha$, the comparison at $s=1$ pulled back by $\phi_1$, and the reversed path $\phi_s^{-1}T_\beta$. This works without requiring Moser transport to fix either torus.

At [294–331](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L294-L331) the determinant curvature is positive near the nonreduced locus. Away from it the distinct-point sum is positive, and compactness controls the transition for small $\lambda$. Perutz's smoothing lemma permits a correction away from the protected trajectories. The node contributes a constant line and each cap subtracts one degree. Thus $s_i=(1+\lambda H_0)D_i/D_0-\lambda(h_i+m_i+k_i-1)$. For a nonseparating compression the last parenthesis is $H_0$, giving $s_1=1$. Equal degrees in the separating case give $s_i\to1/2$. All active parameters $\lambda/s_i$ therefore tend to zero from above.

At [333–341](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L333-L341) Perutz's Lagrangian correspondence gives $\Omega|_V=\rho^*\Omega_{\rm crit}$. Over either end the protected circle is embedded in a connected circle fibre, so fills it. Interpolate the scaled product form to the actual critical restriction before pulling the bundle over the isotopy. Interval transport gives embeddings and the restriction identity gives isotropy even at caps. The smooth matching of Lemma 3.13 alone does not ensure closedness. At [69–86](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L69-L86) for $r=g\ge3$ and equal lattices, $D=0$ characterizes homotopy and is necessary for both isotopies. Perutz's handleslide theorem assumes two transverse intersections in a specified configuration. Neither it nor the shared-circle case at [395–400](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L395-L400) supplies the unrestricted converse.

At [603–611](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L603-L611) the diagonal contributes the mod-two Euler class of the rank-four excess bundle. The Wu classes are those of a torus. The pullback of $\theta$ is divisible by the time class and has square zero. Torsion-freeness and the Chern class formula kill this contribution, leaving the transverse points.

**Sources**  [Perutz I, Prop. 3.6, p. 802, Thm. 3.10, pp. 806–807](https://msp.org/gt/2007/11-2/gt-v11-n2-p04-s.pdf#page=48) · [Perutz I, Lemma 3.13, pp. 813–814](https://msp.org/gt/2007/11-2/gt-v11-n2-p04-s.pdf#page=55) · [Perutz, Handleslides, Thm. 1.2, p. 4](https://arxiv.org/pdf/0801.0564v2#page=4) · [Prop. 7.1, Cor. 7.2 and Lemma 7.5, pp. 21–22](https://arxiv.org/pdf/0801.0564v2#page=21)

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

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/reviews/symmetric-product-tori-review.md#zh) · 2026 年 12 月 26 日

[263–284](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L263-L284) 用次数 $n!$ 的拉回得 $[\Delta]/2=(h+n-1)\eta-\theta$。平滑归一化商面积形式并在对角线附近修正上同调类，保留指定构形。沿复结构路径取在两端构形附近不动的平凡化。在 $\lambda=0$ 先用驯服性的开性取有限覆盖，再统一缩小正参数上界。按参数凸组合保持上同调类与两端的 Lagrangian 条件。若 $\phi_s^*\omega_s=\omega_0$，依次拼接 $\phi_s^{-1}T_\alpha$、由 $\phi_1$ 拉回的末端比较及反向的 $\phi_s^{-1}T_\beta$。无需 Moser 搬运固定任一环面。

[294–331](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L294-L331) 非约化轨迹附近行列式曲率为正，外侧不同支点的和形式为正，紧致性控制小 $\lambda$ 下的过渡区。Perutz 的平滑引理允许把修正支撑放在受保护轨迹之外。节点贡献常值线，每个帽点扣一次次数，得 $s_i=(1+\lambda H_0)D_i/D_0-\lambda(h_i+m_i+k_i-1)$。非分离时末括号为 $H_0$，故 $s_1=1$。分离时两边等次数给出 $s_i\to1/2$。所有有效参数 $\lambda/s_i$ 同时从正侧趋零。

[333–341](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L333-L341) Perutz 的 Lagrangian 对应给出 $\Omega|_V=\rho^*\Omega_{\rm crit}$。端点上受保护的圆嵌入连通圆纤维，故填满该纤维。先将缩放乘积形式插值到真正的临界限制，再沿同位拉回圆丛。区间搬运给出嵌入，限制恒等式保证经过帽点时仍各向同性。单用引理 3.13 的光滑匹配不能确保闭性。[69–86](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L69-L86) 在 $r=g\ge3$ 且子格相同时，$D=0$ 刻画同伦，对两种同位只给必要条件。Perutz 的滑柄定理要求特定构形中的两个横截交点。该定理与 [395–400](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L395-L400) 共用曲线的特例均未给出一般逆命题。

[603–611](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.48/symmetric-product-tori.tex#L603-L611) 对角线贡献是秩四超额丛的模二 Euler 类。Wu 类与环面相同，$\theta$ 的拉回含时间因子，平方为零。再用无挠性和陈类公式，这项贡献为零，剩下的才是横截点计数。

**原文定位**  [Perutz I, Prop. 3.6, p. 802, Thm. 3.10, pp. 806–807](https://msp.org/gt/2007/11-2/gt-v11-n2-p04-s.pdf#page=48) · [Perutz I, Lemma 3.13, pp. 813–814](https://msp.org/gt/2007/11-2/gt-v11-n2-p04-s.pdf#page=55) · [Perutz, Handleslides, Thm. 1.2, p. 4](https://arxiv.org/pdf/0801.0564v2#page=4) · [Prop. 7.1, Cor. 7.2 and Lemma 7.5, pp. 21–22](https://arxiv.org/pdf/0801.0564v2#page=21)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L660) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L663)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 25 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 25 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>5a3d96c3f034b7786cfb45b524ca77f224c7b6821377e61730afc655654aa445</code> |
| TeX | <code>aecb60450642eeb395451dba28082d0011fcf39a05ecfdd7f1900199aa415912</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 15](../../3.62/reviews/seifert-degree-bounds-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 17](../../2.11/reviews/simple-elevations-review.md)
