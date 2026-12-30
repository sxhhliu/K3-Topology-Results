# Positive factorizations of braid lifts and the covering degree

**10 / 33 · K3 1.64 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-braid-lifts)** · [PDF](../braid-lifts.pdf) · [LaTeX](../braid-lifts.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 47–122](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L47-L122) · [Capping · 封帽 · 406–508](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L406-L508) · [Braid words · 辫字 · 610–650](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L610-L650) · [Strand bounds · 股数界 · 667–750](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L667-L750)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For a finite set of covering degrees, every downward-closed failure pattern can be realized by pure braids on sufficiently many strands. A separate theorem gives the minimum strand count for nonquasipositive knot examples with arbitrarily long positive allowable factorizations in all prescribed covers.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L47-L53) | 1 | [533–572](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L533-L572) | Assemble principal divisor sets without introducing an unwanted degree. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L74-L81) | 2 | [430–449](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L430-L449) · [459–487](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L459-L487) | Check the obstruction exactly one step beyond each divisible threshold. |
| [1.4](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L87-L93) | 2 | [577–651](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L577-L651) | Isolate degree five and check the endpoint of the positive range. |
| [1.5](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L101-L112) | 3 | [668–702](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L668-L702) | Verify existence and minimality separately for each possible minimum degree. |

### How the proof works

The pure braid theorem allows sufficiently many strands to prescribe the failure set. The minimum instead concerns knot closures. Individual degrees supply lower bounds. Equality requires a single braid meeting every requested degree. In the word calculation $XaY=XY(Y^{-1}aY)$ retains one positive band for each deleted generator.

### Check and result

In $\{2,3,6\}$ a downward-closed prescription containing six must contain two and three. The singleton containing two is also allowed. In the separate five-strand construction take $A=8,Q=16$. The estimates give four-ball genus at least $20$ and distance at least $\lceil33/2\rceil=17$ from every quasipositive knot.

<a id="test-en"></a>

### Additional check

**Source lines** [421–449](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L421-L449)

After capping all but one boundary, $V^d=W^s=T$. At $Q=dA+1$ right-veering would force $V^{ds}\alpha\preceq W^{ds}\alpha$, hence $T^s\alpha\preceq T^d\alpha$, impossible for an essential arc if $d<s$. Equality at $d=s$ forces $V=W$. In the capped homology quotient their images of $e_1-e_2$ differ by $e_1-2e_2+e_3$, which is nonconstant. At $s=4$ in characteristic two this is $(1,0,1,0)$, still nonzero modulo constants. The argument uses the specified page and the right-veering implication.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/reviews/braid-lifts-review.md#en) · 26 December 2026

At [153–207](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L153-L207) the lift fixing one boundary point commutes with the deck group and fixes every boundary component pointwise. A loop around $j$ points adds $j$ to the sheet index. Its $\gcd(j,d)$ lifts each have degree $k=d/\gcd(j,d)$. Dividing the angular displacement $2\pi kF$ by $k$ gives one positive twist on each lifted annulus, with identity on both edges. Apply this for $j=s,s-1$.

At [415–450](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L415-L450) for $d\mid s$ capping all but one boundary sends $Z,t_u$ to $T$. At $Q=dA+1$ the image is $V^{-1}W$ with $V^d=W^s=T$. Right-veering would give $T^s\alpha\preceq T^d\alpha$ if $d<s$. For $d=s\ge4$ it forces $V=W$, contradicted by their actions on zero-sum vectors modulo constants over $\mathbb F_p$ for $p\mid s$. The difference $(1,-2,1,0,\ldots)$ is nonconstant even for $p=2$. If a larger $Q$ admitted a positive factorization, multiplying by the omitted positive inner twists would give one at the excluded threshold.

At [257–295](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L257-L295) equation (4) has $9+12$ twists before $T_{10j}$. Both parity formulas on p. 1548 retain this block for $g\ge4$ and $2g-4$ boundaries. Dual curves preserve nonseparation after capping. Proposition 3 applies to each fixed lifted arc at [514–531](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L514-L531). Failure of positivity on this page leaves Stein fillability via other open books undecided.

