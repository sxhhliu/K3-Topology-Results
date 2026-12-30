# Optimal relative realization of 2-knot Alexander modules

**29 / 33 · K3 4.35 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-relative-alexander-modules)** · [PDF](../relative-alexander-modules.pdf) · [LaTeX](../relative-alexander-modules.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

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

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/reviews/relative-alexander-modules-review.md#en) · 26 December 2026

**Source limit.** Full comparison with Kawauchi (1990) and Silver (1992) is pending.

At [171–201](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L171-L201) Levine gives homological dimension one for nonzero integer-torsion-free modules of type $K$ and uses a square resolution with unimodular augmentation. To keep the specified generators, compare this resolution with the chosen surjection. Schanuel gives $L\oplus R^s\simeq R^{r+s}$, so the projective kernel has class extended from $\mathbb Z$. For $r\ge2$ Swan's strict rank inequality holds. For $r=1$ take determinants, and for $r=0$ use the empty presentation. The kernel and cokernel of $t-1$ vanish, so augmentation gives an integral isomorphism. Left multiplication by $P(1)^{-1}$ changes only the relations. At [290–310](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L290-L310) the relative complex has just the square differential with invertible augmentation. It is injective and its cokernel needs at most one generator per birth.

At [381–421](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L381-L421) normalizing a cyclic relation by a unit multiplies its right side by the same unit. In $W$ one can remove the known prefix and $v$ to isolate $x_{d-1}^{p_d}$. In $x_0^{-1}W$ removing the known suffix leaves $x_0^{-p_0}$. Both powers are nonzero even at $d=1$, when $q_0=p_1=1-p_0$. The relative free bases thus define the HNN isomorphism. Britton embeds the base, and the meridian exponent detects the remaining time coordinate. The relation $x=(1-t)(qx+[v])$ gives $Px=c$. In the variant [571–604](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L571-L604) the commutator retains $x_d$ with total exponent zero, so the first associated subgroup is proper. The other endpoint still has nonzero $x_0$ exponent.

At [544–559](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L544-L559) a group retraction respects meridian conjugation and gives a module splitting. Conversely lifts in the prescribed kernel give $c_i=0$, so sending every new meridian to $a$ realizes that retraction. The upper knot varies. At [144–149](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L144-L149) Kawauchi's 2008 paper credits the earlier one-component bound and treats absolute realization. Silver's abstract discusses Rapaport's conjecture for efficient ribbon concordances. Full comparison with Kawauchi 1990 and Silver 1992 is still open, including any relative realization statements.

**Sources**  [Levine, Prop. 3.5, p. 10](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/knotmods.pdf#page=11) · [Levine, proof of Thm. 11.1, p. 31](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/knotmods.pdf#page=32) · [Swan, Thm. 1.1, p. 112](https://scispace.com/pdf/projective-modules-over-laurent-polynomial-rings-2nvim4o8j2.pdf#page=2) · [Kawauchi, 2008, Lemma 3.1 and Thm. 3.2, p. 358](https://msp.org/gtm/2008/14/gtm-2008-14-016s.pdf#page=6) · [Kawauchi, publication list, no. 37](https://sites.google.com/view/kawauchiwriting) · [Silver, 1992, abstract](https://www.sciencedirect.com/science/article/pii/0022404992900136)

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

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/reviews/relative-alexander-modules-review.md#zh) · 2026 年 12 月 26 日

**原文缺口**　Kawauchi（1990）及 Silver（1992）全文覆盖范围待核。

[171–201](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L171-L201) Levine 给出非零、无整数挠的 $K$ 型模的同调维数为一，并在证明中使用增广可逆的方阵自由分解。为保留指定生成元，须将此分解与指定满射比较。Schanuel 给出 $L\oplus R^s\simeq R^{r+s}$，故投射核的类来自 $\mathbb Z$。当 $r\ge2$ 时满足 Swan 的严格秩条件，$r=1$ 时取行列式，$r=0$ 用空呈示。乘以 $t-1$ 的核和余核均为零，故增广后为整数同构。左乘 $P(1)^{-1}$ 只改变关系。[290–310](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L290-L310) 相对复形只有增广可逆的方阵微分，它是单射，余核所需生成元数至多为出生数。

[381–421](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L381-L421) 循环关系用单位归一化时，右端也要乘同一单位。从 $W$ 去掉已知前缀和 $v$ 后得到 $x_{d-1}^{p_d}$，从 $x_0^{-1}W$ 去掉已知后缀后得到 $x_0^{-p_0}$。即使 $d=1$，也有 $q_0=p_1=1-p_0$，两端指数均非零。两套相对自由基给出 HNN 同构。Britton 引理嵌入基群，子午线指数检测余下的时间坐标。关系 $x=(1-t)(qx+[v])$ 化为 $Px=c$。[571–604](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L571-L604) 的改造中，交换子保留字母 $x_d$ 且其总指数为零，故第一关联子群为真子群。另一端的 $x_0$ 总指数仍非零。

[544–559](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L544-L559) 群收缩保持子午线共轭，因而诱导模分裂。反之在指定收缩的核内取提升可令 $c_i=0$，将各新子午线送到 $a$ 即实现该收缩。上端结允许变化。[144–149](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/4.35/relative-alexander-modules.tex#L144-L149) Kawauchi 的 2008 年论文追溯了早先的单分支界，并给出绝对实现。Silver 摘要讨论高效带状协和的 Rapaport 猜想。Kawauchi 1990 和 Silver 1992 两篇全文尚未取得，是否含相对实现命题仍待核。

**原文定位**  [Levine, Prop. 3.5, p. 10](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/knotmods.pdf#page=11) · [Levine, proof of Thm. 11.1, p. 31](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/knotmods.pdf#page=32) · [Swan, Thm. 1.1, p. 112](https://scispace.com/pdf/projective-modules-over-laurent-polynomial-rings-2nvim4o8j2.pdf#page=2) · [Kawauchi, 2008, Lemma 3.1 and Thm. 3.2, p. 358](https://msp.org/gtm/2008/14/gtm-2008-14-016s.pdf#page=6) · [Kawauchi, publication list, no. 37](https://sites.google.com/view/kawauchiwriting) · [Silver, 1992, abstract](https://www.sciencedirect.com/science/article/pii/0022404992900136)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L753) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L758)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 15 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 15 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>6d72d5630f41bc56024b51eb582956eb74432f61302cb8d58cc3470d2bb9cc6b</code> |
| TeX | <code>d2a63aecaade61814268f901fdb48986ce27c4656befa556865140d043ae5d31</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 28](../../2.44/reviews/fibered-deck-groups-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 30](../../1.33/reviews/mixed-three-braids-review.md)
