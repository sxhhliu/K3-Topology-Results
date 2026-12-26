# Simple elevations of closed curves: typical degree and prescribed winding

**08 / 24 · K3 2.11 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-08)** · [PDF](simple-elevations.pdf) · [LaTeX](simple-elevations.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L81) · [Counting · 计数 · 545–592](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L545-L592) · [Regular covers · 正则覆盖 · 697–704](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L704) · [Winding one · 绕行一次 · 916–961](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L916-L961)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For primitive closed geodesics sampled uniformly up to length $T$ on a fixed closed negatively curved surface, the least degree of a simple elevation has order $T/\log T$ both in mean and with high probability.

### How the proof works

The typical-degree theorem samples primitive oriented geodesics. The lower bound counts arcs in small covers even when a lift winds several times. The upper bound packs separated segments into shared sheets before completing the cover. A separate argument constructs regular covers and controls the order of the element in one finite quotient.

### Check and result

For winding greater than one, cut out one period at an interior point of a base edge. Its ends cannot lie on the same lifted edge, since projection is injective there. In the one-winding obstruction, if $r>1$ is odd and $2^r\equiv1\bmod r$, the least prime $p$ dividing $r$ forces the order of two modulo $p$ to divide both $p-1$ and $r$, hence to be one, a contradiction.

### What to verify next

Recheck simultaneous sheet completion in variable curvature and the common finite quotient retaining the required separations. The typical scale for ordinary covers gives no such bound for regular covers.

Compare the cited input or precedent in [Aougab–Gaster](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L977) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

固定负曲率闭曲面上，典型闭测地线的最小简单提升度为 $T/\log T$ 量级。另在有限正则覆盖中实现任意指定的至少二次绕行。

### 证明如何推进

典型度数定理抽取定向本原闭测地线。下界允许提升多次绕行，仍在小覆盖中计弧。上界先让分离的段共用覆盖层，再补全覆盖。正则覆盖使用另一套论证，在同一个有限商中控制元素阶。

### 复核过程与结果

多次绕行时在底边内点切出一个周期，两个端点不能在同一条提升边上，否则投影在该边单射，会提前回到同一点。一次绕行障碍中，若奇数 $r>1$ 满足 $2^r\equiv1\bmod r$，取其最小素因子 $p$。二模 $p$ 的阶同时整除 $p-1$ 与 $r$，只能为一，矛盾。

### 请优先复查

请复核变曲率下覆盖层的同时补全，以及所有分离条件在同一个有限商中的保留。普通覆盖的典型阶不能直接用作正则覆盖的上界。

请对照文中引用的 [Aougab–Gaster](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L977)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L962) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L970)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 13 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 13 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>28230a36f6e9d31b61824bd73f83b8ff77ae6623adcbd7f2d452dc44751d6a01</code> |
| TeX | <code>b60a41bc27d78144fc51a8e2e579063251f0bd8348359b7cbe4fc4470f49493c</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 07](../2.48/symmetric-product-tori-review.md) · [Next · 下一篇 · 09](../1.54/ribbon-intervals-review.md)
