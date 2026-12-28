# 第 7 章「Direct Methods for Linear Systems // 线性方程组直接法」写作大纲

> 状态：正文已按本大纲写入 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`。
> 两张配图已由 `6.Mathématiques appliquées/Analyse Numérique/scripts/` 下的脚本生成（`pivoting-small-pivot.svg`、`householder-reflection.svg`）。
> 任务类型：**A 类新章规划**（该章目前仅有蓝图注释 L214–L231，正文为占位一级标题 L2699）。
> 已确认决策：§7.3 带状矩阵与稀疏存储简讲；§7.6 陈述 Wilkinson 后向误差定理并给证明思路；配 2 张图。

## 零、章节定位与核心洞察

**章节定位**：Part III 的开篇。Part I 建立了范数、条件数、后向误差与稳定性的评判框架，Part II 处理了函数逼近与数值微积分；本章把框架落到矩阵计算上，用有限步直接法求解 $A x = b$。它建立 LU/Cholesky/QR/Thomas 四大分解，为 Ch8 迭代法提供对照与预条件、为 Ch9 特征值算法提供 Householder 变换与 QR 分解、为 Ch10 非线性方程组的 Newton 法提供内层线性求解器、为 Ch12 边值问题提供三对角求解器。

**核心洞察**：**直接法 = 一次矩阵分解 + 两次三角回代；稳定性问题 = 用选主元或正交变换控制增长因子**。矩阵结构决定分解：一般矩阵 → LU（带选主元）；对称正定 → Cholesky（无需选主元、运算量减半）；三对角/带状 → 追赶法/带状 LU（$O(n)$）；最小二乘与病态问题 → QR（正交变换不放大 2-范数误差，避免正规方程的条件数平方）。

**与既有内容的边界（SRP）**：

| 已有内容 | 位置 | 本章处理方式 |
|---|---|---|
| 线性方程组代数理论、消元法、行阶梯形、解的存在唯一性 | `Algèbre Linéaire`（`def:system-of-linear-equations`、`def:elementary-operations`、`def:row-echelon-form`、`thm:existence-of-solutions`） | 不重讲存在唯一性；只从算法角度定义消去、回代与运算量 |
| LU 分解存在唯一性（顺序主子式非零） | `Algèbre Linéaire` `prop:triangular-matrix` | 引用其结论；本章补 Doolittle/Crout 的算法构造与数值实现 |
| 对称正定与 Sylvester 判据 | `Algèbre Linéaire` `def:positive-definite-quadratic-form`、`thm:positive-definite-conditions` | 引用；本章讲 Cholesky 算法、存在唯一性与运算量 |
| 正交矩阵、Gram-Schmidt | `Algèbre Linéaire` `def:orthogonal-matrix`、`prop:orthogonal-matrix-properties`、`thm:gram-schmidt` | 引用代数版本；本章讲 CGS/MGS 的数值差异与 QR 分解算法 |
| Sherman-Morrison | `Algèbre Linéaire` `thm:sherman-morrison` | 在 §7.4 周期三对角注记中回指 |
| 范数、诱导范数、谱半径 | 本笔记 §2.1（`def:norm`、`def:matrix-norm`、`prop:induced-norm-formulas`、`lem:submultiplicativity`） | 直接使用 |
| 前向/后向误差、后向稳定性、残量 | 本笔记 §2.2（`def:forward-error`、`def:backward-error`、`def:backward-stability`、`def:residual`） | §7.6 以此表述 Wilkinson 后向误差定理 |
| 条件数与扰动界 | 本笔记 §2.3（`def:condition-number`、`thm:fundamental-inequality`、`prop:linear-system-condition`、`fig:conditioning-geometry`） | §7.6 直接引用，不再推导 |
| 增长因子（已承诺细节归本章） | 本笔记 §2.5 L1236–L1240 | §7.2/§7.6 正式定义并兑现 |
| 三次样条三对角矩方程 | 本笔记 §3.2（`eq:moment-equations`、`thm:spline-existence`） | §7.4 作为 Thomas 算法的应用回指 |
| 正规方程条件数平方 | 本笔记 §5.5（`prop:normal-equation-conditioning`、`ex:hilbert-gram`） | §7.5 作为 QR 求解最小二乘的动机回指 |
| 非线性方程组 Newton 每步线性求解 | 本笔记 Ch10 §10.6（`def:newton-system`） | §7.3 回指 LU/Cholesky 承担内层求解 |
| 浮点模型与抵消放大 | 本笔记 §1.3（`prop:fl-rounding-model`、`def:unit-roundoff`）、§1.4（`prop:cancellation-amplification`） | §7.1 小主元例与 §7.6 误差分析的语言 |

**规模**：正文约 850–950 行，6 节，约 30 个新标签，2 张图，约 14 个编号公式。

## 一、结构方案

| 节 | 标题 | 预估行数 | 说明 |
|---|---|---|---|
| §7.1 | Gaussian Elimination // Gauss 消去法 | ~130 | 消去+回代算法、乘子、运算量 $2n^3/3$、$A=LU$ 雏形、小主元失效例 |
| §7.2 | Pivoting Strategies // 选主元策略 | ~130 | 列主元/全主元/标度化选主元、置换矩阵、增长因子、稳定性注记 |
| §7.3 | LU and Cholesky Factorizations // LU 与 Cholesky 分解 | ~170 | Doolittle/Crout、多右端项、Cholesky 公式与运算量减半、带状矩阵与稀疏存储 |
| §7.4 | Tridiagonal Systems and Thomas Algorithm // 三对角系统与追赶法 | ~110 | 追赶法递推、$O(n)$ 运算量、对角占优保证、样条应用 |
| §7.5 | Orthogonal Factorizations and QR Decomposition // 正交分解与 QR 分解 | ~170 | CGS/MGS、Householder、Givens、QR 求解最小二乘（回指 §5.5） |
| §7.6 | Error Analysis for Direct Methods // 直接法的误差分析 | ~140 | 条件数界、Wilkinson 后向误差定理与增长因子、迭代改进、Hilbert 算例 |
| — | 章首导言 | ~25 | Part III 衔接 +「结构决定分解、稳定性决定算法」主线 |

**组织主线**：从最朴素的算法（Gauss 消去）出发，依次回答三个问题——**怎么算**（消去与回代、运算量）、**怎么算得稳**（选主元、正交变换）、**算得有多准**（条件数、后向误差、增长因子）。每一种矩阵结构（一般、SPD、三对角/带状、最小二乘）对应一种分解，全章以「分解 + 回代」为统一骨架。

**节序决策**：保持蓝图顺序。§7.1–§7.2 先建立消去法与主元概念，§7.3 再把消去过程抽象成 LU 分解并推广到 Cholesky；§7.4 是三对角的特例与 $O(n)$ 优化；§7.5 引入正交变换作为另一类分解，与 §7.3 并列；§7.6 收束全章误差理论。

## 二、组件频率预估

| 组件类型 | 数量 | 标签清单 |
|---|---|---|
| `#definition` | 9 | `<def:gaussian-elimination>`, `<def:partial-pivoting>`, `<def:lu-factorization>`, `<def:cholesky-factorization>`, `<def:tridiagonal-system>`, `<def:thomas-algorithm>`, `<def:qr-factorization>`, `<def:householder-reflector>`, `<def:givens-rotation>` |
| `#theorem` | 4 | `<thm:cholesky-existence>`, `<thm:thomas-stability>`, `<thm:qr-existence>`, `<thm:ge-backward-error>` |
| `#proposition` | 7 | `<prop:ge-operation-count>`, `<prop:pivoting-growth>`, `<prop:lu-solve>`, `<prop:cholesky-operation-count>`, `<prop:thomas-operation-count>`, `<prop:qr-least-squares>`, `<prop:iterative-refinement>` |
| `#corollary` | 2 | `<cor:qr-condition-number>`, `<cor:ge-backward-stable>` |
| `#example` | 6 | `<ex:ge-small-pivot>`, `<ex:cholesky-3x3>`, `<ex:thomas-system>`, `<ex:qr-gram-schmidt>`, `<ex:qr-least-squares>`, `<ex:hilbert-direct-solve>` |
| `#note` / `#caution` | ~8 | 主元为零/过小、增长因子实践与最坏情形、带状与稀疏 fill-in、周期三对角、QR 与正规方程对比、迭代改进局限、与 Ch8 分工、Cholesky 无需选主元 |
| `#figure` | 2 | `<fig:pivoting-small-pivot>`, `<fig:householder-reflection>` |
| `#tex-table` | 2 | 运算量对照表（LU/Cholesky/Thomas/QR）；选主元策略对照表 |

