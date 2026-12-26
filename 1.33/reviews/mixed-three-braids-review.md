# HOMFLY-PT homology and split concordance subgroups of mixed three-braids

**21 / 24 · K3 1.33 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-21)** · [PDF](../mixed-three-braids.pdf) · [LaTeX](../mixed-three-braids.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 91–126](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L91-L126) · [Cancellation · 消去 · 619–725](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L619-L725) · [Alexander formula · Alexander 公式 · 1060–1137](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1060-L1137) · [Splitting · 分裂 · 1439–1459](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1439-L1459)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For a two-parameter family of mixed three-braids, we compute reduced HOMFLY–PT homology in all three gradings and find free direct summands in smooth concordance at each positive four-ball genus.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L91-L123) | 2 | [473–529](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L473-L529) · [615–656](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L615-L656) · [730–757](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L730-L757) | Check the grading shifts and possible cancellations on each side of $u=v$. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L173-L184) | 3 | [1328–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1328-L1360) | Distinguish the four-ball genus from the concordance genus bounds. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L192-L203) | 3 | [1364–1405](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1364-L1405) | Preserve both prescribed sequences while choosing increasing indices. |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1439-L1448) | 19 | [1490–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1490-L1497) · [1681–1713](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1713) | Check that the jump coordinates have finite support and split the stated tail. |
| [7.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1450-L1469) | 19 | [1681–1730](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1730) | Track multiplicity weights and the cyclotomic term in the lower bound. |

### How the proof works

The homology calculation first limits possible extra terms by grading. The concordance argument then uses exclusive signature jumps to split a tail of each fixed row. The rows are treated separately. Only for $d=1,2$ is the entire row included in the splitting statement without a cutoff.

### Check and result

Acyclicity requires $Y_0=q^2X_0$, whereas the two reflection identities give $Y_0=q^{-2}X_0$. In a Laurent polynomial domain this forces both terms to vanish. No commutation of the differential with reflection is required. Separately, direct Burau multiplication checked the Alexander identity on the 576 pairs $1\le u,v\le24$.

<a id="test-en"></a>

### Additional check

**Source lines** [1484–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1484-L1497) · [1681–1715](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1715)

At fixed $d$, a shared upper-semicircle root would give $\cos(M\theta)=\cos(M'\theta)$ for distinct positive $M,M'$. Thus $(M-M')\theta$ or $(M+M')\theta$ lies in $2\pi\mathbb Z$, forcing a root of unity. The selected infinite-order roots are therefore exclusive. Each knot has only finitely many Alexander roots, so the signed half-jumps land in a direct sum. At each chosen simple root the squared sign is one, yielding the corresponding basis vector. Cyclotomic generators contribute zero. Existence of enough simple infinite-order roots and the homology calculation are distinct questions.

### What to verify next

Check the grading shifts in the spectral sequences and the isolation of signature jumps under the quotient by cyclotomic classes. Agreement of Alexander polynomials alone cannot verify triply graded homology.

Compare the cited input or precedent in [Chandler–Gorsky](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1769) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

计算混合三股辫族的有理约化 HOMFLY–PT 三分次同调。固定任一正四维球亏格，参数行的充分大尾段给出光滑协和群的自由直和因子。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L91-L123) | 2 | [473–529](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L473-L529) · [615–656](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L615-L656) · [730–757](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L730-L757) | 核对分次平移以及 $u=v$ 两侧可能的抵消。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L173-L184) | 3 | [1328–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1328-L1360) | 区分四维球内亏格的等式与协和亏格的界。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L192-L203) | 3 | [1364–1405](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1364-L1405) | 选择严格递增的指标时同时满足两列预设条件。 |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1439-L1448) | 19 | [1490–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1490-L1497) · [1681–1713](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1713) | 验证跳跃坐标有有限支撑，并在指定尾部给出分裂。 |
| [7.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1450-L1469) | 19 | [1681–1730](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1730) | 追踪下界中的重数权重及圆分项。 |

### 证明如何推进

同调计算先用分次限制可能多出的项。协和论证再用独占的签名跳跃分裂每个固定参数行的尾段。各行分别处理。仅对 $d=1,2$ 明确给出无需截去首段的整行结论。

### 复核过程与结果

无同调要求 $Y_0=q^2X_0$，两个反射恒等式给 $Y_0=q^{-2}X_0$。Laurent 多项式环是整环，故两项都为零，无需假设微分与反射交换。另对 $1\le u,v\le24$ 的 576 对参数直接相乘 Burau 矩阵，复得 Alexander 恒等式。

<a id="test-zh"></a>

### 补充核查

**源码行号** [1484–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1484-L1497) · [1681–1715](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1715)

固定 $d$，若两个结共享上半圆根，则对不同正整数 $M,M'$ 有 $\cos(M\theta)=\cos(M'\theta)$。于是 $(M-M')\theta$ 或 $(M+M')\theta$ 落在 $2\pi\mathbb Z$，该根必为单位根。所选无限阶根因而各自独有。每个结的 Alexander 根有限，故带符号半跳跃落在直和中。所选单根处符号的平方为一，给出标准基向量。圆分生成元贡献零。足够多的无限阶单根是否存在及同调计算仍须各自检验。

### 请优先复查

请复核谱序列分次平移，以及模去圆分根相关子群后如何隔离签名跳跃。仅核对 Alexander 多项式无法确认三分次同调。

请对照文中引用的 [Chandler–Gorsky](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1769)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1742) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1755)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 24 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 24 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>8dd9014f0f49c1de2855d5edb3067a40c970d94930c860394d32d728d565297e</code> |
| TeX | <code>a100f476db11e62be4b6cb34e12bf76be1993e6c08ccf31f4610cf7a5863f72b</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 20](../../4.35/reviews/relative-alexander-modules-review.md) · [Next · 下一篇 · 22](../../2.9/reviews/quasipositive-relations-review.md)
