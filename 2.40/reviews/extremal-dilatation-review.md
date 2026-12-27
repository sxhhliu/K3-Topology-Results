# Extremal dilatation and nonattainment on surfaces of infinite type

**09 / 30 · K3 2.40 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#paper-09)** · [PDF](../extremal-dilatation.pdf) · [LaTeX](../extremal-dilatation.tex) · [HexagonMath · 2612.04739v1](https://hexagonmath.org/2612.04739v1) · [中文审查](#zh) · [English review](#en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Quantifiers · 量词 · 69–104](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L69-L104) · [Ladders · 梯子 · 508–571](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L508-L571) · [Periods · 周期 · 905–927](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L905-L927) · [Powers · 幂 · 975–1018](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L975-L1018)

<a id="en"></a>

## English review

The checks below apply to the signed GitHub copy. They include a separate AI reading of the proof. No contradiction was found in the steps checked. Human verification is pending. There is no full Lean proof.

### Claim under review

On an infinite-type surface a component means a finite Teichmüller distance class. Fix an admissible mapping class $\varphi$ and put $L=\inf_X\log K_X(\varphi)$ on that component. Minimizing over maps at a fixed $X$ and minimizing over $X$ are different operations. Under the convention of K3 2.40 even a positive unattained infimum is called parabolic. This matters for the pinching question.

<a id="map-en"></a>

### Theorems and proof locations

The number opens the statement. Each page is its first page in the PDF. The other links point to steps to inspect.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L94-L104) | 2 | [194–256](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L194-L256) · [353–359](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L353-L359) · [466–487](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L466-L487) | Keep one representative for all iterates. Check the separate endpoint at zero. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L119-L132) | 2 | [510–571](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L510-L571) · [573–603](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L573-L603) | Use positive parts for components. Distinguish different maps at one point from different minimizing points. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L139-L154) | 3 | [794–852](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L794-L852) · [854–902](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L854-L902) · [904–973](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L904-L973) · [977–1018](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L977-L1018) | Separate the all-component lower bound from the strict inequality on the periodic component. |
| [1.4](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L167-L173) | 3 | [650–659](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L650-L659) · [681–734](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L681-L734) | Check finite first-intersection time, unbounded times and disjoint finite orbits separately. |
| [2.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L274-L288) | 6 | [296–351](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L296-L351) · [462–465](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L462-L465) | Locate the common map and the endpoint cost in the barycenter argument. |

### How the proof works

At threshold $a$ the cost is $\inf_{f\in\varphi}\sup_{n\ge0}(\log K_X(f^n)-na)$. The powers must come from the same map. For a chain of length $N$ one can change the marking between steps. The two barycenters formed by omitting opposite endpoints share $N-1$ entries. Matching these first leaves at most $d(B_0,B_N)/N\le2R/N$ when all marking costs are at most $R$. The single resulting marking therefore works at threshold $a+2R/N$. Bounded cost permits passage to a limit. Optimizing the representative independently at each iterate would lose the chain.

### Check and result

**Two ladders and a negative-height test.** [119–132](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L119-L132) · [510–571](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L510-L571)

For $a>0$ use $u_i=a|i|$ and $v_i=a|i|+\sqrt{|i|}$. The triangle inequality and $\lvert\sqrt{x}-\sqrt y\rvert\le\sqrt{|x-y|}$ give $A_n(u)=an$ and $A_n(v)=an+\sqrt n$, with equality at $i=0$. The limit after division by $n$ is the same. The respective excesses are zero and unbounded, so only the first attains the infimum. The sequences define different components. In contrast $u_i=-i^2$ has positive part identically zero. Using the raw increments would incorrectly rule out the shift.

<a id="test-en"></a>

### Additional check

**Where nonattainment enters.** [905–927](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L905-L927) · [939–973](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L939-L973) · [987–1018](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L987-L1018)

Write $w=2+\sqrt5$ and $\lambda=w^2=9+4\sqrt5$. The bulk matrix with rows $(17,4),(4,1)$ has determinant one and trace 18. For $c_N=a[N]-w b[N]$, expanding the inverse twists gives the boundary error

$\displaystyle e_N=2w(a_{N+1}-a_1)+(2+4w)(b_N-b_0)-4w(b_{N+1}-b_1).$

This identity was checked over $\mathbb Q(\sqrt5)$ for $1\le N\le100$, including coincident end indices. For each $1\le j<N$ the two tests give the period matrix $4I_2$. The diagonal entries were checked on 4,950 index pairs. Disjoint row supports give the two zeros. For the principal truncation to $|i|\le j$ the constant vector of pairs $(w,1)$ gives Rayleigh quotient