> 组件计数以第三节知识点表为准：`#definition` 9、`#theorem` 4、`#proposition` 7、`#corollary` 2、`#example` 6、`#figure` 2。

## 三、各节知识点、组件与标签

### §7.1 Gaussian Elimination // Gauss 消去法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 消去过程与回代：乘子 $l_(i k)=a_(i k)^((k))/a_(k k)^((k))$，更新 $a_(i j)^((k+1))=a_(i j)^((k))-l_(i k)a_(k j)^((k))$ | `#definition` `<def:gaussian-elimination>` + `eq:ge-multiplier`、`eq:ge-update` | 回链 `Algèbre Linéaire` 的 `def:elementary-operations`、`def:row-echelon-form`；先假设 $A$ 非奇异且主元非零 |
| 运算量：消去约 $2 n^3/3$ 次乘加、回代 $n^2$ 次，总计 $2 n^3/3 + O(n^2)$ | `#proposition` `<prop:ge-operation-count>` | 证明：逐列计数乘除与加减；为 §7.3/§7.4/§7.5 的运算量对照表提供基准 |
| 消去的矩阵形式：$M_(n-1) dots.c M_1 A = U$，$M_k = I - l_k e_k^"T"$，其逆为 $I + l_k e_k^"T"$，故 $A = L U$ | 普通 prose + `eq:ge-lu-relation` | 为 §7.3 铺路；不在此展开 Doolittle/Crout |
| 小主元导致的精度灾难：$mat(10^(-4), 1; 1, 1) mat(x_1; x_2) = mat(1; 2)$ 不选主元 vs 交换行 | `#example` `<ex:ge-small-pivot>` | 精确解 $approx (1.0001, 0.9999)$；三位有效数字下不选主元算出 $(0, 1)$，交换行后算出 $(1.000, 1.000)$；回链 §1.4 `prop:cancellation-amplification` |
| 主元为零或过小：算法中断或误差放大 | `#caution`（无标签） | 说明「主元非零」假设在浮点下不够；引出 §7.2 |
| 选主元策略总览 | 普通 prose | 列主元 / 全主元 / 标度化列主元三种，§7.2 展开 |

