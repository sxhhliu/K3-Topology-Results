# A uniform area gap for incompressible surfaces in hyperbolic three-manifolds

**05 / 33 · K3 3.12 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-uniform-area-gap)** · [PDF](../uniform-area-gap.pdf) · [LaTeX](../uniform-area-gap.tex) · [HexagonMath · 2612.04717v1](https://hexagonmath.org/2612.04717v1) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Stability · 稳定性 · 98–147](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L98-L147) · [Certificate · 有理证书 · 163–235](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L163-L235) · [Closed targets · 闭目标 · 309–337](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L309-L337) · [Norms · 范数 · 436–500](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L436-L500)

<a id="en"></a>

## English review

The checks below apply to the signed GitHub copy. They include a separate AI reading of the proof. No contradiction was found in the steps checked. Human verification is pending. There is no full Lean proof.

### Claim under review

Put $\delta=10257/2000000$ and $\Lambda=1+\delta$. A complete two-sided stable minimal immersion without boundary and of finite area in a complete hyperbolic three-manifold has area strictly greater than $\Lambda\pi|\chi|$. For $\pi_1$-injective maps of closed surfaces with $\chi<0$ the lower bound is weak. In the orientable setting of K3 3.12 the bounds leave the exact infimum open.

<a id="map-en"></a>

### Theorems and proof locations

The number opens the statement. Each page is its first page in the PDF. The other links point to steps to inspect.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L41-L49) | 1 | [98–147](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L98-L147) · [163–235](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L163-L235) · [237–304](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L237-L304) | Control flux at zeros and at infinity before testing stability globally. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L54-L66) | 2 | [309–337](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L309-L337) · [339–417](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L339-L417) · [418–434](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L418-L434) | Track changes of target and the degree of the cover of genus two. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L76-L87) | 2 | [438–470](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L438-L470) · [472–484](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L472-L484) · [486–500](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L486-L500) | Distinguish ordinary cohomology from the image of compact supports. |

### How the proof works

Write the principal curvatures as $\pm s$ and $q=1+s^2$. For nonzero Hopf differential the key inequality is $\int(1-s^2)>\delta\int q$. Adding $\int q=2\pi|\chi|$ gives twice the desired area bound. For a totally geodesic immersion the area itself equals $2\pi|\chi|$. At an umbilic the bounded vector field has vanishing flux through shrinking circles. At infinity the cutoff error is at most $2\lVert X\rVert_1/R$. Finite Dirichlet energy and boundedness of the test on a finite-area surface then allow compactly supported approximation.

Let $J_g$ be the infimum for a closed oriented genus-$g$ source over complete orientable targets. Replacing the target can preserve the infimum while changing every competitor. In the closed-target approximation a shortest essential loop in the strictly convex compact core is an ambient local geodesic. If it became nullhomotopic it would lift to a closed geodesic in hyperbolic space. This explains the required injectivity.

### Check and result

**Exact sign check.** [163–235](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L163-L235) · [269–304](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L269-L304)

The [polynomial check](../anc/verify_gap.py) and a separate coefficient computation gave minimum Bernstein coefficient $1373/50000$ for $B_{\ast}$. For $A$ the terminal counts at depths 1 through 6 were $(3,3,2,6,6,8)$. For $D$ at depths 2 through 8 they were $(8,18,32,52,156,78,8)$. The totals are 28 and 352. Nonnegativity alone would leave a gap. The two positive lower-corner coefficients have at least one positive basis weight below the top edge of each square, including the vertical edges. Finally $195\cdot10257-2000000=115>0$.

<a id="test-en"></a>

### Additional check

**Upper bound and normalization.** [418–434](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L418-L434) · [486–500](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L486-L500)

The [mesh check](../anc/verify_triangles.py) has 91 vertices and 144 positive determinants. Rounding the numerator radicals up and denominator radicals down gives $\sum m=2861583189496163$. Multiplying by $24/10^{16}$ gives $6.8677996547907912<6.868$. A connected degree $g-1$ cover of the genus-two source has Euler characteristic $-2(g-1)$. Consequently $2\pi\Lambda\le J_g/(g-1)\le J_2<6.868$. No minimizer in a closed target is asserted.

In finite volume, $\Lambda\pi x(\alpha)\le N_1(\alpha)\le2\pi x(\alpha)$ holds on ordinary real cohomology. The harmonic ratio requires $0\ne\alpha\in V_M$, the image of compact supports. Cauchy–Schwarz then gives $D(\alpha)\le1/\Lambda<195/196$.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/reviews/uniform-area-gap-review.md#en) · 26 December 2026

**Source note.** The review supplies a closed-product argument for smooth convex boundary.

