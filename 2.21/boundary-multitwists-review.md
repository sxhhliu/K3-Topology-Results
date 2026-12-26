# Shortest positive factorizations of boundary multitwists with many boundary components

**18 / 24 · K3 2.21 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-18)** · [PDF](boundary-multitwists.pdf) · [LaTeX](boundary-multitwists.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 76–124](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L76-L124) · [Numerical restrictions · 数值限制 · 349–367](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L349-L367) · [Lower bounds · 下界 · 544–608](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L544-L608) · [Pencils · 铅笔构造 · 613–895](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L613-L895)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For $g\geq 3$ and $2g-2 < b \leq 4g+4$, we determine the shortest positive factorizations of the boundary multitwist, including all 71 exceptions to the general formula.

### How the proof works

Blowing down the marked sections gives a pencil member of square $b$ and length $4g-4+b+\chi(Y)$. The lower bound restricts possible ambient manifolds and multiplicities. Equality additionally needs a pencil realizing each minimum. Capping boundary circles is valid only with the required essentiality of the curves.

### Check and result

For $3\le g\le17$ each genus has $2g+6$ admissible boundary counts. Their sum is $390$. An independent enumeration with signed plane multiplicities and the ruled parity constraint returned the same 71 improvements, leaving 319 pairs at the general bound. The last plane candidate at genus 18 would require a square equal to 61, strictly between 49 and 64.

### What to verify next

Reconstruct the exceptional pencils, including the last pair $(17,57)$, and the uniform argument above the cutoff. Enumeration checks arithmetic feasibility alone. The range $b\le2g-2$ is outside this result.

Compare the cited input or precedent in [Akhmedov–Monden](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L968) with its use in the paper. Full comparison with Akhmedov–Monden (2024) remains open.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对属 $g\ge3$ 且边界数满足 $2g-2<b\le4g+4$ 的曲面，确定边界多扭转的最短正分解，包括通式的全部 71 个例外。

### 证明如何推进

吹下标记截面后，铅笔成员自交为 $b$，分解长度为 $4g-4+b+\chi(Y)$。下界限制环境流形和重数，等号还需要构造取到每个最小值的铅笔。给边界封帽时必须保留所需曲线的本质性。

### 复核过程与结果

当 $3\le g\le17$ 时，每个属有 $2g+6$ 个允许的边界数，共 390 对。保留平面情形的带符号重数和直纹情形的奇偶约束后，独立枚举复得同样的 71 个改进项，余下 319 对保留通界。属十八最后的平面候选要求平方数等于介于 49 与 64 之间的 61。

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

[Previous · 上一篇 · 17](../2.44/abelian-covers-review.md) · [Next · 下一篇 · 19](../2.44/fibered-deck-groups-review.md)