### §7.2 Pivoting Strategies // 选主元策略

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 列主元（部分选主元）：第 $k$ 步在 $i >= k$ 中选 $abs(a_(i k))$ 最大者交换行；$P A = L U$ | `#definition` `<def:partial-pivoting>` + `eq:partial-pivoting` | 置换矩阵 $P$；每步 $O(n-k)$ 次比较，总比较 $O(n^2)$，不改变 $O(n^3)$ 运算量 |
| 全主元：在剩余子矩阵选最大元素，行+列交换 $P A Q = L U$；标度化列主元：比较 $abs(a_(i k))/s_i$，$s_i = max_j abs(a_(i j))$ | 普通 prose + `#tex-table`（选主元策略对照表） | 全主元更稳定但比较代价 $O(n^3)$ 且破坏列结构；标度化应对行尺度差异；不各设定义 |
| 增长因子定义 $rho = max_(i,j,k) abs(a_(i j)^((k))) / max_(i,j) abs(a_(i j))$ 与部分选主元界 $rho <= 2^(n-1)$ | `#proposition` `<prop:pivoting-growth>` + `eq:growth-factor` | 回链 §2.5 `#note(title: "Growth factors")`（L1236–L1240）；证明：每步新元素不超过旧最大元素的两倍（因 $abs(l_(i k)) <= 1$） |
| 部分选主元下的后向稳定性 | 普通 prose（前瞻 §7.6） | 与 §7.6 `thm:ge-backward-error` 配合；此处只作前瞻，结论与证明统一在 §7.6 `cor:ge-backward-stable` |
| 同一小主元系统的列主元效果 | 回指 §7.1 `<ex:ge-small-pivot>` + 图 `<fig:pivoting-small-pivot>` | 不重复设例题；列主元恢复精度的数值对比由该例与图承担 |
| 增长因子的实践与最坏情形 | `#note(title: "The growth factor in practice")` | Wilkinson 矩阵可达 $2^(n-1)$ 但极罕见；实践中 $rho$ 通常 $O(1)$；不构造完整反例 |
| 图：小主元失效 vs 列主元 | `#figure` `<fig:pivoting-small-pivot>` | 双面板：不选主元与列主元的消去过程/误差对比；见第八节 |

### §7.3 LU and Cholesky Factorizations // LU 与 Cholesky 分解

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| LU 分解定义（$A = L U$，$L$ 单位下三角、$U$ 上三角；Doolittle 与 Crout 两种形式） | `#definition` `<def:lu-factorization>` + `eq:lu-factorization` | 回链 `Algèbre Linéaire` `def:triangular-matrix`、`prop:triangular-matrix`（顺序主子式非零 ⇔ 存在唯一 LU）；存在唯一性只引用，不重证 |
| Doolittle/Crout 递推公式与算法 | 普通 prose + `eq:doolittle-formula` | Doolittle 先算 $U$ 行再算 $L$ 列，Crout 反之；运算量 $2 n^3/3$，与消去相同 |
| 用 LU 求解 $A x = b$：$L y = b$ 前代、$U x = y$ 回代；多右端项只分解一次，每个右端 $O(n^2)$ | `#proposition` `<prop:lu-solve>` | 回链 Ch10 `def:newton-system`（Jacobian 每步求解）；运算量对照 |
| 对称正定矩阵的 Cholesky 分解 $A = L L^"T"$ | `#definition` `<def:cholesky-factorization>` + `eq:cholesky-factorization` | 回链 `Algèbre Linéaire` `def:positive-definite-quadratic-form`、`thm:positive-definite-conditions` |
| Cholesky 存在唯一性：$A$ 对称正定 ⇔ 存在对角元为正的下三角 $L$ 使 $A = L L^"T"$ | `#theorem` `<thm:cholesky-existence>` | 证明：归纳或 Schur 补；对角元由 Sylvester 判据为正 |
| Cholesky 计算公式与运算量减半：约 $n^3/6$ 次乘加 + $n$ 次开方 | `#proposition` `<prop:cholesky-operation-count>` + `eq:cholesky-formula` | 无开方版本 $L D L^"T"$ 简述；无需选主元（正定性保证主元为正） |
| 算例：$mat(4, 12, -16; 12, 37, -43; -16, -43, 98)$ 的 Cholesky 分解 | `#example` `<ex:cholesky-3x3>` | $L = mat(2, 0, 0; 6, 1, 0; -8, 5, 3)$；验证 $L L^"T" = A$ |
| 带状矩阵与稀疏存储（简讲） | `#note(title: "Banded matrices and sparse storage")` | 带状 LU 保带宽（半带宽 $p$ 时运算量 $O(n p^2)$、存储 $O(n p)$）；稀疏存储 CSR/CSC 与 fill-in 概念；不展开稀疏消去算法 |
| 部分选主元对 LU 的影响 | 普通 prose | $P A = L U$ 且 $abs(l_(i k)) <= 1$；SPD 情形无需选主元 |

