# Uniform linearity of graph manifold groups

**03 / 33 · K3 3.37 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-uniform-linearity)** · [PDF](../uniform-linearity.pdf) · [LaTeX](../uniform-linearity.tex) · [HexagonMath · 2612.04159v1](https://hexagonmath.org/2612.04159v1) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Combination · 拼接 · 285–356](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L285-L356) · [Characters · 特征标 · 693–787](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L693-L787) · [Spectrum · 谱估计 · 1299–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1299-L1360) · [Fields · 定义域 · 1530–1580](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1530-L1580)

<a id="en"></a>

## English review

The checks below apply to the signed GitHub copy. They include a separate AI reading of the proof. No contradiction was found in the steps checked. Human verification is pending. There is no full Lean proof.

### Claim under review

The group of a compact connected orientable irreducible graph manifold with empty or toroidal boundary has a faithful real representation in dimension at most $1372$. The smaller bound $686$ assumes the decomposition in A. These are bounds for the graph-manifold case of K3 3.37(b). D prescribes arbitrary real translations using a unipotent middle block of size six in dimension eight. The obstruction concerns these marked boundary actions on the disk with cone orders two and three.

<a id="map-en"></a>

### Theorems and proof locations

The number opens the statement. Each page is its first page in the PDF. The other links point to steps to inspect.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L97-L105) | 1 | [285–356](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L285-L356) · [793–887](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L793-L887) · [889–982](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L889-L982) | Check the full boundary lattice, leading shear coefficient and index at most two. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L139-L152) | 2 | [1197–1290](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1197-L1290) · [1299–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1299-L1360) · [1362–1413](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1362-L1413) | Separate the lower bounds from the proofs of finiteness. |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L171-L183) | 2 | [1422–1461](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1422-L1461) · [1469–1528](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1469-L1528) · [1530–1580](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1530-L1580) | Only sufficiency needs positive transcendence degree. |
| [D](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L220-L234) | 3 | [419–491](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L419-L491) · [992–1050](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L992-L1050) · [1061–1152](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1061-L1152) | Keep the marked fiber and unipotent middle block in the obstruction. |

### How the proof works

At a torus write the second fiber as $c^p z^q$ with $p\ne0$. Giving $c$ translation $-q/p$ makes the auxiliary coordinate $t-qs/p$ on $c^s z^t$ vanish on the second fiber and equal one on the first. Tensoring by the regular module of $E/7E$ gives every character the same chain pattern. A single homomorphism to $\mathbb Z/2$ deals with the topological reduction by a cover of degree at most two.

For a characteristic-zero field $K$ of positive transcendence degree, C gives the criterion $e=[K(\mu_\infty):K]<\infty$ and the bound $1372e$. The local transition polynomials have degree at most three over one number field. A single element of higher degree avoids the roots of every nonzero one. The degree of the final shear polynomial grows with path length. Its parameter remains transcendental. For algebraic extensions of $\mathbb Q$ only necessity follows here.

### Check and result

**A test at index seven.** [793–836](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L793-L836) · [838–887](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L838-L887) · [318–355](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L318-L355)

Take $(p,q)=(7,1)$. Modulo seven the fibers coincide, so testing characters on the pair alone loses the value on $c$. For each total character $\theta$, the line indexed by $\theta\chi^{-1}$ in the regular module pairs with the $\chi$-space of the initial module. This gives $2\cdot2+2\cdot2+6=14$ dimensions per character and $49\cdot14=686$ in total. Induction at index two gives $1372$.

The geometric transition matrix need only be nonzero. Entrywise seventh powers preserve this property. For example, off-diagonal entries $1,-1$ with zero diagonal give $t-t^2$ under the row and column choices. Equal exponents would cancel them. A reduced path of length $k>0$ has $k-1$ nonzero intervening factors in the leading coefficient, including an empty product when $k=1$.

<a id="test-en"></a>

### Additional check

**Two numerical checks.** [1299–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1299-L1360) · [1089–1107](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1089-L1107)

For $(a,b)=(2,3)$ the averaging factors $5/6$ and $7/6$ multiply to $35/36$. With $D$ edges counted with multiplicity in the relevant component, the doubled Euler circuit gives $\sqrt{35}/6\le\cos(\pi/D)$. Thus $D\ge\pi/\arcsin(1/6)\approx18.76159$, requiring at least 19 dimensions for a faithful unitary representation. The same threshold applies to the prime-characteristic minimum and the degree of a fibered cover. Over $\mathbb R$ a nontrivial unipotent can have infinite order, so the argument supplies no such lower bound for arbitrary real representations.

