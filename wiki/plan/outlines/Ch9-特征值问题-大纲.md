# 第 9 章「Eigenvalue Problems // 特征值问题」写作大纲

> 状态：正文已按本大纲写入 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`。
> 两张配图已由 `6.Mathématiques appliquées/Analyse Numérique/scripts/` 下的脚本生成（`gershgorin-disks.svg`、`qr-convergence.svg`）。
> 任务类型：**A 类新章规划**（该章目前仅有蓝图注释 L247–L264，正文为占位一级标题 L3984）。
> 已确认决策（沿用蓝图）：6 节；对称特征值算法用正交相似（Jacobi 旋转 / Householder 三对角化 / 位移 QR），一般矩阵用 Hessenberg + 位移 QR，SVD 归约到对称特征问题；配 2 张图（Gershgorin 圆盘、QR 收敛对比）。

## 零、章节定位与核心洞察

**章节定位**：Part III 的收官章。Ch7 提供了 QR 分解、Householder 与 Givens 变换，Ch8 提供了谱半径判据、幂迭代式迭代与 Krylov 子空间；本章把二者结合起来计算特征值与特征向量，并给出 SVD、伪逆与低秩逼近。同时兑现 §2.3（特征值条件数）、§7.5（QR/Householder 供 Ch9 使用）与 §8.3（谱半径语言）三处前文伏笔。

**核心洞察**：**特征值问题的数值解法 = 用正交相似（对称）或相似变换（一般）把矩阵化到最简结构，再用迭代把特征值逐个分离出来**。对称矩阵有谱定理保证：特征值为实数、正交特征基、条件数为 1，因此 Jacobi 旋转、Householder 三对角化与位移 QR 都稳定且高效；一般矩阵先 Householder 化到 Hessenberg，再用位移 QR 迭代到 Schur 形；SVD 通过 $A^T A$ 与对称特征问题相连，但计算上采用双对角化避免条件数平方。

**与既有内容的边界（SRP）**：

| 已有内容 | 位置 | 本章处理方式 |
|---|---|---|
| 特征值/特征向量、特征多项式、相似、可对角化条件 | `Algèbre Linéaire`（`def:eigenvector-eigenvalue`、`thm:diagonalization-conditions` 等） | 只引用，不重讲代数存在性与可对角化理论 |
| Gershgorin 圆盘第一/第二定理 | `Algèbre Linéaire`（`thm:gerschgorin-1`、`thm:gerschgorin-2`） | §9.1 复述结论并注明出处，不重证；本章只补「如何用于数值估计」 |
| 实对称矩阵正交对角化（谱定理） | `Algèbre Linéaire`（`thm:symmetric-diagonalization`、`lem:symmetric-properties`） | §9.1/§9.3/§9.6 引用；本章讲数值算法 |
| 范数、谱半径与诱导范数 | 本笔记 §2.1（`def:spectral-radius`、`thm:spectral-radius-norm`、`prop:induced-norm-formulas`） | §9.1 谱半径界、§9.2 幂法收敛率 |
| 特征值条件数 $1/abs(y^T x)$ | 本笔记 §2.3 `#note(title: "Conditioning of eigenvalues")`（L1139–L1143） | §9.1 正式定义并证明扰动界；兑现 L1142 承诺 |
| QR 分解、Householder、Givens、MGS | 本笔记 §7.5（`def:qr-factorization`、`def:householder-reflector`、`def:givens-rotation`、`eq:mgs`、`thm:qr-existence`） | §9.3 用 Givens 旋转；§9.4 用 Householder；§9.5 用 QR；不重定义变换 |
| 三对角矩阵与 Thomas | 本笔记 §7.3.2（`def:tridiagonal-system`、`def:thomas-algorithm`） | §9.4/§9.5 三对角存储与位移 QR 的成本 |
| 定常迭代、谱半径判据、收敛率 | 本笔记 §8.2–8.3（`def:stationary-iteration`、`thm:stationary-iteration-convergence`、`prop:convergence-rate`） | §9.2 幂法视作定常迭代；收敛率用谱隙 |
| Krylov 子空间、Arnoldi | 本笔记 §8.4（`def:krylov-subspace`、`def:arnoldi-process`） | §9.2 注记幂法生成 Krylov 子空间；Arnoldi 的 Ritz 值改进幂法 |
| 正规方程条件数平方、QR 最小二乘 | 本笔记 §5.5 `prop:normal-equation-conditioning`、§7.5 `prop:qr-least-squares`、`cor:qr-condition-number` | §9.6 说明 SVD 计算避免形成 $A^T A$ |
| 条件数几何（单位圆→椭圆） | 本笔记 §2.3 `fig:conditioning-geometry` | §9.6 引用，不重复画椭圆图 |

**规模**：正文约 1000–1100 行，6 节，约 30 个新标签，2 张图，约 16 个编号公式。

## 一、结构方案

