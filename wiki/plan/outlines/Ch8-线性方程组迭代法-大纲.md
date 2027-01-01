# 第 8 章「Iterative Methods for Linear Systems // 线性方程组迭代法」写作大纲

> 状态：正文已按本大纲写入 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`。
> 两张配图已由 `6.Mathématiques appliquées/Analyse Numérique/scripts/` 下的脚本生成（`sor-convergence.svg`、`cg-geometry.svg`）。
> 任务类型：**A 类新章规划**（该章目前仅有蓝图注释 L232–L245，正文为占位一级标题 L3318）。
> 已确认决策（沿用蓝图）：5 节；§8.5 含 CG 与 GMRES 导论并回指 §5.4/§7.5；配 2 张图（SOR 收敛对比、CG 几何）。

## 零、章节定位与核心洞察

**章节定位**：Part III 的第二章。Ch7 的直接法在 $O(n^3)$ 步内给出精确（到舍入）解，但分解会破坏稀疏性（fill-in）；本章用迭代序列逼近 $A x = b$，每步只需矩阵-向量乘 $O(nnz)$，适合大型稀疏系统。本章同时兑现 §2.1（谱半径判据）、§2.4（线性收敛阶）与 Ch7 末尾（分解作预条件子）三处伏笔，并为 Ch9 的特征值方法提供幂法与谱分析语言。

**核心洞察**：**所有定常迭代法都是同一个模板 $A = M - N$ 的实例，收敛性由迭代矩阵 $B = M^{-1}N$ 的谱半径 $\rho(B) < 1$ 决定，速度由 $\rho(B)$ 的大小决定**。Jacobi、Gauss–Seidel、SOR 的区别只在于 $M$ 取对角、下三角还是松弛下三角；Krylov 方法换一种思路：在子空间 $K_k(A, r_0)$ 中取最优近似，CG 用三项递推在 $A$-范数下最优，GMRES 用 Arnoldi 正交化在 $2$-范数下最优；预条件子用 Ch7 的分解把谱拉向 1。

**与既有内容的边界（SRP）**：

| 已有内容 | 位置 | 本章处理方式 |
|---|---|---|
| 谱半径、谱半径与范数关系 | 本笔记 §2.1（`def:spectral-radius`、`thm:spectral-radius-norm`、`def:matrix-norm`） | §8.1 直接引用并给出收敛定理 |
| 残量、后向误差 | 本笔记 §2.2（`def:residual`、`def:backward-error`） | §8.1 停机准则与残量-误差讨论 |
| 条件数与扰动界 | 本笔记 §2.3（`def:condition-number`、`thm:fundamental-inequality`） | §8.1/§8.5 引用；不重推 |
| 收敛阶与每步有效数字 | 本笔记 §2.4（`def:order-of-convergence`、`prop:digits-per-step`） | §8.1 定义平均收敛率，衔接线性收敛 |
| LU/Cholesky 分解 | 本笔记 §7.3（`def:lu-factorization`、`def:cholesky-factorization`、`prop:lu-solve`） | §8.5 作为预条件子（不完全分解、SSOR）回指 |
| 三对角/Thomas | 本笔记 §7.3.2（`def:tridiagonal-system`、`def:thomas-algorithm`） | §8.2/§8.3 的三对角模型问题 |
| QR/Householder/MGS | 本笔记 §7.5（`def:qr-factorization`、`eq:mgs`、`def:householder-reflector`） | §8.5 Arnoldi 过程 = MGS 应用于 Krylov 矩阵 |
| 迭代改进 | 本笔记 §7.3.2（`prop:iterative-refinement`） | 在章首注记中与迭代法区分：前者修正一次直接分解的舍入误差，后者从零逼近解 |
| 正交多项式与三项递推 | 本笔记 §5.4（`def:orthogonal-polynomials`、`thm:three-term-recurrence`） | §8.5 CG 的三项递推与正交多项式/Lanczos 的联系 |
| Chebyshev 多项式 | 本笔记 §5.2（`def:chebyshev-polynomial`、`prop:chebyshev-properties`） | §8.5 CG 收敛界用 Chebyshev 多项式证明 |
| 严格对角占优 | 本笔记 §7.3.2 `thm:thomas-stability` 已用于三对角 | §8.4 推广到一般矩阵的 Jacobi/GS 收敛定理 |
| 最优化中的共轭方向 | `Optimisation Convexe`（尚未写入） | §8.5 CG 的二次函数极小化视角可交叉引用，但本章自足 |

**规模**：正文约 950–1050 行，5 节，约 30 个新标签，2 张图，约 16 个编号公式。

## 一、结构方案

| 节 | 标题 | 预估行数 | 说明 |
|---|---|---|---|
| §8.1 | Basic Iteration and Convergence // 基本迭代格式与收敛性 | ~150 | 定常迭代模板 $A=M-N$、误差方程、谱半径充要条件、范数充分条件、平均收敛率与步数估计 |
| §8.2 | Jacobi and Gauss–Seidel Methods // Jacobi 与 Gauss–Seidel 迭代 | ~150 | 分量/矩阵形式、收敛矩阵、三对角情形 $\rho_{GS}=\rho_J^2$、算例与并行性 |
| §8.3 | Successive Over-Relaxation // SOR 松弛法 | ~130 | 松弛因子、Kahan 必要条件 $0<\omega<2$、SPD 收敛（Ostrowski–Reich）、最优 $\omega$ 与模型算例 |
| §8.4 | Convergence Theorems // 收敛定理 | ~150 | 对角占优（严格/不可约弱）、SPD 的 GS 收敛、SPD 下 Jacobi 的充要条件与反例 |
| §8.5 | Krylov Subspace Methods // Krylov 子空间方法 | ~240 | Krylov 子空间、CG 算法与正交性、Chebyshev 收敛界、Arnoldi/GMRES 导论、预条件 |
| — | 章首导言 | ~30 | 直接法 vs 迭代法、统一模板、与 §7.4 迭代改进的区分 |

**组织主线**：先抽象出「分裂 $A=M-N$ + 谱半径判据」的统一理论（§8.1），再依次具体化 $M$ 的选择：对角 → Jacobi、下三角 → Gauss–Seidel（§8.2）、松弛下三角 → SOR（§8.3）；随后给出保证收敛的矩阵条件（§8.4）；最后跳出定常分裂，进入 Krylov 子空间加速（§8.5）。

**节序决策**：保持蓝图顺序。§8.4 放在 §8.2–§8.3 之后，使收敛定理可以同时覆盖三种方法；§8.5 的 CG 需要 SPD 语言（§8.4 已引入），故置于最后。

## 二、组件频率预估

| 组件类型 | 数量 | 标签清单 |
|---|---|---|
| `#definition` | 10 | `<def:stationary-iteration>`, `<def:jacobi-method>`, `<def:gauss-seidel-method>`, `<def:sor-method>`, `<def:diagonal-dominance>`, `<def:irreducible-matrix>`, `<def:krylov-subspace>`, `<def:cg-method>`, `<def:arnoldi-process>`, `<def:gmres>` |
| `#theorem` | 9 | `<thm:stationary-iteration-convergence>`, `<thm:gs-jacobi-rate>`, `<thm:sor-necessary-condition>`, `<thm:sor-spd-convergence>`, `<thm:sor-optimal-omega>`, `<thm:sdd-convergence>`, `<thm:idd-convergence>`, `<thm:spd-gs-convergence>`, `<thm:cg-convergence>` |
| `#proposition` | 5 | `<prop:convergence-rate>`, `<prop:jacobi-spd-condition>`, `<prop:preconditioned-cg>`, `<prop:cg-orthogonality>`（或 `<lem:cg-orthogonality>`）, `<prop:iterations-for-digits>` |
| `#lemma` | 1 | `<lem:irreducible-nonnegative-rho>` |
| `#corollary` | 1 | `<cor:norm-convergence-criterion>` |
| `#example` | 5 | `<ex:iteration-matrix>`, `<ex:jacobi-gs-comparison>`, `<ex:sor-comparison>`, `<ex:spd-jacobi-fails>`, `<ex:cg-two-steps>` |
| `#note` / `#caution` | ~8 | 迭代改进与迭代法区分、残量≠误差、并行性、收敛条件非必要、SOR 最优 $\omega$ 依赖估计、Arnoldi/正交多项式联系、GMRES 重启与内存、直接/迭代/Krylov 选择 |
| `#figure` | 2 | `<fig:sor-convergence>`, `<fig:cg-geometry>` |
| `#tex-table` | 1 | 定常迭代法对照表（$M$、$B$、每步代价、适用条件） |

