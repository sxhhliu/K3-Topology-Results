# HOMFLY-PT homology and split concordance subgroups of mixed three-braids

**30 / 33 · K3 1.33 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-mixed-three-braids)** · [PDF](../mixed-three-braids.pdf) · [LaTeX](../mixed-three-braids.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 91–126](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L91-L126) · [Cancellation · 消去 · 619–725](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L619-L725) · [Alexander formula · Alexander 公式 · 1060–1137](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1060-L1137) · [Splitting · 分裂 · 1439–1459](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1439-L1459)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

For a two-parameter family of mixed three-braids, we compute reduced HOMFLY–PT homology in all three gradings and find free direct summands in smooth concordance at each positive four-ball genus.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L91-L123) | 2 | [473–529](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L473-L529) · [615–656](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L615-L656) · [730–757](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L730-L757) | Check the grading shifts and possible cancellations on each side of $u=v$. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L173-L184) | 3 | [1328–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1328-L1360) | Distinguish the four-ball genus from the concordance genus bounds. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L192-L203) | 3 | [1364–1405](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1364-L1405) | Preserve both prescribed sequences while choosing increasing indices. |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1439-L1448) | 19 | [1490–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1490-L1497) · [1681–1713](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1713) | Check that the jump coordinates have finite support and split the stated tail. |
| [7.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1450-L1469) | 19 | [1681–1730](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1730) | Track multiplicity weights and the cyclotomic term in the lower bound. |

### How the proof works

The homology calculation first limits possible extra terms by grading. The concordance argument then uses exclusive signature jumps to split a tail of each fixed row. The rows are treated separately. Only for $d=1,2$ is the entire row included in the splitting statement without a cutoff.

### Check and result

Acyclicity requires $Y_0=q^2X_0$, whereas the two reflection identities give $Y_0=q^{-2}X_0$. In a Laurent polynomial domain this forces both terms to vanish. No commutation of the differential with reflection is required. Separately, direct Burau multiplication checked the Alexander identity on the 576 pairs $1\le u,v\le24$.

<a id="test-en"></a>

### Additional check

**Source lines** [1484–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1484-L1497) · [1681–1715](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1715)