| 节 | 标题 | 预估行数 | 说明 |
|---|---|---|---|
| §9.1 | Eigenvalue Bounds and Sensitivity // 特征值的界与敏感性 | ~170 | Gershgorin 复述与应用、Rayleigh 商、谱半径界、特征值条件数与 Weyl 扰动界 |
| §9.2 | Power and Inverse Power Methods // 幂法与反幂法 | ~160 | 幂法、谱隙与收敛率、反幂法、原点平移、Rayleigh 商迭代注记 |
| §9.3 | Jacobi Method for Symmetric Matrices // 对称矩阵的 Jacobi 旋转法 | ~150 | Givens 旋转消去 $a_(p q)$、角度公式、收敛性、算例与并行性 |
| §9.4 | Householder Reduction // Householder 化简 | ~150 | Hessenberg 化、对称三对角化、成本、结构保持 |
| §9.5 | The QR Algorithm // QR 算法 | ~190 | 基本 QR 迭代、收敛定理、位移策略、Wilkinson 位移、隐式 QR 与降阶 |
| §9.6 | Singular Value Decomposition // 奇异值分解 | ~200 | SVD 存在唯一性、Eckart–Young、伪逆与最小二乘、Golub–Kahan 思想 |
| — | 章首导言 | ~30 | Part III 收官；「正交相似化约 + 迭代分离」主线 |

**组织主线**：先建立「先验界与敏感性」（§9.1），再按「从简单迭代到矩阵化约再到迭代 QR」递进：幂法/反幂法（§9.2）是最简单的迭代；Jacobi（§9.3）与 Householder（§9.4）是正交相似化约；QR 算法（§9.5）把化约与迭代结合；SVD（§9.6）回到对称特征问题并给出数据应用。

**节序决策**：保持蓝图顺序。§9.1 先给出敏感性语言（条件数、Weyl 界），使后续算法误差分析有依据；§9.3 Jacobi 与 §9.4 Householder 都是正交相似，先讲小规模直观的 Jacobi，再讲大规模常用的 Householder；§9.5 依赖 §7.5 QR 与 §9.4 Hessenberg 化。

## 二、组件频率预估

| 组件类型 | 数量 | 标签清单 |
|---|---|---|
| `#definition` | 12 | `<def:rayleigh-quotient>`, `<def:eigenvalue-condition-number>`, `<def:power-method>`, `<def:inverse-power-method>`, `<def:jacobi-rotation-method>`, `<def:hessenberg-reduction>`, `<def:qr-iteration>`, `<def:shifted-qr>`, `<def:wilkinson-shift>`, `<def:svd>`, `<def:pseudoinverse>`, `<def:hessenberg-form>`（或并入 `def:hessenberg-reduction`） |
| `#theorem` | 11 | `<thm:eigenvalue-perturbation>`, `<thm:weyl-perturbation>`, `<thm:power-convergence>`, `<thm:inverse-power-convergence>`, `<thm:jacobi-convergence>`, `<thm:hessenberg-reduction>`, `<thm:tridiagonal-reduction>`, `<thm:qr-convergence>`, `<thm:svd-existence>`, `<thm:eckart-young>`, `<thm:qr-shift-convergence>` |
| `#proposition` | 5 | `<prop:rayleigh-bounds>`, `<prop:jacobi-rotation-properties>`, `<prop:qr-iteration-properties>`, `<prop:pseudoinverse-least-squares>`, `<prop:singular-value-perturbation>` |
| `#corollary` | 1 | `<cor:eigenvalue-conditioning>` |
| `#example` | 6 | `<ex:eigenvalue-conditioning>`, `<ex:power-method>`, `<ex:inverse-power>`, `<ex:jacobi-2x2>`, `<ex:qr-iteration-2x2>`, `<ex:svd-2x2>` |
| `#note` / `#caution` | ~8 | Gershgorin 复述、位移选择与 Rayleigh 商迭代、Jacobi 并行/与 QR 对比、Householder vs Givens、隐式 QR/降阶、Golub–Kahan、奇异值条件数、Krylov/Ritz 联系 |
| `#figure` | 2 | `<fig:gershgorin-disks>`, `<fig:qr-convergence>` |
| `#tex-table` | 1 | 特征值算法对照表（幂法、反幂法、Jacobi、Householder+QR、SVD） |

## 三、各节知识点、组件与标签

