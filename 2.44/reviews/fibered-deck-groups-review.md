# Prescribed deck groups for fibered covers of closed hyperbolic three-manifolds

**28 / 33 · K3 2.44 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-fibered-deck-groups)** · [PDF](../fibered-deck-groups.pdf) · [LaTeX](../fibered-deck-groups.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 31–47](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L31-L47) · [Free quotient · 自由商 · 48–83](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L48-L83) · [Total kernel · 总核 · 85–98](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L85-L98) · [Tameness · 可驯性 · 120–141](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L120-L141)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For each closed orientable hyperbolic three-manifold and each generator bound, one fibered finite cover realizes every infinite group within that bound as a deck group, with connected inverse image of the fiber.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L31-L38) | 1 | [75–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L75-L81) · [85–97](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L85-L97) | Construct the shared quotient before choosing any infinite deck group. |
| [5.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L120-L122) | 5 | [123–137](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L123-L137) | Distinguish finite, virtually cyclic infinite and other infinite quotients. |

### How the proof works

The intermediate finite cover depends on the manifold and the generator bound. Its fibre group already surjects onto the common free quotient. Composing with any prescribed epimorphism to the deck group therefore makes the inverse image of the fibre connected. A reserved handle controls genus near the ends.

### Check and result

The kernel $J$ in the auxiliary free group contains $t^d\ne1$ even when the generator bound is one or the last quotient map is an isomorphism. The infinite deck group makes its index infinite. A nontrivial normal subgroup of infinite index in this finite-rank nonabelian free group is infinitely generated. The total kernel maps onto $J$ and so is infinitely generated too.

<a id="test-en"></a>

### Additional check

**Source lines** [75–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L75-L81) · [85–97](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L85-L97)

The auxiliary quotient has to be chosen before the infinite group $Q$. Write $j=ad+b$ with $0\le b<d$. Then $t^jx_it^{-j}$ is conjugate to $t^bx_it^{-b}$ by $t^{ad}$, including for negative $j$. Killing $t^d$ and the residue classes used by the chosen handle kills both handle words. Since $d>\lvert J\rvert+r$, enough other loops remain for rank $r$. Surjectivity on the fibre passes to the preimage of the finite-index subgroup. Thus the same handle lifts homeomorphically for every subsequent quotient. The initial finite-cover existence is a separate input.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/reviews/fibered-deck-groups-review.md#en) · 26 December 2026