## 三、各节知识点、组件与标签

### §8.1 Basic Iteration and Convergence // 基本迭代格式与收敛性

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 定常迭代模板：$A=M-N$，$M$ 非奇异，$x^((k+1))=B x^((k))+f$，$B=M^(-1)N$，$f=M^(-1)b$ | `#definition` `<def:stationary-iteration>` + `eq:stationary-iteration` | 回链 §2.1 `def:spectral-radius`；引出 §8.2/§8.3 |
| 误差方程 $e^((k))=B^k e^((0))$ 与 $x^((k))-x=B^k(x^((0))-x)$ | 普通 prose + `eq:iteration-error` | 为收敛定理铺路 |
| 收敛充要条件：对任意初值收敛 ⇔ $\rho(B)<1$ | `#theorem` `<thm:stationary-iteration-convergence>` | 证明：`thm:spectral-radius-norm` + 特征向量反例；兑现 §2.1 L936 承诺 |
| 范数充分条件：存在诱导范数使 $||B||<1$ ⇒ 收敛 | `#corollary` `<cor:norm-convergence-criterion>` | 证明：$||B^k||<=||B||^k$；§8.2/§8.4 直接使用 |
| 平均收敛率 $R(B)=-ln rho(B)$、每步有效数字 $-log_10 rho(B)$ 与步数估计 | `#proposition` `<prop:convergence-rate>` + `#proposition` `<prop:iterations-for-digits>` | 回链 §2.4 `def:order-of-convergence`、`prop:digits-per-step`；兑现 §2.4 L1189 承诺 |
| 停机准则：残量 $||b-A x^((k))||$ 与增量；残量小不等于误差小 | `#caution`（无标签） | 回链 §2.2 `def:residual`、§2.3 `def:condition-number`；误差界 $||x-x^((k))||<=||A^(-1)|| ||r^((k))||$ |
| 算例：2×2 矩阵的迭代矩阵与谱半径（收敛与发散各一） | `#example` `<ex:iteration-matrix>` | 例如 $A=mat(4,1;1,3)$ 与 $A=mat(1,2;2,1)$ |
| 与 §7.4 迭代改进的区分 | `#note`（章首或本节） | 迭代改进修正一次直接分解的舍入误差；本章迭代法从初值逼近解 |

