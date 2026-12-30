# Isometric retracts and geodesics in Reidemeister graphs

**32 / 33 · K3 1.76 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-reidemeister-graphs)** · [PDF](../reidemeister-graphs.pdf) · [LaTeX](../reidemeister-graphs.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reviews/reidemeister-graphs-review.md#en) · 26 December 2026

At [130–148](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L130-L148) Hass–Nowik give $X_{j-1}+Y_j$ for a matched addition and consecutive indices at the top–bottom crossing of III. Their Theorem 3.1 fixes two type I moves and excludes unmatched moves for a specific pair. The quadratic unknot bounds and the three-braid exchange have separate precedents. At [208–232](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L208-L232) and [272–275](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L272-L275) the two remaining switches after smoothing III consist of one mixed and one self switch, both in the parallel case and in the cap-and-cup case. Deleting the other component removes the mixed switch. The alternating boundary equation plus one overstrand equality bounds the change of each minimum by one, for arbitrary intermediate diagrams.

At [279–291](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L279-L291) the open two-braid imposes $p(a-b)=0$. Two copies give two free parameters exactly at prime $p$ for one retained strand with prescribed entrance color. Retaining both gives a common translation $\pm2\delta$ at each underpass of the original diagram, with sign determined by the crossing. Zero writhe cancels these translations and the mutual signed sum. At [351–381](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L351-L381) the check followed entrance labels through the braid, partitioned the exits into cycles and summed the signs between cycles. All 656 cases with $1\le j\le8$, either the height case or $1\le t\le40$, and both remaining signs agreed. This finite check concerns the table. The general counts follow from the singleton contributions $-1,-2,-2,-1$ and the extra $\pm t+\epsilon$.

At [401–423](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L401-L423) each parity test with writhe has cost at most one per move. Equality for both excludes unmatched II. Matched II must hit the two records of one coordinate. For III, distinct prescribed color vectors have distance at least two, and adjacent levels with common sign and color are confined to a single positive box pair. The counts hold for the indicated endpoints. The cone step [594–625](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L594-L625) additionally uses eventual separation of any finite set of prefixes, rounding error $O(h/s_n)$ and lower semicontinuity of variation before taking the supremum over finite label sets. The density of the absolutely continuous part gives a contractive left inverse.

**Sources**  [Hass–Nowik, §2 and Thm. 3.1, pp. 3–5, 8–9](https://arxiv.org/pdf/0708.2509#page=4) · [Hass–Nowik, Thm. 2.1, p. 3](https://arxiv.org/pdf/0711.2350#page=3) · [Hass–Kalka–Nowik, Thm. 2.3 and §3, pp. 3–7](https://arxiv.org/pdf/0906.0137#page=3)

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

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reviews/reidemeister-graphs-review.md#zh) · 2026 年 12 月 26 日

[130–148](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L130-L148) Hass–Nowik 给出同向 II 型增加的 $X_{j-1}+Y_j$ 及 III 型顶底交叉的相邻指标。其定理 3.1 对特定端点固定两次 I 型并排除反向 II 型。平凡结的二次界与三股辫交换另有先例。[208–232](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L208-L232) 和 [272–275](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L272-L275) 中，无论平行平滑还是帽杯平滑，比较两幅局部图都涉及一次混合换交及一次自换交。删去另一分量后混合换交消失。四端颜色交替和条件外只多一个上股等式，每个着色最小值至多变一。此论证对任意中间图有效。

[279–291](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L279-L291) 剪开的二股辫要求 $p(a-b)=0$，仅留一条平行线且固定入口色时，两份串接恰在素数 $p$ 处给出两个自由参数。两条都保留时，原图每次下穿使两个颜色同移 $\pm2\delta$，符号由交叉决定。零 writhe 使总平移和两股间的有符号交叉和均为零。[351–381](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L351-L381) 另逐字跟踪入口标签，按出口置换分圈并累加跨圈符号。取 $1\le j\le8$，每个 $j$ 分别取高度情形及 $1\le t\le40$ 的坐标情形，剩余交叉各取两种符号，656 项均与表相符。有限核算只检查该表。一般式来自单点分量的贡献 $-1,-2,-2,-1$ 及附加的 $\pm t+\epsilon$。

[401–423](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L401-L423) 两套奇偶检验分别连同 writhe 每步至多变一。同时取等排除反向 II 型，同向 II 型必须命中同坐标的两条记录。III 型中预设的不同颜色向量相距至少二，同号同色的相邻层只可能来自一个盒坐标的正交叉对。计数限于指定端点。渐近锥步骤 [594–625](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.76/reidemeister-graphs.tex#L594-L625) 还要对任意有限标签集先分开前缀，控制舍入误差 $O(h/s_n)$，用全变差下半连续性后再对有限集取上确界。取绝对连续部分的密度给出非扩张左逆。

**原文定位**  [Hass–Nowik, §2 and Thm. 3.1, pp. 3–5, 8–9](https://arxiv.org/pdf/0708.2509#page=4) · [Hass–Nowik, Thm. 2.1, p. 3](https://arxiv.org/pdf/0711.2350#page=3) · [Hass–Kalka–Nowik, Thm. 2.3 and §3, pp. 3–7](https://arxiv.org/pdf/0906.0137#page=3)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L670) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.76/reidemeister-graphs.tex#L674)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 17 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 17 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>1190fb67940fdde8521fc0c014e70ae644017fd04b875ec1f3bcbe15102b179c</code> |
| TeX | <code>604d2eb90c68b61b30a76af7f2623a3882416d01ce63455ac6a3a52bd921e286</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 31](../../2.9/reviews/quasipositive-relations-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 33](../../2.13/reviews/disk-surgery-review.md)
