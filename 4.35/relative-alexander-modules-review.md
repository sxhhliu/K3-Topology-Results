# Optimal relative realization of 2-knot Alexander modules

**20 / 24 · K3 4.35 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../README.md#paper-20)** · [PDF](relative-alexander-modules.pdf) · [LaTeX](relative-alexander-modules.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 85–126](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L85-L126) · [Relative relations · 相对关系 · 255–310](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L255-L310) · [Injectivity · 单射性 · 449–498](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L449-L498) · [Retractions · 收缩 · 571–602](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L571-L602)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

Given a smooth 2-knot $J$ and an exact sequence $0 \to A(J) \to E \to B \to 0$ with $B$ an integer-torsion-free knot module, a ribbon concordance from $J$ realizes the sequence with one birth per generator in a minimal generating set of $B$. This is optimal. The group inclusion can admit a retraction exactly when the sequence splits.

### How the proof works

The upper knot is constructed, not fixed. Relative handles give generators and relations for the quotient. Hence the number of births bounds the minimum generator count from below. To attain this number the construction has to preserve the inclusion of the old module and the specified quotient map simultaneously.

### Check and result

With $t$ acting by conjugation by a positive meridian, the module coordinate of $WaW^{-1}$ for meridian $a$ is $(1-t)[W]$. This fixes the sign in the row relations. A square presentation matrix unimodular at $t=1$ has nonzero determinant modulo every prime. Its reduction stays injective, ruling out integer torsion in the cokernel.

### What to verify next

Check the minimal presentation input and the two ends of the word construction in the one-generator case. A splitting is the criterion for a realization admitting a group retraction. The theorem does not compute the fusion number of a preassigned upper knot.

Compare the cited input or precedent in [Levine](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/4.35/relative-alexander-modules.tex#L789) with its use in the paper. Comparison with Kawauchi (1990) and Silver (1992) is incomplete.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

固定光滑二结 $J$ 和正合列 $0\to A(J)\to E\to B\to0$，其中结模 $B$ 无整数挠。以带状协和实现两条指定映射，最少出生数等于 $B$ 的最小模生成元数。

### 证明如何推进

上端二结由构造产生。相对手柄给出商模的生成元和关系，所以出生数至少为商模的最小生成元数。取到下界时必须同时保留旧模的嵌入和指定商映射。

### 复核过程与结果

取正经线共轭为 $t$ 的作用。对经线 $a$，$WaW^{-1}$ 的模坐标为 $(1-t)[W]$，这固定了关系行的符号。方形表示矩阵若在 $t=1$ 幺模，则模每个素数的行列式都不是零多项式，约化仍单射，排除了余核中的整数挠。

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

[Previous · 上一篇 · 19](../2.44/fibered-deck-groups-review.md) · [Next · 下一篇 · 21](../1.33/mixed-three-braids-review.md)