### §7.4 Tridiagonal Systems and Thomas Algorithm // 三对角系统与追赶法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 三对角系统定义：$a_i x_(i-1) + b_i x_i + c_i x_(i+1) = d_i$，$i=1..n$ | `#definition` `<def:tridiagonal-system>` + `eq:tridiagonal-system` | 回链 §3.2 `eq:moment-equations`（样条矩方程就是三对角系统） |
| 追赶法（Thomas 算法）：LU 分解 $L U$，前代追、回代赶 | `#definition` `<def:thomas-algorithm>` + `eq:thomas-recursion` | 递推 $beta_i = b_i - a_i c_(i-1)/beta_(i-1)$，$gamma_i = (d_i - a_i gamma_(i-1))/beta_i$；回代 $x_i = gamma_i - c_i x_(i+1)/beta_i$ |
| 运算量 $O(n)$：约 $5n-4$ 次乘除、$3n-3$ 次加减（总计约 $8n$ 次基本运算） | `#proposition` `<prop:thomas-operation-count>` | 证明：逐项计数；与 $2n^3/3$ 对比 |
| 对角占优保证：严格对角占优 $abs(b_i) > abs(a_i) + abs(c_i)$ 时 $beta_i != 0$ 且无主元增长，数值稳定 | `#theorem` `<thm:thomas-stability>` | 证明：归纳 $abs(beta_i) >= abs(b_i) - abs(a_i) abs(c_(i-1))/abs(beta_(i-1)) > 0$；回链 §3.2 `thm:spline-existence` 的对角占优论证 |
| 算例：4×4 三对角系统 | `#example` `<ex:thomas-system>` | 取 $a_i=-1, b_i=4, c_i=-1, d_i=1$，解 $(0.3636, 0.4545, 0.4545, 0.3636)$；或直接解样条矩方程 |
| 周期三对角与 Sherman-Morrison（简注） | `#note(title: "Periodic tridiagonal systems")` | 秩一/秩二修正化为两个三对角系统；回链 `Algèbre Linéaire` `thm:sherman-morrison`；不展开推导 |
| 应用：三次样条与 Ch12 有限差分边值问题 | 普通 prose | 兑现 §3.2 L1929 的承诺；前瞻 Ch12 |

