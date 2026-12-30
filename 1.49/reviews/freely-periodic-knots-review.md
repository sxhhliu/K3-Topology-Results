# Integral S-equivalence of freely periodic knots in a fixed quotient class

**23 / 33 · K3 1.49 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-freely-periodic-knots)** · [PDF](../freely-periodic-knots.pdf) · [LaTeX](../freely-periodic-knots.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 89–146](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L89-L146) · [Surgery · 手术 · 234–347](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L234-L347) · [Transfer · 转移 · 572–657](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L572-L657) · [Lift pairing · 提升配对 · 660–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L660-L674)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Fix a free cyclic action on the three-sphere and a generator in the homology of its quotient. Connected lifts of knots in that class realize every algebraic concordance class exactly when the group order is odd.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L89-L108) | 1 | [540–556](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L540-L556) · [660–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L660-L674) | Check the transfer and preserve the prescribed class in the quotient manifold. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L130-L139) | 2 | [756–786](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L756-L786) | Separate odd-order surjectivity from the even-order restriction. |

### How the proof works

For order $2m+1$, transfer produces $m+1$ positive copies and $m$ inverse copies at the level of integral S-equivalence. Their algebraic concordance difference is one copy. The geometric surgery step must keep the quotient class fixed. The even-order obstruction is separate.

### Check and result

The change-of-basis matrix has determinant $S$, possibly a nonunit. Cancel $S^{2n}$ first in the determinant identity. Only then use the matrix in the localization. Since $\Delta_J(1)=1$, the relation $\Delta_J(s)=1+(s-1)h(s)$ makes $-h(s)$ an inverse to $s-1$ on a module annihilated by $\Delta_J(s)$. This justifies descent on the indicated cokernels.

<a id="test-en"></a>

### Additional check

**Source lines** [398–404](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L398-L404) · [478–500](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L478-L500) · [542–556](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L542-L556)

For the $(i,j)$ entry of the lifted matrix the coefficient of $s^\ell$ comes from exponent $p\ell+i-j$ of the original entry, because $\rho$ first sees the shift $t^{j-i}$. This fixes the index order. With $P=V^T-sV$ we have $\Sigma_V=(1-s^{-1})P$, so $\Sigma_V^{-1}(1-s)B=-sP^{-1}B$. Substitution into the Schur complement yields $E-(1-s)B^TP^{-1}B$. The computation over the fraction field fixes the sign. The integral congruence additionally needs $P^{-1}B$ integral in the stated ring.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/reviews/freely-periodic-knots-review.md#en) · 26 December 2026

At [200–217](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L200-L217) the linking form and the generator hypothesis kill torsion in the exterior, hence the positive meridian is $p$ times the chosen generator. At [247–264](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L247-L264) and [309–347](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L309-L347) the two strips lie at offsets differing by $p$. The opposite crossing changes contribute $\pm(t^k-t^{k+p})$ off the diagonal. For a self-crossing include both translates, with $S_0=2$ forced by preservation of the framing at $t=1$. The homotopies stay in the exterior. Every attaching circle is null-homotopic there and its bounding map lifts at each of the $p$ starting sheets. The disjoint unlink balls in the filled ambient manifold each lift to $p$ balls, so the lifted framing is unchanged. In [542–556](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L542-L556) translating the second lift back by $t^{-j}$ gives $k=p\ell+i-j$, exactly the coefficient extracted by $\rho(t^{j-i}A_{\alpha\beta})$.

At [441–500](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L441-L500) puncturing a bounding chain for $x$ contributes $-\operatorname{lk}(x,C_\alpha)$ meridians. Adding the corresponding multiple of the filling slope leaves a zero-longitude term, removed by subtracting the same multiple of a bounding chain for $C_\alpha$. This gives $V'=V-BE^{-1}B^t$. The seam relation is $e^- -se^+$, so $P=V^t-sV$ and $PZ=B$. The two shifted intersections give $W=E-(1-s)B^tZ$. Independently, $\Sigma_V^{-1}(1-s)B=-sZ$ gives the same sign in the Schur complement and gives $\operatorname{sign}W(-1)-\operatorname{sign}E$ for the signature change.

At [185–194](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L185-L194) the cited proposition gives injectivity on hermitian Witt groups for finite odd-degree field extensions. Its proof uses (1.3) to obtain a left inverse. The integral reduction at [573–644](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L573-L644) instead follows from $u^*Fu=S$, $cS=s+s^{-1}-2$ and $t^p-1\mid c$. The basis change of determinant $S$ is used as an isometry only after localization. In the transfer, reversing the negative-index columns gives triangular cross pairing with diagonal $s^{-1}-1$, a unit there. Neither smooth nor equivariant sliceness follows.