### §8.2 Jacobi and Gauss–Seidel Methods // Jacobi 与 Gauss–Seidel 迭代

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 分裂 $A=D-L-U$（$D$ 对角、$L$ 严格下三角、$U$ 严格上三角，取 $L,U$ 为 $-A$ 的严格三角部分） | 普通 prose | 记号约定写清；回链 §7.3 `def:lu-factorization` |
| Jacobi 分量形式与矩阵形式 | `#definition` `<def:jacobi-method>` + `eq:jacobi-component`、`eq:jacobi-matrix` | $B_J=D^(-1)(L+U)=I-D^(-1)A$；每步 $O(n^2)$（稀疏 $O(nnz)$） |
| Gauss–Seidel 分量形式与矩阵形式 | `#definition` `<def:gauss-seidel-method>` + `eq:gs-component`、`eq:gs-matrix` | $B_(GS)=(D-L)^(-1)U$；用最新分量，可原地存储 |
| 三对角情形 $\rho(B_(GS))=\rho(B_J)^2$ | `#theorem` `<thm:gs-jacobi-rate>` | 证明：奇偶分块 $B_J=mat(0,Q;P,0)$，$B_(GS)=mat(0,Q;0,PQ)$，非零特征值为 $\mu^2$ |
| 算例：3×3 三对角系统的 Jacobi 与 GS 谱半径对比 | `#example` `<ex:jacobi-gs-comparison>` | $A=mat(4,1,0;1,4,1;0,1,4)$，$\rho_J=0.3536$，$\rho_(GS)=0.125$ |
| 并行性与存储 | `#note(title: "Parallelism and storage")` | Jacobi 可并行、需双向量；GS 顺序但常更快、原地；红黑排序可并行 |
| 定常迭代法对照表 | `#tex-table`（无标签） | Jacobi/GS/SOR 的 $M$、$B$、每步代价、适用条件 |

