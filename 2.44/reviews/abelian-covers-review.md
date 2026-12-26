# A local obstruction to hyperbolizing abelian covers of surface bundles

**23 / 30 · K3 2.44 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-23)** · [PDF](../abelian-covers.pdf) · [LaTeX](../abelian-covers.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 31–52](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L31-L52) · [Peripheral data · 周边数据 · 90–112](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L90-L112) · [Exceptional slopes · 例外斜率 · 145–170](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L145-L170) · [Divisibility · 整除性 · 188–205](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L188-L205)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

A local obstruction at neighboring hyperbolic blocks detects covers with no complete hyperbolic metric. It yields a classification of the free abelian covers of the double of the magic manifold.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L31-L33) | 1 | [90–111](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L90-L111) | Verify rank one on the chosen pair and the peripheral hypotheses on both blocks. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L37-L49) | 1 | [172–184](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L172-L184) | Handle $v=0$ first. Otherwise test whether the half-vector is integral. |
| [5.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L134-L136) | 7 | [137–139](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L137-L139) | Check the rational fibered direction in the span restricted to one copy. |

### How the proof works

A restriction inside a fibre cone is only part of the positive test. The product circle must also survive. If it dies, its image in the covering subgroup centralizes a nonabelian subgroup of the product block, contradicting the centralizer condition for a discrete torsion-free subgroup of $\mathrm{PSL}_2(\mathbb C)$.

### Check and result

Set $a=1$ in $(a-4b,3a-4b,-3a+6b)$. At $b=2/5$ and $3/5$ two absolute values equal $3/5$ but the third is $7/5$. These are not ties for the maximum. The remaining ties occur at $0,1/2,1$. The product circle adds $ma-b=0$. At $a=0$ with $b\ne0$ the last coordinate dominates.

<a id="test-en"></a>

### Additional check

**Source lines** [92–103](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L92-L103)

Suppose the scale is nonunit and choose the contracting direction, so $0<a<1$. The fixed horizontal coordinate is $x_*=b/(1-a)$. In each period both the distance to $x_*$ and the radii of the opposite semicircles shrink by $a$. On any compact interval of positive heights the triangles therefore fill a one-sided strip up to the missing axis. Its period length is $\lvert\log a\rvert$. Equivariance gives the target translation length as a lower bound on the endpoint distance, while the nonexpanding bending map gives the same upper bound. Equality forces the boundary to map to the axis. The cusp case $a=1$ uses a different argument.

### What to verify next

Check the completion step for the bent surface and the peripheral marking at the common torus. The explicit list of slopes belongs to the indicated family. It is not a list for every reducible mapping torus.

Compare the cited input or precedent in [Canary](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L211) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

相邻双曲块给出覆盖不可双曲化的局部障碍。应用包括 magic manifold 加倍后的自由阿贝尔覆盖分类，以及一族可约映射环面的例外提升。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L31-L33) | 1 | [90–111](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L90-L111) | 核准所选两块之并上的秩一条件及两块各自的边界假设。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L37-L49) | 1 | [172–184](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L172-L184) | 先处理 $v=0$，其余情形再检验半向量是否为整向量。 |
| [5.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L134-L136) | 7 | [137–139](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L137-L139) | 在限制到单份的张成空间中检验有理纤维化方向。 |

### 证明如何推进

正向判据既要求限制空间内存在纤维化方向，也要求乘积圆在商中非零。若该圆被杀掉，覆盖子群里就有一个非平凡元与乘积块的非阿贝尔子群交换，违背无挠离散双曲等距群的中心化子条件。

### 复核过程与结果

将 $(a-4b,3a-4b,-3a+6b)$ 中的 $a$ 归一为一。取 $b=2/5,3/5$ 时，两项绝对值同为 $3/5$，第三项却为 $7/5$，所以不是最大值并列。余下并列点是 $0,1/2,1$，乘积圆另给 $ma-b=0$。当 $a=0,b\ne0$ 时末项最大。

<a id="test-zh"></a>

### 补充核查

**源码行号** [92–103](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L92-L103)

倍率不为一时取收缩方向，使 $0<a<1$。固定横坐标为 $x_*=b/(1-a)$。每过一周期，到 $x_*$ 的横距与对边半圆半径均乘 $a$。所以在任意正高度紧区间内，三角形会填满逼近缺失轴的单侧条带。轴的周期长度为 $\lvert\log a\rvert$。等变性给出的端点距离下界是目标平移长度，不增距的弯折映射给出相同上界，取等迫使边界映到轴。$a=1$ 的尖点情形须另论。

### 请优先复查

请检查弯折曲面的完备化以及公共环面的周边标记。明确列出的斜率属于指定例族，不能推广到所有可约映射环面。

请对照文中引用的 [Canary](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L211)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L206) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L209)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 11 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 11 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>b3de3e5982109a975d314a4fff9c051e1edf73efbae062ce623e44e7317a1e59</code> |
| TeX | <code>04cde36806d269bf2d46759f633a8604bf4e53553c65d96ec58ac651fe253a83</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 22](../../1.75/reviews/knot-energies-review.md) · [Next · 下一篇 · 24](../../2.21/reviews/boundary-multitwists-review.md)
