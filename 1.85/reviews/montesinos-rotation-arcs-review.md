# Rotation arcs on canonical components of Montesinos knots

**21 / 30 · K3 1.85 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-21)** · [PDF](../montesinos-rotation-arcs.pdf) · [LaTeX](../montesinos-rotation-arcs.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 52–89](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L52-L89) · [Local equations · 局部方程 · 291–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L291-L352) · [Initial forms · 首项 · 372–400](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L372-L400) · [Descent · 下降 · 402–452](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L402-L452)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For three-tangle Montesinos knots with hyperbolic base triangle and odd denominators of greatest common divisor one, the canonical character curve is defined over the rationals and contains an arc of rotation characters.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L66-L76) | 1 | [324–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L352) · [432–438](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L432-L438) | Check the descent at odd primes separately from the prime two. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L80-L86) | 2 | [453–470](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L453-L470) · [524–565](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L524-L565) · [570–639](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L570-L639) | Track the two complete lifts on the claimed component for odd pretzels. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L88-L90) | 2 | [166–174](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L166-L174) | Separate existence on a conjugate curve, faithfulness off a countable set and stabilization. |

### How the proof works

The descent argument tracks the component containing the complete character. An odd prime can divide two orders at once. That case needs a two-variable relation and a square-free initial form. Control of odd inertia still leaves the prime two and the real arc construction to check.

### Check and result

In characteristic three take $a=b=3$, vanishing gradient and $\lambda=\pm1$. With $U=X-\lambda V$ and weights $(4,2)$, the initial form is $U^3+CUV^4+C'V^6$ with $C\ne0$. The last coefficient need not vanish. The derivative in $U$ is $CV^4$, coprime to the initial form since it contains $U^3$.

<a id="test-en"></a>

### Additional check

**Source lines** [182–191](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L182-L191) · [324–331](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L331) · [351–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L351-L352)

At an odd residue characteristic, the involution $Q\mapsto-Q$ has invariant parameter $Q^2$. At the point used in the proof, $(x+yz)^2=(1-y^2)(1-z^2)\ne0$, so $D_x$ is a unit. Holding $y,z$ fixed, Taylor expansion of $Q^2=4D$ modulo $Q^3$ gives $x-\bar x=Q^2/(4D_x)$. The coefficient is invertible, which is the local coordinate test needed for the change of invariant parameters. This test presupposes a relative deformation satisfying the power relations. It cannot be reused in characteristic two.

### What to verify next

Check the sign quotient at the dihedral point and the passage from trace coordinates to the marked component. The local square-free calculation by itself cannot select the global component.

Compare the cited input or precedent in [Porti](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L687) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对底三角形双曲、三个分母均为奇数且整体互素的由三个有理缠结构成的 Montesinos 结，规范特征曲线定义在有理数域上并含旋转特征弧。三个分母允许两两有公因子。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L66-L76) | 1 | [324–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L352) · [432–438](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L432-L438) | 分别检验奇素数及素数二处的下降。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L80-L86) | 2 | [453–470](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L453-L470) · [524–565](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L524-L565) · [570–639](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L570-L639) | 在奇数扭转的 pretzel 情形追踪两个完备提升所在的分支。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L88-L90) | 2 | [166–174](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L166-L174) | 区分共轭曲线上的存在性、可数集外的忠实性与链稳定。 |

### 证明如何推进

下降论证要始终追踪含完备特征的分支。一个奇素数可能同时整除两个阶，此时要用二变量关系及无重因子的首项。控制奇素数惯性群后，还要分别处理素数二和实弧构造。

### 复核过程与结果

在特征三下取 $a=b=3$、梯度消失且 $\lambda=\pm1$。置 $U=X-\lambda V$ 并取权 $(4,2)$，首项为 $U^3+CUV^4+C'V^6$，其中 $C\ne0$。末项系数不必为零。对 $U$ 求导得 $CV^4$，因原式含 $U^3$ 而与之互素。

<a id="test-zh"></a>

### 补充核查

**源码行号** [182–191](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L182-L191) · [324–331](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L324-L331) · [351–352](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.85/montesinos-rotation-arcs.tex#L351-L352)

奇剩余特征下，对合 $Q\mapsto-Q$ 的不变参数为 $Q^2$。在证明所用点，$(x+yz)^2=(1-y^2)(1-z^2)\ne0$，所以 $D_x$ 可逆。固定 $y,z$，把 $Q^2=4D$ 作 Taylor 展开并模去 $Q^3$，得到 $x-\bar x=Q^2/(4D_x)$。系数可逆，满足替换不变参数所需的局部坐标检验。这里仍需相对形变满足幂关系，此检验不能照搬到特征二。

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

[Previous · 上一篇 · 20](../../1.49/reviews/freely-periodic-knots-review.md) · [Next · 下一篇 · 22](../../1.75/reviews/knot-energies-review.md)
