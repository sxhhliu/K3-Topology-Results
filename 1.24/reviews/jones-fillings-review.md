# Jones polynomials distinguish determinant-one fillings of two-bridge quotient tangles

**04 / 33 · K3 1.24 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-jones-fillings)** · [PDF](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf) · [TeX](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex) · [English](#map-en) · [中文](#map-zh)

**Research draft awaiting full human verification.** This report summarizes AI-assisted checks of the displayed version. It does not certify the proof, priority or peer review. The author line and institutional address were added for this repository. The mathematical text is unchanged.

**研究稿尚待人工完整核验。** 本报告汇总该版本的 AI 辅助核查。署名及单位为本次入库补入，数学正文未变。内部审查不构成正确性认证、首创证明或外部同行评议。

<a id="map-en"></a>

## Reading map

For a fixed strong inversion of a nontrivial two-bridge knot, the ordinary Jones polynomial separates the determinant-one fillings of its quotient tangle. A further bound counts coincidences at each odd determinant.

|Result|PDF page|Statement|Proof route|Check|
|---|---|---|---|---|
|1.1 / Cor. 1.2|[1](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=1)|[68–86](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L68-L86)|[254–766](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L254-L766)|Two inversion classes|
|Cor. 1.3|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=2)|[87–94](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L87-L94)|[87–94](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L87-L94)|Unknotting crossing|
|1.4|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=2)|[97–105](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L97-L105)|[120–183](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L120-L183)|Collision dichotomy|
|Prop. 2.3|[5](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=5)|[187–195](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L187-L195)|[196–245](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L196-L245)|Odd determinants|
|Cor. 2.4|[7](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=7)|[247–253](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L247-L253)|[247–253](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L247-L253)|Conditional infinite family|

<a id="audit-en"></a>

## Proof checks

Keep the quotient tangle fixed. The two-bridge hypothesis refers to the surgery knot upstairs. Taking absolute values at minus one forces a candidate unit polynomial into the determinant-one family, but does not identify the meridian. The inversion classification comes from Sakuma and [Hirasawa–Hiura–Sakuma, Proposition 2.2](https://arxiv.org/pdf/2312.06156v2). Separate the torus case before using the palindromic model.

The twist formula first compares indices of the same parity. A reciprocal Laurent divisor controls the opposite parities. At a positive odd determinant p the nonconstant case has 2φ(p) denominator classes modulo 2p. Two distinct classes contribute at most one coincidence between them. Across all odd p, at most one pair reduces to the same class modulo p. This gives the total bound 2φ(p)(φ(p)−1)+1 for each p. Check the derivative at the fourth roots of minus one and the slope tests in Proposition 2.3.

For the second axis compare the six-strand unfolding with the genus-two calculation in Appendix B. The two-dimensional ordinary calculation does not cover that axis. The three-dimensional calculation must handle cancellation at terminal negative entries. Appendix A records the matching identities. [Kotelskiy et al., Theorem 1.2](https://arxiv.org/pdf/2109.14049) supplies a topological distinction between fillings under its hypotheses. Distinction by an ordinary polynomial needs another argument.

### Scope and checks still needed

The [UBC thesis abstract](https://www.grad.ubc.ca/researcher/14329-adem) describes a related pretzel tangle case. The complete thesis was unavailable for comparison. The argument is independent of the general detection claim in [Carmi–Cohen, v1, Theorem 6.9](https://arxiv.org/pdf/2606.22410v1). General Jones detection is not asserted here.

<a id="map-zh"></a>

## 核读表

固定非平凡二桥结的任一强反演，普通 Jones 多项式区分其商缠结的全部行列式一填充。另对一般强反演给出奇行列式的重合计数界。

|结论|PDF 页|命题行号|证明入口|核查重点|
|---|---|---|---|---|
|1.1 / Cor. 1.2|[1](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=1)|[68–86](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L68-L86)|[254–766](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L254-L766)|两类反演与单位排除|
|Cor. 1.3|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=2)|[87–94](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L87-L94)|[87–94](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L87-L94)|解结交叉|
|1.4|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=2)|[97–105](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L97-L105)|[120–183](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L120-L183)|重合二分法|
|Prop. 2.3|[5](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=5)|[187–195](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L187-L195)|[196–245](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L196-L245)|奇行列式|
|Cor. 2.4|[7](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.pdf#page=7)|[247–253](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L247-L253)|[247–253](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/1.24/jones-fillings.tex#L247-L253)|条件性无穷族|

<a id="audit-zh"></a>

## 论证与复核

比较时固定商缠结。二桥条件施加在覆盖空间的手术核上。代入负一取绝对值可把单位多项式候选限制到行列式一族，仍需识别子午线。反演分类使用 Sakuma 与 Hirasawa–Hiura–Sakuma 命题 2.2。使用回文模型前先分离环面结情形。

同奇偶参数先由扭转公式比较，跨奇偶使用 Laurent 因子的互反性。非常值情形固定正奇行列式 p，分母模 2p 有 2φ(p) 个剩余类。任意两个不同类之间至多贡献一对。所有正奇 p 合计至多一对重合在模 p 下同类，由此每个 p 的无序对总数至多 2φ(p)(φ(p)−1)+1。建议核对负一的四次根处的导数及命题 2.3 的斜率测试。

对特殊第二轴可交叉对照六股辫展开和附录 B 的属二计算。普通轴的二维计算不能涵盖特殊轴。三维计算必须处理末端连续负项的抵消。附录 A 给出配对恒等式。Kotelskiy 等的定理 1.2 在其假设下给填充的同痕区分，普通多项式的区分另需论证。

### 范围与待核项

UBC 收录的 Shah 论文摘要涉及一个相关的 pretzel 缠结特例，本次未能比对学位论文全文。论证不依赖 Carmi–Cohen 第一版定理 6.9 的一般声称。本篇不主张解决一般 Jones 检测问题。

[Previous · 上一篇 · 03](../../3.37/reviews/uniform-linearity-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 05](../../3.12/reviews/uniform-area-gap-review.md)
