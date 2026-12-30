# Sharp linear dimensions of Seifert and geometric three-manifold groups

**06 / 33 · K3 3.37 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-sharp-linear-dimensions)** · [PDF](../sharp-linear-dimensions.pdf) · [LaTeX](../sharp-linear-dimensions.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 108–120](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L108-L120) · [Central detection · 中心检测 · 309–408](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L309-L408) · [Real type · 实型 · 704–752](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L704-L752) · [Dimension gap · 维数空档 · 1123–1301](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1123-L1301)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

The optimal uniform dimensions of faithful representations of compact Seifert and closed geometric three-manifold groups are ten over the reals and seven over the complex numbers. The real maximum occurs precisely for fibrations over $S^2(2,3,7)$, with a gap down to eight.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L108-L120) | 1 | [1123–1300](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1123-L1300) | Close the gap below ten, including nonorientable bases and the remaining geometries. |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L129-L148) | 2 | [856–984](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L856-L984) · [986–1010](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L986-L1010) · [1066–1121](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1066-L1121) | Match lower and upper bounds by residue class of $r$. The complex assertions cover fewer cases. |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L163-L194) | 2 | [753–846](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L753-L846) · [1431–1504](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1431-L1504) | Separate the detection threshold from the faithful dimension, then track the added fibre root. |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L309-L321) | 4 | [323–401](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L323-L401) | Account for both outer layers and the cost of conjugate nonreal eigenvalues. |

### How the proof works

Detection of the central fibre and faithfulness are separate steps. A nontrivial Jordan block survives restriction to the kernel of the square of its nilpotent part. The two outer layers agree. This explains the cost of two copies of the outer module and one middle module. Faithfulness needs a further kernel calculation.

### Check and result

In the real four-dimensional middle case with fibre acting by minus the identity, positivity requires $0<4-2l-s_Z$. The integer $l$ is positive and $s_Z$ is even, forcing $l=1$ and $s_Z=0$. The centralizer bound leaves four distinct eigenvalues. The complex candidate is quaternionic. Rescaling its antilinear intertwiner multiplies the square by a positive real number, so the square cannot become the identity.

<a id="test-en"></a>

### Additional check

**Source lines** [432–445](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L432-L445) · [1145–1174](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1145-L1174)

On a hyperbolic base $S^2(2,q,r)$ with $r\ge q\ge4$, odd-order lifts allow either power sign. At even orders coprimality forces the required sign. Changing the first lift last fixes the product without altering its square. At $j=q,r$, tripling the angle preserves the $j$th powers but separates the spectra since $3\not\equiv\pm1\pmod{2j}$, even for $j=4$. This leaves complex $h^1=4-2=2$. Realifying only the middle plane gives $2+4+2=8$. Projective faithfulness on the outer layer confines the kernel to the fibre, which the detector must separate. This tests one branch of the upper bound.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/reviews/sharp-linear-dimensions-review.md#en) · 26 December 2026

At [309–408](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L309-L408) pairing against the full endomorphism space prescribes $eI_U$. Projective faithfulness restricts the kernel to the fibre, whose nonzero powers the corner detects. At [704–846](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L704-L846) the forced four-dimensional type is quaternionic. The surviving small detectors have finite diagonal image, hence virtually unipotent image, impossible for a faithful representation of a group surjecting onto the hyperbolic triangle group. Adding the two-dimensional lift gives real dimension ten and complex dimension seven. The residues of $42d-21a-14b-6c$ are $a,b,c$ modulo $2,3,7$ respectively, allowing the root extension.

At [856–919](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L856-L919) for odd $r\ge9$ take $Y'=(-1)^{b+1}Y$, $X'=(-1)^{b+c+d+1}X$, $Z'=(-1)^c(XY)^{-1}$. Their product in the order $X'Y'Z'$ is $(-1)^dI$ with prescribed cone powers. The pairs stay distinct at nine. Overlaps $4,2,0$ leave $8-4-2=2$ cohomology dimensions. The other cases [937–1183](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L937-L1183) use a twisted symmetric power for even $r$, the adjoint construction for $p\ge3$, and compatible signs at two cones for $p=2,q\ge4$. Together with the remaining geometries these give at most eight. Guo proves the uniform upper bound and states sharpness as a conjecture on p. 2. The lower bound and exclusion of nine need separate arguments.

