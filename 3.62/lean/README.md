# K3 3.62 · Lean 4

## Run the checks · 如何启动

Open [Check.lean](Check.lean) to inspect the tests. With Lean **4.28.0** and Lake available on your PATH, run these commands from this folder. The project uses only Lean and its standard library.

先打开 [Check.lean](Check.lean) 查看算例。安装 Lean **4.28.0**，确保终端能找到 `lean` 和 `lake`，在本目录运行以下命令。仅依赖 Lean 及标准库。

```sh
lake build
lake env lean -DwarningAsError=true Check.lean
lake env leanchecker -v SeifertRanks Barcode Comparison Windows FibreFloors Sampling Sharpness StateSum Canonical Fractions PathSampling FillingProbes Compute
```

On Windows, [Verify.ps1](Verify.ps1) runs the same checks and audits each reported dependency. Windows 用户也可以直接运行以下命令，脚本还会逐项核对公理依赖。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Verify.ps1
```

The script ends with `PASS` after replaying 13 proof modules and checking 203 theorem reports. Output goes to the terminal. Lake stores generated files in `.lake/`. If a command cannot be found, verify `lean --version` and `lake --version` in this folder.

脚本成功时在终端显示 `PASS`，包括 13 个证明模块的内核重放及 203 项定理公理依赖检查。构建缓存位于 `.lake/`。如命令不存在，先在本目录核对 Lean 和 Lake 版本。要试改输入，可复制下方所指算例并在本地调整数据及预期值，再重跑检查。

## Scope · 核验范围

These are **partial formalizations** of two papers. The project contains no construction of Heegaard Floer homology. Human verification is pending. Please do not cite the drafts or treat these checks as a certificate for either paper.

这里只核验两篇论文的部分数学内容，尚未构造 Heegaard Floer 同调，也未验证任一篇全文。仍待人工理解与审查，请暂勿引用。

<a id="fillings"></a>

### 05 · A finite set of Dehn fillings determines ungraded Heegaard Floer homology

[Manuscript · 论文](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/finite-dehn-fillings.tex#L274-L310) · [FillingProbes.lean](FillingProbes.lean)

`Probes.Witness` specifies the absolute-value representation at each order, the ordinary module data and the longitudinal coefficients. Given these hypotheses, `batch_correct` and `search_correct` recover all positive length multiplicities from ordinary rank readings. A batch of width $m$ succeeds exactly when $m>T$, where $T$ is the largest length, or zero for the empty list. `two_slopes` detects the empty list. The geometric origin of the representation, the fan theorem and the sphere criterion are outside this proof.

在上述输入下，程序从普通填充的秩读数恢复最大长度和所有重数。宽度依次为 1、2、4 等，首次成功的批次给出答案。`recoveryTest` 检验空表和长度表 $[1,2,2,4]$，后者的重数为 $[1,2,0,1]$。尚未证明这些输入来自流形，也未形式化扇形分解定理或非分离球面判据。

<a id="seifert"></a>

### 06 · Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds

[Manuscript · 论文](https://github.com/sxhhliu/K3-Topology-Results/blob/f4b9b9adf1691ac2ae187c5da923470a0bc5339b/3.62/seifert-degree-bounds.tex#L99-L201) · [Compute.lean](Compute.lean) · [PathSampling.lean](PathSampling.lean)

`Rows.computeK L e s c` takes a positive common denominator, the integer term $e_0$, pairs $(\alpha,\omega)$ representing $\omega/\alpha$, and the order. The cleared Euler number must be negative. `computeK_correct` identifies this finite computation with the path rank. `seifert_window` and `path_sampling` prove the path versions of Lemma 2.2 and Proposition 3.2. The identification with Floer ranks and the general comparison for maps remain open in Lean.

以四个 $1/6$ 和 $e_0=-1$ 为例，二倍抽样后为四个 $1/3$ 和 $e_0=-2$。`sourceTest` 与 `targetTest` 分别检验阶数 2 和 1 的路径秩 28 与 1，抽样倍率为 16。这里的秩由路径模型定义。分次根与 Floer 群的对应及一般映射比较未形式化。

| Files · 文件 | What is checked · 核验内容 |
|---|---|
| [SeifertRanks](SeifertRanks.lean), [Barcode](Barcode.lean) | Binary optimization and recursively defined lifetimes (Lemma 2.1). 二元费用与递归寿命公式。 |
| [Windows](Windows.lean), [StateSum](StateSum.lean), [Canonical](Canonical.lean) | Finite support, change of centre and eventual affine window sums. 中心求和、首次为正的代表行和窗口极限。 |
| [Sampling](Sampling.lean), [Fractions](Fractions.lean), [PathSampling](PathSampling.lean), [Compute](Compute.lean) | Residues with multiplicity, scaling, sampling and finite evaluation. 留数重数、分数变换、抽样与可执行计算。 |
| [Comparison](Comparison.lean), [FibreFloors](FibreFloors.lean) | Finite fibre estimate with explicit arithmetic and uniformity assumptions. 仍需给出均匀性、分支预算及亏格不等式的几何来源。 |
| [Sharpness](Sharpness.lean) | Unit lifetime, strictness and numerical sharpness. The general ratio theorem assumes comparison and realization. 单位寿命、严格截断与数值族，尚缺一般比较及例子的几何实现。 |

The audit permits only `propext`, `Classical.choice` and `Quot.sound` in the reported dependencies. It checks the formal statements as written. Checking their agreement with the manuscripts remains a separate mathematical task.

核查脚本仅接受上述三项标准公理的子集。定理依赖检查数不代表原文定理数，Lean 中的陈述与原稿是否完全吻合仍需逐项审读。
