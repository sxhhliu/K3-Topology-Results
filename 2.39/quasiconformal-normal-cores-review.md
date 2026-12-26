# Normal cores of quasiconformal subgroups of big mapping class groups

**10 / 24 · K3 2.39 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-10)** · [PDF](quasiconformal-normal-cores.pdf) · [LaTeX](quasiconformal-normal-cores.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 51–121](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L51-L121) · [Support · 支撑 · 374–552](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L374-L552) · [Separating twists · 分离扭转 · 557–640](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L557-L640) · [Realization · 实现 · 882–923](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L882-L923)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On an infinite-type Riemann surface, the normal core of the quasiconformal subgroup consists of compactly supported classes when both cusps and funnels occur, and of classes with finite-type support otherwise.

### How the proof works

The conformal structure stays fixed while the subgroup is conjugated. Curves escaping compact sets detect a failure of the support condition. A rapidly growing multitwist separates conjugates. Closedness of the parameter subgroup requires recovering coordinates from dual curves, beyond merely producing distinct twists.

### Check and result

Let $t$ be the first nonzero coordinate of a parameter difference. For $j\ge b+t$ and $j+1>|x_t|$, the residue of $n_j/N_j$ modulo $(j+1)^t$ is $(j+1)^{t-1}x_t$, which is nonzero. Every later $n_l/N_j$ is zero modulo the same power. Hence both $\lvert n_j\rvert$ and $\lvert n_l-n_j\rvert$ are at least $N_j$, even with arbitrary signs.

### What to verify next

Check the analytic compactness input and the support-detection curves when both kinds of planar ends occur. The separation argument does not identify finite-type support with compact support in that case.

Compare the cited input or precedent in [Matsuzaki](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1200) with its use in the paper. The comparison with Matsuzaki (2007) is incomplete.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在无限型黎曼曲面上分类拟共形子群的正规核。尖点和漏斗端同时出现时得到紧支撑类，其余情形得到有限型支撑类。

### 证明如何推进

固定共形结构，再对有关子群取共轭。逃离紧集的曲线检测支撑条件失效，快速增长的多重扭转分离共轭子群。为证明参数子群闭，还需由对偶曲线逐项恢复坐标，不能只证明扭转彼此不同。

### 复核过程与结果

令 $t$ 为参数差的首个非零坐标。在 $j\ge b+t$ 且 $j+1>|x_t|$ 时，$n_j/N_j$ 模 $(j+1)^t$ 的余类为非零的 $(j+1)^{t-1}x_t$，后面的 $n_l/N_j$ 在同一模数下均为零。故任意符号下 $\lvert n_j\rvert$ 与 $\lvert n_l-n_j\rvert$ 均至少为 $N_j$。

### 请优先复查

请核查解析紧性输入，以及两类平面端共存时支撑检测曲线的选取。在该情形下应保留有限型支撑与紧支撑的差别。

请对照文中引用的 [Matsuzaki](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1200)，核查已有结论的范围与本稿中的用法。与 Matsuzaki（2007）的全文比对尚未完成。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1132) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1142)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 16 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 16 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>1082f9fb8bab7e9aa2744c900fbf9fb8d284c9aa069db864aca0403cf81cd0eb</code> |
| TeX | <code>1b5193d9de5c93c561c555e222f0e21adece200b1ff38cb9e649a60d16fecec6</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 09](../1.54/ribbon-intervals-review.md) · [Next · 下一篇 · 11](../1.54/concordance-genus-review.md)
