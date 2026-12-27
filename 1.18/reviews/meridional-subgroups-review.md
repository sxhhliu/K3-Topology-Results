# Persistent meridional subgroups of Montesinos knot groups

**10 / 30 · K3 1.18 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-10)** · [PDF](../meridional-subgroups.pdf) · [LaTeX](../meridional-subgroups.tex) · [HexagonMath · 2612.04161v1](https://hexagonmath.org/2612.04161v1) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Intervals · 区间 · 69–118](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L69-L118) · [Gluing · 拼接 · 285–331](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L285-L331) · [Quotient · 商群 · 354–403](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L354-L403) · [Dehn filling · Dehn 填充 · 421–519](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L421-L519)

<a id="en"></a>

## English review

The checks below apply to the signed GitHub copy. They include a separate AI reading of the proof. No contradiction was found in the steps checked. Human verification is pending. There is no full Lean proof.

### Claim under review

Fix a cyclic presentation of a Montesinos **knot** with $n\ge4$ reduced tangles $p_i/q_i$, $q_i\ge2$. An interval uses positions in that presentation and has length $2\le k\le n-2$. The paper claims that each associated subgroup embeds with infinite index before and after every nonmeridional filling, and that containment up to conjugacy detects exactly interval inclusion. In particular, one minimum meridional generating set contains nonfree triples, addressing K3 1.18(e). This statement concerns a specified family of knots and a specified tuple.

<a id="map-en"></a>

### Theorems and proof locations

The number opens the statement. Each page is its first page in the PDF. The other links point to steps to inspect.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L85-L93) | 2 | [285–300](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L285-L300) · [367–386](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L367-L386) · [460–494](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L460-L494) · [498–519](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L498-L519) | Injectivity for each interval still leaves conjugacy and infinite index to prove. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L99-L107) | 2 | [304–331](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L304-L331) · [367–403](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L367-L403) | Separate meridional rank from ordinary rank, especially for a pair containing denominator two. |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L111-L118) | 2 | [333–349](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L333-L349) · [528–530](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L528-L530) | First rotate the presentation, then count consecutive blocks in one tuple. |

### How the proof works

The splitting along the four-holed sphere gives the unfilled amalgam. On the filled side distinguish the surface subgroup $C$, the tangle vertex group $V_*$ and the four-holed sphere group $D$. The tree immersion gives $C\cap V_*=D$. In the outer amalgam the inclusion on the first side is proper by first homology ranks four and two. On the other side $D$ is proper in $V_*$ by ranks three and two. Alternating reduced words then give infinitely many cosets.

To detect a missing tangle, its group maps onto a dihedral group of order $2q_i\ge4$ while the four-holed sphere maps to the infinite dihedral group. Every finite subgroup of the latter has order at most two. This obstructs containment in any conjugate of the sphere group. At $q_i=2$ the image already has order four. The product of the two reflections has order two here. One can test all $2\le q\le100$ by taking $(1,1)$ and $(0,1)$ in the coordinates $(i,j)=r^i s^j$ with $srs=r^{-1}$. Their product is $(1,0)$, generating every rotation. This checks the target arithmetic only. When both intervals are free they share the denominator-two tangle. Its unique fixed vertex forces a putative conjugator first into the filled side, then into the tangle vertex group because the inner edge groups are cyclic. Only then can one use the intersection formula.

### Check and result

**Two edge cases.** [431–432](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L431-L432) · [460–479](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L460-L479) · [304–331](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L304-L331) · [397–403](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L397-L403)

Write $\gamma=a\mu+b\lambda$ in a meridian–longitude basis. The absolute multiplier on a filling edge is $|b|$. When $|b|=1$, the two ends of each annulus still map to different edge types because the knot is connected. At the sphere vertex, edges of one boundary type are distinguished by cosets. A fold of different types would identify two of $e_1,e_2,e_3,-e_1-e_2-e_3$ up to sign in first homology. None agree. The excluded meridian has $b=0$, destroying the edge injection.

Starting with $r$ meridians for an interval and extending it to length $n-1$ gives $n\le r+n-1-k$, so $r\ge k+1$. The diagram attains this. For $k=2$ with a denominator two, the group is free of ordinary rank two but needs three ambient meridians. A nonfree pair has ordinary rank three. For $k\ge3$ the paper leaves $k$ and $k+1$ as possibilities when a denominator is $2^a$, $a\ge2$. Evenness alone cannot substitute for equality to two.

