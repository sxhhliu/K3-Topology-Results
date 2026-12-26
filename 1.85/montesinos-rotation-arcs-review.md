# Rotation arcs on canonical components of Montesinos knots

**15 / 24 · K3 1.85 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-15)** · [PDF](montesinos-rotation-arcs.pdf) · [LaTeX](montesinos-rotation-arcs.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 52–89](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L52-L89) · [Local equations · 局部方程 · 291–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L291-L352) · [Initial forms · 首项 · 372–400](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L372-L400) · [Descent · 下降 · 402–452](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L402-L452)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For three-tangle Montesinos knots with hyperbolic base triangle and odd denominators of greatest common divisor one, the canonical character curve is defined over the rationals and contains an arc of rotation characters.

### How the proof works

The descent argument tracks the component containing the complete character. An odd prime can divide two orders at once. That case needs a two-variable relation and a square-free initial form. Control of odd inertia still leaves the prime two and the real arc construction to check.

### Check and result

In characteristic three take $a=b=3$, vanishing gradient and $\lambda=\pm1$. With $U=X-\lambda V$ and weights $(4,2)$, the initial form is $U^3+CUV^4+C'V^6$ with $C\ne0$. The last coefficient need not vanish. The derivative in $U$ is $CV^4$, coprime to the initial form since it contains $U^3$.

### What to verify next

Check the sign quotient at the dihedral point and the passage from trace coordinates to the marked component. The local square-free calculation by itself cannot select the global component.

Compare the cited input or precedent in [Porti](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L687) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对底三角形双曲、三个分母均为奇数且整体互素的由三个有理缠结构成的 Montesinos 结，规范特征曲线定义在有理数域上并含旋转特征弧。三个分母允许两两有公因子。

### 证明如何推进

下降论证要始终追踪含完备特征的分支。一个奇素数可能同时整除两个阶，此时要用二变量关系及无重因子的首项。控制奇素数惯性群后，还要分别处理素数二和实弧构造。

### 复核过程与结果

在特征三下取 $a=b=3$、梯度消失且 $\lambda=\pm1$。置 $U=X-\lambda V$ 并取权 $(4,2)$，首项为 $U^3+CUV^4+C'V^6$，其中 $C\ne0$。末项系数不必为零。对 $U$ 求导得 $CV^4$，因原式含 $U^3$ 而与之互素。

### 请优先复查

请核查二面体点处的符号商，以及从迹坐标回到带标记分支的步骤。局部无重因子计算本身无法选出整体分支。

请对照文中引用的 [Porti](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L687)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L667) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L670)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 20 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 20 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>1b28cfc1c7c783592a1c06fd3b34fa72e9a443dc1530f3e341367e578761c513</code> |
| TeX | <code>69d4f52069cedefba7f041ab9edec4703d88152090868f96b6f011d9b70829bf</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 14](../1.49/freely-periodic-knots-review.md) · [Next · 下一篇 · 16](../1.75/knot-energies-review.md)
