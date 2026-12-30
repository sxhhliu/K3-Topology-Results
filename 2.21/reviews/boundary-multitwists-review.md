# Shortest positive factorizations of boundary multitwists with many boundary components

**27 / 33 · K3 2.21 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-boundary-multitwists)** · [PDF](../boundary-multitwists.pdf) · [LaTeX](../boundary-multitwists.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 76–124](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L76-L124) · [Numerical restrictions · 数值限制 · 349–367](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L349-L367) · [Lower bounds · 下界 · 544–608](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L544-L608) · [Pencils · 铅笔构造 · 613–895](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L613-L895)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For $g\ge 3$ and $2g-2 < b \le 4g+4$, the paper determines the minimum length of a positive factorization of the boundary multitwist, with 71 exceptions to the general formula. Twists must be about essential nonperipheral curves. Both separating and nonseparating curves are allowed.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L83-L90) | 1 | [521–540](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L521-L540) · [878–890](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L878-L890) | Compare the lower bound with the exceptional pencils and check the cutoff at genus eighteen. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L141-L150) | 1 | [497–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L497-L517) | Check the spectrum in its stated range and the isolated extra lengths. |

### How the proof works

Blowing down the marked sections gives a pencil member of square $b$ and length $4g-4+b+\chi(Y)$. The lower bound restricts possible ambient manifolds and multiplicities. Equality additionally needs a pencil realizing each minimum. Capping boundary circles is valid only with the required essentiality of the curves.

### Check and result

For $3\le g\le17$ each genus has $2g+6$ admissible boundary counts. Their sum is $390$. An independent enumeration with signed plane multiplicities and the ruled parity constraint returned the same 71 improvements, leaving 319 pairs at the general bound. The last plane candidate at genus 18 would require a square equal to 61, strictly between 49 and 64.

<a id="test-en"></a>

### Additional check

**Source lines** [509–516](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L509-L516) · [618–655](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L618-L655) · [673–695](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L673-L695)

For $(g,b)=(17,57)$ consider the one-point blowup of the plane. The class $11F-8E=3F+8(F-E)$ is the restriction of $\mathcal O(3,8)$ under the graph embedding of the blowdown and the pencil of lines. Its square is $121-64=57$, and its canonical pairing is $-33+8=-25$. Adjunction gives $1+(57-25)/2=17$. The length is $4(17-1)+57+4=125$. If all vanishing cycles separated, the blown-up fibration with section would retain the fibre's first homology, contradicting $b_1=0$. Connectedness of the nodal stratum is needed to pass from one to all. This verifies the example without settling the exclusions.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/reviews/boundary-multitwists-review.md#en) · 26 December 2026

**Source limit.** Only the abstract of Akhmedov–Monden (2024) was available for the comparison.

**Uniform comparison.** At [217–290](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L217-L290) any disk after capping would first force the planar sides to partition the labels. Retaining two marked centers from one part then leaves a nontrivial twist. Relative minimality gives maximality in Li–Zhang. Positive area and genus, positivity on exceptional classes and $g>h$ allow Lemma 3.15. If $p>0$ the positive component has negative definite orthogonal complement, hence is the whole adjoint surface. Its genus $p+2-g$ is at least $h$. At [349–367](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L349-L367) improvement forces $j=0,1$ and $p\le8,16$ respectively. At or above genus eighteen the sole borderline case requires square $61$ in the plane. At [404–479](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L404-L479) both quartic discriminants recompute to $257$. For $c=g-2h+1\ge2$ the four reducible fibers give $4c$ nodes. Simple branch values give another $2(2h+2c-2)$, with $2c-2>0$ residual branch points at each tangency. Taking $h=H$ gives the required upper bound.

**Independent count.** At [529–608](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L529-L608) the independent search enumerated sorted signed plane tuples subject to the two moments and sorted ruled tuples with $1\le m_i<a$, testing $a\sum m_i-\sum m_i^2=w$ and divisibility by $2a$ for even $a$. Including the quadric gives 71 strict improvements in 390 pairs. Recomputing genus, square and Euler contribution for each of the 36 right endpoints at [105–122](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L105-L122) gives 29 plane, 10 quadric, 26 elliptic and 6 genus-two-base pairs after capping. At [509–516](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L509-L516) the plane square $57$ is impossible. On its one-point blowup $11F-8E=3F+8(F-E)$ is very ample, with square $57$ and canonical pairing $-25$. This gives genus 17 and length 125. The two zero-square adjoints give 128 and 140.

