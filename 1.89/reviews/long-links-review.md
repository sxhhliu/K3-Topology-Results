# Spaces of long links and knot exteriors

**11 / 33 · K3 1.89 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-long-links)** · [PDF](../long-links.pdf) · [LaTeX](../long-links.tex) · [HexagonMath · 2612.03843v1](https://hexagonmath.org/2612.03843v1) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Marking · 边界标记 · 257–295](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L257-L295) · [Orbit map · 轨道映射 · 311–356](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L311-L356) · [Figure 1 · 图一 · 543–583](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L543-L583) · [Fiber · 纤维 · 887–906](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L887-L906)

<a id="en"></a>

## English review

The checks below apply to the signed GitHub copy. They include a separate AI reading of the proof. No contradiction was found in the steps checked. Human verification is pending. There is no full Lean proof.

### Claim under review

For K3 1.89(a) the objects are smooth, labelled, parametrized long links fixed outside one box. Each component has the homotopy type of a finite product of long-knot components. Equal factors occur with multiplicity. An empty product is a point. This model does not answer the arbitrary ambient manifold or infection questions 1.89(b,c).

<a id="map-en"></a>

### Theorems and proof locations

The number opens the statement. Each page is its first page in the PDF. The other links point to steps to inspect.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L127-L135) | 1 | [311–356](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L311-L356) · [661–701](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L661-L701) | Check zero framings, labelled strands and multiplicities of equal factors. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L153-L162) | 2 | [380–415](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L380-L415) · [452–539](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L452-L539) · [585–659](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L585-L659) · [677–693](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L677-L693) | Separate the two end terms of the exact sequence at the root. |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L177-L190) | 2 | [736–784](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L736-L784) · [803–834](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L803-L834) · [847–906](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L847-L906) | Track the moving arc, the strict fiber and the direction of concordance. |

### How the proof works

A parametrized thickening adds a framing on each interval. Closing a pushoff by fixed arcs detects the integer of $\Omega SO(2)$ and selects a contractible zero component. The ball action on this thick-link component has a stabilizer identified, up to weak equivalence, with the exterior group using identity jets on the boundary. Thus the component is modeled by the classifying space of the relative diffeomorphism group.

The support theorem treats compact connected smooth three-dimensional submanifolds of $S^3$ with connected nonempty boundary. After cutting disks and annuli, the higher-genus piece has a root $W$ meeting its boundary $S$. In the restriction fibration one fixes the whole of $S$ and leaves the frontier tori free. The vanishing of $\pi_0\operatorname{Diff}(W\ \mathrm{rel}\ S)$ gives surjectivity from the supported classes. The vanishing of $\pi_1$ gives injectivity by preventing a loop on the root from killing a relative class.

### Check and result

**Counting factors in Figure 1.** [543–583](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L543-L583) · [630–659](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L630-L659) · [705–716](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L705-L716)

Deleting the root leaves branches with $4,2,1$ vertices. Each is attached by exactly one edge. The four vertices in the first branch glue together to form a single $Q_1$, so the tree contributes three regions in all. Counting all seven edges separately would double count nested supports. The combinatorial check was repeated for all $\sum_{j=2}^6j^{j-1}=8476$ rooted labelled trees of orders two through six, checking coverage, disjointness and one attachment per branch. This test presupposes a tree. The separation of each torus in $S^3$ is the geometric reason a tree occurs.

Arbitrary disjoint incompressible tori with pairwise disjoint outer regions only give the injection proved at [707–727](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L707-L727). Surjectivity requires the prescribed system. This also explains why repeated factors in A carry no further permutation quotient.

<a id="test-en"></a>

### Additional check

**One moving strand.** [736–775](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L736-L775) · [803–826](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L803-L826) · [865–906](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L865-L906)

