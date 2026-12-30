# Rotation arcs on canonical components of Montesinos knots

**24 / 33 · K3 1.85 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-montesinos-rotation-arcs)** · [PDF](../montesinos-rotation-arcs.pdf) · [LaTeX](../montesinos-rotation-arcs.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 52–89](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L52-L89) · [Local equations · 局部方程 · 291–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L291-L352) · [Initial forms · 首项 · 372–400](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L372-L400) · [Descent · 下降 · 402–452](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L402-L452)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For three-tangle Montesinos knots with hyperbolic base triangle and odd denominators of greatest common divisor one, the canonical character curve is defined over the rationals and contains an arc of rotation characters.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L66-L76) | 1 | [324–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L352) · [432–438](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L432-L438) | Check the descent at odd primes separately from the prime two. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L80-L86) | 2 | [453–470](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L453-L470) · [524–565](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L524-L565) · [570–639](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L570-L639) | Track the two complete lifts on the claimed component for odd pretzels. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L88-L90) | 2 | [166–174](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L166-L174) | Separate existence on a conjugate curve, faithfulness off a countable set and stabilization. |

### How the proof works

The descent argument tracks the component containing the complete character. An odd prime can divide two orders at once. That case needs a two-variable relation and a square-free initial form. Control of odd inertia still leaves the prime two and the real arc construction to check.

### Check and result

In characteristic three take $a=b=3$, vanishing gradient and $\lambda=\pm1$. With $U=X-\lambda V$ and weights $(4,2)$, the initial form is $U^3+CUV^4+C'V^6$ with $C\ne0$. The last coefficient need not vanish. The derivative in $U$ is $CV^4$, coprime to the initial form since it contains $U^3$.

<a id="test-en"></a>

### Additional check

**Source lines** [182–191](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L182-L191) · [324–331](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L331) · [351–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L351-L352)

At an odd residue characteristic, the involution $Q\mapsto-Q$ has invariant parameter $Q^2$. At the point used in the proof, $(x+yz)^2=(1-y^2)(1-z^2)\ne0$, so $D_x$ is a unit. Holding $y,z$ fixed, Taylor expansion of $Q^2=4D$ modulo $Q^3$ gives $x-\bar x=Q^2/(4D_x)$. The coefficient is invertible, which is the local coordinate test needed for the change of invariant parameters. This test presupposes a relative deformation satisfying the power relations. It cannot be reused in characteristic two.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/reviews/montesinos-rotation-arcs-review.md#en) · 26 December 2026

**Source note.** The published Porti Proposition 4.25 corresponds to Proposition 9.10 in v2.

At [103–119](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L103-L119) and [153–161](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L153-L161) the mirrored triangle has no interior cone point and no shape parameter. Porti gives a path with the specified limiting holonomy. Proposition 4.25 uses the journal numbering, corresponding to 9.10 in v2. At [233–244](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L233-L244) the first fibre variation is normal translation through the incenter, giving equal nonzero pairings with the three oriented normals and hence a common lift sign. The angles below $\pi$ meet Kojima's bound. Local smoothness along the decreasing path and at the cusp keeps the marked character on a single component. The real reflection point is smooth and selects the same component for the conjugate path.

At [278–289](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L278-L289) and [324–351](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L324-L351) the sign action fixes $Y'$ and negates $Q$. For odd $p$, averaging gives even representatives. Since $(x+yz)^2=(1-y^2)(1-z^2)\ne0$ at the residual point, $D_x=-2(x+yz)$ is a unit. The relative deformation modulo $Q^3$ gives $[Q^2]X=1/(4D_x)$ at fixed $Y'$. The invariant source thus has coordinates $X,Y'$. At a characteristic-zero root with $Q=0$ the odd function $t$ has zero derivative, so $t=O(Q^3)$ and the second coefficient calculation is legitimate. Distinct projective curves have distinct contractions because their separating functions admit even lifts. Inertia would give two height-one factors with identical reduction and hence a repeated initial factor. This argument does not assume the sign quotient is unramified there.