### §7.5 Orthogonal Factorizations and QR Decomposition // 正交分解与 QR 分解

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 正交变换保持 2-范数与条件数 | 普通 prose + 回链 | 引用 `Algèbre Linéaire` `def:orthogonal-matrix`、`prop:orthogonal-matrix-properties`；$||Q A||_2 = ||A||_2$，$kappa_2(Q A) = kappa_2(A)$ |
| QR 分解定义：$A = Q R$，$Q$ 正交（$m >= n$ 时列正交），$R$ 上三角 | `#definition` `<def:qr-factorization>` + `eq:qr-factorization` | 对角元取正的符号约定 |
| 存在唯一性定理：$A in bb(R)^(m times n)$ 满列秩时存在唯一 QR（$R$ 对角元为正） | `#theorem` `<thm:qr-existence>` | 证明：Gram-Schmidt 构造或对 $A^"T" A$ 用 Cholesky；唯一性由符号约定 |
| 经典 Gram-Schmidt (CGS) 与改进 Gram-Schmidt (MGS) | 普通 prose + `eq:mgs` | 回链 `Algèbre Linéaire` `thm:gram-schmidt`；MGS 正交性误差 $O(u kappa(A))$ 优于 CGS 的 $O(u kappa(A)^2)$；重正交化简述 |
| Householder 反射：$H = I - 2 (v v^"T")/(v^"T" v)$，对称正交；构造 $v$ 使 $H x = plus.minus ||x||_2 e_1$ | `#definition` `<def:householder-reflector>` + `eq:householder-matrix` | 性质：$H^"T"=H$、$H^2=I$、保范数；几何为超平面反射；图 `<fig:householder-reflection>` |
| Householder QR 算法：逐列消去对角线以下元素，$A = Q R$，$Q$ 以隐式存储；运算量约 $4 n^3/3$ | 普通 prose + `eq:householder-qr` | 不显式形成 $Q$，存 $v_k$；与 Givens 对比 |
| Givens 旋转：平面旋转矩阵 $G(i, j, theta)$，消去单个元素；适合稀疏/带状矩阵 | `#definition` `<def:givens-rotation>` + `eq:givens-rotation` | 给出 $c, s$ 公式；每旋转 $O(n)$ 运算；稀疏时优于 Householder |
| QR 求解最小二乘：$min ||A x - b||_2$，$A = Q R$，$x = R^(-1) Q_1^"T" b$ | `#proposition` `<prop:qr-least-squares>` | **兑现 §5.5 L2607 承诺**；回链 `prop:normal-equation-conditioning`（正规方程条件数平方）；QR 避免平方 |
| 条件数推论：$kappa_2(R) = kappa_2(A)$，QR 后向误差不受 $kappa$ 放大 | `#corollary` `<cor:qr-condition-number>` | 证明：正交变换保奇异值与 2-范数 |
| 算例：Gram-Schmidt 分解 3×2 矩阵并解最小二乘 | `#example` `<ex:qr-gram-schmidt>`、`<ex:qr-least-squares>` | 给出具体矩阵，比较正规方程与 QR 的结果 |
| 图：Householder 反射几何 | `#figure` `<fig:householder-reflection>` | 2D 面板：向量 $x$、法向量 $v$、超平面 $v^perp$、反射像 $H x = plus.minus ||x|| e_1$ |

### §7.6 Error Analysis for Direct Methods // 直接法的误差分析

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 条件数误差界：$||hat(x) - x||/||x|| <= kappa(A) c u$ | 普通 prose + 回链 | 引用 §2.3 `thm:fundamental-inequality`、`prop:linear-system-condition`；不重推 |
| Wilkinson 后向误差定理：带选主元的 Gauss 消去计算解 $hat(x)$ 满足 $(A + Delta A) hat(x) = b$，$||Delta A||_oo <= c_n rho_n u ||A||_oo$ | `#theorem` `<thm:ge-backward-error>` | **兑现 §2.5 L1239 承诺**；证明思路：每步消去/回代视为在原始数据上引入相对误差 $O(u)$，累积由增长因子 $rho_n$ 控制；不逐项展开完整证明 |
| 后向稳定推论：部分选主元 + 增长因子温和 ⇒ 后向稳定 | `#corollary` `<cor:ge-backward-stable>` | 回链 `def:backward-stability`；$hat(x)$ 是扰动系统的精确解 |
| 迭代改进：计算残量 $r = b - A hat(x)$，解 $A delta = r$（复用 LU 分解），更新 $hat(x) <- hat(x) + delta$ | `#proposition` `<prop:iterative-refinement>` + `eq:iterative-refinement` | 当 $kappa(A) u < 1$ 时一次改进改善误差；回链 `def:residual`；残量用更高精度计算时效果更明显 |
| Cholesky 与 QR 的后向稳定性 | 普通 prose / `#note` | Cholesky 无主元增长（SPD 情形）；Householder QR 后向稳定且后向误差常数与 $kappa$ 无关 |
| 算例：Hilbert 矩阵求解 | `#example` `<ex:hilbert-direct-solve>` | $n=5$ 与 $n=10$：残量小但误差大；$n=5$ 时迭代改进有效，$n=10$ 时 $kappa u >= 1$ 无法改进；回链 §2.3 Hilbert 例、§5.5 `ex:hilbert-gram` |
| 迭代改进的局限 | `#caution`（无标签） | 不能修复病态问题，只修正算法误差；与 §2.3 `#caution` 呼应 |
| 与 Ch8 迭代法的分工 | `#note`（或章末 prose） | 直接法 $O(n^3)$ 有限步、适合中小型稠密；大型稀疏用 Ch8；LU/Cholesky 可作预条件子 |

## 四、逻辑链路图

**向上依赖**