At fixed $d$, a shared upper-semicircle root would give $\cos(M\theta)=\cos(M'\theta)$ for distinct positive $M,M'$. Thus $(M-M')\theta$ or $(M+M')\theta$ lies in $2\pi\mathbb Z$, forcing a root of unity. The selected infinite-order roots are therefore exclusive. Each knot has only finitely many Alexander roots, so the signed half-jumps land in a direct sum. At each chosen simple root the squared sign is one, yielding the corresponding basis vector. Cyclotomic generators contribute zero. Existence of enough simple infinite-order roots and the homology calculation are distinct questions.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/reviews/mixed-three-braids-review.md#en) · 26 December 2026

At [474–523](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L474-L523) the reduced skein arrows have coarse degrees $(N,1)$ and $(-2N,0)$. The raw shifts $(0,1,0)$ and $(0,-2,2)$ give these degrees. The outgoing map enters with reversed shift in the bound, giving $a^2T^{-2}$, while the incoming map gives $aT^{-1/2}$. Injectivity is needed only on the shifted finite union for fixed $u,v$. At [649–695](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L649-L695) the optional upper summand has $i+j=2\bmod4$. The first $\mathfrak{sl}_1$ differential preserves this residue and $\Delta$, and the second would land below the available $j$-range. Since the survivor has $i+j=0$, the optional pair is acyclic. Reflection on each layer separately gives both $Y_0=q^2X_0$ and $Y_0=q^{-2}X_0$, forcing zero.

At [761–829](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L761-L829) the shift $(2Nr,-2r,2-2r)$ gives $\delta\ell=1$ and $\delta\Delta=2+2r(N-2)$. For $N=2$ and $d>0$ the only possible second-page pair has $i$-residues differing by two modulo four, incompatible with shift eight. The first map has rank $(4d-2)/2=2d-1$ by the separate determinant and quasi-alternating calculation. At [848–884](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L848-L884) Chandler–Gorsky require $N$ strictly greater than thickness, hence $N\ge3$ on two rows and $N\ge2$ on one. Their DGR time is $-\ell$.

At [1482–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1482-L1497) a shared root within a fixed row forces $(M\pm M')\theta\in2\pi\mathbb Z$ for one sign and thus finite order. At [1681–1725](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1681-L1725) a simple infinite-order root has half-jump $\pm1$, zero on every cyclotomic generator. Each knot has finitely many roots, so the retraction takes values in a direct sum and descends to the quotient. Counting both conjugates gives the factor two in the breadth bound. This argument neither separates different rows nor determines the triply graded character from the Alexander polynomial.

For the existence needed here, [1533–1585](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1533-L1585) gives alternating signs at consecutive grid points inside $|h_d|<1$, a set of positive length by $\tan(s/2)>2\sin\theta$. A multiple root also annihilates $(h'_d)^2+M^2(h_d^2-1)$, a nonzero trigonometric polynomial of degree at most $2(d+1)$. This deletes at most $4(d+1)$ interior cells. The excluded torsion angles form a finite set for fixed $d$. The linear supply thus survives on a tail. The no-cutoff arguments are separate at [1589–1677](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1589-L1677) for $d=1,2$.

**Sources**  [Rasmussen v2, Thm. 5.1, Props. 5.14, 7.6, pp. 31, 36, 47](https://arxiv.org/pdf/math/0607544v2#page=31) · [Chandler–Gorsky v2, Cors. 2.6, 2.8, Prop. 2.13, Lemma 2.16(b), Thm. 3.26, pp. 5–6, 16](https://arxiv.org/pdf/2209.13058v2#page=5) · [Gilmer–Livingston v3, Thms. 2.1, 2.4, p. 2](https://arxiv.org/pdf/1508.04394v3#page=2)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

计算混合三股辫族的有理约化 HOMFLY–PT 三分次同调。固定任一正四维球亏格，参数行的充分大尾段给出光滑协和群的自由直和因子。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L91-L123) | 2 | [473–529](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L473-L529) · [615–656](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L615-L656) · [730–757](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L730-L757) | 核对分次平移以及 $u=v$ 两侧可能的抵消。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L173-L184) | 3 | [1328–1360](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1328-L1360) | 区分四维球内亏格的等式与协和亏格的界。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L192-L203) | 3 | [1364–1405](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1364-L1405) | 选择严格递增的指标时同时满足两列预设条件。 |
| [7.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1439-L1448) | 19 | [1490–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1490-L1497) · [1681–1713](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1713) | 验证跳跃坐标有有限支撑，并在指定尾部给出分裂。 |
| [7.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1450-L1469) | 19 | [1681–1730](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1730) | 追踪下界中的重数权重及圆分项。 |

### 证明如何推进

同调计算先用分次限制可能多出的项。协和论证再用独占的签名跳跃分裂每个固定参数行的尾段。各行分别处理。仅对 $d=1,2$ 明确给出无需截去首段的整行结论。

### 复核过程与结果

无同调要求 $Y_0=q^2X_0$，两个反射恒等式给 $Y_0=q^{-2}X_0$。Laurent 多项式环是整环，故两项都为零，无需假设微分与反射交换。另对 $1\le u,v\le24$ 的 576 对参数直接相乘 Burau 矩阵，复得 Alexander 恒等式。

<a id="test-zh"></a>

### 补充核查

**源码行号** [1484–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1484-L1497) · [1681–1715](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1681-L1715)

固定 $d$，若两个结共享上半圆根，则对不同正整数 $M,M'$ 有 $\cos(M\theta)=\cos(M'\theta)$。于是 $(M-M')\theta$ 或 $(M+M')\theta$ 落在 $2\pi\mathbb Z$，该根必为单位根。所选无限阶根因而各自独有。每个结的 Alexander 根有限，故带符号半跳跃落在直和中。所选单根处符号的平方为一，给出标准基向量。圆分生成元贡献零。足够多的无限阶单根是否存在及同调计算仍须各自检验。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/reviews/mixed-three-braids-review.md#zh) · 2026 年 12 月 26 日