### §8.3 Successive Over-Relaxation // SOR 松弛法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| SOR 分量与矩阵形式：$x_i^((k+1))=x_i^((k))+omega(b_i-sum_(j<i)a_(i j)x_j^((k+1))-sum_(j>=i)a_(i j)x_j^((k)))\/a_(i i)$ | `#definition` `<def:sor-method>` + `eq:sor-component`、`eq:sor-matrix` | $B_omega=(D-omega L)^(-1)[(1-omega)D+omega U]$；$omega=1$ 退化为 GS；$0<omega<1$ 欠松弛，$1<omega<2$ 过松弛 |
| 必要条件：收敛 ⇒ $0<omega<2$ | `#theorem` `<thm:sor-necessary-condition>` | 证明：$det B_omega=(1-omega)^n$，$rho(B_omega)<1$ ⇒ $abs(1-omega)<1$ |
| SPD 矩阵：$0<omega<2$ ⇔ SOR 收敛 | `#theorem` `<thm:sor-spd-convergence>` | Ostrowski–Reich；证明：$M=D\/omega-L$ 的能量内积，$mu=x^T A x\/x^T M x in (0,2)$ |
| 一致次序/三对角矩阵的最优松弛因子：$omega_(op t)=2\/(1+sqrt(1-mu^2))$，$rho(B_(omega_(op t)))=omega_(op t)-1$，$mu=rho(B_J)$ | `#theorem` `<thm:sor-optimal-omega>` + `eq:sor-optimal-omega` | 证明：Young 关系 $(lambda+omega-1)^2=lambda omega^2 mu^2$，极小化最大根 |
| 算例：3×3 模型问题的 $omega_(op t)$ 与谱半径对比 | `#example` `<ex:sor-comparison>` | $mu=0.3536$，$omega_(op t) approx 1.0334$，$rho_(op t) approx 0.0334$，远小于 GS 的 $0.125$ |
| 最优 $omega$ 的实践估计与风险 | `#note(title: "Estimating the optimal relaxation parameter")` | $mu$ 未知时用估计；$omega$ 过大会发散；$omega$ 接近 2 时收敛极慢 |
| 图：SOR 谱半径曲线与三种方法误差对比 | `#figure` `<fig:sor-convergence>` | 见第八节 |

### §8.4 Convergence Theorems // 收敛定理

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 对角占优定义：严格/弱/不可约弱对角占优 | `#definition` `<def:diagonal-dominance>` | 回链 §7.3.2 `thm:thomas-stability`；`abs(a_(i i)) > sum_(j != i) abs(a_(i j))` |
| 不可约矩阵：有向图强连通 / 不存在非平凡块上三角置换 | `#definition` `<def:irreducible-matrix>` | 仅作定义，不展开图论 |
| 非负不可约矩阵引理：$M>=0$ 不可约，$M bold(1)<=bold(1)$ 且至少一行严格，则 $rho(M)<1$ | `#lemma` `<lem:irreducible-nonnegative-rho>` | 证明：Perron–Frobenius 正特征向量 + 极值分量传播 |
| 严格对角占优 ⇒ Jacobi 与 GS 收敛 | `#theorem` `<thm:sdd-convergence>` | 证明：Jacobi 用 $||B_J||_oo<1$；GS 用最大模分量反证 |
| 不可约弱对角占优（至少一行严格）⇒ Jacobi 与 GS 收敛 | `#theorem` `<thm:idd-convergence>` | 证明：$|B_J|$ 不可约且行和 ≤1，用引理；GS 同理用 $|B_(GS)|$ 或分量论证 |
| SPD ⇒ Gauss–Seidel 收敛 | `#theorem` `<thm:spd-gs-convergence>` | 证明：$B_(GS)x=lambda x$ 两边内积，$lambda=(d-a)\/(d+a)$，$abs(lambda)<1$ |
| SPD 下 Jacobi 收敛的充要条件：$2D-A$ 正定 | `#proposition` `<prop:jacobi-spd-condition>` | 证明：$B_J$ 相似于 $I-D^(-1\/2)A D^(-1\/2)$，特征值 $1-mu$，$abs(1-mu)<1$ ⇔ $0<mu<2$ |
| 反例：SPD 但 Jacobi 发散、GS 收敛 | `#example` `<ex:spd-jacobi-fails>` | $A=mat(1,1,1;1,2,1;1,1,2)$，$\rho_J approx 1.281>1$，$\rho_(GS)=0.5$ |
| 条件的充分性而非必要性 | `#caution`（无标签） | 不满足条件也可能收敛；最终判据仍是 $\rho(B)<1$ |