**Sources**  [Guo v1, Thms. 1–2, Cor. 3, pp. 1–2, Lemmas 5–6, Prop. 7](https://arxiv.org/pdf/2612.33821v1) · [Scott, Lemma 3.2, Thms. 4.15, 5.3](https://bpb-us-w2.wpmucdn.com/sites.uwm.edu/dist/0/158/files/2017/04/Scott.The-Geometries-of-3-Manifolds.1983-1jyfss5.pdf)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

紧 Seifert 三维流形群及闭几何三维流形群的最优统一实维数为十，复维数为七。实维数十恰对应底轨形为 $S^2(2,3,7)$ 的 Seifert 纤维化，其他情形至多为八。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [A](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L108-L120) | 1 | [1123–1300](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1123-L1300) | 核对十维以下的空档，覆盖不可定向底及其余几何情形。 |
| [B](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L129-L148) | 2 | [856–984](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L856-L984) · [986–1010](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L986-L1010) · [1066–1121](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1066-L1121) | 按 $r$ 的同余类配对上下界，注意复数情形只列部分等式。 |
| [C](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L163-L194) | 2 | [753–846](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L753-L846) · [1431–1504](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1431-L1504) | 区分检测阈值和忠实维数，再追踪添加纤维根后的核。 |
| [2.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L309-L321) | 4 | [323–401](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L323-L401) | 计入两个外层及非实特征值成对出现的维数代价。 |

### 证明如何推进

检测中心纤维无穷阶和忠实性分两步证明。在幂零部分的平方核上，非平凡 Jordan 块仍留下两层。两外层同构，故维数预算为外层维数的两倍再加中层维数。忠实性还要检查共同核。

### 复核过程与结果

实四维中层且纤维作用为负恒等时，正上同调要求 $0<4-2l-s_Z$。由 $l$ 为正整数、$s_Z$ 为偶数，只能取 $l=1,s_Z=0$。中心化子估计再迫使四个特征值互异。复候选模具有四元数结构，反线性交织算子平方为负标量，乘非零复常数也不能使平方变为恒等。

<a id="test-zh"></a>

### 补充核查

**源码行号** [432–445](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L432-L445) · [1145–1174](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1145-L1174)

对双曲底 $S^2(2,q,r)$，设 $r\ge q\ge4$。奇阶提升可选幂的符号，偶阶的所需符号由互素性确定。最后改变二阶提升的符号可满足乘积关系且不改变平方。取 $j=q,r$，由于 $3\not\equiv\pm1\pmod{2j}$，三倍角与原角的谱不交而 $j$ 次幂相同，$j=4$ 也成立。仅二阶点贡献修正，故复 $h^1=4-2=2$。只把中层复平面实化，实维数为 $2+4+2=8$。外层射影忠实把核限制在纤维内，还须借助检测构造排除纤维核。这里核对的是上界的一个分支。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/reviews/sharp-linear-dimensions-review.md#zh) · 2026 年 12 月 26 日

[309–408](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L309-L408) 对全体模自同态配对指定杯积类 $eI_U$。射影忠实块把核压到纤维，右上角检测纤维的每个非零幂。[704–846](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L704-L846) 被迫出现的四维型为四元数型。其余小检测器的对角像有限，故像虚幂零，无法忠实表示满射到双曲三角群的群。添二维提升得实十维、复七维。$42d-21a-14b-6c$ 模 $2,3,7$ 分别同余于 $a,b,c$，可作取根延拓。

[856–919](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L856-L919) 奇数 $r\ge9$ 时取 $Y'=(-1)^{b+1}Y$、$X'=(-1)^{b+c+d+1}X$、$Z'=(-1)^c(XY)^{-1}$。按 $X'Y'Z'$ 次序乘积为 $(-1)^dI$，三处幂都符合要求。九阶时两对谱仍互异。重数内积 $4,2,0$ 留下 $8-4-2=2$ 维上同调。[937–1183](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/3.37/sharp-linear-dimensions.tex#L937-L1183) 偶阶用扭转对称幂，$p\ge3$ 用伴随构造，$p=2,q\ge4$ 用两锥相容符号。连同其余几何，均至多八维。Guo 第 2 页将实十维上界的锐性列为猜想，极值下界与排除九维都需另外证明。

**原文定位**  [Guo v1, Thms. 1–2, Cor. 3, pp. 1–2, Lemmas 5–6, Prop. 7](https://arxiv.org/pdf/2612.33821v1) · [Scott, Lemma 3.2, Thms. 4.15, 5.3](https://bpb-us-w2.wpmucdn.com/sites.uwm.edu/dist/0/158/files/2017/04/Scott.The-Geometries-of-3-Manifolds.1983-1jyfss5.pdf)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1506) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.37/sharp-linear-dimensions.tex#L1512)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 18 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 18 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>3c7008530e94e282264b38e8d34d032a9cf6b1607069dc2f51e5981cf0634b63</code> |
| TeX | <code>64b4d930216b1719d4df64e0df2550ad759ce27cfeff7be05b392cf828802971</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 05](../../3.12/reviews/uniform-area-gap-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 07](../../2.28/reviews/simultaneous-realization-review.md)
