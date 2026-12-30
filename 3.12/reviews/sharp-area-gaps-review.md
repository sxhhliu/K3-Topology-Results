# Sharp area gaps for incompressible surfaces and minimal surface entropy

**01 / 33 · K3 3.12 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-sharp-area-gaps)** · [PDF](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf) · [TeX](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex) · [English](#map-en) · [中文](#map-zh)

**Research draft awaiting full human verification.** This report summarizes AI-assisted checks of the displayed version. It does not certify the proof, priority or peer review. The author line and institutional address were added for this repository. The mathematical text is unchanged.

**研究稿尚待人工完整核验。** 本报告汇总该版本的 AI 辅助核查。署名及单位为本次入库补入，数学正文未变。内部审查不构成正确性认证、首创证明或外部同行评议。

<a id="map-en"></a>

## Reading map

Under a Ricci lower bound, the paper compares two sharp rates for the area gap of incompressible surfaces. It also studies splitting at the limiting area and separates two notions of minimal surface entropy.

|Result|PDF page|Statement|Proof route|Check|
|---|---|---|---|---|
|A|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf#page=2)|[69–84](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L69-L84)|[132–525](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L132-L525)|Two rates for the area defect|
|B|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf#page=2)|[89–95](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L89-L95)|[526–630](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L526-L630)|Splitting and attainment|
|C|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf#page=2)|[103–117](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L103-L117)|[631–826](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L631-L826)|Gluing and entropy|

<a id="audit-en"></a>

## Proof checks

The comparison uses area divided by π times the absolute Euler characteristic. For a two-sided stable immersion the curvature assumptions along the image give a quartic gap in the parameter κ. To obtain the quadratic lower bound for incompressible maps one needs curvature control on a uniform normal interval. In particular the theorem with a fixed upper sectional bound cannot be read as a quadratic estimate from two lower bounds alone.

The fixed-manifold argument allows genus to diverge. The signed Jacobian on the normal translates is needed because focal points cannot be discarded in the integral identity. Varying the normal displacement on the nonfocal support tests the derivative pointwise. The final rigidity step uses the Jacobi equation and the Wronskian. A Ricci inequality by itself does not prescribe the sign of each normal sectional curvature.

For the entropy comparison distinguish ordinary counting from counting equidistributed classes. The upper bound two in [Lowe–Neves, Theorem 1.1](https://arxiv.org/pdf/2110.09451v3) applies to the latter. The product bound in [Marques–Neves, Theorem 1.2](https://doi.org/10.2140/gt.2026.30.2565) is used only in negative curvature. To test uniformity, keep the central surface fixed, increase the degree of the cover at fixed collar width, then increase the width. The final sharp ratio permits variation of the ambient manifold.

### Scope and checks still needed

The entropy supremum of four is proved under the embedded two-sided totally geodesic surface hypothesis. Check the signed variation, fourth moment and collar interpolation first. The exact constant-curvature infimum and the general rate without a sectional upper bound remain open here.

<a id="map-zh"></a>

## 核读表

在 Ricci 曲率下界下，研究不可压曲面面积间隙的两种锐阶、极限情形的分裂刚性，以及普通极小曲面熵与等分布极小曲面熵的分离。

|结论|PDF 页|命题行号|证明入口|核查重点|
|---|---|---|---|---|
|A|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf#page=2)|[69–84](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L69-L84)|[132–525](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L132-L525)|面积亏量的两种锐阶|
|B|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf#page=2)|[89–95](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L89-L95)|[526–630](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L526-L630)|分裂与取等|
|C|[2](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.pdf#page=2)|[103–117](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L103-L117)|[631–826](https://github.com/sxhhliu/K3-Topology-Results/blob/042ce8891dfe13c04e0d758fafafa226d93baebb/3.12/sharp-area-gaps.tex#L631-L826)|接端构造与熵|

<a id="audit-zh"></a>

## 论证与复核

以面积除以 π 与 Euler 数绝对值的乘积。沿双侧稳定浸入像的曲率条件给出四次间隙。不可压映射的二次下界用到统一法向区间上的曲率控制。仅有两条曲率下界时，不能直接套用固定截面曲率上界下的二次结论。

固定流形上的论证允许亏格趋向无穷。法向平移的积分恒等式须使用带符号 Jacobian，不能删去焦点。在无焦支集上改变法向位移速度，逐点检验面积导数，再用 Jacobi 方程和 Wronskian 完成刚性步骤。Ricci 下界不能单独决定每个法截面曲率的符号。

普通计数与等分布计数须分开。Lowe–Neves 定理 1.1 的上界二用于后者。Marques–Neves 定理 1.2 的乘积估计只在负曲率下使用。核对接端参数时固定中央曲面，先在固定领宽下增加覆盖次数，再增加领宽。最后的比值锐阶允许环境流形变化。

### 范围与待核项

熵上确界四的构造要求双曲参考度量含嵌入双侧全测地曲面。建议优先复核带符号变分、四阶矩与领端插值。本文仍未给出原双曲问题的精确下确界，未确定没有截面曲率上界时的一般最佳指数。

[Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 02](../../2.28/reviews/denominators-and-axes-review.md)
