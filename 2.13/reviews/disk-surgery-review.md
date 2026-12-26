# Disk surgery on four-valent graphs and a sharp three-face threshold

**30 / 30 · K3 2.13 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-30)** · [PDF](../disk-surgery.pdf) · [LaTeX](../disk-surgery.tex) · [中文审查](#zh) · [English review](#en)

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

[Bene, Sections 2.1–2.2](https://arxiv.org/pdf/0802.2747#page=5) describes the vertices of the dual complex as marked trivalent bordered fatgraphs and its edges as Whitehead moves. Connectivity follows from its homotopy equivalence with Teichmüller space. Passing from these marked moves to surgeries on the closed surface still needs the disk and tree arguments here.

### What to verify next

Check that the disk isotopy preserves the marking, and that the change of spanning tree lifts to the stated sequence of surgeries. A combinatorial pairing check does not prove the marked statement or classify all nonzero classes.

Compare the cited input or precedent in [Salter–Sane](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L888) with its use in the paper. Two early papers could not be checked in full in the prior literature review.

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

[Bene 第 2.1–2.2 节](https://arxiv.org/pdf/0802.2747#page=5)将对偶复形的顶点描述为带标记的三价有边界胖图，边对应 Whitehead 移动。它与 Teichmüller 空间同伦等价，因而连通。从这些带标记的移动过渡到闭曲面上的手术，仍需本稿的盘及生成树论证。

### 请优先复查

请确认盘内同痕保留标记，且换生成树可以提升为所述手术序列。组合配对检查既不能证明带标记的结论，也不能分类全部非零类。

请对照文中引用的 [Salter–Sane](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L888)，核查已有结论的范围与本稿中的用法。前期文献查核尚未读全两篇早期论文。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L840) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L846)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 11 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 11 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>04b05045ec51a25f1f7063b7aac288491160c78744fdf21ea869403ec3ee4167</code> |
| TeX | <code>e7ec1157123211232a814bd4c65bbadc2da58ad01bc28164577b116026cac8a6</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 29](../../1.76/reviews/reidemeister-graphs-review.md)