### §8.5 Krylov Subspace Methods // Krylov 子空间方法

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| Krylov 子空间 $K_k(A,r_0)="span"{r_0,A r_0,dots.c,A^(k-1)r_0}$ | `#definition` `<def:krylov-subspace>` + `eq:krylov-subspace` | 每个 Krylov 方法从 $x_0+K_k$ 中选近似 |
| CG 算法（SPD）：$alpha_k,beta_k$ 与三项递推 | `#definition` `<def:cg-method>` + `eq:cg-algorithm` | $r_0=b-A x_0$，$p_0=r_0$；每步一次矩阵-向量乘 |
| CG 的正交性：$p_i^T A p_j=0$（$i != j$），$r_i^T r_j=0$ | `#proposition` `<prop:cg-orthogonality>` | 证明：归纳 + 变分条件；回链 §5.4 正交多项式思想 |
| CG 收敛定理：至多 $n$ 步终止；$A$-范数误差界 $2((sqrt(kappa)-1)\/(sqrt(kappa)+1))^k$ | `#theorem` `<thm:cg-convergence>` | 证明：多项式逼近 + Chebyshev 多项式 `def:chebyshev-polynomial`、`prop:chebyshev-properties` |
| 算例：2×2 SPD 系统两步精确到达 | `#example` `<ex:cg-two-steps>` | $A=mat(4,1;1,3)$，$b=(1,2)^"T"$，$x_2=(1\/11,7\/11)^"T"$ |
| Arnoldi 过程与 GMRES：正交基、Hessenberg 关系、最小残量 | `#definition` `<def:arnoldi-process>`、`<def:gmres>` + `eq:arnoldi-relation`、`eq:gmres-minimization` | Arnoldi = MGS 应用于 Krylov 矩阵，回链 §7.5 `eq:mgs`、`def:qr-factorization` |
| 预条件：$M^(-1)A$ 或 $M^(-1\/2)A M^(-1\/2)$，PCG 收敛界用 $kappa(M^(-1)A)$ | `#definition` `<def:preconditioner>`、`<prop:preconditioned-cg>` | 回链 §7.3 LU/Cholesky 与 §8.3 SSOR；兑现 Ch7 L3315 承诺 |
| 与正交多项式/三项递推的联系 | `#note(title: "Krylov methods and orthogonalization")` | Lanczos/CG 三项递推 ↔ §5.4 `thm:three-term-recurrence`；Arnoldi ↔ §7.5 MGS |
| GMRES 的重启与内存、直接/迭代/Krylov 的选择 | `#note(title: "Restarted GMRES and the choice of solver")` | GMRES(m) 内存 $O(n m)$；直接法 vs 定常迭代 vs Krylov 对照 |
| 图：CG 的几何（椭圆等高线与两步收敛） | `#figure` `<fig:cg-geometry>` | 见第八节 |

## 四、逻辑链路图

**向上依赖**

```
本笔记 §2.1 def:spectral-radius + thm:spectral-radius-norm
        ──► §8.1 thm:stationary-iteration-convergence（兑现 L936）
本笔记 §2.1 def:matrix-norm + prop:induced-norm-formulas + lem:submultiplicativity
        ──► §8.1 cor:norm-convergence-criterion ──► §8.4 thm:sdd-convergence
本笔记 §2.2 def:residual + §2.3 def:condition-number + thm:fundamental-inequality
        ──► §8.1 停机准则与残量-误差界
本笔记 §2.4 def:order-of-convergence + prop:digits-per-step
        ──► §8.1 prop:convergence-rate / prop:iterations-for-digits（兑现 L1189）
本笔记 §5.2 def:chebyshev-polynomial + prop:chebyshev-properties
        ──► §8.5 thm:cg-convergence 的 Chebyshev 误差界
本笔记 §5.4 def:orthogonal-polynomials + thm:three-term-recurrence
        ──► §8.5 CG 三项递推与正交多项式注记
本笔记 §7.3 def:lu-factorization + def:cholesky-factorization + prop:lu-solve
        ──► §8.5 def:preconditioner（不完全分解/SSOR，兑现 Ch7 L3315）
本笔记 §7.3.2 thm:thomas-stability（严格对角占优）
        ──► §8.4 def:diagonal-dominance / thm:sdd-convergence
本笔记 §7.5 def:qr-factorization + eq:mgs + thm:qr-existence
        ──► §8.5 def:arnoldi-process（Arnoldi = MGS on Krylov matrix）
本笔记 §7.4 prop:iterative-refinement
        ──► 章首注记：与本章迭代法的区别
```

**横向链路**

```
§8.1 def:stationary-iteration（A=M-N, B=M^{-1}N）
        │
        ├──► thm:stationary-iteration-convergence（ρ(B)<1）
        │         ├──► cor:norm-convergence-criterion
        │         └──► prop:convergence-rate ──► prop:iterations-for-digits
        │
        ▼
§8.2 def:jacobi-method（M=D）──► eq:jacobi-component / eq:jacobi-matrix
        │
        ├──► def:gauss-seidel-method（M=D-L）──► eq:gs-component / eq:gs-matrix
        │         │
        │         └──► thm:gs-jacobi-rate（三对角：ρ_GS=ρ_J^2）
        │
        ▼
§8.3 def:sor-method（M=(D-ωL)/ω）
        ├──► thm:sor-necessary-condition（0<ω<2）
        ├──► thm:sor-spd-convergence（SPD：0<ω<2 充分必要）
        └──► thm:sor-optimal-omega（ω_opt, ρ_opt=ω_opt-1）

§8.4 def:diagonal-dominance + def:irreducible-matrix
        ├──► lem:irreducible-nonnegative-rho
        ├──► thm:sdd-convergence（Jacobi & GS）
        ├──► thm:idd-convergence（Jacobi & GS）
        ├──► thm:spd-gs-convergence
        └──► prop:jacobi-spd-condition ──► ex:spd-jacobi-fails

§8.5 def:krylov-subspace
        ├──► def:cg-method（SPD）──► prop:cg-orthogonality
        │         └──► thm:cg-convergence（Chebyshev 界）
        ├──► def:arnoldi-process ──► def:gmres
        └──► def:preconditioner ──► prop:preconditioned-cg
```