**Existence.** At [673–716](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L673-L716) every plane entry satisfies $d>\sum m_i$. For odd $q\ge3$ Homma's condition becomes $(q-a)/2\ge(3-a)/2$. At [718–833](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L718-L833) the product with $4a$ base points gives $2a$ by a free involution, or twelve before quotient for $a=3$. The free Klein action gives $(4+8k)/4=2k+1$ points. Only $t=p(0)$ cancels both coordinate factors once, leaving degree $2k-1>0$. Reducedness permits local perturbation downstairs. A trivial vanishing cycle would force the ruling degree to divide one. At [835–876](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L835-L876) the degree-five product handles $q=10$. For $9,11$ the bad locus over the exceptional section has codimension at least two by the three conditions along a curve and at least two at finitely many points. The argument requires $b>2g-2$. Akhmedov–Monden's abstract confirms a relation between ruling genus, blowups and fiber genus. The full paper was unavailable for comparison of its precise inequalities or any further overlap.

**Sources**  [Li–Zhang, Def. 3.7, Lemmas 3.9 and 3.15, Cor. 3.16](https://arxiv.org/pdf/0904.4294#page=16) · [Li–Liu v3, Lemma 3.5(2)](https://arxiv.org/pdf/math/0012048v3#page=14) · [Homma, Thm. 3.4, p. 24](https://teapot.lib.ocha.ac.jp/record/34791/file_preview/KJ00004830508.pdf#page=8) · [Baykur–Monden–Van Horn-Morris, proof of Thm. 6](https://msp.org/agt/2017/17-3/agt-v17-n3-p06-p.pdf#page=9) · [Akhmedov–Monden, 2024, abstract](https://www.jstage.jst.go.jp/article/jmath/76/2/76_337/_article/-char/en)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

当亏格 $g\ge3$ 且边界数满足 $2g-2<b\le4g+4$ 时，给出边界多重扭转的正分解最短长度及通式的 71 个例外。扭转曲线必须本质且不平行于边界，允许分离和非分离曲线。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L83-L90) | 1 | [521–540](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L521-L540) · [878–890](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L878-L890) | 把下界与例外铅笔的构造配对，核对亏格十八的分界。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L141-L150) | 1 | [497–517](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L497-L517) | 在规定范围内检验长度谱以及额外出现的孤立长度。 |

### 证明如何推进

吹下标记截面后，铅笔成员自交为 $b$，分解长度为 $4g-4+b+\chi(Y)$。下界限制环境流形和重数，等号还需要构造取到每个最小值的铅笔。给边界封帽时必须保留所需曲线的本质性。

### 复核过程与结果

当 $3\le g\le17$ 时，每个属有 $2g+6$ 个允许的边界数，共 390 对。保留平面情形的带符号重数和直纹情形的奇偶约束后，独立枚举复得同样的 71 个改进项，余下 319 对保留通界。属十八最后的平面候选要求平方数等于介于 49 与 64 之间的 61。

<a id="test-zh"></a>

### 补充核查

**源码行号** [509–516](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L509-L516) · [618–655](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L618-L655) · [673–695](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L673-L695)

对 $(g,b)=(17,57)$，取平面的一点吹起。吹下与过该点的直线铅笔给出图嵌入，$11F-8E=3F+8(F-E)$ 是 $\mathcal O(3,8)$ 的限制。自交 $121-64=57$，典范配对 $-33+8=-25$，伴随公式给亏格 $1+(57-25)/2=17$。长度为 $4(17-1)+57+4=125$。若消失圈全部分离，吹起后有截面的纤维化会保留纤维的一阶同调，与 $b_1=0$ 矛盾。从一个分离圈推到全部需要节点层连通。这核对了构造，其他长度的排除仍须另证。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/reviews/boundary-multitwists-review.md#zh) · 2026 年 12 月 26 日

**原文缺口**　Akhmedov–Monden（2024）只取得摘要，精确不等式待核。

