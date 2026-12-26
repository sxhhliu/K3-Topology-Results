# Disk surgery on four-valent graphs and a sharp three-face threshold

**24 / 24 · K3 2.13 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-24)** · [PDF](disk-surgery.pdf) · [LaTeX](disk-surgery.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 84–107](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L84-L107) · [Curls · 卷环 · 282–315](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L282-L315) · [Contraction · 收缩 · 493–543](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L493-L543) · [Expansions · 展开 · 546–618](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L546-L618)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For cellular four-valent graphs of vanishing mod-two class on a fixed closed oriented surface of positive genus, two faces give infinitely many isolated vertices. With any fixed number of faces at least three, the surgery graph is connected.

### How the proof works

The zero-class case permits a checkerboard description. Inserting a curl changes the face count and serves only to compare different graphs. The marked spine argument needs a legal surgery at fixed face count before the resulting monogon can be reduced for identification.

### Check and result

For a rooted edge, the backs of the selected corners lie in different black disks. The switch pairs the indicated half-edges into a white monogon. Enumeration in genera one, two and three retained 5, 189 and 19,305 one-face configurations. After reduction all gave the predicted contracted cyclic order, including cases with a leaf.

### What to verify next

Check that the disk isotopy preserves the marking, and that the change of spanning tree lifts to the stated sequence of surgeries. A combinatorial pairing check does not prove the marked statement or classify all nonzero classes.

Compare the cited input or precedent in [Salter–Sane](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.13/disk-surgery.tex#L888) with its use in the paper. Two early papers could not be checked in full in the prior literature review.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在正属闭定向曲面上，模二总同调类为零的胞腔四价图在两面时存在无穷多个孤立顶点，固定任意至少三个面时手术图连通。

### 证明如何推进

零类情形允许棋盘染色描述。插入卷环改变面数，只用来比较不同手术图。带标记脊图的论证必须先在固定面数下作合法手术，再为辨认结果约去所得单边形。

### 复核过程与结果

对选定根边，两角的背侧位于不同黑盘，交换配对后得到白单边形。在属一、二、三的枚举中，分别筛出 5、189、19,305 个单面构型。约去单边形后均得到预期的收缩循环序，包括出现叶端的情形。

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

[Previous · 上一篇 · 23](../1.76/reidemeister-graphs-review.md)