[474–523](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L474-L523) 约化 skein 映射的粗分次为 $(N,1)$ 与 $(-2N,0)$，由原始位移 $(0,1,0)$ 和 $(0,-2,2)$ 得到。出射在上界中反向平移，故贡献 $a^2T^{-2}$，入射贡献 $aT^{-1/2}$。只需对固定 $u,v$ 的平移后有限并集证明投影单射。[649–695](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L649-L695) 可选高行项满足 $i+j=2\bmod4$，第一支 $\mathfrak{sl}_1$ 微分保持该剩余类与 $\Delta$，第二支会落在允许的 $j$ 范围以下。存活元满足 $i+j=0$，故可选两层无同调。逐层反射同时迫出 $Y_0=q^2X_0$ 与 $Y_0=q^{-2}X_0$，于是两层均为零。

[761–829](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L761-L829) 位移 $(2Nr,-2r,2-2r)$ 给出 $\delta\ell=1$ 与 $\delta\Delta=2+2r(N-2)$。当 $N=2,d>0$ 时，第二页唯一候选的 $i$ 模四相差二，与平移八不相容。独立的行列式及拟交错性计算给出第一支秩 $(4d-2)/2=2d-1$。[848–884](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L848-L884) Chandler–Gorsky 要求 $N$ 严格大于厚度，故双行取 $N\ge3$，单行取 $N\ge2$。其 DGR 时间为 $-\ell$。

[1482–1497](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1482-L1497) 固定同一行时，共根会使某一符号下 $(M\pm M')\theta\in2\pi\mathbb Z$，故为有限阶根。[1681–1725](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1681-L1725) 无限阶单根的半跳跃为 $\pm1$，在每个分圆生成元上为零。每个结只有有限多个根，故收缩映射落在直和且可下降到商群。共轭根同时计入给出幅度界中的因子二。该论证只在固定行内分离，也不能从 Alexander 多项式确定三重分次。

所需单根的存在性见 [1533–1585](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1533-L1585)。$\tan(s/2)>2\sin\theta$ 保证 $|h_d|<1$ 的集合有正长度，内部相邻格点函数值异号。重根还须使 $(h'_d)^2+M^2(h_d^2-1)$ 为零。该非零三角多项式次数至多 $2(d+1)$，至多删去 $4(d+1)$ 个内部格子。固定 $d$ 后还只需删有限个单位根角，余下单根数仍线性增长。$d=1,2$ 无阈值的结论另用 [1589–1677](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.33/mixed-three-braids.tex#L1589-L1677)。

**原文定位**  [Rasmussen v2, Thm. 5.1, Props. 5.14, 7.6, pp. 31, 36, 47](https://arxiv.org/pdf/math/0607544v2#page=31) · [Chandler–Gorsky v2, Cors. 2.6, 2.8, Prop. 2.13, Lemma 2.16(b), Thm. 3.26, pp. 5–6, 16](https://arxiv.org/pdf/2209.13058v2#page=5) · [Gilmer–Livingston v3, Thms. 2.1, 2.4, p. 2](https://arxiv.org/pdf/1508.04394v3#page=2)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1742) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.33/mixed-three-braids.tex#L1755)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 24 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 24 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>8dd9014f0f49c1de2855d5edb3067a40c970d94930c860394d32d728d565297e</code> |
| TeX | <code>a100f476db11e62be4b6cb34e12bf76be1993e6c08ccf31f4610cf7a5863f72b</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 29](../../4.35/reviews/relative-alexander-modules-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 31](../../2.9/reviews/quasipositive-relations-review.md)