**统一比较。** [217–290](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L217-L290) 若封帽后有曲线围盘，先保留单个边界可知各平面侧把标号分块。再保留同一块内两个标记点，只剩非平凡扭转，矛盾。相对极小性给出 Li–Zhang 所需极大性。面积与属为正、与所有例外类的交数为正及 $g>h$ 允许应用引理 3.15。若 $p>0$，正平方分量的正交补负定，故伴随曲面连通，其属 $p+2-g$ 至少是 $h$。[349–367](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L349-L367) 严格改进只可能有 $j=0,1$，相应 $p$ 至多为 8、16。属至少十八时唯一边界情形要求平面中平方数为 61。[404–479](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L404-L479) 两个四次式的判别式复算均为 257。令 $c=g-2h+1\ge2$，四个可约纤维共给 $4c$ 个节点，单分支值再给 $2(2h+2c-2)$ 个，切触时仍有 $2c-2>0$ 个分支点。取 $h=H$ 即达上界。

**独立计数。** [529–608](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L529-L608) 对平面情形按大小枚举满足两矩条件的带符号元组。直纹情形枚举 $1\le m_i<a$ 的有序元组，核验 $a\sum m_i-\sum m_i^2=w$，偶数 $a$ 时再验 $2a$ 整除条件。加上二次曲面后，390 对中有 71 对严格改进。逐行复算 [105–122](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L105-L122) 的 36 个右端点的属、自交数和欧拉示性数贡献，封帽后平面、二次曲面、椭圆底及属二底各覆盖 29、10、26、6 对。[509–516](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L509-L516) 平面上不可能有平方 57。吹起一点后 $11F-8E=3F+8(F-E)$ 很充沛，平方 57，典范配对 $-25$，给出属 17 和长度 125。两种零平方伴随类给出 128、140。

**几何实现。** [673–716](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L673-L716) 全部平面条目均满足 $d>\sum m_i$。奇数 $q\ge3$ 时 Homma 的条件化为 $(q-a)/2\ge(3-a)/2$。[718–833](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L718-L833) 乘积上 $4a$ 个基点经自由对合得 $2a$ 个，$a=3$ 时直接取乘积得十二个。自由 Klein 四元群作用给出 $(4+8k)/4=2k+1$ 个基点。仅 $t=p(0)$ 时两个坐标因子各约去一次，剩余次数 $2k-1>0$。所有成员均约化，故可在商上局部扰动。平凡消失圈会迫使直纹次数整除一。[835–876](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/2.21/boundary-multitwists.tex#L835-L876) 当 $q=10$ 用五次线丛的乘积。$q=9,11$ 时，沿特殊截面的一般点有三个条件，有限个特殊点至少有两个条件，故坏集余维至少二。结论限于 $b>2g-2$。Akhmedov–Monden 摘要确认研究底属、吹起数和纤维属的关系，未取得全文以核实精确不等式或排除进一步重合。

**原文定位**  [Li–Zhang, Def. 3.7, Lemmas 3.9 and 3.15, Cor. 3.16](https://arxiv.org/pdf/0904.4294#page=16) · [Li–Liu v3, Lemma 3.5(2)](https://arxiv.org/pdf/math/0012048v3#page=14) · [Homma, Thm. 3.4, p. 24](https://teapot.lib.ocha.ac.jp/record/34791/file_preview/KJ00004830508.pdf#page=8) · [Baykur–Monden–Van Horn-Morris, proof of Thm. 6](https://msp.org/agt/2017/17-3/agt-v17-n3-p06-p.pdf#page=9) · [Akhmedov–Monden, 2024, abstract](https://www.jstage.jst.go.jp/article/jmath/76/2/76_337/_article/-char/en)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L959) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/2.21/boundary-multitwists.tex#L967)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 13 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 13 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>3adb000babc2200fe7ee926b37d6857d2b9ee9f82dda76346241abfee490880b</code> |
| TeX | <code>be2c09971ff95e7cc7508619fbb6eeb66db4a0e82aca14b12156b5cc68333a82</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 26](../../2.44/reviews/abelian-covers-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 28](../../2.44/reviews/fibered-deck-groups-review.md)
