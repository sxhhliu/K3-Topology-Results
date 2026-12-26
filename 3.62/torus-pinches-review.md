# Heegaard Floer homology under torus pinches and knot exterior replacements

**13 / 24 · K3 3.62 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-13)** · [PDF](torus-pinches.pdf) · [LaTeX](torus-pinches.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 66–117](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L66-L117) · [Cone model · 锥模型 · 154–221](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L154-L221) · [Sorting square · 排序方块 · 242–270](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L242-L270) · [Pinch comparison · 压缩比较 · 296–378](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L296-L378)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Replacing a graph manifold piece of a rational homology sphere by a solid torus with the same rational longitude cannot increase any normalized truncated reduced Floer rank. The retained piece is arbitrary.

### How the proof works

The bordered model encodes each truncated rank as a cost on a sequence. A square of chain complexes compares two rows with their pointwise minimum and maximum. Summing these local moves sorts the columns. A uniform bound on the tails is needed before passing from finite sorting to the full sequences.

### Check and result

At adjacent changes $j=i+1$ the nonidentity multipliers still have disjoint supports. Each chain group sees an identity pair of parallel maps, giving the exact sequence without inverting $U$. In the resulting long exact sequence, the sum of the outer dimensions minus the middle dimension is twice the rank of the connecting map, so the sign of the cost comparison is fixed.

### What to verify next

Recheck the cone model after completion and the limit at the longitudinal slope. The graph-manifold condition is on the piece removed. The separate knot-exterior results do not prove the general degree-one map inequality.

Compare the cited input or precedent in [Zemke](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/torus-pinches.tex#L602) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

将一个有理同调球沿环面切开，若被替换的一侧为图流形，换成有相同有理经度的实心环面后，各阶归一化的截断约化 Floer 秩均不增。保留侧可以任意。

### 证明如何推进

带边界模型把各阶截断秩编码为序列的代价。用链复形方块将两行与逐点最小、最大行比较。将局部操作叠加后得到逐列排序。从有限排序返回完整序列前必须统一控制两端。

### 复核过程与结果

即使 $j=i+1$，两处非恒等乘子的支撑仍不交。每个链群都遇到一对恒等平行箭头，不需将 $U$ 逆化就能得到正合列。相应长正合列中，两端维数和减去中间维数等于连接映射秩的两倍，从而确定比较方向。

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

[Previous · 上一篇 · 12](../1.54/ribbon-distance-review.md) · [Next · 下一篇 · 14](../1.49/freely-periodic-knots-review.md)
