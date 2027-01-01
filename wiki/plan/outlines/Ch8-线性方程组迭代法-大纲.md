# 第 8 章「Iterative Methods for Linear Systems // 线性方程组迭代法」重构大纲

> 状态：已按教材《线性方程组迭代解法》（第 6 章，PDF 第 111–126 页）并遵循全局预备知识上收原则完成重构，正文位于 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`。
> 任务类型：**B 类补全/重构**；章节由 5 节改为 4 节：引论 → 定常迭代法 → 收敛性分析 → Krylov 扩展。

## 一、结构方案

| 节 | 标题 | 核心内容 |
|---|---|---|
| §8.1 | Introduction // 引论 | 直接法 vs 迭代法、稀疏矩阵动机、章节逻辑 |
| §8.2 | Stationary Iterative Methods // 定常迭代法 | `=== General Splitting and Iteration Matrix`（分裂、误差方程、一般迭代例）；`=== Jacobi Method`；`=== Gauss–Seidel Method`（三对角谱半径关系与算例）；`=== Successive Over-Relaxation` |
| §8.3 | Convergence Analysis // 收敛性分析 | `=== Basic Convergence Theorem and Error Bounds`（谱半径判据、范数条件、平均收敛率、四条压缩误差界、停机判据）；`=== Convergence of Jacobi and Gauss–Seidel`（对角占优、SPD、Jacobi 发散反例、Jacobi/GS 非等价反例）；`=== Convergence and Optimal Parameter of SOR`（$0<ω<2$、Ostrowski–Reich、最优 $ω$ 与教材算例） |
| §8.4 | Extension: Krylov Subspace Methods // 扩展：Krylov 子空间方法 | `=== Conjugate Gradient Method`；`=== Arnoldi and GMRES`；`=== Preconditioning` |

## 二、与第 2 章的职责边界（本次重点修正）

- **前置到第 2 章（不写在 Ch8）**：
  - `<thm:dd-nonsingular>`（严格/不可约对角占优矩阵非奇异及证明）→ `Matrix Classes`；
  - `<prop:matrix-sequence-norm>`（矩阵序列逐元收敛 ⇔ 任意矩阵范数收敛）→ `Spectral Radius` 之后。
- **第 8 章只保留迭代法专有内容**：分裂与迭代矩阵、Jacobi/GS/SOR、迭代收敛判据、压缩误差界、方法特定收敛条件、SOR 最优参数、Krylov 扩展。
- 对角占优、不可约矩阵、非奇异性、谱半径、矩阵范数、残量、条件数均只引用 Ch2，不再在 Ch8 重复定义或重证。

## 三、教材对照与代表算例

- 教材 6.1 引论 → §8.1；6.2 一般迭代法与 Jacobi/GS → §8.2；6.3 收敛性（基本定理、误差界、对角占优、正定）→ §8.3.1–8.3.2；6.4 SOR 收敛与最优参数 → §8.3.3；6.5 Python 程序不写入数学正文。
- 结构设计：把 SOR 定义与 Jacobi/GS 一起放入 §8.2，把所有收敛性（含 SOR）集中到 §8.3，按“方法 → 收敛理论 → 扩展算法”组织，而不是照搬教材把 SOR 拆成两半。
- 采用的教材算例：
  - 教材例 6.1（一般迭代与迭代序列）→ `<ex:general-iteration>`；
  - 教材例 6.3（Jacobi 收敛而 Gauss–Seidel 发散）→ `<ex:jacobi-gs-non-equivalence>`；
  - 教材例 6.4/6.5 的 $A=mat(4,3,0;3,4,-1;0,-1,4)$、$b=(24,30,-24)^"T"$ → 替换原 `<ex:sor-comparison>`；
  - 保留 `<ex:iteration-matrix>`、`<ex:jacobi-gs-comparison>`、`<ex:spd-jacobi-fails>`、CG 算例。

## 四、关键新增/保留标签

- 第 2 章新增：`<thm:dd-nonsingular>`、`<prop:matrix-sequence-norm>`。
- 第 8 章新增：`<ex:general-iteration>`、`<prop:contraction-error-bounds>`、`<eq:contraction-error-bounds>`、`<ex:jacobi-gs-non-equivalence>`。
- 保留全部既有标签；尤其 Ch9 引用的 `<def:krylov-subspace>`、`<eq:arnoldi-relation>` 保持在 §8.4.1/§8.4.2。

## 五、验证

- `typst compile --root . "6.Mathématiques appliquées/Analyse Numérique/initial.typ" "6.Mathématiques appliquées/Analyse Numérique/initial.pdf"` 通过。
- 每个 `==` 下 `===` 数量为 0 或至少 2；无单个孤立 `===`；无重复标签；无正文 `§x.y` 引用。