### §9.1 Eigenvalue Bounds and Sensitivity // 特征值的界与敏感性

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 引言：特征值是矩阵元素的光滑但非线性函数；先验界与条件数是算法之前的问题 | 普通 prose | 回链 §2.3 L1139 特征值条件数注记 |
| Gershgorin 圆盘定理（第一、第二）复述 | `#note(title: "Gershgorin disks, recalled")` + `eq:gershgorin-disks` | 引用 *Algèbre Linéaire*（`thm:gerschgorin-1/2`），**不重证**；给一个应用：对称矩阵的 Gershgorin 区间给出实特征值范围 |
| 对称矩阵 Rayleigh 商与特征值变分界：$lambda_min <= (x^T A x)/(x^T x) <= lambda_max$ | `#definition` `<def:rayleigh-quotient>` + `#proposition` `<prop:rayleigh-bounds>` | 证明：`thm:symmetric-diagonalization` 展开 $x = sum c_i v_i$；为 §9.2 幂法、§9.5 位移提供语言 |
| 谱半径界与迹/行列式约束：$rho(A) <= ||A||$（任意诱导范数），对称时 $rho(A)=||A||_2$；$sum lambda_i = "tr" A$，$prod lambda_i = "det" A$ | 普通 prose + 回链 | 引用 §2.1 `thm:spectral-radius-norm`、`prop:induced-norm-formulas`；Algèbre Linéaire 迹/行列式 |
| 特征值条件数定义 $kappa(lambda) = 1/abs(y^T x)$（左右特征向量归一化） | `#definition` `<def:eigenvalue-condition-number>` + `eq:eigenvalue-condition-number` | 兑现 §2.3 L1142 承诺；对称/正规矩阵 $kappa=1$ |
| 简单特征值的一阶扰动：$delta lambda = (y^T E x)/(y^T x) + O(||E||^2)$，$abs(delta lambda) <= kappa(lambda) ||E||_2 + O(||E||^2)$ | `#theorem` `<thm:eigenvalue-perturbation>` | 证明：扰动特征方程两边与 $y$ 内积；$y^T x != 0$ 保证局部唯一特征值 |
| 对称矩阵 Weyl 扰动界：$abs(lambda_i(A+E) - lambda_i(A)) <= ||E||_2$ | `#theorem` `<thm:weyl-perturbation>` | 证明思路：Rayleigh 商极值 + 交换 $A, A+E$；中间特征值用 Courant–Fischer 或降阶 |
| 推论：对称矩阵特征值条件数为 1；非对称矩阵可能极病态 | `#corollary` `<cor:eigenvalue-conditioning>` + `#example` `<ex:eigenvalue-conditioning>` | 例 $A=mat(1,100;0,2)$，$E$ 只改 $a_(21)$ 为 $epsilon$，$kappa approx 100$，$delta lambda approx 100 epsilon$ |
| 图：Gershgorin 圆盘与特征值 | `#figure` `<fig:gershgorin-disks>` | 见第八节 |

### §9.2 Power and Inverse Power Methods // 幂法与反幂法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 幂法：$w^((k+1))=A v^((k))$，$v^((k+1))=w^((k+1))/||w^((k+1))||$；Rayleigh 商估计 $mu_k=(v^((k)))^T A v^((k))$ | `#definition` `<def:power-method>` + `eq:power-iteration`、`eq:rayleigh-estimate` | 回链 §8.2 定常迭代、§8.4 Krylov 子空间；每步一次矩阵-向量乘 |
| 幂法收敛定理：$abs(lambda_1) > abs(lambda_2) >= dots.c$ 且初值在 $x_1$ 方向分量非零，则 $v^((k)) -> plus.minus x_1/||x_1||$、$mu_k -> lambda_1$，收敛率 $abs(lambda_2 slash lambda_1)^k$ | `#theorem` `<thm:power-convergence>` | 证明：对角化 $A = X Lambda X^(-1)$，展开 $A^k v^((0))$；谱隙 $abs(lambda_1)-abs(lambda_2)$ 控制速度 |
| 算例：幂法求 $mat(4,1;1,3)$ 的主特征值 | `#example` `<ex:power-method>` | 特征值 $(7 plus.minus sqrt(5)) slash 2 approx 4.618, 2.382$，比率 $approx 0.516$ |
| 反幂法：对 $A^(-1)$ 用幂法，或解 $(A - sigma I) w^((k+1)) = v^((k))$；原点平移 $sigma$ 使目标特征值离 $sigma$ 最近 | `#definition` `<def:inverse-power-method>` + `eq:inverse-iteration` | 每步用 §7.3 LU 分解求解；$sigma=0$ 求最小模特征值；$sigma$ 接近 $lambda_j$ 时快速收敛到该特征向量 |
| 反幂法收敛定理：若 $abs(lambda_j - sigma) < abs(lambda_i - sigma)$（$i != j$），则收敛到 $lambda_j$ 的特征向量，率 $max_(i != j) abs(lambda_j - sigma)/abs(lambda_i - sigma)$ | `#theorem` `<thm:inverse-power-convergence>` | 证明：对 $B = (A - sigma I)^(-1)$ 应用 `thm:power-convergence` |
| 算例：反幂法求 $mat(4,1;1,3)$ 的较小特征值 | `#example` `<ex:inverse-power>` | 取 $sigma=2.4$ 靠近 $2.382$ |
| 位移选择、Rayleigh 商迭代（$sigma_k=mu_k$，对称时三次收敛）与谱隙 | `#note(title: "Choosing the shift")` | 回链 §9.1 Rayleigh 商；不展开完整证明 |
| 与 Krylov 子空间的关系：幂法生成 $K_k(A, v^((0)))$，Arnoldi/Lanczos 的 Ritz 值加速 | `#note(title: "Power iteration and Krylov subspaces")` | 回链 §8.4 `def:krylov-subspace`、`def:arnoldi-process` |

