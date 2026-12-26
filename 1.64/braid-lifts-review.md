# Positive factorizations of braid lifts and the covering degree

**04 / 24 · K3 1.64 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-04)** · [PDF](braid-lifts.pdf) · [LaTeX](braid-lifts.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 47–122](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L47-L122) · [Capping · 封帽 · 406–508](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L406-L508) · [Braid words · 辫字 · 610–650](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L610-L650) · [Strand bounds · 股数界 · 667–750](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L667-L750)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

We separate covering degrees that are incomparable under divisibility and determine the minimum number of strands for nonquasipositive knot examples with arbitrarily long positive allowable factorizations in prescribed covers.

### How the proof works

The pure braid theorem allows sufficiently many strands to prescribe the failure set. The minimum instead concerns knot closures. Individual degrees supply lower bounds. Equality requires a single braid meeting every requested degree. In the word calculation $XaY=XY(Y^{-1}aY)$ retains one positive band for each deleted generator.

### Check and result

In $\{2,3,6\}$ a downward-closed prescription containing six must contain two and three. The singleton containing two is also allowed. In the separate five-strand construction take $A=8,Q=16$. The estimates give four-ball genus at least $20$ and distance at least $\lceil33/2\rceil=17$ from every quasipositive knot.

### What to verify next

Check the lift of a full twist on every boundary component and the capping obstruction. Failure of positive factorization on one page does not rule out Stein fillability through a different open book.

Compare the cited input or precedent in [Baykur–Monden–Van Horn-Morris](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L814) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在有限覆盖次数集上指定按整除关系向下封闭的正分解失败集。对各指定次数均有任意长正允许分解的非拟正结例，最少股数依最小次数分别为五、四、三。

### 证明如何推进

纯辫定理允许用足够多的股指定失败集。最少股数定理研究闭包为结的辫。各次数分别给出下界，等号还需同一条辫满足全部次数。辫字运算中，$XaY=XY(Y^{-1}aY)$ 为每个删掉的生成元保留一条正带。

### 复核过程与结果

在 $\{2,3,6\}$ 中，若指定六失败，向下封闭要求二、三也失败。只指定二失败也允许。另取五股构造的 $A=8,Q=16$，代入得到四维球亏格至少 $20$，与任一拟正结的协和距离至少 $\lceil33/2\rceil=17$。

### 请优先复查

请逐个边界分量核对全扭转的提升及封帽障碍。指定页没有正分解，不能据此排除由另一开书给出的 Stein 填充。

请对照文中引用的 [Baykur–Monden–Van Horn-Morris](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L814)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L803) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L806)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 19 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 19 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>f87e8e596a122b5f017f7ca5405ee0edf8f30c805ff84d0cea5e887703991ddc</code> |
| TeX | <code>6b9c9fedd9dbf6869facfb8bd463756348cea9e6c738cb866da84ab431398dfe</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 03](../1.83/open-virtual-strings-review.md) · [Next · 下一篇 · 05](../3.62/finite-dehn-fillings-review.md)
