# Simultaneous pseudo-Anosov realization for right-angled Artin groups

**02 / 24 · K3 2.28 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-02)** · [PDF](simultaneous-realization.pdf) · [LaTeX](simultaneous-realization.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 79–124](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L79-L124) · [Finite quotient · 有限商 · 256–401](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L256-L401) · [One cover · 同一覆盖 · 402–563](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L402-L563) · [Genus costs · 属的代价 · 564–707](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L564-L707)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

One quasi-isometric embedding into a mapping class group makes any prescribed finite set of nonidentity elements of a right-angled Artin group pseudo-Anosov, provided none is conjugate into a nontrivial join subgroup. We also bound the required genus.

### How the proof works

A specialization for one trace difference witnesses a nonzero polynomial. A common finite field and a single assignment are then required for all differences so that the curves belong to one cover. In the leading term, changing the exponent $e$ to $e+1$ contributes the factor $(e+1)^2/e^2$. At $e=-1$ the term vanishes without creating a new path.

### Check and result

The three test words have bounded syllable count with powers of size $M$, so their total binary cost is $O(1+\log M)$. If their realization requires genus above $G$, then $G<K'(1+\log M)^k$. Inversion gives a stretched exponential lower bound. Ordinary letter length would lose this conclusion.

### What to verify next

Check the collision count and both signs of a syllable in the cover. The exponential ball lower bound uses the eighteen-vertex graph. The argument supplies neither one surface for all lists nor uniform quasi-isometry constants.

Compare the cited input or precedent in [Masur–Minsky](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L769) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

给定直角 Artin 群中任意有限批不共轭进非平凡 join 子群的非单位元，存在同一个拟等距嵌入使它们全为伪 Anosov。固定定义图时，所需曲面属有关于二进制音节总长度的多项式上界。

### 证明如何推进

只为一个迹差特化变量可证相应多项式非零。必须再选共同有限域和一次同时赋值，才能把曲线放在同一覆盖上。将指数 $e$ 改为 $e+1$ 时，首项系数乘 $(e+1)^2/e^2$。在 $e=-1$ 处该项消失且不增加新路径。

### 复核过程与结果

三个测试词的音节个数有统一上界，幂的大小为 $M$，二进制总成本为 $O(1+\log M)$。若同时实现必须使属大于 $G$，则 $G<K'(1+\log M)^k$。反解得到伸缩指数下界。改用普通字长就推不出这个界。

### 请优先复查

请核对覆盖构造的冲突计数和正负音节。字球指数下界用的是十八点图。这里既未固定一张适用于所有清单的曲面，也未给出统一拟等距常数。

请对照文中引用的 [Masur–Minsky](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L769)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L708) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L714)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 21 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 21 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>128ba65b727a1eb3cd8342c56cabd1b6ef38a4b394db7fe93d876e4b2f45fc15</code> |
| TeX | <code>dd9b70352dc6dcd00f6f12b377b9736252b0178d2c736e0d7d21e38b7523b7c7</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 01](../3.37/sharp-linear-dimensions-review.md) · [Next · 下一篇 · 03](../1.83/open-virtual-strings-review.md)
