# Simultaneous pseudo-Anosov realization for right-angled Artin groups

**07 / 33 · K3 2.28 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-simultaneous-realization)** · [PDF](../simultaneous-realization.pdf) · [LaTeX](../simultaneous-realization.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 79–124](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L79-L124) · [Finite quotient · 有限商 · 256–401](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L256-L401) · [One cover · 同一覆盖 · 402–563](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L402-L563) · [Genus costs · 属的代价 · 564–707](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L564-L707)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

One quasi-isometric embedding into a mapping class group makes any prescribed finite set of nonidentity elements of a right-angled Artin group pseudo-Anosov, provided none is conjugate into a nontrivial join subgroup. We also bound the required genus.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L79-L86) | 1 | [482–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L482-L517) · [538–561](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L538-L561) | Require one choice of orbits and one power that work for the entire finite list. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L99-L105) | 2 | [555–561](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L555-L561) · [627–643](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L627-L643) | Compare the finite-list upper bound with the three-block obstruction for the specified graph. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L116-L122) | 2 | [646–651](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L646-L651) | Check the common exponent and the change of quantifiers from a single genus to a genus bound. |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L661-L667) | 19 | [669–704](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L669-L704) | Convert the genus estimate into a lower bound on list size and count the short tests separately. |

### How the proof works

A specialization for one trace difference witnesses a nonzero polynomial. A common finite field and a single assignment are then required for all differences so that the curves belong to one cover. In the leading term, changing the exponent $e$ to $e+1$ contributes the factor $(e+1)^2/e^2$. At $e=-1$ the term vanishes without creating a new path.

### Check and result

The three test words have bounded syllable count with powers of size $M$, so their total binary cost is $O(1+\log M)$. If their realization requires genus above $G$, then $G<K'(1+\log M)^k$. Inversion gives a stretched exponential lower bound. Ordinary letter length would lose this conclusion.

<a id="test-en"></a>

### Additional check

**Source lines** [500–516](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L500-L516) · [538–553](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L538-L553)

Write $A=A_0=p^C$ and $P=p^L$. At most $D_0A^2$ indices are deleted. Grouping loses a factor at most $A$, and a radius-two ball contains at most $(1+D_0A)^2$ vertices. Survivals at mutual distance at least three depend on disjoint random variables. Each succeeds with probability at least $1/(4D_0A)$. The failure probability is thus at most $\exp(-c p^{L-4C})$ for some $c>0$ and large $p$. When $L>4C$ this beats a polynomial number of tests. Assuming independence for adjacent candidates would invalidate the estimate. The follow-up below examines the finite quotient and the high powers of twists.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/reviews/simultaneous-realization-review.md#en) · 26 December 2026

At [299–398](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L299-L398) a star omits a directed step, bounding degrees there. A maximal trace term jumps at every relevant syllable. Replacing an exponent $e$ by $e+1$ changes its factor by $(e+1)^2/e^2$, increasing for positive $e$, decreasing for negative $e$, with zero at $-1$. Avoid the finitely many bad primes and specialize the product of the required nonzero differences in one field.

At [500–516](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L500-L516) a crossing sends $q$ to $qs$. Bad orbits lie in products $L_vL_us^{-1}$, costing at most $D_0A^2$ indices. With degree at most $D_0A$, a greedy choice at distance three leaves at least $(p^L-D_0A^2)/(A(1+D_0A)^2)$ independent trials. Survival is at least $1/(4D_0A)$ each. Since $A=p^C$, the exponent $L-4C$ is positive. At [523–558](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L523-L558) a negative letter belongs to its translating prefix. Equal weights of opposite sign give $bL_v=w^{j'-j}b'L_v$, excluded by separation. The largest weight dominates as $J>B_0|w|$.

At [193–253](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L193-L253) injectivity and the centralizer argument separate the annuli. Both endpoint markings project. The diameter convention and the upper bound on the thresholded sum for complete clean markings in Masur–Minsky give the required length estimate. At [627–651](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L627-L651) the exponential lower bound uses eighteen vertices. Both the surface and comparison constants may depend on the finite list.

**Sources**  [Masur–Minsky II, (2.1), §2.4, Thm. 6.12, p. 55](https://arxiv.org/pdf/math/9807150v1#page=55)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

给定直角 Artin 群中任意有限批不共轭进非平凡 join 子群的非单位元，存在同一个拟等距嵌入使它们全为伪 Anosov。固定定义图时，所需曲面属有关于二进制音节总长度的多项式上界。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L79-L86) | 1 | [482–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L482-L517) · [538–561](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L538-L561) | 所选轨道与幂次必须同时适用于整张有限清单。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L99-L105) | 2 | [555–561](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L555-L561) · [627–643](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L627-L643) | 将有限清单上界与指定图的三块障碍比较。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L116-L122) | 2 | [646–651](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L646-L651) | 核对公共指数以及从单一亏格到亏格上界的量词。 |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L661-L667) | 19 | [669–704](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L669-L704) | 由亏格估计反推清单长度下界，另数短测试词。 |