For D the four rows applied to $(-268,136,-23,-4,1)^t$ give zero. The last two entries are $-23-12+35$ and $-8+8$. The follow-up below checks why this relation splits the extension.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/reviews/uniform-linearity-review.md#en) · 26 December 2026

At [444–481](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L444-L481) the dual action gives $b'_pB_p=\beta_j(I-B_p)$, hence $\delta(\beta_j a)=\omega|_j$. Conjugation leaves $t_j=w+\beta_j a$. Adding $d(w,0)$ and evaluating on $(S,-\partial S)$ gives $-\sum t_j=-\Delta$. The boundary restriction image has sum zero. Reversing all orientations changes the sign only. GHJW's symmetric pairing applies to $V\oplus V^*$ over the reals.

At [639–689](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L639-L689) write the change as $tR$ with $\deg R\le5$. Choose $P$ of degree at most three with constant $R(0)/H(0)$ and cubic coefficient equal to the fifth coefficient of $R$. Then $(R-HP)/t$ has degree at most three even if $rx_0=x_5$. At [839–885](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L839-L885) weights $\pm7$ give at least one nonzero entry off the peripheral case. The image and its annihilator are real, so a zero pairing would remain zero upon complexification.

At [1061–1152](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L1061-L1152) the cusp splitting preserves the fifth difference relation on the extension. The last column is $(430,-260,35,8)^t$ and the null vector gives $\pi(e)=-96$. Thus $-e/96$ splits every parabolic extension in characteristic zero. After killing the column the additive coordinate takes values $a/2,a'/3$, forcing $r=h-a/2-a'/3$ before dimension counting. At [1368–1384](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L1368-L1384) compactness, asphericity and the nonpositively curved graph metric give Liu's virtual embedding. The quantitative obstruction has a separate determinant argument.

**Sources**  [GHJW, §3 (3.6), §8](https://arxiv.org/pdf/dg-ga/9510006#page=10) · [Liu, Thm. 1.1](https://arxiv.org/pdf/1110.1940v2#page=1)

<a id="zh"></a>

## 中文审查

本报告核对 GitHub 署名版，包含另一路 AI 独立读稿。所查步骤中尚未发现矛盾。全文仍待人工理解和核验，尚无完整 Lean 证明。

### 所核命题

对紧致、连通、可定向、不可约且边界为空或由环面组成的图流形，基本群有维数至多 $1372$ 的忠实实表示。较小的 $686$ 界要求定理 A 指定的分解。它们覆盖 K3 3.37(b) 的图流形情形。定理 D 用六阶幺幂中块在八维内实现任意给定的实平移量。相应障碍针对锥阶为二、三的圆盘底空间上的指定边界作用。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号查看陈述。页码为陈述在 PDF 中的起始页，行号链接到需要核读的论证。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L97-L105) | 1 | [285–356](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L285-L356) · [793–887](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L793-L887) · [889–982](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L889-L982) | 核对整个边界格、剪切最高次项以及至多为二的指数。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L139-L152) | 2 | [1197–1290](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1197-L1290) · [1299–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1299-L1360) · [1362–1413](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1362-L1413) | 分开核对三个量的下界及其有限性。 |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L171-L183) | 2 | [1422–1461](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1422-L1461) · [1469–1528](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1469-L1528) · [1530–1580](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1530-L1580) | 只有充分性方向要求正超越次数。 |
| [D](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L220-L234) | 3 | [419–491](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L419-L491) · [992–1050](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L992-L1050) · [1061–1152](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1061-L1152) | 下界须保留指定纤维作用和幺幂中块。 |

### 证明如何推进

把第二条纤维写成 $c^p z^q$，其中 $p\ne0$。令 $c$ 的平移量为 $-q/p$，则 $c^s z^t$ 的辅助坐标为 $t-qs/p$，在第二条纤维上取零，在第一条上取一。与 $E/7E$ 的正则模作张量积，使每个特征标都得到相同的链型。拓扑化简时，各块取值于二阶群的特征标拼成同一个到 $\mathbb Z/2$ 的同态，覆盖次数至多为二。

对超越次数为正的零特征域 $K$，定理 C 的判据为 $e=[K(\mu_\infty):K]<\infty$，相应上界为 $1372e$。局部过渡多项式都定义在同一个数域上，次数至多三。取一个次数更高的元素就能避开所有非零多项式的根。最后的剪切多项式次数随路径长度增长，这第二个参数仍须保留超越性。若系数域是 $\mathbb Q$ 的代数扩张，此处只得到必要性。

### 复核过程与结果