With $m\ge2$ the auxiliary manifold has one boundary of genus $m-1$ and the specified tori. Even when $m=2$ and the product is empty there is no sphere boundary. In [Myers, Theorem 1.1 and p. 117](https://openresearch.okstate.edu/bitstreams/b948a900-c087-4041-a3c5-8ccea8ee57fe/download#page=3) the new arc lies at height one. Adjoining the stationary strands gives a ribbon concordance from $C$ to $L$. The distinguished piece touching the genus-$m$ boundary recovers the excellent exterior, so changing it distinguishes the compact exteriors.

The construction of $\Phi$ holds the other strands fixed, so $p_i\Phi$ is constant. Therefore deletion $p_i$ is nullhomotopic. For its strict fiber $F$ in the chosen component, path lifting gives transitivity on $\pi_0F$. The stabilizer is the trivial image of $(p_i)_*$. Since the base is aspherical, each component of $F$ maps by a homotopy equivalence to the total component. The entire fiber need not be connected.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/reviews/long-links-review.md#en) · 26 December 2026

**Source note.** Waldhausen’s Lemma 5.3 supplies the boundary-parallelism step.

At [347–364](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L347-L364) the connected exterior lies on one side of each interior sphere, leaving a ball inside the manifold on the other side. Fixing the whole nonempty boundary includes every compressible component. At [585–612](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L585-L612) the root remains irreducible after cutting along incompressible tori. Every boundary torus other than the fixed surface $S$ is incompressible, so the Main Theorem gives $\pi_1\mathrm{Diff}(W\ \mathrm{rel}\ S)=0$. The separate assertion about components uses the restriction to the whole closed surface of genus at least two.

At [452–538](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L452-L538) two Seifert faces would glue fiberwise even for a self-gluing, since every relative annular twist has a fiber-preserving representative. Minimality therefore supplies a simple or interval-bundle side. Its old face is fixed and has no Euler-zero component. Proposition 3.2 or Lemma 2.1 supplies an isotopy whose restriction kills the annular twist relative to both circles. Relative uniqueness and Lemma 1.3(i) allow the torus marking to be forgotten. The identity component of the relative annulus group is contractible.

At [803–821](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L803-L821) insert Waldhausen's Lemma 5.3. The enlarged piece is irreducible and both $F_j$ and a target boundary torus $G$ are incompressible. In the lemma take $H=F_j$ with the identity as initial covering and the proposed homotopy into $G$. The resulting parallel closed subsurface of $G$ equals $G$. The product cannot face $S_n$ or end at a torus essential in $Q_j$. The whole nontrivial knot exterior is also not a torus product. This fills the omitted implication. The argument concerns 1.89(a) only.

**Sources**  [Hatcher–McCullough, Main Theorem, Lemmas 1.3 and 2.1, Prop. 3.2, §§3–4, pp. 92, 97, 99, 102, 104, 106–107](https://arxiv.org/pdf/math/9712260#page=2) · [Waldhausen, Lemma 5.3, p. 73](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/haken.pdf#page=19)

<a id="zh"></a>

## 中文审查

本报告核对 GitHub 署名版，包含另一路 AI 独立读稿。所查步骤中尚未发现矛盾。全文仍待人工理解和核验，尚无完整 Lean 证明。

### 所核命题

K3 1.89(a) 讨论固定盒子外保持标准、有标号且参数化的光滑长链环。每个道路分支的同伦型是有限个长结分支的乘积。相同因子保留重数，空积为一点。此模型未回答 1.89(b,c) 的一般环境流形和感染操作问题。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号查看陈述。页码为陈述在 PDF 中的起始页，行号链接到需要核读的论证。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L127-L135) | 1 | [311–356](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L311-L356) · [661–701](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L661-L701) | 核对零标架、有标号的股及重复因子的重数。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L153-L162) | 2 | [380–415](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L380-L415) · [452–539](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L452-L539) · [585–659](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L585-L659) · [677–693](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L677-L693) | 分别核对根块正合列左右两端的消失。 |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L177-L190) | 2 | [736–784](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L736-L784) · [803–834](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L803-L834) · [847–906](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L847-L906) | 追踪移动弧、严格纤维和协和方向。 |

### 证明如何推进

将各股加厚并参数化后，每条区间多出一个标架选择。用固定外弧闭合推离曲线，链环数读出 $\Omega SO(2)$ 的整数分支，并选出可缩的零分支。球的相对微分同胚群作用在相应的加厚链环分支上。边界各阶喷射固定为恒等后，稳定子与外部的相对微分同胚群弱等价，因此可以用后者的分类空间描述分支。

支撑定理处理 $S^3$ 中紧致、连通且边界非空连通的光滑三维子流形。沿圆盘、环带切割后，对高属边界块取接触其边界 $S$ 的根块 $W$。限制纤维化中固定整个 $S$，让前沿环面自由移动。$\pi_0\operatorname{Diff}(W\ \mathrm{rel}\ S)$ 消失，保证每个类都能改成支撑在根块之外。$\pi_1$ 消失，保证根块上的环路不会消去外侧的相对类，从而得到单射。

### 复核过程与结果

**图一到底给几个因子。** [543–583](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L543-L583) · [630–659](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L630-L659) · [705–716](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L705-L716)

