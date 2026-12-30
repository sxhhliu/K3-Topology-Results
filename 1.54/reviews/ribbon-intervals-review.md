# Intervals in the ribbon concordance order

**18 / 33 · K3 1.54 · Proof review / 证明审查**<br>
Manuscript author · 论文作者 **Wenbiao Liu**<br>
**[All papers · 总览](../../README.md#manuscript-ribbon-intervals)** · [PDF](../ribbon-intervals.pdf) · [LaTeX](../ribbon-intervals.tex) · [中文审查](#zh) · [English review](#en) · [待核项复审](#audit-zh) · [Follow-up](#audit-en)

> **Please do not cite this draft or review. 请暂勿引用本稿及审查报告。**

[Statement · 命题 · 53–95](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L53-L95) · [Twist labels · 扭转标签 · 162–206](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L162-L206) · [Maximal rank · 最大秩 · 250–275](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L250-L275) · [Whole interval · 完整区间 · 391–492](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L391-L492)

<a id="en"></a>

## English review

**Status.** The project maintainer reports three rounds of checking with ChatGPT 6.3. No human has yet worked through and understood the entire proof. There is no Lean formalization. These AI-assisted notes cover selected arguments. No contradiction was found in the checks below. The complete proof still needs human review.

### Claim under review

The unreduced suspension of any finite simplicial complex with at least one vertex occurs up to homotopy as the order complex of an open ribbon concordance interval. All knots in the corresponding closed interval can be prime fibered ribbon knots.

<a id="map-en"></a>

### Theorems and proof locations

Open the theorem number for the statement and the line ranges for key arguments. Pages refer to the PDF. These are reading checkpoints. The calculations below describe the checks actually performed.

| Theorem | PDF page | Argument in TeX | What to check |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L53-L59) | 1 | [470–484](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L470-L484) · [515–521](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L515-L521) | Check that whole chains lift and that the two contractible pieces have the claimed intersection. |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L65-L71) | 1 | [342–368](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L342-L368) | Recover the face order from the common predecessors, retaining the empty face as specified. |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L87-L94) | 2 | [285–311](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L285-L311) | Check necessity and the reverse construction separately for graph knots. |

### How the proof works

The realization needs control of every intermediate knot. Constructing a copy of a face poset would only give a subposet. The predecessor theorem constrains the graph knots that can occur. Twist labels and a maximal-rank argument then enforce the cabling matchings used to classify the open interval.

### Check and result

If a matching label lies inside another companion copy, its complementary bivector has rank zero by additivity and maximality. The remaining coefficient is either $-1/q$ or $-1/q+1/(pab)$. Cancellation within the second expression would force $p$ to divide $q$. Copies under the same root have identical nonzero contributions, so balance requires another root. Mutual divisibility then identifies the periods.

<a id="test-en"></a>

### Additional check

**Source lines** [199–206](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L199-L206) · [470–484](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L470-L484)

An annulus induces opposite boundary orientations, so the two twist exponents cancel at the same unoriented label. In the interval argument, checking only vertices would leave a gap. Adjoin the endpoints to a chain and follow a bijective matching at each step down from $(A,B)$. The bottom order is either $(x,b)$ or $(b,x)$, so one ordering works for the entire chain. Common vertices with the same ordering would give the deleted top. Opposite orderings leave $x$ and an element of the common lower interval other than $b$. The common chains therefore give the subdivision used in the suspension argument, conditional on the predecessor classification.

### Check against the original source

