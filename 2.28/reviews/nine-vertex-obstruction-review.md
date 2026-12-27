# A nine-vertex obstruction to preserving loxodromics in mapping class groups

**06 / 30 · K3 2.28 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-06)** · [PDF](../nine-vertex-obstruction.pdf) · [LaTeX](../nine-vertex-obstruction.tex) · [HexagonMath · 2612.04709v1](https://hexagonmath.org/2612.04709v1) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Graph · 图 · 59–71](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L59-L71) · [Words · 词 · 154–177](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L154-L177) · [Multicurves · 多曲线 · 192–216](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L192-L216) · [Minimality · 最小性 · 386–428](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L386-L428)

<a id="en"></a>

## English review

The checks below apply to the signed GitHub copy. They include a separate AI reading of the proof. No contradiction was found in the steps checked. Human verification is pending. There is no full Lean proof.

### Claim under review

The same nine-vertex graph works for every surface in the conventions of line 59. For every embedding of its right-angled Artin group, a loxodromic element has reducible image. This gives a negative answer to K3 2.28. A general homomorphism can kill a test word. That possibility matters even though the three words can be chosen before the homomorphism is known.

<a id="map-en"></a>

### Theorems and proof locations

The number opens the statement. Each page is its first page in the PDF. The other links point to steps to inspect.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L69-L71) | 1 | [62–67](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L62-L67) · [154–176](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L154-L176) · [325–329](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L325-L329) | Use injectivity to rule out killing the nontrivial double commutator. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L116-L123) | 2 | [166–176](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L166-L176) · [305–323](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L305-L323) · [325–329](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L325-L329) | Fix the exponent before choosing the homomorphism. The index can depend on that homomorphism. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L127-L132) | 2 | [344–368](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L344-L368) · [370–383](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L370-L383) | Use the shorter cyclic orbit estimate for the middle generator. |
| [5.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L297-L303) | 8 | [192–216](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L192-L216) · [232–274](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L232-L274) · [287–323](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L287-L323) | Check the central kernel after capping and the strict inequality for a filling triple. |
| [7.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L410-L412) | 11 | [386–408](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L386-L408) · [413–428](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L413-L428) | Classify graphs admitting the cyclic comparison, without asserting global minimality. |

### How the proof works