```
Algèbre Linéaire def:system-of-linear-equations / def:elementary-operations / def:row-echelon-form
        ──► §7.1 Gauss 消去（算法化）
Algèbre Linéaire prop:triangular-matrix (LU 存在唯一性)
        ──► §7.3 def:lu-factorization（存在性引用，不重证）
Algèbre Linéaire def:positive-definite-quadratic-form + thm:positive-definite-conditions
        ──► §7.3 Cholesky 存在唯一性
Algèbre Linéaire def:orthogonal-matrix + prop:orthogonal-matrix-properties + thm:gram-schmidt
        ──► §7.5 QR 分解与 MGS/CGS
Algèbre Linéaire thm:sherman-morrison
        ──► §7.4 周期三对角注记

本笔记 §1.3 prop:fl-rounding-model / def:unit-roundoff
        ──► §7.6 后向误差分析
本笔记 §1.4 prop:cancellation-amplification
        ──► §7.1 ex:ge-small-pivot（小主元灾难）
本笔记 §2.1 def:norm / def:matrix-norm / prop:induced-norm-formulas / lem:submultiplicativity
        ──► §7.2 增长因子、§7.5 正交不变性、§7.6 误差界
本笔记 §2.2 def:backward-error / def:backward-stability / def:residual
        ──► §7.6 thm:ge-backward-error / prop:iterative-refinement
本笔记 §2.3 def:condition-number / thm:fundamental-inequality / prop:linear-system-condition
        ──► §7.6 条件数误差界（直接引用，不重推）
本笔记 §2.5 #note Growth factors（L1236–L1240）
        ──► §7.2 prop:pivoting-growth / §7.6 thm:ge-backward-error（兑现承诺）
本笔记 §3.2 eq:moment-equations / thm:spline-existence
        ──► §7.4 def:tridiagonal-system / ex:thomas-system（兑现承诺）
本笔记 §5.5 prop:normal-equation-conditioning（L2607）
        ──► §7.5 prop:qr-least-squares（兑现承诺）
本笔记 Ch10 §10.6 def:newton-system（L3160）
        ──► §7.3 LU/Cholesky 作为内层线性求解器（回指）
```

**横向链路**

```
§7.1 def:gaussian-elimination ──► prop:ge-operation-count
        │
        ├──► ex:ge-small-pivot（主元问题）
        ▼
§7.2 def:partial-pivoting ──► prop:pivoting-growth
        │                              │
        │                              ▼
        │                    §7.6 thm:ge-backward-error ──► cor:ge-backward-stable
        │                    （§7.2 只作前瞻）
        ▼
§7.3 def:lu-factorization（PA = LU）
        │
        ├──► prop:lu-solve（多右端项）
        ├──► def:cholesky-factorization ──► thm:cholesky-existence
        │                                      │
        │                                      ▼
        │                          prop:cholesky-operation-count
        └──► 带状矩阵/稀疏存储注记
                │
                ▼
§7.4 def:tridiagonal-system ──► def:thomas-algorithm ──► prop:thomas-operation-count
        │                                      │
        │                                      ▼
        │                          thm:thomas-stability（对角占优）
        ▼
   ex:thomas-system（样条/边值应用）

§7.5 def:qr-factorization ──► thm:qr-existence
        │
        ├──► Gram-Schmidt（CGS/MGS）
        ├──► def:householder-reflector ──► def:givens-rotation
        │
        └──► prop:qr-least-squares ──► cor:qr-condition-number
                │
                ▼
        ex:qr-least-squares / ex:qr-gram-schmidt

§7.6 prop:iterative-refinement ──► ex:hilbert-direct-solve
```

**向下兑现**

```
Ch8 == Jacobi and Gauss–Seidel Methods / == Successive Over-Relaxation / == Krylov Subspace Methods：
    §7.3 LU/Cholesky 作为预条件子与直接法对照；§7.5 正交化思想
Ch9 == Householder Reduction：§7.5 Householder 变换直接复用
Ch9 == The QR Algorithm：§7.5 QR 分解提供基础；§9.5 讨论迭代 QR 与位移
Ch10 §10.6：Newton 方程组每步线性系统由 §7.3 求解（已回指）
Ch12 == Shooting Methods / == Finite Difference Methods：三对角系统由 §7.4 求解
```

## 五、承诺追踪

| 类型 | 位置 | 内容 | 处理 |
|---|---|---|---|
| 兑现 | §2.5 L1239 | 增长因子与部分选主元后向稳定性细节归 Direct Methods | §7.2 `prop:pivoting-growth`、§7.6 `thm:ge-backward-error` |
| 兑现 | §3.2 L1929 | 三次样条三对角系统由 Thomas 算法求解 | §7.4 `def:thomas-algorithm` + `ex:thomas-system` |
| 兑现 | §5.5 L2607 | QR 分解用于最小二乘稳定求解 | §7.5 `prop:qr-least-squares` |
| 回指 | Ch10 L3160 | Newton 方程组每步用 LU/Cholesky 求解 | §7.3 开头或 `prop:lu-solve` 注记 |
| 埋下 | §7.5 `def:householder-reflector` | Householder 变换用于对称三对角化/Hessenberg 化 | Ch9 §9.4 写入时兑现 |
| 埋下 | §7.5 `def:qr-factorization` | QR 分解作为 QR 算法的基础 | Ch9 §9.5 写入时兑现 |
| 埋下 | §7.4 `def:thomas-algorithm` | 有限差分边值问题产生的三对角系统 | Ch12 写入时兑现 |
| 埋下 | §7.3 `def:lu-factorization` / `def:cholesky-factorization` | 预条件子与直接法/迭代法对比 | Ch8 写入时兑现 |
| 保留 | §2.3 `thm:fundamental-inequality`、`prop:linear-system-condition` | 已完整证明 | 本章只引用 |