### §9.3 Jacobi Method for Symmetric Matrices // 对称矩阵的 Jacobi 旋转法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 基本思想：用 Givens 旋转 $J(p,q,theta)$ 做正交相似 $A <- J^T A J$，每次消去一个非对角元 $a_(p q)$ | `#definition` `<def:jacobi-rotation-method>` + `eq:jacobi-angle`、`eq:jacobi-update` | 回链 §7.5 `def:givens-rotation`；正交相似保持对称性与特征值 |
| 旋转角公式：$tan 2 theta = 2 a_(p q)/(a_(q q) - a_(p p))$；稳定计算 $t = "sign"(tau)/(abs(tau) + sqrt(1 + tau^2))$，$tau = (a_(q q)-a_(p p))/(2 a_(p q))$ | 普通 prose + `eq:jacobi-angle` | 回链 §7.5 Givens 旋转的 $c,s$ 公式 |
| 单次旋转性质：$a_(p q)'=0$，对称性与 Frobenius 范数不变，非对角平方和减少 $2 a_(p q)^2$ | `#proposition` `<prop:jacobi-rotation-properties>` | 证明：正交相似保持 Frobenius 范数；对角元平方和增加 $2 a_(p q)^2$ |
| 收敛定理：每步选最大 $abs(a_(p q))$ 时，非对角平方和按因子 $1 - 2/N$（$N=n(n-1)/2$）几何下降，故收敛到对角矩阵 | `#theorem` `<thm:jacobi-convergence>` | 证明：$S <= N a_(p q)^2$，$S' = S - 2 a_(p q)^2 <= S(1-2/N)$ |
| 算例：$2 times 2$ 对称矩阵一次旋转即对角化 | `#example` `<ex:jacobi-2x2>` | $A=mat(4,1;1,3)$，$theta approx -31.72 degree$，对角元 $approx 4.618, 2.382$ |
| 循环 Jacobi、并行 Jacobi、与 QR 的比较 | `#note(title: "Cyclic and parallel Jacobi")` | 循环扫描也收敛；并行配对旋转；Jacobi 简单、高精度、适合小中型；QR 适合大型 |
| 算例/应用：对称矩阵特征值（不展开大矩阵） | — | 可与 §9.4/§9.5 对比 |

### §9.4 Householder Reduction // Householder 化简

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| Hessenberg 形式定义（次对角线以下为零） | `#definition` `<def:hessenberg-form>` + `eq:hessenberg-form` | 回链 §7.3.2 三对角作为对称特例 |
| Householder 相似化约：$k=1,dots.c,n-2$ 选 $H_k$ 消去第 $k$ 列次对角线以下元素，$A <- H_k A H_k$ | `#definition` `<def:hessenberg-reduction>` + `eq:hessenberg-similarity` | 回链 §7.5 `def:householder-reflector`、`eq:householder-matrix`；$H_k$ 对称正交 |
| Hessenberg 化存在定理：任意 $n times n$ 矩阵正交相似于上 Hessenberg 矩阵；成本约 $10/3 n^3$ | `#theorem` `<thm:hessenberg-reduction>` | 证明：归纳构造 Householder 反射；正交相似保特征值 |
| 对称三对角化：对称矩阵经 Householder 相似化为对称三对角矩阵；成本约 $4/3 n^3$ | `#theorem` `<thm:tridiagonal-reduction>` | 证明：对称性保持；只需处理下三角；结构为 `def:tridiagonal-system` |
| 算例：$3 times 3$ 对称矩阵一次反射三对角化 | `#example` `<ex:householder-tridiagonalization>` | 给出具体 $v$、$H$ 与 $H A H$ |
| Householder 与 Givens 的取舍、稀疏/带状结构 | `#note(title: "Householder versus Givens")` | 回链 §7.5；Householder 适合稠密；Givens 适合稀疏/并行 |
| 与 QR 算法的衔接 | 普通 prose | Hessenberg/三对角形式在 QR 迭代中保持；每步成本从 $O(n^3)$ 降到 $O(n^2)$/$O(n)$ |