<a id="test-en"></a>

### Additional check

**One tuple versus all cyclic intervals.** [111–120](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L111-L120) · [333–349](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L333-L349) · [528–530](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L528-L530)

Place the even denominator last if present. Conjugation by the common prefix $W_a^{-1}$ works because $W_a^{-1}W_j=\delta_a\cdots\delta_{j-1}$ belongs to the preceding factors. The new factor can therefore be recovered at each step. Conjugating the generators separately would not establish simultaneity.

There are $n$ cyclic starting positions at each of $n-3$ lengths. Avoiding the final position leaves $n-k$ choices of length $k$, totaling $n(n-3)/2$. At $n=4$ this gives two triples from one tuple versus four cyclic intervals in A. A finite check for $4\le n\le30$ enumerated 8,064 cyclic intervals, of which 4,032 avoid the last position. For each interval of length $k$ it counted $k-j+1$ contained intervals of length $j$ for $2\le j\le k$. The check concerns the indexing. The tree argument is what transfers the order to subgroups.

### What to verify next

Read [Oertel, Proposition 2.13, printed p. 218](https://msp.org/pjm/1984/111-1/pjm-v111-n1-p15-s.pdf#page=11) in the scan. Both inequalities include equality, critical for two tangles and for denominator two. Recheck the odd-label amalgam rank input at [388–395](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L388-L395). The 1998 rank bound has not been checked here in full.

**Prior work.** [Nogueira’s 2022 abstract](https://sites.google.com/view/awr-conference/lightning-talks) announces joint work on the proper-subset question for Montesinos knots. [Reid’s list](https://math.rice.edu/~ar99/publications.html) names the project under work in progress. The abstract does not specify the full interval and filling statement. As at [122–125](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L122-L125), leave priority for the negative answer unclaimed. Comparison with a full proof remains open.

<a id="zh"></a>

## 中文审查

本报告核对 GitHub 署名版，包含另一路 AI 独立读稿。所查步骤中尚未发现矛盾。全文仍待人工理解和核验，尚无完整 Lean 证明。

### 所核命题

固定一个 Montesinos **结**的循环表示，有 $n\ge4$ 个既约分数缠结 $p_i/q_i$，各 $q_i\ge2$。区间由这个表示中的位置确定，长度 $2\le k\le n-2$。论文主张每个区间子群在填充前和任意非子午斜率填充后均单射嵌入、指数无限，并且共轭意义下的包含恰好检测区间包含。特别地，同一个最小子午线生成组中就有生成非自由子群的三元组，回应 K3 1.18(e)。此处有指定的结族和生成组。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号查看陈述。页码为陈述在 PDF 中的起始页，行号链接到需要核读的论证。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L85-L93) | 2 | [285–300](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L285-L300) · [367–386](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L367-L386) · [460–494](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L460-L494) · [498–519](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L498-L519) | 逐个区间的单射性之外，还须证明共轭包含判据和无限指数。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L99-L107) | 2 | [304–331](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L304-L331) · [367–403](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L367-L403) | 区分子午线秩与普通秩，尤其检查含分母二的二项区间。 |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L111-L118) | 2 | [333–349](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L333-L349) · [528–530](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L528-L530) | 先循环重编号，再在同一个有序生成组中数连续段。 |

### 证明如何推进

沿四孔球分解得到填充前的融合积。填充后要分清曲面子群 $C$、缠结顶点群 $V_*$ 与四孔球群 $D$。树的浸入给出 $C\cap V_*=D$。在外层融合积中，一侧由一阶同调秩四与二不同得真包含。另一侧由秩三与二不同知 $D$ 真包含于 $V_*$。交错约化词的幂随即给出无限多个陪集。

检测缺失的缠结时，单项群满射到阶为 $2q_i\ge4$ 的二面体群，四孔球的像则为无限二面体群，后者的有限子群阶至多二。这排除了单项群落在四孔球群的某个共轭内。取 $q_i=2$，像的阶已为四，此时两反射之积的阶为二。对 $2\le q\le100$，用满足 $srs=r^{-1}$ 的坐标 $(i,j)=r^i s^j$，取 $(1,1)$ 和 $(0,1)$。乘积为 $(1,0)$，生成全部旋转。该复算只检验目标群的运算。若两个不同区间群都自由，它们共用分母为二的那一项。该项群的唯一不动顶点迫使假想的共轭元先落在填充侧，再由内层边群循环性迫使它落入缠结顶点群。这时才能用交集公式。