## 六、证明策略表

| 定理/命题 | 证明策略 | 关键工具 |
|---|---|---|
| `<prop:ge-operation-count>` | 逐列统计乘除与加减次数，求和 $sum_(k=1)^(n-1)(n-k)^2$ 等 | 求和公式 |
| `<prop:pivoting-growth>` | 每步消去后新元素 $abs(a_(i j)^((k+1))) <= abs(a_(i j)^((k))) + abs(l_(i k)) abs(a_(k j)^((k)))$，且部分选主元 $abs(l_(i k)) <= 1$，归纳得 $rho <= 2^(n-1)$ | 归纳法、乘子界 |
| `<thm:cholesky-existence>` | 归纳：$a_(11) > 0$，取 $l_(11) = sqrt(a_(11))$，对 Schur 补重复；或由不选主元消去的正主元（Sylvester 判据） | `thm:positive-definite-conditions`、Schur 补 |
| `<prop:cholesky-operation-count>` | 统计 $L L^"T"$ 计算量：乘加约 $n^3/6$、开方 $n$ 次 | 三角求和 |
| `<prop:thomas-operation-count>` | 统计前代、回代与分解的常数次运算 | 直接计数 |
| `<thm:thomas-stability>` | 归纳证明 $abs(beta_i) >= abs(b_i) - abs(a_i) abs(c_(i-1))/abs(beta_(i-1)) > 0$，由对角占优 | 归纳、对角占优定义 |
| `<thm:qr-existence>` | Gram-Schmidt 构造 $Q$ 与 $R$；唯一性由 $R$ 对角元取正定符号 | `thm:gram-schmidt` |
| `<prop:qr-least-squares>` | $||A x - b||_2^2 = ||R x - Q_1^"T" b||_2^2 + ||Q_2^"T" b||_2^2$，最小化第一项；回代解 $R x = Q_1^"T" b$ | 正交不变性、分块 |
| `<cor:qr-condition-number>` | 正交矩阵保奇异值/2-范数 | `def:matrix-norm`、`prop:orthogonal-matrix-properties` |
| `<thm:ge-backward-error>` | 思路：将消去每一步写成初等矩阵乘，浮点误差视为每步引入 $O(u)$ 的相对扰动；回代同样处理；累积界含增长因子 $rho_n$；完整逐项估计从略 | `prop:fl-rounding-model`、`def:backward-error` |
| `<prop:iterative-refinement>` | 一次改进后误差由条件数与浮点精度控制；精确残量下 $\hat x + delta$ 的残量变为零，浮点误差使新残量为 $O(u ||A|| ||hat x||)$ | `def:residual`、`thm:fundamental-inequality` |

## 七、公式编号规划

| 标签 | 公式 | 说明 |
|---|---|---|
| `<eq:ge-multiplier>` | $l_(i k) = a_(i k)^((k)) / a_(k k)^((k))$ | 消去乘子 |
| `<eq:ge-update>` | $a_(i j)^((k+1)) = a_(i j)^((k)) - l_(i k) a_(k j)^((k))$ | 消去更新 |
| `<eq:ge-lu-relation>` | $A = L U$（消去与 LU 的关系） | 衔接 §7.3 |
| `<eq:partial-pivoting>` | $P A = L U$，$abs(l_(i k)) <= 1$ | 部分选主元 |
| `<eq:growth-factor>` | $rho = max_(i,j,k) abs(a_(i j)^((k))) / max_(i,j) abs(a_(i j))$ | 增长因子定义 |
| `<eq:lu-factorization>` | $A = L U$，$L$ 单位下三角 | LU 定义式 |
| `<eq:doolittle-formula>` | $u_(k j) = a_(k j) - sum_(m<k) l_(k m) u_(m j)$，$l_(i k) = (a_(i k) - sum_(m<k) l_(i m) u_(m k))/u_(k k)$ | Doolittle 递推 |
| `<eq:cholesky-factorization>` | $A = L L^"T"$ | Cholesky 定义式 |
| `<eq:cholesky-formula>` | $l_(j j) = sqrt(a_(j j) - sum_(k<j) l_(j k)^2)$，$l_(i j) = (a_(i j) - sum_(k<j) l_(i k) l_(j k))/l_(j j)$ | Cholesky 计算式 |
| `<eq:tridiagonal-system>` | $a_i x_(i-1) + b_i x_i + c_i x_(i+1) = d_i$ | 三对角系统 |
| `<eq:thomas-recursion>` | $beta_i = b_i - a_i c_(i-1)/beta_(i-1)$，$gamma_i = (d_i - a_i gamma_(i-1))/beta_i$ | 追赶法递推 |
| `<eq:qr-factorization>` | $A = Q R$ | QR 定义式 |
| `<eq:householder-matrix>` | $H = I - 2 v v^"T"/(v^"T" v)$ | Householder 反射 |
| `<eq:givens-rotation>` | $G = mat(c, s; -s, c)$ | Givens 旋转 |
| `<eq:iterative-refinement>` | $r = b - A hat(x)$，$A delta = r$，$hat(x) <- hat(x) + delta$ | 迭代改进 |

