# Prescribed deck groups for fibered covers of closed hyperbolic three-manifolds

**25 / 30 · K3 2.44 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-25)** · [PDF](../fibered-deck-groups.pdf) · [LaTeX](../fibered-deck-groups.tex) · [中文审查](#zh) · [English review](#en)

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

### What to verify next

Verify the common quotient before choosing the target and trace the reserved handle through all deck translates. The finite cover is the base for the later infinite regular covers.

Compare the cited input or precedent in [Agol](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L152) with its use in the paper.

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

### 请优先复查

请在选目标群之前核实共同商，并追踪保留柄在各甲板平移下的像。这里的有限覆盖是后续无限正则覆盖的底空间。

请对照文中引用的 [Agol](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L152)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L148) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/fibered-deck-groups.tex#L151)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 6 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 6 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>4a2a4f93db01b04453e7521708efdd8bfdb71953ff2c70b0c9b6d5ac65b9a71e</code> |
| TeX | <code>53f3e17eb5229397b4770ccf0abf1a57234240079b1c5834858ea1a26e3cf3c2</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 24](../../2.21/reviews/boundary-multitwists-review.md) · [Next · 下一篇 · 26](../../4.35/reviews/relative-alexander-modules-review.md)
