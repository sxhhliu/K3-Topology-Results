# Disk surgery on four-valent graphs and a sharp three-face threshold

**33 / 33 · K3 2.13 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-disk-surgery)** · [PDF](../disk-surgery.pdf) · [LaTeX](../disk-surgery.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 84–107](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L84-L107) · [Curls · 卷环 · 282–315](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L282-L315) · [Contraction · 收缩 · 493–543](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L493-L543) · [Expansions · 展开 · 546–618](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L546-L618)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For cellular four-valent graphs of vanishing mod-two class on a fixed closed oriented surface of positive genus, two faces give infinitely many isolated vertices. With any fixed number of faces at least three, the surgery graph is connected.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L84-L88) | 1 | [546–595](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L546-L595) · [631–658](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L631-L658) | Separate the one- and two-face obstructions from connectivity at three faces. |
| [2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L102-L110) | 2 | [331–385](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L331-L385) · [396–414](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L396-L414) | Check transport of the curl and the exceptional image of the first stabilization. |

### How the proof works

The zero-class case permits a checkerboard description. Inserting a curl changes the face count and serves only to compare different graphs. The marked spine argument needs a legal surgery at fixed face count before the resulting monogon can be reduced for identification.

### Check and result

For a rooted edge, the backs of the selected corners lie in different black disks. The switch pairs the indicated half-edges into a white monogon. Enumeration in genera one, two and three retained 5, 189 and 19,305 one-face configurations. After reduction all gave the predicted contracted cyclic order, including cases with a leaf.

<a id="test-en"></a>

### Additional check

**Source lines** [532–543](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L532-L543) · [558–629](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L558-L629) · [644–657](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L644-L657)

For a tree exchange $T'=T-e+f$, contract the two components of $T-e$ first. In the resulting graph $B$ both $e$ and $f$ join distinct vertices, since either one reconnects the forest. Within nested disk neighborhoods the cyclic order of the boundary ports is unchanged. A star with these ports is unique up to isotopy fixing the boundary, so the marked endpoints are $B/e$ and $B/f$. The common expansion supplies two surgery edges, with transport accounting for the curl positions. A Whitehead move lifts a tree of the common contraction by adjoining the contracted edge on each side.

### Check against the original source