### 复核过程与结果

**两个边界测试。** [431–432](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L431-L432) · [460–479](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L460-L479) · [304–331](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L304-L331) · [397–403](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L397-L403)

用子午线与纵线写 $\gamma=a\mu+b\lambda$。填充一侧边群映射的倍数绝对值为 $|b|$。即使 $|b|=1$，由结只有一个分支可知每个环带的两端仍映到不同类型的边。四孔球顶点处，同型边用陪集区分。若异型边发生折叠，一阶同调中的 $e_1,e_2,e_3,-e_1-e_2-e_3$ 应有两项相差至多一个符号，实际并无这样的两项。被排除的子午斜率满足 $b=0$，此时边群单射失效。

从生成区间群的 $r$ 个子午线出发，扩充到长 $n-1$，得 $n\le r+n-1-k$，故 $r\ge k+1$。图示生成组达到此界。若 $k=2$ 且有分母二，群是普通秩为二的自由群，却要用三个环境子午线才能生成。非自由二项群的普通秩为三。当 $k\ge3$ 且有分母 $2^a$、$a\ge2$ 时，稿件保留 $k$ 和 $k+1$ 两种可能。不能把分母恰为二放宽为偶数。

<a id="test-zh"></a>

### 补充核查

**一个生成组与全部循环区间。** [111–120](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L111-L120) · [333–349](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L333-L349) · [528–530](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L528-L530)

若有偶分母，先将它循环移到末位。可用共同前缀 $W_a^{-1}$ 作共轭，因为 $W_a^{-1}W_j=\delta_a\cdots\delta_{j-1}$ 已在前面加入的各项生成的群内，所以能逐步恢复新项。逐个生成元各自共轭不足以证明同时实现。

循环区间有 $n-3$ 种长度，每种有 $n$ 个起点。避开末位后长 $k$ 的选择有 $n-k$ 个，总计 $n(n-3)/2$。取 $n=4$，一个生成组给两组三元组，定理 A 则给四个循环区间。在 $4\le n\le30$ 的有限复算中，枚举出 8,064 个循环区间，其中 4,032 个避开末位。每个长 $k$ 的区间内，长 $j$ 的子区间恰有 $k-j+1$ 个，$2\le j\le k$。这只核对了下标。把偏序传到子群需要前述树的论证。

### 请优先复查

请看 [Oertel 命题 2.13，原刊第 218 页](https://msp.org/pjm/1984/111-1/pjm-v111-n1-p15-s.pdf#page=11) 的扫描页。两处不等号都包含等号，直接关系到二项及分母二的情形。另请核查 [388–395](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L388-L395) 的奇标号融合积秩估计。本次未完整核对 1998 年的秩下界原文。

**先例范围。** [Nogueira 2022 年报告摘要](https://sites.google.com/view/awr-conference/lightning-talks) 已宣布与合作者研究 Montesinos 结最小生成组的真子集问题。[Reid 的著作目录](https://math.rice.edu/~ar99/publications.html) 将相应项目列在进行中。摘要未列明完整的区间和填充结论。沿用 [122–125](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L122-L125) 的限制，对否定答案不作优先权主张，仍待与完整证明逐项比较。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/22c26b59e80a523c1d779a54f11fe19fc164c2e0) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L582-L587) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.18/meridional-subgroups.tex#L589)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and 64 dpi grayscale rendering of all 14 pages. The checks above concern specific arguments. Peer review and a comprehensive priority search are outside their scope.

禁用外部命令后，使用 pdfLaTeX 编译三遍。全部 14 页的提取文本和 64 dpi 灰度渲染均与仓库 PDF 一致。以上证明审查只覆盖列明的推理，不构成同行评审或全面查新。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>c4961dba55285cf6944bb4128966d573babb4ff4b2d6534e44d9e98dffe5347b</code> |
| TeX | <code>7e669d04aca7407f2d4ec9a50d58968641c6b0c84cc0a4d8983a925dac84acae</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 09](../../2.40/reviews/extremal-dilatation-review.md) · [Next · 下一篇 · 11](../../3.62/reviews/finite-dehn-fillings-review.md)