[McCullough, Theorem 2](https://arxiv.org/pdf/math/0604358#page=2) gives a boundary isotopy to a product of twists on disks and annuli with boundary circles in the indicated classes. Combining parallel curves and deleting inessential curves first matters. The argument only needs the boundary isotopy, followed by the label calculation.

<a id="audit-en"></a>

### Follow-up on the proof and sources

[**Earlier checklist**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/reviews/ribbon-intervals-review.md#en) · 26 December 2026

**Source limit.** Miyazaki (1994) is documented through later work. Wider overlap remains open.

At [126–179](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L126-L179) Agol–Ren's relative compression fixes the vertical annulus. The lower page has reversed orientation and unchanged meridian time. The regular orbit evaluates to $wpq$ on both boundary tori. Longitudinal velocities $1/(wpq)$ and $1/(wq)$ contribute with opposite collar signs. The replacement $q\mapsto-q$ accounts for the reverse mirror once. At [192–206](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L192-L206) combine parallel twists and discard inessential curves before applying McCullough. In annulus coordinates $(\theta,r,t)$ a twist adds $t$ to $\theta$. The faces $r=0,1$ have opposite boundary orientations. Their exponents cancel at the same unoriented label because the core loops are freely homotopic up to inversion. Replacing $Z$ by $-Z$ introduces no further sign.

At [216–275](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L216-L275) squaring the projection operators excludes equal nonzero bivectors on disjoint copies. Maximal rank and the quotient splitting force the complementary bivector in a matching copy to vanish. The local contribution $-1/q$ or $-1/q+1/(pab)$ is nonzero since $p\nmid q$. Equal contributions under a single root cannot cancel. The two return actions force both divisibilities of the windings, hence equal windings and opposite $q$. At [285–311](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L285-L311) injectivity on the sum of marked spaces excludes a wholly marked part. Removing matched exits and scaling by $p$ restores the induction data. Freezing cross-deletions permits separate reductions to $D,-D$. At [114](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L114) Miyazaki provides historical context. Hom–Park confirm the iterated torus knot case and cite Theorem 5.5 for minimal summands. Agol–Ren, p. 4, explicitly relate Theorem 1.13 to parts of Miyazaki 5.3 and 5.5. Their criterion groups prime fibre summands under homotopy ribbon concordance and allows additional reversed mirror pairs. The recursive winding test and the two possible matchings in this manuscript need separate justification. The 1994 full text remained unavailable, so broader overlap is unresolved.

At [342–365](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L342-L365) only label zero survives on both sides and its index set lies in a facet, giving the face poset including the empty face. At [397–459](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L397-L459) private windings force both full branches on any reduction to $x$. To retain $b$ the marked $V$ must survive. A common marked $V$ has only one nonempty $W$, forcing $v$ trivial in the second description and then $u$ trivial in the first. The remaining coordinate lies in $H$. At [463–484](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L463-L484) both $U$ factors survive because no summand can split. Following successive bijections from $(A,B)$ lifts the entire chain to one of two products. Equal orderings meet only at the deleted top. Opposite orderings leave $H$ with its minimum removed. Truncating a private coordinate by $\min(j,1)$ contracts the attaching complex. The union of the two contractible pieces thus realizes the suspension.

**Sources**  [Agol–Ren, Thms. 1.4, 1.7 and 1.13, pp. 1–5](https://arxiv.org/pdf/2603.10884v1#page=2) · [McCullough, Thm. 2, p. 1332 and Lemma 1.2, pp. 1333–1334](https://arxiv.org/pdf/math/0604358v2#page=2) · [Hom–Park, introduction and use of Miyazaki Thm. 5.5, pp. 1, 7](https://arxiv.org/pdf/2507.20455v1#page=7) · [Miyazaki, 1994, pp. 1–44, bibliographic record only](https://doi.org/10.1090/S0002-9947-1994-1176509-4)

<a id="zh"></a>

## 中文审查

**核查状态**　项目负责人说明，ChatGPT 6.3 已核查本稿三遍。目前尚无人完整读懂并复核全部证明，也没有 Lean 形式化验证。下列 AI 辅助核查尚未发现所查步骤中的矛盾。全文仍待人工审读，不能据此保证无误。

### 所核命题

任意至少有一个顶点的有限单纯复形，其非约化悬挂都能作为带状协和偏序中某个开区间的序复形的同伦型。相应闭区间中的所有结均可取为素纤维带状结。

<a id="map-zh"></a>

### 定理与证明定位表

点击定理编号可读陈述，点击行号可读关键论证。页码以 PDF 为准。表中列出核读要点，实际复算的范围见下文。

| 定理 | PDF 页码 | 论证所在行 | 核读要点 |
|---|---:|---|---|
| [1.1](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L53-L59) | 1 | [470–484](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L470-L484) · [515–521](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L515-L521) | 验证整条链能提升，并核准两个可缩子复形的交。 |
| [1.2](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L65-L71) | 1 | [342–368](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L342-L368) | 由共同前驱还原面偏序，按文中约定处理空面。 |
| [1.3](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L87-L94) | 2 | [285–311](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L285-L311) | 对图结分别核对必要性与逆向构造。 |

### 证明如何推进

实现定理要控制全部中间结。仅嵌入面偏序只能得到子偏序。前驱定理先限制可出现的图结，再由扭转标签和最大秩论证强迫卫星构造中的配对，从而分类整个开区间。

### 复核过程与结果

若匹配标签落在另一伴结副本内部，秩可加性与最大性迫使补项双向量秩为零。剩余系数为 $-1/q$ 或 $-1/q+1/(pab)$。后者若为零则 $p$ 整除 $q$。同根副本贡献相同且非零，平衡必须来自另一根。再由周期互相整除得到相等。

<a id="test-zh"></a>

### 补充核查

**源码行号** [199–206](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L199-L206) · [470–484](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L470-L484)

环带两端的诱导边界定向相反，所以同一无向标号下的扭转指数抵消。区间部分若只核对顶点会遗漏单形。给任一链补入端点，从 $(A,B)$ 向下逐步沿双射匹配，底端只能是 $(x,b)$ 或 $(b,x)$，因而整条链可按同一种排序提升。共同顶点若同序，只能给出已删除的顶端。反序时剩下 $x$ 和公共下区间中异于 $b$ 的元素。以前驱分类为前提，这才得到悬挂论证中所用的细分。

### 对照文献原文

[McCullough 定理 2](https://arxiv.org/pdf/math/0604358#page=2)给出的边界同痕将边界作用化为盘和环带上的扭转之积，其边界圈属于指定同痕类。须先合并平行曲线并去除非本质曲线。此处只需边界同痕，再接上标号计算。

<a id="audit-zh"></a>

### 待核项复审与原文对照

[**原待核清单**](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/reviews/ribbon-intervals-review.md#zh) · 2026 年 12 月 26 日

**原文缺口**　Miyazaki（1994）仅追到后文所引范围，完整覆盖关系待核。

[126–179](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L126-L179) Agol–Ren 的相对压缩固定竖直环带。下端页面反向，子午线时间不变。正则轨道在两个边界环面上的取值均为 $wpq$。经向速度 $1/(wpq)$ 与 $1/(wq)$ 在领圈两侧贡献相反符号。反向镜像已由 $q\mapsto-q$ 计入一次。[192–206](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L192-L206) 先合并平行扭转并删去非本质曲线，再用 McCullough。环带坐标 $(\theta,r,t)$ 中一次扭转将 $\theta$ 加上 $t$。两面 $r=0,1$ 的诱导边界取向相反，核心环至多相差取逆而自由同伦，故扭转指数在同一无向标签内抵消。将 $Z$ 换成 $-Z$ 不再变号。

[216–275](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L216-L275) 投影算子的平方排除了不交副本具有相同非零双向量。最大秩及商空间分裂迫使匹配副本中的余项双向量为零。因 $p\nmid q$，局部贡献 $-1/q$ 或 $-1/q+1/(pab)$ 非零。同一根下的相等贡献无法抵消。两个首次返回作用迫出绕数互相整除，故绕数相等且 $q$ 相反。[285–311](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L285-L311) 全部标记空间之和上的单射性排除全标记部分。删去匹配出口并乘以 $p$ 恢复归纳数据。冻结跨组删除可分别化到 $D,-D$。[114](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L114) Miyazaki 用作历史背景。Hom–Park 确认迭代环面结情形，另以其定理 5.5 处理极小因子。Agol–Ren 第 4 页还明确说明定理 1.13 与 Miyazaki 定理 5.3、5.5 的部分关系。其判据在同伦带状协和下对素纤维因子分组，允许添加反向镜像对。本稿的绕数递归和两种匹配需另证。1994 年全文仍未取得，更广的重合范围待核。

[342–365](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L342-L365) 两边只共同保留标签零，指标集须包含于某个极大面，故共同前驱给出含空面的面偏序。[397–459](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L397-L459) 私有绕数迫使任何到达 $x$ 的约化完整保留两支。到达 $b$ 必须保留带标记的 $V$。共同的带标记 $V$ 只能有一个非空 $W$，故第二种表示中 $v$ 平凡，继而第一种中 $u$ 平凡。余下坐标属于 $H$。[463–484](https://github.com/sxhhliu/K3-Topology-Results/blob/1f9fb7dec1a1368c8e5cc8239e125a6655f6481a/1.54/ribbon-intervals.tex#L463-L484) 单个因子不能分裂，故两个 $U$ 因子始终保留。从 $(A,B)$ 顺次追踪双射使整条链提升至两个乘积之一。同序只交于删去的顶点，反序留下删去最小元的 $H$。用 $\min(j,1)$ 截断一个私有坐标使粘接所需的链接可缩。两个可缩子复形的并因而实现悬挂。

<oai-mem-citation>
<citation_entries>
MEMORY.md:581-589|note=[K3 2.48 study scope]
MEMORY.md:1243-1251|note=[K3 2.11 study scope]
MEMORY.md:397-405|note=[K3 1.54 study scope]
</citation_entries>
<rollout_ids>
01a26049-e507-7f22-89c4-184f6e2e4caf
01a246c7-db0f-7db1-9d05-ef4352868bbc
01a288e2-abb1-79b3-a166-6eb2294741c6
</rollout_ids>
</oai-mem-citation>

**原文定位**  [Agol–Ren, Thms. 1.4, 1.7 and 1.13, pp. 1–5](https://arxiv.org/pdf/2603.10884v1#page=2) · [McCullough, Thm. 2, p. 1332 and Lemma 1.2, pp. 1333–1334](https://arxiv.org/pdf/math/0604358v2#page=2) · [Hom–Park, introduction and use of Miyazaki Thm. 5.5, pp. 1, 7](https://arxiv.org/pdf/2507.20455v1#page=7) · [Miyazaki, 1994, pp. 1–44, bibliographic record only](https://doi.org/10.1090/S0002-9947-1994-1176509-4)

## Version and reproducibility · 版本与复现

[Manuscript commit · 论文版本](https://github.com/sxhhliu/K3-Topology-Results/commit/f4b9b9adf1691ac2ae187c5da923470a0bc5339b) · [AI disclosure · AI 声明](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L525) · [References · 参考文献](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/1.54/ribbon-intervals.tex#L528)

Three pdfLaTeX passes with shell escape disabled reproduced the extracted text and the 64 dpi grayscale rendering of all 16 pages. This checks the files, not the proofs.

使用 pdfLaTeX 禁用外部命令后编译三遍。全部 16 页的提取文本和 64 dpi 灰度渲染均与所附 PDF 一致。这项比对只检验版本与排版。

| File · 文件 | SHA-256 |
|---|---|
| PDF | <code>60051635817aeb1d69e7058d8e88e89be01b4fc2651e62ec5cd5c8fe2edea976</code> |
| TeX | <code>c42e7e125522c6c6832a3aeee4374c5ecb983ac62a425f79fb8d5bf046d4d227</code> |

**[Discuss this proof · 合作核读](mailto:52300155012@stu.ecnu.edu.cn)** · Please include the problem number, statement and line range. 来信请注明题号、命题和行号。

[Previous · 上一篇 · 17](../../2.11/reviews/simple-elevations-review.md) · [Index · 返回目录](../../README.md#index) · [Next · 下一篇 · 19](../../2.39/reviews/quasiconformal-normal-cores-review.md)