删去根顶点后，各枝分别有 $4,2,1$ 个顶点，每枝恰由一条边接回根。第一枝的四块要粘成一个完整的 $Q_1$，整图共贡献三个区域。若按七条边逐条计数，会重复计入嵌套的支撑。对二至六个顶点的全部 $\sum_{j=2}^6j^{j-1}=8476$ 棵有根标号树，逐一复算了覆盖、互不重叠和每枝仅一条接边。有限计算预先假设对偶图是树。几何上，树来自每个环面都分离 $S^3$。

任取互不相交的不可压环面，要求远离边界的一侧两两不交，[707–727](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L707-L727) 只证明相应映射单射。满射还要用指定的分解系统。根块固定后各支撑独立，这也解释了为何定理 A 不再对相同因子取置换商。

<a id="test-zh"></a>

### 补充核查

**只移动一股。** [736–775](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L736-L775) · [803–826](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L803-L826) · [865–906](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L865-L906)

当 $m\ge2$ 时，辅助流形的边界由一张属 $m-1$ 的曲面和指定的环面组成。即使 $m=2$ 且乘积为空，也没有球面边界。依 [Myers 定理 1.1 及第 117 页](https://openresearch.okstate.edu/bitstreams/b948a900-c087-4041-a3c5-8ccea8ee57fe/download#page=3) 的约定，新弧位于高度一。接回其余静止的股，得到从 $C$ 到 $L$ 的带状协和。与属 $m$ 边界相接的特征块能恢复所构造的 excellent 外部，因此可以区分所得紧外部的同胚型。

同伦等价 $\Phi$ 所表示的运动保持其余各股不动，故 $p_i\Phi$ 为常值，遗忘映射 $p_i$ 零伦。在选定分支内取严格纤维 $F$，道路提升给出在 $\pi_0F$ 上的传递作用，稳定子是 $(p_i)_*$ 的平凡像。底空间的高阶同伦群消失，因而 $F$ 的每个道路分支嵌入总分支都是同伦等价。整个纤维仍可能不连通。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/reviews/long-links-review.md#zh) · 2026 年 12 月 26 日

**引文说明**　边界平行步骤可补引 Waldhausen 引理 5.3。

[347–364](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L347-L364) 外部连通，内嵌球面的另一侧在流形内围球，故不可约。固定非空全边界包含所有可压分量。[585–612](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L585-L612) 沿不可压环面切开保留不可约性，根块除固定面 $S$ 外的边界环面皆不可压，主定理给 $\pi_1\mathrm{Diff}(W\ \mathrm{rel}\ S)=0$。分支群消失另用属至少二的整个闭面限制。

[452–538](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L452-L538) 相对环带扭转均有保纤维代表，两个 Seifert 面即使自粘也能合并。极小性保证一侧为简单块或区间丛。固定旧面无欧拉数零的分量，命题3.2或引理2.1给出的同痕限制到环带，逐点固定两端并消去扭数。相对唯一性与引理1.3(i)允许忘掉环面标记，相对环带群恒等分支可缩。

[803–821](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.89/long-links.tex#L803-L821) 应补引 Waldhausen 引理5.3。扩大块不可约，$F_j$ 与目标边界环面 $G$ 皆不可压。取 $H=F_j$，初始覆盖为恒等，以所设同伦移入 $G$。所得平行闭子面只能是整个 $G$。乘积侧不能朝向 $S_n$，也不能止于 $Q_j$ 内的本质环面，整个非平凡结外部亦非环面乘积。此处推论可补齐，仅涉及1.89(a)。

**原文定位**  [Hatcher–McCullough, Main Theorem, Lemmas 1.3 and 2.1, Prop. 3.2, §§3–4, pp. 92, 97, 99, 102, 104, 106–107](https://arxiv.org/pdf/math/9712260#page=2) · [Waldhausen, Lemma 5.3, p. 73](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/haken.pdf#page=19)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/22c26b59e80a523c1d779a54f11fe19fc164c2e0) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L1074-L1078) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.89/long-links.tex#L1080)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and 64 dpi grayscale rendering of all 14 pages. The checks above concern specific arguments. Peer review and a comprehensive priority search are outside their scope.

禁用外部命令后，使用 pdfLaTeX 编译三遍。全部 14 页的提取文本和 64 dpi 灰度渲染均与仓库 PDF 一致。以上证明审查只覆盖列明的推理，不构成同行评审或全面查新。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>070c4870be4d5013acd9ee6657f5966c6d1570319d65b9371c49f204f6e41db0</code> |
| TeX | <code>baeba9af5c46c9ee09e71ddeb1ed5ba4a7dc16a0fe18c2cbf8eb0f52d1ce92b3</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 10](../../1.64/reviews/braid-lifts-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 12](../../2.40/reviews/extremal-dilatation-review.md)
