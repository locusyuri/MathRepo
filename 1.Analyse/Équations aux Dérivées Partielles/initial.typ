#import "../../TypstTemplate/math-notes.typ": *

#set document(
  title: "Équations aux Dérivées Partielles",
  author: "Violet",
  date: datetime.today(),
)

#show: apply-style

// --------------------------------------------------------------------------
// Cover + Outline
// --------------------------------------------------------------------------

#make-cover(
  "Équations aux Dérivées Partielles",
  "Violet",
  subtitle: "A notebook for partial differential equations",
  institute: "Notiz Mathematiques",
  date: datetime.today().display(),
  version: "v0.9.0",
  extra-info: "This is a notebook for partial differential equations.",
)

#make-outline(depth: 2, title: "Contents")

// ==========================================================================
// 目录蓝图 (Planned Outline)
// ==========================================================================
// 两层结构：先具体模型，后工具与一般理论。
//   Part I   语言层：PDE 的基本概念、一阶方程与特征线、二阶分类
//   Part II  本科核心：三大模型方程（波动 → 热传导 → Laplace），
//            各自以完整章节处理，导出、显式解、极值原理、能量方法齐备
//   Part III 工具层：分布、卷积与基本解、Sobolev 空间
//   Part IV  椭圆型方程的现代理论（弱解、Green 表示、正则性）
//   Part V   抛物型方程的现代理论（半群、比较原理、非线性）
//   Part VI  双曲型方程的现代理论（高维波、双曲系统、守恒律与激波）
//   Part VII 方法与数值（导论）
// 共 7 Part、20 Chapter。Part IV–VI 与 Part II 的对应章构成「第二遍」：
// 经典结论已在 Part II 给出，此处在弱解/函数空间框架下重新证明并推广。
//
// 职责边界（与 Analyse Fonctionnelle、Analyse Harmonique 的一次性终裁）：
//   - Fourier 理论 → Analyse Harmonique（交叉引用）
//   - 分布、弱导数、卷积与磨光的一般理论 → Analyse Fonctionnelle Ch11
//     （本笔记 Ch7 与 Ch8 §8.1 为面向 PDE 的最小自足摘要，允许并存）
//   - 基本解与具体核（Laplace / 热 / 波）→ 本笔记 Ch8 §8.2（权威版）
//   - Sobolev 空间 W^{k,p} 的定义与基本性质 → Analyse Fonctionnelle Ch12
//     （本笔记 Ch9 保留最小自足版，以支撑弱解与正则性）
//   - Sobolev 嵌入定理与迹定理（含有界域与边界正则性）→ 本笔记 Ch9（权威版）
//   - Lax-Milgram、Galerkin 与变分直接法 → Analyse Fonctionnelle Ch13
//     （本笔记 Ch10 给出用于椭圆边值问题的最小自足版本）
//   - 算子半群与 Hille-Yosida → Analyse Fonctionnelle Ch15
//     （本笔记 Ch13 §13.2 引用其框架）
//   - 谱理论（抽象部分） → Analyse Fonctionnelle
//   - L^p / 测度论 → Analyse Réelle
//   - Hamilton-Jacobi 的力学侧（正则变换、作用量-角变量） → Mécanique analytique
//   - 调和函数的全纯函数视角 → Analyse Complexe
//   - 应用 PDE（流体、薛定谔等） → 各专门笔记
//
// 结构决策：
//   - Part I 只收「语言层」。一阶方程与特征线是第一种可解模型且不依赖任何工具，
//     故由旧 Part V 前移至 Part I；二阶分类紧随其后，作为从具体到一般的过渡。
//   - Part II 依教材通行次序排列三大模型方程（波动 → 热 → Laplace）。Ch4 波动
//     方程一章内聚（导出、D'Alembert、高维、Duhamel、分离变量、能量、传播），
//     不再拆分。
//   - 工具层（Part III）置于模型层之后：读者先见到具体解，再见到统一语言。
//     Ch4 的波基本解与 Ch5 的热核在 Ch8 统一构造，故 Part II 中存在前向引用。
//   - 椭圆/抛物/双曲（Part IV–VI）只承载现代理论，经典部分已归 Part II；
//     抛物篇不再包含热方程本身（见 Ch5），双曲篇不再包含波动方程本身（见 Ch4）。
//   - 一维守恒律与激波（Ch16）属现代理论，与系统情形（Ch18）同置 Part VI。
//   - Part VII 仅作导论，深入数值分析参见数值分析笔记。
//
// ==========================================================================
// Part I — Foundations and Classification (基础与分类)
// ==========================================================================
// --- Ch1 Introduction to PDEs (偏微分方程导论) ---
//   Section 1.1 Basic Concepts and Examples
//   Section 1.2 Order, Linearity and Superposition
//   Section 1.3 Initial and Boundary Value Problems
//   Section 1.4 Well-Posedness
// --- Ch2 First-Order Equations and Characteristics (一阶方程与特征线) ---
//   Section 2.1 Quasilinear Equations
//   Section 2.2 Method of Characteristics
// --- Ch3 Classification of Second-Order PDEs (二阶方程分类) ---
//   Section 3.1 Linear Second-Order Equations
//   Section 3.2 Elliptic, Parabolic, Hyperbolic Types
//   Section 3.3 Canonical Forms and Characteristics
//
// ==========================================================================
// Part II — The Three Model Equations (三大模型方程)
// ==========================================================================
// --- Ch4 Wave Equation (波动方程) ---
//   Section 4.1 Derivation of the Wave Equation and the Cauchy Problem
//   Section 4.2 The Homogeneous Equation: D'Alembert's Formula
//   Section 4.3 The Cauchy Problem in Higher Dimensions
//   Section 4.4 The Inhomogeneous Equation: Duhamel's Principle
//   Section 4.5 Separation of Variables for the Wave Equation
//   Section 4.6 Energy Inequality, Uniqueness and Stability
//   Section 4.7 Finite Propagation Speed and Dispersive Decay
// --- Ch5 The Heat Equation (热方程) ---
//   Section 5.1 Derivation of the Heat Equation and the General Problem
//   Section 5.2 The Heat Kernel and the Cauchy Problem
//   Section 5.3 The Inhomogeneous Equation: Duhamel's Principle
//   Section 5.4 Maximum Principle and Comparison
//   Section 5.5 Initial-Boundary Value Problems
//   Section 5.6 Energy Estimates and Smoothing Effect
//   Section 5.7 Qualitative Theory: Infinite Speed and Irreversibility
// --- Ch6 Laplace's Equation and Harmonic Functions (拉普拉斯方程与调和函数) ---
//   Section 6.1 Laplace's and Poisson's Equations
//   Section 6.2 Mean Value Property
//   Section 6.3 Maximum and Minimum Principles
//   Section 6.4 The Dirichlet Problem
//   Section 6.5 Green's Identities and the Dirichlet Problem on a Ball
//   Section 6.6 Further Properties of Harmonic Functions
//   Section 6.7 The Neumann Problem
//
// ==========================================================================
// Part III — Analytical Tools (分析工具)
// ==========================================================================
// --- Ch7 Distributions and Weak Derivatives (分布与弱导数) ---
//   Section 7.1 Test Functions and Distributions
//   Section 7.2 Weak Derivatives
// --- Ch8 Convolution and Fundamental Solutions (卷积与基本解) ---
//   Section 8.1 Convolution and Approximation
//   Section 8.2 Fundamental Solutions
// --- Ch9 Sobolev Spaces (索伯列夫空间) ---
//   Section 9.1 Definition and Basic Properties
//   Section 9.2 Embedding Theorems
//   Section 9.3 Trace Theory
//
// ==========================================================================
// Part IV — Elliptic Theory (椭圆型方程理论)
// ==========================================================================
// --- Ch10 Boundary Value Problems for Elliptic Equations (椭圆型方程边值问题) ---
//   Section 10.1 Dirichlet Problem: Weak Formulation
//   Section 10.2 Neumann Problem: Weak Formulation
//   Section 10.3 Robin and Mixed Conditions
//   Section 10.4 The Dirichlet Principle
// --- Ch11 Green Functions and Representation (格林函数与表示) ---
//   Section 11.1 Green's Function Construction
//   Section 11.2 Representation Formulas
//   Section 11.3 Method of Images and Conformal Mapping
// --- Ch12 Regularity Theory (正则性理论) ---
//   Section 12.1 Interior Regularity
//   Section 12.2 Boundary Regularity
//   Section 12.3 Schauder Estimates
//   Section 12.4 L^p Estimates and Calderón-Zygmund Theory
//
// ==========================================================================
// Part V — Parabolic Theory (抛物型方程理论)
// ==========================================================================
// --- Ch13 Linear Parabolic Boundary Value Problems (线性抛物型边值问题) ---
//   Section 13.1 Dirichlet and Neumann Problems
//   Section 13.2 Semigroup Framework
//   Section 13.3 Comparison Principles and Monotone Iteration
//   Section 13.4 Long-Time Behavior
// --- Ch14 Nonlinear Parabolic Equations (非线性抛物型方程) ---
//   Section 14.1 Reaction-Diffusion Equations
//   Section 14.2 Fisher-KPP Equation
//   Section 14.3 Blow-Up and Global Existence
//
// ==========================================================================
// Part VI — Hyperbolic Theory and Conservation Laws (双曲理论与守恒律)
// ==========================================================================
// --- Ch15 Hamilton--Jacobi Equations (Hamilton--Jacobi 方程) ---
//   Section 15.1 The Characteristic System for Hamilton--Jacobi
//   Section 15.2 Connection to Classical Mechanics
// --- Ch16 Conservation Laws in One Space Dimension (一维守恒律) ---
//   Section 16.1 Derivation of Conservation Laws
//   Section 16.2 Solution by Characteristics
//   Section 16.3 Traveling Wave Solutions
//   Section 16.4 The Rankine--Hugoniot Condition
// --- Ch17 Linear Hyperbolic Systems (线性双曲系统) ---
//   Section 17.1 Symmetric Hyperbolic Systems
//   Section 17.2 Riemann Invariants
//   Section 17.3 Energy Methods and Well-Posedness
// --- Ch18 Conservation Laws for Systems (守恒律系统) ---
//   Section 18.1 Weak Solutions for Systems
//   Section 18.2 Entropy Conditions
//   Section 18.3 Riemann Problems
//
// ==========================================================================
// Part VII — Solution Methods and Numerical Methods (求解方法与数值方法)
// ==========================================================================
// --- Ch19 Separation of Variables and Spectral Methods (分离变量与谱方法) ---
//   Section 19.1 Separation of Variables
//   Section 19.2 Sturm--Liouville Theory
//   Section 19.3 Applications to the Model Equations
// --- Ch20 Numerical Methods for PDEs (PDE 数值方法) ---
//   Section 20.1 Finite Difference Methods
//   Section 20.2 Finite Element Methods
//   Section 20.3 Finite Volume Methods
//   Section 20.4 Spectral Methods
//
// 变更记录：
//   v0.9.1  拆分为 Part I（语言层）与 Part II（三大模型方程）；一阶理论由
//           旧 Part V 前移至 Part I；工具层后移为 Part III；椭圆/抛物/双曲
//           各篇只保留现代理论。旧的 5 Part / 6 Part 规划注释已并入本蓝图。
// ==========================================================================

#part("Foundations and Classification") // 基础与分类
= Introduction to PDEs // 偏微分方程导论

== Basic Concepts and Examples // 基本概念与例子

A *partial differential equation (PDE)* is an equation involving an unknown function of several variables and its partial derivatives. Formally, a PDE of order $m$ takes the form:

#definition(name: "Partial Differential Equation")[
  A *partial differential equation* of order $m$ is an equation of the form
  $
    F(x, u, nabla u, nabla^2 u, dots, nabla^m u) = 0,
  $
  where $x in Omega subset bb(R)^n$, $Omega$ is an open set, $u: Omega -> bb(R)$ is the unknown function, and $nabla^k u$ denotes all partial derivatives of order $k$ of $u$. Here $F$ is a given function.
] <def:pde>

To express partial derivatives systematically, we use multi-index notation.

#definition(name: "Multi-Index Notation")[
  A *multi-index* $alpha = (alpha_1, dots, alpha_n) in bb(Z)_+^n$ is an $n$-tuple of non-negative integers. We define the order $abs(alpha)$ and the corresponding derivative operator $D^alpha$ by:
] <def:multi-index>

#eq[$
  abs(alpha) &= alpha_1 + alpha_2 + dots + alpha_n, \
  D^alpha u &= (partial^(abs(alpha)) u) / (partial x_1^(alpha_1) partial x_2^(alpha_2) dots partial x_n^(alpha_n)) = partial^(alpha_1)_(x_1) partial^(alpha_2)_(x_2) dots partial^(alpha_n) u.
$] <eq:multi-index>

Using this notation, a general PDE of order $m$ can be written as:
$
  F(x, u, (D^alpha u)_(abs(alpha) <= m)) = 0.
$

#definition(name: "Order of PDE")[
  The *order* of a PDE is the highest order of the partial derivatives appearing in the equation.
] <def:pde-order>

PDEs are classified according to their linearity properties:

#definition(name: "Classification of PDEs by Linearity")[
  Consider a PDE of the form $F(x, u, nabla u, nabla^2 u, dots, nabla^m u) = 0$.

  1. The PDE is *linear* if $F$ is linear in $u$ and all its partial derivatives, i.e.,
    $
      F(x, u, nabla u, dots) = sum_(abs(alpha) <= m) a_(alpha)(x) D^alpha u - f(x),
    $
    where coefficients $a_(alpha)(x)$ depend only on $x$.

  2. The PDE is *semilinear* if it is linear in the highest-order derivatives but nonlinear in lower-order derivatives:
    $
      sum_(abs(alpha) = m) a_(alpha)(x) D^alpha u = f(x, u, (D^beta u)_(abs(beta) < m)).
    $

  3. The PDE is *quasilinear* if it is linear in the highest-order derivatives but coefficients may depend on the function and lower-order derivatives:
    $
      sum_(abs(alpha) = m) a_(alpha)(x, u, (D^beta u)_(abs(beta) < m)) D^alpha u = f(x, u, (D^beta u)_(abs(beta) < m)).
    $

  4. The PDE is *fully nonlinear* if it is nonlinear in the highest-order derivatives.
] <def:pde-linearity-classification>

#example(name: "Identifying PDE Properties")[
  Consider the following equations:

  1. $u_x + u_y = 0$ (First-order linear PDE)
  2. $u_t + u u_x = 0$ (First-order quasilinear PDE - Burgers' equation)
  3. $u_(x x) + u_(y y) = u^2$ (Second-order semilinear PDE)
  4. $u_(x x) u_(y y) - u_(x y)^2 = 1$ (Second-order fully nonlinear PDE - Monge-Ampère type)

  Identify their orders, linearity types, and principal parts.
] <ex:pde-classification>

The three model equations — Laplace, heat and wave — are defined and studied in Part II, where the vibrating string and Fourier's law are also derived from first principles.

== Linear Operators and Superposition // 线性算子与叠加原理

Linear equations — the first class of #link(<def:pde-linearity-classification>)[*Classification of PDEs by Linearity*] — admit the superposition principle: complex solutions decompose into simpler building blocks, a property that fundamentally distinguishes them from their nonlinear counterparts.

#definition(name: "Homogeneous and Inhomogeneous Equations")[
  A linear PDE is said to be *homogeneous* if it can be written in the form $L u = 0$, where $L$ is a linear differential operator. It is *inhomogeneous* (or non-homogeneous) if it has the form $L u = f$ with $f not= 0$.
] <def:homogeneous-pde>

#definition(name: "Linear Operator")[
  A differential operator $L$ is *linear* if it satisfies:

  1. $L(u + v) = L u + L v$ (additivity)
  2. $L(c u) = c L u$ (homogeneity)

  for all functions $u, v$ in the domain of $L$ and all scalars $c$.
] <def:linear-operator>

#proposition(name: "Superposition Principle")[
  If $u_1, u_2, dots, u_k$ are solutions of the homogeneous linear PDE $L u = 0$, then any linear combination $u = c_1 u_1 + c_2 u_2 + dots + c_k u_k$ is also a solution, where $c_1, c_2, dots, c_k$ are arbitrary constants.

  Furthermore, if $u_p$ is a particular solution of the inhomogeneous equation $L u = f$ and $u_h$ is the general solution of the homogeneous equation $L u = 0$, then the general solution of $L u = f$ is $u = u_h + u_p$.
] <prop:superposition-principle>

#proof[
  Since $L$ is linear and $L u_i = 0$ for $i = 1, dots, k$, we have:
  $
    L(c_1 u_1 + c_2 u_2 + dots + c_k u_k) = c_1 L u_1 + c_2 L u_2 + dots + c_k L u_k = 0.
  $

  For the inhomogeneous case:
  $
    L(u_h + u_p) = L u_h + L u_p = 0 + f = f.
  $
]

#example(name: "Application of Superposition")[
  The heat equation $u_t - alpha u_(x x) = 0$ is linear and homogeneous. If $u_1(x,t) = sin(x)e^(-alpha t)$ and $u_2(x,t) = cos(x)e^(-alpha t)$ are both solutions, then $u(x,t) = A sin(x)e^(-alpha t) + B cos(x)e^(-alpha t)$ is also a solution for any constants $A, B$.
] <ex:superposition-application>

#note[
  The superposition principle is fundamental to the theory of linear PDEs. It allows us to build complex solutions from simpler ones and forms the basis for solution techniques like separation of variables and Fourier series.
]

== Initial and Boundary Value Problems // 初值问题与边值问题

A PDE alone does not uniquely determine a solution. Additional conditions are required, typically of two types:

#definition(name: "Initial Value Problem (Cauchy Problem)")[
  An *initial value problem* (also called *Cauchy problem*) consists of a PDE together with conditions on the unknown function and its derivatives at an initial time $t = t_0$:
  $
    u(x, t_0) = g_0(x), \
    (partial u)/(partial t)(x, t_0) = g_1(x), \
    dots.v \
    (partial^(k-1) u)/(partial t^(k-1)) (x, t_0) = g_(k-1)(x),
  $
  where $k$ is the order of the equation in time.
] <def:cauchy-problem>

For example, the wave equation $u_(t t) - a^2 Delta u = 0$ requires two initial conditions:
$
  u(x, 0) = g(x), quad (partial u)/(partial t)(x, 0) = h(x).
$

#definition(name: "Boundary Value Problem")[
  A *boundary value problem* consists of a PDE in a domain $Omega subset bb(R)^n$ together with conditions on the boundary $partial Omega$.
] <def:bvp>

The three most common boundary conditions are:

#definition(name: "Boundary Conditions")[
  Let $Omega subset bb(R)^n$ be a domain with boundary $partial Omega$, and $bold(n)$ the outward unit normal. The three classical boundary conditions are:

  1. *Dirichlet*: prescribes the value of the solution on the boundary:
    $
      u(x) = g(x) text(" for ") x in partial Omega.
    $

  2. *Neumann*: prescribes the normal derivative of the solution:
    $
      (partial u)/(partial n)(x) = nabla u(x) dot bold(n) = g(x) text(" for ") x in partial Omega.
    $

  3. *Robin* (mixed): a linear combination of the function and its normal derivative:
    $
      alpha(x) u(x) + beta(x) (partial u)/(partial n)(x) = g(x) text(" for ") x in partial Omega,
    $
    where $alpha, beta$ are given functions with $alpha^2 + beta^2 != 0$.
] <def:boundary-conditions>

#example(name: "Classifying Boundary Conditions")[
  For the heat equation $u_t - alpha Delta u = 0$ in a domain $Omega$:

  - Dirichlet: $u(x,t) = 0$ on $partial Omega$ (fixed temperature on boundary)
  - Neumann: $u_n = 0$ on $partial Omega$ (insulated boundary)
  - Robin: $u + gamma u_n = 0$ on $partial Omega$ (convective boundary condition)
] <ex:boundary-conditions-classification>

#note[
  The choice of boundary conditions depends on the physical problem being modeled. In general, for a second-order PDE, we need one boundary condition per boundary point.
]

== Well-Posedness // 适定性

The concept of well-posedness, introduced by Jacques Hadamard, provides a framework for determining whether a PDE problem has a meaningful solution in the physical sense.

#definition(name: "Well-Posed Problem (Hadamard)")[
  A problem consisting of a PDE together with auxiliary conditions (initial and/or boundary conditions) is said to be *well-posed* in the sense of Hadamard if:

  1. *(Existence)* A solution exists.
  2. *(Uniqueness)* The solution is unique.
  3. *(Stability)* The solution depends continuously on the data (initial/boundary conditions, coefficients, source terms).

  If any of these conditions fails, the problem is said to be *ill-posed* or *not well-posed*.
] <def:well-posedness>

The third condition (stability) is particularly important: small changes in the data should lead to small changes in the solution. This ensures that the mathematical model is robust and that numerical approximations will converge to the true solution.

#example(name: "Laplace Equation with Dirichlet Data")[
  The Dirichlet problem for Laplace's equation:
  $
    cases(
      Delta u = 0 text("in ") Omega,
      u = g text("on ") partial Omega,
    )
  $
  is well-posed under suitable regularity assumptions on the domain $Omega$ and boundary data $g$. Existence and uniqueness can be established using variational methods or maximum principles, and stability follows from the continuous dependence estimate:
  $
    norm(u)_(L^(oo)(Omega)) <= norm(g)_(L^(oo)(partial Omega)).
  $
] <ex:laplace-dirichlet-well-posed>

#example(name: "Cauchy Problem for Laplace Equation (Ill-posed)")[
  Consider the Cauchy problem for Laplace's equation in the upper half-plane:
  $
    cases(
      (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) = 0 "if" y > 0,
      u(x, 0) = f(x),
      (partial u)/(partial y) (x, 0) = g(x) .,
    )
  $
  This problem is ill-posed. Even if $f$ and $g$ are very small, the solution can grow arbitrarily large. For example, with $f(x) = 0$ and $g(x) = (1/n) sin(n x)$ for large $n$, we have:
  $
    u_(n)(x,y) = (1/(n^2)) sin(n x) sinh(n y).
  $
  At $y = 1$ and $x = pi/(2n)$, we get $u_(n)(pi/(2n), 1) = (1/(n^2)) sinh(n) approx (e^n)/(2n^2)$, which grows exponentially as $n -> oo$, despite the data being small in any reasonable norm.
] <ex:laplace-cauchy-ill-posed>

#note[
  The instability of the Cauchy problem for elliptic equations like Laplace's equation explains why such problems rarely occur in applications. Physical measurements of both the function and its normal derivative simultaneously at the same boundary are typically impossible.
]

#example(name: "Backward Heat Equation (Ill-posed)")[
  The backward heat equation:
  $
    (partial u)/(partial t) = -alpha (partial^2 u)/(partial x^2), quad t > 0,
  $
  with final condition $u(x, T) = g(x)$ is ill-posed. Solutions may not exist for arbitrary final data, and when they do exist, they are unstable. Small changes in the final data can lead to exponential growth in the solution at earlier times.

  This can be seen from the solution formula (formal):
  $
    hat(u)(xi, t) = hat(g)(xi) e^(alpha xi^2 (t-T)),
  $
  where $hat(u)$ denotes the Fourier transform. The exponential factor $e^(alpha xi^2 (t-T))$ for $t < T$ grows rapidly for high frequencies $xi$, causing instability.
] <ex:backward-heat-ill-posed>

#proposition(name: "Well-Posedness of the Forward Heat Equation")[
  The initial-boundary value problem for the *forward* heat equation:
  $
    cases(
      (partial u)/(partial t) - alpha Delta u = f text("in ") Omega times (0, T],
      u(x, 0) = g(x) text("in ") Omega,
      u(x, t) = 0 text("on ") partial Omega times [0, T],
    )
  $
  is well-posed in the sense of #link(<def:well-posedness>)[*Well-Posed Problem (Hadamard)*] for suitable data $f$ and $g$. The solution satisfies the stability estimate:
  $
    sup_(t in [0, T]) norm(u(dot, t))_(L^2(Omega)) <= norm(g)_(L^2(Omega)) + integral_0^T norm(f(dot, s))_(L^2(Omega)) dif s.
  $
  This stands in sharp contrast to #link(<ex:backward-heat-ill-posed>)[*Backward Heat Equation (Ill-posed)*], where the same estimate fails catastrophically. The full proof requires energy methods developed in *Energy Estimates and Smoothing Effect*.
] <prop:heat-well-posed>

#caution(title: "Importance of Well-Posedness")[
  Well-posedness is essential for a PDE to model a physical phenomenon correctly. An ill-posed problem indicates either an incomplete mathematical model or inappropriate auxiliary conditions. In numerical computations, ill-posed problems lead to unstable algorithms that amplify errors.
]

#note[
  While well-posedness is crucial for most applications, some important problems in inverse problems, imaging, and control theory are inherently ill-posed. In such cases, regularization techniques are used to obtain stable approximate solutions.
]

= Method of Characteristics and Quasilinear Equations // 特征线法与拟线性方程

The theory of first-order PDEs is built around a single unifying idea: _characteristic curves_ along which a PDE reduces to a system of ODEs. This chapter develops the method in full generality for quasilinear equations; the Hamilton--Jacobi and conservation-law applications follow in Part VI.

== Quasilinear Equations // 拟线性方程

Consider a first-order PDE with two independent variables:

#eq[$
  a(x, y, u) (partial u) / (partial x) + b(x, y, u) (partial u) / (partial y) = c(x, y, u).
$] <eq:quasilinear-pde>

where $u = u(x, y)$ is the unknown function and $a, b, c$ are given functions with $a$ and $b$ not both zero. By #link(<def:pde-linearity-classification>)[*Classification of PDEs by Linearity*], this equation is _quasilinear_: it is linear in the first-order derivatives, but the coefficients may depend on $u$ itself.

The left-hand side can be interpreted as a directional derivative:
$
  a (partial u)/(partial x) + b (partial u)/(partial y) = nabla u dot (a, b).
$
The equation states that the directional derivative of $u$ along the vector field $(a, b)$ equals $c$ at every point.

=== Characteristic Equations // 特征方程

The key idea is to find curves along which the PDE becomes an ODE. Introduce a parameter $t$ and construct curves $(x(t), y(t), u(t))$ in three-dimensional space whose tangent vector is parallel to $(a, b, c)$ at each point.

#definition(name: "Characteristic Curves")[
  The _characteristic curves_ of the quasilinear equation @eq:quasilinear-pde are the curves $(x(t), y(t), u(t))$ satisfying the _characteristic system_:
] <def:characteristic-curve>

#eq[$
  (dif x) / (dif t) = a(x, y, u), quad (dif y) / (dif t) = b(x, y, u), quad (dif u) / (dif t) = c(x, y, u).
$] <eq:char-system>

Along these curves, the PDE reduces to an ODE.

#lemma(name: "Solution Along Characteristics")[
  If $u(x,y)$ satisfies @eq:quasilinear-pde, then along any characteristic curve:
  $
    (dif u) / (dif t) = c(x(t), y(t), u(t)).
  $
] <lem:char-constant>

#proof[
  By the chain rule:
  $
    (dif u) / (dif t) = (partial u) / (partial x) (dif x) / (dif t) + (partial u) / (partial y) (dif y) / (dif t) = a (partial u)/(partial x) + b (partial u)/(partial y) = c.
  $
]

This lemma is the heart of the method: it converts the PDE into an ODE system along characteristic curves. The existence and uniqueness theory for the Cauchy problem then follows from the corresponding ODE theory (Picard--Lindelöf theorem).

The projection of the characteristic curve onto the $(x, y)$-plane (determined by the first two equations of @eq:char-system) is called the _characteristic baseline_.

#example(name: "Transport Equation")[
  The simplest first-order PDE is the _transport equation_:
  $
    (partial u)/(partial t) + a (partial u)/(partial x) = 0, quad a in bb(R).
  $
  This is @eq:quasilinear-pde with $a = 1$, $b = a$, and $c(x,y,u) = 0$ (here the independent variables are $(x, t)$). The characteristic system is:
  $
    (dif x) / (dif t) = a, quad (dif u) / (dif t) = 0.
  $
  The characteristics are straight lines $x = a t + x_0$ in the $x t$-plane, and $u$ is constant along each line. The general solution is:
  $
    u(x, t) = f(x - a t),
  $
  where $f$ is an arbitrary differentiable function. The solution represents a wave profile $f$ propagating at speed $a$ without change of shape.
] <ex:transport-equation>

#note[
  The transport equation is closely related to the wave equation: it is the simplest hyperbolic PDE and serves as a building block for understanding wave propagation; *Classification of Second-Order PDEs* makes this precise.
]

The example above illustrates the general strategy: (1) write down the characteristic equations @eq:char-system; (2) solve the ODE system; (3) use the initial data to determine the solution. We formalize this procedure in *Method of Characteristics*.

#note[
  Although we have presented the theory for two independent variables, the method extends directly to $n$ variables. The characteristic system for a first-order PDE in $n$ independent variables consists of $n + 1$ ODEs, and the same geometric ideas apply.
]

== Method of Characteristics // 特征线法

We now formalize the procedure illustrated in *Quasilinear Equations* into a systematic method for solving the Cauchy problem for first-order PDEs.

=== The Cauchy Problem // Cauchy 问题

Given the quasilinear equation @eq:quasilinear-pde, the _Cauchy problem_ consists of finding a solution $u(x, y)$ satisfying prescribed values on a curve $Gamma$ in the $(x, y)$-plane.

#definition(name: "Cauchy Problem for First-Order PDE")[
  Let $Gamma$ be a curve in $bb(R)^2$ parametrized by $(x_0(s), y_0(s))$ for $s in I subset bb(R)$, and let $u_0: I -> bb(R)$ be a given function. The _Cauchy problem_ for @eq:quasilinear-pde is:
  $
    cases(
      a (partial u)/(partial x) + b (partial u)/(partial y) = c(x, y, u) "along characteristics",
      u(x_0(s), y_0(s)) = u_0(s) "initial data on" Gamma,
    )
  $
  The curve $Gamma$ is called the _initial curve_ (or _base curve_), and $u_0$ is the _initial data_.
] <def:cauchy-first-order>

=== Solving via Characteristics // 特征线求解

The method proceeds in three steps.

*Step 1: Parametrize the initial data.* At each point $(x_0(s), y_0(s))$ on $Gamma$, the characteristic curve passing through this point carries the value $u_0(s)$. This gives the initial conditions for the characteristic system @eq:char-system:

#eq[$
  x(s, 0) = x_0(s), quad y(s, 0) = y_0(s), quad u(s, 0) = u_0(s).
$] <eq:char-initial-cond>

*Step 2: Solve the characteristic ODE system.* For each fixed $s$, solve @eq:char-system with initial conditions @eq:char-initial-cond to obtain a family of characteristic curves:
$
  (x(s, t), y(s, t), u(s, t)).
$

*Step 3: Invert the projection.* The map $(s, t) |-> (x(s, t), y(s, t))$ sends characteristic labels to points in the plane. If this map is locally invertible, we can solve for $(s, t)$ as functions of $(x, y)$ and substitute into $u(s, t)$ to obtain the solution $u(x, y)$.

=== The Transversality Condition // 横截条件

The invertibility in Step 3 is guaranteed by the implicit function theorem provided the Jacobian is nonzero.

#definition(name: "Non-characteristic Curve")[
  The initial curve $Gamma$ is said to be _non-characteristic_ at a point $P = (x_0(s), y_0(s))$ if
  $
    det (mat(
        x'_0(s), y'_0(s);
        a(x_0(s), y_0(s), u_0(s)), b(x_0(s), y_0(s), u_0(s))
      )) != 0.
  $
  Equivalently, the vector $(a, b)$ is not tangent to $Gamma$ at $P$.
] <def:non-characteristic>

Geometrically, the non-characteristic condition means that the characteristic direction $(a, b)$ is _transverse_ to the initial curve: characteristics cross $Gamma$ rather than running along it.

#theorem(name: "Local Existence and Uniqueness")[
  Let $a, b, c$ be $C^1$ functions, and let $Gamma$ be a $C^1$ non-characteristic initial curve with $C^1$ initial data $u_0$. Then the Cauchy problem of #link(<def:cauchy-first-order>)[*Cauchy Problem for First-Order PDE*] has a unique $C^1$ solution in a neighborhood of $Gamma$.
] <thm:cauchy-existence-unique>

#proof[
  Since $Gamma$ is non-characteristic, the Jacobian
  $
    J(s, t) = det (mat(
        (partial x)/(partial s), (partial y)/(partial s);
        (partial x)/(partial t), (partial y)/(partial t)
      ))
  $
  satisfies $J(s, 0) = x'_0(s) b - y'_0(s) a != 0$ at every point of $Gamma$. By the inverse function theorem, the map $(s, t) |-> (x(s, t), y(s, t))$ is a local diffeomorphism near $t = 0$. The solution $u(x, y) = u(s(x, y), t(x, y))$ is therefore well-defined and $C^1$ in a neighborhood of $Gamma$. Uniqueness follows from the uniqueness of the characteristic ODEs (Picard--Lindelöf theorem).
]

#example(name: "Cauchy Problem for the Transport Equation")[
  Consider the transport equation $u_t + a u_x = 0$ with initial data $u(x, 0) = g(x)$. The initial curve is the $x$-axis: $(x_0(s), t_0(s)) = (s, 0)$, with $u_0(s) = g(s)$.

  The characteristic system with initial conditions is:
  $
    (dif x) / (dif t) = a, quad x(s, 0) = s; quad quad (dif u) / (dif t) = 0, quad u(s, 0) = g(s).
  $
  Solving: $x(s, t) = s + a t$ and $u(s, t) = g(s)$. The map $(s, t) |-> (x, t) = (s + a t, t)$ has Jacobian $1 != 0$, so it is globally invertible: $s = x - a t$. The solution is:
  $
    u(x, t) = g(x - a t).
  $
] <ex:transport-cauchy>

=== Breakdown of Classical Solutions // 经典解的破裂

Even when the initial data is smooth, the solution of a _quasilinear_ (nonlinear in $u$) first-order PDE may cease to exist after a finite time. This occurs when characteristics cross, creating a _shock_.

#example(name: "Shock Formation in Burgers' Equation")[
  Consider _inviscid Burgers' equation_:
  $
    (partial u)/(partial t) + u (partial u)/(partial x) = 0, quad u(x, 0) = u_0(x).
  $
  This is @eq:quasilinear-pde with $a = 1$, $b = u$, $c = 0$. The characteristic system is:
  $
    (dif x) / (dif t) = u, quad (dif u) / (dif t) = 0.
  $
  Since $u$ is constant along characteristics, each characteristic is a straight line $x = u_0(s) t + s$ with slope $u_0(s)$. If $u_0$ is decreasing somewhere (i.e., $u'_0(s) < 0$ for some $s$), then characteristics emanating from regions where $u_0$ is larger will overtake those from regions where $u_0$ is smaller. The characteristics cross at time:
  $
    t^"break" = -1 / min u'_0(s),
  $
  provided $min u'_0(s) < 0$. At this time, the classical solution breaks down: $u_x$ becomes infinite (a _gradient catastrophe_).
] <ex:burgers-shock>

#note[
  After the breaking time $t^"break"$, the solution must be continued as a _weak solution_ that admits discontinuities (shocks). The theory of weak solutions and shock conditions is developed in *Conservation Laws in One Space Dimension*.
]

#note[
  #figure(
    image("./img/characteristics-crossing.svg", width: 70%),
    caption: [Characteristic curves in the $x t$-plane for Burgers' equation $u_t + u u_x = 0$ with decreasing initial data. The characteristics converge and intersect at the breaking time $t^"break"$, where the classical solution develops a gradient catastrophe.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:characteristics-crossing>
]

// ==========================================================================
// Chapter 3: Classification of Second-Order PDEs (二阶方程分类)
// 设计思路：一阶方程已给出第一种可解模型，此处把二阶方程按主部归为三类，
// 建立类型 → 定性行为（传播 / 扩散 / 稳态）的对应；三类方程的完整理论在 Part II。
//   Section 3.1: Linear Second-Order Equations (线性二阶方程)
//   Section 3.2: Elliptic, Parabolic, Hyperbolic Types (椭圆型、抛物型、双曲型)
//   Section 3.3: Canonical Forms and Characteristics (标准形与特征线)
// ==========================================================================

= Classification of Second-Order PDEs // 二阶偏微分方程分类

The three model equations — Laplace, heat, and wave — exhibit fundamentally different solution behaviors: harmonic functions are smooth, heat flow is irreversible, and waves propagate at finite speed. This chapter reveals the algebraic invariant behind this trichotomy: the _principal symbol_ of the second-order operator determines the equation type, which in turn governs the geometry of _characteristic surfaces_ and the canonical form to which the equation can be reduced.

== Linear Second-Order Equations // 线性二阶方程

The most general linear second-order PDE for $u: Omega subset bb(R)^n -> bb(R)$ takes the form

#eq[$
  L[u] = sum_(i, j = 1)^n a_(i j)(x) (partial^2 u) / (partial x_i partial x_j) + sum_(i=1)^n b_(i)(x) (partial u) / (partial x_i) + c(x) u = f(x),
$] <eq:general-2nd-order>

where $a_(i j), b_i, c, f$ are given functions on $Omega$. By #link(<def:pde-linearity-classification>)[*Classification of PDEs by Linearity*], this equation is _linear_: the unknown $u$ and all its derivatives appear to the first power. We assume $a_(i j) = a_(j i)$ throughout (any non-symmetric coefficient matrix can be symmetrized since $u_(x_i x_j) = u_(x_j x_i)$ for $C^2$ solutions).

=== The Coefficient Matrix and Principal Symbol // 系数矩阵与主符号

The second-order part of $L$ is encoded in the symmetric _coefficient matrix_:

$
  A(x) = (a_(i j)(x))_(1 <= i, j <= n).
$

The operator decomposes as $L[u] = L_2[u] + L_1[u] + c u$, where the _principal (second-order) part_ is

$
  L_2[u] = sum_(i, j = 1)^n a_(i j)(x) (partial^2 u) / (partial x_i partial x_j),
$

and $L_1[u] = sum_i b_(i)(x) u_(x_i)$ is the first-order part.

#definition(name: "Principal Symbol")[
  The _principal symbol_ of the operator $L$ is the quadratic form
  #eq[$
    a(x, xi) = sum_(i, j = 1)^n a_(i j)(x) xi_i xi_j = xi^"T" A(x) xi,
  $] <eq:principal-symbol>
  where $xi = (xi_1, dots, xi_n) in bb(R)^n$. The _full symbol_ of $L$ is $sigma(x, xi) = a(x, xi) + "i" sum_i b_(i)(x) xi_i - c(x)$, which incorporates lower-order contributions.
]

The principal symbol captures the highest-order behavior of the operator. Since classification depends only on the leading derivatives, the principal symbol — not the full symbol — determines the equation type.

=== Characteristic Surfaces // 特征曲面

The concept of characteristic surfaces generalizes the characteristic curves of first-order PDEs (#link(<def:characteristic-curve>)[*Characteristic Curves*]) to the second-order setting.

#definition(name: "Characteristic Surface")[
  A hypersurface $S subset bb(R)^n$ is a _characteristic surface_ for the operator $L$ if at every point $x in S$, the principal symbol vanishes in the direction of the normal $nu(x)$ to $S$:
  #eq[$
    a(x, nu) = sum_(i, j = 1)^n a_(i j)(x) nu_i nu_j = 0.
  $] <eq:characteristic-eq>
] <def:char-surface>

Characteristic surfaces are the loci along which singularities of solutions can propagate, and across which information may fail to determine the solution uniquely.

#example(name: "Characteristics of Model Equations")[
  *Laplace equation* $Delta u = 0$: Here $A = I$, so $a(xi) = xi_1^2 + dots + xi_n^2 = abs(xi)^2$. The characteristic equation $abs(nu)^2 = 0$ has no nonzero real solutions. The Laplace equation has _no real characteristic surfaces_.

  *Heat equation* $u_t = alpha u_(x x)$: With $(x_1, x_2) = (x, t)$, the coefficient matrix is $A = mat((alpha, 0), (0, 0))$. The characteristic equation $alpha nu_1^2 = 0$ gives $nu_1 = 0$, so surfaces $t = text("const")$ are characteristic. These are precisely the initial/boundary surfaces for the Cauchy problem (#link(<def:cauchy-problem>)[*Initial Value Problem (Cauchy Problem)*]).

  *Wave equation* $u_(t t) - a^2 u_(x x) = 0$: With $(x_1, x_2) = (x, t)$, we have $A = mat((-a^2, 0), (0, 1))$. The characteristic equation $-a^2 nu_1^2 + nu_2^2 = 0$ yields $nu_2 = +- a nu_1$, giving characteristic lines $x +- a t = text("const")$ in the $(x, t)$-plane.
]

=== The Characteristic ODE in Two Dimensions // 二维特征 ODE

For operators with two independent variables, the characteristic equation reduces to an ODE for the characteristic curves.

#proposition(name: "Characteristic Equation as ODE")[
  Let $n = 2$ with $(x_1, x_2) = (x, y)$, and write the principal part as $a u_(x x) + 2 b u_(x y) + c u_(y y)$, so that
  $
    A = mat((a, b), (b, c)).
  $
  The characteristic equation $a nu_1^2 + 2 b nu_1 nu_2 + c nu_2^2 = 0$ with $(nu_1, nu_2) = (d y, -d x)$ becomes
  #eq[$
    a (d y)^2 - 2 b dif x dif y + c (d x)^2 = 0,
  $] <eq:char-ode-2d>
  which yields the ODE for characteristic curves:
  $
    (d y) / (d x) = (b +- sqrt(b^2 - a c)) / a.
  $
  The _discriminant_ $Delta = b^2 - a c$ governs the nature of the solutions.
] <prop:char-ode>

#proof[
  Substitute $nu_1 = d y$ and $nu_2 = -d x$ into $a nu_1^2 + 2 b nu_1 nu_2 + c nu_2^2 = 0$:
  $
    a (d y)^2 + 2 b (d y)(-d x) + c (-d x)^2 = a (d y)^2 - 2 b dif x dif y + c (d x)^2 = 0.
  $
  Dividing by $(d x)^2$ and setting $lambda = (d y)/(d x)$:
  $
    a lambda^2 - 2 b lambda + c = 0 => lambda = (2 b +- sqrt(4 b^2 - 4 a c)) / (2 a) = (b +- sqrt(b^2 - a c)) / a.
  $
]

#note(title: "Extension to $n$ dimensions")[
  In general, the classification is determined by the eigenvalue signature of $A(x)$:
  - _Elliptic_: all eigenvalues have the same sign ($A$ is definite)
  - _Hyperbolic_: exactly one eigenvalue has a different sign from the rest
  - _Parabolic_: $A$ is singular (at least one zero eigenvalue)

  In two dimensions, these reduce to conditions on the discriminant $Delta = b^2 - a c$, since $det A = a c - b^2 = -Delta$. The systematic study of the three types in 2D is the subject of the next section.
]

== Elliptic, Parabolic, Hyperbolic Types // 椭圆型、抛物型、双曲型

In two independent variables, the classification reduces to a single algebraic quantity: the _discriminant_ of the principal part. We work with the general linear second-order equation in $(x, y)$:

#eq[$
  a(x, y) (partial^2 u)/(partial x^2) + 2 b(x, y) (partial^2 u)/(partial x partial y) + c(x, y) (partial^2 u)/(partial y^2) + text("lower-order terms") = f(x, y),
$] <eq:general-2d>

where the principal part has coefficient matrix $A = mat((a, b), (b, c))$ with $det A = a c - b^2$.

#definition(name: "Classification in Two Dimensions")[
  Let $Delta = b^2 - a c$ be the _discriminant_ of the principal part at a point $(x_0, y_0)$. The equation is classified at that point as:

  - *Elliptic* if $Delta < 0$ (equivalently, $det A > 0$): the matrix $A$ is definite.
  - *Parabolic* if $Delta = 0$ (equivalently, $det A = 0$): the matrix $A$ is singular.
  - *Hyperbolic* if $Delta > 0$ (equivalently, $det A < 0$): the matrix $A$ is indefinite.

  If the type is the same at every point of the domain $Omega$, the equation is said to be _of that type_ on $Omega$. If the type varies, the equation is of _mixed type_.
] <def:pde-type-2d>

The connection to characteristic surfaces (#link(<def:char-surface>)[*Characteristic Surface*]) is direct: the characteristic equation $a (d y)^2 - 2 b dif x dif y + c (d x)^2 = 0$ from @eq:char-ode-2d has real solutions if and only if $Delta >= 0$. Thus:
- _Elliptic_: no real characteristic curves (solutions are smooth)
- _Parabolic_: one family of characteristic curves (one degenerate direction)
- _Hyperbolic_: two distinct families of characteristic curves (wave-like propagation)

#example(name: "Classification of Model Equations")[
  We classify the three model equations — Laplace, heat, and wave — using #link(<def:pde-type-2d>)[*Classification in Two Dimensions*].

  *Laplace equation* $u_(x x) + u_(y y) = 0$: Here $a = 1$, $b = 0$, $c = 1$, so $Delta = 0 - 1 = -1 < 0$. The Laplace equation is _elliptic_ everywhere.

  *Heat equation* $u_t - alpha u_(x x) = 0$: With $(x_1, x_2) = (x, t)$, we have $a = -alpha$, $b = 0$, $c = 0$, so $Delta = 0 - 0 = 0$. The heat equation is _parabolic_ everywhere. The characteristic surfaces are $t = text("const")$, consistent with @eq:char-ode-2d.

  *Wave equation* $u_(t t) - a^2 u_(x x) = 0$: With $(x_1, x_2) = (x, t)$, the coefficient matrix is $A = mat((-a^2, 0), (0, 1))$, so $Delta = 0^2 - (-a^2)(1) = a^2 > 0$. The wave equation is _hyperbolic_ everywhere. The characteristic lines $x +- a t = text("const")$ are the two families found in @eq:char-ode-2d.
] <ex:model-equations-type>

#example(name: "Tricomi Equation and Mixed Type")[
  The *Tricomi equation* is
  $
    y (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) = 0.
  $
  Here $a = y$, $b = 0$, $c = 1$, so $Delta = 0 - y = -y$. The type depends on the sign of $y$:
  - $y > 0$: $Delta < 0$, _elliptic_ (the upper half-plane)
  - $y = 0$: $Delta = 0$, _parabolic_ (the $x$-axis)
  - $y < 0$: $Delta > 0$, _hyperbolic_ (the lower half-plane)

  The Tricomi equation is the prototypical _mixed-type_ PDE. It arises in transonic gas dynamics, where the flow transitions from subsonic (elliptic) to supersonic (hyperbolic) across the sonic line $y = 0$. The boundary value problem for the Tricomi equation — elliptic in the upper half-plane with data prescribed on the parabolic degeneracy — is known as the _Tricomi problem_.
] <ex:tricomi>

#note(title: "Summary of the 2D classification")[
  The following table summarizes the three types:

  #tex-table(
    ("Type", "Discriminant", [$det A$], "Characteristics"),
    ("Elliptic", [$Delta < 0$], [$> 0$], "No real characteristics"),
    ("Parabolic", [$Delta = 0$], [$= 0$], "One degenerate family"),
    ("Hyperbolic", [$Delta > 0$], [$< 0$], "Two distinct families"),
  )

  The transport equation $u_t + a u_x = 0$, introduced in #link(<ex:transport-equation>)[*Transport Equation*], is a _first-order_ hyperbolic equation. When viewed as a second-order equation (by differentiating), it satisfies the wave equation $u_(t t) - a^2 u_(x x) = 0$, confirming the consistency between the first-order and second-order classifications.
]

== Canonical Forms and Characteristics // 标准形与特征线

The classification of #link(<def:pde-type-2d>)[*Classification in Two Dimensions*] is not merely a labeling scheme: it determines the _canonical form_ to which any equation of that type can be reduced by a suitable change of variables. The characteristic curves computed in @eq:char-ode-2d provide exactly the coordinates needed for this reduction.

We work with the general linear second-order equation in two variables @eq:general-2d:
$
  a (partial^2 u)/(partial x^2) + 2 b (partial^2 u)/(partial x partial y) + c (partial^2 u)/(partial y^2) + text("lower-order terms") = f(x, y).
$

=== Hyperbolic Equations // 双曲型方程

When $Delta = b^2 - a c > 0$, the characteristic ODE @eq:char-ode-2d has two distinct real families of solutions:
$
  phi(x, y) = c_1, quad psi(x, y) = c_2.
$

#theorem(name: "Hyperbolic Canonical Form")[
  Let $Delta > 0$ in a domain $Omega$. Introduce characteristic coordinates $xi = phi(x, y)$ and $eta = psi(x, y)$. In these coordinates, the equation reduces to the _first canonical form_:
  #eq[$
    u_(xi eta) = Phi(xi, eta, u, u_xi, u_eta).
  $] <eq:canonical-hyperbolic>
  Equivalently, setting $alpha = xi + eta$ and $beta = xi - eta$, one obtains the _second canonical form_:
  #eq[$
    u_(alpha alpha) - u_(beta beta) = Psi(alpha, beta, u, u_alpha, u_beta).
  $] <eq:canonical-hyperbolic-alt>
]

#proof[
  The chain rule gives:
  $
    (partial u)/(partial x) &= (partial u)/(partial xi) (partial phi)/(partial x) + (partial u)/(partial eta) (partial psi)/(partial x), \
    (partial u)/(partial y) &= (partial u)/(partial xi) (partial phi)/(partial y) + (partial u)/(partial eta) (partial psi)/(partial y).
  $
  Computing second derivatives and substituting into @eq:general-2d, the coefficient of $u_(xi xi)$ is $a phi_x^2 + 2 b phi_x phi_y + c phi_y^2$, which vanishes precisely because $phi = text("const")$ satisfies the characteristic ODE @eq:char-ode-2d. Similarly, the coefficient of $u_(eta eta)$ vanishes because $psi = text("const")$ is also a characteristic family. The only surviving second-order term is proportional to $u_(xi eta)$, yielding @eq:canonical-hyperbolic. The second form follows by a linear change of variables.
]

#example(name: "Wave Equation in Canonical Form")[
  The wave equation $u_(t t) - a^2 u_(x x) = 0$ has $a_"coeff" = -a^2$, $b = 0$, $c_"coeff" = 1$ (with variables $(x, t)$), so $Delta = a^2 > 0$. The characteristic ODE gives:
  $
    -a^2 (d t)^2 + (d x)^2 = 0 quad => quad x +- a t = text("const").
  $
  Setting $xi = x + a t$ and $eta = x - a t$, the wave equation becomes $u_(xi eta) = 0$, which integrates directly to $u = F(xi) + G(eta) = F(x + a t) + G(x - a t)$. This recovers the _d'Alembert formula_: every solution is a superposition of right- and left-traveling waves.
]

=== Parabolic Equations // 抛物型方程

When $Delta = 0$, the characteristic ODE has a single repeated family of solutions $phi(x, y) = c$.

#theorem(name: "Parabolic Canonical Form")[
  Let $Delta = 0$ in a domain $Omega$. Set $xi = phi(x, y)$ and choose $eta = psi(x, y)$ to be any function functionally independent of $phi$. In these coordinates, the equation reduces to:
  #eq[$
    u_(eta eta) = Phi(xi, eta, u, u_xi, u_eta).
  $] <eq:canonical-parabolic>
  Only one second-order derivative survives.
]

The proof follows the same chain-rule computation: since $Delta = 0$, the two characteristic families coincide, so both the $u_(xi xi)$ and $u_(xi eta)$ coefficients vanish, leaving only $u_(eta eta)$.

#example(name: "Heat Equation in Canonical Form")[
  The heat equation $u_t = alpha u_(x x)$ has $a = -alpha$, $b = 0$, $c_"coeff" = 0$ (with variables $(x, t)$), so $Delta = 0$. The characteristic ODE gives $-alpha (d t)^2 = 0$, so $t = text("const")$ is the single characteristic family. Setting $xi = t$ and $eta = x$, the equation is already in canonical form @eq:canonical-parabolic:
  $
    u_(eta eta) = (1) / (alpha) u_xi.
  $
  The variable $xi = t$ plays the role of the "evolution parameter," and $eta = x$ is the spatial variable. The absence of a $u_(xi xi)$ term reflects the irreversible nature of diffusion.
]

=== Elliptic Equations // 椭圆型方程

When $Delta < 0$, the characteristic ODE has no real solutions. However, it has two _complex conjugate_ families:
$
  phi(x, y) = alpha(x, y) + "i" beta(x, y) = c_1, quad overline(phi)(x, y) = alpha(x, y) - "i" beta(x, y) = c_2.
$

#theorem(name: "Elliptic Canonical Form")[
  Let $Delta < 0$ in a domain $Omega$. Set $alpha = text("Re")(phi)$ and $beta = text("Im")(phi)$. In these coordinates, the equation reduces to:
  #eq[$
    u_(alpha alpha) + u_(beta beta) = Phi(alpha, beta, u, u_alpha, u_beta).
  $] <eq:canonical-elliptic>
]

#proof[
  If we formally apply the hyperbolic reduction with complex coordinates $z = alpha + "i" beta$ and $bar(z) = alpha - "i" beta$, the canonical form would be $u_(z bar(z)) = 0$. Converting back to real variables via $alpha = (z + bar(z)) / 2$, $beta = (z - bar(z)) / (2"i")$ transforms $4 u_(z bar(z))$ into $u_(alpha alpha) + u_(beta beta)$, yielding @eq:canonical-elliptic.
]

#example(name: "Laplace Equation in Canonical Form")[
  The Laplace equation $u_(x x) + u_(y y) = 0$ has $a = 1$, $b = 0$, $c = 1$, so $Delta = -1 < 0$. The characteristic ODE gives:
  $
    (d y)^2 + (d x)^2 = 0 quad => quad y +-"i"x = text("const").
  $
  The complex characteristic families are $z = y + "i"x$ and $bar(z) = y - "i"x$, giving $alpha = y$, $beta = x$. The equation is already in canonical form: $u_(alpha alpha) + u_(beta beta) = 0$. Solutions are precisely the _harmonic functions_, and the canonical form reveals why elliptic equations have no preferred direction — the operator is isotropic.
]

=== Summary and the Transport Equation Revisited // 总结：传输方程再探

The following table summarizes the canonical forms and their characteristic geometry:

#tex-table(
  ("Type", "Canonical form", "Coordinates", "Characteristics"),
  ("Elliptic", [$u_(alpha alpha) + u_(beta beta) = Phi$], [$alpha + "i" beta = phi (x, y)$], "Complex; no real curves"),
  ("Parabolic", [$u_(eta eta) = Phi$], [$xi = phi (x, y)$, $eta$ free], "One real family"),
  ("Hyperbolic", [$u_(xi eta) = Phi$], [$xi = phi$, $eta = psi$], "Two real families"),
)

#note(title: "The transport equation previewed")[
  The transport equation $u_t + a u_x = 0$, developed in detail in #link(<ex:transport-equation>)[*Transport Equation*], is "the simplest hyperbolic PDE". From the second-order perspective of this chapter, we can now make this precise.

  Differentiating $u_t + a u_x = 0$ with respect to $t$ and $x$ yields:
  $
    (partial^2 u)/(partial t^2) + a (partial^2 u)/(partial x partial t) = 0, quad (partial^2 u)/(partial x partial t) + a (partial^2 u)/(partial x^2) = 0.
  $
  Eliminating the mixed derivative gives $u_(t t) - a^2 u_(x x) = 0$: every solution of the transport equation also satisfies the wave equation. The characteristic lines $x - a t = text("const")$ of the transport equation are one of the two characteristic families of the wave equation; the other family $x + a t = text("const")$ corresponds to left-traveling waves, which the transport equation does not see.

  This confirms the classification hierarchy: first-order hyperbolic equations are the "square roots" of second-order hyperbolic equations, and the characteristic structure is consistent across both levels.
]

=== Characteristics of the Three Types: A Visual Comparison // 三类特征线的视觉对比

#figure(
  image("img/characteristics-three-types.svg", width: 90%),
  caption: [Characteristic curves for the three types of second-order PDEs. _Left_: Elliptic — no real characteristics (complex conjugate families). _Center_: Parabolic — one degenerate family of parallel lines. _Right_: Hyperbolic — two transverse families of characteristic curves.],
  placement: auto,
  supplement: [Fig.],
) <fig:characteristics-three-types>

The figure above provides a geometric summary of the classification. The characteristic curves (#link(<def:char-surface>)[*Characteristic Surface*]) partition the domain differently for each type:
- *Elliptic*: no real characteristics. Information propagates in all directions equally; solutions are smooth.
- *Parabolic*: one family of characteristics. Information propagates along a single preferred direction (the "time" direction); solutions smooth out in that direction.
- *Hyperbolic*: two transverse families. Information propagates along characteristics; solutions can develop singularities along characteristic curves.


#part("The Three Model Equations") // 三大模型方程
= Wave Equation // 波动方程

The wave equation is the prototypical hyperbolic equation.
Its canonical form in one dimension was obtained in @eq:canonical-hyperbolic, and its fundamental solution is constructed in #link(<ex:fund-wave>)[*Fundamental Solutions*].

The chapter is organized around one fully general problem — the Cauchy problem on $bb(R)^n$ with a source term *and* nonzero initial data.
We first derive the equation itself from mechanics — the vibrating string by Newton's second law, acoustic waves by conservation of momentum — and discuss the initial and boundary conditions that select a well-posed problem.

The solution is then built in three stages.
First the *homogeneous* equation is solved: in one dimension by *d'Alembert's formula* via the method of traveling waves, including the semi-infinite string by the method of extensions, and in higher dimensions by spherical means and the method of descent.
The *superposition principle* then reduces the inhomogeneous problem to the homogeneous one, and *Duhamel's principle* supplies the source contribution in every dimension.
On a bounded interval the initial-boundary value problem is treated by *separation of variables*.

The analytic core of the chapter is the *energy method*: conservation of energy on bounded domains, the local energy inequality on characteristic cones, and the resulting uniqueness and stability of the mixed and of the Cauchy problem.
The chapter closes with the qualitative theory — finite propagation speed, Huygens' principle, dispersive decay.
The picture that emerges is the counterpart of the heat equation of the next chapter: the wave equation *propagates* information at finite speed, conserves energy, and does not regularize the data.

Four ingredients are borrowed from later parts: the fundamental solution (*Analytical Tools*), weak formulations (*Elliptic Theory*), the spectral theory of eigenfunction expansions (*Solution Methods and Numerical Methods*), and the theory of first-order systems (*Hyperbolic Theory and Conservation Laws*).

== Derivation of the Wave Equation and the Cauchy Problem // 波动方程的导出与柯西问题

We now fix the object of the chapter. This section first formulates the general Cauchy problem in space dimension $n$, then derives the wave equation from mechanics — both derivations follow the same pattern, applying Newton's second law, equivalently the balance of momentum, to an infinitesimal material element and then linearizing for small disturbances — and finally discusses the initial and boundary conditions that select a well-posed problem.

=== The Cauchy Problem in $bb(R)^n$ // R^n 上的柯西问题

Throughout the chapter we work in dimension $n$, writing $bold(x) = (x_1, dots, x_n)$ for a point of $bb(R)^n$; in one dimension $bold(x)$ is the single variable $x$, and we write it without boldface. The wave speed is $a > 0$. In its most general form the problem carries both a source and arbitrary initial data.

#definition(name: "The Wave Equation")[
  Let $a > 0$ and let $f$ be a given source. The *wave equation* in $bb(R)^n$ is
  $
    u_(t t) - a^2 Delta u = f (bold(x), t),
  $
  where $u (bold(x), t)$ is the unknown function and the constant $a$ is the wave speed.
] <def:wave-equation>

#definition(name: "The General Cauchy Problem")[
  The *general Cauchy problem* for the wave equation in $bb(R)^n$ with speed $a > 0$ is to find $u: bb(R)^n times [0, oo) -> bb(R)$ with
  #eq[$
    cases(
      (partial^2 u)/(partial t^2) = a^2 Delta u + f (bold(x), t) quad "in" quad bb(R)^n times (0, oo),
      u (bold(x), 0) = phi (bold(x)) "and" (partial u)/(partial t) (bold(x), 0) = psi (bold(x))
    )
  $] <eq:general-cauchy-wave>
  where $Delta$ is the Laplacian in $bold(x)$, $f$ a given source, and $phi, psi$ the initial displacement and velocity.
] <def:general-cauchy-wave>

The chapter solves this problem for $n = 1, 2, 3$; the same pattern governs higher dimensions, and we indicate the general structure where it clarifies the picture.

The *homogeneous* equation with nonzero data is solved in *D'Alembert's Formula* (one dimension) and *Cauchy Problem in Higher Dimensions* (higher dimensions); the *inhomogeneous* equation with zero data is reduced to the homogeneous one in *Duhamel's Principle*. Boundary conditions replace the Cauchy formulation entirely once the medium has an end: the half-line is treated in *D'Alembert's Formula*, and the bounded interval — an initial-boundary value problem rather than a Cauchy problem — in *Separation of Variables for the Wave Equation*.

=== The Vibrating String // 弦振动

Consider a flexible string stretched to a constant tension $T$, with constant mass density $rho$ per unit length, executing small transverse vibrations described by the displacement $u (x, t)$.
Isolate the segment between $x$ and $x + Delta x$.
The only forces acting on it are the tensions at the two endpoints — directed along the tangents of the string — and, if present, an external transverse load of magnitude $F (x, t)$ per unit length.

Since the vibrations are small, the slope is small everywhere, $abs(u_x) << 1$, and the length of the segment differs from $Delta x$ only in higher order.
The horizontal components of the two tensions balance, while the vertical components produce the net transverse force: since $sin theta = u_x / sqrt(1 + u_x^2) approx u_x$, Newton's second law for the transverse motion of the segment (mass $rho Delta x$) reads
$
  rho Delta x dot (partial^2 u)/(partial t^2) = T ((partial u)/(partial x) (x + Delta x, t) - (partial u)/(partial x) (x, t)) + F (x, t) Delta x.
$
Dividing by $rho Delta x$ and letting $Delta x -> 0$ yields
#eq[$
  (partial^2 u)/(partial t^2) = a^2 (partial^2 u)/(partial x^2) + f (x, t), quad a^2 = T / rho,
$] <eq:wave-string>
with $f = F / rho$ the forcing per unit mass. This is the one-dimensional wave equation: the wave speed $a = sqrt(T / rho)$ grows with the tension and decreases with the density, as physical intuition demands.

#figure(
  image("./img/wave-string-element.svg", width: 62%),
  caption: [Force analysis of a string element. The segment between $x$ and $x + Delta x$ is acted upon by the tension $T$ at both endpoints, directed along the tangents, and by the external load $F$. Small slopes give $sin theta approx tan theta = u_x$, and the vertical imbalance of the tensions produces the transverse acceleration.],
  placement: auto,
  supplement: [Fig.],
) <fig:wave-string-element>

#note(title: "Momentum form")[
  Newton's second law for the whole segment is equivalent to the balance of linear momentum in integral form: for any piece $(x_1, x_2)$ of the string,
  $
    (dif)/(dif t) integral_(x_1)^(x_2) rho (partial u)/(partial t) dif x = [T (partial u)/(partial x)]_(x_1)^(x_2) + integral_(x_1)^(x_2) F dif x.
  $
  For smooth $u$ this localizes to the same equation; the integral form is the more fundamental statement and remains meaningful for nonsmooth solutions — the viewpoint of the weak formulations of *Boundary Value Problems for Elliptic Equations*.
]

=== Acoustic Waves in Three Dimensions // 三维声波方程

The same balance laws produce the wave equation in three space dimensions. Consider an inviscid compressible fluid at rest, with constant density $rho_0$ and pressure $p_0$; a sound wave is a small perturbation, described by the velocity field $bold(v) (x, t)$ and the pressure perturbation $p (x, t)$. Conservation of momentum for a material volume, linearized to first order in the perturbation (the convective term $rho (bold(v) dot nabla) bold(v)$ is quadratic and discarded), gives
#eq[$
  rho_0 (partial bold(v))/(partial t) + nabla p = bold(0).
$] <eq:acoustic-momentum>
Mass conservation and the adiabatic equation of state close the system: the density perturbation $rho'$ satisfies $rho'_t + rho_0 "div" bold(v) = 0$, and $p = c^2 rho'$ with $c^2 = ((partial p)/(partial rho))_s > 0$ the square of the *speed of sound*. Applying $partial_t$ to the continuity equation, taking the divergence of the momentum equation, and eliminating $bold(v)$:
#eq[$
  (partial^2 p)/(partial t^2) = c^2 Delta p, quad (partial^2 rho')/(partial t^2) = c^2 Delta rho',
$] <eq:acoustic-wave>
and each component of $bold(v)$ satisfies the same equation. Thus every small acoustic disturbance propagates according to the three-dimensional wave equation with speed $c$. Equivalently, the first-order system
#eq[$
  (partial bold(v))/(partial t) = -1/rho_0 nabla p, quad (partial p)/(partial t) = -rho_0 c^2 "div" bold(v)
$] <eq:acoustic-system>
is the prototype of the symmetric hyperbolic systems studied in *Linear Hyperbolic Systems*; its scalar unknowns satisfy the wave equation.

#h(2em)

The wave equation is second order in time, so a well-posed problem must prescribe *two* initial conditions: the initial displacement $u (bold(x), 0) = phi (bold(x))$ and the initial velocity $u_t (bold(x), 0) = psi (bold(x))$. These data, together with the equation, select the *Cauchy problem* on $bb(R)^n$ — the object of the next three sections.

If the medium is bounded, the solution is further constrained on the spatial boundary and the problem is no longer of Cauchy type: it becomes an *initial-boundary value problem*, with the two initial conditions above supplemented by a boundary condition.
Three boundary conditions are physically meaningful:
- a *fixed* end prescribes $u = 0$ (Dirichlet);
- a *free* end prescribes $(partial u)/(partial nu) = 0$ (Neumann);
- an *elastic attachment* prescribes a linear combination of $u$ and $(partial u)/(partial nu)$ (Robin), where $nu$ denotes the outward unit normal.

A single end already modifies the solution, as the semi-infinite string treated in *D'Alembert's Formula* shows.
Two ends — a bounded interval — require the spectral method of *Separation of Variables for the Wave Equation*, where the initial-boundary value problem is formulated precisely.

== The Homogeneous Equation: D'Alembert's Formula // 齐次方程：达朗贝尔公式

=== The One-Dimensional Cauchy Problem // 一维柯西问题

#definition(name: "The One-Dimensional Cauchy Problem")[
  The *homogeneous Cauchy problem* for the one-dimensional wave equation with speed $a > 0$ is to find $u: bb(R) times [0, oo) -> bb(R)$ with
  #eq[$
    cases(
      (partial^2 u)/(partial t^2) = a^2 (partial^2 u)/(partial x^2) quad "in" quad bb(R) times (0, oo),
      u (x, 0) = phi (x) "and" (partial u)/(partial t) (x, 0) = psi (x)
    )
  $] <eq:cauchy-wave>
  where $phi, psi: bb(R) -> bb(R)$ are the initial displacement and velocity.
] <def:cauchy-wave>

#theorem(name: "D'Alembert's Formula")[
  For $phi in C^2 (bb(R))$ and $psi in C^1 (bb(R))$, the Cauchy problem (#link(<eq:cauchy-wave>)[Eq.]) has the unique classical solution
  $
    u (x, t) = (phi (x + a t) + phi (x - a t))/2 + 1/(2 a) integral_(x - a t)^(x + a t) psi (s) dif s.
  $
  In particular $u in C^2 (bb(R) times [0, oo))$.
] <thm:d-alembert>

#proof[
  *Step 1: General solution.* By the canonical form of #link(<eq:canonical-hyperbolic>)[*Canonical Forms and Characteristics*], every $C^2$ solution has the form
  $
    u (x, t) = F (x - a t) + G (x + a t),
  $
  a superposition of a right-moving and a left-moving wave.

  *Step 2: Fit the data.* The initial conditions give
  $
    F (x) + G (x) = phi (x), quad -a F' (x) + a G' (x) = psi (x).
  $
  Integrating the second equation: $F (x) - G (x) = -1/a integral_0^x psi (s) dif s + "const"$. Solving for $F$ and $G$ and substituting $x = x + a t$, $x = x - a t$ yields the formula.
]

#note[
  The two terms in the formula are traveling waves: $F (x - a t)$ moves right with speed $a$ without changing shape, $G (x + a t)$ moves left. The initial velocity $psi$ contributes the integral term, whose value at $(x, t)$ depends on $psi$ only on the interval $[x - a t, x + a t]$ — the first manifestation of finite propagation speed (*Finite Propagation Speed and Dispersive Decay*).
]

=== The Method of Traveling Waves // 传播波法

#note(title: "Method of traveling waves")[
  The two steps of the proof constitute the classical *method of traveling waves*: seek the solution as a superposition of a right-moving profile $F (x - a t)$ and a left-moving profile $G (x + a t)$, then determine the profiles from the data. Solving the equations of Step 2 gives
  $
    F (x) = 1/2 phi (x) - 1/(2 a) integral_0^x psi (s) dif s, quad G (x) = 1/2 phi (x) + 1/(2 a) integral_0^x psi (s) dif s,
  $
  up to a constant that cancels between $F$ and $G$. Thus the initial displacement splits into two half-amplitude waves running in opposite directions, while the initial velocity fills in the integral term.

  The fully general problem — nonzero data *and* a source $f (x, t)$ — is handled by #link(<prop:wave-superposition-split>)[the superposition split] of *Duhamel's Principle*: the d'Alembert solution supplies the homogeneous part, and the zero-data part is the object of Duhamel's principle in the next section. The splitting of the initial displacement is illustrated in #link(<fig:wave-traveling-waves>)[Figure].
]

#note[
  #figure(
    image("./img/wave-dalembert-traveling-waves.svg", width: 88%),
    caption: [Splitting of the initial displacement for $psi equiv 0$. (a) The half-amplitude profiles $F (x - a t)$ and $G (x + a t)$ travel to the right and to the left without changing shape. (b) The solution $u = F (x - a t) + G (x + a t)$ at increasing times: the initial pulse splits into two waves running in opposite directions.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:wave-traveling-waves>
]

=== The Semi-Infinite String: The Method of Extensions // 半无界弦：延拓法

The d'Alembert solution also covers problems on a *semi-infinite* string $x > 0$, provided the boundary condition at the end $x = 0$ can be encoded in the data.
The tool is the *method of extensions*: extend the data from $x > 0$ to the whole line in such a way that the d'Alembert solution of the extended problem automatically satisfies the boundary condition — the same reflection principle as the method of images for Green functions (*Method of Images and Conformal Mapping*).
The extension is dictated by the boundary condition: a *fixed end* $u (0, t) = 0$ calls for an *odd* extension, a *free end* $u_x (0, t) = 0$ for an *even* one.

#proposition(name: "The Semi-Infinite String by the Method of Extensions")[
  Let $phi, psi$ be given on $x >= 0$, and let $u$ solve the wave equation on $x > 0$ with $u (x, 0) = phi (x)$, $u_t (x, 0) = psi (x)$ and a boundary condition at $x = 0$. Then:
  - *Fixed end* $u (0, t) = 0$ (with the compatibility condition $phi (0) = 0$): extend the data *oddly*, $tilde(phi) (x) = phi (x)$, $tilde(psi) (x) = psi (x)$ for $x >= 0$ and $tilde(phi) (x) = -phi (-x)$, $tilde(psi) (x) = -psi (-x)$ for $x < 0$. The restriction of the d'Alembert solution to $x > 0$ is
    $
      u (x, t) = cases(
        1/2 (phi (x + a t) + phi (x - a t)) + 1/(2 a) integral_(x - a t)^(x + a t) psi (s) dif s quad & x >= a t,
        1/2 (phi (x + a t) - phi (a t - x)) + 1/(2 a) integral_(a t - x)^(x + a t) psi (s) dif s quad & 0 < x < a t
      )
    $
  - *Free end* $u_x (0, t) = 0$ (with the compatibility condition $phi' (0) = 0$): extend the data *evenly*, $tilde(phi) (x) = phi (abs(x))$, $tilde(psi) (x) = psi (abs(x))$. The restriction of the d'Alembert solution to $x > 0$ is
    $
      u (x, t) = cases(
        1/2 (phi (x + a t) + phi (x - a t)) + 1/(2 a) integral_(x - a t)^(x + a t) psi (s) dif s quad & x >= a t,
        1/2 (phi (x + a t) + phi (a t - x)) + 1/(2 a) (integral_0^(x + a t) psi (s) dif s + integral_0^(a t - x) psi (s) dif s) quad & 0 < x < a t
      )
    $
] <prop:wave-half-line>

#proof[
  Let $tilde(u)$ be the d'Alembert solution of the Cauchy problem on the whole line with the extended data $(tilde(phi), tilde(psi))$.

  For the *odd* extension the equation and the data are invariant under $(x, u) -> (-x, -u)$, so $tilde(u) (-x, t) = -tilde(u) (x, t)$: the solution is odd in $x$, whence $tilde(u) (0, t) = 0$.

  For the *even* extension the solution is even in $x$, $tilde(u) (-x, t) = tilde(u) (x, t)$, whence $tilde(u)_x (0, t) = 0$.

  In both cases the restriction $u = tilde(u)|_(x > 0)$ therefore satisfies the boundary condition as well as the initial data; the formulas above are d'Alembert's formula written out, using $tilde(phi) (x - a t) = -phi (a t - x)$ (odd) or $tilde(phi) (x - a t) = phi (a t - x)$ (even) and deforming the integral over the negative segment to the positive one in the region $0 < x < a t$. The compatibility conditions make the extensions $C^2$, and uniqueness follows from the energy method (*Energy Inequality*).
]

#note(title: "Reflected waves")[
  In the region $0 < x < a t$ the extra term $plus.minus 1/2 phi (a t - x)$ is the *reflected wave*: the wave emitted by the initial displacement reaches the end $x = 0$ and comes back, with inverted sign at a fixed end (odd extension) and without sign inversion at a free end (even extension).

  The boundary thus acts as a mirror whose reflection coefficient is $-1$ or $+1$ according to the boundary condition. An impedance (Robin-type) condition produces the intermediate coefficients: see #link(<ex:wave-half-line-impedance>)[the example below].
]

#example(name: "Semi-Infinite String with an Impedance Boundary Condition")[
  Solve on the half-line $x > 0$ the problem
  $
    cases(
      u_(t t) - a^2 u_(x x) = 0 & quad x > 0 quad t > 0,
      u (x, 0) = phi (x) quad u_t (x, 0) = 0 & quad x > 0,
      (u_x - k u_t) |_(x = 0) = 0 & quad t > 0,
    )
  $
  where $k > 0$ is a constant.

  *Traveling waves.* Write $u (x, t) = f (x - a t) + g (x + a t)$. The initial conditions impose, for $x > 0$,
  $
    f (x) + g (x) = phi (x), quad g' (x) = f' (x),
  $
  hence $g = f + C$ on the half-line; the constant $C$ drops out of the final formula.

  *The boundary condition.* Since $u_x - k u_t = (1 + k a) f' (x - a t) + (1 - k a) g' (x + a t)$, the condition at $x = 0$ reads, after using $g' = f'$ on the positive half-line,
  $
    f' (xi) = -beta f' (-xi), quad xi < 0, quad beta = (1 - k a)/(1 + k a).
  $
  Thus $f'$ is extended to $xi < 0$ by a *scaled odd* reflection; integrating from $0$ gives
  $
    f (xi) = (1 - beta) f (0) + beta f (-xi), quad xi < 0.
  $

  *Result.* Substituting this branch and letting $C$ cancel,
  $
    u (x, t) = cases(
      1/2 (phi (x + a t) + phi (x - a t)) & quad x >= a t,
      1/2 (phi (x + a t) + beta phi (a t - x)) + (k a)/(1 + k a) phi (0) & quad 0 < x < a t.
    )
  $
  In the region $0 < x < a t$ the solution is the incident wave $1/2 phi (x + a t)$, the reflected wave $1/2 beta phi (a t - x)$ — again a left-traveling wave, with amplitude scaled by $beta$ — and the constant offset $(k a)/(1 + k a) phi (0)$ produced by the impedance condition.

  The coefficient interpolates between the two cases treated in #link(<prop:wave-half-line>)[*D'Alembert's Formula*]:

  - $k = 0$: $beta = 1$ and the offset vanishes, which is the even extension of the free end.
  - $k -> oo$: $beta -> -1$ and the offset tends to $phi (0)$; the condition degenerates to $u_t (0, t) = 0$, the end being displaced but motionless.
  - $k = 1/a$: $beta = 0$ — *no reflection at all*, the end absorbs the incident wave completely.

  *Dissipation.* For $k > 0$ one has $beta in (-1, 1)$, so reflection is partial. This is the dissipative character of the condition: for the half-line energy $E (t) = 1/2 integral_0^oo (u_t^2 + a^2 u_x^2) dif x$ the energy identity gives
  $
    (dif)/(dif t) E (t) = -a^2 u_t (0, t) u_x (0, t) = -a^2 k u_t (0, t)^2 <= 0,
  $
  the end removing energy at a rate proportional to $k$, and the reflected wave carrying the fraction $beta$ of the incident amplitude.

  *Regularity.* For $phi in C^2$ satisfying the compatibility conditions $phi' (0) = 0$ (so that $u_x$ stays continuous across the characteristic $x = a t$) and, when $k > 0$, $phi'' (0) = 0$ (so that $u_(x x)$ does), the formula above is a classical solution; otherwise it is the weak solution.
] <ex:wave-half-line-impedance>

#note(title: "Other methods for the semi-infinite string")[
  The extension method is the most elementary route to the semi-infinite string, but the same reflection is described by two further techniques.

  When the end is driven rather than held — a prescribed displacement $u (0, t) = g (t)$ — the Laplace transform in $t$ turns the problem into an ordinary differential equation in $x$; its solution is selected by boundedness as $x -> oo$, matched to the boundary condition, and inverted back to $t$.

  The method of characteristics reads the reflection off the $(x, t)$-plane instead: a characteristic that meets the boundary $x = 0$ turns back, and the jump carried along it is the reflected wave. Both routes reproduce the reflected-wave formula above, and the extension method remains the one we carry out in detail.
]

#note(title: "Half-spaces in higher dimensions")[
  The reflection principle is not confined to one dimension. On the half-space $bb(R)_+^n = {bold(x) : x_n > 0}$ with Dirichlet data on the wall $x_n = 0$, one extends the data oddly across the wall and applies the Kirchhoff or Poisson formula of *Cauchy Problem in Higher Dimensions*; Neumann data call for an even extension, exactly as on the half-line.

  The resulting *half-space Poisson formula* is, however, far more complicated than its one-dimensional counterpart: the reflected sphere (or disk) meets the wall over a region that must be integrated explicitly, and the contributions pile up as the wave reflects repeatedly off the wall.

  We therefore record the reflection principle in higher dimensions only at this conceptual level and carry out the explicit computation in one dimension alone.
]

== The Cauchy Problem in Higher Dimensions // 高维 Cauchy 问题

=== The Method of Spherical Means // 球平均法

#theorem(name: "Kirchhoff's Formula in Three Dimensions")[
  For $n = 3$, $bold(x) in bb(R)^3$, and wave speed $a > 0$, the Cauchy problem (#link(<eq:general-cauchy-wave>)[Eq.]) with $f equiv 0$ has the classical solution
  $
    u (bold(x), t) = (partial)/(partial t) (t M_phi (bold(x), t)) + t M_psi (bold(x), t), quad M_phi (bold(x), t) = 1 / (4 pi a^2 t^2) integral_(partial B (bold(x), a t)) phi dif S,
  $
  where $M_phi$ is the spherical mean of $phi$ over the sphere of radius $a t$. For $phi in C^3$, $psi in C^2$ this is a $C^2$ solution, and it is unique.
] <thm:kirchhoff-formula-3d>

#proof[
  *Step 1: Spherical means.* For a solution $u$ define the spherical mean
  $
    M_u (bold(x), r, t) = 1/(4 pi r^2) integral_(partial B (bold(x), r)) u (bold(y), t) dif S_(bold(y)),
  $
  the average of $u (dot, t)$ over the sphere of radius $r$ about $bold(x)$; in coordinates centered at $bold(x)$, a point of that sphere is $bold(y) = bold(x) + r (sin phi.alt cos theta, sin phi.alt sin theta, cos phi.alt)$ with $phi.alt in [0, pi]$, $theta in [0, 2 pi)$, and surface element $dif S = r^2 sin phi.alt dif phi.alt dif theta$.

  Averaging the equation over spheres and integrating by parts yields the *Euler--Poisson--Darboux equation*
  $
    (partial^2 M_u)/(partial t^2) = a^2 ((partial^2 M_u)/(partial r^2) + 2/r (partial M_u)/(partial r)),
  $
  with data $M_u (bold(x), r, 0) = M_phi (bold(x), r)$ and $(M_u)_t (bold(x), r, 0) = M_psi (bold(x), r)$.

  *Step 2: Reduction to the one-dimensional wave equation.* The term $2 / r$ blocks a direct use of d'Alembert's formula; the classical trick is to multiply by $r$: since $M_u$ is even in $r$, the function $v (r, t) = r M_u (bold(x), r, t)$ extends oddly to $r < 0$ and solves the *one-dimensional wave equation* $v_(t t) = a^2 v_(r r)$ on the whole line, with data $v (r, 0) = r M_phi (bold(x), r)$ and $v_t (r, 0) = r M_psi (bold(x), r)$.

  *Step 3: Evaluation.* #link(<thm:d-alembert>)[D'Alembert's formula] gives $v$ explicitly; since $u (bold(x), t) = M_u (bold(x), 0, t) = lim_(r -> 0^+) v (r, t) / r = v_r (0, t)$ (the mean over a point is the value), evaluating the result at $r = a t$ produces the formula.

  Regularity follows by differentiating under the integral. The construction is illustrated in #link(<fig:wave-spherical-means>)[Figure].
]

#note[
  #figure(
    image("./img/wave-spherical-means.svg", width: 92%),
    caption: [The method of spherical means. (a) The spherical mean $M_u (bold(x), r, t)$: the average of $u (dot, t)$ over the sphere $partial B (bold(x), r)$. (b) The reduction $v = r M_u$: since $M_u$ is even in $r$, $v$ extends oddly to the whole $r$-line and solves the one-dimensional wave equation $v_(t t) = a^2 v_(r r)$, so d'Alembert's formula applies; the solution is recovered as $u (bold(x), t) = v_r (0, t)$.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:wave-spherical-means>
]

The compact mean form of Kirchhoff's formula hides where the data are actually evaluated; unwinding the definition of the spherical mean gives two equivalent forms in which the integrals are displayed in full.
Since the sphere $partial B (bold(x), a t)$ is the image of the unit sphere $partial B (0, 1)$ under $bold(y) = bold(x) + a t bold(omega)$ with $bold(omega) in partial B (0, 1)$ and $dif S_(bold(y)) = a^2 t^2 dif omega$, the spherical mean of the initial displacement becomes the average of $phi$ over the unit sphere centered at the origin,
$
  M_phi (bold(x), t) = 1/(4 pi) integral_(partial B (0, 1)) phi (bold(x) + a t bold(omega)) dif omega,
$
and likewise for $M_psi$. Substituting these averages into #link(<thm:kirchhoff-formula-3d>)[Kirchhoff's formula] yields the unit-sphere form
$
  u (bold(x), t) = 1/(4 pi) (partial)/(partial t) (t integral_(partial B (0, 1)) phi (bold(x) + a t bold(omega)) dif omega) + t/(4 pi) integral_(partial B (0, 1)) psi (bold(x) + a t bold(omega)) dif omega.
$

Parameterizing the unit sphere with the spherical coordinates introduced in the proof above, $bold(omega) = (sin phi.alt cos theta, sin phi.alt sin theta, cos phi.alt)$ with $phi.alt in [0, pi]$, $theta in [0, 2 pi)$, and surface element $dif omega = sin phi.alt dif phi.alt dif theta$, the formula takes the fully explicit spherical-coordinate form
$
  u (bold(x), t) = 1/(4 pi) (partial)/(partial t) integral_0^(2 pi) integral_0^pi t phi (bold(x) + a t bold(omega)) sin phi.alt dif phi.alt dif theta + t/(4 pi) integral_0^(2 pi) integral_0^pi psi (bold(x) + a t bold(omega)) sin phi.alt dif phi.alt dif theta.
$
Both forms make the domain of dependence visible: the solution at $(bold(x), t)$ is assembled exclusively from the initial data on the single sphere of radius $a t$ about $bold(x)$, and no data from the interior of the ball enter. This is the mechanism behind the strong Huygens principle in three dimensions (*Finite Propagation Speed and Dispersive Decay*), in sharp contrast with the two-dimensional formula of the next section, where the integration runs over the full disk and a trailing wake appears.

=== The Method of Descent // 降维法

#theorem(name: "Poisson's Formula in Two Dimensions")[
  For $n = 2$, $bold(x) in bb(R)^2$, and wave speed $a > 0$, the solution of the Cauchy problem is obtained by the *method of descent* from the three-dimensional formula:
  $
    u (bold(x), t) = 1/(2 pi a) (partial)/(partial t) integral_(B (bold(x), a t)) (phi (bold(y)))/(sqrt(a^2 t^2 - abs(bold(x) - bold(y))^2)) dif bold(y) + 1/(2 pi a) integral_(B (bold(x), a t)) (psi (bold(y)))/(sqrt(a^2 t^2 - abs(bold(x) - bold(y))^2)) dif bold(y).
  $
] <thm:poisson-formula-2d>

#proof[
  Extend the data to three space variables by $tilde(phi)(bold(x), x_3) = phi (bold(x))$ and $tilde(psi)(bold(x), x_3) = psi (bold(x))$, independent of $x_3$, and let $tilde(u)$ be the three-dimensional solution. By #link(<cor:wave-uniqueness>)[uniqueness of the Cauchy problem] (proved below) $tilde(u)$ is independent of $x_3$, so its restriction solves the two-dimensional problem: a solution in lower dimension is *descended* from one in a higher dimension.

  It remains to evaluate Kirchhoff's formula. The sphere $partial B ((bold(x), 0), a t)$ projects onto the disk $B (bold(x), a t)$, each point $bold(y) in B (bold(x), a t)$ corresponding to the pair $bold(y)^plus.minus = (bold(y), plus.minus sqrt(a^2 t^2 - abs(bold(x) - bold(y))^2))$ with $dif S = (a t) / sqrt(a^2 t^2 - abs(bold(x) - bold(y))^2) dif bold(y)$; the two hemispheres contribute equally, so
  $
    t M_tilde(phi) (bold(x), t) = 1/(2 pi a) integral_(B (bold(x), a t)) (phi (bold(y)))/(sqrt(a^2 t^2 - abs(bold(x) - bold(y))^2)) dif bold(y),
  $
  and substituting into Kirchhoff's formula yields Poisson's formula.

  Note that the integral runs over the full *disk*, not the sphere: this is the mechanism behind the trailing wake and the failure of the strong Huygens principle in even dimensions (*Finite Propagation Speed and Dispersive Decay*).
]

#example(name: "Descent to One Dimension: D'Alembert's Formula")[
  Descend once more, to $n = 1$.
  Suppose the data depend on $x_3$ alone, $phi (bold(x)) = phi (x_3)$ and $psi (bold(x)) = psi (x_3)$; then the three-dimensional solution is independent of $x_1, x_2$, and its restriction to the $x_3$-axis solves the one-dimensional Cauchy problem.
  Evaluating Kirchhoff's formula on that axis with spherical coordinates centered at $bold(x) = (0, 0, x_3)$, the sphere points are
  $
    bold(y) = bold(x) + a t (sin phi.alt cos theta, sin phi.alt sin theta, cos phi.alt),
  $
  so $y_3 = x_3 + a t cos phi.alt$ and the spherical mean collapses to a one-dimensional average:
  $
    M_phi (bold(x), t) = 1/(4 pi) integral_0^(2 pi) integral_0^pi phi (x_3 + a t cos phi.alt) sin phi.alt dif phi.alt dif theta = 1/(2 a t) integral_(x_3 - a t)^(x_3 + a t) phi (xi) dif xi,
  $
  after the substitution $xi = x_3 + a t cos phi.alt$.
  Hence $t M_phi (bold(x), t) = 1/(2 a) integral_(x_3 - a t)^(x_3 + a t) phi (xi) dif xi$ and likewise $t M_psi (bold(x), t) = 1/(2 a) integral_(x_3 - a t)^(x_3 + a t) psi (xi) dif xi$.
  Substituting into Kirchhoff's formula,
  $
    u (bold(x), t) = 1/2 (phi (x_3 + a t) + phi (x_3 - a t)) + 1/(2 a) integral_(x_3 - a t)^(x_3 + a t) psi (xi) dif xi,
  $
  which is exactly #link(<thm:d-alembert>)[d'Alembert's formula]: the two-dimensional and one-dimensional formulas are both descended from the three-dimensional one.
] <ex:wave-dalembert-by-descent>

#example(name: "The Telegraph Equation in Two Dimensions")[
  Solve the Cauchy problem
  $
    u_(t t) = a^2 (u_(x x) + u_(y y)) + c^2 u, quad u (dot, 0) = phi, quad u_t (dot, 0) = psi,
  $
  where $c$ is a constant: the potential $c^2 u$ makes the medium restoring, and the equation is the two-dimensional *telegraph*, or *Klein--Gordon*, equation.

  *Reduction to the three-dimensional wave equation.* The potential can be absorbed into the unknown. Put
  $
    v (x, y, z, t) = e^(c z/a) u (x, y, t).
  $
  The exponential is constant in $t, x, y$ and contributes the factor $c^2/a^2$ to $v_(z z)$, so
  $
    v_(t t) - a^2 (v_(x x) + v_(y y) + v_(z z)) = e^(c z/a) (u_(t t) - a^2 (u_(x x) + u_(y y)) - c^2 u) = 0,
  $
  and $v$ solves the three-dimensional wave equation with data $v (dot, 0) = e^(c z/a) phi$ and $v_t (dot, 0) = e^(c z/a) psi$.

  *Kirchhoff's formula.* Write that formula in the unit-sphere form derived above, with $omega = (omega_1, omega_2, omega_3)$ ranging over $S^2$ and $dif omega$ the surface element, and evaluate it at the points $(x, y, 0)$:
  $
    u (x, y, t) = v (x, y, 0, t) &= (partial)/(partial t) [t/(4 pi) integral_(S^2) phi (x + a t omega_1, y + a t omega_2) e^(c t omega_3) dif omega] \
    &+ t/(4 pi) integral_(S^2) psi (x + a t omega_1, y + a t omega_2) e^(c t omega_3) dif omega,
  $
  because on the plane $z = 0$ the sphere point has third coordinate $a t omega_3$, so that $e^(c (z + a t omega_3)/a) = e^(c t omega_3)$.

  *Spherical coordinates.* With the parametrization used in *Cauchy Problem in Higher Dimensions*,
  $
    omega = (sin phi.alt cos theta, sin phi.alt sin theta, cos phi.alt), quad dif omega = sin phi.alt dif phi.alt dif theta,
  $
  where $phi.alt in [0, pi]$ and $theta in [0, 2 pi)$, so that $omega_3 = cos phi.alt$, the same solution reads as a double integral over that rectangle:
  $
    u (x, y, t) =& (partial)/(partial t) [t/(4 pi) integral_0^(2 pi) integral_0^pi phi (x + a t sin phi.alt cos theta, y + a t sin phi.alt sin theta) e^(c t cos phi.alt) sin phi.alt dif phi.alt dif theta] \
    &+ t/(4 pi) integral_0^(2 pi) integral_0^pi psi (x + a t sin phi.alt cos theta, y + a t sin phi.alt sin theta) e^(c t cos phi.alt) sin phi.alt dif phi.alt dif theta.
  $
  The weight $sin phi.alt$ is the surface element and $e^(c t cos phi.alt)$ carries the potential.

  For $c = 0$ the two integrals are exactly the spherical-coordinate form of Kirchhoff's formula of *Cauchy Problem in Higher Dimensions*, with the third variable frozen at $z = 0$.

  This is the solution: the average runs over the *unit sphere*, not over the disk, and the potential enters through the weight $e^(c t omega_3)$, which is what the third dimension contributes.

  For imaginary $c = "i"m$ the same transformation gives the Klein--Gordon equation $u_(t t) - a^2 Delta u + m^2 u = 0$, the exponential becoming the oscillating weight $e^("i"m t omega_3)$.
] <ex:wave-telegraph-2d>

The homogeneous Cauchy problem is now solved in every dimension.
The *inhomogeneous* problem with zero data is reduced to the homogeneous one in *Duhamel's Principle* by the superposition principle and #link(<thm:duhamel-wave>)[Duhamel's principle], and for general data the two contributions are simply added.
Initial-boundary value problems on bounded domains — membranes, acoustic resonators — call instead for separation of variables, along the lines of *Separation of Variables for the Wave Equation*; the general spectral framework is developed in *Solution Methods and Numerical Methods*.

#note(title: "Huygens' principle")[
  In odd dimensions $n >= 3$ (in particular $n = 3$), the value $u (bold(x), t)$ depends only on the data on the *sphere* $partial B (bold(x), a t)$ — a sharp wave front with no wake: by Kirchhoff's formula only spherical means enter.
  In even dimensions (in particular $n = 2$) the data on the whole disk enter (Poisson's formula), producing a trailing wake.
  This distinction is the physical content of Huygens' principle and its failure in even dimensions.
  The contrast is illustrated in #link(<fig:wave-huygens>)[Figure].

  #figure(
    image("./img/wave-huygens-principle.svg", width: 92%),
    caption: [Huygens' principle in the $(bold(x), t)$-plane for data supported in the red interval. (a) Odd dimensions: the value at $(bold(x), t)$ depends only on the data on the sphere $partial B (bold(x), a t)$, giving the two shaded characteristic strips (darker where they overlap); a fixed receiver $bold(x)_0$ is silent once the sphere has crossed the support. (b) Even dimensions: the value depends on the data on the whole disk $B (bold(x), a t)$, filling the forward cone; the receiver feels a wake that decays like $t^(-1/2)$.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:wave-huygens>
]

== The Inhomogeneous Equation: Duhamel's Principle // 非齐次方程：Duhamel 原理

We now treat the *inhomogeneous* equation — the second subproblem of the general Cauchy problem of *Derivation of the Wave Equation and the Cauchy Problem*. By linearity the general problem decomposes into a homogeneous part, solved in *D'Alembert's Formula* and *Cauchy Problem in Higher Dimensions*, and an inhomogeneous part with zero data; the decomposition is the form taken here by the linear superposition principle (#link(<prop:superposition-principle>)[*Order, Linearity and Superposition*]).

#proposition(name: "Superposition Split")[
  Let $u_1$ solve the homogeneous problem $u_(t t) = a^2 Delta u$ with data $(phi, psi)$, and $u_2$ solve the inhomogeneous problem $u_(t t) = a^2 Delta u + f$ with zero data $u_2 (bold(x), 0) = (u_2)_t (bold(x), 0) = 0$. Then $u = u_1 + u_2$ solves (#link(<def:general-cauchy-wave>)[the general Cauchy problem]); conversely, every classical solution of the general problem is this sum.
] <prop:wave-superposition-split>

#proof[
  The sum satisfies the equation and the initial data by linearity — differentiate term by term. Conversely, if $u$ solves the general problem and $u_1$ solves the homogeneous problem with the same data, then $w = u - u_1$ satisfies the inhomogeneous equation with zero initial data, i.e. $w = u_2$.
]

It remains to solve the second subproblem.

#definition(name: "The Inhomogeneous Cauchy Problem")[
  The *inhomogeneous Cauchy problem* for the wave equation in $bb(R)^n$ with speed $a > 0$ is to find $u: bb(R)^n times [0, oo) -> bb(R)$ with
  $
    cases(
      (partial^2 u)/(partial t^2) = a^2 Delta u + f (bold(x), t) quad "in" quad bb(R)^n times (0, oo),
      u (bold(x), 0) = 0 "and" (partial u)/(partial t) (bold(x), 0) = 0
    )
  $
  with a given source $f$.
] <def:cauchy-wave-inhomogeneous>

=== Duhamel's Principle for the Wave Equation

The fully general problem — nonzero data *and* a source — is the sum of this and the homogeneous problem (solved in *D'Alembert's Formula* and *Cauchy Problem in Higher Dimensions*), by the superposition split (#link(<prop:wave-superposition-split>)[*Duhamel's Principle*]).

#theorem(name: "Duhamel's Principle for the Wave Equation")[
  Let $W (t)$ be the solution operator of the homogeneous Cauchy problem with data $(0, psi)$:
  $
    W (t) psi = w (dot, t),
  $
  where
  $
    cases(
      w_(t t) = a^2 Delta w,
      w (dot, 0) = 0 quad w_t (dot, 0) = psi.
    )
  $
  Then the solution of (#link(<def:cauchy-wave-inhomogeneous>)[the inhomogeneous Cauchy problem]) is given by
  $
    u (bold(x), t) = integral_0^t W (t - tau) f (dot, tau) (bold(x)) dif tau,
  $
  where $f (dot, tau)$ denotes the function $bold(y) -> f (bold(y), tau)$ of the spatial variable, and the bracket $(bold(x))$ means that $W (t - tau)$ is evaluated at the point $bold(x)$.
] <thm:duhamel-wave>

#proof[
  For $tau >= 0$ let $w (bold(x), t; tau)$ be the solution of the homogeneous problem with
  $
    w (bold(x), tau; tau) = 0, quad w_t (bold(x), tau; tau) = f (bold(x), tau);
  $
  equivalently, $w (bold(x), t; tau) = (W (t - tau) f (dot, tau)) (bold(x))$.
  The arguments are the point and the time, in that order; $tau$ is the starting time and is kept as a parameter after the semicolon.

  Set $u (bold(x), t) = integral_0^t w (bold(x), t; tau) dif tau$. Then $u (bold(x), 0) = 0$ and $u_t (bold(x), 0) = w (bold(x), 0; 0) = 0$, and differentiating twice, using $w (bold(x), t; t) = 0$ and $w_t (bold(x), t; t) = f (bold(x), t)$,
  $
    (partial^2 u)/(partial t^2) - a^2 Delta u = ((partial w)/(partial t)) (bold(x), t; t) + integral_0^t ((partial^2 w)/(partial t^2) - a^2 Delta w) dif tau = f (bold(x), t),
  $
  since each $w$ is a homogeneous solution.

  #link(<cor:wave-uniqueness>)[Uniqueness for the Cauchy problem] (proved below) identifies $u$ as the solution.
]

#note[
  The same principle applies to the heat equation (#link(<thm:heat-semigroup>)[*Semigroup Framework*]) and to the wave equation with boundary conditions; it reduces inhomogeneous evolution problems to the homogeneous one, provided the solution operator is known.
  For the wave equation, $W (t)$ is given explicitly by d'Alembert's formula in one dimension and by the Kirchhoff and Poisson formulas in higher dimensions (*Cauchy Problem in Higher Dimensions*), so Duhamel's principle yields explicit solutions of the inhomogeneous Cauchy problem in every dimension — the formulas are recorded in the next subsection.
]

The simplest instance is plain calculus. For the first-order linear equation $u' (t) = A u (t) + f (t)$ with $u (0) = u_0$, where $A$ is a constant matrix, the *variation of constants* gives
$
  u (t) = e^(t A) u_0 + integral_0^t e^((t - tau) A) f (tau) dif tau,
$
which is exactly Duhamel's formula with the one-parameter semigroup $W (t) = e^(t A)$: the first term propagates the data freely, the second superposes the responses $e^((t - tau) A) f (tau) dif tau$ to the source at each instant $tau$. In the scalar case $u' = lambda u + f$ it reads
$
  u (t) = e^(lambda t) u (0) + integral_0^t e^(lambda (t - tau)) f (tau) dif tau,
$
the classical formula obtained by multiplying with the integrating factor $e^(-lambda t)$.

Second-order linear ODEs fit the same template. For the oscillator $u'' + omega^2 u = f$ the homogeneous solution operator is $W (t) = (sin omega t)/omega$, so
$
  u (t) = u (0) cos omega t + u' (0) (sin omega t)/omega + integral_0^t (sin omega (t - tau))/omega f (tau) dif tau,
$
the last term being the familiar driven-oscillator superposition.

=== Explicit Formulas by Dimension // 各维度的显式公式

Substituting the homogeneous solution operator into Duhamel's principle turns the abstract integral into a quadrature in each dimension.

For $n = 1$, d'Alembert's formula gives $W (t - tau) f (dot, tau) (x) = 1/(2 a) integral_(x - a (t - tau))^(x + a (t - tau)) f (y, tau) dif y$, so
#eq[$
  u (x, t) = 1/(2 a) integral_0^t integral_(x - a (t - tau))^(x + a (t - tau)) f (y, tau) dif y dif tau,
$] <eq:duhamel-1d>
the integral running over the characteristic triangle $0 <= tau <= t$ with $abs(y - x) <= a (t - tau)$.

For $n = 3$, Kirchhoff's formula gives
#eq[$
  u (bold(x), t) = integral_0^t 1/(4 pi a^2 (t - tau)) integral_(partial B (bold(x), a (t - tau))) f (bold(y), tau) dif S_(bold(y)) dif tau,
$] <eq:duhamel-3d>
a superposition of spherical waves: the value at $(bold(x), t)$ collects, from every emission time $tau$, the data on the sphere that has travelled for the elapsed time $t - tau$.

The inner integral is the classical *retarded potential* of the source. Setting $r = abs(bold(x) - bold(y)) = a (t - tau)$, so that $tau = t - r/a$ is the *retarded time*, and using $dif bold(y) = a dif S_(bold(y)) dif tau$, the double integral becomes the volume integral over the past light cone
$
  u (bold(x), t) = 1/(4 pi a^2) integral_(B (bold(x), a t)) (f (bold(y), t - abs(bold(x) - bold(y)) / a))/(abs(bold(x) - bold(y))) dif bold(y),
$
the source contributing only from the past and the factor $1/abs(bold(x) - bold(y))$ being the decay of a spherical wave as it spreads out.

For $n = 2$, Poisson's formula gives
#eq[$
  u (bold(x), t) = integral_0^t 1/(2 pi a) integral_(B (bold(x), a (t - tau))) (f (bold(y), tau))/(sqrt(a^2 (t - tau)^2 - abs(bold(x) - bold(y))^2)) dif bold(y) dif tau.
$] <eq:duhamel-2d>
In even dimensions the wave carries a trailing wake: at each emission time the value at $(bold(x), t)$ receives contributions from a whole disk, not merely from its boundary.

=== Polynomial Data: The Method of Undetermined Coefficients // 多项式数据的待定系数法

The formulas above answer every smooth Cauchy problem, but they answer it with integrals. When the data are polynomials the integrals are avoidable: the solution is then itself a polynomial, and its coefficients come out of pure algebra. The mechanism is a recursion in the powers of $t$.

#proposition(name: "Polynomial Data Yield Polynomial Solutions")[
  Let $phi, psi$ be polynomials in $bold(x) in bb(R)^n$, and let $f (bold(x), t) = sum_(k=0)^K t^k f_k (bold(x))$ with every $f_k$ a polynomial. Then the Cauchy problem $u_(t t) = a^2 Delta u + f$, $u (dot, 0) = phi$, $u_t (dot, 0) = psi$, has exactly one solution, it is a polynomial
  $
    u (bold(x), t) = sum_(k=0)^N t^k P_k (bold(x)),
  $
  and its coefficients are determined by
  $
    P_0 = phi, quad P_1 = psi, quad P_(k+2) = (a^2 Delta P_k + f_k)/((k+1)(k+2)), quad k >= 0,
  $
  the recursion reaching the zero polynomial after finitely many steps.
] <prop:polynomial-data>

#proof[
  *Step 1: The recursion terminates.* Each step obeys
  $
    "deg" P_(k+2) <= max("deg" P_k - 2, "deg" f_k)
  $
  (with $"deg" 0 = -oo$). Since $f_k = 0$ for $k > K$, the recursion reduces to $"deg" P_(k+2) <= "deg" P_k - 2$ once $k >= K$, so each of the two chains $k equiv 0, 1 (2)$ reaches the zero polynomial after finitely many steps: $P_k = 0$ for all $k > N$.

  *Step 2: It solves the problem.* Substituting $u = sum_(k=0)^N t^k P_k$ and $f = sum_(k=0)^K t^k f_k$ into the equation and comparing the coefficients of $t^k$ gives $(k+2)(k+1) P_(k+2) = a^2 Delta P_k + f_k$ for every $k$, which is the recursion; both sides are polynomials in $t$ with coefficients in the space polynomials, so the comparison of coefficients is legitimate. The terms of order $t^0$ and $t^1$ give $u (dot, 0) = P_0 = phi$ and $u_t (dot, 0) = P_1 = psi$.

  *Step 3: Uniqueness.* A polynomial is $C^2$, so by #link(<cor:wave-uniqueness>)[uniqueness of the Cauchy problem] there is no other solution.
]

The recursion is the precise form of the bookkeeping used in practice, and it explains all of it.

- *Initial data.* The coefficients of $t^0$ and $t^1$ are fixed at once, $P_0 = phi$ and $P_1 = psi$; no other term can contribute to the initial data.
- *Degree ladder.* Each step lowers the space degree by two and raises the time degree by two: a datum of space degree $d$ produces only the terms $t^(2 j) P_(d - 2 j)$ along the chain $P_0, P_2, P_4, dots$, and the recursion stops as soon as the space degree has dropped below two. An ansatz written with $t^2$ alone is therefore incomplete whenever $a^2 Delta P_0$ still has degree at least two.
- *Zero initial velocity.* If $f$ is independent of $t$, the recursion preserves parity: $psi equiv 0$ forces all odd terms to vanish, and $phi equiv 0$ all even ones. A source depending on $t$ breaks this: for $u_(t t) = a^2 u_(x x) + t$ with zero data the recursion gives $P_0 = P_1 = P_2 = 0$ and $P_3 = 1/6$, so the solution $u = t^3/6$ is odd although both data vanish.

#example(name: "Polynomial Data: Plane Waves")[
  Solve the following Cauchy problems by the method of undetermined coefficients.
  + *Homogeneous.*
    $
      u_(t t) = a^2 (u_(x x) + u_(y y)), quad u (dot, 0) = x^2 (x + y), quad u_t (dot, 0) = 0.
    $
  + *Inhomogeneous.*
    $
      u_(t t) - 3 (u_(x x) + u_(y y)) = x^3 + y^3, quad u (dot, 0) = 0, quad u_t (dot, 0) = x^2.
    $
] <ex:wave-polynomial-plane-waves>

#solution(name: "Polynomial plane waves")[
  *Homogeneous case.*
  Here $f equiv 0$, $P_0 = x^3 + x^2 y$ and $P_1 = 0$, so
  $
    P_2 = (a^2 Delta P_0)/2 = (a^2 (6 x + 2 y))/2 = a^2 (3 x + y), quad P_3 = (a^2 Delta P_1)/6 = 0,
  $
  and then $P_4 = (a^2 Delta P_2)/12 = 0$, because $Delta P_2 = 0$.
  Hence
  $
    u = x^3 + x^2 y + a^2 t^2 (3 x + y),
  $
  which satisfies the initial conditions by construction and the equation because $u_(t t) = 2 a^2 (3 x + y) = a^2 (6 x + 2 y) = a^2 Delta u$.

  *Inhomogeneous case.*
  Here $a^2 = 3$, $phi = 0$, $psi = x^2$, $f_0 = x^3 + y^3$ and $f_k = 0$ for $k >= 1$, so the recursion produces four nonzero coefficients:
  $
    P_0 = 0, quad P_1 = x^2, quad P_2 = (3 Delta P_0 + f_0)/2 = 1/2 (x^3 + y^3), quad P_3 = (3 Delta P_1)/6 = 1,
  $
  then
  $
    P_4 = (3 Delta P_2)/12 = (9 (x + y))/12 = 3/4 (x + y), quad P_5 = (3 Delta P_3)/20 = 0,
  $
  and $P_6 = (3 Delta P_4)/30 = 0$.
  Hence
  $
    u = t x^2 + t^3 + 1/2 t^2 (x^3 + y^3) + 3/4 t^4 (x + y).
  $
  The odd chain is not empty although the source does not depend on $t$: the term $t x^2$ prescribed by $psi$ produces $3 Delta (t x^2) = 6 t$, which must be matched by $u_(t t)$, and the only way to produce $6 t$ is the cubic term $t^3$.
]

#note(title: "Scope")[
  The method is pure algebra and applies to the Cauchy problem for constant-coefficient equations with polynomial data; for non-polynomial data the Kirchhoff and Poisson formulas above remain the only general tool.

  It does not apply to initial-boundary value problems on a bounded interval — a polynomial will rarely satisfy the boundary conditions, and the spectral method of *Separation of Variables for the Wave Equation* takes over — nor to equations with variable coefficients or nonlinear terms.

  The comparison with the general formulas is therefore one of cost, not of scope: for a polynomial datum the recursion replaces a surface or disk integral by finitely many differentiations.
]

== Separation of Variables for the Wave Equation // 波动方程的分离变量法

For (#link(<def:ibvp-wave>)[the initial-boundary value problem]) the traveling-wave method of *D'Alembert's Formula* no longer applies directly: waves reflect at the endpoints, and the interaction of incident and reflected waves is awkward to describe in the $F (x - a t) + G (x + a t)$ representation.
The classical tool on bounded intervals is *separation of variables* (the general framework is developed in #link(<def:separation-variables>)[*Separation of Variables*]): the solution is expanded in the eigenfunctions of the spatial boundary value problem, reducing the PDE to decoupled oscillators.

#definition(name: "The Initial-Boundary Value Problem for the String")[
  The *initial-boundary value problem* for the wave equation on a bounded interval with fixed ends is to find $u: [0, L] times [0, oo) -> bb(R)$ with
  $
    cases(
      (partial^2 u)/(partial t^2) = a^2 (partial^2 u)/(partial x^2) quad "in" quad (0, L) times (0, oo),
      u (0, t) = u (L, t) = 0 quad t > 0,
      u (x, 0) = phi (x) "and" (partial u)/(partial t) (x, 0) = psi (x) quad x in (0, L)
    )
  $
  with the compatibility conditions $phi (0) = phi (L) = psi (0) = psi (L) = 0$ at the corners.
] <def:ibvp-wave>

A free end prescribes the Neumann conditions $u_x = 0$ instead, and an elastic attachment the Robin conditions, a linear combination of $u$ and $u_x$; the same spectral method handles all three, as the two examples below show.

=== Homogeneous Boundary Conditions // 齐次边界条件

Seek solutions of the homogeneous equation in product form $u (x, t) = T (t) X (x)$. Substituting into $u_(t t) = a^2 u_(x x)$ and dividing by $a^2 T X$,
$
  (T'')/(a^2 T) = (X'')/X = -lambda
$
for a separation constant $lambda$: the two sides depend on different variables, so both equal a constant. The Dirichlet conditions $u (0, t) = u (L, t) = 0$ force $X (0) = X (L) = 0$, and the spatial problem
$
  X'' + lambda X = 0, quad X (0) = X (L) = 0
$
has nontrivial solutions only for
$
  lambda_k = ((k pi) / L)^2, quad X_k (x) = sin ((k pi x) / L), quad k = 1, 2, dots.
$
For each $k$ the temporal factor solves the harmonic-oscillator equation $T''_k + a^2 lambda_k T_k = 0$ with frequency $omega_k = (a k pi) / L$, so $T_k (t) = A_k cos (omega_k t) + B_k sin (omega_k t)$.
Superposing all modes and fitting the initial data by the orthogonality of the sines:

#theorem(name: "Dirichlet Series Solution of the Initial-Boundary Value Problem")[
  #link(<def:ibvp-wave>)[The initial-boundary value problem] with $phi in C^2 ([0, L])$, $psi in C^1 ([0, L])$ satisfying the compatibility conditions has the solution
  $
    u (x, t) = sum_(k=1)^oo (A_k cos (omega_k t) + B_k sin (omega_k t)) sin ((k pi x) / L), quad omega_k = (a k pi) / L,
  $
  with coefficients
  $
    A_k = 2/L integral_0^L phi (x) sin ((k pi x) / L) dif x, quad B_k = 2/(L omega_k) integral_0^L psi (x) sin ((k pi x) / L) dif x.
  $
] <thm:wave-dirichlet-series>

#proof[
  Each summand $u_k = T_k X_k$ solves the wave equation and vanishes at $x = 0, L$; by linearity so does the series (the convergence of the series is underwritten by the spectral theory of #link(<thm:spectral-expansion>)[*Separation of Variables*]).

  At $t = 0$,
  $
    u (x, 0) = sum_(k=1)^oo A_k sin ((k pi x) / L) = phi (x), quad (partial u)/(partial t) (x, 0) = sum_(k=1)^oo omega_k B_k sin ((k pi x) / L) = psi (x),
  $
  and the coefficients follow from the orthogonality relation $integral_0^L sin ((k pi x) / L) sin ((m pi x) / L) dif x = (L delta_(k m)) / 2$: the $A_k$ are the Fourier sine coefficients of $phi$, and the $B_k$ those of $psi$, divided by $omega_k$.
]

#note(title: "Standing waves versus traveling waves")[
  Each summand $u_k$ is a *standing wave*: the profile $sin ((k pi x) / L)$ is fixed in space — with $k - 1$ interior nodes — and only its amplitude oscillates at frequency $omega_k$. The d'Alembert representation of that section describes the same solution as a superposition of traveling profiles $F (x - a t) + G (x + a t)$; the two pictures are equivalent, the passage between them being the trigonometric identity
  $
    2 sin ((k pi x) / L) cos (omega_k t) = sin ((k pi (x - a t)) / L) + sin ((k pi (x + a t)) / L).
  $

  The frequencies $omega_k$ are the harmonics of the string (fundamental $omega_1 = (a pi) / L$); in contrast with the heat equation the modes oscillate without decay, and the energy is conserved (#link(<thm:wave-energy>)[*Energy Inequality*]).
]

#figure(
  image("./img/wave-standing-waves.svg", width: 100%),
  caption: [The first three standing-wave modes of a string with fixed ends: $sin ((k pi x) / L)$ for $k = 1, 2, 3$, with frequencies $omega_k = (a k pi) / L$ in the ratio $1 : 2 : 3$. The $k$-th mode has $k - 1$ interior nodes and oscillates in place; arbitrary initial data are expanded in these modes.],
  placement: auto,
  supplement: [Fig.],
) <fig:wave-standing-waves>

#example(name: "Free Ends: Neumann Conditions")[
  If the ends are free, the boundary conditions are $u_x (0, t) = u_x (L, t) = 0$, and the spatial problem $X'' + lambda X = 0$, $X' (0) = X' (L) = 0$ has eigenvalues
  $
    lambda_0 = 0 quad "with" quad X_0 = 1; quad quad lambda_k = ((k pi) / L)^2 quad "with" quad X_k (x) = cos ((k pi x) / L), quad k >= 1.
  $
  The temporal factor is as before, except that $omega_0 = 0$ gives a rigid translation $T_0 (t) = A_0 + B_0 t$. Hence
  $
    u (x, t) = A_0 + B_0 t + sum_(k=1)^oo (A_k cos (omega_k t) + B_k sin (omega_k t)) cos ((k pi x) / L),
  $
  the coefficients being the Fourier cosine coefficients of $phi$ and of $psi$ (with $B_k$ divided by $omega_k$). The term $B_0 t$ corresponds to a nonzero total momentum of the string, which is conserved by the free-end dynamics.
] <ex:wave-neumann-separation>

#example(name: "Elastic Attachment: Robin Conditions")[
  If each end is attached to a spring of stiffness $k >= 0$, the boundary conditions read
  $
    u_x (0, t) = k u (0, t), quad u_x (L, t) = -k u (L, t).
  $
  They are linear combinations of $u$ and $u_x$ at each end, called the Robin conditions.

  Separation of variables again reduces the problem to $X'' + lambda X = 0$ with
  $
    X' (0) - k X (0) = 0, quad X' (L) + k X (L) = 0.
  $
  This is a regular Sturm--Liouville problem (#link(<def:sturm-liouville>)[*Sturm--Liouville Theory*]): its eigenvalues are positive and increase to infinity, and its eigenfunctions are orthogonal on $[0, L]$.

  The eigenvalues have no closed form — they are roots of a transcendental equation — but once they are known, the temporal oscillators and the mode expansion proceed exactly as in the Dirichlet case.
  The limit $k = 0$ recovers the free-end (Neumann) conditions, while $k -> oo$ recovers the fixed-end (Dirichlet) ones, so the Robin family interpolates between the two cases treated above.
] <ex:wave-robin-separation>

=== Inhomogeneous Equations and Boundary Conditions // 非齐次方程与非齐次边界条件

The homogeneous Dirichlet problem is now solved in series.
Two remaining inhomogeneities — a source in the equation and nonzero boundary values — are both reduced to it.

*The nonhomogeneous equation.*
Consider first the problem with zero initial data and a source:
$
  cases(
    u_(t t) - a^2 u_(x x) = f (x, t) quad "in" quad (0, L) times (0, oo),
    u (0, t) = u (L, t) = 0 quad t > 0,
    u (x, 0) = 0, quad u_t (x, 0) = 0 quad x in (0, L).
  )
$
By #link(<thm:duhamel-wave>)[Duhamel's principle] the solution is
$
  u (x, t) = integral_0^t w (x, t; tau) dif tau,
$
where $w (dot, t; tau)$ solves the homogeneous wave equation with zero boundary conditions and initial data at $t = tau$ given by
$
  w (dot, tau; tau) = 0, quad w_t (dot, tau; tau) = f (dot, tau).
$
By #link(<thm:wave-dirichlet-series>)[the Dirichlet series theorem], applied at the shifted time $t - tau$,
$
  w (x, t; tau) = sum_(k=1)^oo B_k (tau) sin (omega_k (t - tau)) sin ((k pi x) / L),
$
where
$
  B_k (tau) = 2 / (L omega_k) integral_0^L f (xi, tau) sin ((k pi xi) / L) dif xi, quad omega_k = (a k pi) / L.
$
Substituting into Duhamel's formula gives
#eq[$
  u (x, t) = sum_(k=1)^oo (integral_0^t B_k (tau) sin (omega_k (t - tau)) dif tau) sin ((k pi x) / L).
$] <eq:wave-nonhomogeneous-source>
For nonzero initial data, add the homogeneous solution of #link(<thm:wave-dirichlet-series>)[the Dirichlet series theorem] with the given $(phi, psi)$, as in the superposition split of *Duhamel's Principle*.
When $f in C^2$ with $f (0, t) = f (L, t) = 0$, the series is a classical solution.

*The nonhomogeneous boundary conditions.*
Now let
$
  cases(
    u_(t t) - a^2 u_(x x) = f (x, t) quad "in" quad (0, L) times (0, oo),
    u (0, t) = g_0 (t), quad u (L, t) = g_1 (t) quad t > 0,
    u (x, 0) = phi (x), quad u_t (x, 0) = psi (x) quad x in (0, L).
  )
$
Choose the linear lifting
$
  U (x, t) = g_0 (t) + x/L (g_1 (t) - g_0 (t)).
$
Then $U (0, t) = g_0 (t)$ and $U (L, t) = g_1 (t)$, so $v = u - U$ has homogeneous boundary conditions.
Since $U_(x x) = 0$, $v$ solves
$
  cases(
    v_(t t) - a^2 v_(x x) = f (x, t) - U_(t t) (x, t) quad "in" quad (0, L) times (0, oo),
    v (0, t) = v (L, t) = 0 quad t > 0,
    v (x, 0) = phi (x) - U (x, 0), quad v_t (x, 0) = psi (x) - U_t (x, 0) quad x in (0, L).
  )
$
The modified source is $f (x, t) - g''_0 (t) - x/L (g''_1 (t) - g''_0 (t))$.
The problem for $v$ is one with homogeneous boundary conditions, a source, and modified initial data, so it is solved by the formulas above; the solution of the original problem is then $u = v + U$.
When $f_1 = f - U_(t t)$ vanishes at the corners, the compatibility conditions for the Dirichlet series read
$
  phi_1 (0) = phi_1 (L) = phi''_1 (0) = phi''_1 (L) = psi_1 (0) = psi_1 (L) = 0,
$
where $phi_1 = phi - U (dot, 0)$ and $psi_1 = psi - U_t (dot, 0)$.

#example(name: "Reduction of Nonhomogeneous Boundary Conditions")[
  If the ends move, $u (0, t) = g_0 (t)$ and $u (L, t) = g_1 (t)$, the lifting above is the linear interpolation
  $
    w (x, t) = (1 - x/L) g_0 (t) + x/L g_1 (t).
  $
  Then $v = u - w$ satisfies the homogeneous boundary conditions $v (0, t) = v (L, t) = 0$, but obeys the *inhomogeneous* equation
  $
    v_(t t) = a^2 v_(x x) - (w_(t t) - a^2 w_(x x)),
  $
  with modified initial data $v (x, 0) = phi (x) - w (x, 0)$ and $v_t (x, 0) = psi (x) - w_t (x, 0)$.

  Expanding $v (x, t) = sum_(k=1)^oo q_k (t) sin ((k pi x) / L)$ in the Dirichlet eigenfunctions and projecting onto each mode yields a *forced* oscillator equation
  $
    q''_k + omega_k^2 q_k = f_k (t),
  $
  where $f_k (t)$ is the $k$-th sine coefficient of the right-hand side.
  Each $q_k$ is recovered by the one-dimensional Duhamel formula of *Duhamel's Principle*.
  Nonhomogeneous boundary conditions thus reduce to the homogeneous case at the price of a source term: the two standard subproblems of *Duhamel's Principle* reappear.
] <ex:wave-nonhomogeneous-boundary>

#example(name: "Mixed Boundary Conditions with a Constant Source")[
  Solve by separation of variables
  $
    cases(
      u_(t t) - a^2 u_(x x) = g quad "in" quad (0, L) times (0, oo),
      u (0, t) = 0, quad u_x (L, t) = 0 quad t > 0,
      u (x, 0) = 0, quad u_t (x, 0) = sin ((pi x) / (2 L)) quad x in (0, L)
    )
  $
  where $g$ is a constant.
] <ex:wave-mixed-constant-source>

#solution(name: "mixed boundary conditions with a constant source")[
  *Eigenfunctions.*
  For the mixed conditions $X (0) = 0$ and $X' (L) = 0$, the spatial problem $X'' + lambda X = 0$ has eigenvalues and eigenfunctions
  $
    lambda_k = (k pi / (2 L))^2, quad X_k (x) = sin (k pi x / (2 L)), quad k = 1, 3, 5, dots
  $
  and
  $
    integral_0^L sin ((k pi x) / (2 L)) sin ((m pi x) / (2 L)) dif x = L/2 delta_(k m)
  $
  for odd $k, m$.

  *Expansion and mode equations.*
  Write $u (x, t) = sum_(k "odd") T_k (t) sin (k pi x / (2 L))$ and expand the constant source as $g = sum_(k "odd") g_k sin (k pi x / (2 L))$.
  The coefficients are
  $
    g_k = 2/L integral_0^L g sin (k pi x / (2 L)) dif x = 4 g / (k pi),
  $
  and the initial velocity is the first eigenfunction, so $T_k (0) = 0$, $T'_1 (0) = 1$, and $T'_k (0) = 0$ for odd $k > 1$.
  Projecting the equation onto the $k$-th mode gives
  $
    T''_k + omega_k^2 T_k = g_k, quad omega_k = (a k pi)/(2 L).
  $

  *Mode solutions.*
  With $T_k (0) = 0$ and the stated initial velocities,
  $
    T_k (t) = (g_k)/(omega_k^2) (1 - cos (omega_k t)) + (delta_(k 1))/(omega_1) sin (omega_1 t).
  $
  Substituting $g_k = 4 g / (k pi)$ and $omega_k = a k pi / (2 L)$,
  $
    (g_k)/(omega_k^2) = (16 g L^2)/(a^2 k^3 pi^3), quad (1)/(omega_1) = (2 L)/(a pi).
  $

  *Solution.*
  Combining the modes,
  $
    u (x, t) = sum_(k "odd") (16 g L^2)/(a^2 k^3 pi^3) (1 - cos ((a k pi t)/(2 L))) sin ((k pi x)/(2 L)) + (2 L)/(a pi) sin ((a pi t)/(2 L)) sin ((pi x)/(2 L)).
  $
  Both sums vanish at $t = 0$; differentiating in $t$ at $t = 0$ leaves $sin (pi x / (2 L))$, as prescribed.
  Each term satisfies the boundary conditions by construction, and the mode equations ensure the PDE term by term.
]

== Energy Inequality, Uniqueness and Stability // 能量不等式、唯一性与稳定性

The existence results of the preceding sections say *where* a solution can be found; the *energy method* answers the complementary questions — how many solutions there can be, and how sensitively they depend on the data.
Its mechanism is an a priori identity obtained by multiplying the equation by $u_t$ and integrating over space.
On a bounded domain the identity is a conservation law, and conservation yields uniqueness of the initial-boundary value problem.
On all of $bb(R)^n$ the total energy need not be finite and no boundary term is available, so the identity has to be localized to a backward cone, whose *characteristic* lateral surface replaces the missing boundary.
The resulting inequality is the analytic backbone of the qualitative theory of *Propagation and Decay*.

=== Energy Conservation on Bounded Domains // 有界域上的能量守恒

The quantity conserved below is not an abstract device but the mechanical energy of the medium, and its form is fixed by the two ingredients of the derivation in *Derivation of the Wave Equation* — inertia and elasticity.

*Vibrating string.*
A segment of length $dif x$ of a string of linear density $rho$ and wave speed $a$ carries the kinetic energy $1/2 rho u_t^2 dif x$.
Stretching it from its rest length $dif x$ to $sqrt((dif x)^2 + (dif u)^2)$ stores the work done against the tension, the tension being $rho a^2$ by the string equation of #link(<eq:wave-string>)[*Derivation of the Wave Equation*].
To leading order this is $1/2 rho a^2 u_x^2 dif x$, because $sqrt(1 + u_x^2) - 1 = 1/2 u_x^2 + O(u_x^4)$.
The mechanical energy of the string,
$
  E_"mech" (t) = 1/2 integral_0^L (rho u_t^2 + rho a^2 u_x^2) dif x,
$
is therefore $rho$ times the density-normalized energy; dividing by the constant $rho$ gives
$
  E (t) = 1/2 integral_0^L (u_t^2 + a^2 u_x^2) dif x.
$

*Elastic media and acoustic waves.*
In $n$ space dimensions the two contributions appear as energy densities: the kinetic density $1/2 abs(u_t)^2$ and the elastic density $1/2 a^2 abs(nabla u)^2$.
For a membrane $u$ is the transverse displacement and $a^2$ the ratio of tension to surface density.
For the acoustic system derived in #link(<eq:acoustic-system>)[*Derivation of the Wave Equation*], the same two terms are the kinetic energy $1/2 rho_0 abs(bold(v))^2$ of the fluid and the compression energy $1/2 p^2/(rho_0 c^2)$, again up to the constant density factor.
The energy stored in a region $Omega$ at time $t$ is thus
$
  E (t) = 1/2 integral_Omega (abs(u_t)^2 + a^2 abs(nabla u)^2) dif bold(x).
$

*Local conservation.* The same computation that proves conservation also locates it: with the energy density $e = 1/2 (u_t^2 + a^2 abs(nabla u)^2)$ and the energy flux $bold(p) = -a^2 u_t nabla u$, the equation gives
$
  (partial e)/(partial t) + "div" bold(p) = u_t (u_(t t) - a^2 Delta u) = 0.
$
Energy is being transported, not created: $bold(p)$ is the rate at which it crosses a surface, and the flux $-a^2 u_t nabla u$ is exactly the vector whose contribution over the lateral surface of a cone is computed in the proof of the local energy inequality below. We henceforth work with the normalized energy $E$, the density factor being constant.

#theorem(name: "Conservation of Energy")[
  Let $Omega subset bb(R)^n$ be a bounded domain with $C^1$ boundary, let $T > 0$, and let $u in C^2 (overline(Omega) times [0, T])$ be a solution of the wave equation $u_(t t) = a^2 Delta u$ for $bold(x) in Omega$, $0 < t <= T$, with either $u = 0$ or $(partial u)/(partial nu) = 0$ on $partial Omega times (0, T]$, where $nu$ denotes the outward unit normal. Then the energy
  $
    E (t) = 1/2 integral_Omega (abs((partial u)/(partial t))^2 + a^2 abs(nabla u)^2) dif bold(x)
  $
  is constant in time: $E (t) = E (0)$ for all $t in [0, T]$.
] <thm:wave-energy>

#proof[
  Since $u in C^2 (overline(Omega) times [0, T])$, the integral may be differentiated under the integral sign and the divergence theorem applied:
  $
    (dif)/(dif t) E (t) = integral_Omega ((partial u)/(partial t) (partial^2 u)/(partial t^2) + a^2 nabla u dot nabla ((partial u)/(partial t))) dif bold(x) = integral_Omega (partial u)/(partial t) ((partial^2 u)/(partial t^2) - a^2 Delta u) dif bold(x) + integral_(partial Omega) (partial u)/(partial t) a^2 (partial u)/(partial nu) dif S = 0,
  $
  the volume term vanishing by the equation and the boundary term by the boundary condition: in the Neumann case $(partial u)/(partial nu) = 0$ on the boundary, while in the Dirichlet case $u = 0$ on $partial Omega times (0, T]$ may be differentiated in $t$, which gives $u_t = 0$ there.
]

#corollary(name: "Uniqueness of the Initial-Boundary Value Problem")[
  Let $Omega$, $T$ be as above and let $u, v in C^2 (overline(Omega) times [0, T])$ solve the wave equation in $Omega times (0, T]$ with the same homogeneous Dirichlet (or the same homogeneous Neumann) boundary conditions and the same initial data $u (dot, 0) = v (dot, 0)$, $u_t (dot, 0) = v_t (dot, 0)$. Then $u = v$: the initial-boundary value problem has at most one $C^2$ solution.
] <cor:wave-ibvp-uniqueness>

#proof[
  The difference $w = u - v$ is a $C^2$ solution with zero initial data satisfying the same homogeneous boundary conditions, so by #link(<thm:wave-energy>)[Conservation of Energy] its energy $E (t)$ is constant and $E (0) = 0$; hence $w_t equiv 0$ and $nabla w equiv 0$ in $Omega$ for every $t$. A function whose gradient vanishes on the connected domain $Omega$ is independent of $bold(x)$, and $w (dot, 0) = 0$ then gives $w equiv 0$.
]

#corollary(name: "Continuous Dependence for the Initial-Boundary Value Problem")[
  Let $u, v in C^2 (overline(Omega) times [0, T])$ be two solutions of the wave equation with the same homogeneous Dirichlet (or Neumann) boundary conditions and initial data $(phi, psi)$ and $(tilde(phi), tilde(psi))$, and put $w = u - v$. Then the energy of $w$ is independent of $t$ and equal to
  $
    1/2 integral_Omega (abs(w_t (bold(x), t))^2 + a^2 abs(nabla w (bold(x), t))^2) dif bold(x) = 1/2 integral_Omega (abs(psi - tilde(psi))^2 + a^2 abs(nabla (phi - tilde(phi)))^2) dif bold(x),
  $
  so small data in the energy norm produce a small solution in the same norm: the initial-boundary value problem is *stable*.
] <cor:wave-ibvp-stability>

#proof[
  The difference $w$ solves the homogeneous equation and satisfies the homogeneous boundary conditions, so its energy is constant by #link(<thm:wave-energy>)[Conservation of Energy]; its value at $t = 0$ is read off the initial data.
]

#note(title: "Elastic attachments and damping")[
  The argument above covers two of the three boundary conditions of *Derivation of the Wave Equation*. For an *elastic attachment* — the Robin condition $(partial u)/(partial nu) + k u = 0$ on $partial Omega$ with $k >= 0$, the case modelled in #link(<ex:wave-robin-separation>)[*Separation of Variables for the Wave Equation*] — the boundary term of the energy identity does not vanish but reads
  $
    (dif)/(dif t) E (t) = -k a^2 integral_(partial Omega) u_t u dif S = -(k a^2)/2 (dif)/(dif t) integral_(partial Omega) u^2 dif S,
  $
  so what is conserved is the *total* energy — the wave energy $E$ plus the elastic energy $(k a^2)/2 integral_(partial Omega) u^2$ stored in the springs — while the wave energy alone need not be monotone.

  Uniqueness survives unchanged: for the difference $w$ of two solutions the total energy vanishes at $t = 0$, hence $E (t) = -(k a^2)/2 integral_(partial Omega) w^2 dif S <= 0$, and since $E >= 0$ the difference vanishes.

  Genuine *dissipation* requires the damping condition $(partial u)/(partial nu) = -k u_t$ with $k > 0$, for which $(dif)/(dif t) E (t) = -k a^2 integral_(partial Omega) u_t^2 dif S <= 0$: the energy decreases monotonically, and the same vanishing argument gives uniqueness.

  The whole computation is carried out from scratch in #link(<ex:wave-robin-energy>)[the example below].
]

#example(name: "Third-Type Boundary Condition: Energy and Uniqueness")[
  Consider the wave equation on a bounded plane domain $Omega subset bb(R)^2$ with $C^1$ boundary $Gamma$ and outward unit normal $nu$, subject to the *third-type* (Robin) boundary condition
  $
    cases(
      u_(t t) - a^2 (u_(x x) + u_(y y)) = 0 & quad t > 0 quad (x, y) in Omega,
      u |_(t = 0) = phi (x, y) quad u_t |_(t = 0) = psi (x, y) & quad (x, y) in Omega,
      ((partial u)/(partial nu) + sigma u) |_Gamma = 0 & quad t > 0,
    )
  $
  where $sigma > 0$ is a constant.

  The claim is twofold: the quantity
  $
    E (t) = integral_Omega [u_t^2 + a^2 (u_x^2 + u_y^2)] dif x dif y + a^2 sigma integral_Gamma u^2 dif S
  $
  is constant in time, and the solution is unique.

  *Conservation.* Differentiate under the integral sign, replace $u_(t t)$ by $a^2 (u_(x x) + u_(y y))$, and integrate by parts in space:
  $
    (dif)/(dif t) E (t) &= 2 integral_Omega (u_t u_(t t) + a^2 (u_x u_(x t) + u_y u_(y t))) dif x dif y + 2 a^2 sigma integral_Gamma u u_t dif S \
    &= 2 integral_Omega u_t (u_(t t) - a^2 (u_(x x) + u_(y y))) dif x dif y + 2 a^2 integral_Gamma u_t (partial u)/(partial nu) dif S + 2 a^2 sigma integral_Gamma u u_t dif S \
    &= 2 a^2 integral_Gamma u_t ((partial u)/(partial nu) + sigma u) dif S = 0,
  $
  the volume term vanishing by the equation and the remaining one by the boundary condition.

  Two features deserve emphasis. The factor $a^2$ in front of the boundary integral is exactly what the divergence theorem produces, so the *flat* energy $integral_Omega [u_t^2 + a^2 (u_x^2 + u_y^2)]$ alone is not conserved: the energy $a^2 sigma integral_Gamma u^2$ stored on the boundary has to be added.

  Moreover the identity is an equality rather than an inequality, because the Robin condition lets no energy leave the domain — it is the case $k = sigma$ of the note above.

  *Uniqueness.* If $u, v$ are two solutions with the same initial data, the difference $w = u - v$ solves the same problem with $phi = psi = 0$, so by conservation $E_w (t) = E_w (0) = 0$. Every term of $E_w$ is nonnegative ($sigma > 0$), hence $w_t = 0$ and $nabla w = 0$ in $Omega$ and $w = 0$ on $Gamma$.

  A function with vanishing gradient on the connected domain $Omega$ is constant, and a constant vanishing on $Gamma$ is identically zero.

  The role of $sigma > 0$ is precisely to make $E$ nonnegative: with $sigma < 0$ the boundary term is negative, the constraint injects rather than stores energy, and the vanishing argument collapses.

  The same computation in $n$ space dimensions — with $a^2 (u_x^2 + u_y^2)$ replaced by $a^2 abs(nabla u)^2$ and $Gamma$ by $partial Omega$ — shows that #link(<thm:wave-energy>)[the conservation law of *Energy Inequality*] extends from the Dirichlet and Neumann conditions to the Robin condition.
] <ex:wave-robin-energy>

#note(title: "Energy method: three boundary conditions at a glance")[
  For $u_(t t) = a^2 Delta u$ on $Omega subset bb(R)^2$ the recipe never changes: differentiate $E$, use the divergence theorem to turn $integral_Omega u_t Delta u$ into a boundary integral, kill the volume term by the equation and the boundary term by the boundary condition, then exploit positivity.

  #tex-table(
    ("Boundary", [Energy $E (t)$], "Boundary term killed by", "Uniqueness"),
    (
      "Dirichlet",
      [$integral_Omega (u_t^2 + a^2 abs(nabla u)^2) dif bold(x)$],
      [$u |_Gamma = 0 => u_t |_Gamma = 0$],
      "Strict",
    ),
    ("Neumann", "the same", [$(partial u)/(partial nu) |_Gamma = 0$], "Up to a constant"),
    ([Robin, $sigma > 0$], [the same $+ a^2 sigma integral_Gamma u^2 dif S$], [$(partial u)/(partial nu) + sigma u = 0$], "Strict"),
  )

  Only two ingredients move from one row to the next — the energy and the boundary condition:

  - *Dirichlet* ($u |_Gamma = 0$). No boundary integral in $E$; since $u = 0$ on $Gamma$ gives $u_t = 0$ there, the term $a^2 integral_Gamma u_t (partial u)/(partial nu) dif S$ dies and uniqueness is strict.

  - *Neumann* ($(partial u)/(partial nu) |_Gamma = 0$). Same energy, and the condition kills the boundary term directly. But $E = 0$ only forces $w_t = 0$ and $nabla w = 0$, i.e. $w$ constant in space: uniqueness holds *up to an additive constant*, which the initial data then fix.

  - *Robin* ($((partial u)/(partial nu) + sigma u) |_Gamma = 0$, $sigma > 0$). The flat energy fails; after adding the storage $a^2 sigma integral_Gamma u^2 dif S$ the boundary part becomes $a^2 integral_Gamma u_t ((partial u)/(partial nu) + sigma u) dif S$, which the condition makes zero. Every term is nonnegative because $sigma > 0$, so uniqueness is strict again.

  Three traps. The Dirichlet and Neumann energies cannot be reused for Robin: the boundary term must be added, with coefficient exactly $a^2 sigma$. For Neumann one should not claim plain uniqueness but "unique up to an additive constant". And the sign matters: $sigma = 0$ is Neumann, while $sigma < 0$ destroys positivity — the energy can then decrease, and the argument collapses.

  The general statement is #link(<thm:wave-energy>)[*Energy Inequality*]; the Robin computation is #link(<ex:wave-robin-energy>)[the example above].
]

On all of $bb(R)^n$ the total energy need not be finite, and the boundary term of the preceding argument is unavailable; the wave equation nevertheless admits a *local* energy inequality on characteristic cones, which is the key to uniqueness and stability for the Cauchy problem. The cone that enters is precisely the backward cone of the qualitative discussion of *Propagation and Decay*, drawn in #link(<fig:wave-domain-dependence>)[Figure] together with its domain of dependence.

=== The Cauchy Problem: Local Energy, Uniqueness and Stability // 柯西问题：局部能量、唯一性与稳定性

#theorem(name: "Local Energy Inequality on the Cone")[
  Let $u in C^2 (bb(R)^n times [0, oo))$ be a solution of $u_(t t) = a^2 Delta u$ in $bb(R)^n times (0, oo)$. Fix $bold(x)_0 in bb(R)^n$, $t_0 > 0$, and consider the backward cone with apex $(bold(x)_0, t_0)$,
  $
    C = {(bold(y), s) : 0 <= s <= t_0, abs(bold(y) - bold(x)_0) <= a (t_0 - s)}.
  $
  On the time slice $s = t$ define the local energy
  $
    E_C (t) = 1/2 integral_(B (bold(x)_0, a (t_0 - t))) (abs((partial u)/(partial t))^2 + a^2 abs(nabla u)^2) dif bold(y).
  $
  Then $E_C (t) <= E_C (0)$ for all $t in [0, t_0]$: the energy in a backward cone is non-increasing in time.
] <thm:local-energy-cone>

#proof[
  Write $s$ for the time variable, $e_r = (bold(y) - bold(x)_0) / abs(bold(y) - bold(x)_0)$ for the radial unit vector, $partial_r u = nabla u dot e_r$ for the radial derivative and $nabla_T u$ for the tangential (sphere) gradient, so that $abs(nabla u)^2 = (partial_r u)^2 + abs(nabla_T u)^2$. The pointwise energy identity
  $
    (partial)/(partial s) (1/2 (((partial u)/(partial s))^2 + a^2 abs(nabla u)^2)) - "div" (a^2 (partial u)/(partial s) nabla u) = (partial u)/(partial s) ((partial^2 u)/(partial s^2) - a^2 Delta u) = 0
  $
  holds for $0 < s < t_0$.

  Integrate it over the truncated cone $C_t = C inter {s <= t}$ and apply the divergence theorem in space-time to the field $X = (-a^2 u_s nabla u, 1/2 (u_s^2 + a^2 abs(nabla u)^2))$, whose space-time divergence vanishes by the identity. Written with the time component first, the outward unit normal is $nu = (1, bold(0))$ on the top slice $s = t$, $nu = (-1, bold(0))$ on the base $s = 0$, and $nu = (a, e_r) / sqrt(1 + a^2)$ on the lateral surface; the two slices contribute $E_C (t)$ and $-E_C (0)$, while on the lateral surface the flux is
  $
    integral_("lateral") (a/2 ((partial u)/(partial s) - a (partial u)/(partial r))^2 + (a^3/2) abs(nabla_T u)^2) / sqrt(1 + a^2) dif S >= 0,
  $
  a sum of squares, so no energy enters the cone through its side. Hence
  $
    E_C (t) - E_C (0) + "flux" = 0,
  $
  and the claim follows.
]

#note(title: "Why a cone?")[
  The lateral surface is what makes the proof work: its normal is characteristic, and then the flux collapses to a sum of squares. For the lateral surface of a cylinder, whose normal $(0, e_r)$ is timelike, the flux would be the indefinite quantity $-a^2 u_s partial_r u$ and no inequality would follow.

  The cone $C$ is the natural region because it is exactly the set of space-time points that the data on the base ball $B (bold(x)_0, a t_0)$ can reach at speed $a$; the same computation, read backwards, is what proves the finite propagation speed of *Propagation and Decay*.
]

#corollary(name: "Uniqueness of the Cauchy Problem")[
  Let $u, v in C^2 (bb(R)^n times [0, oo))$ be solutions of $u_(t t) = a^2 Delta u$ with the same initial data $u (dot, 0) = v (dot, 0)$ and $u_t (dot, 0) = v_t (dot, 0)$. Then $u = v$.
] <cor:wave-uniqueness>

#proof[
  The difference $w = u - v$ has zero initial data and satisfies the homogeneous equation.
  For any $(bold(x)_0, t_0)$ the data of $w$ vanish on $B (bold(x)_0, a t_0)$, so $E_C (0) = 0$; by #link(<thm:local-energy-cone>)[the local energy inequality] $E_C (t) = 0$ for all $t in [0, t_0]$, hence $w_t = 0$ and $nabla w = 0$ on the cone $C$.
  By the argument used for #link(<cor:wave-ibvp-uniqueness>)[uniqueness of the initial-boundary value problem], $w$ is constant on $C$, and $w (dot, 0) = 0$ gives $w = 0$ there.
  The cones with varying apices cover space-time, so $w = 0$.
]

#corollary(name: "Continuous Dependence on the Data")[
  Let $u, v in C^2 (bb(R)^n times [0, oo))$ be solutions with initial data $(phi, psi)$ and $(tilde(phi), tilde(psi))$, where $phi, tilde(phi)$ are $C^1$ and $psi, tilde(psi)$ are continuous, and let $C$ be the backward cone with apex $(bold(x)_0, t_0)$. Then for all $t in [0, t_0]$ the local energy of the difference $w = u - v$ satisfies
  $
    E_C (t) <= E_C (0) = 1/2 integral_(B (bold(x)_0, a t_0)) (abs(psi - tilde(psi))^2 + a^2 abs(nabla (phi - tilde(phi)))^2) dif bold(y).
  $
  The bound is quantitative: the value at $(bold(x)_0, t_0)$ is controlled by the data on the base of the cone alone, and small data in the energy norm produce a small solution in the same norm.
] <cor:wave-stability>

#proof[
  Apply #link(<thm:local-energy-cone>)[the local energy inequality] to $w = u - v$ and insert the initial data of $w$; its local energy at $t = 0$ is exactly the integral displayed.
]

#corollary(name: "Energy Estimate with a Source")[
  Let $u in C^2 (bb(R)^n times [0, oo))$ solve $u_(t t) = a^2 Delta u + f$ with zero initial data, and let $C$ be the backward cone with apex $(bold(x)_0, t_0)$. Then for all $t in [0, t_0]$,
  $
    sqrt(E_C (t)) <= 1/sqrt(2) integral_0^t ||f (s)||_(L^2 (B (bold(x)_0, a (t_0 - s)))) dif s,
  $
  so the solution depends continuously on the source as well.
] <cor:wave-source-energy>

#proof[
  With a source the identity of the preceding proof reads $partial_s P - "div" (a^2 u_s nabla u) = u_s f (bold(y), s)$, where $P = 1/2 (u_s^2 + a^2 abs(nabla u)^2)$; integrating it over $C_t$, the lateral flux being non-negative, gives
  $
    E_C (t) <= E_C (0) + integral_0^t integral_(B (bold(x)_0, a (t_0 - s))) abs(u_s) abs(f) dif bold(y) dif s,
  $
  and $E_C (0) = 0$ because the data vanish. By the Cauchy--Schwarz inequality the inner integral is at most $sqrt(2 E_C (s)) beta (s)$, with $beta (s) = ||f (s)||_(L^2 (B (bold(x)_0, a (t_0 - s))))$. Thus $e = E_C$ satisfies $e (t) <= h (t)$, where $h (t) = integral_0^t sqrt(2 e (s)) beta (s) dif s$, and $h' = sqrt(2 e) beta <= sqrt(2 h) beta$; consequently $(sqrt(h))' <= beta/sqrt(2)$ wherever $h > 0$, and integrating gives the claim. The degenerate case $h = 0$ follows by continuity.
]

#example(name: "Energy of a Standing Wave")[
  Take a single Dirichlet mode of *Separation of Variables for the Wave Equation* on $Omega = (0, L)$,
  $
    u (x, t) = A sin ((k pi x)/L) cos (omega_k t), quad omega_k = (a k pi)/L.
  $
  Its kinetic and potential energies are
  $
    E_"kin" (t) = 1/2 integral_0^L u_t^2 dif x = (A^2 omega_k^2 L)/4 sin^2 (omega_k t), quad E_"pot" (t) = (a^2)/2 integral_0^L u_x^2 dif x = (A^2 omega_k^2 L)/4 cos^2 (omega_k t),
  $
  where $a^2 ((k pi)/L)^2 = omega_k^2$ was used; their sum is the constant $A^2 omega_k^2 L/4$, in agreement with the conservation law of #link(<thm:wave-energy>)[*Energy Inequality*]. The two parts oscillate in antiphase, twice per period: the string stores energy alternately as kinetic and as elastic energy, while the total never changes.

  For a superposition of modes the orthogonality of the eigenfunctions annihilates every cross term, so the modes do not exchange energy and, termwise differentiation being justified as in the proof of #link(<thm:wave-dirichlet-series>)[the Dirichlet series solution],
  $
    E = L/4 sum_(k=1)^oo omega_k^2 (A_k^2 + B_k^2).
  $
] <ex:wave-standing-energy>

== Finite Propagation Speed and Dispersive Decay // 波的传播与衰减

The energy estimates in *Energy Inequality* answered the local question — how much of the initial data can reach a given point. Their geometric content is the *speed* at which information travels, the qualitative feature that separates hyperbolic from parabolic behavior.

=== Finite Propagation Speed and the Three Domains // 有限传播速度与三个区域

#theorem(name: "Finite Propagation Speed")[
  Let $u, tilde(u)$ be $C^2$ solutions of $u_(t t) = a^2 Delta u$ on $bb(R)^n times [0, oo)$ with initial data $(phi, psi)$ and $(tilde(phi), tilde(psi))$. If $phi = tilde(phi)$ and $psi = tilde(psi)$ on $B (bold(x), a t)$, then $u (bold(x), t) = tilde(u) (bold(x), t)$: the value at $(bold(x), t)$ depends only on the initial data in the ball $overline(B (bold(x), a t))$.
] <thm:domain-of-dependence>

#proof[
  By linearity it suffices to show that data supported outside $B (bold(x), a t)$ do not affect $u (bold(x), t)$.
  Let $w$ be the solution with such data, and let $C$ be the backward cone with apex $(bold(x), t)$.
  The data of $w$ vanish on $C inter {s = 0} = B (bold(x), a t)$, so $E_C (0) = 0$; by #link(<thm:local-energy-cone>)[the local energy inequality] from *Energy Inequality* the energy of $w$ vanishes on every slice of $C$, hence $w = 0$ in $C$ and in particular $w (bold(x), t) = 0$.
  For $n = 1$ this is also immediate from d'Alembert's formula.
]

#definition(name: "Domains of Dependence, Determinacy and Influence")[
  The *domain of dependence* of a point $(bold(x), t)$ is the ball $overline(B (bold(x), a t))$: only the data in this ball can influence the value $u (bold(x), t)$. Given a set $D$ on the initial surface, its *domain of determinacy* is the region
  $
    {(bold(x), s) : 0 <= s, B (bold(x), a s) subset D},
  $
  the part of space-time completely determined by the data on $D$. The *domain of influence* of a point $bold(y)$ of the initial surface is the cone
  $
    {(bold(x), t) : abs(bold(x) - bold(y)) <= a t},
  $
  the set of space-time points whose values the data at $y$ can affect.
] <def:domain-dependence-influence>

#note[
  #figure(
    image("./img/wave-domain-dependence.svg", width: 100%),
    caption: [Dependence, determinacy and influence for $u_(t t) = a^2 u_(x x)$ in one space dimension (drawn with $a = 1$). (a) The backward characteristic cone with apex $(x_0, t_0)$ meets the initial line in the domain of dependence $B (x_0, a t_0)$. (b) The domain of determinacy of an interval $D$ of the initial line. (c) The domain of influence of a point $y$ of the initial line.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:wave-domain-dependence>
]

Unlike the heat equation, where a disturbance is felt instantly at every distance, information here travels at most at the speed $a$ — this is the precise form of *finite propagation speed*, the feature that distinguishes hyperbolic from parabolic behavior.
The three domains are illustrated in #link(<fig:wave-domain-dependence>)[Figure].
The analogous two-dimensional picture, where the three domains are honest cones in the coordinates $(x_1, x_2, t)$, is shown in #link(<fig:wave-domain-dependence-2d>)[Figure]; in three space dimensions the cone lives in four-dimensional space-time and admits no drawing.

#note[
  #figure(
    image("./img/wave-domain-dependence-2d.svg", width: 100%),
    caption: [Dependence, determinacy and influence for $u_(t t) = a^2 Delta u$ in two space dimensions, drawn in the coordinates $(x_1, x_2, t)$ with $a = 1$. (a) The backward characteristic cone with apex $(bold(x)_0, t_0)$ meets the initial plane in the domain of dependence $B (bold(x)_0, a t_0)$, now a disk. (b) The domain of determinacy of a disk $D$ of the initial plane. (c) The domain of influence of a point $bold(y)$ of the initial plane.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:wave-domain-dependence-2d>
]

=== Dispersive Decay // 色散衰减

#theorem(name: "Dispersive Decay")[
  Let $u$ be the solution of the Cauchy problem with smooth, compactly supported initial data.
  - *Odd dimensions* ($n >= 3$): $u (bold(x), t) = 0$ as soon as $t > "dist"(bold(x), "supp"(phi, psi))$ — after the wave front passes, the medium returns to rest (the *strong Huygens principle*).
  - *Even dimensions* ($n = 2$): in general $u (bold(x), t)$ does not vanish behind the front (trailing wake), and $abs(u (bold(x), t)) <= C t^(-1/2)$ uniformly in $bold(x)$ as $t -> oo$ (the *weak Huygens principle*, or *dispersion*).
] <thm:dispersive-decay>

#proof[
  (Sketch.) Both statements are read off the explicit formulas of *Cauchy Problem in Higher Dimensions*.
  In three dimensions, Kirchhoff's formula involves only spherical means over $partial B (bold(x), a t)$: the sphere meets the initial support only while $a t$ lies between the nearest and the farthest distance from $bold(x)$ to the support — after that $u (bold(x), t) = 0$.
  In two dimensions, Poisson's formula integrates over the full disk $B (bold(x), a t)$ with the weight $(a^2 t^2 - abs(bold(x) - bold(y))^2)^(-1/2)$, which is nonzero for all large $t$ (the wake); the dominant contribution as $t -> oo$ comes from the rim $abs(bold(x) - bold(y)) approx a t$, where the weight is barely integrable, and the resulting uniform bound is $O(t^(-1/2))$ — consistent with the general dispersive rate $t^(-(n-1)/2)$.
]

The wave equation and the heat equation of the next chapter draw the two halves of the picture.
There the analogous computation — multiply the equation by $u$ and integrate — produces dissipation, $(dif)/(dif t) 1/2 ||u||^2 = -||nabla u||^2 <= 0$; here multiplication by $u_t$ produces conservation instead, and finite propagation speed replaces the instantaneous smoothing of the heat kernel: hyperbolic data are transported along characteristics without being regularized.
Both mechanisms reappear in #link(<thm:energy-wellposedness>)[*Energy Methods*] of *Linear Hyperbolic Systems*, where the same multiplier argument yields well-posedness for symmetric hyperbolic systems.

= The Heat Equation // 热方程

The heat equation is the prototypical parabolic equation.
Its fundamental solution — the heat kernel — is constructed in #link(<ex:fund-heat>)[*Fundamental Solutions*], and it is the starting point of the explicit solution below.
The chapter is organized around one fully general problem: the equation $u_t - alpha Delta u = f$ on a domain, with an initial datum and, when the domain is bounded, boundary data.
The solution is built in three stages: on the whole space by convolution with the heat kernel, on a bounded domain by separation of variables, and for the inhomogeneous problem by Duhamel's principle.
The analytic core of the chapter is the *maximum principle*, which plays for parabolic equations the role that the energy method plays for the wave equation: it yields uniqueness, comparison and positivity without any regularity beyond $C^2$.
The chapter closes with the qualitative theory — infinite propagation speed, irreversibility — and with the comparison of the three model equations.
Two features distinguish parabolic equations from the hyperbolic ones of the previous chapter: *regularization* — arbitrary rough data become $C^oo$ instantly — and *irreversibility* — the backward problem is ill-posed.

Two ingredients are borrowed from later parts: the mollifier and the convolution estimates (*Analytical Tools*), and the eigenfunction expansion with the Sturm--Liouville theory that underwrites it (*Solution Methods and Numerical Methods*).

== Derivation of the Heat Equation and the General Problem // 热方程的导出与一般问题

=== Conservation of Energy and Fourier's Law: the Rod // 能量守恒与傅里叶定律：细杆

Consider a homogeneous rod of cross-section $S$, density $rho$ and specific heat $c$, whose temperature is $u (x, t)$.
Let $q (x, t)$ be the heat flux — the energy crossing a unit area per unit time, counted positive to the right — and let $f$ be a volumetric heat source.
The heat content of a segment $[x_1, x_2]$ is
$ Q = integral_(x_1)^(x_2) rho c u S dif x, $
and conservation of energy over that segment reads
$ (dif Q)/(dif t) = q (x_1, t) S - q (x_2, t) S + integral_(x_1)^(x_2) f S dif x. $
Divide by $S (x_2 - x_1)$, let $x_2 -> x_1$, and use the smoothness of $u$: this gives the local balance
#eq[$ rho c u_t + q_x = f. $] <eq:heat-conservation>

The balance alone does not close, because $q$ is independent of $u$; the missing ingredient is a constitutive assumption.
*Fourier's law* states that heat flows against the temperature gradient,
$ q = -k u_x, quad k > 0, $
where $k$ is the thermal conductivity of the material.
Substituting into #link(<eq:heat-conservation>)[the balance] gives
$ rho c u_t = k u_(x x) + f, quad "i.e." quad u_t = alpha u_(x x) + F, quad alpha = k/(rho c). $
The constant $alpha > 0$ is the *thermal diffusivity*; it is kept explicitly from now on, because the kernel and the decay rates below depend on it. Setting $alpha = 1$ amounts to measuring time in units of $alpha$.

The structure of the derivation is worth recording, because it explains every later contrast with the wave equation.
There the balance of *momentum* combined with a Hookean stress produces a *second-order* equation in time; here the balance of *energy* combined with Fourier's law produces a *first-order* one.
A difference of a single order in time is the source of the regularization, the infinite speed of propagation and the irreversibility that characterize this chapter.

=== The Equation in $n$ Dimensions and the Steady State // $n$ 维方程与稳态

In $n$ dimensions the flux is a vector field and Fourier's law reads $bold(q) = -k nabla u$.
Writing the balance in divergence form gives
#eq[$ rho c u_t + "div" bold(q) = f, quad "i.e." quad rho c u_t - "div" (k nabla u) = f. $] <eq:heat-n-dim>
For a homogeneous isotropic medium $k$ is constant, and with $alpha = k/(rho c)$ the equation reads $u_t - alpha Delta u = f$.

Two special cases organize the whole theory.

- *The steady state.* If $u$ is independent of $t$, the equation reduces to $-alpha Delta u = f$: Poisson's equation after dividing by $alpha$, and Laplace's equation when $f = 0$.
  These are the object of *Laplace's Equation and Harmonic Functions*, and they reappear here as the limit of the evolution problem — the convergence is proved in *Decay to the Steady State*.
- *The Cauchy problem.* On $bb(R)^n$ there is no boundary, and the initial datum alone determines the solution.
  This is the problem solved explicitly in *The Convolution Formula*.

=== The Cauchy and Initial-Boundary Problems // 柯西问题与初边值问题

#definition(name: "The Heat Equation")[
  Let $alpha > 0$ and let $f$ be a given source. The *heat equation* is
  $
    u_t - alpha Delta u = f (bold(x), t),
  $
  where $u (bold(x), t)$ is the unknown function and $alpha = k / (rho c)$ is the thermal diffusivity of the medium.
] <def:heat-equation>

#definition(name: "The Heat Equation: Cauchy and Initial-Boundary Value Problems")[
  Let $alpha > 0$, $T > 0$, let $f$ be a given source, and let $phi$ be an initial datum.
  The *Cauchy problem* on $bb(R)^n$ is to find $u: bb(R)^n times [0, T] -> bb(R)$ with
  #eq[$
    cases(
      u_t - alpha Delta u = f (bold(x), t) quad "in" quad bb(R)^n times (0, T),
      u (bold(x), 0) = phi (bold(x)) quad "on" quad bb(R)^n.
    )
  $] <eq:heat-cauchy-problem>
  On a bounded domain $Omega subset bb(R)^n$, the *initial-boundary value problem* is to find $u: overline(Omega) times [0, T] -> bb(R)$ with
  #eq[$
    cases(
      u_t - alpha Delta u = f (bold(x), t) quad "in" quad Omega times (0, T),
      u (bold(x), 0) = phi (bold(x)) quad "on" quad Omega,
      u = 0 quad "on" quad partial Omega times (0, T).
    )
  $] <eq:heat-problem>
  The last line is the *Dirichlet condition*; the *Neumann condition* $(partial u)/(partial nu) = 0$ replaces it.
] <def:heat-ibvp>

The data of the initial-boundary value problem sit on different parts of the boundary of the cylinder $Omega times (0, T)$: the initial datum on the bottom $Omega times {0}$, the boundary datum on the lateral surface $partial Omega times (0, T)$, and nothing on the top $Omega times {T}$.
This asymmetry — one initial condition where the wave equation needs two — is the trace of the first order in time, and it is what makes the problem irreversible.

The bottom and the lateral sides together form the *parabolic boundary* on which the maximum principle reads off the data (*Maximum Principle*).
On $bb(R)^n$ only the bottom remains, and the parabolic boundary degenerates to the initial surface.

Well-posedness is understood in the sense of #link(<ex:backward-heat-ill-posed>)[*Well-Posedness*]: existence, uniqueness, and continuous dependence on the data.
The backward problem shows that the third requirement is not automatic, and quantifies how parabolic smoothing forbids it (*Irreversibility and the Arrow of Time*).

#note(title: "Roadmap")[
  The three problems are solved by three different devices, and the order below follows the dependence between them.
  - The Cauchy problem is solved explicitly by convolution with the heat kernel (*The Convolution Formula*).
  - On a bounded domain, uniqueness, stability and comparison follow from the maximum principle (*Maximum Principle*).
  - The inhomogeneous equation is reduced to the homogeneous one by superposition in time (*Duhamel's Principle*).
  - On a bounded domain, existence follows from the eigenfunction expansion (*Initial-Boundary Value Problems*).
  - The energy identity and the smoothing estimates give the quantitative form of the regularization (*Energy Estimates and Smoothing Effect*).
]

== The Heat Kernel and the Cauchy Problem // 热核与柯西问题

=== The Heat Kernel // 热核

#definition(name: "The Heat Kernel")[
  The *heat kernel* with diffusivity $alpha > 0$ on $bb(R)^n$ is
  #eq[$
    E_alpha (bold(x), t) = cases(1 / (4 pi alpha t)^(n/2) exp(-abs(bold(x))^2 / (4 alpha t)) "if" t > 0, 0 "if" t <= 0.)
  $] <eq:heat-kernel>
  It is the fundamental solution of the heat operator (#link(<ex:fund-heat>)[*Fundamental Solutions*]): $(partial_t - alpha Delta_x) E_alpha = delta$ in $cal(D)'(bb(R)^(1+n))$.
] <def:heat-kernel>

The kernel is a *Gaussian kernel*: as a function of $bold(x)$ it is the density of the centred Gaussian with covariance $2 alpha t I$, whose width grows like $sqrt(alpha t)$ while its peak decreases like $t^(-n/2)$.

The case $alpha = 1$ is the kernel constructed in #link(<ex:fund-heat>)[*Fundamental Solutions*].
The general case follows from it by the rescaling $t |-> alpha t$, which turns the operator $partial_t - Delta$ into $partial_t - alpha Delta$; this is why $alpha$ appears in the kernel only through the product $alpha t$.

#proposition(name: "Basic Properties of the Heat Kernel")[
  For every $t > 0$:
  + $E_alpha (dot, t) in C^oo (bb(R)^n)$ and $E_alpha (bold(x), t) > 0$ for all $bold(x)$;
  + $integral_(bb(R)^n) E_alpha (bold(x), t) dif bold(x) = 1$;
  + $(partial_t - alpha Delta) E_alpha (bold(x), t) = 0$ for $t > 0$;
  + as $t -> 0^+$, $E_alpha (dot, t) -> delta$ in $cal(D)'(bb(R)^n)$ (approximate identity).
] <prop:heat-kernel-properties>

#proof[
  (i) is clear from the formula, and (iii) is the computation of #link(<ex:fund-heat>)[*Fundamental Solutions*] after the substitution $t |-> alpha t$. For (ii), use the one-dimensional Gaussian integral $integral_(-oo)^oo e^(-s^2) dif s = sqrt(pi)$:
  $
    integral_(bb(R)^n) E_alpha (bold(x), t) dif bold(x) = 1 / (4 pi alpha t)^(n/2) product_(i=1)^n integral_(-oo)^oo exp(-x_i^2 / (4 alpha t)) dif x_i = 1 / (4 pi alpha t)^(n/2) (sqrt(4 pi alpha t))^n = 1.
  $
  (iv) follows from (ii), positivity, and the concentration of the mass at the origin as $t -> 0^+$ (*Heat Kernel*).
]

The kernel is more than a function of $t$ and $bold(x)$: convolving two kernels amounts to adding the times.
That law is what makes the convolution formula solve the equation for all $t > 0$ rather than merely provide a candidate, and it is the analytic form of the semigroup property of the flow.

#lemma(name: "Convolution Semigroup Property")[
  For $s, t > 0$,
  $
    E_alpha (dot, t) * E_alpha (dot, s) = E_alpha (dot, t + s).
  $
] <lem:heat-kernel-semigroup>

#proof[
  Set $sigma = s t/(s + t)$ and complete the square in the exponent; the diffusivity enters only through the products $alpha t$ and $alpha s$, hence
  $
    -abs(bold(x) - bold(y))^2/(4 alpha t) - abs(bold(y))^2/(4 alpha s) = -abs(bold(y) - (s bold(x))/(s + t))^2/(4 alpha sigma) - abs(bold(x))^2/(4 alpha (t + s)).
  $
  Consequently
  $
    (E_alpha (dot, t) * E_alpha (dot, s)) (bold(x)) = exp(-abs(bold(x))^2/(4 alpha (t + s)))/((4 pi alpha t)^(n/2) (4 pi alpha s)^(n/2)) integral_(bb(R)^n) exp(-abs(bold(y) - (s bold(x))/(s + t))^2/(4 alpha sigma)) dif bold(y).
  $
  The integral equals $(4 pi alpha sigma)^(n/2)$ by (ii) of #link(<prop:heat-kernel-properties>)[*Heat Kernel*], and
  $
    (4 pi alpha sigma)^(n/2)/((4 pi alpha t)^(n/2) (4 pi alpha s)^(n/2)) = (4 pi alpha (t + s))^(-n/2)
  $
  because $sigma = s t/(s + t)$.
  This is the kernel $E_alpha (dot, t + s)$.
]

#note[
  #figure(
    image("./img/heat-kernel-spreading.svg", width: 92%),
    caption: [The kernel $E_alpha (dot, t)$ in one space dimension for $t = 0.05, 0.2, 0.8, 3$, drawn with $alpha = 1$. The area under each curve is $1$, the peak height is $(4 pi alpha t)^(-1/2)$, and the width grows like $sqrt(alpha t)$: the kernel transports no mass but spreads it.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:heat-kernel-spreading>
]

=== The Convolution Formula // 卷积表示

With the kernel at hand, the Cauchy problem of #link(<def:heat-ibvp>)[the definition] is solved by a single convolution, exactly as d'Alembert's formula solves it for the wave equation in one dimension.

#theorem(name: "Solution of the Cauchy Problem")[
  Let $phi in C (bb(R)^n) inter L^oo (bb(R)^n)$. Then
  #eq[$
    u (bold(x), t) = integral_(bb(R)^n) E_alpha (bold(x) - bold(y), t) phi (bold(y)) dif bold(y), quad t > 0, quad u (bold(x), 0) = phi (bold(x)),
  $] <eq:heat-cauchy>
  defines $u in C^oo (bb(R)^n times (0, oo)) inter C (bb(R)^n times [0, oo))$, which satisfies $u_t = alpha Delta u$ for $t > 0$ and $u (dot, 0) = phi$.
] <thm:cauchy-heat>

#proof[
  For each fixed $t > 0$, $E_alpha (dot, t) in cal(S) (bb(R)^n)$ and $phi in L^oo$, so the convolution is well defined.
  Differentiating under the integral and using (iii) of #link(<prop:heat-kernel-properties>)[the heat kernel properties] gives $(partial_t - alpha Delta) u = 0$ for $t > 0$, and $u in C^oo$ there.
  For the initial condition, (iv) says ${E_alpha (dot, t)}_(t > 0)$ is an approximate identity; the mollifier argument (#link(<def:mollifier>)[*Convolution and Approximation*]) gives $u (dot, t) = E_alpha (dot, t) * phi -> phi$ locally uniformly as $t -> 0^+$, so $u$ extends continuously to $t = 0$ with the right limit.
]

#example(name: "The Cauchy Problem in One Space Dimension")[
  Solve the Cauchy problem in one space dimension with the Heaviside datum $phi = bold(1)_((0, oo))$, using #link(<eq:heat-cauchy>)[the convolution formula], and describe the regularity of the resulting profile.
] <ex:heat-cauchy-1d>

#solution(name: "Heaviside datum")[
  For $n = 1$ #link(<eq:heat-cauchy>)[the convolution formula] reads
  $
    u (x, t) = 1/sqrt(4 pi alpha t) integral_(-oo)^oo exp(-(x - y)^2/(4 alpha t)) phi (y) dif y.
  $
  For the Heaviside datum the substitution $y = x - 2 sqrt(alpha t) xi$ evaluates the integral:
  $
    u (x, t) = 1/sqrt(pi) integral_(-oo)^(x/(2 sqrt(alpha t))) e^(-xi^2) dif xi = 1/2 (1 + "erf"(x/(2 sqrt(alpha t)))).
  $
  The profile is $C^oo$ in $x$ for every $t > 0$, and the jump of the datum survives only in the limit $t -> 0^+$.
]

The example displays the mechanism of the regularization in the simplest case, and it is worth isolating it.
The datum enters the solution only through an average against the Gaussian, whose support is the whole line.
A jump of $phi$ is therefore not transported but *diffused*: at every $t > 0$ the profile of #link(<ex:heat-cauchy-1d>)[the example] is smooth, and the original discontinuity survives only in the limit $t -> 0^+$.
This is the exact opposite of what happens for the wave equation, where a jump travels along the characteristics unchanged (*Finite Propagation Speed and Dispersive Decay*).

=== Solution by the Fourier Transform // 用傅里叶变换求解

The kernel was produced by inspection; the systematic route to the same formula, and the one usually taken in a first course, is to transform the equation in the space variable — this is the treatment of @gu2012pde.

Throughout this subsection $hat(u) (xi, t) = integral_(bb(R)^n) u (bold(x), t) e^(-2 pi"i" xi dot bold(x)) dif bold(x)$ denotes the Fourier transform in $bold(x)$, with the frequency convention of the Fourier analysis notes.
The properties used below — differentiation becomes multiplication by $2 pi"i" xi$, convolution becomes a product, and the inversion formula — are proved there (*The Fourier Transform on $bb(R)^d$* in Analyse Harmonique).

Let $u$ be a smooth decaying solution of the Cauchy problem with datum $phi$.
Transforming $u_t - alpha Delta u = 0$ in $bold(x)$ turns the equation into a family of scalar ODEs, one for each frequency:
$
  (dif)/(dif t) hat(u) (xi, t) = -4 pi^2 alpha abs(xi)^2 hat(u) (xi, t), quad hat(u) (xi, 0) = hat(phi) (xi).
$
The solution is immediate,
#eq[$ hat(u) (xi, t) = e^(-4 pi^2 alpha abs(xi)^2 t) hat(phi) (xi), $] <eq:heat-fourier>
and this is the whole content of the method: the partial differential equation has been diagonalized, and each frequency evolves independently of the others.

Two consequences follow.

- *The multiplier is the transform of the kernel.* In one dimension the standard Gaussian integral gives
  $
    integral_(-oo)^oo e^(-2 pi"i" xi x) e^(-x^2/(4 alpha t)) dif x = sqrt(4 pi alpha t) e^(-4 pi^2 alpha t xi^2),
  $
  and dividing by the normalization $(4 pi alpha t)^(n/2)$, the product over the $n$ coordinates gives $hat(E)_alpha (xi, t) = e^(-4 pi^2 alpha abs(xi)^2 t)$ for the kernel of #link(<eq:heat-kernel>)[the definition].
  Hence #link(<eq:heat-fourier>)[the transformed solution] is the product $hat(E)_alpha hat(phi)$, and the convolution theorem together with the inversion formula returns $u = E_alpha * phi$, which is #link(<eq:heat-cauchy>)[the convolution formula].
  The two routes agree, as they must: the direct one verifies the kernel, the transformed one derives it.
- *High frequencies are damped.* The multiplier has modulus at most $1$ and decays like $e^(-4 pi^2 alpha t abs(xi)^2)$, so the amplitude at frequency $xi$ is attenuated at the exponential rate $4 pi^2 alpha abs(xi)^2$: the finer the spatial scale, the faster it disappears.
  By Plancherel,
  $
    ||u (dot, t)||_(L^2) = ||hat(u) (dot, t)||_(L^2) <= ||hat(phi)||_(L^2) = ||phi||_(L^2),
  $
  which is the contraction later obtained from the energy identity (*Energy Dissipation*), here read off from the spectrum.

#note[
  The transform method also explains why no boundary condition appears: on $bb(R)^n$ the frequencies form a continuum and each evolves freely.
  On a bounded domain the same computation is carried out with a discrete set of frequencies, and the multiplier becomes the sequence $e^(-alpha lambda_k t)$ of *Initial-Boundary Value Problems*.
]

=== Regularization // 正则化

The kernel is not merely smooth: it is analytic, and analyticity is transferred to the solution at every positive time.

#theorem(name: "Instant Analyticity")[
  Let $phi in L^oo (bb(R)^n)$ and $u = E_alpha * phi$. Then for every $t > 0$ the function $u (dot, t)$ is real analytic on $bb(R)^n$.
] <thm:heat-analyticity>

#proof[
  *(Sketch.)* Extended to $z in bb(C)^n$ by the same formula, the kernel is entire, and for $abs(z - bold(x)_0) <= r$ its derivatives obey
  $
    abs(partial^gamma E_alpha (z - bold(y), t)) <= C^(abs(gamma) + 1) (alpha t)^(-abs(gamma)/2) e^(-c abs(bold(y))^2), quad bold(y) in bb(R)^n,
  $
  with constants depending only on $n$, $alpha t$ and $r$; the estimate is that of the derivatives of a Gaussian.
  Differentiating under the integral for each multi-index therefore gives
  $
    abs(partial^gamma u (bold(x)_0, t)) <= M^(abs(gamma) + 1) abs(gamma)! dot ||phi||_oo,
  $
  where $M$ absorbs $C$ and $(alpha t)^(-1/2)$, and this is precisely the criterion for analyticity of $u (dot, t)$ at $bold(x)_0$.
  Since $bold(x)_0$ is arbitrary, the claim follows.
]

#note(title: "Smoothing effect")[
  No regularity of $phi$ beyond boundedness is needed: #link(<thm:heat-analyticity>)[the theorem] produces an analytic function at every positive time.
  The gain is paid for at $t = 0$, and the smoothing estimates of *Smoothing Effect* make the price explicit: each derivative costs the factor $(alpha t)^(-abs(gamma)/2)$, which blows up only as $t -> 0^+$.
  This instantaneous regularization is the hallmark of parabolic equations and is in sharp contrast with the wave equation of the previous chapter, which propagates the regularity of the data without improvement.
]

== Maximum Principle and Comparison // 最大值原理与比较原理

The maximum principle reads the values of a solution off the parabolic boundary.
Throughout this section $Omega subset bb(R)^n$ is a bounded domain, $T > 0$, and $L = partial_t - alpha Delta$.

#definition(name: "Parabolic Boundary, Subsolutions and Supersolutions")[
  Set $Omega_T = Omega times (0, T]$.
  The *parabolic boundary* of $Omega_T$ is
  $
    Gamma_T = (overline(Omega) times {0}) union (partial Omega times [0, T]).
  $
  It consists of the bottom and the lateral sides of the cylinder $overline(Omega) times [0, T]$; the top $Omega times {T}$ is not part of it.
  A function $u in C^2 (Omega_T) inter C (overline(Omega_T))$ is a *subsolution* of the heat equation if
  $
    u_t - alpha Delta u <= 0 quad "in" quad Omega_T,
  $
  a *supersolution* if $u_t - alpha Delta u >= 0$ in $Omega_T$, and a *solution* if equality holds.
] <def:parabolic-boundary-subsolution>

The inequality is oriented so that subsolutions lie below supersolutions with comparable boundary data: the comparison principle below states $u <= v$ whenever $u$ is a subsolution, $v$ a supersolution, and $u <= v$ on $Gamma_T$.

=== Weak Maximum Principle // 弱最大值原理

#theorem(name: "Weak Maximum Principle for the Heat Equation")[
  Let $u in C^2 (Omega_T) inter C (overline(Omega_T))$ be a subsolution of the heat equation. Then
  $
    max_(overline(Omega_T)) u = max_(Gamma_T) u.
  $
  If $u$ is a supersolution, the same identity holds with $min$ in place of $max$.
] <thm:parabolic-weak-maximum>

#proof[
  *Step 1: Strict inequality.*
  Suppose $u_t - alpha Delta u < 0$.
  If $u$ attained its maximum at an interior point $(x_0, t_0)$ with $0 < t_0 < T$ and $x_0 in Omega$, then $u_t (x_0, t_0) = 0$ (first-order condition) and $Delta u (x_0, t_0) <= 0$ (second-derivative test), contradicting the strict inequality.
  If the maximum occurred on the top $t = T$, say at $(x_0, T)$ with $x_0 in Omega$, then for small $h > 0$, $u (x_0, T) >= u (x_0, T - h)$ gives $u_t (x_0, T) >= 0$, while $Delta u (x_0, T) <= 0$, again contradicting $u_t - alpha Delta u < 0$.
  Hence the maximum lies on $Gamma_T$.

  *Step 2: General case.*
  For $epsilon > 0$ consider $u_epsilon (x, t) = u (x, t) - epsilon t$, for which $(u_epsilon)_t - alpha Delta u_epsilon = (u_t - alpha Delta u) - epsilon < 0$.
  By Step 1, $max_(overline(Omega_T)) u_epsilon = max_(Gamma_T) u_epsilon$.
  Letting $epsilon -> 0$ and using $u_epsilon <= u <= u_epsilon + epsilon T$ gives $max u = max_(Gamma_T) u$.
  Applying the same statement to $-u$ gives the minimum version.
]

=== Strong Maximum Principle // 强最大值原理

#theorem(name: "Strong Maximum Principle for the Heat Equation")[
  Let $Omega$ be connected and let $u in C^2 (Omega_T) inter C (overline(Omega_T))$ be a subsolution of the heat equation. If $u$ attains its maximum at a point $(bold(x)_0, t_0) in Omega_T$ (i.e. with $t_0 > 0$), then $u$ is constant on $overline(Omega) times [0, t_0]$. In particular, a non-constant solution of the heat equation attains its maximum only on the parabolic boundary.
] <thm:parabolic-strong-maximum>

#proof[
  (Sketch.)
  The proof propagates the maximum backward in time using the positivity of the heat kernel.
  If $u (x_0, t_0) = M$ is the maximum, then for $0 < s < t_0$ the mean value formula for the heat equation gives
  $
    u (x_0, t_0) = integral_(bb(R)^n) E_alpha (y, s) u (x_0 - y, t_0 - s) dif y
  $
  (on the whole space; for bounded domains, boundary terms enter with the correct sign for subsolutions).
  Since $E_alpha (y, s) > 0$, $integral E_alpha dif y = 1$, and $u <= M$, the average can equal $M$ only if $u (dot, t_0 - s) = M$ a.e., hence everywhere by continuity.
  Iterating backward in $t$ and spreading in space by connectedness yields $u = M$ on $overline(Omega) times [0, t_0]$.
]

=== Comparison Principle and Positivity // 比较原理与正性

The maximum principle concerns one function; applied to a difference of two, it becomes a comparison.

#theorem(name: "Comparison Principle")[
  Let $u, v in C^2 (Omega_T) inter C (overline(Omega_T))$ satisfy $u <= v$ on $Gamma_T$.
  If $u$ is a subsolution and $v$ is a supersolution of the heat equation, then $u <= v$ in $Omega_T$.
  More generally, the same conclusion holds whenever $(u - v)_t - alpha Delta (u - v) <= 0$ in $Omega_T$.
] <thm:comparison-principle>

#proof[
  Apply #link(<thm:parabolic-weak-maximum>)[*Weak Maximum Principle*] to $w = u - v$: the hypotheses give $w_t - alpha Delta w <= 0$ in $Omega_T$ and $w <= 0$ on $Gamma_T$, hence $w <= 0$ everywhere in $Omega_T$.
]

Two consequences are used throughout the theory of parabolic equations.
The first is *positivity preservation*: a supersolution that is non-negative on the parabolic boundary is non-negative inside, by the minimum version of #link(<thm:parabolic-weak-maximum>)[the weak maximum principle].
The second is uniqueness and stability on bounded domains, obtained by applying the comparison principle to differences of solutions — no energy argument is needed, only the geometry of $Gamma_T$.

=== Uniqueness and Stability // 唯一性与稳定性

#corollary(name: "Uniqueness of Bounded Solutions of the Cauchy Problem")[
  Let $u, v in C^2 (bb(R)^n times (0, oo)) inter C (bb(R)^n times [0, oo))$ be bounded solutions of the Cauchy problem with the same initial datum. Then $u = v$; in particular, the solution of #link(<thm:cauchy-heat>)[*The Convolution Formula*] is the unique bounded solution.
] <cor:cauchy-heat-uniqueness>

#proof[
  The difference $w = u - v$ is bounded, say $abs(w) <= 2 M$, and solves the heat equation with $w (dot, 0) = 0$.
  Fix $(bold(y), T)$ and $epsilon > 0$.
  By continuity at $t = 0$, there is $delta > 0$ with $abs(w (bold(x), t)) < epsilon$ for $0 <= t < delta$ on every bounded set.
  Fix $R$ so large that on the cylinder $Q = {abs(bold(x) - bold(y)) < R} times (delta, T)$ the Gaussian barrier
  $
    Psi (bold(x), t) = 2 M (1 - exp(-(abs(bold(x) - bold(y))^2)/(4 alpha (T - t)))) + epsilon
  $
  dominates $abs(w)$ on the parabolic boundary of $Q$ (at $t = delta$ this holds for $R$ large since $Psi (bold(x), delta) -> 2 M + epsilon$ as $R -> oo$; on the lateral side $Psi -> 2 M + epsilon$ as $t -> T^-$).
  A direct computation gives $Psi_t - alpha Delta Psi <= 0$, so by #link(<thm:parabolic-weak-maximum>)[the weak maximum principle] $abs(w) <= Psi$ in $Q$; at the point $(bold(y), T)$, $Psi = epsilon$, hence $abs(w (bold(y), T)) <= epsilon$.
  Letting $epsilon -> 0$ gives $w (bold(y), T) = 0$, and $(bold(y), T)$ is arbitrary.
]

#corollary(name: "Stability of the Cauchy Problem with Respect to the Initial Datum")[
  Let $phi, tilde(phi) in C_b (bb(R)^n)$ and let $u, tilde(u)$ be the corresponding bounded solutions of the Cauchy problem. Then for every $t > 0$,
  #eq[$ ||u (dot, t) - tilde(u) (dot, t)||_oo <= ||phi - tilde(phi)||_oo. $] <eq:heat-stability>
] <cor:heat-stability>

#proof[
  Both solutions are given by #link(<thm:cauchy-heat>)[the convolution formula] with $f = 0$, so $u (dot, t) - tilde(u) (dot, t) = E_alpha (dot, t) * (phi - tilde(phi))$.
  Since $||E_alpha (dot, t)||_(L^1) = 1$ by (ii) of #link(<prop:heat-kernel-properties>)[*Heat Kernel*], Young's inequality gives #link(<eq:heat-stability>)[the bound].
]

#corollary(name: "Uniqueness of the Initial-Boundary Value Problem")[
  Let $u, v in C^2 (Omega_T) inter C (overline(Omega_T))$ solve the heat equation with the same source and the same initial datum, and with homogeneous Dirichlet boundary conditions. Then $u = v$.
] <cor:heat-ibvp-uniqueness>

#proof[
  The difference $w = u - v$ solves the homogeneous heat equation in $Omega_T$ and vanishes on $Gamma_T$: on the bottom by the equal initial data, and on the lateral side by the boundary condition.
  By #link(<thm:parabolic-weak-maximum>)[the weak maximum principle] applied to $w$ and to $-w$, $w <= 0$ and $-w <= 0$ in $Omega_T$, hence $w = 0$.
]

#corollary(name: "Stability of the Initial-Boundary Value Problem")[
  Let $u, tilde(u) in C^2 (Omega_T) inter C (overline(Omega_T))$ solve the heat equation with the same source and homogeneous Dirichlet boundary conditions, with initial data $phi$ and $tilde(phi)$. Then for every $t in [0, T]$,
  #eq[$ ||u (dot, t) - tilde(u) (dot, t)||_oo <= ||phi - tilde(phi)||_oo. $] <eq:heat-ibvp-stability>
] <cor:heat-ibvp-stability>

#proof[
  Let $M = ||phi - tilde(phi)||_oo$ and $w = u - tilde(u)$.
  Then $w$ solves the homogeneous heat equation, vanishes on $partial Omega times (0, T]$, and satisfies $abs(w (dot, 0)) <= M$ on $Omega$.
  Applying #link(<thm:parabolic-weak-maximum>)[the weak maximum principle] to $w$ and to $-w$ gives $w <= M$ and $-w <= M$ in $Omega_T$, which is #link(<eq:heat-ibvp-stability>)[the estimate].
]

The corollaries are the parabolic counterpart of the energy inequality of the wave equation: there stability is measured in the energy norm, which involves one derivative of the data, whereas here the flow is a contraction in the sup-norm and loses no derivative at all on bounded domains as well as on $bb(R)^n$.
That gain is exactly the regularization of *Regularization*, seen from the point of view of well-posedness.

== The Inhomogeneous Equation: Duhamel's Principle // 非齐次方程：Duhamel 原理

=== Duhamel's Formula // Duhamel 公式

Consider the inhomogeneous Cauchy problem
$
  cases(
    u_t - alpha Delta u = f (bold(x), t) quad "in" quad bb(R)^n times (0, oo),
    u (bold(x), 0) = 0 quad "on" quad bb(R)^n.
  )
$
The equation may be read as a continuous family of instantaneous sources: at each time $s$ the source $f (dot, s)$ is injected into the medium, and from that instant on it evolves by the homogeneous flow.

Let $S (t)$ be the solution operator of the homogeneous Cauchy problem with datum $phi$:
$
  S (t) phi = w (dot, t), quad "where" quad
  cases(
    w_t = alpha Delta w,
    w (dot, 0) = phi.
  )
$
On $bb(R)^n$ this operator is convolution with the heat kernel, $S (t) phi = E_alpha (dot, t) * phi$ (#link(<thm:cauchy-heat>)[the convolution formula]).
By #link(<lem:heat-kernel-semigroup>)[the semigroup law of the kernel], the homogeneous solution started at time $s$ from a datum $h$ is $S (t - s) h$, so superposing the injections gives
#eq[$
  u (dot, t) = integral_0^t S (t - s) f (dot, s) dif s,
$] <eq:heat-duhamel-operator>
where $f (dot, s)$ denotes the function $bold(y) -> f (bold(y), s)$ of the spatial variable.
Pointwise, this reads
#eq[$
  u (bold(x), t) = integral_0^t integral_(bb(R)^n) E_alpha (bold(x) - bold(y), t - s) f (bold(y), s) dif bold(y) dif s.
$] <eq:heat-duhamel>

#theorem(name: "Duhamel's Principle for the Heat Equation")[
  Let $f in C_c^oo (bb(R)^n times (0, oo))$.
  Then the function defined by #link(<eq:heat-duhamel-operator>)[the operator formula] — equivalently by #link(<eq:heat-duhamel>)[the convolution above] — is $C^oo$ on $bb(R)^n times (0, oo)$, satisfies $u_t - alpha Delta u = f$ there, and $u (dot, 0) = 0$.
] <thm:heat-duhamel>

#proof[
  *Step 1: Differentiation in $t$.*
  The integrand is smooth for $s < t$, so differentiating under the integral is legitimate.
  The upper limit contributes the boundary term
  $
    integral E_alpha (bold(x) - bold(y), 0) f (bold(y), t) dif bold(y) = f (bold(x), t),
  $
  since $E_alpha (dot, 0) = delta$.
  Hence
  $
    u_t (bold(x), t) = f (bold(x), t) + integral_0^t integral_(bb(R)^n) (partial_t E_alpha) (bold(x) - bold(y), t - s) f (bold(y), s) dif bold(y) dif s.
  $

  *Step 2: Comparison with the Laplacian.*
  Differentiating in $x$ is unproblematic because $E_alpha (dot, t - s)$ is smooth for $s < t$, and $partial_t E_alpha = alpha Delta E_alpha$ on that range by (iii) of #link(<prop:heat-kernel-properties>)[*Heat Kernel*].
  Therefore
  $
    alpha Delta u (bold(x), t) = integral_0^t integral_(bb(R)^n) alpha Delta E_alpha (bold(x) - bold(y), t - s) f (bold(y), s) dif bold(y) dif s = integral_0^t integral_(bb(R)^n) (partial_t E_alpha) (t - s, bold(x) - bold(y)) f (bold(y), s) dif bold(y) dif s.
  $
  Subtracting the two identities gives $u_t - alpha Delta u = f$.

  *Step 3: Initial condition.*
  As $t -> 0^+$ the domain of integration in $s$ shrinks to a point and the integral tends to $0$, so $u (dot, t) -> 0$ locally uniformly.
]

#example(name: "Constant Source")[
  For $f equiv 1$ on $bb(R)^n$, #link(<eq:heat-duhamel>)[the formula] gives
  $
    u (bold(x), t) = integral_0^t integral_(bb(R)^n) E_alpha (bold(x) - bold(y), t - s) dif bold(y) dif s = integral_0^t 1 dif s = t,
  $
  because the kernel has unit mass (ii) of #link(<prop:heat-kernel-properties>)[*Heat Kernel*].
  Indeed $u = t$ solves $u_t = 1$ with $u (dot, 0) = 0$.
] <ex:heat-constant-source>

#example(name: "A Forced Oscillation")[
  Solve
  $
    u_t = alpha u_(x x) + t sin x, quad x in bb(R), quad t > 0, quad u (x, 0) = cos x,
  $
  where $alpha > 0$ is the diffusivity (the coefficient written $a^2$ in the formulation of the problem).
] <ex:heat-forced-oscillation>

#solution(name: "forced oscillation")[
  Superposition splits the problem into the homogeneous problem with datum $cos x$ and the inhomogeneous problem with zero datum, and each of the two is reduced to a single Gaussian integral.

  *Step 1: The Gaussian integral.*
  For every $t > 0$ and every real $xi$,
  $
    integral_(-oo)^oo E_alpha (z, t) e^("i" xi z) dif z = e^(-alpha xi^2 t).
  $
  For $xi = 1$ this is the standard Fourier integral: with $a = 1/(4 alpha t)$,
  $
    integral_(-oo)^oo e^(-a z^2 + "i"z) dif z = sqrt(pi/a) e^(-1/(4 a)) = sqrt(4 pi alpha t) e^(-alpha t),
  $
  and multiplying by the normalizing factor $(4 pi alpha t)^(-1/2)$ gives the claim.
  Taking real and imaginary parts at $xi = 1$,
  $
    integral_(-oo)^oo E_alpha (z, t) cos z dif z = e^(-alpha t), quad integral_(-oo)^oo E_alpha (z, t) sin z dif z = 0.
  $

  *Step 2: The homogeneous part.*
  With $phi = cos$, #link(<eq:heat-cauchy>)[the convolution formula] gives, after the change of variable $z = x - y$ and the addition formula $cos (x - z) = cos x cos z + sin x sin z$,
  $
    u_1 (x, t) = integral_(-oo)^oo E_alpha (z, t) cos (x - z) dif z = e^(-alpha t) cos x.
  $
  The datum is an eigenfunction of $partial_x^2$, so the convolution does nothing but multiply it by the damping factor — the Gaussian integral is the only computation required.

  *Step 3: Duhamel.*
  The source is $f (x, s) = s sin x$.
  By #link(<eq:heat-duhamel>)[Duhamel's formula],
  $
    u_2 (x, t) = integral_0^t integral_(-oo)^oo E_alpha (x - y, t - s) s sin y dif y dif s,
  $
  and the inner integral is $s e^(-alpha (t - s)) sin x$ by Step 1 applied at time $t - s$.
  Integrating in $s$,
  $
    integral_0^t s e^(-alpha (t - s)) dif s = e^(-alpha t) integral_0^t s e^(alpha s) dif s = t/alpha - (1 - e^(-alpha t))/alpha^2,
  $
  where the primitive follows from integrating by parts once.

  *Step 4: The sum.*
  Adding the two contributions,
  $
    u (x, t) = e^(-alpha t) cos x + (t/alpha - (1 - e^(-alpha t))/alpha^2) sin x.
  $
  One checks directly that $u_t - alpha u_(x x) = t sin x$ and $u (x, 0) = cos x$: the two terms containing $e^(-alpha t)$ cancel in the first identity, and the brackets in the second vanish at $t = 0$.
]

#note[
  The reduction is not an accident of this problem: $cos x$ and $sin x$ are eigenfunctions of the Dirichlet-type operator $partial_x^2$ on the whole line, with eigenvalue $-1$.
  In that basis the equation becomes the scalar ODE $c' = -alpha c + t$, whose solution is precisely the factor multiplying $sin x$; the Gaussian integral is what makes the eigenbasis visible without introducing the Fourier transform.
  Note also that the source grows linearly in $t$, so the solution does not settle to a steady state: the forced part grows like $t sin x / alpha$, while the free part decays at rate $alpha$.
]

=== The Semigroup Form // 半群形式

The operator $S (t)$ introduced above is a one-parameter semigroup: $S (t + s) = S (t) S (s)$ and $S (0) = I$.
On $bb(R)^n$ it is convolution with the heat kernel, $S (t) phi = E_alpha (dot, t) * phi$.
The abstract form of #link(<eq:heat-duhamel-operator>)[Duhamel's formula] is the one that survives on a bounded domain, where no explicit kernel is available.

There $S (t) = e^(alpha t A)$ is the semigroup generated by the Dirichlet Laplacian, and #link(<eq:heat-duhamel-operator>)[the formula] is the variation-of-constants formula for the infinite-dimensional ODE $u' = alpha A u + f$.
This is the content of #link(<thm:heat-semigroup>)[*Semigroup Framework*], where the existence theory for the initial-boundary value problems is built on it.

#note[
  The heat and wave versions of Duhamel's principle differ only in the kernel, but that difference is qualitative.
  The wave kernel vanishes for $t - s < abs(x - y)$, so a source acts at the retarded time and only inside the light cone: the superposition is local in space and time (*Duhamel's Principle* of *Derivation of the Wave Equation and the Cauchy Problem*).
  The heat kernel is positive everywhere, so a source released at time $s$ is felt at every point immediately, which is the analytic origin of infinite propagation speed (*Infinite Propagation Speed*).
]

== Initial-Boundary Value Problems // 初边值问题

On a bounded domain the heat kernel of the whole space is no longer available: the flow is confined by the boundary, and no closed formula survives.
The substitute is the eigenfunction expansion, the same device that solves the wave equation on an interval, and the two constructions are formally identical — only the time factor differs.

=== The Eigenfunction Expansion // 本征展开

Let $Omega subset bb(R)^n$ be bounded with smooth boundary, and let $(lambda_k, w_k)_(k >= 1)$ be the eigenpairs of the Dirichlet Laplacian,
$
  -Delta w_k = lambda_k w_k quad "in" Omega, quad w_k = 0 quad "on" partial Omega,
$
with $0 < lambda_1 <= lambda_2 <= dots$ and ${w_k}$ an orthonormal basis of $L^2 (Omega)$.
The Neumann problem replaces the boundary condition by $(partial w_k)/(partial nu) = 0$ and has $lambda_1 = 0$, with $w_1$ constant.
The existence of such a basis, and the growth $lambda_k -> oo$, is the content of *Sturm--Liouville Theory*.

Each eigenfunction is an exact solution of the heat equation with the correct boundary data, since $-Delta w_k = lambda_k w_k$ turns the evolution into the scalar ODE $c'_k = -alpha lambda_k c_k$ for the coefficient.
Superposing and choosing the coefficients to match the initial datum gives the solution.

#theorem(name: "Solution of the Dirichlet Problem by Eigenfunction Expansion")[
  Let $phi in L^2 (Omega)$ and $a_k = (phi, w_k)$. Then
  #eq[$ u (bold(x), t) = sum_(k=1)^oo a_k e^(-alpha lambda_k t) w_k (bold(x)) $] <eq:heat-eigen-expansion>
  converges in $L^2 (Omega)$, uniformly in $t >= 0$, and defines the solution of the Dirichlet problem with $f = 0$ and datum $phi$.
] <thm:heat-eigen-expansion>

#proof[
  *Step 1: Each term solves.* For fixed $k$, $u_k = a_k e^(-alpha lambda_k t) w_k$ satisfies $partial_t u_k = -alpha lambda_k a_k e^(-alpha lambda_k t) w_k = a_k e^(-alpha lambda_k t) Delta w_k = alpha Delta u_k$, and $u_k = 0$ on $partial Omega$.

  *Step 2: Convergence.* By Parseval, $sum_k a_k^2 = ||phi||_(L^2)^2$, and $0 < e^(-alpha lambda_k t) <= 1$ for $t >= 0$; hence for $t >= 0$
  $
    ||u (dot, t)||_(L^2)^2 = sum_(k=1)^oo a_k^2 e^(-2 alpha lambda_k t) <= ||phi||_(L^2)^2,
  $
  and the series converges in $L^2$ uniformly in $t$, with $u in C ([0, oo); L^2 (Omega))$.

  *Step 3: The initial datum.* At $t = 0$ the series is the expansion of $phi$, so $u (dot, 0) = phi$.
]

Two remarks fix the status of the formula.
First, #link(<eq:heat-eigen-expansion>)[the expansion] is a solution in the $L^2$ sense; if $phi$ is smooth enough — for instance $phi in H_0^1 (Omega)$ with $Delta phi in L^2 (Omega)$ — the series converges uniformly and termwise differentiation is legitimate, so $u$ is a classical solution.
Second, the formula exhibits the structure of the flow in the clearest possible way: the eigenfunctions are frozen profiles, and each decays at its own rate $e^(-alpha lambda_k t)$.

=== Heat Conduction in a Rod // 细杆热传导

On an interval the eigenpairs are known explicitly, and #link(<eq:heat-eigen-expansion>)[the expansion] becomes a Fourier series.

For $Omega = (0, L)$ with Dirichlet data, $lambda_k = (k pi / L)^2$ and $w_k (x) = sqrt(2/L) sin(k pi x / L)$, so the solution with datum $phi$ is
$
  u (x, t) = sum_(k=1)^oo b_k e^(-alpha (k pi / L)^2 t) sin((k pi x)/L), quad b_k = 2/L integral_0^L phi (y) sin((k pi y)/L) dif y.
$
The coefficients $b_k$ are the sine coefficients of $phi$; no new computation is required beyond the Fourier expansion itself.

#example(name: "Cooling of a Rod with a Parabolic Profile")[
  Consider the rod $Omega = (0, 1)$ with Dirichlet ends and initial temperature $phi (x) = x (1 - x)$.
  Compute the temperature at later times and describe the profile.
] <ex:heat-rod-cooling>

#solution(name: "parabolic profile")[
  Take $L = 1$ and $phi (x) = x (1 - x)$, which vanishes at both ends and peaks at $x = 1/2$ with value $1/4$. The sine coefficients are
  $
    b_k = 2 integral_0^1 x (1 - x) sin(k pi x) dif x = 4/(k^3 pi^3) (1 - (-1)^k),
  $
  so $b_k = 8/(k^3 pi^3)$ for odd $k$ and $b_k = 0$ for even $k$; the vanishing of the even coefficients reflects the symmetry of $phi$ about the midpoint. Hence
  $
    u (x, t) = 8/pi^3 sum_(k "odd") 1/k^3 e^(-alpha (k pi)^2 t) sin(k pi x).
  $
  Since the rates grow like $k^2$, each odd mode is damped faster than the previous one by the factor $((k + 2)/k)^2$, so the first mode already dominates for $t > 1/pi^2$: the profile very quickly becomes a single sine arch, with amplitude $8 e^(-alpha pi^2 t)/pi^3$.
]

The example separates the two time scales that every parabolic problem exhibits.
The *transient* is governed by the gap $alpha (lambda_2 - lambda_1)$: the rates grow like $k^2$, so each odd mode decays faster than its predecessor by the factor $((k + 2)/k)^2$.
The *asymptotic* regime is governed by $lambda_1$ alone, and it is universal: whatever the datum, the profile converges to a multiple of the first eigenfunction.

=== Inhomogeneous Data and Sources // 非齐次边值与源项

Two devices reduce the general problem of #link(<eq:heat-problem>)[the initial-boundary value problem] to the homogeneous one solved above.

- *Non-zero boundary data.* If the boundary datum is independent of $t$, let $v$ be the harmonic function with those boundary values, whose existence is the content of *Representation Formulas* in *Green Functions and Representation*.
  Then $w = u - v$ satisfies the heat equation with homogeneous Dirichlet data and initial datum $phi - v$, to which the expansion applies.
- *A source term.* Expand $u$ and $f$ in the eigenbasis, $u = sum_k c_k (t) w_k$ and $f = sum_k f_k (t) w_k$ with $f_k = (f (dot, t), w_k)$.
  Each coefficient then solves a scalar ODE, $c'_k + alpha lambda_k c_k = f_k$, whose solution with $c_k (0) = a_k$ is
  $
    c_k (t) = a_k e^(-alpha lambda_k t) + integral_0^t e^(-alpha lambda_k (t - s)) f_k (s) dif s.
  $

The second formula is #link(<eq:heat-duhamel>)[Duhamel's formula] projected onto a single eigenmode: the source is superposed in time, and the kernel of the projection is the exponential $e^(-alpha lambda_k (t - s))$ rather than the Gaussian.

=== Decay to the Steady State // 稳态的趋近

The expansion also gives the sharp asymptotics of the flow, because the rates $lambda_k$ are ordered.

#theorem(name: "Spectral Asymptotics of the Dirichlet Flow")[
  Let $(lambda_k, w_k)$ be the Dirichlet eigenpairs, $phi in L^2 (Omega)$ and $a_k = (phi, w_k)$, and let $u$ be the solution of #link(<thm:heat-eigen-expansion>)[the expansion]. Then for $t >= 0$
  #eq[$
    ||u (dot, t) - a_1 e^(-alpha lambda_1 t) w_1||_(L^2) <= e^(-alpha lambda_2 t) ||phi||_(L^2).
  $] <eq:heat-spectral-gap>
  In particular $||u (dot, t)||_(L^2) <= e^(-alpha lambda_1 t) ||phi||_(L^2)$, and the normalized profile $u (dot, t)/e^(-alpha lambda_1 t)$ converges to $a_1 w_1$ in $L^2 (Omega)$ as $t -> oo$.
] <thm:heat-spectral-gap>

#proof[
  Subtract the first term in #link(<eq:heat-eigen-expansion>)[the expansion]: the remainder is $sum_(k >= 2) a_k e^(-alpha lambda_k t) w_k$, and since $alpha lambda_k >= alpha lambda_2$ for $k >= 2$,
  $
    ||sum_(k >= 2) a_k e^(-alpha lambda_k t) w_k||_(L^2)^2 = sum_(k >= 2) a_k^2 e^(-2 alpha lambda_k t) <= e^(-2 alpha lambda_2 t) sum_(k >= 2) a_k^2 <= e^(-2 alpha lambda_2 t) ||phi||_(L^2)^2.
  $
  The bound on $||u (dot, t)||$ follows by the same argument with $alpha lambda_k >= alpha lambda_1$ for all $k$, and the convergence of the normalized profile from the same estimate divided by $e^(-2 alpha lambda_1 t)$, which gives $||u (dot, t)/e^(-alpha lambda_1 t) - a_1 w_1|| <= e^(-alpha (lambda_2 - lambda_1) t) ||phi||$.
]

The consequence for the initial-boundary value problem with time-independent data is the *parabolic-to-elliptic* principle already announced in *The Equation in $n$ Dimensions and the Steady State*.
If $v$ is the steady state — the harmonic function with the prescribed boundary values, and a solution of $-Delta v = f$ when $f$ is time-independent — then $w = u - v$ solves the homogeneous problem and
$
  ||u (dot, t) - v||_(L^2) <= e^(-alpha lambda_1 t) ||phi - v||_(L^2).
$
The evolution problem thus forgets its initial datum at an exponential rate, and its long-time limit is the solution of an elliptic problem: the arrow of time leads from the parabolic to the elliptic world.

#note[
  The decay can also be proved without any eigenfunction expansion, from the energy identity and Poincaré's inequality; that route is taken in *Long-Time Behavior* of *Linear Parabolic Boundary Value Problems*, where the same rate appears as $alpha lambda_1$, with $lambda_1$ the first eigenvalue of $-Delta$ on a general domain.
  The spectral route above is sharper — it keeps the profile, not only the norm — but it presumes the Hilbertian eigenbasis.
]

== Energy Estimates and Smoothing Effect // 能量估计与平滑效应

The maximum principle gives qualitative information — order, positivity, uniqueness — from the geometry of the parabolic boundary.
The energy identity gives quantitative information of a different kind: it identifies the exact rate at which the $L^2$ norm decreases and shows that no derivative of the datum is needed to bound the solution.

=== Energy Dissipation // 能量耗散

#proposition(name: "Energy Dissipation")[
  Let $u$ be a smooth solution of the heat equation on $Omega times (0, oo)$ with either $u = 0$ on $partial Omega$ (Dirichlet) or $(partial u)/(partial nu) = 0$ on $partial Omega$ (Neumann). Then
  $
    1/2 (dif)/(dif t) integral_Omega abs(u)^2 dif x = -alpha integral_Omega abs(nabla u)^2 dif x.
  $
  In particular the $L^2$ energy is non-increasing in time.
] <prop:energy-dissipation>

#proof[
  Differentiating under the integral, using the equation, and integrating by parts:
  $
    1/2 (dif)/(dif t) integral_Omega abs(u)^2 dif x = integral_Omega u (partial u)/(partial t) dif x = alpha integral_Omega u Delta u dif x = -alpha integral_Omega abs(nabla u)^2 dif x + alpha integral_(partial Omega) u (partial u)/(partial nu) dif S.
  $
  The boundary term vanishes for both Dirichlet and Neumann data.
]

=== Smoothing Estimates // 平滑估计

The derivatives of the solution are controlled by the datum, with a cost that depends only on the time elapsed and never on the regularity of $phi$.

#theorem(name: "Smoothing Estimates in $L^2$")[
  Let $phi in L^2 (bb(R)^n)$ and $u = E_alpha * phi$ the solution of the Cauchy problem. Then for every multi-index $gamma$ and every $t > 0$,
  #eq[$
    ||partial^gamma u (dot, t)||_(L^2) <= C_(n, gamma) (alpha t)^(-abs(gamma)/2) ||phi||_(L^2).
  $] <eq:heat-smoothing-l2>
] <thm:smoothing-estimates>

#proof[
  By the scaling of the Gaussian, $partial^gamma E_alpha (bold(x), t) = (alpha t)^(-(n + abs(gamma))/2) (partial^gamma E_alpha) (bold(x) / sqrt(alpha t), 1)$, hence $||partial^gamma E_alpha (dot, t)||_(L^1) = C (alpha t)^(-abs(gamma)/2)$. Young's inequality for convolutions then gives #link(<eq:heat-smoothing-l2>)[the estimate].
]

Each derivative therefore costs the factor $(alpha t)^(-abs(gamma)/2)$, which diverges only as $t -> 0^+$: the loss of regularity is confined to the initial instant, and for every $t > 0$ the solution is as smooth as the kernel.

A companion estimate replaces the $L^2$ data by an $L^1$ datum and the $L^2$ norm by the sup-norm; it is the elementary bound used for the nonlinear problems of *Nonlinear Parabolic Equations*.

#proposition(name: "Sup-Norm Smoothing Bound")[
  Let $phi in L^1 (bb(R)^n)$ and $u = E_alpha * phi$. Then for every $t > 0$,
  #eq[$ ||u (dot, t)||_oo <= (4 pi alpha t)^(-n/2) ||phi||_(L^1). $] <eq:heat-smoothing-linfty>
] <prop:heat-linfty-bound>

#proof[
  This is the Young bound $||E_alpha (dot, t) * phi||_oo <= ||E_alpha (dot, t)||_oo ||phi||_(L^1)$, together with $||E_alpha (dot, t)||_oo = (4 pi alpha t)^(-n/2)$.
]

The two estimates display the two faces of the smoothing effect: #link(<eq:heat-smoothing-l2>)[the first] creates derivatives at a fixed integrability level, #link(<eq:heat-smoothing-linfty>)[the second] buys integrability — an $L^1$ datum becomes bounded immediately.
Both blow up as $t -> 0^+$, and that divergence is not an artefact of the proof: it is the quantitative form of the irreversibility discussed in *Irreversibility and the Arrow of Time*.

== Qualitative Theory: Infinite Speed and Irreversibility // 定性理论：无穷传播速度与不可逆性

=== Infinite Propagation Speed // 无穷传播速度

The convolution formula forces a conclusion that no energy argument could give: the solution at any positive time depends on the datum everywhere.

#theorem(name: "Infinite Speed of Propagation")[
  Let $phi in C_c (bb(R)^n)$ with $phi >= 0$ and $phi != 0$, and let $u = E_alpha * phi$ be the solution of the Cauchy problem. Then
  $
    u (bold(x), t) > 0 quad "for every" quad bold(x) in bb(R)^n quad "and every" quad t > 0.
  $
] <thm:heat-infinite-speed>

#proof[
  For $t > 0$ the kernel $E_alpha (dot, t)$ is strictly positive on all of $bb(R)^n$ by (i) of #link(<prop:heat-kernel-properties>)[*Heat Kernel*], and $phi$ is non-negative and not identically zero, so the integrand in $u (bold(x), t) = integral E_alpha (bold(x) - bold(y), t) phi (bold(y)) dif bold(y)$ is non-negative and positive on a set of positive measure.
  The integral is therefore strictly positive.
]

The support of the datum is lost at the first instant.
If $phi$ is supported in a ball of radius $R$, then for every $t > 0$ the solution is positive on the whole space, however small $t$ is.
This is the exact negation of finite propagation speed, where the value at $(x, t)$ depends only on the datum in $B (x, a t)$ and vanishes identically outside the cone (*Finite Propagation Speed and Dispersive Decay*).

#note[
  #figure(
    image("./img/wave-vs-heat.svg", width: 100%),
    caption: [The same compactly supported datum, evolved by the two equations. (a) Wave equation $u_(t t) = u_(x x)$: at time $t$ the support is exactly the interval $[x_0 - t, x_0 + t]$, and the signal is transported without being smoothed. (b) Heat equation $u_t = u_(x x)$: at every $t > 0$ the solution is strictly positive on the whole line, with Gaussian tails, and the profile is analytic.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:wave-vs-heat>
]

=== Irreversibility and the Arrow of Time // 不可逆性与时间箭头

Forward in time the heat equation is the most regularizing equation of the three model equations; backward in time it is not even well posed.

The obstruction is already quantitative in #link(<prop:heat-linfty-bound>)[the sup-norm bound]: solving backward from time $T$ to time $t < T$ would require inverting the factor $(4 pi alpha (T - t))^(-n/2)$, which is unbounded as $t -> T^-$.
The qualitative statement is in #link(<ex:backward-heat-ill-posed>)[*Well-Posedness*]: the backward problem has no bounded solution for general data, and small perturbations of the final datum produce arbitrarily large perturbations of the initial one.

There is a structural way to say the same thing.
The solution operator $S (t)$ is defined for $t >= 0$ only, and the family is a semigroup, not a group: the inverse $S (t)^(-1)$ is unbounded wherever it is defined (*Semigroup Framework*).
The wave equation, by contrast, is reversible — its flow is a group, and the energy identity holds in both directions of time (*Energy Inequality, Uniqueness and Stability*).

#caution[
  Irreversibility is a property of the *equation*, not of the numerical scheme used to solve it.
  A stable backward reconstruction is possible only with additional a priori information on the datum — for instance a bound on its norm or its support — and such a reconstruction is a regularization problem, not a solution of the backward equation.
]

=== The Three Model Equations Compared // 三大模型方程的对照

The three model equations of this Part are distinguished by a single structural choice — the order in time and the sign of the spatial operator — and everything else follows from it.

#tex-table(
  ("", [*Wave* $u_(t t) = Delta u$], [*Heat* $u_t = alpha Delta u$], [*Laplace* $-Delta u = 0$]),
  ([Order in $t$], [second], [first], [none]),
  ([Data required], [initial position and velocity], [initial datum only], [boundary data only]),
  ([Propagation], [finite speed $a$], [infinite speed], [infinite speed, all directions]),
  ([Regularity], [no gain], [instant smoothing], [analytic]),
  ([Reversibility], [reversible (group)], [irreversible (semigroup)], [static]),
  ([Energy], [conserved], [dissipated], [stationary]),
  ([Spectrum], [$plus.minus "i"a abs(xi)$], [$-abs(xi)^2$], [no time evolution]),
) <tab:three-models>

The table is not a mnemonic but a summary of the three chapters.
Each row was proved in the corresponding chapter: the finite speed and the absence of smoothing in *Finite Propagation Speed and Dispersive Decay*, the infinite speed in *Infinite Propagation Speed*, the smoothing and the dissipation in *Energy Estimates and Smoothing Effect*, and the rigidity of the harmonic functions in *Mean Value Property*.

With the three model equations in place, the stage is set for the general theory.
The next Part supplies the language — distributions, convolution and Sobolev spaces — in which the weak formulations of the elliptic, parabolic and hyperbolic problems are stated, and the three chapters that follow it revisit these equations at a higher level of generality.

= Laplace's Equation and Harmonic Functions // 拉普拉斯方程与调和函数

The Laplace equation is the prototypical elliptic equation, and it closes the sequence of the three model equations.
The wave equation propagates, the heat equation diffuses, and the Laplace equation describes the equilibrium with which the two evolution problems are compatible; its solutions — the *harmonic functions* — form the smoothest and most rigid class of functions in analysis.

Two properties organise the chapter.

- *Rigidity.* A harmonic function is over-determined by classical standards: it is $C^oo$ as soon as it is $C^2$, its derivatives are controlled by its supremum, it cannot have an interior extremum, and a single one-sided bound on $bb(R)^n$ forces it to be constant.
- *Well-posedness.* The Dirichlet and the Neumann problems admit at most one solution, and that solution depends continuously on the data.
  Both facts follow from a single maximum principle, with no existence theory.

Three tools carry the proofs, and they are presented in the order of increasing strength.

1. The *mean value property* (*Mean Value Property*) turns harmonicity into an identity for averages, and the identity is strong enough to be inverted: averaging implies harmonicity.
2. The *maximum principle* (*Maximum and Minimum Principles*) turns the sign of $Delta u$ into a comparison between interior and boundary values, and its boundary form — Hopf's lemma — controls the normal derivative.
3. *Green's identities* (*Green's Identities and the Dirichlet Problem on a Ball*) turn the equation into an integral representation; the Poisson kernel of a ball then gives the only existence theorem proved here.

Existence in general domains is a weak (Sobolev) statement and belongs to *Boundary Value Problems for Elliptic Equations*; the Green function of a general domain belongs to *Green Functions and Representation*.
This chapter supplies what both use: uniqueness, stability, and the pointwise estimates.

== Laplace's and Poisson's Equations // 拉普拉斯方程与泊松方程

#definition(name: "Laplace and Poisson Equations")[
  Let $Omega subset bb(R)^n$ be an open set. The *Laplace equation* is
  $
    -Delta u = 0 quad "in" quad Omega,
  $
  and the *Poisson equation* with source $f: Omega -> bb(R)$ is
  $
    -Delta u = f quad "in" quad Omega,
  $
  where $u: Omega -> bb(R)$ is the unknown function.
] <def:laplace-equation>

#definition(name: "Harmonic Functions")[
  A $C^2$ function $u$ satisfying the Laplace equation $-Delta u = 0$ on $Omega$ is called a *harmonic function* on $Omega$.
] <def:harmonic-function>

#note(title: "Physical origins")[
  The Laplacian measures the local deviation of $u$ from its mean, so $-Delta u = 0$ describes equilibrium configurations: the electrostatic potential in a charge-free region, the gravitational potential in empty space, and the steady-state temperature distribution. The Poisson equation $-Delta u = f$ incorporates sources (charge density, heat sources).

  Linearity and ellipticity. Both equations are linear with constant coefficients, so linear combinations of solutions are again solutions (#link(<def:pde-linearity-classification>)[*Classification of PDEs by Linearity*]). By *Classification of Second-Order PDEs*, $Delta$ is the canonical *elliptic* operator: its principal symbol $abs(xi)^2$ is positive definite, and no characteristic surfaces exist in $bb(R)^n$.
]

#proposition(name: "Invariance Properties of the Laplacian")[
  The Laplacian commutes with rigid motions: for $T_a (x) = x + a$ and any orthogonal matrix $Q$,
  $
    Delta (u compose T_a) = (Delta u) compose T_a, quad Delta (u compose Q) = (Delta u) compose Q.
  $
  Hence harmonicity is invariant under translations, rotations, and reflections. Moreover, $u$ is harmonic on $Omega$ if and only if $v (x) = u (lambda x)$ is harmonic on $lambda^(-1) Omega$ for every $lambda > 0$; indeed $Delta v = lambda^2 (Delta u) compose (x |-> lambda x)$.
] <prop:laplacian-invariance>

#proof[
  These are direct chain-rule computations. For example, if $v (x) = u (Q x)$, then $v_(x_i) = sum_j Q_(j i) u_(x_j) compose (Q dot)$ and, since $Q Q^"T" = I$,
  $
    Delta v = sum_i sum_(j, k) Q_(j i) Q_(k i) ((partial^2 u)/(partial x_j partial x_k)) compose (Q dot) = sum_j ((partial^2 u)/(partial x_j^2)) compose (Q dot) = (Delta u) compose (Q dot).
  $
]

The singular solutions used throughout the chapter are the radial ones.
They are the only radial harmonic functions that blow up at the origin, and every comparison argument below — at an isolated singularity, at infinity, or on the boundary of a ball — is built from them.

#lemma(name: "Radial Harmonic Functions")[
  Let $Omega = {x in bb(R)^n : a < abs(x) < b}$ be an annulus and let $v in C^2 (a, b)$.
  The function $u (x) = v (abs(x))$ is harmonic on $Omega$ if and only if
  $
    v (r) = cases(
      c_1 log r + c_2 quad & "if" n = 2,
      c_1 r^(2 - n) + c_2 quad & "if" n >= 3,
    )
  $
  for constants $c_1, c_2 in bb(R)$.
] <lem:radial-harmonic>

#proof[
  For a radial function the Laplacian reduces to
  $
    Delta u = v''(r) + (n - 1)/r v'(r) = 1 / r^(n - 1) (r^(n - 1) v'(r))',
  $
  so $u$ is harmonic exactly when $(r^(n - 1) v'(r))' = 0$, that is, when $v'(r) = c_1 r^(1 - n)$.
  One integration gives the two cases above.
]

#note(title: "Why the singular solutions matter")[
  For $n >= 3$ the function $abs(x)^(2 - n)$ is harmonic on $bb(R)^n backslash {0}$ and tends to $0$ at infinity; for $n = 2$ the function $log abs(x)$ is harmonic on $bb(R)^2 backslash {0}$ and grows without bound at infinity.
  Their normalised versions are the *fundamental solution* of the Laplacian, constructed as a distribution in #link(<ex:fund-laplace>)[*Fundamental Solutions*].
  Here they serve only as comparison functions: they determine the admissible behaviour of a harmonic function at an isolated singularity (*Further Properties of Harmonic Functions*) and at infinity (*The Dirichlet Problem*, *The Neumann Problem*), and they are the reason why the Poisson kernel of *Green's Identities and the Dirichlet Problem on a Ball* can be normalised.
]

== Mean Value Property // 平均值性质

The mean value property converts the differential equation into an identity for averages.
Its interest is that the identity can be inverted, so that harmonicity, smoothness and the size of the derivatives become three equivalent kinds of information:

- a harmonic function satisfies the identity,
- a function satisfying the identity is automatically harmonic and $C^oo$,
- and its derivatives are bounded by its supremum with an explicit constant.

The three statements below establish this circle; *Further Properties of Harmonic Functions* exploits it.

#theorem(name: "Mean Value Property")[
  Let $u in C^2 (Omega)$ be harmonic. Then for every $x in Omega$ and every $r > 0$ with $overline(B (x, r)) subset Omega$,
  $
    u (x) = 1 / (omega_n r^(n-1)) integral_(partial B (x, r)) u dif S = 1 / (abs(B (x, r))) integral_(B (x, r)) u dif y,
  $
  where $omega_n$ is the surface area of the unit sphere $S^(n-1) subset bb(R)^n$ and $abs(B (x, r)) = omega_n r^n / n$ is the volume of the ball.
] <thm:mean-value-property>

#proof[
  Define $phi: (0, R) -> bb(R)$ by the spherical average
  $
    phi (r) = 1 / (omega_n r^(n-1)) integral_(partial B (x, r)) u dif S = 1 / (omega_n) integral_(S^(n-1)) u (x + r z) dif S (z).
  $
  Differentiating under the integral and using the divergence theorem:
  $
    phi' (r) = 1 / (omega_n r^(n-1)) integral_(partial B (x, r)) (partial u)/(partial nu) dif S = 1 / (omega_n r^(n-1)) integral_(B (x, r)) Delta u dif y = 0,
  $
  since $u$ is harmonic. Hence $phi$ is constant, and $phi (r) = lim_(s -> 0^+) phi (s) = u (x)$ by continuity. Integrating the spherical averages over $0 < s < r$ gives the ball average:
  $
    integral_(B (x, r)) u dif y = integral_0^r integral_(partial B (x, s)) u dif S dif s = u (x) integral_0^r omega_n s^(n-1) dif s = u (x) (omega_n r^n)/n.
  $
]

#corollary(name: "Derivative Estimates")[
  Let $u$ be harmonic in $Omega$. For every multi-index $alpha$ and every $B (x, r) subset Omega$,
  $
    abs(D^alpha u (x)) <= C_(n, k) / r^k sup_(B (x, r)) abs(u), quad k = abs(alpha),
  $
  where $C_(n, k)$ depends only on $n$ and $k$. In particular, harmonic functions are $C^oo$, and the derivatives at $x$ are controlled by the supremum of $u$ on any ball around $x$.
] <cor:derivative-estimates>

#proof[
  For $k = 1$, differentiate the ball mean value property with respect to the center (legitimate by translation invariance: $integral_(B (x, r)) u dif y = integral_(B (0, r)) u (x + z) dif z$):
  $
    (partial u)/(partial x_i) (x) = 1 / (abs(B (x, r))) integral_(B (x, r)) (partial u)/(partial x_i) dif y = 1 / (abs(B (x, r))) integral_(partial B (x, r)) u nu_i dif S,
  $
  where the last step is the divergence theorem applied to the (harmonic) function $u_(x_i)$. Hence
  $
    abs(nabla u (x)) <= (n / r) sup_(partial B (x, r)) abs(u) <= (n / r) sup_(B (x, r)) abs(u).
  $
  Replacing $r$ by $r/2$ (so that the final ball lies inside $B (x, r)$) and applying the $k = 1$ estimate to the derivatives $partial^alpha u$, which are harmonic whenever $u$ is, gives the general case by induction on $k$.
]

#corollary(name: "Converse: Mean Value Property Implies Harmonicity")[
  Let $u in C (Omega)$ satisfy the (ball) mean value property: for every $x in Omega$ and every $r > 0$ with $overline(B (x, r)) subset Omega$,
  $
    u (x) = 1 / (abs(B (x, r))) integral_(B (x, r)) u dif y.
  $
  Then $u in C^oo (Omega)$ and $u$ is harmonic.
] <cor:mean-value-converse>

#proof[
  Let $rho_epsilon$ be the standard mollifier (#link(<def:mollifier>)[*Convolution and Approximation*]) and set $u_epsilon = u * rho_epsilon$ on $Omega_epsilon = {x in Omega : "dist"(x, partial Omega) > epsilon}$. Since mollification averages $u$ against a smooth kernel, the mean value property passes to $u_epsilon$: for $B (x, r) subset Omega_epsilon$,
  $
    u_epsilon (x) = 1 / (abs(B (x, r))) integral_(B (x, r)) u_epsilon dif y.
  $
  For fixed $x$, the spherical average of $u_epsilon$ over $partial B (x, r)$ is therefore constant in $r$, so its derivative vanishes; by the divergence theorem,
  $
    integral_(B (x, r)) Delta u_epsilon dif y = integral_(partial B (x, r)) (partial u_epsilon)/(partial nu) dif S = 0
  $
  for every $r$. Dividing by $abs(B (x, r)) = omega_n r^n / n$ and letting $r -> 0^+$, the continuity of $Delta u_epsilon$ gives $Delta u_epsilon (x) = 0$. Thus each $u_epsilon$ is harmonic on $Omega_epsilon$.

  Now $u_epsilon -> u$ locally uniformly on $Omega$ (*Convolution and Approximation*). By the derivative estimates above, $D^alpha u_epsilon$ converges locally uniformly to a continuous function, and $Delta u = lim_(epsilon -> 0) Delta u_epsilon = 0$. Hence $u in C^oo (Omega)$ and $u$ is harmonic.
]

Two consequences are recorded now because they are used repeatedly later.

The derivative estimates give the quantitative form of rigidity: all derivatives at a point are controlled by the supremum on one ball, so a family of harmonic functions that is locally bounded is locally equibounded in every derivative.
The converse is the reason why limits of harmonic functions are harmonic: the averaged identity survives locally uniform convergence, and the converse turns the surviving identity back into harmonicity.
That observation is the analytic core of Harnack's convergence theorem in *Further Properties of Harmonic Functions*.

== Maximum and Minimum Principles // 最大值与最小值原理

The maximum principle compares a function with its boundary values using only the sign of $Delta u$.
It needs no representation formula and no regularity beyond $C^2$, which is why it stays the primary tool of the classical theory: the uniqueness and the stability statements of *The Dirichlet Problem* are its corollaries.

#definition(name: "Subharmonic and Superharmonic Functions")[
  Let $u in C^2 (Omega)$.
  The function $u$ is *subharmonic* if $Delta u >= 0$ on $Omega$, and *superharmonic* if $Delta u <= 0$.
] <def:subharmonic-superharmonic>

#theorem(name: "Weak Maximum Principle")[
  Let $Omega$ be bounded and let $u in C^2 (Omega) inter C (overline(Omega))$ be subharmonic.
  Then
  $
    max_(overline(Omega)) u = max_(partial Omega) u.
  $
  If $u$ is superharmonic, then $min_(overline(Omega)) u = min_(partial Omega) u$.
] <thm:weak-maximum-principle>

#proof[
  First suppose $Delta u > 0$ strictly. If $u$ attained an interior maximum at $x_0 in Omega$, the second-derivative test gives $Delta u (x_0) = sum_i (partial^2 u)/(partial x_i^2) (x_0) <= 0$ (each second derivative at a maximum is non-positive), a contradiction. Hence the maximum is attained on the boundary. For the general case $Delta u >= 0$, apply the strict case to $u_epsilon (x) = u (x) + epsilon abs(x)^2$, for which $Delta u_epsilon = Delta u + 2 n epsilon > 0$, and let $epsilon -> 0^+$.
]

#theorem(name: "Strong Maximum Principle")[
  Let $Omega$ be connected and $u in C^2 (Omega) inter C (overline(Omega))$ be subharmonic ($Delta u >= 0$). If $u$ attains its maximum at an interior point of $Omega$, then $u$ is constant on $Omega$. Consequently, a non-constant harmonic function attains neither a maximum nor a minimum in the interior.
] <thm:strong-maximum-principle>

#proof[
  Let $x_0 in Omega$ be a maximum point and set $M = u (x_0)$. For $0 < r < "dist"(x_0, partial Omega)$, the spherical average $phi (r)$ of $u$ over $partial B (x_0, r)$ satisfies
  $
    phi' (r) = 1 / (omega_n r^(n-1)) integral_(partial B (x_0, r)) (partial u)/(partial nu) dif S = 1 / (omega_n r^(n-1)) integral_(B (x_0, r)) Delta u dif y >= 0,
  $
  so $phi$ is non-decreasing and $phi (r) >= lim_(s -> 0^+) phi (s) = u (x_0) = M$. But $u <= M$ on $partial B (x_0, r)$, hence $phi (r) <= M$; therefore $phi (r) = M$ and, since the integrand is continuous and its average attains the maximum, $u = M$ on $partial B (x_0, r)$ for every such $r$. Thus $u = M$ on $B (x_0, "dist"(x_0, partial Omega))$, so the set ${x in Omega : u (x) = M}$ is open; it is relatively closed by continuity, and by connectedness of $Omega$ it is all of $Omega$.
]

#theorem(name: "Hopf's Lemma")[
  Let $Omega$ be a bounded domain with $C^2$ boundary and let $u in C^2 (overline(Omega))$ be subharmonic with $u (x_0) > u (x)$ for every $x in overline(Omega) backslash {x_0}$, where $x_0 in partial Omega$.
  Then
  $
    (partial u)/(partial nu) (x_0) > 0,
  $
  where $nu$ is the outward unit normal.
] <thm:hopf-lemma>

A strict maximum at a boundary point forces the normal derivative to point outward strictly; for a superharmonic $u$ with a strict boundary minimum the inequality is reversed.

#proof[
  *Step 1: the tangent ball.* Since $partial Omega$ is $C^2$, there is a ball $B (x_c, delta)$ contained in $Omega$ and tangent to $partial Omega$ at $x_0$ from the inside, with centre $x_c = x_0 - delta nu$ on the inward normal.
  Consequently $abs(x - x_c) >= delta$ for every $x in partial Omega$, with equality only at $x_0$.

  *Step 2: the barrier.* Fix $rho < delta / 2$, put $lambda = 2 n / delta^2$, and define
  $
    w (x) = e^(-lambda abs(x - x_c)^2) - e^(-lambda delta^2), quad x in Omega_rho = Omega inter B (x_0, rho).
  $
  On $Omega_rho$ one has $abs(x - x_c) >= delta - rho > delta / 2$, and a direct computation gives
  $
    Delta w = e^(-lambda abs(x - x_c)^2) (4 lambda^2 abs(x - x_c)^2 - 2 n lambda) >= 0,
  $
  because $abs(x - x_c) >= delta / 2$ and $lambda = 2 n / delta^2$ make $4 lambda^2 abs(x - x_c)^2 >= 2 n lambda$.
  So $w$ is subharmonic on $Omega_rho$; moreover $w >= 0$ on $Omega_rho$, since $w$ increases with $abs(x - x_c)$, and $w (x_0) = 0$.

  *Step 3: the maximum principle.* The set $partial B (x_0, rho) inter overline(Omega)$ is compact and avoids $x_0$, so $u (x_0) - u >= m$ there for some $m > 0$; choose $epsilon > 0$ with $epsilon sup_(Omega_rho) w <= m$.
  Then $v = u - u (x_0) + epsilon w$ is subharmonic on $Omega_rho$.
  On $partial Omega inter overline(B (x_0, rho))$ we have $w <= 0$ and $u - u (x_0) < 0$, hence $v < 0$; on the rest of $partial Omega_rho$ the choice of $epsilon$ gives $v <= -m + epsilon sup w <= 0$.
  By the weak maximum principle, $v <= 0$ on $Omega_rho$, that is,
  $
    u (x_0) - u (x) >= epsilon w (x) quad "for" x in Omega_rho.
  $

  *Step 4: the normal derivative.* On the inward normal ray $x = x_0 - t nu$, $0 < t < rho$, one has $abs(x - x_c) = delta - t$, hence
  $
    (u (x_0) - u (x_0 - t nu))/t >= epsilon (e^(-lambda (delta - t)^2) - e^(-lambda delta^2))/t -> epsilon dot 2 lambda delta e^(-lambda delta^2)
  $
  as $t -> 0^+$, and the limit is strictly positive.
]

#note[
  #figure(
    image("./img/hopf-barrier.svg", width: 100%),
    caption: [Hopf's lemma at a boundary point. (a) The ball $B (x_c, delta)$ is internally tangent to $partial Omega$ at $x_0$, so $abs(x - x_c) >= delta$ on $partial Omega$. (b) The barrier $w (x) = e^(-lambda abs(x - x_c)^2) - e^(-lambda delta^2)$ vanishes at $x_0$, is positive on the side of $Omega$, and is subharmonic on the comparison region $Omega inter B (x_0, rho)$ once $lambda$ is chosen large enough. It forces $u$ to leave the boundary at a strictly positive rate, hence $(partial u)/(partial nu) (x_0) > 0$.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:hopf-barrier>
]

#corollary(name: "Hopf's Boundary Point Principle")[
  Let $Omega$ be a bounded domain with $C^2$ boundary and let $u, v in C^2 (overline(Omega))$ satisfy $Delta u >= Delta v$ in $Omega$ and $u <= v$ on $partial Omega$.
  If $u (x_0) = v (x_0)$ at some $x_0 in partial Omega$ while $u < v$ on $Omega$, then
  $
    (partial u)/(partial nu) (x_0) < (partial v)/(partial nu) (x_0).
  $
] <cor:hopf-boundary-principle>

#proof[
  Apply #link(<thm:hopf-lemma>)[*Hopf's Lemma*] to $w = v - u$, which is subharmonic and has a strict boundary maximum at $x_0$.
]

#corollary(name: "Comparison Principle")[
  Let $Omega$ be bounded and let $u, v in C^2 (Omega) inter C (overline(Omega))$ satisfy $Delta u >= Delta v$ in $Omega$ and $u <= v$ on $partial Omega$.
  Then $u <= v$ in $Omega$.
] <cor:comparison-principle>

#proof[
  The difference $w = v - u$ is subharmonic with $w >= 0$ on $partial Omega$, so the weak maximum principle applied to $-w$ gives $min_(overline(Omega)) w = min_(partial Omega) w >= 0$.
]

== The Dirichlet Problem // Dirichlet 问题

The first boundary value problem asks for a harmonic function with prescribed boundary values.
Uniqueness and stability follow from the maximum principle alone, and they hold in the same form for the exterior problem once the behaviour at infinity is prescribed.

#definition(name: "The Dirichlet Problem")[
  Let $Omega subset bb(R)^n$ be a bounded domain and let $f: Omega -> bb(R)$ and $g: partial Omega -> bb(R)$ be given.
  The *Dirichlet problem* is to find $u$ with
  $
    -Delta u = f quad "in" Omega, quad u = g quad "on" partial Omega.
  $
  A *classical solution* is a function $u in C^2 (Omega) inter C (overline(Omega))$ satisfying both conditions pointwise.
] <def:dirichlet-problem>

The case $f = 0$ is the *Laplace problem*: the solution is the harmonic function with boundary values $g$.

The exterior problem prescribes the same boundary values on the boundary of a bounded obstacle, but the unknown is defined on the unbounded complement.
There the equation alone cannot single out a solution, because the radial solutions of *Laplace's and Poisson's Equations* can be added to any solution; the behaviour at infinity is part of the data.

#definition(name: "The Exterior Dirichlet Problem")[
  Let $Omega subset bb(R)^n$ be a bounded domain and $g in C (partial Omega)$.
  The *exterior Dirichlet problem* is to find a harmonic function $u$ on $bb(R)^n backslash overline(Omega)$, continuous up to $partial Omega$, with
  $
    u = g quad "on" partial Omega,
  $
  subject to the condition at infinity
  $
    lim_(abs(x) -> oo) u (x) = 0 quad (n >= 3), quad "while" quad u "is bounded" quad (n = 2).
  $
] <def:exterior-problem>

#theorem(name: "Uniqueness for the Dirichlet Problem")[
  Let $Omega$ be a bounded domain and $F in C (Omega)$.
  If $u, v in C^2 (Omega) inter C (overline(Omega))$ satisfy $-Delta u = -Delta v = F$ in $Omega$ and $u = v$ on $partial Omega$, then $u = v$ in $Omega$.
] <thm:dirichlet-uniqueness>

#proof[
  The difference $w = u - v$ is harmonic and vanishes on $partial Omega$; the weak maximum principle applied to $w$ and to $-w$ gives $max_(overline(Omega)) w = min_(overline(Omega)) w = 0$.
]

Uniqueness is the qualitative half of well-posedness; the maximum principle also quantifies the dependence on the data.

#theorem(name: "Stability of the Dirichlet Problem")[
  Let $Omega$ be a bounded domain and let $u, v in C^2 (Omega) inter C (overline(Omega))$ satisfy $-Delta u = F$ and $-Delta v = G$ in $Omega$, with $u = g_1$ and $v = g_2$ on $partial Omega$.
  Then
  $
    sup_(overline(Omega)) abs(u - v) <= sup_(partial Omega) abs(g_1 - g_2) + ("diam"(Omega)^2)/(2 n) sup_Omega abs(F - G).
  $
] <thm:dirichlet-stability>

#proof[
  Set $w = u - v$, $m = sup_(partial Omega) abs(g_1 - g_2)$ and $M = sup_Omega abs(F - G)$, so that $abs(Delta w) <= M$ in $Omega$ and $abs(w) <= m$ on $partial Omega$.
  Place the origin at a point of $Omega$ and put $d = "diam"(Omega)$; then $abs(x) <= d$ on $Omega$, and
  $
    psi (x) = M/(2 n) (d^2 - abs(x)^2)
  $
  is non-negative on $Omega$, with $Delta psi = -M$.

  The functions $w - psi$ and $-w - psi$ are subharmonic, since $Delta(w - psi) = Delta w + M >= 0$ and $Delta(-w - psi) = -Delta w + M >= 0$.
  On $partial Omega$ they are bounded by $m$, because $psi >= 0$ there and $abs(w) <= m$.
  The weak maximum principle therefore gives $abs(w) <= m + psi$ on $Omega$, and $psi <= M d^2 / (2 n)$ yields the claim.
]

The same argument gives the estimate for the solution itself, with $v = 0$: a bound on the data bounds the solution, and the diameter of the domain enters only through the constant $"diam"(Omega)^2 / (2 n)$.

For the exterior problem the comparison functions come from the radial solutions.

#theorem(name: "Uniqueness for the Exterior Dirichlet Problem")[
  Let $Omega$ be a bounded domain with $C^2$ boundary.
  Then the exterior Dirichlet problem has at most one solution.
] <thm:dirichlet-uniqueness-exterior>

#proof[
  Let $u_1, u_2$ be two solutions and $w = u_1 - u_2$; then $w$ is harmonic outside $overline(Omega)$, vanishes on $partial Omega$, and satisfies the same condition at infinity.

  *Case $n >= 3$.* Here $w (x) -> 0$ at infinity.
  For $R > "diam"(Omega)$ put $Omega_R = {x : abs(x) < R} backslash overline(Omega)$ and $delta_R = sup_(abs(x) = R) abs(w)$, so that $delta_R -> 0$ as $R -> oo$.
  The function $Phi (x) = abs(x)^(2 - n)$ is harmonic and positive on $Omega_R$ (*Laplace's and Poisson's Equations*), so $phi = epsilon Phi + delta_R$ is harmonic, and on $partial Omega_R$ one has $abs(w) <= phi$: on $partial Omega$ because $w = 0 <= epsilon Phi$, and on $abs(x) = R$ because $abs(w) <= delta_R$.
  The functions $±w - phi$ are harmonic on $Omega_R$ and non-positive on $partial Omega_R$, hence non-positive on $Omega_R$, that is, $abs(w) <= epsilon Phi + delta_R$ there.
  Fix $x$ outside $overline(Omega)$ and let $R -> oo$: the last term disappears, and $epsilon -> 0^+$ then gives $w (x) = 0$.

  *Case $n = 2$.* Inversion sends the exterior domain to a bounded domain and $w$ to $w^star (x) = w (x / abs(x)^2)$, which is harmonic on the image domain, vanishes on the image of $partial Omega$, and is bounded near the origin because $w$ is bounded at infinity.
  By #link(<thm:removable-singularity>)[the removable singularity theorem] the singularity at the origin is removable, so $w^star$ is a bounded harmonic function on a bounded domain with boundary value $0$; the weak maximum principle gives $w^star = 0$, hence $w = 0$.
]

#note(title: "Kelvin transform")[
  The two dimensions differ because the decay rate of a harmonic function at infinity is dimension-dependent, and this is exactly what the inversion $x |-> x / abs(x)^2$ detects.
  For $n >= 3$ the function $u^star (x) = abs(x)^(2 - n) u (x / abs(x)^2)$ is harmonic wherever $u$ is, and the condition $u -> 0$ at infinity becomes continuity of $u^star$ at the origin, so the exterior uniqueness theorem is the interior theorem applied to $u^star$.
  For $n = 2$ the same computation with $u^star (x) = u (x / abs(x)^2)$ turns a bounded harmonic function at infinity into a bounded harmonic function near the origin, whose singularity is removable (*Further Properties of Harmonic Functions*).
  This is why boundedness, rather than decay, is the correct condition in the plane.
]

== Green's Identities and the Dirichlet Problem on a Ball // 格林公式与球上的 Dirichlet 问题

Two integrations by parts for the Laplacian are used repeatedly below. Both are the multidimensional Green theorem of *Stokes' Formula* in Analyse Mathématique, read with $nu$ the outward unit normal: for a bounded domain $Omega$ with $C^1$ boundary and $u, v in C^2 (overline(Omega))$,
$
  integral_Omega nabla u dot nabla v dif x = integral_(partial Omega) v (partial u)/(partial nu) dif S - integral_Omega v Delta u dif x,
$
the *first Green identity*, obtained by applying the divergence theorem to $v nabla u$, and, exchanging $u$ and $v$ and subtracting,
$
  integral_Omega (u Delta v - v Delta u) dif x = integral_(partial Omega) (u (partial v)/(partial nu) - v (partial u)/(partial nu)) dif S,
$
the *second Green identity*.
The first turns a Dirichlet energy into boundary data and is the engine of every energy argument in this chapter; the second turns the equation into an integral representation, provided a function is available that vanishes on $partial Omega$ and has a prescribed singularity inside.
On a ball that function can be written down, and its normal derivative — the *Poisson kernel* — solves the Dirichlet problem.

#definition(name: "Poisson Kernel of a Ball")[
  Let $B = B (0, R) subset bb(R)^n$, $x in B$ and $y in partial B$.
  The *Poisson kernel* of $B$ is
  $
    P (x, y) = (R^2 - abs(x)^2) / (omega_n R abs(x - y)^n).
  $
] <def:poisson-kernel>

#lemma(name: "Properties of the Poisson Kernel")[
  For every $x in B$ the kernel $P (x, dot)$ is positive on $partial B$, and
  $
    Delta_x P (x, y) = 0 quad (y in partial B, y != x), quad integral_(partial B) P (x, y) dif S (y) = 1.
  $
] <lem:poisson-kernel>

#proof[
  Positivity is clear from $abs(x) < R$.
  For harmonicity, put $r = abs(x - y)$ and use $Delta abs(x - y)^(-n) = 2 n abs(x - y)^(-n - 2)$; then
  $
    Delta_x P (x, y) = (2 n)/(omega_n R) abs(x - y)^(-n - 2) (-abs(x - y)^2 + R^2 - abs(x)^2 + 2 x dot (x - y)) = 0,
  $
  because $abs(x - y)^2 = abs(x)^2 - 2 x dot y + R^2$ makes the bracket vanish.

  For the normalisation, set $phi (x) = integral_(partial B) P (x, y) dif S (y)$.
  The kernel is invariant under rotations, $P (Q x, Q y) = P (x, y)$ for every orthogonal $Q$, so $phi$ is radial; differentiating under the integral sign and using harmonicity, $phi$ is harmonic on $B$.
  A radial harmonic function on a ball is constant (*Laplace's and Poisson's Equations*), and at the centre $P (0, y) = 1 / (omega_n R^(n - 1))$, so $phi = 1$.
]

#theorem(name: "The Dirichlet Problem on a Ball")[
  Let $B = B (0, R) subset bb(R)^n$ and $g in C (partial B)$.
  Then
  #eq[
    $u (x) = integral_(partial B) P (x, y) g (y) dif S (y), quad x in B,$
  ] <eq:poisson-formula>
  defines a harmonic function $u in C^oo (B) inter C (overline(B))$ with $u = g$ on $partial B$.
] <thm:dirichlet-ball-existence>

#proof[
  *Step 1: harmonicity.* For fixed $x in B$ the kernel is smooth in $x$, since $abs(x - y) >= R - abs(x) > 0$ on $partial B$, so differentiation under the integral sign is legitimate and $Delta u = integral_(partial B) Delta_x P (x, y) g (y) dif S (y) = 0$ (*Properties of the Poisson Kernel*).

  *Step 2: recovery of the boundary values.* Fix $y_0 in partial B$ and $delta > 0$, and write $M = sup_(partial B) abs(g)$.
  Using the normalisation and the positivity of $P$,
  $
    abs(u (x) - g (y_0)) <= integral_(partial B) P (x, y) abs(g (y) - g (y_0)) dif S (y) <= sup_(abs(y - y_0) < delta) abs(g (y) - g (y_0)) + 2 M integral_(abs(y - y_0) >= delta) P (x, y) dif S (y).
  $
  The first term is small by continuity of $g$ at $y_0$.
  For the second, $abs(x - y) >= delta / 2$ on the set $abs(y - y_0) >= delta$ as soon as $abs(x - y_0) < delta / 2$, hence
  $
    integral_(abs(y - y_0) >= delta) P (x, y) dif S (y) <= (R^2 - abs(x)^2) / (omega_n R) dot (omega_n R^(n - 1)) / (delta / 2)^n -> 0
  $
  as $x -> y_0$.
  Therefore $u (x) -> g (y_0)$, and $u$ extends continuously to $overline(B)$ with boundary values $g$.
]

Together with #link(<thm:dirichlet-uniqueness>)[*Uniqueness for the Dirichlet Problem*] this settles the ball: the Poisson formula exhibits a solution and the maximum principle shows it is the only one.

The ball is the only domain treated here, and only because its kernel is explicit.
The hypotheses are weaker than they look: $g$ need only be continuous, although the equation is satisfied in the classical sense.

#note(title: "Where existence comes from in general")[
  Three routes to existence are available, and they are independent of one another.
  The first writes the solution down: it needs a domain whose kernel is explicit, which is why it stops at the ball.
  The second is variational — the solution is the minimiser of the total potential energy among the admissible functions, which is the Dirichlet principle of *The Dirichlet Principle*.
  The third is functional analytic: weak solutions are constructed in $H^1 (Omega)$ by the Lax--Milgram theorem and then shown to be classical, the route of *Boundary Value Problems for Elliptic Equations* and *Regularity Theory*.
  None of the three uses the maximum principle to prove existence; the maximum principle compares solutions only after they exist.
]

#note(title: "The interface with the Green function")[
  The Poisson kernel is the outward normal derivative, in the boundary variable, of the Green function of $B$:
  $
    P (x, y) = partial_(nu_y) G (x, y), quad x in B, quad y in partial B.
  $
  This is where the chapter meets *Green Functions and Representation*: there the Green function is constructed for a general domain and the representation formula identifies its normal derivative with the kernel used above.
  The two viewpoints are complementary — the kernel is explicit and yields existence on balls, the Green function is abstract and yields an integral representation of every solution.
]

#note[
  #figure(
    image("./img/poisson-kernel.svg", width: 100%),
    caption: [The Poisson kernel of the unit disc, plotted over $partial B$ for three positions of $x$ on the radius through $y_0$. Near the centre the kernel is almost constant; as $x -> y_0$ its mass concentrates near $y_0$, and the boundary value is recovered in the limit. In every case the area under the graph is $1$, as required by the normalisation.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:poisson-kernel>
]


== Further Properties of Harmonic Functions // 调和函数的进一步性质

The mean value property already gave smoothness.
What it also gives, once combined with positivity, is a two-sided comparison between the values of a harmonic function at different points, and that comparison is strong enough to force the rigidity phenomena collected here: a global one-sided bound forces constancy, an isolated singularity disappears, and the Taylor series converges.

#theorem(name: "Harnack's Inequality")[
  Let $u$ be non-negative and harmonic on $B (0, R)$, and let $abs(x) < R$.
  Then
  $
    ((R - abs(x))/(R + abs(x)))^(n - 1) u (0) <= u (x) <= ((R + abs(x))/(R - abs(x)))^(n - 1) u (0).
  $
] <thm:harnack-inequality>

#proof[
  By #link(<thm:dirichlet-ball-existence>)[the Poisson formula on a ball] and uniqueness, $u$ equals the Poisson integral of its own boundary values on $partial B (0, R)$:
  $
    u (x) = integral_(partial B (0, R)) P (x, y) u (y) dif S (y), quad x in B (0, R).
  $
  Since $P (0, y) = 1 / (omega_n R^(n - 1))$, the ratio of the kernels is
  $
    (P (x, y))/(P (0, y)) = ((R^2 - abs(x)^2) R^(n - 2)) / (abs(x - y)^n),
  $
  and $R - abs(x) <= abs(x - y) <= R + abs(x)$ for $abs(y) = R$ gives
  $
    ((R - abs(x)) R^(n - 2)) / (R + abs(x))^(n - 1) <= (P (x, y))/(P (0, y)) <= ((R + abs(x)) R^(n - 2)) / (R - abs(x))^(n - 1).
  $
  Multiplying by $u (y) >= 0$ and integrating yields the two inequalities, since $R^(n - 2) (R - abs(x)) >= (R - abs(x))^(n - 1)$ and $R^(n - 2) <= (R + abs(x))^(n - 2)$ only weaken them.
]

#corollary(name: "Harnack's Inequality on Compact Subsets")[
  Let $u$ be non-negative and harmonic on a domain $Omega$ and let $K subset Omega$ be compact.
  Then
  $
    sup_K u <= C inf_K u
  $
  with $C$ depending only on $n$, $"dist"(K, partial Omega)$ and $"diam"(K)$.
] <cor:harnack-compact>

#proof[
  Fix $x, y in K$ and set $delta = "dist"(K, partial Omega) / 4 > 0$, so that $B (z, 2 delta) subset Omega$ for every $z in K$.
  Choose points $z_0 = x, z_1, dots, z_m = y$ on the segment from $x$ to $y$ with $abs(z_(j + 1) - z_j) <= delta$ and $m <= "diam"(K) / delta + 1$.
  For each $j$ the ball $B (z_j, 2 delta)$ is contained in $Omega$ and contains $z_(j + 1)$, so #link(<thm:harnack-inequality>)[Harnack's inequality] applied there gives $u (z_(j + 1)) <= Lambda u (z_j)$ with a constant $Lambda$ depending only on $n$, and the reverse inequality follows by symmetry.
  Iterating along the chain bounds $u (y)$ by $Lambda^(m + 1) u (x)$, and $m + 1 <= "diam"(K) / delta + 2$ by the choice of the points.
]

#theorem(name: "Harnack's Convergence Theorem")[
  Let $u_1 <= u_2 <= dots$ be harmonic functions on a connected domain $Omega$, and suppose that the sequence is bounded at one point.
  Then it converges locally uniformly on $Omega$ to a harmonic function.
] <thm:harnack-convergence>

#proof[
  Suppose $(u_k (x_0))$ is bounded at some $x_0 in Omega$.
  For $m > k$ the difference $u_m - u_k$ is non-negative and harmonic, so by #link(<cor:harnack-compact>)[*Harnack's Inequality on Compact Subsets*] on a compact set $K$ containing $x_0$,
  $
    sup_K abs(u_m - u_k) <= C_K (u_m - u_k)(x_0).
  $
  The sequence $(u_k (x_0))$ is monotone and bounded, hence Cauchy, so $(u_k)$ is Cauchy in the supremum norm on every compact subset of $Omega$.
  The limit $u$ is therefore continuous and is the locally uniform limit of harmonic functions; passing to the limit in the mean value identity on any ball gives the identity for $u$, so $u$ is harmonic by #link(<cor:mean-value-converse>)[the converse of the mean value property].
]

#theorem(name: "Liouville's Theorem")[
  A harmonic function on $bb(R)^n$ that is bounded from below is constant.
] <thm:liouville>

#proof[
  Let $u >= m$ and put $v = u - m >= 0$, which is harmonic and non-negative.
  Fix $x in bb(R)^n$ and apply #link(<thm:harnack-inequality>)[Harnack's inequality] on $B (0, R)$ with $R > 2 abs(x)$:
  $
    v (x) <= ((R + abs(x))/(R - abs(x)))^(n - 1) v (0).
  $
  Letting $R -> oo$ gives $v (x) <= v (0)$ for every $x$.
  The non-negative harmonic function $v$ therefore attains its maximum at $0$, and the strong maximum principle makes it constant.
]

#theorem(name: "Removable Singularity")[
  Let $Omega$ be a domain, $x_0 in Omega$ and $u$ harmonic on $Omega backslash {x_0}$.
  If $u$ is bounded near $x_0$, then $u$ extends to a harmonic function on $Omega$.
] <thm:removable-singularity>

#proof[
  Choose $r > 0$ with $overline(B (x_0, r)) subset Omega$, and let $v$ be the harmonic function on $B (x_0, r)$ with boundary values $u$ on $partial B (x_0, r)$ (*The Dirichlet Problem on a Ball*).
  The function $w = u - v$ is harmonic on $B (x_0, r) backslash {x_0}$, bounded there, and equal to $0$ on $partial B (x_0, r)$.

  For $epsilon > 0$ set
  $
    Phi (x) = cases(
      epsilon (abs(x - x_0)^(2 - n) - r^(2 - n)) quad & "if" n >= 3,
      epsilon log (r / abs(x - x_0)) quad & "if" n = 2,
    )
  $
  which is harmonic and non-negative on $B (x_0, r) backslash {x_0}$, vanishes on $partial B (x_0, r)$, and tends to $+oo$ at $x_0$ (*Laplace's and Poisson's Equations*).
  For $rho in (0, r)$ small enough, $sup abs(w) <= Phi$ on $abs(x - x_0) = rho$, and both bounds $±w - Phi$ are harmonic on the annulus with $±w - Phi <= 0$ on its boundary; the weak maximum principle gives $abs(w) <= Phi$ there.
  Letting $epsilon -> 0^+$ gives $w = 0$ on the punctured ball, hence $u = v$ is harmonic across $x_0$.
]

#theorem(name: "Analyticity of Harmonic Functions")[
  Every harmonic function on a domain $Omega subset bb(R)^n$ is real analytic: near each $x_0 in Omega$ it is the sum of a convergent power series in $x - x_0$.
] <thm:harmonic-analyticity>

#proof[
  Fix $x_0 in Omega$ and $rho = "dist"(x_0, partial Omega) / 2$.
  By #link(<thm:dirichlet-ball-existence>)[the Poisson formula] and uniqueness, $u$ equals the Poisson integral of its boundary values on $partial B (x_0, rho)$, so for $abs(x - x_0) < rho$,
  $
    u (x) = integral_(partial B (x_0, rho)) ((rho^2 - abs(x - x_0)^2)) / (omega_n rho abs(x - y)^n) u (y) dif S (y).
  $
  For $abs(x - x_0) <= rho / 2$ the denominator satisfies $abs(x - y) >= rho / 2$, so the kernel, as a function of $x$, is analytic on that ball with a radius of convergence bounded below independently of $y in partial B (x_0, rho)$, and so are all its derivatives, with bounds independent of $y$.
  Expanding the kernel in powers of $x - x_0$ and integrating term by term against the bounded function $u$ is therefore legitimate, and produces a power series for $u$ which converges on $B (x_0, rho / 2)$.
]

Harmonic functions are thus analytic, not merely smooth, and the radius of convergence at $x_0$ is at least half the distance to the boundary.

#note(title: "The two-dimensional picture")[
  In the plane the statement has a second proof, which explains the phenomenon: every harmonic function is locally the real part of a holomorphic function, and holomorphic functions are analytic by Cauchy's theory.
  This is the viewpoint of Analyse Complexe, where harmonic conjugates and conformal invariance are developed; the argument above is the real-variable counterpart and does not use complex numbers.
]

#note(title: "Compactness")[
  The derivative estimates of *Mean Value Property* show that a locally bounded family of harmonic functions has locally bounded derivatives of every order.
  Together with the mean value property this makes the family normal: every locally bounded sequence of harmonic functions has a locally uniformly convergent subsequence, with harmonic limit.
  This compactness is the analytic input of *Regularity Theory*, where it is used to pass from weak to classical solutions.
]

== The Neumann Problem // Neumann 问题

The second boundary value problem prescribes the normal derivative instead of the values.
The data no longer determine the solution: constants are free, and a global balance condition must hold before a solution can exist.
What survives — uniqueness up to a constant, and stability modulo constants — is proved with the first Green identity rather than with the maximum principle, and the same identity, applied on a truncated exterior domain, handles the exterior problem as well.

#definition(name: "The Neumann Problem")[
  Let $Omega subset bb(R)^n$ be a bounded domain with $C^1$ boundary and let $f in C (overline(Omega))$ and $g in C (partial Omega)$ be given.
  The *Neumann problem* is to find $u in C^2 (Omega) inter C^1 (overline(Omega))$ with
  $
    -Delta u = f quad "in" Omega, quad (partial u)/(partial nu) = g quad "on" partial Omega.
  $
] <def:neumann-problem>

#proposition(name: "Compatibility Condition")[
  If the Neumann problem has a solution, then
  $
    integral_Omega f dif x + integral_(partial Omega) g dif S = 0.
  $
] <prop:neumann-compatibility>

#proof[
  Integrating $-Delta u = f$ over $Omega$ and applying the divergence theorem gives $integral_Omega f dif x = -integral_(partial Omega) (partial u)/(partial nu) dif S = -integral_(partial Omega) g dif S$.
]

The condition says that the total source balances the total flux.
It is the only obstruction to existence, and *Boundary Value Problems for Elliptic Equations* shows in the weak framework that it is also sufficient.

#theorem(name: "Uniqueness for the Neumann Problem")[
  Let $Omega$ be a bounded connected domain with $C^1$ boundary, and let $u, v in C^2 (Omega) inter C^1 (overline(Omega))$ solve the Neumann problem with the same data $f$ and $g$.
  Then $u - v$ is constant on $Omega$.
] <thm:neumann-uniqueness>

#proof[
  The difference $w = u - v$ is harmonic and satisfies $(partial w)/(partial nu) = 0$ on $partial Omega$.
  The first Green identity with $v = w$ gives
  $
    integral_Omega abs(nabla w)^2 dif x = integral_(partial Omega) w (partial w)/(partial nu) dif S - integral_Omega w Delta w dif x = 0,
  $
  so $nabla w = 0$ on the connected set $Omega$, and $w$ is constant.
]

The same identity is quantitative, so the freedom of the constant is the only instability.

#theorem(name: "Stability for the Neumann Problem")[
  Let $Omega$ be a bounded connected domain, let $u, v$ solve the Neumann problem with data $(f_1, g_1)$ and $(f_2, g_2)$, and normalise both by $integral_Omega u dif x = integral_Omega v dif x = 0$.
  Then
  $
    ||nabla (u - v)||_(L^2 (Omega)) <= C (Omega) (||f_1 - f_2||_(L^2 (Omega)) + ||g_1 - g_2||_(L^2 (partial Omega))).
  $
] <thm:neumann-stability>

#proof[
  Put $w = u - v$, $F = f_1 - f_2$ and $G = g_1 - g_2$.
  The first Green identity gives
  $
    integral_Omega abs(nabla w)^2 dif x = integral_(partial Omega) w G dif S + integral_Omega w F dif x,
  $
  and Cauchy--Schwarz bounds the right side by $||w||_(L^2 (partial Omega)) ||G||_(L^2 (partial Omega)) + ||w||_(L^2 (Omega)) ||F||_(L^2 (Omega))$.
  Since $w$ has zero mean, Poincaré's inequality bounds $||w||_(L^2 (Omega))$ by $C ||nabla w||_(L^2 (Omega))$, and the trace inequality bounds $||w||_(L^2 (partial Omega))$ by $C ||w||_(H^1 (Omega))$, hence by $C ||nabla w||_(L^2 (Omega))$ again.
  Dividing by $||nabla w||_(L^2 (Omega))$ gives the estimate.
]

The two functional inequalities used here are Poincaré's inequality and the trace inequality, established in *Sobolev Spaces* and *Boundary Value Problems for Elliptic Equations*.
Classically they express the same two facts: a function of zero mean is controlled in $L^2 (Omega)$ by its gradient, and its boundary values are controlled by its $H^1$ norm.

The exterior problem requires more care, because the energy identity now ends on a large sphere.

#theorem(name: "Uniqueness for the Exterior Neumann Problem")[
  Let $Omega$ be a bounded domain with $C^2$ boundary and let $u$ be harmonic on $bb(R)^n backslash overline(Omega)$ with $(partial u)/(partial nu) = 0$ on $partial Omega$.
  If $n >= 3$ and $u (x) = O(abs(x)^(2 - n))$ at infinity, or if $n = 2$ and $u (x) -> 0$ at infinity, then $u = 0$.
] <thm:neumann-uniqueness-exterior>

#proof[
  Let $Omega_R = {x : abs(x) < R} backslash overline(Omega)$ and apply the first Green identity to $u$ and $v = u$ on $Omega_R$.
  The boundary consists of $partial Omega$, where the normal derivative of $Omega_R$ is the negative of the normal derivative of $Omega$ and therefore vanishes, and of the sphere $abs(x) = R$, so
  $
    integral_(Omega_R) abs(nabla u)^2 dif x = integral_(abs(x) = R) u (partial u)/(partial r) dif S.
  $

  The derivative estimates of *Mean Value Property*, applied on the ball of radius $abs(x) / 2$, give
  $
    abs(nabla u (x)) <= C / (abs(x)) sup_(abs(y - x) < abs(x)/2) abs(u (y)).
  $
  If $n >= 3$ and $u (x) = O(abs(x)^(2 - n))$, the supremum is $O(abs(x)^(2 - n))$, so the boundary integral is $O(R^(2 - n))$ and tends to $0$.
  If $n = 2$ and $u (x) -> 0$, the supremum is $epsilon_R$ with $epsilon_R -> 0$, so the boundary integral is $O(epsilon_R^2)$ and also tends to $0$.

  Hence $integral abs(nabla u)^2 dif x = 0$ over the whole exterior domain after $R -> oo$, and $nabla u = 0$; the behaviour at infinity then gives $u = 0$.
]

#note(title: "Why the decay conditions differ")[
  For the Dirichlet problem the maximum principle asks only for boundedness at infinity: the comparison function is the radial solution itself, and it dominates any bounded difference.
  For the Neumann problem the maximum principle is replaced by an energy identity, and the flux through the large sphere must vanish; that requires the product $u \, u_r$ to decay faster than $abs(x)^(1 - n)$.
  This is the price of working with an integral identity instead of a pointwise comparison.
]

#part("Analytical Tools") // 分析工具
= Distributions and Weak Derivatives // 分布与弱导数 <sec:ch7-distributions>

The classical theory of PDEs seeks smooth solutions. However, many physically relevant problems — point charges in electrostatics, shock waves, impulse forces — have no classical solution. Distribution theory, introduced by Schwartz in the 1940s, provides a rigorous framework that extends the notion of functions, allows differentiation of non-smooth objects, and supplies the concept of a *fundamental solution* for linear PDEs with constant coefficients.

This chapter develops the foundational tools: test function spaces, distributions, weak derivatives, convolution, and fundamental solutions. These tools are then applied in subsequent chapters to study elliptic, parabolic, and hyperbolic equations.

== Test Functions and Distributions // 测试函数与分布

The strategy of distribution theory is to transfer derivatives from the unknown function onto smooth "test functions" via integration by parts. This requires a space of test functions with strong regularity and support properties, and a dual space of "generalized functions."

#definition(name: "Space of Test Functions $cal(D)(Omega)$")[
  Let $Omega subset bb(R)^n$ be an open set. The space $cal(D)(Omega) = C_c^(oo)(Omega)$ consists of all infinitely differentiable functions with *compact support* in $Omega$:
  $
    cal(D)(Omega) = {phi in C^(oo)(Omega) : "supp"(phi) " is compact and" "supp"(phi) subset Omega}.
  $
  A sequence $(phi_j)$ *converges* to $phi$ in $cal(D)(Omega)$ if there exists a compact set $K subset Omega$ such that $"supp"(phi_j) subset K$ for all $j$, and for every multi-index $alpha$,
  $
    sup_(x in K) abs(D^alpha phi_(j)(x) - D^alpha phi(x)) -> 0 quad "as" j -> oo.
  $
] <def:test-fn-space-D>

The space $cal(D)(Omega)$ is non-trivial: it contains functions that are smooth yet compactly supported.

#lemma(name: "Existence of Bump Functions")[
  For every $a in bb(R)^n$ and $r > 0$, there exists a function $phi in cal(D)(bb(R)^n)$ such that $phi >= 0$, $"supp"(phi) = overline(B(a, r))$, and $integral phi dif x > 0$.

  #proof[
    Define the auxiliary function:
    $
      f(t) = cases(
        e^(-1/t) "if" t > 0,
        0 "if" t <= 0.
      )
    $
    One verifies by induction that $f in C^(oo)(bb(R))$ with $f^(k)(0) = 0$ for all $k >= 0$. Now set:
    $
      g(x) = f(r^2 - abs(x - a)^2).
    $
    Then $g in C^(oo)(bb(R)^n)$, $g(x) > 0$ for $abs(x - a) < r$, and $g(x) = 0$ for $abs(x - a) >= r$. Thus $"supp"(g) = overline(B(a, r))$ and $g$ is the desired bump function.
  ]
] <lem:bump-function>

#note[
  The bump function constructed in #link(<lem:bump-function>)[(*Test Functions and Distributions*] is the building block for partitions of unity, which are essential for localizing PDE problems and extending local results to global ones.
]

For problems on all of $bb(R)^n$, a larger test function space with controlled decay at infinity is more convenient.

#definition(name: "Schwartz Space $cal(S)(bb(R)^n)$")[
  The *Schwartz space* $cal(S)(bb(R)^n)$ consists of all $phi in C^(oo)(bb(R)^n)$ such that for every pair of multi-indices $alpha, beta$,
  $
    sup_(x in bb(R)^n) abs(x^alpha D^beta phi(x)) < oo.
  $
  A sequence $(phi_j)$ converges to $phi$ in $cal(S)(bb(R)^n)$ if for all multi-indices $alpha, beta$,
  $
    sup_(x in bb(R)^n) abs(x^alpha D^(beta)(phi_(j)(x) - phi(x))) -> 0 quad "as" j -> oo.
  $
] <def:test-fn-space-S>

#note[
  The Schwartz space satisfies $cal(D)(bb(R)^n) subset cal(S)(bb(R)^n) subset C^(oo)(bb(R)^n)$. Functions in $cal(S)$ and all their derivatives decay faster than any polynomial at infinity — this makes $cal(S)$ the natural domain for the Fourier transform (see Analyse Harmonique).
]

We now define distributions as continuous linear functionals on test functions.

#definition(name: "Distribution")[
  A *distribution* on an open set $Omega subset bb(R)^n$ is a continuous linear functional $T: cal(D)(Omega) -> bb(R)$. The space of all distributions is denoted $cal(D)'(Omega)$.

  Concretely, $T in cal(D)'(Omega)$ satisfies:
  1. *Linearity*: $T(a phi + b psi) = a T(phi) + b T(psi)$ for all $phi, psi in cal(D)(Omega)$ and $a, b in bb(R)$.
  2. *Continuity*: If $phi_j -> phi$ in $cal(D)(Omega)$, then $T(phi_j) -> T(phi)$.

  The value of $T$ on a test function $phi$ is denoted by the *duality pairing*:
  $
    ⟨ T, phi ⟩ = T(phi).
  $
] <def:distribution>

#eq[$
  ⟨ T, phi ⟩ = T(phi).
$] <eq:duality-pairing>

The angle bracket notation $⟨ T, phi ⟩$ generalizes the integral $integral f phi dif x$ and emphasizes that $T$ need not be a function.

Many classical functions can be identified with distributions.

#proposition(name: "Regular Distributions")[
  Every locally integrable function $f in L^1_"loc"(Omega)$ defines a distribution $T_f in cal(D)'(Omega)$ via:
  $
    ⟨ T_f, phi ⟩ = integral_Omega f(x) phi(x) dif x, quad phi in cal(D)(Omega).
  $
  The map $f |-> T_f$ is injective: if $T_f = T_g$, then $f = g$ almost everywhere.
] <prop:reg-func-as-distribution>

#proof[
  Linearity of $T_f$ is immediate from the linearity of the integral. For continuity, if $phi_j -> phi$ in $cal(D)(Omega)$, then all $phi_j$ are supported in a common compact set $K$ and $phi_j -> phi$ uniformly. Since $f in L^1(K)$, dominated convergence gives $integral f phi_j dif x -> integral f phi dif x$.

  Injectivity: if $integral (f - g) phi dif x = 0$ for all $phi in cal(D)(Omega)$, then $f = g$ a.e. by the fundamental lemma of the calculus of variations.
]

Distributions arising from locally integrable functions in this way are called *regular distributions*. Those not of this form are called *singular distributions*.

#example(name: "Dirac Delta Distribution")[
  The *Dirac delta* at $a in Omega$ is the distribution $delta_a in cal(D)'(Omega)$ defined by:
  $
    ⟨ delta_a, phi ⟩ = phi(a), quad phi in cal(D)(Omega).
  $
  When $a = 0$, we write $delta$ for $delta_0$. The delta distribution is the prototypical singular distribution.
] <ex:dirac-delta>

#example(name: "Delta Is Not Regular")[
  The Dirac delta $delta$ cannot be represented by any locally integrable function.

  #proof[
    Suppose for contradiction that $delta = T_f$ for some $f in L^1_"loc"(bb(R)^n)$. Then for all $phi in cal(D)(bb(R)^n)$:
    $
      integral_(bb(R)^n) f(x) phi(x) dif x = phi(0).
    $
    Choose a sequence of test functions $phi_j in cal(D)(bb(R)^n)$ with $"supp"(phi_j) subset B(0, 1/j)$, $0 <= phi_j <= 1$, and $phi_(j)(0) = 1$ (constructed from the bump function in #link(<lem:bump-function>)[*Test Functions and Distributions*]). Then:
    $
      abs(integral f phi_j dif x) <= integral_(B(0, 1/j)) abs(f(x)) dif x -> 0
    $
    as $j -> oo$, since $f in L^1_"loc"$. But $phi_(j)(0) = 1$ for all $j$, contradicting $integral f phi_j dif x = phi_(j)(0) = 1$.
  ]
] <ex:delta-not-regular>

#definition(name: "Support of a Distribution")[
  The *support* of a distribution $T in cal(D)'(Omega)$, denoted $"supp"(T)$, is the complement of the largest open set $U subset Omega$ on which $T$ vanishes, i.e., $⟨ T, phi ⟩ = 0$ for all $phi in cal(D)(U)$.
] <def:support-distribution>

For example, $"supp"(delta_a) = {a}$, and for a regular distribution $T_f$, the support coincides with the essential support of $f$.

#note[
  A key conceptual point: distributions do not have pointwise values in general. The expression "$T(x)$" is not defined for a general distribution. Only operations that can be transferred to test functions — differentiation, multiplication by smooth functions, convolution — are well-defined. This "duality philosophy" is the central principle of distribution theory.
]

== Weak Derivatives // 弱导数

The most important operation on distributions for PDE theory is differentiation. Classical derivatives require pointwise limits, which fail for non-smooth functions. Distribution theory extends differentiation to _all_ distributions by transferring derivatives to test functions via integration by parts.

#definition(name: "Weak Derivative")[
  Let $u in L^1_"loc"(Omega)$ and let $alpha in bb(N)^n$ be a multi-index with $abs(alpha) = 1$. A function $v in L^1_"loc"(Omega)$ is called the *weak derivative of order* $alpha$ *of* $u$ if for all $phi in cal(D)(Omega)$:
  $
    integral_(Omega) v(x) phi(x) dif x = (-1)^(abs(alpha)) integral_(Omega) u(x) partial^alpha phi(x) dif x.
  $
  We write $v = partial^alpha u$ in the weak sense. More generally, for a multi-index $alpha$ with $abs(alpha) >= 1$, the weak derivative $partial^alpha u$ is defined by:
  $
    integral_(Omega) (partial^alpha u) phi dif x = (-1)^(abs(alpha)) integral_(Omega) u (partial^alpha phi) dif x
  $
  for all $phi in cal(D)(Omega)$.
] <def:weak-derivative>

#note[
  The key idea is a complete reversal of perspective: instead of requiring $u$ to be differentiable, we _define_ the derivative of $u$ to be whatever distribution $v$ satisfies the integration-by-parts formula. Since test functions are $C^oo$, the right-hand side $integral u (partial^alpha phi) dif x$ is always well-defined for $u in L^1_"loc"$. The question is whether the resulting linear functional on $cal(D)(Omega)$ is represented by a locally integrable function.
]

#proposition(name: "Uniqueness of Weak Derivatives")[
  If the weak derivative $partial^alpha u$ exists, it is unique up to equality almost everywhere.
] <prop:weak-derivative-unique>

#proof[
  Suppose $v_1, v_2 in L^1_"loc"(Omega)$ both satisfy the weak derivative definition. Then for all $phi in cal(D)(Omega)$:
  $
    integral_(Omega) (v_1 - v_2) phi dif x = 0.
  $
  By the fundamental lemma of the calculus of variations (du Bois-Reymond lemma), $v_1 = v_2$ a.e. in $Omega$.
]

#proposition(name: "Consistency with Classical Derivatives")[
  If $u in C^(abs(alpha))(Omega)$, then the weak derivative $partial^alpha u$ exists and coincides with the classical derivative almost everywhere.
] <prop:weak-classical-consistency>

#proof[
  When $u in C^(abs(alpha))(Omega)$, the classical derivative $partial^alpha u in C(Omega) subset L^1_"loc"(Omega)$. For any $phi in cal(D)(Omega)$, integration by parts gives:
  $
    integral_(Omega) (partial^alpha u) phi dif x = (-1)^(abs(alpha)) integral_(Omega) u (partial^alpha phi) dif x.
  $
  The boundary terms vanish since $phi in cal(D)(Omega)$ has compact support in $Omega$. This is exactly the weak derivative definition, so the classical derivative is also the weak derivative.
]

The following two examples illustrate the power of weak derivatives: functions that are not classically differentiable can still possess weak derivatives.

#example(name: "Weak Derivative of $abs(x)$")[
  Let $u(x) = abs(x)$ on $bb(R)$. This function is not differentiable at $x = 0$ in the classical sense. We claim its weak derivative is the sign function:
  $
    u'(x) = "sign"(x) = cases(1 "if" x > 0, -1 "if" x < 0, 0 "if" x = 0.).
  $

  #proof[
    We must verify that for all $phi in cal(D)(bb(R))$:
    $
      integral_(bb(R)) "sign"(x) phi(x) dif x = -integral_(bb(R)) abs(x) phi'(x) dif x.
    $
    Split the left side at $x = 0$:
    $
      integral_(bb(R)) "sign"(x) phi(x) dif x = -integral_(-oo)^0 phi(x) dif x + integral_0^oo phi(x) dif x.
    $
    On $(0, oo)$, integrate by parts:
    $
      integral_0^oo phi(x) dif x = [x phi(x)]_0^oo - integral_0^oo x phi'(x) dif x = -integral_0^oo x phi'(x) dif x
    $
    since $phi$ has compact support (so $x phi(x) -> 0$ as $x -> oo$) and $0 dot phi(0) = 0$.

    On $(-oo, 0)$, integrate by parts similarly:
    $
      -integral_(-oo)^0 phi(x) dif x = -([x phi(x)]_(-oo)^0 - integral_(-oo)^0 x phi'(x) dif x) = -integral_(-oo)^0 x phi'(x) dif x.
    $
    Adding the two halves:
    $
      integral_(bb(R)) "sign"(x) phi(x) dif x = -integral_(-oo)^0 x phi'(x) dif x - integral_0^oo x phi'(x) dif x = -integral_(bb(R)) abs(x) phi'(x) dif x,
    $
    which is exactly the weak derivative definition.
  ]
] <ex:weak-abs-x>

#example(name: "Weak Derivative of the Heaviside Function")[
  Let $H(x)$ be the Heaviside step function:
  $
    H(x) = cases(1 "if" x > 0, 0 "if" x < 0.).
  $
  The weak derivative of $H$ is the Dirac delta: $H' = delta$ in $cal(D)'(bb(R))$.

  #proof[
    For any $phi in cal(D)(bb(R))$:
    $
      integral_(bb(R)) H(x) phi'(x) dif x = integral_0^oo phi'(x) dif x = -phi(0).
    $
    Therefore:
    $
      -integral_(bb(R)) H(x) phi'(x) dif x = phi(0) = ⟨ delta, phi ⟩.
    $
    By #link(<def:weak-derivative>)[Definition 20.2], $H' = delta$ in the sense of distributions. Note that $delta$ is not a regular distribution (#link(<ex:delta-not-regular>)[Example 20.1]), so $H'$ cannot be represented by any locally integrable function.
  ]
] <ex:weak-heaviside>

#note[
  The Heaviside example is paradigmatic: the weak derivative framework allows us to differentiate discontinuous functions, with the result being a _distribution_ (not necessarily a function).
  This is impossible in classical analysis.
  For PDE theory, this means we can seek solutions in distribution spaces, dramatically enlarging the class of admissible solutions.
  The systematic study of function spaces built on weak derivatives — Sobolev spaces — is developed in Analyse Harmonique and Analyse Fonctionnelle; here we only establish the distribution-theoretic foundation.
]

= Convolution and Fundamental Solutions // 卷积与基本解

== Convolution and Approximation // 卷积与逼近

Convolution with smooth functions provides the primary tool for approximating distributions by smooth functions. This section develops the mollification technique, which is indispensable for PDE theory: it allows us to regularize rough data and construct smooth approximate solutions.

#definition(name: "Convolution of Functions")[
  Let $f in L^1_"loc"(bb(R)^n)$ and $g in cal(D)(bb(R)^n)$. The *convolution* $f * g$ is the function:
  $
    (f * g)(x) = integral_(bb(R)^n) f(y) g(x - y) dif y.
  $
  The integral is well-defined since $g$ has compact support. The result $f * g in C^(oo)(bb(R)^n)$, with derivatives:
  $
    partial^alpha (f * g) = f * (partial^alpha g).
  $
] <def:conv-function>

For distributions, we extend convolution by duality. If $T in cal(D)'(bb(R)^n)$ and $psi in cal(D)(bb(R)^n)$, the convolution $T * psi$ is defined as a smooth function.

#definition(name: "Convolution of a Distribution with a Test Function")[
  Let $T in cal(D)'(bb(R)^n)$ and $psi in cal(D)(bb(R)^n)$. The *convolution* $T * psi$ is the $C^oo$ function:
  $
    (T * psi)(x) = ⟨ T, psi(x - dot) ⟩,
  $
  where the distribution $T$ acts on the function $y |-> psi(x - y)$. Its derivatives satisfy:
  $
    partial^alpha (T * psi) = T * (partial^alpha psi).
  $
] <def:conv-distribution>

#note[
  The key property is that convolution with a smooth function _smooths_ a distribution: even if $T$ is highly singular (like $delta$), the convolution $T * psi$ is always $C^oo$. This is because the smoothness of $psi(x - y)$ as a function of $x$ transfers to the convolution.
]

#definition(name: "Standard Mollifier")[
  The *standard mollifier* is the function $rho in cal(D)(bb(R)^n)$ defined by:
  $
    rho(x) = cases(c exp(-1 / (1 - abs(x)^2)) "if" abs(x) < 1, 0 "if" abs(x) >= 1.,)
  $
  where $c > 0$ is chosen so that $integral_(bb(R)^n) rho(x) dif x = 1$. For $epsilon > 0$, define the rescaled mollifier:
  $
    rho_(epsilon)(x) = epsilon^(-n) rho(x / epsilon).
  $
  Then $"supp"(rho_epsilon) = overline(B(0, epsilon))$, $rho_epsilon >= 0$, and $integral rho_epsilon dif x = 1$ for all $epsilon > 0$.
] <def:mollifier>

The family $(rho_epsilon)_(epsilon > 0)$ is an _approximate identity_: as $epsilon -> 0$, the mollifier concentrates at the origin while maintaining unit mass. Convolving with $rho_epsilon$ produces smooth approximations that converge to the original distribution.

#theorem(name: "Mollifier Approximation")[
  Let $T in cal(D)'(bb(R)^n)$ and let $(rho_epsilon)_(epsilon > 0)$ be the standard mollifier family. Then:
  $
    T * rho_epsilon -> T quad text("in") quad cal(D)'(bb(R)^n) quad text("as") quad epsilon -> 0,
  $
  meaning $⟨ T * rho_epsilon, phi ⟩ -> ⟨ T, phi ⟩$ for all $phi in cal(D)(bb(R)^n)$.

  Moreover, if $T = T_f$ for $f in L^(p)(bb(R)^n)$ ($1 <= p < oo$), then $f * rho_epsilon -> f$ in $L^(p)(bb(R)^n)$.
] <thm:mollifier-approx>

#proof[
  *Step 1: Convergence in $cal(D)'(bb(R)^n)$.* For any $phi in cal(D)(bb(R)^n)$:
  $
    ⟨ T * rho_epsilon, phi ⟩ = integral_(bb(R)^n) (T * rho_epsilon)(x) phi(x) dif x.
  $
  By definition of $T * rho_epsilon$:
  $
    ⟨ T * rho_epsilon, phi ⟩ = integral (⟨ T_y, rho_(epsilon)(x - y) ⟩) phi(x) dif x = ⟨ T_y, integral rho_(epsilon)(x - y) phi(x) dif x ⟩ = ⟨ T, rho_epsilon * phi ⟩.
  $
  The classical result $rho_epsilon * phi -> phi$ in $cal(D)(bb(R)^n)$ (uniform convergence of all derivatives on compact sets) combined with the continuity of $T$ gives $⟨ T, rho_epsilon * phi ⟩ -> ⟨ T, phi ⟩$.

  *Step 2: $L^p$ convergence.* For $f in L^p$, the $L^p$ convergence $f * rho_epsilon -> f$ follows from Minkowski's integral inequality and the density of $C_(c)(bb(R)^n)$ in $L^(p)(bb(R)^n)$.
]

#corollary(name: "Density of Smooth Functions in $cal(D)'$")[
  Every distribution $T in cal(D)'(bb(R)^n)$ is the limit (in $cal(D)'$) of a sequence of $C^oo$ functions. Specifically, $T * rho_(1/j) in C^(oo)(bb(R)^n)$ and $T * rho_(1/j) -> T$ in $cal(D)'(bb(R)^n)$ as $j -> oo$.
] <cor:smooth-density-D-prime>

This density result is fundamental: it means we can approximate any distribution — no matter how singular — by smooth functions. In PDE theory, this allows us to first solve problems for smooth data and then pass to the limit.

#figure(
  image("img/mollifier-approx.svg", width: 85%),
  caption: [Mollification of the Heaviside function $H(x)$. *Left:* The discontinuous function $H(x)$ (blue) and the mollifier kernel $rho_(epsilon)(x)$ (red, dashed). *Right:* The convolution $H * rho_epsilon$ (green) is a smooth approximation of $H$; as $epsilon -> 0$, it converges pointwise to $H$ away from the jump.],
  placement: auto,
  supplement: [Fig.],
) <fig:mollifier-approx>

== Fundamental Solutions // 基本解

The concept of a fundamental solution transforms PDE theory: it reduces the problem of solving $P(partial) u = f$ to convolution. Every linear PDE with constant coefficients possesses a fundamental solution in the distributional sense — a fact that is far from obvious and constitutes one of the deepest results in the field.

#definition(name: "Fundamental Solution")[
  Let $P(partial) = sum_(abs(alpha) <= m) a_alpha partial^alpha$ be a linear differential operator with constant coefficients $a_alpha in bb(R)$. A distribution $E in cal(D)'(bb(R)^n)$ is called a *fundamental solution* of $P(partial)$ if:
  $
    P(partial) E = delta quad text("in") quad cal(D)'(bb(R)^n),
  $
  i.e., for all $phi in cal(D)(bb(R)^n)$:
  $
    ⟨ P(partial) E, phi ⟩ = phi(0).
  $
] <def:fundamental-solution>

If $E$ is a fundamental solution, then for any $f in cal(D)(bb(R)^n)$ the convolution $u = E * f$ satisfies $P(partial) u = f$ in the sense of distributions (see #link(<def:conv-distribution>)[Definition 20.1]). This reduces solving a PDE to computing a convolution — provided the fundamental solution is known.

The fundamental solution is not unique: if $E_1$ and $E_2$ are both fundamental solutions, then $P(partial)(E_1 - E_2) = 0$, so $E_1 - E_2$ solves the homogeneous equation. This freedom is exploited in applications by selecting the fundamental solution with the most convenient properties (causal, retarded, advanced, etc.).

#theorem(name: "Malgrange–Ehrenpreis Theorem")[
  Every linear differential operator $P(partial)$ with constant coefficients (not identically zero) possesses a fundamental solution $E in cal(D)'(bb(R)^n)$.
] <thm:malgrange-ehrenpreis>

This is a deep existence theorem; we omit the general proof (which requires tools from Fourier analysis on $cal(S)'$, treated in Analyse Harmonique). Instead, we verify it concretely by constructing fundamental solutions for the three central operators of PDE theory.

#example(name: "Fundamental Solution of the Laplace Operator")[
  For the Laplace operator $Delta = sum_(i=1)^n partial_(x_i)^2$, the fundamental solution is:

  For $n >= 3$:
  $
    E(x) = -1 / ((n - 2) omega_n) abs(x)^(2 - n),
  $
  where $omega_n = 2 pi^(n/2) / Gamma(n/2)$ is the surface area of the unit sphere $S^(n-1) subset bb(R)^n$.

  For $n = 2$:
  $
    E(x) = 1 / (2 pi) log abs(x).
  $
  In both cases, $Delta E = delta$ in $cal(D)'(bb(R)^n)$. The function $abs(x)^(2-n)$ (for $n >= 3$) is called the *Newtonian potential*.

  #proof[
    We treat $n >= 3$; the $n = 2$ case is analogous. Away from the origin, $E in C^oo$ and a direct computation shows $Delta abs(x)^(2-n) = 0$ for $x != 0$.

    For $phi in cal(D)(bb(R)^n)$, we evaluate $⟨ Delta E, phi ⟩ = ⟨ E, Delta phi ⟩$ by excising a small ball. Since $abs(x)^(2-n) in L^1_"loc"(bb(R)^n)$:
    $
      ⟨ E, Delta phi ⟩ = lim_(epsilon -> 0) (-1) / ((n - 2) omega_n) integral_(abs(x) > epsilon) abs(x)^(2 - n) Delta phi(x) dif x.
    $
    By Green's second identity on $Omega_epsilon = {x : abs(x) > epsilon}$:
    $
      integral_(Omega_epsilon) (abs(x)^(2 - n) Delta phi - phi Delta(abs(x)^(2 - n))) dif x = integral_(partial B(0, epsilon)) (abs(x)^(2 - n) (partial phi) / (partial nu) - phi (partial(abs(x)^(2 - n))) / (partial nu)) dif S(x),
    $
    where $nu$ is the _inward_ unit normal to $partial B(0, epsilon)$ (inward with respect to $Omega_epsilon$). Since $Delta abs(x)^(2-n) = 0$ in $Omega_epsilon$, the left side reduces to $integral_(Omega_epsilon) abs(x)^(2-n) Delta phi dif x$.

    On $partial B(0, epsilon)$: $abs(x)^(2-n) = epsilon^(2-n)$, and $(partial abs(x)^(2-n)) / (partial nu) = -(d / (dif r)) r^(2-n) |_(r = epsilon) = (n - 2) epsilon^(1 - n)$. Therefore:
    $
      integral_(partial B(0, epsilon)) (partial(abs(x)^(2 - n))) / (partial nu) phi dif S = (n - 2) epsilon^(1 - n) integral_(partial B(0, epsilon)) phi dif S -> (n - 2) epsilon^(1 - n) dot omega_n epsilon^(n - 1) phi(0) = (n - 2) omega_n phi(0)
    $
    as $epsilon -> 0$, using the mean value property of integrals over spheres. The other boundary term satisfies:
    $
      epsilon^(2 - n) integral_(partial B(0, epsilon)) (partial phi) / (partial nu) dif S -> 0
    $
    since $"supp"(phi)$ is bounded and $(partial phi)/(partial nu)$ is bounded.

    Combining:
    $
      ⟨ Delta E, phi ⟩ = (-1) / ((n - 2) omega_n) dot (-(n - 2) omega_n phi(0)) = phi(0).
    $
    Hence $Delta E = delta$.

    For $n = 2$: $E(x) = (1 / (2 pi)) log abs(x)$. The proof is analogous: $Delta log abs(x) = 0$ for $x != 0$, and the boundary integral on $partial B(0, epsilon)$ gives $(d / (dif r)) log r |_(r = epsilon) = 1 / epsilon$, so $integral_(partial B(0, epsilon)) (1 / epsilon) phi dif S -> 2 pi phi(0)$, yielding $⟨ Delta E, phi ⟩ = (1 / (2 pi)) dot 2 pi phi(0) = phi(0)$.
  ]
] <ex:fund-laplace>

#example(name: "Fundamental Solution of the Heat Operator")[
  For the heat operator $partial_t - Delta_x$ on $bb(R)^(1+n)$ with coordinates $(t, x) in bb(R) times bb(R)^n$, the fundamental solution is the *heat kernel*:
  $
    E(x, t) = cases(1 / (4 pi t)^(n/2) exp(-abs(x)^2 / (4 t)) "if" t > 0, 0 "if" t < 0.)
  $
  Then $(partial_t - Delta_x) E = delta$ in $cal(D)'(bb(R)^(1+n))$, where $delta = delta_(0, 0)$ is the delta at the origin of spacetime.

  #proof[
    For $t > 0$, $E in C^oo$ and satisfies the classical heat equation $(partial_t - Delta_x) E = 0$ (direct verification by computing partial derivatives of the Gaussian). For $t < 0$, $E = 0$.

    For $phi in cal(D)(bb(R)^(1+n))$:
    $
      ⟨ (partial_t - Delta) E, phi ⟩ = -⟨ E, (partial_t + Delta) phi ⟩ = -integral_0^oo integral_(bb(R)^n) E(x, t) ((partial_t + Delta_x) phi)(t, x) dif x dif t.
    $
    Since $E$ is smooth for $t > 0$ and decays rapidly in $x$, we integrate by parts in $t$ over $(0, oo)$:
    $
      -integral_0^oo integral E ((partial phi)/(partial t)) dif x dif t = integral_0^oo integral ((partial E)/(partial t)) phi dif x dif t + integral_(bb(R)^n) E(x, 0^+) phi(x, 0) dif x.
    $
    The spatial integration by parts gives $-integral E Delta phi dif x dif t = integral (Delta E) phi dif x dif t$ (boundary terms in $x$ vanish by rapid decay). Since $E_t = Delta E$ for $t > 0$, the volume integrals cancel, leaving:
    $
      ⟨ (partial_t - Delta) E, phi ⟩ = integral_(bb(R)^n) E(x, 0^+) phi(x, 0) dif x.
    $
    As $t -> 0^+$, the heat kernel $E(dot, t) -> delta$ in $cal(D)'(bb(R)^n)$ (it is an approximate identity: $E >= 0$, $integral E dif x = 1$ for all $t > 0$, and $"supp"(E(dot, t))$ concentrates at the origin). Therefore:
    $
      integral_(bb(R)^n) E(x, 0^+) phi(x, 0) dif x = phi(0, 0).
    $
    Hence $(partial_t - Delta) E = delta_(0,0)$.
  ]
] <ex:fund-heat>

#example(name: "Fundamental Solution of the Wave Operator")[
  For the wave operator $square = (partial^2)/(partial t^2) - Delta_x$ on $bb(R)^(1+n)$, the fundamental solution depends on the spatial dimension in a qualitatively different way.

  For $n = 1$:
  $
    E(x, t) = 1/2 H(t) H(t^2 - x^2) = cases(1/2 "if" t > abs(x), 0 "if" t < abs(x).),
  $
  where $H$ is the Heaviside function (#link(<ex:weak-heaviside>)[Example 20.2]). The support of $E$ is the forward light cone ${(t, x) : t >= abs(x)}$.

  For $n = 3$:
  $
    E(x, t) = 1 / (4 pi t) delta(t - abs(x)) H(t),
  $
  supported on the _surface_ of the forward light cone.

  For general odd $n >= 3$, $E$ involves the derivative $partial_t^((n-3)/2)$ of a distribution supported on the light cone. For general even $n >= 2$, $E$ is supported on the _entire interior_ of the forward light cone.

  We verify $square E = delta$ for $n = 1$ in detail, as the key mechanism already appears in this simplest case.

  #proof[
    For $n = 1$, $E(x, t) = (1/2) H(t - abs(x))$. For $phi in cal(D)(bb(R)^2)$:
    $
      ⟨ square E, phi ⟩ = ⟨ E, square phi ⟩ = 1/2 integral_0^oo (integral_(-t)^t ((partial^2 phi)/(partial t^2) - (partial^2 phi)/(partial x^2)) dif x) dif t.
    $

    *Step 1: The $(partial^2)/(partial t^2)$ integral.* For fixed $t > 0$, integrate in $t$ over $(0, oo)$ by parts. On each half-line:
    $
      integral_0^oo integral_x^oo (partial^2 phi)/(partial t^2) dif t dif x = -integral_0^oo (partial phi(x, x))/(partial t) dif x
    $
    (since $phi$ has compact support, $phi_t (x, t) -> 0$ as $t -> oo$). Similarly:
    $
      integral_0^oo integral_(-oo)^(-x) (partial^2 phi)/(partial t^2) dif t dif x = -integral_(-oo)^0 (partial phi(-x, -x))/(partial t) dif x.
    $
    Substituting $x -> -x$ in the second integral:
    $
      integral_0^oo integral_(-t)^t (partial^2 phi)/(partial t^2) dif x dif t = -integral_0^oo (partial phi(x, x))/(partial t) dif x - integral_0^oo (partial phi(-x, x))/(partial t) dif x.
    $

    *Step 2: The $(partial^2)/(partial x^2)$ integral.* For fixed $t$:
    $
      integral_(-t)^t (partial^2 phi)/(partial x^2) dif x = (partial phi(t, t))/(partial x) - (partial phi(-t, t))/(partial x).
    $
    So:
    $
      integral_0^oo integral_(-t)^t (partial^2 phi)/(partial x^2) dif x dif t = integral_0^oo (partial phi(t, t))/(partial x) dif t - integral_0^oo (partial phi(-t, t))/(partial x) dif t.
    $

    *Step 3: Combining.* Let $A = integral_0^oo phi_t (x, x) dif x$ and $B = integral_0^oo phi_x (x, x) dif x$. Since $(d / (dif x)) phi(x, x) = phi_x (x, x) + phi_t (x, x)$:
    $
      A + B = integral_0^oo (d / (dif x)) phi(x, x) dif x = phi(oo, oo) - phi(0, 0) = -phi(0, 0).
    $
    Similarly, let $C = integral_0^oo phi_t (-x, x) dif x$ and $D = integral_0^oo phi_x (-x, x) dif x$. Since $(d / (dif x)) phi(-x, x) = phi_x (-x, x) - phi_t (-x, x)$:
    $
      D - C = integral_0^oo (d / (dif x)) phi(-x, x) dif x = phi(-oo, oo) - phi(0, 0) = -phi(0, 0).
    $

    From Steps 1 and 2:
    $
      2 ⟨ square E, phi ⟩ = -(A + C) - (B - D) = -(A + B) - (C - D) = phi(0, 0) + phi(0, 0) = 2 phi(0, 0).
    $
    Hence $⟨ square E, phi ⟩ = phi(0, 0)$, i.e., $square E = delta_(0, 0)$.
  ]
] <ex:fund-wave>

#note[
  The three fundamental solutions reveal fundamentally different propagation behaviors, reflecting *Classification of Second-Order PDEs*:

  - *Laplace* ($Delta$): $E$ is supported on _all_ of $bb(R)^n$ — elliptic equations have infinite propagation in all directions; disturbances are felt everywhere instantaneously.
  - *Heat* ($partial_t - Delta$): $E$ is supported on ${t >= 0}$ — parabolic equations have infinite spatial propagation speed but respect the arrow of time (irreversibility).
  - *Wave* ($(partial^2)/(partial t^2) - Delta$): $E$ is supported on the forward light cone ${t >= abs(x)}$ — hyperbolic equations respect finite propagation speed and causality.

  Moreover, the wave fundamental solution reveals a striking dimensional dichotomy: for odd $n$, $E$ is supported on the _surface_ of the light cone (sharp signals — the *strong Huygens' principle*); for even $n$, $E$ fills the _interior_ (after-effects — the *weak Huygens' principle*). This is explored in detail in *Finite Propagation Speed and Dispersive Decay*.
]

= Sobolev Spaces // 索伯列夫空间

The distribution theory of *Distributions and Weak Derivatives* extends classical analysis by allowing differentiation of non-smooth functions, but it does not provide a function space framework suitable for PDE theory. Sobolev spaces fill this gap: they are Banach spaces built from weak derivatives, equipped with completeness properties that make them the natural setting for existence and regularity theory.

== Definition and Basic Properties // 定义与基本性质

#definition(name: "Sobolev Spaces $W^(k,p)$")[
  For $k >= 0$ and $1 <= p <= oo$, the space $W^(k,p) (Omega)$ consists of all $u in L^p (Omega)$ whose weak derivatives $partial^alpha u$ (#link(<def:weak-derivative>)[*Weak Derivatives*]) belong to $L^p (Omega)$ for every multi-index $alpha$ with $abs(alpha) <= k$, with the norm
  $
    ||u||_(W^(k,p)) = (sum_(abs(alpha) <= k) integral_Omega abs(partial^alpha u)^p dif x)^(1/p), quad 1 <= p < oo,
  $
  and the essential-supremum norm for $p = oo$. For $p = 2$ we write $H^k (Omega) = W^(k,2) (Omega)$.
] <def:sobolev-wkp>

#proposition(name: "Completeness of $W^(k,p)$")[
  The space $W^(k,p) (Omega)$ is a Banach space for all $k >= 0$ and $1 <= p <= oo$.
] <prop:sobolev-complete>

#proof[
  If $(u_j)$ is a Cauchy sequence in $W^(k,p)$, then for each $abs(alpha) <= k$, $(partial^alpha u_j)$ is Cauchy in $L^p (Omega)$. By completeness of $L^p$, there exist $v_alpha in L^p (Omega)$ with $partial^alpha u_j -> v_alpha$. We must show $v_alpha = partial^alpha v_0$ weakly for $u_0 := v_(0)$. For $phi in C_c^oo (Omega)$, the definition of weak derivative gives
  $
    integral_Omega v_0 partial^alpha phi dif x = lim_j integral_Omega u_j partial^alpha phi dif x = (-1)^(abs(alpha)) lim_j integral_Omega phi partial^alpha u_j dif x = (-1)^(abs(alpha)) integral_Omega phi v_alpha dif x,
  $
  so $v_alpha$ is the weak derivative of $v_0$. Hence $u_j -> v_0$ in $W^(k,p)$.
]

#proposition(name: "Density of $C_c^oo$ in $W^(k,p)$")[
  The space $C_c^oo (Omega)$ is dense in $W^(k,p) (Omega)$ for all $1 <= p < oo$.
] <prop:c-c-density>

#proof[
  Given $u in W^(k,p)$, mollify: $u * rho_epsilon in C_c^oo (Omega_epsilon)$ and $partial^alpha (u * rho_epsilon) = (partial^alpha u) * rho_epsilon$. By the mollifier approximation theorem (#link(<thm:mollifier-approx>)[*Convolution and Approximation*]), $partial^alpha (u * rho_epsilon) -> partial^alpha u$ in $L^p$ as $epsilon -> 0$, giving convergence in $W^(k,p)$.
]

#example(name: "Sobolev Space $H^1 (Omega)$")[
  The space $H^1 (Omega) = W^(1,2) (Omega)$ consists of functions $u in L^2 (Omega)$ with $nabla u in L^2 (Omega)$, with norm
  $
    ||u||_(H^1) = (integral_Omega (abs(u)^2 + abs(nabla u)^2) dif x)^(1/2).
  $
  The subspace $H_0^1 (Omega)$ is the closure of $C_c^oo (Omega)$ in $H^1 (Omega)$.
] <ex:sobolev-h1>

== Embedding Theorems // 嵌入定理

#theorem(name: "Sobolev Inequality")[
  Let $1 <= p < n$. There exists a constant $C = C (n, p)$ such that for every $u in C_c^oo (bb(R)^n)$,
  $
    ||u||_(L^(p^*)) <= C ||nabla u||_(L^p), quad p^* = n p / (n - p).
  $
  Moreover, $C_c^oo (bb(R)^n)$ is dense in $W^(1,p) (bb(R)^n)$, so the inequality extends to all of $W^(1,p) (bb(R)^n)$.
] <thm:sobolev-inequality>

#note[
  The exponent $p^* = n p / (n - p)$ is called the *Sobolev conjugate*. The inequality says that $W^(1,p) (bb(R)^n)$ embeds continuously into $L^(p^*) (bb(R)^n)$. For $p > n$, every function in $W^(1,p) (bb(R)^n)$ is Hölder continuous.
]

#theorem(name: "Rellich-Kondrachov Compact Embedding")[
  Let $1 <= p < n$ and let $Omega subset bb(R)^n$ be a bounded domain with Lipschitz boundary. The embedding
  $
    W^(1,p) (Omega) subset L^q (Omega), quad 1 <= q < p^*,
  $
  is compact.
] <thm:rellich-kondrachov>

#note[
  This is a cornerstone result: bounded sequences in $W^(1,p)$ have strongly convergent subsequences in $L^q$ for $q < p^*$. It is used in the direct method of the calculus of variations and in the Galerkin method for parabolic problems (*Dirichlet and Neumann Problems*).
]

== Trace Theory // 迹理论

#definition(name: "Trace Operator")[
  Let $Omega subset bb(R)^n$ be a bounded domain with $C^1$ boundary. The *trace operator* $gamma: W^(1,p) (Omega) -> L^p (partial Omega)$ is defined by
  $
    gamma (u) = u |_(partial Omega) quad text("for") u in C^oo (overline(Omega)),
  $
  extended to all of $W^(1,p) (Omega)$ by density of $C^oo (overline(Omega))$ in $W^(1,p) (Omega)$.
] <def:trace-operator>

#theorem(name: "Trace Theorem")[
  Let $Omega$ be bounded with $C^1$ boundary. The trace operator satisfies:
  1. $gamma: W^(1,p) (Omega) -> L^p (partial Omega)$ is continuous.
  2. For $k >= 1$, the trace extends to $W^(k,p) (Omega) -> W^(k - 1/p, p) (partial Omega)$.
  3. The range of $gamma$ on $W^(1,p) (Omega)$ is a proper subspace of $L^p (partial Omega)$.
] <thm:trace-theorem>

#note[
  The fractional-order Sobolev space $W^(s,p) (partial Omega)$ on the boundary (where $s = k - 1/p$) encodes the optimal regularity of boundary data. For the Dirichlet problem, the boundary data $g$ must lie in the trace space for the solution to belong to $W^(k,p) (Omega)$. This is why the boundary regularity theorem (*Boundary Regularity*) requires $g in H^(k + 3/2) (partial Omega)$.
]


#part("Elliptic Theory") // 椭圆型方程理论
= Boundary Value Problems for Elliptic Equations // 椭圆型方程边值问题

The classical theory of *Laplace's Equation and Harmonic Functions* settles uniqueness and stability by the maximum principle, and existence only on a ball, through an explicit kernel.
Modern PDE theory works instead with *weak solutions* in Sobolev spaces, where existence follows from the Lax--Milgram theorem and no maximum principle is needed.
This chapter develops the Dirichlet, Neumann and Robin problems in that framework, closing the existence gap left open there.
The only Hilbert-space tool required is the Lax--Milgram theorem, stated and proved below; the variational reading of the same problems closes the section.

== Dirichlet Problem: Weak Formulation // 狄利克雷问题：弱形式

The problem itself — equation, boundary data, and the distinction between a classical and a weak solution — is stated in *The Dirichlet Problem*.
Here the solution is sought in $H^1 (Omega)$ instead, and the boundary condition is read in the trace sense.

#definition(name: "The Spaces $H^1 (Omega)$ and $H_0^1 (Omega)$")[
  The space $H^1 (Omega) = W^(1,2) (Omega)$ is the Sobolev space of #link(<def:sobolev-wkp>)[*Sobolev Spaces*], with the norm written in the notation of this chapter as
  $
    ||u||_(H^1) = (integral_Omega (abs(u)^2 + abs(nabla u)^2) dif x)^(1/2).
  $
  The subspace $H_0^1 (Omega)$ is the closure of $C_c^oo (Omega)$ in $H^1 (Omega)$; for Lipschitz $partial Omega$ it consists, by #link(<thm:trace-theorem>)[the trace theorem], of the functions whose trace on $partial Omega$ vanishes.
] <def:sobolev-h1>

The analytic facts needed below are proved in *Sobolev Spaces*: completeness (#link(<prop:sobolev-complete>)[*Definition and Basic Properties*]), the Sobolev inequality (#link(<thm:sobolev-inequality>)[*Embedding Theorems*]), the Rellich--Kondrachov theorem (#link(<thm:rellich-kondrachov>)[*Embedding Theorems*]) and the trace theorem (#link(<thm:trace-theorem>)[*Trace Theory*]).

#proposition(name: "Poincaré's Inequality")[
  Let $Omega subset bb(R)^n$ be a bounded domain. There exists a constant $C = C (Omega)$ such that for every $u in H_0^1 (Omega)$,
  $
    integral_Omega abs(u)^2 dif x <= C integral_Omega abs(nabla u)^2 dif x.
  $
  Consequently, $||nabla u||_(L^2)$ is an equivalent norm on $H_0^1 (Omega)$.
] <prop:poincare-inequality>

#proof[
  Since $Omega$ is bounded, it lies in a box with sides parallel to the axes; let $L$ be the length of the first side.
  Extend $u in C_c^oo (Omega)$ by zero and write $x' = (x_2, dots, x_n)$.
  For $x in Omega$,
  $
    abs(u (x))^2 = (integral_(-oo)^(x_1) (partial u)/(partial x_1) (t, x') dif t)^2 <= L integral_(-oo)^(x_1) abs((partial u)/(partial x_1) (t, x'))^2 dif t
  $
  by Cauchy--Schwarz.
  Integrating in $x_1$ over the first side of the box and then in $x'$ gives
  $
    integral_Omega abs(u)^2 dif x <= L^2 integral_Omega abs(nabla u)^2 dif x.
  $
  For $u in H_0^1 (Omega)$ the inequality follows by density of $C_c^oo (Omega)$ in $H_0^1 (Omega)$, since both sides are continuous in the $H^1$ norm.
]

#theorem(name: "Lax--Milgram Theorem")[
  Let $H$ be a Hilbert space and $B: H times H -> bb(R)$ a bilinear form that is *bounded* and *coercive*: there exist constants $alpha, beta > 0$ such that
  $
    abs(B (u, v)) <= beta ||u|| ||v||, quad B (u, u) >= alpha ||u||^2 quad "for all" u, v in H.
  $
  Then for every bounded linear functional $F: H -> bb(R)$ there exists a unique $u in H$ with
  $
    B (u, v) = F (v) quad "for all" v in H.
  $
] <thm:lax-milgram>

This is the engine of every existence statement below: it converts coercivity of the energy into a solution of the weak problem, and it is the abstract form of the Dirichlet principle proved in *The Dirichlet Principle*.

#proof[
  For fixed $u in H$ the map $v |-> B (u, v)$ is a bounded linear functional, so by the Riesz representation theorem there is a unique $A u in H$ with $B (u, v) = ⟨ A u, v ⟩$ for all $v in H$; the map $A: H -> H$ is linear and bounded, with $||A u|| <= beta ||u||$.
  Coercivity gives $⟨ A u, u ⟩ >= alpha ||u||^2$, hence $||A u|| >= alpha ||u||$: the operator $A$ is injective and has closed range.
  The range is dense as well, because an element $w$ orthogonal to it satisfies $B (u, w) = 0$ for every $u in H$, and $u = w$ gives $alpha ||w||^2 <= B (w, w) = 0$, so $w = 0$.
  Hence $A$ is an isomorphism of $H$ onto $H$ with $||A^(-1)|| <= 1 / alpha$.
  If $F^sharp$ denotes the Riesz vector of $F$, then $u = A^(-1) F^sharp$ satisfies $B (u, v) = ⟨ F^sharp, v ⟩ = F (v)$ for all $v$, with $||u|| <= ||F|| / alpha$, and injectivity of $A$ gives uniqueness.
]

#definition(name: "Weak Solution of the Dirichlet Problem")[
  Let $f in L^2 (Omega)$ and $g in H^1 (Omega)$. A function $u in H^1 (Omega)$ with $u - g in H_0^1 (Omega)$ is a *weak solution* of the Dirichlet problem if
  $
    integral_Omega nabla u dot nabla v dif x = integral_Omega f v dif x quad "for all" v in H_0^1 (Omega).
  $
  The boundary condition $u = g$ on $partial Omega$ is understood in the trace sense (for $g in H^1 (Omega)$).
] <def:weak-dirichlet>

#theorem(name: "Existence and Uniqueness for the Dirichlet Problem")[
  Let $Omega subset bb(R)^n$ be a bounded domain with Lipschitz boundary and $f in L^2 (Omega)$.
  For every $g in H^1 (Omega)$ the weak Dirichlet problem has a unique solution $u in H^1 (Omega)$, and
  $
    ||u||_(H^1) <= C (||f||_(L^2) + ||g||_(H^1))
  $
  for a constant $C = C (Omega)$.
] <thm:dirichlet-existence>

#proof[
  *Step 1: Reduce to homogeneous data.* Let $w = u - g$. Then $w in H_0^1 (Omega)$ and $w$ solves the weak problem with right-hand side
  $
    F (v) = integral_Omega f v dif x - integral_Omega nabla g dot nabla v dif x,
  $
  which is a bounded linear functional on $H_0^1 (Omega)$ (by Cauchy--Schwarz and Poincaré's inequality).

  *Step 2: Apply Lax--Milgram.* On $H = H_0^1 (Omega)$ equip the inner product $⟨ u, v ⟩ = integral_Omega nabla u dot nabla v dif x$. The form $B (u, v) = ⟨ u, v ⟩$ is bounded ($abs(B (u, v)) <= ||nabla u||_(L^2) ||nabla v||_(L^2)$) and coercive: by Poincaré's inequality $||u||_(L^2) <= C^(1/2) ||nabla u||_(L^2)$, so
  $
    B (u, u) = ||nabla u||_(L^2)^2 >= 1/(1 + C) ||u||_(H^1)^2.
  $
  Lax--Milgram yields a unique $w$, hence a unique $u = w + g$.

  *Step 3: Estimate.* Applying the bound $||w||_(H^1) <= (1/alpha) ||F||$ and the explicit bound on $F$ gives the stated estimate for $u$.
]

#note(title: "Consistency with the classical formulation")[
  The two notions agree whenever both make sense: a weak solution lying in $C^2 (Omega) inter C^1 (overline(Omega))$, with $f$ continuous on $overline(Omega)$, satisfies $-Delta u = f$ pointwise, because integrating the weak identity by parts gives $integral_Omega (-Delta u - f) v dif x = 0$ for every $v in C_c^oo (Omega)$.
  The same integration by parts, this time keeping the boundary term, identifies the classical Neumann and Robin problems of *The Neumann Problem* and *Robin and Mixed Conditions* with their weak forms.
  *Regularity Theory* closes the loop in the other direction: weak solutions are classical as soon as the data are smooth enough.
]

== Neumann Problem: Weak Formulation // 纽曼问题：弱形式

#definition(name: "Weak Formulation of the Neumann Problem")[
  Let $Omega subset bb(R)^n$ be a bounded domain with Lipschitz boundary and let $f in L^2 (Omega)$, $g in L^2 (partial Omega)$ be given.
  A function $u in H^1 (Omega)$ is a *weak solution* of the Neumann problem if
  $
    integral_Omega nabla u dot nabla v dif x = integral_Omega f v dif x + integral_(partial Omega) g v dif S quad "for all" v in H^1 (Omega).
  $
] <def:neumann-problem-weak>

The classical statement, the compatibility condition and uniqueness up to a constant are proved in *The Neumann Problem*; the weak formulation is obtained from it by the same integration by parts, and the boundary condition is then read in the trace sense.

#theorem(name: "Existence for the Neumann Problem")[
  Assume the compatibility condition holds. Then the Neumann problem has a unique solution in the space ${u in H^1 (Omega) : integral_Omega u dif x = 0}$.
] <thm:neumann-existence>

#proof[
  *Step 1: solve on the mean-zero subspace.* On $H = {v in H^1 (Omega) : integral_Omega v dif x = 0}$ the form $B (u, v) = integral_Omega nabla u dot nabla v dif x$ is coercive: #link(<prop:poincare-inequality>)[Poincaré's inequality] holds for mean-zero functions as well, the box argument being applied to the differences $u (x) - u (y)$ and averaged over $y in Omega$, so $||u||_(L^2) <= C ||nabla u||_(L^2)$ for $u in H$.
  The functional $F (v) = integral_Omega f v dif x + integral_(partial Omega) g v dif S$ is bounded on $H$ by Cauchy--Schwarz and the #link(<thm:trace-theorem>)[trace theorem], so Lax--Milgram gives a unique $u in H$ with $B (u, v) = F (v)$ for every $v in H$.

  *Step 2: remove the restriction.* Write an arbitrary $v in H^1 (Omega)$ as $v = overline(v) + c$, with $overline(v) in H$ and $c = |Omega|^(-1) integral_Omega v dif x$.
  Since $B (u, 1) = 0$ and, by the compatibility condition, $F (1) = 0$, one finds $B (u, v) = B (u, overline(v)) = F (overline(v)) = F (v)$, so the identity holds on all of $H^1 (Omega)$.
]

== Robin and Mixed Conditions // Robin 与混合边界条件

#definition(name: "The Robin Problem")[
  Let $sigma in L^oo (partial Omega)$ with $sigma >= 0$ and $integral_(partial Omega) sigma dif S > 0$, and let $f$ and $g$ be given functions.
  The *Robin problem* is to find $u$ with
  $
    -Delta u = f quad "in" Omega, quad (partial u)/(partial nu) + sigma u = g quad "on" partial Omega.
  $
] <def:robin-problem>

Multiplying by a test function, integrating by parts and replacing $(partial u)/(partial nu)$ by $g - sigma u$ gives the weak formulation: find $u in H^1 (Omega)$ with
$
  integral_Omega nabla u dot nabla v dif x + integral_(partial Omega) sigma u v dif S = integral_Omega f v dif x + integral_(partial Omega) g v dif S
$
for every $v in H^1 (Omega)$.
This is the form used below.

#theorem(name: "Existence and Uniqueness for the Robin Problem")[
  Let $Omega$ be a bounded Lipschitz domain, $f in L^2 (Omega)$, $g in L^2 (partial Omega)$, and $sigma$ as above. Then the Robin problem has a unique weak solution $u in H^1 (Omega)$.
] <thm:robin-existence>

#proof[
  Apply Lax--Milgram on $H = H^1 (Omega)$ with
  $
    B (u, v) = integral_Omega nabla u dot nabla v dif x + integral_(partial Omega) sigma u v dif S.
  $
  Boundedness follows from Cauchy--Schwarz and the #link(<thm:trace-theorem>)[trace theorem].

  Coercivity is the only point that needs an argument, since $B$ is not coercive on $L^2$ alone.
  Suppose it fails: then there are $u_k$ with $||u_k||_(H^1) = 1$ and $B (u_k, u_k) -> 0$, so that $||nabla u_k||_(L^2) -> 0$ and $integral_(partial Omega) sigma u_k^2 dif S -> 0$.
  The sequence is bounded in $H^1$, so by the #link(<thm:rellich-kondrachov>)[Rellich--Kondrachov theorem] a subsequence converges strongly in $L^2 (Omega)$; together with $nabla u_k -> 0$ this makes it converge in $H^1$ to a constant $c$, and $||u_k||_(H^1) = 1$ gives $c != 0$.
  But $integral_(partial Omega) sigma u_k^2 dif S -> c^2 integral_(partial Omega) sigma dif S$, which is strictly positive because $c != 0$ and $integral_(partial Omega) sigma dif S > 0$ — a contradiction.
]

#note(title: "Mixed boundary conditions")[
  One may prescribe Dirichlet data on a part $Gamma_D$ of the boundary and Neumann or Robin data on the remainder $Gamma_N$.
  The weak formulation is the same, with the test space $H_(Gamma_D)^1 = {v in H^1 (Omega) : v = 0 "on" Gamma_D}$, and existence follows from Lax--Milgram under the analogous coercivity assumption.
  The boundary terms are legitimate by the #link(<thm:trace-theorem>)[trace theorem].
]

== The Dirichlet Principle // 狄利克雷原理

The weak solution of the Dirichlet problem has been obtained above by functional analysis.
The same object admits a second characterisation, which is historically the older one: it is the configuration of least total potential energy among the admissible functions.
The variational statement and the boundary value problem are two descriptions of one solution, and passing between them costs a single integration by parts.

#note(title: "Why the admissible class changes")[
  The classical form of the principle is stated on
  $
    V_0 = {v in C^2 (Omega) inter C^1 (overline(Omega)) : v = 0 "on" partial Omega},
  $
  and it asserts that a classical solution minimises the energy $E$ of the theorem below over $g + V_0$, and conversely that every minimiser in that class solves the equation — the converse requiring $u in C^2$ in order to extract the equation from the first variation.
  What this statement cannot supply is the existence of the minimiser: $V_0$ is not complete for the energy norm, and a minimising sequence need not converge in it.
  Replacing $V_0$ by $H_0^1 (Omega)$ repairs exactly that point — the class is complete and $E$ is coercive on it, so the minimiser exists — while the first variation remains available, because $C_c^oo (Omega)$ is dense in $H_0^1 (Omega)$.
  This is why the principle is proved below in $H_0^1 (Omega)$ and why its classical form is recorded as motivation rather than as a theorem.
]

#theorem(name: "Dirichlet's Principle")[
  Let $Omega$ be bounded, $f in L^2 (Omega)$, and $g in H^1 (Omega)$. A function $u in H^1 (Omega)$ with $u - g in H_0^1 (Omega)$ minimises the energy functional
  $
    E (v) = 1/2 integral_Omega abs(nabla v)^2 dif x - integral_Omega f v dif x
  $
  over the affine space $g + H_0^1 (Omega)$ if and only if $u$ is the weak solution of the Dirichlet problem.
] <thm:dirichlet-principle>

#proof[
  For $w in H_0^1 (Omega)$ the map $t |-> E (u + t w)$ is a quadratic polynomial whose second derivative is $2 integral_Omega abs(nabla w)^2 dif x >= 0$, hence it is convex; its derivative at $0$, that is, the first variation of $E$ at $u$ along $w$ (*Variational Method and First Variation* in Mécanique analytique), is
  $
    E' (u) [w] = integral_Omega nabla u dot nabla w dif x - integral_Omega f w dif x.
  $
  If $u$ is a minimiser then $E' (u) [w] = 0$ for every $w in H_0^1 (Omega)$, which is exactly the weak formulation.
  Conversely, if the identity holds then
  $
    E (u + w) - E (u) = 1/2 integral_Omega abs(nabla w)^2 dif x >= 0 quad "for every" w in H_0^1 (Omega),
  $
  so $u$ minimises $E$ over $g + H_0^1 (Omega)$; strict convexity makes the minimiser unique, and its existence is that of #link(<thm:dirichlet-existence>)[*Existence and Uniqueness for the Dirichlet Problem*].
]

#note[
  The energy viewpoint and the maximum principle are complementary tools.
  The maximum principle (*Laplace's Equation and Harmonic Functions*) is pointwise, quantitative, and needs only $C^2$; the energy method yields existence in the weak framework and is the starting point for numerical approximation (Ritz--Galerkin).
  The Dirichlet principle also identifies the weak solution as the least-energy representative among the functions with the given boundary data, a characterisation that extends to parabolic problems in Part V.
]

Boundary data that are not imposed on the admissible class emerge from the first variation by themselves, and the Neumann problem is the model case.

#theorem(name: "The Neumann Problem as a Free Minimisation")[
  Let $f in L^2 (Omega)$, $g in L^2 (partial Omega)$ and
  $
    J (v) = 1/2 integral_Omega abs(nabla v)^2 dif x - integral_Omega f v dif x - integral_(partial Omega) g v dif S.
  $
  Then $u in H^1 (Omega)$ is a weak solution of the Neumann problem (*Neumann Problem: Weak Formulation*) if and only if $J (u) <= J (v)$ for every $v in H^1 (Omega)$.
] <thm:neumann-variational>

#proof[
  For $w in H^1 (Omega)$,
  $
    J (u + w) - J (u) = 1/2 integral_Omega abs(nabla w)^2 dif x + integral_Omega nabla u dot nabla w dif x - integral_Omega f w dif x - integral_(partial Omega) g w dif S,
  $
  so the last three terms are the first variation of $J$ at $u$ along $w$.
  If $u$ solves the Neumann problem they vanish for every $w$, and then $J (u + w) >= J (u)$.
  Conversely, if $u$ minimises, the function $t |-> J (u + t w)$ has a minimum at $t = 0$ for every $w$, so its derivative there vanishes, which is the weak formulation.
]

#note(title: "Essential versus natural boundary conditions")[
  The two principles differ in where the boundary condition enters.
  In Dirichlet's principle the value $u = g$ is built into the admissible class and the variation $w$ vanishes on $partial Omega$, so no boundary term survives: the condition is *essential*.
  In the Neumann principle nothing is imposed on the class, the boundary term $integral_(partial Omega) (partial u)/(partial nu) w dif S$ survives the integration by parts, and requiring it to balance $integral_(partial Omega) g w dif S$ is exactly what produces $(partial u)/(partial nu) = g$: the condition is *natural*, in the sense of *Natural Boundary Conditions (Free Endpoints)* in Mécanique analytique.
]

#note(title: "Solvability, seen variationally")[
  The Neumann principle also explains the compatibility condition of *The Neumann Problem*.
  Replacing $v$ by $v + c$ changes $J$ by $-c (integral_Omega f dif x + integral_(partial Omega) g dif S)$, so $J$ is unbounded below — and has no minimiser — unless that bracket vanishes.
  When it does vanish, $J$ is invariant under translations and the minimisers form a line, which is the freedom left by the Neumann problem.
]

= Green Functions and Representation // 格林函数与表示

The fundamental solution of the Laplacian was constructed in #link(<ex:fund-laplace>)[*Fundamental Solutions*]: it is the Newtonian potential $Gamma$, satisfying $Delta Gamma = delta$ on $bb(R)^n$.
For a bounded domain, the *Green function* modifies $Gamma$ by a harmonic correction so that it vanishes on the boundary; it then encodes the solution of the Dirichlet problem through an explicit representation formula.
The classical theory of *Laplace's Equation and Harmonic Functions* supplies the maximum principle, the uniqueness theorem, and the Poisson kernel of a ball; what is added here is the Green function of an arbitrary domain and the representation formula it produces.

== Green's Function Construction // 格林函数的构造

#definition(name: "Green's Function of a Domain")[
  Let $Omega subset bb(R)^n$ be a bounded domain with smooth boundary and let $Gamma$ be the fundamental solution of the Laplacian (#link(<ex:fund-laplace>)[*Fundamental Solutions*]):
  $
    Gamma (x) = cases(
      -1 / ((n - 2) omega_n) abs(x)^(2 - n) "if" n >= 3,
      1 / (2 pi) log abs(x) "if" n = 2,
    )
  $
  For each fixed $y in Omega$, the *Green function* of $Omega$ is
  $
    G (x, y) = Gamma (x - y) - h^y (x), quad x in Omega backslash {y},
  $
  where $h^y$ is the harmonic function on $Omega$ whose boundary values are those of $Gamma (dot - y)$.
] <def:green-function>

Since $Delta Gamma = delta$ and $h^y$ is harmonic, the function $G$ is characterised by
$
  Delta_x G (dot, y) = delta_y quad "in" Omega, quad G (dot, y) = 0 quad "on" partial Omega,
$
the singularity at $y$ being exactly that of $Gamma$.

The correction $h^y$ exists because the Dirichlet problem is uniquely solvable (*The Dirichlet Problem*).
Existence on a general domain is proved in *Boundary Value Problems for Elliptic Equations* and upgraded to a classical solution in *Regularity Theory*; on a ball the correction is explicit, and the computation is carried out in *The Poisson Kernel as a Normal Derivative*.

#note[
  The correction term is chosen so that $G$ vanishes on the boundary, while the singularity at $y$ is exactly that of the fundamental solution.
  The construction does not repeat the fundamental solution (already treated in *Convolution and Fundamental Solutions*); it only exploits it as the singular part.
]

#theorem(name: "Symmetry of the Green Function")[
  $G (x, y) = G (y, x)$ for all $x != y$ in $Omega$.
] <thm:green-symmetry>

#proof[
  Fix distinct points $x_0, y_0 in Omega$ and excise small balls: $Omega_epsilon = Omega backslash (B (x_0, epsilon) union B (y_0, epsilon))$.
  Both $u = G (dot, x_0)$ and $v = G (dot, y_0)$ are harmonic on $Omega_epsilon$, so Green's second identity (*Green's Identities and the Dirichlet Problem on a Ball*) gives
  $
    integral_(partial Omega_epsilon) (u (partial v)/(partial nu) - v (partial u)/(partial nu)) dif S = 0.
  $
  On $partial Omega$ both $u$ and $v$ vanish.
  On the two small spheres the singularity is that of $Gamma$: with $nu$ pointing into the ball,
  $
    (partial G)/(partial nu) (x, x_0) = -1 / (omega_n epsilon^(n-1)) + O(1), quad G (x, x_0) = Gamma (x - x_0) + O(1),
  $
  and the same holds with $x_0$ replaced by $y_0$ (#link(<ex:fund-laplace>)[*Fundamental Solutions*]).
  Hence the sphere around $x_0$ contributes $v (x_0) + o(1)$ and the sphere around $y_0$ contributes $-u (y_0) + o(1)$, so letting $epsilon -> 0$ gives $v (x_0) = u (y_0)$, that is,
  $
    G (x_0, y_0) = G (y_0, x_0).
  $
]

== Representation Formulas // 表示公式

#theorem(name: "Green's Representation Formula")[
  Let $Omega subset bb(R)^n$ be a bounded domain with $C^1$ boundary and let $u in C^2 (overline(Omega))$. Then for every $y in Omega$,
  $
    u (y) = integral_(partial Omega) u (x) (partial G)/(partial nu_x) (x, y) dif S (x) + integral_Omega G (x, y) Delta u (x) dif x.
  $
  In particular, a harmonic function is recovered from its boundary values alone, the weight being the normal derivative of the Green function.
] <thm:green-representation>

#proof[
  Apply Green's second identity (*Green's Identities and the Dirichlet Problem on a Ball*) to $u$ and $v = G (dot, y)$ on $Omega_epsilon = Omega backslash B (y, epsilon)$; both functions are $C^2$ there. Since $G$ vanishes on $partial Omega$ and $Delta G = 0$ away from $y$,
  $
    integral_(partial Omega_epsilon) (u (partial G)/(partial nu) - G (partial u)/(partial nu)) dif S = -integral_(Omega_epsilon) G Delta u dif x.
  $
  On the small sphere $partial B (y, epsilon)$, write $G (x, y) = Gamma (x - y) + O(1)$ and $(partial G)/(partial nu) (x, y) = -1 / (omega_n epsilon^(n-1)) + O(1)$. Then as $epsilon -> 0$,
  $
    integral_(partial B (y, epsilon)) (u (partial G)/(partial nu) - G (partial u)/(partial nu)) dif S -> -u (y),
  $
  and rearranging gives the representation formula.
]

#corollary(name: "The Poisson Kernel as a Normal Derivative")[
  Let $B = B (0, R)$ and let $G$ be the Green function of $B$.
  Then for $x in B$ and $y in partial B$,
  $
    (partial G)/(partial nu_y) (x, y) = (R^2 - abs(x)^2) / (omega_n R abs(x - y)^n),
  $
  the right-hand side being the Poisson kernel of $B$.
] <cor:poisson-kernel-normal-derivative>

#proof[
  *Step 1: the Green function of the ball.* For $y in B$, let $y^* = (R^2 / abs(y)^2) y$ be the inverse point.
  One verifies that $abs(x - y) = (abs(y)/R) abs(x - y^*)$ for $abs(x) = R$, so the function
  $
    G (x, y) = Gamma (x - y) - Gamma ((abs(y)/R) (x - y^*))
  $
  vanishes on $partial B$, is harmonic in $x != y$, and has the singularity of $Gamma$ at $y$; by uniqueness of the Green function it is the Green function of the ball.

  *Step 2: the normal derivative.* Differentiating the explicit $G$ on the sphere gives, for $z in partial B$ and $w in B$,
  $
    (partial G)/(partial nu_z) (z, w) = (R^2 - abs(w)^2) / (omega_n R abs(z - w)^n).
  $
  By #link(<thm:green-symmetry>)[the symmetry] of $G$, the normal derivative in the boundary variable is the same expression with the boundary point and the interior point exchanged, which is the formula stated.
]

The Green function therefore reproduces the kernel that was written down and verified in *Green's Identities and the Dirichlet Problem on a Ball*; the existence theorem for the ball becomes a corollary of the representation formula.

#note(title: "One object, two constructions")[
  The Poisson kernel was obtained in *Green's Identities and the Dirichlet Problem on a Ball* by inspection and direct verification, and it is obtained here as the normal derivative of the Green function.
  The first route proves existence, the second explains why the formula has to be what it is, and it generalises: on any domain whose Green function is known, its normal derivative is the kernel of the representation formula.
]

== Method of Images and Conformal Mapping // 镜像法与保角映射

#example(name: "Green's Function of the Half-Space via the Method of Images")[
  For the half-space $Omega = bb(R)_+^n = {x = (x', x_n) : x_n > 0}$, the Green function is obtained by reflecting the source: for $y = (y', y_n)$ the image point is $tilde(y) = (y', -y_n)$, and
  $
    G (x, y) = Gamma (x - y) - Gamma (x - tilde(y)), quad x, y in bb(R)_+^n.
  $
  On the boundary ${x_n = 0}$, one has $abs(x - y) = abs(x - tilde(y))$, so the two terms cancel and $G = 0$; away from $y$ the reflected term is harmonic (its singularity lies in the lower half-space). This is the *method of images*: the boundary condition is enforced by a mirror source of opposite sign.
]

#example(name: "Green's Function of the Ball via the Kelvin Transform")[
  For $Omega = B (0, R)$ and $y in B (0, R)$, let $y^* = (R^2 / abs(y)^2) y$ be the inverse point. Then
  $
    G (x, y) = Gamma (x - y) - Gamma ((abs(y)/R) (x - y^*)).
  $
  As shown in the proof of Poisson's formula (*Representation Formulas*), the second term cancels $Gamma (x - y)$ on $partial B (0, R)$ and is harmonic inside the ball, so this is the Green function of the ball.
]

#note(title: "Conformal invariance in two dimensions")[
  In the plane, harmonic functions interact with complex analysis: if $f: Omega -> bb(C)$ is holomorphic and $u$ is harmonic, then $u compose f$ is harmonic wherever defined (the Laplacian transforms by the conformal factor $abs(f')^2$).
  Consequently, Green functions and Dirichlet problems can be transferred between conformally equivalent planar domains — a powerful tool for solving problems on disks, strips, and polygons (the Riemann mapping theorem guarantees the equivalence).
  This is the viewpoint developed in Analyse Complexe; here we only record the elementary invariance fact.
]

= Regularity Theory // 正则性理论

Weak solutions constructed in *Boundary Value Problems for Elliptic Equations* are $H^1$ functions; the question of their smoothness is *regularity theory*. This chapter states the central results: interior and boundary regularity, the Schauder estimates in Hölder spaces, and the $L^p$ estimates based on the Calderón--Zygmund theory. The Sobolev space machinery is that of *Sobolev Spaces*, and it is used here without further comment.

== Interior Regularity // 内正则性

The Sobolev spaces used below are those of *Sobolev Spaces*: for $k >= 0$ and $1 <= p <= oo$ the space $W^(k,p) (Omega)$ consists of the $L^p (Omega)$ functions whose weak derivatives up to order $k$ lie in $L^p (Omega)$, with $H^k (Omega) = W^(k,2) (Omega)$, and $H_("loc")^k (Omega)$ denotes membership on every compactly contained subdomain.

#theorem(name: "Interior Regularity")[
  Let $u in H^1 (Omega)$ be a weak solution of $-Delta u = f$ in $Omega$ (#link(<def:weak-dirichlet>)[*Dirichlet Problem: Weak Formulation*]). If $f in H_("loc")^k (Omega)$ for some $k >= 0$, then $u in H_("loc")^(k+2) (Omega)$. In particular, if $f in C^oo (Omega)$ then $u in C^oo (Omega)$ after modification on a null set.
] <thm:interior-regularity>

#proof[
  *Step 1: Difference quotients.* Let $D_i^h u (x) = (u (x + h e_i) - u (x))/h$. Testing the weak formulation with $v = -D_i^(-h) (eta^2 D_i^h u)$, where $eta in C_c^oo (Omega)$ is a cutoff with $eta = 1$ on $Omega' subset subset Omega$, and using the elementary identity
  $
    integral_Omega (D_i^(-h) w) z dif x = integral_Omega w (D_i^h z) dif x,
  $
  one obtains, uniformly in small $h$,
  $
    integral_Omega eta^2 abs(D_i^h nabla u)^2 dif x <= C (||f||_(L^2 (U))^2 + ||u||_(H^1 (U))^2)
  $
  for a slightly larger open set $U$. Passing $h -> 0$ gives $u in H_("loc")^2 (Omega)$ and the local $H^2$ estimate.

  *Step 2: Bootstrap.* Since $u in H_("loc")^2$, the differentiated equation $Delta (partial^alpha u) = partial^alpha f$ holds weakly; applying Step 1 to the derivatives iterates the gain of two derivatives, yielding $u in H_("loc")^(k+2) (Omega)$.

  *Step 3: Smoothness.* If $f in C^oo (Omega)$, Step 2 gives $u in H_("loc")^m (Omega)$ for every $m$, and the Sobolev embedding theorem (Analyse Harmonique) implies $u in C^oo (Omega)$.
]

#corollary(name: "Weyl's Lemma")[
  If $u in L_("loc")^1 (Omega)$ satisfies $Delta u = 0$ in the sense of distributions, then $u$ is (equal a.e. to) a harmonic $C^oo$ function.
] <cor:weyl-lemma>

#proof[
  Mollify: $u_epsilon = u * rho_epsilon$ is smooth on $Omega_epsilon$ and, since $Delta u = 0$ distributionally, $Delta u_epsilon = rho_epsilon * Delta u = 0$ classically. By the mean value property and its converse (*Mean Value Property*), the locally uniform limit $u$ is harmonic and smooth.
]

== Boundary Regularity // 边界正则性

#theorem(name: "Boundary Regularity")[
  Let $Omega$ be a bounded domain with $C^(k+2)$ boundary, $f in H^k (Omega)$, and $g in H^(k + 3/2) (partial Omega)$ (trace sense). Then the weak solution of the Dirichlet problem satisfies $u in H^(k+2) (Omega)$ and
  $
    ||u||_(H^(k+2) (Omega)) <= C (||f||_(H^k (Omega)) + ||g||_(H^(k + 3/2) (partial Omega))),
  $
  with $C = C (Omega, k)$.
] <thm:boundary-regularity>

#note[
  The improvement near the boundary requires regularity of the domain: the proof localizes near $partial Omega$, flattens the boundary by a $C^(k+2)$ diffeomorphism, and applies the interior estimates to the straightened problem. At corners or on nonsmooth domains the regularity degrades; the precise loss depends on the opening angle. The fractional-order spaces on the boundary (traces) are treated in Analyse Harmonique.
]

== Schauder Estimates // Schauder 估计

#definition(name: "Hölder Spaces")[
  For $0 < alpha <= 1$ and an open set $Omega$, the space $C^(0, alpha) (Omega)$ consists of bounded functions with finite Hölder seminorm
  $
    [u]_(C^(0, alpha)) = sup_(x != y) abs(u (x) - u (y)) / abs(x - y)^alpha,
  $
  normed by $||u||_(C^(0, alpha)) = ||u||_oo + [u]_(C^(0, alpha))$. For $k >= 1$, $C^(k, alpha) (Omega)$ consists of functions whose derivatives of order at most $k$ are in $C^(0, alpha)$, with the analogous norm; $C^(k, alpha) (overline(Omega))$ is defined by uniform extendability to a neighborhood.
] <def:holder-spaces>

#theorem(name: "Interior Schauder Estimates")[
  Let $u in C^(2, alpha) (Omega)$ solve $-Delta u = f$ in $Omega$ with $f in C^(0, alpha) (Omega)$. Then for every $Omega' subset subset Omega$,
  $
    ||u||_(C^(2, alpha) (Omega')) <= C (||u||_(C^(0, alpha) (Omega)) + ||f||_(C^(0, alpha) (Omega))),
  $
  with $C = C (n, alpha, Omega', Omega)$. In particular, the second derivatives of $u$ and their Hölder seminorms are controlled by the data and the size of $u$.
] <thm:schauder-interior>

#theorem(name: "Global Schauder Estimates")[
  Let $Omega$ be a bounded domain with $partial Omega in C^(2, alpha)$. If $u in C^(2, alpha) (overline(Omega))$ solves the Dirichlet problem with $f in C^(0, alpha) (overline(Omega))$ and $g in C^(2, alpha) (partial Omega)$, then
  $
    ||u||_(C^(2, alpha) (overline(Omega))) <= C (||u||_(C^0 (overline(Omega))) + ||f||_(C^(0, alpha) (overline(Omega))) + ||g||_(C^(2, alpha) (partial Omega))).
  $
] <thm:schauder-global>

#note[
  The proof of the Schauder estimates is potential-theoretic: writing $u = Gamma * f + h$ with $h$ harmonic, the second derivatives of the Newtonian potential are singular integrals, and the Hölder estimates for such integrals (*Calderón--Zygmund Theory*) give the result. The estimates are the quantitative backbone of nonlinear elliptic theory (freezing coefficients, linearization).
]

== L^p Estimates and Calderón-Zygmund Theory // L^p 估计与 Calderón-Zygmund 理论

#definition(name: "Calderón–Zygmund Singular Integrals")[
  An operator $T$ of the form
  $
    T f (x) = p.v. integral_(bb(R)^n) K (x - y) f (y) dif y
  $
  with kernel $K$ homogeneous of degree $-n$ ($K (lambda z) = lambda^(-n) K (z)$ for $lambda > 0$), smooth away from the origin, and mean-zero on the unit sphere, is a *Calderón--Zygmund singular integral operator*. The second derivatives of the Newtonian potential $Gamma * f$ are such operators.
] <def:cz-operator>

#theorem(name: "$L^p$ Estimates for the Laplacian")[
  For $1 < p < oo$ there exists $C = C (n, p)$ such that every $u in W^(2,p) (bb(R)^n)$ satisfies
  $
    ||D^2 u||_(L^p) <= C ||Delta u||_(L^p).
  $
  Consequently, for $f in L^p (Omega)$ the weak solution of the Dirichlet problem on a bounded $C^2$ domain satisfies the a priori estimate
  $
    ||u||_(W^(2,p) (Omega)) <= C (||f||_(L^p (Omega)) + ||u||_(L^p (Omega))).
  $
] <thm:lp-estimate>

#note[
  The proof of the $L^p$ estimates uses the Calderón--Zygmund decomposition: the operator $D^2 Gamma$ is of weak type $(1, 1)$ (a distributional inequality controlling the level sets), and interpolation (Marcinkiewicz) upgrades this to strong $L^p$ bounds for $1 < p < oo$. The theory is developed in full in Analyse Harmonique; here we record the statement, which is the $L^p$ analogue of the Schauder estimates — the two families (Hölder and Lebesgue spaces) are the twin pillars of elliptic regularity.
]


#part("Parabolic Theory") // 抛物型方程理论
= Linear Parabolic Boundary Value Problems // 线性抛物型边值问题

The Cauchy problem of *The Heat Equation* treats the whole space. On a bounded domain one prescribes, in addition to the initial datum, boundary conditions — the initial-boundary value problems of *Boundary Value Problems for Elliptic Equations*, now with a time derivative. The weak framework extends the elliptic theory (*Boundary Value Problems for Elliptic Equations*) to parabolic equations, and the semigroup viewpoint gives the abstract structure.

== Dirichlet and Neumann Problems // 狄利克雷与纽曼问题

#definition(name: "The Parabolic Initial-Boundary Value Problem")[
  Let $Omega subset bb(R)^n$ be a bounded domain and $T > 0$. The *Dirichlet initial-boundary value problem* is to find $u$ with
  $
    (partial u)/(partial t) - Delta u = f quad "in" quad Omega times (0, T), quad u = 0 quad "on" quad partial Omega times (0, T), quad u (dot, 0) = u_0 quad "in" quad Omega.
  $
  The Neumann version replaces the boundary condition by $(partial u)/(partial nu) = 0$ on $partial Omega times (0, T)$.
] <def:parabolic-ibvp>

#definition(name: "Weak Formulation and Bochner Spaces")[
  Let $H = L^2 (Omega)$ and $V = H_0^1 (Omega)$ (Dirichlet) or $V = H^1 (Omega)$ (Neumann). A function $u in L^2 (0, T; V)$ with $u_t in L^2 (0, T; V')$ is a *weak solution* if $u (0) = u_0$ and, for a.e. $t in (0, T)$,
  $
    ⟨ (partial u)/(partial t), v ⟩ + integral_Omega nabla u dot nabla v dif x = integral_Omega f v dif x quad "for all" v in V,
  $
  where $⟨ dot, dot ⟩$ denotes the duality pairing of $V'$ and $V$, and $u_0 in L^2 (Omega)$. (The Bochner spaces $L^p (0, T; X)$ are treated in Analyse Fonctionnelle; here they provide the natural functional framework.)
] <def:weak-parabolic>

#theorem(name: "Existence and Uniqueness via Galerkin Approximation")[
  Let $Omega$ be a bounded domain, $f in L^2 (0, T; L^2 (Omega))$, and $u_0 in L^2 (Omega)$. Then the Dirichlet problem has a unique weak solution
  $
    u in C ([0, T]; L^2 (Omega)) inter L^2 (0, T; H_0^1 (Omega)), quad (partial u)/(partial t) in L^2 (0, T; H^(-1) (Omega)),
  $
  satisfying the energy estimate
  $
    sup_(0 <= t <= T) ||u (t)||_(L^2)^2 + integral_0^T ||nabla u (t)||_(L^2)^2 dif t <= C (||u_0||_(L^2)^2 + ||f||_(L^2 (0, T; L^2))^2).
  $
] <thm:parabolic-existence>

#proof[
  *Step 1: The Galerkin system.* Let ${w_k}$ be an orthonormal basis of $L^2 (Omega)$ consisting of eigenfunctions of the Dirichlet Laplacian (spectral theorem for the compact resolvent, Analyse Fonctionnelle), with $-Delta w_k = lambda_k w_k$ and $0 < lambda_1 <= lambda_2 <= dots$. Look for $u_m (t) = sum_(k=1)^m c_k (t) w_k$ solving the system of ODEs
  $
    c'_k (t) + lambda_k c_k (t) = f_k (t), quad c_k (0) = (u_0, w_k), quad f_k (t) = (f (t), w_k).
  $
  By Duhamel's formula $c_k (t) = e^(-lambda_k t) c_k (0) + integral_0^t e^(-lambda_k (t - s)) f_k (s) dif s$, so $u_m$ is well defined on $[0, T]$.

  *Step 2: A priori estimates.* Multiply the $k$-th equation by $c_k$ and sum over $k$: using $sum_k lambda_k c_k^2 = ||nabla u_m||_(L^2)^2$ (orthonormality),
  $
    1/2 (dif)/(dif t) ||u_m||_(L^2)^2 + ||nabla u_m||_(L^2)^2 = (f, u_m) <= ||f||_(L^2) ||u_m||_(L^2).
  $
  Grönwall's inequality gives the uniform bound
  $
    sup_t ||u_m (t)||_(L^2)^2 + integral_0^T ||nabla u_m (t)||_(L^2)^2 dif t <= C
  $
  with $C$ independent of $m$.

  *Step 3: Passage to the limit.* By the uniform bounds, a subsequence converges weakly in $L^2 (0, T; H_0^1)$ and weakly-$*$ in $L^oo (0, T; L^2)$ to some $u$; the compactness lemma of Aubin--Lions (Analyse Fonctionnelle) upgrades this to the strong convergence needed to pass to the limit in the weak formulation. Uniqueness follows from the energy estimate applied to the difference of two solutions, which has zero data.
]

== Semigroup Framework // 半群框架

#definition(name: "$C_0$-Semigroup and Its Generator")[
  Let $X$ be a Banach space. A family ${S (t)}_(t >= 0)$ of bounded linear operators on $X$ is a *$C_0$-semigroup* if $S (0) = I$, $S (t + s) = S (t) S (s)$ for all $t, s >= 0$, and $t |-> S (t) x$ is continuous for every $x in X$. The *infinitesimal generator* is
  $
    A x = lim_(t -> 0^+) (S (t) x - x)/t,
  $
  defined on the set of $x$ for which the limit exists. (The abstract theory — the Hille--Yosida theorem — is developed in Analyse Fonctionnelle; here we apply it to the heat semigroup.)
] <def:semigroup>

#theorem(name: "The Heat Semigroup and Duhamel's Formula")[
  On $X = L^2 (Omega)$, the solution operator $S (t): u_0 |-> u (dot, t)$ of the homogeneous Dirichlet problem ($f = 0$) is a $C_0$-semigroup of self-adjoint contractions whose generator is the Dirichlet Laplacian $A = Delta$ with $"dom"(A) = H^2 (Omega) inter H_0^1 (Omega)$. The solution of the inhomogeneous problem is given by *Duhamel's formula*
  $
    u (t) = S (t) u_0 + integral_0^t S (t - s) f (s) dif s.
  $
] <thm:heat-semigroup>

#proof[
  The semigroup property $S (t + s) = S (t) S (s)$ follows from uniqueness of the Cauchy problem (both sides solve the heat equation with initial datum $S (s) u_0$).
  Contractivity follows from the energy estimate (*Smoothing Effect*) with $f = 0$, and self-adjointness from the symmetry of the Laplacian on $H_0^1$.
  That the generator is the Dirichlet Laplacian on the stated domain is the content of the boundary regularity theorem (*Boundary Regularity*).
  Duhamel's formula is verified by differentiation: the right-hand side satisfies the heat equation with the correct initial and boundary data (for smooth data directly; in general, approximate).
]

#note[
  The semigroup viewpoint recasts the heat equation as an infinite-dimensional linear ODE $u' (t) = A u (t)$ with $A = Delta$ negative self-adjoint, so $S (t) = e^(t A)$ behaves like a decaying exponential. The rate of decay is governed by the spectrum of $A$ (*Long-Time Behavior*), and the semigroup estimates of *Smoothing Effect* are exactly the $L^p -> L^q$ smoothing bounds used for nonlinear problems in *Nonlinear Parabolic Equations*.
]

== Comparison Principles and Monotone Iteration // 比较原理与单调迭代

The comparison principle of *Comparison Principle and Positivity* is what turns the maximum principle into an existence tool for nonlinear problems.
Here it is applied to a semilinear equation, where it produces monotone sequences of sub- and super-solutions.

#example(name: "Monotone Iteration for Semilinear Problems")[
  Consider the semilinear problem $u_t - Delta u = f (u)$ in $Omega_T$ with $u = 0$ on the lateral boundary and $u (dot, 0) = u_0$, where $f$ is smooth and bounded. A pair $(underline(u), overline(u))$ of *sub- and super-solutions* satisfies
  $
    (partial underline(u))/(partial t) - Delta underline(u) <= f (underline(u)), quad (partial overline(u))/(partial t) - Delta overline(u) >= f (overline(u)),
  $
  with ordered data $underline(u) <= overline(u)$ on $Gamma_T$ and $underline(u) (dot, 0) <= u_0 <= overline(u) (dot, 0)$. The iteration
  $
    (partial u^((n+1)))/(partial t) - Delta u^((n+1)) = f (u^((n))), quad u^((n+1)) (dot, 0) = u_0, quad u^((n+1)) = 0 "on" partial Omega times (0, T),
  $
  started from $u^((0)) = underline(u)$, produces — by #link(<thm:comparison-principle>)[the comparison principle] and a compactness argument — an increasing sequence converging to the minimal solution of the problem; starting from $overline(u)$ gives the maximal solution. This *method of monotone iteration* is the standard existence tool for semilinear parabolic equations with monotone reaction terms.
] <ex:monotone-iteration>

== Long-Time Behavior // 长期行为

The explicit case of an interval, where the eigenvalues are known and the whole profile can be computed, is treated in *Decay to the Steady State*.
Here the same rate is obtained from the energy identity alone, without any eigenfunction expansion, which makes it available on an arbitrary domain.

#theorem(name: "Exponential Decay for the Dirichlet Problem")[
  Let $lambda_1 > 0$ be the first eigenvalue of $-Delta$ with Dirichlet data on $Omega$. Then the solution of the homogeneous heat equation satisfies
  $
    ||u (t)||_(L^2) <= e^(-lambda_1 t) ||u_0||_(L^2), quad t >= 0,
  $
  and the spectrum of the generator consists of the eigenvalues ${-lambda_k}$ with $lambda_k -> oo$. Consequently $||u (t)||_(L^2) -> 0$ exponentially as $t -> oo$.
] <thm:exponential-decay>

#proof[
  Multiply the equation by $u$ and use Poincaré's inequality (#link(<prop:poincare-inequality>)[*Poincaré's Inequality*]), $||nabla u||_(L^2)^2 >= lambda_1 ||u||_(L^2)^2$. From the energy identity (*Smoothing Effect*),
  $
    1/2 (dif)/(dif t) ||u||_(L^2)^2 = -||nabla u||_(L^2)^2 <= -lambda_1 ||u||_(L^2)^2,
  $
  and Grönwall's inequality gives the decay. The spectral statement follows from the spectral decomposition of the compact resolvent (Analyse Fonctionnelle): $S (t) = sum_k e^(-lambda_k t) P_k$ with the projections $P_k$ onto the eigenspaces.
]

#note(title: "Asymptotic stabilization")[
  For time-independent $f$, the solution converges to the elliptic steady state: if $v_oo$ solves $-Delta v_oo = f$ in $Omega$, $v_oo = 0$ on $partial Omega$ (*Dirichlet Problem: Weak Formulation*), then $w = u - v_oo$ satisfies the homogeneous heat equation, so
  $
    ||u (t) - v_oo||_(L^2) <= C e^(-lambda_1 t).
  $
  This is the parabolic-to-elliptic connection: the long-time behavior of the heat equation is governed by the elliptic problem, tying *Parabolic Theory* back to *Elliptic Theory*.
]

= Nonlinear Parabolic Equations // 非线性抛物型方程

The linear theory of *The Heat Equation* and *Linear Parabolic Boundary Value Problems* is the platform for semilinear parabolic equations $u_t = Delta u + f (u)$, which model reaction-diffusion phenomena. Two qualitative phenomena dominate: *traveling fronts* propagating at a characteristic speed (the Fisher--KPP equation) and *finite-time blow-up* when the reaction dominates diffusion. The basic existence machinery is the contraction argument on Duhamel's formula.

== Reaction-Diffusion Equations // 反应-扩散方程

#definition(name: "Reaction-Diffusion Equations")[
  A *reaction-diffusion equation* is a semilinear parabolic equation of the form
  $
    (partial u)/(partial t) = Delta u + f (u, nabla u), quad u (dot, 0) = u_0,
  $
  where $f$ is the reaction (source) term. Standard models: $f (u) = u (1 - u)$ (Fisher--KPP, *Fisher-KPP Equation*), $f (u) = u^p$ (power nonlinearity, *Blow-Up and Global Existence*), and systems arising in chemistry, biology, and ecology.
] <def:reaction-diffusion>

#theorem(name: "Local Existence by Contraction on Duhamel's Formula")[
  Let $f: bb(R) -> bb(R)$ be $C^1$ with $f (0) = 0$ and $abs(f' (u)) <= C (1 + abs(u)^(q-1))$ for some $q$. Then for suitable initial data $u_0 in L^p (bb(R)^n)$ there exist $T > 0$ and a unique *mild solution* $u in C ([0, T]; L^p (bb(R)^n))$ of
  $
    u (t) = S (t) u_0 + integral_0^t S (t - s) f (u (s)) dif s,
  $
  where $S$ is the heat semigroup (*Semigroup Framework*). The solution is obtained by the contraction mapping principle on a ball of $C ([0, T]; L^p)$, using the $L^q -> L^p$ smoothing estimates of the heat semigroup (*Smoothing Effect*).
] <thm:local-existence>

#note[
  The *maximal time of existence* $T_max$ satisfies the blow-up alternative: either $T_max = oo$ (the solution is global) or $||u (t)||_oo -> oo$ as $t -> T_max^-$ (finite-time blow-up). This dichotomy is the basic qualitative question for reaction-diffusion equations (*Blow-Up and Global Existence*).
]

== Fisher-KPP Equation // Fisher-KPP 方程

#definition(name: "The Fisher--KPP Equation")[
  The *Fisher--KPP equation* (Fisher and Колмогоров, Петровский, Пискунов) is
  $
    (partial u)/(partial t) = (partial^2 u)/(partial x^2) + u (1 - u), quad x in bb(R), quad t > 0,
  $
  the prototype for the spread of an advantageous gene (Fisher, 1937) and of a population (KPP, 1937). The constant solutions are the unstable equilibrium $u = 0$ and the stable equilibrium $u = 1$.
] <def:fisher-kpp>

#theorem(name: "Traveling Waves for Fisher--KPP")[
  A *traveling wave* is a solution $u (x, t) = phi (x - c t)$ with $phi (-oo) = 1$ and $phi (oo) = 0$ (a front connecting the two equilibria). Such fronts exist for the Fisher--KPP equation if and only if the speed satisfies
  $
    abs(c) >= 2,
  $
  and for $abs(c) >= 2$ the front $phi_c$ is strictly decreasing. The minimal speed $c^* = 2$ is the *spreading speed*: for compactly supported initial data $0 <= u_0 <= 1$, the solution converges to the front with speed $c^*$ in the moving frame.
] <thm:fisher-kpp-fronts>

#proof[
  Substituting $u (x, t) = phi (x - c t)$ into the equation gives the ODE
  $
    phi'' + c phi' + phi (1 - phi) = 0.
  $
  Linearizing at the unstable equilibrium $phi = 0$ (relevant as $x -> oo$), the characteristic equation is $lambda^2 + c lambda + 1 = 0$, whose roots are real if and only if $abs(c) >= 2$; real negative roots correspond to monotone fronts without oscillations. For $abs(c) >= 2$, a phase-plane analysis of the second-order ODE yields a monotone heteroclinic connection from $1$ to $0$ (and its reflection). The convergence of compactly supported solutions to the minimal front is the classical KPP theorem (Колмогоров, Петровский, Пискунов, 1937).
]

#note[
  The minimal speed admits the variational characterization $c^* = 2 sqrt(f' (0))$ for general monostable nonlinearities $f$ with $f (0) = f (1) = 0$ and $f > 0$ on $(0, 1)$: the speed is selected by the linearization at the unstable equilibrium. This *linear selection* principle is a hallmark of the KPP class; nonlinearities with $f' (0) = 0$ can give faster "pulled" fronts, and the analysis differs (non-KPP, pushed waves).
]

== Blow-Up and Global Existence // 爆破与整体存在

#definition(name: "Finite-Time Blow-Up")[
  A solution of a semilinear heat equation with maximal existence time $T_max < oo$ is said to *blow up in finite time*; by the blow-up alternative, $||u (t)||_oo -> oo$ as $t -> T_max^-$.
] <def:blow-up>

#theorem(name: "The Fujita Exponent")[
  Consider $u_t = Delta u + u^p$ on $bb(R)^n$, $p > 1$, with $u (dot, 0) = u_0 >= 0$ nontrivial. The *Fujita critical exponent* is
  $
    p_c = 1 + 2/n.
  $
  (i) If $1 < p < p_c$, every nontrivial non-negative solution blows up in finite time.
  (ii) If $p > p_c$, small solutions exist globally and decay to zero as $t -> oo$, while large solutions may blow up.
  At the critical value $p = p_c$, blow-up occurs for all nontrivial solutions as well.
] <thm:fujita-exponent>

#note[
  The Fujita phenomenon exhibits the delicate balance between diffusion, which spreads mass, and the power nonlinearity, which amplifies it: for $p < p_c$ the reaction always wins, for $p > p_c$ small data are damped. The proof uses the heat kernel (*Fundamental Solutions*) and the semigroup estimates: solutions are compared with self-similar subsolutions $u (x, t) = (T - t)^(-1/(p-1)) phi (x / sqrt(T - t))$, or blow-up is obtained by the Kaplan energy method below.
]

#proposition(name: "Blow-Up via the Kaplan Method")[
  Let $Omega subset bb(R)^n$ be bounded and $u$ solve $u_t = Delta u + f (u)$ in $Omega_T$ with $u = 0$ on $partial Omega times (0, T)$. If $f (u) >= u^(1 + epsilon)$ for some $epsilon > 0$ and the initial datum is large in the sense of the first Dirichlet eigenfunction, then $T_max < oo$: the solution blows up in finite time.
] <prop:blow-up-kaplan>

#proof[
  Let $phi_1 > 0$ be the first eigenfunction of the Dirichlet Laplacian, normalized by $integral_Omega phi_1 dif x = 1$, with $-Delta phi_1 = lambda_1 phi_1$. Define the moment $F (t) = integral_Omega u (x, t) phi_1 (x) dif x$. Multiplying the equation by $phi_1$ and integrating by parts,
  $
    F' (t) = integral_Omega (Delta u + f (u)) phi_1 dif x = integral_Omega u Delta phi_1 dif x + integral_Omega f (u) phi_1 dif x = -lambda_1 F (t) + integral_Omega f (u) phi_1 dif x.
  $
  Since $f (u) >= u^(1 + epsilon)$, Jensen's inequality (with the probability measure $phi_1 dif x$) gives $integral_Omega u^(1 + epsilon) phi_1 dif x >= F (t)^(1 + epsilon)$, hence the differential inequality
  $
    F' (t) >= F (t)^(1 + epsilon) - lambda_1 F (t),
  $
  which blows up in finite time whenever $F (0)$ is sufficiently large (the ODE $y' = y^(1 + epsilon) - lambda_1 y$ with large initial data has a finite explosion time).
]


#part("Hyperbolic Theory and Conservation Laws") // 双曲理论与守恒律
= Hamilton--Jacobi Equations // Hamilton--Jacobi 方程

We now turn to a fundamentally different class of first-order PDEs: those that are _fully nonlinear_ in the first-order derivatives.

#definition(name: "Hamilton--Jacobi Equation")[
  A _Hamilton--Jacobi equation_ is a first-order PDE of the form
  $
    H(x, y, u, (partial u)/(partial x), (partial u)/(partial y)) = 0,
  $
  where $H: bb(R)^5 -> bb(R)$ is a given function. The equation is _fully nonlinear_ in the sense that $H$ depends nonlinearly on the gradient $(u_x, u_y)$.
] <def:hamilton-jacobi>

The most important special case arises when $H$ does not depend on $u$ explicitly:

#eq[$
  H(x, y, (partial u)/(partial x), (partial u)/(partial y)) = 0.
$] <eq:hj-no-u>

This is the form that appears most naturally in classical mechanics and the calculus of variations.

== The Characteristic System for Hamilton--Jacobi // Hamilton--Jacobi 特征系统

Unlike the quasilinear case, the characteristic system for a fully nonlinear equation involves not only $(x, y, u)$ but also the derivatives $p = u_x$ and $q = u_y$.

#theorem(name: "Charpit's Method")[
  Let $F(x, y, u, p, q) = 0$ be a fully nonlinear first-order PDE, where $p = u_x$ and $q = u_y$. The _Charpit characteristic system_ is:
  $
    cases(
      (dif x) / (dif t) = F_p,
      (dif y) / (dif t) = F_q,
      (dif u) / (dif t) = p F_p + q F_q,
      (dif p) / (dif t) = -(F_x + p F_u),
      (dif q) / (dif t) = -(F_y + q F_u),
    )
  $
  where subscripts on $F$ denote partial derivatives. Along the characteristic curves, $F$ is conserved: $(dif F)/(dif t) = 0$.
] <thm:charpit>

#proof[
  We verify that $F$ is conserved. By the chain rule:
  $
    (dif F) / (dif t) = F_x (dif x) / (dif t) + F_y (dif y) / (dif t) + F_u (dif u) / (dif t) + F_p (dif p) / (dif t) + F_q (dif q) / (dif t).
  $
  Substituting the characteristic equations:
  $
    (dif F) / (dif t) = F_x F_p + F_y F_q + F_u (p F_p + q F_q) + F_p (-(F_x + p F_u)) + F_q (-(F_y + q F_u)).
  $
  Expanding and collecting terms:
  $
    (dif F) / (dif t) = F_x F_p + F_y F_q + p F_u F_p + q F_u F_q - F_p F_x - p F_p F_u - F_q F_y - q F_q F_u = 0.
  $
  All terms cancel in pairs.
]

== Connection to Classical Mechanics // 与经典力学的联系

The Hamilton--Jacobi equation plays a central role in classical mechanics. Consider a Hamiltonian system with Hamiltonian $H(bold(q), bold(p), t)$, where $bold(q) = (q_1, dots, q_n)$ are generalized coordinates and $bold(p) = (p_1, dots, p_n)$ are conjugate momenta.

#definition(name: "Hamilton--Jacobi Equation in Mechanics")[
  The _Hamilton--Jacobi equation_ for a mechanical system with Hamiltonian $H$ is:
  $
    (partial S) / (partial t) + H(bold(q), nabla_(bold(q)) S, t) = 0,
  $
  where $S(bold(q), t)$ is _Hamilton's principal function_ and $bold(p) = nabla_(bold(q)) S$.
] <def:hj-mechanics>

#note[
  The key insight of Hamilton--Jacobi theory is that if one can find a complete solution $S(bold(q), bold(alpha), t)$ depending on $n$ parameters $bold(alpha) = (alpha_1, dots, alpha_n)$, then the equations of motion are obtained by differentiation: $bold(p) = nabla_(bold(q)) S$ and $bold(beta) = nabla_(bold(alpha)) S$, where $bold(beta)$ are constants. This reduces the problem of solving $2n$ ODEs (Hamilton's equations) to solving a single PDE.
]

#example(name: "Hamilton--Jacobi for a Free Particle")[
  For a free particle of mass $m$, the Hamiltonian is $H = abs(bold(p))^2 / (2m)$. The Hamilton--Jacobi equation in one dimension is:
  $
    (partial S) / (partial t) + 1 / (2m) ((partial S) / (partial q))^2 = 0.
  $
  We seek a complete solution of the form $S(q, alpha, t) = W(q, alpha) - E(alpha) t$. Substituting:
  $
    -E + 1 / (2m) (W'(q))^2 = 0 => W'(q) = sqrt(2 m E) => W = sqrt(2 m E) q.
  $
  Taking $alpha = E$, the complete solution is:
  $
    S(q, E, t) = sqrt(2 m E) q - E t.
  $
  The equation of motion follows from $beta = (partial S) / (partial E) = sqrt(m / (2E)) q - t$, giving $q = sqrt(2E/m) (t + beta)$, which is uniform motion as expected.
] <ex:hj-free-particle>

= Conservation Laws in One Space Dimension // 一维守恒律

We now apply the method of characteristics to an important class of nonlinear first-order PDEs arising in fluid dynamics, traffic flow, and gas dynamics.

== Derivation of Conservation Laws // 守恒律的推导

Consider a quantity with density $u(x, t)$ and flux $f(u)$ in one spatial dimension. Conservation of the quantity in any interval $[a, b]$ requires:

#eq[$
  (dif) / (dif t) integral_a^b u(x, t) dif x = f(u(a, t)) - f(u(b, t)).
$] <eq:conservation-integral>

Assuming sufficient smoothness and applying the fundamental theorem of calculus to the right side:

#eq[$
  integral_a^b [(partial u)/(partial t) + (partial f (u))/(partial x)] dif x = 0.
$]

Since this holds for every interval $[a, b]$, the integrand must vanish:

#definition(name: "Conservation Law")[
  The _conservation law_ in one space dimension is:
  $
    (partial u)/(partial t) + (partial f (u))/(partial x) = 0,
  $
  where $u = u(x, t)$ is the conserved density and $f: bb(R) -> bb(R)$ is the _flux function_. Expanding the derivative:
  $
    (partial u)/(partial t) + f'(u) (partial u)/(partial x) = 0.
  $
] <def:conservation-law>

This is a quasilinear equation @eq:quasilinear-pde with $a = 1$, $b = f'(u)$, and $c = 0$.

== Solution by Characteristics // 特征线求解

The characteristic system for the conservation law is:

#eq[$
  (dif x) / (dif t) = f'(u), quad (dif u) / (dif t) = 0.
$] <eq:conservation-char>

Since $u$ is constant along characteristics, each characteristic is a straight line in the $x t$-plane with slope $f'(u_0(s))$, where $u_0(s)$ is the initial data $u(x, 0) = u_0(x)$.

The solution is given implicitly by:

#eq[$
  u(x, t) = u_0(x - f'(u) t).
$] <eq:conservation-implicit>

This is an implicit equation for $u$: the value of $u$ at $(x, t)$ equals the initial value at the foot of the characteristic passing through $(x, t)$.

== Traveling Wave Solutions // 行波解

When the flux function is linear, $f(u) = c u$, the conservation law reduces to the transport equation and the solution is a traveling wave. For nonlinear flux, we can still look for special solutions.

#definition(name: "Traveling Wave Solution")[
  A _traveling wave solution_ of the conservation law is a solution of the form $u(x, t) = phi(x - v t)$ for some profile function $phi$ and wave speed $v$. Substituting into $u_t + f'(u) u_x = 0$:
  $
    -v phi' + f'(phi) phi' = 0 => (f'(phi) - v) phi' = 0.
  $
  Either $phi' = 0$ (constant solution) or $f'(phi) = v$ (constant speed). For a _shock wave_ (discontinuous traveling wave), the speed is determined by the Rankine--Hugoniot condition.
] <def:traveling-wave>

== The Rankine--Hugoniot Condition // Rankine--Hugoniot 条件

When characteristics cross, the classical solution breaks down and we must admit discontinuous (weak) solutions. Consider a shock located at $x = s(t)$ separating left state $u_L$ from right state $u_R$.

#theorem(name: "Rankine--Hugoniot Condition")[
  A discontinuity at $x = s(t)$ is a weak solution of the conservation law $u_t + f(u)_x = 0$ if and only if the shock speed satisfies:
  $
    s'(t) = (f(u_L) - f(u_R)) / (u_L - u_R),
  $
  where $u_L$ and $u_R$ are the values of $u$ to the left and right of the shock.
] <thm:rankine-hugoniot>

#proof[
  Integrate the conservation law over a small rectangle $[s(t) - epsilon, s(t) + epsilon] times [t_1, t_2]$:
  $
    integral_(t_1)^(t_2) integral_(s(t) - epsilon)^(s(t) + epsilon) [(partial u)/(partial t) + f(u)_x] dif x dif t = 0.
  $
  Applying the fundamental theorem of calculus and letting $epsilon -> 0$:
  $
    integral_(t_1)^(t_2) [f(u_L) - f(u_R) - s'(t)(u_L - u_R)] dif t = 0.
  $
  Since this holds for all $[t_1, t_2]$, the integrand must vanish, yielding the result.
]

#example(name: "Burgers' Equation with Shock")[
  Consider Burgers' equation $u_t + u u_x = 0$ (flux $f(u) = u^2 / 2$) with step initial data:
  $
    u(x, 0) = cases(u_L "if" x < 0, u_R "if" x > 0.)
  $
  where $u_L > u_R$. The characteristics from the left carry value $u_L$ with speed $u_L$, and those from the right carry $u_R$ with speed $u_R$. Since $u_L > u_R$, they intersect immediately, forming a shock at $x = 0$.

  The Rankine--Hugoniot condition (#link(<thm:rankine-hugoniot>)[RH]) gives the shock speed:
  $
    s' = (u_L^2 / 2 - u_R^2 / 2) / (u_L - u_R) = (u_L + u_R) / 2.
  $
  The shock is the straight line $x = (u_L + u_R) t / 2$.
] <ex:burgers-shock-solution>

#note[
  When $u_L < u_R$ (the opposite case), characteristics diverge rather than converge, and no shock forms. Instead, a _rarefaction wave_ (continuous self-similar solution) fills the gap:
  $
    u(x, t) = cases(
      u_L "if" x < u_L t,
      x / t "if" u_L t <= x <= u_R t,
      u_R "if" x > u_R t.
    )
  $
]

#note[
  #figure(
    image("./img/burgers-shock-rarefaction.svg", width: 80%),
    caption: [Solutions of Burgers' equation $u_t + u u_x = 0$. *Left:* Shock wave for $u_L > u_R$: characteristics converge and a shock forms at speed $s = (u_L + u_R)/2$. *Right:* Rarefaction wave for $u_L < u_R$: characteristics diverge and a fan of characteristics fills the expansion region.],
    placement: auto,
    supplement: [Fig.],
  ) <fig:burgers-shock-rarefaction>
]

= Linear Hyperbolic Systems // 线性双曲系统

Many physical systems — acoustics, elasticity, electromagnetism — are first-order hyperbolic systems rather than scalar second-order equations. This chapter develops the linear theory: symmetric hyperbolic systems in the sense of Friedrichs, the diagonalization via Riemann invariants, and the energy method for well-posedness.

== Symmetric Hyperbolic Systems // 对称双曲系统

#definition(name: "First-Order Hyperbolic Systems")[
  Let $u: bb(R)^n times [0, oo) -> bb(R)^m$ and $A_1, dots, A_n in bb(R)^(m times m)$. The system
  $
    (partial u)/(partial t) + sum_(j=1)^n A_j (partial u)/(partial x_j) = 0
  $
  is *hyperbolic* if for every $xi in bb(R)^n backslash {0}$ the matrix $A (xi) = sum_j xi_j A_j$ has only real eigenvalues and is diagonalizable over $bb(R)$ (a complete set of real eigenvectors). It is *symmetric hyperbolic* (in the sense of Friedrichs) if all $A_j$ are symmetric matrices.
] <def:hyperbolic-system>

#note[
  The wave equation is equivalent to a symmetric hyperbolic system: setting $u = (v, w)$ with $v = u_t$, $w = nabla u$, the second-order equation becomes a first-order system whose coefficient matrices are symmetric. More generally, any second-order hyperbolic equation can be reduced this way. The symmetry of the $A_j$ is exactly what makes the energy method (*Energy Inequality*) work directly.
]

#theorem(name: "Energy Identity for Symmetric Systems")[
  Let $u$ be a $C^1$ solution of a symmetric hyperbolic system on $bb(R)^n$ with constant symmetric $A_j$. Then the energy
  $
    E (t) = 1/2 integral_(bb(R)^n) abs(u (x, t))^2 dif x
  $
  is conserved: $E (t) = E (0)$ for all $t$.
] <thm:symmetric-energy>

#proof[
  Multiply the equation by $u$ (scalar product in $bb(R)^m$) and integrate over $bb(R)^n$:
  $
    1/2 (dif)/(dif t) integral abs(u)^2 dif x = -sum_j integral u dot A_j (partial u)/(partial x_j) dif x = -1/2 sum_j integral (partial (u dot A_j u))/(partial x_j) dif x = 0,
  $
  where the second equality uses the symmetry of $A_j$ and the last the divergence theorem with rapid decay (or periodic boundary conditions).
]

== Riemann Invariants // Riemann 不变量

#definition(name: "Riemann Invariants")[
  Consider the one-dimensional system $u_t + A u_x = 0$ with $A in bb(R)^(m times m)$ diagonalizable: $A = R Lambda R^(-1)$ with $Lambda = "diag"(lambda_1, dots, lambda_m)$ and $R$ the matrix of right eigenvectors. The *characteristic variables* (Riemann invariants) are
  $
    w = R^(-1) u, quad w_i = (R^(-1) u)_i.
  $
] <def:riemann-invariants>

#proposition(name: "Diagonalization via Riemann Invariants")[
  The Riemann invariants satisfy the decoupled transport equations
  $
    (partial w_i)/(partial t) + lambda_i (partial w_i)/(partial x) = 0, quad i = 1, dots, m,
  $
  and hence each $w_i$ is constant along the characteristic lines $x - lambda_i t = "const"$.
] <prop:riemann-diagonalization>

#proof[
  Substituting $u = R w$ into the system and multiplying by $R^(-1)$:
  $
    R^(-1) (R (partial w)/(partial t) + A R (partial w)/(partial x)) = (partial w)/(partial t) + Lambda (partial w)/(partial x) = 0,
  $
  which is the diagonal system. Each component is a scalar transport equation (*Quasilinear Equations*), solved by $w_i (x, t) = w_i (x - lambda_i t, 0)$.
]

#note[
  The Riemann invariants exhibit the hyperbolic structure: the solution is a superposition of $m$ waves, each propagating along its characteristic family with speed $lambda_i$ without interacting (linear case). In the nonlinear case (*Conservation Laws for Systems*) the invariants are the building blocks of the solution of the Riemann problem, but the characteristic speeds then depend on the solution.
]

== Energy Methods and Well-Posedness // 能量方法与适定性

#theorem(name: "Energy Inequality and Well-Posedness")[
  Consider the symmetric hyperbolic system with lower-order terms,
  $
    (partial u)/(partial t) + sum_j A_j (partial u)/(partial x_j) = B (x) u, quad u (dot, 0) = u_0,
  $
  with $A_j$ constant symmetric and $B$ bounded. Then for every $u_0 in L^2 (bb(R)^n; bb(R)^m)$ there is a unique weak solution $u in C ([0, oo); L^2)$, and
  $
    ||u (t)||_(L^2) <= e^(C t) ||u_0||_(L^2), quad C = ||B||_oo + 1.
  $
  In particular the Cauchy problem is well-posed: existence, uniqueness, and continuous dependence on the data.
] <thm:energy-wellposedness>

#proof[
  *Step 1: A priori estimate for smooth solutions.* Multiplying by $u$ as in #link(<thm:symmetric-energy>)[*Symmetric Hyperbolic Systems*] gives
  $
    1/2 (dif)/(dif t) ||u||_(L^2)^2 = integral u dot B u dif x <= ||B||_oo ||u||_(L^2)^2,
  $
  and Grönwall's inequality yields the estimate $||u (t)||_(L^2) <= e^(||B||_oo t) ||u_0||_(L^2)$.

  *Step 2: Existence.* Mollify the data, $u_0^epsilon = u_0 * rho_epsilon$; the system with smooth data has a smooth solution (by characteristics, since the system is diagonalizable, or by Picard iteration on the semigroup generated by $sum A_j partial_j$). The a priori estimate is uniform in $epsilon$, so a subsequence converges weakly to a weak solution; uniqueness follows from the estimate applied to the difference.
]

#note[
  For systems with *variable* coefficients $A_j (x, t)$, the same energy argument works provided the matrices are symmetric and $C^1$: the derivative of $E$ produces a term $sum_j (A_j)_(x_j) u dot u$ bounded by $C E (t)$, giving the exponential bound. This robustness is the reason the energy method is the standard tool for well-posedness of hyperbolic problems (and for the symmetrization of nonlinear systems in *Conservation Laws for Systems*).
]

= Conservation Laws for Systems // 守恒律系统

The scalar one-dimensional conservation law was treated completely in #link(<def:conservation-law>)[*Derivation of Conservation Laws*], including weak solutions, the Rankine--Hugoniot condition (#link(<thm:rankine-hugoniot>)[*Rankine--Hugoniot Condition*]), shocks, and rarefaction waves. This chapter covers only the *system* increment: weak solutions and jump conditions for systems, entropy conditions, and the Riemann problem — cross-referencing *Conservation Laws in One Space Dimension* for the scalar theory.

== Weak Solutions for Systems // 系统的弱解与 Rankine-Hugoniot 条件

#definition(name: "Systems of Conservation Laws")[
  A *system of conservation laws* in one space dimension is
  $
    (partial u)/(partial t) + (partial F (u))/(partial x) = 0, quad u: bb(R) times [0, oo) -> bb(R)^m, quad F: bb(R)^m -> bb(R)^m,
  $
  where $u$ is the vector of conserved quantities and $F$ the flux. A *weak solution* satisfies, for every $phi in C_c^1 (bb(R) times [0, oo); bb(R)^m)$,
  $
    integral_0^oo integral_(-oo)^oo (u dot (partial phi)/(partial t) + F (u) dot (partial phi)/(partial x)) dif x dif t = 0
  $
  (componentwise, as in the scalar case of #link(<def:conservation-law>)[*Derivation of Conservation Laws*]).
] <def:conservation-system>

#theorem(name: "Rankine--Hugoniot Condition for Systems")[
  Let $u$ be a piecewise smooth weak solution of a conservation law system with a jump discontinuity across a curve $x = sigma (t)$, and set $s = sigma' (t)$. Then
  $
    s (u_R - u_L) = F (u_R) - F (u_L),
  $
  a vector identity holding componentwise; $s$ is the *shock speed* and $[u] = u_R - u_L$ the jump.
] <thm:rh-systems>

#proof[
  The proof is identical to the scalar case (#link(<thm:rankine-hugoniot>)[*Rankine--Hugoniot Condition*]): apply the weak formulation with test functions supported in a small neighborhood of a point of the curve, integrate by parts on each smooth side, and let the neighborhood shrink to the curve. Each component of the equation yields the corresponding scalar condition.
]

#note[
  The prototype is the system of isentropic gas dynamics: $u = (rho, rho v)$ with flux $F (rho, rho v) = (rho v, rho v^2 + p (rho))$, where $rho$ is the density, $v$ the velocity, and $p$ the pressure. The system is hyperbolic whenever $p' (rho) > 0$ (sound speed $a (rho) = sqrt(p' (rho)) > 0$).
]

== Entropy Conditions // 熵条件

#definition(name: "Entropy and Entropy Flux")[
  A pair $(eta, q)$ of smooth functions $eta, q: bb(R)^m -> bb(R)$ is an *entropy--entropy flux pair* for $u_t + F (u)_x = 0$ if $eta$ is convex and
  $
    nabla eta (u) dot nabla F (u) = nabla q (u).
  $
  A weak solution is admissible (an *entropy solution*) if it satisfies the entropy inequality
  $
    (partial eta (u))/(partial t) + (partial q (u))/(partial x) <= 0
  $
  in the sense of distributions: $integral (eta (u) phi_t + q (u) phi_x) dif x dif t >= 0$ for all $0 <= phi in C_c^1$.
] <def:entropy-condition>

#theorem(name: "Lax Entropy Condition")[
  A shock of speed $s$ separating states $u_L$ and $u_R$ is admissible if the characteristic speeds $lambda_k (u) = lambda_k (nabla F (u))$ satisfy
  $
    lambda_k (u_L) >= s >= lambda_k (u_R)
  $
  for the genuinely nonlinear characteristic field $k$ (the $k$-th family of waves); equivalently, characteristics impinge on the shock from both sides. This is the *Lax entropy condition*.
] <thm:lax-entropy>

#note(title: "The Oleinik condition")[
  For scalar conservation laws with convex flux, the entropy inequality is equivalent to the *Oleinik condition* (Олейник, 1957): for all $a > 0$ and $t > 0$,
  $
    (u (x + a, t) - u (x, t))/a <= C/t,
  $
  a quantitative "no rarefaction-shock interaction" bound that singles out the physically relevant solution (*Entropy Conditions*). For systems no fully equivalent scalar condition exists; the Lax condition above is the standard admissibility criterion, together with the Liu conditions for general flux.
]

== Riemann Problems // Riemann 问题

#definition(name: "The Riemann Problem")[
  The *Riemann problem* is the conservation law system with piecewise constant initial data
  $
    u (x, 0) = cases(u_L "if" x < 0, u_R "if" x > 0)
  $
  for two constant states $u_L, u_R in bb(R)^m$. Its self-similar solution $u (x, t) = v (x/t)$ is the building block of the general theory (front tracking, Godunov-type schemes, *Numerical Methods for PDEs*).
] <def:riemann-problem>

#theorem(name: "Structure of the Solution for Systems")[
  For a strictly hyperbolic system with genuinely nonlinear or linearly degenerate characteristic fields, the solution of the Riemann problem (for states sufficiently close) consists of a finite number of elementary waves separating constant states:
  - *shocks* (genuinely nonlinear fields, Lax entropy condition);
  - *rarefaction waves* (genuinely nonlinear fields, self-similar continuous transitions);
  - *contact discontinuities* (linearly degenerate fields, jumps with $s = lambda_k (u_L) = lambda_k (u_R)$).
  The solution exists and is unique for $u_L$, $u_R$ sufficiently close; this is the Lax theorem (1957).
] <thm:riemann-structure>

#proof[
  (Sketch.) In the genuinely nonlinear case the $k$-th characteristic field supports exactly two types of elementary waves: shocks (compressive jumps satisfying the Lax condition) and rarefactions (integral curves of the corresponding eigenvector field).
  For each $k$, the possible states reachable from $u_L$ by a single $k$-wave form a curve $S_k union R_k$ through $u_L$; the solution of the Riemann problem consists of finding intermediate states $u_1, dots, u_(m-1)$ such that $u_(i-1)$ and $u_i$ are connected by an $i$-th wave.
  The monotonicity of the speeds (genuine nonlinearity) makes the construction a contraction, and the implicit function theorem gives existence and uniqueness for small data.
  Linearly degenerate fields produce contact discontinuities, along which the characteristic speed is constant.
]

#note[
  For the scalar equation ($m = 1$), the Riemann problem was solved completely in #link(<thm:rankine-hugoniot>)[*Rankine--Hugoniot Condition*]: the solution is a shock if $u_L > u_R$ and a rarefaction if $u_L < u_R$ (convex flux). The system case combines these waves, and the entropy condition (Lax or Олейник) selects the admissible configuration. The general existence theory for arbitrary large data — the Glimm scheme and front tracking — is beyond this note (see Analyse Fonctionnelle and the numerical methods of *Numerical Methods for PDEs*).
]


#part("Solution Methods and Numerical Methods") // 求解方法与数值方法
= Separation of Variables and Spectral Methods // 分离变量与谱方法

This closing part of the notes collects the classical method of separation of variables — announced already in *Introduction to PDEs* as a basic tool — together with its spectral formulation, and ends with an overview of numerical methods as the bridge from theory to computation.
The method in action for the wave equation is developed in #link(<thm:wave-dirichlet-series>)[*Separation of Variables*]; the present chapter treats the general framework and its spectral underpinnings.
The deep theory of Fourier series and transforms belongs to Analyse Harmonique and is only used here; the abstract spectral theory of operators is referenced to Analyse Fonctionnelle.

== Separation of Variables // 分离变量法

#definition(name: "Separation of Variables")[
  Let $L$ be a linear homogeneous PDE operator and consider the homogeneous problem $L u = 0$ on a product domain with homogeneous boundary conditions.
  The *separation of variables* ansatz seeks solutions of the product form $u (x_1, dots, x_d) = X_1 (x_1) dots X_d (x_d)$; substituting into the equation and dividing by the product reduces the PDE to $d$ ordinary differential equations coupled only through a *separation constant* $lambda$.
  For an evolution equation one writes $u (x, t) = T (t) X (x)$; the spatial factor leads to an eigenvalue problem of Sturm--Liouville type (*Sturm--Liouville Theory*).
] <def:separation-variables>

#example(name: "Heat Equation on an Interval")[
  Consider the initial--boundary value problem
  $
    (partial u)/(partial t) = (partial^2 u)/(partial x^2) quad "in" quad (0, L) times (0, oo), quad u (0, t) = u (L, t) = 0, quad u (x, 0) = g (x).
  $
  The ansatz $u (x, t) = T (t) X (x)$ gives $T' X = T X''$, i.e.
  $
    T'/T = X''/X = -lambda
  $
  for a constant $lambda$. The spatial problem $X'' + lambda X = 0$, $X (0) = X (L) = 0$ has nontrivial solutions only for
  $
    lambda_k = (k pi / L)^2, quad X_k (x) = sin (k pi x / L), quad k = 1, 2, dots,
  $
  and the temporal factor solves $T'_k = -lambda_k T_k$, so $T_k (t) = e^(-lambda_k t)$. Superposition gives
  $
    u (x, t) = sum_(k=1)^oo c_k e^(-(k pi/L)^2 t) sin (k pi x/L), quad c_k = 2/L integral_0^L g (x) sin (k pi x / L) dif x,
  $
  where the coefficients are fixed by the initial datum (the Fourier sine series of $g$). Each mode decays with the rate $lambda_k$; the highest modes are damped fastest, the smoothing effect of *The Heat Equation*.
] <ex:heat-separation>

#theorem(name: "Eigenfunction Expansion")[
  Let ${phi_k}$ be an orthonormal system of eigenfunctions of a regular Sturm--Liouville problem with weight $w$ (*Sturm--Liouville Theory*). Then every $f in L_w^2 (a, b)$ has the eigenfunction expansion
  $
    f = sum_k c_k phi_k, quad c_k = integral_a^b f phi_k w dif x, quad ||f||_(L_w^2)^2 = sum_k c_k^2,
  $
  where the series converges in $L_w^2$ (Parseval's identity). If $f in C^1$ satisfies the boundary conditions, the series converges uniformly on $[a, b]$.
] <thm:spectral-expansion>

#proof[
  The identity $(L_w^2)$-norm equality is Parseval's identity for the complete orthonormal system, and the uniform convergence follows from the decay of the coefficients $c_k$ (obtained by integration by parts twice, the boundary terms vanishing by the boundary conditions) together with the uniform boundedness of the $phi_k$. The completeness of the system — the fact that $f = 0$ a.e. if all $c_k = 0$ — is a spectral theorem for compact symmetric operators; see Analyse Fonctionnelle.
]

#note[
  The separation-of-variables solution of the heat equation is thus the eigenfunction expansion of the initial datum, propagated mode by mode. The same mechanism underlies the semigroup solution of *Linear Parabolic Boundary Value Problems*: $u (t) = sum_k e^(-lambda_k t) c_k phi_k$ is the action of the heat semigroup (#link(<def:semigroup>)[*Semigroup Framework*]) on the eigenbasis.
]

== Sturm--Liouville Theory // Sturm--Liouville 理论

#definition(name: "Regular Sturm--Liouville Problem")[
  The *regular Sturm--Liouville problem* on the bounded interval $(a, b)$ is to find $lambda in bb(C)$ and a nonzero $y in C^2 (a, b)$ satisfying
  $
    -(p y')' + q y = lambda w y quad "on" quad (a, b),
  $
  with $p in C^1 ([a, b])$, $p > 0$, $w > 0$, $q$ real and continuous on $[a, b]$, subject to separated boundary conditions
  $
    alpha y (a) + beta y' (a) = 0, quad gamma y (b) + delta y' (b) = 0,
  $
  with $(alpha, beta) != (0, 0)$, $(gamma, delta) != (0, 0)$. The function $w$ is the *weight* and $lambda$ the *eigenvalue* (with eigenfunction $y$).
] <def:sturm-liouville>

#theorem(name: "Spectral Theorem for Sturm--Liouville Problems")[
  The regular Sturm--Liouville problem has a sequence of real eigenvalues
  $
    lambda_1 < lambda_2 < dots < lambda_n -> oo, quad lambda_1 > -oo,
  $
  with corresponding eigenfunctions $phi_n in C^2 ([a, b])$, real-valued, forming a complete orthogonal system of $L_w^2 (a, b)$:
  $
    integral_a^b phi_m phi_n w dif x = 0 quad (m != n),
  $
  and after normalization, an orthonormal basis. In particular the eigenvalues are simple (one eigenfunction per eigenvalue, up to scaling), and the eigenfunction expansion of *Separation of Variables and Spectral Methods* applies.
] <thm:sl-spectral-theorem>

#proof[
  *Orthogonality.* Let $L y = -(p y')' + q y$. For two eigenfunctions $phi_m$, $phi_n$ with $lambda_m != lambda_n$,
  $
    integral_a^b (phi_m L phi_n - phi_n L phi_m) dif x = 0
  $
  by integration by parts — the boundary terms vanish because $phi_m$, $phi_n$ satisfy the same separated boundary conditions (the Wronskian boundary term $p (phi_m phi'_n - phi_n phi'_m)$ is zero at both endpoints). Since $L phi_k = lambda_k w phi_k$,
  $
    (lambda_n - lambda_m) integral_a^b w phi_m phi_n dif x = 0,
  $
  and the eigenvalues are real (take $m = n$, the integrand of the boundary term is $p (phi_m phi'_m - phi_m phi'_m) = 0$, giving $(lambda_n - overline(lambda_n)) integral w abs(phi_n)^2 = 0$). Completeness and discreteness follow from the spectral theorem for compact self-adjoint operators applied to the resolvent $(-L)^(-1)$; see Analyse Fonctionnelle.
]

#example(name: "Legendre Polynomials")[
  The *Legendre equation* $-( (1 - x^2) y')' = lambda y$ on $(-1, 1)$ is a *singular* Sturm--Liouville problem: $p (x) = 1 - x^2$ vanishes at the endpoints, so the regularity theory above needs modification. The eigenvalues are
  $
    lambda_n = n (n + 1), quad n = 0, 1, 2, dots,
  $
  with eigenfunctions the *Legendre polynomials* $P_n$, orthogonal in $L^2 (-1, 1)$ and normalized by $P_n (1) = 1$. This is the entry point to the theory of orthogonal polynomials and special functions, developed in Analyse Harmonique; here it illustrates that the Sturm--Liouville framework extends beyond the regular case.
] <ex:legendre-sl>

== Applications to the Model Equations // 在三大模型方程中的应用

#example(name: "Laplace Equation on a Rectangle")[
  Consider $Delta u = 0$ in the rectangle $(0, a) times (0, b)$ with $u (0, y) = u (a, y) = 0$, $u (x, 0) = 0$, $u (x, b) = g (x)$. Writing $u = X (x) Y (y)$ gives $X''/X = -Y''/Y = -lambda$; the $x$-problem with Dirichlet conditions yields $lambda_k = (k pi/a)^2$, $X_k = sin (k pi x/a)$, and $Y''_k - lambda_k Y_k = 0$ with $Y_k (0) = 0$ gives $Y_k (y) = sinh (k pi y/a)$. Hence
  $
    u (x, y) = sum_(k=1)^oo c_k sinh (k pi y/a) sin (k pi x/a), quad c_k = 2/(a sinh (k pi b/a)) integral_0^a g (x) sin (k pi x/a) dif x,
  $
  the coefficients being fixed by the remaining boundary datum at $y = b$.
] <ex:laplace-rectangle>

#example(name: "Laplace Equation on a Disk")[
  In polar coordinates $(r, theta)$ on the unit disk, $Delta u = u_(r r) + 1/r u_r + 1/(r^2) u_(theta theta) = 0$. Separation $u = R (r) Theta (theta)$ gives
  $
    (r^2 R'' + r R')/R = -Theta''/Theta = lambda.
  $
  The angular problem $Theta'' + lambda Theta = 0$ with $2 pi$-periodic boundary conditions has eigenvalues $lambda = n^2$ ($n >= 0$) with eigenfunctions $cos (n theta)$, $sin (n theta)$; the radial equation $r^2 R'' + r R' - n^2 R = 0$ (Euler--Cauchy) has the bounded solution $R (r) = r^n$ for $0 <= r <= 1$. Therefore
  $
    u (r, theta) = a_0/2 + sum_(n=1)^oo r^n (a_n cos (n theta) + b_n sin (n theta)),
  $
  where the coefficients are the Fourier coefficients of the boundary datum $g (theta) = u (1, theta)$. The radial weights $r^n$ are the harmonic extension of the boundary data; this is the series form of the Poisson formula of #link(<thm:dirichlet-ball-existence>)[*The Dirichlet Problem on a Ball*].
] <ex:laplace-disk>

#note[
  The model equations are solved by the same machinery: the spatial part always reduces to a Sturm--Liouville problem whose eigenfunctions diagonalize the PDE, and the temporal (or remaining) factor is an ODE in the eigenbasis.
  This is the *spectral viewpoint*: the heat equation contracts modes ($e^(-lambda_k t)$), the wave equation rotates them ($e^(+-"i" sqrt(lambda_k) t)$ — developed in detail in *Wave Equation*), and the Laplace equation extends them harmonically ($r^n$).
  The spectral method of *Separation of Variables and Spectral Methods* discretizes precisely these expansions.
]

= Numerical Methods for PDEs // PDE 数值方法

This chapter gives a concise overview of the four standard families of numerical methods for PDEs — finite differences, finite elements, finite volumes, and spectral methods — with their main stability, accuracy, and convergence properties. The emphasis is on the mathematical principles (consistency, stability, conservation, Galerkin projection) rather than on implementation details.

== Finite Difference Methods // 有限差分法

#definition(name: "Finite Difference Schemes for the Heat Equation")[
  Let $x_j = j Delta x$ and $t_n = n Delta t$ be a uniform grid, and let $U_j^n approx u (x_j, t_n)$. Write $delta^2 U_j = U_(j+1) - 2 U_j + U_(j-1)$ for the centered second difference and set $mu = Delta t / Delta x^2$. The three classical schemes for $u_t = u_(x x)$ are the *explicit* (forward Euler) scheme, the *implicit* (backward Euler) scheme, and the *Crank--Nicolson* scheme:
] <def:fd-schemes>

#tex-table(
  ("Scheme", "Update", "Truncation error", "Stability"),
  ([Explicit], [$U_j^(n+1) = U_j^n + mu delta^2 U_j^n$], [$O (Delta t + Delta x^2)$], [$mu <= 1/2$]),
  ([Implicit], [$U_j^(n+1) - mu delta^2 U_j^(n+1) = U_j^n$], [$O (Delta t + Delta x^2)$], [unconditional]),
  (
    [Crank--Nicolson],
    [$(1 - mu/2 delta^2) U_j^(n+1) = (1 + mu/2 delta^2) U_j^n$],
    [$O (Delta t^2 + Delta x^2)$],
    [unconditional],
  ),
)

#definition(name: "Consistency, Stability, Convergence")[
  Let $L_(h) U = 0$ denote the finite difference scheme with mesh parameters $h = (Delta t, Delta x)$. The *truncation error* is the residual $tau_j^n = L_(h) u (x_j, t_n)$ obtained by inserting the exact solution; the scheme is *consistent* if $tau_j^n -> 0$ as $Delta t, Delta x -> 0$. The scheme is *stable* (in the sense of Lax--Richtmyer) if there is a constant $C (T)$ with
  $
    ||U^n|| <= C (T) ||U^0|| quad "for all" quad 0 <= n Delta t <= T,
  $
  uniformly in the mesh (for suitable norms; for the heat equation, the discrete maximum principle or the discrete $L^2$ norm). It is *convergent* if $U^n -> u (dot, t_n)$ in the chosen norm as the mesh is refined.
] <def:consistency-stability>

#theorem(name: "Lax Equivalence Theorem")[
  For a consistent finite difference approximation to a well-posed linear initial value problem, *stability is necessary and sufficient for convergence* (Lax and Richtmyer, 1956).
] <thm:lax-equivalence>

#proof[
  (Idea.) Write the scheme as $U^(n+1) = S_(h) U^n$ with the discrete evolution operator $S_(h)$. Iterating, $U^n = S_(h)^n U^0 + sum_(k=1)^n S_(h)^(n-k) tau^k$, where $tau^k$ collects the truncation errors. Stability bounds the powers of $S_(h)$, consistency bounds the accumulated truncation error, and the triangle inequality gives convergence. The necessity is immediate: convergence with arbitrary data forces uniform boundedness of $S_(h)^n$, which is stability.
]

#theorem(name: "von Neumann Stability Condition")[
  For a constant-coefficient scheme on a periodic grid, inserting the Fourier mode $U_j^n = g^n e^("i"j theta)$, $theta in [-pi, pi]$, yields the *amplification factor* $g (theta)$. The scheme is stable iff
  $
    abs(g (theta)) <= 1 + C Delta t quad "for all" quad theta
  $
  (the *von Neumann condition*; necessary in general, sufficient for one-step schemes).
] <thm:von-neumann>

#example(name: "Stability of the Three Schemes")[
  Substituting the mode into the three schemes of Definition 19.1:
  - *Explicit:* $g (theta) = 1 - 4 mu sin^2 (theta/2)$; the condition $abs(g) <= 1$ holds iff $mu <= 1/2$ (the CFL condition). Beyond it, high-frequency modes $theta approx pi$ are amplified.
  - *Implicit:* $g (theta) = 1/(1 + 4 mu sin^2 (theta/2))$, always in $[-1, 1]$: unconditionally stable, with strong damping of high frequencies.
  - *Crank--Nicolson:* $g (theta) = (1 - 2 mu sin^2 (theta/2))/(1 + 2 mu sin^2 (theta/2))$, with $abs(g) <= 1$ for all $mu >= 0$: unconditionally stable and second-order accurate in time, the standard choice for parabolic problems.
] <ex:von-neumann-heat>

== Finite Element Methods // 有限元法

#definition(name: "Galerkin Finite Element Method")[
  Let $V = H_0^1 (Omega)$ with the weak formulation of the Dirichlet problem (#link(<def:weak-dirichlet>)[*Dirichlet Problem: Weak Formulation*]): find $u in V$ with $a (u, v) = F (v)$ for all $v in V$, where $a (u, v) = integral_Omega nabla u dot nabla v dif x$ and $F (v) = integral_Omega f v dif x$. The *finite element method* chooses a finite-dimensional subspace $V_h subset V$ of piecewise polynomial functions on a triangulation of $Omega$ of mesh size $h$ and seeks the Galerkin approximation $u_h in V_h$ satisfying
  $
    a (u_h, v_h) = F (v_h) quad "for all" quad v_h in V_h.
  $
  Writing $u_h = sum_j U_j phi_j$ with the nodal basis $phi_j$ (piecewise linear hat functions for the lowest order) gives the linear system $A U = b$ with the *stiffness matrix* $A_(i j) = a (phi_j, phi_i)$ and load vector $b_i = F (phi_i)$.
] <def:galerkin-fem>

#theorem(name: "Céa's Lemma")[
  Under the hypotheses of the Lax--Milgram theorem (#link(<thm:lax-milgram>)[*Lax--Milgram Theorem*]) — $V$-ellipticity with constant $alpha$ and continuity with constant $M$ of the bilinear form $a$ — the Galerkin approximation $u_h$ satisfies
  $
    ||u - u_h||_V <= M/alpha inf_(v_h in V_h) ||u - v_h||_V.
  $
  The discrete solution is *quasi-optimal*: up to the constant $M/alpha$, the error is the best-approximation error of $u$ in $V_h$.
] <thm:cea-lemma>

#proof[
  By the Galerkin equations, $a (u - u_h, v_h) = 0$ for all $v_h in V_h$ (Galerkin orthogonality). For any $v_h in V_h$,
  $
    alpha ||u - u_h||_V^2 <= a (u - u_h, u - u_h) = a (u - u_h, u - v_h) <= M ||u - u_h||_V ||u - v_h||_V,
  $
  where the middle equality uses orthogonality with $v_h - u_h in V_h$. Dividing by $||u - u_h||_V$ and taking the infimum over $v_h$ yields the claim.
]

#theorem(name: "Error Estimates for Finite Elements")[
  Let $V_h$ consist of continuous piecewise polynomials of degree $k$ on a regular triangulation of mesh size $h$. If $u in H^(k+1) (Omega)$, then
  $
    ||u - u_h||_(H^1) <= C h^k ||u||_(H^(k+1)), quad ||u - u_h||_(L^2) <= C h^(k+1) ||u||_(H^(k+1)).
  $
  The $H^1$ estimate follows from Céa's lemma and the interpolation error $inf_(v_h) ||u - v_h||_(H^1) <= C h^k ||u||_(H^(k+1))$; the $L^2$ estimate is obtained by the Aubin--Nitsche duality argument.
] <thm:fe-error-estimates>

== Finite Volume Methods // 有限体积法

#definition(name: "Finite Volume Scheme")[
  Consider a conservation law $u_t + F (u)_x = 0$ (#link(<def:conservation-system>)[*Weak Solutions for Systems*]). Divide $bb(R)$ into cells $I_i = [x_(i - 1/2), x_(i + 1/2)]$ of width $Delta x$ and let
  $
    U_i^n = 1/Delta x integral_(I_i) u (x, t_n) dif x
  $
  be the cell average. Integrating the equation over $I_i times [t_n, t_(n+1)]$ and applying the divergence theorem yields the exact conservation form
  $
    U_i^(n+1) = U_i^n - Delta t/Delta x (F_(i + 1/2) - F_(i - 1/2)), quad F_(i + 1/2) = 1/Delta t integral_(t_n)^(t_(n+1)) F (u (x_(i + 1/2), t)) dif t.
  $
  A *finite volume scheme* is obtained by replacing the exact intercell flux by a numerical flux $F_(i + 1/2) = cal(F) (U_i^n, U_(i+1)^n)$.
] <def:finite-volume>

#theorem(name: "Conservation of Finite Volume Schemes")[
  Any scheme of flux form conserves the total mass: for periodic boundary conditions (or compactly supported data),
  $
    sum_i U_i^(n+1) = sum_i U_i^n.
  $
] <thm:fv-conservation>

#proof[
  Summing the flux form over all cells, the interior fluxes telescope:
  $
    sum_i U_i^(n+1) = sum_i U_i^n - Delta t/Delta x sum_i (F_(i + 1/2) - F_(i - 1/2)) = sum_i U_i^n,
  $
  the flux sum collapsing to the boundary terms, which vanish by periodicity or compact support. This structural conservation is the defining advantage of finite volume methods for conservation laws.
]

#theorem(name: "Godunov's Method")[
  The *Godunov scheme* (Годунов, 1959) defines the numerical flux by solving the Riemann problem (#link(<def:riemann-problem>)[*Riemann Problems*]) at each interface between constant states $U_i^n$, $U_(i+1)^n$:
  $
    cal(F) (U_i^n, U_(i+1)^n) = F (u^R (0; U_i^n, U_(i+1)^n)),
  $
  where $u^R (x/t)$ is the self-similar solution. The scheme is conservative, consistent, first-order accurate, and monotone for scalar convex laws; it resolves shocks correctly and satisfies the entropy condition of *Conservation Laws for Systems*. Its stability is governed by a CFL condition on the wave speeds. A simpler representative of the same family is the *Lax--Friedrichs flux*
  $
    cal(F)^("LF") (a, b) = (F (a) + F (b))/2 - Delta x/(2 Delta t) (b - a),
  $
  which adds numerical diffusion proportional to $Delta x/Delta t$.
] <thm:godunov>

== Spectral Methods // 谱方法

#definition(name: "Spectral Galerkin Method")[
  On the periodic domain, the *spectral method* seeks an approximation in the trigonometric subspace $S_N = "span"{e^("i"k x) : abs(k) <= N}$:
  $
    u_N (x, t) = sum_(k = -N)^N hat(u)_k (t) e^("i"k x),
  $
  determined by the Galerkin projection of the equation onto $S_N$. The *pseudospectral* (collocation) variant imposes the equation at $2 N + 1$ grid points and evaluates nonlinear terms with the fast Fourier transform. Since $e^("i"k x)$ are the eigenfunctions of $-(partial^2)/(partial x^2)$ (eigenvalues $k^2$), the spectral method is the discretized eigenfunction expansion of *Separation of Variables and Spectral Methods*.
] <def:spectral-galerkin>

#theorem(name: "Spectral Accuracy")[
  Let $P_N u = sum_(abs(k) <= N) hat(u)_k e^("i"k x)$ be the truncation of the Fourier series of $u$. If $u in H^s$ for $s >= 0$, then
  $
    ||u - P_N u||_(L^2) <= C_s N^(-s) ||u||_(H^s);
  $
  if $u$ is analytic, then $||u - P_N u||_(L^2) <= C e^(-c N)$ for some $c > 0$. Spectral methods thus converge faster than any algebraic order for smooth solutions, in contrast with the algebraic convergence $h^k$ of finite difference and finite element methods.
] <thm:spectral-accuracy>

#proof[
  By Parseval's identity,
  $
    ||u - P_N u||_(L^2)^2 = sum_(abs(k) > N) abs(hat(u)_k)^2 <= N^(-2 s) sum_(abs(k) > N) abs(k)^(2 s) abs(hat(u)_k)^2 <= N^(-2 s) ||u||_(H^s)^2,
  $
  using $abs(k) > N$ on the tail. For analytic $u$ the Fourier coefficients decay exponentially, giving the second estimate.
]

#note[
  The four families are complementary: finite differences (easiest on simple grids), finite elements (flexible on complex domains via weak forms, *Boundary Value Problems for Elliptic Equations*), finite volumes (structure-preserving for conservation laws, *Conservation Laws for Systems*), and spectral methods (exponential accuracy for smooth periodic problems, directly tied to the Fourier analysis of Analyse Harmonique and the eigenfunction expansions of *Separation of Variables and Spectral Methods*).
]

#bibliography("references.bib", title: "References", full: true)

// 目录