In the complement $H$, a connected dominating path cannot lie in a join of the original graph. If a word in all three deletion kernels were conjugate into a join, retraction to that path would both kill the conjugate and preserve a conjugate of the word. Thus every nonidentity word in the intersection is loxodromic. See [Koberda–Mangahas–Taylor, §2.4](https://arxiv.org/pdf/1412.3663#page=10) for the extension graph and join criterion.

If consecutive powered images commute after capping, their original commutator is central. With $[A,C]=1$, collecting a word gives $[A,B]^rA^sW(1,B,C)$. Deleting $A$ kills the last factor. Deleting $C$ leaves the collected exponents unchanged and kills the remaining product. This justifies the kernel alternative without assuming capping is injective.

### Check and result

**Where strictness enters.** [220–248](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L220-L248) · [305–323](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L305-L323) · [370–383](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L370-L383)

If none of the triple kernel intersections is killed, suppose the curve construction gives only filling triples. Write $u_i,v_i$ for the adjacent pair scores. A filling triple gives $u_i+v_i\ge N+1$. The commutations across consecutive triples give $v_i+u_{i+1}\le N$. Subtraction yields $u_i-u_{i+1}\ge1$, impossible on summing around the cycle. Without the extra unit this argument fails. A nonfilling triple gives a common fixed curve by the extraction proposition. It can differ from the initial disjoint curve.

For the positive word, put $n=-\chi(X)$ and $J=\lfloor10n/3\rfloor$. In the regular permutation image of the commuting pair, let $k$ be the order of $A$ and $y$ the order of $C$ modulo $\langle A\rangle$. If $C^y=A^r$, $0\le r<k$, take $x=k-r$. This also works for $r=0$. For $k,y\ge2$ one has $x+y\le ky/2+2\le2n+2\le J+1$. If either is one, the other is at most $J$ by the cyclic estimate. The middle letter costs at most $J$ more.

<a id="test-en"></a>

### Additional check

**Independent enumeration of the comparison graphs.** [386–428](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L386-L428)

Fix the first induced dominating path $0,1,2$ in $H$. Sort the remaining vertices by their nonempty neighbor sets on this path. A blue partner of each end edge requires at least two vertices with neighbor set $\{0\}$ and two with $\{2\}$. This rules out order below seven. Allow all edges among the outside vertices.

| Order | Sorted encodings | Both partners exist | Alternating return |
|---|---:|---:|---:|
| 7 | 64 | 16 | 0 |
| 8 | 7,168 | 2,176 | 0 |
| 9 | 917,504 | 323,584 | 36 |

Start with the red step $01\to12$. From its last edge, take a blue step to an induced disjoint partner. Test for return to $01$, otherwise follow a red step through a dominating induced path and repeat, marking visited last edges. The 36 encodings have respectively $21,20,19,18$ edges in $H$ with counts $8,12,12,4$. Minimizing the adjacency code over all orders within equal degree classes leaves one type in each group. Their complements match the four constructions. These are counts of rooted encodings. Vertices with the same neighbor set on the fixed path may still be permuted.

### What to verify next

Check the simultaneous choice of pants curves at [192–216](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L192-L216) and the mixed complementary regions at [250–274](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L250-L274). The enumeration tests the graph criterion only. It cannot exclude a smaller counterexample to K3 2.28 by another argument. The finite-group realization and low-complexity surface cases remain important external checks.

<a id="zh"></a>

## 中文审查

本报告核对 GitHub 署名版，包含另一路 AI 独立读稿。所查步骤中尚未发现矛盾。全文仍待人工理解和核验，尚无完整 Lean 证明。

### 所核命题

同一个九顶点图适用于第 59 行约定的每个曲面。其直角 Artin 群的任一嵌入都把某个 loxodromic 元素送到可约映射类，因而给出 K3 2.28 的否定答案。一般同态可能杀死测试词。即使三个词能在同态给定前选好，也要保留这种可能。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号查看陈述。页码为陈述在 PDF 中的起始页，行号链接到需要核读的论证。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L69-L71) | 1 | [62–67](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L62-L67) · [154–176](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L154-L176) · [325–329](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L325-L329) | 用单射性排除非平凡双交换子落入核。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L116-L123) | 2 | [166–176](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L166-L176) · [305–323](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L305-L323) · [325–329](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L325-L329) | 先固定幂次，再选同态。指标可依赖该同态。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L127-L132) | 2 | [344–368](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L344-L368) · [370–383](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L370-L383) | 中间生成元使用更小的循环轨道界。 |
| [5.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L297-L303) | 8 | [192–216](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L192-L216) · [232–274](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L232-L274) · [287–323](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L287-L323) | 核对封边同态的中心核以及填充三元组的严格不等式。 |
| [7.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L410-L412) | 11 | [386–408](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L386-L408) · [413–428](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L413-L428) | 只分类允许这种循环比较的图，不主张全局最小性。 |

### 证明如何推进