$\displaystyle \lambda-\frac{8w^2+4w}{(2j+1)(w^2+1)}.$

The boundary correction was checked for $0\le j\le30$. For a fixed power $r$ the intersection estimate first takes growth in the iterate, then lets $j$ grow. This yields $K_Y(\varphi^r)\ge\lambda^{2r}$ wherever that power is admissible.

Strictness needs more. In the periodic component the dual error has bounded norm for fixed $r$. A deficit of order $\sqrt N$ bounds each small-direction norm by $O(N^{1/4})$. The integrated absolute wedge is then $O(N^{3/4})$. One connected translate must carry both periods with bounded energy and vanishing wedge in the limit. The limiting forms would be real proportional, contradicting the determinant 16. Separate translates could not give this contradiction.

### What to verify next

Check the lift, projection and survival of periods on the common disc at [939–971](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L939-L971). For 1.4 let $m$ be the supremum of first positive intersection times. When $m$ is finite the least intersection at time $m$ among curves first meeting then is $p_{\ast}$. After multiplication by $D^{m/2}$ the lower estimate for an earlier meeting diverges, while the extremal time gives the limit $\pi p_{\ast}$. For the two rows, $m=1$ and $p_{\ast}=6$. If $m=\infty$, the decay faster than any fixed power does not itself imply vanishing at a fixed $D$. See [729–734](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L729-L734) · [794–852](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L794-L852).

The positive infimum example leaves open the existence of some pinching minimizing sequence when $L=0$ is unattained. In the separate annulus argument [1066–1068](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L1066-L1068), [Matsuzaki, Theorem 4.1](https://matsuzak.w.waseda.jp/Preprint/annulusQC.pdf#page=5) applied to the second iterate with turn at least $4\pi$ and $\log R=2\pi M$ yields $K^2\ge1+1/M^2$. The sharper first-order coefficient needs the additional iteration estimate in the paper. [Journal DOI record](https://api.crossref.org/works/10.1080/17476933.2011.603417).

<a id="zh"></a>

## 中文审查

本报告核对 GitHub 署名版，包含另一路 AI 独立读稿。所查步骤中尚未发现矛盾。全文仍待人工理解和核验，尚无完整 Lean 证明。

### 所核命题

无限型曲面上，分支指 Teichmüller 距离有限的等价类。固定在该分支容许拟共形代表的映射类 $\varphi$，令 $L=\inf_X\log K_X(\varphi)$。固定曲面选极小代表与改变曲面寻找极小点是两层优化。按 K3 2.40 的约定，下确界为正但取不到也称为抛物型。讨论是否出现夹短时，这一区别直接影响结论。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号查看陈述。页码为陈述在 PDF 中的起始页，行号链接到需要核读的论证。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L94-L104) | 2 | [194–256](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L194-L256) · [353–359](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L353-L359) · [466–487](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L466-L487) | 所有迭代共用一个代表。另查零阈值的端点。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L119-L132) | 2 | [510–571](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L510-L571) · [573–603](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L573-L603) | 分支用正部判定。区分同一点的不同代表与不同极小点。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L139-L154) | 3 | [794–852](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L794-L852) · [854–902](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L854-L902) · [904–973](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L904-L973) · [977–1018](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L977-L1018) | 区分所有分支的下界与周期分支上的严格不等式。 |
| [1.4](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L167-L173) | 3 | [650–659](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L650-L659) · [681–734](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L681-L734) | 分查有限首次相交时间、时间无界及有限不交轨道。 |
| [2.3](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L274-L288) | 6 | [296–351](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L296-L351) · [462–465](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L462-L465) | 找出重心论证中的共同映射和首尾成本。 |

### 证明如何推进

阈值 $a$ 下的代价为 $\inf_{f\in\varphi}\sup_{n\ge0}(\log K_X(f^n)-na)$。所有幂必须来自同一个映射。长 $N$ 的有限链允许每步更换标记。分别删去首项和末项所得的两个重心有 $N-1$ 项相同。若每个标记代价至多为 $R$，配掉公共项后只剩 $d(B_0,B_N)/N\le2R/N$。所得单一标记就能达到阈值 $a+2R/N$。代价有界时再取极限。若每次迭代各自挑选最优代表，这条链就失去了依据。

### 复核过程与结果

**比较两条梯子，再试负高度。** [119–132](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L119-L132) · [510–571](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L510-L571)