### §9.5 The QR Algorithm // QR 算法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 基本 QR 迭代：$A_k = Q_k R_k$，$A_(k+1) = R_k Q_k = Q_k^T A_k Q_k$ | `#definition` `<def:qr-iteration>` + `eq:qr-iteration` | 回链 §7.5 `def:qr-factorization`、`thm:qr-existence`；正交相似保特征值 |
| 基本性质：$A_(k+1)$ 与 $A_k$ 正交相似；$A_k = (Q_0 dots.c Q_(k-1))^T A (Q_0 dots.c Q_(k-1))$；对称时保持对称 | `#proposition` `<prop:qr-iteration-properties>` | 证明：直接代入；与幂法/子空间迭代的联系 |
| 收敛定理：特征值模互异且特征向量矩阵顺序主子式非零时，$A_k ->$ 上三角（对角元为特征值）；对称时 $->$ 对角；收敛率由 $abs(lambda_(i+1)/lambda_i)$ 控制 | `#theorem` `<thm:qr-convergence>` | 证明思路：QR 迭代 = 子空间迭代/幂法同时作用；用 QR 分解 $A^k$ 与特征向量矩阵联系；不展开完整收敛证明 |
| 位移 QR：$A_k - mu_k I = Q_k R_k$，$A_(k+1) = R_k Q_k + mu_k I$ | `#definition` `<def:shifted-qr>` + `eq:shifted-qr` | 回链 §9.1 Rayleigh 商；加速收敛 |
| Wilkinson 位移：取尾部 $2 times 2$ 块靠近 $a_(n n)^((k))$ 的特征值 | `#definition` `<def:wilkinson-shift>` | 对称三对角上效果最好 |
| 位移 QR 收敛：对称三对角矩阵 + Wilkinson 位移时超线性/二次收敛；降阶（deflation） | `#theorem` `<thm:qr-shift-convergence>` | 证明思路：尾部 $2 times 2$ 特征值逼近，次对角元平方级减小；只给思路 |
| 隐式 QR 与降阶流程：Givens 旋转做 bulge chasing，保持 Hessenberg/三对角形式；$abs(a_(i+1,i)) <= u ||A||$ 时置零降阶 | `#note(title: "Implicit QR and deflation")` | 回链 §7.5 Givens；不展开完整隐式算法证明 |
| 算例：$2 times 2$ 对称矩阵的 QR 迭代 | `#example` `<ex:qr-iteration-2x2>` | $A=mat(4,1;1,3)$ 迭代到对角 $approx 4.618, 2.382$ |
| 图：无位移与位移 QR 的次对角元收敛对比 | `#figure` `<fig:qr-convergence>` | 见第八节 |

### §9.6 Singular Value Decomposition // 奇异值分解

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| SVD 定义：$A = U Sigma V^"T"$，$U, V$ 正交，$Sigma$ 对角非负降序 | `#definition` `<def:svd>` + `eq:svd` | 回链 §2.3 `fig:conditioning-geometry`；$\sigma_i = \sqrt(\lambda_i(A^T A))$ |
| 存在唯一性：任意矩阵存在 SVD；奇异值唯一，奇异向量在重奇异值子空间内可旋转 | `#theorem` `<thm:svd-existence>` | 证明：对 $A^T A$ 用 `thm:symmetric-diagonalization`；$v_i$ 取特征向量，$u_i = A v_i/\sigma_i$ 并补全正交基 |
| 与对称特征问题的联系：$A^T A = V Sigma^2 V^T$，$A A^T = U Sigma^2 U^T$；对称矩阵的奇异值 = 特征值绝对值；奇异值为分块矩阵 $mat(0,A;A^T,0)$ 的特征值 | 普通 prose + 回链 | 回链 `thm:symmetric-diagonalization`、`prop:induced-norm-formulas`；不重复证明 |
| Eckart–Young 定理：秩 $k$ 截断 SVD 是最佳 2-范数/Frobenius 范数秩 $k$ 逼近，误差为 $\sigma_(k+1)$ | `#theorem` `<thm:eckart-young>` | 证明：2-范数用维数/零空间论证；Frobenius 范数由 $\sum \sigma_i^2$ |
| 奇异值扰动界：$abs(sigma_i(A+E) - sigma_i(A)) <= ||E||_2$ | `#proposition` `<prop:singular-value-perturbation>` | 证明：Weyl 界应用于分块对称矩阵或 $A^T A$（注意平方根 Lipschitz） |
| 伪逆定义 $A^+ = V Sigma^+ U^"T"$ 与最小二乘性质 | `#definition` `<def:pseudoinverse>` + `eq:pseudoinverse`；`#proposition` `<prop:pseudoinverse-least-squares>` | 回链 §7.5 `prop:qr-least-squares`、`cor:qr-condition-number`；$A^+ b$ 是 min-norm 最小二乘解 |
| 算例：$2 times 2$ 矩阵 SVD | `#example` `<ex:svd-2x2>` | $A=mat(3,0;4,5)$，$\sigma=3 sqrt(5), sqrt(5)$，显式 $U, V, Sigma$ |
| Golub–Kahan 双对角化与 QR 迭代求奇异值 | `#note(title: "Golub–Kahan bidiagonalization")` | 避免形成 $A^T A$（条件数平方，回链 §5.5）；Householder 左右交替化双对角，再隐式 QR；不展开完整证明 |
| 条件数与低秩逼近应用 | `#note(title: "Conditioning of singular values")` + 章末 prose | 奇异值良态；低秩逼近/压缩/PCA 简提；与 `prop:normal-equation-conditioning` 对比 |

## 四、逻辑链路图

**向上依赖**