**向下兑现**

```
Ch9 == Power and Inverse Power Methods：幂法即 $x^((k+1))=A x^((k))$ 的定常迭代，谱半径/谱隙语言来自 §8.1
Ch9 == The QR Algorithm：正交化与 Hessenberg/QR 分解思想与 §8.5 Arnoldi 呼应
Ch12 == Stiff Equations and BDF Methods：隐式格式每步解线性系统，§8.5 预条件 Krylov 为大型系统选项
```

## 五、承诺追踪

| 类型 | 位置 | 内容 | 处理 |
|---|---|---|---|
| 兑现 | §2.1 L936 | 迭代法收敛判据 $\rho(B)<1$ 以谱半径表述 | §8.1 `thm:stationary-iteration-convergence` |
| 兑现 | §2.4 L1189 | Ch8 的误差估计属「迭代收敛阶」第一类 | §8.1 `prop:convergence-rate`、`prop:iterations-for-digits` |
| 兑现 | Ch7 L3315 | 直接法分解在下一章作预条件子 | §8.5 `def:preconditioner`、`prop:preconditioned-cg` |
| 兑现 | §7.3.2 `thm:thomas-stability` 的严格对角占优 | 对角占优的进一步收敛结论 | §8.4 `thm:sdd-convergence` |
| 埋下 | §8.1 `thm:stationary-iteration-convergence` | 幂法与谱半径估计 | Ch9 §9.2 写入时兑现 |
| 埋下 | §8.5 `def:arnoldi-process` | Hessenberg 化与隐式 QR | Ch9 §9.4/§9.5 写入时兑现 |
| 保留 | §2.1 `thm:spectral-radius-norm`、§2.3 `thm:fundamental-inequality` | 已完整证明 | 本章只引用 |

## 六、证明策略表

