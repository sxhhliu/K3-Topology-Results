# Sharp linear dimensions of Seifert and geometric three-manifold groups

**01 / 24 · K3 3.37 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-01)** · [PDF](sharp-linear-dimensions.pdf) · [LaTeX](sharp-linear-dimensions.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 108–120](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L108-L120) · [Central detection · 中心检测 · 309–408](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L309-L408) · [Real type · 实型 · 704–752](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L704-L752) · [Dimension gap · 维数空档 · 1123–1301](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1123-L1301)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

The optimal uniform dimensions of faithful representations of compact Seifert three-manifold groups are ten over the reals and seven over the complex numbers. The real maximum occurs precisely for fibrations over $S^2(2,3,7)$, with a gap down to eight.

### How the proof works

Detection of the central fibre and faithfulness are separate steps. A nontrivial Jordan block survives restriction to the kernel of the square of its nilpotent part. The two outer layers agree. This explains the cost of two copies of the outer module and one middle module. Faithfulness needs a further kernel calculation.

### Check and result

In the real four-dimensional middle case with fibre acting by minus the identity, positivity requires $0<4-2l-s_Z$. The integer $l$ is positive and $s_Z$ is even, forcing $l=1$ and $s_Z=0$. The centralizer bound leaves four distinct eigenvalues. The complex candidate is quaternionic. Rescaling its antilinear intertwiner multiplies the square by a positive real number, so the square cannot become the identity.

### What to verify next

Check the passage from the detector to a faithful representation over each triangle base. Verify lift signs simultaneously at the cone points. The four-dimensional exclusion alone does not prove the gap at nine.

Compare the cited input or precedent in [Guo](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1535) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

紧 Seifert 三维流形群及闭几何三维流形群的最优统一实维数为十，复维数为七。实维数十恰对应底轨形为 $S^2(2,3,7)$ 的 Seifert 纤维化，其他情形至多为八。

### 证明如何推进

检测中心纤维无穷阶和忠实性分两步证明。在幂零部分的平方核上，非平凡 Jordan 块仍留下两层。两外层同构，故维数预算为外层维数的两倍再加中层维数。忠实性还要检查共同核。

### 复核过程与结果

实四维中层且纤维作用为负恒等时，正上同调要求 $0<4-2l-s_Z$。由 $l$ 为正整数、$s_Z$ 为偶数，只能取 $l=1,s_Z=0$。中心化子估计再迫使四个特征值互异。复候选模具有四元数结构，反线性交织算子平方为负标量，乘非零复常数也不能使平方变为恒等。

### 请优先复查

逐个三角形底轨形核对检测表示如何成为忠实表示，特别要同时满足各锥点提升的符号条件。仅排除这个四维中层还推不出九维空档。

请对照文中引用的 [Guo](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1535)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1506) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1512)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 18 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 18 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>3c7008530e94e282264b38e8d34d032a9cf6b1607069dc2f51e5981cf0634b63</code> |
| TeX | <code>64b4d930216b1719d4df64e0df2550ad759ce27cfeff7be05b392cf828802971</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Next · 下一篇 · 02](../2.28/simultaneous-realization-review.md)