```
Algèbre Linéaire def:eigenvector-eigenvalue / thm:diagonalization-conditions
        ──► 本章特征值存在性与可对角化（只引用）
Algèbre Linéaire thm:gerschgorin-1/2 ──► §9.1 Gershgorin 复述（不重证）
Algèbre Linéaire thm:symmetric-diagonalization ──► §9.1 Rayleigh 商 / §9.3 / §9.6 SVD 存在性
本笔记 §2.1 def:spectral-radius + thm:spectral-radius-norm + prop:induced-norm-formulas
        ──► §9.1 谱半径界 / §9.2 幂法收敛率
本笔记 §2.3 note Conditioning of eigenvalues（L1139–L1143）
        ──► §9.1 def:eigenvalue-condition-number / thm:eigenvalue-perturbation（兑现 L1142）
本笔记 §7.3.2 def:tridiagonal-system / def:thomas-algorithm
        ──► §9.4 thm:tridiagonal-reduction / §9.5 三对角位移 QR
本笔记 §7.5 def:qr-factorization + thm:qr-existence + def:householder-reflector + def:givens-rotation + eq:mgs
        ──► §9.3 Jacobi 旋转 / §9.4 Householder 化约 / §9.5 QR 算法 / §9.6 双对角化
本笔记 §8.3 thm:stationary-iteration-convergence + prop:convergence-rate
        ──► §9.2 幂法作为定常迭代的收敛分析
本笔记 §8.4 def:krylov-subspace + def:arnoldi-process
        ──► §9.2 注记（幂法生成 Krylov 子空间、Ritz 值）
本笔记 §5.5 prop:normal-equation-conditioning + §7.5 prop:qr-least-squares
        ──► §9.6 避免 A^T A 的条件数平方 / 伪逆最小二乘
```

**横向链路**

```
§9.1 def:rayleigh-quotient ──► prop:rayleigh-bounds ──► §9.2 幂法估计 / §9.5 位移
        │
        ├──► def:eigenvalue-condition-number ──► thm:eigenvalue-perturbation
        │         └──► cor:eigenvalue-conditioning ──► ex:eigenvalue-conditioning
        ├──► thm:weyl-perturbation ──► §9.6 prop:singular-value-perturbation
        └──► fig:gershgorin-disks

§9.2 def:power-method ──► thm:power-convergence ──► ex:power-method
        │
        └──► def:inverse-power-method ──► thm:inverse-power-convergence ──► ex:inverse-power
                  │
                  └──► §9.5 def:shifted-qr（位移思想）

§9.3 def:jacobi-rotation-method ──► prop:jacobi-rotation-properties
        └──► thm:jacobi-convergence ──► ex:jacobi-2x2

§9.4 def:hessenberg-form ──► def:hessenberg-reduction ──► thm:hessenberg-reduction
        │
        └──► thm:tridiagonal-reduction ──► ex:householder-tridiagonalization

§9.5 def:qr-iteration ──► prop:qr-iteration-properties ──► thm:qr-convergence
        │
        └──► def:shifted-qr ──► def:wilkinson-shift ──► thm:qr-shift-convergence
                  │
                  └──► fig:qr-convergence

§9.6 def:svd ──► thm:svd-existence ──► thm:eckart-young
        ├──► def:pseudoinverse ──► prop:pseudoinverse-least-squares
        └──► ex:svd-2x2
```

**向下兑现**

```
Part IV Ch10–Ch12：线性代数基础设施（Hessenberg/QR/SVD 思想）为 ODE 离散与边值问题提供工具
其他笔记（Optimisation Convexe、Statistiques、Analyse Harmonique 等）可引用 SVD/谱分解/条件数
本章为 Part III 收束：与 Ch7（分解）、Ch8（迭代）形成「分解 + 迭代」的统一数值线性代数
```

## 五、承诺追踪

| 类型 | 位置 | 内容 | 处理 |
|---|---|---|---|
| 兑现 | §2.3 L1142 | 对称特征值算法比非对称稳定；条件数 $1/abs(y^T x)$ | §9.1 `def:eigenvalue-condition-number`、`thm:eigenvalue-perturbation`、`cor:eigenvalue-conditioning` |
| 兑现 | §7.5 L3136–L3154 | Householder 变换用于 Ch9 三对角化/Hessenberg 化 | §9.4 `thm:hessenberg-reduction`、`thm:tridiagonal-reduction` |
| 兑现 | §7.5 L3107–L3120 | QR 分解为 Ch9 QR 算法提供工具 | §9.5 `def:qr-iteration` |
| 兑现 | §8.3 L3322–L3324 / §8.4 L3907–L3911 | 谱半径判据、Arnoldi 为特征值方法提供语言 | §9.2 幂法收敛率、§9.5 QR 迭代 |
| 兑现 | §5.5 L2547–L2557 | 正规方程条件数平方；QR 稳定 | §9.6 `note Golub–Kahan` 避免 $A^T A$ |
| 埋下 | §9.6 `def:pseudoinverse` | 最小二乘/低秩逼近/数据压缩 | 其他笔记（Optimisation Convexe 等）可引用 |
| 保留 | *Algèbre Linéaire* `thm:gerschgorin-1/2`、`thm:symmetric-diagonalization` | 已有证明 | 本章只复述/引用，不重证 |

## 六、证明策略表

