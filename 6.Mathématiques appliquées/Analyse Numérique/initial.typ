#import "../../TypstTemplate/math-notes.typ": *

#set document(
  title: "Analyse Numérique",
  author: "Violet",
  date: datetime.today(),
)

#show: apply-style

// --------------------------------------------------------------------------
// Cover + Outline
// --------------------------------------------------------------------------

#make-cover(
  "Analyse Numérique",
  "Violet",
  subtitle: "A notebook for numerical analysis",
  institute: "Notiz Mathematiques",
  date: datetime.today().display(),
  version: "v0.2.0",
  extra-info: "This is a notebook for numerical analysis.",
)

#make-outline(depth: 2, title: "Contents")

// ==========================================================================
// 目录蓝图 (Planned Outline)
// ==========================================================================
// 主线：误差与稳定性奠基 → 函数逼近与数值微积分 → 数值线性代数
//       → 非线性方程与常微分方程数值解
// 共 4 Part、12 Chapter、64 Section。
//
// 职责边界：
//   - 范数、内积空间、Banach/Hilbert 空间的一般理论 → Analyse Fonctionnelle
//     （交叉引用；本笔记 §2.1 仅建立有限维向量/矩阵范数、诱导范数与谱半径
//      这些数值代数自用的度量工具）
//   - Lebesgue 积分与 L² 空间 → Analyse Réelle（交叉引用）
//   - 线性方程组的代数理论（秩、Cramer 法则、解结构）、Jordan 标准形、
//     内积空间的正交性 → Algèbre Linéaire（交叉引用；本笔记仅负责数值算法
//     与误差分析）
//   - ODE 解析理论（存在唯一性、线性系统、Sturm–Liouville 谱论、边值问题
//     的存在性理论）→ Équation Différentielle Ordinaire（交叉引用；本笔记
//     仅负责数值解法）
//   - Fourier 级数、Fourier 变换与 FFT 快速算法 → Analyse Harmonique
//     （交叉引用；本笔记 §5.6 仅从三角插值与 DFT 的逼近角度讨论）
//   - 正交多项式与特殊函数的一般理论 → Analyse Harmonique（本笔记 §5.4 仅
//     包含数值所需部分：三项递推、零点分布与 Gauss 求积节点）
//   - PDE 数值方法（有限差分/有限元及其稳定性与收敛性理论）→ Équations aux
//     Dérivées Partielles 已有专章 Numerical Methods for PDEs（本笔记不设
//     对应 Section，仅在 Part IV 注释中交叉引用）
//
// 设计决策：
//   - Ch 2 独立成章：两本基线教材均无对应章（内容散落在绪论与直接法误差
//     分析中），集中为统一的精度评判框架供全文复用
//   - 有限维矩阵范数与谱半径（§2.1）留在本笔记：条件数（§2.4）、迭代法收敛
//     判据 ρ(B) < 1（§8.3）、扰动界（§7.4）均以其为语言；一般赋范空间理论
//     仍交由 Analyse Fonctionnelle
//   - 收敛阶（§2.2）前移至 Part I：Richardson 外推（§6.4）、迭代法收敛速度
//     （§8.2–8.3）、RK 阶与相容性（§11.2、§11.5）均需此概念，留在第 10 章
//     会造成大量前向引用
//   - QR 分解（§7.5）作为扩展：使离散最小二乘（§5.5）有稳定的
//     数值实现，同时为 QR 算法（§9.5）提供分解工具
//   - Hermite 插值归入 Ch 3（§3.4）：它是整体插值而非分段插值，原置于
//     "分段插值与样条"章内名实不符
//   - IEEE 754 浮点算术独立成节（§1.3），作为舍入误差的物理根源
//   - Krylov 子空间方法（CG/GMRES）在两本基线教材中均非系统覆盖，但作为
//     现代数值代数的核心工具，扩展为 §8.4
//   - SVD 独立成节（§9.6）：与特征值算法同源，现代应用广泛
//   - Ch 11（方法与格式）与 Ch 12（稳定性、刚性与边值问题）拆分：原单章
//     含 7 节，拆后分别聚焦"格式构造"与"稳定性/边值理论"
//
// 教材基线：李庆扬《数值分析》第 5 版 + Burden & Faires
//   《Numerical Analysis》第 10 版 知识点并集（组织顺序独立于教材）。
//
// ==========================================================================
// Part I — Foundations of Numerical Analysis (数值分析基础)
// ==========================================================================
// 设计思路：本 Part 是全书的"度量衡"层。Ch 1 建立误差的四类来源与度量，
// 并下探到浮点算术这一舍入误差的物理根源，最后归纳算法设计技术；Ch 2 从
// 有限维范数与谱半径出发，经前向/后向误差到条件数与收敛阶，形成后续所有
// 算法共用的"精度—效率"评判框架。两者共同回答"什么叫算得准、算得快"。
// 对应教材：李庆扬 第 1 章；Burden & Faires 第 1 章（Ch 2 为组织性扩展，
//   其素材来自两书绪论的误差分析与各章的条件数讨论）。

// --- Chapter 1: Error Analysis (误差分析) ---

//   Section 1.1: Sources of Error (误差来源)
//     - 模型误差、观测误差、截断误差、舍入误差
//     - 误差的定性区分与来源定位
//   Section 1.2: Absolute, Relative Error and Significant Digits (绝对误差、相对误差与有效数字)
//     - 绝对误差与误差限、相对误差
//     - 有效数字的定义与判定；四则运算的误差传播
//   Section 1.3: Floating-Point Arithmetic (IEEE 754) (浮点算术)
//     - 二进制浮点表示、机器精度 ε、上溢与下溢
//     - 浮点运算的舍入规则与误差放大
//   Section 1.4: Catastrophic Cancellation (灾难性抵消)
//     - 相近数相减的误差放大
//     - 误差危害的定性分析与病态实例
//   Section 1.5: Algorithm Design Techniques (算法设计技术)
//     - 秦九韶（Horner）算法与多项式求值
//     - 减少运算次数、避免大数吃小数、以直代曲、化难为易、外推加速

// --- Chapter 2: Norms, Conditioning and Stability (范数、条件数与稳定性) ---

//   Section 2.1: Matrix Preliminaries (矩阵预备)
//     Subsection 2.1.1: Norms and Inner Products (范数与内积)
//       - 向量 p-范数、诱导（从属）范数与 Frobenius 范数
//       - 加权内积；范数等价性（暂置，完成后迁往 Analyse Fonctionnelle）
//     Subsection 2.1.2: Spectral Radius (谱半径)
//       - 谱半径 ρ(A)、ρ(A) ≤ ‖A‖、对称矩阵 ‖A‖₂ = ρ(A)、Aᵏ → O ⇔ ρ(A) < 1
//       - 矩阵序列收敛与矩阵范数收敛的等价性
//     Subsection 2.1.3: Matrix Classes (矩阵类)
//       - 对角占优、不可约矩阵、对角占优非奇异性与不可约非负矩阵谱半径引理
//   Section 2.2: Rates of Convergence (收敛阶)
//     - 线性/超线性/二次收敛的定义与误差比刻画
//     - 收敛阶在迭代法与离散化误差分析中的统一用法
//   Section 2.3: Forward and Backward Error (前向误差与后向误差)
//     - 前向/后向误差的定义与联系
//     - Wilkinson 后向误差分析思想
//   Section 2.4: Condition Number and Ill-Conditioned Problems (条件数与病态问题)
//     - 条件数的定义、计算与几何意义
//     - 矩阵条件数与病态实例（Hilbert 矩阵等）
//   Section 2.5: Stability of Algorithms (算法的数值稳定性)
//     - 稳定/不稳定算法的判定、增长因子
//     - 稳定性与条件数的分工：问题 vs 算法

// ==========================================================================
// Part II — Polynomial Approximation and Numerical Calculus (多项式逼近与数值微积分)
// ==========================================================================
// 设计思路：本 Part 处理连续对象的离散化，是"函数层面"的计算。
// 插值（Ch 3–4）构造穿过给定点的逼近：Hermite 插值（§3.4）引入导数数据，
// 分段插值与样条（Ch 4）以放弃整体光滑性换取收敛性，正面回应 Runge 现象。
// 整体逼近与拟合（Ch 5）把视角从"插值条件"转为"范数意义下的误差极小化"，
// 其中正交多项式（§5.4）同时为 Gauss 求积（§6.5）提供节点。数值微积分
// （Ch 6）是插值多项式的直接应用，Richardson 外推（§6.4）与自适应策略
// （§6.7）体现"用误差估计驱动算法"的思想，呼应 §2.2 的收敛阶语言。
// 对应教材：李庆扬 第 2–4 章；Burden & Faires 第 3、4、8 章。

// --- Chapter 3: Polynomial Interpolation (多项式插值) ---

//   Section 3.1: Existence and Uniqueness (插值多项式的存在唯一性)
//     - 插值问题适定性、Vandermonde 矩阵
//   Section 3.2: Lagrange Interpolation (Lagrange 插值)
//     - 基函数构造、插值公式与算法
//   Section 3.3: Newton Interpolation and Divided Differences (Newton 插值与差商)
//     Subsection 3.3.1: Divided Differences and Newton Form (差商与 Newton 形式)
//       - 差商表、Newton 插值公式的递推结构与新增节点
//     Subsection 3.3.2: Finite Differences and Equidistant Nodes (差分与等距节点牛顿插值)
//       - 前向/后向/中心差分、单位与移位算子、差分表与等距节点公式
//   Section 3.4: Hermite Interpolation (Hermite 插值)
//     - 带导数值条件的插值、基函数与余项
//     - 重节点差商形式
//   Section 3.5: Interpolation Error and Runge Phenomenon (插值余项与 Runge 现象)
//     - 插值余项定理
//     - Runge 现象：高次插值的振荡与启示

// --- Chapter 4: Piecewise Interpolation and Splines (分段插值与样条) ---

//   Section 4.1: Piecewise Polynomial Interpolation (分段多项式插值)
//     Subsection 4.1.1: Piecewise Linear Interpolation (分段线性插值)
//       - 分段低次插值的构造与收敛性
//     Subsection 4.1.2: Piecewise Cubic Hermite Interpolation (分段三次 Hermite 插值)
//       - 分段三次 Hermite 的构造、误差与导数数据代价
//   Section 4.2: Cubic Splines (三次样条)
//     Subsection 4.2.1: Definition and Degrees of Freedom (定义与自由度)
//       - 三条件式定义、4N-2 自由度计数、固支/简支/周期三类边界、not-a-knot 补充
//     Subsection 4.2.2: The Moment Equations (三弯矩方程)
//       - 三弯矩与三转角两种求解框架、三弯矩方程及其推导
//       - 性质：存在唯一性、极小能量（最优光滑）、误差阶与收敛性、良态稳定性
//       - 优缺点小结
//   Section 4.3: B-Splines and Local Bases (B 样条与局部基)
//     - B 样条的递推定义、局部支集与单位分解
//     - de Boor 算法

// --- Chapter 5: Function Approximation and Curve Fitting (函数逼近与曲线拟合) ---

//   Section 5.1: Best Uniform Approximation (最佳一致逼近)
//     - Weierstrass 逼近定理（存在性前提）
//     - Chebyshev 交错定理与 Remez 算法
//     - 有理逼近简介
//   Section 5.2: Chebyshev Polynomials and Economization (Chebyshev 多项式与多项式压缩)
//     - Chebyshev 多项式的性质与极值性质
//     - 多项式次数压缩（economization）
//   Section 5.3: Continuous Least-Squares Approximation (连续最小二乘逼近)
//     - 最佳平方逼近（加权内积记号见 §2.1）、法方程与 Hilbert 矩阵的病态性（回指 §2.4）
//   Section 5.4: Orthogonal Polynomials (正交多项式)
//     - Legendre/Chebyshev/Laguerre/Hermite 多项式系、三项递推
//     - 正交多项式使法方程对角化；零点分布
//   Section 5.5: Discrete Least-Squares Fitting (离散最小二乘拟合)
//     - 矛盾（不相容）超定方程组、最小二乘与正规方程 AᵀAx = Aᵀb
//     - 正规方程的条件数平方恶化；稳定实现参见 §7.5（QR 分解）
//   Section 5.6: Trigonometric Interpolation and DFT (三角插值与离散 Fourier 变换)
//     - 三角插值、混叠与 DFT 作为逼近工具
//     - FFT 快速算法与 Fourier 级数理论交叉引用 Analyse Harmonique

// --- Chapter 6: Numerical Integration and Differentiation (数值积分与数值微分) ---

//   Section 6.1: Introduction to Quadrature (求积公式引论)
//     - 机械求积公式、求积误差、代数精度与参数确定
//     - 稳定性、正权稳定性、收敛性及多项式精确性收敛定理
//   Section 6.2: Interpolatory Quadrature and Newton–Cotes (插值型求积与 Newton–Cotes 公式)
//     Subsection 6.2.1: Interpolatory Quadrature (插值型求积)
//       - Lagrange 插值构造、权公式、插值余项积分与等价刻画
//     Subsection 6.2.2: Newton–Cotes Formulas (Newton–Cotes 公式)
//       - 等距节点、Cotes 系数、梯形/Simpson/Cotes 公式与系数表
//     Subsection 6.2.3: Even-Order Exactness and Remainders (偶阶精度与余项)
//       - 偶数阶精度、梯形/Simpson/Cotes 余项与积分中值定理
//   Section 6.3: Composite Quadrature (复化求积)
//     Subsection 6.3.1: Composite Trapezoid, Simpson and Cotes (复化梯形、Simpson 与 Cotes)
//       - 复化公式及 O(h²)、O(h⁴)、O(h⁶) 误差
//     Subsection 6.3.2: Convergence Order and Error Bounds (收敛阶与误差估计)
//       - 求积收敛阶、误差限反求 n、函数表算例与收敛图
//   Section 6.4: Richardson Extrapolation and Romberg Integration (Richardson 外推与 Romberg 积分)
//     Subsection 6.4.1: Trapezoidal Recursion (梯形递推)
//       - T_{2n} 递推与复用节点
//     Subsection 6.4.2: Romberg Formulas (Romberg 公式)
//       - S_n/C_n/R_n 外推公式、三角表与 sin x/x 算例
//     Subsection 6.4.3: General Richardson Extrapolation (Richardson 外推)
//       - 一般外推、梯形偶次展开与 Romberg 收敛定理
//   Section 6.5: Gaussian Quadrature (Gauss 求积公式)
//     Subsection 6.5.1: Gauss Points and Orthogonal Polynomials (Gauss 点与正交多项式)
//       - Gauss 点、正交多项式零点、余项、正权与稳定性
//     Subsection 6.5.2: Gauss–Legendre Formulas (Gauss–Legendre 公式)
//       - 区间变换、Legendre 公式、节点权表与误差
//   Section 6.6: Numerical Differentiation (数值微分)
//     Subsection 6.6.1: Difference Quotients and Optimal Step (差商与最优步长)
//       - 前向/后向/中心差商、几何意义、最优步长与外推
//     Subsection 6.6.2: Interpolatory Differentiation and Three-Point Formulas (插值求导与三点公式)
//       - 节点误差公式、两点公式、三点公式与二阶导数
//     Subsection 6.6.3: Five-Point Formulas and Worked Example (五点公式与算例)
//       - 五点一阶/二阶公式、选取原则与函数表算例
//   Section 6.7: Extensions: Multiple Integrals and Adaptive Quadrature (扩展：多重积分与自适应求积)
//     Subsection 6.7.1: Tensor-Product Quadrature (张量积求积)
//     Subsection 6.7.2: Adaptive Quadrature (自适应求积)

// ==========================================================================
// Part III — Numerical Linear Algebra (数值线性代数)
// ==========================================================================
// 设计思路：本 Part 处理矩阵层面的计算，是数值分析中应用最广、理论最成熟
// 的分支。度量工具（§2.1 的矩阵范数与谱半径）已在 Part I 备妥，此处直接从
// 算法展开：直接法（Ch 7）有限步得解，LU/Cholesky/QR 三大分解构成其骨架，
// 误差分析把舍入误差与条件数联系起来；迭代法（Ch 8）适合大型稀疏系统，
// 收敛速度由谱半径刻画；特征值问题（Ch 9）综合运用分解与迭代思想，是算法
// 理论的集大成者。矩阵代数理论（秩、Jordan 形）交叉引用 Algèbre Linéaire。
// 对应教材：李庆扬 第 5、6、8 章；Burden & Faires 第 6、7、9 章。

// --- Chapter 7: Direct Methods for Linear Systems (线性方程组直接法) ---

//   Section 7.1: Introduction (引论)
//     - 直接法与迭代法、Cramer 法则的复杂度、三角分解主线
//   Section 7.2: Gaussian Elimination and Pivoting (Gauss 消去法与选主元)
//     Subsection 7.2.1: Gaussian Elimination (Gauss 消去法)
//       - 消去与回代、顺序主子式定理、运算量 O(n³)
//     Subsection 7.2.2: Partial Pivoting and Diagonal Dominance (列主元消去法与对角占优)
//       - 小主元失效、列主元、增长因子、对角占优/对称正定无选主元稳定性
//     Subsection 7.2.3: Complete Pivoting and Scaling (全主元与标度化选主元)
//     Subsection 7.2.4: Gauss–Jordan Elimination and Matrix Inverse (Gauss–Jordan 消去法与矩阵求逆)
//   Section 7.3: Triangular Factorizations (矩阵三角分解)
//     Subsection 7.3.1: LU Factorization (LU 分解)
//       - Doolittle/Crout 分解、紧凑格式、三角求解、算例、带状与稀疏存储
//     Subsection 7.3.2: Thomas Algorithm for Tridiagonal Systems (三对角方程组与追赶法)
//       - 对角占优三对角条件、LU 系数、追赶递推、O(n) 复杂度与稳定性
//     Subsection 7.3.3: Cholesky and Improved Square-Root Methods (平方根法与改进平方根法)
//       - 对称正定矩阵 Cholesky 分解、LDLᵀ 改进平方根法、运算量与算例
//   Section 7.4: Reliability and Error Analysis (方程组的可靠性与误差分析)
//     Subsection 7.4.1: Condition Number and Error Bounds (条件数与误差界)
//       - 条件数性质、扰动界（引用 §2.4）、病态判据与标度化处理
//     Subsection 7.4.2: Residual, Backward Error and Iterative Refinement (残量、后向误差与迭代改进)
//       - 残量误差界、消去法后向误差与增长因子、迭代改进步骤
//   Section 7.5: Extension: Orthogonal Factorizations and QR Decomposition (扩展：正交分解与 QR 分解)
//     Subsection 7.5.1: Gram–Schmidt Orthogonalization (Gram–Schmidt 正交化)
//     Subsection 7.5.2: Householder and Givens Transformations (Householder 与 Givens 变换)
//     Subsection 7.5.3: QR Least Squares and Conditioning (QR 最小二乘与条件数)

// --- Chapter 8: Iterative Methods for Linear Systems (线性方程组迭代法) ---

//   Section 8.1: Introduction (引论)
//     - 直接法与迭代法对比、稀疏矩阵动机与全章结构
//   Section 8.2: Stationary Iterative Methods (定常迭代法)
//     Subsection 8.2.1: General Splitting and Iteration Matrix (一般分裂与迭代矩阵)
//     Subsection 8.2.2: Jacobi Method (Jacobi 迭代法)
//     Subsection 8.2.3: Gauss–Seidel Method (Gauss–Seidel 迭代法)
//     Subsection 8.2.4: Successive Over-Relaxation (逐次超松弛法)
//   Section 8.3: Convergence Analysis (收敛性分析)
//     Subsection 8.3.1: Basic Convergence Theorem and Error Bounds (基本收敛定理与误差估计)
//       - 谱半径判据 ρ(B) < 1、范数充分条件、四条压缩误差界与停机判据
//     Subsection 8.3.2: Convergence of Jacobi and Gauss–Seidel (Jacobi 与 Gauss–Seidel 的收敛性)
//       - 严格/不可约对角占优、对称正定条件；非奇异性见 §2.1
//     Subsection 8.3.3: Convergence and Optimal Parameter of SOR (SOR 的收敛性与最优松弛因子)
//       - 必要 0 < ω < 2、Ostrowski–Reich 定理、最优 ω 与教材算例
//   Section 8.4: Extension: Krylov Subspace Methods (扩展：Krylov 子空间方法)
//     Subsection 8.4.1: Conjugate Gradient Method (共轭梯度法)
//     Subsection 8.4.2: Arnoldi and GMRES (Arnoldi 过程与 GMRES)
//     Subsection 8.4.3: Preconditioning (预条件)

// --- Chapter 9: Eigenvalue Problems (特征值问题) ---

//   Section 9.1: Eigenvalue Bounds and Sensitivity (特征值的界与敏感性)
//     - Gershgorin 圆盘定理、特征值的先验估计
//     - 特征值的条件数：对称 vs 非对称（回指 §2.4）
//   Section 9.2: Power and Inverse Power Methods (幂法与反幂法)
//     - 幂法求模最大特征值、收敛速度与谱隙
//     - 反幂法与原点平移
//   Section 9.3: Jacobi Method for Symmetric Matrices (Jacobi 旋转法)
//     - 正交相似变换逐次消元
//   Section 9.4: Householder Reduction (Householder 化简)
//     - Householder 变换、对称三对角化与 Hessenberg 化
//   Section 9.5: The QR Algorithm (QR 算法)
//     - 基本 QR 迭代、位移策略与收敛性
//     - 隐式 QR 与三对角/Hessenberg 形式的算法流程
//   Section 9.6: Singular Value Decomposition (奇异值分解)
//     - SVD 的定义、与对称特征值问题的联系
//     - Golub–Kahan 算法思想、伪逆与低秩逼近

// ==========================================================================
// Part IV — Nonlinear Equations and Numerical ODEs (非线性方程与常微分方程数值解)
// ==========================================================================
// 设计思路：本 Part 处理方程与演化系统的求解。Ch 10 从一维的二分/不动点/
// Newton 出发，经弦截法与抛物线法建立收敛阶对比（定义见 §2.2），再扩展到
// 非线性方程组与拟 Newton 法。Ch 11 构造 ODE 初值问题的格式：Euler 族与
// Runge–Kutta 属单步法，Adams 多步法依赖插值技术（呼应 Part II），方程组与
// 高阶方程降阶使方法可用于实际问题，隐式格式每步内嵌 Newton 迭代（依赖
// Ch 10）。Ch 12 汇集稳定性与边值问题：绝对稳定区域与刚性方程解释显式方法
// 的失效，BDF 与 A-稳定给出对策；打靶法（回指 Ch 10）与有限差分法
// （回指 §7.3.2）处理边值问题。PDE 数值方法不在此展开，深入理论参见
// Équations aux Dérivées Partielles 的 Numerical Methods for PDEs 一章。
// 对应教材：李庆扬 第 7、9 章；Burden & Faires 第 2、5、10、11 章。

// --- Chapter 10: Nonlinear Equations (非线性方程求根) ---

//   Section 10.1: Root Isolation and Bisection (隔根与二分法)
//     - 求根两阶段、图解法/分析法/搜索法、根的重数
//     - 区间收缩、线性收敛、误差估计与停机准则
//   Section 10.2: Fixed-Point Iteration and Acceleration (不动点迭代与加速)
//     - 压缩条件 |g′(x*)| < 1、局部收敛判据、格式依赖性算例
//     - Aitken Δ² 加速与 Steffensen 迭代（含发散格式的局部挽救）
//   Section 10.3: Newton's Method (Newton 法)
//     - 切线逼近、局部二次收敛与全局收敛定理
//     - 重根（已知/未知重数 μ=f/f′）、阻尼 Newton 与反例
//   Section 10.4: Secant and Muller Methods (弦截法与抛物线法)
//     - 差商替代导数、割线几何与超线性收敛阶
//     - 抛物线法（Müller）与复根情形
//   Section 10.5: Comparison of Root-Finding Methods (求根方法的收敛阶对比)
//     - 各方法的收敛阶、每步代价与稳健性比较（定义见 §2.2）
//   Section 10.6: Extension: Systems of Nonlinear Equations (扩展：非线性方程组)
//     - 多元 Newton 法、Jacobian 与收敛性
//     - 拟 Newton（Broyden）法与最速下降法导论

// --- Chapter 11: Numerical Methods for ODEs: One-Step and Multistep (常微分方程数值解：单步法与多步法) ---

//   Section 11.1: One-Step Methods: Euler and Taylor Families (单步法：Euler 族与 Taylor 法)
//     - 显式/隐式/梯形/改进 Euler 方法；梯形隐式迭代及收敛条件 hL/2 < 1
//     - 局部截断误差与精度阶
//     - Taylor 方法及其阶
//   Section 11.2: Runge–Kutta Methods (Runge–Kutta 方法)
//     - RK 族构造原理、二级二阶公式族、Butcher 表与经典 RK4
//     - 显式 RK 最大阶数表、嵌入式方法（RKF45）与步长控制导论
//   Section 11.3: Multistep Methods (多步法)
//     - Adams–Bashforth/Adams–Moulton 公式与四阶显式公式
//     - 预测-校正格式与起步值
//   Section 11.4: Systems of ODEs and Higher-Order Equations (方程组与高阶方程)
//     - 高阶方程化为一阶方程组、向量形式的格式
//     - 隐式系统的 Newton 求解
//   Section 11.5: Consistency and Convergence (相容性与收敛性)
//     - 相容性、零稳定性、初值稳定性与 Dahlquist 等价定理
//     - 单步法/RK4 收敛估计与整体误差的阶条件

// --- Chapter 12: Stability, Stiff Equations and Boundary Value Problems (稳定性、刚性方程与边值问题) ---

//   Section 12.1: Absolute Stability and Stability Regions (绝对稳定性与稳定域)
//     - 模型方程 y′ = λy、绝对稳定区域与实轴稳定区间
//     - A-稳定、L-稳定与阶障碍（Dahlquist 第二障碍）
//   Section 12.2: Stiff Equations and BDF Methods (刚性方程与 BDF 方法)
//     - 刚性的本质与刚性比
//     - 向后微分公式（BDF）、隐式方法的 Newton 内迭代（依赖 §10.3）
//   Section 12.3: Shooting Methods for BVPs (边值问题的打靶法)
//     - 线性打靶法、非线性打靶法与 Newton 迭代
//   Section 12.4: Finite Difference Methods for BVPs (边值问题的有限差分法)
//     - 差分格式、截断误差与稳定性
//     - 三对角线性系统的求解（依赖 §7.3.2）
//   Section 12.5: Spline Methods and Eigenvalue BVPs (样条方法与边值特征值问题)
//     - 样条配置法（回指 Ch 4）
//     - Sturm–Liouville 型边值特征值的数值逼近（解析理论见 Équation Différentielle Ordinaire）

// ==========================================================================
// Appendix (附录)
// ==========================================================================
// 设计思路：术语表由 violet-glossary-indexer 依据正文标签生成。需特别注意
// "稳定性"一词在不同 Part 中的含义差异：Part I 指算法的数值稳定性，Ch 8 指
// 迭代收敛，Ch 12 指数值方法的绝对稳定性；"阶"亦同时用于收敛阶（§2.2）与
// 方法的精度阶（§11.1）。术语表须为这些同名异义给出区分。

// --- Appendix A: Glossary (术语表) ---

// ==========================================================================
// 结构说明 (Structure Note)
// ==========================================================================
// 本笔记遵循"基础奠基 → 函数逼近 → 矩阵计算 → 方程求解"的对象递进主线，
// 共 4 Part、12 Chapter。
//
// Part I（Ch 1–2，数值分析基础）：误差四源、有效数字、浮点算术与算法
//   设计技术（Ch 1）；向量与矩阵范数、谱半径、前向/后向误差、条件数、
//   收敛阶与算法稳定性（Ch 2），构成全书的精度评判框架。
//
// Part II（Ch 3–6，多项式逼近与数值微积分）：插值（含 Hermite）→ 分段
//   插值与样条 → 最佳一致/平方逼近、正交多项式与三角插值 → 数值微分与
//   积分，完成连续对象在函数层面的离散化。
//
// Part III（Ch 7–9，数值线性代数）：直接法（LU/Cholesky/QR）、迭代法
//   （含 Krylov）、特征值问题（含 Gershgorin 界与 SVD），矩阵层面的
//   求解与算法理论。
//
// Part IV（Ch 10–12，非线性方程与常微分方程数值解）：非线性求根与方程组、
//   ODE 单步/多步法与方程组形式、绝对稳定性/刚性方程/边值问题。
//
// 教材覆盖：李庆扬《数值分析》第 5 版全部 9 章知识点均已覆盖（Ch 2 的
//   范数与收敛阶为跨章集中化处理）；Burden & Faires《Numerical Analysis》
//   第 10 版核心章节（Ch 1–11）知识点均已覆盖，并补充 Krylov 方法、
//   QR/SVD 的数值实现、IEEE 754 浮点算术等现代扩展内容。PDE 数值方法
//   （B&F Ch 12）归属 Équations aux Dérivées Partielles。
// ==========================================================================

#part("Foundations of Numerical Analysis") // 数值分析基础

= Error Analysis // 误差分析

Numerical analysis studies how to approximate the solution of a mathematical problem with finitely many arithmetic operations, and how large the resulting deviation can be.
Four distinct sources of error enter this process, and only two of them are under the control of the algorithm designer.

This chapter builds the language for measuring error, locates the physical origin of rounding error in floating-point arithmetic, and derives the first quantitative consequence: the catastrophic loss of accuracy caused by subtracting nearly equal numbers.
The closing section turns these observations into design principles, and explains why accuracy cannot be pushed to its limit: truncation and rounding errors respond in opposite directions to the same parameter.

== Sources of Error // 误差来源

Every numerical computation replaces an exact problem by a chain of approximations.
The chain has four links, and each link contributes its own error.

#tex-table(
  ("Source", "Where it enters", "Controllable", "Typical size"),
  ("Model error", "The mathematical model idealizes the real problem", "No", "not quantifiable"),
  ("Data error", "The input data are measured, hence inexact", "No", "inherited from the measurement"),
  (
    "Truncation error",
    "An infinite or continuous process is replaced by a finite or discrete one",
    "Yes",
    [decreases with the step size $h$],
  ),
  (
    "Roundoff error",
    "Real numbers are replaced by floating-point numbers",
    "Yes",
    [of the order of $u$, independent of $h$],
  ),
)

The first two links belong to the modelling stage and cannot be repaired by any numerical method: a biased model or a miscalibrated instrument corrupts every subsequent step equally.
The last two links belong to the computation, and they are the subject of this notebook.
The next two definitions isolate them.

#definition(name: "Truncation Error")[
  Let $x$ be the exact value produced by an infinite or continuous mathematical operation, and let $T_h (x)$ be the value produced when that operation is replaced by a finite or discrete process governed by a parameter $h$.
  The difference $x - T_h (x)$ is called the *truncation error* (or *discretization error*) of the process.
] <def:truncation-error>

#definition(name: "Roundoff Error")[
  Let $z$ be an exact real number and let $"fl"(z)$ be the floating-point number that represents it.
  The difference $z - "fl"(z)$ is called the *roundoff error* of the representation.
] <def:roundoff-error>

Truncation error and roundoff error obey different rules:
- *truncation error* is a property of the method alone: it is present even in exact arithmetic, and it vanishes only if the finite process is allowed infinitely many steps;
- *roundoff error* is a property of the arithmetic alone: it is present even when the method is exact, and it never vanishes because the real numbers involved usually require infinitely many digits.

A numerical method is therefore judged by two independent questions, namely how fast the truncation error decays and how the roundoff error accumulates.

#example(name: "Truncating the geometric series")[
  For $abs(x) < 1$ the value $1/(1 - x)$ is the sum of the infinite series $sum_(k=0)^oo x^k$.
  Summing only the first $n + 1$ terms gives
  $
    abs(1/(1 - x) - sum_(k=0)^n x^k) = (abs(x)^(n+1))/(1 - abs(x)),
  $
  which tends to zero as $n -> oo$ but stays positive for every finite $n$.
  The gap is produced by truncation only; no arithmetic error is involved.
  Take $x = 1/2$ and $n = 10$.
  The truncation error is $2^(-11) approx 4.9 times 10^(-4)$, while the summands are exactly representable, so the computed sum carries no roundoff error at all.
]

#note[
  This chapter analyses only truncation and roundoff errors.
  The abstract counterpart of truncation, namely the rate at which a sequence of approximations approaches its limit, is formalized as the order of convergence in *Ch 2*.
  The competition between the two errors is visible already in the example above: raising $n$ reduces truncation but adds more arithmetic operations, hence more opportunity for roundoff.
]

== Absolute and Relative Error, Significant Digits // 绝对误差、相对误差与有效数字

Let $x$ be an exact value and $x^*$ an approximation of it.
Two questions must be answered before any error can be called large or small: how far apart are the two numbers, and how far apart are they compared with the size of $x$ itself.
The first question leads to the absolute error, the second to the relative error.

#definition(name: "Absolute Error and Error Bound")[
  The *absolute error* of the approximation $x^*$ is
  #eq[$
    e = x^* - x.
  $] <eq:absolute-error>
  A number $epsilon >= 0$ satisfying $abs(e) <= epsilon$ is called an *absolute error bound*.
] <def:absolute-error>

In practice $x$ is unknown, so $e$ cannot be computed either; what a numerical method can supply is a bound $epsilon$, derived from the method and from the arithmetic.

#definition(name: "Relative Error")[
  For $x^* != 0$, the *relative error* of the approximation is
  #eq[$
    e_r = (x^* - x)/(x^*),
  $] <eq:relative-error>
  and $epsilon_r = epsilon slash abs(x^*)$ is a *relative error bound* whenever $abs(e) <= epsilon$.
] <def:relative-error>

#note(title: "Which denominator?")[
  Many textbooks divide by the exact value $x$ instead of the approximation $x^*$.
  The two conventions differ by a factor $1 + O(u)$, which is irrelevant at the level of accuracy that error bounds usually target.
  The choice made here uses only quantities that are actually available, and it keeps the statements on significant digits and on the relative error of a difference free of extra hypotheses.
]

Among the two, only the relative error is invariant under a change of units, and only the relative error stays meaningful across different scales.
This is why floating-point arithmetic, which knows nothing about the scale of a problem, is naturally described by relative errors.

A different and more practical way of reporting accuracy is to count the digits that can be trusted.

#definition(name: "Significant Digits")[
  Write the approximation in normalized decimal form
  #eq[$
    x^* = ±0.a_1 a_2 dots times 10^m, quad a_1 != 0.
  $] <eq:decimal-normal-form>
  If its absolute error satisfies
  #eq[$
    abs(x - x^*) <= 0.5 times 10^(m - n),
  $] <eq:significant-digits>
  then $x^*$ is said to have $n$ *significant digits*.
] <def:significant-digits>

The condition says that the error does not exceed half a unit in the $n$-th decimal place of $x^*$, counted from the leading nonzero digit.
Significant digits therefore measure relative accuracy, not absolute accuracy, and the following theorem makes the conversion explicit.

#theorem(name: "Significant Digits and Relative Error")[
  Let $x^* = ±0.a_1 a_2 dots times 10^m$ with $a_1 != 0$ have $n$ significant digits.
  Then
  $
    abs(e_r) <= 1/(2 a_1) times 10^(1 - n).
  $
  Conversely, if the relative error satisfies
  $
    abs(e_r) <= 1/(2 (a_1 + 1)) times 10^(1 - n),
  $
  then $x^*$ has at least $n$ significant digits.
] <thm:significant-digits-relative-error>

#proof[
  *Forward direction.* By @eq:significant-digits we have $abs(x - x^*) <= 0.5 times 10^(m-n)$, while @eq:decimal-normal-form gives $abs(x^*) >= a_1 times 10^(m-1)$.
  Dividing the two,
  $
    abs(e_r) = (abs(x - x^*))/(abs(x^*)) <= (0.5 times 10^(m-n))/(a_1 times 10^(m-1)) = 1/(2 a_1) times 10^(1-n).
  $

  *Converse.* Suppose the relative error bound holds.
  Since the decimal expansion of $x^*$ starts with $a_1$, we have $abs(x^*) < (a_1 + 1) times 10^(m-1)$, hence
  $
    abs(x - x^*) <= abs(e_r) abs(x^*) < 1/(2(a_1 + 1)) times 10^(1-n) dot (a_1 + 1) times 10^(m-1) = 0.5 times 10^(m-n),
  $
  which is precisely @eq:significant-digits for $n$ digits.
]

#example(name: "Significant digits of approximations to $pi$")[
  Take $pi = 3.14159265 dots$ and the two approximations $x_1^* = 3.1416$ and $x_2^* = 3.14$.
  In normalized form $x_1^* = 0.31416 times 10^1$, so $m = 1$ and $a_1 = 3$, and
  $
    abs(pi - x_1^*) approx 7.3 times 10^(-6) <= 0.5 times 10^(-4) = 0.5 times 10^(m-5),
  $
  so $x_1^*$ has five significant digits.
  For $x_2^*$ the corresponding bound is $0.5 times 10^(-2)$ and $abs(pi - x_2^*) approx 1.6 times 10^(-3)$, so $x_2^*$ has three significant digits.
  The theorem gives the matching relative error bounds $abs(e_r) <= 1.7 times 10^(-5)$ and $abs(e_r) <= 1.7 times 10^(-3)$.
]

#caution[
  Significant digits are not decimal places.
  The numbers $0.000314$ and $3.14$ both have three significant digits, yet they differ by three orders of magnitude; their relative accuracy is the same, their absolute accuracy is not.
  Reporting an absolute error in a context where the scale of the answer varies, as it does in floating-point computation, hides exactly the information that matters.
]

Error bounds propagate through arithmetic in a way that is easy to remember: absolute bounds add under addition and subtraction, relative bounds add under multiplication and division.

#proposition(name: "Propagation of Error in Arithmetic")[
  Let $x_1, x_2$ be exact values approximated by $x_1^*, x_2^*$ with absolute error bounds $epsilon_1, epsilon_2$ and relative error bounds $epsilon_(r 1), epsilon_(r 2)$.
  Then
  #eq[$
    epsilon (x_1^* ± x_2^*) = epsilon_1 + epsilon_2, quad epsilon_r (x_1^* x_2^*) <= epsilon_(r 1) + epsilon_(r 2), quad epsilon_r (x_1^* slash x_2^*) <= epsilon_(r 1) + epsilon_(r 2),
  $] <eq:error-propagation>
  where the last two inequalities hold to first order in the relative errors and require $x_2^* != 0$.
] <prop:error-propagation-arithmetic>

The additive rules follow from the triangle inequality and from writing the perturbed quantities as $x_i^* = x_i (1 + delta_i)$.
For the product, $x_1^* x_2^* = x_1 x_2 (1 + delta_1)(1 + delta_2)$, so the relative error is $delta_1 + delta_2 + delta_1 delta_2$, and the last term is negligible because both factors are below $u$ in the applications below.
For the quotient the same expansion gives $delta_1 - delta_2$ to first order, and the sign is irrelevant for a bound.

The rule for subtraction deserves separate attention, because it is the only one in which a small absolute bound can translate into a large relative bound.

#corollary(name: "Relative Error of a Difference")[
  If $x_1^* != x_2^*$, then
  $
    abs(e_r (x_1^* - x_2^*)) <= (epsilon_1 + epsilon_2)/(abs(x_1^* - x_2^*)).
  $
  The right-hand side is unbounded as the two approximations approach each other.
] <cor:relative-error-difference>

#example(name: "A small term swallowed by a large one")[
  Suppose a measurement gives $x_1 = 1000$ with absolute error bound $0.5$ and $x_2 = 0.001$ with absolute error bound $0.0005$, and consider the sum.
  By @eq:error-propagation the sum $1000.001$ carries an absolute error bound of $0.5005$, hence a relative error bound of $5.0 times 10^(-4)$.
  The second summand contributes only $10^(-6)$ to the relative error of the result, so all the digits describing $x_2$ are lost in the sum, although none of them was lost in $x_2$ itself.
  The lesson is that absolute and relative accuracy are not interchangeable, and that the order in which terms are combined matters.
]

== Floating-Point Arithmetic // 浮点算术

The relative error language of the previous section is the natural one for machines, because a computer cannot store a real number, only a rounded copy of it.
The set of available numbers is finite and is not distributed uniformly: the same relative precision is offered in every decade.

#definition(name: "Floating-Point Number System")[
  Let $beta >= 2$ be an integer base, $t in bb(N)$ a precision, and $L <= U$ two integers delimiting the exponent range.
  The *floating-point number system* $F(beta, t, L, U)$ consists of zero together with all numbers of the form
  #eq[$
    x = ±0.d_1 d_2 dots d_t times beta^e, quad d_1 != 0, quad d_i in {0, 1, dots, beta - 1}, quad L <= e <= U.
  $] <eq:floating-point-representation>
  Numbers with $d_1 != 0$ are called *normalized*.
] <def:floating-point-system>

Two constants attached to a system measure its precision, and they differ by a factor $2$, a fact that is a permanent source of confusion when results from different sources are compared.

#definition(name: "Machine Epsilon")[
  The *machine epsilon* of $F(beta, t, L, U)$ is
  $
    epsilon_"mach" = beta^(1 - t),
  $
  the distance from $1$ to the next larger floating-point number.
] <def:machine-epsilon>

#definition(name: "Unit Roundoff")[
  The *unit roundoff* of $F(beta, t, L, U)$ is
  #eq[$
    u = 1/2 beta^(1 - t).
  $] <eq:unit-roundoff>
] <def:unit-roundoff>

#note(title: "Two conventions")[
  Both $epsilon_"mach"$ and $u$ appear in the literature under the name "machine epsilon", and they differ by exactly a factor of two.
  This notebook uses $u$ throughout, because $u$ is the largest relative error produced by rounding, and it is the constant that appears in every error bound of the sequel.
  For IEEE double precision, $u = 2^(-53) approx 1.11 times 10^(-16)$ and $epsilon_"mach" = 2^(-52) approx 2.22 times 10^(-16)$.
]

The following lemma records how the gap between neighbouring floating-point numbers scales, and it is the only structural fact needed to derive the rounding model.

#lemma(name: "Relative Spacing of Floating-Point Numbers")[
  Let $x in F(beta, t, L, U)$ be normalized with exponent $e$, and let $"ulp"(x) = beta^(e - t)$ be the distance between $x$ and its nearest neighbour having the same exponent.
  Then
  $
    beta^(-t) < ("ulp"(x))/(abs(x)) <= beta^(1 - t).
  $
] <lem:relative-spacing>

#proof[
  A normalized number with exponent $e$ satisfies $beta^(e-1) <= abs(x) < beta^e$, and all floating-point numbers sharing this exponent are spaced by $"ulp"(x) = beta^(e-t)$.
  Dividing the spacing by $abs(x)$ and inserting the two extremes of the allowed range,
  $
    (beta^(e-t))/(beta^e) < ("ulp"(x))/(abs(x)) <= (beta^(e-t))/(beta^(e-1)),
  $
  which is the claim.
]

Rounding to the nearest representable number can therefore be absorbed into a multiplicative factor, and this is the form in which roundoff error will be handled from now on.

#proposition(name: "Standard Model of Floating-Point Arithmetic")[
  Assume round-to-nearest and assume that no overflow, underflow or division by zero occurs.
  Then for all real $x, y$ and every elementary operation $op in {+, -, times, slash}$,
  #eq[$
    "fl"(x op y) = (x op y)(1 + delta), quad abs(delta) <= u,
  $] <eq:fl-model>
  where $"fl"(dot)$ denotes the computed result, provided $x op y$ lies in the normalized range of the system.
] <prop:fl-rounding-model>

#proof[
  Denote by $z = x op y$ the exact result and by $"fl"(z)$ its rounded value, and let $e$ be the exponent of $z$.
  Rounding to nearest moves $z$ by at most half a unit in the last place, so
  $
    abs("fl"(z) - z) <= 1/2 "ulp"(z) <= 1/2 beta^(1-t) abs(z) = u abs(z),
  $
  the second inequality being #link(<lem:relative-spacing>)[*Relative Spacing of Floating-Point Numbers*].
  Setting $delta = ("fl"(z) - z)/z$ gives @eq:fl-model.
]

@eq:fl-model is the pivot of numerical error analysis: every algorithm studied in this notebook is a finite sequence of such operations, so its roundoff error is a product of factors $1 + delta$ whose size is bounded by $u$.
The only question left is how many of these factors accumulate along a computation, which is the subject of *Ch 2*.

#example(name: "IEEE double precision")[
  The standard binary64 format has $beta = 2$, $t = 53$, $L = -1022$ and $U = 1023$.
  Hence $u = 2^(-53) approx 1.11 times 10^(-16)$ and $epsilon_"mach" = 2^(-52) approx 2.22 times 10^(-16)$, which is why a double precision computation is said to carry about sixteen decimal digits of relative accuracy.
  The smallest positive normalized number is $2^(-1022) approx 2.2 times 10^(-308)$ and the largest is $(1 - 2^(-53)) 2^(1024) approx 1.8 times 10^(308)$; values beyond this range overflow, values below it are represented as subnormal numbers with a reduced number of significant digits.
]

#example(name: "The number $0.1$ is not a floating-point number")[
  In base $2$ the fraction $0.1$ has the nonterminating expansion $0.0001100110011 dots_2$, so its stored value is not $0.1$ but the nearest binary64 number, whose decimal expansion is $0.1000000000000000055511151231257827$.
  Since $abs(0.1) in [2^(-4), 2^(-3))$, we have $"ulp"(0.1) = 2^(-55)$, so the representation error does not exceed $2^(-56) approx 1.4 times 10^(-17)$, in agreement with @eq:fl-model.
  The same phenomenon explains why the computed value of $0.1 + 0.2$ is $0.30000000000000004$ and not $0.3$: the two representation errors survive the addition and are then rounded once more.
]

#example(name: "Addition is not associative")[
  Let $u = 2^(-53)$, $a = 1$, $b = 2^(-53)$ and $c = -1$.
  Computing $(a + b) + c$ first forms $1 + 2^(-53)$, a number exactly halfway between two floating-point numbers, which rounds back to $1$; subtracting $c$ then gives $0$.
  Computing $a + (b + c)$ first forms $b + c = -1 + 2^(-53)$, which is representable exactly; adding $a$ then gives $2^(-53) approx 1.11 times 10^(-16)$.
  The two groupings differ by the whole size of the summand, so the order of summation is part of the algorithm and not a matter of taste.
]

#figure(
  image("img/floating-point-spacing.svg", width: 92%),
  caption: [Floating-point numbers in $F(2, 4, -2, 2)$. Top: the grid is uniform inside each decade and doubles its spacing at every power of the base. Bottom: the relative spacing $"ulp"(x) slash abs(x)$ oscillates between $beta^(-t)$ and $beta^(1-t)$, so that the same relative precision is available at every scale.],
) <fig:floating-point-spacing>

#note(title: "Beyond the normal range")[
  Four features of IEEE 754 are deliberately left out of @eq:fl-model, and each of them breaks it in a different way.
  Subnormal numbers, which fill the gap between zero and the smallest normalized number, have fewer than $t$ significant digits, so #link(<lem:relative-spacing>)[*Relative Spacing of Floating-Point Numbers*] fails there and the relative error can be much larger than $u$.
  Overflow produces $infinity$ and underflow may produce zero, and neither is a perturbation of the exact result.
  The value $"NaN"$ propagates through any operation that touches it, so a single invalid operation contaminates the whole computation.
  Finally, the four rounding modes of the standard differ in the bound of #link(<prop:fl-rounding-model>)[*Standard Model of Floating-Point Arithmetic*]: directed rounding replaces $u$ by $beta^(1-t)$, while round-to-nearest, used everywhere below, gives the tighter constant $u$.
]

== Catastrophic Cancellation // 灾难性抵消

The corollary on the relative error of a difference already announced the danger: a small denominator converts negligible absolute errors into a large relative error.
With @eq:fl-model at hand, the size of the amplification can be computed exactly.

#proposition(name: "Amplification of Error by Cancellation")[
  Let $x != y$ be real numbers represented by $tilde(x) = x (1 + delta_1)$ and $tilde(y) = y (1 + delta_2)$ with $abs(delta_i) <= u$, and suppose the subtraction itself is performed exactly.
  Then
  #eq[$
    abs((tilde(x) - tilde(y)) - (x - y)) <= u (abs(x) + abs(y)),
  $] <eq:cancellation-bound>
  so the relative error of the computed difference obeys
  #eq[$
    (abs((tilde(x) - tilde(y)) - (x - y)))/(abs(x - y)) <= u K, quad K = (abs(x) + abs(y))/(abs(x - y)).
  $] <eq:cancellation-factor>
] <prop:cancellation-amplification>

#proof[
  Expanding the perturbation,
  $
    (tilde(x) - tilde(y)) - (x - y) = x delta_1 - y delta_2,
  $
  and the triangle inequality together with $abs(delta_i) <= u$ gives $abs(x delta_1 - y delta_2) <= u (abs(x) + abs(y))$, which is @eq:cancellation-bound.
  Dividing by $abs(x - y)$ produces @eq:cancellation-factor.
]

The factor $K$ is the ratio between the size of the operands and the size of their difference.
When $x$ and $y$ agree in their first $k$ decimal digits, $K$ is of the order of $10^k$, and every one of those digits is destroyed: the computed difference carries only the digits that were never trustworthy in the first place.

The subtraction is not the culprit, and in fact it can be shown to be exact in floating point whenever $y slash 2 <= x <= 2 y$; the damage is done by the representation of the inputs, which the subtraction merely exposes.

#example(name: "A quadratic equation with a badly cancelled root")[
  Consider $x^2 - 2 p x + q = 0$ with $p = 10^8$ and $q = 1$, whose roots are $p ± sqrt(p^2 - q)$.
  The smaller root equals $p - sqrt(p^2 - q) = q slash (p + sqrt(p^2 - q)) approx 5 times 10^(-9)$, and the two terms in the subtraction differ by less than their own representation error $u p approx 1.1 times 10^(-8)$.
  In double precision the quantity $p^2 - q = 10^16 - 1$ is not representable, since the spacing near $10^16$ is $2$; it rounds back to $10^16$, whose square root is exactly $10^8$.
  The computed smaller root is therefore $0$, an error of one hundred percent, while the larger root is computed accurately.
  Dividing the constant term by the large root, $x_- = q slash (p + sqrt(p^2 - q))$, computes the same number with full relative accuracy, because it replaces a subtraction of nearly equal quantities by a sum and a division.
]

#example(name: "A trigonometric expression near zero")[
  The function $(1 - cos x) slash x^2$ tends to $1 slash 2$ as $x -> 0$, yet a direct evaluation at $x = 10^(-4)$ fails.
  Here $cos x approx 1 - x^2 slash 2$, so $1 - cos x approx 5 times 10^(-9)$, while the absolute error in the computed cosine is of the order of $u approx 1.1 times 10^(-16)$.
  The relative error of the numerator is thus of the order of $2 times 10^(-8)$, and about eight significant digits are lost before the division by $x^2$ is even performed.
  The identity $1 - cos x = 2 sin^2 (x slash 2)$ turns the expression into $(1 slash 2) (sin (x slash 2) slash (x slash 2))^2$, in which no subtraction of nearby numbers occurs and the limiting value is obtained with full accuracy.
]

The two examples illustrate the three standard remedies, all of which amount to replacing a subtraction of nearby numbers by an operation that does not cancel:

- *Rationalization.* Multiply by the conjugate, as in the quadratic example, to move the small difference to the denominator.
- *Trigonometric or algebraic identities.* Use $1 - cos x = 2 sin^2 (x slash 2)$ or $1 - e^x = (e^x - 1)$ series forms to express the difference as a product.
- *Series expansion.* Replace the difference by its leading Taylor terms when the argument is known to be small.

#caution[
  Cancellation is not by itself a defect of an algorithm.
  The factor $K$ in @eq:cancellation-factor belongs to the problem, not to the method: whenever the answer is genuinely much smaller than the data, some of the input information must be lost, and no rearrangement can create digits that were never present.
  The part of the loss that can be avoided is the part contributed by the algorithm, and separating the two contributions requires the notion of condition number developed in *Ch 2*.
]

== Algorithm Design Techniques // 算法设计技术

The preceding sections supply both the diagnosis and the cure: roundoff error enters through individual operations, and its effect is governed by how the operands relate to the result.
The following principles collect the consequences, and each of them is a statement about the shape of a formula rather than about the machine.

- *Avoid subtracting nearly equal numbers.* Rewrite the expression whenever the answer is a small difference of large quantities, as in the quadratic example above.
- *Avoid adding a small number to a large one.* The small term disappears once it falls below half a unit in the last place of the large one.
- *Reduce the number of operations.* Every operation potentially injects a factor $1 + delta$, so shorter formulas accumulate less error and also run faster.
- *Avoid dividing by a small quantity.* A small denominator amplifies whatever error the numerator already carries, in the same way that a small difference does.
- *Choose an algorithm whose error growth is controlled.* Two formulas for the same quantity may differ by many orders of magnitude in accuracy; this principle is made precise by the notion of stability in *Ch 2*.

The second principle has a quantitative form that explains why summation order matters.

#example(name: "A small number added to a large one")[
  In double precision $u = 2^(-53) approx 1.11 times 10^(-16)$, so a unit added to $10^16$ is smaller than half the spacing at that scale, and
  $
    (10^16 + 1) - 10^16 = 0, quad "while" quad 10^16 + (1 - 10^16) = 2^(-53).
  $
  The same effect destroys the tail of a long sum: adding $10^6$ copies of $1$ to $10^16$ one at a time leaves the value $10^16$ unchanged, because each individual increment $1$ is below the rounding threshold, whereas summing the small terms first and adding the total once gives the correct answer.
]

#note(title: "Compensated summation")[
  When the order of the summands cannot be chosen, the lost low-order digits can be recovered explicitly.
  Kahan's compensated summation keeps a running correction term and adds it back at each step, which reduces the error growth of a sum of $n$ terms from $O(n u)$ to $O(u)$ independent of $n$.
  The price is one extra addition and one extra subtraction per term, which illustrates the general trade-off between accuracy and operation count.
]

The third principle is particularly effective for polynomials, where the same value can be computed by radically different numbers of operations.

#proposition(name: "Horner Scheme")[
  Let $p(x) = a_0 + a_1 x + dots + a_n x^n$ with $a_n != 0$.
  Then
  #eq[$
    p(x) = a_0 + x (a_1 + x (a_2 + dots + x (a_(n-1) + a_n x) dots )),
  $] <eq:horner>
  and this nested form requires exactly $n$ multiplications and $n$ additions.
] <prop:horner-scheme>

Evaluating the powers separately and then summing costs $n (n+1) slash 2$ multiplications plus $n$ additions, so the saving grows quadratically with the degree.
The advantage is not only speed: fewer operations mean fewer rounding factors, and the nested form also avoids forming the large intermediate powers $x^k$.

#example(name: "Horner evaluation")[
  Let $p(x) = 2 x^3 - 3 x^2 + 4 x - 5$ and $x = 1.37$.
  The nested form gives
  $
    ((2 dot 1.37 - 3) dot 1.37 + 4) dot 1.37 - 5 = -0.007994,
  $
  while evaluating $2 x^3$, $3 x^2$ and $4 x$ separately and adding them gives the same value with three times as many multiplications.
  The difference is invisible here, but the saved operations matter when $p$ is evaluated millions of times, or when $n$ is large and the intermediate powers $x^k$ overflow or lose significance.
]

Finally, the tension between truncation and roundoff gives the last principle a quantitative form.

#proposition(name: "Optimal Step Size for a Difference Quotient")[
  Let $f$ be twice continuously differentiable with $abs(f'') <= M$ on the interval of interest, and let $epsilon$ be a bound for the absolute error in each computed value of $f$.
  The total error of the forward difference $(f(x + h) - f(x)) slash h$ is then approximately
  $
    E(h) approx (M h)/2 + (2 epsilon)/h,
  $
  which is minimized at
  #eq[$
    h^* = 2 sqrt(epsilon slash M).
  $] <eq:optimal-step-size>
] <prop:optimal-step-size>

#proof[
  The first term is the truncation error, obtained from $f(x + h) = f(x) + h f'(x) + (h^2 slash 2) f''(xi)$ for some $xi$ between $x$ and $x + h$.
  The second term is the roundoff error: each of the two function values carries an absolute error of at most $epsilon$, so their difference carries at most $2 epsilon$, and the division by $h$ divides the bound by $h$.
  Differentiating $E$ gives $E'(h) = M slash 2 - 2 epsilon slash h^2$, which vanishes at $h^* = 2 sqrt(epsilon slash M)$, and $E''(h) = 4 epsilon slash h^3 > 0$ confirms that this is a minimum.
  The minimal error is $E(h^*) = 2 sqrt(epsilon M)$.
]

#figure(
  image("img/optimal-step-size.svg", width: 66%),
  caption: [The two error contributions of a forward difference quotient. Truncation grows linearly in $h$ while roundoff decays as $epsilon slash h$, so the total error has a minimum at $h^* = 2 sqrt(epsilon slash M)$. No choice of step size can push the error below $2 sqrt(epsilon M)$, which for double precision is of the order of $10^(-8)$ when $M$ is of order one.],
) <fig:optimal-step-size>

For double precision with $epsilon approx 10^(-16)$ and $M$ of order one, the optimal step is about $2 times 10^(-8)$ and the best achievable accuracy is about $10^(-8)$, which is eight digits worse than the machine precision.
This is the first instance of a phenomenon that recurs throughout the notebook: accuracy is not a monotone function of effort, and pushing a parameter to its limit can make the result worse.

#caution[
  The constant in @eq:optimal-step-size depends on the formula and on the bound $M$, and the central difference quotient, whose truncation error is of order $h^2$, leads to $h^* = (3 epsilon slash M)^(1 slash 3)$ instead.
  The formula is therefore a scaling law, not a prescription: what matters is the order of magnitude of $h^*$, and the fact that the two errors balance there.
]

The last principle is made quantitative in *Ch 2*, where the condition number separates the difficulty of a problem from the quality of an algorithm.
A further technique, extrapolation, cancels the leading truncation term instead of shrinking it; it is developed in *Richardson Extrapolation and Romberg Integration*.

= Norms, Conditioning and Stability // 范数、条件数与稳定性

#counter(math.equation).update(0)

The error analysis of the previous chapter measured the deviation of a single computed number from its exact value.
To compare vectors and matrices, and above all to compare whole computations, that notion of distance must be replaced by a norm.
At the same time, a single question must be split into two: how sensitive is the problem, and how good is the algorithm.

This chapter supplies four tools that answer it:
- *norms*, which measure vectors and matrices;
- *the order of convergence*, which is the language in which iterative methods are compared;
- *forward and backward error*, which separate the error of the answer from the perturbation of the data;
- *the condition number*, which is a property of the problem alone.

The chapter closes with the definition of stability, which classifies algorithms once the difficulty of the problem has been factored out.

The single idea behind all four tools is the inequality
$
  "forward error" <= "condition number" times "backward error",
$
which says that an algorithm can never be blamed for more than the sensitivity of its problem allows, and that it should never be blamed for less either.
Every result of this chapter is a quantitative version of this sentence.

== Matrix Preliminaries // 矩阵预备

=== Norms and Inner Products // 范数与内积

An error bound for a scalar is a number; an error bound for a vector or a matrix must be a single number that summarizes many components.
Such a summary is what a norm provides.

The basic definitions belong to *Algèbre Linéaire*:
- a *norm* is non-negative, vanishes only at the zero vector, is absolutely homogeneous and satisfies the triangle inequality;
- an *inner product* is symmetric, linear in its first argument, positive definite, and induces $||x|| = sqrt(⟨x, x⟩)$;
- the *Cauchy–Schwarz inequality* $abs(⟨x, y⟩) <= ||x|| ||y||$ is proved there and will be used freely below.

The general theory of inner product and Hilbert spaces belongs to *Analyse Fonctionnelle*; the finite-dimensional theory is developed in *Algèbre Linéaire*.

The most used norms on $bb(R)^n$ are the $p$-norms
#eq[$
  ||x||_p = (sum_(i=1)^n abs(x_i)^p)^(1 slash p), quad 1 <= p < oo,
$] <eq:p-norm>

The limiting case $p -> oo$ gives the maximum norm $||x||_oo = max_(1 <= i <= n) abs(x_i)$.

That @eq:p-norm indeed defines a norm is Minkowski's inequality, which belongs to the theory of $L^p$ spaces and is proved there; only the triangle inequality is not immediate.

On functions for which the integrals converge, a positive weight $w$ on $(a, b)$ with all moments $integral_a^b w(x) x^k dif x$ finite defines the weighted inner product and square norm
#eq[$
  ⟨ f, g ⟩_w = integral_a^b w(x) f(x) g(x) dif x, quad ||f||_(2,w) = sqrt(⟨ f, f ⟩_w).
$] <eq:weighted-inner-product>

The unweighted case $w = 1$ is the default.
All constructions of *Continuous Least-Squares Approximation* use this inner product.

#definition(name: "Equivalent Norms")[
  Two norms $||dot||_a$ and $||dot||_b$ on the same vector space $V$ are *equivalent* if there exist constants $c, C > 0$ such that
  $
    c ||x||_b <= ||x||_a <= C ||x||_b, quad x in V.
  $
] <def:equivalent-norms>

#theorem(name: "Equivalence of Norms in Finite Dimension")[
  All norms on a finite-dimensional real vector space are equivalent.
  In particular, on $bb(R)^n$, for every norm $||dot||$ there are constants $c, C > 0$ such that
  $
    c ||x||_oo <= ||x|| <= C ||x||_oo, quad x in bb(R)^n.
  $
] <thm:finite-dimensional-norm-equivalence>

#proof[
  Let $e_1, dots, e_n$ be a basis of $bb(R)^n$ and write $x = sum_(i=1)^n x_i e_i$.
  By the triangle inequality and absolute homogeneity,
  $
    ||x|| <= sum_(i=1)^n abs(x_i) ||e_i|| <= C ||x||_oo, quad C = sum_(i=1)^n ||e_i||.
  $
  Hence the norm is continuous with respect to $||dot||_oo$.
  On the compact unit sphere $S = {x in bb(R)^n : ||x||_oo = 1}$ it attains a positive minimum $c$, and scaling gives $||x|| >= c ||x||_oo$ for every $x$.
  Thus every norm is equivalent to $||dot||_oo$, and applying this comparison to any two norms gives the general statement.
]

// TODO(migrate): 范数等价性的定义与有限维范数等价定理应放在 Analyse Fonctionnelle
// 的 Equivalent Norms and Basic Examples 一节；该笔记尚未完成，故暂放此处，完成后迁移。
The constants in #link(<thm:finite-dimensional-norm-equivalence>)[*Equivalence of Norms in Finite Dimension*] depend on $n$.
For the standard norms, for instance,
- $||x||_oo <= ||x||_2 <= sqrt(n) ||x||_oo$;
- $||x||_2 <= ||x||_1 <= sqrt(n) ||x||_2$.

In numerical analysis the constants matter, because a bound proved in one norm may deteriorate by a factor $sqrt(n)$ or $n$ when restated in another.
This is why every error bound below states explicitly which norm is used, and why the choice of norm is part of the design of an algorithm rather than a cosmetic matter.

For matrices the analogous construction takes the norm of the image of a vector.

#definition(name: "Induced Matrix Norm")[
  Let $||dot||$ be a norm on $bb(R)^n$ and on $bb(R)^m$, and let $A in bb(R)^(m times n)$.
  The *matrix norm induced by* $||dot||$, also called the *subordinate norm*, is
  #eq[$
    ||A|| = sup_(x != 0) (||A x||)/(||x||) = sup_(||x|| = 1) ||A x||.
  $] <eq:induced-norm>
] <def:matrix-norm>

The induced norm has a direct geometric meaning: it is the largest factor by which $A$ can stretch a vector.
For the three norms above the supremum can be computed explicitly.

#proposition(name: "Formulas for Induced Norms")[
  For $A = (a_(i j))_(m times n)$,
  $
    ||A||_1 = max_(1 <= j <= n) sum_(i=1)^m abs(a_(i j)), quad ||A||_oo = max_(1 <= i <= m) sum_(j=1)^n abs(a_(i j)), quad ||A||_2 = sqrt(rho(A^"T" A)).
  $
  The first two are the largest column sum and the largest row sum respectively, and $rho$ denotes the spectral radius.
] <prop:induced-norm-formulas>

The formulas for $p = 1$ and $p = oo$ follow by pushing the absolute values through the sum, since each is attained by concentrating the mass of $x$ on a single entry.
The formula for $p = 2$ is the singular value characterization of the Euclidean norm and is proved in *Algèbre Linéaire*; it shows that $||A||_2$ is the largest singular value of $A$.

A fourth norm is often used because it is cheap to compute, although it is not induced by any vector norm.

#definition(name: "Frobenius Norm")[
  The *Frobenius norm* of $A = (a_(i j))_(m times n)$ is
  $
    ||A||_"F" = (sum_(i=1)^m sum_(j=1)^n abs(a_(i j))^2)^(1 slash 2).
  $
] <def:frobenius-norm>

#lemma(name: "Submultiplicativity")[
  Let $||dot||$ be an induced matrix norm.
  Then for all compatible $A, B$ and all $x$,
  $
    ||A x|| <= ||A|| ||x||, quad ||A B|| <= ||A|| ||B||.
  $
] <lem:submultiplicativity>

#proof[
  The first inequality is immediate from @eq:induced-norm when $x != 0$ and trivial when $x = 0$.
  For the second, apply the first twice: $||A B x|| <= ||A|| ||B x|| <= ||A|| ||B|| ||x||$, and take the supremum over $||x|| = 1$.
]

#figure(
  image("img/unit-balls.svg", width: 54%),
  caption: [The unit balls of the $1$-, $2$- and $oo$-norms in $bb(R)^2$. The diamond, the disc and the square are all convex and centrally symmetric, and each is the unit ball of some norm. The induced matrix norm @eq:induced-norm is the largest stretch factor of such a ball, which is why $||A||_1$ and $||A||_oo$ are read off from columns and rows.],
) <fig:unit-balls>

=== Spectral Radius // 谱半径

The quantity that governs the convergence of iterative methods is not a norm but the spectral radius, and the two are linked by an inequality that will be used repeatedly.

#definition(name: "Spectral Radius")[
  For $A in bb(R)^(n times n)$ with eigenvalues $lambda_1, dots, lambda_n$, the *spectral radius* is
  $
    rho(A) = max_(1 <= i <= n) abs(lambda_i).
  $
] <def:spectral-radius>

#theorem(name: "Spectral Radius and Norms")[
  Let $A in bb(R)^(n times n)$.
  Then $rho(A) <= ||A||$ for every induced norm, and for every $epsilon > 0$ there exists an induced norm with $||A|| <= rho(A) + epsilon$.
] <thm:spectral-radius-norm>

#proof[
  *First claim.* Let $lambda$ be an eigenvalue of largest modulus and $x$ a corresponding eigenvector.
  Then $abs(lambda) ||x|| = ||A x|| <= ||A|| ||x||$, and dividing by $||x|| != 0$ gives $rho(A) <= ||A||$.

  *Second claim.* Over $bb(C)$ the matrix $A$ is similar to an upper triangular matrix $T$ whose diagonal entries are the eigenvalues, say $A = S T S^(-1)$.
  For $D_epsilon = "diag"(1, epsilon, epsilon^2, dots, epsilon^(n-1))$ the matrix $D_epsilon^(-1) T D_epsilon$ has the same diagonal and off-diagonal entries multiplied by powers of $epsilon$, hence its row sums tend to $rho(A)$ as $epsilon -> 0$.
  Since $||B||_oo$ is the largest row sum, the norm $||x||_epsilon = ||D_epsilon^(-1) S^(-1) x||_oo$ satisfies the claim.
]

#proposition(name: "Properties of the Spectral Radius")[
  Let $A in bb(R)^(n times n)$.
  (1) If $A$ is symmetric, then $||A||_2 = rho(A)$.
  (2) $lim_(k -> oo) A^k = O$ if and only if $rho(A) < 1$, where $O$ denotes the zero matrix.
] <prop:spectral-radius-properties>

#proof[
  *Symmetric case.* A symmetric matrix has an orthonormal eigenbasis and real eigenvalues, so $A = Q Lambda Q^"T"$ with $Q$ orthogonal and $Lambda$ diagonal.
  Then $A^"T" A = A^2 = Q Lambda^2 Q^"T"$, so $rho(A^"T" A) = rho(A)^2$.
  By #link(<prop:induced-norm-formulas>)[*Formulas for the Induced Norms*], $||A||_2 = sqrt(rho(A^"T" A)) = rho(A)$.

  *Powers.* If $rho(A) < 1$, choose $epsilon > 0$ with $rho(A) + epsilon < 1$; #link(<thm:spectral-radius-norm>)[*Spectral Radius and Norms*] gives an induced norm with $||A|| <= rho(A) + epsilon < 1$.
  Then $||A^k|| <= ||A||^k -> 0$ by submultiplicativity, so $A^k -> O$.
  Conversely, if $A^k -> O$ and $lambda$ is an eigenvalue of $A$ with eigenvector $x != 0$, then $A^k x = lambda^k x -> 0$, hence $abs(lambda) < 1$; therefore $rho(A) < 1$.
]

#proposition(name: "Matrix Sequence Convergence in Norms")[
  Let $(A_k)$ be a sequence in $bb(R)^(n times n)$ and $A in bb(R)^(n times n)$.
  Then $A_k -> A$ entrywise if and only if $||A_k - A|| -> 0$ for one matrix norm, and then the convergence holds for every matrix norm.
] <prop:matrix-sequence-norm>

#proof[
  Identify a matrix with its $n^2$ entries; entrywise convergence is convergence in the maximum norm on $bb(R)^(n^2)$.
  Every matrix norm is a norm on the finite-dimensional space $bb(R)^(n^2)$, so by #link(<thm:finite-dimensional-norm-equivalence>)[*Equivalence of Norms in Finite Dimension*] all matrix norms are equivalent to the maximum norm.
  Hence convergence in one matrix norm is equivalent to entrywise convergence and therefore to convergence in every matrix norm.
]

#caution[
  The spectral radius is not a norm: for $A = mat(0, 1; 0, 0)$ we have $rho(A) = 0$ while $A != 0$.
  It nevertheless controls the asymptotic behaviour of powers, as #link(<prop:spectral-radius-properties>)[*Properties of the Spectral Radius*] records, which is why the convergence of the iterative methods of *Ch 8* is stated in terms of $rho$ rather than of $norm(dot)$.
]

#example(name: "Four norms of a small matrix")[
  Let $A = mat(1, 2; 3, 4)$.
  Its column sums are $4$ and $6$, so $||A||_1 = 6$; its row sums are $3$ and $7$, so $||A||_oo = 7$; and $||A||_"F" = sqrt(30) approx 5.477$.
  The eigenvalues solve $lambda^2 - 5 lambda - 2 = 0$, giving $lambda approx 5.372$ and $lambda approx -0.372$, so $rho(A) approx 5.372$.
  Finally $A^"T" A = mat(10, 14; 14, 20)$ has eigenvalues $29.866$ and $0.134$, so $||A||_2 = sqrt(29.866) approx 5.465$.
  The four numbers differ, and none of the inequalities $rho(A) <= ||A||_2 <= ||A||_"F"$ is an equality here.
]

=== Matrix Classes // 矩阵类

#definition(name: "Diagonal Dominance")[
  A matrix $A in bb(R)^(n times n)$ is *strictly diagonally dominant* if
  $
    abs(a_(i i)) > sum_(j != i) abs(a_(i j)), quad i = 1, dots.c, n.
  $
  It is *weakly diagonally dominant* if the inequalities hold with $>=$, and *irreducibly diagonally dominant* if it is irreducible, weakly diagonally dominant, and strictly dominant in at least one row.
] <def:diagonal-dominance>

#definition(name: "Irreducible Matrix")[
  A matrix $A in bb(R)^(n times n)$ is *irreducible* if its directed graph, with an edge $i -> j$ whenever $a_(i j) != 0$, is strongly connected: for every pair $i, j$ there is a path of nonzero entries from $i$ to $j$.
  Equivalently, there is no permutation matrix $P$ for which $P A P^"T"$ is block upper triangular with two nonempty square diagonal blocks.
] <def:irreducible-matrix>

#theorem(name: "Nonsingularity under Diagonal Dominance")[
  Let $A in bb(R)^(n times n)$ be strictly diagonally dominant or irreducibly diagonally dominant in the sense of #link(<def:diagonal-dominance>)[*Diagonal Dominance*].
  Then $A$ is nonsingular.
] <thm:dd-nonsingular>

#proof[
  Suppose $A x = 0$ with $x != 0$, and choose $k$ with $abs(x_k) = max_i abs(x_i) > 0$.
  Then
  $
    abs(a_(k k)) abs(x_k) = abs(sum_(j != k) a_(k j) x_j) <= sum_(j != k) abs(a_(k j)) abs(x_j) <= abs(x_k) sum_(j != k) abs(a_(k j)).
  $
  Dividing by $abs(x_k)$ gives $abs(a_(k k)) <= sum_(j != k) abs(a_(k j))$, contradicting strict diagonal dominance.
  In the irreducible case, equality must hold throughout, so every $j$ with $a_(k j) != 0$ also attains the maximal modulus; irreducibility propagates this to every index, contradicting the row that is strictly dominant.
  Hence $A x = 0$ has only the zero solution.
]

The key ingredient for the irreducible case is a property of nonnegative matrices.

#lemma(name: "Irreducible Nonnegative Matrix with Row Sums at Most One")[
  Let $M >= 0$ be irreducible with $M bold(1) <= bold(1)$ and with strict inequality in at least one row.
  Then $rho(M) < 1$.
] <lem:irreducible-nonnegative-rho>

#proof[
  By the Perron–Frobenius theorem, $M$ has a positive eigenvalue $rho(M)$ with a positive eigenvector $v$, so $M v = rho(M) v$.
  Let $v_k = max_i v_i$.
  Then
  $
    rho(M) v_k = sum_j m_(k j) v_j <= (sum_j m_(k j)) v_k <= v_k,
  $
  so $rho(M) <= 1$.
  If $rho(M) = 1$, equality must hold throughout: row $k$ has sum one and every $j$ with $m_(k j) > 0$ satisfies $v_j = v_k$.
  The same argument at those $j$ shows that all indices reachable from $k$ have $v_j = v_k$ and row sum one; irreducibility makes every index reachable, contradicting the strict inequality in some row.
  Hence $rho(M) < 1$.
]

== Rates of Convergence // 收敛阶

Most algorithms of the sequel do not compute an answer in finitely many exact steps; they generate a sequence of approximations.
Comparing such algorithms requires a precise notion of how fast the sequence approaches its limit, and that notion is the order of convergence promised in *Ch 1*.

#definition(name: "Order of Convergence")[
  Let $x_k -> x^*$ with $x_k != x^*$ for all $k$.
  The sequence has *order of convergence* $p >= 1$ and *rate* $C$ if
  $
    lim_(k -> oo) (||x_(k+1) - x^*||)/(||x_k - x^*||^p) = C,
  $
  with $0 < C < oo$ when $p > 1$ and $0 < C < 1$ when $p = 1$.
  The case $p = 1$ is called *linear* convergence, $1 < p < 2$ *superlinear* convergence, and $p = 2$ *quadratic* convergence.
] <def:order-of-convergence>

The order is best understood in terms of digits, because that is how accuracy is reported in practice.

#proposition(name: "Digits Gained per Step")[
  Let $e_k = ||x_k - x^*||$ and suppose $e_(k+1) approx C e_k^p$.
  Then
  $
    log_10 e_(k+1) approx p log_10 e_k + log_10 C,
  $
  so that asymptotically the number of correct decimal digits is multiplied by $p$ at each step.
  For linear convergence the number of digits gained per step is $-log_10 C$.
] <prop:digits-per-step>

#proof[
  Take logarithms in $e_(k+1) approx C e_k^p$.
  The additive term $log_10 C$ is negligible compared with $p log_10 e_k$ when $e_k$ is small and $p > 1$, and it is the whole story when $p = 1$.
]

#example(name: "Linear versus quadratic")[
  The sequence $x_k = 2^(-k)$ converges linearly to zero with rate $C = 1 slash 2$, so it gains $log_10 2 approx 0.301$ digits per step: a hundred iterations buy thirty digits.

  Newton's iteration for $sqrt(2)$, started at $x_0 = 1$, gives
  $x_1 = 1.5$, $x_2 approx 1.41667$, $x_3 approx 1.4142157$, $x_4 approx 1.41421356237$,
  whose errors are $8.6 times 10^(-2)$, $2.5 times 10^(-3)$, $2.1 times 10^(-6)$ and $1.6 times 10^(-12)$.
  The number of correct digits is roughly $1$, $3$, $6$, $12$: it doubles at each step, which is the practical meaning of quadratic convergence.
]

#note(title: "Two meanings of order")[
  The word *order* is used in two different senses in numerical analysis, and both are powers of a small quantity:
  - for an iterative method the small quantity is the current error, and the order $p$ introduced in #link(<def:order-of-convergence>)[*Order of Convergence*] controls how fast the iteration converges;
  - for a discretization the small quantity is the step size $h$, and the order $p$ in a bound of the form $abs("error") <= C h^p$ controls how fine the mesh must be.

  The two are unified by the same question, namely how many digits one unit of extra work buys, and the estimates of *Ch 6* and *Ch 11* are of the second type while those of *Ch 8* and *Ch 10* are of the first.
]

#caution[
  Quadratic convergence has two limitations:
  - it is local: it holds once the iterate is close enough to the root, and says nothing about the first steps;
  - it degrades in finite precision: once $e_k$ reaches the level $u$ of the roundoff error no iteration can improve it, and further steps may oscillate or diverge away from the root.

  An iteration is therefore stopped when the increment falls below a tolerance related to $u$, not when it becomes as small as possible.
]

== Forward and Backward Error // 前向误差与后向误差

A computed answer can be described in two ways:
- how far it is from the exact answer;
- which slightly different problem it solves exactly.

The first description is the forward error, the second the backward error, and the second is the one that can be measured without knowing the exact answer.

#definition(name: "Forward Error")[
  Let $x$ be the exact solution of a problem and $hat(x)$ a computed approximation.
  The *forward error* is the difference $x - hat(x)$, measured in a norm suited to the answer.
] <def:forward-error>

The forward error is what a user cares about, and it is exactly what cannot be computed, since $x$ is unknown.
Wilkinson's idea was to reverse the point of view: instead of asking how wrong the answer is, ask how much the data would have to be changed for the answer to be right.

#definition(name: "Backward Error")[
  Let a problem be represented by a map $f : X -> Y$ and let $hat(y)$ be the computed value of $y = f(x)$.
  Any $Delta x$ satisfying $f(x + Delta x) = hat(y)$ is called a *backward perturbation* of the data, and the *backward error* is the norm of the smallest such perturbation, usually reported relative to $||x||$.
] <def:backward-error>

#definition(name: "Backward Stable Algorithm")[
  An algorithm computing $f(x)$ is *backward stable* if the computed value equals $f(x + Delta x)$ for some $Delta x$ with
  $
    ||Delta x|| <= c(n) u ||x||,
  $
  where $u$ is the unit roundoff and $c(n)$ is a modest function of the size of the problem.
] <def:backward-stability>

The standard model of Chapter 1 is exactly a statement of backward stability for a single operation, and this is where the promise made there is kept.

#proposition(name: "Elementary Operations are Backward Stable")[
  Under the standard model @eq:fl-model, each of the four elementary operations is backward stable with $c = 1$: for $op in {+, -, times, slash}$ and for $x op y != 0$ there exist relative perturbations $abs(Delta x) <= u abs(x)$ and $abs(Delta y) <= u abs(y)$ such that
  $
    "fl"(x op y) = (x + Delta x) op (y + Delta y)
  $
  exactly.
] <prop:fl-backward-stable>

#proof[
  Write $"fl"(x op y) = (x op y)(1 + delta)$ with $abs(delta) <= u$ by @eq:fl-model.
  For multiplication and division it suffices to perturb one operand: $(x(1 + delta)) dot y = x y (1 + delta)$ and $(x(1 + delta)) slash y = (x slash y)(1 + delta)$.
  For addition and subtraction, perturb both operands by the same factor: $(x(1 + delta)) ± (y(1 + delta)) = (x ± y)(1 + delta)$.
  In each case the computed value is the exact value of the operation applied to the perturbed operands.
]

Backward stability is therefore a property of the arithmetic, not of the algorithm.
It is inherited by any finite sequence of operations: the whole computation is the exact computation for slightly perturbed input data.

The error analysis of an algorithm then reduces to bounding the size of that perturbation.

#example(name: "Backward error of a dot product")[
  Let $s = sum_(i=1)^n x_i y_i$ and compute it as the sum of the computed products.
  Collecting the rounding factors, $hat(s) = sum_i x_i y_i (1 + delta_i)$ with $abs(delta_i) <= n u$ to first order, so $hat(s)$ is the exact dot product of $x$ with a vector $tilde(y)$ satisfying $abs(tilde(y)_i - y_i) <= n u abs(y_i)$.
  The backward error is small, of order $n u$, and yet the forward error obeys
  $
    abs(s - hat(s)) <= n u sum_(i=1)^n abs(x_i y_i),
  $
  whose right-hand side involves the sum of absolute values and not $abs(s)$.

  When the terms cancel, this bound is enormous compared with $abs(s)$: the algorithm is backward stable and still inaccurate.
]

The distinction is sharpest for linear systems, where two different measures of the error are routinely confused.

#definition(name: "Residual")[
  Let $A x = b$ with $A$ invertible, and let $hat(x)$ be a computed solution.
  The vector
  $
    r = b - A hat(x)
  $
  is the *residual* of $hat(x)$.
] <def:residual>

For a linear system the residual measures how far $hat(x)$ is from solving the given system, which is precisely a backward error: $A hat(x) = b + Delta b$ with $Delta b = -r$.
The error $x - hat(x)$, by contrast, is a forward error.
The two can differ by a factor as large as the condition number of $A$.

#example(name: "A small residual does not imply a small error")[
  Let
  $
    A = mat(1, 1; 1, 1 + 10^(-3)), quad b = mat(2; 2 + 10^(-3)),
  $
  whose exact solution is $x = (1, 1)$.
  Take $hat(x) = (1 + delta, 1 - delta)$ with $delta = 1 slash 2$.
  Then $A hat(x) = (2, 2 + 10^(-3) - 10^(-3) delta)$, so $r = (0, 10^(-3) delta) = (0, 5 times 10^(-4))$ and the relative residual is $||r||_oo slash ||b||_oo approx 1.8 times 10^(-4)$.
  The relative error, however, is $||x - hat(x)||_oo slash ||x||_oo = 0.5$, more than three orders of magnitude larger.

  The perturbation of the data that explains the answer is tiny, but the problem amplifies it.
]

#note(title: "Wilkinson's programme")[
  Backward error analysis converts a question about the accuracy of an algorithm into a question about the size of an equivalent perturbation.

  This is what makes Gaussian elimination analysable despite its notorious growth of intermediate quantities: it is backward stable with a modest constant, so any inaccuracy in the computed solution is attributable to the sensitivity of the system.
  That sensitivity is measured by the condition number, which is the subject of the next section.
]

== Condition Number and Ill-Conditioned Problems // 条件数与病态问题

The backward error of the previous section measures the algorithm; the condition number measures the problem.

The two combine into a single inequality, which is the reason for introducing either of them.

#definition(name: "Condition Number of a Problem")[
  Let $f : X -> Y$ be a problem, and let $x != 0$ with $f(x) != 0$.
  The *relative condition number* of $f$ at $x$ is
  #eq[$
    kappa(x) = lim_(delta -> 0) sup_(||Delta x|| <= delta) (||f(x + Delta x) - f(x)|| slash ||f(x)||)/(||Delta x|| slash ||x||).
  $] <eq:condition-number>
  A problem with a small condition number is called *well conditioned*, one with a large condition number *ill conditioned*.
] <def:condition-number>

For a differentiable problem the limit is a derivative ratio, namely $kappa(x) = ||f'(x)|| ||x|| slash ||f(x)||$.
Thus the condition number is the ratio between the relative change of the answer and the relative change of the data.

#theorem(name: "The Fundamental Inequality")[
  Let $f$ be differentiable at $x$ and let an algorithm compute $f(x)$ with backward error $||Delta x|| <= c u ||x||$, so that $hat(y) = f(x + Delta x)$.
  Then the relative forward error satisfies
  #eq[$
    (||hat(y) - f(x)||)/(||f(x)||) <= kappa(x) c u + O(u^2).
  $] <eq:fundamental-inequality>
] <thm:fundamental-inequality>

#proof[
  Expanding to first order, $f(x + Delta x) = f(x) + f'(x) Delta x + O(||Delta x||^2)$, hence
  $
    ||hat(y) - f(x)|| <= ||f'(x)|| ||Delta x|| + O(u^2) <= ||f'(x)|| c u ||x|| + O(u^2).
  $
  Dividing by $||f(x)||$ and inserting $kappa(x) = ||f'(x)|| ||x|| slash ||f(x)||$ gives @eq:fundamental-inequality.
]

@eq:fundamental-inequality is the sentence announced in the introduction: the forward error is bounded by the product of the sensitivity of the problem and the backward error of the algorithm.

A backward stable algorithm is therefore optimal up to the constant $c$; nothing better can be achieved in the same arithmetic, and the remaining error belongs to the problem.

#example(name: "The square root is perfectly conditioned")[
  For $f(x) = sqrt(x)$ with $x > 0$ we have $f'(x) = 1 slash (2 sqrt(x))$, so
  $
    kappa(x) = 1/(2 sqrt(x)) dot x/sqrt(x) = 1/2.
  $
  A relative perturbation of the data of size $u$ produces a relative change of the answer of about $u slash 2$, whatever the size of $x$.
  Taking a square root never loses digits, which is why the operation appears in so many stabilizations of formulas.
]

#example(name: "Subtraction is ill conditioned when it cancels")[
  For $f(x_1, x_2) = x_1 - x_2$ measured in the $1$-norm on the data, a perturbation satisfies $abs(Delta f) <= ||Delta x||_1$, so
  $
    kappa(x) = (abs(x_1) + abs(x_2))/(abs(x_1 - x_2)).
  $
  This is exactly the amplification factor $K$ of *Catastrophic Cancellation*, now identified as a property of the map $f$ rather than of any particular formula.

  The condition number is small when the two numbers are far apart and unbounded when they are close, which confirms the conclusion reached there: no rearrangement can rescue a genuinely ill-conditioned subtraction, and a rearrangement is needed precisely when the cancellation is avoidable.
]

The same analysis applies to linear systems, where the condition number of the matrix governs everything.

#proposition(name: "Condition Number of a Linear System")[
  Let $A in bb(R)^(n times n)$ be invertible, $b != 0$ and $x = A^(-1) b$, and let $kappa(A) = ||A|| ||A^(-1)||$ for a fixed induced norm.
  If $b$ is perturbed by $Delta b$ and $Delta x$ denotes the resulting change of the solution, then
  #eq[$
    (||Delta x||)/(||x||) <= kappa(A) (||Delta b||)/(||b||).
  $] <eq:linear-system-b-perturbation>
  If in addition $A$ is perturbed by $Delta A$ with $||A^(-1)|| ||Delta A|| < 1$, then
  #eq[$
    (||Delta x||)/(||x||) <= (kappa(A))/(1 - kappa(A) (||Delta A||)/(||A||)) ((||Delta A||)/(||A||) + (||Delta b||)/(||b||)).
  $] <eq:linear-system-a-perturbation>
] <prop:linear-system-condition>

#proof[
  From $A (x + Delta x) = b + Delta b$ and $A x = b$ we get $Delta x = A^(-1) Delta b$, hence $||Delta x|| <= ||A^(-1)|| ||Delta b||$.
  Since $b = A x$ gives $||b|| <= ||A|| ||x||$, that is $1 slash ||x|| <= ||A|| slash ||b||$, multiplying the two bounds yields @eq:linear-system-b-perturbation.

  The second bound combines this estimate with the perturbation of $A$; the denominator accounts for the possibility that $A + Delta A$ is close to singular.
]

#example(name: "Hilbert matrices")[
  The Hilbert matrix $H_n$ with entries $1 slash (i + j - 1)$ is the classical example of an ill-conditioned matrix that arises naturally from least squares fitting.
  In the $2$-norm, $kappa(H_5) approx 4.8 times 10^5$ and $kappa(H_(10)) approx 1.6 times 10^13$.

  With $u approx 1.1 times 10^(-16)$ the fundamental inequality only guarantees about ten correct digits for $H_5$, and none at all for $H_(10)$: the computed solution of a Hilbert system of order ten can be entirely wrong although the elimination is backward stable.
]

#figure(
  image("img/conditioning-ellipse.svg", width: 62%),
  caption: [Geometry of the condition number. The matrix $A$ maps the unit circle onto an ellipse whose semi-axes are the extreme singular values, and $kappa(A) = ||A||_2 ||A^(-1)||_2$ is their ratio. A relative ball of uncertainty of radius $epsilon$ around the data is stretched into an ellipse whose aspect ratio is the same, so the answer inherits an uncertainty magnified by $kappa(A)$ in the worst direction.],
) <fig:conditioning-geometry>

#caution[
  An ill-conditioned problem cannot be repaired by a better algorithm.
  If $kappa(A) u >= 1$, the fundamental inequality permits a relative error of order one, and no backward stable method can avoid it; what can be changed is the problem, not the solver.

  The remedies are of a different nature:
  - reformulate the model;
  - rescale the unknowns;
  - regularize the problem by adding information.
]

#note(title: "Conditioning of eigenvalues")[
  The same idea applies to eigenproblems, with a different formula.
  A simple eigenvalue $lambda$ of $A$ with right eigenvector $x$ and left eigenvector $y$ has condition number $1 slash abs(y^"T" x)$, which equals one for symmetric matrices and can be enormous for non-symmetric ones.

  This explains why symmetric eigenvalue algorithms of *Ch 9* are far better behaved than general ones, and why the eigenvalues of a non-symmetric matrix may be computed accurately even when its eigenvectors are not.
]

== Stability of Algorithms // 算法的数值稳定性

The fundamental inequality separates the error into a factor belonging to the problem and a factor belonging to the algorithm.
The second factor deserves a name, and it is the notion announced in *Algorithm Design Techniques* as the fifth principle.

#definition(name: "Numerical Stability")[
  Let $f$ be a problem with condition number $kappa(x)$, and let an algorithm compute $hat(y)$ in arithmetic with unit roundoff $u$.
  The algorithm is *numerically stable* for the inputs under consideration if
  $
    (||hat(y) - f(x)||)/(||f(x)||) <= c kappa(x) u
  $
  for a modest constant $c$ independent of the input, and *unstable* if for some admissible input the relative error is much larger than $kappa(x) u$.
] <def:numerical-stability>

Backward stability is the stronger property: by @eq:fundamental-inequality a backward stable algorithm is stable with $c$ equal to the constant of its backward error.

The converse fails, and the distinction matters when the problem is itself sensitive, since then a stable algorithm is all that can be asked for.

#example(name: "An unstable recurrence")[
  Let $I_n = integral_0^1 (x^n)/(x + 5) dif x$ for $n >= 0$.
  Adding and subtracting $5 x^(n-1)$ inside the integrand gives the exact identity
  $
    I_n + 5 I_(n-1) = 1/n.
  $
  Computing upwards, $I_n = 1 slash n - 5 I_(n-1)$, multiplies whatever error $I_(n-1)$ carries by $5$, so an initial error $delta$ becomes $5^n delta$ after $n$ steps; with $n = 10$ the amplification is $5^(10) approx 9.8 times 10^6$ and the computed values, which should decrease monotonically to zero, turn negative.

  Computing downwards, $I_(n-1) = (1 slash n - I_n) slash 5$, divides the error by $5$ at each step and is perfectly stable, but it needs a starting value $I_N$, which can be obtained by a quadrature rule.

  The problem of evaluating $I_n$ is well conditioned; only the direction of the recurrence decides whether the computation succeeds.
]

The interplay between the two factors gives a complete classification of the sources of inaccuracy.

#tex-table(
  ("Problem", "Algorithm", "Outcome"),
  ("well conditioned", "stable", [the answer is accurate to about $u$]),
  ("ill conditioned", "stable", [the error is bounded by $kappa u$ and cannot be improved]),
  ("well conditioned", "unstable", [arbitrary loss of accuracy, avoidable by choosing another algorithm]),
  ("ill conditioned", "unstable", "nothing can be said; both factors contribute"),
)

#note(title: "Growth factors")[
  Stability is usually proved by exhibiting a quantity whose growth controls the error, and Gaussian elimination is the standard case.

  With partial pivoting the computed solution is the exact solution of a perturbed system, so the method is backward stable, and the size of the perturbation is governed by the growth factor, namely the largest entry appearing during elimination divided by the largest entry of $A$.
  Partial pivoting keeps this factor below $2^(n-1)$ in the worst case, a bound that is almost never approached in practice; the details belong to *Direct Methods for Linear Systems*, where the same factorization is used to solve the systems of *Ch 7*.
]

#part("Polynomial Approximation and Numerical Calculus") // 多项式逼近与数值微积分

= Polynomial Interpolation // 多项式插值

#counter(math.equation).update(0)

Part I supplied the tools for judging a computation; this part uses them to build one.
Interpolation is the first construction of the notebook: a finite table of values is replaced by a polynomial that agrees with it, and everything later in the part — piecewise interpolation, best approximation, quadrature — is a variation on it.

The algebraic facts are elementary and complete: the interpolating polynomial exists, is unique, and can be written in several equivalent ways.
The numerical facts are not: the natural way to compute it is hopelessly ill conditioned, and the ways that work are the subject of this chapter.

== The Interpolation Problem: Existence and Uniqueness // 插值问题：存在唯一性

The problem is to pass a polynomial through a prescribed set of points.
Nothing more is assumed about the data: the values may come from a function, from a table, or from a measurement.

#definition(name: "Polynomial Interpolation Problem")[
  Let $x_0, x_1, dots, x_n$ be $n + 1$ distinct real numbers, the *nodes*, and let $y_0, y_1, dots, y_n$ be given real numbers.
  A polynomial $p$ of degree at most $n$ satisfying
  #eq[$
    p(x_i) = y_i, quad i = 0, 1, dots, n,
  $] <eq:interpolation-conditions>
  is called the *interpolating polynomial* of the data $(x_i, y_i)_(i = 0)^n$.
] <def:interpolation-problem>

The number of conditions equals the number of coefficients, so @eq:interpolation-conditions is a square linear system once the coefficients are chosen as unknowns.

#definition(name: "Vandermonde System")[
  Writing $p(x) = a_0 + a_1 x + dots + a_n x^n$, the conditions @eq:interpolation-conditions become
  #eq[$
    mat(
      1, x_0, dots.h, x_0^n;
      1, x_1, dots.h, x_1^n;
      dots.v, dots.v, dots.down, dots.v;
      1, x_n, dots.h, x_n^n;
    ) mat(a_0; a_1; dots.v; a_n) = mat(y_0; y_1; dots.v; y_n).
  $] <eq:vandermonde-system>
  The matrix is the *Vandermonde matrix* $V(x_0, dots, x_n)$.
] <def:vandermonde-system>

Whether the system can be solved is decided by the determinant, which is known from linear algebra.

#theorem(name: "Existence and Uniqueness of the Interpolating Polynomial")[
  Let $x_0, dots, x_n$ be distinct.
  Then there is exactly one polynomial of degree at most $n$ satisfying @eq:interpolation-conditions.
] <thm:interpolation-uniqueness>

#proof[
  *Existence.* By the formula for the Vandermonde determinant,
  $
    "det" V(x_0, dots, x_n) = product_(0 <= i < j <= n) (x_j - x_i),
  $
  which is nonzero because the nodes are distinct; the evaluation of this determinant belongs to linear algebra and is not repeated here.
  Hence @eq:vandermonde-system has a solution.

  *Uniqueness.* If $p$ and $q$ both satisfy @eq:interpolation-conditions, then $r = p - q$ has degree at most $n$ and vanishes at the $n + 1$ distinct nodes.
  A nonzero polynomial of degree at most $n$ has at most $n$ roots, so $r$ is identically zero and $p = q$.
]

The theorem settles the existence question completely, and it is worth pausing on how little it settles.
The uniqueness proof does not exhibit the polynomial, and the existence proof produces it only by inverting a matrix.

#example(name: "Vandermonde systems are ill conditioned")[
  For $n + 1$ equispaced nodes on $[0, 1]$ the condition number $kappa_2 (V)$ of the Vandermonde matrix grows rapidly with $n$: it equals $9.9 times 10^1$ for four nodes, $4.9 times 10^3$ for six, $2.7 times 10^5$ for eight, $1.5 times 10^7$ for ten, and $3.1 times 10^12$ for sixteen.
  By @eq:fundamental-inequality, solving @eq:vandermonde-system in double precision leaves about $16 - log_10 kappa$ correct digits, that is four digits for ten nodes and none at all for sixteen.
  The interpolation problem is perfectly posed; it is the representation by coefficients in the monomial basis that is ill conditioned.
]

The distinction is the one drawn in *Condition Number and Ill-Conditioned Problems*: the difficulty lies in the problem of expressing the answer as a coefficient vector, not in the algorithm that solves the system.

#note(title: "Uniqueness is not the same as computability")[
  The polynomial is unique, but its *representation* is not.
  Written in the monomial basis it is a vector of coefficients, and recovering that vector from the data is an ill-conditioned task.
  Written in the Lagrange basis or in the Newton basis it is a vector of values or of divided differences, and the corresponding tasks are well conditioned.
  The next two sections construct these two representations, and the comparison between them is the practical content of the chapter.
]

#caution[
  Interpolation forces the polynomial through every data point, which is the right requirement when the data are exact and the wrong one when they are noisy.
  When the data carry measurement error, the appropriate problem is approximation in a norm rather than interpolation, and it is treated in *Function Approximation and Curve Fitting*.
]

== Lagrange Interpolation // Lagrange 插值

Since the interpolating polynomial is unique, any construction that produces it is the right one.
The Lagrange construction avoids solving a system altogether: it builds the polynomial out of pieces that are switched on at one node and off at all the others.

#definition(name: "Lagrange Basis")[
  For distinct nodes $x_0, dots, x_n$, the *Lagrange basis polynomials* are
  #eq[$
    ell_i (x) = product_(j = 0, j != i)^n (x - x_j)/(x_i - x_j), quad i = 0, 1, dots, n.
  $] <eq:lagrange-basis>
] <def:lagrange-basis>

#proposition(name: "Properties of the Lagrange Basis")[
  The polynomials @eq:lagrange-basis have degree $n$ and satisfy $ell_i (x_j) = delta_(i j)$ for all $i, j$.
  Consequently
  #eq[$
    L_n (x) = sum_(i=0)^n y_i ell_i (x)
  $] <eq:lagrange-formula>
  is the unique interpolating polynomial of the data, and $sum_(i=0)^n ell_i (x) = 1$ identically.
] <prop:lagrange-basis-properties>

#proof[
  Each factor in @eq:lagrange-basis vanishes at $x_j$ for $j != i$, and at $x = x_i$ the product equals one.
  Hence $L_n (x_j) = y_j$ for every $j$, and $L_n$ has degree at most $n$, so it is the interpolating polynomial by uniqueness.

  Applying the same argument to the constant data $y_i = 1$ gives the sum rule, since the polynomial that interpolates the value one at every node is the constant one.
]

Two low degrees carry names of their own, and they are the building blocks of the piecewise constructions of the next chapter.
For $n = 1$ the interpolant is the straight line through two points, and $L_1$ is called the *linear interpolant*.
For $n = 2$ it is the parabola through three points, and $L_2$ is called the *quadratic interpolant*, or *parabolic interpolant*.

The formula is exact at the nodes and differs from $f$ everywhere else, and the difference is what any error analysis of interpolation must bound.

#definition(name: "Interpolation Remainder")[
  For a function $f$ sampled at nodes as in #link(<def:interpolation-problem>)[*Polynomial Interpolation Problem*], the *interpolation remainder*, also called the *truncation error* of the interpolant, is
  $
    R_n (x) = f(x) - L_n (x), quad x in [a, b].
  $
] <def:interpolation-remainder>

#theorem(name: "Remainder of the Interpolating Polynomial")[
  Let $f in C^(n+1) [a, b]$ and let $x_0, dots, x_n$ be distinct nodes in $[a, b]$.
  Then for every $x in [a, b]$ there exists $xi in (a, b)$, depending on $x$, such that
  #eq[$
    R_n (x) = (f^((n+1)) (xi))/((n+1)!) omega_(n+1) (x), quad omega_(n+1) (x) = product_(i=0)^n (x - x_i).
  $] <eq:interpolation-error>
] <thm:interpolation-error>

#proof[
  Fix $x$ different from the nodes and choose $K$ so that $phi (t) = f(t) - L_n (t) - K omega_(n+1) (t)$ vanishes at $t = x$.
  Then $phi$ vanishes at $x$ and at the $n + 1$ nodes, that is at $n + 2$ distinct points, so $n + 1$ applications of Rolle's theorem give a point $xi$ with $phi^((n+1)) (xi) = 0$.
  Since $L_n$ has degree at most $n$ and $omega_(n+1)$ has leading coefficient one, this reads $f^((n+1)) (xi) - (n + 1)! K = 0$, and substituting $K$ gives @eq:interpolation-error.
  The case $x = x_i$ is trivial.
]

Equation @eq:interpolation-error separates the remainder into a factor that depends on the function, through its derivative of order $n + 1$, and a factor $omega_(n+1)$ that depends on the nodes alone.
The theorem says nothing yet about convergence, because the point $xi$ moves with $x$ and with the data; bounding the two factors is the subject of *Interpolation Error and Runge Phenomenon*.

The formula is elegant but expensive to apply directly: each basis polynomial costs $n$ multiplications and one division, so a single evaluation of $L_n$ costs $O(n^2)$ operations and may overflow when the nodes are widely spread.
Both defects disappear once a common factor is taken out.

#proposition(name: "Barycentric Lagrange Formula")[
  Let
  #eq[$
    w_i = 1/(product_(j != i) (x_i - x_j)), quad i = 0, 1, dots, n,
  $] <eq:barycentric-weights>
  be the *barycentric weights* of the nodes.
  Then for every $x$ distinct from the nodes,
  #eq[$
    L_n (x) = (sum_(i=0)^n (w_i y_i)/(x - x_i))/(sum_(i=0)^n (w_i)/(x - x_i)).
  $] <eq:barycentric-formula>
] <prop:barycentric-formula>

#proof[
  Let $omega (x) = product_(j=0)^n (x - x_j)$.
  Dividing @eq:lagrange-basis by $omega (x)$ gives $ell_i (x) = omega (x) w_i slash (x - x_i)$, so @eq:lagrange-formula becomes
  $
    L_n (x) = omega (x) sum_(i=0)^n (w_i y_i)/(x - x_i).
  $
  Applying the same identity to the constant data $y_i = 1$ gives $1 = omega (x) sum_i w_i slash (x - x_i)$, and dividing the two relations eliminates $omega (x)$, which is @eq:barycentric-formula.
]

The weights depend on the nodes alone.
Evaluating @eq:barycentric-formula for a new data set therefore costs $O(n)$ operations after the $O(n^2)$ preliminary computation of the weights, and changing a single value $y_i$ costs nothing at all.

#note(title: "Why implementations use the barycentric form")[
  @eq:barycentric-formula is numerically stable: with the weights computed once and accurately, the evaluation is backward stable in the sense of *Forward and Backward Error*, and the second form obtained by replacing the numerator and denominator by weighted sums of differences avoids overflow for large $n$.
  This is why modern codes evaluate interpolants in barycentric rather than in expanded form; the classical Lagrange formula @eq:lagrange-formula is the right object for proofs and the wrong one for computation.
]

#example(name: "Quadratic interpolant in two forms")[
  Interpolate the data $(0, 1)$, $(1, 3)$, $(2, 2)$.
  The basis polynomials are
  $
    ell_0 (x) = ((x - 1)(x - 2))/2, quad ell_1 (x) = -x (x - 2), quad ell_2 (x) = (x (x - 1))/2,
  $
  and @eq:lagrange-formula gives $L_2 (x) = -3/2 x^2 + 7/2 x + 1$, whose values at the nodes are $1, 3, 2$ as required.
  The barycentric weights are $w_0 = 1 slash 2$, $w_1 = -1$ and $w_2 = 1 slash 2$.
  At $x = 1 slash 2$ the two sums in @eq:barycentric-formula equal $-19 slash 3$ and $-8 slash 3$, whose ratio $19 slash 8 = 2.375$ agrees with the expanded form.
]

#figure(
  image("img/lagrange-basis.svg", width: 68%),
  caption: [The six basis polynomials of @eq:lagrange-basis for equispaced nodes on $[0, 1]$. Each vanishes at all nodes except its own, and the lobes are largest towards the ends of the interval: the sum of the absolute values reaches $3.11$ near $x = 0.078$, and that maximum is the Lebesgue constant of these nodes, the quantity responsible for the Runge phenomenon of the last section.],
) <fig:lagrange-basis>

The cost of @eq:lagrange-basis is not merely arithmetic.
Adding one node changes every basis polynomial, so a table that grows one entry at a time must be recomputed completely, whereas the Newton form of the next section extends in a single step.
Neither form escapes the difficulty of high degree with equispaced nodes, and that difficulty is analysed in *Interpolation Error and Runge Phenomenon*.

== Newton Interpolation and Divided Differences // Newton 插值与差商

=== Divided Differences and Newton Form // 差商与 Newton 形式

The Lagrange form treats the data as one object.
In practice data arrive one point at a time, and a representation that extends in a single step is worth more than one that must be rebuilt.
The Newton form achieves this by expressing the interpolant in a basis that depends on the order in which the nodes are added.

#definition(name: "Divided Differences")[
  The *divided differences* of the data $(x_i, y_i)_i$ are defined recursively.
  The zeroth, first and second orders are
  $
    f[x_i] = y_i, quad f[x_i, x_(i+1)] = (y_(i+1) - y_i)/(x_(i+1) - x_i),
  $
  $
    f[x_i, x_(i+1), x_(i+2)] = (f[x_(i+1), x_(i+2)] - f[x_i, x_(i+1)])/(x_(i+2) - x_i),
  $
  and in general, for $k >= 1$,
  #eq[$
    f[x_i, dots, x_(i+k)] = (f[x_(i+1), dots, x_(i+k)] - f[x_i, dots, x_(i+k-1)])/(x_(i+k) - x_i);
  $] <eq:divided-difference>
  all indices are understood to lie between $0$ and $n$.
] <def:divided-difference>

The order $k$ of a divided difference is the number of nodes it involves minus one, so that $f[x_i, dots, x_(i+k)]$ is a difference of order $k$.
Each step of the recursion uses two divided differences of order $k - 1$, namely the one obtained by dropping the first node and the one obtained by dropping the last node, and divides their difference by the distance between the two nodes that were dropped.

The recursion computes all divided differences in a triangular table whose first column holds the data and whose last entry is the highest-order difference.
The construction of the interpolant then reads the table along its diagonal.

#theorem(name: "Newton Interpolation Formula")[
  The polynomial
  #eq[$
    N_n (x) = f[x_0] + sum_(k=1)^n f[x_0, dots, x_k] product_(j=0)^(k-1) (x - x_j)
  $] <eq:newton-form>
  is the interpolating polynomial of the data.
] <thm:newton-form>

#proof[
  Write $N_k$ for the polynomial formed with the first $k + 1$ nodes, so that $N_k = N_(k-1) + f[x_0, dots, x_k] omega_(k-1) (x)$ with $omega_(k-1) (x) = product_(j=0)^(k-1) (x - x_j)$.
  For $k = 0$ the claim is $N_0 = y_0$.
  Assume $N_(k-1) (x_i) = y_i$ for $i < k$; since $omega_(k-1)$ vanishes at those nodes, $N_k$ agrees with $N_(k-1)$ there.
  At $x_k$ only the last term survives, so
  $
    N_k (x_k) = N_(k-1) (x_k) + f[x_0, dots, x_k] product_(j=0)^(k-1) (x_k - x_j) = y_k,
  $
  the last equality being exactly the recursion @eq:divided-difference solved for $f[x_0, dots, x_k]$.
  By induction $N_n$ interpolates all the data, and uniqueness identifies it with $L_n$.
]

Two properties of divided differences make the table more than a bookkeeping device.
The first says that the labels of the nodes do not matter.

#proposition(name: "Symmetry of Divided Differences")[
  For any permutation $sigma$ of the indices,
  $
    f[x_(sigma (0)), dots, x_(sigma (k))] = f[x_0, dots, x_k].
  $
] <prop:divided-difference-symmetry>

#proof[
  The coefficient of $x^k$ in the interpolating polynomial of $k + 1$ points is $f[x_0, dots, x_k]$ by @eq:newton-form, since every other term of the sum has degree below $k$.
  The same coefficient can be read off the Lagrange form, where it equals $sum_(j=0)^k y_j slash product_(l != j) (x_j - x_l)$, a quantity that is plainly independent of the order of the nodes.
  Since the interpolating polynomial does not depend on that order either, the two expressions for its leading coefficient coincide for every permutation.
]

The second connects the table to derivatives, and it is the bridge to the error theorem of the last section.

#proposition(name: "Divided Differences and Derivatives")[
  Let $f in C^k [a, b]$ and let $x_0, dots, x_k$ lie in $[a, b]$.
  Then there exists $xi in (min_i x_i, max_i x_i)$ such that
  $
    f[x_0, dots, x_k] = (f^((k)) (xi))/(k!).
  $
] <prop:divided-difference-derivative>

#proof[
  Let $N_k$ be the Newton interpolant of the $k + 1$ points of the graph of $f$, and set $g = f - N_k$.
  Then $g$ has $k + 1$ distinct zeros, so by Rolle's theorem applied $k$ times there is a point $xi$ with $g^((k)) (xi) = 0$.
  Since $N_k$ has degree at most $k$ with leading coefficient $f[x_0, dots, x_k]$, its $k$-th derivative is the constant $k! f[x_0, dots, x_k]$, hence $f^((k)) (xi) = k! f[x_0, dots, x_k]$.
]

The proposition extends to coinciding nodes by passing to the limit, and the limiting values are the ones needed whenever derivative data enter an interpolation problem.

#corollary(name: "Repeated Nodes")[
  Let $f in C^k [a, b]$ and let $x_0$ be interior to $[a, b]$.
  If $k + 1$ nodes tend to $x_0$, the corresponding divided differences converge, and their common limit, denoted $f[x_0, dots, x_0]$, satisfies
  #eq[$
    f[x_0, dots, x_0] = (f^((k)) (x_0))/(k!).
  $] <eq:repeated-node-difference>
  In particular, for two coinciding nodes,
  $
    f[x_0, x_0] = f'(x_0).
  $
] <cor:repeated-nodes>

#proof[
  For distinct nodes, #link(<prop:divided-difference-derivative>)[*Divided Differences and Derivatives*] gives $f[x_0, dots, x_k] = f^((k)) (xi) slash k!$ with $xi$ between the smallest and the largest node.
  As the nodes tend to $x_0$, the point $xi$ is squeezed to $x_0$, and the continuity of $f^((k))$ gives the limit @eq:repeated-node-difference.
  The case $k = 1$ is $f[x_0, x_1] = f'(xi) -> f'(x_0)$, and $k = 0$ is the trivial statement $f[x_0] = f(x_0)$.
]

The corollary is what makes derivative data compatible with the divided difference table: a node that appears twice contributes the function value and the derivative value, exactly as required in *Hermite Interpolation*.

Because of the product $omega_(k-1)$ in @eq:newton-form, the evaluation of $N_n$ is a nested computation of the same shape as Horner's scheme.

#eq[$
  N_n (x) = f[x_0] + (x - x_0) (f[x_0, x_1] + (x - x_1) (dots + (x - x_(n-1)) f[x_0, dots, x_n] dots )).
$] <eq:newton-horner>

Evaluating @eq:newton-horner costs $n$ multiplications and $n$ additions, the same as the Horner scheme for the monomial basis, and no powers of $x$ are formed.

#figure(
  image("img/divided-difference-table.svg", width: 80%),
  caption: [The divided difference table for the nodes $0, 1, 2, 3$ with values $1, 3, 2, 5$. Every entry of positive order is obtained from the two entries to its left and to its upper left: subtract them and divide by the distance between the two nodes dropped from the arguments. The cell $f[x_0, x_1, x_2] = (-1 - 2) slash (2 - 0) = -3 slash 2$ is marked in red together with its four sources, namely the nodes $x_0 = 0$, $x_2 = 2$ and the first-order differences $f[x_0, x_1] = 2$, $f[x_1, x_2] = -1$; reading from left to right fills the whole table in $n (n + 1) slash 2$ subtractions and divisions.],
) <fig:divided-difference-table>

#example(name: "The divided difference table extends in one term")[
  With the table of the figure, @eq:newton-form gives
  $
    N_3 (x) = 1 + 2 x - 3/2 x (x - 1) + 7/6 x (x - 1)(x - 2).
  $
  The coefficients are read off the first row of the table, that is along its diagonal, and the first three of them are exactly the quadratic interpolant of the data $1, 3, 2$ computed in *Quadratic interpolant in two forms*.
  Appending the fourth point added the single term $(7 slash 6) x (x - 1)(x - 2)$ and changed nothing else, which is the practical advantage of the Newton form over @eq:lagrange-formula.
]

#note(title: "Neville's algorithm")[
  When only the value at a single point is wanted, the interpolant need not be formed at all.
  Neville's recursion builds the table of values $P_(i,0) = y_i$ and
  $
    P_(i,k) (x) = ((x - x_(i+k)) P_(i,k-1) (x) - (x - x_i) P_(i+1,k-1) (x))/(x_i - x_(i+k)),
  $
  which converges to $L_n (x)$ at the far corner.
  The cost is the same as the divided difference table, but no coefficients are produced, which makes it the method of choice for table lookups.
]

#caution[
  Each divided difference contains a difference of two values, so the cancellation analysis of *Catastrophic Cancellation* applies term by term.
  With closely spaced nodes and a smooth function the higher divided differences are small differences of small differences, and their computed values consist mostly of noise; this is one reason why interpolation with many clustered nodes is avoided even when the nodes are not equispaced.
]

=== Finite Differences and Equidistant Nodes // 差分与等距节点牛顿插值

When the nodes are equally spaced, the divided differences reduce to finite differences, and the Newton formula becomes a sum of binomial coefficients multiplied by successive differences.

#definition(name: "Forward, Backward and Central Differences")[
  Let $x_i = x_0 + i h$ be equally spaced nodes and $f_i = f(x_i)$.
  The *forward difference* is $Delta f_i = f_(i+1) - f_i$, the *backward difference* is $nabla f_i = f_i - f_(i-1)$, and the *central difference* is $delta f_i = f(x_i + h slash 2) - f(x_i - h slash 2)$.
  Higher differences are defined recursively by
  #eq[$
    Delta^k f_i = Delta^(k-1) f_(i+1) - Delta^(k-1) f_i, quad nabla^k f_i = nabla^(k-1) f_i - nabla^(k-1) f_(i-1),
  $] <eq:finite-difference-recursion>
  with $Delta^0 f_i = nabla^0 f_i = f_i$.
] <def:finite-differences>

#definition(name: "Identity and Shift Operators")[
  On a grid with step $h$, the *shift operator* $E$ is defined by $E f_i = f_(i+1)$, so that $E^k f_i = f_(i+k)$ for every integer $k$.
  The *identity operator* $I$ leaves every grid function unchanged, $I f_i = f_i$.
  In terms of these operators, the three differences are
  #eq[$
    Delta = E - I, quad nabla = I - E^(-1), quad delta = E^(1 slash 2) - E^(-1 slash 2),
  $] <eq:difference-operator-forms>
  where $E^(1 slash 2)$ denotes the half-step shift.
] <def:shift-operators>

#proposition(name: "Properties of Finite Differences")[
  For equally spaced nodes $x_i = x_0 + i h$ with $h != 0$:
  - the operators $Delta$, $nabla$ and $delta$ are linear;
  - the explicit form of the $k$-th forward difference is
    $
      Delta^k f_i = sum_(j=0)^k (-1)^(k-j) binom(k, j) f_(i+j),
    $
    and $nabla^k f_i = Delta^k f_(i-k)$;
  - the divided difference and the forward difference are related by
    #eq[$
      f[x_i, dots.c, x_(i+k)] = (Delta^k f_i)/(k! h^k).
    $] <eq:finite-difference-relation>
] <prop:finite-difference-properties>

#proof[
  Linearity and the explicit binomial formula follow by induction on $k$ from @eq:finite-difference-recursion.
  For @eq:finite-difference-relation, the case $k = 0$ is the definition.
  For $k >= 1$, assume the claim for order $k - 1$ and apply the recursion @eq:divided-difference with the equally spaced nodes:
  $
    f[x_i, dots.c, x_(i+k)] = (f[x_(i+1), dots.c, x_(i+k)] - f[x_i, dots.c, x_(i+k-1)])/(k h)
    = (Delta^k f_i)/(k! h^k),
  $
  because $Delta^k f_i = Delta^(k-1) f_(i+1) - Delta^(k-1) f_i$.
]

#proposition(name: "Newton Forward and Backward Formulas")[
  Let $f_i = f(x_i)$ on equally spaced nodes $x_i = x_0 + i h$, and let $N_n$ be the interpolating polynomial of degree at most $n$ through $x_0, dots.c, x_n$.
  With $x = x_0 + s h$,
  #eq[$
    N_(n)(x) = sum_(k=0)^n binom(s, k) Delta^k f_0, quad binom(s, k) = (s(s - 1) dots.c (s - k + 1))/(k!).
  $] <eq:newton-forward>
  With $x = x_n + s h$, the same polynomial read from the node $x_n$ backward is
  #eq[$
    N_(n)(x) = sum_(k=0)^n binom(s + k - 1, k) nabla^k f_n.
  $] <eq:newton-backward>
] <prop:newton-forward-backward>

#proof[
  In @eq:newton-form, replace each divided difference by @eq:finite-difference-relation and write $x - x_j = h(s - j)$.
  Then
  $
    product_(j=0)^(k-1) (x - x_j) = h^k s(s - 1) dots.c (s - k + 1) = h^k k! binom(s, k),
  $
  so the term of order $k$ is $binom(s, k) Delta^k f_0$, which is @eq:newton-forward.

  For @eq:newton-backward, order the nodes as $x_n, x_(n-1), dots.c, x_0$.
  The divided difference $f[x_(n-k), dots.c, x_n] = Delta^k f_(n-k) slash (k! h^k) = nabla^k f_n slash (k! h^k)$, and
  $
    product_(j=0)^(k-1) (x - x_(n-j)) = h^k s(s + 1) dots.c (s + k - 1) = h^k k! binom(s + k - 1, k),
  $
  which gives @eq:newton-backward.
]

#example(name: "A forward difference table for $x^3$")[
  For $f(x) = x^3$ on $x = 0, 1, 2, 3, 4$, the forward differences are
  #tex-table(
    ([$x_i$], [$f_i$], [$Delta f_i$], [$Delta^2 f_i$], [$Delta^3 f_i$]),
    ([$0$], [$0$], [$1$], [$6$], [$6$]),
    ([$1$], [$1$], [$7$], [$12$], [$6$]),
    ([$2$], [$8$], [$19$], [$18$], [ ]),
    ([$3$], [$27$], [$37$], [ ], [ ]),
    ([$4$], [$64$], [ ], [ ], [ ]),
  )
  The third differences are constant and equal to $6 = 3! h^3$, in agreement with @eq:finite-difference-relation for $h = 1$.
  With $x_0 = 0$, @eq:newton-forward gives
  $
    N_4(x) = 0 + binom(x, 1) dot 1 + binom(x, 2) dot 6 + binom(x, 3) dot 6 = x^3.
  $
] <ex:finite-difference-table>

== Hermite Interpolation // Hermite 插值

Data often carry more than values: a trajectory comes with velocities, a curve with slopes.
The divided difference table of the previous section absorbs this extra information with almost no modification, which is the reason for presenting the two topics in this order.

#definition(name: "Hermite Interpolation Problem")[
  Let $x_0, dots, x_n$ be distinct nodes, and let $y_i$ and $y'_i$ be prescribed values for $i = 0, dots, n$.
  A polynomial $H$ of degree at most $2 n + 1$ satisfying
  #eq[$
    H(x_i) = y_i, quad H'(x_i) = y'_i, quad i = 0, dots, n,
  $] <eq:hermite-conditions>
  is called the *Hermite interpolating polynomial* of the data.
] <def:hermite-interpolation>

There are $2 n + 2$ conditions and $2 n + 2$ coefficients, so @eq:hermite-conditions is again a square linear system, and the same argument as in *Existence and Uniqueness of the Interpolating Polynomial* shows that it has exactly one solution: a nonzero polynomial of degree at most $2 n + 1$ cannot have $n + 1$ double zeros.
The relevant computation is best organized by repeating every node twice.

Every node is therefore listed twice, and the entries of the form $f[x_i, x_i]$ that appear on the diagonal are the derivatives $f'(x_i)$, as established in #link(<cor:repeated-nodes>)[*Repeated Nodes*].
With that convention the table of @eq:divided-difference, written with each node listed twice, produces the Hermite interpolant through @eq:newton-form unchanged.
The interpolation conditions of order two also determine the error exactly as before.

#theorem(name: "Hermite Interpolation Error")[
  Let $f in C^(2 n + 2) [a, b]$, let the nodes lie in $[a, b]$, and let $H$ be the Hermite interpolant of $f$ and $f'$ at these nodes.
  Then for every $x in [a, b]$ there is $xi$ between $x$ and the nodes such that
  #eq[$
    f(x) - H(x) = (f^((2 n + 2)) (xi))/((2 n + 2)!) product_(i=0)^n (x - x_i)^2.
  $] <eq:hermite-error>
] <thm:hermite-error>

#proof[
  Fix $x$ different from the nodes and set $omega (x) = product_(i=0)^n (x - x_i)^2$.
  Choose $K$ so that $phi (t) = f(t) - H(t) - K omega (t)$ vanishes at $t = x$, and note that $phi$ also vanishes, together with its first derivative, at each node, by @eq:hermite-conditions.
  Counting multiplicities, $phi$ has at least $2 n + 3$ zeros, so $2 n + 2$ applications of Rolle's theorem produce a point $xi$ with $phi^((2 n + 2)) (xi) = 0$.
  Since $H$ has degree at most $2 n + 1$ and $omega$ has leading coefficient one, that relation reads $f^((2 n + 2)) (xi) - (2 n + 2)! K = 0$, and substituting the definition of $K$ gives @eq:hermite-error.
]

For the most common case of two nodes the interpolant can be written down explicitly, and the formula is used repeatedly in later chapters.

#proposition(name: "Cubic Hermite Basis")[
  Let $a < b$, $h = b - a$ and $t = (x - a) slash h$.
  The cubic polynomial satisfying @eq:hermite-conditions at $a$ and $b$ is
  #eq[$
    H_3 (x) = y_a h_00 (t) + h y'_a h_10 (t) + y_b h_01 (t) + h y'_b h_11 (t),
  $] <eq:hermite-basis>
  where
  $
    h_00 (t) = 2 t^3 - 3 t^2 + 1, quad h_10 (t) = t^3 - 2 t^2 + t, quad h_01 (t) = -2 t^3 + 3 t^2, quad h_11 (t) = t^3 - t^2.
  $
] <prop:hermite-basis>

#proof[
  Each of the four basis functions has degree three, and direct evaluation shows the pattern of @eq:hermite-conditions: $h_00 (0) = 1$, $h_00 (1) = h'_00 (0) = h'_00 (1) = 0$, with the analogous statements for the other three.
  The combination @eq:hermite-basis therefore satisfies the four conditions, and uniqueness of the Hermite interpolant identifies it as the answer.
]

#example(name: "A cubic Hermite interpolant")[
  Interpolate the data $H(0) = 0$, $H'(0) = 1$, $H(1) = 1$, $H'(1) = 0$.
  With $h = 1$ and $t = x$, @eq:hermite-basis gives
  $
    H_3 (x) = (x^3 - 2 x^2 + x) + (-2 x^3 + 3 x^2) = -x^3 + x^2 + x,
  $
  and indeed $H_3 (0) = 0$, $H_3 (1) = 1$, $H'_3 (x) = -3 x^2 + 2 x + 1$ gives $H'_3 (0) = 1$ and $H'_3 (1) = 0$.
  At the midpoint $H_3 (1 slash 2) = 5 slash 8 = 0.625$, while the straight line through the two values would give $0.5$: the derivatives push the graph upwards in between.
]

#note(title: "Where the derivatives come from")[
  Hermite interpolation is only as good as its derivative data.
  When $f'$ is itself computed numerically, the error of that computation enters the interpolant with weight $h$, as @eq:hermite-basis shows, and the accuracy promised by @eq:hermite-error may never be observed.
  The optimal step size of *Algorithm Design Techniques* therefore reappears here: differentiating a tabulated function just accurately enough to interpolate it is a balance problem, and the balance is analysed in *Numerical Integration and Differentiation*.
]

== Interpolation Error and Runge Phenomenon // 插值余项与 Runge 现象

The three constructions above produce the same polynomial, so they share the same remainder @eq:interpolation-error.
What remains of the elementary theory is to turn that formula into a usable bound, and then to see that the bound can fail for reasons that have nothing to do with the data.

#corollary(name: "Interpolation Error Bound")[
  If $abs(f^((n+1))) <= M_(n+1)$ on $[a, b]$, then
  #eq[$
    abs(f(x) - L_n (x)) <= (M_(n+1))/((n+1)!) abs(omega (x)), quad x in [a, b].
  $] <eq:interpolation-error-bound>
] <cor:interpolation-error-bound>

#example(name: "Interpolating the sine with five nodes")[
  Interpolate $f(x) = sin x$ on $[0, 1]$ at the five equispaced nodes $0, 1 slash 4, 1 slash 2, 3 slash 4, 1$.
  Here $abs(f^((5))) <= 1$ and the maximum of $abs(omega)$ on the interval is $3.5 times 10^(-3)$, attained near $x = 0.089$.
  The bound @eq:interpolation-error-bound therefore reads $abs(f - L_4) <= 3.5 times 10^(-3) slash 120 approx 2.9 times 10^(-5)$, and the actual maximum error is $2.7 times 10^(-5)$.
  The bound is sharp here because $abs(f^((5)))$ really does reach its maximum on the interval, and it shows that four interpolating points already deliver almost five correct digits.
]

The bound contains two competing quantities, and the competition is not always won.

#example(name: "Runge's counterexample")[
  Interpolate $f(x) = 1 slash (1 + 25 x^2)$ on $[-1, 1]$ at equispaced nodes and measure the maximum error.
  With $n + 1 = 5$ nodes the maximum error is $0.44$, with $11$ nodes it is $1.9$, with $15$ nodes it is $7.2$, and with $21$ nodes it is $60$.
  The error does not merely fail to decrease: it grows without bound, and the oscillations are concentrated near the endpoints, where the interpolant departs from the function by an amount comparable to the function itself.
]

#figure(
  image("img/runge-phenomenon.svg", width: 88%),
  caption: [Runge's example. Top: $f(x) = 1/(1 + 25x^2)$ together with its equispaced interpolants of degree $6$, $10$ and $20$. The interpolant matches the function in the middle of the interval and oscillates violently near the endpoints, and the amplitude of the oscillation increases with the degree. Bottom: the maximum error on $[-1, 1]$ as a function of the number of nodes, on a logarithmic scale.],
) <fig:runge-phenomenon>

The failure is not an accident of the example, and the reason is visible in @eq:interpolation-error: the quantity $M_(n+1) slash (n+1)!$ does not decrease for this function, because its higher derivatives grow faster than the factorial.
The factorial is not a general guarantee, and a bound that relies on it silently assumes analyticity of a very strong kind.

A second, more informative diagnosis separates the role of the function from the role of the nodes altogether.

#definition(name: "Lebesgue Constant")[
  For nodes $x_0, dots, x_n$ in $[a, b]$, the *Lebesgue constant* is
  $
    Lambda_n = max_(x in [a, b]) sum_(i=0)^n abs(ell_i (x)).
  $
] <def:lebesgue-constant>

#lemma(name: "Interpolation Operator Bound")[
  Let $f$ be continuous on $[a, b]$ and let $E_n^* (f) = min_(p in Pi_n) ||f - p||_oo$ be the best uniform approximation error by polynomials of degree at most $n$.
  Then
  $
    ||L_n f||_oo <= Lambda_n ||f||_oo, quad ||f - L_n f||_oo <= (1 + Lambda_n) E_n^* (f).
  $
] <lem:interpolation-operator-bound>

#proof[
  By @eq:lagrange-formula, $abs(L_n f (x)) <= sum_i abs(ell_i (x)) abs(f(x_i)) <= Lambda_n ||f||_oo$, which is the first inequality.
  For the second, let $p$ be a best approximation; then $f - L_n f = (f - p) - L_n (f - p)$ because $L_n p = p$ for $p in Pi_n$, and the two terms are bounded by $E_n^* (f)$ and $Lambda_n E_n^* (f)$ respectively.
]

#link(<lem:interpolation-operator-bound>)[*Interpolation Operator Bound*] is the right statement of the problem: interpolation converges uniformly if and only if $Lambda_n E_n^* (f) -> 0$, and the two factors behave in opposite ways depending on the nodes.
For equispaced nodes the Lebesgue constant grows exponentially: $Lambda_4 approx 2.2$, $Lambda_8 approx 11.0$ and $Lambda_14 approx 283$ on $[-1, 1]$.
For Chebyshev nodes it grows only logarithmically: $Lambda_10 approx 2.5$ and $Lambda_20 approx 2.9$ for the same interval.
The Runge function has a small best approximation error, since it is analytic in a neighbourhood of the interval, but the exponential factor of equispaced nodes destroys it.

#caution[
  Raising the degree with equispaced nodes is not a way to improve accuracy.
  The interpolant may be computed exactly and still be a bad approximation, and in double precision the computation itself eventually fails as well, since high degree equispaced interpolation is also an ill-conditioned operation.
  Two cures exist, and both abandon the idea of a single polynomial of high degree: piecewise interpolation of low degree, and interpolation at specially chosen nodes.
]

The first cure is the subject of the next chapter, where the interval is cut into pieces and the degree is kept fixed, so that the Lebesgue constant stays bounded by a constant independent of the number of nodes.
The second is developed in *Function Approximation and Curve Fitting*, where the Chebyshev nodes are shown to be optimal in a precise sense and the interpolation error is compared with the best possible error $E_n^* (f)$.

Until then, the practical rule is the one stated in the caution: for tables of many equispaced values, interpolate locally, not globally.

= Piecewise Interpolation and Splines // 分段插值与样条

#counter(math.equation).update(0)

The last section of the previous chapter diagnosed the failure of high degree interpolation and announced two cures.
This chapter develops the first of them: instead of one polynomial of high degree, use many polynomials of low degree, glued together so that the result is still smooth enough to be useful.

The idea can be stated as an exchange rate.

A single polynomial of degree $n$ is infinitely differentiable but has global support, and its Lebesgue constant grows exponentially with $n$ when the nodes are equispaced.
A piecewise polynomial is only finitely differentiable, but each piece depends on a bounded number of data, so the Lebesgue constant stays bounded and the interpolation converges at a rate fixed by the degree rather than by the number of nodes.

Everything in this chapter is an instance of that trade: piecewise linear interpolation buys locality at the price of a discontinuous derivative, and the cubic spline buys back two continuous derivatives at the price of a global tridiagonal system.

== Piecewise Polynomial Interpolation // 分段多项式插值

=== Piecewise Linear Interpolation // 分段线性插值

The simplest way to avoid a global polynomial is to join the data points by straight lines.

#definition(name: "Grid")[
  A *grid* on $[a, b]$ is a set of points $a = x_0 < x_1 < dots < x_N = b$.
  The *step sizes* are $h_i = x_(i+1) - x_i$ and the *mesh size* is $h = max_i h_i$.
] <def:grid>

#definition(name: "Piecewise Linear Interpolant")[
  The *piecewise linear interpolant* of the data $(x_i, y_i)_(i=0)^N$ is the continuous function $p$ that is linear on each $[x_i, x_(i+1)]$ and satisfies $p(x_i) = y_i$ for all $i$.
] <def:piecewise-linear-interpolant>

On the interval $[x_i, x_(i+1)]$ the function $p$ is exactly the linear interpolant of the two endpoint values, so the error theory of *Interpolation Error and Runge Phenomenon* applies piece by piece.

#theorem(name: "Error of Piecewise Linear Interpolation")[
  Let $f in C^2 [a, b]$ with $abs(f'') <= M_2$, and let $p$ be its piecewise linear interpolant on a grid with step sizes $h_i$.
  Then for $x in [x_i, x_(i+1)]$,
  #eq[$
    abs(f(x) - p(x)) <= (M_2)/8 h_i^2 <= (M_2)/8 h^2.
  $] <eq:pl-error>
] <thm:pl-error>

#proof[
  Apply @eq:interpolation-error with $n = 1$ on the interval $[x_i, x_(i+1)]$.
  There, $omega (x) = (x - x_i)(x - x_(i+1))$, whose modulus is maximal at the midpoint and equals $h_i^2 slash 4$, while $(n+1)! = 2$.
  Hence $abs(f - p) <= (M_2 slash 2) dot (h_i^2 slash 4)$, which is @eq:pl-error.
]

Two consequences follow immediately, and both are worth stating because they contrast with the previous chapter.

First, the estimate is uniform in the number of nodes: with $M_2$ fixed, the error tends to zero as the mesh size tends to zero.
In the language of *Rates of Convergence*, the piecewise linear interpolant is a method of order two in $h$, and the order is governed by the smoothness of $f$, not by the number of data points.

Second, the interpolation operator is bounded independently of the grid.
On each interval $p(x) = (1 - t) y_i + t y_(i+1)$ with $t in [0, 1]$, which is a convex combination, so $abs(p(x)) <= ||f||_oo$ and the Lebesgue constant is exactly one.

#example(name: "Piecewise linear interpolation of the sine")[
  Interpolate $sin x$ on $[0, 1]$ with $N = 8$ equal subintervals, so that $h = 1 slash 8$.
  Here $M_2 = 1$ and @eq:pl-error predicts a maximum error of $1 slash 512 approx 1.95 times 10^(-3)$; the observed maximum is $1.57 times 10^(-3)$.
  To reach an accuracy of $10^(-6)$ the same bound requires $h <= sqrt(8 times 10^(-6)) approx 2.8 times 10^(-3)$, that is about $360$ subintervals.
  The cost is a consequence of the order two, and it is the reason for looking for a smoother interpolant.
]

Piecewise linear interpolation is continuous but its derivative jumps at every node.
For plotting it is often enough; for anything that involves differentiating the interpolant, or solving a differential equation with it, the jumps are fatal, because the second derivative is a sum of Dirac masses and the first derivative is not even well defined at the nodes.

#figure(
  image("img/piecewise-vs-spline.svg", width: 70%),
  caption: [The same nine nodes and the same function as in the Runge example, interpolated in three ways. The piecewise linear interpolant is continuous and converges, but has corners at every node; the clamped cubic spline is twice continuously differentiable and reproduces the shape of the peak; the interpolating polynomial of degree eight oscillates with an amplitude comparable to the function itself, as the Lebesgue constant predicts. At this mesh the two piecewise methods have comparable maximum error, of order $10^(-2)$; the difference between them is the regularity of the result, and the order of convergence once the mesh is refined.],
) <fig:piecewise-vs-spline>

=== Piecewise Cubic Hermite Interpolation // 分段三次埃尔米特插值

Piecewise linear interpolation is continuous but its derivative jumps at every node; including derivative data removes the corners while keeping the interpolation local.

#definition(name: "Piecewise Cubic Hermite Interpolant")[
  Let $x_0 < dots.c < x_N$ be a grid and suppose that $y_i = f(x_i)$ and $y'_i = f'(x_i)$ are given.
  The *piecewise cubic Hermite interpolant* $H$ agrees on each interval $[x_i, x_(i+1)]$ with the cubic Hermite interpolant of #link(<def:hermite-interpolation>)[*Hermite Interpolation*] matching $y_i, y'_i, y_(i+1), y'_(i+1)$ at the endpoints.
  Equivalently, with $h_i = x_(i+1) - x_i$ and $t = (x - x_i)/h_i in [0, 1]$,
  #eq[$
    H(x) = y_i (1 - 3 t^2 + 2 t^3) + h_i y'_i (t - 2 t^2 + t^3) + y_(i+1) (3 t^2 - 2 t^3) + h_i y'_(i+1) (t^3 - t^2).
  $] <eq:piecewise-hermite-formula>
] <def:piecewise-cubic-hermite>

#theorem(name: "Error of Piecewise Cubic Hermite Interpolation")[
  Let $f in C^4[a, b]$ with $abs(f^((4))) <= M_4$.
  Then for $x in [x_i, x_(i+1)]$,
  #eq[$
    abs(f(x) - H(x)) <= (M_4)/(4!) (h_i^2/4)^2 = (M_4)/(384) h_i^4 <= (M_4)/(384) h^4.
  $] <eq:piecewise-hermite-error>
] <thm:piecewise-hermite-error>

#proof[
  On $[x_i, x_(i+1)]$ the function $H$ is the Hermite interpolant at the two nodes $x_i, x_(i+1)$.
  By #link(<thm:hermite-error>)[*Hermite Interpolation Error*],
  $
    f(x) - H(x) = (f^((4))(xi_x))/(4!) (x - x_i)^2 (x - x_(i+1))^2.
  $
  The product $(x - x_i)^2 (x - x_(i+1))^2$ is maximal at the midpoint $x = (x_i + x_(i+1))/2$, where it equals $(h_i^2 slash 4)^2 = h_i^4 slash 16$.
  Bounding $abs(f^((4))) <= M_4$ gives @eq:piecewise-hermite-error.
]

#example(name: "Piecewise cubic Hermite interpolation of the sine")[
  For $f(x) = sin x$ on $[0, 1]$ with $N = 8$ subintervals and exact derivatives $cos x$, we have $M_4 = 1$ and @eq:piecewise-hermite-error gives
  $
    abs(f(x) - H(x)) <= (1)/(384) (1/8)^4 = 1/1572864 approx 6.4 times 10^(-7),
  $
  compared with the bound $1 slash 512 approx 1.95 times 10^(-3)$ of piecewise linear interpolation.
] <ex:piecewise-hermite-sine>

Because the endpoint values and derivatives match, $H$ is continuously differentiable across the nodes, but it is not necessarily twice differentiable.
The construction is local, needs no linear system, and has order four; the price is that it requires derivative data that a table usually does not provide.
The cubic spline of the next section avoids that requirement by determining the missing derivative values from the interpolation conditions themselves.

== Cubic Splines // 三次样条

The corners of the piecewise linear interpolant disappear if the pieces are allowed to be cubic and are glued with matching first and second derivatives.
The result is twice continuously differentiable, converges two orders faster than the piecewise linear interpolant, and is still determined by a banded linear system.
This section defines it, counts its degrees of freedom, and then solves it with the moment equations, which are the framework used throughout the rest of the notebook.

=== Definition and Degrees of Freedom // 定义与自由度

#definition(name: "Cubic Spline Interpolant")[
  Let $a = x_0 < x_1 < dots < x_N = b$ be a grid.
  A *cubic spline* interpolating the data $(x_i, y_i)_(i=0)^N$ is a function $S$ satisfying three conditions:
  + it is an interpolant: $S(x_i) = y_i$ for $i = 0, dots, N$, in the sense of #link(<def:interpolation-problem>)[*Polynomial Interpolation Problem*];
  + it is twice continuously differentiable: $S in C^2 [a, b]$;
  + on each subinterval $[x_i, x_(i+1)]$ it is a polynomial of degree at most three.
] <def:cubic-spline>

Counting conditions explains why two further requirements are needed.
There are $4 N$ coefficients, the interpolation conditions give $N + 1$, and the continuity of $S$, $S'$ and $S''$ at the $N - 1$ interior nodes gives $3 (N - 1)$; the total $4 N - 2$ leaves exactly two degrees of freedom.
They are fixed by boundary conditions, of which three kinds are standard.

#definition(name: "Boundary Conditions for Cubic Splines")[
  The two missing conditions are chosen among the following, applied to the interpolant of #link(<def:cubic-spline>)[*Cubic Spline Interpolant*].
  - *Clamped* (or *fixed*, first kind): the end slopes $S'(a)$ and $S'(b)$ are prescribed, usually as $f'(a)$ and $f'(b)$.
  - *Simply supported* (second kind): the end curvatures vanish, $S''(a) = S''(b) = 0$.
  - *Periodic* (third kind): $S'$ and $S''$ take equal values at $a$ and at $b$.
] <def:spline-boundary-conditions>

A spline built with the simply supported conditions is called a *natural spline*.
The name comes from the calculus of variations: when the bending energy of the curve is minimized among all interpolants, the condition $S''(a) = S''(b) = 0$ arises as the natural boundary condition of the problem, without being imposed.

#note(title: "The not-a-knot condition")[
  Engineering software rarely uses the conditions above by default.
  MATLAB's `spline` and most drafting and CAD systems impose the *not-a-knot* condition: the first two and the last two subintervals are required to be pieces of the same cubic, so that $x_1$ and $x_(N-1)$ cease to be knots in the sense of a change of polynomial.
  This removes the need to estimate end slopes, keeps the fourth order of accuracy, and behaves well on ordinary data, which is why it became the default despite having no interpretation in terms of boundary data.
  The boundary conditions of #link(<def:spline-boundary-conditions>)[*Boundary Conditions for Cubic Splines*] remain the right choice when the end slopes or the end curvature are known from the problem.
]

=== The Moment Equations // 三弯矩方程

Two frameworks are used to compute a cubic spline, and they differ only in the unknowns:
- the *moment* (or *three-moment*) equations take the second derivatives $M_i = S''(x_i)$ as unknowns;
- the *rotation* (or *three-slope*) equations take the first derivatives $m_i = S'(x_i)$ as unknowns, and are the classical form in structural analysis, where they express the equilibrium of the end rotations of each beam.

Both lead to a tridiagonal system of the same size and are related by a diagonal scaling, so the choice is a matter of taste; this notebook develops the moment equations, because the second derivatives enter the error estimates directly.

Writing the spline through its moments is immediate.
Set $M_i = S''(x_i)$ and $h_i = x_(i+1) - x_i$.
Since $S''$ is piecewise linear and continuous, it is the piecewise linear interpolant of the values $M_i$, and integrating twice gives the following formula.

#eq[$
  S(x) = M_i ((x_(i+1) - x)^3)/(6 h_i) + M_(i+1) ((x - x_i)^3)/(6 h_i) + (y_i - (M_i h_i^2)/6) (x_(i+1) - x)/(h_i) + (y_(i+1) - (M_(i+1) h_i^2)/6) (x - x_i)/(h_i)
$] <eq:spline-moment-form>

is the only cubic on $[x_i, x_(i+1)]$ with the prescribed values at the endpoints and second derivatives $M_i$, $M_(i+1)$ there; it is the piecewise linear interpolant of $S''$, integrated twice.
The unknowns $M_0, dots, M_N$ are then determined by requiring that $S'$ be continuous at the interior nodes.

#definition(name: "Moment Equations")[
  The *moment equations* are the linear relations
  #eq[$
    mu_i M_(i-1) + 2 M_i + lambda_i M_(i+1) = d_i, quad i = 1, dots, N - 1,
  $] <eq:moment-equations>
  with
  $
    mu_i = (h_(i-1))/(h_(i-1) + h_i), quad lambda_i = (h_i)/(h_(i-1) + h_i), quad d_i = 6 f[x_(i-1), x_i, x_(i+1)],
  $
  where $f[x_(i-1), x_i, x_(i+1)]$ is the second divided difference of the data.
] <def:moment-equations>

The derivation is one line of bookkeeping: differentiating @eq:spline-moment-form and equating the limits of $S'$ at $x_i$ from the two sides gives
$
  (h_(i-1))/6 M_(i-1) + (h_(i-1) + h_i)/3 M_i + (h_i)/6 M_(i+1) = (y_(i+1) - y_i)/(h_i) - (y_i - y_(i-1))/(h_(i-1)),
$
and dividing by $(h_(i-1) + h_i) slash 6$ produces @eq:moment-equations, the right-hand side being six times the second divided difference.

The natural conditions simply set $M_0 = M_N = 0$, while the clamped conditions are the two additional equations
$
  2 M_0 + M_1 = 6/h_0 ((y_1 - y_0)/(h_0) - f'(a)), quad M_(N-1) + 2 M_N = 6/(h_(N-1)) (f'(b) - (y_N - y_(N-1))/(h_(N-1))).
$

#theorem(name: "Existence and Uniqueness of the Cubic Spline")[
  For distinct nodes and either natural or clamped conditions, the cubic spline interpolant exists and is unique.
] <thm:spline-existence>

#proof[
  The coefficient matrix of @eq:moment-equations is tridiagonal with diagonal entries $2$ and off-diagonal entries $mu_i$ and $lambda_i$, which are positive and sum to one.
  Hence it is strictly diagonally dominant, therefore nonsingular, and the moments are uniquely determined; the clamped conditions only replace the two end rows by equations that are themselves diagonally dominant.
  Once the moments are known, @eq:spline-moment-form determines $S$ uniquely on every subinterval.
]

#example(name: "A natural spline through three points")[
  Take the nodes $0, 1, 2$ with values $0, 1, 0$ and unit spacing.

  *Step 1: boundary conditions.* The simply supported choice gives $M_0 = M_2 = 0$.

  *Step 2: the interior moment.* The only equation of @eq:moment-equations reads $2 M_1 = 6 f[0, 1, 2] = -6$, hence $M_1 = -3$.

  *Step 3: the pieces.* Substituting the moments into @eq:spline-moment-form on $[0, 1]$ gives
  $
    S(x) = -1/2 x^3 + 3/2 x,
  $
  and on $[1, 2]$ the same formula with $2 - x$ in place of $x$ gives $S(x) = -1/2 (2 - x)^3 + 3/2 (2 - x)$.

  *Step 4: verification.* The two pieces have second derivatives $-3 x$ and $-3 (2 - x)$, both equal to $-3$ at $x = 1$, so $S''$ is continuous and $S$ is a cubic spline; its values at the nodes are $0, 1, 0$ and its end curvatures vanish, as the boundary conditions require.
]

The construction is now complete, and three properties summarize its quality, the first of them being accuracy: compared with @eq:pl-error the function error improves from $h^2$ to $h^4$, and the second derivative, which does not even exist in the piecewise linear case, is now accurate to $h^2$.

#theorem(name: "Error of the Clamped Cubic Spline")[
  Let $f in C^4 [a, b]$ with $abs(f^((4))) <= M_4$, and let $S$ be the clamped cubic spline of $f$ with $S'(a) = f'(a)$ and $S'(b) = f'(b)$.
  Then
  #eq[$
    ||f - S||_oo <= 5/384 M_4 h^4, quad ||f' - S'||_oo <= (M_4)/24 h^3, quad ||f'' - S''||_oo <= 3/8 M_4 h^2.
  $] <eq:spline-error>
] <thm:spline-error>

#proof[
  Two ingredients are needed, and both are classical.
  First, by the optimality established in *Optimal smoothness* below, the difference between any competitor and the spline is orthogonal to the spline in the inner product of second derivatives.
  Second, the interpolation error of the competitor can be expressed as an integral of $f^((4))$ against a Peano kernel, whose modulus is bounded by the constants in @eq:spline-error.
  Combining the two gives the three estimates; the constants are sharp and are attained, up to the usual factor, by functions with constant fourth derivative.
]

#example(name: "Clamped versus natural spline")[
  Interpolate $sin x$ on $[0, 1]$ with $N = 8$ equal subintervals and $h = 1 slash 8$.
  With the clamped conditions and the exact endpoint slopes, $M_4 = 1$ and @eq:spline-error predicts an error of at most $5 slash 384 dot h^4 approx 3.2 times 10^(-6)$; the observed maximum error is $5.3 times 10^(-7)$.
  The natural spline on the same grid gives $6.5 times 10^(-4)$, three orders of magnitude worse, and refining the grid barely helps: the errors for $N = 8, 16, 32$ are $6.5 times 10^(-4)$, $1.6 times 10^(-4)$ and $4.0 times 10^(-5)$, which decrease like $h^2$ and not like $h^4$.
  The loss is entirely due to the artificial condition $S''(1) = 0$, which is false for $sin x$ at $x = 1$; the interior of the interval is far more accurate than the maximum error suggests.
]

The second property is optimality, and it is what the word *spline* originally meant.

#note(title: "Optimal smoothness")[
  Among all functions of class $C^2$ that interpolate the data and take the prescribed end slopes, the cubic spline is the unique minimizer of the bending energy
  $
    integral_a^b (S''(x))^2 dif x.
  $
  For the natural spline the same statement holds with no slope conditions imposed, the minimizer then satisfying $S''(a) = S''(b) = 0$ as a natural boundary condition of the variational problem.
  This is the precise sense in which a spline is the *smoothest* interpolant, and it explains both its good behaviour and its sensitivity to the boundary conditions: the data determine everything except the two end slopes, and the minimizer fills them in the way that bends least.
]

The third property is numerical stability, and it is the reason the moment equations are used rather than the Vandermonde system of the interpolating polynomial.

#note(title: "A well-conditioned tridiagonal system")[
  The matrix in @eq:moment-equations does not depend on the values $y_i$ and has a condition number bounded independently of $N$, because it is a strictly diagonally dominant matrix with a fixed diagonal.
  The whole spline therefore costs $O(N)$ operations and is computed by a backward stable banded solver, the Thomas algorithm of *Tridiagonal Systems and Thomas Algorithm*.
  This contrasts sharply with the monomial representation of *The Interpolation Problem: Existence and Uniqueness*, where the same interpolant is obtained from a dense system whose condition number grows exponentially with the number of nodes.
]

The balance sheet of the cubic spline is therefore short.

- *Advantages.* It is $C^2$, hence differentiable twice and usable in differential equations; it attains fourth order accuracy when the end conditions are correct; and it is computed by a banded, well-conditioned system in $O(N)$ operations.
- *Drawbacks.* It needs two boundary conditions that the data may not provide; it is only $C^2$, so the third derivative jumps at every node; it does not preserve shape, since a monotone or positive data set can produce a spline that overshoots and oscillates mildly; and a change of one value alters the whole spline in principle, although its influence decays geometrically with distance from the changed node.

Two qualifications belong to the drawbacks just listed:
- The estimates @eq:spline-error refer to the global maximum on $[a, b]$ and presuppose the correct end conditions. A wrong boundary condition contaminates the first and last few subintervals and reduces the global order, as the comparison between the clamped and the natural spline in the example above shows, while the interior of the interval remains far more accurate than the maximum error suggests.
- When the end slopes are themselves estimated numerically, their error enters the spline with weight of order one near the boundary, in the sense of the discussion in *Hermite Interpolation*, and can dominate the fourth order estimate even when the conditions are formally correct.

== B-Splines and Local Bases // B 样条与局部基

The moment form of the previous section is the right tool for theory: it turns the spline problem into a tridiagonal system whose entries are divided differences.

It is not the right tool for computation, because it presupposes a particular degree and a particular boundary condition, and because the formula @eq:spline-moment-form mixes the data $y_i$ with the unknowns $M_i$.
A basis that depends only on the knots, and in which every spline has a simple coordinate vector, is what is needed, and it is provided by the B-splines.

#definition(name: "Knot Vector")[
  A *knot vector* on $[a, b]$ is a nondecreasing sequence $t_0 <= t_1 <= dots <= t_m$ with $t_0 = a$ and $t_m = b$.
  Repeated knots lower the continuity of the splines at that point: a knot repeated $r$ times gives continuity $C^(p-r)$ for splines of degree $p$.
] <def:knot-vector>

#definition(name: "B-Splines")[
  The *B-splines of degree zero* are the indicator functions of the intervals $[t_i, t_(i+1))$.
  For $p >= 1$ the *Cox–de Boor recursion* defines
  #eq[$
    N_(i,p) (x) = (x - t_i)/(t_(i+p) - t_i) N_(i,p-1) (x) + (t_(i+p+1) - x)/(t_(i+p+1) - t_(i+1)) N_(i+1,p-1) (x).
  $] <eq:bspline-recursion>
] <def:bspline>

The recursion is written with the convention that a quotient whose denominator vanishes is zero.
Its two structural properties are what make the B-splines a good basis.

#proposition(name: "Properties of B-Splines")[
  Each $N_(i,p)$ is a nonnegative piecewise polynomial of degree $p$ whose support is $[t_i, t_(i+p+1)]$, and on $[a, b]$ the B-splines form a partition of unity,
  $
    sum_i N_(i,p) (x) = 1.
  $
] <prop:bspline-properties>

#proof[
  Both claims are proved by induction on $p$.
  For $p = 0$ the indicator functions are nonnegative and sum to one wherever they are defined.
  If they hold for $p - 1$, then @eq:bspline-recursion writes $N_(i,p)$ as a combination with nonnegative weights, since the weights are ratios of nonnegative differences, and the support is the union of the supports of the two terms.
  Summing the recursion over $i$ makes the two sums telescope into the same expression, which equals one by the induction hypothesis.
]

#theorem(name: "Dimension of a Spline Space")[
  Let $t_0, dots, t_m$ be a knot vector and $p >= 0$.
  Then the splines of degree $p$ with these knots form a vector space of dimension $m - p$, and the B-splines $N_(0,p), dots, N_(m-p-1,p)$ are a basis of it.
] <thm:spline-dimension>

The count is transparent once one notices that the recursion @eq:bspline-recursion starts from $m$ indicator functions of degree zero and loses one basis function at each step because the first and last knots support no degree-one spline.

#example(name: "The uniform cubic B-spline")[
  Take integer knots and $p = 3$.
  The B-spline supported on $[-2, 2]$ equals $1 slash 6$ at $x = ±1$, $2 slash 3$ at $x = 0$, and vanishes outside $(-2, 2)$, so that the four unit-spaced values sum to one, in accordance with partition of unity.
  It is the cubic analogue of the hat function of degree one, and translates of it by integers form the basis of the uniform cubic splines used in computer graphics and in signal processing.
]

#figure(
  image("img/bspline-basis.svg", width: 62%),
  caption: [Cubic B-splines on a uniform knot vector of spacing one. Each basis function is supported on four consecutive knot intervals, and in the window shown exactly seven translates are active: their sum, dashed, is identically one. Such a local support is what makes the basis numerically stable, and what allows a single coefficient to be changed without recomputing the whole spline.],
) <fig:bspline-basis>

#note(title: "de Boor's algorithm and stability")[
  A spline written as $S = sum_i c_i N_(i,p)$ is evaluated by de Boor's algorithm, a triangular recursion of the same shape as the divided difference table of *Newton Interpolation and Divided Differences*.
  Every step is an affine combination with positive weights summing to one, so no cancellation occurs and the evaluation is backward stable in the sense of #link(<def:backward-stability>)[*Backward Stable Algorithm*].
  In addition, summing the absolute values of the basis functions gives one by partition of unity, so the Lebesgue constant of the basis is one and does not grow with the number of knots; this is the structural reason why the B-spline basis replaced the monomial basis in every serious spline implementation.
]

The two descriptions of the cubic splines are related in the expected way: with knots at the data points and degree three, the splines of this chapter are exactly the span of the B-splines, and the moment equations @eq:moment-equations are the collocation system in the B-spline basis after elimination of the knot values.
The moment form is convenient for proving error estimates, and the B-spline form is convenient for computing; both describe the same space.

The chapter closes the first of the two cures announced in *Interpolation Error and Runge Phenomenon*.
Piecewise interpolation keeps the Lebesgue constant bounded and reaches any prescribed accuracy by refining the grid, and the cubic spline does so while remaining twice differentiable.
The remaining question, namely what happens when the data are noisy and cannot be interpolated at all, is taken up in *Function Approximation and Curve Fitting*.

= Function Approximation and Curve Fitting // 函数逼近与曲线拟合

#counter(math.equation).update(0)

The two previous chapters constructed a polynomial that reproduces the data exactly.
Exact reproduction is the right goal only when the data are exact: a table of measured values is better represented by a curve that passes near the points than by one that passes through them.

Replacing the interpolation conditions by an error criterion turns the problem into a minimization.
The criterion is a norm, and the choice of norm organizes the chapter.

- *Uniform norm.* Minimizing the largest deviation gives the best uniform approximation, characterized by the equioscillation of the error.
- *Weighted square norm.* Minimizing an integral of the squared deviation gives continuous least squares, whose normal equations are diagonalized by orthogonal polynomials.
- *Discrete square norm.* Minimizing a weighted sum of squared residuals gives curve fitting, the version used for noisy data.
- *Periodic data.* When the function is periodic, the natural space is spanned by trigonometric polynomials, and the coefficients are computed by the discrete Fourier transform.

One algebraic structure underlies all four: the minimizer is the orthogonal projection of $f$ onto a finite-dimensional subspace.
Only the inner product changes, and with it the computational difficulty.

Existence is not the issue — the Weierstrass theorems of *Analyse Mathématique* guarantee arbitrarily accurate polynomial approximation, and linear algebra guarantees a least-squares solution.
The numerical questions are which element attains the minimum, how sensitive it is to perturbations, and which basis makes the computation stable.

== Best Uniform Approximation // 最佳一致逼近

The first criterion is the worst case: a polynomial is good if its largest deviation from $f$ on the whole interval is small.
This is the natural criterion when a guaranteed tolerance is required, for instance when the polynomial replaces $f$ inside a device.

#definition(name: "Best Uniform Approximation")[
  Let $f in C[a, b]$ and $n >= 0$.
  The *best uniform approximation error* of $f$ by polynomials of degree at most $n$ is
  #eq[$
    E_n^* (f) = min_(p in Pi_n) ||f - p||_oo, quad ||g||_oo = max_(x in [a, b]) abs(g(x)).
  $] <eq:best-uniform-error>
  A polynomial $p^* in Pi_n$ attaining the minimum is called a *best uniform approximation* of $f$, or a *minimax approximation*.
] <def:best-uniform-approximation>

The notation $E_n^* (f)$ is the one used, without a name, in the interpolation bound of *Interpolation Error and Runge Phenomenon*.
There it measured how well any interpolant could possibly do; here it becomes the object of study.

The minimum is taken over the finite-dimensional space $Pi_n$, and finite dimension makes it attained.

#lemma(name: "Existence of a Best Uniform Approximation")[
  For every $f in C[a, b]$ and every $n >= 0$ there exists $p^* in Pi_n$ with $||f - p^*||_oo = E_n^* (f)$.
] <lem:best-approximation-exists>

#proof[
  Choose $p_k in Pi_n$ with $||f - p_k||_oo -> E_n^* (f)$.
  Then $||p_k||_oo <= ||f||_oo + ||f - p_k||_oo$ is bounded, so the values of $p_k$ at any fixed $n + 1$ distinct points of $[a, b]$ are bounded.
  The map from the coefficients of a polynomial to its values at these points is invertible, being a Vandermonde system, so the coefficients of $p_k$ are bounded as well.
  By the Bolzano–Weierstrass theorem a subsequence of coefficient vectors converges to some vector $c^*$.
  The corresponding polynomials converge uniformly to their limit $p^*$, and continuity of the maximum norm gives $||f - p^*||_oo = E_n^* (f)$.
]

The lemma produces a minimizer but says nothing about its accuracy: $E_n^* (f)$ could stay away from zero.
That it tends to zero is the content of the Weierstrass theorem.

#note(title: "The Weierstrass theorems")[
  The *first Weierstrass approximation theorem*, proved in *Analyse Mathématique*, states that every $f in C[a, b]$ is the uniform limit of polynomials on $[a, b]$, hence $E_n^* (f) -> 0$.
  The second theorem gives the periodic counterpart: every continuous $2 pi$-periodic function is the uniform limit of trigonometric polynomials.
  Both are existence statements; neither produces the approximant, and neither quantifies the rate.
  This section answers the first question, and the last section of the chapter answers the second.
]

Among all polynomials of degree at most $n$, the best one is characterized by the way its error oscillates.

#theorem(name: "Chebyshev Alternation Theorem")[
  Let $f in C[a, b]$ and $p in Pi_n$, and assume that $f - p$ is not identically zero.
  Then $p$ is a best uniform approximation of $f$ if and only if there exist $n + 2$ points
  $
    a <= x_0 < x_1 < dots.c < x_(n+1) <= b
  $
  such that
  $
    abs(f(x_i) - p(x_i)) = ||f - p||_oo, quad "sign"(f(x_(i+1)) - p(x_(i+1))) = -"sign"(f(x_i) - p(x_i))
  $
  for $i = 0, dots, n$.
  In that case the best uniform approximation is unique.
] <thm:chebyshev-alternation>

#proof[
  *Sufficiency.*
  Suppose such points exist and let $q in Pi_n$ satisfy $||f - q||_oo < ||f - p||_oo$.
  At each $x_i$ we have $abs(f(x_i) - q(x_i)) < abs(f(x_i) - p(x_i))$, so $q(x_i) - p(x_i)$ has the sign of $f(x_i) - p(x_i)$.
  These signs alternate with $i$, so $q - p$ has at least $n + 1$ zeros in $[a, b]$.
  But $q - p$ has degree at most $n$ and is not zero, a contradiction.
  Hence no competitor is strictly better.

  *Uniqueness.*
  If $p$ and $q != p$ are both best, the same counting applies to $q - p$ and gives $n + 1$ zeros, which is impossible for a nonzero polynomial of degree at most $n$.

  *Necessity.*
  Let $E = ||f - p||_oo > 0$ and let $X = {x in [a, b] : abs(f(x) - p(x)) = E}$ be the set of extremal points.
  Assume that $X$ contains no $n + 2$ points at which $f - p$ alternates in sign.
  Then $X$ splits into at most $n + 1$ blocks on which $f - p$ has constant sign, and consecutive blocks have opposite signs.
  Place one point $eta_j$ between consecutive blocks and let $h$ be the product of the factors $x - eta_j$.
  There are at most $n$ factors, so $h in Pi_n$, and $h$ has constant sign on each block, with the sign alternating between blocks.
  After multiplying $h$ by $-1$ if necessary, $h$ has the sign of $f - p$ on every block, so $(f - p) h > 0$ on $X$.
  By compactness there is $delta > 0$ with $(f - p) h >= delta$ on $X$.

  For $epsilon > 0$ consider $p_epsilon = p + epsilon h$.
  On $X$,
  $
    abs(f - p_epsilon)^2 = (f - p)^2 - 2 epsilon (f - p) h + epsilon^2 h^2 <= E^2 - 2 epsilon delta + epsilon^2 ||h||_oo^2.
  $
  The right-hand side is strictly smaller than $E^2$ for small $epsilon$.
  Outside a neighbourhood of $X$ the error $abs(f - p)$ is bounded by $E - eta$ for some $eta > 0$, and the perturbation $epsilon h$ is smaller than $eta slash 2$ there, while in the remaining neighbourhood the quadratic estimate applies.
  Hence $||f - p_epsilon||_oo < E$, contradicting the optimality of $p$.
]

The sufficiency argument is quantitative, and it yields a lower bound that is useful even when the best approximation is unknown.

#proposition(name: "de la Vallée Poussin Lower Bound")[
  Let $f in C[a, b]$, $p in Pi_n$, and let $x_0 < dots.c < x_(n+1)$ be points at which $f - p$ alternates in sign.
  Then
  $
    E_n^* (f) >= min_(0 <= i <= n+1) abs(f(x_i) - p(x_i)).
  $
] <prop:de-la-vallee-poussin>

#proof[
  Let $m = min_i abs(f(x_i) - p(x_i))$ and suppose $q in Pi_n$ satisfies $||f - q||_oo < m$.
  Then $q - p$ has the sign of $f - p$ at every $x_i$, hence alternates in sign at $n + 2$ points and has at least $n + 1$ zeros, which is impossible for a nonzero polynomial of degree at most $n$.
]

The alternation theorem is constructive when read backwards.
If $n + 2$ reference points are chosen, the conditions
$
  f(x_i) - p(x_i) = (-1)^i E, quad i = 0, dots, n + 1,
$
are $n + 2$ linear equations for the $n + 1$ coefficients of $p$ and the number $E$.
The Remez algorithm solves this system, moves the reference to the extrema of the new error, and repeats.

1. Choose $n + 2$ points $x_0 < dots.c < x_(n+1)$ in $[a, b]$.
2. Solve the linear system above for $p$ and $E$; the system is nonsingular for distinct reference points.
3. Compute the local extrema of $f - p$ on $[a, b]$ and replace the reference by $n + 2$ of them at which the error alternates and is largest in absolute value.
4. Stop when $max abs(f - p) - abs(E)$ is below the tolerance; otherwise return to step 2.

Convergence of the exchange is not proved here; in practice it is fast.
#link(<prop:de-la-vallee-poussin>)[*The lower bound*] supplies the certificate: when it coincides with $max abs(f - p)$, the current polynomial is optimal.

#example(name: "Best linear approximation of $x^2$")[
  Let $f(x) = x^2$ on $[0, 1]$ and $n = 1$.
  The polynomial $p^* (x) = x - 1 slash 8$ satisfies
  $
    f(x) - p^* (x) = (x - 1 slash 2)^2 - 1 slash 8,
  $
  so its error is $1 slash 8$ at $x = 0$, $-1 slash 8$ at $x = 1 slash 2$, and $1 slash 8$ at $x = 1$.
  These are $n + 2$ alternating points, so #link(<thm:chebyshev-alternation>)[the alternation theorem] proves that $p^*$ is optimal and that $E_1^* (x^2) = 1 slash 8$.
] <ex:best-linear-approximation>

The gain over the elementary constructions is substantial.
The Taylor polynomial of degree one at the origin is $0$ and has error $1$, and the interpolant at the endpoints is $x$ and has error $1 slash 4$ at $x = 1 slash 2$.
The best approximation halves the interpolation error and removes the Taylor error entirely, at the price of an error that vanishes nowhere.

#note(title: "Rational approximation")[
  Replacing polynomials by quotients $r = p slash q$ of degrees $(m, n)$ enlarges the class of approximants and can improve the error by orders of magnitude when $f$ has poles close to the interval.
  The alternation principle survives: a best rational approximation is characterized by $m + n + 2$ alternating extrema, and a Remez-type exchange converges under mild assumptions.
  Rational approximation is not developed in this notebook; the polynomial theory below is the model on which it is built.
]

== Chebyshev Polynomials and Economization // Chebyshev 多项式与多项式压缩

The alternation theorem characterizes the best approximation but does not exhibit it.
One family of polynomials makes the construction explicit, and the same family settles the node question left open in the interpolation chapter.

The polynomials are defined by a trigonometric identity.

#definition(name: "Chebyshev Polynomials")[
  For $n >= 0$ and $x in [-1, 1]$, the *Chebyshev polynomial of the first kind* is
  $
    T_n (x) = cos(n arccos x).
  $
  Equivalently, the sequence is defined by $T_0 = 1$, $T_1 = x$ and the recurrence
  #eq[$
    T_(n+1) (x) = 2 x T_n (x) - T_(n-1) (x), quad n >= 1.
  $] <eq:chebyshev-recurrence>
] <def:chebyshev-polynomial>

The right-hand side of the definition is not visibly a polynomial.
That it is one follows from the recurrence by induction, since $cos((n + 1) theta) + cos((n - 1) theta) = 2 cos theta cos(n theta)$; the recurrence then defines $T_n$ for every real $x$.

#proposition(name: "Properties of the Chebyshev Polynomials")[
  For $n >= 1$:
  + $T_n$ has degree $n$, with leading coefficient $2^(n-1)$ for $n >= 1$;
  + $abs(T_n (x)) <= 1$ on $[-1, 1]$, and $T_n$ attains $plus.minus 1$ alternately at the $n + 1$ points $x_k = cos(k pi slash n)$, where $T_n (x_k) = (-1)^k$;
  + $T_n$ has the $n$ simple zeros $x_k = cos((2k - 1) pi slash (2n))$, $k = 1, dots, n$, all in $(-1, 1)$;
  + $T_n (-x) = (-1)^n T_n (x)$.
] <prop:chebyshev-properties>

#proof[
  The degree and the leading coefficient follow from the recurrence by induction.
  The bound and the extrema follow from $abs(cos theta) <= 1$ and $cos(k pi) = (-1)^k$ at $theta = k pi slash n$.
  The zeros solve $cos(n theta) = 0$, that is $n theta = (2k - 1) pi slash 2$.
  Parity follows from $cos(n(pi - theta)) = (-1)^n cos(n theta)$.
]

The first two items make $T_n$ the polynomial of degree $n$ with the smallest possible size on $[-1, 1]$ among those with a fixed leading coefficient.

#theorem(name: "Minimal Deviation of Monic Polynomials")[
  Let $n >= 1$ and let $p(x) = x^n + a_(n-1) x^(n-1) + dots.c + a_0$ be a monic polynomial of degree $n$.
  Then
  #eq[$
    max_(x in [-1, 1]) abs(p(x)) >= 2^(1-n),
  $] <eq:chebyshev-minimal-monic>
  with equality if and only if $p = 2^(1-n) T_n$.
] <thm:chebyshev-minimax>

#proof[
  The polynomial $2^(1-n) T_n$ is monic by #link(<prop:chebyshev-properties>)[the leading coefficient] and has absolute value at most $2^(1-n)$ on $[-1, 1]$, so the bound is attained.

  Suppose a monic $p$ satisfies $||p||_oo < 2^(1-n)$.
  At the $n + 1$ extrema $x_k = cos(k pi slash n)$ of $T_n$, the polynomial
  $
    q = 2^(1-n) T_n - p
  $
  has degree at most $n - 1$, and at $x_k$ it equals $(-1)^k 2^(1-n) - p(x_k)$, whose sign is $(-1)^k$ because $abs(p(x_k)) < 2^(1-n)$.
  Hence $q$ alternates in sign at $n + 1$ points and has at least $n$ zeros, contradicting $"deg" q <= n - 1$ unless $q = 0$; but $q = 0$ means $p = 2^(1-n) T_n$, which was excluded.
]

#figure(
  image("img/chebyshev-extrema-zeros.svg", width: 88%),
  caption: [Top: $T_5$ on $[-1, 1]$, with its six alternating extrema at $cos(k pi slash 5)$ and its five zeros. Bottom: the monic polynomial $2^(-4) T_5$, whose deviation from zero is as small as possible among monic polynomials of degree five; the dashed lines mark the band $plus.minus 2^(-4)$.],
) <fig:chebyshev-extrema-zeros>

The theorem answers the node question of the interpolation chapter.
By #link(<cor:interpolation-error-bound>)[the interpolation error bound], the error depends on the nodes only through the maximum of $abs(omega)$, where $omega = product_(i=0)^n (x - x_i)$ is monic of degree $n + 1$.

#corollary(name: "Chebyshev Nodes are Optimal")[
  Among all choices of $n + 1$ distinct nodes in $[-1, 1]$, the maximum of $abs(omega)$ is minimized by the zeros of $T_(n+1)$, for which
  #eq[$
    abs(omega(x)) <= 2^(-n), quad x in [-1, 1].
  $] <eq:chebyshev-node-bound>
  Consequently, for $f in C^((n+1))[-1, 1]$,
  $
    ||f - L_n f||_oo <= (||f^((n+1))||_oo)/(2^n (n+1)!).
  $
] <cor:chebyshev-nodes-optimal>

#proof[
  $omega$ is monic of degree $n + 1$, so #link(<thm:chebyshev-minimax>)[the minimal deviation theorem] gives $||omega||_oo >= 2^(-n)$, with equality for $omega = 2^(-n) T_(n+1)$.
  The zeros of $T_(n+1)$ are the nodes that realize this choice.
  Substituting the bound into the interpolation remainder gives the estimate on $[-1, 1]$.
  On $[a, b]$ the affine change of variable $x = (a + b) slash 2 + ((b - a) slash 2) t$ multiplies the bound by $((b - a) slash 2)^(n+1)$, hence
  $
    abs(omega(x)) <= ((b - a)/(2))^(n+1) 2^(-n) = ((b - a)^(n+1))/(2^(2n+1)).
  $
]

#link(<cor:chebyshev-nodes-optimal>)[The corollary] settles the optimal-node half of the promise made in *Interpolation Error and Runge Phenomenon*.
The other half is the comparison with the best possible error.
By #link(<lem:interpolation-operator-bound>)[the interpolation operator bound],
$
  E_n^* (f) <= ||f - L_n f||_oo <= (1 + Lambda_n) E_n^* (f),
$
so interpolation at Chebyshev nodes is optimal up to the Lebesgue constant, and that constant grows only logarithmically.

#note(title: "Growth of the Lebesgue constant")[
  For Chebyshev nodes, $Lambda_n = (2 slash pi) log n + O(1)$.
  Every set of $n + 1$ nodes has a Lebesgue constant growing at least logarithmically, so no interpolation scheme can remove the factor; the proof of both statements belongs to approximation theory.
  What matters here is the consequence: the interpolation error exceeds the best possible error by a factor that grows so slowly that it is negligible in practice.
]

The minimal deviation theorem also gives a practical way of lowering the degree of a polynomial with controlled damage.

#proposition(name: "Economization")[
  Let $p = sum_(k=0)^n b_k T_k$ be a polynomial written in the Chebyshev basis.
  Then for every $m < n$,
  $
    max_(x in [-1, 1]) abs(p(x) - sum_(k=0)^m b_k T_k (x)) <= sum_(k=m+1)^n abs(b_k).
  $
] <prop:economization>

#proof[
  On $[-1, 1]$ we have $abs(T_k) <= 1$ by #link(<prop:chebyshev-properties>)[the properties], so the triangle inequality gives the bound.
]

#example(name: "Economizing the Taylor polynomial of $e^x$")[
  The Taylor polynomial of degree five for $e^x$ at the origin is
  $
    p_5(x) = 1 + x + x^2/2 + x^3/6 + x^4/24 + x^5/120.
  $
  Since $x^5 = (T_5 + 5 T_3 + 10 T_1) slash 16$, the coefficient of $T_5$ in $p_5$ is $1 slash 1920$.
  Dropping this term gives a polynomial of degree four whose error on $[-1, 1]$ is at most
  $
    abs(e^x - p_5(x)) + 1 slash 1920 <= 1.62 times 10^(-3) + 0.52 times 10^(-3) approx 2.1 times 10^(-3),
  $
  whereas the Taylor polynomial of degree four has error $approx 9.9 times 10^(-3)$.
  The economized polynomial is four times more accurate than the Taylor polynomial of the same degree, at the cost of one subtraction.
] <ex:taylor-economization>

== Continuous Least-Squares Approximation // 连续最小二乘逼近

The uniform norm measures the worst point; the square norm measures the average.
Averaging is the right choice when errors of either sign are equally likely, or when the approximant is used inside an integral.

The square norm comes from an inner product, and the minimizer is therefore a projection.
This is the geometry of *Algèbre Linéaire* transported to a function space.

Throughout this section, $⟨dot, dot⟩_w$ and $||dot||_(2,w)$ are the weighted inner product and square norm of @eq:weighted-inner-product, with a positive weight $w$ on $(a, b)$ whose moments are finite.
All constructions below hold for this inner product; the unweighted case $w = 1$ is the default.

#definition(name: "Best Square Approximation")[
  Let $f$ be continuous on $[a, b]$ and $n >= 0$.
  A polynomial $p^* in Pi_n$ satisfying
  $
    ||f - p^*||_(2,w) = min_(p in Pi_n) ||f - p||_(2,w)
  $
  is called a *best approximation of $f$ in the square mean*, or the *continuous least-squares approximation* of $f$.
] <def:best-square-approximation>

#theorem(name: "Continuous Normal Equations")[
  Let $phi_0, dots, phi_n$ be a basis of $Pi_n$ and let $p^* = sum_(j=0)^n c_j phi_j$.
  Then $p^*$ is the best square approximation of $f$ if and only if
  #eq[$
    ⟨ f - p^*, phi_j ⟩_w = 0, quad j = 0, dots, n.
  $] <eq:continuous-normal-equations>
  Equivalently, the coefficients solve
  #eq[$
    G c = d, quad G_(j k) = ⟨ phi_j, phi_k ⟩_w, quad d_j = ⟨ f, phi_j ⟩_w.
  $] <eq:gram-system>
  The Gram matrix $G$ is symmetric and positive definite, so the solution is unique.
] <thm:continuous-normal-equations>

#proof[
  Write $Q(c) = ||f - sum_j c_j phi_j||_(2,w)^2$.
  Expanding,
  $
    Q(c) = ||f||_(2,w)^2 - 2 sum_j c_j ⟨ f, phi_j ⟩_w + sum_(j,k) c_j c_k ⟨ phi_j, phi_k ⟩_w,
  $
  which is a quadratic form with Hessian $2 G$.
  For $c != 0$, $c^"T" G c = ||sum_j c_j phi_j||_(2,w)^2 > 0$ because the $phi_j$ are linearly independent and $w$ is positive, so $G$ is positive definite and $Q$ is strictly convex.
  Its unique stationary point satisfies $nabla Q = 0$, that is $-2 d + 2 G c = 0$, which is @eq:gram-system.
  The stationarity conditions are exactly the orthogonality relations @eq:continuous-normal-equations.
]

#corollary(name: "Square Error Identity")[
  With the notation of #link(<thm:continuous-normal-equations>)[the normal equations],
  #eq[$
    ||f - p^*||_(2,w)^2 = ||f||_(2,w)^2 - sum_(j=0)^n c_j d_j.
  $] <eq:square-error-identity>
] <cor:square-approximation-error>

#proof[
  Since $f - p^*$ is orthogonal to $p^*$, Pythagoras gives $||f||^2 = ||f - p^*||^2 + ||p^*||^2$.
  Moreover $||p^*||^2 = ⟨ p^*, p^* ⟩_w = ⟨ p^*, f ⟩_w = sum_j c_j ⟨ phi_j, f ⟩_w = sum_j c_j d_j$.
]

#example(name: "Best linear square approximation of $sqrt(x)$")[
  Let $f(x) = sqrt(x)$ on $[0, 1]$ with $w = 1$ and $n = 1$.
  With $phi_0 = 1$ and $phi_1 = x$,
  $
    G = mat(1, 1/2; 1/2, 1/3), quad d = (2/3, 2/5)^"T",
  $
  and @eq:gram-system gives $c_0 = 4 slash 15$ and $c_1 = 4 slash 5$, so
  $
    p^* (x) = 4/15 + 4/5 x.
  $
  The square error is $||f - p^*||_2^2 = 1 slash 2 - 112 slash 225 = 1 slash 450$, that is $||f - p^*||_2 approx 0.047$.
  The pointwise error is largest at the singular endpoint, $f(0) - p^* (0) = -4 slash 15 approx -0.267$.
  The square norm tolerates this because the error is large only on a short interval near the endpoint; the uniform best approximation of the previous section would not.
] <ex:continuous-least-squares>

#example(name: "The Hilbert matrix as a Gram matrix")[
  Take the monomial basis $phi_j (x) = x^j$ on $[0, 1]$ with $w = 1$.
  Then
  $
    G_(j k) = integral_0^1 x^(j + k) dif x = 1/(j + k + 1),
  $
  which is exactly the Hilbert matrix of *Condition Number and Ill-Conditioned Problems*.
  This is where Hilbert matrices come from: they are the Gram matrices of the monomial basis, and the ill-conditioning of least squares in that basis is the ill-conditioning of the Hilbert matrix.
  For $n = 4$ the condition number is already $4.8 times 10^5$, and for $n = 9$ it is $1.6 times 10^13$.
  The normal equations of a degree-nine fit in the monomial basis therefore cannot be solved accurately in double precision, although the approximation problem itself is perfectly well posed.
] <ex:hilbert-gram>

#note(title: "The basis, not the problem")[
  The failure is not in the square norm and not in the minimization: for every $n$ the best approximation exists and is unique, and its square error is given by @eq:square-error-identity.
  The failure is in the monomial basis, whose Gram matrix couples all coefficients and amplifies perturbations.
  A basis that makes $G$ diagonal removes the difficulty at once, and such bases are the subject of the next section.
]

== Orthogonal Polynomials // 正交多项式

The Gram matrix is diagonal precisely when the basis functions are mutually orthogonal.
For a given weight and interval there is a canonical such basis, and it is characterized by a three-term recurrence.

#definition(name: "Orthogonal Polynomials")[
  A sequence $(p_n)_(n >= 0)$ is a family of *orthogonal polynomials* with respect to the weight $w$ on $(a, b)$ if each $p_n$ is a polynomial of degree $n$ and
  $
    ⟨ p_m, p_n ⟩_w = 0, quad m != n.
  $
  The family is *monic* if each $p_n$ is monic.
] <def:orthogonal-polynomials>

The monic normalization makes the recurrence cleanest; any nonzero multiple of $p_n$ satisfies the same orthogonality relations.

#proposition(name: "Classical Orthogonal Polynomials")[
  The following families are orthogonal for the stated weight and interval, with the stated recurrence and squared norm.
  #tex-table(
    ("Family", "Interval", "Weight", [Recurrence], [Norm squared]),
    ([Legendre $P_n$], [$[-1, 1]$], [$1$], [$(n+1) P_(n+1) = (2n+1) x P_n - n P_(n-1)$], [$2/(2n+1)$]),
    ([Chebyshev $T_n$], [$[-1, 1]$], [$(1 - x^2)^(-1/2)$], [$T_(n+1) = 2x T_n - T_(n-1)$], [$pi$ if $n = 0$, $pi slash 2$ otherwise]),
    ([Laguerre $L_n$], [$[0, oo)$], [$e^(-x)$], [$(n+1) L_(n+1) = (2n+1-x) L_n - n L_(n-1)$], [$1$]),
    ([Hermite $H_n$], [$(-oo, oo)$], [$e^(-x^2)$], [$H_(n+1) = 2x H_n - 2n H_(n-1)$], [$2^n n! sqrt(pi)$]),
  )
] <prop:classical-orthogonal-polynomials>

The recurrences in the table refer to the standard normalization of each family, the one in which the stated squared norm holds; the monic normalization of the next theorem differs from it by constant factors.
The two families used in this notebook are Legendre and Chebyshev; Laguerre and Hermite are recorded because they are the orthogonal families of the half-line and of the whole line, and because they reappear as soon as an integral over an unbounded interval is discretized.

#theorem(name: "Three-Term Recurrence")[
  Let $(p_n)$ be the monic orthogonal polynomials for $w$ on $(a, b)$, with the convention $p_(-1) = 0$.
  Then
  #eq[$
    p_(n+1)(x) = (x - alpha_n) p_n (x) - beta_n p_(n-1) (x), quad n >= 0,
  $] <eq:three-term-recurrence>
  where
  $
    alpha_n = (⟨ x p_n, p_n ⟩_w)/(⟨ p_n, p_n ⟩_w), quad beta_n = (⟨ p_n, p_n ⟩_w)/(⟨ p_(n-1), p_(n-1) ⟩_w) quad (n >= 1),
  $
  and $beta_0$ is arbitrary.
] <thm:three-term-recurrence>

#proof[
  The polynomial $x p_n$ has degree $n + 1$, so it expands in the orthogonal basis as
  $
    x p_n = sum_(k=0)^(n+1) gamma_k p_k, quad gamma_k = (⟨ x p_n, p_k ⟩_w)/(⟨ p_k, p_k ⟩_w).
  $
  For $k <= n - 2$, orthogonality gives $⟨ x p_n, p_k ⟩_w = ⟨ p_n, x p_k ⟩_w = 0$, because $x p_k$ has degree $k + 1 <= n - 1$.
  Hence only $k = n - 1, n, n + 1$ survive, and comparing leading coefficients gives $gamma_(n+1) = 1$.
  The coefficients of $p_n$ and $p_(n-1)$ are the stated $alpha_n$ and $beta_n$.
]

#theorem(name: "Zeros of Orthogonal Polynomials")[
  For $n >= 1$, $p_n$ has $n$ simple zeros, all in $(a, b)$.
] <thm:orthogonal-polynomial-zeros>

#proof[
  A polynomial of degree $n$ has at most $n$ real zeros.
  Suppose $p_n$ changes sign at only $m < n$ distinct points $xi_1, dots, xi_m$ in $(a, b)$, where the zeros of odd multiplicity are located.
  Then $p_n (x) product_(i=1)^m (x - xi_i)$ does not change sign on $(a, b)$, so
  $
    integral_a^b w(x) p_n (x) product_(i=1)^m (x - xi_i) dif x != 0.
  $
  But the product has degree $m < n$, so it is orthogonal to $p_n$ and the integral must vanish, a contradiction.
  Hence $m = n$ and every zero is simple.
]

#note(title: "Interlacing of the zeros")[
  The zeros of $p_n$ and $p_(n+1)$ interlace: between two consecutive zeros of $p_(n+1)$ there is exactly one zero of $p_n$.
  The statement follows from the recurrence @eq:three-term-recurrence by a Sturm comparison, and it is the reason why the nodes built from orthogonal polynomials are well separated.
  It is used in *Gaussian Quadrature*, where the zeros of $p_(n+1)$ are taken as nodes.
]

#theorem(name: "Orthogonal Expansion")[
  Let $(p_k)$ be orthogonal for $w$ on $(a, b)$ and let $f$ be continuous.
  The best square approximation of $f$ in $Pi_n$ is
  #eq[$
    p^* = sum_(k=0)^n c_k p_k, quad c_k = (⟨ f, p_k ⟩_w)/(⟨ p_k, p_k ⟩_w),
  $] <eq:orthogonal-coefficients>
  and its error is given by @eq:square-error-identity.
] <thm:orthogonal-expansion>

#proof[
  The Gram matrix in the orthogonal basis is diagonal with entries $⟨ p_k, p_k ⟩_w$, so #link(<thm:continuous-normal-equations>)[the normal equations] reduce to the stated formula for $c_k$.
  The error identity is #link(<cor:square-approximation-error>)[the square error identity], with $d_k = ⟨ f, p_k ⟩_w$.
]

This is the general form of the Fourier expansion.
With $w = 1$ on $[-1, 1]$ and $p_k = P_k$ the coefficients are the Legendre coefficients of $f$; with $p_k = T_k$ they are the Chebyshev coefficients.
The trigonometric case of *Analyse Harmonique* is the same statement with $p_k$ replaced by $e^("i"k x)$ and the interval by the circle.
The inequality $sum c_k^2 ⟨ p_k, p_k ⟩_w <= ||f||_(2,w)^2$ is Bessel's inequality, and equality in the limit is Parseval's identity.

#example(name: "Legendre expansion of $e^x$")[
  On $[-1, 1]$ with $w = 1$, expand $f(x) = e^x$ up to degree two.
  The coefficients are
  $
    c_0 = 1/2 integral_(-1)^1 e^x dif x = sinh 1 approx 1.1752, quad
    c_1 = 3/2 integral_(-1)^1 x e^x dif x = 3/e approx 1.1036,
  $
  and
  $
    c_2 = 5/2 integral_(-1)^1 (3 x^2 - 1)/2 e^x dif x = 5/2 (e - 7/e) approx 0.3584.
  $
  The truncated expansion is $c_0 P_0 + c_1 P_1 + c_2 P_2$, and @eq:square-error-identity gives
  $
    ||f - p^*||_2^2 = sinh 2 - (2 c_0^2 + 2/3 c_1^2 + 2/5 c_2^2) approx 1.3 times 10^(-3),
  $
  so $||f - p^*||_2 approx 0.036$.
] <ex:legendre-expansion>

#note(title: "Clenshaw summation")[
  The recurrence @eq:three-term-recurrence evaluates a truncated orthogonal expansion without forming the polynomials individually.
  For $S = sum_(k=0)^n c_k p_k$, the backwards recursion
  $
    b_k = c_k + (x - alpha_k) b_(k+1) - beta_(k+1) b_(k+2), quad b_(n+1) = b_(n+2) = 0,
  $
  gives $S = b_0 p_0$ after $n$ steps.
  The cost is $O(n)$ operations and no cancellation, exactly as in Horner's scheme of *Algorithm Design Techniques*.
]

The zeros of $p_n$ are not merely a qualitative fact.
They are the nodes at which Gaussian quadrature attains its maximal algebraic accuracy, and that construction is developed in *Gaussian Quadrature*.

== Discrete Least-Squares Fitting // 离散最小二乘拟合

Interpolation and continuous approximation both assume that the data determine the function: values at nodes, or an integrable function.
Measured data are different.
There are more observations than parameters, the values are noisy, and the model is chosen in advance.

In matrix form the data give an overdetermined linear system $A c = y$ with more equations than unknowns.
Such a system usually has no exact solution: when no vector $c$ satisfies $A c = y$, it is called *inconsistent*.
The least-squares problem replaces the unsolvable system by the minimization of a weighted sum of squared residuals.

#note(title: "Overdetermined and inconsistent systems")[
  Let $A in bb(R)^(m times n)$ with $m > n$ and $b in bb(R)^m$.
  - If $b = A x$ for some $x$, the overdetermined system is consistent and has an exact solution.
  - If no such $x$ exists, the system is inconsistent; one then minimizes $||A x - b||_2^2$ instead.
  - Inconsistency is equivalent to $"rank"(A) < "rank"(A | b)$; the normal equations $A^"T" A x = A^"T" b$ always have a solution, unique when $A$ has full column rank.

  The algebraic theorem is stated in *Algèbre Linéaire*; the numerical questions are conditioning and stable computation.
]

#definition(name: "Discrete Least-Squares Fit")[
  Let $(x_i, y_i)$, $i = 1, dots, m$, be data with distinct nodes and let $omega_i > 0$ be weights.
  A polynomial $p^* in Pi_n$, with $n + 1 < m$, is a *weighted least-squares fit* of the data if it minimizes
  $
    sum_(i=1)^m omega_i (y_i - p(x_i))^2.
  $
] <def:discrete-least-squares>

Choosing a basis $phi_0, dots, phi_n$ of $Pi_n$ and writing $p = sum_j c_j phi_j$ turns the problem into a linear one.
With $A_(i j) = phi_j (x_i)$, $y = (y_1, dots, y_m)^"T"$ and $W = "diag"(omega_1, dots, omega_m)$, the residual is $y - A c$ and the fit minimizes $(y - A c)^"T" W (y - A c)$.
The normal equations are
#eq[$
  A^"T" W A c = A^"T" W y.
$] <eq:discrete-normal-equations>

#note(title: "What is inherited from linear algebra")[
  @eq:discrete-normal-equations gives the normal equations of *Algèbre Linéaire*, written for the inner product $⟨ u, v ⟩_W = u^"T" W v$.
  The theorem proved there states that a solution always exists and is unique exactly when $A$ has full column rank, which for $n + 1 < m$ holds whenever the nodes are distinct and the basis functions are linearly independent on them.
  Nothing is repeated here; the numerical question is how the solution is computed.
]

#proposition(name: "Conditioning of the Normal Equations")[
  Let $A in bb(R)^(m times (n+1))$ have full column rank and let $W = I$.
  Then
  #eq[$
    kappa_2(A^"T" A) = kappa_2(A)^2.
  $] <eq:normal-equation-conditioning>
] <prop:normal-equation-conditioning>

#proof[
  The nonzero singular values of $A^"T" A$ are the squares of those of $A$, and the condition number in the $2$-norm is the ratio of the extreme singular values.
]

The proposition explains why the normal equations are the wrong way to solve a least-squares problem.
Forming $A^"T" A$ squares the condition number, so half of the available digits are lost before the linear system is even solved.
If $A$ itself has condition number $10^8$, the normal equations have condition number $10^16$, and the computed solution carries no correct digit in double precision.

#proposition(name: "Discrete Orthogonal Bases")[
  Suppose $phi_0, dots, phi_n$ satisfy
  $
    ⟨ phi_j, phi_k ⟩_omega = sum_(i=1)^m omega_i phi_j (x_i) phi_k (x_i) = 0, quad j != k.
  $
  Then the normal equations are diagonal, and the least-squares fit is
  $
    p^* = sum_(k=0)^n c_k phi_k, quad c_k = (sum_(i=1)^m omega_i y_i phi_k (x_i))/(sum_(i=1)^m omega_i phi_k (x_i)^2).
  $
] <prop:discrete-orthogonal-basis>

#proof[
  The Gram matrix $A^"T" W A$ is diagonal with entries $sum_i omega_i phi_k (x_i)^2$, so @eq:discrete-normal-equations decouples.
]

#example(name: "A straight-line fit")[
  Fit $y = c_0 + c_1 x$ to $(0, 1)$, $(1, 2)$, $(2, 4)$, $(3, 5)$ with unit weights.
  The four equations are inconsistent, so the fit minimizes the sum of squared residuals instead of solving them exactly.
  The normal equations are
  $
    mat(4, 6; 6, 14) mat(c_0; c_1) = mat(12; 25),
  $
  whose solution is $c_0 = 0.9$ and $c_1 = 1.4$.
  The residuals are $0.1, -0.3, 0.3, -0.1$, and the sum of their squares is $0.2$.
] <ex:linear-least-squares-fit>

#example(name: "An exponential fit by linearization")[
  Fit $y = a e^(b x)$ to $(0, 2.0)$, $(1, 3.2)$, $(2, 5.2)$, $(3, 8.3)$.
  Taking logarithms turns the model into $ln y = ln a + b x$, a straight line in the data $(x_i, ln y_i)$.
  The least-squares line is
  $
    ln y = 0.6921 + 0.4755 x,
  $
  hence $a = e^0.6921 approx 2.00$ and $b approx 0.4755$, so the fitted model is $y = 2.00 e^(0.4755 x)$.
] <ex:exponential-fit>

#caution[
  Linearization changes the norm.
  Fitting $ln y$ by least squares minimizes $sum (ln y_i - ln a - b x_i)^2$, which is a sum of relative errors in $y$, not of absolute errors.
  The two fits differ, and neither is universally correct: the choice must follow the error model of the experiment, not the convenience of the transformation.
]

#note(title: "Common fitting models")[
  The same normal equations apply to any linear family $p(x) = sum_(j=0)^n c_j phi_(j)(x)$.
  Frequent choices are:
  - polynomial fit: $phi_(j)(x) = x^j$;
  - exponential model $y = a e^(b x)$ with $a > 0$: fit $ln y = ln a + b x$;
  - power-law model $y = a x^b$ with $a > 0$ and $x > 0$: fit $ln y = ln a + b ln x$;
  - logarithmic model $y = a + b ln x$: fit a straight line to $(ln x_i, y_i)$.
  Models that are nonlinear in the parameters, such as $y = a + b e^(c x)$, require nonlinear least squares and cannot be reduced to a linear normal system by a change of variables alone.
]

#figure(
  image("img/least-squares-fit.svg", width: 66%),
  caption: [The least-squares line $y = 0.9 + 1.4x$ through the four data points of the example. The vertical segments are the residuals whose squares are summed; their signs cancel in the fit, but their squares do not.],
) <fig:least-squares-fit>

#note(title: "Stable solution")[
  @eq:normal-equation-conditioning shows that forming $A^"T" W A$ costs half of the available digits.
  The remedy is to avoid the normal equations and factor $A$ orthogonally; this is developed in *Orthogonal Factorizations and QR Decomposition*, where the QR decomposition is applied to the least-squares problem.
  In the polynomial case a discrete orthogonal basis, as in #link(<prop:discrete-orthogonal-basis>)[the proposition above], achieves the same decoupling without modifying the matrix.
]

== Trigonometric Interpolation and DFT // 三角插值与离散 Fourier 变换

A polynomial cannot be periodic unless it is constant, so polynomial approximation is the wrong tool for periodic data.
The natural space is spanned by $1, cos x, sin x, dots.c, cos n x, sin n x$, whose complex form is the space of exponentials $e^("i" k x)$ with $abs(k) <= n$.

#definition(name: "Trigonometric Interpolation")[
  Let $N = 2 n + 1$ and let $x_j = 2 pi j slash N$ for $j = 0, dots, N - 1$.
  Given data $y_0, dots, y_(N-1)$, a *trigonometric interpolant* is a function
  $
    T(x) = sum_(k=-n)^n c_k e^("i" k x)
  $
  satisfying $T(x_j) = y_j$ for every $j$.
] <def:trigonometric-interpolation>

#theorem(name: "Existence and Uniqueness of the Trigonometric Interpolant")[
  For every data vector $(y_0, dots, y_(N-1))$ there is exactly one trigonometric interpolant, and its coefficients are
  #eq[$
    c_k = 1/N sum_(j=0)^(N-1) y_j e^(-"i" k x_j), quad k = -n, dots, n.
  $] <eq:trig-coefficients>
] <thm:trig-interpolation-uniqueness>

#proof[
  The exponentials $e^("i" k x)$ with $abs(k) <= n$ form a basis of a space of dimension $N$, and evaluation at the $N$ nodes is a square linear system in the coefficients.
  Its matrix has entries $e^("i" k x_j) = omega_N^(j k)$ with $omega_N = e^(2 pi "i" slash N)$, and the discrete orthogonality
  $
    sum_(j=0)^(N-1) omega_N^(j (k - l)) = cases(N & "if" k - l equiv 0 mod N, 0 & "otherwise")
  $
  says that the columns are orthogonal.
  Multiplying the interpolation equations by $e^(-"i" k x_j)$, summing over $j$, and using orthogonality gives @eq:trig-coefficients.
  The coefficients are therefore determined and the system has a unique solution.
]

#note(title: "The DFT viewpoint")[
  @eq:trig-coefficients is, up to the factor $1 slash N$, the discrete Fourier transform of the data, with the sign convention of *Analyse Harmonique*.
  The definition, the inversion formula and the radix-two recursion are recorded there and are used here without proof.
  In this chapter the transform is a tool for interpolation, not an object of study.
]

#proposition(name: "Aliasing")[
  Let $f(x) = sum_(m in bb(Z)) hat(f)(m) e^("i" m x)$ be absolutely convergent, and let $T$ be its trigonometric interpolant at $N = 2 n + 1$ equally spaced nodes, with coefficients $c_k$.
  Then
  #eq[$
    c_k = sum_(l in bb(Z)) hat(f)(k + l N), quad abs(k) <= n.
  $] <eq:aliasing>
] <prop:aliasing>

#proof[
  Substitute the Fourier series into @eq:trig-coefficients and exchange the order of summation, which is legitimate by absolute convergence:
  $
    c_k = sum_m hat(f)(m) dot 1/N sum_(j=0)^(N-1) e^("i"(m - k) x_j).
  $
  By the orthogonality relation of #link(<thm:trig-interpolation-uniqueness>)[the existence theorem], the inner sum equals one when $m - k$ is a multiple of $N$ and zero otherwise.
  Hence only the indices $m = k + l N$ contribute.
]

#example(name: "Aliasing of a cosine")[
  Take $N = 9$, so $n = 4$, and sample $f(x) = cos 5 x$ at $x_j = 2 pi j slash 9$.
  Since $5 equiv -4 (mod 9)$,
  $
    cos(5 x_j) = cos(10 pi j slash 9) = cos(2 pi j - 8 pi j slash 9) = cos(4 x_j),
  $
  so the data are also the samples of $cos 4 x$.
  The trigonometric interpolant is therefore $cos 4 x$, a frequency below the Nyquist frequency $n = 4$; the true frequency $5$ has been folded onto $4$ and cannot be recovered from the samples.
] <ex:aliasing-of-cosine>

#note(title: "Convergence and smoothness")[
  The interpolation error obeys the same principle as @eq:aliasing: it is the tail of the Fourier series that folds onto the resolved frequencies.
  If $f$ has $s$ continuous derivatives, the coefficients decay like $abs(k)^(-s)$ and the interpolation error is $O(N^(-s))$; if $f$ is analytic, the decay is exponential.
  These rates are consequences of the coefficient decay results of *Analyse Harmonique*; the Weierstrass second theorem guarantees only that the error tends to zero.
]

Computing the $N$ coefficients from @eq:trig-coefficients directly costs $N$ operations per coefficient, that is $O(N^2)$ in total.
The radix-two recursion of *Analyse Harmonique* reduces this to $O(N log_2 N)$, which for $N = 2^20$ is a factor of about $5 times 10^4$.
This is why trigonometric interpolation is the practical method for large periodic data sets, and why the fast Fourier transform is the standard tool of signal processing.

#figure(
  image("img/aliasing.svg", width: 78%),
  caption: [Aliasing with $N = 9$ samples. The samples of $cos 5x$ (grey) coincide with those of $cos 4x$ (dashed), so the trigonometric interpolant through the samples is $cos 4x$: the frequency $5$ is folded onto $4$ by the grid.],
) <fig:aliasing>

The chapter began with the choice of a norm and ends with a transform.
In each case the answer is a projection onto a finite-dimensional space, and the numerical work is the same: choose a basis in which the projection is cheap and stable.
Orthogonal polynomials do this for the square norm, orthogonal matrices do it for discrete least squares, and the exponential basis does it for periodic data.

= Numerical Integration and Differentiation // 数值积分与数值微分

#counter(math.equation).update(0)

The previous chapter interpolated a table of values by a polynomial.
This chapter applies the same construction to integration and differentiation: a quadrature rule integrates the interpolating polynomial, and a difference formula differentiates it.
The truncation error of either process is therefore read off from the interpolation remainder of #link(<thm:interpolation-error>)[*Interpolation Error*].

The chapter follows the textbook order:
- *quadrature rules* and their stability, degree of exactness and convergence;
- *interpolatory quadrature* and the Newton–Cotes formulas;
- *composite quadrature*, with error bounds and convergence order;
- *Richardson extrapolation* and Romberg integration;
- *Gaussian quadrature*, whose nodes are zeros of orthogonal polynomials;
- *numerical differentiation*, including the practical three-point and five-point formulas;
- *extensions*, namely tensor-product quadrature and adaptive quadrature.

== Introduction to Quadrature // 求积公式引论

The Newton–Leibniz formula computes $integral_a^b f(x) dif x$ from an antiderivative, but many integrands have no elementary antiderivative and data are often given only at isolated nodes.
The integral is still an average height: for $f in C[a, b]$ there is $xi in [a, b]$ with
$
  integral_a^b f(x) dif x = (b - a) f(xi).
$
A numerical rule therefore has to approximate the average height $f(xi)$ from values of $f$.
Replacing it by the left endpoint, the right endpoint, the midpoint or the average of the two endpoints gives the left and right rectangle rules, the midpoint rule and the trapezoidal rule.
More generally, one evaluates $f$ at finitely many nodes and combines the values linearly.

#definition(name: "Quadrature Rule")[
  A *quadrature rule* on $[a, b]$ with nodes $x_0, dots.c, x_n in [a, b]$ and weights $A_0, dots.c, A_n in bb(R)$ is
  #eq[$
    Q(f) = sum_(i=0)^n A_i f(x_i).
  $] <eq:quadrature-rule>
  The rule is *mechanical* when the nodes and weights are chosen independently of $f$.
] <def:quadrature-rule>

#definition(name: "Quadrature Error")[
  The *error* (or *remainder*) of @eq:quadrature-rule on $f$ is
  #eq[$
    E_n(f) = integral_a^b f(x) dif x - sum_(i=0)^n A_i f(x_i).
  $] <eq:quadrature-error>
] <def:quadrature-error>

#definition(name: "Degree of Exactness")[
  The *degree of exactness* (or *algebraic degree*) of a quadrature rule $Q$ is the largest integer $m$ such that
  $
    Q(p) = integral_a^b p(x) dif x quad "for every polynomial" p "of degree at most" m.
  $
] <def:algebraic-degree>

The degree of exactness is checked on the monomials: a rule has degree at least $m$ exactly when
$
  sum_(i=0)^n A_i x_i^k = (b^(k+1) - a^(k+1))/(k+1), quad k = 0, 1, dots.c, m.
$
These are $m + 1$ linear conditions on the nodes and weights.

#example(name: "Degree of exactness of the trapezoidal rule")[
  The trapezoidal rule on $[a, b]$ has $A_0 = A_1 = (b - a) slash 2$ at $x_0 = a$, $x_1 = b$.
  It integrates $1$ and $x$ exactly.
  For $f(x) = x^2$ the exact integral is $(b^3 - a^3) slash 3$, while the rule gives $(b - a)(a^2 + b^2) slash 2$, and the two differ unless $a = b$.
  Hence the degree of exactness is $1$.
] <ex:quadrature-degree>

#example(name: "Maximizing the degree of exactness")[
  Determine $a, b, c$ so that $integral_(-h)^h f(x) dif x approx a f(-h) + b f(0) + c f(h)$ has the highest possible degree of exactness.
  Symmetry forces $a = c$.
  Exactness for $f = 1$ and $f = x^2$ gives $2 a + b = 2 h$ and $2 a h^2 = 2 h^3 slash 3$, hence $a = c = h slash 3$ and $b = 4 h slash 3$.
  The resulting rule is exact for $x^3$ by symmetry and fails for $x^4$, so its degree of exactness is $3$; it is Simpson's rule on $[-h, h]$, derived again in the next section.
] <ex:quadrature-parameters>

#definition(name: "Stability of Quadrature Rules")[
  A quadrature rule @eq:quadrature-rule is *stable* if its weight sum satisfies
  #eq[$
    sum_(i=0)^n abs(A_i) <= M
  $] <eq:quadrature-stability>
  for some constant $M$ independent of the data.
  Equivalently, a perturbation $abs(f(x_i) - tilde(f)(x_i)) <= delta$ changes the computed value by at most $M delta$.
] <def:quadrature-stability>

#proposition(name: "Stability with Positive Weights")[
  If a quadrature rule has positive weights and integrates constants exactly, then
  $
    sum_i abs(A_i) = sum_i A_i = b - a,
  $
  so the rule is stable.
  Composite rules obtained by repeating a positive-weight panel rule are stable as well, since the panel estimates add to $b - a$.
] <prop:positive-weights-stability>

#proof[
  The first equality holds because $A_i > 0$, and the second because $Q(1) = integral_a^b 1 = b - a$.
  A composite rule is a sum of panel rules each of whose weights adds to the panel length.
]

#definition(name: "Convergence of Quadrature Rules")[
  A sequence of quadrature rules $Q_n$ on $[a, b]$ *converges* if $Q_n(f) -> integral_a^b f$ for every $f in C[a, b]$.
] <def:quadrature-convergence>

#theorem(name: "Convergence from Polynomial Exactness and Stability")[
  Let $Q_n$ be a sequence of quadrature rules on $[a, b]$.
  Suppose that $Q_n(p) -> integral_a^b p$ for every polynomial $p$ and that the rules are stable, with $sum_i abs(A_i^((n))) <= M$ for all $n$.
  Then $Q_n(f) -> integral_a^b f$ for every $f in C[a, b]$.
] <thm:quadrature-convergence>

#proof[
  Let $epsilon > 0$.
  By the Weierstrass approximation theorem quoted in *Best Uniform Approximation*, choose a polynomial $p$ with $||f - p||_oo < epsilon slash (3(M + b - a))$.
  Then for every $n$,
  $
    abs(Q_n(f) - integral_a^b f) <= abs(Q_n(f - p)) + abs(Q_n(p) - integral_a^b p) + abs(integral_a^b (p - f))
    <= M ||f - p||_oo + abs(Q_n(p) - integral_a^b p) + (b - a) ||p - f||_oo.
  $
  The first and third terms are at most $epsilon slash 3$ each, and the middle term is below $epsilon slash 3$ for all sufficiently large $n$.
  Hence $Q_n(f) -> integral_a^b f$.
]

For a perturbation $delta_i$ of $f(x_i)$ with $abs(delta_i) <= delta$, the change of the computed value is at most $delta sum_i abs(A_i)$.
Stability is therefore exactly the uniform boundedness of the absolute weight sum, also called the *Lebesgue constant of the rule*.

== Interpolatory Quadrature and Newton–Cotes // 插值型求积与 Newton–Cotes 公式

=== Interpolatory Quadrature // 插值型求积

Given nodes $a <= x_0 < dots.c < x_n <= b$, let $L_n$ be the interpolating polynomial of $f$ at these nodes:
$
  L_n(x) = sum_(i=0)^n f(x_i) ell_i(x),
$
where $ell_i$ is the Lagrange basis of #link(<def:lagrange-basis>)[*Lagrange Basis*].
Integrating $L_n$ turns the interpolation problem into a quadrature rule.

#definition(name: "Interpolatory Quadrature")[
  A quadrature rule is *interpolatory* if its weights are
  #eq[$
    A_i = integral_a^b ell_i(x) dif x,
  $] <eq:interpolatory-weights>
  where $ell_i$ is the Lagrange basis for its nodes.
] <def:interpolatory-quadrature>

#proposition(name: "Remainder of an Interpolatory Rule")[
  Let $f in C^(n+1)[a, b]$.
  The error of an interpolatory rule with nodes $x_0, dots.c, x_n$ is
  #eq[$
    R[f] = integral_a^b f(x) dif x - sum_(i=0)^n A_i f(x_i)
    = integral_a^b (f^((n+1))(xi_x))/((n+1)!) omega_(n+1)(x) dif x,
  $] <eq:interpolatory-remainder>
  where $omega_(n+1)(x) = product_(i=0)^n (x - x_i)$.
] <prop:interpolatory-quadrature-remainder>

#proof[
  Integrate the interpolation error formula of #link(<thm:interpolation-error>)[*Interpolation Error*] term by term; the degree-$n$ polynomial part integrates to the rule and the remainder integrates to the stated error.
]

#proposition(name: "Characterization of Interpolatory Rules")[
  A quadrature rule with $n + 1$ distinct nodes is interpolatory if and only if its degree of exactness is at least $n$.
] <prop:interpolatory-quadrature-characterization>

#proof[
  If the degree of exactness is at least $n$, apply the rule to the Lagrange basis $ell_k$:
  $
    A_k = sum_(i=0)^n A_i ell_k(x_i) = integral_a^b ell_k(x) dif x.
  $
  Thus the rule is interpolatory.
  Conversely, if the rule is interpolatory, integrating $ell_k$ expresses $A_k$, and integrating any polynomial of degree at most $n$ reproduces it exactly because it equals its interpolant.
]

=== Newton–Cotes Formulas // Newton–Cotes 公式

When the nodes are equally spaced, the interpolatory rule is a Newton–Cotes formula.

#definition(name: "Newton–Cotes Formula")[
  A *Newton–Cotes formula* is an interpolatory quadrature rule with equally spaced nodes
  $
    x_i = a + i h, quad h = (b - a)/(n), quad i = 0, dots.c, n.
  $
  Its weights are
  #eq[$
    A_i = (b - a) C_i^((n)), quad C_i^((n)) = (1)/(n) integral_0^n product_(j != i) (t - j)/(i - j) dif t.
  $] <eq:newton-cotes-weights>
  The formula is *closed* when the endpoints are nodes ($x_0 = a$, $x_n = b$) and *open* otherwise.
] <def:newton-cotes>

For $n = 1$ the coefficients are $C_0^((1)) = C_1^((1)) = 1 slash 2$, which gives the trapezoidal rule.
For $n = 2$ they are $1 slash 6, 4 slash 6, 1 slash 6$, which gives Simpson's rule.
For $n = 4$ they are $7 slash 90, 32 slash 90, 12 slash 90, 32 slash 90, 7 slash 90$, which gives the Cotes rule.

#tex-table(
  ("Rule", [$n$], [Weights (times $b - a$)], "Degree", "Error"),
  ("Trapezoidal", [$1$], [$1/2, 1/2$], [$1$], [$-(b - a)^3 f''(xi) slash 12$]),
  ("Simpson", [$2$], [$1/6, 4/6, 1/6$], [$3$], [$-(b - a)^5 f^((4))(xi) slash 2880$]),
  ("Simpson 3/8", [$3$], [$1/8, 3/8, 3/8, 1/8$], [$3$], [$-(b - a)^5 f^((4))(xi) slash 6480$]),
  ("Cotes", [$4$], [$7/90, 32/90, 12/90, 32/90, 7/90$], [$5$], [$-(b - a)^7 f^((6))(xi) slash 1935360$]),
)

#note(title: "High-order Newton–Cotes and Runge")[
  The degree of exactness grows with $n$, but the weights of high-order closed Newton–Cotes formulas grow and alternate in sign, and the rule converges only for functions analytic in a large region.
  For a general continuous function the high-order formulas inherit the Runge phenomenon of #link(<fig:runge-phenomenon>)[the interpolation figure]: the interpolant oscillates near the endpoints and so does its integral.
  The practical remedy is not to raise $n$ but to repeat a low-order rule on small subintervals, which is the subject of the next section.
]

=== Even-Order Exactness and Remainders // 偶阶精度与余项

#proposition(name: "Degree of Exactness of Newton–Cotes Formulas")[
  A Newton–Cotes formula with $n + 1$ nodes has degree of exactness at least $n$.
  If $n$ is even, its degree of exactness is at least $n + 1$.
] <prop:newton-cotes-degree>

#proof[
  Since the weights are integrals of the Lagrange basis, the rule integrates every polynomial of degree at most $n$ exactly, which gives the first claim.
  If $n$ is even, the nodes are symmetric about the midpoint $m = (a + b) slash 2$, and the weights satisfy $A_i = A_(n-i)$.
  A polynomial $p$ of degree at most $n + 1$ decomposes as $p = p_e + p_o$ about $m$, where $p_e$ has degree at most $n$ and $p_o$ is odd.
  The even part is integrated exactly by the first claim; the odd part integrates to zero over the symmetric interval, and $sum_i A_i p_o(x_i) = 0$ by the symmetry of the nodes and weights.
  Hence the rule is exact for $p$.
]

For the three lowest closed rules the remainders follow from the interpolation remainder and the mean value theorem for integrals.

#theorem(name: "Trapezoidal Rule and Its Error")[
  Let $f in C^2[a, b]$.
  The *trapezoidal rule* is
  #eq[$
    T(f) = (b - a)/(2) (f(a) + f(b)),
  $] <eq:trapezoidal-rule>
  and there exists $xi in (a, b)$ such that
  $
    integral_a^b f(x) dif x - T(f) = - ((b - a)^3)/(12) f''(xi).
  $
] <thm:trapezoidal-error>

#proof[
  Let $p_1$ be the linear interpolant of $f$ at $a$ and $b$; integrating its Lagrange basis gives $T(f) = integral_a^b p_1(x) dif x$.
  By #link(<thm:interpolation-error>)[*Interpolation Error*],
  $
    f(x) - p_1(x) = (f''(xi_x))/(2) (x - a)(x - b)
  $
  for some $xi_x$ between $a$ and $b$.
  The polynomial $(x - a)(x - b)$ is nonpositive on $[a, b]$, so the mean value theorem for integrals gives a single $xi in (a, b)$ with
  $
    integral_a^b (f - p_1) = (f''(xi))/(2) integral_a^b (x - a)(x - b) dif x = - ((b - a)^3)/(12) f''(xi).
  $
]

#theorem(name: "Simpson's Rule and Its Error")[
  Let $f in C^4[a, b]$ and $m = (a + b) slash 2$.
  *Simpson's rule* is
  #eq[$
    S(f) = (b - a)/(6) (f(a) + 4 f(m) + f(b)),
  $] <eq:simpson-rule>
  and there exists $xi in (a, b)$ such that
  $
    integral_a^b f(x) dif x - S(f) = - ((b - a)^5)/(2880) f^((4))(xi).
  $
] <thm:simpson-error>

#proof[
  Let $H$ be the Hermite interpolant of degree at most $3$ at the nodes $a, m, m, b$: it matches $f$ at $a$ and $b$ and matches $f$ and $f'$ at $m$.
  Integrating the Hermite basis of #link(<def:hermite-interpolation>)[*Hermite Interpolation*] gives $integral_a^b H = S(f)$: the basis function for $f'(m)$ is odd about $m$ and integrates to zero, and the remaining weights are $(b - a) slash 6$, $4(b - a) slash 6$ and $(b - a) slash 6$.
  By #link(<thm:hermite-error>)[*Hermite Interpolation Error*],
  $
    f(x) - H(x) = (f^((4))(xi_x))/(4!) (x - a)(x - m)^2 (x - b).
  $
  The product $(x - a)(x - m)^2 (x - b)$ is nonpositive on $[a, b]$, and
  $
    integral_a^b (x - a)(x - m)^2 (x - b) dif x = - (4)/(15) ((b - a)/(2))^5.
  $
  The mean value theorem for integrals therefore gives
  $
    integral_a^b (f - H) = (f^((4))(xi))/(24) dot (- (4)/(15)) ((b - a)/(2))^5 = - ((b - a)^5)/(2880) f^((4))(xi).
  $
]

The Cotes rule has degree of exactness $5$ and remainder
$
  integral_a^b f - C(f) = - ((b - a)^7)/(1935360) f^((6))(xi)
$
for some $xi in (a, b)$, obtained by the same interpolation argument.

#example(name: "Trapezoidal and Simpson rules on a cubic")[
  For $integral_0^1 x^3 dif x = 1 slash 4$:
  $
    T(x^3) = (1)/(2) (0 + 1) = (1)/(2), quad S(x^3) = (1)/(6) (0 + 4 dot (1)/(8) + 1) = (1)/(4).
  $
  The trapezoidal rule has error $1 slash 4$, while Simpson's rule is exact because $x^3$ has degree $3$, the degree of exactness of #link(<prop:newton-cotes-degree>)[*Degree of Exactness of Newton–Cotes Formulas*].
] <ex:newton-cotes-comparison>

== Composite Quadrature // 复化求积

=== Composite Trapezoid, Simpson and Cotes // 复化梯形、Simpson 与 Cotes

High-order Newton–Cotes formulas are unstable on general functions, but a low-order rule repeated on small subintervals is both stable and accurate.

#definition(name: "Composite Trapezoidal Rule")[
  Let $a = x_0 < x_1 < dots.c < x_n = b$ with $h = (b - a)/n$.
  The *composite trapezoidal rule* is
  #eq[$
    T_n(f) = h [1/2 f(x_0) + sum_(i=1)^(n-1) f(x_i) + 1/2 f(x_n)].
  $] <eq:composite-trapezoidal>
] <def:composite-trapezoidal>

#theorem(name: "Error of the Composite Trapezoidal Rule")[
  Let $f in C^2[a, b]$.
  Then there exists $xi in (a, b)$ such that
  $
    integral_a^b f(x) dif x - T_n(f) = - ((b - a))/(12) h^2 f''(xi).
  $
  In particular $T_n(f) -> integral_a^b f$ as $n -> oo$, with error $O(h^2)$.
] <thm:composite-trapezoidal-error>

#proof[
  Apply #link(<thm:trapezoidal-error>)[*Trapezoidal Rule and Its Error*] to each panel $[x_(i-1), x_i]$ of length $h$:
  $
    integral_(x_(i-1))^(x_i) f(x) dif x - (h)/(2)(f(x_(i-1)) + f(x_i)) = - (h^3)/(12) f''(xi_i)
  $
  for some $xi_i in (x_(i-1), x_i)$.
  Summing over the $n$ panels and using $n h = b - a$ gives
  $
    integral_a^b f - T_n(f) = - (h^3)/(12) sum_(i=1)^n f''(xi_i) = - ((b - a))/(12) h^2 (1)/(n) sum_(i=1)^n f''(xi_i).
  $
  Since $f''$ is continuous, the average of its values lies between its minimum and maximum on $[a, b]$, so it equals $f''(xi)$ for some $xi in (a, b)$.
]

#definition(name: "Composite Simpson Rule")[
  Let $n$ be even and $x_i = a + i h$ with $h = (b - a)/n$.
  The *composite Simpson rule* is
  #eq[$
    S_n(f) = (h)/(3) [f(x_0) + 4 sum_(i "odd") f(x_i) + 2 sum_(i "even") f(x_i) + f(x_n)],
  $] <eq:composite-simpson>
  where the odd sum runs over $i = 1, 3, dots.c, n - 1$ and the even sum over $i = 2, 4, dots.c, n - 2$.
] <def:composite-simpson>

#theorem(name: "Error of the Composite Simpson Rule")[
  Let $f in C^4[a, b]$ and $n$ even.
  Then there exists $xi in (a, b)$ such that
  $
    integral_a^b f(x) dif x - S_n(f) = - ((b - a))/(180) h^4 f^((4))(xi).
  $
  In particular the error is $O(h^4)$.
] <thm:composite-simpson-error>

#proof[
  Apply #link(<thm:simpson-error>)[*Simpson's Rule and Its Error*] to each of the $n slash 2$ panels of length $2 h$:
  $
    integral_(x_(2k))^(x_(2k+2)) f(x) dif x - (h)/(3)(f(x_(2k)) + 4 f(x_(2k+1)) + f(x_(2k+2))) = - (h^5)/(90) f^((4))(xi_k).
  $
  Summing over $k = 0, dots.c, n slash 2 - 1$ gives
  $
    integral_a^b f - S_n(f) = - (h^5)/(90) sum_(k=0)^(n slash 2 - 1) f^((4))(xi_k) = - ((b - a))/(180) h^4 (1)/(n slash 2) sum_(k) f^((4))(xi_k).
  $
  By continuity of $f^((4))$, the average equals $f^((4))(xi)$ for some $xi in (a, b)$.
]

#definition(name: "Composite Cotes Rule")[
  Let $n = 4 m$ and $x_i = a + i h$ with $h = (b - a)/n$.
  The *composite Cotes rule* applies the four-panel Cotes rule to each block of four subintervals:
  #eq[$
    C_n(f) = (h)/(90) sum_(k=0)^(m-1) [7 f(x_(4k)) + 32 f(x_(4k+1)) + 12 f(x_(4k+2)) + 32 f(x_(4k+3)) + 7 f(x_(4k+4))].
  $] <eq:composite-cotes>
] <def:composite-cotes>

#theorem(name: "Error of the Composite Cotes Rule")[
  Let $f in C^6[a, b]$ and $n = 4 m$.
  Then there exists $xi in (a, b)$ such that
  $
    integral_a^b f(x) dif x - C_n(f) = - (2 (b - a))/(945) h^6 f^((6))(xi).
  $
  In particular the error is $O(h^6)$.
] <thm:composite-cotes-error>

#proof[
  Apply the single-panel Cotes remainder to each block of length $4 h$ and sum the $m$ blocks; the leading constants add to $m dot 8 h^7 slash 945 = 2 (b - a) h^6 slash 945$, and the mean value theorem for integrals combines the intermediate points into one $xi$.
]

=== Convergence Order and Error Bounds // 收敛阶与误差估计

#definition(name: "Convergence Order of a Quadrature Rule")[
  A composite quadrature rule with step $h$ has *order* $p$ if
  #eq[$
    lim_(h -> 0) (integral_a^b f(x) dif x - Q_n(f))/(h^p) = C != 0.
  $] <eq:quadrature-order>
  This is the discretization meaning of order discussed in *Rates of Convergence*.
] <def:quadrature-order>

Halving $h$ reduces the composite trapezoidal error by a factor of about $4$, the composite Simpson error by a factor of about $16$, and the composite Cotes error by a factor of about $64$.

#example(name: "Composite rules for $integral_0^1 e^x dif x$")[
  The exact value is $e - 1 approx 1.718281828$.
  The errors of the composite rules are:
  #tex-table(
    ([$n$], [$T_n$ error], [$S_n$ error]),
    ([$2$], [$3.56 times 10^(-2)$], [$5.79 times 10^(-4)$]),
    ([$4$], [$8.94 times 10^(-3)$], [$3.70 times 10^(-5)$]),
    ([$8$], [$2.24 times 10^(-3)$], [$2.33 times 10^(-6)$]),
    ([$16$], [$5.59 times 10^(-4)$], [$1.46 times 10^(-7)$]),
  )
  Doubling $n$ divides the trapezoidal error by about $4$ and the Simpson error by about $16$, as predicted by #link(<thm:composite-trapezoidal-error>)[*Error of the Composite Trapezoidal Rule*] and #link(<thm:composite-simpson-error>)[*Error of the Composite Simpson Rule*].
] <ex:composite-quadrature>

#example(name: "Choosing $n$ from an error bound")[
  For $I = integral_0^1 e^(-x) dif x$, all derivatives of $e^(-x)$ have absolute value at most $1$ on $[0, 1]$.
  The error bound for the composite trapezoidal rule gives
  $
    abs(I - T_n) <= (h^2)/(12) = (1)/(12 n^2),
  $
  so an error at most $10^(-6)$ requires $n >= sqrt(1 slash (12 times 10^(-6))) approx 288.7$, that is $n >= 289$.
  For Simpson's rule the bound is $(1)/(180 n^4) <= 10^(-6)$, which is satisfied by the even value $n = 10$.
  Thus the higher-order rule reaches the same tolerance with far fewer nodes; this is the practical reason for comparing rules by their convergence order.
] <ex:composite-error-bound>

#figure(
  image("img/quadrature-convergence.svg", width: 78%),
  caption: [Absolute errors of the composite trapezoidal and composite Simpson rules for $integral_0^1 e^x dif x$ as functions of the number of subintervals $n$ on a log-log scale. The slopes are $-2$ and $-4$, confirming the orders $O(h^2)$ and $O(h^4)$.],
) <fig:quadrature-convergence>

== Richardson Extrapolation and Romberg Integration // 外推与 Romberg 积分

=== Trapezoidal Recursion // 梯形递推

If the intervals are bisected, the new trapezoidal approximation reuses all old function values and only adds the midpoint values.

#proposition(name: "Recursion of the Composite Trapezoidal Rule")[
  Let $T_n$ be the composite trapezoidal rule @eq:composite-trapezoidal with step $h = (b - a)/n$, and let $T_(2n)$ use step $h/2$.
  Then
  #eq[$
    T_(2n) = 1/2 T_n + h/2 sum_(k=0)^(n-1) f(a + (k + 1/2) h).
  $] <eq:trapezoidal-recursion>
] <prop:trapezoidal-recursion>

#proof[
  In $T_(2n)$ the old nodes $x_i = a + i h$ contribute $(h/2)[1/2 f(x_0) + sum_(i=1)^(n-1) f(x_i) + 1/2 f(x_n)] = 1/2 T_n$.
  The new nodes are the midpoints $a + (k + 1/2)h$, each with weight $h/2$, which gives the sum.
]

The recursion computes each refinement from the previous value and the new midpoint values only, so a Romberg table costs one new set of evaluations per row rather than a full recomputation.

=== Romberg Formulas // Romberg 公式

The trapezoidal error is proportional to $h^2$, so bisecting the step reduces it by about $1 slash 4$: $I - T_(2n) approx 1/4 (I - T_n)$.
Solving for $I$ cancels the leading term and produces Simpson's rule.

#eq[$
  S_n = (4)/(3) T_(2n) - (1)/(3) T_n.
$] <eq:romberg-simpsons>

Repeating the elimination with the factor $1 slash 16$ of Simpson's error gives the Cotes value, and one more step with $1 slash 64$ gives the Romberg value:
#eq[$
  C_n = (16)/(15) S_(2n) - (1)/(15) S_n, quad
  R_n = (64)/(63) C_(2n) - (1)/(63) C_n.
$] <eq:romberg-cotes-romberg>

#definition(name: "Romberg Integration")[
  Let $h_k = (b - a)/2^k$ and $R_(k,0) = T_(2^k)(f)$ be the composite trapezoidal approximations.
  *Romberg integration* defines, for $k >= 1$ and $1 <= j <= k$,
  #eq[$
    R_(k,j) = (4^j R_(k,j-1) - R_(k-1,j-1))/(4^j - 1) = R_(k,j-1) + (R_(k,j-1) - R_(k-1,j-1))/(4^j - 1).
  $] <eq:romberg-recursion>
  The values form a lower triangular table, and $R_(k,k)$ is the diagonal entry used as the final approximation.
] <def:romberg-integration>

#example(name: "Romberg table for $integral_0^1 sin x slash x dif x$")[
  For $x = 0$ take $sin x slash x = 1$.
  Starting from $T_1 = (f(0) + f(1)) slash 2 = 0.9207355$, the trapezoidal recursion and the Romberg formulas give:
  #tex-table(
    ([$k$], [$T_(2^k)$], [$S_(2^k)$], [$C_(2^k)$], [$R_(2^k)$]),
    ([$0$], [$0.9207355$], [], [], []),
    ([$1$], [$0.9397933$], [$0.9461459$], [], []),
    ([$2$], [$0.9445135$], [$0.9460869$], [$0.9460830$], []),
    ([$3$], [$0.9456909$], [$0.9460833$], [$0.9460831$], [$0.9460831$]),
  )
  The exact value is $0.9460831$ to seven decimals; the diagonal converges much faster than the trapezoidal column.
] <ex:romberg-table>

=== General Richardson Extrapolation // Richardson 外推

The same elimination applies to any approximation with an asymptotic expansion in powers of $h$.

#definition(name: "Richardson Extrapolation")[
  Let $A(h)$ approximate $A$ with an asymptotic expansion
  $
    A(h) = A + c_1 h^(p_1) + c_2 h^(p_2) + dots.c, quad 0 < p_1 < p_2 < dots.c,
  $
  where the coefficients $c_j$ do not depend on $h$.
  The *Richardson extrapolation* of $A(h)$ and $A(h slash 2)$ is
  #eq[$
    R(h) = (2^(p_1) A(h slash 2) - A(h))/(2^(p_1) - 1).
  $] <eq:richardson>
] <def:richardson-extrapolation>

#proposition(name: "Order Improvement by Richardson Extrapolation")[
  Under the expansion above,
  $
    R(h) = A + d_2 h^(p_2) + d_3 h^(p_3) + dots.c,
  $
  so the leading error term $h^(p_1)$ is cancelled and the order improves from $p_1$ to at least $p_2$.
] <prop:richardson-elimination>

#proof[
  Substituting the expansion of $A(h slash 2)$ into @eq:richardson gives
  $
    2^(p_1) A(h slash 2) - A(h) = (2^(p_1) - 1) A + c_2 (2^(p_1 - p_2) - 1) h^(p_2) + dots.c,
  $
  because the $h^(p_1)$ terms cancel.
  Dividing by $2^(p_1) - 1$ gives the stated expansion.
]

For the trapezoidal rule the expansion contains only even powers of $h$.

#theorem(name: "Asymptotic Expansion of the Composite Trapezoidal Rule")[
  Let $f in C^(2m+2)[a, b]$ and $h = (b - a)/n$.
  Then there exist constants $a_2, a_4, dots.c, a_(2m)$ depending on $f$ and $[a, b]$, but not on $h$, such that
  $
    T_n(f) = integral_a^b f(x) dif x + a_2 h^2 + a_4 h^4 + dots.c + a_(2m) h^(2m) + O(h^(2m+2)).
  $
] <thm:trapezoidal-expansion>

#proof[
  The Euler–Maclaurin summation formula applied to the uniform grid gives
  $
    T_n(f) = integral_a^b f(x) dif x + sum_(r=1)^m (B_(2r))/((2r)!) [f^((2r-1))(b) - f^((2r-1))(a)] h^(2r) + O(h^(2m+2)),
  $
  where $B_(2r)$ are the Bernoulli numbers.
  The odd powers of $h$ cancel between the two endpoints, so only even powers appear; the constants $a_(2r)$ are the bracketed endpoint differences.
]

#theorem(name: "Convergence of Romberg Integration")[
  Let $f in C^(2m+2)[a, b]$ and fix $j >= 0$.
  Then for $k >= j$,
  $
    integral_a^b f - R_(k,j) = O(h_k^(2j+2)),
  $
  where $h_k = (b - a)/2^k$.
] <thm:romberg-convergence>

#proof[
  Proceed by induction on $j$.
  For $j = 0$, $R_(k,0) = T_(2^k)$ has error $O(h_k^2)$ by #link(<thm:composite-trapezoidal-error>)[*Error of the Composite Trapezoidal Rule*].
  Suppose $R_(k,j-1) = I + a_(2j) h_k^(2j) + O(h_k^(2j+2))$ for some constant $a_(2j)$, where $I$ is the exact integral.
  Since $h_(k-1) = 2 h_k$,
  $
    R_(k-1,j-1) = I + a_(2j) (2 h_k)^(2j) + O(h_k^(2j+2)) = I + 4^j a_(2j) h_k^(2j) + O(h_k^(2j+2)).
  $
  Substituting into @eq:romberg-recursion cancels the $h_k^(2j)$ term, leaving $R_(k,j) = I + O(h_k^(2j+2))$.
]

In practice one stops when $abs(R_(k,k) - R_(k-1,k-1))$ falls below the required tolerance; because the diagonal order increases with $k$, this difference is a reliable asymptotic error estimate for smooth integrands.

#note(title: "Romberg versus adaptive methods")[
  Romberg integration is a non-adaptive acceleration of the trapezoidal rule: it uses the same uniform mesh and improves the order by extrapolation.
  It is very effective for smooth integrands, but the high-order columns amplify the effect of non-smoothness, singularities or noisy data.
  The adaptive strategy of the final section instead spends its evaluations where the integrand is difficult.
]

== Gaussian Quadrature // Gauss 求积公式

=== Gauss Points and Orthogonal Polynomials // Gauss 点与正交多项式

A Newton–Cotes rule fixes the nodes and uses the weights only to integrate the interpolant, which gives degree $n$ or $n + 1$ with $n + 1$ nodes.
If the nodes are also free, there are twice as many parameters as conditions for degree $n$, and the degree of exactness can be doubled; the optimal nodes turn out to be the zeros of orthogonal polynomials.

#definition(name: "Gaussian Quadrature")[
  Let $omega$ be a positive weight on $(a, b)$ and let $n >= 1$.
  A quadrature rule
  #eq[$
    Q_n(f) = sum_(i=1)^n A_i f(x_i)
  $] <eq:gaussian-quadrature>
  is *Gaussian* if its degree of exactness with respect to $omega(x) dif x$ is at least $2 n - 1$.
] <def:gaussian-quadrature>

#theorem(name: "Existence and Uniqueness of Gaussian Quadrature")[
  Let $omega$ be a positive weight on $(a, b)$ and let $p_n$ be the degree-$n$ orthogonal polynomial for $omega$ of #link(<def:orthogonal-polynomials>)[*Orthogonal Polynomials*].
  Let $x_1, dots.c, x_n$ be the zeros of $p_n$ and let
  $
    A_i = integral_a^b omega(x) ell_i(x) dif x, quad i = 1, dots.c, n,
  $
  where $ell_i$ are the Lagrange basis polynomials for these nodes.
  Then $Q_n$ is exact for every polynomial of degree at most $2 n - 1$, and it is the unique Gaussian rule with $n$ nodes.
] <thm:gauss-quadrature-existence>

#proof[
  By #link(<thm:orthogonal-polynomial-zeros>)[*Zeros of Orthogonal Polynomials*], the zeros $x_i$ are real, simple and lie in $(a, b)$.
  The rule is interpolatory, so it is exact for every polynomial of degree at most $n - 1$.
  Let $q$ be a polynomial of degree at most $2 n - 1$ and divide it by $p_n$:
  $
    q = p_n s + r, quad deg s <= n - 1, quad deg r <= n - 1.
  $
  Since $p_n(x_i) = 0$, $Q_n(q) = Q_n(r)$; since $r$ has degree at most $n - 1$, $Q_n(r) = integral_a^b omega r$; and since $p_n$ is orthogonal to every polynomial of degree at most $n - 1$, $integral_a^b omega p_n s = 0$.
  Hence $Q_n(q) = integral_a^b omega q$, which is the stated exactness.

  For uniqueness, let $(x_i, A_i)$ be a Gaussian rule with $n$ nodes and let $pi(x) = product_(i=1)^n (x - x_i)$.
  For every polynomial $s$ of degree at most $n - 1$, the product $pi s$ has degree at most $2 n - 1$, so
  $
    integral_a^b omega pi s = Q_n(pi s) = sum_(i=1)^n A_i pi(x_i) s(x_i) = 0.
  $
  Thus $pi$ is orthogonal to all polynomials of degree at most $n - 1$, so $pi$ is a nonzero multiple of $p_n$; the nodes are the zeros of $p_n$.
  The weights are then determined by the interpolatory condition because the rule is exact for degree at most $n - 1$.
]

#theorem(name: "Remainder of Gaussian Quadrature")[
  Let $f in C^(2 n)[a, b]$ and let $Q_n$ be the Gaussian rule for the weight $omega$ with nodes $x_1, dots.c, x_n$.
  Then there exists $xi in (a, b)$ such that
  #eq[$
    integral_a^b omega(x) f(x) dif x - Q_n(f)
    = (f^((2 n))(xi))/((2 n)!) integral_a^b omega(x) product_(i=1)^n (x - x_i)^2 dif x.
  $] <eq:gauss-remainder>
] <thm:gauss-remainder>

#proof[
  Let $H$ be the Hermite interpolant of degree at most $2 n - 1$ at the $n$ nodes $x_i$, each taken as a double node: $H(x_i) = f(x_i)$ and $H'(x_i) = f'(x_i)$.
  Since $H$ has degree at most $2 n - 1$, Gaussian exactness of the rule for polynomials gives
  $
    integral_a^b omega(x) H(x) dif x = Q_n(H) = sum_(i=1)^n A_i H(x_i) = sum_(i=1)^n A_i f(x_i) = Q_n(f).
  $
  By #link(<thm:hermite-error>)[*Hermite Interpolation Error*],
  $
    f(x) - H(x) = (f^((2 n))(xi_x))/((2 n)!) product_(i=1)^n (x - x_i)^2.
  $
  The factor $omega(x) product_i (x - x_i)^2$ is nonnegative, so the mean value theorem for integrals gives the stated formula with a single $xi in (a, b)$.
]

#proposition(name: "Positivity of Gaussian Weights")[
  The weights of a Gaussian quadrature rule are positive.
] <prop:gauss-weight-positivity>

#proof[
  The polynomial $ell_i^2$ has degree $2 n - 2 <= 2 n - 1$, so it is integrated exactly:
  $
    A_i = sum_(j=1)^n A_j ell_i(x_j)^2 = integral_a^b omega(x) ell_i(x)^2 dif x > 0,
  $
  because $ell_i(x_i) = 1$ and $ell_i(x_j) = 0$ for $j != i$, and the weight $omega$ is positive.
]

#corollary(name: "Stability of Gaussian Quadrature")[
  A Gaussian quadrature rule is stable.
] <cor:gauss-stability>

#proof[
  The weights are positive by #link(<prop:gauss-weight-positivity>)[*Positivity of Gaussian Weights*], and the rule integrates constants exactly, so its absolute weight sum equals $integral_a^b omega(x) dif x$ and is independent of the data; #link(<prop:positive-weights-stability>)[*Stability with Positive Weights*] applies.
]

=== Gauss–Legendre Formulas // Gauss–Legendre 公式

For a general interval $[a, b]$ the affine change of variable $x = (b - a) t slash 2 + (a + b) slash 2$ reduces the integral to $[-1, 1]$:
#eq[$
  integral_a^b f(x) dif x = (b - a)/(2) integral_(-1)^1 f((b - a)/(2) t + (a + b)/(2)) dif t.
$] <eq:interval-transform>
Thus it suffices to tabulate the rules on $[-1, 1]$.

The most important case is the unit weight $omega = 1$ on $[-1, 1]$, where the orthogonal polynomials are the Legendre polynomials $P_n$ of #link(<prop:classical-orthogonal-polynomials>)[*Classical Orthogonal Polynomials*].
For $n = 1$ the only zero is $0$, and the rule is $2 f(0)$, the midpoint rule on $[-1, 1]$.
For $n = 2$ symmetry gives nodes $plus.minus x_0$ and equal weights $A_0 = A_1 = A$; exactness for $1$ and $x^2$ gives $2 A = 2$ and $2 A x_0^2 = 2 slash 3$, hence $A = 1$ and $x_0 = 1 slash sqrt(3)$.

#theorem(name: "Gauss–Legendre Quadrature and Its Error")[
  For the weight $omega = 1$ on $[-1, 1]$, the Gaussian nodes are the zeros of the Legendre polynomial $P_n$.
  If $f in C^(2n)[-1, 1]$, then
  #eq[$
    integral_(-1)^1 f(x) dif x - Q_n(f) = ((2^(2n+1) (n!)^4))/((2n+1) [(2n)!]^3) f^((2n))(xi)
  $] <eq:gauss-legendre-error>
  for some $xi in (-1, 1)$.
] <thm:gauss-legendre-error>

#proof[
  By @eq:gauss-remainder with $omega = 1$,
  $
    integral_(-1)^1 f - Q_n(f) = (f^((2n))(xi))/((2n)!) integral_(-1)^1 product_(i=1)^n (x - x_i)^2 dif x.
  $
  Since $product_i (x - x_i)$ is a constant multiple of $P_n$, namely $c P_n$ with $c = 2^n (n!)^2 slash (2n)!$, and $integral_(-1)^1 P_n(x)^2 dif x = 2 slash (2n + 1)$, the integral equals $c^2 dot 2 slash (2n + 1)$, which gives the displayed constant.
]

#tex-table(
  ([$n$], [Nodes $x_i$], [Weights $A_i$]),
  ([$1$], [$0$], [$2$]),
  ([$2$], [$plus.minus 1 slash sqrt(3)$], [$1, 1$]),
  ([$3$], [$0$, $plus.minus sqrt(3 slash 5)$], [$8 slash 9$, $5 slash 9, 5 slash 9$]),
)

#example(name: "Gauss–Legendre quadrature of $e^x$")[
  For $integral_(-1)^1 e^x dif x = e - e^(-1) approx 2.350402387$:
  with $n = 2$, the nodes are $plus.minus 1 slash sqrt(3)$ and the weights are $1$, so
  $
    Q_2 = e^(1 slash sqrt(3)) + e^(-1 slash sqrt(3)) approx 2.342696088,
  $
  with error $-7.71 times 10^(-3)$.
  With $n = 3$,
  $
    Q_3 = (8)/(9) + (5)/(9) (e^(sqrt(3 slash 5)) + e^(-sqrt(3 slash 5))) approx 2.350336929,
  $
  with error $-6.55 times 10^(-5)$.
  The rule with $n$ nodes is exact for polynomials of degree $2n - 1$ and its error is governed by the $2n$-th derivative, as #link(<thm:gauss-legendre-error>)[*Gauss–Legendre Quadrature and Its Error*] states.
] <ex:gauss-legendre>

#note(title: "Stability of Newton–Cotes and Gauss rules")[
  The weights of high-order closed Newton–Cotes rules alternate in sign and their absolute sum grows without bound, so these rules are unstable and, by #link(<thm:quadrature-convergence>)[*Convergence from Polynomial Exactness and Stability*], cannot converge for all continuous functions.
  Composite low-order rules repeat positive-weight panel rules and are therefore stable; Gaussian rules are stable as well by #link(<cor:gauss-stability>)[*Stability of Gaussian Quadrature*].
]

#note(title: "Composite Gauss and Gauss–Kronrod")[
  On a large interval or for a non-smooth integrand one divides $[a, b]$ into panels and applies a low-order Gauss rule on each panel.
  Gaussian nodes for different $n$ are not nested, so an adaptive Gauss method cannot reuse evaluations when it changes the order; the standard remedy is the Gauss–Kronrod pair, in which a $(2n + 1)$-point Kronrod rule extends an $n$-point Gauss rule and provides an embedded error estimate.
  The Clenshaw–Curtis rule based on the Chebyshev points of #link(<def:chebyshev-polynomial>)[*Chebyshev Polynomial*] has nested nodes and is a common alternative for high-order adaptive quadrature.
]

== Numerical Differentiation // 数值微分

=== Difference Quotients and Optimal Step // 差商与最优步长

In differential calculus $f'(x)$ is the limit of the difference quotient as $h -> 0$.
A numerical method replaces the limit by a finite step; the choice of stencil determines the truncation error, and the size of $h$ balances truncation against roundoff.

#definition(name: "Difference Quotients")[
  For $h != 0$, the *forward*, *backward* and *central* difference quotients of $f$ at $x$ are
  #eq[$
    D_+ f(x; h) = (f(x + h) - f(x))/(h), quad
    D_- f(x; h) = (f(x) - f(x - h))/(h), quad
    D_0 f(x; h) = (f(x + h) - f(x - h))/(2 h).
  $] <eq:difference-quotients>
] <def:difference-quotients>

The three quotients are the slopes of the secants through the points at $x - h$, $x$ and $x + h$; the central quotient uses the symmetric secant, which is closer to the tangent than either one-sided secant.

#figure(
  image("img/three-difference-quotients.svg", width: 70%),
  caption: [The forward, backward and central difference quotients as slopes of the secants through $x - h$, $x$ and $x + h$. The symmetric secant used by $D_0$ is closer to the tangent at $(x, f(x))$ than the one-sided secants.],
) <fig:three-difference-quotients>

#proposition(name: "Truncation Errors of the Difference Quotients")[
  Let $f in C^4$ near $x$.
  Then
  #eq[$
    D_+ f(x; h) = f'(x) + (h)/(2) f''(x) + (h^2)/(6) f'''(x) + O(h^3),
    \
    D_- f(x; h) = f'(x) - (h)/(2) f''(x) + (h^2)/(6) f'''(x) + O(h^3),
    \
    D_0 f(x; h) = f'(x) + (h^2)/(6) f'''(x) + O(h^4).
  $] <eq:difference-expansions>
  Thus the forward and backward quotients are first-order accurate, while the central quotient is second-order accurate.
] <prop:difference-quotient-errors>

#proof[
  Taylor's formula at $x$ gives
  $
    f(x + h) = f(x) + h f'(x) + (h^2)/(2) f''(x) + (h^3)/(6) f'''(x) + O(h^4),
  $
  and the expansion with $-h$ is obtained by replacing $h$ by $-h$.
  Subtracting $f(x)$ and dividing by $h$ gives the forward expansion; replacing $h$ by $-h$ gives the backward expansion; subtracting the two expansions and dividing by $2 h$ cancels the $h$ term and gives the central expansion.
]

#note(title: "Differentiating an interpolant")[
  Differentiating the interpolation error @eq:interpolation-error does not simply differentiate the remainder term, because the intermediate point $xi$ depends on $x$.
  The safe statement is that the error of a difference formula is controlled by the derivatives of $f$ of order one higher than the degree of the interpolant, and by the Lebesgue constant of the stencil.
  A derivative computed from noisy values inherits the noise divided by $h$, which is why the step size cannot be taken arbitrarily small.
]

#note(title: "Optimal step for the central difference")[
  The forward quotient was analysed in *Algorithm Design Techniques*: truncation $O(h)$ and roundoff $O(epsilon slash h)$ balance at $h^* = 2 sqrt(epsilon slash M)$, as shown in #link(<prop:optimal-step-size>)[*Optimal Step Size for a Difference Quotient*] and #link(<fig:optimal-step-size>)[the figure there].
  For the central quotient the truncation error is $(M h^2) slash 6$ and the roundoff error is $epsilon slash h$, since the two function values carry absolute error at most $epsilon$ and the difference is divided by $2 h$.
  Balancing
  $
    E(h) = (M h^2)/(6) + (epsilon)/(h)
  $
  gives
  #eq[$
    h^* = (3 epsilon slash M)^(1 slash 3), quad E(h^*) = O(epsilon^(2 slash 3)).
  $] <eq:central-optimal-step>
  In double precision with $M$ of order one this is $h^* approx 7 times 10^(-6)$ and a best error of order $10^(-11)$, three orders of magnitude better than the forward quotient.
]

#example(name: "Three difference quotients for $x^3$")[
  Let $f(x) = x^3$ at $x = 1$, so $f'(1) = 3$.
  For $h = 0.1$,
  $
    D_+ = (1.1^3 - 1)/(0.1) = 3.31, quad D_- = (1 - 0.9^3)/(0.1) = 2.71, quad D_0 = (1.1^3 - 0.9^3)/(0.2) = 3.01,
  $
  with errors $0.31$, $-0.29$ and $0.01$.
  For $h = 0.01$ the errors are $0.0301$, $-0.0299$ and $0.0001$.
  Halving $h$ divides the forward and backward errors by about $10$ and the central error by about $100$, confirming the orders $1$ and $2$ of #link(<prop:difference-quotient-errors>)[*Truncation Errors of the Difference Quotients*].
] <ex:difference-quotients>

The forward difference quotient also shows how Richardson extrapolation works here:
$
  2 D_+(h slash 2) - D_+(h) = f'(x) + O(h^2),
$
which cancels the $h$ term exactly as in #link(<def:richardson-extrapolation>)[*Richardson Extrapolation*].

=== Interpolatory Differentiation and Three-Point Formulas // 插值求导与三点公式

When $f$ is given on a grid, differentiating its interpolant gives a differentiation formula for every node.

#proposition(name: "Interpolatory Differentiation Error at Nodes")[
  Let $f in C^(n+1)[a, b]$ and let $P_n$ interpolate $f$ at $x_0, dots.c, x_n$.
  Then for each node $x_k$,
  #eq[$
    f'(x_k) - P_n'(x_k) = (f^((n+1))(xi_k))/((n+1)!) omega'_(n+1)(x_k),
  $] <eq:node-differentiation-error>
  where $omega_(n+1)(x) = product_(i=0)^n (x - x_i)$ and $xi_k$ lies between the smallest and largest node.
] <prop:interpolatory-differentiation-error>

#proof[
  Differentiate the interpolation error $f(x) - P_n(x) = f^((n+1))(xi_x) omega_(n+1)(x) slash (n+1)!$ at $x = x_k$.
  Since $omega_(n+1)(x_k) = 0$, the term involving the derivative of $xi_x$ vanishes and only $omega'_(n+1)(x_k)$ remains.
]

For $n = 1$ with $x_0 = x$, $x_1 = x + h$, the linear interpolant has $P_1'(x) = [f(x + h) - f(x)] slash h$.
The error formula @eq:node-differentiation-error gives the two-point formulas
#eq[$
  f'(x_0) = (1)/(h)[f(x_1) - f(x_0)] - (h)/(2) f''(xi_0), quad
  f'(x_1) = (1)/(h)[f(x_1) - f(x_0)] + (h)/(2) f''(xi_1).
$] <eq:two-point-derivative>

For $n = 2$ at $x_0, x_1 = x_0 + h, x_2 = x_0 + 2 h$, differentiating the quadratic interpolant and evaluating at the three nodes gives

#proposition(name: "Three-Point Differentiation Formulas")[
  Let $x_0, x_1 = x_0 + h, x_2 = x_0 + 2 h$ and $f in C^3$ near these nodes.
  Then
  #eq[$
    f'(x_0) = (1)/(2 h)[-3 f(x_0) + 4 f(x_1) - f(x_2)] + (h^2)/(3) f'''(xi_0),
    \
    f'(x_1) = (1)/(2 h)[-f(x_0) + f(x_2)] - (h^2)/(6) f'''(xi_1),
    \
    f'(x_2) = (1)/(2 h)[f(x_0) - 4 f(x_1) + 3 f(x_2)] + (h^2)/(3) f'''(xi_2).
  $] <eq:three-point-derivative>
] <prop:three-point-derivative-formulas>

#proof[
  Write $P_2(x_0 + t h) = (t - 1)(t - 2)/2 f_0 - t(t - 2) f_1 + t(t - 1)/2 f_2$ and differentiate with respect to $x$, that is divide by $h$ the derivative with respect to $t$.
  Substituting $t = 0, 1, 2$ gives the three formulas, and @eq:node-differentiation-error with $n = 2$ gives their error terms.
]

Differentiating twice gives the three-point second derivative at the central node:
#eq[$
  f''(x_1) = (1)/(h^2)[f(x_0) - 2 f(x_1) + f(x_2)] - (h^2)/(12) f^((4))(xi).
$] <eq:second-derivative>

=== Five-Point Formulas and Worked Example // 五点公式与算例

On five equally spaced nodes $x_0, dots.c, x_4$ with step $h$, differentiating the quartic interpolant gives the practical five-point formulas used for tabulated data.

The first derivatives at the five nodes are:
#tex-table(
  ([Node], [Approximation to $f'(x_k)$]),
  ([$x_0$], [$(1)/(12 h)[-25 f_0 + 48 f_1 - 36 f_2 + 16 f_3 - 3 f_4]$]),
  ([$x_1$], [$(1)/(12 h)[-3 f_0 - 10 f_1 + 18 f_2 - 6 f_3 + f_4]$]),
  ([$x_2$], [$(1)/(12 h)[f_0 - 8 f_1 + 8 f_3 - f_4]$]),
  ([$x_3$], [$(1)/(12 h)[-f_0 + 6 f_1 - 18 f_2 + 10 f_3 + 3 f_4]$]),
  ([$x_4$], [$(1)/(12 h)[3 f_0 - 16 f_1 + 36 f_2 - 48 f_3 + 25 f_4]$]),
)
where $f_k = f(x_k)$.
The corresponding errors are $O(h^4)$; for the central formula the leading term is $h^4 f^((5))(xi) slash 30$, and the boundary formulas have the larger constants $h^4 slash 5$ at the endpoints and $h^4 slash 20$ next to them.

Differentiating the quartic interpolant twice gives the five-point second derivatives:
#tex-table(
  ([Node], [Approximation to $f''(x_k)$]),
  ([$x_0$], [$(1)/(12 h^2)[35 f_0 - 104 f_1 + 114 f_2 - 56 f_3 + 11 f_4]$]),
  ([$x_1$], [$(1)/(12 h^2)[11 f_0 - 20 f_1 + 6 f_2 + 4 f_3 - f_4]$]),
  ([$x_2$], [$(1)/(12 h^2)[-f_0 + 16 f_1 - 30 f_2 + 16 f_3 - f_4]$]),
  ([$x_3$], [$(1)/(12 h^2)[-f_0 + 4 f_1 + 6 f_2 - 20 f_3 + 11 f_4]$]),
  ([$x_4$], [$(1)/(12 h^2)[11 f_0 - 56 f_1 + 114 f_2 - 104 f_3 + 35 f_4]$]),
)

For a given table, the central formula is preferred when two nodes are available on each side of the target; near an endpoint one uses the nearest five consecutive nodes and the appropriate shifted formula.
The price of higher order is a wider stencil and sensitivity to noisy data, as in the caution of *Interpolation Error and Runge Phenomenon*.

#example(name: "Three-point and five-point derivatives from a table")[
  Let $f(x) = 1/(1 + x)^2$ at $x = 1.0, 1.1, 1.2, 1.3, 1.4$, with values $0.2500, 0.2268, 0.2066, 0.1890, 0.1736$.
  With $h = 0.1$, the three-point formulas give
  $
    f'(1.0) approx -0.247, quad f'(1.1) approx -0.217, quad f'(1.2) approx -0.189,
  $
  while the five-point formulas give
  $
    f'(1.0) approx -0.2483, quad f'(1.1) approx -0.2163, quad f'(1.2) approx -0.1883.
  $
  The exact derivative is $-2/(1 + x)^3$; the five-point values are closer, and the error estimate from the leading term is smallest for the central node and largest near the boundary.
] <ex:five-point-derivative>

== Extensions: Multiple Integrals and Adaptive Quadrature // 扩展：多重积分与自适应求积

=== Tensor-Product Quadrature // 张量积求积

For functions of two variables the one-dimensional rule applies one dimension at a time.

#definition(name: "Tensor-Product Quadrature")[
  Let $Q_x$ and $Q_y$ be quadrature rules on $[a, b]$ and $[c, d]$ with nodes $x_i$, weights $A_i$ and nodes $y_j$, weights $B_j$.
  The *tensor-product rule* on the rectangle $R = [a, b] times [c, d]$ is
  #eq[$
    Q(f) = sum_i sum_j A_i B_j f(x_i, y_j).
  $] <eq:tensor-product>
] <def:tensor-product-quadrature>

#theorem(name: "Error of a Tensor-Product Rule")[
  Let $Q_x$ have degree of exactness at least $m$ and error $O(h_x^(m+1))$ on smooth functions, and let $Q_y$ have degree of exactness at least $m$ and error $O(h_y^(m+1))$.
  Then the tensor-product rule has degree of exactness at least $m$ in each variable and, for $f in C^(m+1)(R)$,
  $
    integral_R f - Q(f) = O(h_x^(m+1) + h_y^(m+1)).
  $
] <thm:tensor-product-error>

#proof[
  Let $I_x$ and $I_y$ denote the exact integrals.
  By Fubini's theorem, $integral_R f = I_x I_y f$, and
  $
    I_x I_y f - Q_x Q_y f = (I_x - Q_x) I_y f + Q_x (I_y - Q_y) f.
  $
  The first term is the error of $Q_x$ applied to the smooth function $g(x) = I_y f(x, dot.c)$, which is $O(h_x^(m+1))$.
  For the second term, $Q_x$ is exact on constants, so its weights sum to $b - a$, and the error $I_y f(x, dot.c) - Q_y f(x, dot.c)$ is $O(h_y^(m+1))$ uniformly in $x$; applying $Q_x$ keeps that order.
  Exactness on polynomials of degree at most $m$ in each variable follows by applying the one-dimensional exactness in $x$ and in $y$ successively.
]

For example, on the unit square the tensor-product composite trapezoidal rule with $n = 2$ and $n = 4$ in each direction gives errors $1.24 times 10^(-1)$ and $3.08 times 10^(-2)$ for $integral_0^1 integral_0^1 e^(x + y) dif x dif y = (e - 1)^2$.
On a non-rectangular domain one either maps the domain to a rectangle or integrates the indicator of the domain; in the latter case the integrand is discontinuous and the high-order convergence is lost, which motivates adaptive rules.

=== Adaptive Quadrature // 自适应求积

A composite rule uses the same mesh everywhere, which wastes evaluations where the integrand is smooth and may be insufficient where it varies rapidly.
Adaptive quadrature estimates the local error on each subinterval and subdivides only those subintervals whose error is too large.

#proposition(name: "Local Error Estimate for Simpson's Rule")[
  Let $S(a, b)$ be Simpson's rule on $[a, b]$ and let
  $
    S_2(a, b) = S(a, m) + S(m, b), quad m = (a + b)/(2),
  $
  be the two-panel composite Simpson rule.
  For $f in C^4[a, b]$,
  #eq[$
    integral_a^b f - S_2(a, b) = (S_2(a, b) - S(a, b))/(15) + O((b - a)^6).
  $] <eq:simpson-error-estimate>
] <prop:simpson-error-estimate>

#proof[
  Let $I$ be the exact integral and write the leading error of Simpson's rule as $I - S(a, b) = C (b - a)^5 + O((b - a)^6)$ with $C = -f^((4))(xi) slash 2880$.
  The two-panel rule applies Simpson to two intervals of half the length, so its error is
  $
    I - S_2(a, b) = 2 C ((b - a)/(2))^5 + O((b - a)^6) = (C)/(16) (b - a)^5 + O((b - a)^6).
  $
  Therefore
  $
    S_2(a, b) - S(a, b) = (I - S(a, b)) - (I - S_2(a, b)) = (15)/(16) C (b - a)^5 + O((b - a)^6),
  $
  and dividing by $15$ gives the stated estimate.
]

#definition(name: "Adaptive Simpson Quadrature")[
  Given $[a, b]$ and a tolerance $"tol" > 0$, the *adaptive Simpson procedure* computes $S(a, b)$ and $S_2(a, b)$.
  If
  #eq[$
    abs(S_2(a, b) - S(a, b)) <= 15 "tol",
  $] <eq:adaptive-simpson>
  it accepts $S_2(a, b)$ (or the extrapolated value $S_2(a, b) + (S_2(a, b) - S(a, b)) slash 15$); otherwise it splits $[a, b]$ at $m = (a + b) slash 2$ and applies the same procedure to $[a, m]$ and $[m, b]$ with tolerance $"tol" slash 2$ each.
] <def:adaptive-quadrature>

#theorem(name: "Error Control of Adaptive Simpson Quadrature")[
  Let $f in C^4[a, b]$ and let the local error estimate of #link(<prop:simpson-error-estimate>)[*Local Error Estimate for Simpson's Rule*] be used to decide acceptance.
  Then the procedure terminates for every $"tol" > 0$, and the sum of the estimated errors of the accepted panels is at most $"tol"$ up to the higher-order terms.
] <thm:adaptive-error-control>

#proof[
  When a panel is accepted, its error estimate $abs(S_2 - S) slash 15$ is at most the tolerance allocated to it; when it is split, the tolerance $"tol"$ is divided into $"tol" slash 2$ for each child, so by induction the allocated tolerances of the leaves sum to the original $"tol"$.
  Summing the accepted error estimates therefore gives at most $"tol"$, up to the $O(h^6)$ remainder in @eq:simpson-error-estimate.
  For $f in C^4$, the local estimate is $O(L^5)$ on a panel of length $L$, while the allocated tolerance is proportional to $L$; hence for $L$ small enough the test succeeds, and the procedure terminates after finitely many splits.
]

#example(name: "Adaptive Simpson for $sqrt(x)$")[
  Let $f(x) = sqrt(x)$ on $[0, 1]$ with $"tol" = 10^(-4)$.
  The exact integral is $2 slash 3 approx 0.6666667$.
  Adaptive Simpson accepts nine panels, with depths up to $8$ near the singular point $x = 0$, and returns $0.6666608$ with error about $5.9 times 10^(-6)$.
  The refinement is concentrated near $0$, where the fourth derivative of $sqrt(x)$ blows up; on the smooth part of the interval the panels are left coarse.
] <ex:adaptive-simpson>

#figure(
  image("img/adaptive-quadrature.svg", width: 92%),
  caption: [Adaptive Simpson subdivision for $f(x) = 1 slash (1 + 100 (x - 0.3)^2)$ on $[0, 1]$ with tolerance $10^(-4)$. Top: the graph with the accepted panel endpoints, colored by refinement depth. Bottom: panel lengths on a logarithmic scale, showing the concentration of panels around the peak at $x = 0.3$.],
) <fig:adaptive-quadrature>

#note(title: "Adaptive Gauss–Kronrod and safeguards")[
  Production adaptive integrators usually replace Simpson by an embedded Gauss–Kronrod pair: a $15$-point Kronrod rule contains the $7$ Gauss nodes and supplies an error estimate from the difference of the two rules.
  The global strategy keeps a priority queue of panels ordered by estimated error and splits the worst panel until the total estimated error is below $"tol"$, which distributes the work more efficiently than the depth-first recursion of @eq:adaptive-simpson.
  Practical safeguards include a maximum depth, a minimum panel width, a safety factor on the error estimate, and splitting the interval at known singularities or discontinuities before the adaptive phase begins.
]

#part("Numerical Linear Algebra") // 数值线性代数

= Direct Methods for Linear Systems // 线性方程组直接法

#counter(math.equation).update(0)

Part I built the tools for judging a computation — norms, condition numbers, backward error — and Part II used them on functions.
This part uses them on matrices.
The problem is the linear system $A x = b$ with $A in bb(R)^(n times n)$ invertible.
A *direct method* reaches the answer in finitely many operations, in contrast with the iterative methods of the next chapter.

Every direct method of this chapter has the same shape: factor the matrix once, then solve triangular systems.
- *Gauss elimination* produces the factorization $A = L U$ as a by-product of the elimination.
- *Cholesky factorization* applies to a symmetric positive definite matrix and gives $A = L L^"T"$ at half the cost and without pivoting.
- *Thomas algorithm* handles a tridiagonal matrix, whose factorization has a one-dimensional shape and costs $O(n)$ operations.
- *QR factorization* uses orthogonal transformations for least-squares problems and ill-conditioned systems, and never amplifies the $2$-norm error.

== Introduction // 引论

The algebraic existence theory of $A x = b$ belongs to *Algèbre Linéaire*: when $A$ is nonsingular there is a unique solution, and Cramer's rule expresses it as a ratio of determinants.
Cramer's rule is not a practical algorithm.
It requires $n + 1$ determinants; even if each determinant is computed by elimination at cost $O(n^3)$, the total cost is $O(n^4)$, and the repeated elimination wastes the work.
Gaussian elimination solves the same system in $O(n^3)$ operations because it transforms $A$ once and reuses the result for the right-hand side.

The two families of methods differ in how they spend work.
- *Direct methods* terminate after finitely many operations; the answer is exact arithmetic except for roundoff, and the cost is $O(n^3)$ for a dense $n times n$ matrix.
- *Iterative methods* start from an initial guess and generate a sequence converging to the solution; they are preferable for large sparse systems, where a factorization would create too much fill-in.

This chapter develops the direct family through the triangular factorizations.
It also explains why a direct method can be accurate for one matrix and useless for another: the answer depends both on the conditioning of $A$ and on the stability of the elimination, the two factors separated in Part I.

== Gaussian Elimination and Pivoting // Gauss 消去法与选主元

=== Gaussian Elimination // Gauss 消去法

The algebraic procedure is already known from *Algèbre Linéaire*, where it proves existence and computes ranks.
Here the same procedure is studied as an algorithm: how many operations it costs, when it can be carried out without row exchanges, and what happens to it in floating-point arithmetic.

#definition(name: "Gaussian Elimination")[
  Let $A in bb(R)^(n times n)$ be nonsingular and let $b in bb(R)^n$.
  Write the augmented matrix $(A | b)$ and denote by $a_(i j)^((k))$ the entries before step $k$, with $a_(i j)^((1)) = a_(i j)$.
  At step $k = 1, dots.c, n - 1$, assuming $a_(k k)^((k)) != 0$, the *multipliers* are
  #eq[$
    l_(i k) = (a_(i k)^((k)))/(a_(k k)^((k))), quad i = k + 1, dots.c, n,
  $] <eq:ge-multiplier>
  and the entries below the diagonal are eliminated by
  #eq[$
    a_(i j)^((k+1)) = a_(i j)^((k)) - l_(i k) a_(k j)^((k)), quad b_i^((k+1)) = b_i^((k)) - l_(i k) b_k^((k)),
  $] <eq:ge-update>
  for $i = k + 1, dots.c, n$ and $j = k + 1, dots.c, n$.
  The resulting upper triangular system $U x = tilde(b)$ is then solved by back substitution:
  $
    x_n = (b_n^((n)))/(a_(n n)^((n))), quad x_i = (b_i^((i)) - sum_(j = i + 1)^n a_(i j)^((i)) x_j)/(a_(i i)^((i))), quad i = n - 1, dots.c, 1.
  $
] <def:gaussian-elimination>

The procedure is the elimination method of *Algèbre Linéaire*, stopped once the matrix is triangular: the reduced row echelon form of Gauss–Jordan elimination is not needed, because back substitution finishes the job.

When can the elimination proceed without exchanging rows?
Let $Delta_k$ be the leading principal minor of order $k$, that is the determinant of the upper-left $k times k$ block of $A$.

#theorem(name: "Gaussian Elimination and Leading Principal Minors")[
  Let $A in bb(R)^(n times n)$ be nonsingular.
  Gaussian elimination can be carried out without pivoting if and only if $Delta_k != 0$ for $k = 1, dots.c, n - 1$.
  In that case the pivots satisfy $a_(k k)^((k)) = Delta_k slash Delta_(k-1)$.
] <thm:ge-leading-minors>

#proof[
  Let $A^((k))$ be the matrix after $k - 1$ elimination steps.
  The determinant is unchanged by the row operations $R_i <- R_i - l_(i k) R_k$, so $Delta_k$ equals the determinant of the upper-left $k times k$ block of $A^((k))$.
  That block is upper triangular with diagonal $a_(1 1)^((1)), dots.c, a_(k k)^((k))$, hence
  $
    Delta_k = a_(1 1)^((1)) a_(2 2)^((2)) dots.c a_(k k)^((k)).
  $
  If all steps exist, all pivots are nonzero and $Delta_k != 0$.
  Conversely, if all $Delta_k != 0$, induction on $k$ shows $a_(k k)^((k)) = Delta_k slash Delta_(k-1) != 0$, so step $k$ is defined.
]

The cost is dominated by the elimination, and it is easy to count.

#proposition(name: "Operation Count of Gaussian Elimination")[
  For a dense $n times n$ system, Gaussian elimination requires
  $
    (n(n - 1))/2 "divisions", quad (n(n - 1)(2n - 1))/6 "multiplications", quad (n(n - 1)(2n - 1))/6 "subtractions"
  $
  in the elimination, and about $n^2$ further operations in the back substitution.
  Hence the total is $2 n^3 slash 3 + O(n^2)$ operations.
] <prop:ge-operation-count>

#proof[
  At step $k$ there are $n - k$ multipliers, each requiring one division.
  For each of the $n - k$ rows below the pivot, the update rule of @eq:ge-update applies to the $n - k$ trailing entries, so each row costs $n - k$ multiplications and $n - k$ subtractions.
  Summing over $k = 1, dots.c, n - 1$:
  $
    sum_(k=1)^(n-1) (n - k) = (n(n - 1))/2, quad sum_(k=1)^(n-1) (n - k)^2 = (n(n - 1)(2n - 1))/6.
  $
  The back substitution performs $n$ divisions, $n(n - 1) slash 2$ multiplications and as many subtractions, which is $O(n^2)$ and negligible compared with the cubic term.
]

The leading term is $2 n^3 slash 3$: one third of the work is divisions and subtractions each, and two thirds are multiplications and additions; all later sections measure their savings against this figure.

=== Partial Pivoting and Diagonal Dominance // 列主元消去法与对角占优

The order of the equations matters in floating-point arithmetic, even though the exact solution does not depend on it.
A small pivot multiplies the rounding error, as the following example shows.

#example(name: "A small pivot destroys accuracy")[
  Consider
  $
    mat(10^(-4), 1; 1, 1) mat(x_1; x_2) = mat(1; 2).
  $
  The exact solution is $x approx (1.0001, 0.9999)^"T"$.
  Without pivoting, the first step uses the multiplier $l_(21) = 10^4$, and the updated entries are $a_(22)^((2)) = 1 - 10^4 = -9999$ and $b_2^((2)) = 2 - 10^4 = -9998$.
  In three-digit floating-point arithmetic these become $-1.00 times 10^4$ and $-1.00 times 10^4$, so back substitution gives $x_2 = 1.00$ and then
  $
    x_1 = (1 - 1.00 times 1.00) slash 10^(-4) = 0,
  $
  an error of order one although the exact solution is close to $(1, 1)$.

  If the two rows are exchanged first, the multiplier becomes $l_(21) = 10^(-4)$, the updated entries are $0.9999$ and $0.9998$, and three-digit arithmetic gives $x_2 = 1.00$, $x_1 = 1.00$, accurate to the working precision.
  The loss of the first computation is the cancellation analyzed in *Catastrophic Cancellation*: subtracting two numbers of size $10^4$ that agree in their leading digits leaves only the rounding noise.
] <ex:ge-small-pivot>

Choosing the row to eliminate from, at each step, is called *pivoting*.

#definition(name: "Partial Pivoting")[
  At step $k$ of Gaussian elimination, *partial pivoting* (or *column pivoting*) chooses an index $r in {k, dots.c, n}$ with
  $
    abs(a_(r k)^((k))) = max_(k <= i <= n) abs(a_(i k)^((k))),
  $
  exchanges rows $k$ and $r$ of the augmented matrix, and then performs the elimination step with pivot $a_(r k)^((k))$.
  Collecting the row exchanges in a permutation matrix $P$, the elimination produces
  #eq[$
    P A = L U, quad abs(l_(i k)) <= 1 quad (i > k).
  $] <eq:partial-pivoting>
] <def:partial-pivoting>

The inequality $abs(l_(i k)) <= 1$ is the whole point: the multiplier is a ratio of an entry of the column to the largest entry of that column, so it cannot exceed one in modulus.
The factorization $P A = L U$ solves $A x = b$ by first permuting $b$, then applying the two triangular substitutions; the permutation is stored as a vector of $n$ indices, not as a dense matrix.

Some matrices need no pivoting at all.

#proposition(name: "No Pivoting for Dominant and Positive Definite Matrices")[
  Let $A$ be symmetric positive definite, or strictly diagonally dominant in the sense of #link(<def:diagonal-dominance>)[*Diagonal Dominance*].
  Then Gaussian elimination can be carried out without row exchanges, and the elimination is stable without pivoting.
] <prop:no-pivot-stability>

#proof[
  For a symmetric positive definite matrix, Sylvester's criterion of *Algèbre Linéaire* says that every leading principal minor is positive, so #link(<thm:ge-leading-minors>)[*Gaussian Elimination and Leading Principal Minors*] applies and all pivots are positive.
  For a strictly diagonally dominant matrix, every leading principal submatrix is again strictly diagonally dominant and hence nonsingular; its leading principal minors are therefore nonzero, so #link(<thm:ge-leading-minors>)[*Gaussian Elimination and Leading Principal Minors*] again gives nonzero pivots.
  A standard induction shows that strict row diagonal dominance is preserved by the update @eq:ge-update; the resulting elimination has bounded growth and is backward stable.
]

The effect of pivoting on the rounding errors is measured by a single number.

#proposition(name: "Growth Factor and Partial Pivoting")[
  For a matrix $A$ and its elimination, the *growth factor* is
  #eq[$
    rho = (max_(i, j, k) abs(a_(i j)^((k))))/(max_(i, j) abs(a_(i j))).
  $] <eq:growth-factor>
  With partial pivoting, $rho <= 2^(n-1)$.
] <prop:pivoting-growth>

#proof[
  Let $M_k = max_(i, j) abs(a_(i j)^((k)))$ be the largest entry before step $k$, so $M_1 = max_(i, j) abs(a_(i j))$.
  Every updated entry satisfies
  $
    abs(a_(i j)^((k+1))) = abs(a_(i j)^((k)) - l_(i k) a_(k j)^((k))) <= M_k + abs(l_(i k)) M_k <= 2 M_k,
  $
  because $abs(l_(i k)) <= 1$ under partial pivoting, and the pivot row and column are not changed by the elimination.
  Hence $M_(k+1) <= 2 M_k$, and by induction $M_k <= 2^(k-1) M_1$.
  Taking the maximum over $k <= n$ gives $rho <= 2^(n-1)$.
]

The bound $rho <= 2^(n-1)$ is a worst case.
The matrices that attain it, such as the Wilkinson matrices with entries $1$ on the diagonal, $-1$ below it and $1$ in the last column, are rare, and the growth factor observed in practice is usually of order one.
A large growth factor is nevertheless a warning sign; in software the cost of partial pivoting is small and the gain in reliability is large, so partial pivoting is the default.

#figure(
  image("img/pivoting-small-pivot.svg", width: 92%),
  caption: [The small-pivot system of the example. Left: without pivoting the multiplier is $10^4$ and the update subtracts numbers of size $10^4$, so three-digit arithmetic returns $(0, 1)$. Right: partial pivoting exchanges the two rows, the multiplier is $10^(-4)$, and the same arithmetic returns $(1.000, 1.000)$ against the exact solution $(1.0001, 0.9999)$.],
) <fig:pivoting-small-pivot>

#note(title: "The growth factor in practice")[
  The bound $rho <= 2^(n-1)$ is attained by the Wilkinson matrix of order $n$, whose last-column entries grow to $2^(n-1)$ during the elimination.
  Such growth does not occur for typical matrices, and a growth factor of order $1$ to $10$ is common.
  A few extra rows can be exchanged to reduce an unusually large growth factor, but for general dense systems partial pivoting is the standard compromise.
]

=== Gauss–Jordan Elimination and Matrix Inverse // Gauss–Jordan 消去法与矩阵求逆

Gaussian elimination stops at an upper triangular matrix and finishes by back substitution.
Gauss–Jordan elimination continues the elimination above the pivots as well, so the coefficient block becomes the identity.

#definition(name: "Gauss–Jordan Elimination")[
  At step $k$ of *Gauss–Jordan elimination with partial pivoting*, choose the largest entry in column $k$ as pivot, exchange rows if necessary, divide the pivot row by the pivot so that the pivot becomes $1$, and eliminate the entries in column $k$ in every other row.
  After $n$ steps the augmented matrix becomes
  $
    (I | A^(-1) b),
  $
  so the solution is read off without back substitution.
  Applied to $(A | I)$, the same operations produce
  #eq[$
    (A | I) -> (I | A^(-1)).
  $] <eq:gauss-jordan-inverse>
] <def:gauss-jordan>

The cost is about $n^3$ operations, compared with $2 n^3 slash 3$ for Gaussian elimination plus back substitution; no back substitution is needed, and the same reduction computes the inverse when the identity block is adjoined.
For a single right-hand side the LU factorization is preferred because it separates the cost of $A$ from that of $b$ and keeps the backward error smaller; Gauss–Jordan is useful when the inverse or the reduced row echelon form is wanted.

#example(name: "Matrix inverse by Gauss–Jordan elimination")[
  For the matrix of Exercise 3,
  $
    A = mat(1, 2, 3; 2, 1, 2; 1, 3, 4),
  $
  the reduction $(A | I) -> (I | A^(-1))$ gives
  $
    A^(-1) = mat(-2, 1, 1; -6, 1, 4; 5, -1, -3).
  $
  Multiplying $A A^(-1)$ reproduces the identity, which verifies the elimination; for a system with several right-hand sides the inverse can be applied as a matrix product, while the triangular factors solve each right-hand side separately.
] <ex:gauss-jordan-inverse>

=== Complete Pivoting and Scaling // 全主元与标度化选主元

Partial pivoting is the default choice.
Two refinements trade comparisons for stability:
- *complete pivoting* searches the entire trailing submatrix for the largest entry and exchanges both rows and columns, giving $P A Q = L U$;
- *scaled partial pivoting* first scales each row by its maximum entry $s_i = max_j abs(a_(i j))$ and then chooses the largest ratio $abs(a_(i k)) slash s_i$.

Complete pivoting gives the smallest possible multiplier at each step and therefore the best theoretical growth control, but its $O(n^3)$ comparison cost and the need to permute columns make it rare outside small dense problems.
Scaled partial pivoting is useful when the equations come from different units, since an arbitrarily large row scale should not dominate the pivot choice.

#tex-table(
  ("Strategy", "Search", "Cost of comparisons", "Ordering preserved", "Use"),
  ("Partial", [column $k$], [$O(n^2)$], "rows only", "default"),
  ("Complete", "trailing submatrix", [$O(n^3)$], "rows and columns", "rare"),
  ("Scaled partial", [column $k$, scaled], [$O(n^2)$], "rows only", "mixed scales"),
)

== Triangular Factorizations // 矩阵三角分解

Gaussian elimination computes a factorization whether or not one asks for it.
Making the factorization explicit separates the expensive part, which depends only on $A$, from the cheap part, which depends on the right-hand side.
This section develops LU, Thomas and Cholesky factorizations, in increasing order of structure.

=== LU Factorization // LU 分解

The elimination steps are elementary lower triangular operations.
Let $l_k = (0, dots.c, 0, l_(k+1, k), dots.c, l_(n k))^"T"$ collect the multipliers of step $k$, and let $M_k = I - l_k e_k^"T"$.
Since $e_k^"T" l_k = 0$, the matrix $M_k$ is invertible with inverse $M_k^(-1) = I + l_k e_k^"T"$, and
$
  M_(n-1) dots.c M_1 A = U, quad A = M_1^(-1) dots.c M_(n-1)^(-1) U = L U,
$
where the product of inverses telescopes to the unit lower triangular matrix
$
  L = I + sum_(k=1)^(n-1) l_k e_k^"T" = mat(
    1, 0, dots.c, 0;
    l_(21), 1, dots.c, 0;
    dots.v, dots.v, dots.down, dots.v;
    l_(n 1), l_(n 2), dots.c, 1
  ).
$
Thus the elimination computes $A = L U$ without ever forming $L$ explicitly: the multipliers are the entries that would have been set to zero.

#definition(name: "LU Factorization")[
  A factorization $A = L U$, with $L$ lower triangular and $U$ upper triangular, is an *LU factorization* of $A$.
  It is in *Doolittle form* when $L$ has unit diagonal, and in *Crout form* when $U$ has unit diagonal.
  #eq[$
    A = L U, quad L "unit lower triangular", quad U "upper triangular".
  $] <eq:lu-factorization>
] <def:lu-factorization>

The existence and uniqueness question is settled in *Algèbre Linéaire*: by the property of triangular matrices proved there, a square matrix whose leading principal minors are all nonzero has a unique Doolittle factorization.
The condition is exactly that the elimination can proceed without pivoting by #link(<thm:ge-leading-minors>)[*Gaussian Elimination and Leading Principal Minors*]; what is new here is the compact algorithm and its cost.
Writing $U = D U_0$ with $D$ diagonal and $U_0$ unit upper triangular gives the equivalent $L D U_0$ form when the pivots are nonzero, which is also the starting point for the symmetric $L D L^"T"$ form below.

Comparing the entries of $A = L U$ row by row and column by column gives the Doolittle recursion:
#eq[$
  u_(k j) = a_(k j) - sum_(m=1)^(k-1) l_(k m) u_(m j) quad (j >= k), quad
  l_(i k) = (a_(i k) - sum_(m=1)^(k-1) l_(i m) u_(m k))/(u_(k k)) quad (i > k).
$] <eq:doolittle-formula>
The recursion computes the rows of $U$ and the columns of $L$ alternately, starting with $u_(1 j) = a_(1 j)$ and $l_(i 1) = a_(i 1) slash u_(1 1)$.
The Crout form interchanges the roles of $L$ and $U$.
Both cost $2 n^3 slash 3$ operations, the same as the elimination: the entries of $L$ are the multipliers and the entries of $U$ are the pivots of the elimination.

#proposition(name: "Solving with a Factorization")[
  Let $A = L U$.
  The solution of $A x = b$ is obtained by solving $L y = b$ by forward substitution and then $U x = y$ by back substitution, at a cost of $2 n^2$ operations.
  Once $L$ and $U$ are known, any number of right-hand sides costs $2 n^2$ operations each.
] <prop:lu-solve>

#proof[
  Since $A x = L (U x)$, setting $y = U x$ gives the triangular system $L y = b$, whose solution is obtained from $y_1 = b_1$ and $y_i = b_i - sum_(j < i) l_(i j) y_j$.
  Then $U x = y$ is solved from the last equation backwards.
  Each substitution performs $n(n - 1) slash 2$ multiplications and as many additions, that is $O(n^2)$ operations.
]

#example(name: "Solving a $4 times 4$ system by LU factorization")[
  For
  $
    A = mat(2, 1, 0, 0; 1, 3, 1, 0; 0, 1, 1, 1; 0, 0, 2, 1), quad b = mat(1; 2; 2; 0),
  $
  the Doolittle recursion gives
  $
    L = mat(1, 0, 0, 0; 1/2, 1, 0, 0; 0, 2/5, 1, 0; 0, 0, 10/3, 1), quad
    U = mat(2, 1, 0, 0; 0, 5/2, 1, 0; 0, 0, 3/5, 1; 0, 0, 0, -7/3).
  $
  Forward substitution in $L y = b$ gives $y = (1, 3/2, 7/5, -14/3)^"T"$, and back substitution in $U x = y$ gives
  $
    x = (0, 1, -1, 2)^"T".
  $
] <ex:lu-solve>

The factorization explains why it is the right way to solve several systems with the same matrix.
It also explains the cost of Newton's method for nonlinear systems in #link(<def:newton-system>)[*Newton's Method for Systems*]: each iteration forms a new Jacobian and solves a new linear system, and the $O(n^3)$ factorization is the dominant cost.
For a banded matrix, the factorization preserves the bandwidth, with cost $O(n p^2)$ and storage $O(n p)$; in sparse matrices the fill-in depends on the ordering of the unknowns, which is the subject of the next section in the tridiagonal case.

#note(title: "Banded matrices and sparse storage")[
  When $A$ is banded, with entries only on the diagonal and $p$ subdiagonals and superdiagonals, the factorization without pivoting preserves the bandwidth: the lower factor has only $p$ subdiagonals and the upper factor only $p$ superdiagonals.
  The operation count drops to $O(n p^2)$ and the storage to $O(n p)$.
  Partial pivoting within the band preserves the upper bandwidth $p$ but may add one subdiagonal, still $O(n p)$ storage.
  For a genuinely sparse matrix, entries are stored in compressed sparse row (CSR) or column (CSC) format, and the factorization may create new nonzeros, called *fill-in*, which depend on the ordering of the unknowns.
  Choosing an ordering that limits fill-in is a separate algorithmic problem; the tridiagonal case, in which fill-in is absent, is developed in the next subsection.
]

=== Thomas Algorithm for Tridiagonal Systems // 三对角方程组与追赶法

A tridiagonal matrix is the simplest banded matrix, and it is the one that occurs most often: the moment equations of the cubic spline in *Cubic Splines* are tridiagonal, and so are the linear systems produced by finite differences in *Finite Difference Methods*.
For such a matrix the LU factorization has only two diagonals, and the general algorithm collapses to a recursion with $O(n)$ operations.

#definition(name: "Tridiagonal System")[
  A *tridiagonal system* has the form
  #eq[$
    a_i x_(i-1) + b_i x_i + c_i x_(i+1) = d_i, quad i = 1, dots.c, n,
  $] <eq:tridiagonal-system>
  with $a_1 = 0$ and $c_n = 0$.
  The coefficient matrix has $b_i$ on the diagonal, $a_i$ on the subdiagonal and $c_i$ on the superdiagonal.
] <def:tridiagonal-system>

A useful sufficient condition for the elimination is the *diagonally dominant tridiagonal* condition
$
  abs(b_1) > abs(c_1) > 0, quad abs(b_i) >= abs(a_i) + abs(c_i), quad a_i c_i != 0 quad (i = 2, dots.c, n - 1), quad abs(b_n) > abs(a_n) > 0.
$
The endpoint inequalities start the induction and the nonzero products keep the inner rows coupled.

#definition(name: "Thomas Algorithm")[
  Assume that the leading principal minors of the tridiagonal matrix are nonzero.
  Its LU factorization has $L$ unit lower bidiagonal and $U$ upper bidiagonal, with multipliers $m_i = a_i slash beta_(i-1)$ and diagonal $beta_i$:
  $
    L = mat(1, 0, dots.c, 0; m_2, 1, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, dots.c, m_n, 1), quad
    U = mat(beta_1, c_1, 0, dots.c; 0, beta_2, c_2, dots.c; dots.v, dots.v, dots.down, dots.v; 0, dots.c, 0, beta_n).
  $
  The *Thomas algorithm* computes the solution in two sweeps:
  forward,
  $
    beta_1 = b_1, quad gamma_1 = (d_1)/(beta_1), quad
    beta_i = b_i - m_i c_(i-1), quad gamma_i = (d_i - a_i gamma_(i-1))/(beta_i) quad (i = 2, dots.c, n),
  $
  and backward,
  $
    x_n = gamma_n, quad x_i = gamma_i - (c_i)/(beta_i) x_(i+1) quad (i = n - 1, dots.c, 1).
  $
  Equivalently, $m_i = a_i slash beta_(i-1)$ and the diagonal of $U$ is $beta_i$.
] <def:thomas-algorithm>

The recursion is the elimination written in components:
#eq[$
  beta_1 = b_1, quad gamma_1 = (d_1)/(beta_1), quad
  beta_i = b_i - (a_i c_(i-1))/(beta_(i-1)), quad gamma_i = (d_i - a_i gamma_(i-1))/(beta_i).
$] <eq:thomas-recursion>
The first sweep is the forward elimination, and the second is the back substitution; the name *chasing* refers to the way the modified right-hand side is carried forward and then chased back.

#proposition(name: "Operation Count of the Thomas Algorithm")[
  The Thomas algorithm requires about $5 n$ multiplications and divisions and $3 n$ additions and subtractions, hence $8 n + O(1)$ operations in total.
  Its storage is $O(n)$.
] <prop:thomas-operation-count>

#proof[
  The forward sweep performs, for each $i = 2, dots.c, n$, one division for $a_i slash beta_(i-1)$, one multiplication and one subtraction for $beta_i$, and one multiplication, one subtraction and one division for $gamma_i$.
  The backward sweep performs one multiplication and one subtraction for each of the $n - 1$ remaining unknowns.
  Counting gives $(5 n - 4)$ multiplications and divisions and $(3 n - 3)$ additions and subtractions.
]

#theorem(name: "Stability of the Thomas Algorithm")[
  Let the tridiagonal matrix satisfy the diagonally dominant condition above: $abs(b_1) > abs(c_1) > 0$, $abs(b_i) >= abs(a_i) + abs(c_i)$ with $a_i c_i != 0$ for $2 <= i <= n - 1$, and $abs(b_n) > abs(a_n) > 0$.
  Then the pivots $beta_i$ satisfy $abs(beta_i) > abs(c_i) > 0$ for $i < n$ and $abs(beta_n) > 0$, so the algorithm is well defined without pivoting and backward stable.
] <thm:thomas-stability>

#proof[
  We prove $abs(beta_i) > abs(c_i) > 0$ by induction on $i$.
  For $i = 1$, $abs(beta_1) = abs(b_1) > abs(c_1) > 0$.
  Assume $abs(beta_(i-1)) > abs(c_(i-1))$.
  Then for $2 <= i <= n - 1$,
  $
    abs(beta_i) >= abs(b_i) - abs(a_i) abs(c_(i-1))/abs(beta_(i-1)) > abs(b_i) - abs(a_i) >= abs(c_i),
  $
  using the induction hypothesis and diagonal dominance.
  At the last row the same estimate gives $abs(beta_n) > abs(b_n) - abs(a_n) > 0$.
  Hence no pivot vanishes, and the growth of the entries during the elimination is bounded by the diagonal dominance; the standard backward error analysis of the elimination then gives a relative backward error of order $u$.
]

The diagonal dominance hypothesis is satisfied by the spline moment matrix of #link(<thm:spline-existence>)[*Existence and Uniqueness of the Cubic Spline*], whose diagonal entries are $2$ and whose off-diagonal entries are positive and sum to one.
It is also satisfied by the standard three-point discretization of a diffusion equation, which is why the Thomas algorithm is the workhorse of one-dimensional boundary value problems.

#example(name: "A $4 times 4$ tridiagonal system")[
  Solve
  $
    -x_(i-1) + 4 x_i - x_(i+1) = 1, quad i = 1, dots.c, 4, quad x_0 = x_5 = 0.
  $
  Here $a_i = -1$, $b_i = 4$, $c_i = -1$ and $d_i = 1$, and the matrix is strictly diagonally dominant since $4 > 2$.
  The forward sweep gives $beta_1 = 4$, $beta_2 = 4 - 1 slash 4 = 15 slash 4$, $beta_3 = 4 - 4 slash 15 = 56 slash 15$, $beta_4 = 4 - 15 slash 56 = 209 slash 56$, and the back substitution gives
  $
    x = (4/11, 5/11, 5/11, 4/11)^"T" approx (0.3636, 0.4545, 0.4545, 0.3636)^"T".
  $
] <ex:thomas-system>

#note(title: "Periodic tridiagonal systems")[
  A periodic tridiagonal system has additional nonzero entries in the two corners of the matrix.
  Writing it as a tridiagonal matrix plus a rank-two correction, the Sherman–Morrison formula of *Algèbre Linéaire* reduces its solution to two tridiagonal systems, at twice the cost of the Thomas algorithm.
  This is used for periodic splines and for periodic boundary conditions; the details are an application of the low-rank correction formulas of *Algèbre Linéaire*.
]

=== Cholesky and Improved Square-Root Methods // 平方根法与改进平方根法

For symmetric positive definite matrices the factorization can be made symmetric, and it is then cheaper and automatically stable.

#definition(name: "Cholesky Factorization")[
  Let $A in bb(R)^(n times n)$ be symmetric positive definite.
  A factorization
  #eq[$
    A = L L^"T",
  $] <eq:cholesky-factorization>
  with $L$ lower triangular and positive diagonal entries is called the *Cholesky factorization* of $A$.
] <def:cholesky-factorization>

#theorem(name: "Existence and Uniqueness of the Cholesky Factorization")[
  A symmetric matrix $A in bb(R)^(n times n)$ is positive definite if and only if it has a Cholesky factorization $A = L L^"T"$ with positive diagonal entries, and then the factor $L$ is unique.
] <thm:cholesky-existence>

#proof[
  Assume $A = L L^"T"$ with $L$ invertible.
  For $x != 0$ set $y = L^"T" x != 0$; then $x^"T" A x = ||y||_2^2 > 0$, so $A$ is positive definite.

  Conversely, assume $A$ positive definite and proceed by induction on $n$.
  For $n = 1$, $a_(11) > 0$ and $l_(11) = sqrt(a_(11))$ is uniquely determined.
  For $n > 1$, partition
  $
    A = mat(a_(11), a_1^"T"; a_1, A_1), quad a_(11) > 0.
  $
  If $A = L L^"T"$, then $l_(11) = sqrt(a_(11))$, the first column of $L$ is $l_1 = a_1 slash l_(11)$, and the remaining block satisfies
  $
    A_1 - l_1 l_1^"T" = L_2 L_2^"T",
  $
  where $L_2$ is the lower-right block of $L$.
  The Schur complement $S = A_1 - l_1 l_1^"T"$ is positive definite: for $y != 0$ the vector $(-a_1^"T" y slash a_(11), y)$ is nonzero, and its quadratic form with $A$ equals $y^"T" S y > 0$.
  By the induction hypothesis $S$ has a unique Cholesky factor $L_2$, so $l_(11)$, $l_1$ and $L_2$ are uniquely determined; this proves existence and uniqueness together.
]

The formulas are obtained by comparing the entries of $A = L L^"T"$:
#eq[$
  l_(j j) = sqrt(a_(j j) - sum_(k=1)^(j-1) l_(j k)^2), quad
  l_(i j) = (a_(i j) - sum_(k=1)^(j-1) l_(i k) l_(j k))/(l_(j j)) quad (i > j).
$] <eq:cholesky-formula>
No pivoting is needed: every radicand is positive for a positive definite matrix, and the diagonal entries $l_(j j)^2$ are the pivots of the elimination without pivoting, which are positive by Sylvester's criterion of *Algèbre Linéaire*.

#proposition(name: "Operation Count of the Cholesky Factorization")[
  For a dense symmetric positive definite matrix, the Cholesky factorization requires about $n^3 slash 6$ multiplications, $n^3 slash 6$ additions and $n$ square roots.
  It stores only the lower triangle, about $n^2 slash 2$ entries, and requires no pivoting.
] <prop:cholesky-operation-count>

#proof[
  At column $j$, the entries $l_(j k)$ for $k < j$ are already known; forming $l_(j j)$ uses $j - 1$ multiplications, and each $l_(i j)$ for $i > j$ uses $j - 1$ multiplications in the inner sum and one division.
  Summing over $j = 1, dots.c, n$ gives the stated leading terms, half of the LU count because symmetry eliminates half the entries.
]

#example(name: "Cholesky factorization of a $3 times 3$ matrix")[
  Let
  $
    A = mat(4, 12, -16; 12, 37, -43; -16, -43, 98).
  $
  Its leading principal minors are $4$, $4 dot 37 - 144 = 4$ and $"det" A = 4$, all positive, so $A$ is positive definite by Sylvester's criterion of *Algèbre Linéaire*.
  The formulas in @eq:cholesky-formula give
  $
    l_(11) = 2, quad l_(21) = 6, quad l_(31) = -8, quad l_(22) = sqrt(37 - 36) = 1, quad l_(32) = ( -43 + 48)/1 = 5, quad l_(33) = sqrt(98 - 64 - 25) = 3,
  $
  hence
  $
    L = mat(2, 0, 0; 6, 1, 0; -8, 5, 3), quad L L^"T" = A.
  $
] <ex:cholesky-3x3>

#example(name: "Solving a symmetric positive definite system by Cholesky")[
  Solve
  $
    mat(1, 1, 2; 1, 2, 0; 2, 0, 11) mat(x_1; x_2; x_3) = mat(5; 8; 7).
  $
  The Cholesky factor is
  $
    L = mat(1, 0, 0; 1, 1, 0; 2, -2, sqrt(3)),
  $
  and forward substitution in $L y = b$ gives $y = (5, 3, sqrt(3))^"T"$.
  Back substitution in $L^"T" x = y$ gives $x = (-2, 5, 1)^"T"$, which satisfies all three equations.
] <ex:cholesky-solve>

#definition(name: "$L D L^T$ Factorization")[
  Let $A in bb(R)^(n times n)$ be symmetric.
  A factorization
  #eq[$
    A = L D L^"T",
  $] <eq:ldlt-factorization>
  with $L$ unit lower triangular and $D = "diag"(d_1, dots.c, d_n)$ diagonal is an $L D L^"T"$ factorization, also called the *modified square-root method*.
] <def:ldlt-factorization>

#proposition(name: "Existence and Formulas for the $L D L^T$ Factorization")[
  A symmetric matrix $A$ is positive definite if and only if it has an $L D L^"T"$ factorization with $d_j > 0$ for all $j$, and then the factorization is unique.
  The entries are computed without square roots by
  #eq[$
    d_j = a_(j j) - sum_(k=1)^(j-1) l_(j k)^2 d_k, quad
    l_(i j) = (a_(i j) - sum_(k=1)^(j-1) l_(i k) l_(j k) d_k)/(d_j) quad (i > j).
  $] <eq:ldlt-formula>
] <prop:ldlt-factorization>

#proof[
  If $A = L D L^"T"$ with $D$ positive diagonal, then $A = (L D^(1 slash 2))(L D^(1 slash 2))^"T"$ with $D^(1 slash 2) = "diag"(sqrt(d_1), dots.c, sqrt(d_n))$; this is a Cholesky factorization, so $A$ is positive definite and the factor is unique by #link(<thm:cholesky-existence>)[*Existence and Uniqueness of the Cholesky Factorization*].
  Conversely, a Cholesky factor $tilde(L)$ gives $D = "diag"(tilde(l)_(11)^2, dots.c, tilde(l)_(n n)^2)$ and $L = tilde(L) D^(-1 slash 2)$, which is unit lower triangular and satisfies $A = L D L^"T"$; uniqueness of $D$ and $L$ follows from that of $tilde(L)$.

  Comparing entries of $A = L D L^"T"$ gives $a_(i j) = sum_(k=1)^(min(i, j)) l_(i k) d_k l_(j k)$.
  For $i = j$ this gives the formula for $d_j$, and for $i > j$ it gives the formula for $l_(i j)$.
]

The modified square-root method has the same operation count as the Cholesky factorization and avoids $n$ square roots; it is the preferred form when square roots are expensive or when a symmetric factorization is needed in an elimination algorithm.
The diagonal entries $d_j$ are the pivots of the elimination without pivoting, and they are positive for a positive definite matrix by Sylvester's criterion of *Algèbre Linéaire*.

== Reliability and Error Analysis // 方程组的可靠性与误差分析

The algorithms above always return an answer; whether that answer is trustworthy depends on the sensitivity of the system and on the rounding errors of the computation.
The definitions and basic perturbation bounds for norms, condition numbers and residuals are in *Matrix Preliminaries* and *Condition Number and Ill-Conditioned Problems*; this section applies them to direct methods rather than repeating them.

=== Condition Number and Error Bounds // 条件数与误差界

For a nonsingular matrix $A$ and an induced matrix norm, the *condition number* is
$
  kappa(A) = ||A|| ||A^(-1)||.
$
It measures the worst relative change of the solution produced by a relative change of the data.
The basic perturbation bounds are @eq:linear-system-b-perturbation and @eq:linear-system-a-perturbation of #link(<prop:linear-system-condition>)[*Condition Number of a Linear System*].

Useful properties of $kappa(A)$ are collected here for reference:
- $kappa(A) >= 1$, and $kappa(A^(-1)) = kappa(A)$;
- $kappa(alpha A) = kappa(A)$ for every nonzero scalar $alpha$;
- $kappa_2(Q A) = kappa_2(A)$ for every orthogonal $Q$, and $kappa_2(A) = sigma_max slash sigma_min$;
- for a symmetric matrix, $kappa_2(A) = abs(lambda_max) slash abs(lambda_min)$, and the condition number is large when the eigenvalues have very different magnitudes.

For the $oo$-norm there are two explicit formulas: $||A||_oo$ is the largest row absolute sum, and $||A^(-1)||_oo$ is the largest row absolute sum of the inverse.
Thus $kappa_oo(A)$ is cheap to compute once $A^(-1)$ is known.

#example(name: "Condition number and a perturbed right-hand side")[
  For
  $
    A = mat(7, 10; 5, 7), quad b = mat(1; 0.7),
  $
  the inverse is $A^(-1) = mat(-7, 10; 5, -7)$, hence $||A||_oo = 17$ and $||A^(-1)||_oo = 17$, so $kappa_oo(A) = 289$.
  The exact solution is $x = (0, 0.1)^"T"$.
  Perturbing $b$ by $delta b = (0.01, -0.01)^"T"$ changes the solution by $delta x = (-0.17, 0.12)^"T"$, so
  $
    (||delta x||_oo)/(||x||_oo) = (0.17)/(0.1) = 1.7, quad
    kappa_oo(A) (||delta b||_oo)/(||b||_oo) = 289 times 0.01 = 2.89.
  $
  The observed error is close to the worst-case bound and far larger than the perturbation of the data.
] <ex:condition-perturbation>

The condition number can often be reduced by scaling or permuting the equations, without changing the exact solution.

#example(name: "Scaling and the condition number")[
  The matrix
  $
    A = mat(1, 10^5; 1, 1)
  $
  has rows of very different magnitude; its $oo$-condition number is of order $10^5$.
  Scaling the first row by $10^(-5)$ replaces $A$ by
  $
    D A = mat(10^(-5), 1; 1, 1), quad D = mat(10^(-5), 0; 0, 1),
  $
  whose $oo$-condition number is about $4$.
  The exact solution of $A x = b$ and $D A x = D b$ is the same, but the second system is numerically far better conditioned.
  This is the practical meaning of the scaling strategy mentioned in *Condition Number and Ill-Conditioned Problems*.
] <ex:scaling-condition-number>

#note(title: "Recognizing and treating ill-conditioning")[
  There is no single reliable test for ill-conditioning, but the following signs are useful:
  - a large condition number estimate, or large growth factor during elimination;
  - a small pivot relative to the entries of its row, or the appearance of large multipliers after scaling;
  - a large change of the computed solution under a small change of the data or the working precision.

  The standard remedies are:
  - carry out the computation in higher precision when $kappa(A) u < 1$ allows it;
  - permute rows and columns and scale the unknowns to reduce the condition number of the scaled system;
  - use partial pivoting and, for least-squares problems, replace normal equations by QR factorization;
  - apply iterative refinement with an accurately computed residual.

  When $kappa(A) u >= 1$, no algorithm in working precision can guarantee a correct digit; the problem must be reformulated, rescaled or regularized.
]

=== Residual, Backward Error and Iterative Refinement // 残量、后向误差与迭代改进

Let $hat(x)$ be a computed solution and let $r = b - A hat(x)$ be its residual in the sense of #link(<def:residual>)[*Residual*].
The residual is a backward error: $A hat(x) = b - r$.
The perturbation bound @eq:linear-system-b-perturbation therefore gives immediately a computable error bound.

#corollary(name: "Residual Error Bound")[
  Let $A in bb(R)^(n times n)$ be invertible, $b != 0$, $x = A^(-1) b$ and let $hat(x)$ be an approximation with residual $r = b - A hat(x)$.
  Then
  #eq[$
    (||x - hat(x)||)/(||x||) <= kappa(A) (||r||)/(||b||).
  $] <eq:residual-error-bound>
] <cor:residual-error-bound>

#proof[
  Apply #link(<prop:linear-system-condition>)[*Condition Number of a Linear System*] with $Delta b = -r$: the perturbed system $A hat(x) = b + Delta b$ has $Delta x = hat(x) - x$, and @eq:linear-system-b-perturbation gives the result.
]

The residual is cheap to compute once $hat(x)$ is known, but a small residual does not imply a small error when $kappa(A)$ is large.
The example of *Forward and Backward Error* shows the mechanism: the computed solution is the exact solution of a slightly perturbed system, yet the problem amplifies the perturbation.
This is why error estimates must include the condition number, not only the residual.

The next step is to bound the backward error of the elimination itself.
By #link(<thm:fundamental-inequality>)[*The Fundamental Inequality*], if a computed solution $hat(x)$ is the exact solution of a perturbed system $(A + Delta A) hat(x) = b$ with $||Delta A|| <= c u ||A||$, then
$
  (||hat(x) - x||)/(||x||) <= kappa(A) c u + O(u^2).
$
Thus the forward error is the product of the condition number and the backward error; the task is to bound the backward error of Gaussian elimination, and the bound involves the growth factor of @eq:growth-factor.

#theorem(name: "Backward Error of Gaussian Elimination")[
  Let $A in bb(R)^(n times n)$ be nonsingular and let $hat(x)$ be the solution computed by Gaussian elimination with partial pivoting in floating-point arithmetic with unit roundoff $u$.
  Then there exists a matrix $Delta A$ with
  $
    (A + Delta A) hat(x) = b, quad ||Delta A||_oo <= c_n rho_n u ||A||_oo,
  $
  where $rho_n$ is the growth factor @eq:growth-factor and $c_n$ is a constant depending only on $n$ (of the order of $n^2$ for the standard elimination).
] <thm:ge-backward-error>

#proof[
  The proof is Wilkinson's backward error analysis, and its idea is to read each floating-point operation as an exact operation on slightly perturbed data.
  At step $k$, the computed multiplier is $hat(l)_(i k) = (a_(i k)^((k)) (1 + delta_1))/(a_(k k)^((k)) (1 + delta_2))$ with $abs(delta_j) <= u$, and each update $hat(a)_(i j)^((k+1)) = (hat(a)_(i j)^((k)) - hat(l)_(i k) hat(a)_(k j)^((k)))(1 + delta_3)$ is exact for a perturbed entry.
  Collecting the perturbations of one step gives a perturbation of the current matrix of size $O(u)$ times the largest entry present at that step, and the largest entry present anywhere is $rho_n$ times the largest entry of $A$.
  The perturbations of the $n - 1$ elimination steps and of the back substitution add up, with the combinatorial factors absorbed into $c_n$, to a perturbation of the original matrix bounded by $c_n rho_n u ||A||_oo$.
  Solving the perturbed triangular system exactly is what the computed back substitution does to first order, which gives the stated relation.

  The full proof bounds every elementary operation one by one and is omitted; the essential content is that the backward error is proportional to $rho_n u$ and not to $kappa(A)$.
]

#corollary(name: "Backward Stability of Partial Pivoting")[
  If the growth factor $rho_n$ is bounded by a modest constant, or grows slowly with $n$, then Gaussian elimination with partial pivoting is backward stable in the sense of #link(<def:backward-stability>)[*Backward Stable Algorithm*].
] <cor:ge-backward-stable>

#proof[
  By #link(<prop:pivoting-growth>)[*Growth Factor and Partial Pivoting*], partial pivoting gives $rho_n <= 2^(n-1)$ in the worst case, and in practice $rho_n$ is small; substituting the bound of #link(<thm:ge-backward-error>)[*Backward Error of Gaussian Elimination*] into the definition of backward stability gives the result.
]

The theorem separates the two factors cleanly: $kappa(A)$ belongs to the problem and $rho_n$ belongs to the algorithm.
A large $kappa(A)$ cannot be repaired by any elimination, while a large $rho_n$ is a defect of the pivoting strategy and can be reduced by exchanging rows.
The Cholesky factorization of a symmetric positive definite matrix needs no pivoting and has no growth factor beyond the size of the entries of $A$; the Householder QR factorization has a backward error of the form $||Delta A||_2 <= c u ||A||_2$ with $c$ independent of $kappa_2(A)$, because orthogonal transformations preserve the $2$-norm.

When the backward error is small but the condition number is large, the computed solution can still be improved by removing the rounding error of the factorization.

#proposition(name: "Iterative Refinement")[
  Let $hat(x)$ be an approximate solution, and let $hat(L) hat(U) = P A$ be the computed factorization.
  *Iterative refinement* repeats the steps
  #eq[$
    r = b - A hat(x), quad P A d = r "solved with" hat(L), hat(U), quad hat(x) <- hat(x) + d.
  $] <eq:iterative-refinement>
  If the residual $r$ is computed with relative accuracy $w$ and $kappa(A) w < 1$, then one step reduces the relative error of $hat(x)$ to $O(kappa(A) w)$.
  In particular, with an extended-precision residual one or two steps recover accuracy to working precision whenever $kappa(A) u < 1$.
] <prop:iterative-refinement>

#proof[
  Let $e = x - hat(x)$ be the current error and $hat(r)$ the computed residual, so that $hat(r) = r + eta$ with $||eta|| <= w ||b||$.
  The correction solves $A d = hat(r)$ up to the backward error of the triangular solves, so
  $
    x - (hat(x) + d) = e - A^(-1) hat(r) = e - A^(-1)(b - A hat(x) + eta) = -A^(-1) eta.
  $
  Hence $||x - (hat(x) + d)|| <= ||A^(-1)|| w ||b|| <= kappa(A) w ||x||$ by the definition of the condition number and $b = A x$.
  If $w = u^2$ (extended precision residual) and $kappa(A) u < 1$, the new error is of order $kappa(A) u^2 < u$, so one more step reaches the working precision.
]

The algorithm of iterative refinement is therefore:
1. factor $P A = L U$ once, in working precision;
2. compute the residual $r = b - A hat(x)$ in higher precision;
3. solve $L U d = P r$ with the existing factors;
4. replace $hat(x)$ by $hat(x) + d$ and stop when $d$ is below the required tolerance.

#example(name: "Hilbert systems in finite precision")[
  Let $H_n$ be the Hilbert matrix of *Condition Number and Ill-Conditioned Problems* and let $b = H_n (1, dots.c, 1)^"T"$, so that the exact solution is $x = (1, dots.c, 1)^"T"$.
  For $n = 5$, $kappa_2(H_5) approx 4.8 times 10^5$ and $kappa_2(H_5) u approx 5 times 10^(-11)$, so a backward stable solver can be expected to lose about ten digits; the computed solution has a forward error of order $10^(-11)$ and a residual of order $u$.
  For $n = 10$, $kappa_2(H_(10)) approx 1.6 times 10^13$ and $kappa_2(H_(10)) u approx 1.8 times 10^(-3)$, so only about three digits are guaranteed and the forward error is of order $10^(-3)$, while the residual is still of order $u$.
  For $n = 12$, $kappa_2(H_(12)) approx 1.6 times 10^16$ and $kappa_2(H_(12)) u > 1$, so no digit can be guaranteed at all.

  Iterative refinement with a double-precision residual cannot improve the error, because the residual itself is computed with relative error $u$ and @eq:iterative-refinement then gives $O(kappa u)$ again.
  With an extended-precision residual, refinement recovers accuracy to working precision for $n = 5$ and $n = 10$ (both satisfy $kappa u < 1$), but fails for $n = 12$ (where $kappa u > 1$).
] <ex:hilbert-direct-solve>

#caution[
  Iterative refinement corrects the rounding error of the factorization; it cannot repair an ill-conditioned problem.
  When $kappa(A) u >= 1$, no algorithm in working precision can guarantee a correct digit, and the only remedies are to reformulate the model, to rescale the unknowns, or to regularize the system, as in *Condition Number and Ill-Conditioned Problems*.
]

#note(title: "Direct versus iterative methods")[
  The direct methods of this chapter solve a dense $n times n$ system in $O(n^3)$ operations, independently of its conditioning, and they are the method of choice for small and medium-sized dense systems, for multiple right-hand sides, and for the inner linear solves of Newton's method.
  For large sparse systems, where the factorization would create too much fill-in, the iterative methods of the next chapter are used; the factorizations of this chapter reappear there as preconditioners, which reduce the condition number seen by the iteration.
]

== Extension: Orthogonal Factorizations and QR Decomposition // 扩展：正交分解与 QR 分解

LU and Cholesky factorizations use triangular matrices and, for general matrices, rely on pivoting to control growth.
Orthogonal transformations offer a different route: they preserve the $2$-norm and the condition number, so they can zero out entries without amplifying the error.
The resulting factorization is the QR decomposition, and it is the standard tool for least-squares problems.
The material of this section is not part of the textbook chapter on direct methods, but it is needed in the iterative and eigenvalue chapters that follow.

=== Gram–Schmidt Orthogonalization // Gram–Schmidt 正交化

An orthogonal matrix $Q$ satisfies $Q^"T" Q = I$, and it preserves the Euclidean inner product and norm: $||Q x||_2 = ||x||_2$ and $||Q A||_2 = ||A||_2$, hence also $kappa_2(Q A) = kappa_2(A)$.
These are the algebraic properties of orthogonal matrices recorded in *Algèbre Linéaire*; their numerical consequence is that orthogonal transformations never increase the $2$-norm of the error.

#definition(name: "QR Factorization")[
  Let $A in bb(R)^(m times n)$ with $m >= n$.
  A factorization
  #eq[$
    A = Q R, quad Q in bb(R)^(m times m) "orthogonal", quad R = mat(R_1; 0) in bb(R)^(m times n),
  $] <eq:qr-factorization>
  with $R_1$ upper triangular is called a *QR factorization* of $A$.
  The *thin* form is $A = Q_1 R_1$ with $Q_1 in bb(R)^(m times n)$ having orthonormal columns and $R_1 in bb(R)^(n times n)$ upper triangular.
] <def:qr-factorization>

#theorem(name: "Existence and Uniqueness of the QR Factorization")[
  Let $A in bb(R)^(m times n)$ have full column rank.
  Then $A$ has a unique thin QR factorization $A = Q_1 R_1$ with $R_1$ having positive diagonal entries.
] <thm:qr-existence>

#proof[
  The Gram–Schmidt process of *Algèbre Linéaire*, applied to the columns $a_1, dots.c, a_n$ of $A$, produces orthonormal columns $q_1, dots.c, q_n$ and upper triangular coefficients $r_(i j)$ with $a_j = sum_(i <= j) r_(i j) q_i$, and $r_(j j) = ||a_j - sum_(i < j) r_(i j) q_i||_2 > 0$ because the columns are linearly independent.
  This is the thin factorization.

  For uniqueness, $A^"T" A = R_1^"T" Q_1^"T" Q_1 R_1 = R_1^"T" R_1$.
  Since $A^"T" A$ is symmetric positive definite, its Cholesky factorization is unique by #link(<thm:cholesky-existence>)[*Existence and Uniqueness of the Cholesky Factorization*], and $R_1$ is the transpose of the Cholesky factor; the positive diagonal fixes the sign, so $R_1$ and $Q_1 = A R_1^(-1)$ are unique.
]

The proof is constructive but numerically naive.
The classical Gram–Schmidt (CGS) process computes the coefficients against the original column, while the modified Gram–Schmidt (MGS) process subtracts each component as soon as it is computed:
#eq[$
  v = a_j, quad r_(i j) = q_i^"T" v, quad v = v - r_(i j) q_i quad (i = 1, dots.c, j - 1), quad r_(j j) = ||v||_2, quad q_j = v / r_(j j).
$] <eq:mgs>

The two processes are equivalent in exact arithmetic, but MGS loses orthogonality at a rate proportional to $u kappa_2(A)$, whereas CGS loses it at a rate proportional to $u kappa_2(A)^2$.
When $A$ is ill-conditioned, a second pass of orthogonalization against the computed columns restores orthogonality to machine precision; this is called reorthogonalization and is cheap compared with the original factorization.

#example(name: "Gram–Schmidt QR of a $3 times 2$ matrix")[
  Let
  $
    A = mat(1, 1; 1, 0; 0, 1).
  $
  The columns are $a_1 = (1, 1, 0)^"T"$ and $a_2 = (1, 0, 1)^"T"$.
  The Gram–Schmidt process gives
  $
    q_1 = 1/sqrt(2) (1, 1, 0)^"T", quad r_(11) = sqrt(2), quad r_(12) = q_1^"T" a_2 = 1/sqrt(2),
  $
  and
  $
    v_2 = a_2 - r_(12) q_1 = (1/2, -1/2, 1)^"T", quad r_(22) = sqrt(6)/2, quad q_2 = 1/sqrt(6) (1, -1, 2)^"T".
  $
  Hence
  $
    Q_1 = mat(1/sqrt(2), 1/sqrt(6); 1/sqrt(2), -1/sqrt(6); 0, 2/sqrt(6)), quad
    R_1 = mat(sqrt(2), 1/sqrt(2); 0, sqrt(6)/2), quad Q_1 R_1 = A.
  $
] <ex:qr-gram-schmidt>

=== Householder and Givens Transformations // Householder 与 Givens 变换

Householder reflections produce the same factorization without forming $Q_1$ column by column.

#definition(name: "Householder Reflector")[
  For a nonzero vector $v in bb(R)^m$, the *Householder reflector* associated with $v$ is
  #eq[$
    H = I - 2 (v v^"T")/(v^"T" v).
  $] <eq:householder-matrix>
  It is symmetric and orthogonal, and it reflects every vector across the hyperplane $v^perp$.
] <def:householder-reflector>

To zero the entries below a given position in a column $x$, one chooses $v = x + sigma ||x||_2 e_1$, where $sigma = "sign"(x_1)$ (or $sigma = 1$ if $x_1 = 0$); then $H x = -sigma ||x||_2 e_1$.
The choice of sign avoids cancellation in forming $v$.

Applying Householder reflectors successively to the columns of $A$ gives the upper triangular $R$, and the product of the reflectors is $Q^"T"$; the reflectors are stored as the vectors $v$ together with their norms, so $Q$ is never formed explicitly.
The cost for a square matrix is about $4 n^3 slash 3$ operations, roughly twice that of an LU factorization.

#definition(name: "Givens Rotation")[
  A *Givens rotation* in the $(i, j)$ plane is the orthogonal matrix $G$ equal to the identity except for the $2 times 2$ block
  #eq[$
    mat(c, s; -s, c), quad c^2 + s^2 = 1,
  $] <eq:givens-rotation>
  in rows and columns $i, j$.
  It is chosen so that it zeros a prescribed entry: applied to $(a_(i i), a_(j i))^"T"$, it produces $(r, 0)^"T"$ with $r = sqrt(a_(i i)^2 + a_(j i)^2)$.
] <def:givens-rotation>

A Givens rotation changes only two rows, so it costs $O(n)$ operations and is ideal for sparse or banded matrices, where a Householder reflector would touch many entries; for dense matrices the $O(n^3)$ total cost has a larger constant than Householder, and Householder is preferred.

#figure(
  image("img/householder-reflection.svg", width: 72%),
  caption: [A Householder reflection in the plane. The vector $x$ is reflected across the hyperplane $v^perp$ onto the line spanned by $e_1$, with $H x = plus.minus ||x||_2 e_1$; the reflection preserves the length, $||H x||_2 = ||x||_2$, and its matrix is $H = I - 2 v v^"T" slash (v^"T" v)$.],
) <fig:householder-reflection>

=== QR Least Squares and Conditioning // QR 最小二乘与条件数

The main application of the QR factorization is the linear least-squares problem.

#proposition(name: "Least Squares by QR Factorization")[
  Let $A in bb(R)^(m times n)$ have full column rank, $m >= n$, and let $A = Q_1 R_1$ be its thin QR factorization, completed to an orthogonal matrix $Q = [Q_1 space Q_2]$ with $Q_2 in bb(R)^(m times (m - n))$.
  Then the minimizer of $||A x - b||_2$ over $x in bb(R)^n$ is the solution of the triangular system
  $
    R_1 x = Q_1^"T" b,
  $
  and the residual satisfies
  $
    ||A x - b||_2^2 = ||Q_2^"T" b||_2^2.
  $
] <prop:qr-least-squares>

#proof[
  Since $Q = [Q_1 space Q_2]$ is orthogonal,
  $
    ||A x - b||_2^2 = ||Q^"T" (A x - b)||_2^2 = ||mat(R_1 x - Q_1^"T" b; -Q_2^"T" b)||_2^2 = ||R_1 x - Q_1^"T" b||_2^2 + ||Q_2^"T" b||_2^2.
  $
  The second term does not depend on $x$, and $R_1$ is invertible, so the first term is minimized, and vanishes, exactly when $R_1 x = Q_1^"T" b$.
]

#corollary(name: "Conditioning of the QR Factorization")[
  Under the hypotheses of #link(<thm:qr-existence>)[*Existence and Uniqueness of the QR Factorization*],
  $
    kappa_2(R_1) = kappa_2(A).
  $
  In particular, the triangular solve in #link(<prop:qr-least-squares>)[*Least Squares by QR Factorization*] faces the condition number of $A$ itself, not its square.
] <cor:qr-condition-number>

#proof[
  Orthogonal transformations preserve the singular values and the $2$-norm, so $||Q_1 R_1||_2 = ||R_1||_2$ and the singular values of $R_1$ coincide with those of $A$.
]

This is the numerical reason for preferring QR to the normal equations.
By #link(<prop:normal-equation-conditioning>)[*Conditioning of the Normal Equations*], forming $A^"T" A$ squares the condition number; QR works with $R_1$, whose condition number equals that of $A$, and its backward error does not involve $kappa_2(A)$ at all.
The least-squares problem of *Discrete Least-Squares Fitting* can therefore be solved stably by QR, and the remedy announced there is now explicit.

#example(name: "Least squares by QR")[
  With $A$ as in the previous example and $b = (1, 1, 1)^"T"$, minimize $||A x - b||_2$.
  From the factorization,
  $
    Q_1^"T" b = mat(sqrt(2); sqrt(6)/3),
  $
  and the triangular system $R_1 x = Q_1^"T" b$ gives $x_2 = 2 slash 3$ and $x_1 = 2 slash 3$.
  The normal equations $A^"T" A x = A^"T" b$ give the same solution, since
  $
    A^"T" A = mat(2, 1; 1, 2), quad A^"T" b = mat(2; 2),
  $
  and the residual is $||A x - b||_2 = 1 slash sqrt(3)$.
  The advantage of QR appears not in this well-conditioned example but in the conditioning: $kappa_2(A^"T" A) = kappa_2(A)^2$ while $kappa_2(R_1) = kappa_2(A)$.
] <ex:qr-least-squares>

= Iterative Methods for Linear Systems // 线性方程组迭代法

#counter(math.equation).update(0)

Chapter 7 solved $A x = b$ by factoring $A$ once.
For a dense matrix the cost is $O(n^3)$ operations and $O(n^2)$ storage, and for a sparse matrix the factorization may fill in most of the zeros.
When $n$ is large and $A$ is sparse, the alternative is to generate a sequence of approximations that converges to $x$, using only matrix-vector products with $A$.
Each step then costs $O(n^2)$ operations for a dense matrix and $O("nnz")$ for a sparse one, where $"nnz"$ is the number of nonzero entries, and no factorization is stored.

== Introduction // 引论

The linear system $A x = b$ is the same algebraic object as in Chapter 7, but the computational question changes.
A direct method ignores the structure of the matrix beyond the order of its entries and reaches the answer in finitely many operations.
An iterative method trades exact termination for cheap steps and low storage: it starts from an initial guess $x^((0))$ and constructs $x^((1)), x^((2)), dots.c$ such that $x^((k)) -> x$.

This trade is useful when $n$ is very large and $A$ is sparse.
Forming a dense LU factorization would destroy sparsity by fill-in, while matrix-vector products with the original sparse matrix remain cheap.
The cost of one iteration is then proportional to the number of nonzero entries rather than to $n^3$.

The chapter is organized as follows:
- *stationary iterative methods* are built from a splitting $A = M - N$ and use the same iteration matrix at every step: Jacobi, Gauss–Seidel and SOR;
- *convergence analysis* studies when the iteration matrix has spectral radius below one, gives computable sufficient conditions and error estimates, and treats the optimal relaxation parameter of SOR;
- *Krylov subspace methods* are an extension beyond the textbook's stationary framework: the conjugate gradient method, Arnoldi/GMRES and preconditioning.

One warning on terminology: the *iterative refinement* of #link(<prop:iterative-refinement>)[*Iterative Refinement*] is not an iterative method in the sense of this chapter.
Refinement assumes that a direct factorization of $A$ has already been computed, and its iterations remove the rounding error of that factorization.
The methods below start from an initial guess and converge to the solution without forming a factorization.

== Stationary Iterative Methods // 定常迭代法

=== General Splitting and Iteration Matrix // 一般分裂与迭代矩阵

The general construction is a splitting of the matrix.

#definition(name: "Stationary Iteration")[
  Let $A = M - N$ with $M in bb(R)^(n times n)$ nonsingular.
  The *stationary iteration* associated with the splitting is
  #eq[$
    x^((k+1)) = B x^((k)) + f, quad B = M^(-1) N, quad f = M^(-1) b.
  $] <eq:stationary-iteration>
  The matrix $B$ is the *iteration matrix* of the method.
] <def:stationary-iteration>

The exact solution satisfies $x = B x + f$, because $M x - N x = A x = b$.
Subtracting this identity from the iteration gives the error equation
#eq[$
  e^((k)) = x^((k)) - x = B^k e^((0)), quad e^((0)) = x^((0)) - x.
$] <eq:iteration-error>

Everything about the convergence of the method is contained in the powers of $B$.
The choice of the splitting determines both the cost of one step and the size of the spectral radius of $B$.

#example(name: "A general iterative method")[
  For the system
  $
    8 x_1 - x_2 + x_3 = 1, quad 2 x_1 + 10 x_2 - x_3 = 4, quad x_1 + x_2 - 5 x_3 = 3,
  $
  solving each equation for its diagonal unknown gives the iteration
  $
    x_1^((k+1)) = (1 + x_2^((k)) - x_3^((k)))/8, quad
    x_2^((k+1)) = (4 - 2 x_1^((k)) + x_3^((k)))/10, quad
    x_3^((k+1)) = (x_1^((k)) + x_2^((k)) - 3)/5.
  $
  Starting from $x^((0)) = 0$ gives $x^((1)) = (0.125, 0.4, -0.6)^"T"$ and $x^((2)) = (0.25, 0.315, -0.495)^"T"$, approaching the exact solution $x approx (0.224939, 0.305623, -0.493888)^"T"$.
  This is the Jacobi method defined below, written as a general iterative formula before the matrix notation is introduced.
] <ex:general-iteration>

=== Jacobi Method // Jacobi 迭代法

A concrete splitting starts from the diagonal, the strict lower part and the strict upper part of $A$.
Write
$
  A = D - L - U,
$
where $D = "diag"(a_(11), dots.c, a_(n n))$ collects the diagonal, $L$ is the strictly lower triangular part of $-A$ (so $L_(i j) = -a_(i j)$ for $i > j$ and zero otherwise), and $U$ is the strictly upper triangular part of $-A$ (so $U_(i j) = -a_(i j)$ for $i < j$ and zero otherwise).
Then $A x = b$ reads $D x = (L + U) x + b$.

#definition(name: "Jacobi Method")[
  Assume $a_(i i) != 0$ for all $i$.
  The *Jacobi method* takes $M = D$ and $N = L + U$:
  #eq[$
    x_i^((k+1)) = (b_i - sum_(j != i) a_(i j) x_j^((k)))/(a_(i i)), quad i = 1, dots.c, n,
  $] <eq:jacobi-component>
  or, in matrix form,
  #eq[$
    x^((k+1)) = B_J x^((k)) + D^(-1) b, quad B_J = D^(-1)(L + U) = I - D^(-1) A.
  $] <eq:jacobi-matrix>
] <def:jacobi-method>

The Jacobi update uses only values from the previous sweep, so all $n$ components can be computed independently; this makes it the natural choice on a parallel computer.
Its iteration matrix is formed explicitly once, and each step is a matrix-vector product with $B_J$.

=== Gauss–Seidel Method // Gauss–Seidel 迭代法

The Gauss–Seidel method uses the newest available components within the same sweep.

#definition(name: "Gauss–Seidel Method")[
  With the same splitting $A = D - L - U$, the *Gauss–Seidel method* takes $M = D - L$ and $N = U$:
  #eq[$
    x_i^((k+1)) = (b_i - sum_(j < i) a_(i j) x_j^((k+1)) - sum_(j > i) a_(i j) x_j^((k)))/(a_(i i)), quad i = 1, dots.c, n,
  $] <eq:gs-component>
  or
  #eq[$
    x^((k+1)) = B_("GS") x^((k)) + (D - L)^(-1) b, quad B_("GS") = (D - L)^(-1) U.
  $] <eq:gs-matrix>
] <def:gauss-seidel-method>

Each iteration of either Jacobi or Gauss–Seidel costs $O(n^2)$ operations for a dense matrix and $O("nnz")$ for a sparse one.
Gauss–Seidel can overwrite the old vector in place; Jacobi needs both the old and the new vector and is therefore more memory-intensive, but its components can be computed in parallel.
Gauss–Seidel in its natural ordering is sequential; for matrices with a bipartite graph, such as tridiagonal matrices, a red-black ordering restores parallelism.

For tridiagonal matrices the two methods are related in a precise way.

#theorem(name: "Gauss–Seidel and Jacobi on Tridiagonal Matrices")[
  Let $A = D - L - U$ be tridiagonal with all $a_(i i) != 0$.
  Then
  $
    rho(B_("GS")) = rho(B_J)^2.
  $
  In particular, Gauss–Seidel converges if and only if Jacobi converges, and when both converge each Gauss–Seidel step squares the asymptotic error factor.
] <thm:gs-jacobi-rate>

#proof[
  Permute the indices into odd and even positions.
  Because $A$ is tridiagonal, every nonzero off-diagonal entry connects an odd index to an even one, so the matrix has the block form
  $
    A = mat(D_1, -C; -B, D_2)
  $
  with $D_1, D_2$ diagonal and $B, C$ rectangular.
  With $D = "diag"(D_1, D_2)$, $L = mat(0, 0; B, 0)$ and $U = mat(0, C; 0, 0)$, the iteration matrices are
  $
    B_J = mat(0, D_1^(-1) C; D_2^(-1) B, 0), quad
    B_("GS") = (D - L)^(-1) U = mat(0, D_1^(-1) C; 0, D_2^(-1) B D_1^(-1) C).
  $
  Thus the nonzero eigenvalues of $B_("GS")$ are those of $D_2^(-1) B D_1^(-1) C$, while
  $
    B_J^2 = mat(D_1^(-1) C D_2^(-1) B, 0; 0, D_2^(-1) B D_1^(-1) C)
  $
  has the same nonzero eigenvalues, together with those of $D_1^(-1) C D_2^(-1) B$, which coincide with them.
  Hence $rho(B_("GS")) = rho(B_J^2) = rho(B_J)^2$.
]

#example(name: "Jacobi and Gauss–Seidel on a $3 times 3$ tridiagonal system")[
  Let
  $
    A = mat(4, 1, 0; 1, 4, 1; 0, 1, 4).
  $
  With $D = 4 I$, the Jacobi matrix is $B_J = mat(0, -1/4, 0; -1/4, 0, -1/4; 0, -1/4, 0)$, whose eigenvalues are $0$ and $plus.minus sqrt(2) slash 4$, so $rho(B_J) = sqrt(2) slash 4 approx 0.3536$.
  By #link(<thm:gs-jacobi-rate>)[*Gauss–Seidel and Jacobi on Tridiagonal Matrices*], $rho(B_("GS")) = rho(B_J)^2 = 1 slash 8 = 0.125$.
  The exact solution of $A x = (1, 1, 1)^"T"$ is $x = (3 slash 14, 1 slash 7, 3 slash 14)^"T" approx (0.2143, 0.1429, 0.2143)^"T"$.
  Jacobi reduces the error by a factor of about $0.354$ per step, Gauss–Seidel by $0.125$; both converge, and Gauss–Seidel is about twice as fast in iterations.
] <ex:jacobi-gs-comparison>

=== Successive Over-Relaxation // 逐次超松弛法

Gauss–Seidel replaces $x_i^((k))$ by the value computed from the latest sweep.
The replacement can be tempered or amplified by a parameter, and a suitable amplification accelerates the convergence substantially.

#definition(name: "Successive Over-Relaxation")[
  Let $omega in bb(R)$ be the *relaxation parameter*.
  The *successive over-relaxation* (SOR) method sets
  #eq[$
    x_i^((k+1)) = x_i^((k)) + omega (b_i - sum_(j < i) a_(i j) x_j^((k+1)) - sum_(j >= i) a_(i j) x_j^((k)))/(a_(i i)), quad i = 1, dots.c, n,
  $] <eq:sor-component>
  or, in matrix form,
  #eq[$
    (D - omega L) x^((k+1)) = [(1 - omega) D + omega U] x^((k)) + omega b,
  $] <eq:sor-matrix>
  with iteration matrix
  $
    B_omega = (D - omega L)^(-1) [(1 - omega) D + omega U].
  $
] <def:sor-method>

For $omega = 1$ the method is Gauss–Seidel.
Values $0 < omega < 1$ are *under-relaxation*, which is occasionally useful for matrices that are not diagonally dominant; values $1 < omega < 2$ are *over-relaxation*, which is the useful range for the matrices of practice.
The iteration is consistent for every $omega$, because $(D - omega L) - [(1 - omega) D + omega U] = A$.

#tex-table(
  ("Method", [$M$], [$B$], "Cost per step", "Converges when"),
  ("Jacobi", [$D$], [$D^(-1)(L+U)$], [$O(n^2)$ or $O("nnz")$], [$rho(B_J) < 1$]),
  ("Gauss–Seidel", [$D - L$], [$(D-L)^(-1)U$], [$O(n^2)$ or $O("nnz")$], [$rho(B_("GS")) < 1$]),
  ("SOR", [$(D - omega L) slash omega$], [$(D - omega L)^(-1)((1-omega)D + omega U)$], [$O(n^2)$ or $O("nnz")$], [$rho(B_omega) < 1$]),
)

== Convergence Analysis // 收敛性分析

=== Basic Convergence Theorem and Error Bounds // 基本收敛定理与误差估计

The error equation @eq:iteration-error reduces convergence to the behaviour of powers of $B$.
The extreme cases are already settled in *Matrix Preliminaries*: convergence of a matrix sequence is equivalent to convergence in any matrix norm (#link(<prop:matrix-sequence-norm>)[*Matrix Sequence Convergence in Norms*]), and $B^k -> O$ if and only if $rho(B) < 1$ (#link(<prop:spectral-radius-properties>)[*Properties of the Spectral Radius*]).

#theorem(name: "Convergence of a Stationary Iteration")[
  The stationary iteration @eq:stationary-iteration converges for every initial value $x^((0))$ if and only if
  $
    rho(B) < 1,
  $
  where $rho$ is the spectral radius of #link(<def:spectral-radius>)[*Spectral Radius*].
] <thm:stationary-iteration-convergence>

#proof[
  Assume $rho(B) < 1$.
  By #link(<prop:spectral-radius-properties>)[*Properties of the Spectral Radius*], $B^k -> O$ entrywise, hence $||B^k|| -> 0$ in every matrix norm by #link(<prop:matrix-sequence-norm>)[*Matrix Sequence Convergence in Norms*].
  Then @eq:iteration-error gives
  $
    ||e^((k))|| = ||B^k e^((0))|| <= ||B^k|| ||e^((0))|| -> 0,
  $
  so $x^((k)) -> x$ for every $x^((0))$.

  Conversely, suppose the iteration converges for every initial value.
  Taking $e^((0))$ to be each standard basis vector shows that every column of $B^k$ tends to zero, so $B^k -> O$.
  By #link(<prop:spectral-radius-properties>)[*Properties of the Spectral Radius*], $rho(B) < 1$.
]

In practice one rarely computes the spectral radius to decide convergence; a norm estimate is enough.

#corollary(name: "Norm Criterion for Convergence")[
  If there is an induced norm with $||B|| < 1$, then the stationary iteration converges for every initial value.
] <cor:norm-convergence-criterion>

#proof[
  By #link(<thm:spectral-radius-norm>)[*Spectral Radius and Norms*], $rho(B) <= ||B|| < 1$, and #link(<thm:stationary-iteration-convergence>)[*Convergence of a Stationary Iteration*] applies.
]

When the iteration converges, its speed is governed by the spectral radius as well.

#proposition(name: "Average Convergence Rate")[
  Let $B$ be the iteration matrix of a convergent stationary iteration.
  Then in every matrix norm,
  $
    lim_(k -> oo) ||B^k||^(1 slash k) = rho(B),
  $
  and for every initial value the error satisfies $lim sup_(k -> oo) ||e^((k))||^(1 slash k) <= rho(B)$, with equality for generic initial values whose component in the leading eigenspace does not vanish.
  The *average convergence rate* is
  $
    R(B) = -ln rho(B).
  $
  The number of correct decimal digits gained per iteration is asymptotically $-log_10 rho(B)$.
] <prop:convergence-rate>

#proof[
  For every $epsilon > 0$, #link(<thm:spectral-radius-norm>)[*Spectral Radius and Norms*] gives an induced norm with $||B|| <= rho(B) + epsilon$, hence $||B^k||^(1 slash k) <= rho(B) + epsilon$.
  On the other hand $rho(B)^k = rho(B^k) <= ||B^k||$, so $lim inf ||B^k||^(1 slash k) >= rho(B)$.
  Letting $epsilon -> 0$ gives the limit for the matrix norm, and @eq:iteration-error gives the statement for $e^((k))$: the limsup is at most the limit, with equality when $e^((0))$ has a nonzero component in an eigenspace of an eigenvalue of modulus $rho(B)$.
  The digit count is #link(<prop:digits-per-step>)[*Digits Gained per Step*] with $p = 1$ and $C = rho(B)$.
]

#proposition(name: "Iterations for a Given Accuracy")[
  To reduce the error by a factor $10^(-d)$ in a stationary iteration with spectral radius $rho(B) < 1$, about
  $
    k >= (d)/(-log_10 rho(B))
  $
  iterations are needed.
] <prop:iterations-for-digits>

#proof[
  By @eq:iteration-error the error decreases asymptotically by the factor $rho(B)$ per step; requiring $rho(B)^k <= 10^(-d)$ and taking logarithms gives the bound.
]

A computable norm bound turns convergence into explicit error estimates and a stopping rule.

#proposition(name: "Error Bounds under a Contractive Iteration Matrix")[
  Let $||B|| = q < 1$ in some matrix norm, and let $x^*$ be the exact solution and $e^((k)) = x^((k)) - x^*$.
  Then for every $k >= 0$,
  #eq[$
    ||e^((k))|| <= q^k ||e^((0))||, quad
    ||e^((k))|| <= (q)/(1 - q) ||x^((k)) - x^((k-1))|| quad (k >= 1), quad
    ||e^((k))|| <= (q^k)/(1 - q) ||x^((1)) - x^((0))||.
  $] <eq:contraction-error-bounds>
  In particular, to guarantee $||e^((k))|| <= "tol"$ it suffices that $||x^((k)) - x^((k-1))|| <= "tol" (1 - q) slash q$.
] <prop:contraction-error-bounds>

#proof[
  From @eq:iteration-error, $||e^((k))|| = ||B^k e^((0))|| <= q^k ||e^((0))||$.
  Since $x^* - x^((k)) = sum_(j=0)^oo B^j (x^((k+1)) - x^((k)))$ and $||B|| = q < 1$, the geometric series gives $||e^((k))|| <= ||x^((k+1)) - x^((k))|| slash (1 - q)$.
  Also $x^((k+1)) - x^((k)) = B (x^((k)) - x^((k-1)))$ for $k >= 1$, so $||x^((k+1)) - x^((k))|| <= q ||x^((k)) - x^((k-1))||$, which gives the second bound.
  Iterating the increment relation gives $||x^((k+1)) - x^((k))|| <= q^k ||x^((1)) - x^((0))||$, which gives the third bound.
]

#caution[
  A small residual $||b - A x^((k))||$ does not by itself certify a small error.
  Since $A(x - x^((k))) = r^((k))$, we have $||x - x^((k))|| <= ||A^(-1)|| ||r^((k))||$, and the relative error is bounded by $kappa(A)$ times the relative residual.
  When $kappa(A)$ is large, the residual can be tiny while the error is not, exactly as in #link(<thm:fundamental-inequality>)[*The Fundamental Inequality*].
  A stopping rule should therefore combine the contraction bound @eq:contraction-error-bounds with a residual check or with a tolerance related to $u$.
]

#example(name: "Iteration matrices of two $2 times 2$ systems")[
  For $A_1 = mat(4, 1; 1, 3)$ and $M = D = "diag"(4, 3)$,
  $
    B_1 = D^(-1)(L + U) = mat(0, -1/4; -1/3, 0), quad rho(B_1) = 1/sqrt(12) approx 0.2887,
  $
  so the iteration converges; the average rate is $-ln(0.2887) approx 1.24$ and the number of digits gained per step is $-log_10(0.2887) approx 0.54$.
  For $A_2 = mat(1, 2; 2, 1)$ the same construction gives
  $
    B_2 = mat(0, -2; -2, 0), quad rho(B_2) = 2 > 1,
  $
  so the iteration diverges for almost every initial value, although $A_2$ is nonsingular.
] <ex:iteration-matrix>

=== Convergence of Jacobi and Gauss–Seidel // Jacobi 与 Gauss–Seidel 的收敛性

The exact criterion $rho(B) < 1$ requires the spectrum.
The conditions below replace it by matrix properties that can be checked from the entries.
The matrix classes and the nonsingularity result used here are in *Matrix Classes*: #link(<def:diagonal-dominance>)[*Diagonal Dominance*], #link(<def:irreducible-matrix>)[*Irreducibility*] and #link(<thm:dd-nonsingular>)[*Nonsingularity under Diagonal Dominance*].

#theorem(name: "Strict Diagonal Dominance Implies Convergence")[
  If $A$ is strictly diagonally dominant, then the Jacobi and Gauss–Seidel methods converge for every initial value.
] <thm:sdd-convergence>

#proof[
  *Jacobi.*
  The entries of $B_J$ are $(B_J)_(i j) = -a_(i j) slash a_(i i)$ for $j != i$ and zero on the diagonal, so
  $
    ||B_J||_oo = max_i sum_(j != i) (abs(a_(i j)))/(abs(a_(i i))) < 1,
  $
  and #link(<cor:norm-convergence-criterion>)[*Norm Criterion for Convergence*] gives convergence.

  *Gauss–Seidel.*
  Suppose $B_("GS") x = lambda x$ with $x != 0$ and $abs(lambda) >= 1$.
  From $U x = lambda (D - L) x$, in components
  $
    -sum_(j > i) a_(i j) x_j = lambda (a_(i i) x_i + sum_(j < i) a_(i j) x_j), quad i = 1, dots.c, n.
  $
  Choose $k$ with $abs(x_k) = max_i abs(x_i) > 0$.
  Taking absolute values in the $k$-th equation and dividing by $abs(lambda) abs(x_k)$ gives
  $
    abs(a_(k k)) <= (1)/(abs(lambda)) sum_(j > k) abs(a_(k j)) + sum_(j < k) abs(a_(k j)) <= sum_(j != k) abs(a_(k j)),
  $
  contradicting strict diagonal dominance.
  Hence every eigenvalue satisfies $abs(lambda) < 1$.
]

#theorem(name: "Irreducible Diagonal Dominance Implies Convergence")[
  If $A$ is irreducibly diagonally dominant, then the Jacobi and Gauss–Seidel methods converge for every initial value.
] <thm:idd-convergence>

#proof[
  *Jacobi.*
  The matrix $abs(B_J)$ is nonnegative and irreducible because $A$ is irreducible; its row sums are at most one, with strict inequality in the row where $A$ is strictly dominant.
  By #link(<lem:irreducible-nonnegative-rho>)[*Irreducible Nonnegative Matrix with Row Sums at Most One*], $rho(abs(B_J)) < 1$, and $rho(B_J) <= rho(abs(B_J)) < 1$.

  *Gauss–Seidel.*
  The maximum-modulus argument of the proof of #link(<thm:sdd-convergence>)[*Strict Diagonal Dominance Implies Convergence*] gives $abs(lambda) <= 1$ for every eigenvalue of $B_("GS")$.
  If $abs(lambda) = 1$, equality must hold in that argument at the index of maximal modulus, and the equality propagates along the nonzero off-diagonal entries: all reached components have the same modulus, and each reached row is weakly dominant with equality.
  If $abs(lambda) > 1$ were possible, every reached row would have no entry above the diagonal; irreducibility then forces the matrix to be diagonal, and convergence is immediate.
  For $abs(lambda) = 1$, irreducibility carries the equality to the strictly dominant row, contradicting the strict inequality.
  Hence $rho(B_("GS")) < 1$.
]

Symmetric positive definite matrices satisfy a different condition.

#theorem(name: "Gauss–Seidel Converges for Symmetric Positive Definite Matrices")[
  Let $A$ be symmetric positive definite.
  Then the Gauss–Seidel method converges for every initial value.
] <thm:spd-gs-convergence>

#proof[
  Since $A$ is symmetric, $U = L^"T"$.
  Let $B_("GS") x = lambda x$ with $x != 0$, so $U x = lambda (D - L) x$.
  Taking the inner product with $x$ and writing $d = x^"T" D x > 0$, $c = x^"T" L x$ and $a = x^"T" A x = d - 2 c > 0$, we obtain
  $
    c = lambda (d - c).
  $
  Since $d - c = (d + a) slash 2 > 0$, this gives $lambda = c slash (d - c) = (d - a) slash (d + a)$, and therefore $abs(lambda) < 1$.
]

Positive definiteness does not imply convergence of Jacobi, and the exact condition is again a definiteness condition.

#proposition(name: "Jacobi for Symmetric Positive Definite Matrices")[
  Let $A$ be symmetric positive definite.
  Then the Jacobi method converges if and only if $2 D - A$ is positive definite.
] <prop:jacobi-spd-condition>

#proof[
  $B_J = I - D^(-1) A$ is similar to $I - D^(-1 slash 2) A D^(-1 slash 2)$, which is symmetric.
  Its eigenvalues are $1 - mu_i$, where $mu_i$ are the eigenvalues of $D^(-1 slash 2) A D^(-1 slash 2)$; these are positive because $A$ is positive definite.
  Hence $rho(B_J) < 1$ if and only if $0 < mu_i < 2$ for every $i$, which is equivalent to $2 D - A$ being positive definite.
]

#example(name: "A symmetric positive definite matrix for which Jacobi diverges")[
  Let
  $
    A = mat(1, 1, 1; 1, 2, 1; 1, 1, 2).
  $
  Its leading principal minors are $1$, $1$ and $1$, so $A$ is symmetric positive definite.
  The Jacobi iteration matrix is
  $
    B_J = mat(0, -1, -1; -1/2, 0, -1/2; -1/2, -1/2, 0),
  $
  whose eigenvalues are $0.5$ and $(-0.5 plus.minus sqrt(4.25)) slash 2 approx 0.7808, -1.2808$; hence $rho(B_J) approx 1.2808 > 1$ and Jacobi diverges.
  The Gauss–Seidel matrix has $rho(B_("GS")) = 0.5 < 1$ and converges, as #link(<thm:spd-gs-convergence>)[*Gauss–Seidel Converges for Symmetric Positive Definite Matrices*] guarantees.
  Positive definiteness alone does not imply convergence of the Jacobi method; the additional condition $2 D - A$ positive definite of #link(<prop:jacobi-spd-condition>)[*Jacobi for Symmetric Positive Definite Matrices*] is needed.
] <ex:spd-jacobi-fails>

The convergence of Jacobi and Gauss–Seidel is not equivalent in general.

#example(name: "Jacobi converges while Gauss–Seidel diverges")[
  Let
  $
    A = mat(1, 2, -2; 1, 1, 1; 2, 2, 1), quad b = mat(1; 1; 1).
  $
  A direct computation gives $rho(B_J) = 0$, so the Jacobi method converges.
  For the Gauss–Seidel matrix the eigenvalues are $0, 2, 2$, hence $rho(B_("GS")) = 2 > 1$ and Gauss–Seidel diverges.
  Thus the tridiagonal identity of #link(<thm:gs-jacobi-rate>)[*Gauss–Seidel and Jacobi on Tridiagonal Matrices*] cannot be extended to general matrices: it is the tridiagonal structure that forces the two spectral radii to be related.
] <ex:jacobi-gs-non-equivalence>

#caution[
  The conditions of this section are sufficient, not necessary.
  A matrix that fails strict or irreducible diagonal dominance can still have $rho(B_J) < 1$ or $rho(B_("GS")) < 1$, and the final test remains the spectral radius criterion of #link(<thm:stationary-iteration-convergence>)[*Convergence of a Stationary Iteration*].
  The sufficient conditions are useful because they can be checked without computing eigenvalues, and because the matrices produced by discretizations of differential equations are usually diagonally dominant.
]

=== Convergence and Optimal Parameter of SOR // SOR 的收敛性与最优松弛因子

The first restriction on the relaxation parameter is necessary for every matrix.

#theorem(name: "Necessary Condition for SOR Convergence")[
  If the SOR method converges, then
  $
    0 < omega < 2.
  $
] <thm:sor-necessary-condition>

#proof[
  The matrix $B_omega$ is the product of $(D - omega L)^(-1)$ and $(1 - omega) D + omega U$.
  The first factor is lower triangular with diagonal entries $1 slash a_(i i)$, and the second is upper triangular with diagonal entries $(1 - omega) a_(i i)$.
  Hence
  $
    "det" B_omega = ((1 - omega)^n "det" D)/("det" D) = (1 - omega)^n.
  $
  If $rho(B_omega) < 1$, then $abs("det" B_omega) = product_i abs(lambda_i) < 1$, so $abs(1 - omega) < 1$, that is $0 < omega < 2$.
]

For symmetric positive definite matrices this condition is also sufficient.

#theorem(name: "Ostrowski–Reich Theorem")[
  Let $A$ be symmetric positive definite.
  Then the SOR method converges for every initial value if and only if $0 < omega < 2$.
] <thm:sor-spd-convergence>

#proof[
  The necessity is #link(<thm:sor-necessary-condition>)[*Necessary Condition for SOR Convergence*].
  Assume $0 < omega < 2$.
  Write the iteration as $M x^((k+1)) = N x^((k)) + b$ with
  $
    M = (D)/(omega) - L, quad N = (1)/(omega) - 1 D + U, quad M - N = A.
  $
  Since $A$ is symmetric, $U = L^"T"$ and $x^"T" L x = (x^"T" D x - x^"T" A x) slash 2$, so
  $
    x^"T" M x = (1/omega - 1/2) x^"T" D x + (1)/(2) x^"T" A x > 0, quad x != 0,
  $
  because $1 slash omega - 1 slash 2 > 0$.
  Thus $M$ is positive definite, and $B_omega = M^(-1) N = I - M^(-1) A$.
  The matrix $M^(-1) A$ is similar to $M^(-1 slash 2) A M^(-1 slash 2)$, so its eigenvalues $mu$ are positive and real.
  For an eigenvector $x$ of $M^(-1) A$,
  $
    mu = (x^"T" A x)/(x^"T" M x) in (0, 2),
  $
  the upper bound following from $2 x^"T" M x - x^"T" A x = (2 slash omega - 1) x^"T" D x > 0$.
  The eigenvalues of $B_omega$ are $1 - mu$, and $0 < mu < 2$ gives $abs(1 - mu) < 1$.
]

For tridiagonal matrices the whole spectrum can be located, and the optimal $omega$ follows.

#theorem(name: "Optimal Relaxation Parameter")[
  Let $A = D - L - U$ be tridiagonal with $rho(B_J) = mu < 1$.
  Then the SOR method converges for every $0 < omega < 2$, and the spectral radius is minimized at
  #eq[$
    omega_("opt") = (2)/(1 + sqrt(1 - mu^2)), quad rho(B_(omega_("opt"))) = omega_("opt") - 1.
  $] <eq:sor-optimal-omega>
] <thm:sor-optimal-omega>

#proof[
  Permute $A$ into the odd-even block form $mat(D_1, -C; -B, D_2)$ as in the proof of #link(<thm:gs-jacobi-rate>)[*Gauss–Seidel and Jacobi on Tridiagonal Matrices*], and let $P = D_1^(-1) C$, $Q = D_2^(-1) B$.
  A direct computation gives
  $
    B_omega = mat((1 - omega) I, omega P; omega(1 - omega) Q, omega^2 Q P + (1 - omega) I).
  $
  For an eigenvector $(x, y)$ with eigenvalue $lambda$, the first block row gives $omega P y = (lambda + omega - 1) x$, and substituting into the second row yields
  $
    (lambda + omega - 1)^2 = lambda omega^2 nu,
  $
  where $nu$ is an eigenvalue of $Q P$; the nonzero eigenvalues of $Q P$ are the squares of those of $B_J$, so $nu = mu_i^2$ for some eigenvalue $mu_i$ of $B_J$.

  For $omega in (0, 2)$ and $mu_i in [0, mu]$, write the relation as a quadratic in $lambda$:
  $
    lambda^2 + [2(omega - 1) - omega^2 mu_i^2] lambda + (omega - 1)^2 = 0.
  $
  Its discriminant is $omega^2 mu_i^2 [omega^2 mu_i^2 - 4(omega - 1)]$.
  When the discriminant is negative the roots are complex conjugate with modulus $omega - 1$ (for $omega > 1$); when it is nonnegative the largest root is decreasing in $omega$ until the discriminant vanishes.
  Hence the minimum of the maximum modulus occurs at the double root, where
  $
    4(omega - 1) = omega^2 mu^2.
  $
  Solving for $omega in (1, 2)$ gives $omega = 2 slash (1 + sqrt(1 - mu^2))$, and the common value of the roots is $lambda = omega - 1$.
]

#example(name: "SOR on a $3 times 3$ tridiagonal system")[
  Let
  $
    A = mat(4, 3, 0; 3, 4, -1; 0, -1, 4), quad b = mat(24; 30; -24),
  $
  whose exact solution is $x = (3, 4, -5)^"T"$.
  The Jacobi matrix has spectral radius $mu = rho(B_J) = sqrt(5 slash 8) approx 0.7906$.
  Formula @eq:sor-optimal-omega gives
  $
    omega_("opt") = (2)/(1 + sqrt(1 - 5 slash 8)) approx 1.2404, quad rho(B_(omega_("opt"))) = omega_("opt") - 1 approx 0.2404.
  $
  Gauss–Seidel corresponds to $omega = 1$ and has $rho(B_("GS")) = mu^2 = 5 slash 8 = 0.625$ by #link(<thm:gs-jacobi-rate>)[*Gauss–Seidel and Jacobi on Tridiagonal Matrices*].
  Thus SOR with the optimal parameter gains about $-log_10(0.2404) approx 0.62$ decimal digits per step, against about $-log_10(0.625) approx 0.20$ for Gauss–Seidel.
] <ex:sor-comparison>

#note(title: "Estimating the optimal relaxation parameter")[
  Formula @eq:sor-optimal-omega assumes a tridiagonal (consistently ordered) matrix and requires $mu = rho(B_J)$.
  For a general sparse matrix the optimal parameter is not known in closed form, and one uses the spectral radius of the Jacobi matrix of a model problem or a few pilot iterations to estimate $mu$.
  The gain is largest when $mu$ is close to one, as happens for discretizations of differential equations, where $omega_("opt")$ approaches $2$ and $rho(B_(omega_("opt")))$ approaches $1$; in that regime the iteration still converges slowly, which is one motivation for the Krylov methods of the next section.
  Choosing $omega$ too large is not merely suboptimal: by #link(<thm:sor-necessary-condition>)[*Necessary Condition for SOR Convergence*] the iteration diverges for $omega >= 2$.
]

#figure(
  image("img/sor-convergence.svg", width: 96%),
  caption: [Left: spectral radius $rho(B_omega)$ as a function of $omega in (0, 2)$ for a consistently ordered tridiagonal matrix with $mu = rho(B_J) = 0.8$; the minimum is attained at $omega_("opt") = 1.25$ with $rho = 0.25$. Right: errors of Jacobi, Gauss–Seidel and SOR with the optimal $omega$ on the model problem $A = "tridiag"(-1, 4, -1)$ of order $20$ with exact solution $bold(1)$. The slopes of the straight lines on the logarithmic scale are $log_10 rho(B)$ of the three methods.],
) <fig:sor-convergence>

== Extension: Krylov Subspace Methods // 扩展：Krylov 子空间方法

The stationary methods converge slowly when the spectral radius of $B$ is close to one, and the condition number of a discretized differential equation grows with the mesh size.
Krylov methods replace the fixed iteration matrix by a subspace that grows with the iteration, and choose the best approximation in that subspace.
For symmetric positive definite matrices the conjugate gradient method is optimal in the energy norm and requires only a short recurrence; for general matrices GMRES minimizes the residual norm using an orthonormal basis of the same subspace.

=== Conjugate Gradient Method // 共轭梯度法

#definition(name: "Krylov Subspace")[
  Let $A in bb(R)^(n times n)$ and $r_0 != 0$.
  The $k$-th *Krylov subspace* generated by $A$ and $r_0$ is
  #eq[$
    K_k(A, r_0) = "span"{r_0, A r_0, dots.c, A^(k-1) r_0}.
  $] <eq:krylov-subspace>
] <def:krylov-subspace>

A Krylov method starts from an initial guess $x_0$, sets $r_0 = b - A x_0$, and chooses $x_k in x_0 + K_k(A, r_0)$.
Equivalently $x_k = x_0 + p_(k-1)(A) r_0$ for a polynomial $p_(k-1)$ of degree at most $k - 1$, and the residual is $r_k = q_k(A) r_0$ with $q_k(0) = 1$ and degree at most $k$.
Each iteration needs one matrix-vector product with $A$ and a few vector operations, so the cost per step is $O("nnz")$ for a sparse matrix.

For symmetric positive definite $A$ the optimal choice in the $A$-norm is the conjugate gradient method.

#definition(name: "Conjugate Gradient Method")[
  Let $A$ be symmetric positive definite, $x_0$ an initial guess, $r_0 = b - A x_0$ and $p_0 = r_0$.
  For $k = 0, 1, dots.c$ set
  #eq[$
    alpha_k = (r_k^"T" r_k)/(p_k^"T" A p_k), quad
    x_(k+1) = x_k + alpha_k p_k, quad
    r_(k+1) = r_k - alpha_k A p_k,
    \
    beta_k = (r_(k+1)^"T" r_(k+1))/(r_k^"T" r_k), quad
    p_(k+1) = r_(k+1) + beta_k p_k.
  $] <eq:cg-algorithm>
] <def:cg-method>

The directions $p_k$ are *conjugate* (or $A$-orthogonal) and the residuals are mutually orthogonal.

#proposition(name: "Orthogonality of the Conjugate Gradient Iterates")[
  In exact arithmetic, the conjugate gradient method satisfies
  $
    r_i^"T" r_j = 0, quad p_i^"T" A p_j = 0 quad (i != j).
  $
] <prop:cg-orthogonality>

#proof[
  The proof is by induction on $k$.
  From $r_(k+1) = r_k - alpha_k A p_k$ and the definition of $alpha_k$,
  $
    r_(k+1)^"T" p_k = r_k^"T" p_k - alpha_k p_k^"T" A p_k = r_k^"T" r_k - r_k^"T" r_k = 0,
  $
  using $p_k = r_k + beta_(k-1) p_(k-1)$ and $r_k^"T" p_(k-1) = 0$.
  For $i < k$, $r_i = p_i - beta_(i-1) p_(i-1)$ lies in the span of $p_i$ and $p_(i-1)$, so $p_k^"T" A r_i = 0$ once the $A$-orthogonality holds for earlier indices; then
  $
    r_(k+1)^"T" r_i = r_k^"T" r_i - alpha_k p_k^"T" A r_i = 0.
  $
  For the $A$-orthogonality, $A p_k = (r_k - r_(k+1)) slash alpha_k$, so for $i < k$,
  $
    p_(k+1)^"T" A p_k = r_(k+1)^"T" A p_k + beta_k p_k^"T" A p_k = (r_(k+1)^"T"(r_k - r_(k+1)))/(alpha_k) + beta_k p_k^"T" A p_k = 0
  $
  by the choice of $beta_k$, and $p_(k+1)^"T" A p_i = r_(k+1)^"T" A p_i = 0$ for $i < k$ by the same relation.
]

#theorem(name: "Convergence of the Conjugate Gradient Method")[
  Let $A$ be symmetric positive definite with eigenvalues $0 < lambda_min <= dots.c <= lambda_max$ and $kappa = lambda_max slash lambda_min$.
  In exact arithmetic the conjugate gradient method terminates in at most $n$ steps, and its iterates satisfy
  $
    ||x - x_k||_A <= 2 ((sqrt(kappa) - 1)/(sqrt(kappa) + 1))^k ||x - x_0||_A, quad ||e||_A = sqrt(e^"T" A e).
  $
] <thm:cg-convergence>

#proof[
  The iterate $x_k$ minimizes $||x - x_k||_A$ over the affine subspace $x_0 + K_k(A, r_0)$.
  Indeed, by #link(<prop:cg-orthogonality>)[*Orthogonality of the Conjugate Gradient Iterates*], $r_k$ is orthogonal to $K_k(A, r_0)$, and $r_k = -A(x - x_k)$ means that $x - x_k$ is $A$-orthogonal to $K_k(A, r_0)$, which is the normal equation of the projection in the $A$-inner product.

  Every $x in x_0 + K_k(A, r_0)$ gives an error $e_k = q_k(A) e_0$ with $q_k(0) = 1$ and degree at most $k$.
  Since $A$ has an orthonormal eigenbasis,
  $
    ||e_k||_A <= min_(q(0) = 1) max_(lambda in [lambda_min, lambda_max]) abs(q(lambda)) ||e_0||_A.
  $
  The minimizer is a scaled Chebyshev polynomial: with
  $
    t = (lambda_max + lambda_min - 2 lambda)/(lambda_max - lambda_min),
  $
  the polynomial $q(lambda) = T_k(t) slash T_k((kappa + 1) slash (kappa - 1))$ satisfies $q(0) = 1$, and $abs(T_k(t)) <= 1$ on $[lambda_min, lambda_max]$ by #link(<prop:chebyshev-properties>)[*Properties of the Chebyshev Polynomials*].
  For $kappa > 1$, the standard lower bound $T_k(s) >= (1 slash 2)(s + sqrt(s^2 - 1))^k$ at $s = (kappa + 1) slash (kappa - 1)$ gives
  $
    (1)/(T_k((kappa + 1)/(kappa - 1))) <= 2 ((sqrt(kappa) - 1)/(sqrt(kappa) + 1))^k,
  $
  which is the stated bound.
  The Krylov subspaces are nested and have dimension at most $n$; since a symmetric positive definite matrix has at most $n$ distinct eigenvalues, the polynomial $q(lambda) = product_i (1 - lambda slash lambda_i)$, taken over the distinct eigenvalues $lambda_i$, has degree at most $n$ and satisfies $q(0) = 1$ and $q(A) = 0$, so the exact solution is reached in at most $n$ steps (and earlier when eigenvalues are repeated).
]

#example(name: "Conjugate gradient in two steps")[
  Let $A = mat(4, 1; 1, 3)$, $b = (1, 2)^"T"$ and $x_0 = (0, 0)^"T"$.
  Then $r_0 = p_0 = (1, 2)^"T"$, $alpha_0 = 5 slash 20 = 1 slash 4$, so
  $
    x_1 = (1/4, 1/2)^"T", quad r_1 = (-1/2, 1/4)^"T", quad beta_0 = 1/16, quad p_1 = (-7/16, 3/8)^"T".
  $
  The next step gives $alpha_1 = 4 slash 11$ and
  $
    x_2 = x_1 + (4/11) p_1 = (1/11, 7/11)^"T" = A^(-1) b,
  $
  with residual $r_2 = 0$.
  The method reaches the exact solution in two steps, which is the finite termination of #link(<thm:cg-convergence>)[*Convergence of the Conjugate Gradient Method*] for a $2 times 2$ matrix.
] <ex:cg-two-steps>

#figure(
  image("img/cg-geometry.svg", width: 68%),
  caption: [Contours of the quadratic form $phi(x) = 1 slash 2 x^"T" A x - b^"T" x$ for $A = mat(4, 1; 1, 3)$ and $b = (1, 2)^"T"$. The steepest descent path (gray) zigzags around the minimizer; the first conjugate gradient step coincides with the first steepest descent step, and the second direction $p_1$ is $A$-orthogonal to $p_0$ and reaches $x^*$ in one more step.],
) <fig:cg-geometry>

=== Arnoldi and GMRES // Arnoldi 过程与 GMRES

For a general matrix the same subspace is used, but the orthogonality is enforced explicitly by the Arnoldi process.

#definition(name: "Arnoldi Process")[
  Let $A in bb(R)^(n times n)$ and $v_1 = r_0 slash ||r_0||_2 != 0$.
  For $j = 1, dots.c, k$ set
  $
    w = A v_j, quad h_(i j) = v_i^"T" w quad (i = 1, dots.c, j), quad
    w = w - sum_(i=1)^j h_(i j) v_i, quad h_(j+1, j) = ||w||_2, quad v_(j+1) = w slash h_(j+1, j).
  $
  Then $V_k = [v_1 space dots.c space v_k]$ has orthonormal columns spanning $K_k(A, r_0)$, and
  #eq[$
    A V_k = V_(k+1) H_(k+1, k),
  $] <eq:arnoldi-relation>
  where $H_(k+1, k)$ is upper Hessenberg.
] <def:arnoldi-process>

The inner loop of the Arnoldi process is exactly the modified Gram–Schmidt orthogonalization of #link(<eq:mgs>)[@eq:mgs] applied to the columns $A v_j$.
If $h_(j+1, j) = 0$, the Krylov subspace is invariant under $A$ and the process terminates with an exact solution of the linear system.

#definition(name: "GMRES")[
  Let $x_0$ be an initial guess, $r_0 = b - A x_0$, $beta = ||r_0||_2$ and $V_k$ be the basis produced by the Arnoldi process.
  The *generalized minimal residual* (GMRES) method chooses
  #eq[$
    y_k = "argmin"_(y in bb(R)^k) ||beta e_1 - H_(k+1, k) y||_2, quad x_k = x_0 + V_k y_k.
  $] <eq:gmres-minimization>
  Equivalently, $x_k$ minimizes $||b - A x||_2$ over $x in x_0 + K_k(A, r_0)$.
] <def:gmres>

The equivalence follows from @eq:arnoldi-relation: for $x = x_0 + V_k y$,
$
  b - A x = r_0 - A V_k y = beta v_1 - V_(k+1) H_(k+1, k) y = V_(k+1)(beta e_1 - H_(k+1, k) y),
$
and the columns of $V_(k+1)$ are orthonormal, so the residual norm equals the norm in @eq:gmres-minimization.
The residual norm therefore decreases monotonically with $k$, and in exact arithmetic the method terminates in at most $n$ steps.
The price is memory: $V_k$ requires $O(n k)$ storage and the orthogonalization costs $O(k^2 n)$ operations per step, so the method is usually restarted after $m$ steps (GMRES($m$)), which discards the subspace and starts again from the current iterate.

#note(title: "Krylov methods and orthogonalization")[
  The Arnoldi process is the modified Gram–Schmidt process of #link(<eq:mgs>)[@eq:mgs] applied to the Krylov matrix $[r_0 space A r_0 space dots.c space A^(k-1) r_0]$; @eq:arnoldi-relation is the QR factorization of $A V_k$ in disguised form, with $Q = V_(k+1)$ and the rectangular factor $H_(k+1, k)$, which is the matrix form of #link(<def:qr-factorization>)[*QR Factorization*].
  For symmetric $A$ the Hessenberg matrix becomes tridiagonal, and the three-term recurrence of the conjugate gradient method is the same three-term recurrence as that of orthogonal polynomials in #link(<thm:three-term-recurrence>)[*Three-Term Recurrence*], with respect to the discrete measure defined by the spectral decomposition of $A$.
  The Lanczos process makes this correspondence explicit; the conjugate gradient method is its specialization to solving $A x = b$.
]

=== Preconditioning // 预条件

Large sparse systems are rarely solved without preconditioning.

#definition(name: "Preconditioner")[
  A *preconditioner* for $A$ is a nonsingular matrix $M approx A$ such that the system is solved in the form
  $
    M^(-1) A x = M^(-1) b,
  $
  or, when $M$ is symmetric positive definite, the symmetric form
  $
    M^(-1 slash 2) A M^(-1 slash 2) y = M^(-1 slash 2) b, quad x = M^(-1 slash 2) y.
  $
] <def:preconditioner>

#proposition(name: "Preconditioned Conjugate Gradient")[
  Let $A$ and $M$ be symmetric positive definite.
  Applying the conjugate gradient method to the symmetric preconditioned system is the *preconditioned conjugate gradient* (PCG) method, and its iterates satisfy
  $
    ||x - x_k||_A <= 2 ((sqrt(kappa(M^(-1) A)) - 1)/(sqrt(kappa(M^(-1) A)) + 1))^k ||x - x_0||_A.
  $
] <prop:preconditioned-cg>

#proof[
  The matrix $M^(-1 slash 2) A M^(-1 slash 2)$ is symmetric positive definite and similar to $M^(-1) A$, so it has the same eigenvalues and condition number.
  Applying #link(<thm:cg-convergence>)[*Convergence of the Conjugate Gradient Method*] to the preconditioned system gives the bound, and the $A$-norm of the error is unchanged by the change of variable $tilde(e) = M^(1 slash 2) e$ because $tilde(e)^"T" tilde(A) tilde(e) = e^"T" A e$.
]

The preconditioner is where the factorizations of Chapter 7 reappear.
Taking $M = D$ gives the Jacobi preconditioner; taking $M = D - omega L$ gives the symmetric Gauss–Seidel (SSOR) preconditioner for symmetric $A$; taking $M$ to be an incomplete LU or incomplete Cholesky factorization gives a sparse approximation of $A$ whose triangular solves are cheap.

The closer $M$ is to $A$, the smaller $kappa(M^(-1) A)$ and the fewer iterations are needed; the extreme choice $M = A$ gives one iteration at the cost of a direct factorization, which is exactly the trade-off between the direct methods of Chapter 7 and the iterative methods of this chapter.

#note(title: "Restarted GMRES and the choice of solver")[
  GMRES($m$) bounds the memory by restarting after $m$ steps; a small $m$ keeps the cost per cycle low but slows convergence, and a large $m$ approaches the full method.
  For a symmetric positive definite system the conjugate gradient method is the default: it has a short recurrence, $O(n)$ storage, and a sharp convergence bound in terms of $kappa_2(A)$.
  For a general nonsymmetric system, GMRES with a preconditioner is the standard choice, while the stationary methods of the earlier sections remain useful as preconditioners and as simple solvers for strongly diagonally dominant matrices.
  Direct methods are preferable when $n$ is moderate, when many right-hand sides are solved with one matrix, or when the factorization is needed for other purposes; iterative methods are preferable when $n$ is large and $A$ is sparse.
]

= Eigenvalue Problems // 特征值问题

#counter(math.equation).update(0)

The two previous chapters solved linear systems by factorization and by iteration. This chapter computes the eigenvalues and eigenvectors of a square matrix, and it uses both ideas: orthogonal similarities reduce the matrix to a simple form, and an iteration extracts the eigenvalues from that form.

The algebraic theory — eigenvalues, eigenvectors, diagonalization, the spectral theorem and the Gershgorin disks — is in *Algèbre Linéaire*. Here the questions are numerical: where are the eigenvalues, how sensitive are they, and how can they be computed accurately.

The difficulty is different from that of a linear system. Eigenvalues are roots of the characteristic polynomial, and the coefficients of that polynomial are much more sensitive than the eigenvalues themselves; computing the characteristic polynomial and then its roots is therefore a bad algorithm.

The right approach uses transformations that preserve eigenvalues exactly: orthogonal similarity $A -> Q^"T" A Q$ for symmetric matrices, and similarity $A -> S^(-1) A S$ for general matrices.
For a symmetric matrix the spectral theorem guarantees real eigenvalues, an orthonormal eigenbasis, and a condition number equal to one; for a general matrix the eigenvalues may be complex and extremely sensitive.

The chapter proceeds from bounds to algorithms:

- *Eigenvalue bounds and sensitivity* collects a priori bounds (Gershgorin disks, Rayleigh quotients, spectral radius) and the condition number of a simple eigenvalue.
- *Power and inverse power methods* are the simplest iterations; they converge at a rate governed by the spectral gap and are the vector analogues of the stationary iterations of Chapter 8.
- *The Jacobi method* uses plane rotations to diagonalize a symmetric matrix, one off-diagonal entry at a time.
- *Householder reduction* uses reflectors to bring a general matrix to Hessenberg form and a symmetric matrix to tridiagonal form.
- *The QR algorithm* combines the QR factorization with shifts to drive a Hessenberg or tridiagonal matrix to triangular or diagonal form.
- *The singular value decomposition* reduces the computation of singular values to a symmetric eigenproblem, and yields the pseudoinverse and the best low-rank approximation.

== Eigenvalue Bounds and Sensitivity // 特征值的界与敏感性

Before computing eigenvalues one can often locate them, and before trusting a computed eigenvalue one must know how it reacts to perturbations of the matrix.

The classical localization tool is the Gershgorin disk, proved in *Algèbre Linéaire*.

#note(title: "Gershgorin disks, recalled")[
  For $A in bb(C)^(n times n)$, the *Gershgorin disk* of row $i$ is
  #eq[$
    abs(z - a_(i i)) <= R_i, quad R_i = sum_(j != i) abs(a_(i j)).
  $] <eq:gershgorin-disks>
  Every eigenvalue of $A$ lies in the union of the $n$ disks, and a connected region formed by $k$ disks contains exactly $k$ eigenvalues counted with multiplicity.
  Both statements are proved in *Algèbre Linéaire*; they are recalled here because they give bounds before any computation.
  For a symmetric matrix the disks are centered on the real axis, so the union of the intervals $[a_(i i) - R_i, a_(i i) + R_i]$ contains all eigenvalues.
]

For symmetric matrices the eigenvalues have a variational characterization that is more informative than Gershgorin bounds.

#definition(name: "Rayleigh Quotient")[
  For a symmetric matrix $A in bb(R)^(n times n)$ and a nonzero vector $x in bb(R)^n$, the *Rayleigh quotient* is
  $
    R(x) = (x^"T" A x)/(x^"T" x).
  $
] <def:rayleigh-quotient>

#proposition(name: "Rayleigh Quotient Bounds")[
  Let $A$ be symmetric with eigenvalues $lambda_min = lambda_1 <= dots.c <= lambda_n = lambda_max$ and orthonormal eigenvectors $v_1, dots.c, v_n$.
  Then for every $x != 0$,
  $
    lambda_min <= R(x) <= lambda_max,
  $
  with equality if and only if $x$ is an eigenvector for $lambda_min$ or $lambda_max$.
  In particular $lambda_max = max_(x != 0) R(x)$ and $lambda_min = min_(x != 0) R(x)$.
] <prop:rayleigh-bounds>

#proof[
  By the spectral theorem of *Algèbre Linéaire*, the eigenvectors form an orthonormal basis, so $x = sum_i c_i v_i$ and
  $
    R(x) = (sum_i lambda_i c_i^2)/(sum_i c_i^2).
  $
  This is a weighted average of the eigenvalues with weights $c_i^2 slash sum_j c_j^2$, hence it lies between $lambda_min$ and $lambda_max$.
  Equality holds exactly when all weight is concentrated on eigenvectors of $lambda_min$ or $lambda_max$.
]

The spectral radius of Chapter 8 gives a first bound for any matrix.

For any induced norm, $rho(A) <= ||A||$ by #link(<thm:spectral-radius-norm>)[*Spectral Radius and Norms*]; for symmetric $A$ the eigenvalues are real and $rho(A) = ||A||_2$ by #link(<prop:spectral-radius-properties>)[*Properties of the Spectral Radius*].
The trace and determinant of $A$ give the exact constraints $sum_i lambda_i = "tr" A$ and $product_i lambda_i = "det" A$, which are useful checks on computed eigenvalues but do not locate them individually.
Gershgorin disks and Rayleigh quotient bounds are the practical a priori estimates.

The sensitivity of a simple eigenvalue is measured by the angle between its left and right eigenvectors.

#definition(name: "Condition Number of a Simple Eigenvalue")[
  Let $lambda$ be a simple eigenvalue of $A in bb(R)^(n times n)$ with right eigenvector $x$ and left eigenvector $y$, so
  $
    A x = lambda x, quad y^"T" A = lambda y^"T", quad ||x||_2 = ||y||_2 = 1.
  $
  The *condition number* of $lambda$ is
  #eq[$
    kappa(lambda) = (1)/(abs(y^"T" x)).
  $] <eq:eigenvalue-condition-number>
] <def:eigenvalue-condition-number>

For a symmetric matrix one can take $y = plus.minus x$, so $kappa(lambda) = 1$; for a general matrix the left and right eigenvectors can be nearly orthogonal, and $kappa(lambda)$ can be enormous.

#theorem(name: "Perturbation of a Simple Eigenvalue")[
  Let $lambda$ be a simple eigenvalue of $A$ with normalized right and left eigenvectors $x, y$ as above, and let $E$ be a perturbation.
  For sufficiently small $E$, $A + E$ has a unique eigenvalue $mu$ near $lambda$, and
  #eq[$
    mu - lambda = (y^"T" E x)/(y^"T" x) + O(||E||^2), quad abs(mu - lambda) <= kappa(lambda) ||E||_2 + O(||E||^2).
  $] <eq:eigenvalue-perturbation>
] <thm:eigenvalue-perturbation>

#proof[
  Let $z = x + u$ be a normalized eigenvector of $A + E$ for $mu$, with $u = O(||E||)$ by continuity of a simple eigenvalue.
  From $(A + E) z = mu z$, multiplying on the left by $y^"T"$ and using $y^"T" A = lambda y^"T"$ gives
  $
    lambda y^"T" z + y^"T" E z = mu y^"T" z,
  $
  hence $(mu - lambda) y^"T" z = y^"T" E z$.
  Since $y^"T" z = y^"T" x + O(||E||)$ and $y^"T" x != 0$, this gives the stated expansion.
  The bound follows from $abs(y^"T" E x) <= ||y||_2 ||E||_2 ||x||_2 = ||E||_2$.
]

The bound is sharp for a symmetric matrix as well, and for symmetric matrices it holds for all eigenvalues simultaneously.

#theorem(name: "Weyl's Perturbation Theorem")[
  Let $A, E$ be symmetric and let $lambda_1(A) <= dots.c <= lambda_n(A)$ and $lambda_1(A + E) <= dots.c <= lambda_n(A + E)$ be their eigenvalues.
  Then
  $
    abs(lambda_i(A + E) - lambda_i(A)) <= ||E||_2, quad i = 1, dots.c, n.
  $
] <thm:weyl-perturbation>

#proof[
  For symmetric matrices the eigenvalues satisfy the min-max characterization
  $
    lambda_k(A) = min_("dim" S = k) max_(x in S, x != 0) (x^"T" A x)/(x^"T" x),
  $
  which follows from the spectral theorem by taking $S$ to be the span of the $k$ eigenvectors of smallest eigenvalue.
  For every subspace $S$,
  $
    max_(x in S, x != 0) (x^"T" (A + E) x)/(x^"T" x) <= max_(x in S, x != 0) (x^"T" A x)/(x^"T" x) + ||E||_2,
  $
  and taking the minimum over $S$ gives $lambda_k(A + E) <= lambda_k(A) + ||E||_2$.
  Exchanging $A$ and $A + E$ gives $lambda_k(A) <= lambda_k(A + E) + ||E||_2$, which proves the claim.
]

#corollary(name: "Conditioning of Symmetric Eigenvalues")[
  The eigenvalues of a symmetric matrix are perfectly conditioned: $kappa(lambda) = 1$ for every simple eigenvalue, and every perturbation $E$ moves each eigenvalue by at most $||E||_2$.
] <cor:eigenvalue-conditioning>

#example(name: "A sensitive eigenvalue")[
  Let
  $
    A = mat(1, 100; 0, 2), quad E = mat(0, 0; epsilon, 0).
  $
  The eigenvalues of $A$ are $1$ and $2$, and the right eigenvector of $lambda = 1$ is $x = (1, 0)^"T"$.
  The left eigenvector solves $A^"T" y = y$, giving $y = (1, -100)^"T" slash sqrt(10001)$, so
  $
    y^"T" x = 1/sqrt(10001), quad kappa(1) = sqrt(10001) approx 100.
  $
  Indeed the characteristic polynomial of $A + E$ is $(1 - lambda)(2 - lambda) - 100 epsilon = 0$, whose root near $1$ is
  $
    mu = 1 - 100 epsilon + O(epsilon^2).
  $
  A perturbation of size $epsilon$ in one entry moves the eigenvalue by about $100 epsilon$, exactly as #link(<thm:eigenvalue-perturbation>)[*Perturbation of a Simple Eigenvalue*] predicts.
] <ex:eigenvalue-conditioning>

#caution[
  A defective eigenvalue is even more sensitive than #link(<def:eigenvalue-condition-number>)[*Condition Number of a Simple Eigenvalue*] suggests.
  For $A = mat(1, 1; 0, 1)$ the double eigenvalue $1$ has only one eigenvector, and a perturbation of size $epsilon$ in the lower-left entry moves the eigenvalues to $1 plus.minus sqrt(epsilon)$, a change of order $sqrt(epsilon) >> epsilon$.
  Eigenvalue problems should therefore be attacked with orthogonal transformations whenever the matrix is symmetric, and with care for the Jordan structure otherwise.
]

#figure(
  image("img/gershgorin-disks.svg", width: 76%),
  caption: [Gershgorin disks in the complex plane for the matrix $mat(2, 0.6, 0, 0; -0.4, 2, 0, 0; 0, 0, -1, 0.5; 0, 0, -0.6, -1)$. The two connected regions each contain two disks and, by the second Gershgorin theorem, exactly two eigenvalues, plotted as crosses.],
) <fig:gershgorin-disks>

== Power and Inverse Power Methods // 幂法与反幂法

The simplest way to compute an eigenvalue is to iterate with the matrix itself.
The power method is a stationary iteration in the sense of Chapter 8, applied to vectors instead of to the solution of a linear system, and its rate is governed by the spectral gap.

#definition(name: "Power Method")[
  Let $A in bb(R)^(n times n)$ and $v^((0)) != 0$.
  The *power method* generates
  #eq[$
    w^((k+1)) = A v^((k)), quad v^((k+1)) = (w^((k+1)))/(||w^((k+1))||_2),
  $] <eq:power-iteration>
  and estimates the eigenvalue by the Rayleigh quotient
  #eq[$
    mu_k = ((v^((k)))^"T" A v^((k)))/((v^((k)))^"T" v^((k))).
  $] <eq:rayleigh-estimate>
] <def:power-method>

The normalization in @eq:power-iteration prevents overflow and underflow; without it the iterates would grow or decay like $lambda_1^k$.

#theorem(name: "Convergence of the Power Method")[
  Let $A in bb(R)^(n times n)$ have eigenvalues $lambda_1, dots.c, lambda_n$ with
  $
    abs(lambda_1) > abs(lambda_2) >= dots.c >= abs(lambda_n),
  $
  and suppose $lambda_1$ is real and simple.
  If $v^((0))$ has a nonzero component in the direction of the eigenvector $x_1$ of $lambda_1$, then
  $
    v^((k)) -> plus.minus (x_1)/(||x_1||_2), quad mu_k -> lambda_1,
  $
  and the error of $v^((k))$ is $O(r^k)$ with $r = abs(lambda_2 slash lambda_1)$.
  If $A$ is symmetric, the error of the Rayleigh quotient $mu_k$ is $O(r^(2k))$.
] <thm:power-convergence>

#proof[
  Write $v^((0)) = sum_i c_i x_i$ in an eigenbasis of $A$, with $c_1 != 0$.
  Then
  $
    A^k v^((0)) = lambda_1^k (c_1 x_1 + sum_(i >= 2) c_i (lambda_i slash lambda_1)^k x_i).
  $
  Since $abs(lambda_i slash lambda_1) <= r < 1$ for $i >= 2$, the bracket converges to $c_1 x_1$; normalization gives the stated limit of $v^((k))$, up to the sign of $c_1 lambda_1^k$.
  The Rayleigh quotient is a continuous function of the normalized vector away from $v^"T" v = 0$, so it converges to $lambda_1$.
  For symmetric $A$ the eigenbasis is orthonormal and the error of $v^((k))$ is orthogonal to $x_1$ to first order, so the cross term in $R(v^((k)))$ vanishes and the error is $O(r^(2k))$.
]

The convergence factor $r = abs(lambda_2 slash lambda_1)$ is small only when the spectral gap between the dominant and the second eigenvalue is large.

#definition(name: "Inverse Power Method")[
  Let $sigma in bb(R)$ be a shift for which $A - sigma I$ is nonsingular.
  The *inverse power method* generates
  #eq[$
    (A - sigma I) w^((k+1)) = v^((k)), quad v^((k+1)) = (w^((k+1)))/(||w^((k+1))||_2).
  $] <eq:inverse-iteration>
  Each step solves a linear system with the same matrix $A - sigma I$, whose LU factorization is computed once.
] <def:inverse-power-method>

#theorem(name: "Convergence of the Inverse Power Method")[
  Let $lambda_j$ be a simple eigenvalue of $A$ and let $sigma$ be a shift such that
  $
    abs(lambda_j - sigma) < abs(lambda_i - sigma), quad i != j.
  $
  Then the inverse power method converges to the eigenvector $x_j$ of $lambda_j$ from any initial vector with a nonzero component in $x_j$, and the Rayleigh quotient converges to $lambda_j$.
  The convergence factor is
  $
    max_(i != j) (abs(lambda_j - sigma))/(abs(lambda_i - sigma)).
  $] <thm:inverse-power-convergence>

#proof[
  The matrix $B = (A - sigma I)^(-1)$ has eigenvalues $(lambda_i - sigma)^(-1)$, and $abs(lambda_j - sigma)^(-1) > abs(lambda_i - sigma)^(-1)$ for $i != j$ by hypothesis.
  Thus $lambda_j$ gives the dominant eigenvalue of $B$, and the iteration @eq:inverse-iteration is the power method for $B$.
  The result follows from #link(<thm:power-convergence>)[*Convergence of the Power Method*].
]

#example(name: "Power method for a $2 times 2$ matrix")[
  Let $A = mat(4, 1; 1, 3)$ and $v^((0)) = (1, 0)^"T"$.
  Its eigenvalues are $(7 plus.minus sqrt(5)) slash 2 approx 4.6180$ and $2.3820$.
  The power iterates and Rayleigh quotients are
  $
    v^((1)) approx (0.9701, 0.2425)^"T", quad mu_1 approx 4.4118,
  $
  $
    v^((2)) approx (0.9247, 0.3807)^"T", quad mu_2 approx 4.5592,
  $
  and after six iterations $mu_6 approx 4.6177$, with convergence factor about $2.3820 slash 4.6180 approx 0.516$.
] <ex:power-method>

#note(title: "Aitken acceleration of the power method")[
  The Rayleigh quotients of @eq:rayleigh-estimate converge geometrically, with $mu_k - lambda_1 = O(r^k)$ in general and $O(r^(2k))$ when $A$ is symmetric.
  Applying Aitken's $Delta^2$ extrapolation of #link(<prop:aitken-acceleration>)[*Aitken's Delta-Squared Acceleration*] to three consecutive quotients,
  $
    hat(mu)_k = mu_k - (mu_(k+1) - mu_k)^2/(mu_(k+2) - 2 mu_(k+1) + mu_k),
  $
  cancels the leading geometric error and leaves $O(r^(2k))$ in the general case and $O(r^(4k))$ in the symmetric case.
  The same extrapolation can be applied to the component ratios $v_i^((k+1)) slash v_i^((k))$ used in the classical formulation of the power method.
  The denominator can be small before the quotients enter the asymptotic regime, so the accelerated value is accepted only when it agrees with the unaccelerated one to the expected order.
]

#example(name: "Inverse power method with a shift")[
  For the same matrix $A = mat(4, 1; 1, 3)$, take the shift $sigma = 2.4$, which is close to the smaller eigenvalue $2.3820$.
  Starting from $v^((0)) = (1, 0)^"T"$, one step of @eq:inverse-iteration gives $v^((1)) approx (-0.5145, 0.8575)^"T"$ with Rayleigh quotient $mu_1 approx 2.38235$, and two steps give $mu_2 approx 2.38196604$, already accurate to eight digits.
  The convergence factor is $abs(2.3820 - 2.4) slash abs(4.6180 - 2.4) approx 0.0081$.
] <ex:inverse-power>

#note(title: "Choosing the shift")[
  With $sigma = 0$ the inverse power method computes the eigenvalue of smallest modulus; with $sigma$ close to a target eigenvalue it converges very rapidly to that eigenvalue and its eigenvector.
  If $sigma$ is chosen adaptively as the current Rayleigh quotient, $sigma_k = mu_k$, the resulting *Rayleigh quotient iteration* has cubic convergence for symmetric matrices.
  The price is a new factorization of $A - sigma_k I$ at every step, whereas a fixed shift requires only one factorization for the whole iteration.
]

#note(title: "Power iteration and Krylov subspaces")[
  The power iterates generate the Krylov subspace $K_k(A, v^((0))) = "span"{v^((0)), A v^((0)), dots.c, A^(k-1) v^((0))}$ of #link(<def:krylov-subspace>)[*Krylov Subspace*], and the power method keeps only the last vector.
  Arnoldi's method and Lanczos' method keep an orthonormal basis of the same subspace and extract Ritz values, which approximate the extremal eigenvalues much better than the Rayleigh quotient of a single vector; the Arnoldi relation of #link(<eq:arnoldi-relation>)[@eq:arnoldi-relation] is the natural refinement of @eq:power-iteration.
]

== Jacobi Method for Symmetric Matrices // 对称矩阵的 Jacobi 旋转法

For a symmetric matrix the orthogonal similarities of Chapter 7 preserve symmetry and eigenvalues.
The Jacobi method uses plane rotations to zero one off-diagonal entry at a time, and its simplicity makes it a standard method for small and medium-sized symmetric problems.

#definition(name: "Jacobi Rotation Method")[
  Let $A in bb(R)^(n times n)$ be symmetric and let $p != q$.
  A *Jacobi rotation* in the $(p, q)$ plane is the orthogonal matrix $J = J(p, q, theta)$ equal to $I$ except for the $2 times 2$ block
  $
    mat(c, s; -s, c), quad c = cos theta, quad s = sin theta,
  $
  in rows and columns $p, q$.
  The *Jacobi method* performs the orthogonal similarities
  #eq[$
    A' = J^"T" A J, quad V' = V J,
  $] <eq:jacobi-update>
  with $theta$ chosen so that $a'_(p q) = 0$, starting from $A_0 = A$ and $V_0 = I$, and repeats the choice of pairs $(p, q)$ until the off-diagonal entries are negligible.
] <def:jacobi-rotation-method>

The angle is determined by the $2 times 2$ block. With $a = a_(p p)$, $b = a_(q q)$ and $d = a_(p q)$, the transformed entry is
$
  a'_(p q) = d (c^2 - s^2) + c s (a - b),
$
so $a'_(p q) = 0$ is equivalent to
#eq[$
  tan 2 theta = (2 a_(p q))/(a_(q q) - a_(p p)).
$] <eq:jacobi-angle>
For a stable computation one sets $tau = (a_(q q) - a_(p p)) slash (2 a_(p q))$ and
$
  t = "sign"(tau)/(abs(tau) + sqrt(1 + tau^2)), quad c = (1)/(sqrt(1 + t^2)), quad s = t c,
$
which gives $abs(theta) <= pi slash 4$ and avoids cancellation in $c$ and $s$.

#proposition(name: "Properties of a Jacobi Rotation")[
  Let $J$ be a Jacobi rotation with angle satisfying @eq:jacobi-angle and let $A$ be symmetric.
  Then $J^"T" A J$ is symmetric, $a'_(p q) = a'_(q p) = 0$, all entries outside rows and columns $p, q$ are unchanged, and
  $
    sum_(i != j) (a'_(i j))^2 = sum_(i != j) (a_(i j))^2 - 2 a_(p q)^2.
  $
  The diagonal entries become
  $
    a'_(p p) = a_(p p) - t a_(p q), quad a'_(q q) = a_(q q) + t a_(p q),
  $
  with $t = tan theta$.
] <prop:jacobi-rotation-properties>

#proof[
  Since $J$ is orthogonal, $J^"T" A J$ is orthogonally similar to $A$, hence symmetric and with the same eigenvalues and Frobenius norm.
  The formula for $a'_(p q)$ is the one used to choose $theta$, and the formulas for $a'_(p p)$ and $a'_(q q)$ follow by expanding the $2 times 2$ block product and using $tan 2 theta = 2 t slash (1 - t^2)$.
  The diagonal contribution to the squared Frobenius norm increases by $2 a_(p q)^2$, while the off-diagonal contribution decreases by the same amount because the total Frobenius norm is preserved and $a'_(p q) = 0$.
]

#theorem(name: "Convergence of the Jacobi Method")[
  Let $A$ be symmetric and suppose that at each step $(p, q)$ is chosen so that $abs(a_(p q))$ is maximal among the off-diagonal entries.
  Then the off-diagonal entries of $A_k$ tend to zero, and $A_k$ converges to a diagonal matrix whose diagonal entries are the eigenvalues of $A$.
] <thm:jacobi-convergence>

#proof[
  Let $S_k = sum_(i != j) (a_(i j)^((k)))^2$ and $N = n(n - 1) slash 2$.
  Since there are $N$ unordered off-diagonal pairs and $a_(p q)^((k))$ is the largest in modulus,
  $
    S_k <= 2 N (a_(p q)^((k)))^2.
  $
  By #link(<prop:jacobi-rotation-properties>)[*Properties of a Jacobi Rotation*],
  $
    S_(k+1) = S_k - 2 (a_(p q)^((k)))^2 <= S_k (1 - 1/N).
  $
  Hence $S_k -> 0$ geometrically, so every off-diagonal entry tends to zero.
  The diagonal entries remain bounded because the Frobenius norm is preserved, and each $A_k$ is orthogonally similar to $A$; the limit is therefore a diagonal matrix with the eigenvalues of $A$ on its diagonal.
]

#example(name: "One Jacobi rotation diagonalizes a $2 times 2$ matrix")[
  Let $A = mat(4, 1; 1, 3)$.
  Then $a = 4$, $b = 3$, $d = 1$, and @eq:jacobi-angle gives $tan 2 theta = 2 slash (3 - 4) = -2$, so $theta approx -31.7$ degrees, $c approx 0.8507$, $s approx -0.5257$ and $t approx -0.6180$.
  Formula @eq:jacobi-update gives
  $
    J^"T" A J = mat(4.6180, 0; 0, 2.3820) approx mat((7 + sqrt(5))/2, 0; 0, (7 - sqrt(5))/2),
  $
  which is diagonal: one rotation produces both eigenvalues.
] <ex:jacobi-2x2>

#note(title: "Cyclic, threshold and parallel Jacobi")[
  A *sweep* applies rotations to all $N = n(n-1) slash 2$ pairs in some fixed order; this is the *cyclic Jacobi method*, which converges as well, and its asymptotic convergence is quadratic.
  A *threshold Jacobi method* skips rotations whose off-diagonal entry $abs(a_(p q))$ is below a given threshold, which reduces the number of rotations with little loss of accuracy; this is the standard improved variant.
  Each rotation changes only rows and columns $p, q$, so it costs $O(n)$ operations; a sweep costs $O(n^3)$, and a few sweeps usually suffice.
  Because rotations with disjoint pairs act on disjoint rows and columns, several can be performed in parallel, which makes Jacobi attractive on parallel computers.
  Compared with the QR algorithm of the next sections, Jacobi is simpler and often more accurate for small matrices, but for large dense matrices the Hessenberg reduction followed by shifted QR is faster.
]

== Householder Reduction // Householder 化简

The QR algorithm is cheap on Hessenberg matrices and on symmetric tridiagonal matrices.
The Householder reflectors of Chapter 7 transform a general matrix to Hessenberg form and a symmetric matrix to tridiagonal form by orthogonal similarity, without changing the eigenvalues.

#definition(name: "Upper Hessenberg Form")[
  A matrix $H in bb(R)^(n times n)$ is *upper Hessenberg* if
  #eq[$
    h_(i j) = 0 quad "for" i > j + 1,
  $] <eq:hessenberg-form>
  that is, all entries below the first subdiagonal vanish.
  A symmetric upper Hessenberg matrix is tridiagonal.
] <def:hessenberg-form>

#definition(name: "Householder Reduction")[
  For $k = 1, dots.c, n - 2$, let $x = (a_(k+1, k), dots.c, a_(n, k))^"T"$ and let $H_k$ be the orthogonal matrix equal to $I$ except for a Householder reflector of #link(<def:householder-reflector>)[*Householder Reflector*] on the indices $k+1, dots.c, n$ chosen so that the transformed column has zeros below the subdiagonal.
  The *Householder reduction* applies the orthogonal similarities
  #eq[$
    A <- H_k A H_k, quad k = 1, dots.c, n - 2.
  $] <eq:hessenberg-similarity>
] <def:hessenberg-reduction>

#theorem(name: "Hessenberg Reduction")[
  Every $A in bb(R)^(n times n)$ is orthogonally similar to an upper Hessenberg matrix:
  $
    Q^"T" A Q = H, quad Q "orthogonal", quad H "upper Hessenberg".
  $
  The reduction uses $n - 2$ Householder reflectors and costs about $10 n^3 slash 3$ operations.
] <thm:hessenberg-reduction>

#proof[
  At step $k$ the reflector $H_k$ acts on rows and columns $k+1, dots.c, n$.
  In column $k$ it zeros the entries $a_(k+2, k), dots.c, a_(n, k)$; columns $1, dots.c, k-1$ already have zeros below the subdiagonal and are not changed because $H_k$ mixes only rows $k+1, dots.c, n$, where those columns vanish.
  After $n - 2$ steps the matrix is upper Hessenberg, and each step is an orthogonal similarity, so the eigenvalues are preserved.
  The cost is dominated by the application of each reflector to the trailing submatrix, whose sizes sum to $sum_(k=1)^(n-2) O((n - k)^2) = O(n^3)$ with the stated constant.
]

#theorem(name: "Symmetric Tridiagonalization")[
  Every symmetric $A in bb(R)^(n times n)$ is orthogonally similar to a symmetric tridiagonal matrix:
  $
    Q^"T" A Q = T, quad T = T^"T", quad t_(i j) = 0 "for" abs(i - j) > 1.
  $
  The reduction uses $n - 2$ Householder reflectors and costs about $4 n^3 slash 3$ operations.
] <thm:tridiagonal-reduction>

#proof[
  The reduction of #link(<thm:hessenberg-reduction>)[*Hessenberg Reduction*] preserves symmetry because $H_k^"T" = H_k$, so $H_k A H_k$ is symmetric at every step.
  A symmetric upper Hessenberg matrix is tridiagonal, since its entries above and below the first subdiagonal vanish.
  Only one triangle needs to be stored and updated, which halves the operation count of the general case.
]

#example(name: "Householder tridiagonalization of a $3 times 3$ matrix")[
  Let
  $
    A = mat(5, 3, 4; 3, 4, 1; 4, 1, 2).
  $
  Here $x = (3, 4)^"T"$, $||x||_2 = 5$, and $v = x + 5 e_1 = (8, 4)^"T"$.
  The reflector on the last two indices is
  $
    H = mat(1, 0, 0; 0, -3/5, -4/5; 0, -4/5, 3/5),
  $
  and
  $
    H A H = mat(5, -5, 0; -5, 92/25, 31/25; 0, 31/25, 58/25),
  $
  which is symmetric tridiagonal.
] <ex:householder-tridiagonalization>

#note(title: "Householder versus Givens")[
  Householder reflectors act on a whole column at once, so they are the natural choice for dense matrices; the reduction of #link(<thm:hessenberg-reduction>)[*Hessenberg Reduction*] uses $n - 2$ of them.
  Givens rotations of #link(<def:givens-rotation>)[*Givens Rotation*] affect only two rows, so they are preferable for sparse or banded matrices and for parallel computation, and they are the natural tool for the implicit QR iteration on Hessenberg and tridiagonal matrices.
  Both transformations are orthogonal, so both preserve the $2$-norm and the condition number.
]

== The QR Algorithm // QR 算法

The QR algorithm is the standard method for the complete eigenvalue problem.
It uses the QR factorization of Chapter 7 as an orthogonal similarity and, with shifts and the reductions of the previous section, computes all eigenvalues of a dense matrix efficiently.

#definition(name: "QR Iteration")[
  Starting from $A_0 = A$, the *QR iteration* generates
  #eq[$
    A_k = Q_k R_k, quad A_(k+1) = R_k Q_k,
  $] <eq:qr-iteration>
  where $A_k = Q_k R_k$ is a QR factorization with $R_k$ having nonnegative diagonal entries.
] <def:qr-iteration>

The update $A_(k+1) = R_k Q_k = Q_k^"T" A_k Q_k$ is an orthogonal similarity, so every $A_k$ has the same eigenvalues as $A$.
The next proposition records the accumulated orthogonal factor and the connection with powers of $A$.

#proposition(name: "Properties of QR Iteration")[
  Let $A_k$ be generated by @eq:qr-iteration and let $tilde(Q)_k = Q_0 Q_1 dots.c Q_(k-1)$.
  Then
  $
    A_k = tilde(Q)_k^"T" A tilde(Q)_k, quad A^k = tilde(Q)_k (R_(k-1) dots.c R_0).
  $
  In particular, $tilde(Q)_k$ is the orthogonal factor in the QR factorization of $A^k$.
  If $A$ is symmetric, every $A_k$ is symmetric; if $A$ is upper Hessenberg, every $A_k$ is upper Hessenberg.
] <prop:qr-iteration-properties>

#proof[
  The first identity follows by induction: for $k = 0$ it is $A_0 = A$, and $A_(k+1) = Q_k^"T" A_k Q_k = (tilde(Q)_k Q_k)^"T" A (tilde(Q)_k Q_k)$.
  For the second, $A^k = A_0^k = (Q_0 R_0) dots.c (Q_(k-1) R_(k-1)) = tilde(Q)_k (R_(k-1) dots.c R_0)$ by the same induction.
  Symmetry is preserved because $Q_k^"T" A_k Q_k$ is an orthogonal similarity.
  The Hessenberg form is preserved because the QR factorization of an unreduced upper Hessenberg matrix has a Hessenberg orthogonal factor, so $R_k Q_k$ is again upper Hessenberg.
]

#theorem(name: "Convergence of the Basic QR Iteration")[
  Let $A in bb(R)^(n times n)$ have eigenvalues with strictly distinct moduli,
  $
    abs(lambda_1) > abs(lambda_2) > dots.c > abs(lambda_n) > 0,
  $
  and suppose the eigenvector matrix $X$ has a QR factorization $X = Q_X R_X$ with $R_X$ upper triangular and nonsingular.
  Then the QR iteration @eq:qr-iteration converges to an upper triangular matrix $T$ with diagonal entries $lambda_1, dots.c, lambda_n$ in decreasing order of modulus.
  If $A$ is symmetric, the limit is diagonal.
] <thm:qr-convergence>

#proof[
  Write $A = X Lambda X^(-1)$ with $X = Q_X R_X$, where the columns of $X$ are ordered by decreasing modulus of eigenvalues.
  By #link(<prop:qr-iteration-properties>)[*Properties of QR Iteration*], $A^k = tilde(Q)_k tilde(R)_k$ with $tilde(Q)_k = Q_0 dots.c Q_(k-1)$ and $tilde(R)_k = R_(k-1) dots.c R_0$, while
  $
    A^k = X Lambda^k X^(-1) = Q_X R_X Lambda^k R_X^(-1) Q_X^"T".
  $
  Comparing the two factorizations, the columns of $R_X Lambda^k$ are dominated by the terms with the largest $abs(lambda_i)$, so $tilde(Q)_k$ tends to $Q_X$ up to diagonal signs as $k -> oo$.
  Therefore
  $
    A_k = tilde(Q)_k^"T" A tilde(Q)_k -> Q_X^"T" A Q_X = R_X Lambda R_X^(-1),
  $
  which is upper triangular, as a product of upper triangular matrices, with diagonal entries $lambda_i$.
  When $A$ is symmetric, each $A_k$ is symmetric by #link(<prop:qr-iteration-properties>)[*Properties of QR Iteration*], and a symmetric upper triangular matrix is diagonal.
]

The basic iteration converges linearly, with rates governed by the ratios $abs(lambda_(i+1)/lambda_i)$; it can be very slow when two eigenvalues have comparable modulus.
A shift accelerates the convergence dramatically.

#definition(name: "Shifted QR Iteration")[
  With a shift $mu_k in bb(R)$ (or $bb(C)$), the *shifted QR iteration* is
  #eq[$
    A_k - mu_k I = Q_k R_k, quad A_(k+1) = R_k Q_k + mu_k I.
  $] <eq:shifted-qr>
] <def:shifted-qr>

The shifted step is still an orthogonal similarity: $A_(k+1) = Q_k^"T" A_k Q_k$.
The shift changes the rate, not the eigenvalues; it is chosen to approximate an eigenvalue of the trailing block.

#definition(name: "Wilkinson Shift")[
  Let $A_k$ be symmetric tridiagonal and let $mu$ be the eigenvalue of the trailing $2 times 2$ block
  $
    mat(a_(n-1, n-1), a_(n-1, n); a_(n, n-1), a_(n n))
  $
  that is closer to $a_(n n)^((k))$.
  Using $mu$ as the shift $mu_k$ in @eq:shifted-qr is the *Wilkinson shift*.
] <def:wilkinson-shift>

#theorem(name: "Convergence with Wilkinson Shift")[
  Let $A$ be symmetric tridiagonal with distinct eigenvalues.
  Then the QR iteration with Wilkinson shift converges, and the subdiagonal entries converge to zero quadratically:
  $
    abs(a_(n, n-1)^((k+1))) <= C abs(a_(n, n-1)^((k)))^2
  $
  for some constant $C$ and all sufficiently large $k$.
] <thm:qr-shift-convergence>

#proof[
  For small $b = a_(n, n-1)^((k))$, the eigenvalues of the trailing $2 times 2$ block are perturbations of $a_(n n)^((k))$ by $O(b^2)$.
  The Wilkinson shift is the one closer to $a_(n n)^((k))$, so $mu_k$ approximates an eigenvalue of $A$ to second order.
  The shifted QR step then produces a new subdiagonal entry $a_(n, n-1)^((k+1))$ of the same order as the error $abs(mu_k - lambda)$, which is $O(b^2)$; this gives the quadratic bound.
  The proof of the full statement tracks the shift and the $2 times 2$ block through the iteration; the essential mechanism is the second-order approximation of the eigenvalue by the Wilkinson shift.
]

#example(name: "QR iteration on a $2 times 2$ matrix")[
  For $A = mat(4, 1; 1, 3)$ the unshifted QR iteration gives
  $
    A_1 approx mat(4.4118, -0.6471; -0.6471, 2.5882), quad
    A_2 approx mat(4.5592, 0.3580; 0.3580, 2.4408),
  $
  and after seven iterations
  $
    A_7 approx mat(4.6180, -0.0134; -0.0134, 2.3820),
  $
  whose diagonal entries approach the eigenvalues $(7 plus.minus sqrt(5)) slash 2 approx 4.6180, 2.3820$.
  The off-diagonal entry changes sign and decays by the factor $2.3820 slash 4.6180 approx 0.516$ per step, which is the linear rate of #link(<thm:qr-convergence>)[*Convergence of the Basic QR Iteration*].
] <ex:qr-iteration-2x2>

#note(title: "Implicit QR and deflation")[
  In practice the QR iteration is applied to the Hessenberg form of #link(<thm:hessenberg-reduction>)[*Hessenberg Reduction*] (or the tridiagonal form of #link(<thm:tridiagonal-reduction>)[*Symmetric Tridiagonalization*]).
  When a subdiagonal entry satisfies $abs(a_(i+1, i)) <= u ||A||$, it is set to zero and the matrix splits into two smaller blocks; this is called *deflation*, and each eigenvalue is extracted when a $1 times 1$ or $2 times 2$ block has been isolated.
  The *implicit* QR step realizes the shifted similarity $A_k -> Q_k^"T" A_k Q_k$ by a sequence of Givens rotations that chase the resulting bulge down the Hessenberg or tridiagonal matrix, without forming the full QR factorization; a step costs $O(n^2)$ on a Hessenberg matrix and $O(n)$ on a tridiagonal matrix.
  The total cost is dominated by the initial reduction of #link(<thm:hessenberg-reduction>)[*Hessenberg Reduction*], $O(n^3)$, plus $O(n^2)$ per iteration.
]

#figure(
  image("img/qr-convergence.svg", width: 78%),
  caption: [Bottom subdiagonal entry $abs(a_(n, n-1)^((k)))$ during the extraction of the smallest eigenvalue of the symmetric tridiagonal matrix $A = "tridiag"(-1, 2, -1)$ of order ten, before deflation. The unshifted iteration decreases the entry linearly, while the Wilkinson-shifted iteration decreases it quadratically; the vertical axis is logarithmic.],
) <fig:qr-convergence>

== Singular Value Decomposition // 奇异值分解

The singular value decomposition extends the spectral theorem to rectangular matrices.
It computes the singular values and singular vectors of $A$, and it yields the pseudoinverse and the best low-rank approximation; for a square matrix it reduces to the symmetric eigenproblem for $A^"T" A$, but the numerical algorithms avoid forming that product.

#definition(name: "Singular Value Decomposition")[
  Let $A in bb(R)^(m times n)$ with $m >= n$.
  A factorization
  #eq[$
    A = U Sigma V^"T",
  $] <eq:svd>
  where $U in bb(R)^(m times m)$ and $V in bb(R)^(n times n)$ are orthogonal and $Sigma in bb(R)^(m times n)$ is diagonal with entries
  $
    sigma_1 >= sigma_2 >= dots.c >= sigma_r > 0 = sigma_(r+1) = dots.c = sigma_n,
  $
  is a *singular value decomposition* of $A$.
  The numbers $sigma_i$ are the *singular values*, the columns of $U$ are the *left singular vectors*, and the columns of $V$ are the *right singular vectors*.
] <def:svd>

#theorem(name: "Existence of the SVD")[
  Every $A in bb(R)^(m times n)$ has a singular value decomposition.
  The singular values are uniquely determined; the singular vectors are unique up to signs and up to rotations within subspaces belonging to repeated singular values.
] <thm:svd-existence>

#proof[
  The matrix $A^"T" A in bb(R)^(n times n)$ is symmetric positive semidefinite.
  By the spectral theorem of *Algèbre Linéaire*, there is an orthonormal basis $v_1, dots.c, v_n$ with
  $
    A^"T" A v_i = lambda_i v_i, quad lambda_1 >= dots.c >= lambda_n >= 0.
  $
  Set $sigma_i = sqrt(lambda_i)$ and $u_i = A v_i slash sigma_i$ for $sigma_i > 0$.
  Then $u_i^"T" u_j = v_i^"T" A^"T" A v_j slash (sigma_i sigma_j) = lambda_i delta_(i j) slash (sigma_i sigma_j) = delta_(i j)$, so $u_1, dots.c, u_r$ are orthonormal.
  Extend them to an orthonormal basis $u_1, dots.c, u_m$ of $bb(R)^m$; then $A v_i = sigma_i u_i$ for $i <= r$ and $A v_i = 0$ for $i > r$, which says exactly $A = U Sigma V^"T"$.
  Uniqueness of the singular values follows because $lambda_i$ are the eigenvalues of $A^"T" A$, and the vector statement follows from the freedom in an orthonormal eigenbasis for repeated eigenvalues.
]

The decomposition is related to symmetric eigenproblems in several ways.

- $A^"T" A = V Sigma^2 V^"T"$ and $A A^"T" = U Sigma^2 U^"T"$, so the singular values are the square roots of the eigenvalues of $A^"T" A$ or $A A^"T"$.
- For symmetric $A$, the singular values are the absolute values of the eigenvalues.
- The singular values are the positive eigenvalues of the symmetric block matrix $mat(0, A; A^"T", 0)$.
- The rank of $A$ is the number of nonzero singular values, $||A||_2 = sigma_1$, and $kappa_2(A) = sigma_1 slash sigma_n$; the last identity is the geometric picture of #link(<fig:conditioning-geometry>)[*Geometry of the Condition Number*].

The best low-rank approximation is obtained by truncating the SVD.

#theorem(name: "Eckart–Young Theorem")[
  Let $A = U Sigma V^"T"$ with singular values $sigma_1 >= dots.c >= sigma_r > 0$, and let
  $
    A_k = sum_(i=1)^k sigma_i u_i v_i^"T"
  $
  be the truncated SVD of rank $k$.
  Then $A_k$ is a best approximation of $A$ of rank at most $k$ in both the $2$-norm and the Frobenius norm:
  $
    ||A - A_k||_2 = sigma_(k+1), quad ||A - A_k||_F = sqrt(sum_(i=k+1)^r sigma_i^2).
  $
] <thm:eckart-young>

#proof[
  For the $2$-norm, let $B$ have rank at most $k$.
  The null space of $B$ has dimension at least $n - k$, and the span of $v_1, dots.c, v_(k+1)$ has dimension $k + 1$, so there is a nonzero vector $x$ in their intersection.
  Normalize $||x||_2 = 1$ and write $x = sum_(i=1)^(k+1) c_i v_i$.
  Then $B x = 0$ and
  $
    ||(A - B) x||_2 = ||A x||_2 = sqrt(sum_(i=1)^(k+1) sigma_i^2 c_i^2) >= sigma_(k+1),
  $
  so $||A - B||_2 >= sigma_(k+1)$; equality is attained by $A_k$.
  The Frobenius statement follows from the singular value inequality $sum_i (sigma_i(A) - sigma_i(B))^2 <= ||A - B||_F^2$ (Mirsky's inequality), with $sigma_i(B) = 0$ for $i > k$.
]

#proposition(name: "Perturbation of Singular Values")[
  Let $A, E in bb(R)^(m times n)$.
  Then for every $i$,
  $
    abs(sigma_i(A + E) - sigma_i(A)) <= ||E||_2.
  $
] <prop:singular-value-perturbation>

#proof[
  The symmetric block matrix $mat(0, A; A^"T", 0)$ has eigenvalues $plus.minus sigma_i(A)$ and zeros, and the same is true for $A + E$.
  The perturbation $mat(0, E; E^"T", 0)$ has $2$-norm $||E||_2$, so #link(<thm:weyl-perturbation>)[*Weyl's Perturbation Theorem*] gives the bound.
]

The pseudoinverse solves least-squares problems and systems with rank-deficient matrices.

#definition(name: "Moore–Penrose Pseudoinverse")[
  Let $A = U Sigma V^"T"$ be the SVD of $A$, with $Sigma^+$ obtained from $Sigma$ by replacing each positive $sigma_i$ by $1 slash sigma_i$ and leaving the zeros unchanged.
  The *pseudoinverse* of $A$ is
  #eq[$
    A^(+) = V Sigma^+ U^"T".
  $] <eq:pseudoinverse>
] <def:pseudoinverse>

#proposition(name: "Pseudoinverse and Least Squares")[
  Let $A in bb(R)^(m times n)$ and $b in bb(R)^m$.
  Then $x = A^(+) b$ minimizes $||A x - b||_2$, and among all minimizers it has the smallest $2$-norm.
  Moreover $A A^(+)$ is the orthogonal projection onto $"range"(A)$ and $A^(+) A$ is the orthogonal projection onto $"range"(A^"T")$.
  If $A$ has full column rank, then $A^(+) = (A^"T" A)^(-1) A^"T"$ and $x = A^(+) b$ is the unique least-squares solution.
] <prop:pseudoinverse-least-squares>

#proof[
  Write $b = b_1 + b_2$ with $b_1 in "range"(A)$ and $b_2 in "range"(A)^perp$.
  In the SVD basis, $A^(+) b$ solves $A x = b_1$ with $x in "range"(A^"T")$, so $A x = b_1$ and $b - A x = b_2$ is orthogonal to $"range"(A)$, which is the normal equation of the least-squares problem.
  Any other minimizer differs by a vector in $"ker"(A)$, so $x = A^(+) b$ is the minimum-norm minimizer.
  When $A$ has full column rank, $"ker"(A) = {0}$, the minimizer is unique, and the normal equations $(A^"T" A) x = A^"T" b$ give the stated formula.
]

#example(name: "SVD of a $2 times 2$ matrix")[
  Let $A = mat(3, 0; 4, 5)$.
  Then
  $
    A^"T" A = mat(25, 20; 20, 25), quad "eigenvalues" 45, 5,
  $
  so the singular values are $sigma_1 = 3 sqrt(5)$ and $sigma_2 = sqrt(5)$.
  An orthonormal eigenbasis of $A^"T" A$ is $v_1 = (1, 1)^"T" slash sqrt(2)$ and $v_2 = (1, -1)^"T" slash sqrt(2)$, and the left singular vectors are $u_1 = A v_1 slash sigma_1 = (1, 3)^"T" slash sqrt(10)$ and $u_2 = A v_2 slash sigma_2 = (3, -1)^"T" slash sqrt(10)$.
  Hence
  $
    U = 1/sqrt(10) mat(1, 3; 3, -1), quad Sigma = mat(3 sqrt(5), 0; 0, sqrt(5)), quad V = 1/sqrt(2) mat(1, 1; 1, -1),
  $
  and $U Sigma V^"T" = A$.
] <ex:svd-2x2>

#note(title: "Golub–Kahan bidiagonalization")[
  Forming $A^"T" A$ and computing its eigenvalues would square the condition number, as shown in #link(<prop:normal-equation-conditioning>)[*Conditioning of the Normal Equations*] and #link(<cor:qr-condition-number>)[*Conditioning of the QR Factorization*].
  The Golub–Kahan algorithm avoids this: Householder reflectors from the left and right reduce $A$ to a bidiagonal matrix $B = U_1^"T" A V_1$, and an implicit shifted QR iteration on the bidiagonal matrix computes its singular values, which are those of $A$.
  The reduction costs $O(m n^2)$ operations for $m >= n$, and the bidiagonal QR step costs $O(n)$ per iteration; the singular values are well conditioned by #link(<prop:singular-value-perturbation>)[*Perturbation of Singular Values*].
  A one-sided Jacobi method is an alternative that computes small singular values with high relative accuracy.
]

#note(title: "Low-rank approximation and data")[
  By #link(<thm:eckart-young>)[*Eckart–Young Theorem*], truncating the SVD at $k$ singular values gives the best rank-$k$ approximation of $A$ in the $2$-norm and the Frobenius norm, with error $sigma_(k+1)$.
  This is the mathematical basis of low-rank compression, principal component analysis and latent semantic analysis: a matrix whose singular values decay rapidly is well represented by a few singular triples.
  The same decomposition provides the pseudoinverse of #link(<def:pseudoinverse>)[*Moore–Penrose Pseudoinverse*] and the stable solution of rank-deficient least-squares problems.
]

#tex-table(
  ("Method", "Computes", "Matrix class", "Convergence", "Cost"),
  ("Power", "dominant eigenpair", "general", [linear, rate $abs(lambda_2 slash lambda_1)$], [$O(n^2)$ per step]),
  ("Inverse power", [eigenpair nearest $sigma$], "general", [linear, rate $max abs(lambda_j - sigma)/abs(lambda_i - sigma)$], [$O(n^2)$ after LU]),
  ("Jacobi", "all eigenpairs", "symmetric", "quadratic per sweep", [$O(n^3)$]),
  ("Householder + QR", "all eigenpairs", "general / symmetric", [quadratic (shifted, symmetric)], [$O(n^3)$ + $O(n^2)$ per step]),
  ("SVD (Golub–Kahan)", "singular values and vectors", "rectangular", [quadratic (shifted)], [$O(m n^2)$]),
)

This concludes the numerical linear algebra part of the notes.
Chapter 7 decomposed matrices, Chapter 8 iterated with them, and this chapter combined the two ideas to compute eigenvalues and singular values; the same orthogonal transformations and factorizations return in the numerical treatment of differential equations in Part IV.

#part("Nonlinear Equations and Numerical ODEs") // 非线性方程与常微分方程数值解

= Nonlinear Equations // 非线性方程求根

#counter(math.equation).update(0)

The previous parts computed with functions and matrices that were given.
This part solves for the unknown instead: given $f$, find $x^*$ with $f(x^*) = 0$.
A root rarely has a closed form, and even when it does the formula may be numerically useless; the methods below produce a sequence of approximations instead.

Every method of the chapter generates such a sequence, and the methods differ in the information they use about $f$.
Bisection uses only the sign of $f$ on an interval.
Fixed-point iteration uses values of a rearranged map $phi$.
Newton's method uses $f$ and $f'$.
The secant and Müller methods use values of $f$ at previous iterates, which replaces the derivative by interpolation.
For systems, the derivative becomes the Jacobian matrix.

The information determines both the robustness and the speed.
The speed is measured by the order of convergence of *Rates of Convergence*, and the chapter is organized around the trade-off: the methods that use more information converge faster, but only from initial data that are close enough to the root.

One structural fact unifies the scalar methods: each is a fixed-point iteration $x_(k+1) = G(x_k)$ for a suitable $G$, and the order is the order of the first nonvanishing derivative of $G(x) - x$ at the root.
Newton's method is the choice $G(x) = x - f(x)/f'(x)$, for which $G'(x^*) = 0$.
The interpolation methods build $G$ from the last two or three values of $f$.

== Root Isolation and Bisection // 隔根与二分法

Before refining a root one must locate it.
The search proceeds in two stages: first isolate each root in an interval on which the sign changes, then refine the interval to the required accuracy.
- *Graphical method.* Plot $y = f(x)$ and read off the abscissas where the graph crosses the axis.
- *Analytical method.* Use the intermediate value theorem together with monotonicity: if $f in C[a, b]$, $f(a) f(b) < 0$ and $f'$ does not change sign on $(a, b)$, the root in $(a, b)$ is unique.
- *Search method.* Evaluate $f$ on a grid; a sign change between consecutive nodes gives a bracket, and a small step detects roots that are not too close together.

#definition(name: "Multiplicity of a Root")[
  A root $x^*$ of $f$ has *multiplicity* $m >= 1$ if $f$ and its first $m - 1$ derivatives vanish at $x^*$ and $f^((m))(x^*) != 0$.
  A root of multiplicity one is *simple*.
  Equivalently, $f(x) = (x - x^*)^m g(x)$ with $g(x^*) != 0$ and $g$ continuous near $x^*$.
] <def:root-multiplicity>

A root of even multiplicity does not produce a sign change, so a sign-change search cannot detect it.

The only assumption for bisection is continuity, and the only information it uses is the sign of $f$.
Existence of a root follows from the intermediate value theorem of *Analyse Mathématique*, and the algorithm turns existence into a certified approximation.

#definition(name: "Bisection Method")[
  Let $f$ be continuous on $[a_0, b_0]$ with $f(a_0) f(b_0) < 0$.
  For $k = 0, 1, 2, dots.c$ set $m_k = (a_k + b_k)/2$, and let the next bracket be
  #eq[$
    [a_(k+1), b_(k+1)] = cases([a_k, m_k] & "if" f(a_k) f(m_k) <= 0, [m_k, b_k] & "otherwise").
  $] <eq:bisection-update>
  The iteration stops when a stopping criterion is met, and $m_k$ is returned as the approximation of the root.
] <def:bisection-method>

The bracket always contains a root, because the sign change is preserved by construction.
The length is halved at every step, and that is the only reason the method converges.

#definition(name: "Stopping Criteria")[
  Let $(x_k)$ be an iteration converging to $x^*$.
  The *increment test* is $abs(x_k - x_(k-1)) < epsilon$, the *relative increment test* is $abs(x_k - x_(k-1)) < epsilon abs(x_k)$, the *residual test* is $abs(f(x_k)) < epsilon$, and, when a bracket is available, the *bracket test* is $b_k - a_k < epsilon$.
] <def:stopping-criterion>

No single test is sufficient.
The increment test can be small while the error is large when the iteration is slow, and the residual test measures the value of $f$, not the distance to the root.

#caution[
  A small residual does not imply a small error.
  If $abs(f') >= m > 0$ near the root, then $abs(x_k - x^*) <= abs(f(x_k)) slash m$, so the two are comparable; but if $f'(x^*) = 0$, as at a multiple root, the residual can be tiny while $x_k$ is far from $x^*$.
  The increment test has the opposite defect: near the roundoff level the iterates stop moving even when the error is not small, which is the finite-precision caution of *Rates of Convergence*.
]

#theorem(name: "Convergence of the Bisection Method")[
  Let $f in C[a, b]$ with $f(a) f(b) < 0$, and let $[a_k, b_k]$ be the brackets produced by the bisection method.
  Then
  #eq[$
    b_k - a_k = (b - a)/2^k, quad abs(m_k - x^*) <= (b - a)/2^(k+1),
  $] <eq:bisection-error>
  for every root $x^*$ in $[a, b]$.
  The error is at most halved at each step, which is the model case of linear convergence with rate $1 slash 2$.
] <thm:bisection-convergence>

#proof[
  Each step halves the interval, so the length is $(b - a) slash 2^k$ by induction.
  The root remains in every bracket by the intermediate value theorem, and $m_k$ is the midpoint of the bracket, so its distance to any root in the bracket is at most half the length.
  This is the stated bound, and it says that the worst-case error is reduced by the factor $1 slash 2$ per step, the linear case of #link(<def:order-of-convergence>)[*Order of Convergence*].
]

#corollary(name: "Steps Needed by Bisection")[
  To guarantee $abs(m_k - x^*) <= epsilon$ it suffices to take
  $
    k >= log_2((b - a)/epsilon) - 1.
  $
] <cor:bisection-steps>

#proof[
  Solve $(b - a) slash 2^(k+1) <= epsilon$ for $k$.
]

#example(name: "Bisection for $root(3, 2)$")[
  Let $f(x) = x^3 - 2$ on $[1, 2]$.
  After $10$ steps the bracket has length $1 slash 2^10 approx 9.8 times 10^(-4)$, so the midpoint is within $4.9 times 10^(-4)$ of $root(3, 2) approx 1.259921$.
  After $20$ steps the bound is $4.8 times 10^(-7)$.
  Ten steps buy about three decimal digits and twenty buy about six, which is the factor $log_10 2 approx 0.301$ digits per step of a linear method with rate $1 slash 2$.
] <ex:bisection-cube-root>

#note(title: "What bisection cannot do")[
  It needs a bracket, so it cannot start from a single guess.
  It cannot detect a root of even multiplicity, where $f$ does not change sign, and it cannot find a complex root.
  Its virtue is the opposite: given a bracket, it always converges, and the bracket supplies a certified error bound at every step.
]

== Fixed-Point Iteration and Acceleration // 不动点迭代与加速

Every equation $f(x) = 0$ can be rewritten as $x = phi(x)$ in infinitely many ways, and each rewriting gives an iteration
#eq[$
  x_(k+1) = phi(x_k).
$] <eq:fixed-point-iteration>
The convergence theory of this iteration is the contraction mapping theorem, which is proved in *Iterative Sequences* in *Analyse Mathématique*; it is recalled here and then used, not reproved.

#note(title: "The contraction theorem, recalled")[
  If $phi$ maps a closed interval $I$ into itself and is a contraction, $abs(phi(x) - phi(y)) <= L abs(x - y)$ with $L < 1$, then $phi$ has a unique fixed point $x^* in I$ and the iteration converges to it from every $x_0 in I$.
  The error obeys $abs(x_k - x^*) <= L^k abs(x_0 - x^*)$ and the a posteriori bound $abs(x_k - x^*) <= L/(1 - L) abs(x_k - x_(k-1))$.
  When $phi$ is differentiable, $abs(phi'(x^*)) < 1$ makes $phi$ a contraction of some neighbourhood of $x^*$, while $abs(phi'(x^*)) > 1$ pushes nearby orbits away.
  The proofs and the cobweb diagrams that visualize the iteration are in *Iterative Sequences*.
]

#example(name: "Different fixed-point forms of the same equation")[
  For $x^3 - x - 1 = 0$ on $[1, 2]$, the rearrangement
  $
    x = phi_1(x) = root(3, x + 1)
  $
  maps $[1, 2]$ into $[1, 2]$ and satisfies $abs(phi_1'(x)) = 1 slash (3 (x + 1)^(2 slash 3)) <= 1 slash (3 root(3, 4)) approx 0.21 < 1$, so its iteration converges from every $x_0 in [1, 2]$.
  The equivalent rearrangement
  $
    x = phi_2(x) = x^3 - 1
  $
  has $phi_2'(x) = 3 x^2 >= 3 > 1$ on $[1, 2]$, and its iterates from $x_0 = 1.5$ are $2.375, 12.396, dots.c$, diverging.
  The equation is the same; convergence is a property of the chosen iteration map and is not preserved by rearrangement.
] <ex:fixed-point-representations>

The theorem says whether the iteration converges, but not how fast.
The speed is read from the Taylor expansion of $phi$ at the fixed point.

#proposition(name: "Order of a Fixed-Point Iteration")[
  Let $phi in C^p$ near a fixed point $x^*$, and suppose
  $
    phi'(x^*) = dots.c = phi^((p-1))(x^*) = 0, quad phi^((p))(x^*) != 0.
  $
  Then the iteration @eq:fixed-point-iteration converges locally with order $p$, and
  #eq[$
    e_(k+1) = (phi^((p))(x^*))/(p!) e_k^p + o(e_k^p).
  $] <eq:fixed-point-order>
  In particular, if $phi'(x^*) != 0$ the convergence is linear with rate $abs(phi'(x^*))$.
] <prop:fixed-point-order>

#proof[
  Taylor's formula with Lagrange remainder gives
  $
    phi(x_k) = phi(x^*) + sum_(j=1)^(p-1) (phi^((j))(x^*))/(j!) (x_k - x^*)^j + (phi^((p))(xi_k))/(p!) (x_k - x^*)^p
  $
  for some $xi_k$ between $x_k$ and $x^*$.
  Every term of the sum vanishes by hypothesis, and $phi(x_k) - x^* = x_(k+1) - x^*$ by the iteration, which is the stated expansion.
]

A linear iteration wastes the structure of its own errors: if $e_k approx C lambda^k$, three consecutive iterates determine $C lambda^k$ and it can be subtracted.

#proposition(name: "Aitken's Delta-Squared Acceleration")[
  Let $x_k -> x^*$ with $x_k - x^* = C lambda^k + O(lambda^(2k))$, where $abs(lambda) < 1$, and define $Delta x_k = x_(k+1) - x_k$, $Delta^2 x_k = Delta x_(k+1) - Delta x_k$.
  Then
  #eq[$
    hat(x)_k = x_k - (Delta x_k)^2/(Delta^2 x_k)
  $] <eq:aitken>
  satisfies $hat(x)_k - x^* = O(lambda^(2k))$.
] <prop:aitken-acceleration>

#proof[
  Substituting the expansion into the differences gives
  $
    Delta x_k = C lambda^k (lambda - 1) + O(lambda^(2k)), quad Delta^2 x_k = C lambda^k (lambda - 1)^2 + O(lambda^(2k)).
  $
  Hence $(Delta x_k)^2 slash Delta^2 x_k = C lambda^k + O(lambda^(2k))$, and subtracting this from $x_k$ cancels the leading error term.
]

Aitken's formula needs $lambda$ only through the iterates, so it can be applied to the fixed-point iteration itself.
This turns the acceleration into a method.

Replacing $x_k, x_(k+1), x_(k+2)$ by $x_k, phi(x_k), phi(phi(x_k))$ in @eq:aitken gives the *Steffensen iteration*
#eq[$
  x_(k+1) = x_k - (phi(x_k) - x_k)^2/(phi(phi(x_k)) - 2 phi(x_k) + x_k).
$] <eq:steffensen>

#theorem(name: "Quadratic Convergence of Steffensen's Method")[
  Let $x^*$ be a fixed point of $phi in C^2$ with $phi'(x^*) != 1$.
  Then there is a neighbourhood of $x^*$ on which the iteration @eq:steffensen is defined and converges quadratically to $x^*$.
] <thm:steffensen-convergence>

#proof[
  Write the iteration as $x_(k+1) = G(x_k)$, where
  $
    G(x) = x - (phi(x) - x)^2/(phi(phi(x)) - 2 phi(x) + x).
  $
  A Taylor expansion of the numerator and denominator around $x^*$, or two applications of L'Hôpital's rule, gives $G(x^*) = x^*$ and $G'(x^*) = 0$ when $phi'(x^*) != 1$.
  Since $G$ is continuously differentiable near $x^*$, #link(<prop:fixed-point-order>)[the order proposition] gives quadratic convergence.
]

#caution[
  Both accelerations divide by a second difference.
  When $lambda$ is close to $1$ the denominator is small and the accelerated value is dominated by roundoff; when the iterates are not yet in the asymptotic regime the formula can move away from the root.
  Steffensen's method is still local: with a smooth $phi$ and $phi'(x^*) != 1$, it can accelerate a convergent iteration and can even recover convergence from a locally divergent fixed-point form, but it still needs an initial guess near $x^*$ and a denominator bounded away from zero.
]

#example(name: "Aitken acceleration of a divergent fixed-point form")[
  For $x^3 - x - 1 = 0$ the form $x = phi(x) = x^3 - 1$ has $phi'(x) >= 3$ near the root, so the plain iteration from $x_0 = 1.5$ diverges: $1.5, 2.375, 12.396, dots.c$.
  Applying Aitken's formula once to the first three iterates gives $1.41629$, and iterating the resulting Steffensen map gives
  $
    1.41629, quad 1.35565, quad 1.32895, quad 1.32480, quad 1.324718,
  $
  converging to the root $x^* approx 1.324718$ although the original fixed-point iteration is locally divergent.
] <ex:aitken-x3>

#example(name: "Accelerating a slowly convergent iteration")[
  The equation $x^2 - 2 = 0$ is equivalent to $x = phi(x) = (x + 2)/(x + 1)$, since
  $
    x - phi(x) = (x^2 - 2)/(x + 1).
  $
  At $x^* = sqrt(2)$ one has $phi'(x^*) = -1/(1 + sqrt(2))^2 approx -0.1716$, so the iteration is linear with a small rate.
  Starting from $x_0 = 1$, the plain iteration gives $1.5, 1.4, 1.41667, 1.41379, dots.c$ and needs about $13$ steps to reach $10^(-10)$.
  Aitken's formula applied to these values, and Steffensen's iteration, give
  $
    1.41667, quad 1.41421362, quad 1.41421356,
  $
  so three steps reach the full accuracy of double precision.
] <ex:fixed-point-acceleration>

== Newton's Method // Newton 法

The order proposition suggests a design principle: to obtain order $p$, choose $phi$ whose first $p - 1$ derivatives vanish at the root.
For a simple root the choice $phi(x) = x - f(x)/f'(x)$ achieves this with $p = 2$, and it has a direct geometric meaning.

#definition(name: "Newton's Method")[
  Let $f$ be differentiable and let $f'(x_k) != 0$.
  *Newton's method* generates
  #eq[$
    x_(k+1) = x_k - (f(x_k))/(f'(x_k)).
  $] <eq:newton-update>
] <def:newton-method>

Geometrically, $x_(k+1)$ is the intersection of the tangent at $(x_k, f(x_k))$ with the $x$-axis.
Algebraically, it is the root of the linearization $f(x_k) + f'(x_k)(x - x_k)$ of $f$ at $x_k$.
The iteration function is $phi(x) = x - f(x)/f'(x)$, whose derivative is
$
  phi'(x) = (f(x) f''(x))/(f'(x)^2),
$
so $phi'(x^*) = 0$ at a simple root: the iteration is at least quadratic there.

The failure of the derivative at a multiple root is best described by separating the multiplicity, defined in *Root Isolation and Bisection*.

#theorem(name: "Local Quadratic Convergence of Newton's Method")[
  Let $f in C^2$ on a neighbourhood of a simple root $x^*$, so that $f(x^*) = 0$ and $f'(x^*) != 0$.
  Then there is $delta > 0$ such that for every $x_0$ with $abs(x_0 - x^*) < delta$ the Newton iterates are defined and
  #eq[$
    abs(x_(k+1) - x^*) = abs((f''(xi_k))/(2 f'(x_k))) abs(x_k - x^*)^2
  $] <eq:newton-error>
  for some $xi_k$ between $x_k$ and $x^*$.
  In particular the convergence is quadratic.
] <thm:newton-convergence>

#proof[
  Taylor's formula with Lagrange remainder at $x_k$ gives
  $
    0 = f(x^*) = f(x_k) + f'(x_k)(x^* - x_k) + 1/2 f''(xi_k)(x^* - x_k)^2
  $
  for some $xi_k$ between $x_k$ and $x^*$.
  Dividing by $f'(x_k)$ and rearranging,
  $
    x^* = x_k - (f(x_k))/(f'(x_k)) - (f''(xi_k))/(2 f'(x_k)) (x_k - x^*)^2 = x_(k+1) - (f''(xi_k))/(2 f'(x_k)) (x_k - x^*)^2,
  $
  which is @eq:newton-error.

  Since $f'$ is continuous and $f'(x^*) != 0$, there is a neighbourhood in which $abs(f'(x_k)) >= abs(f'(x^*)) slash 2$ and $abs(f''(xi_k)) <= 2 abs(f''(x^*))$.
  Hence
  $
    abs(x_(k+1) - x^*) <= C abs(x_k - x^*)^2, quad C = (2 abs(f''(x^*)))/(abs(f'(x^*))).
  $
  If $C abs(x_0 - x^*) < 1$, the error decreases and the iterates remain in the neighbourhood, so the estimate holds for every $k$ and the convergence is quadratic.
]

#proposition(name: "Newton's Method at a Multiple Root")[
  Let $x^*$ be a root of multiplicity $m > 1$ of $f in C^2$, and suppose $f'(x_k) != 0$ along the iteration.
  Then Newton's method converges linearly, with
  $
    lim_(k -> oo) (x_(k+1) - x^*)/(x_k - x^*) = 1 - 1/m,
  $
  and the modified iteration
  #eq[$
    x_(k+1) = x_k - m (f(x_k))/(f'(x_k))
  $] <eq:modified-newton>
  converges quadratically.
  If $m$ is not known, set $mu(x) = f(x) slash f'(x)$; then $x^*$ is a simple zero of $mu$, and Newton's method applied to $mu$ is
  #eq[$
    x_(k+1) = x_k - (f(x_k) f'(x_k))/([f'(x_k)]^2 - f(x_k) f''(x_k)),
  $] <eq:newton-mu>
  which converges quadratically near $x^*$ when $f''$ is continuous there.
] <prop:newton-multiple-root>

#proof[
  Write $f(x) = (x - x^*)^m g(x)$ with $g(x^*) != 0$.
  Then $f'(x) = (x - x^*)^(m-1) [m g(x) + (x - x^*) g'(x)]$, so
  $
    (f(x))/(f'(x)) = (x - x^*) (g(x))/(m g(x) + (x - x^*) g'(x)) -> (x - x^*)/m.
  $
  Hence $x_(k+1) - x^* = (x_k - x^*) - f slash f' = (1 - 1 slash m)(x_k - x^*) + o(x_k - x^*)$, which is the stated ratio.
  Replacing $f slash f'$ by $m f slash f'$ removes the factor and leaves $x_(k+1) - x^* = O((x_k - x^*)^2)$.

  For $mu = f slash f'$, the same factorization gives
  $
    mu(x) = (x - x^*) (g(x))/(m g(x) + (x - x^*) g'(x)),
  $
  so $mu(x^*) = 0$ and $mu'(x^*) = 1 slash m != 0$: the root $x^*$ is simple for $mu$.
  Newton's method applied to $mu$ is exactly @eq:newton-mu, and its local quadratic convergence follows from #link(<thm:newton-convergence>)[*Local Quadratic Convergence of Newton's Method*].
]

Since the error ratio tends to $1 - 1 slash m$, the observable ratio of increments tends to the same limit, and for large $k$ the multiplicity can be estimated by
$$
  m approx (1)/(1 - (x_(k+1) - x_k)/(x_k - x_(k-1))).
$$

#example(name: "Newton's method on a double root")[
  For $f(x) = (x^3 - 2)^2$ the root $x^* = root(3, 2)$ has multiplicity $m = 2$.
  Starting from $x_0 = 1.5$, Newton's method gives
  $
    1.398148, quad 1.335642, quad 1.299888, quad 1.280512,
  $
  with errors about $0.1382, 0.0757, 0.0400, 0.0206$: each step halves the error, as the linear rate $1 - 1 slash 2 = 1 slash 2$ predicts.
  The modified iteration @eq:modified-newton with $m = 2$ gives
  $
    1.296296, quad 1.260932, quad 1.25992186,
  $
  recovering quadratic convergence.
] <ex:newton-multiple-root>

#theorem(name: "Global Convergence of Newton's Method")[
  Let $f in C^2[a, b]$ satisfy $f(a) f(b) < 0$, and suppose $f'$ and $f''$ have constant nonzero signs on $[a, b]$.
  Choose $x_0 in [a, b]$ with $f(x_0) f''(x_0) > 0$.
  Then the Newton iterates remain in $[a, b]$ and converge monotonically to the unique root $x^* in (a, b)$ of $f$.
] <thm:newton-global-convergence>

#proof[
  Replacing $f$ by $-f$ if necessary, assume $f' > 0$ on $[a, b]$.
  Then $f$ is strictly increasing and has a unique zero $x^* in (a, b)$.
  If $f'' > 0$, then $f$ is convex; choose $x_0$ with $f(x_0) > 0$, so $x_0 > x^*$.
  Taylor's formula at $x_0$ gives
  $
    0 = f(x^*) = f(x_0) + f'(x_0)(x^* - x_0) + (1)/(2) f''(xi)(x^* - x_0)^2 > f(x_0) + f'(x_0)(x^* - x_0),
  $
  hence $x_1 = x_0 - f(x_0) slash f'(x_0) > x^*$.
  Also $f(x_0) > 0$ and $f'(x_0) > 0$ give $x_1 < x_0$.
  Applying the same argument at $x_1$ gives $x^* < x_2 < x_1$, and induction produces a decreasing sequence bounded below by $x^*$.
  Its limit $L$ satisfies $f(L) = 0$ by continuity, so $L = x^*$.
  The case $f'' < 0$ gives an increasing sequence, and the sign changes of $f'$ and $f''$ are handled symmetrically.
]

#example(name: "Global convergence for $sin x = x slash 2$")[
  Let $f(x) = sin x - x slash 2$ on $[pi slash 2, pi]$.
  There $f(pi slash 2) = 1 - pi slash 4 > 0$ and $f(pi) = -pi slash 2 < 0$, while $f'(x) = cos x - 1 slash 2 < 0$ and $f''(x) = -sin x < 0$ on the interval.
  Taking $x_0 = 2.5$ gives $f(x_0) < 0$ and $f''(x_0) < 0$, so the hypotheses of #link(<thm:newton-global-convergence>)[*Global Convergence of Newton's Method*] hold.
  The Newton iterates decrease monotonically to the unique root $x^* approx 1.895494$.
] <ex:newton-global>

#note(title: "Damped Newton and line search")[
  Quadratic convergence is local, and a full Newton step can leave the basin of attraction; the second example below cycles between two points.
  A *damped* Newton step multiplies the correction by a factor $alpha_k$ with $0 < alpha_k <= 1$:
  $
    x_(k+1) = x_k - alpha_k (f(x_k))/(f'(x_k)),
  $
  with $alpha_k$ chosen by backtracking so that $abs(f(x_(k+1))) < abs(f(x_k))$ whenever possible.
  The resulting method is no longer quadratically convergent in the worst case, but it is far more robust.

  The same word denotes a different algorithm in optimization, where one solves $nabla g = 0$ with the Hessian of $g$ instead of $f'$; that version is developed in *Optimisation Convexe*.
]

#example(name: "Damped Newton on $x^3 - x - 1 = 0$")[
  Starting from $x_0 = 0.6$, the full Newton step gives $x_1 approx 17.9$, far from the root $x^* approx 1.324718$.
  Damped Newton tries $lambda = 1, 1/2, 1/4, dots.c$ until $abs(f(x_(k+1))) < abs(f(x_k))$.
  The accepted steps give
  $
    x_1 = 1.14063 quad (lambda = 1 slash 32), quad x_2 = 1.36681, quad x_3 = 1.32628, quad x_4 = 1.32472,
  $
  approaching the root monotonically where the undamped step diverged.
] <ex:damped-newton>

#example(name: "Newton's method for $root(3, 2)$")[
  For $f(x) = x^3 - 2$ and $x_0 = 3 slash 2$,
  $
    x_1 = 3/2 - (27/8 - 2)/(27/4) = 35/27 approx 1.29630.
  $
  Continuing gives $x_2 approx 1.26093$, $x_3 approx 1.25992186$ and $x_4 approx 1.25992105$.
  The errors are about $2.4 times 10^(-1)$, $3.6 times 10^(-2)$, $1.0 times 10^(-3)$, $8.1 times 10^(-7)$ and $5.2 times 10^(-13)$, so the number of correct digits roughly doubles after the first step.
] <ex:newton-cube-root>

#example(name: "Newton's method can cycle")[
  For $f(x) = x^3 - 2x + 2$ and $x_0 = 0$,
  $
    f(0) = 2, quad f'(0) = -2, quad x_1 = 1,
  $
  and then $f(1) = 1$, $f'(1) = 1$, so $x_2 = 0$.
  The iteration is periodic with period two and never approaches the real root $approx -1.7693$.
  The failure is not caused by a vanishing derivative; it is the global behaviour of the iteration map that is at fault.
] <ex:newton-cycle>

== Secant and Muller Methods // 弦截法与抛物线法

Newton's method needs $f'$.
When the derivative is unavailable or expensive, it can be replaced by the slope of the chord through the last two iterates; this is the secant method.
Replacing the chord by a parabola through the last three iterates gives Müller's method, which also works in the complex plane.

#definition(name: "Secant Method")[
  Let $x_(k-1)$ and $x_k$ be two distinct approximations of a root of $f$.
  The *secant method* generates
  #eq[$
    x_(k+1) = x_k - f(x_k) (x_k - x_(k-1))/(f(x_k) - f(x_(k-1))).
  $] <eq:secant-update>
] <def:secant-method>

The quotient is the divided difference $f[x_(k-1), x_k]$ of *Newton Interpolation and Divided Differences*, so the step is Newton's step with $f'(x_k)$ replaced by the slope of the chord.
Geometrically, $x_(k+1)$ is the intersection of the secant through $(x_(k-1), f(x_(k-1)))$ and $(x_k, f(x_k))$ with the $x$-axis.
Only one new function value is needed per step, because the previous value is reused.

#theorem(name: "Local Convergence of the Secant Method")[
  Let $f in C^2$ near a simple root $x^*$, and let the secant iterates converge to $x^*$.
  Then the errors satisfy
  $
    e_(k+1) approx (f''(x^*))/(2 f'(x^*)) e_k e_(k-1),
  $
  and the convergence is superlinear with order
  $
    p = (1 + sqrt(5))/2 approx 1.618,
  $
  the positive root of $p^2 = p + 1$.
] <thm:secant-convergence>

#proof[
  The secant step is Newton's step with the derivative replaced by the divided difference $f[x_(k-1), x_k]$.
  The interpolation error formula for that difference gives
  $
    f[x_(k-1), x_k] = f'(x^*) + 1/2 f''(x^*)(x_(k-1) + x_k - 2 x^*) + O(e^2),
  $
  and subtracting $x^*$ from the step and dividing by $f'(x^*)$ yields the stated recursion.

  Assume $e_(k+1) = A e_k^p$ asymptotically.
  Then $e_k = A e_(k-1)^p$, so $e_(k-1) = (e_k slash A)^(1 slash p)$, and the recursion becomes
  $
    A e_k^p = C e_k (e_k slash A)^(1 slash p).
  $
  Comparing powers gives $p = 1 + 1 slash p$, that is $p^2 = p + 1$; the positive solution is the golden ratio.
]

#example(name: "Secant versus Newton")[
  Apply both methods to $f(x) = x^3 - 2$.
  Newton from $x_0 = 3 slash 2$ gives $1.29630, 1.26093, 1.25992186, 1.25992105$, with errors $3.6 times 10^(-2)$, $1.0 times 10^(-3)$, $8.1 times 10^(-7)$ and $5.2 times 10^(-13)$.
  The secant method from $x_0 = 2$, $x_1 = 3 slash 2$ gives $1.35135, 1.27471, 1.26094, 1.259933, 1.25992106$, with errors $9.1 times 10^(-2)$, $1.5 times 10^(-2)$, $1.0 times 10^(-3)$, $1.2 times 10^(-5)$ and $9.5 times 10^(-9)$.
  The secant method needs two more steps for the same accuracy, but each step evaluates $f$ once instead of evaluating both $f$ and $f'$.
] <ex:secant-comparison>

#definition(name: "Müller's Method")[
  Let $x_(k-2), x_(k-1), x_k$ be three approximations of a root of $f$, and let $p$ be the quadratic interpolating $f$ at these points.
  *Müller's method* takes $x_(k+1)$ to be the root of $p$ closest to $x_k$.
] <def:muller-method>

Writing the interpolant in the form
$
  p(x) = a (x - x_k)^2 + b (x - x_k) + c
$
with $a = f[x_(k-2), x_(k-1), x_k]$, $b = f[x_(k-1), x_k] + a (x_k - x_(k-1))$ and $c = f(x_k)$, the roots are obtained from the stable quadratic formula
$
  x_(k+1) = x_k - (2 c)/(b plus.minus sqrt(b^2 - 4 a c)),
$
with the sign chosen to maximize the modulus of the denominator.
No derivative is needed, and the square root may be imaginary.

#note(title: "Convergence order of Müller's method")[
  When the iterates converge to a simple root, the order of Müller's method is the real root of $p^3 - p^2 - p - 1 = 0$, approximately $1.84$.
  The order is derived by the same exponent balancing as for the secant method, with a three-term recursion; the proof is longer and is not reproduced here.
  Because the quadratic may have complex roots, the method can reach complex roots from real starting values, which no real secant or bisection iteration can do.
]

#example(name: "A complex root from real data")[
  The polynomial $f(x) = x^4 + 1$ has no real root.
  Müller's method from the real starting values $0, 1, 2$ leaves the real line at the second step and converges to
  $
    0.7071 - 0.7071 "i" = e^(-pi "i" slash 4),
  $
  one of the four complex roots.
  The iterates are $0.6306$, $0.6926 - 0.3476 "i"$, $0.6224 - 0.5260 "i"$, and after eight steps the root is reached to full double precision.
] <ex:muller-complex-root>

#note(title: "False position and Brent's method")[
  The *false position* method keeps a bracket and uses the secant step inside it.
  It always converges in exact arithmetic but typically stalls on one side, so its convergence is linear and can be much slower than the secant method.
  *Brent's method* combines bisection, the secant method and inverse quadratic interpolation: it keeps a bracket at all times, tries the fast interpolating step when it is safe, and falls back to bisection otherwise.
  This is the default of most library root finders, and it illustrates the general design principle: use the bracket for safety and the interpolation for speed.
]

== Comparison of Root-Finding Methods // 求根方法的收敛阶对比

The methods differ in what they assume and what they deliver.
Two notions separate them before any table.

#definition(name: "Local and Global Convergence")[
  An iteration is *locally convergent* at a root $x^*$ if it converges for every starting value in some neighbourhood of $x^*$.
  It is *globally convergent* on an interval $I$ if it converges for every starting value in $I$.
] <def:local-convergence>

#tex-table(
  ("Method", [Order $p$], "Evaluations per step", "Derivative", "Global", "Notes"),
  ("Bisection", [$1$, rate $1 slash 2$], [$1$], "no", "bracket", "certified error, slow"),
  ("Fixed point", [$1$, rate $abs(phi'(x^*))$, or higher], [$1$], "no", "no", [depends on $phi$]),
  ("Newton", [$2$], [1 function, 1 derivative], "yes", "local", [fast, fails if $f' approx 0$]),
  ("Secant", [$1.618$], [$1$], "no", "local", "two starting values"),
  ("Müller", [$1.84$], [$1$], "no", "local", "complex roots"),
  ("Steffensen", [$2$], [$2$], "no", "local", [applied to $phi$]),
)

The table reads as a rate of digit production per function evaluation.
By #link(<prop:digits-per-step>)[*Digits Gained per Step*], an order-$p$ method multiplies the number of correct digits by $p$ at each step.
Newton's method doubles the digits, the secant method multiplies them by $1.618$, and bisection adds $0.301$ digits.
The cost column says what each of these multiplications is paid for, and the robustness column says how much initial information is required.

#note(title: "Attainable accuracy")[
  None of the orders survives at the level of the roundoff error.
  Once the error reaches $u$, further steps cannot improve it, and an iteration may oscillate or wander; this is the finite-precision caution of *Rates of Convergence*.
  A practical stopping rule uses a bracket when one exists, and otherwise combines the increment test with the residual test and a tolerance related to $u$.
  For Newton's method the step $x_(k+1) - x_k$ is asymptotically the previous error, so a small step certifies that the current error is of the order of its square; the increment test is therefore more conservative than it looks.
]

#figure(
  image("img/root-finding-comparison.svg", width: 96%),
  caption: [Comparison of the three information sources on $f(x) = x^3 - 2$. (a) Bisection halves a bracket that always contains the root. (b) Newton follows the tangent at $x_0 = 2$. (c) The secant method follows the chord through $x_0 = 2$ and $x_1 = 3 slash 2$. (d) The errors on a logarithmic scale: the bisection bound is a straight line of slope $log_10(1 slash 2)$, Newton accelerates quadratically, and the secant method lies between them.],
) <fig:root-finding-comparison>

In practice the choice is decided by what is known before the first step.
If a bracket is available and robustness matters, a hybrid such as Brent's method is the default.
If the derivative is available and the initial guess is good, Newton's method is usually the fastest.
If the derivative is unavailable, the secant method is the simplest superlinear choice, and Müller's method adds the ability to reach complex roots.

== Extension: Systems of Nonlinear Equations // 扩展：非线性方程组

The scalar methods extend to $F(x) = 0$ with $F: bb(R)^n -> bb(R)^n$, provided the derivative is replaced by the Jacobian matrix.
The Jacobian is the matrix of partial derivatives of *Analyse Mathématique*, and the Newton step is again the root of the linearization.

#definition(name: "Newton's Method for Systems")[
  Let $F: bb(R)^n -> bb(R)^n$ be differentiable and let $J_F (x^((k)))$ be its Jacobian at $x^((k))$.
  *Newton's method for systems* computes the step $s_k$ from
  #eq[$
    J_F (x^((k))) s_k = -F(x^((k)))
  $] <eq:newton-system>
  and sets $x^((k+1)) = x^((k)) + s_k$.
] <def:newton-system>

Each step requires the solution of a linear system, which is done by the factorizations of *LU and Cholesky Factorizations*; the cost is $O(n^3)$ operations per step for a dense Jacobian.

#theorem(name: "Local Quadratic Convergence for Systems")[
  Let $F in C^2$ on a neighbourhood of a root $x^*$, and suppose $J_F (x^*)$ is invertible.
  Then there is $delta > 0$ such that for every $x^((0))$ with $||x^((0)) - x^*|| < delta$ the Newton iterates are defined and
  $
    ||x^((k+1)) - x^*|| <= C ||x^((k)) - x^*||^2.
  $
] <thm:newton-system-convergence>

#proof[
  The multivariate Taylor formula at $x^((k))$ gives
  $
    0 = F(x^*) = F(x^((k))) + J_F (x^((k)))(x^* - x^((k))) + O(||x^* - x^((k))||^2).
  $
  Writing $e_k = x^((k)) - x^*$, this reads $J_F (x^((k))) e_k = -F(x^((k))) + O(||e_k||^2)$.
  The Newton step solves $J_F (x^((k))) s_k = -F(x^((k)))$, so $s_k = e_k + O(||e_k||^2)$.
  Hence $e_(k+1) = s_k - e_k = O(||e_k||^2)$.

  Since $J_F$ is continuous and $J_F (x^*)$ is invertible, $J_F (x^((k)))$ is invertible near $x^*$ with a bounded inverse, and the constant in the estimate combines this bound with the size of the second derivatives.
  For $x^((0))$ close enough the error decreases and the iterates remain in the neighbourhood where the estimates hold.
]

#example(name: "Newton's method for a $2 times 2$ system")[
  Solve
  $
    f_1(x, y) = x^2 + y^2 - 1 = 0, quad f_2(x, y) = x^2 - y = 0.
  $
  From $(x_0, y_0) = (1, 1)$,
  $
    J_F (1, 1) = mat(2, 2; 2, -1), quad F(1, 1) = (1, 0)^"T",
  $
  and $J_F (1, 1) s = -F(1, 1)$ gives $s = (-1 slash 6, -1 slash 3)^"T"$, hence $(x_1, y_1) = (5 slash 6, 2 slash 3)$.
  The next step gives $(x_2, y_2) = (331 slash 420, 13 slash 21) approx (0.7881, 0.6190)$, and the solution is $y = (sqrt(5) - 1) slash 2 approx 0.6180$, $x = sqrt(y) approx 0.7862$.
  The error decreases from about $4.4 times 10^(-1)$ to $6.8 times 10^(-2)$ and then to $2.2 times 10^(-3)$, as the quadratic estimate predicts.
] <ex:newton-system>

#definition(name: "Broyden's Method")[
  Broyden's method replaces the Jacobian by a matrix $B_k$ updated at each step.
  With $s_k = x^((k+1)) - x^((k))$ and $y_k = F(x^((k+1))) - F(x^((k)))$, the step solves
  $
    B_k s_k = -F(x^((k))),
  $
  and the matrix is updated by the rank-one formula
  #eq[$
    B_(k+1) = B_k + ((y_k - B_k s_k) s_k^"T")/(s_k^"T" s_k).
  $] <eq:broyden-update>
  The initial matrix is $B_0 = J_F (x^((0)))$ or the identity.
] <def:broyden-method>

The update is the unique rank-one correction satisfying the *secant condition* $B_(k+1) s_k = y_k$.
In one dimension it reduces to the secant method.

#note(title: "Local convergence of Broyden's method")[
  Under the hypotheses of the Newton theorem, and with $B_0$ close enough to $J_F (x^*)$, Broyden's method converges locally and superlinearly.
  The proof is a matrix perturbation argument and is not reproduced here.
  In practice the Jacobian is formed once, and with the Sherman–Morrison formula the inverse is updated in $O(n^2)$ operations per step, so the method is much cheaper than forming and factoring a new Jacobian.
]

#note(title: "Steepest descent as a globalization")[
  Newton's method for systems is local and requires a nonsingular Jacobian.
  A globalization strategy minimizes $g(x) = 1/2 ||F(x)||^2$, whose gradient is $nabla g(x) = J_F (x)^"T" F(x)$, by a descent step
  $
    x^((k+1)) = x^((k)) - alpha_k J_F (x^((k)))^"T" F(x^((k))).
  $
  This decreases $g$ for small $alpha_k$, so it is globally convergent under mild assumptions, but only linearly; the standard strategy switches to Newton steps once the iterates are close enough.
  The same gradient/Hessian distinction separates root-finding Newton from the optimization Newton of *Optimisation Convexe*.
]

= Numerical Methods for ODEs: One-Step and Multistep // 常微分方程数值解：单步法与多步法

#counter(math.equation).update(0)

The previous chapter found the zero of a function or of a system of functions.
This chapter finds a function itself: given $f$ and an initial state $y_0$, determine $y$ on $[t_0, T]$ such that
$
  y'(t) = f(t, y(t)), quad y(t_0) = y_0.
$
This is the initial value problem of *Équation Différentielle Ordinaire*, where the Picard–Lindelöf theorem guarantees a unique solution under a Lipschitz condition on $f$.

That theory is quoted here; the numerical problem is to construct approximations $y_n$ to $y(t_n)$ on a grid $t_n = t_0 + n h$.

The construction always starts from the same identity: integrating the differential equation over one step gives
#eq[$
  y(t_(n+1)) = y(t_n) + integral_(t_n)^(t_(n+1)) f(t, y(t)) dif t.
$] <eq:integral-equation>
A numerical method replaces the integral by a quadrature rule, or the differential equation by a difference quotient, and thereby turns the continuous problem into a recurrence for the approximations $y_n$.

Two families organize the chapter.
*One-step methods* compute $y_(n+1)$ from $y_n$ alone: the Euler family in the next section and the Runge–Kutta methods after it.
*Multistep methods* use several previous approximations and are obtained by integrating an interpolating polynomial through past values of $f$; the Adams methods are their prototype.

Both families rely on the tools of Part II, and both are analysed with the second meaning of order distinguished in *Rates of Convergence*, where the small quantity is the step size $h$.

The chapter closes with the convergence theory of *Consistency and Convergence*: a method converges as $h -> 0$ precisely when it is consistent and zero-stable, and its order is then the order of its local truncation error.
The absolute stability of a method at a fixed step size, the stiffness phenomenon and boundary value problems belong to the next chapter.

== One-Step Methods: Euler and Taylor Families // 单步法：Euler 族与 Taylor 法

=== Euler Family // Euler 族

Fix a step $h = (T - t_0) slash N$ and set $t_n = t_0 + n h$ for $n = 0, 1, dots.c, N$.
The approximations are $y_n approx y(t_n)$.

#definition(name: "One-Step Method")[
  Let $f$ be continuous on a strip containing the solution.
  A *one-step method* computes $y_(n+1)$ from $y_n$ alone by
  #eq[$
    y_(n+1) = y_n + h Phi(t_n, y_n, y_(n+1), h),
  $] <eq:one-step-method>
  where $Phi$ is the *increment function*.
  The method is *explicit* if $Phi$ does not depend on $y_(n+1)$, and *implicit* otherwise.
] <def:one-step-method>

The increment function is the average slope that the method attributes to the interval $[t_n, t_(n+1)]$.
Different choices of $Phi$ produce the methods below, and all of them can be read from @eq:integral-equation.

The *explicit Euler method* replaces the integral in @eq:integral-equation by the left endpoint rule:
#eq[$
  y_(n+1) = y_n + h f(t_n, y_n).
$] <eq:explicit-euler>
Geometrically it follows the tangent line at $(t_n, y_n)$ over the step, which is the linear Taylor approximation of $y(t_(n+1))$ at $t_n$.

The *implicit Euler method* uses the right endpoint rule:
#eq[$
  y_(n+1) = y_n + h f(t_(n+1), y_(n+1)).
$] <eq:implicit-euler>
The unknown $y_(n+1)$ appears on both sides, so each step requires the solution of an equation; this is the price of the better stability properties discussed in the next chapter.

The *trapezoidal method* applies the trapezoidal rule of *Newton–Cotes Formulas* to @eq:integral-equation:
#eq[$
  y_(n+1) = y_n + h/2 [f(t_n, y_n) + f(t_(n+1), y_(n+1))].
$] <eq:trapezoidal-method>
It is implicit as well, and its integrand is linear across the step.

The *improved Euler method* (also called Heun's method) makes the trapezoidal method explicit by predicting $y_(n+1)$ with one explicit Euler step:
#eq[$
  y_(n+1)^* = y_n + h f(t_n, y_n), quad
  y_(n+1) = y_n + h/2 [f(t_n, y_n) + f(t_(n+1), y_(n+1)^*)].
$] <eq:improved-euler>
The predictor supplies a right endpoint value, and the corrector is one application of the trapezoidal rule; the result is an explicit method of order two, as shown below.

The trapezoidal equation can also be solved by fixed-point iteration:
#eq[$
  y_(n+1)^((m+1)) = y_n + (h)/(2)[f(t_n, y_n) + f(t_(n+1), y_(n+1)^((m)))].
$] <eq:trapezoidal-fixed-point>
If $f$ is Lipschitz in $y$ with constant $L$, the iteration map is a contraction when $h L slash 2 < 1$.
The improved Euler method is one step of this iteration started from the explicit Euler prediction.

The accuracy of a method is measured by the residual left when the exact solution is substituted into the formula.

#definition(name: "Local Truncation Error and Order")[
  Let $y$ be the exact solution of the initial value problem and let $tau_n$ be defined by
  #eq[$
    tau_n = (y(t_(n+1)) - y(t_n))/h - Phi(t_n, y(t_n), y(t_(n+1)), h).
  $] <eq:local-truncation-error>
  The quantity $tau_n$ is the *local truncation error* of the one-step method @eq:one-step-method at $t_n$.
  The method has *order* $p$ if $tau_n = O(h^p)$ as $h -> 0$ for every sufficiently smooth solution.
] <def:local-truncation-error>

The local error, the error committed in one step starting from exact data at $t_n$, is $h tau_n$: it is $O(h^(p+1))$ for a method of order $p$.
The global error $e_n = y(t_n) - y_n$ accumulates these local errors over $N = O(1 slash h)$ steps and is $O(h^p)$ for a convergent method of order $p$, as proved in *Consistency and Convergence*.
The order $p$ here is the second meaning of order in *Rates of Convergence*: the small quantity is the step size $h$, not the current error of an iteration.

#proposition(name: "Orders of the Euler Family")[
  Let $y in C^3[t_0, T]$ be the exact solution.
  Then the explicit and implicit Euler methods have order $1$, and the trapezoidal and improved Euler methods have order $2$.
  For the two Euler methods the leading terms are $tau_n = 1/2 y''(xi_n) h$ and $tau_n = -1/2 y''(eta_n) h$ respectively.
] <prop:euler-orders>

#proof[
  For the explicit Euler method, Taylor's formula at $t_n$ gives
  $
    y(t_(n+1)) = y(t_n) + h y'(t_n) + h^2/2 y''(xi_n),
  $
  and $y'(t_n) = f(t_n, y(t_n))$, so @eq:local-truncation-error gives $tau_n = 1/2 y''(xi_n) h = O(h)$.

  For the implicit Euler method, expand at $t_(n+1)$ instead:
  $
    y(t_n) = y(t_(n+1)) - h y'(t_(n+1)) + h^2/2 y''(eta_n),
  $
  hence $(y(t_(n+1)) - y(t_n))/h = y'(t_(n+1)) - h/2 y''(eta_n)$ and $tau_n = -1/2 y''(eta_n) h = O(h)$.

  For the trapezoidal method, @eq:integral-equation and #link(<thm:trapezoidal-error>)[*Trapezoidal Rule and Its Error*] give
  $
    y(t_(n+1)) - y(t_n) = h/2 [y'(t_n) + y'(t_(n+1))] - h^3/12 y'''(xi_n),
  $
  so $tau_n = -h^2/12 y'''(xi_n) = O(h^2)$.

  For the improved Euler method, the predictor satisfies $y(t_(n+1)) - y_(n+1)^* = h^2/2 y''(zeta_n)$ when the step starts at $y(t_n)$.
  Since $f$ is Lipschitz in $y$, $f(t_(n+1), y_(n+1)^*) = f(t_(n+1), y(t_(n+1))) + O(h^2)$, and the trapezoidal identity above gives $tau_n = O(h^2)$.
]

#example(name: "The Euler family on a linear test problem")[
  Consider
  $
    y' = y - t^2 + 1, quad y(0) = 1/2, quad t in [0, 1],
  $
  whose exact solution is $y(t) = (t + 1)^2 - 1/2 e^t$, so $y(1) = 2.6408590858$.
  With $h = 1/10$ the four methods give:
  #tex-table(
    ([Method], [$y_(10)$], [Error]),
    ([Explicit Euler], [$2.54375452$], [$9.71 times 10^(-2)$]),
    ([Implicit Euler], [$2.75281120$], [$1.12 times 10^(-1)$]),
    ([Trapezoidal], [$2.63972429$], [$1.14 times 10^(-3)$]),
    ([Improved Euler], [$2.63479729$], [$6.06 times 10^(-3)$]),
  )
  The first two errors are of size $O(h)$, the last two of size $O(h^2)$; halving $h$ divides them by about $2$ and $4$ respectively, as #link(<prop:euler-orders>)[*Orders of the Euler Family*] predicts.
] <ex:euler-family>

#note(title: "Solving an implicit step")[
  An implicit step is an equation for $y_(n+1)$.
  If $Phi$ is Lipschitz in its last argument with constant $L$, the map $y -> y_n + h Phi(t_n, y_n, y, h)$ is a contraction for $h L < 1$, so the equation has a unique solution and fixed-point iteration converges; this is the contraction theorem recalled in *Fixed-Point Iteration and Acceleration*.
  For larger steps, or when $f$ is nonlinear in $y$, one Newton iteration solves the equation with the derivative $1 - h (partial Phi)/(partial y_(n+1))$, which is the scalar Newton method of *Newton's Method*.
  For systems the same equation is solved by the multivariate Newton method, as described in *Systems of ODEs and Higher-Order Equations*.
]

=== Taylor Methods // 泰勒展开法

The Euler family uses only the first derivative at $t_n$; including more terms of the Taylor expansion of $y(t_(n+1))$ about $t_n$ raises the order without evaluating $f$ at interior points.

#definition(name: "Taylor Method of Order $p$")[
  Let $y in C^(p+1)[t_0, T]$ be the solution of $y' = f(t, y)$.
  The *Taylor method of order $p$* is the explicit one-step method
  #eq[$
    y_(n+1) = y_n + sum_(k=1)^p (h^k)/(k!) y^((k))(t_n),
  $] <eq:taylor-method>
  where the derivatives $y^((k))$ are computed along the solution from $y' = f(t, y)$ by the chain rule.
] <def:taylor-method>

The first derivatives are $y' = f$, $y'' = f_t + f f_y$ and $y''' = f_(t t) + 2 f f_(t y) + f^2 f_(y y) + f_y (f_t + f f_y)$.
The number of terms grows rapidly with $p$, which is why high-order Taylor methods are seldom used directly.

#proposition(name: "Order of the Taylor Method")[
  Let $y in C^(p+1)[t_0, T]$ and let $tau_n$ be the local truncation error @eq:local-truncation-error of @eq:taylor-method.
  Then
  $
    tau_n = (h^p)/((p+1)!) y^((p+1))(xi_n) = O(h^p),
  $
  so the method has order $p$.
] <prop:taylor-order>

#proof[
  Taylor's formula at $t_n$ with remainder gives
  $
    y(t_(n+1)) = y(t_n) + sum_(k=1)^p (h^k)/(k!) y^((k))(t_n) + (h^(p+1))/((p+1)!) y^((p+1))(xi_n).
  $
  Subtracting $y(t_n)$ and dividing by $h$ gives the stated local truncation error.
]

#example(name: "Second-order Taylor method")[
  For $y' = y - t^2 + 1$ we have $y'' = f_t + f f_y = -2 t + y - t^2 + 1$, so the second-order Taylor method is
  $
    y_(n+1) = y_n + h(y_n - t_n^2 + 1) + (h^2)/(2)(y_n - t_n^2 - 2 t_n + 1).
  $
  The method is explicit and of order $2$ by #link(<prop:taylor-order>)[*Order of the Taylor Method*]; it differs from the improved Euler method of @eq:improved-euler in how the second-order term is formed.
]

== Runge–Kutta Methods // Runge–Kutta 方法

The Euler family reaches order two at best, while the Taylor methods of *Taylor Methods* reach order $p$ by evaluating derivatives of $f$ along the solution; computing those derivatives becomes impractical beyond low order.
Runge–Kutta methods obtain the same effect without derivatives by evaluating $f$ at several auxiliary points inside the step and combining the values with suitable weights.

#definition(name: "Runge–Kutta Method")[
  An $s$-stage *Runge–Kutta method* has the form
  #eq[$
    y_(n+1) = y_n + h sum_(i=1)^s b_i k_i, quad
    k_i = f(t_n + c_i h, y_n + h sum_(j=1)^s a_(i j) k_j),
  $] <eq:runge-kutta>
  with coefficients $a_(i j)$, $b_i$ and $c_i = sum_(j=1)^s a_(i j)$.
  The coefficients are arranged in the *Butcher tableau*.
  The method is *explicit* if $a_(i j) = 0$ for $j >= i$, and *implicit* otherwise.
] <def:runge-kutta>

For an explicit method the stages are computed in order, each using only the previous stages; for an implicit method all $k_i$ are coupled and a system of equations must be solved at each step.

#proposition(name: "Order Conditions for Runge–Kutta Methods")[
  Let $f$ be sufficiently smooth and let $c_i = sum_j a_(i j)$.
  The method @eq:runge-kutta has order $2$ if and only if
  $
    sum_(i=1)^s b_i = 1, quad sum_(i=1)^s b_i c_i = 1/2,
  $
  order $3$ if in addition
  $
    sum_(i=1)^s b_i c_i^2 = 1/3, quad sum_(i,j=1)^s b_i a_(i j) c_j = 1/6,
  $
  and order $4$ if in addition to all of the above
  #eq[$
    sum_(i=1)^s b_i c_i^3 = 1/4, quad
    sum_(i,j=1)^s b_i c_i a_(i j) c_j = 1/8, quad
    sum_(i,j=1)^s b_i a_(i j) c_j^2 = 1/12, quad
    sum_(i,j,k=1)^s b_i a_(i j) a_(j k) c_k = 1/24.
  $] <eq:rk4-conditions>
] <prop:rk-order-conditions>

#proof[
  Write $D = partial_t + f partial_y$ for differentiation along the solution, so that $y' = f$, $y'' = D f$, $y''' = D^2 f$ and $y'''' = D^3 f$.
  Expanding the stages of @eq:runge-kutta gives
  $
    k_i = f + h c_i D f + O(h^2), quad
    y_(n+1) = y_n + h (sum_i b_i) f + h^2 (sum_i b_i c_i) D f + O(h^3),
  $
  while the exact solution has
  $
    y(t_n + h) = y(t_n) + h f + h^2/2 D f + O(h^3).
  $
  Matching the coefficients of $h f$ and $h^2 D f$ gives the two conditions for order $2$.
  At order $h^3$ the expansion contains two independent combinations of the partial derivatives of $f$, and matching their coefficients gives $sum_i b_i c_i^2 = 1/3$ and $sum_(i,j) b_i a_(i j) c_j = 1/6$.
  The four additional conditions in @eq:rk4-conditions come from the same comparison at order $h^4$.
]

#proposition(name: "Two-Stage Runge–Kutta Methods of Order Two")[
  Consider the two-stage explicit method
  #eq[$
    k_1 = f(t_n, y_n), quad k_2 = f(t_n + a_2 h, y_n + a_2 h k_1), quad
    y_(n+1) = y_n + h(c_1 k_1 + c_2 k_2).
  $] <eq:two-stage-rk>
  It has order $2$ if and only if
  #eq[$
    c_1 + c_2 = 1, quad c_2 a_2 = 1/2.
  $] <eq:two-stage-rk-conditions>
  Two standard choices are:
  - $c_2 = 1/2$, $a_2 = 1$, $c_1 = 1/2$, which gives the modified trapezoidal method, that is, the improved Euler method;
  - $c_2 = 1$, $a_2 = 1/2$, $c_1 = 0$, which gives the modified midpoint method $y_(n+1) = y_n + h f(t_n + h/2, y_n + h/2 f(t_n, y_n))$.
] <prop:two-stage-rk-family>

#proof[
  Expanding the second stage at $(t_n, y_n)$ gives
  $
    k_2 = f + a_2 h (partial_t f + f partial_y f) + O(h^2).
  $
  Hence
  $
    y_(n+1) = y_n + h(c_1 + c_2) f + h^2 c_2 a_2 (partial_t f + f partial_y f) + O(h^3).
  $
  The exact solution satisfies $y(t_n + h) = y_n + h f + (h^2 slash 2)(partial_t f + f partial_y f) + O(h^3)$.
  Comparing the coefficients of $h f$ and $h^2(partial_t f + f partial_y f)$ gives exactly @eq:two-stage-rk-conditions.
]

#definition(name: "Classical Fourth-Order Runge–Kutta Method")[
  The *classical fourth-order Runge–Kutta method* (RK4) is the explicit four-stage method with stages
  #eq[$
    k_1 &= f(t_n, y_n), \
    k_2 &= f(t_n + h/2, y_n + h/2 k_1), \
    k_3 &= f(t_n + h/2, y_n + h/2 k_2), \
    k_4 &= f(t_n + h, y_n + h k_3),
  $] <eq:rk4-stages>
  and update
  #eq[$
    y_(n+1) = y_n + h/6 (k_1 + 2 k_2 + 2 k_3 + k_4).
  $] <eq:rk4>
] <def:classical-rk4>

The Butcher tableau of RK4 is

#tex-table(
  ([$c_i$], [$a_(i 1)$], [$a_(i 2)$], [$a_(i 3)$], [$a_(i 4)$]),
  ([$0$], [$0$], [ ], [ ], [ ]),
  ([$1 slash 2$], [$1 slash 2$], [$0$], [ ], [ ]),
  ([$1 slash 2$], [$0$], [$1 slash 2$], [$0$], [ ]),
  ([$1$], [$0$], [$0$], [$1$], [$0$]),
  ([$b_i$], [$1 slash 6$], [$1 slash 3$], [$1 slash 3$], [$1 slash 6$]),
)

#theorem(name: "Order of the Classical Runge–Kutta Method")[
  Let $f$ be sufficiently smooth.
  The method @eq:rk4 has order $4$: its local truncation error is $O(h^4)$.
] <thm:rk4-order>

#proof[
  The tableau of #link(<def:classical-rk4>)[*Classical Fourth-Order Runge–Kutta Method*] has $c = (0, 1/2, 1/2, 1)$ and $b = (1/6, 1/3, 1/3, 1/6)$.
  We verify the conditions of #link(<prop:rk-order-conditions>)[*Order Conditions for Runge–Kutta Methods*]:
  $
    sum_i b_i = 1, quad
    sum_i b_i c_i = 1/2, quad
    sum_i b_i c_i^2 = 1/3,
  $
  $
    sum_(i,j) b_i a_(i j) c_j = 1/6, quad
    sum_i b_i c_i^3 = 1/4, quad
    sum_(i,j) b_i c_i a_(i j) c_j = 1/8,
  $
  $
    sum_(i,j) b_i a_(i j) c_j^2 = 1/12, quad
    sum_(i,j,k) b_i a_(i j) a_(j k) c_k = 1/24.
  $
  For instance $sum_i b_i c_i = 1/3 times 1/2 + 1/3 times 1/2 + 1/6 times 1 = 1/2$, and $A c = (0, 0, 1/4, 1/2)^"T"$, so $sum_(i,j) b_i a_(i j) c_j = 1/3 times 1/4 + 1/6 times 1/2 = 1/6$; the remaining sums are similar.
]

#example(name: "Runge–Kutta methods on the test problem")[
  On the problem of #link(<ex:euler-family>)[*The Euler family on a linear test problem*] with $h = 1/10$, the explicit Euler, improved Euler and RK4 errors at $t = 1$ are
  #tex-table(
    ([Method], [Error at $h = 1/10$], [Error at $h = 1/20$], [Ratio]),
    ([Explicit Euler], [$9.71 times 10^(-2)$], [$5.02 times 10^(-2)$], [$1.94$]),
    ([Improved Euler], [$6.06 times 10^(-3)$], [$1.55 times 10^(-3)$], [$3.91$]),
    ([RK4], [$2.36 times 10^(-6)$], [$1.50 times 10^(-7)$], [$15.7$]),
  )
  The ratios approach $2$, $4$ and $16$, confirming orders $1$, $2$ and $4$.
] <ex:rk4-comparison>

#definition(name: "Embedded Runge–Kutta Pair")[
  An *embedded pair* consists of two Runge–Kutta methods of orders $p$ and $p + 1$ sharing the same stages $k_i$:
  $
    y_(n+1) = y_n + h sum_(i=1)^s b_i k_i, quad
    hat(y)_(n+1) = y_n + h sum_(i=1)^s hat(b)_i k_i.
  $
] <def:embedded-rk>

#note(title: "Embedded pairs and step-size control")[
  The difference $hat(y)_(n+1) - y_(n+1)$ estimates the local error of the lower-order member of the pair, and it costs no extra evaluations because the stages are shared.
  The classical *Runge–Kutta–Fehlberg* pair RKF45 uses six stages for orders $4$ and $5$; the *Dormand–Prince* pair 5(4) uses seven stages and is the default of many solvers (the pair behind ode45).
  A step is accepted when the scaled error estimate is below a tolerance $"tol"$, and the next step is chosen by
  $
    h_("new") = h ("tol"/"est")^(1/(p+1)),
  $
  clipped by safety factors and a maximum growth factor.
  The estimate controls the local error of one step, not the global error; halving the tolerance does not necessarily halve the global error.
]

#note(title: "Order barriers for explicit Runge–Kutta methods")[
  An explicit $s$-stage Runge–Kutta method cannot have order greater than $s$, and for $s >= 5$ the maximum order is strictly less than $s$: order $5$ requires at least six stages, and order $6$ at least seven.
  The classical RK4 therefore attains the best order per stage among low-order explicit methods, which is one reason for its popularity.
  Implicit Runge–Kutta methods are not subject to this barrier and can reach high order with few stages, at the cost of solving a system at every step.
]

The maximal order of an explicit $s$-stage Runge–Kutta method is summarized as follows:

#tex-table(
  ([$s$], [$1$], [$2$], [$3$], [$4$], [$5$], [$6$], [$7$], [$8$], [$9$]),
  ([Maximal order], [$1$], [$2$], [$3$], [$4$], [$4$], [$5$], [$6$], [$6$], [$7$]),
)

== Multistep Methods // 多步法

A one-step method discards all previous approximations once $y_(n+1)$ is computed.
A multistep method keeps the last $k$ approximations and uses them to reach a higher order without additional evaluations of $f$ inside the current step.
The construction is the quadrature idea of @eq:integral-equation combined with the interpolation theory of *Interpolation Error and Runge Phenomenon*.

#definition(name: "Linear Multistep Method")[
  A *linear $k$-step method* for $y' = f(t, y)$ has the form
  #eq[$
    sum_(j=0)^k alpha_j y_(n+j) = h sum_(j=0)^k beta_j f(t_(n+j), y_(n+j)),
  $] <eq:linear-multistep>
  with $alpha_k != 0$ and $alpha_0$, $beta_0$ not both zero.
  The method is *explicit* if $beta_k = 0$, and *implicit* otherwise.
] <def:linear-multistep>

The coefficient $alpha_k$ is usually normalized to $1$.
The method is explicit when $y_(n+1)$ can be computed from earlier values alone, and implicit when $y_(n+1)$ also appears through $f(t_(n+1), y_(n+1))$.
The polynomials $rho(xi) = sum_(j=0)^k alpha_j xi^j$ and $sigma(xi) = sum_(j=0)^k beta_j xi^j$ are the characteristic polynomials of the method; they govern consistency and stability in *Consistency and Convergence*.

The Adams–Bashforth methods integrate the interpolating polynomial of $f$ through the $k$ past values $f_n, f_(n-1), dots.c, f_(n-k+1)$ over $[t_n, t_(n+1)]$.

#definition(name: "Adams–Bashforth Methods")[
  The *$k$-step Adams–Bashforth method* is
  #eq[$
    y_(n+1) = y_n + h sum_(j=0)^(k-1) b_j f(t_(n-j), y_(n-j)),
  $] <eq:adams-bashforth>
  where $b_j = integral_0^1 ell_(j)(s) dif s$ and $ell_j$ are the Lagrange basis polynomials for the nodes $0, -1, dots.c, -(k-1)$.
] <def:adams-bashforth>

The Adams–Moulton methods add $t_(n+1)$ to the interpolation nodes and are therefore implicit.

#definition(name: "Adams–Moulton Methods")[
  The *$k$-step Adams–Moulton method* is
  #eq[$
    y_(n+1) = y_n + h sum_(j=0)^k c_j f(t_(n+1-j), y_(n+1-j)),
  $] <eq:adams-moulton>
  where $c_j = integral_0^1 hat(ell)_(j)(s) dif s$ and $hat(ell)_j$ are the Lagrange basis polynomials for the nodes $1, 0, -1, dots.c, -(k-1)$.
] <def:adams-moulton>

The coefficients of the first four Adams–Bashforth methods are

#tex-table(
  ([$k$], [$b_0$], [$b_1$], [$b_2$], [$b_3$]),
  ([$1$], [$1$], [ ], [ ], [ ]),
  ([$2$], [$3 slash 2$], [$-1 slash 2$], [ ], [ ]),
  ([$3$], [$23 slash 12$], [$-16 slash 12$], [$5 slash 12$], [ ]),
  ([$4$], [$55 slash 24$], [$-59 slash 24$], [$37 slash 24$], [$-9 slash 24$]),
)

and those of the first four Adams–Moulton methods are

#tex-table(
  ([$k$], [$c_0$], [$c_1$], [$c_2$], [$c_3$], [$c_4$]),
  ([$1$], [$1 slash 2$], [$1 slash 2$], [ ], [ ], [ ]),
  ([$2$], [$5 slash 12$], [$8 slash 12$], [$-1 slash 12$], [ ], [ ]),
  ([$3$], [$9 slash 24$], [$19 slash 24$], [$-5 slash 24$], [$1 slash 24$], [ ]),
  ([$4$], [$251 slash 720$], [$646 slash 720$], [$-264 slash 720$], [$106 slash 720$], [$-19 slash 720$]),
)

The four-step formulas are the ones most often used in practice:
#eq[$
  y_(n+1) = y_n + (h)/(24)[55 f_n - 59 f_(n-1) + 37 f_(n-2) - 9 f_(n-3)]
$] <eq:adams-bashforth-four>
and
#eq[$
  y_(n+1) = y_n + (h)/(24)[9 f_(n+1) + 19 f_n - 5 f_(n-1) + f_(n-2)],
$] <eq:adams-moulton-four>
where $f_j = f(t_j, y_j)$.
The AB4–AM4 predictor–corrector uses @eq:adams-bashforth-four to predict $y_(n+1)^((0))$, evaluates $f_(n+1)^((0))$, and applies @eq:adams-moulton-four once to correct it.

The $k = 1$ Adams–Bashforth method is explicit Euler, and the $k = 1$ Adams–Moulton method is the trapezoidal method.

#theorem(name: "Order of the Adams Methods")[
  Let $f$ be sufficiently smooth.
  The $k$-step Adams–Bashforth method has order $k$, and the $k$-step Adams–Moulton method has order $k + 1$.
] <thm:adams-order>

#proof[
  Let $p$ be the polynomial of degree $k - 1$ that interpolates $f(t, y(t))$ at the nodes $t_n, t_(n-1), dots.c, t_(n-k+1)$.
  By #link(<thm:interpolation-error>)[*Interpolation Error*], for $t in [t_n, t_(n+1)]$,
  $
    f(t, y(t)) - p(t) = (f^((k))(xi_t))/(k!) product_(j=0)^(k-1) (t - t_(n-j)),
  $
  and each factor is $O(h)$, so the right side is $O(h^k)$ uniformly in $t$.
  Since $b_j = integral_0^1 ell_(j)(s) dif s$, the integral of $p$ over $[t_n, t_(n+1)]$ is exactly the sum in @eq:adams-bashforth.
  Integrating @eq:integral-equation and using the interpolation error gives
  $
    y(t_(n+1)) - y(t_n) - h sum_(j=0)^(k-1) b_j f(t_(n-j), y(t_(n-j))) = integral_(t_n)^(t_(n+1)) (f - p) dif t = O(h^(k+1)).
  $
  Dividing by $h$ gives $tau_n = O(h^k)$, so the Adams–Bashforth method has order $k$.

  For the Adams–Moulton method, $p$ interpolates $f(t, y(t))$ at the $k + 1$ nodes $t_(n+1), t_n, dots.c, t_(n-k+1)$.
  The interpolation error now has $k + 1$ factors and is $O(h^(k+1))$, so its integral over the step is $O(h^(k+2))$ and $tau_n = O(h^(k+1))$.
  The order is $k + 1$.
]

#definition(name: "Predictor–Corrector Method")[
  A *predictor–corrector method* uses an explicit formula, the *predictor*, to compute $y_(n+1)^((0))$, evaluates $f_(n+1)^((0)) = f(t_(n+1), y_(n+1)^((0)))$, and then applies an implicit formula, the *corrector*, to obtain $y_(n+1)^((m+1))$:
  #eq[$
    y_(n+1)^((0)) = y_n + h sum_(j=0)^(k-1) b_j f_(n-j), quad
    y_(n+1)^((m+1)) = y_n + h sum_(j=0)^k c_j f_(n+1-j)^((m)),
  $] <eq:predictor-corrector>
  where $f_(n+1)^((m)) = f(t_(n+1), y_(n+1)^((m)))$ and $f_(n+1-j) = f(t_(n+1-j), y_(n+1-j))$ for $j >= 1$.
] <def:predictor-corrector>

In the common PECE scheme, one prediction is followed by one evaluation, one correction and one final evaluation of $f$ at the corrected value for use in the next step.
In practice one correction ($m = 1$) is enough; iterating the corrector to convergence solves the implicit equation, and converges when $h L abs(c_0) < 1$.

#proposition(name: "Order of the Predictor–Corrector Pair")[
  Suppose the predictor has order $k$ and the corrector has order $k + 1$.
  Then the value produced by one correction in @eq:predictor-corrector has local truncation error $O(h^(k+1))$, the same order as the corrector.
] <prop:pece-order>

#proof[
  Let $y$ be the exact solution and let $y_(n+1)^((0))$ be the predictor value computed from exact data at $t_n$.
  Since the predictor has order $k$, its local error is $y_(n+1)^((0)) - y(t_(n+1)) = O(h^(k+1))$.
  The corrector applied to $y_(n+1)^((0))$ differs from the corrector applied to $y(t_(n+1))$ by
  $
    h c_0 [f(t_(n+1), y_(n+1)^((0))) - f(t_(n+1), y(t_(n+1)))] = O(h times h^(k+1)) = O(h^(k+2)),
  $
  by the Lipschitz continuity of $f$ in $y$.
  The corrector applied to the exact value has local truncation error $O(h^(k+1))$, hence local error $O(h^(k+2))$; the difference $O(h^(k+2))$ is of the same size, so the corrected value has local error $O(h^(k+2))$ and order $k + 1$.
]

#note(title: "Starting values")[
  A $k$-step method needs $y_1, dots.c, y_(k-1)$ in addition to $y_0$, and these are not supplied by the initial condition.
  They are generated by a one-step method, usually RK4 or another method of at least order $k$, on the first $k - 1$ steps.
  The starting errors must be at least $O(h^k)$ so that they do not dominate the global error $O(h^k)$ of a $k$-step method; a starter of order $p$ has error $O(h^(p+1))$ on the fixed number of starting steps, so $p >= k - 1$ suffices.
  One-step methods are *self-starting*: they need only $y_0$, which is why they are used both on their own and as starters for multistep methods.
]

#example(name: "Adams methods on the test problem")[
  For the problem of #link(<ex:euler-family>)[*The Euler family on a linear test problem*] with $h = 1/10$, using RK4 for the starting values:
  #tex-table(
    ([Method], [$y_(10)$], [Error]),
    ([AB2], [$2.64559265$], [$4.73 times 10^(-3)$]),
    ([AB2–AM2, PECE], [$2.64100337$], [$1.44 times 10^(-4)$]),
    ([AB4], [$2.64088638$], [$2.73 times 10^(-5)$]),
    ([RK4], [$2.64085672$], [$2.36 times 10^(-6)$]),
  )
  The AB2–AM2 pair is third order, since the AM2 corrector is third order; the AB4 method is fourth order, with an error about ten times the RK4 error at the same step, while each step costs one new evaluation of $f$ once it is started.
] <ex:adams-methods>

#figure(
  image("img/adams-construction.svg", width: 82%),
  caption: [Construction of the Adams formulas on the step $[t_n, t_(n+1)]$. The exact integrand $f(t, y(t))$ is replaced by the cubic interpolant through the four past values (Adams–Bashforth) or by the quartic interpolant that also uses $t_(n+1)$ (Adams–Moulton); the area under the interpolant over the step is the increment of $y$.],
) <fig:adams-construction>

== Systems of ODEs and Higher-Order Equations // 方程组与高阶方程

Every method so far was written for a scalar equation.
The formulas carry over unchanged to a system, because they only use addition, scalar multiplication and evaluation of $f$.

#eq[$
  y' = f(t, y), quad y(t_0) = y_0, quad y in bb(R)^m,
$] <eq:vector-ivp>

Here $y = (y_1, dots.c, y_m)^"T"$ and $f: [t_0, T] times bb(R)^m -> bb(R)^m$.
The existence and uniqueness theorem of *Équation Différentielle Ordinaire* applies under a Lipschitz condition $||f(t, y) - f(t, z)|| <= L ||y - z||$, with any norm of *Matrix Preliminaries*.
The one-step and multistep formulas are applied componentwise; the Runge–Kutta stages $k_i$ are vectors and the Butcher tableau is unchanged.
The error and order definitions use the norm $||y(t_n) - y_n||$.

A higher-order equation
$
  y^((m)) = g(t, y, y', dots.c, y^((m-1)))
$
is converted into a first-order system by setting $u_1 = y$, $u_2 = y'$, $dots.c$, $u_m = y^((m-1))$.
The system is
#eq[$
  u_1' = u_2, quad u_2' = u_3, quad dots.c, quad u_(m-1)' = u_m, quad u_m' = g(t, u_1, dots.c, u_m),
$] <eq:higher-order-system>
with initial values $u_1(t_0) = y_0$, $u_2(t_0) = y_0'$, $dots.c$, $u_(m)(t_0) = y_0^((m-1))$.
This is the equivalence theorem of *Équation Différentielle Ordinaire*, written in the variables used by the numerical methods; no theory is reproved here.

#example(name: "The harmonic oscillator as a first-order system")[
  The equation $y'' + y = 0$ with $y(0) = 1$ and $y'(0) = 0$ becomes, with $u_1 = y$ and $u_2 = y'$,
  $
    u_1' = u_2, quad u_2' = -u_1, quad (u_1(0), u_2(0)) = (1, 0).
  $
  Applying RK4 with $h = 0.1$ gives $u_1(1) approx 0.54030297$ against $cos 1 approx 0.54030231$, an error $6.6 times 10^(-7)$.
  Halving $h$ reduces the error to $4.3 times 10^(-8)$, a factor about $16$; the energy $1/2(u_1^2 + u_2^2)$ equals $0.5$ to within $7 times 10^(-8)$.
  The near conservation of energy is a consequence of the fourth-order accuracy on this smooth periodic orbit, not an exact invariant of the discrete method.
] <ex:harmonic-oscillator>

#note(title: "Implicit steps for systems")[
  For a system, an implicit step
  $
    y_(n+1) = y_n + h Phi(t_n, y_n, y_(n+1), h)
  $
  is a system of $m$ nonlinear equations for the $m$ components of $y_(n+1)$.
  Newton's method of *Systems of Nonlinear Equations* solves it: with $G(y) = y - y_n - h Phi(t_n, y_n, y, h)$, the iteration is
  $
    (I - h (partial Phi)/(partial y)(t_n, y_n, y^((k)), h)) Delta y^((k)) = -G(y^((k))),
  $
  and each iteration requires a linear solve of size $m$, done by the LU factorization of *LU and Cholesky Factorizations*.
  For the trapezoidal method $Phi = 1/2 [f(t_n, y_n) + f(t, y)]$, so the Jacobian is $I - h/2 (partial f)/(partial y)$; for implicit Euler it is $I - h (partial f)/(partial y)$.
  This is where the root-finding methods of the previous chapter enter the numerical solution of differential equations.
]

== Consistency and Convergence // 相容性与收敛性

The examples of the previous sections suggest that the global error decreases like $h^p$ when the method has order $p$.
This section states and proves when that happens, and shows that consistency alone is not enough.

#definition(name: "Convergence of a Numerical Method")[
  Let $y_n$ be the numerical solution on $[t_0, T]$ with step $h = (T - t_0) slash N$.
  The method is *convergent* if
  $
    max_(0 <= n <= N) ||y_n - y(t_n)|| -> 0 quad "as" h -> 0,
  $
  and it has *order* $p$ if the maximum is $O(h^p)$.
  For a $k$-step method the starting values $y_0, dots.c, y_(k-1)$ are part of the numerical solution; convergence also requires $max_(0 <= n < k) ||y_n - y(t_n)|| -> 0$ as $h -> 0$.
] <def:ode-convergence>

#definition(name: "Truncation Error of a Linear Multistep Method")[
  For the linear multistep method @eq:linear-multistep and the exact solution $y$, the *local truncation error* at $t_n$ is
  #eq[$
    tau_n = 1/h sum_(j=0)^k [alpha_j y(t_(n+j)) - h beta_j f(t_(n+j), y(t_(n+j)))].
  $] <eq:lmm-truncation-error>
  The method has *order* $p$ if $tau_n = O(h^p)$.
] <def:lmm-truncation-error>

For $k = 1$ this is exactly @eq:local-truncation-error with $Phi = beta_0 f(t_n, y_n) + beta_1 f(t_(n+1), y_(n+1))$.

#proposition(name: "Consistency Conditions")[
  Let $rho(xi) = sum_(j=0)^k alpha_j xi^j$ and $sigma(xi) = sum_(j=0)^k beta_j xi^j$.
  A linear multistep method is *consistent* (has order at least $1$) if and only if
  #eq[$
    rho(1) = 0, quad rho'(1) = sigma(1).
  $] <eq:consistency-conditions>
  It has order at least $2$ if in addition
  $
    rho''(1) + rho'(1) = 2 sigma'(1).
  $
] <prop:lmm-consistency>

#proof[
  Expand $y(t_(n+j))$ and $y'(t_(n+j))$ at $t_n$:
  $
    y(t_(n+j)) = y(t_n) + j h y'(t_n) + (j h)^2/2 y''(t_n) + O(h^3),
  $
  and $f(t_(n+j), y(t_(n+j))) = y'(t_(n+j)) = y'(t_n) + j h y''(t_n) + O(h^2)$.
  Substituting into @eq:lmm-truncation-error gives
  $
    tau_n = (rho(1))/h y(t_n) + [rho'(1) - sigma(1)] y'(t_n) + h [(rho''(1) + rho'(1))/2 - sigma'(1)] y''(t_n) + O(h^2),
  $
  where $sum_j j alpha_j = rho'(1)$, $sum_j j^2 alpha_j = rho''(1) + rho'(1)$ and $sum_j j beta_j = sigma'(1)$.
  For $tau_n = O(h)$ the coefficients of $h^(-1)$ and $h^0$ must vanish, which is @eq:consistency-conditions; order $2$ requires the coefficient of $h$ to vanish as well.
]

#definition(name: "Zero-Stability")[
  A linear multistep method is *zero-stable* if every root $xi$ of $rho$ satisfies $abs(xi) <= 1$, and every root with $abs(xi) = 1$ is simple.
  This is the *root condition*.
] <def:zero-stability>

The name refers to the test equation $y' = 0$, for which the method reduces to the homogeneous recurrence $sum_j alpha_j y_(n+j) = 0$; its solutions are combinations of $n^m xi^n$ and remain bounded precisely under the root condition.

#definition(name: "Stability with Respect to Initial Values")[
  A numerical method is *stable with respect to perturbations of the initial values* if for every $T > t_0$ there is a constant $C$ independent of $h$ such that two numerical solutions on $[t_0, T]$ whose initial data (the first $k$ values for a $k$-step method) differ by at most $delta$ satisfy
  $
    max_n ||u_n - v_n|| <= C delta
  $
  for all sufficiently small $h$.
] <def:initial-value-stability>

For a linear multistep method, zero-stability is equivalent to stability with respect to initial values; this is the stability half of #link(<thm:dahlquist-equivalence>)[*Dahlquist Equivalence Theorem*].

#theorem(name: "Convergence of One-Step Methods")[
  Let $Phi(t, y, h)$ be continuous and Lipschitz in $y$ with constant $L$, and consider the explicit one-step method $y_(n+1) = y_n + h Phi(t_n, y_n, h)$.
  Suppose the local truncation error satisfies $abs(tau_n) <= tau$ for all $n$ and all sufficiently small $h$.
  Then the global error satisfies
  $
    abs(y_n - y(t_n)) <= (tau)/L (e^(L(t_n - t_0)) - 1)
  $
  when $L > 0$, and in particular the method converges with order $p$ whenever it has order $p$.
] <thm:one-step-convergence>

#proof[
  Let $e_n = y(t_n) - y_n$.
  Then
  $
    e_(n+1) = [y(t_(n+1)) - y(t_n) - h Phi(t_n, y(t_n), h)] + [y(t_n) - y_n] + h[Phi(t_n, y(t_n), h) - Phi(t_n, y_n, h)].
  $
  The first bracket is $h tau_n$ by @eq:local-truncation-error, the second is $e_n$, and the third is bounded by $h L abs(e_n)$.
  Hence
  #eq[$
    abs(e_(n+1)) <= (1 + h L) abs(e_n) + h tau, quad e_0 = 0.
  $] <eq:one-step-error-recursion>
  Induction gives
  $
    abs(e_n) <= tau/L [(1 + h L)^n - 1] <= tau/L (e^(L n h) - 1) = tau/L (e^(L(t_n - t_0)) - 1),
  $
  using $1 + x <= e^x$ for $x = h L$.
  If the method has order $p$, then $tau = O(h^p)$ and the right side is $O(h^p)$.
]

#example(name: "Convergence of the classical Runge–Kutta method")[
  Let $f$ be Lipschitz in $y$ with constant $L$ and sufficiently smooth.
  Each stage of #link(<def:classical-rk4>)[*Classical Fourth-Order Runge–Kutta Method*] is a composition of Lipschitz maps, so the RK4 increment function $Phi$ is Lipschitz in $y$ with a constant $L_Phi = L(1 + O(h L))$, uniformly bounded for small $h$.
  Its local truncation error is $O(h^4)$ by #link(<thm:rk4-order>)[*Order of the Classical Runge–Kutta Method*], so the one-step convergence theorem applies with $p = 4$ and gives global error $O(h^4)$.
] <ex:rk4-convergence>

For an implicit method the equation for $y_(n+1)$ can be solved uniquely when $h L$ is small, and the same argument with $L$ replaced by $2 L$ gives the same conclusion.

#theorem(name: "Dahlquist Equivalence Theorem")[
  A linear multistep method is convergent if and only if it is consistent and zero-stable.
  Moreover, if it is zero-stable and has order $p$, then the global error is $O(h^p)$.
] <thm:dahlquist-equivalence>

#proof(name: "sketch")[
  *Sufficiency.* Let $e_n = y(t_n) - y_n$.
  Substituting @eq:lmm-truncation-error into @eq:linear-multistep shows that $e_n$ satisfies the inhomogeneous linear recurrence
  $
    sum_(j=0)^k alpha_j e_(n+j) = h sum_(j=0)^k beta_j [f(t_(n+j), y(t_(n+j))) - f(t_(n+j), y_(n+j))] + h tau_n.
  $
  The root condition implies that the powers of the companion matrix of the recurrence are bounded uniformly in $h$; hence the perturbation of the starting values and the forcing terms $h tau_n$ are propagated with a bounded factor.
  Summing the forcing terms over the $N = O(1 slash h)$ steps gives $max_n abs(e_n) <= C (sum_j h abs(tau_j) + "starting error")$, which is $O(h^p)$ if the method has order $p$ and the starting values are accurate to $O(h^p)$.

  *Necessity.* If $rho$ has a root with $abs(xi) > 1$, apply the method to $y' = 0$ with $y_0 = 1$ and a small perturbation of $y_1$; the perturbation grows like $abs(xi)^n$ and the method does not converge.
  If a root on the unit circle is multiple, the perturbation grows like $n$, which also prevents convergence.
  If the method is not consistent, then $tau_n$ does not tend to zero, and even exact starting data produce an error that does not vanish.
]

#note(title: "The order barrier")[
  Dahlquist's first barrier states that a zero-stable $k$-step linear multistep method has order at most $k + 2$, and at most $k + 1$ when $k$ is even; an explicit $k$-step method has order at most $k$.
  The Adams methods attain the bounds: the $k$-step Adams–Bashforth method has order $k$ and the $k$-step Adams–Moulton method has order $k + 1$.
  The barrier is the reason why the order of a multistep method cannot be increased indefinitely at fixed $k$ without losing zero-stability.
]

#example(name: "Global errors and observed orders")[
  For $y' = y - t^2 + 1$, $y(0) = 1/2$ on $[0, 1]$, the errors at $T = 1$ are:
  #tex-table(
    ([$h$], [Euler], [Improved Euler], [RK4], [AB2]),
    ([$1 slash 10$], [$9.71 times 10^(-2)$], [$6.06 times 10^(-3)$], [$2.36 times 10^(-6)$], [$4.73 times 10^(-3)$]),
    ([$1 slash 20$], [$5.02 times 10^(-2)$], [$1.55 times 10^(-3)$], [$1.50 times 10^(-7)$], [$1.30 times 10^(-3)$]),
    ([$1 slash 40$], [$2.55 times 10^(-2)$], [$3.91 times 10^(-4)$], [$9.48 times 10^(-9)$], [$3.40 times 10^(-4)$]),
  )
  Halving $h$ reduces the errors by factors about $2$, $4$, $16$ and $4$, confirming orders $1$, $2$, $4$ and $2$.
  The AB2 values use RK4 for the starting value.
] <ex:ode-convergence>

#figure(
  image("img/ode-convergence.svg", width: 80%),
  caption: [Global errors at $t = 1$ for $y' = y - t^2 + 1$, $y(0) = 1/2$, as functions of the step size $h$ on a log-log scale. The slopes $1$, $2$, $4$ and $2$ are the orders of explicit Euler, improved Euler, RK4 and AB2.],
) <fig:ode-convergence>

#example(name: "A consistent but unstable method")[
  Consider the two-step method
  $
    y_(n+1) = 4 y_n - 3 y_(n-1) - 2 h f(t_n, y_n).
  $
  Its characteristic polynomials are $rho(xi) = xi^2 - 4 xi + 3 = (xi - 1)(xi - 3)$ and $sigma(xi) = -2 xi$.
  Since $rho(1) = 0$ and $rho'(1) = 2 - 4 = -2 = sigma(1)$, the method is consistent by #link(<prop:lmm-consistency>)[*Consistency Conditions*].
  The root $xi = 3$ lies outside the unit circle, so the method is not zero-stable and, by #link(<thm:dahlquist-equivalence>)[*Dahlquist Equivalence Theorem*], not convergent.
  Applied to $y' = -y$, $y(0) = 1$ with $h = 0.05$ and a perturbation $10^(-8)$ in $y_1$, the numerical value at $t = 1$ is about $-9.0 times 10^6$ instead of $e^(-1) approx 0.368$; the perturbation is amplified by a factor close to $3$ at each step.
] <ex:unstable-lmm>

#note(title: "Convergence versus absolute stability")[
  Convergence is a statement about $h -> 0$ with the final time $T$ fixed; it says nothing about the error at a fixed positive $h$.
  For the test equation $y' = lambda y$, the growth factor of explicit Euler is $1 + h lambda$, and the method is convergent for every fixed $lambda$ as $h -> 0$, yet for a fixed $h$ the factor exceeds one in magnitude whenever $h > 2 slash abs(lambda)$.
  The analysis of such restrictions, the stability regions and the methods that avoid them is the subject of *Absolute Stability and Stability Regions* and *Stiff Equations and BDF Methods*.
  In particular, a convergent method can be useless for a stiff problem at a step size chosen for accuracy.
]

The chapter constructed the Euler family and Runge–Kutta methods as one-step methods, the Adams methods as multistep methods, and extended both to systems and higher-order equations.
The convergence theory identified consistency and zero-stability as the two properties that make a method converge, and the order of the local truncation error as the order of the global error.
The next chapter turns to the behaviour at a fixed step size, where stability rather than consistency decides whether a method is usable.

= Stability, Stiff Equations and Boundary Value Problems // 稳定性、刚性方程与边值问题

#counter(math.equation).update(0)

The previous chapter studied numerical methods for the initial value problem as $h -> 0$.
It left two questions open.
The first is what happens at a fixed step size: a method that converges may still produce a growing numerical solution when $h$ is too large.
The second is how to solve a boundary value problem, where conditions are imposed at both ends of the interval and no initial slope is given.

The first question is answered by absolute stability.
On the model equation $y' = lambda y$ the numerical solution is multiplied by a factor $R(h lambda)$ at each step, and the method is usable only when this factor has modulus at most one.
The set of admissible $z = h lambda$ is the stability region of the method.
For a stiff equation the eigenvalues of the problem have very different magnitudes, and the step size of an explicit method is restricted by the largest one; the backward differentiation formulas are designed for this situation.

The second question leads to boundary value problems:
- *Shooting methods* turn a boundary condition at $b$ into an equation for the missing initial slope, solved by Newton's method of *Nonlinear Equations* while each trial integration is done by the Runge–Kutta method of *Runge–Kutta Methods*.
- *Finite difference methods* replace the derivatives by central differences and produce a tridiagonal linear system, solved by the Thomas algorithm of *Tridiagonal Systems and Thomas Algorithm*, or a nonlinear system solved by Newton's method.
- *Spline collocation* returns to *Cubic Splines*; the chapter closes with Sturm–Liouville eigenvalue problems, discretized into symmetric tridiagonal eigenvalue problems of *Eigenvalue Problems*.

== Absolute Stability and Stability Regions // 绝对稳定性与稳定域

Convergence concerns the limit $h -> 0$ with the final time fixed.
At a fixed positive $h$, the error of a convergent method may still grow from step to step, and the reason is already visible on the simplest equation.

#definition(name: "Stability Function")[
  Consider the test equation $y' = lambda y$, $lambda in bb(C)$, and a one-step method @eq:one-step-method with increment function $Phi$.
  Applying the method to $y' = lambda y$ gives
  #eq[$
    y_(n+1) = R(z) y_n, quad z = h lambda,
  $] <eq:stability-function>
  where the function $R$ is the *stability function* of the method.
] <def:stability-function>

For the methods of *One-Step Methods: Euler and Taylor Families* and *Runge–Kutta Methods* the stability functions are:

#tex-table(
  ([Method], [$R(z)$], [Stability region], [Real interval]),
  ([Explicit Euler], [$1 + z$], [$abs(1 + z) <= 1$], [$[-2, 0]$]),
  ([Implicit Euler], [$1/(1 - z)$], [$abs(1 - z) >= 1$], [$(-oo, 0]$]),
  ([Improved Euler], [$1 + z + z^2/2$], [$abs(R(z)) <= 1$], [$[-2, 0]$]),
  ([Trapezoidal], [$(1 + z/2)/(1 - z/2)$], [$Re z <= 0$], [$(-oo, 0]$]),
  ([RK4], [$1 + z + z^2/2 + z^3/6 + z^4/24$], [$abs(R(z)) <= 1$], [$approx [-2.78, 0]$]),
)

The RK4 stability function is the fourth-degree truncation of $e^z$; for an explicit $s$-stage Runge–Kutta method, $R$ is a polynomial of degree at most $s$.
The last column gives the real absolute stability intervals; the intervals of the explicit methods are bounded, while implicit Euler and the trapezoidal method are stable on the whole negative real axis.

#definition(name: "Absolute Stability")[
  A one-step method is *absolutely stable* for a given $z = h lambda$ if $abs(R(z)) <= 1$.
  The set
  #eq[$
    S = {z in bb(C) : abs(R(z)) <= 1}
  $] <eq:absolute-stability>
  is its *stability region*.
  For a linear multistep method @eq:linear-multistep, absolute stability at $z$ means that every root $xi$ of
  $
    rho(xi) - z sigma(xi) = 0
  $
  satisfies $abs(xi) <= 1$, and every root with $abs(xi) = 1$ is simple.
] <def:absolute-stability>

For $Re lambda < 0$ the exact solution decays; absolute stability is the requirement that the numerical solution does not grow.
The boundary of $S$ is the curve $abs(R(z)) = 1$ for one-step methods, and the root locus $z = rho(xi)/sigma(xi)$ with $abs(xi) = 1$ for multistep methods.
The next two definitions isolate the methods that work for every stable eigenvalue without a restriction on $h$.

#definition(name: "A-Stability")[
  A method is *A-stable* if its stability region contains the closed left half-plane $Re z <= 0$.
] <def:a-stability>

#definition(name: "L-Stability")[
  An A-stable method is *L-stable* if in addition $R(z) -> 0$ as $abs(z) -> oo$ with $Re z <= 0$; for a multistep method the amplification factor is required to tend to zero.
] <def:l-stability>

Implicit Euler is A- and L-stable.
The trapezoidal method is A-stable but not L-stable, since $R(z) -> -1$ along the negative real axis.

#note(title: "A-stability versus L-stability")[
  On $y' = lambda y$ with $z = -100$, implicit Euler gives $R(-100) = 1/101 approx 0.0099$, so a fast transient is damped in one step.
  The trapezoidal method gives $R(-100) = -0.9608$, so the amplitude barely decays and changes sign at every step: the method is stable but oscillatory.
  This is why L-stability is the stronger requirement for very stiff problems, where the solution should decay to a slow manifold instead of oscillating around it.
]

#theorem(name: "Stability Region of Explicit Methods")[
  Let $R$ be a polynomial of degree at least one.
  Then the set ${z : abs(R(z)) <= 1}$ is bounded.
  In particular no explicit Runge–Kutta method is A-stable, and for explicit Euler the real stability interval is $-2 <= h lambda <= 0$.
] <thm:explicit-stability-region>

#proof[
  A nonconstant polynomial tends to infinity in modulus as $abs(z) -> oo$, so $abs(R(z)) <= 1$ can hold only on a bounded set.
  For explicit Euler $R(z) = 1 + z$, and $abs(1 + z) <= 1$ is the closed disk with centre $-1$ and radius $1$, whose intersection with the real axis is $[-2, 0]$.
  The stability function of an explicit $s$-stage Runge–Kutta method is a polynomial in $z$ of degree at most $s$, so the same argument applies.
]

For a real negative eigenvalue $lambda < 0$, explicit Euler therefore requires $h <= 2 slash abs(lambda)$.
Implicit Euler and the trapezoidal method are A-stable and have no such restriction; their accuracy still degrades when $h lambda$ is large.

#theorem(name: "Dahlquist's Second Barrier")[
  An A-stable linear multistep method has order at most $2$.
  Among the A-stable linear multistep methods of order $2$, the trapezoidal method has the smallest error constant.
] <thm:dahlquist-second-barrier>

The theorem is the second of Dahlquist's barriers; its proof is a root-locus analysis of $rho(xi) - z sigma(xi)$ and is not reproduced here.
The barrier applies to linear multistep methods only.

#note(title: "Implicit Runge–Kutta methods and the second barrier")[
  Implicit Runge–Kutta methods are not linear multistep methods and are not subject to the order barrier.
  The Gauss–Legendre collocation methods with $s$ stages are implicit Runge–Kutta methods of order $2s$ and are A-stable.
  They reach high order at the price of a fully coupled system of stages, which is solved by Newton's method and a linear solve at every step.
]

#figure(
  image("img/stability-regions.svg", width: 82%),
  caption: [Stability regions in the complex $z = h lambda$ plane for four methods: (a) explicit Euler, the disk $abs(1 + z) <= 1$; (b) implicit Euler, the exterior of the disk $abs(1 - z) <= 1$; (c) trapezoidal method, the left half-plane; (d) RK4, the set $abs(R(z)) <= 1$. The shaded part is the stability region.],
) <fig:stability-regions>

== Stiff Equations and BDF Methods // 刚性方程与 BDF 方法

A problem is stiff when its solution is smooth on the scale of interest but the Jacobian has eigenvalues of very large magnitude, so explicit methods are forced to take tiny steps.

#definition(name: "Stiff Equation")[
  The initial value problem $y' = f(t, y)$ is *stiff* on $[t_0, T]$ if the eigenvalues $lambda_i$ of the Jacobian $(partial f)/(partial y)$ along the solution have negative real parts and the *stiffness ratio*
  #eq[$
    (max_i abs(Re lambda_i))/(min_i abs(Re lambda_i))
  $] <eq:stiff-ratio>
  is large.
  The solution varies on a scale much slower than the reciprocal of the largest $abs(Re lambda_i)$.
] <def:stiff-equation>

For a linear system $y' = A y$ the ratio uses the eigenvalues of $A$; for a nonlinear problem the Jacobian may vary with $t$, and the ratio is taken over the interval.
The definition is operational: there is no sharp threshold separating stiff from non-stiff problems, and the practical test is whether an explicit method is forced to use a step far smaller than accuracy requires.

#example(name: "Explicit Euler on a stiff equation")[
  For
  $
    y' = -100(y - cos t) - sin t, quad y(0) = 1,
  $
  the exact solution is $y(t) = cos t$, and the Jacobian is $-100$.
  Explicit Euler is stable only for $h <= 2 slash 100 = 0.02$.
  With $h = 0.021$ the method oscillates with growing amplitude and gives $y(1) approx 0.52342$ instead of $cos 1 approx 0.54030$.
  With $h = 0.03$ the oscillation is violent; the step size is dictated by stability, not by the accuracy needed for $cos t$.
  Implicit Euler, being A-stable, has no such restriction: with $h = 0.1$ its error at $t = 1$ is $2.88 times 10^(-4)$.
] <ex:stiff-explicit>

The backward differentiation formulas replace the derivative at $t_(n+1)$ by the derivative of the polynomial interpolating the recent values of $y$.

#definition(name: "Backward Differentiation Formula")[
  A *$k$-step backward differentiation formula* (BDF) has the form
  #eq[$
    sum_(j=0)^k alpha_j y_(n+1-j) = h beta f(t_(n+1), y_(n+1)),
  $] <eq:bdf>
  where the coefficients are determined by differentiating at $t_(n+1)$ the interpolating polynomial of degree $k$ through the values $y_(n+1), y_n, dots.c, y_(n-k+1)$.
] <def:bdf>

The coefficients of the BDF methods up to $k = 6$ are:

#tex-table(
  ([$k$], [$alpha_0$], [$alpha_1$], [$alpha_2$], [$alpha_3$], [$alpha_4$], [$alpha_5$], [$alpha_6$], [$beta$]),
  ([$1$], [$1$], [$-1$], [ ], [ ], [ ], [ ], [ ], [$1$]),
  ([$2$], [$3 slash 2$], [$-2$], [$1 slash 2$], [ ], [ ], [ ], [ ], [$1$]),
  ([$3$], [$11 slash 6$], [$-3$], [$3 slash 2$], [$-1 slash 3$], [ ], [ ], [ ], [$1$]),
  ([$4$], [$25 slash 12$], [$-4$], [$3$], [$-4 slash 3$], [$1 slash 4$], [ ], [ ], [$1$]),
  ([$5$], [$137 slash 60$], [$-5$], [$5$], [$-10 slash 3$], [$5 slash 4$], [$-1 slash 5$], [ ], [$1$]),
  ([$6$], [$147 slash 60$], [$-6$], [$15 slash 2$], [$-20 slash 3$], [$15 slash 4$], [$-6 slash 5$], [$1 slash 6$], [$1$]),
)

The $k = 1$ formula is implicit Euler, and the $k = 2$ formula is
$
  3/2 y_(n+1) - 2 y_n + 1/2 y_(n-1) = h f(t_(n+1), y_(n+1)).
$

#theorem(name: "Properties of the BDF Methods")[
  The $k$-step BDF method has order $k$.
  It is zero-stable for $k <= 6$ and not zero-stable for $k >= 7$.
  It is A-stable only for $k = 1, 2$; for $k = 3, 4, 5, 6$ it is $A(alpha)$-stable with angles about $86$, $73$, $52$ and $18$ degrees respectively.
  The methods with $k = 1, 2$ are L-stable.
] <thm:bdf-properties>

#proof[
  Let $p$ be the interpolating polynomial of degree $k$ through $y(t_(n+1)), y(t_n), dots.c, y(t_(n-k+1))$.
  By the derivative form of the interpolation error, $y'(t_(n+1)) - p'(t_(n+1)) = O(h^k)$ for $y in C^(k+1)$.
  Since @eq:bdf sets $p'(t_(n+1)) = f(t_(n+1), y_(n+1))$, the local truncation error is $O(h^k)$ and the order is $k$.

  The zero-stability statement is the root condition for the polynomial $rho$ of each method: it holds for $k <= 6$ and fails at $k = 7$, where a root crosses the unit circle.
  The A-stability statement follows by checking the boundary $z = rho(e^(i theta))/sigma(e^(i theta))$: it contains the left half-plane for $k = 1, 2$ and leaves it for $k >= 3$, leaving a sector $A(alpha)$ whose opening is the quoted angle.
  For $k = 1, 2$ the amplification factors tend to zero as $abs(z) -> oo$ with $Re z <= 0$, which is L-stability.
]

#example(name: "BDF2 on the stiff problem")[
  For the problem of #link(<ex:stiff-explicit>)[*Explicit Euler on a stiff equation*], BDF2 with $y_1$ from one implicit Euler step gives:
  #tex-table(
    ([$h$], [Implicit Euler error], [BDF2 error]),
    ([$1 slash 10$], [$2.88 times 10^(-4)$], [$2.64 times 10^(-5)$]),
    ([$1 slash 20$], [$1.41 times 10^(-4)$], [$6.79 times 10^(-6)$]),
    ([$1 slash 40$], [$6.94 times 10^(-5)$], [$1.72 times 10^(-6)$]),
  )
  The BDF2 errors fall by about $4$ when $h$ is halved, confirming the second order, while the implicit Euler errors fall by about $2$.
] <ex:bdf2-stiff>

#figure(
  image("img/stiff-solutions.svg", width: 92%),
  caption: [The stiff equation $y' = -100(y - cos t) - sin t$, $y(0) = 1$, with exact solution $cos t$ (black). Explicit Euler at $h = 0.03$ (blue) oscillates with growing amplitude, while implicit Euler at $h = 0.1$ (red) and BDF2 at $h = 0.1$ (green) follow the exact solution.],
) <fig:stiff-solutions>

#note(title: "Newton iteration for BDF")[
  BDF is implicit: @eq:bdf is an equation for $y_(n+1)$.
  Write $G(y) = sum_(j=0)^k alpha_j y_(n+1-j) - h beta f(t_(n+1), y)$, with the terms $j >= 1$ known.
  Newton's method solves $G(y) = 0$ with the Jacobian $alpha_0 I - h beta (partial f)/(partial y)(t_(n+1), y)$, and each iteration requires a linear solve of size $m$, done by the LU factorization of *LU and Cholesky Factorizations*.
  This is the multivariate Newton method of *Systems of Nonlinear Equations* applied inside every step.
  In stiff problems the Jacobian changes slowly, so a simplified Newton method that reuses one LU factorization over several steps is often used.
]

== Shooting Methods for BVPs // 边值问题的打靶法

The initial value problem determines the solution from a state at one point.
A boundary value problem prescribes values at both ends, and the initial slope is unknown; shooting guesses the slope, integrates, and adjusts the guess until the far boundary is matched.

#definition(name: "Two-Point Boundary Value Problem")[
  A *two-point boundary value problem* asks for $y in C^2[a, b]$ such that
  #eq[$
    y'' = f(t, y, y'), quad a <= t <= b, quad y(a) = alpha, quad y(b) = beta.
  $] <eq:two-point-bvp>
  The values $alpha$ and $beta$ are the boundary data.
] <def:two-point-bvp>

Consider first the linear problem
$
  y'' = p(t) y' + q(t) y + r(t), quad y(a) = alpha, quad y(b) = beta.
$

#definition(name: "Linear Shooting")[
  *Linear shooting* writes the solution as $y = u + c v$, where $u$ solves
  $
    u'' = p u' + q u + r, quad u(a) = alpha, quad u'(a) = 0,
  $
  and $v$ solves the homogeneous problem
  $
    v'' = p v' + q v, quad v(a) = 0, quad v'(a) = 1.
  $
] <def:linear-shooting>

#proposition(name: "Linear Shooting Formula")[
  If $v(b) != 0$, then the solution of the linear boundary value problem is
  #eq[$
    y(t) = u(t) + (beta - u(b))/(v(b)) v(t).
  $] <eq:linear-shooting>
] <prop:linear-shooting>

#proof[
  By linearity, $y = u + c v$ satisfies $y'' = p y' + q y + r$ for every constant $c$.
  The boundary condition at $a$ is $y(a) = u(a) + c v(a) = alpha + 0 = alpha$.
  The condition at $b$ is $u(b) + c v(b) = beta$, which gives $c = (beta - u(b))/v(b)$.
  Uniqueness of the boundary value problem then identifies this function as the solution.
]

If $v(b) = 0$, the boundary value problem is either unsolvable or non-unique; this is the numerical counterpart of the Fredholm alternative of *Équation Différentielle Ordinaire*.

#example(name: "Linear shooting for a second-order problem")[
  For
  $
    y'' = -y, quad y(0) = 1, quad y(pi/2) = 2,
  $
  the exact solution is $y(t) = cos t + 2 sin t$.
  The two initial value problems give $u = cos t$ and $v = sin t$, so $c = (2 - cos(pi/2))/sin(pi/2) = 2$.
  With RK4 at $h = pi/20$ the computed ratio is $c approx 1.99999418$, and halving $h$ reduces the error by about $16$, as #link(<thm:rk4-order>)[*Order of the Classical Runge–Kutta Method*] predicts.
] <ex:linear-shooting>

For a nonlinear problem $y'' = f(t, y, y')$ the solution is not linear in the initial slope, so the matching condition becomes a nonlinear equation.

#definition(name: "Nonlinear Shooting")[
  *Nonlinear shooting* replaces the boundary value problem by the initial value problem
  $
    y'' = f(t, y, y'), quad y(a) = alpha, quad y'(a) = s,
  $
  whose solution $y(t; s)$ depends on the parameter $s$, and solves the scalar equation
  $
    F(s) = y(b; s) - beta = 0.
  $
] <def:nonlinear-shooting>

#proposition(name: "Newton's Method for Nonlinear Shooting")[
  Let $y(t; s)$ be the solution of the initial value problem above and let $z = (partial y)/(partial s)$.
  Then $z$ solves the *variational equation*
  #eq[$
    z'' = f_y(t, y, y') z + f_(y')(t, y, y') z', quad z(a) = 0, quad z'(a) = 1,
  $] <eq:variational-equation>
  and $F'(s) = z(b; s)$.
  Newton's iteration for $F(s) = 0$ is therefore
  #eq[$
    s_(k+1) = s_k - (y(b; s_k) - beta)/(z(b; s_k)).
  $] <eq:shooting-newton>
] <prop:nonlinear-shooting-newton>

#proof[
  Set $z = (partial y)/(partial s)$.
  Differentiating $y'' = f(t, y, y')$ with respect to $s$ and using $z' = (partial^2 y)/(partial t partial s)$ gives
  $
    z'' = f_y(t, y, y') z + f_(y')(t, y, y') z',
  $
  and the initial conditions $y(a; s) = alpha$, $y'(a; s) = s$ give $z(a) = 0$ and $z'(a) = 1$, which is @eq:variational-equation.
  Differentiating $F(s) = y(b; s) - beta$ gives $F'(s) = z(b; s)$, and Newton's formula of #link(<def:newton-method>)[*Newton's Method*] gives @eq:shooting-newton.
  Since $F$ is smooth, the local quadratic convergence of #link(<thm:newton-convergence>)[*Local Quadratic Convergence of Newton's Method*] applies as long as $z(b; s_k) != 0$.
]

In practice $y$ and $z$ are integrated together as the four-dimensional first-order system $(y, y', z, z')$ of *Systems of ODEs and Higher-Order Equations*, using the Runge–Kutta method of *Runge–Kutta Methods*; each Newton iteration costs one such integration.

#example(name: "Nonlinear shooting for $y'' = 2 y^3$")[
  The problem
  $
    y'' = 2 y^3, quad y(1) = 1, quad y(2) = 1/2
  $
  has the exact solution $y(t) = 1/t$, since $y'' = 2/t^3 = 2 y^3$.
  Here $f_y = 6 y^2$ and $f_(y') = 0$, so the variational equation is $z'' = 6 y^2 z$.
  Starting from $s_0 = -3/2$ and integrating $(y, y', z, z')$ by RK4 with $h = 0.05$, Newton's iteration gives
  #tex-table(
    ([$k$], [$s_k$], [$F(s_k)$]),
    ([$0$], [$-1.5000000000$], [$-6.795 times 10^(-1)$]),
    ([$1$], [$-0.9458533720$], [$8.551 times 10^(-2)$]),
    ([$2$], [$-0.9989815886$], [$1.581 times 10^(-3)$]),
    ([$3$], [$-1.0000007943$], [$5.426 times 10^(-7)$]),
    ([$4$], [$-1.0000011444$], [$6.4 times 10^(-14)$]),
  )
  and $y(2; s_4) = 0.5000000000$; the exact slope is $s = -1$.
] <ex:nonlinear-shooting>

#note(title: "Multiple shooting")[
  A single shooting integration over a long interval can amplify perturbations and lose accuracy, because the initial value problem may be unstable even when the boundary value problem is well conditioned.
  *Multiple shooting* divides $[a, b]$ into subintervals, guesses the state at each interface, integrates independently on each subinterval, and imposes continuity of the state at the interfaces together with the boundary conditions.
  The resulting system is block tridiagonal and is solved by Newton's method; it is the bridge between shooting and the finite difference method of the next section.
]

== Finite Difference Methods for BVPs // 边值问题的有限差分法

The shooting method reduces a boundary value problem to a sequence of initial value problems.
The finite difference method discretizes the differential equation directly at interior grid points and solves one linear or nonlinear system for all values at once.

Let $t_i = a + i h$ with $h = (b - a)/(n + 1)$ for $i = 0, 1, dots.c, n + 1$, so that $t_0 = a$ and $t_(n+1) = b$.
The unknowns are $y_i approx y(t_i)$ for $i = 1, dots.c, n$, and the central difference approximations are
#eq[$
  y''(t_i) approx (y_(i+1) - 2 y_i + y_(i-1))/h^2, quad y'(t_i) approx (y_(i+1) - y_(i-1))/(2 h),
$] <eq:central-differences-bvp>
with truncation errors $O(h^2)$ by the difference quotient expansions of *Numerical Differentiation*.

#definition(name: "Finite Difference Method for a Linear BVP")[
  Consider the linear boundary value problem
  $
    y'' = p(t) y' + q(t) y + r(t), quad y(a) = alpha, quad y(b) = beta.
  $
  The *finite difference method* substitutes @eq:central-differences-bvp into the equation at $t_i$ and drops the truncation error, giving
  #eq[$
    -(1 + h/2 p_i) y_(i-1) + (2 + h^2 q_i) y_i - (1 - h/2 p_i) y_(i+1) = -h^2 r_i
  $] <eq:fd-bvp-scheme>
  for $i = 1, dots.c, n$, with $y_0 = alpha$, $y_(n+1) = beta$ and $p_i = p(t_i)$, $q_i = q(t_i)$, $r_i = r(t_i)$.
] <def:finite-difference-bvp>

#proposition(name: "Tridiagonal System of the Finite Difference Method")[
  With $y = (y_1, dots.c, y_n)^"T"$, @eq:fd-bvp-scheme is the $n times n$ tridiagonal system $A y = b$ whose diagonal entries are $2 + h^2 q_i$, subdiagonal entries are $-(1 + h/2 p_i)$, superdiagonal entries are $-(1 - h/2 p_i)$, and
  $
    b_1 = -h^2 r_1 + (1 + h/2 p_1) alpha, quad b_i = -h^2 r_i quad (2 <= i <= n - 1), quad b_n = -h^2 r_n + (1 - h/2 p_n) beta.
  $
] <prop:fd-bvp-system>

When $abs(h p_i) <= 2$ the sum of the moduli of the off-diagonal entries in row $i$ is $(1 + h p_i/2) + (1 - h p_i/2) = 2$, while the diagonal is $2 + h^2 q_i >= 2$ for $q_i >= 0$.
The matrix is then irreducibly diagonally dominant, and the system is solved in $O(n)$ operations by the Thomas algorithm of *Tridiagonal Systems and Thomas Algorithm*.

#theorem(name: "Convergence of the Finite Difference Method")[
  Let $p, q, r in C[a, b]$, $q(t) >= 0$, and let $y in C^4[a, b]$ solve the boundary value problem.
  Then for all sufficiently small $h$ the system @eq:fd-bvp-scheme is nonsingular and
  $
    max_(1 <= i <= n) abs(y(t_i) - y_i) <= C h^2,
  $
  where $C$ depends on $p, q, r, y$ and $[a, b]$ but not on $h$.
] <thm:fd-bvp-convergence>

#proof[
  Let $e_i = y(t_i) - y_i$ with $e_0 = e_(n+1) = 0$, and let $tau_i = (A y(t) - b)_i slash h^2$.
  Expanding $y(t_(i-1))$ and $y(t_(i+1))$ about $t_i$ and using $y'' = p y' + q y + r$ gives $tau_i = O(h^2)$ uniformly in $i$.
  Hence $A e = h^2 tau$.

  For $q >= 0$ and $h max abs(p) <= 2$ the matrix $A$ has positive diagonal, non-positive off-diagonal entries and weakly diagonally dominant rows, with strict dominance in the boundary rows; it is an M-matrix, and its inverse satisfies $||A^{-1}||_oo <= C slash h^2$ with $C$ independent of $h$ (for $q = 0$ the constant is $(b - a)^2 slash 8$).
  Therefore
  $
    max_i abs(e_i) <= ||A^{-1}||_oo h^2 max_i abs(tau_i) <= C slash h^2 times h^2 times O(h^2) = O(h^2).
  $
]

#example(name: "Finite differences for $y'' = y$")[
  The boundary value problem
  $
    y'' = y, quad y(0) = 0, quad y(1) = 1
  $
  has the exact solution $y(t) = sinh t slash sinh 1$.
  Here $p = 0$, $q = 1$, $r = 0$, so the scheme is
  $
    -y_(i-1) + (2 + h^2) y_i - y_(i+1) = 0,
  $
  a tridiagonal system with diagonal $2 + h^2$ and off-diagonal entries $-1$.
  #tex-table(
    ([$h$], [Maximum error]),
    ([$1 slash 10$], [$4.42 times 10^(-5)$]),
    ([$1 slash 20$], [$1.11 times 10^(-5)$]),
    ([$1 slash 40$], [$2.76 times 10^(-6)$]),
  )
  Halving $h$ divides the error by about $4$, confirming the second order of #link(<thm:fd-bvp-convergence>)[*Convergence of the Finite Difference Method*].
] <ex:fd-bvp>

#note(title: "Nonlinear difference equations")[
  For a nonlinear boundary value problem $y'' = f(t, y, y')$, substituting @eq:central-differences-bvp into the equation gives a system of $n$ nonlinear equations
  $
    F_i(y_1, dots.c, y_n) = 0, quad i = 1, dots.c, n,
  $
  where $F_i$ involves $y_(i-1)$, $y_i$ and $y_(i+1)$.
  Newton's method of *Systems of Nonlinear Equations* solves it, and the Jacobian is tridiagonal with rows proportional to $1 + h/2 f_(y')$, $-2 - h^2 f_y$, $1 - h/2 f_(y')$.
  Each Newton iteration therefore costs $O(n)$ operations with the Thomas algorithm of *Tridiagonal Systems and Thomas Algorithm*, after $O(n)$ evaluations of $f$ and its derivatives.
  The initial guess can be the solution of the linearized problem or a coarse-grid solution.
]

#note(title: "Neumann and Robin conditions")[
  If a derivative condition such as $y'(a) = gamma$ is prescribed instead of $y(a) = alpha$, the ghost value $y_(-1)$ is introduced and the central difference $y'(a) approx (y_1 - y_(-1))/(2 h) = gamma$ expresses $y_(-1)$ in terms of $y_1$.
  Substituting it into the difference equation at $t_0$ eliminates the ghost value and keeps the scheme second order.
  A Robin condition $y'(a) = kappa (y(a) - alpha)$ is treated in the same way.
  The matrix remains tridiagonal, with a modified first or last row; diagonal dominance and the $O(h^2)$ estimate persist under the same sign conditions.
]

Shooting produces the solution one initial value solve at a time and is natural when the problem is well conditioned and a good initial slope is available.
Finite differences solve for all node values simultaneously and are more robust for unstable shooting problems, at the cost of a linear system of size $n$.

== Spline Methods and Eigenvalue BVPs // 样条方法与边值特征值问题

Cubic splines were introduced in *Cubic Splines* as interpolants with continuous second derivatives.
The same construction gives a collocation method for boundary value problems, and the finite difference idea applied to an eigenvalue problem turns the differential operator into a symmetric tridiagonal matrix.

#definition(name: "Cubic Spline Collocation")[
  Let $S$ be the natural cubic spline with knots $t_i = a + i h$, values $y_i = S(t_i)$ with $y_0 = alpha$ and $y_(n+1) = beta$, and second derivatives $M_i = S''(t_i)$ with $M_0 = M_(n+1) = 0$.
  *Cubic spline collocation* requires the moment equations
  #eq[$
    h^2/6 (M_(i-1) + 4 M_i + M_(i+1)) = y_(i+1) - 2 y_i + y_(i-1)
  $] <eq:spline-moment>
  and the collocation conditions
  #eq[$
    M_i = f(t_i, y_i, (y_(i+1) - y_(i-1))/(2 h) + h/12 (M_(i-1) - M_(i+1)))
  $] <eq:spline-collocation>
  for $i = 1, dots.c, n$.
] <def:spline-collocation>

#proposition(name: "Banded System of Spline Collocation")[
  For a linear $f(t, y, y') = p(t) y' + q(t) y + r(t)$, the equations @eq:spline-moment and @eq:spline-collocation form a linear system of size $2 n$ whose matrix is banded with a bandwidth independent of $n$; eliminating the $M_i$ leaves a banded system of size $n$.
  For a nonlinear $f$, Newton's method produces a banded Jacobian at each iteration, so each iteration costs $O(n)$ operations.
] <prop:spline-collocation-system>

#proof[
  Both equations couple only index $i$ with $i - 1$ and $i + 1$.
  Ordering the unknowns as $(y_1, M_1, dots.c, y_n, M_n)$ therefore gives a banded matrix with bandwidth at most $3$.
  Substituting the $M_i$ from @eq:spline-collocation into @eq:spline-moment eliminates the $M_i$ and preserves the band structure.
]

#note(title: "Spline collocation versus finite differences")[
  Spline collocation produces a continuous, twice differentiable approximation rather than values at the nodes only, and its equations have a larger bandwidth than the three-term difference scheme of *Finite Difference Methods for BVPs*.
  The moment equations are the same ones used to construct the interpolating spline of *Cubic Splines*; the only new ingredient is the collocation condition $M_i = f(t_i, y_i, S'(t_i))$.
  Natural end conditions are convenient but introduce the artificial condition $S''(a) = S''(b) = 0$; clamped or not-a-knot end conditions avoid it when derivative information is available.
]

The next boundary value problem is linear but contains an unknown parameter.

#eq[$
  -y''(x) + q(x) y(x) = lambda y(x), quad a <= x <= b, quad y(a) = y(b) = 0.
$] <eq:sl-problem>

The Sturm–Liouville theory of *Équation Différentielle Ordinaire* states that the eigenvalues are real and simple, form an increasing sequence $lambda_1 < lambda_2 < dots.c$ tending to infinity, and that the eigenfunctions are orthogonal in $L^2(a, b)$.
Those results are quoted; the numerical problem is to approximate the first eigenvalues and eigenfunctions by a finite matrix problem.

#definition(name: "Finite Difference Sturm–Liouville Problem")[
  With $x_i = a + i h$, $h = (b - a)/(n + 1)$, and $q_i = q(x_i)$, the central difference discretization of @eq:sl-problem is
  #eq[$
    (1/h^2)(-v_(i-1) + (2 + h^2 q_i) v_i - v_(i+1)) = lambda v_i, quad i = 1, dots.c, n,
  $] <eq:discrete-sl>
  with $v_0 = v_(n+1) = 0$.
  In matrix form this is the symmetric tridiagonal eigenvalue problem $A v = lambda v$, where $A$ has diagonal entries $(2 + h^2 q_i)/h^2$ and off-diagonal entries $-1/h^2$.
] <def:discrete-sl-problem>

Since $A$ is symmetric tridiagonal, its eigenvalues can be computed by the QR algorithm of *The QR Algorithm* or by the Jacobi method of *Jacobi Method for Symmetric Matrices*, and the eigenvectors approximate the eigenfunctions at the grid points.

#proposition(name: "Eigenvalues of the Discrete Laplacian")[
  For $q = 0$, the matrix $A$ of @eq:discrete-sl has the eigenvalues
  $
    lambda_j^((h)) = 4/h^2 sin^2((j pi)/(2(n + 1))), quad j = 1, dots.c, n,
  $
  with eigenvectors $v_j = (sin((j pi i)/(n + 1)))_(i=1)^n$.
] <prop:discrete-laplacian-eigenvalues>

#proof[
  Set $theta = j pi/(n + 1)$ and $v_i = sin(i theta)$, so that $v_0 = 0$ and $v_(n+1) = sin(j pi) = 0$.
  The identity $sin((i - 1)theta) + sin((i + 1)theta) = 2 sin(i theta) cos theta$ gives
  $
    -v_(i-1) + 2 v_i - v_(i+1) = 2(1 - cos theta) v_i = 4 sin^2(theta/2) v_i,
  $
  and dividing by $h^2$ gives the stated eigenvalue.
  The vectors $v_j$ are nonzero and orthogonal, so they form an eigenbasis.
]

#theorem(name: "Convergence of the Difference Eigenvalues")[
  Let $q in C[a, b]$ and let $lambda_j$ be a simple eigenvalue of @eq:sl-problem.
  For fixed $j$ and $h -> 0$ the corresponding eigenvalue $lambda_j^((h))$ of @eq:discrete-sl satisfies
  $
    abs(lambda_j^((h)) - lambda_j) = O(h^2).
  $
] <thm:sl-fd-convergence>

#proof[
  For $q = 0$ and $[a, b] = [0, pi]$ the eigenvalues of @eq:sl-problem are $j^2$ and #link(<prop:discrete-laplacian-eigenvalues>)[*Eigenvalues of the Discrete Laplacian*] gives $lambda_j^((h)) = 4/h^2 sin^2(j pi h/2)$ with $h = pi/(n + 1)$; expanding $sin^2$ gives $j^2 + O(h^2)$ for fixed $j$.
  For general $q$ and $[a, b]$, the matrix $A$ is the central difference discretization of the Sturm–Liouville operator, whose truncation error is $O(h^2)$; the perturbation of a simple eigenvalue is bounded by the norm of the perturbation, which yields the same $O(h^2)$ estimate.
]

#example(name: "Eigenvalues of $-y'' = lambda y$ on $[0, pi]$")[
  For $q = 0$, $a = 0$ and $b = pi$, the exact eigenvalues are $lambda_k = k^2$ with eigenfunctions $sin(k x)$.
  With $h = pi/(n + 1)$ the discrete eigenvalues of #link(<prop:discrete-laplacian-eigenvalues>)[*Eigenvalues of the Discrete Laplacian*] are:
  #tex-table(
    ([$h$], [$lambda_1^((h))$], [$lambda_2^((h))$], [$lambda_3^((h))$]),
    ([$pi slash 10$], [$0.991802$], [$3.870125$], [$8.353217$]),
    ([$pi slash 20$], [$0.997946$], [$3.967209$], [$8.834678$]),
    ([$pi slash 40$], [$0.999486$], [$3.991782$], [$8.958440$]),
  )
  The errors for $lambda_1$ are $8.20 times 10^(-3)$, $2.05 times 10^(-3)$ and $5.14 times 10^(-4)$, falling by about $4$ when $h$ is halved; the same factor appears for $lambda_2$ and $lambda_3$, with larger constants for the higher modes.
] <ex:sl-eigenvalues>

#note(title: "Spectral pollution")[
  The estimate $O(h^2)$ holds for fixed $j$ as $h -> 0$.
  For a mode whose wavelength is comparable to $h$, that is $j = O(1 slash h)$, the error is of the same order as the eigenvalue itself: the discrete eigenvalue is bounded by $4 slash h^2$ while the continuous one grows like $j^2$.
  The discrete spectrum therefore resolves only the first $o(1 slash h)$ modes; higher modes are polluted by the discretization, and a finer grid or a higher-order method is needed to resolve them.
]

The chapter closes the numerical study of differential equations.
The first two sections explained when a method is usable at a fixed step size and why stiff problems require implicit formulas such as BDF; the last three solved boundary value problems by shooting, finite differences and spline collocation, with eigenvalue problems reduced to symmetric tridiagonal eigenvalue problems.

#bibliography("references.bib", title: "References", full: true)