### 证明如何推进

只为一个迹差特化变量可证相应多项式非零。必须再选共同有限域和一次同时赋值，才能把曲线放在同一覆盖上。将指数 $e$ 改为 $e+1$ 时，首项系数乘 $(e+1)^2/e^2$。在 $e=-1$ 处该项消失且不增加新路径。

### 复核过程与结果

三个测试词的音节个数有统一上界，幂的大小为 $M$，二进制总成本为 $O(1+\log M)$。若同时实现必须使属大于 $G$，则 $G<K'(1+\log M)^k$。反解得到伸缩指数下界。改用普通字长就推不出这个界。

<a id="test-zh"></a>

### 补充核查

**源码行号** [500–516](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L500-L516) · [538–553](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L538-L553)

写 $A=A_0=p^C$、$P=p^L$。删除至多 $D_0A^2$ 个指标，按轨道分组至多损失因子 $A$，冲突图半径二的球至多含 $(1+D_0A)^2$ 个顶点。距离至少三的候选的存活事件依赖不相交的随机变量。单项成功概率至少为 $1/(4D_0A)$，故充分大的 $p$ 下失败概率至多为 $\exp(-c p^{L-4C})$，其中 $c>0$。当 $L>4C$，足以同时应付多项式多个要求。相邻候选不能直接视为独立。有限商与高次扭转步骤见下文复审。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/reviews/simultaneous-realization-review.md#zh) · 2026 年 12 月 26 日

[299–398](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L299-L398) 星子群缺一个有向步，故次数受限。极大迹项在有关音节都必须跳。把指数 $e$ 改为 $e+1$，相应因子乘 $(e+1)^2/e^2$，正指数增大，负指数减小，$-1$ 时归零。避开有限个坏素数，对所有所需非零差的乘积在同一域内赋值。

[500–516](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L500-L516) 交点使 $q$ 对应 $qs$。坏轨道落在 $L_vL_us^{-1}$ 一类乘积内，至多删去 $D_0A^2$ 个指标。度至多 $D_0A$，按距离至少三贪心选取，至少保留 $(p^L-D_0A^2)/(A(1+D_0A)^2)$ 个独立试验。各自存活率至少 $1/(4D_0A)$。因 $A=p^C$，指数 $L-4C$ 为正。[523–558](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L523-L558) 负字母的平移前缀包含本字母。同权异号会给出 $bL_v=w^{j'-j}b'L_v$，与分离条件冲突。由 $J>B_0|w|$ 最大权不会被抵消。

[193–253](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L193-L253) 先有单射，再由中心化子论证区别各环带。两端标记都有投影，Masur–Minsky 的直径约定与完整干净标记的阈值和上界给出长度估计。[627–651](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.28/simultaneous-realization.tex#L627-L651) 指数下界用十八点图。曲面与比较常数均可依赖给定的有限清单。

**原文定位**  [Masur–Minsky II, (2.1), §2.4, Thm. 6.12, p. 55](https://arxiv.org/pdf/math/9807150v1#page=55)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L708) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.28/simultaneous-realization.tex#L714)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 21 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 21 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>128ba65b727a1eb3cd8342c56cabd1b6ef38a4b394db7fe93d876e4b2f45fc15</code> |
| TeX | <code>dd9b70352dc6dcd00f6f12b377b9736252b0178d2c736e0d7d21e38b7523b7c7</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 06](../../3.37/reviews/sharp-linear-dimensions-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 08](../../1.83/reviews/open-virtual-strings-review.md)