| 定理/命题 | 证明策略 | 关键工具 |
|---|---|---|
| `<prop:rayleigh-bounds>` | 谱分解 $x = sum c_i v_i$，$R(x) = (sum lambda_i c_i^2)/(sum c_i^2)$，加权平均介于 $lambda_min, lambda_max$ 之间 | `thm:symmetric-diagonalization` |
| `<thm:eigenvalue-perturbation>` | 设 $A x = lambda x$，$y^T A = lambda y^T$；对 $A+E$ 特征值 $mu$ 展开 $(A+E)(x+u)=mu(x+u)$ 并与 $y$ 内积，保留一阶项得 $mu-lambda = y^T E x / y^T x + O(||E||^2)$ | 左右特征向量、归一化 |
| `<thm:weyl-perturbation>` | 最大/最小特征值：Rayleigh 商 $lambda_max(A+E) <= lambda_max(A)+||E||_2$，交换 $A,A+E$ 得反向；中间特征值用 Courant–Fischer 或降阶 | Rayleigh 商、`thm:symmetric-diagonalization` |
| `<thm:power-convergence>` | $A^k v^((0)) = sum c_i lambda_i^k x_i$，提出 $lambda_1^k$；$abs(lambda_i/lambda_1)^k -> 0$；Rayleigh 商取极限 | 特征分解、谱隙 |
| `<thm:inverse-power-convergence>` | 对 $B=(A-sigma I)^(-1)$ 应用 `thm:power-convergence`；最大模特征值为 $(lambda_j-sigma)^(-1)$ | 相似变换、谱隙 |
| `<prop:jacobi-rotation-properties>` | $J$ 正交 ⇒ $J^T A J$ 与 $A$ 正交相似；Frobenius 范数不变；对角元平方和增加 $2a_(p q)^2$，非对角平方和减少同量 | 正交相似、Frobenius 范数 |
| `<thm:jacobi-convergence>` | 设 $S=sum_(p<q) a_(p q)^2$，选最大 $abs(a_(p q))$ 则 $S <= N a_(p q)^2$；旋转后 $S'=S-2a_(p q)^2 <= S(1-2/N)$；单调有界收敛到 0 | 极值选择、几何级数 |
| `<thm:hessenberg-reduction>` | 归纳：第 $k$ 步用 Householder 反射消去第 $k$ 列次对角线以下；反射作用于行列两侧保持相似；$n-2$ 步后得到 Hessenberg | `def:householder-reflector`、归纳 |
| `<thm:tridiagonal-reduction>` | 同上，对称性保持，消去后得到对称三对角；每步只作用于下三角一半 | 对称性、Householder |
| `<thm:qr-convergence>` | QR 迭代与 $A^k$ 的 QR 分解联系：$A^k = Q_k R_k$（乘积形式），由特征分解 $A = X Lambda X^(-1)$ 和 $X$ 的 QR 分解分析 $Q_k$；下三角元按 $abs(lambda_(i+1)/lambda_i)^k$ 消失 | QR 分解、特征分解、子空间迭代 |
| `<thm:qr-shift-convergence>` | 尾部 $2 times 2$ 块特征值逼近 $lambda_n$；位移后次对角元满足二次型收缩 $abs(a_(n,n-1)^((k+1))) <= C abs(a_(n,n-1)^((k)))^2$ | 位移选择、局部展开 |
| `<thm:svd-existence>` | 对 $A^T A$ 用 `thm:symmetric-diagonalization` 得 $V, Sigma^2$；对 $sigma_i>0$ 定义 $u_i=A v_i/sigma_i$，验证正交并补全 $U$ | 谱定理、正交基扩充 |
| `<thm:eckart-young>` | 2-范数：取 $x in "null"(B) intersect "span"{v_1,...,v_(k+1)}$，$||x||=1$，则 $||A-B||_2 >= ||A x|| >= sigma_(k+1)$；Frobenius 范数用奇异值平方和 | 秩-零化度、SVD |
| `<prop:singular-value-perturbation>` | 对分块对称矩阵 $mat(0,A;A^T,0)$ 应用 Weyl 界，特征值为 $plus.minus sigma_i$ | `thm:weyl-perturbation` |
| `<prop:pseudoinverse-least-squares>` | $A x - b$ 在 $V$ 的正交分解；$A^+ b$ 在 `range`($A^T$) 中且满足正规方程 $A^T A x = A^T b$ | SVD、正交投影 |
| `<prop:qr-iteration-properties>` | 直接由 $A_(k+1)=Q_k^T A_k Q_k$ 归纳；乘积 $Q_0 dots.c Q_(k-1)$ 与 $A^k$ 的 QR 关系 | 正交相似、QR 分解 |

## 七、公式编号规划

