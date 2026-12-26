# Shortest positive factorizations of boundary multitwists with many boundary components

**18 / 24 · K3 2.21 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-18)** · [PDF](../boundary-multitwists.pdf) · [LaTeX](../boundary-multitwists.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 76–124](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L76-L124) · [Numerical restrictions · 数值限制 · 349–367](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L349-L367) · [Lower bounds · 下界 · 544–608](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L544-L608) · [Pencils · 铅笔构造 · 613–895](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L613-L895)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For $g\ge 3$ and $2g-2 < b \le 4g+4$, the paper determines the minimum length of a positive factorization of the boundary multitwist, with 71 exceptions to the general formula. Twists must be about essential nonperipheral curves. Both separating and nonseparating curves are allowed.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L83-L90) | 1 | [521–540](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L521-L540) · [878–890](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L878-L890) | Compare the lower bound with the exceptional pencils and check the cutoff at genus eighteen. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L141-L150) | 1 | [497–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L497-L517) | Check the spectrum in its stated range and the isolated extra lengths. |

### How the proof works

Blowing down the marked sections gives a pencil member of square $b$ and length $4g-4+b+\chi(Y)$. The lower bound restricts possible ambient manifolds and multiplicities. Equality additionally needs a pencil realizing each minimum. Capping boundary circles is valid only with the required essentiality of the curves.

### Check and result

For $3\le g\le17$ each genus has $2g+6$ admissible boundary counts. Their sum is $390$. An independent enumeration with signed plane multiplicities and the ruled parity constraint returned the same 71 improvements, leaving 319 pairs at the general bound. The last plane candidate at genus 18 would require a square equal to 61, strictly between 49 and 64.

<a id="test-en"></a>

### Additional check

**Source lines** [509–516](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L509-L516) · [618–655](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L618-L655) · [673–695](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L673-L695)

For $(g,b)=(17,57)$ consider the one-point blowup of the plane. The class $11F-8E=3F+8(F-E)$ is the restriction of $\mathcal O(3,8)$ under the graph embedding of the blowdown and the pencil of lines. Its square is $121-64=57$, and its canonical pairing is $-33+8=-25$. Adjunction gives $1+(57-25)/2=17$. The length is $4(17-1)+57+4=125$. If all vanishing cycles separated, the blown-up fibration with section would retain the fibre's first homology, contradicting $b_1=0$. Connectedness of the nodal stratum is needed to pass from one to all. This verifies the example without settling the exclusions.

### What to verify next

Reconstruct the exceptional pencils, including the last pair $(17,57)$, and the uniform argument above the cutoff. Enumeration checks arithmetic feasibility alone. The range $b\le2g-2$ is outside this result.

Compare the cited input or precedent in [Akhmedov–Monden](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L968) with its use in the paper. Full comparison with Akhmedov–Monden (2024) remains open.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

当亏格 $g\ge3$ 且边界数满足 $2g-2<b\le4g+4$ 时，给出边界多重扭转的正分解最短长度及通式的 71 个例外。扭转曲线必须本质且不平行于边界，允许分离和非分离曲线。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L83-L90) | 1 | [521–540](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L521-L540) · [878–890](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L878-L890) | 把下界与例外铅笔的构造配对，核对亏格十八的分界。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L141-L150) | 1 | [497–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L497-L517) | 在规定范围内检验长度谱以及额外出现的孤立长度。 |

### 证明如何推进

吹下标记截面后，铅笔成员自交为 $b$，分解长度为 $4g-4+b+\chi(Y)$。下界限制环境流形和重数，等号还需要构造取到每个最小值的铅笔。给边界封帽时必须保留所需曲线的本质性。

### 复核过程与结果

当 $3\le g\le17$ 时，每个属有 $2g+6$ 个允许的边界数，共 390 对。保留平面情形的带符号重数和直纹情形的奇偶约束后，独立枚举复得同样的 71 个改进项，余下 319 对保留通界。属十八最后的平面候选要求平方数等于介于 49 与 64 之间的 61。

<a id="test-zh"></a>

### 补充核查

**源码行号** [509–516](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L509-L516) · [618–655](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L618-L655) · [673–695](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L673-L695)

对 $(g,b)=(17,57)$，取平面的一点吹起。吹下与过该点的直线铅笔给出图嵌入，$11F-8E=3F+8(F-E)$ 是 $\mathcal O(3,8)$ 的限制。自交 $121-64=57$，典范配对 $-33+8=-25$，伴随公式给亏格 $1+(57-25)/2=17$。长度为 $4(17-1)+57+4=125$。若消失圈全部分离，吹起后有截面的纤维化会保留纤维的一阶同调，与 $b_1=0$ 矛盾。从一个分离圈推到全部需要节点层连通。这核对了构造，其他长度的排除仍须另证。

### 请优先复查

请重建例外铅笔，特别是末项 $(17,57)$，并核对超过阈值后的统一论证。枚举只核验算术可行性，本结果未覆盖 $b\le2g-2$。

请对照文中引用的 [Akhmedov–Monden](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L968)，核查已有结论的范围与本稿中的用法。与 Akhmedov–Monden（2024）的全文比对尚待完成。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L959) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L967)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 13 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 13 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>3adb000babc2200fe7ee926b37d6857d2b9ee9f82dda76346241abfee490880b</code> |
| TeX | <code>be2c09971ff95e7cc7508619fbb6eeb66db4a0e82aca14b12156b5cc68333a82</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 17](../../2.44/reviews/abelian-covers-review.md) · [Next · 下一篇 · 19](../../2.44/reviews/fibered-deck-groups-review.md)