**Sources**  [Harvey–Kawamuro–Plamenevskaya, Lemma 3.1, p. 7](https://arxiv.org/pdf/0712.1557#page=7) · [Honda–Kazez–Matić, Lemma 2.5, p. 4](https://arxiv.org/pdf/math/0510639#page=4) · [Baykur–Monden–Van Horn-Morris, Props. 1, 3, Thms. 8, 9, 16, pp. 1532–1534, 1540–1541, 1547–1548](https://msp.org/agt/2017/17-3/agt-v17-n3-p06-p.pdf#page=14)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

对有限个覆盖次数，任一按整除关系向下封闭的正分解失败集，都能由股数充分大的纯辫实现。另一定理研究在所有指定次数下都能作任意长正允许分解的非拟正结例。最小覆盖次数为二、三、至少四时，最少股数依次为五、四、三。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L47-L53) | 1 | [533–572](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L533-L572) | 组合主因子集时须排除额外覆盖次数。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L74-L81) | 2 | [430–449](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L430-L449) · [459–487](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L459-L487) | 对整除的覆盖次数，在阈值后一格检验障碍。 |
| [1.4](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L87-L93) | 2 | [577–651](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L577-L651) | 单独处理五次覆盖并核对正分解区间的端点。 |
| [1.5](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L101-L112) | 3 | [668–702](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L668-L702) | 按最小覆盖次数分别核对构造与股数下界。 |

### 证明如何推进

纯辫定理允许用足够多的股指定失败集。最少股数定理研究闭包为结的辫。各次数分别给出下界，等号还需同一条辫满足全部次数。辫字运算中，$XaY=XY(Y^{-1}aY)$ 为每个删掉的生成元保留一条正带。

### 复核过程与结果

在 $\{2,3,6\}$ 中，若指定六失败，向下封闭要求二、三也失败。只指定二失败也允许。另取五股构造的 $A=8,Q=16$，代入得到四维球亏格至少 $20$，与任一拟正结的协和距离至少 $\lceil33/2\rceil=17$。

<a id="test-zh"></a>

### 补充核查

**源码行号** [421–449](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L421-L449)

封帽至只剩一个边界后 $V^d=W^s=T$。在 $Q=dA+1$，右偏性将迫使 $V^{ds}\alpha\preceq W^{ds}\alpha$，即 $T^s\alpha\preceq T^d\alpha$。当 $d<s$，本质弧的严格右移排除了这种可能。当 $d=s$，取等会迫使 $V=W$。但在全封帽同调商中，二者对 $e_1-e_2$ 的像相差非常向量 $e_1-2e_2+e_3$。即使 $s=4$ 且特征为二，此向量仍为 $(1,0,1,0)$，模常向量后非零。论证依赖指定的页及正分解蕴含右偏性。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/reviews/braid-lifts-review.md#zh) · 2026 年 12 月 26 日

[153–207](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L153-L207) 固定一个边界点的提升与甲板群交换，逐点固定所有边界。围住 $j$ 个点的圈使片号加 $j$，有 $\gcd(j,d)$ 个提升，每个次数 $k=d/\gcd(j,d)$。角位移 $2\pi kF$ 除以 $k$，在每个提升环带上得到一次正扭转，两边均为恒等。分别取 $j=s,s-1$。

[415–450](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L415-L450) 当 $d\mid s$，只留一条边界时 $Z,t_u$ 均变为 $T$。在 $Q=dA+1$ 处得到 $V^{-1}W$，其中 $V^d=W^s=T$。若右偏且 $d<s$，则 $T^s\alpha\preceq T^d\alpha$，矛盾。若 $d=s\ge4$ 则迫使 $V=W$。取素数 $p\mid s$，在模常向量的零和空间中，两作用之差可取 $(1,-2,1,0,\ldots)$，特征二仍非常向量。若更大的 $Q$ 有正分解，补上所差的正内扭转即会在已排除的阈值处得到正分解。

[257–295](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L257-L295) 原文式(4)在 $T_{10j}$ 前有 $9+12$ 个扭转。第1548页两种奇偶公式均保留此块，适用于 $g\ge4$、$2g-4$ 条边界。封帽后对偶曲线仍证非分离。[514–531](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.64/braid-lifts.tex#L514-L531) 对每条固定提升弧用命题3。本页无正分解仍不能排除其他开书给出 Stein 填充。

**原文定位**  [Harvey–Kawamuro–Plamenevskaya, Lemma 3.1, p. 7](https://arxiv.org/pdf/0712.1557#page=7) · [Honda–Kazez–Matić, Lemma 2.5, p. 4](https://arxiv.org/pdf/math/0510639#page=4) · [Baykur–Monden–Van Horn-Morris, Props. 1, 3, Thms. 8, 9, 16, pp. 1532–1534, 1540–1541, 1547–1548](https://msp.org/agt/2017/17-3/agt-v17-n3-p06-p.pdf#page=14)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L803) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.64/braid-lifts.tex#L806)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 19 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 19 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>f87e8e596a122b5f017f7ca5405ee0edf8f30c805ff84d0cea5e887703991ddc</code> |
| TeX | <code>6b9c9fedd9dbf6869facfb8bd463756348cea9e6c738cb866da84ab431398dfe</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 09](../../2.28/reviews/nine-vertex-obstruction-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 11](../../1.89/reviews/long-links-review.md)