**Suggested clarification at [323–330](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/uniform-area-gap.tex#L323-L330).** FHS §7 discusses the mean-convex extension. Meeks–Yau 5 has a real-analytic hypothesis. For the smooth product one can extend the metric to $S_g\times S^1$. In short outward normal collars strict convexity makes the tangential metric increase. Collapse each collar normally to its end leaf. On the remaining cylinder interpolate the interval coordinate smoothly, constant near the joins. Enlarge the outside metric away from the joins so the retraction strictly contracts outside $K$.

FHS 1.1 applies in the closed irreducible product since the surface is still incompressible. For the minimizer $u\simeq f_i$ the retraction gives $ru\simeq rf_i=f_i$, even though the retraction on the closed product is not homotopic to its identity. An immersed open patch outside loses positive area. Uniform and strong $W^{1,2}$ smoothing of the Lipschitz composite as in [337](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/uniform-area-gap.tex#L337) preserves homotopy and the strict inequality, a contradiction. The maximum principle excludes boundary contact. In the interior both spaces are aspherical and the map induces a fundamental group isomorphism. All interior competitors are competitors in the closed product. FHS 2.1 now applies to the immersed least-area homotopy equivalence without boundary. This gives no attainment assertion for the infimum over closed targets.

**Periods and ends.** At [438–470](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/uniform-area-gap.tex#L438-L470) each closed test form has compact support in one exhaustion stage. Local weak convergence preserves the finitely many periods. Compact boundary variations preserve them by Stokes, supplying PLNPR 2.10. Zero restriction makes the regular slices null-homologous. Pair essential parallel circles with opposite signs and multiplicities. The ratio of area to squared systole of a cusp torus is constant. Filling the other circles by disks gives $F\le C\ell^2$ beyond the test supports. Coarea gives $-F'\ge\ell$, hence $(\sqrt F)'\le-1/(2\sqrt C)$ almost everywhere while positive. Singular decrease only shortens this interval.

**Sources**  [Freedman–Hass–Scott, Thms. 1.1, 2.1, §7](https://www.math.ucdavis.edu/~hass/Research/Papers/Minimal/FreedmanHassScott82.pdf) · [Meeks–Yau, Thm. 5, p. 161](https://archive.ymsc.tsinghua.edu.cn/pacm_download/59/11046-Shing-Tung_Yau_57.pdf) · [PLNPR v1, Props. 2.10–11, Lemmas 3.12–13](https://arxiv.org/pdf/2612.09825v1#page=11)

<a id="zh"></a>

## 中文审查

本报告核对 GitHub 署名版，包含另一路 AI 独立读稿。所查步骤中尚未发现矛盾。全文仍待人工理解和核验，尚无完整 Lean 证明。

### 所核命题

令 $\delta=10257/2000000$、$\Lambda=1+\delta$。完备双曲三维流形中，若双侧稳定极小浸入完备、无边界且面积有限，则面积严格大于 $\Lambda\pi|\chi|$。对 $\chi<0$ 的闭曲面的 $\pi_1$ 单射映射，下界是非严格的。K3 3.12 可定向情形的下确界精确值仍未确定。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号查看陈述。页码为陈述在 PDF 中的起始页，行号链接到需要核读的论证。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L41-L49) | 1 | [98–147](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L98-L147) · [163–235](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L163-L235) · [237–304](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L237-L304) | 先控制零点与无穷远通量，再作全局稳定性检验。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L54-L66) | 2 | [309–337](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L309-L337) · [339–417](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L339-L417) · [418–434](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L418-L434) | 追踪目标流形的变动及覆盖属二曲面的次数。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L76-L87) | 2 | [438–470](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L438-L470) · [472–484](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L472-L484) · [486–500](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L486-L500) | 区分普通上同调与紧支上同调的像。 |

### 证明如何推进

记主曲率为 $\pm s$，令 $q=1+s^2$。Hopf 微分不恒为零时，核心不等式为 $\int(1-s^2)>\delta\int q$。两边都加上 $\int q=2\pi|\chi|$，左边恰是面积的两倍。全测地时面积本身等于 $2\pi|\chi|$。脐点附近向量场有界，缩小圆周时通量趋零。无穷远处截断误差至多 $2\lVert X\rVert_1/R$。测试函数有界、Dirichlet 能量有限，加上曲面面积有限，便可用紧支函数逼近。

$J_g$ 固定闭定向属 $g$ 的源曲面，在完备可定向目标中取下确界。改变目标后即使每个竞争者都变了，下确界仍可能相同。逼近闭目标时，严格凸紧核心内每个非平凡自由同伦类的最短环路也是环境中的局部测地线。若在环境中可缩，就能提升成双曲空间内的闭测地线，矛盾。这解释了单射性为何保留。

### 复核过程与结果

**精确符号核查。** [163–235](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L163-L235) · [269–304](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L269-L304)

[多项式程序](../anc/verify_gap.py)和另一路系数计算都得到 $B_{\ast}$ 的最小 Bernstein 系数 $1373/50000$。$A$ 在深度 1 至 6 的终止方块数为 $(3,3,2,6,6,8)$，$D$ 在深度 2 至 8 的计数为 $(8,18,32,52,156,78,8)$，合计分别为 28 和 352。仅有非负性还缺一步。每个方块两个下角的系数严格为正，顶边以下至少有一个相应基函数取正值，竖边上也成立。另有 $195\cdot10257-2000000=115>0$。

<a id="test-zh"></a>

### 补充核查

**上界与归一化。** [418–434](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L418-L434) · [486–500](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L486-L500)

[三角剖分程序](../anc/verify_triangles.py)核对了 91 个顶点和 144 个正行列式。分子根式向上、分母根式向下估计，得 $\sum m=2861583189496163$，乘以 $24/10^{16}$ 得 $6.8677996547907912<6.868$。属二曲面的 $g-1$ 重连通覆盖的欧拉示性数为 $-2(g-1)$。故 $2\pi\Lambda\le J_g/(g-1)\le J_2<6.868$。这没有断言在闭目标中存在取到下确界的映射。

有限体积情形下，普通实上同调上有 $\Lambda\pi x(\alpha)\le N_1(\alpha)\le2\pi x(\alpha)$。调和范数比值则要求 $0\ne\alpha\in V_M$，即来自紧支上同调。此时 Cauchy–Schwarz 给出 $D(\alpha)\le1/\Lambda<195/196$。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/reviews/uniform-area-gap-review.md#zh) · 2026 年 12 月 26 日

**引文说明**　为光滑严格凸边界补充闭积归约。

**建议补充 [323–330](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/uniform-area-gap.tex#L323-L330) 的边界引证。** FHS 第 7 节说明平均凸边界的推广，直接使用 Meeks–Yau 定理 5 时须注意其实解析条件。这里可把光滑度量延到 $S_g\times S^1$。严格凸保证两端短外法向领圈的切向度量向外严格增加，沿法线各自压回端面。在外部余下的柱体上光滑插值区间坐标，接头附近取常值。远离接头处放大外部度量，使回缩在 $K$ 外严格缩短。

闭积不可约，曲面仍不可压，适用 FHS 定理 1.1。对极小浸入 $u\simeq f_i$，回缩给出 $ru\simeq rf_i=f_i$，无需回缩在整个闭积上同伦于恒等。若有开片在外，其面积严格减小。按 [337](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/uniform-area-gap.tex#L337) 对 Lipschitz 复合作一致且强 $W^{1,2}$ 的光滑逼近，仍保持同伦类及严格不等式，矛盾。最大原理排除触界。在内部，映射诱导基本群同构，两空间万有覆盖可缩，故为同伦等价。内部竞争者也是闭积内的竞争者，此时才在无边界的内部用 FHS 定理 2.1。该补证只用于中间步骤，闭目标下确界的取到性仍需另论。

**周期与尖点。** [438–470](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.12/uniform-area-gap.tex#L438-L470) 每个闭测试形式的紧支撑都落在穷竭的某一级，局部弱极限逐项保持有限个周期。Stokes 公式保证紧支边界变分保周期，符合 PLNPR 命题 2.10。限制类为零使正则切片零调。本质平行圈按重数反向配对，环面面积与最短本质圈长度平方之比恒定。其余圈填盘，在测试支撑以外换尾得 $F\le C\ell^2$。余面积给出 $-F'\ge\ell$，故正值区间上几乎处处 $(\sqrt F)'\le-1/(2\sqrt C)$。单调函数的奇异下降只会缩短该区间。

**原文定位**  [Freedman–Hass–Scott, Thms. 1.1, 2.1, §7](https://www.math.ucdavis.edu/~hass/Research/Papers/Minimal/FreedmanHassScott82.pdf) · [Meeks–Yau, Thm. 5, p. 161](https://archive.ymsc.tsinghua.edu.cn/pacm_download/59/11046-Shing-Tung_Yau_57.pdf) · [PLNPR v1, Props. 2.10–11, Lemmas 3.12–13](https://arxiv.org/pdf/2612.09825v1#page=11)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/22c26b59e80a523c1d779a54f11fe19fc164c2e0) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L516-L520) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.tex#L522)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and 64 dpi grayscale rendering of all 14 pages. The checks above concern specific arguments. Peer review and a comprehensive priority search are outside their scope.

禁用外部命令后，使用 pdfLaTeX 编译三遍。全部 14 页的提取文本和 64 dpi 灰度渲染均与仓库 PDF 一致。以上证明审查只覆盖列明的推理，不构成同行评审或全面查新。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>c21a6542d1ec9be2434d052a2cf9028b328e6552c6d1e297836da65010a3ac62</code> |
| TeX | <code>c753fca481e0a5e7c5155e117011f5bd2de7c590dd2e6afd71e352f7001c1776</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 04](../../1.24/reviews/jones-fillings-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 06](../../3.37/reviews/sharp-linear-dimensions-review.md)
