# Simple elevations of closed curves: typical degree and prescribed winding

**17 / 33 · K3 2.11 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-simple-elevations)** · [PDF](../simple-elevations.pdf) · [LaTeX](../simple-elevations.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L81) · [Counting · 计数 · 545–592](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L545-L592) · [Regular covers · 正则覆盖 · 697–704](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L704) · [Winding one · 绕行一次 · 916–961](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L916-L961)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For primitive closed geodesics sampled uniformly in length balls or fixed-width windows on a closed oriented negatively curved surface, the typical minimum cover degree for a simple elevation has order $T/\log T$. For each primitive class and each $m\ge2$, a finite regular cover realizes winding exactly $m$ with all elevations simple and nonseparating.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L83) | 1 | [638–686](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L638-L686) | Track the probability loss after conditioning on homology and when taking moments. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L146-L152) | 2 | [595–636](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L595-L636) · [642–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L642-L674) | The same exceptional set must work for every regular cover and winding. |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L201-L209) | 3 | [438–513](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L438-L513) | Check the number of chains in the short length window before enlarging it. |
| [6.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L703) | 9 | [831–912](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L831-L912) | Preserve the exact period and embeddedness when passing between surface groups. |

### How the proof works

The typical-degree theorem samples primitive oriented geodesics. The lower bound counts arcs in small covers even when a lift winds several times. The upper bound packs separated segments into shared sheets before completing the cover. A separate argument constructs regular covers and controls the order of the element in one finite quotient.

### Check and result

For winding greater than one, cut out one period at an interior point of a base edge. Its ends cannot lie on the same lifted edge, since projection is injective there. In the one-winding obstruction, if $r>1$ is odd and $2^r\equiv1\bmod r$, the least prime $p$ dividing $r$ forces the order of two modulo $p$ to divide both $p-1$ and $r$, hence to be one, a contradiction.

<a id="test-en"></a>

### Additional check

**Source lines** [844–894](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L844-L894)

Write $U$ up to conjugacy as $v^e$, with cyclic length $C=e\lvert v\rvert$. A proper divisor of $em$ is at most $em/2$, contradicting the quoted spelling bound for the corresponding power of $v$. Thus $U$ has order $m$. At $m=2$ both pieces survive, excluding $A_p=1,U_p$. At $m\ge3$ membership of both pieces in the cyclic subgroup would give a nonempty relation of length strictly below $2mC/3\le(m-1)C$. Strictness matters at $m=3$. A product of separating quotients keeps both the period and all crossing exclusions, assuming residual finiteness.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/reviews/simple-elevations-review.md#en) · 26 December 2026

At [257–321](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L257-L321) hinge comparison bounds the extrinsic diameter of a projected shadow. The inequality $J_r/J\le B_0\coth(B_0r)$ bounds radial projection of a short chord back to the metric circle, giving the intrinsic bound. The divisibility $Q\mid M$ preserves spacing across the cyclic seam. Opposite orders in the two disjoint ideal intervals exclude alternating endpoints. At [337–399](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L337-L399) whole gates are glued by deck transformations. The finitely many disjoint gate closures give a positive minimum crossing distance for this construction. A tangent geodesic follows the seam. Completeness follows, and the selected walk uses each seam once. The compact polygons have the same incidence graph as the regions, giving a core of rank at most $m+2$ and the stated perimeter bound.

At [401–435](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L401-L435) bilipschitz comparison controls peripheral lengths after changing to the marked pentagon metric. Patel includes all pentagons meeting the frontier, so the closed convex core is interior to the enlarged region, including its boundary geodesics. The subgroup $U$ normalizes the side reflections. An element of the enlarged group mapping one interior point into the interior must have trivial reflection factor, hence belongs to $U$. Intersection with the surface group preserves this simultaneous embedding. Rank one uses the core geodesic and the doubled collar cost. At [85–96](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L85-L96) Aougab–Gaster give a generic lower bound in closed-surface word balls and bounds between $n/\log n$ and $n$ for the stated punctured-surface walk. Length comparison alone does not identify these measures with uniform geodesic sampling.

At [831–881](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L831-L881) one fold works for the finite list of crossings. Newman gives a strict null-word length bound $(em-1)|v|\ge(m-1)C$, ruling out every proper divisor of $em$ as the order of $v$. For $m=2$ both cut loops survive. For $m\ge3$ the shorter loop $Z$ has $m\|Z\|<(m-1)C$, excluding membership in the cyclic subgroup. Wise gives virtual specialness and hence residual finiteness. Take the diagonal product of separating quotients of this same $P_m$ for every $U^j$, $1\le j<m$, and every $A_pU_p^{-j}$, $0\le j<m$. Restriction to the surface image retains each witness and $U^m=1$. Thus the two cosets at [729–743](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L729-L743) are disjoint even at multiple crossings. This gives no typical upper bound for regular covers.

