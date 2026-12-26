# Intervals in the ribbon concordance order

**09 / 24 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-09)** · [PDF](ribbon-intervals.pdf) · [LaTeX](ribbon-intervals.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 53–95](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L53-L95) · [Twist labels · 扭转标签 · 162–206](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L162-L206) · [Maximal rank · 最大秩 · 250–275](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L250-L275) · [Whole interval · 完整区间 · 391–492](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L391-L492)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Every suspension of a nonempty finite simplicial complex occurs up to homotopy as the order complex of an open ribbon concordance interval. Both endpoints can be prime fibered ribbon knots.

### How the proof works

The realization needs control of every intermediate knot. Constructing a copy of a face poset would only give a subposet. The predecessor theorem constrains the graph knots that can occur. Twist labels and a maximal-rank argument then enforce the cabling matchings used to classify the open interval.

### Check and result

If a matching label lies inside another companion copy, its complementary bivector has rank zero by additivity and maximality. The remaining coefficient is either $-1/q$ or $-1/q+1/(pab)$. Cancellation within the second expression would force $p$ to divide $q$. Copies under the same root have identical nonzero contributions, so balance requires another root. Mutual divisibility then identifies the periods.

### What to verify next

Check the annular twist signs in the compression argument and verify that the recursive description excludes extra vertices between the two endpoints. The separate common-predecessor theorem uses a different poset.

Compare the cited input or precedent in [Miyazaki](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L560) with its use in the paper. The full text of Miyazaki (1994) was unavailable for the earlier comparison.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

任意非空有限单纯复形的悬挂都能作为带状协和偏序中某个开区间的序复形的同伦型，且两端可以都是素纤维带状结。

### 证明如何推进

实现定理要控制全部中间结。仅嵌入面偏序只能得到子偏序。前驱定理先限制可出现的图结，再由扭转标签和最大秩论证强迫卫星构造中的配对，从而分类整个开区间。

### 复核过程与结果

若匹配标签落在另一伴结副本内部，秩可加性与最大性迫使补项双向量秩为零。剩余系数为 $-1/q$ 或 $-1/q+1/(pab)$。后者若为零则 $p$ 整除 $q$。同根副本贡献相同且非零，平衡必须来自另一根。再由周期互相整除得到相等。

### 请优先复查

请复查压缩论证的环带扭转符号，确认递归描述排除了两端之间额外的顶点。共同前驱定理涉及另一个偏序。

请对照文中引用的 [Miyazaki](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L560)，核查已有结论的范围与本稿中的用法。前期比对未取得 Miyazaki（1994）全文。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L525) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L528)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 16 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 16 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>60051635817aeb1d69e7058d8e88e89be01b4fc2651e62ec5cd5c8fe2edea976</code> |
| TeX | <code>c42e7e125522c6c6832a3aeee4374c5ecb983ac62a425f79fb8d5bf046d4d227</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 08](../2.11/simple-elevations-review.md) · [Next · 下一篇 · 10](../2.39/quasiconformal-normal-cores-review.md)