> 实际写入时可合并或精简到 14 个左右；`<eq:mgs>`、`<eq:householder-qr>` 视正文需要决定是否编号。

## 八、图片规划

| # | 文件名 | 标签 | 内容 | 布局 | 优先级 |
|---|---|---|---|---|---|
| 1 | `pivoting-small-pivot.svg` | `<fig:pivoting-small-pivot>` | 小主元系统 $mat(10^(-4), 1; 1, 1) mat(x_1; x_2) = mat(1; 2)$ 的消去对比：左图不选主元（$l=10^4$，三位有效数字下算出 $(0,1)$，误差 $approx 1$）；右图列主元交换两行（$abs(l)=10^(-4)$，算出 $(1.000,1.000)$，与精确解 $(1.0001,0.9999)$ 一致）。标注乘子、消去后系数与误差 | 1×2 | A |
| 2 | `householder-reflection.svg` | `<fig:householder-reflection>` | $\mathbb{R}^2$ 中向量 $x$ 关于超平面 $v^perp$ 的反射：画出 $x$、$v$、超平面虚线、$H x = plus.minus ||x||_2 e_1$ 与坐标轴，标注 $H = I - 2 v v^"T"/(v^"T" v)$ 与 $||H x||_2 = ||x||_2$ | 单面板 | B |

- 两张图分别放在 §7.2（或 §7.1 小主元例之后）与 §7.5；写作时用 `wiki/assets/null.svg` 复制为占位。
- 完成后在 `6.Mathématiques appliquées/Analyse Numérique/scripts/` 下写 `pivoting-small-pivot.py`、`householder-reflection.py`，`uv run` 生成 SVG，PNG 预览核验无重叠/越界。

## 九、教材对照

| 教材 | 对应内容 | 本章差异 |
|---|---|---|
| 李庆扬《数值分析》第 5 版第 5 章 | Gauss 消去、列主元、LU、Cholesky、追赶法、误差分析 | 增加带状/稀疏简讲、QR 分解与最小二乘（并入 §7.5），误差分析强调与 §2 框架对接 |
| Burden & Faires 第 10 版第 6 章 | 线性方程组直接法（Gauss、选主元、LU、特殊矩阵、误差分析） | 增加 QR/Givens 与最小二乘，把增长因子后向误差定理集中到 §7.6 |

## 十、写作顺序建议

1. 章首导言 + §7.1（消去/回代、运算量、小主元例）→ 编译验证
2. §7.2（选主元策略、增长因子、图占位）→ 编译验证
3. §7.3（LU、Doolittle/Crout、Cholesky、带状/稀疏注记）→ 编译验证
4. §7.4（三对角、Thomas、对角占优、样条例）→ 编译验证
5. §7.5（QR、Gram-Schmidt、Householder、Givens、最小二乘、图占位）→ 编译验证
6. §7.6（后向误差定理、迭代改进、Hilbert 算例）→ 编译验证
7. 生成两张图脚本与 SVG，替换占位并最终 `typst compile` 退出码 0

每节写完执行 `[_\^]([a-zA-Z]+)\(` 与 `§` 自查（正文不得出现 `§x.y`）。

## 十一、决策记录

| 决策点 | 选定方案 | 理由 |
|---|---|---|
| §7.3 带状/稀疏 | 简讲：带状 LU 保带宽 + 稀疏存储 CSR/CSC 与 fill-in 概念 | 蓝图有此要求，但不宜展开稀疏消去算法 |
| §7.6 误差深度 | 陈述 Wilkinson 后向误差定理 + 证明思路 + 迭代改进 + Hilbert 算例 | 完整逐项证明过于冗长，且 §2 已建立框架 |
| 配图 | 2 张：小主元失效对比 + Householder 反射几何 | 对应 §7.1/§7.2 与 §7.5 的核心直觉 |

## 十二、风险与写入时机

- 当前 `initial.typ` 中 Part III 的 Ch7–Ch9 均为占位一级标题（L2699–L2703），Ch10 已写入；若现在写入 Ch7，物理编号仍为 Chapter 7，与蓝图一致，无编号错位风险。
- §7.5 的 Householder 变换在 Ch9 §9.4 会被复用，标签命名要便于回链（`def:householder-reflector`、`eq:householder-matrix`）。
- §7.3 的 Cholesky 标签要便于 Ch8 预条件子回链。
- 写 §7.6 时不要重新推导 §2.3 的条件数界，只引用 `thm:fundamental-inequality` 与 `prop:linear-system-condition`。
