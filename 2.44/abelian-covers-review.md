# A local obstruction to hyperbolizing abelian covers of surface bundles

**17 / 24 · K3 2.44 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-17)** · [PDF](abelian-covers.pdf) · [LaTeX](abelian-covers.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 31–52](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L31-L52) · [Peripheral data · 周边数据 · 90–112](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L90-L112) · [Exceptional slopes · 例外斜率 · 145–170](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L145-L170) · [Divisibility · 整除性 · 188–205](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L188-L205)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

A local obstruction at neighboring hyperbolic blocks detects covers with no complete hyperbolic metric. It yields a classification of the free abelian covers of the double of the magic manifold.

### How the proof works

A restriction inside a fibre cone is only part of the positive test. The product circle must also survive. If it dies, its image in the covering subgroup centralizes a nonabelian subgroup of the product block, contradicting the centralizer condition for a discrete torsion-free subgroup of $\mathrm{PSL}_2(\mathbb C)$.

### Check and result

Set $a=1$ in $(a-4b,3a-4b,-3a+6b)$. At $b=2/5$ and $3/5$ two absolute values equal $3/5$ but the third is $7/5$. These are not ties for the maximum. The remaining ties occur at $0,1/2,1$. The product circle adds $ma-b=0$. At $a=0$ with $b\ne0$ the last coordinate dominates.

### What to verify next

Check the completion step for the bent surface and the peripheral marking at the common torus. The explicit list of slopes belongs to the indicated family. It is not a list for every reducible mapping torus.

Compare the cited input or precedent in [Canary](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.44/abelian-covers.tex#L211) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

相邻双曲块给出覆盖不可双曲化的局部障碍。应用包括 magic manifold 加倍后的自由阿贝尔覆盖分类，以及一族可约映射环面的例外提升。

### 证明如何推进

正向判据既要求限制空间内存在纤维化方向，也要求乘积圆在商中非零。若该圆被杀掉，覆盖子群里就有一个非平凡元与乘积块的非阿贝尔子群交换，违背无挠离散双曲等距群的中心化子条件。

### 复核过程与结果

将 $(a-4b,3a-4b,-3a+6b)$ 中的 $a$ 归一为一。取 $b=2/5,3/5$ 时，两项绝对值同为 $3/5$，第三项却为 $7/5$，所以不是最大值并列。余下并列点是 $0,1/2,1$，乘积圆另给 $ma-b=0$。当 $a=0,b\ne0$ 时末项最大。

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

[Previous · 上一篇 · 16](../1.75/knot-energies-review.md) · [Next · 下一篇 · 18](../2.21/boundary-multitwists-review.md)
