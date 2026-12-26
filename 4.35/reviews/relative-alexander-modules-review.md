# Optimal relative realization of 2-knot Alexander modules

**26 / 30 · K3 4.35 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-26)** · [PDF](../relative-alexander-modules.pdf) · [LaTeX](../relative-alexander-modules.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 85–126](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L85-L126) · [Relative relations · 相对关系 · 255–310](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L255-L310) · [Injectivity · 单射性 · 449–498](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L449-L498) · [Retractions · 收缩 · 571–602](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L571-L602)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Given a smooth 2-knot $J$ and an exact sequence $0 \to A(J) \to E \to B \to 0$ with $B$ an integer-torsion-free knot module, a ribbon concordance from $J$ realizes the sequence with one birth per generator in a minimal generating set of $B$. This is optimal. The group inclusion can admit a retraction exactly when the sequence splits.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L85-L97) | 2 | [375–433](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L375-L433) · [500–502](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L500-L502) | Preserve the given injection and attain the lower bound on births. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L103-L114) | 2 | [286–313](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L286-L313) · [500–502](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L500-L502) | Prove necessity of integer torsion freeness before using the converse construction. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L121-L135) | 2 | [544–605](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L544-L605) | Distinguish the group retraction condition from module splitting. |
| [7.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L644-L650) | 13 | [652–679](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L652-L679) | Check the pairing obstruction and the odd-order realization, including zero torsion. |
| [7.4](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L683-L703) | 13 | [705–740](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L705-L740) | Track each extension class and the single birth separately. |

### How the proof works

The upper knot is constructed, not fixed. Relative handles give generators and relations for the quotient. Hence the number of births bounds the minimum generator count from below. To attain this number the construction has to preserve the inclusion of the old module and the specified quotient map simultaneously.

### Check and result

With $t$ acting by conjugation by a positive meridian, the module coordinate of $WaW^{-1}$ for meridian $a$ is $(1-t)[W]$. This fixes the sign in the row relations. A square presentation matrix unimodular at $t=1$ has nonzero determinant modulo every prime. Its reduction stays injective, ruling out integer torsion in the cokernel.

<a id="test-en"></a>

### Additional check

**Source lines** [171–195](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L171-L195) · [381–421](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L381-L421)

There is a direct check for cyclic $B=R/I\ne0$. Integer torsion freeness implies $I=(I\otimes\mathbb Q)\cap R$. Over the rational Laurent ring the ideal is principal. Choosing a primitive polynomial generator after clearing denominators, Gauss's lemma gives $I=(P)$ over $R$. The type $K$ condition implies $B/(t-1)B=0$, hence $P(1)=\pm1$. Normalize it to one. The last exponent in $W$ is $p_d$ and the first in $x_0^{-1}W$ is $-p_0$. For $d=1$ these are $q_0$ and $q_0-1$, both nonzero. This tests the two associated subgroups in the cyclic construction only.

### What to verify next

Check the minimal presentation input and the two ends of the word construction in the one-generator case. A splitting is the criterion for a realization admitting a group retraction. The theorem does not compute the fusion number of a preassigned upper knot.

Compare the cited input or precedent in [Levine](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L789) with its use in the paper. Comparison with Kawauchi (1990) and Silver (1992) is incomplete.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

固定光滑二结 $J$ 和正合列 $0\to A(J)\to E\to B\to0$，其中结模 $B$ 无整数挠。以带状协和实现两条指定映射，最少出生数等于 $B$ 的最小模生成元数。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L85-L97) | 2 | [375–433](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L375-L433) · [500–502](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L500-L502) | 既要保留指定单射，也要达到出生数下界。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L103-L114) | 2 | [286–313](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L286-L313) · [500–502](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L500-L502) | 先检验余核无整数挠的必要性，再核对逆向构造。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L121-L135) | 2 | [544–605](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L544-L605) | 区分群收缩条件与模分裂条件。 |
| [7.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L644-L650) | 13 | [652–679](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L652-L679) | 核准配对障碍及奇数阶实现，另含无挠情形。 |
| [7.4](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L683-L703) | 13 | [705–740](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L705-L740) | 逐个追踪扩张类及一次出生的实现。 |

### 证明如何推进

上端二结由构造产生。相对手柄给出商模的生成元和关系，所以出生数至少为商模的最小生成元数。取到下界时必须同时保留旧模的嵌入和指定商映射。

### 复核过程与结果

取正经线共轭为 $t$ 的作用。对经线 $a$，$WaW^{-1}$ 的模坐标为 $(1-t)[W]$，这固定了关系行的符号。方形表示矩阵若在 $t=1$ 幺模，则模每个素数的行列式都不是零多项式，约化仍单射，排除了余核中的整数挠。

<a id="test-zh"></a>

### 补充核查

**源码行号** [171–195](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L171-L195) · [381–421](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L381-L421)

对循环模 $B=R/I\ne0$ 可直接检验。无整数挠给出 $I=(I\otimes\mathbb Q)\cap R$。有理 Laurent 环上该理想为主理想，清分母后取本原多项式生成元，由 Gauss 引理在 $R$ 上仍有 $I=(P)$。型 $K$ 条件给 $B/(t-1)B=0$，故 $P(1)=\pm1$，可规范到一。$W$ 末端的指数为 $p_d$，$x_0^{-1}W$ 首端的指数为 $-p_0$。即使 $d=1$，二者分别是 $q_0$ 与 $q_0-1$，均非零。这里只检验循环模构造中的两个关联子群。

### 请优先复查

请检查最小表示定理的输入和单生成元构造中字的两端。正合列分裂是能选到群收缩实现的判据。本定理不计算预先指定上端二结的融合数。

请对照文中引用的 [Levine](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L789)，核查已有结论的范围与本稿中的用法。与 Kawauchi（1990）及 Silver（1992）的比对尚未完成。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L753) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L758)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 15 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 15 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>6d72d5630f41bc56024b51eb582956eb74432f61302cb8d58cc3470d2bb9cc6b</code> |
| TeX | <code>d2a63aecaade61814268f901fdb48986ce27c4656befa556865140d043ae5d31</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 25](../../2.44/reviews/fibered-deck-groups-review.md) · [Next · 下一篇 · 27](../../1.33/reviews/mixed-three-braids-review.md)