| 定理/命题 | 证明策略 | 关键工具 |
|---|---|---|
| `<thm:stationary-iteration-convergence>` | 充分性：`thm:spectral-radius-norm` 取范数使 $||B||<1$，$B^k -> 0$；必要性：取 $abs(lambda)>=1$ 的特征向量作 $e^((0))$ | `def:spectral-radius`、`thm:spectral-radius-norm` |
| `<cor:norm-convergence-criterion>` | $||e^((k))||<=||B||^k ||e^((0))|| -> 0$ | 次乘性 |
| `<prop:convergence-rate>` | 由 $e^((k))=B^k e^((0))$ 取对数，$lim sup ||B^k||^(1\/k)=rho(B)$ | 谱半径与范数 |
| `<prop:iterations-for-digits>` | 解 $rho^k <= 10^(-d)$ | 对数 |
| `<thm:gs-jacobi-rate>` | 奇偶分块 $B_J=mat(0,Q;P,0)$，$B_(GS)=mat(0,Q;0,PQ)$，非零特征值为 $P Q$ 的特征值，与 $B_J^2$ 相同 | 分块矩阵、特征多项式 |
| `<thm:sor-necessary-condition>` | $det B_omega=det((D-omega L)^(-1))det((1-omega)D+omega U)=(1-omega)^n$；若 $rho<1$ 则 $abs(det)<1$ | 行列式、特征值乘积 |
| `<thm:sor-spd-convergence>` | 令 $M=D\/omega-L$；$x^T M x=(1\/omega-1\/2)x^T D x+1\/2 x^T A x>0$（$0<omega<2$）；$B_omega=I-M^(-1)A$，$M^(-1)A$ 的特征值 $mu in (0,2)$，故 $abs(1-mu)<1$ | 能量内积、SPD |
| `<thm:sor-optimal-omega>` | Young 关系 $(lambda+omega-1)^2=lambda omega^2 mu^2$；令判别式为零得重根 $lambda=omega-1$，解 $4(omega-1)=omega^2 mu^2$ 得 $omega_(op t)=2\/(1+sqrt(1-mu^2))$ | 二次方程、判别式 |
| `<lem:irreducible-nonnegative-rho>` | Perron–Frobenius：不可约非负矩阵有正特征向量；取最大分量行，行和 ≤1 且至少一行严格，沿不可约图传播得矛盾 | Perron–Frobenius、不可约性 |
| `<thm:sdd-convergence>` | Jacobi：$||B_J||_oo<1$；GS：设 $B_(GS)x=lambda x$，$abs(lambda)>=1$，取 $abs(x_k)=max$，由分量方程推出 $abs(a_(k k))<=sum_(j != k)abs(a_(k j))$，矛盾 | 最大模分量、严格对角占优 |
| `<thm:idd-convergence>` | Jacobi：$abs(B_J)$ 不可约、行和 ≤1 且至少一行严格，用引理；GS：同理或对 $abs(B_(GS))$ 验证不可约/行和 | `lem:irreducible-nonnegative-rho` |
| `<thm:spd-gs-convergence>` | $U=L^"T"$；$L^"T"x=lambda(D-L)x$ 两边与 $x$ 内积，$lambda=(d-a)\/(d+a)$，$d=x^"T" D x>0$，$a=x^"T" A x>0$，故 $abs(lambda)<1$ | 对称性、SPD |
| `<prop:jacobi-spd-condition>` | $B_J=I-D^(-1)A$ 相似于 $I-D^(-1\/2)A D^(-1\/2)$；特征值 $1-mu$，$abs(1-mu)<1$ ⇔ $0<mu<2$ ⇔ $2D-A$ 正定 | 相似变换、Rayleigh 商 |
| `<prop:cg-orthogonality>` | 归纳：$p_k=r_k+beta_(k-1)p_(k-1)$；由 $alpha_k$ 使 $r_(k+1) orth p_k$，由 $beta_k$ 使 $p_(k+1) orth_A p_k$；再证对旧方向正交 | 变分条件、三项递推 |
| `<thm:cg-convergence>` | $x_k$ 在 $x_0+K_k$ 中最小化 $A$-范数误差；误差为 $p_k(A)e_0$，用 Chebyshev 多项式在 $[lambda_min,lambda_max]$ 上极小化 | `def:chebyshev-polynomial`、`prop:chebyshev-properties` |
| `<prop:preconditioned-cg>` | 对 $M^(-1\/2)A M^(-1\/2)$ 应用 CG，特征值界给出 $kappa(M^(-1)A)$ | 相似变换、`thm:cg-convergence` |

## 七、公式编号规划

| 标签 | 公式 | 说明 |
|---|---|---|
| `<eq:stationary-iteration>` | $x^((k+1))=B x^((k))+f$，$B=M^(-1)N$，$f=M^(-1)b$ | 定常迭代模板 |
| `<eq:iteration-error>` | $e^((k))=B^k e^((0))$ | 误差传播 |
| `<eq:jacobi-component>` | $x_i^((k+1))=(b_i-sum_(j != i)a_(i j)x_j^((k)))\/a_(i i)$ | Jacobi 分量 |
| `<eq:jacobi-matrix>` | $B_J=D^(-1)(L+U)=I-D^(-1)A$ | Jacobi 矩阵 |
| `<eq:gs-component>` | $x_i^((k+1))=(b_i-sum_(j<i)a_(i j)x_j^((k+1))-sum_(j>i)a_(i j)x_j^((k)))\/a_(i i)$ | GS 分量 |
| `<eq:gs-matrix>` | $B_(GS)=(D-L)^(-1)U$ | GS 矩阵 |
| `<eq:sor-component>` | $x_i^((k+1))=x_i^((k))+omega(b_i-sum_(j<i)a_(i j)x_j^((k+1))-sum_(j>=i)a_(i j)x_j^((k)))\/a_(i i)$ | SOR 分量 |
| `<eq:sor-matrix>` | $B_omega=(D-omega L)^(-1)[(1-omega)D+omega U]$ | SOR 矩阵 |
| `<eq:sor-optimal-omega>` | $omega_(op t)=2\/(1+sqrt(1-mu^2))$，$rho(B_(omega_(op t)))=omega_(op t)-1$ | 最优松弛 |
| `<eq:krylov-subspace>` | $K_k(A,r_0)="span"{r_0,A r_0,dots.c,A^(k-1)r_0}$ | Krylov 子空间 |
| `<eq:cg-algorithm>` | $alpha_k,beta_k$ 与 $x_(k+1),r_(k+1),p_(k+1)$ 递推 | CG 算法 |
| `<eq:arnoldi-relation>` | $A V_k=V_(k+1) H_(k+1,k)$ | Arnoldi 关系 |
| `<eq:gmres-minimization>` | $y_k=arg min_y ||beta e_1-H_(k+1,k)y||_2$，$x_k=x_0+V_k y_k$ | GMRES 最小化 |
| `<eq:pcg-system>` | $M^(-1)A x=M^(-1)b$ 或 $M^(-1\/2)A M^(-1\/2)y=M^(-1\/2)b$ | 预条件形式 |

