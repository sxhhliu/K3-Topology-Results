# Relations in every degree for the quasipositive braid monoid

**22 / 24 · K3 2.9 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-22)** · [PDF](quasipositive-relations.pdf) · [LaTeX](quasipositive-relations.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 82–112](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L82-L112) · [Central height · 中心高度 · 222–251](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L222-L251) · [Trace calculation · 迹计算 · 439–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L439-L517) · [Factorizations · 分解 · 528–592](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L528-L592)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On three or more strands, every presentation of the quasipositive monoid on all positive half-twists requires infinitely many simultaneous conjugacy classes of relations in every degree at least two.

### How the proof works

Fix a product with two length-$p$ factorizations that cannot be joined by shorter replacements. Every derivation stays in the same product fibre and has constant length. A step must therefore replace the whole word. One conjugacy orbit of relations yields just one conjugacy class of products, so infinitely many pairwise nonconjugate products force infinitely many orbits.

### Check and result

For the Euclidean case $p=6$, planar rotations alone lose the central height. Translating the first centre to zero gives $\lvert e\rvert=\lvert d\rvert\sin(\beta/2)/\sin((\alpha+\beta)/2)$. Substitution in the two heights recovers the negative correction. A separate trace calculation at $z=2$ agreed in all 66 cases $2\le p\le12$ and $0\le r\le5$.

### What to verify next

Check the shorter-product rigidity argument in each geometry and stability on adding strands. Guynee's earlier answer to the original question is credited in the paper. The review concerns the stronger assertion in every degree.

Compare the cited input or precedent in [Guynee](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L625) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

取全部正半扭转为生成元，三股及以上的拟正辫幺半群在每个至少为二的次数均需无穷多个关系的同时共轭轨道。

### 证明如何推进

固定一个有两种长度 $p$ 分解、且短替换不能连通它们的乘积。推导始终留在同一乘积纤维，字长不变，故至少一步须替换全字。一个关系同时共轭轨道只产生一个乘积共轭类，无穷多个两两不共轭的乘积便迫出无穷多个轨道。

### 复核过程与结果

欧氏情形 $p=6$ 中，仅看平面旋转会丢掉中心高度。将首个中心移至零，得到 $\lvert e\rvert=\lvert d\rvert\sin(\beta/2)/\sin((\alpha+\beta)/2)$，代回两个高度可恢复负修正项。另在 $z=2$ 处复算 $2\le p\le12,0\le r\le5$ 的 66 个迹，均一致。

### 请优先复查

请分几何类型核对短乘积刚性，并检查增加股数时的稳定性。论文已将原问题的先行解答归于 Guynee。这里核对的是每个次数分别成立的加强。

请对照文中引用的 [Guynee](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L625)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L593) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.9/quasipositive-relations.tex#L601)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 8 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 8 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>ab48d26176ae259f0603747be9802c0346341746dcd8100d2dc3c2a7e940edf2</code> |
| TeX | <code>dc7fb4865ed15fd1d643349e8dd901f9b3ae64cec141b895cbfe366b2aa2ca9d</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 21](../1.33/mixed-three-braids-review.md) · [Next · 下一篇 · 23](../1.76/reidemeister-graphs-review.md)
