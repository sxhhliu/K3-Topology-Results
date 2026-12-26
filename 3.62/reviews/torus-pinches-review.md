# Heegaard Floer homology under torus pinches and knot exterior replacements

**13 / 24 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-13)** · [PDF](../torus-pinches.pdf) · [LaTeX](../torus-pinches.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 66–117](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L117) · [Cone model · 锥模型 · 154–221](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L154-L221) · [Sorting square · 排序方块 · 242–270](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L242-L270) · [Pinch comparison · 压缩比较 · 296–378](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L296-L378)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Suppose two rational homology solid tori are glued to form a rational homology sphere. If one piece is a graph manifold, replacing it with a solid torus whose meridian follows its rational longitude cannot increase any normalized truncated reduced Floer rank. The other piece need not be a graph manifold.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L72) | 1 | [358–377](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L377) | Resolve the longitudinal case before applying the graph decomposition. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L87-L99) | 2 | [402–410](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L402-L410) · [434–440](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L434-L440) | Track the splitting through the pairing and determine which grading is forgotten. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L107-L113) | 3 | [525–531](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L525-L531) | Check all three values of $\tau$ and the action of $U$ on the remainder. |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L489-L497) | 14 | [499–509](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L499-L509) | Use both localization hypotheses and the Alexander grading range. |

### How the proof works

The bordered model encodes each truncated rank as a cost on a sequence. A square of chain complexes compares two rows with their pointwise minimum and maximum. Summing these local moves sorts the columns. A uniform bound on the tails is needed before passing from finite sorting to the full sequences.

### Check and result

At adjacent changes $j=i+1$ the nonidentity multipliers still have disjoint supports. Each chain group sees an identity pair of parallel maps, giving the exact sequence without inverting $U$. In the resulting long exact sequence, the sum of the outer dimensions minus the middle dimension is twice the rank of the connecting map, so the sign of the cost comparison is fixed.

<a id="test-en"></a>

### Additional check

**Source lines** [148–164](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L148-L164) · [194–195](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L194-L195) · [358–364](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L364)

There are three different exteriors here. In $M(f)$ the knot $\eta$ is rationally essential, so its meridian $\mu$ is the rational longitude of its exterior. Surgery along $N\mu+\lambda$ is used there to make $f$ nonlongitudinal for $M_N$. The limit is taken instead in the exteriors in $Y(\mathbf x)$ and $Z$. Filling each of those along $\mu$ recovers a rational homology sphere. Thus the direction of the limit is nonlongitudinal in both places, and homogeneity gives $J_c(N\mu+\lambda)/N\to J_c(\mu)$ by continuity there. The completed pairing is a separate issue.

### What to verify next

Recheck the cone model after completion and the limit at the longitudinal slope. The graph-manifold condition is on the piece removed. The separate knot-exterior results do not prove the general degree-one map inequality.

Compare the cited input or precedent in [Zemke](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L602) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

设两个有理同调实心环面粘合得到有理同调球。若一侧是图流形，将这一侧换成子午线沿原有理纵线粘合的实心环面后，各阶归一化截断约化 Floer 秩均不增。保留侧无须是图流形。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L72) | 1 | [358–377](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L377) | 先处理纵线例外，再用图流形分解。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L87-L99) | 2 | [402–410](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L402-L410) · [434–440](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L434-L440) | 追踪配对后的直和分解，并确认结论遗忘的分次。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L107-L113) | 3 | [525–531](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L525-L531) | 分别检验 $\tau$ 的三个取值及 $U$ 在余项上的作用。 |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L489-L497) | 14 | [499–509](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L499-L509) | 同时使用两个局部化假设与 Alexander 分次区间。 |

### 证明如何推进

带边界模型把各阶截断秩编码为序列的代价。用链复形方块将两行与逐点最小、最大行比较。将局部操作叠加后得到逐列排序。从有限排序返回完整序列前必须统一控制两端。

### 复核过程与结果

即使 $j=i+1$，两处非恒等乘子的支撑仍不交。每个链群都遇到一对恒等平行箭头，不需将 $U$ 逆化就能得到正合列。相应长正合列中，两端维数和减去中间维数等于连接映射秩的两倍，从而确定比较方向。

<a id="test-zh"></a>

### 补充核查

**源码行号** [148–164](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L148-L164) · [194–195](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L194-L195) · [358–364](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L358-L364)

这里出现三个不同的外部空间。在 $M(f)$ 中 $\eta$ 有理本质，其子午线 $\mu$ 是外部的有理纵线。在这里沿 $N\mu+\lambda$ 手术是为了使 $f$ 对 $M_N$ 成为非纵线。真正取极限的是 $\eta$ 在 $Y(\mathbf x)$ 和 $Z$ 中的外部，两者沿 $\mu$ 填充都恢复有理同调球。因此两个极限方向均为非纵线，由齐次性及该处连续性得到 $J_c(N\mu+\lambda)/N\to J_c(\mu)$。完成化配对的适用性仍应单独核验。

### 请优先复查

请复查完备化后的锥模型和经度斜率处的极限。图流形假设落在移去的一侧。结外部的另外几项结果仍不足以证明一般度一映射不等式。

请对照文中引用的 [Zemke](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L602)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L583) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L586)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 17 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 17 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>75d6edeea885c4dcde0622b2ec4153f2c3e745bc70f4f21dd4e8399209cb6750</code> |
| TeX | <code>2ece2357d8eb94390eaee6140b8c840db0246767a43794cf4483757122770f97</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 12](../../1.54/reviews/ribbon-distance-review.md) · [Next · 下一篇 · 14](../../1.49/reviews/freely-periodic-knots-review.md)
