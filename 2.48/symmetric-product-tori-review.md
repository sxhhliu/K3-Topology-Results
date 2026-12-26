# Triple cup products and isotopy of product tori in symmetric products of surfaces

**07 / 24 · K3 2.48 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-07)** · [PDF](symmetric-product-tori.pdf) · [LaTeX](symmetric-product-tori.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–95](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L69-L95) · [Compression · 压缩 · 257–356](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L257-L356) · [Frames · 标架 · 544–573](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L544-L573) · [Parity · 奇偶性 · 578–619](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L578-L619)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

An integral triple cup form distinguishes homotopy and isotopy questions for product tori. For deficient rank at fixed homology span, smooth isotopy has a parity obstruction in genus four and rank three.

### How the proof works

The first comparison is equality of marked homology sublattices. Equal rank alone is insufficient. Compression reduces the deficient-rank case to framed cores. The integral degree-three obstruction persists for totally real immersions, whereas the real frame projection can retain only parity in the exceptional dimension.

### Check and result

In genus four and rank three an even nonzero value passes the smooth test but fails the Lagrangian test. For the mod-two count, the slice with $0<\alpha<\pi$ singles out just one of $t=\pm\alpha$ on the chosen sheet. The clean diagonal contribution must be treated separately. The use of $2c_2=\theta^2$ to obtain vanishing here depends on torsion-freeness in degree four.

### What to verify next

Check transport for one fixed taming form at sufficiently small positive parameter. In full rank and genus at least three, vanishing is only necessary for the two isotopy columns. The homotopy classification does not supply the converse there.

Compare the cited input or precedent in [Perutz](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L698) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

用整三重杯积区分曲面对称积中乘积环面的同伦、光滑同位和 Lagrangian 同位。在亏秩情形，属四秩三出现额外的奇偶障碍。

### 证明如何推进

先比较带标记同调子格是否相等，仅有相同秩不够。压缩把亏秩问题化为带标架核心的比较。全实浸入问题保留三次整障碍，投影到实标架后，例外维数可只保留奇偶性。

### 复核过程与结果

属四秩三时，非零偶值通过光滑同位判据，却不能通过 Lagrangian 判据。模二计数中，$0<\alpha<\pi$ 的切片在指定的片上只取到 $t=\pm\alpha$ 中的一个。对角线的干净相交贡献须另算。这里用 $2c_2=\theta^2$ 推消失还依赖四次上同调无挠。

### 请优先复查

请在足够小的正参数下核对同一个驯服形式上的搬运。满秩且属至少三时，消失对两类同位仅为必要条件，同伦分类不能补出逆向结论。

请对照文中引用的 [Perutz](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L698)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L660) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.48/symmetric-product-tori.tex#L663)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 25 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 25 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>5a3d96c3f034b7786cfb45b524ca77f224c7b6821377e61730afc655654aa445</code> |
| TeX | <code>aecb60450642eeb395451dba28082d0011fcf39a05ecfdd7f1900199aa415912</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 06](../3.62/seifert-degree-bounds-review.md) · [Next · 下一篇 · 08](../2.11/simple-elevations-review.md)