| 标签 | 公式 | 说明 |
|---|---|---|
| `<eq:gershgorin-disks>` | $abs(z - a_(i i)) <= sum_(j != i) abs(a_(i j))$ | Gershgorin 圆盘（复述） |
| `<eq:eigenvalue-condition-number>` | $kappa(lambda) = 1/abs(y^"T" x)$ | 特征值条件数 |
| `<eq:power-iteration>` | $v^((k+1)) = (A v^((k)))/(||A v^((k))||)$ | 幂法 |
| `<eq:rayleigh-estimate>` | $mu_k = (v^((k)))^"T" A v^((k))$ | Rayleigh 商估计 |
| `<eq:inverse-iteration>` | $(A - sigma I) w^((k+1)) = v^((k))$，$v^((k+1)) = w^((k+1))/||w^((k+1))||$ | 反幂法 |
| `<eq:jacobi-angle>` | $tan 2 theta = (2 a_(p q))/(a_(q q) - a_(p p))$ | Jacobi 旋转角 |
| `<eq:jacobi-update>` | $A' = J^"T" A J$，$V' = V J$ | Jacobi 更新 |
| `<eq:hessenberg-form>` | $a_(i j) = 0$ for $i > j + 1$ | Hessenberg 形式 |
| `<eq:hessenberg-similarity>` | $A <- H_k A H_k$ | Householder 相似化约 |
| `<eq:qr-iteration>` | $A_k = Q_k R_k$，$A_(k+1) = R_k Q_k$ | 基本 QR 迭代 |
| `<eq:shifted-qr>` | $A_k - mu_k I = Q_k R_k$，$A_(k+1) = R_k Q_k + mu_k I$ | 位移 QR |
| `<eq:svd>` | $A = U Sigma V^"T"$ | SVD 定义 |
| `<eq:pseudoinverse>` | $A^+ = V Sigma^+ U^"T"$ | 伪逆 |
| `<eq:eigenvalue-perturbation>` | $mu - lambda = (y^"T" E x)/(y^"T" x) + O(||E||^2)$ | 特征值一阶扰动 |

## 八、图片规划

| # | 文件名 | 标签 | 内容 | 布局 | 优先级 |
|---|---|---|---|---|---|
| 1 | `gershgorin-disks.svg` | `<fig:gershgorin-disks>` | 复平面上 4 个 Gershgorin 圆盘（中心 $2,2,-1,-1$，半径 $0.6,0.4,0.5,0.6$）与矩阵特征值（两个右侧复共轭、两个左侧复共轭）；展示两个连通区域各含两个圆盘且各含两个特征值（第二定理） | 单面板 | B |
| 2 | `qr-convergence.svg` | `<fig:qr-convergence>` | 对 $n=6$ 的对称三对角矩阵，无位移 QR 与 Wilkinson 位移 QR 的 $log_10$ 次对角元范数随迭代变化；展示无位移线性收敛与位移二次收敛 | 单面板（双曲线） | A |

- 图 1 放 §9.1；图 2 放 §9.5。
- 写作时用 `wiki/assets/null.svg` 占位；完成后写 `scripts/gershgorin-disks.py`、`scripts/qr-convergence.py`，`uv run` 生成 SVG，PNG 预览核验。

## 九、教材对照

| 教材 | 对应内容 | 本章差异 |
|---|---|---|
| 李庆扬《数值分析》第 5 版第 8 章 | 特征值界、幂法/反幂法、Jacobi 旋转、Householder、QR 算法、SVD | 增加敏感性与 Weyl 扰动界、Eckart–Young、伪逆；引用 *Algèbre Linéaire* 的 Gershgorin 与谱定理 |
| Burden & Faires 第 10 版第 9 章 | 幂法、反幂法、Householder、QR 算法、SVD | 增加 Gershgorin 应用、Jacobi 旋转法、特征值条件数与低秩逼近 |

## 十、写作顺序建议

1. 章首导言 + §9.1（Gershgorin 复述、Rayleigh 商、条件数、扰动界、图占位）→ 编译验证
2. §9.2（幂法、反幂法、收敛定理、算例、注记）→ 编译验证
3. §9.3（Jacobi 旋转、性质、收敛、算例）→ 编译验证
4. §9.4（Hessenberg 形式、Householder 化约、三对角化、算例）→ 编译验证
5. §9.5（基本 QR、收敛、位移、Wilkinson、隐式 QR、图占位）→ 编译验证
6. §9.6（SVD、Eckart–Young、伪逆、Golub–Kahan 注记）→ 编译验证
7. 生成两张图脚本与 SVG，替换占位并最终 `typst compile` 退出码 0

每节写完执行 `[_\^]([a-zA-Z]+)\(` 与 `§` 自查（正文不得出现 `§x.y`）。

## 十一、决策记录

| 决策点 | 选定方案 | 理由 |
|---|---|---|
| Gershgorin 定理 | 复述并引用 *Algèbre Linéaire*，不重证 | 避免与已有笔记重复；SRP |
| §9.5 位移收敛 | 陈述 Wilkinson 位移的二次收敛并给证明思路，不展开隐式 QR 完整证明 | 篇幅与难度平衡；隐式 QR 只讲流程 |
| 配图 | 2 张：Gershgorin 圆盘、QR 收敛对比 | 分别对应 §9.1 与 §9.5 的核心直觉 |

## 十二、风险与写入时机

- 当前 `initial.typ` 中 Ch9 为占位一级标题（L3984），其后紧接 Part IV 与 Ch10；现在写入 Ch9 不会造成编号错位。
- Gershgorin 定理不能在本笔记内 `#link` 到 *Algèbre Linéaire*（跨文件标签不可见），只能按名称引用；不要创建同名标签。
- 注意 Typst 数学中的 `"T"` 引号成对、`B_("GS")` 类多字母下标加引号、`/` 或 `slash` 的用法；写完逐节编译。
- 图 1 的 Gershgorin 圆盘需按矩阵实际特征值验证落点；图 2 需验证无位移/位移 QR 的收敛曲线与理论一致。
