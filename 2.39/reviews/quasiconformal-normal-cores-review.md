# Normal cores of quasiconformal subgroups of big mapping class groups

**19 / 33 · K3 2.39 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-quasiconformal-normal-cores)** · [PDF](../quasiconformal-normal-cores.pdf) · [LaTeX](../quasiconformal-normal-cores.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 51–121](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L51-L121) · [Support · 支撑 · 374–552](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L374-L552) · [Separating twists · 分离扭转 · 557–640](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L557-L640) · [Realization · 实现 · 882–923](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L882-L923)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

On an infinite-type Riemann surface, the normal core of the quasiconformal subgroup consists of compactly supported classes when both cusps and funnels occur, and of classes with finite-type support otherwise.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L84-L95) | 1 | [654–670](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L654-L670) | Check the change of the normal core when both colors occur. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L141-L152) | 2 | [555–567](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L555-L567) · [642–652](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L642-L652) | Trace the separation of conjugates and the topology on the product subgroup. |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L187-L195) | 3 | [1079–1129](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1079-L1129) | Preserve the prescribed finite length data in both realizations. |
| [5.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L805-L813) | 11 | [814–879](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L814-L879) | Distinguish the strict cardinal bound from the example at the threshold. |

### How the proof works

The conformal structure stays fixed while the subgroup is conjugated. Curves escaping compact sets detect a failure of the support condition. A rapidly growing multitwist separates conjugates. Closedness of the parameter subgroup requires recovering coordinates from dual curves, beyond merely producing distinct twists.

### Check and result

Let $t$ be the first nonzero coordinate of a parameter difference. For $j\ge b+t$ and $j+1>|x_t|$, the residue of $n_j/N_j$ modulo $(j+1)^t$ is $(j+1)^{t-1}x_t$, which is nonzero. Every later $n_l/N_j$ is zero modulo the same power. Hence both $\lvert n_j\rvert$ and $\lvert n_l-n_j\rvert$ are at least $N_j$, even with arbitrary signs.

<a id="test-en"></a>

### Additional check

**Source lines** [342–365](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L342-L365) · [654–670](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L654-L670)

Suppose $D=\sup_j D_j<\infty$. For choices with $K(B_j)\le D_j+1/j$, the first two independent hyperbolic elements fix a common normalization at three endpoints. Compactness with bound $D+1$ gives a subsequence. Applying closedness to every sufficiently late tail with bound $D+\epsilon$ gives dilatation at most $D$ for its limit. Each group element occurs at a finite stage, so its exact conjugacy equation holds eventually and survives the limit. The last step uses faithfulness of the action on curves, as explained below.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/reviews/quasiconformal-normal-cores-review.md#en) · 26 December 2026

**Source limit.** The author’s survey confirms the example. The 2007 proof was unavailable.

At [292–365](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L292-L365) reflection across the circle preserves the dilatation bound. Two independent hyperbolics in the first subgroup fix three distinct source and target endpoints. Benoist–Hulin thus gives a homeomorphic limit. Uniform convergence also holds for inverses, so normalization of the deck group passes in both directions. Discreteness gives eventual equality on each fixed conjugate. The faithful curve action identifies the descended class. For the exhaustion, applying the bound $D+\epsilon$ to late tails gives dilatation at most $D$.

At [462–493](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L462-L493) Shapiro permits simultaneous straightening of the locally finite fixed cuffs. On the tails, the third cuffs distinguish the two pants of a handle. Each dual meets just its own cuff, so fixing it forces $|m_i|\iota(d_i,p_i)^2=0$. At [510–553](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L510-L553) finite curve images bound the intersections for each layer. If $ha$ is disjoint from and distinct from $a$, a transversal of $a$ missing $ha$ makes the intersection with $hb$ grow linearly. This excludes that case and allows descent through the five colors with only finitely many exceptions per color.

At [247–290](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L247-L290) the cyclic moduli are infinite and $\pi/\ell$ for cusps and funnels respectively. Separation at [642–670](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L642-L670) detects finite-type support. The remaining permutations preserve colors. In the mixed case a conjugate of every nontrivial finite permutation moves an end across colors, leaving precisely compact support in the core. For [202–206](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L202-L206) Matsuzaki's own survey explicitly attributes the example to reference 37 and allows punctures in Definition 2.15. The 2007 proof itself remained inaccessible. Its example is historical context.

At [585–608](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L585-L608) a dual curve determines the signed exponent since different powers have images with positive mutual intersection. Each row recovers the next coordinate with nonzero coefficient $N_j(j+1)^{j-b-1}$ for $j>b$. Convergence on curves gives successive eventual constancy, hence closedness.

**Sources**  [Benoist–Hulin, Thm. 2.1, p. 3](https://www.imo.universite-paris-saclay.fr/~yves.benoist/prepubli/14quasicircle.pdf#page=3) · [Aramayona–Vlamis, §§3–4](https://arxiv.org/pdf/2003.07950v3#page=10) · [Shapiro, Main theorem (1), p. 1139](https://nyjm.albany.edu/j/2022/28-48v.pdf#page=3) · [Palmer–Wu, Remark 2.6](https://arxiv.org/pdf/2405.03512#page=9) · [Matsuzaki, Def. 2.15, pp. 11–12, 23, ref. 37](https://matsuzak.w.waseda.jp/Published/handbook.pdf#page=11) · [2007 publication](https://doi.org/10.1090/S0002-9939-07-08761-8)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

在无限型黎曼曲面上分类拟共形子群的正规核。尖点和漏斗端同时出现时得到紧支撑类，其余情形得到有限型支撑类。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L84-L95) | 1 | [654–670](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L654-L670) | 检验两种颜色都出现时正规核的变化。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L141-L152) | 2 | [555–567](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L555-L567) · [642–652](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L642-L652) | 追踪共轭分离及乘积子群的拓扑。 |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L187-L195) | 3 | [1079–1129](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1079-L1129) | 两种实现都要保持指定的有限组长度。 |
| [5.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L805-L813) | 11 | [814–879](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L814-L879) | 区别严格基数界与达到临界基数的例子。 |