For odd pretzels [457–484](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L457-L484) derive the equations without dividing by $t$ at the triangle. Chen 3.10 assumes $t\ne0$. At [491–522](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L491-L522) the chamber area selects $s_i^0=-2\cos(\pi/n_i)$ and the simple roots give a unique germ in $r=1/w$. On the dense open set $q=\tau/t$ and $t^2$ recover $t\tau$ and $\tau^2$. At [531–554](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L531-L554) the Jacobian at infinity has eigenvalues $1,-2,-2$ after row rescaling. Both continuations meet the same smooth point there. The marked incidence and these continuation steps are essential for identifying the component.

At [411–429](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L411-L429) in characteristic two a traceless matrix has equal diagonal entries. The commutator of two such matrices is scalar, so it cannot equal $cS_1$ with $c\ne0$ and $S_1$ nonscalar. This excludes the proposed first-order variation of $t$. Differentiating the determinant identity then gives $B_2C_2\,dA_2=0$. This argument uses the nonzero residual factors and the specified components on which cancellation was justified.

**Sources**  [Porti, journal numbering, Thm. 1.1, Props. 2.1, 4.6, 4.25, Remarks 4.1, 4.3 and Lemma 4.13](https://www.numdam.org/item/10.5802/aif.2820.pdf#page=25) · [Porti v2, Prop. 9.10, p. 34](https://arxiv.org/pdf/1003.2494v2#page=34) · [Kojima, Main Theorem and §7.5](https://arxiv.org/pdf/math/9809034) · [Hodgson–Kerckhoff, pp. 48–49](https://doi.org/10.4310/jdg/1214460606) · [Heusener–Porti, Prop. 4.2, p. 14](https://arxiv.org/pdf/math/0302075v2#page=14) · [Chen v4, Prop. 3.10, p. 7](https://arxiv.org/pdf/1706.06385v4#page=7)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对底三角形双曲、三个分母均为奇数且整体互素的由三个有理缠结构成的 Montesinos 结，规范特征曲线定义在有理数域上并含旋转特征弧。三个分母允许两两有公因子。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L66-L76) | 1 | [324–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L352) · [432–438](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L432-L438) | 分别检验奇素数及素数二处的下降。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L80-L86) | 2 | [453–470](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L453-L470) · [524–565](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L524-L565) · [570–639](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L570-L639) | 在奇数扭转的 pretzel 情形追踪两个完备提升所在的分支。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L88-L90) | 2 | [166–174](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L166-L174) | 区分共轭曲线上的存在性、可数集外的忠实性与链稳定。 |

### 证明如何推进

下降论证要始终追踪含完备特征的分支。一个奇素数可能同时整除两个阶，此时要用二变量关系及无重因子的首项。控制奇素数惯性群后，还要分别处理素数二和实弧构造。

### 复核过程与结果

在特征三下取 $a=b=3$、梯度消失且 $\lambda=\pm1$。置 $U=X-\lambda V$ 并取权 $(4,2)$，首项为 $U^3+CUV^4+C'V^6$，其中 $C\ne0$。末项系数不必为零。对 $U$ 求导得 $CV^4$，因原式含 $U^3$ 而与之互素。

<a id="test-zh"></a>

### 补充核查

**源码行号** [182–191](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L182-L191) · [324–331](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L331) · [351–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L351-L352)

奇剩余特征下，对合 $Q\mapsto-Q$ 的不变参数为 $Q^2$。在证明所用点，$(x+yz)^2=(1-y^2)(1-z^2)\ne0$，所以 $D_x$ 可逆。固定 $y,z$，把 $Q^2=4D$ 作 Taylor 展开并模去 $Q^3$，得到 $x-\bar x=Q^2/(4D_x)$。系数可逆，满足替换不变参数所需的局部坐标检验。这里仍需相对形变满足幂关系，此检验不能照搬到特征二。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/reviews/montesinos-rotation-arcs-review.md#zh) · 2026 年 12 月 26 日

**引文说明**　Porti 刊本命题 4.25 对应预印本 v2 命题 9.10。

[103–119](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L103-L119) 与 [153–161](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L153-L161) 的镜边三角形无内部锥点，指定角度后形状唯一。Porti 给出极限为指定 holonomy 的形变。命题 4.25 用刊本编号，在预印本 v2 中对应命题 9.10。[233–244](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L233-L244) 纤维首个非零变化是过内心的法向平移，与三条定向法向量的配对相等且非零，故三个提升只有一个共同符号。小于 $\pi$ 的角满足 Kojima 的角度限制。沿降角路径及尖点的局部光滑性保证标记特征留在同一分支。实反射点光滑，复共轭路径也选中这一分支。

[278–289](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L278-L289) 与 [324–351](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L324-L351) 符号作用固定 $Y'$ 并将 $Q$ 变为 $-Q$。奇素数处可平均取偶代表。剩余点满足 $(x+yz)^2=(1-y^2)(1-z^2)\ne0$，故 $D_x=-2(x+yz)$ 可逆。模 $Q^3$ 的相对变形在固定 $Y'$ 时给出 $[Q^2]X=1/(4D_x)$，所以不变源环可用 $X,Y'$ 作坐标。特征零且 $Q=0$ 的根处，奇函数 $t$ 一阶导数为零，故 $t=O(Q^3)$，可以比较二阶项。区分射影曲线的函数可偶提升，故不同曲线的收缩素理想不同。若惯性移动分支，会产生两个约化相同的高度一因子，迫使初始式含重因子。这里无须假定符号商在二面体点无分歧。

奇数 pretzel 情形，[457–484](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L457-L484) 自行推导迹方程，避开了 Chen 命题 3.10 的 $t\ne0$ 限制。[491–522](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L491-L522) 由基本室面积锁定 $s_i^0=-2\cos(\pi/n_i)$，单根给出以 $r=1/w$ 为参数的唯一曲线芽。在稠密开集上由 $q=\tau/t$ 及 $t^2$ 恢复 $t\tau,\tau^2$。[531–554](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L531-L554) 无穷远处的雅可比矩阵按行缩放后特征值为 $1,-2,-2$，两条延拓路径落在同一光滑点。选定标记分支还需要这些关联与延拓步骤。

[411–429](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.85/montesinos-rotation-arcs.tex#L411-L429) 特征二时无迹矩阵的两个对角元相等，两个此类矩阵的交换子是标量，故不可能等于非零的非标量矩阵 $cS_1$，从而排除 $t$ 的所设一阶变形。再微分行列式恒等式得 $B_2C_2\,dA_2=0$。这里用到了剩余因子非零，消因子也只在稿件指定的分支上进行。

**原文定位**  [Porti, journal numbering, Thm. 1.1, Props. 2.1, 4.6, 4.25, Remarks 4.1, 4.3 and Lemma 4.13](https://www.numdam.org/item/10.5802/aif.2820.pdf#page=25) · [Porti v2, Prop. 9.10, p. 34](https://arxiv.org/pdf/1003.2494v2#page=34) · [Kojima, Main Theorem and §7.5](https://arxiv.org/pdf/math/9809034) · [Hodgson–Kerckhoff, pp. 48–49](https://doi.org/10.4310/jdg/1214460606) · [Heusener–Porti, Prop. 4.2, p. 14](https://arxiv.org/pdf/math/0302075v2#page=14) · [Chen v4, Prop. 3.10, p. 7](https://arxiv.org/pdf/1706.06385v4#page=7)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L667) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L670)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 20 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 20 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>1b28cfc1c7c783592a1c06fd3b34fa72e9a443dc1530f3e341367e578761c513</code> |
| TeX | <code>69d4f52069cedefba7f041ab9edec4703d88152090868f96b6f011d9b70829bf</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 23](../../1.49/reviews/freely-periodic-knots-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 25](../../1.75/reviews/knot-energies-review.md)