[Bene, Sections 2.1–2.2](https://arxiv.org/pdf/0802.2747#page=5) describes the vertices of the dual complex as marked trivalent bordered fatgraphs and its edges as Whitehead moves. Connectivity follows from its homotopy equivalence with Teichmüller space. The follow-up examines how the disk and tree arguments turn marked moves into surgeries on the closed surface.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/reviews/disk-surgery-review.md#en) · 26 December 2026

**Source limit.** The earlier proofs from 1996 and 1997 were not available in full.

**Fixed surface.** At [488–543](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L488-L543) the backs of the white corner lie in distinct black disks. Switching pairs $k_0$ with $h_1$. After reducing the resulting monogon the new corner pairs join the ends of the two lists in the order $(U,W)$. If one list is empty, the last end of the other list joins its first. Both cannot be empty since $r+t=4g$. Thickening the two stars joined by the edge gives a disk with fixed, distinct ports even when two arms meet outside. The two reduced arc systems have the same noncrossing matching and no interior circle. Match an outermost pair by an isotopy fixing the boundary, then repeat in the remaining disk. Extension by the identity preserves the marking.

**From trees to surgeries.** At [558–629](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L558-L629) use Bene's marked complex with the same puncturing disk, basepoint and tail endpoint throughout. For a Whitehead move lift a spanning tree of the common contraction to either side and add the collapsed edge. It reconnects the split vertex, giving a connected subgraph with one fewer edge than vertices. The two trees contract to the same marked bouquet. For an exchange $T'=T-e+f$, contracting $T-e$ leaves two vertices joined by both $e$ and $f$. At [644–657](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L644-L657) reverse the surgery for $e$ and perform the one for $f$. Both steps have three faces and $2g+1$ vertices. At [356–385](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L356-L385) passage through a bigon sends the port list to the cyclic shift $(1,2,3,0)$ after reduction. This joins different curl placements without deleting a curl along the actual path.

**Scope of the sources.** At [681–709](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L681-L709) a right-angled polygon gives geodesics without repeated edges. Alternating endpoints of lifts force the intersections, giving minimal position. Salter–Sane's rectangles include ordered disjoint intervals on one edge. Their Theorems A and 5.2 require $g\ge3$, despite the broader wording of Corollary B in the author version. The torus uses a separate winding-two argument at [726–758](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L726-L758). Genus-two nonzero classes remain open here. At [157–167](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L157-L167) dual walk parity is intersection with the total mod-two class. Nakamoto's survey states the 1996 results up to homeomorphism and the 1997 results up to isotopy for sufficiently large simple quadrangulations. At $F=2,3$ the dual has $2(2g+F-2)>\binom{F}{2}$ edges. Those hypotheses fail. The early proofs were unavailable in full. The survey and publisher records support only this comparison.

**Sources**  [Bene v1, §§2.1–2.2, pp. 4–5](https://arxiv.org/pdf/0802.2747v1#page=4) · [Salter–Sane, author version, Thm. A, Fig. 2, Rem. 2.5, Lemma 3.5 and Thm. 5.2, pp. 2, 4–5, 7, 10](https://nsalter.science.nd.edu/research/unicellular.pdf#page=2) · [Nakamoto, p. 78, Thms. 3.1, 5.1, 6.1, 6.8, pp. 82, 90–93](https://doi.org/10.4036/iis.2001.77) · [1997, cycle parity, abstract](https://doi.org/10.1006/jctb.1997.1730) · [1997, bipartite case, abstract](https://doi.org/10.1006/jctb.1997.1759)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在正属闭定向曲面上，模二总同调类为零的胞腔四价图在两面时存在无穷多个孤立顶点，固定任意至少三个面时手术图连通。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L84-L88) | 1 | [546–595](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L546-L595) · [631–658](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L631-L658) | 分开核对一面、二面的障碍及三面时的连通性。 |
| [2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L102-L110) | 2 | [331–385](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L331-L385) · [396–414](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L396-L414) | 核对卷环的运输及第一次稳定化的特殊像。 |

### 证明如何推进

零类情形允许棋盘染色描述。插入卷环改变面数，只用来比较不同手术图。带标记脊图的论证必须先在固定面数下作合法手术，再为辨认结果约去所得单边形。

### 复核过程与结果

对选定根边，两角的背侧位于不同黑盘，交换配对后得到白单边形。在属一、二、三的枚举中，分别筛出 5、189、19,305 个单面构型。约去单边形后均得到预期的收缩循环序，包括出现叶端的情形。

<a id="test-zh"></a>

### 补充核查

**源码行号** [532–543](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L532-L543) · [558–629](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L558-L629) · [644–657](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L644-L657)

换树 $T'=T-e+f$ 时先缩掉 $T-e$ 的两个树分量。所得图 $B$ 中，$e,f$ 均跨两个不同顶点，因为加回任一条都能重新连通森林。嵌套盘内收缩保持边界端口的循环次序，给定端口的星形在固定边界同痕下唯一，因而两端正是带原标记的 $B/e$ 与 $B/f$。共同扩张给出两条手术边，卷环位置之差由运输处理。Whitehead 移动时，在两侧分别把被缩边添回公共缩图的生成树，即得相应提升树。

### 对照文献原文

[Bene 第 2.1–2.2 节](https://arxiv.org/pdf/0802.2747#page=5)将对偶复形的顶点描述为带标记的三价有边界胖图，边对应 Whitehead 移动。它与 Teichmüller 空间同伦等价，因而连通。下文复审检查盘与生成树论证如何把带标记的移动变成闭曲面上的手术。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/reviews/disk-surgery-review.md#zh) · 2026 年 12 月 26 日

**原文缺口**　1996 年前史及两篇 1997 年论文的完整原证待核。

**固定曲面。** [488–543](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L488-L543) 白角的两个背面属于不同黑盘，交换后 $k_0$ 与 $h_1$ 配对。为辨认结果而约去单边形后，新角按 $(U,W)$ 的次序衔接两列端点。一列为空时另一列首尾相接。因 $r+t=4g$，两列不能同时为空。两颗星与连接边加厚成盘，纵使两条臂在盘外相接，边界端口仍分别固定。盘内两套弧没有闭分量，且具有相同的无交叉配对。先逐点固定边界对齐最外层弧，再在余盘中重复。向盘外作恒等延拓，因而保留标记。

**换树如何提升为手术。** [558–629](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L558-L629) 在 Bene 的带标记复形中始终共用挖去的盘、基点和尾端点。一次 Whitehead 变换两侧各自提升共同收缩图的生成树，再加回被收缩边。该边接通分裂的顶点，所得子图连通且边数比顶点数少一。两树收缩后得到同一带标记的花束图。对交换 $T'=T-e+f$，先收缩 $T-e$，则 $e,f$ 都连接余下两个顶点。[644–657](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L644-L657) 反向走对应 $e$ 的手术，再正向走对应 $f$ 的手术，两步均保留三面和 $2g+1$ 个顶点。[356–385](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L356-L385) 经二边形移卷后，约去单边形所见端口次序为循环移位 $(1,2,3,0)$。由此可接合不同加卷位置，实际路径中无需删卷。

**原文范围。** [681–709](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L681-L709) 直角多边形给出不重复用边的测地线，提升的理想端点交错迫使相交，故已达最小位置。Salter–Sane 的矩形允许同一边上按指定次序取不交区间。作者版推论 B 写得较宽，但定理 A 和 5.2 都要求 $g\ge3$。环面在 [726–758](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L726-L758) 单独用绕数二证明。属二非零类在本稿仍未解决。[157–167](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.13/disk-surgery.tex#L157-L167) 对偶闭路长度的奇偶性等于它与模二总类的交数。Nakamoto 综述中，1996 年结果允许同胚，1997 年结果保留同痕，都要求顶点充分多且四边剖分为简单图。$F=2,3$ 时对偶边数 $2(2g+F-2)>\binom{F}{2}$，不满足假设。未能取得早期原篇的完整证明，此处只按作者综述和刊方记录比较范围。

**原文定位**  [Bene v1, §§2.1–2.2, pp. 4–5](https://arxiv.org/pdf/0802.2747v1#page=4) · [Salter–Sane, author version, Thm. A, Fig. 2, Rem. 2.5, Lemma 3.5 and Thm. 5.2, pp. 2, 4–5, 7, 10](https://nsalter.science.nd.edu/research/unicellular.pdf#page=2) · [Nakamoto, p. 78, Thms. 3.1, 5.1, 6.1, 6.8, pp. 82, 90–93](https://doi.org/10.4036/iis.2001.77) · [1997, cycle parity, abstract](https://doi.org/10.1006/jctb.1997.1730) · [1997, bipartite case, abstract](https://doi.org/10.1006/jctb.1997.1759)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L840) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L846)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 11 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 11 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>04b05045ec51a25f1f7063b7aac288491160c78744fdf21ea869403ec3ee4167</code> |
| TeX | <code>e7ec1157123211232a814bd4c65bbadc2da58ad01bc28164577b116026cac8a6</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 32](../../1.76/reviews/reidemeister-graphs-review.md) · [Index · 返回目录](../../README.md#index)