**Sources**  [Aougab–Gaster, Thms. 1.3–1.4, p. 3 and §2, p. 7](https://arxiv.org/pdf/2209.11309v2#page=3) · [Patel, Thm. 7.1, Case 1, pp. 2902–2903](https://www.patelp.com/uploads/2/5/7/9/25792573/proc12031.pdf#page=12) · [Newman, Thm. 2.1.1, p. 60](https://researchonline.jcu.edu.au/58078/11/58078-newman-1968-thesis.pdf#page=61) · [Wise, Thm. 16.5 and subsequent paragraph, p. 125](https://www.imo.universite-paris-saclay.fr/~frederic.haglund/LectureNotesCBMS.pdf#page=131)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在闭定向负曲率曲面上，从长度球或固定宽度的窗口中均匀抽取本原闭测地线，其典型最小简单提升度为 $T/\log T$ 量级。另对每个本原类及每个整数 $m\ge2$，存在有限正则覆盖，使所有提升均恰好绕行 $m$ 次且为非分离简单闭曲线。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L83) | 1 | [638–686](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L638-L686) | 追踪按同调条件化及求矩时的概率损失。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L146-L152) | 2 | [595–636](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L595-L636) · [642–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L642-L674) | 同一例外集必须同时适用于所有正则覆盖和绕行数。 |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L201-L209) | 3 | [438–513](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L438-L513) | 先在短长度窗口内估计链数，再扩大窗口。 |
| [6.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L703) | 9 | [831–912](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L831-L912) | 换曲面群时同时保持精确周期与嵌入性。 |

### 证明如何推进

典型度数定理抽取定向本原闭测地线。下界允许提升多次绕行，仍在小覆盖中计弧。上界先让分离的段共用覆盖层，再补全覆盖。正则覆盖使用另一套论证，在同一个有限商中控制元素阶。

### 复核过程与结果

多次绕行时在底边内点切出一个周期，两个端点不能在同一条提升边上，否则投影在该边单射，会提前回到同一点。一次绕行障碍中，若奇数 $r>1$ 满足 $2^r\equiv1\bmod r$，取其最小素因子 $p$。二模 $p$ 的阶同时整除 $p-1$ 与 $r$，只能为一，矛盾。

<a id="test-zh"></a>

### 补充核查

**源码行号** [844–894](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L844-L894)

令 $U$ 共轭于 $v^e$，循环长度为 $C=e\lvert v\rvert$。若 $v$ 的阶为 $em$ 的真因子，则至多为 $em/2$，与文中引用的拼写下界冲突。因此 $U$ 的阶恰为 $m$。当 $m=2$，两段都非平凡，排除 $A_p=1,U_p$。当 $m\ge3$，两段都在循环子群里会给出长度严格小于 $2mC/3\le(m-1)C$ 的非空关系，临界 $m=3$ 正需严格不等式。以剩余有限性为前提，有限多个分离商取直积即可同时保持周期并排除各交叉。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/reviews/simple-elevations-review.md#zh) · 2026 年 12 月 26 日

[257–321](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L257-L321) 铰链比较控制投影阴影的外在直径。由 $J_r/J\le B_0\coth(B_0r)$ 控制短弦径向投回度量圆时的伸长，得到内在界。$Q\mid M$ 保证跨循环接缝仍有间距。两个分离的理想区间取相反顺序，排除端点交替。[337–399](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L337-L399) 用覆盖变换粘合整条门线。本次构造中有限对门线的闭包互离，故相邻穿越距离有正下界。相切测地线沿接缝延伸，因而覆盖完备。指定闭路只穿过每条接缝一次。紧多边形与原区域具有相同关联图，给出秩至多 $m+2$ 的核心和文中的周长界。

[401–435](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L401-L435) 改用带标记的五边形度量，双 Lipschitz 比较控制周边长度。Patel 纳入接触边界的全部五边形，使含边界测地线的闭凸核落在扩大区域内部。子群 $U$ 正规化边反射群。扩大群中将内部一点送到内部的元素，其反射因子必为恒等，故属于 $U$。再与曲面群相交仍保留整个凸核的同时嵌入。秩一用核心测地线和双侧领圈代价。[85–96](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L85-L96) Aougab–Gaster 对闭曲面字球给出典型下界，对指定穿孔曲面的随机游走给出 $n/\log n$ 至 $n$ 的界。长度比较不能把这些分布等同于均匀测地线抽样。

[831–881](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L831-L881) 有限个交点共用一次折叠。Newman 给出严格的零词长度下界 $(em-1)|v|\ge(m-1)C$，排除 $v$ 的阶为 $em$ 的任一真因子。$m=2$ 时两条截环均非平凡。$m\ge3$ 时较短的截环 $Z$ 满足 $m\|Z\|<(m-1)C$，排除其落在指定循环子群内。Wise 给出虚特殊性，进而得到剩余有限性。对同一个 $P_m$ 中全部 $U^j$，$1\le j<m$，以及全部 $A_pU_p^{-j}$，$0\le j<m$，取分离有限商的对角积。限制到曲面群的像仍保留各见证元及 $U^m=1$。因此 [729–743](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.11/simple-elevations.tex#L729-L743) 的两个陪集互离，多重点亦然。此构造未给出正则覆盖的典型上界。

**原文定位**  [Aougab–Gaster, Thms. 1.3–1.4, p. 3 and §2, p. 7](https://arxiv.org/pdf/2209.11309v2#page=3) · [Patel, Thm. 7.1, Case 1, pp. 2902–2903](https://www.patelp.com/uploads/2/5/7/9/25792573/proc12031.pdf#page=12) · [Newman, Thm. 2.1.1, p. 60](https://researchonline.jcu.edu.au/58078/11/58078-newman-1968-thesis.pdf#page=61) · [Wise, Thm. 16.5 and subsequent paragraph, p. 125](https://www.imo.universite-paris-saclay.fr/~frederic.haglund/LectureNotesCBMS.pdf#page=131)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L962) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L970)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 13 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 13 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>28230a36f6e9d31b61824bd73f83b8ff77ae6623adcbd7f2d452dc44751d6a01</code> |
| TeX | <code>b60a41bc27d78144fc51a8e2e579063251f0bd8348359b7cbe4fc4470f49493c</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 16](../../2.48/reviews/symmetric-product-tori-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 18](../../1.54/reviews/ribbon-intervals-review.md)