**Sources**  [Bayer-Fluckiger–Lenstra, Prop. 1.2 and (1.3), printed p. 362](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1990e/art.pdf#page=5)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

固定三维球面的自由循环作用及商空间一阶同调的一个生成元。代表此类的商结的连通提升能实现全部代数协和类，当且仅当作用阶为奇数。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L89-L108) | 1 | [540–556](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L540-L556) · [660–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L660-L674) | 核对转移公式并保持商流形中的指定同调类。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L130-L139) | 2 | [756–786](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L756-L786) | 区别奇数阶满射结论和偶数阶限制。 |

### 证明如何推进

作用阶为 $2m+1$ 时，转移在整 S 等价层面产生 $m+1$ 份正项和 $m$ 份逆项，代数协和中净增一份。几何手术还必须保持指定商类。偶数阶的障碍另证。

### 复核过程与结果

换基矩阵行列式 $S$ 未必是单位。应先在行列式等式中消去 $S^{2n}$，再在局部化环使用该矩阵。由 $\Delta_J(1)=1$，可写 $\Delta_J(s)=1+(s-1)h(s)$。在被 $\Delta_J(s)$ 零化的模上，$-h(s)$ 已是 $s-1$ 的逆，故能回到所需的整余核。

<a id="test-zh"></a>

### 补充核查

**源码行号** [398–404](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L398-L404) · [478–500](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L478-L500) · [542–556](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L542-L556)

提升矩阵的 $(i,j)$ 项中，$s^\ell$ 系数来自原项的 $p\ell+i-j$ 次项，因为取 $\rho$ 前先平移 $t^{j-i}$。这确定了下标次序。令 $P=V^T-sV$，由 $\Sigma_V=(1-s^{-1})P$ 得 $\Sigma_V^{-1}(1-s)B=-sP^{-1}B$。代入 Schur 补恰为 $E-(1-s)B^TP^{-1}B$。分式域上的计算核对了符号，整环上的合同还要用到 $P^{-1}B$ 的整性。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/reviews/freely-periodic-knots-review.md#zh) · 2026 年 12 月 26 日

[200–217](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L200-L217) 非退化连结型与生成元假设排除外部第一同调的挠元，正子午线等于所选生成元的 $p$ 倍。[247–264](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L247-L264) 和 [309–347](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L309-L347) 两条带的偏移量相差 $p$，反向换交使非对角元增加 $\pm(t^k-t^{k+p})$。同一分量的自交要计入正负两个平移，$t=1$ 处标架不变给出 $S_0=2$。各分量在外部保持零伦，填盘映射从每个起始片均可提升。环境流形内无链环所在的互不相交的球各提升为 $p$ 个球，标架随之提升。[542–556](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L542-L556) 把第二个提升平移 $t^{-j}$ 后得 $k=p\ell+i-j$，与 $\rho(t^{j-i}A_{\alpha\beta})$ 取出的系数一致。

[441–500](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L441-L500) 将 $x$ 的界链穿孔后出现 $-\operatorname{lk}(x,C_\alpha)$ 条子午线。加上相应倍数的填充斜率消去子午线，再减去同倍数的 $C_\alpha$ 界链消去零经线项，得到 $V'=V-BE^{-1}B^t$。接缝关系为 $e^- -se^+$，故 $P=V^t-sV$ 且 $PZ=B$。两次平移交数给出 $W=E-(1-s)B^tZ$。另用 $\Sigma_V^{-1}(1-s)B=-sZ$ 算 Schur 补，负号一致，签名差为 $\operatorname{sign}W(-1)-\operatorname{sign}E$。

[185–194](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L185-L194) 所引命题给出有限奇次域扩张下厄米 Witt 群上的单射，其证明用式 (1.3) 构造左逆。[573–644](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.49/freely-periodic-knots.tex#L573-L644) 整系数约化另靠 $u^*Fu=S$、$cS=s+s^{-1}-2$ 及 $t^p-1\mid c$。行列式为 $S$ 的换基只在局部化后才作为等距同构使用。转移时把负指标列反序，交叉配对成为三角矩阵，对角元 $s^{-1}-1$ 在该环中可逆。未由此推出光滑切片或等变切片。

**原文定位**  [Bayer-Fluckiger–Lenstra, Prop. 1.2 and (1.3), printed p. 362](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1990e/art.pdf#page=5)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L938) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.49/freely-periodic-knots.tex#L946)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 12 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 12 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>9b7fa4d2d5351b2827d69fbf1d4894af70eff36728c805f433c79beca41d9e94</code> |
| TeX | <code>c00190de7ef5cd7a70761dd30669719605ff644297a35cead9424caab685544a</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 22](../../3.62/reviews/torus-pinches-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 24](../../1.85/reviews/montesinos-rotation-arcs-review.md)
