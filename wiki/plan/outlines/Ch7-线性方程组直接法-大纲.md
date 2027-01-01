# 第 7 章「Direct Methods for Linear Systems // 线性方程组直接法」重构大纲

> 状态：已按教材《线性方程组直接解法》（第 5 章，PDF 第 79–103 页及习题页）完成重构，正文位于 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`。
> 任务类型：**B 类补全/重构**；章节从 6 节改为 5 节，补引论、Gauss–Jordan、顺序主子式定理与可靠性；QR 分解移入扩展节。

## 一、结构方案

| 节 | 标题 | 核心内容 |
|---|---|---|
| §7.1 | Introduction // 引论 | 直接法与迭代法、Cramer 法则复杂度、三角分解主线 |
| §7.2 | Gaussian Elimination and Pivoting // Gauss 消去法与选主元 | `=== Gaussian Elimination`（消去、顺序主子式定理、运算量）；`=== Partial Pivoting and Diagonal Dominance`（小主元、列主元、增长因子、对角占优/SPD）；`=== Complete Pivoting and Scaling`；`=== Gauss–Jordan Elimination and Matrix Inverse` |
| §7.3 | Triangular Factorizations // 矩阵三角分解 | `=== LU Factorization`（Doolittle/Crout、紧凑格式、三角求解、算例、带宽稀疏）；`=== Thomas Algorithm for Tridiagonal Systems`（对角占优三对角、LU 系数、追赶递推、稳定性）；`=== Cholesky and Improved Square-Root Methods`（平方根法、LDLᵀ 改进法、算例） |
| §7.4 | Reliability and Error Analysis // 方程组的可靠性与误差分析 | `=== Condition Number and Error Bounds`（引用 §2.4、条件数性质、病态判据、标度化）；`=== Residual, Backward Error and Iterative Refinement`（残量误差界、消去法后向误差、迭代改进、Hilbert） |
| §7.5 | Extension: Orthogonal Factorizations and QR Decomposition // 扩展：正交分解与 QR 分解 | `=== Gram–Schmidt Orthogonalization`；`=== Householder and Givens Transformations`；`=== QR Least Squares and Conditioning` |

## 二、教材对照与代表习题

- 教材 5.1 引论 → §7.1；5.2 高斯消去法、列/全主元、Gauss–Jordan 求逆 → §7.2；5.3 LU、追赶法、平方根法与改进平方根法 → §7.3；5.4 可靠性 → §7.4（范数、谱半径、条件数定义及线性系统扰动界已上收至 §2.1/§2.4，本章只引用并应用）；5.5 Python 程序不写入数学正文。
- 教材未涉及的 QR 分解保留为 §7.5 扩展，所有被 Ch8/Ch9 引用的标签保持不变。
- 采用的习题算例：
  - 习题 3（Gauss–Jordan 求逆）→ `<ex:gauss-jordan-inverse>`；
  - 习题 4（LU 求解 4 阶方程组）→ `<ex:lu-solve>`；
  - 习题 5（cond∞ 与右端扰动）→ `<ex:condition-perturbation>`；
  - 习题 6（Cholesky 求解对称正定方程组）→ `<ex:cholesky-solve>`；
  - 教材 5.4 标度化例子、Hilbert 条件数例、小主元例、Cholesky 分解例、追赶法例保留。

## 三、关键新增标签

- `<thm:ge-leading-minors>`、`<prop:no-pivot-stability>`、`<def:gauss-jordan>`、`<eq:gauss-jordan-inverse>`、`<ex:gauss-jordan-inverse>`、`<ex:lu-solve>`、`<ex:cholesky-solve>`、`<ex:condition-perturbation>`、`<ex:scaling-condition-number>`、`<cor:residual-error-bound>`、`<eq:residual-error-bound>`。
- 保留 QR 全部既有标签与 `<thm:trapezoidal-error>` 等跨章标签。

## 四、跨章引用与文档同步

- Ch8/Ch9 引用的 `<eq:mgs>`、`<def:qr-factorization>`、`<def:householder-reflector>`、`<def:givens-rotation>`、`<cor:qr-condition-number>` 均在 §7.5 保留；`<prop:iterative-refinement>` 在 §7.4.2 保留。
- 顶部蓝图与相关 §7.x 注释同步更新（原 §7.6 误差分析 → §7.4；原 Thomas §7.4 → §7.3.2；QR 仍为 §7.5）。

## 五、验证

- `typst compile --root . "6.Mathématiques appliquées/Analyse Numérique/initial.typ" "6.Mathématiques appliquées/Analyse Numérique/initial.pdf"` 通过。
- 每个 `==` 下 `===` 数量为 0 或至少 2；无单个孤立 `===`；无重复标签；无正文 `§x.y` 引用。