**特意选取指数为七的拼接。** [793–836](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L793-L836) · [838–887](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L838-L887) · [318–355](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L318-L355)

取 $(p,q)=(7,1)$。模七后两条纤维重合，只看这对纤维便丢失了特征标在 $c$ 上的值。对每个总特征标 $\theta$，正则模中标号为 $\theta\chi^{-1}$ 的直线与初始模的 $\chi$ 空间配对。求和后每个特征标有 $2\cdot2+2\cdot2+6=14$ 维，总维数 $49\cdot14=686$，指数为二时再诱导得到 $1372$。

几何过渡矩阵只需非零，逐项取七次幂仍保留这一性质。例如两个非对角项为 $1,-1$、对角项均为零，行列使用不同指数会给出 $t-t^2$，若使用同一指数就会抵消。长 $k>0$ 的约化路径在最高次项中恰有 $k-1$ 个非零中间配对，$k=1$ 时取空积。

<a id="test-zh"></a>

### 补充核查

**两项数值复算。** [1299–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1299-L1360) · [1089–1107](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1089-L1107)

取 $(a,b)=(2,3)$，两侧平均因子为 $5/6$、$7/6$，乘积为 $35/36$。设有关连通分支按重数计有 $D$ 条边。每条边正反各走一次的欧拉回路给出 $\sqrt{35}/6\le\cos(\pi/D)$，故 $D\ge\pi/\arcsin(1/6)\approx18.76159$。忠实幺正表示至少需要 19 维。相同门槛还约束素特征下的最小维数和纤维化覆盖的次数。实数域上非平凡幺幂元可有无限阶，因此这一步不能给任意忠实实表示同样的下界。

定理 D 的四行矩阵乘以 $(-268,136,-23,-4,1)^t$ 给出零向量。末两行为 $-23-12+35$ 和 $-8+8$。这项复算核对线性关系，下面的复审再说明它为何给出分裂。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/reviews/uniform-linearity-review.md#zh) · 2026 年 12 月 26 日

[444–481](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L444-L481) 对偶作用给出 $b'_pB_p=\beta_j(I-B_p)$，故 $\delta(\beta_j a)=\omega|_j$。共轭后右上角为 $t_j=w+\beta_j a$。加上 $d(w,0)$ 后在 $(S,-\partial S)$ 上取值得 $-\sum t_j=-\Delta$。限制像恰为边界和为零的超平面，全部反向只改变总符号。实系数下对 $V\oplus V^*$ 用 GHJW 的对称配对。

[639–689](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L639-L689) 把变化写成 $tR$，其中 $\deg R\le5$。令至多三次的 $P$ 的常数为 $R(0)/H(0)$，三次项系数取 $R$ 的五次项系数。则 $(R-HP)/t$ 至多三次，即使 $rx_0=x_5$ 也成立。[839–885](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L839-L885) 权 $\pm7$ 在非周边情形留下至少一个非零元。像和零化子有实定义，实配对若为零，复化也为零。

[1061–1152](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L1061-L1152) 尖点分裂使扩张仍满足五阶差分。末列为 $(430,-260,35,8)^t$，核向量给出 $\pi(e)=-96$。故 $-e/96$ 给出全局分裂。消去列后，加性坐标在两生成元取 $a/2,a'/3$，先迫出 $r=h-a/2-a'/3$ 再用维数界。[1368–1384](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/uniform-linearity.tex#L1368-L1384) 紧致、万有覆盖可缩及非正曲率图流形条件给出 Liu 的虚嵌入。定量障碍另由行列式证明。

**原文定位**  [GHJW, §3 (3.6), §8](https://arxiv.org/pdf/dg-ga/9510006#page=10) · [Liu, Thm. 1.1](https://arxiv.org/pdf/1110.1940v2#page=1)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/22c26b59e80a523c1d779a54f11fe19fc164c2e0) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1651-L1655) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.tex#L1657)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and 64 dpi grayscale rendering of all 20 pages. The checks above concern specific arguments. Peer review and a comprehensive priority search are outside their scope.

禁用外部命令后，使用 pdfLaTeX 编译三遍。全部 20 页的提取文本和 64 dpi 灰度渲染均与仓库 PDF 一致。以上证明审查只覆盖列明的推理，不构成同行评审或全面查新。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>b2d54e5d2f189e4c02f9e791128e75ae31127320accebc442f986d83099dd727</code> |
| TeX | <code>31fc571a5842735e193936a34aef80368ab3111f3b4dc1b0079eaf7134f158c7</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 02](../../2.28/reviews/denominators-and-axes-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 04](../../1.24/reviews/jones-fillings-review.md)