令 $a>0$，取 $u_i=a|i|$ 与 $v_i=a|i|+\sqrt{|i|}$。三角不等式和 $\lvert\sqrt{x}-\sqrt y\rvert\le\sqrt{|x-y|}$ 给出 $A_n(u)=an$ 与 $A_n(v)=an+\sqrt n$，在 $i=0$ 取等号。除以 $n$ 后极限相同，但超出线性主项的部分一个为零，一个无界，故只有前者取到下确界。这两列属于不同分支。再取 $u_i=-i^2$，其正部恒为零。若直接看原列的增量，会错误排除平移的拟共形实现。

<a id="test-zh"></a>

### 补充核查

**不取到究竟在哪一步出现。** [905–927](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L905-L927) · [939–973](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L939-L973) · [987–1018](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L987-L1018)

记 $w=2+\sqrt5$、$\lambda=w^2=9+4\sqrt5$。内部矩阵两行为 $(17,4),(4,1)$，行列式为一，迹为 18。令 $c_N=a[N]-w b[N]$，展开逆扭转得边界误差

$\displaystyle e_N=2w(a_{N+1}-a_1)+(2+4w)(b_N-b_0)-4w(b_{N+1}-b_1).$

在 $\mathbb Q(\sqrt5)$ 中复算了 $1\le N\le100$，包括端点下标重合的情形。每个 $1\le j<N$ 上两排测试给出周期矩阵 $4I_2$，对角项共核对 4,950 组下标，非对角项为零来自两排的支撑不交。在 $|i|\le j$ 上取主截断，各格取向量 $(w,1)$，Rayleigh 商为

$\displaystyle \lambda-\frac{8w^2+4w}{(2j+1)(w^2+1)}.$

已复算 $0\le j\le30$ 的边界修正。固定幂次 $r$ 后，交数估计先让迭代次数趋于无穷，再令 $j$ 增大。凡容许该幂的结构都得到 $K_Y(\varphi^r)\ge\lambda^{2r}$。

严格性还需要额外条件。周期分支上固定 $r$ 后，对偶误差的范数有界。能量亏损为 $O(\sqrt N)$，迫使每个小奇异方向的范数为 $O(N^{1/4})$，故楔积绝对值的积分为 $O(N^{3/4})$。必须用同一个连通区域的平移，同时保留两组周期、控制能量并使楔积在极限中消失。此时两极限形式应实比例，和周期矩阵的行列式 16 矛盾。若两排各取一个区域，便得不到这个矛盾。

### 请优先复查

请复查 [939–971](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L939-L971) 的提升、投影与两组周期在同一圆盘上的保留。定理 1.4 中，$m$ 是几何交数首次大于零的时间的上确界。若 $m$ 有限，在首次相交时间为 $m$ 的曲线中取最小交数 $p_{\ast}$。乘以 $D^{m/2}$ 后，更早相交的下界趋于无穷，而最晚相交给出极限 $\pi p_{\ast}$。两排穿孔的例子满足 $m=1$、$p_{\ast}=6$。若 $m=\infty$，快于任意固定幂的衰减本身不能推出在固定 $D$ 时下确界已为零。见 [729–734](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L729-L734) · [794–852](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L794-L852)。

正下确界的例子仍留下一个问题，若 $L=0$ 且取不到，是否总有某列极小化序列发生夹短？另在 [1066–1068](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L1066-L1068) 的环带论证中，对第二次迭代使用 [Matsuzaki 定理 4.1](https://matsuzak.w.waseda.jp/Preprint/annulusQC.pdf#page=5)，代入转角至少 $4\pi$ 和 $\log R=2\pi M$，得到 $K^2\ge1+1/M^2$。更精细的首项系数还需原稿的迭代估计。另见[期刊 DOI 登记](https://api.crossref.org/works/10.1080/17476933.2011.603417)。

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/22c26b59e80a523c1d779a54f11fe19fc164c2e0) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L1107-L1111) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.tex#L1113)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and 64 dpi grayscale rendering of all 29 pages. The checks above concern specific arguments. Peer review and a comprehensive priority search are outside their scope.

禁用外部命令后，使用 pdfLaTeX 编译三遍。全部 29 页的提取文本和 64 dpi 灰度渲染均与仓库 PDF 一致。以上证明审查只覆盖列明的推理，不构成同行评审或全面查新。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>e8490d01173fb347e2f14935b2da3e8b0b0fcf2d518df5a89aa4168824e4d795</code> |
| TeX | <code>70b6add6b6c8d63544e9c7ce218c90445343f36154ce3bacd11deb67696b22a9</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 08](../../1.89/reviews/long-links-review.md) · [Next · 下一篇 · 10](../../1.18/reviews/meridional-subgroups-review.md)