### 证明如何推进

固定共形结构，再对有关子群取共轭。逃离紧集的曲线检测支撑条件失效，快速增长的多重扭转分离共轭子群。为证明参数子群闭，还需由对偶曲线逐项恢复坐标，不能只证明扭转彼此不同。

### 复核过程与结果

令 $t$ 为参数差的首个非零坐标。在 $j\ge b+t$ 且 $j+1>|x_t|$ 时，$n_j/N_j$ 模 $(j+1)^t$ 的余类为非零的 $(j+1)^{t-1}x_t$，后面的 $n_l/N_j$ 在同一模数下均为零。故任意符号下 $\lvert n_j\rvert$ 与 $\lvert n_l-n_j\rvert$ 均至少为 $N_j$。

<a id="test-zh"></a>

### 补充核查

**源码行号** [342–365](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L342-L365) · [654–670](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L654-L670)

设 $D=\sup_jD_j<\infty$，取 $K(B_j)\le D_j+1/j$。首层两个独立双曲元的端点给出共同的三点归一化。先以界 $D+1$ 用紧性取子列，再对每个 $\epsilon>0$ 在足够靠后的尾部使用界 $D+\epsilon$ 的闭性，得到极限伸缩率至多为 $D$。每个群元都在有限层出现，故其精确共轭等式从某项起恒成立并传到极限。最后一步用到曲线作用的忠实性，见下文。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/reviews/quasiconformal-normal-cores-review.md#zh) · 2026 年 12 月 26 日

**原文缺口**　作者综述确认相关例子，2007 年原证未取得。

[292–365](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L292-L365) 关于圆周反射不增大畸变界。首个子群中两个独立双曲元确定三个互异端点及其互异像，满足 Benoist–Hulin 的归一化条件。极限仍为同胚，逆映射也一致收敛，故正规化甲板群的双向包含均保留。离散性使每个固定共轭像最终恒定，曲线作用忠实保证下降后的映射类正确。穷竭时对尾列使用 $D+\epsilon$ 界，得到畸变至多 $D$。

[462–493](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L462-L493) 用 Shapiro 同时拉直局部有限的固定裤曲线。尾部每个把手的两片裤面由各自第三条裤曲线区分。对偶曲线仅穿过自己的裤曲线，若固定就有 $|m_i|\iota(d_i,p_i)^2=0$。[510–553](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L510-L553) 各层曲线像有限，给出交数上界。若 $ha$ 与 $a$ 不交且不同，取穿过 $a$ 而避开 $ha$ 的横截曲线，它与 $hb$ 的交数会线性增长，矛盾。故可按五种颜色倒推，每色只留有限个例外。

[247–290](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L247-L290) 尖点和漏斗的循环覆盖模量分别为无穷和 $\pi/\ell$。[642–670](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L642-L670) 分离先检测有限型支撑，尚存的置换保色。两种端并存时，任一非平凡有限置换都有共轭元使端跨色，故正规核只剩紧支撑。关于 [202–206](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L202-L206)，Matsuzaki 在本人综述中明确将例子归于第 37 条文献，定义 2.15 允许穿孔。2007 年论文证明尚未取得，文中此处只用作历史背景。

[585–608](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.39/quasiconformal-normal-cores.tex#L585-L608) 对偶曲线的不同扭转幂像两两交数为正，故其像确定带符号指数。第 $j>b$ 行中下一个坐标的系数为 $N_j(j+1)^{j-b-1}\ne0$。曲线上收敛迫使逐坐标最终恒定，得到闭性。

**原文定位**  [Benoist–Hulin, Thm. 2.1, p. 3](https://www.imo.universite-paris-saclay.fr/~yves.benoist/prepubli/14quasicircle.pdf#page=3) · [Aramayona–Vlamis, §§3–4](https://arxiv.org/pdf/2003.07950v3#page=10) · [Shapiro, Main theorem (1), p. 1139](https://nyjm.albany.edu/j/2022/28-48v.pdf#page=3) · [Palmer–Wu, Remark 2.6](https://arxiv.org/pdf/2405.03512#page=9) · [Matsuzaki, Def. 2.15, pp. 11–12, 23, ref. 37](https://matsuzak.w.waseda.jp/Published/handbook.pdf#page=11) · [2007 publication](https://doi.org/10.1090/S0002-9939-07-08761-8)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1132) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.39/quasiconformal-normal-cores.tex#L1142)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 16 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 16 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>1082f9fb8bab7e9aa2744c900fbf9fb8d284c9aa069db864aca0403cf81cd0eb</code> |
| TeX | <code>1b5193d9de5c93c561c555e222f0e21adece200b1ff38cb9e649a60d16fecec6</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 18](../../1.54/reviews/ribbon-intervals-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 20](../../1.54/reviews/concordance-genus-review.md)
