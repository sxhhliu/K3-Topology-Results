# Isometric retracts and geodesics in Reidemeister graphs

**29 / 30 · K3 1.76 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-29)** · [PDF](../reidemeister-graphs.pdf) · [LaTeX](../reidemeister-graphs.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–94](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L69-L94) · [Smoothing · 平滑 · 351–381](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L351-L381) · [Partitions · 分拆 · 468–505](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L468-L505) · [Asymptotic cones · 渐近锥 · 594–669](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L594-L669)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Every knot type admits integer lattices of arbitrary finite rank as isometric retracts of both Reidemeister graphs. Other examples prescribe how many moves of each type occur on every shortest path.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L69-L82) | 1 | [351–381](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L351-L381) · [416–424](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L416-L424) | Sum the move counts with the prescribed types and signs. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L91-L102) | 2 | [426–448](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L426-L448) · [525–548](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L525-L548) | Verify the braid families in both planar and spherical graphs. |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L106-L108) | 2 | [558–591](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L558-L591) | Keep the corner-distance hypothesis in the crossing lower bound. |
| [D](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L111-L117) | 2 | [600–626](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L600-L626) | Check the retraction and the crossing budget at arbitrary base diagrams. |

### How the proof works

A path inside a product gives an upper bound for distance. The lower bound has to hold for paths leaving the product as well. Smoothing data and colouring estimates control changes under individual moves. Equality of the total distance forces equality in the separate move budgets.

### Check and result

For one marked block the four linking numbers are $(-u,u,u,1-u)$. Their threshold contribution is $3\mathbf1_{u\ge d}+\mathbf1_{u\ge d+1}$. Independent enumeration of the 912 partitions in rectangles of side lengths one to five gave the expected factor of four times the symmetric difference for all 55,055 distinct unordered pairs in the same rectangle.

<a id="test-en"></a>

### Additional check

**Source lines** [297–305](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L297-L305) · [345–381](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L345-L381)

Label the four entrances and swap adjacent labels after recording the sign of each letter. Form cycles of the final permutation. Sum signs only across different cycles and compare each decorated entrance with its exit at the end of the core $C$, before the extra word. For $1\le j\le8$, $0\le t\le32$ and both signs, all 528 checks of the partition, mixed sum and split sides matched the table, with $t=0$ denoting the height case. At $j=t=\epsilon=1$ the singleton is $2$, the sum is $-2$, and only the right pair splits. This finite test does not establish the coloring bound for arbitrary moves.

### What to verify next

Check the decorated parallel strands and the one-move bounds on arbitrary diagrams. The exact move counts apply to the specified endpoints. The finite rectangles do not establish the asymptotic cone statements.

Compare the cited input or precedent in [Hass–Nowik](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L697) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

每种结型的平面和球面 Reidemeister 图都含任意有限秩整数格的等距收缩像。另在指定乘积中确定任意两点间每条最短路的各类移动次数。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L69-L82) | 1 | [351–381](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L351-L381) · [416–424](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L416-L424) | 按指定类型与符号核对移动次数的总和。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L91-L102) | 2 | [426–448](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L426-L448) · [525–548](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L525-L548) | 分别在平面图与球面图中检验这些辫子族。 |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L106-L108) | 2 | [558–591](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L558-L591) | 交叉数下界须保留角点距离假设。 |
| [D](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L111-L117) | 2 | [600–626](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L600-L626) | 对任意基图核对收缩映射与新增交叉数的界。 |

### 证明如何推进

乘积内部的路径给出距离上界。下界必须同时约束离开乘积的路径。平滑数据与染色估计分别控制一次移动的变化。总距离取等后，各类移动的预算也必须同时取等。

### 复核过程与结果

一个标记块给出四个链接数 $(-u,u,u,1-u)$，对应阈值贡献为 $3\mathbf1_{u\ge d}+\mathbf1_{u\ge d+1}$。独立枚举边长各为一至五的矩形中的 912 个带框分拆。同框的 55,055 对不同无序分拆，阈值向量距离均为对称差大小的四倍。

<a id="test-zh"></a>

### 补充核查

**源码行号** [297–305](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L297-L305) · [345–381](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L345-L381)

给四条入口编号，每读一个字母先记录交叉符号再交换相邻标号。以最终置换的循环划分分支，只累加异支之间的符号。检验装饰时，要把入口同核心 $C$ 结束处、附加词之前的出口比较。取 $1\le j\le8$、$0\le t\le32$ 和两个符号，共 528 例，分支划分、异支带符号交叉数之和及分开的装饰侧均与表格一致，$t=0$ 代表高度情形。$j=t=\epsilon=1$ 时单支标号为二，总和为 $-2$，仅右侧分开。这项有限检验不能证明任意移动下的染色界。

### 请优先复查

请检查带装饰平行股及任意图上的单步界。精确移动数适用于指定端点。有限矩形计算也不能代替渐近锥的论证。

请对照文中引用的 [Hass–Nowik](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L697)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L670) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L674)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 17 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 17 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>1190fb67940fdde8521fc0c014e70ae644017fd04b875ec1f3bcbe15102b179c</code> |
| TeX | <code>604d2eb90c68b61b30a76af7f2623a3882416d01ce63455ac6a3a52bd921e286</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 28](../../2.9/reviews/quasipositive-relations-review.md) · [Next · 下一篇 · 30](../../2.13/reviews/disk-surgery-review.md)
