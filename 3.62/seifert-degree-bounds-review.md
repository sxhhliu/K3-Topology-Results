# Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds

**06 / 24 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-06)** · [PDF](seifert-degree-bounds.pdf) · [LaTeX](seifert-degree-bounds.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 51–79](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L51-L79) · [Local degrees · 局部次数 · 248–275](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L248-L275) · [Multiplicity · 重数 · 289–338](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L289-L338) · [Sharpness · 锐性 · 339–422](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L339-L422)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For maps between Seifert rational homology spheres, we compare truncated reduced Floer ranks at orders $Dc$ and $c$, where $D$ is the absolute degree. The dilation by $D$ is sharp.

### How the proof works

The rank comparison sums over all spin-c structures. The proof passes from graded roots to a counting problem, groups signed local degrees and controls their multiplicities. The degree-one result includes division by the order of first homology. The arbitrary-degree comparison uses unnormalized ranks.

### Check and result

For $w<0$ the negative contribution is bounded by $1+\kappa(\lvert w\rvert-1)/m$. Since $\kappa\le m$, this is at most $\lvert w\rvert$, including $w=-1$. If $u<Dc$, each cyclic block satisfies $\min(u,\ell)\ge u\min(Dc,\ell)/(Dc)$. This gives the lower estimate for the ratio but does not prove sharpness.

### What to verify next

Check the realization by free cyclic fibre quotients and strictness below $Dc$. The target kernel must have positive dimension in the ratio. Inequalities of cumulative ranks need not survive taking successive differences.

Compare the cited input or precedent in [Némethi](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L437) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对 Seifert 有理同调球间绝对度为 $D>0$ 的映射，源端 $Dc$ 阶截断秩控制目标端 $c$ 阶。给出各阶最优比值及何时可取到。

### 证明如何推进

秩对全部 spin-c 结构求和。证明先把分次根转成计数问题，再将带符号的局部次数分组并控制重数。度一结果可除以一阶同调群阶数。任意度比较使用未归一化的秩。

### 复核过程与结果

当 $w<0$ 时，负项总量至多 $1+\kappa(\lvert w\rvert-1)/m$。由 $\kappa\le m$ 可压到 $\lvert w\rvert$，包括 $w=-1$。当 $u<Dc$，每块满足 $\min(u,\ell)\ge u\min(Dc,\ell)/(Dc)$，只给比值下界，尚不足以证明锐性。

### 请优先复查

请检查自由循环纤维商给出的逼近例和低于 $Dc$ 时的不取等性。比值要求目标核维数为正。累计秩的不等式未必能逐项差分。

请对照文中引用的 [Némethi](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L437)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L423) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L426)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 12 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 12 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>293bf66a89eb6f8664e340b4315675b8ff3bdefbb3171839e739c57d17c76a2a</code> |
| TeX | <code>b410dba7793ed9674fcfa94d55bef550dfc3a2286bcb931beedb0df5d1150d30</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 05](../3.62/finite-dehn-fillings-review.md) · [Next · 下一篇 · 07](../2.48/symmetric-product-tori-review.md)
