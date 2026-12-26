# Simple elevations of closed curves: typical degree and prescribed winding

**14 / 30 · K3 2.11 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-14)** · [PDF](../simple-elevations.pdf) · [LaTeX](../simple-elevations.tex) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 69–81](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L81) · [Counting · 计数 · 545–592](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L545-L592) · [Regular covers · 正则覆盖 · 697–704](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L704) · [Winding one · 绕行一次 · 916–961](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L916-L961)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For primitive closed geodesics sampled uniformly in length balls or fixed-width windows on a closed oriented negatively curved surface, the typical minimum cover degree for a simple elevation has order $T/\log T$. For each primitive class and each $m\ge2$, a finite regular cover realizes winding exactly $m$ with all elevations simple and nonseparating.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L83) | 1 | [638–686](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L638-L686) | Track the probability loss after conditioning on homology and when taking moments. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L146-L152) | 2 | [595–636](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L595-L636) · [642–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L642-L674) | The same exceptional set must work for every regular cover and winding. |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L201-L209) | 3 | [438–513](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L438-L513) | Check the number of chains in the short length window before enlarging it. |
| [6.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L703) | 9 | [831–912](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L831-L912) | Preserve the exact period and embeddedness when passing between surface groups. |

### How the proof works

The typical-degree theorem samples primitive oriented geodesics. The lower bound counts arcs in small covers even when a lift winds several times. The upper bound packs separated segments into shared sheets before completing the cover. A separate argument constructs regular covers and controls the order of the element in one finite quotient.

### Check and result

For winding greater than one, cut out one period at an interior point of a base edge. Its ends cannot lie on the same lifted edge, since projection is injective there. In the one-winding obstruction, if $r>1$ is odd and $2^r\equiv1\bmod r$, the least prime $p$ dividing $r$ forces the order of two modulo $p$ to divide both $p-1$ and $r$, hence to be one, a contradiction.

<a id="test-en"></a>

### Additional check

**Source lines** [844–894](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L844-L894)

Write $U$ up to conjugacy as $v^e$, with cyclic length $C=e\lvert v\rvert$. A proper divisor of $em$ is at most $em/2$, contradicting the quoted spelling bound for the corresponding power of $v$. Thus $U$ has order $m$. At $m=2$ both pieces survive, excluding $A_p=1,U_p$. At $m\ge3$ membership of both pieces in the cyclic subgroup would give a nonempty relation of length strictly below $2mC/3\le(m-1)C$. Strictness matters at $m=3$. A product of separating quotients keeps both the period and all crossing exclusions, assuming residual finiteness.

### What to verify next

Recheck simultaneous sheet completion in variable curvature and the common finite quotient retaining the required separations. The typical scale for ordinary covers gives no such bound for regular covers.

Compare the cited input or precedent in [Aougab–Gaster](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L977) with its use in the paper.

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在闭定向负曲率曲面上，从长度球或固定宽度的窗口中均匀抽取本原闭测地线，其典型最小简单提升度为 $T/\log T$ 量级。另对每个本原类及每个整数 $m\ge2$，存在有限正则覆盖，使所有提升均恰好绕行 $m$ 次且为非分离简单闭曲线。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L69-L83) | 1 | [638–686](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L638-L686) | 追踪按同调条件化及求矩时的概率损失。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L146-L152) | 2 | [595–636](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L595-L636) · [642–674](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L642-L674) | 同一例外集必须同时适用于所有正则覆盖和绕行数。 |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L201-L209) | 3 | [438–513](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L438-L513) | 先在短长度窗口内估计链数，再扩大窗口。 |
| [6.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L697-L703) | 9 | [831–912](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L831-L912) | 换曲面群时同时保持精确周期与嵌入性。 |

### 证明如何推进

典型度数定理抽取定向本原闭测地线。下界允许提升多次绕行，仍在小覆盖中计弧。上界先让分离的段共用覆盖层，再补全覆盖。正则覆盖使用另一套论证，在同一个有限商中控制元素阶。

### 复核过程与结果

多次绕行时在底边内点切出一个周期，两个端点不能在同一条提升边上，否则投影在该边单射，会提前回到同一点。一次绕行障碍中，若奇数 $r>1$ 满足 $2^r\equiv1\bmod r$，取其最小素因子 $p$。二模 $p$ 的阶同时整除 $p-1$ 与 $r$，只能为一，矛盾。

<a id="test-zh"></a>

### 补充核查

**源码行号** [844–894](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L844-L894)

令 $U$ 共轭于 $v^e$，循环长度为 $C=e\lvert v\rvert$。若 $v$ 的阶为 $em$ 的真因子，则至多为 $em/2$，与文中引用的拼写下界冲突。因此 $U$ 的阶恰为 $m$。当 $m=2$，两段都非平凡，排除 $A_p=1,U_p$。当 $m\ge3$，两段都在循环子群里会给出长度严格小于 $2mC/3\le(m-1)C$ 的非空关系，临界 $m=3$ 正需严格不等式。以剩余有限性为前提，有限多个分离商取直积即可同时保持周期并排除各交叉。

### 请优先复查

请复核变曲率下覆盖层的同时补全，以及所有分离条件在同一个有限商中的保留。普通覆盖的典型阶不能直接用作正则覆盖的上界。

请对照文中引用的 [Aougab–Gaster](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L977)，核查已有结论的范围与本稿中的用法。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L962) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.11/simple-elevations.tex#L970)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 13 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 13 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>28230a36f6e9d31b61824bd73f83b8ff77ae6623adcbd7f2d452dc44751d6a01</code> |
| TeX | <code>b60a41bc27d78144fc51a8e2e579063251f0bd8348359b7cbe4fc4470f49493c</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 13](../../2.48/reviews/symmetric-product-tori-review.md) · [Next · 下一篇 · 15](../../1.54/reviews/ribbon-intervals-review.md)