在补图 $H$ 中，连通支配路径不可能包含在原图的 join 中。若三个删字核的交中有词能共轭入某个 join，回缩到这条路径一方面杀死该共轭元，另一方面保留原词的一个共轭。因此核交的每个非单位元都是 loxodromic 元素。延拓图与 join 判据见 [Koberda–Mangahas–Taylor 第 2.4 节](https://arxiv.org/pdf/1412.3663#page=10)。

若相邻两字母的幂像封边后交换，封边前的交换子属于中心。由 $[A,C]=1$，整理得 $[A,B]^rA^sW(1,B,C)$。删去 $A$ 说明末项为单位元。删去 $C$ 不改变已整理出的指数，又说明余下乘积为单位元。这样便得到核被杀死的分支，无须假设封边单射。

### 复核过程与结果

**严格不等式究竟用在哪里。** [220–248](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L220-L248) · [305–323](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L305-L323) · [370–383](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L370-L383)

若没有一个核交被杀死，假设抽出的每个三元组都填充。记相邻两对的量为 $u_i,v_i$。填充给出 $u_i+v_i\ge N+1$，跨组交换给出 $v_i+u_{i+1}\le N$。相减得 $u_i-u_{i+1}\ge1$，沿循环求和即矛盾。少掉这个一就无法推出矛盾。不填充时，由多曲线抽取命题得到公共固定曲线，它可能不同于起初找到的那条不交曲线。

对于正词，令 $n=-\chi(X)$、$J=\lfloor10n/3\rfloor$。在交换对的正则置换像中，令 $k$ 为 $A$ 的阶，$y$ 为 $C$ 模 $\langle A\rangle$ 的阶。若 $C^y=A^r$ 且 $0\le r<k$，取 $x=k-r$，这也处理了 $r=0$。若 $k,y\ge2$，则 $x+y\le ky/2+2\le2n+2\le J+1$。若其中一个为一，另一个由循环界至多为 $J$。中间字母再贡献至多 $J$。

<a id="test-zh"></a>

### 补充核查

**独立枚举满足比较条件的图。** [386–428](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L386-L428)

固定 $H$ 中第一条诱导支配路径 $0,1,2$。其余顶点按它们在路径上的非空邻集排序。两端边都要有蓝色搭档，所以邻集恰为 $\{0\}$、恰为 $\{2\}$ 的外点各至少两个。这已经排除七顶点以下的情况。外点之间的边全部自由枚举。

| 顶点数 | 排序后的编码数 | 两端均有蓝色搭档 | 可交替返回 |
|---|---:|---:|---:|
| 7 | 64 | 16 | 0 |
| 8 | 7,168 | 2,176 | 0 |
| 9 | 917,504 | 323,584 | 36 |

从红步 $01\to12$ 出发。由末边走蓝步，找到与之诱导两条不交边的搭档。检查是否回到 $01$，否则经支配诱导路径走红步，重复并标记已访问的末边。36 个编码按 $H$ 边数 $21,20,19,18$ 分组，计数为 $8,12,12,4$。各组固定度数顺序、遍历同度顶点排列取最小邻接编码，都只剩一个同构型。取补图后与论文四种构造相符。表中统计的是固定起始路径的编码，不能当成所有标号图数。

### 请优先复查

建议复查 [192–216](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L192-L216) 中裤曲线如何同时选择，以及 [250–274](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L250-L274) 中两种颜色同时出现的补区域。枚举只检验图论判据，不能排除别的方法找到更小的 K3 2.28 反例。有限群作用的几何实现和低复杂度曲面例外仍值得逐条核对。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/22c26b59e80a523c1d779a54f11fe19fc164c2e0) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L433-L437) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.tex#L439)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and 64 dpi grayscale rendering of all 13 pages. The checks above concern specific arguments. Peer review and a comprehensive priority search are outside their scope.

禁用外部命令后，使用 pdfLaTeX 编译三遍。全部 13 页的提取文本和 64 dpi 灰度渲染均与仓库 PDF 一致。以上证明审查只覆盖列明的推理，不构成同行评审或全面查新。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>d08f9c27cf028c741833e755b44ffd1ff3c7f063c8a9579cc493b99b13766924</code> |
| TeX | <code>487b9e6bbbdba1a45d3a96ac9c6a4824c4d0760057eef1b1b7a19a660563c74c</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 05](../../1.83/reviews/open-virtual-strings-review.md) · [Next · 下一篇 · 07](../../1.64/reviews/braid-lifts-review.md)