## 八、图片规划

| # | 文件名 | 标签 | 内容 | 布局 | 优先级 |
|---|---|---|---|---|---|
| 1 | `sor-convergence.svg` | `<fig:sor-convergence>` | (a) 一致次序三对角矩阵（$\mu=0.8$）的 $\rho(B_omega)$ 随 $\omega in (0,2)$ 变化曲线，标出 $\omega_(op t)=1.25$ 与最小值 $0.25$；(b) 模型问题 $n=20$、$A="tridiag"(-1,4,-1)$、$b=A bold(1)$ 上 Jacobi / Gauss–Seidel / SOR($\omega_(op t)$) 的误差-迭代半对数图 | 1×2 | A |
| 2 | `cg-geometry.svg` | `<fig:cg-geometry>` | $A=mat(4,1;1,3)$、$b=(1,2)^"T"$ 的二次函数等高线；从同一初值出发，最速下降的锯齿路径与 CG 的两步 $A$-正交方向 $p_0,p_1$，两步到达精确极小点 | 单面板 | A |

- 图 1 放 §8.3（或 §8.4 开头），图 2 放 §8.5。
- 写作时用 `wiki/assets/null.svg` 占位；完成后写 `scripts/sor-convergence.py`、`scripts/cg-geometry.py`，`uv run` 生成 SVG，PNG 预览核验。

## 九、教材对照

| 教材 | 对应内容 | 本章差异 |
|---|---|---|
| 李庆扬《数值分析》第 5 版第 6 章 | 迭代法一般理论、Jacobi、GS、SOR、收敛性 | 增加 Krylov（CG/GMRES）与预条件，收敛定理统一以谱半径/能量内积证明 |
| Burden & Faires 第 10 版第 7 章 | 线性方程组迭代法（Jacobi、GS、SOR、收敛定理） | 增加 CG 收敛界与 Chebyshev 多项式、Arnoldi/GMRES 导论 |

## 十、写作顺序建议

1. 章首导言 + §8.1（模板、收敛定理、收敛率、算例）→ 编译验证
2. §8.2（Jacobi/GS 定义、三对角谱半径关系、算例、表）→ 编译验证
3. §8.3（SOR 定义、Kahan、SPD、最优 ω、算例、图占位）→ 编译验证
4. §8.4（对角占优、不可约、SDD/IDD、SPD 定理、反例）→ 编译验证
5. §8.5（Krylov、CG、收敛界、Arnoldi/GMRES、预条件、图占位）→ 编译验证
6. 生成两张图脚本与 SVG，替换占位并最终 `typst compile` 退出码 0

每节写完执行 `[_\^]([a-zA-Z]+)\(` 与 `§` 自查（正文不得出现 `§x.y`）。

## 十一、决策记录

| 决策点 | 选定方案 | 理由 |
|---|---|---|
| §8.5 深度 | CG 完整算法 + 正交性 + Chebyshev 收敛界；GMRES 导论（Arnoldi + 最小残量 + 重启）；预条件概念 | 蓝图要求；GMRES 完整收敛理论超出本章范围 |
| 收敛定理范围 | SDD、IDD、SPD 的 GS、SPD 下 Jacobi 充要条件 + 反例 | 覆盖两本教材核心；不可约情形用 Perron–Frobenius 引理 |
| 配图 | 2 张：SOR 收敛对比、CG 几何 | 分别对应 §8.3 与 §8.5 的核心直觉 |

## 十二、风险与写入时机

- 当前 `initial.typ` 中 Ch8 为占位一级标题（L3318），Ch9 为占位（L3320），Ch10 已写入；现在写入 Ch8 不会造成编号错位。
- 注意 Typst 数学中 `$` 内的 `"T"` 引号需成对；`hat(x)`、`bold(1)` 等语法按现有文件风格。
- 图 1 的 $\rho(B_omega)$ 曲线由 Young 关系数值求解，脚本需验证 $\omega=1$ 时 $\rho=\mu^2$、$\omega_(op t)$ 时 $\rho=\omega_(op t)-1$。