At [52–66](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/fibered-deck-groups.tex#L52-L66) Agol gives virtual fibering and largeness for closed hyperbolic three-manifolds. Apply largeness on the fibered finite cover. In the next finite-index subgroup divide the restricted time class by its divisibility to keep the fiber connected. Its image $D$ in $F_2$ is normal and finitely generated. If trivial, the surjection to $F_2$ would factor through a cyclic group. A nonempty finite core invariant under deck translations forces $D$ to have finite index. Passing to the preimage of $D$ now gives surjectivity on the fiber. Multiplication by a fiber element puts a time generator in the kernel.

At [68–83](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/fibered-deck-groups.tex#L68-L83) primitivity on the fiber gives a nonseparating dual curve. A one-holed torus in its complement exists even in genus two. In the cyclic graph of degree $d>|J|+r$ the rank is $1+d(s-1)$. At least $r$ vertices avoid the residues of the finite set $J$. For $j=ad+b$ the loop at $j$ is conjugate to the loop at $b$ by $(t^d)^a$. Killing $t^d$ and all loops at the reserved residues kills both handle words, including negative indices. The cited surface normal form also applies because an epimorphism onto a free group has rank at most the genus, by isotropy on first cohomology. The graph proof fixes the cover and map independently of $q$.

At [85–97](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/fibered-deck-groups.tex#L85-L97) the intermediate image of the total kernel contains $t^d$ and has infinite index. It is infinitely generated even for $r=1$ or injective $q$. Fiber surjectivity gives connectedness. Every component above the reserved torus has degree one, so different deck translates are disjoint. An orbit is a $D$-net for some $D$. A ray point farther than $D+\operatorname{diam}P_0+1$ from a compact set reaches a translate inside the same complementary component, and the entire translate stays there. This proves genus accumulation at every end. Regularity is asserted over $N$ and its fiber.

**Sources**  [Agol, Thm. 9.2, pp. 1046, 1065](https://ems.press/content/serial-article-files/26202?nt=1#page=21) · [Marzantowicz–Michalak, Thm. 3.1(1), p. 9](https://arxiv.org/pdf/2002.02388#page=9)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对固定闭定向双曲三维流形和生成元个数上界，可先选一个有限纤维覆盖，再把满足上界的每个无限群实现为其某个正则覆盖的甲板群。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L31-L38) | 1 | [75–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L75-L81) · [85–97](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L85-L97) | 先构造共同商，再任选无限甲板变换群。 |
| [5.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L120-L122) | 5 | [123–137](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L123-L137) | 分清有限、无限且虚循环、其余无限三个情形。 |

### 证明如何推进

中间有限覆盖只依赖流形和生成元上界。其纤维群已满射到共同自由商，再复合到指定甲板群的满射，保证纤维原像连通。保留的一个柄用于控制各端附近的亏格。

### 复核过程与结果

即使生成元上界为一，或最后的商映射是同构，辅助自由群中的核 $J$ 仍含 $t^d\ne1$。由于甲板群无限，指数无限。有限秩非阿贝尔自由群中的非平凡无限指数正规子群不是有限生成的。总核满射到 $J$，所以同样不是有限生成的。

<a id="test-zh"></a>

### 补充核查

**源码行号** [75–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L75-L81) · [85–97](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L85-L97)

必须在选取无限群 $Q$ 之前固定辅助商。写 $j=ad+b$、$0\le b<d$，则 $t^jx_it^{-j}$ 是 $t^bx_it^{-b}$ 经 $t^{ad}$ 的共轭，负指标亦然。杀掉 $t^d$ 与所选柄用到的剩余类即杀掉两条柄词。因 $d>\lvert J\rvert+r$，仍有足够的环给出秩 $r$。限制到有限指数子群的原像时，纤维上的满射性保留。于是后续每个商中同一个柄都可同胚提升。初始有限覆盖的存在另有依赖。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/reviews/fibered-deck-groups-review.md#zh) · 2026 年 12 月 26 日

[52–66](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/fibered-deck-groups.tex#L52-L66) Agol 的定理给出闭双曲三流形的虚纤维化与大群性质。对已纤维化的有限覆盖再用大群性质，在新有限指数子群中将时间类除以其整除度，保证纤维连通。纤维群在 $F_2$ 中的像 $D$ 正规且有限生成。若它平凡，则满射经过循环群分解，矛盾。非空有限核心受甲板群保持，故 $D$ 指数有限。取 $D$ 的原像使纤维群已满射，再乘纤维元素使时间生成元落在核中。

[68–83](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/fibered-deck-groups.tex#L68-L83) 纤维上本原类的对偶可取非分离曲线，即使属二，其补中也可选单孔环面。取 $d>|J|+r$，循环图的秩为 $1+d(s-1)$，至少有 $r$ 个顶点避开有限集 $J$ 的余数。写 $j=ad+b$，则指标 $j$ 的环由指标 $b$ 的环经 $(t^d)^a$ 共轭得到。杀去 $t^d$ 和所有保留余数处的环就杀去两个把手词，负下标也成立。由一阶上同调的各向同性，自由商秩至多为属，亦符合所引曲面标准形。图论证明已在给定 $q$ 之前固定覆盖和映射。

[85–97](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.44/fibered-deck-groups.tex#L85-L97) 总空间核在中间自由群的像包含 $t^d$ 且指数无穷，即使 $r=1$ 或 $q$ 单射也无限生成。纤维群满射保证原像连通。保留环面上方每个分支的覆盖次数均为一，故不同甲板平移互不相交。取轨道的覆盖半径 $D$，在射线上选离紧集超过 $D+\operatorname{diam}P_0+1$ 的点，在同一补分支内即可到达某个平移，整个平移也留在其中。故每个端都积聚把手。正规覆盖的底为 $N$ 及其纤维。

**原文定位**  [Agol, Thm. 9.2, pp. 1046, 1065](https://ems.press/content/serial-article-files/26202?nt=1#page=21) · [Marzantowicz–Michalak, Thm. 3.1(1), p. 9](https://arxiv.org/pdf/2002.02388#page=9)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L148) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L151)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 6 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 6 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>4a2a4f93db01b04453e7521708efdd8bfdb71953ff2c70b0c9b6d5ac65b9a71e</code> |
| TeX | <code>53f3e17eb5229397b4770ccf0abf1a57234240079b1c5834858ea1a26e3cf3c2</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 27](../../2.21/reviews/boundary-multitwists-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 29](../../4.35/reviews/relative-alexander-modules-review.md)
