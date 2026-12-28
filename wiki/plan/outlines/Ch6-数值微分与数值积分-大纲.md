# 第 6 章「Numerical Differentiation and Integration // 数值微分与数值积分」写作大纲

> 状态：已按本大纲写入 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`（6 节正文、编号公式、2 张配图由 `scripts/quadrature-convergence.py` 与 `scripts/adaptive-quadrature.py` 生成）。
> 任务类型：**A 类新章规划**（该章目前仅有蓝图注释 L185–L201，正文为占位一级标题 L2695）。
> 已确认决策（沿用蓝图）：6 节；数值微分与数值积分统一为「对插值多项式求导/积分」；Gauss 求积节点取正交多项式零点（§5.4）；Richardson/Romberg 用 §2.4 收敛阶语言；配 2 张图（复化求积收敛对比、自适应区间细分）。

## 零、章节定位与核心洞察

**章节定位**：Part II 的收官章。Ch3 建立了多项式插值、Hermite 插值与插值余项，Ch5 建立了 Chebyshev 多项式与正交多项式；本章把这些工具用于微分与积分：有限差分公式是插值多项式的导数，Newton–Cotes/复化求积是插值多项式的积分，Gauss 求积把节点选为正交多项式的零点，Richardson 外推用误差展开消去主项，自适应求积用误差估计驱动细分。同时兑现 §1.5（最优步长与外推）、§3.4（数值微分与插值的平衡）、§5.4（正交多项式零点用于 Gauss 求积）与 §2.4（收敛阶语言）四处伏笔。

**核心洞察**：**数值微分与数值积分都是「先插值、再求导/积分」**。微分公式的截断误差来自插值余项的导数，舍入误差被 $1 slash h$ 放大，因而存在最优步长（§1.5 已给前向差商，本章补中心差商并推广）；积分公式的截断误差来自插值余项的积分，代数精度刻画规则对多项式的精确程度；Richardson 外推利用误差的渐近展开消去主项；Gauss 求积通过节点与权重联立达到 $2n-1$ 次代数精度，节点恰为正交多项式的零点；自适应求积用局部误差估计只在需要处细分。

**与既有内容的边界（SRP）**：

| 已有内容 | 位置 | 本章处理方式 |
|---|---|---|
| 最优步长与前向差商误差平衡 | 本笔记 §1.5 `prop:optimal-step-size`、`fig:optimal-step-size`（L788–L818） | 引用，不重复推导前向差商；§6.1 补中心差商最优步长与高阶公式 |
| 外推思想伏笔 | 本笔记 §1.5 L821 | §6.1 简述、§6.4 完整展开 |
| 收敛阶与每步有效数字 | 本笔记 §2.4 `def:order-of-convergence`、`prop:digits-per-step`（L1158–L1170） | §6.1/§6.3/§6.4 用 $O(h^p)$ 与阶的语言；兑现 L1189 承诺 |
| 插值误差、Hermite 误差 | 本笔记 Ch3 `thm:interpolation-error`、`thm:hermite-error`、`def:interpolation-remainder` | §6.1 微分误差、§6.2 Simpson 误差、§6.5 Gauss 误差的证明工具 |
| 数值微分与插值精度的平衡 | 本笔记 Ch3 L1642（Hermite 节） | §6.1 注记回指；兑现承诺 |
| 正交多项式与零点 | 本笔记 Ch5 `def:orthogonal-polynomials`、`prop:classical-orthogonal-polynomials`、`thm:orthogonal-polynomial-zeros`、`thm:three-term-recurrence` | §6.5 Gauss 节点取正交多项式零点；不重证零点性质；兑现 L2512 承诺 |
| Legendre 多项式 | 本笔记 Ch5 `prop:classical-orthogonal-polynomials`（含 Legendre 递推与范数） | §6.5 Gauss–Legendre 节点、权重与误差常数 |
| Chebyshev 多项式 | 本笔记 Ch5 `def:chebyshev-polynomial`、`prop:chebyshev-properties` | §6.5 注记：Clenshaw–Curtis 与 Gauss 节点对比（简提） |
| 浮点模型、抵消放大 | 本笔记 §1.3 `prop:fl-rounding-model`、§1.4 `prop:cancellation-amplification` | §6.1 舍入误差分析 |
| 插值余项与 Runge 现象 | 本笔记 Ch3 `thm:interpolation-error`、`fig:runge-phenomenon` | §6.2 注记：高阶 Newton–Cotes 的不稳定性 |
| 微积分基本定理、Taylor 公式 | `Analyse Mathématique` | 按名称引用，不重证 |

**规模**：正文约 950–1050 行，6 节，约 28 个新标签，2 张图，约 16 个编号公式。

## 一、结构方案

| 节 | 标题 | 预估行数 | 说明 |
|---|---|---|---|
| §6.1 | Numerical Differentiation // 数值微分 | ~150 | 前向/后向/中心差商、误差展开、高阶公式、舍入与最优步长、外推引子 |
| §6.2 | Newton–Cotes Formulas // Newton–Cotes 公式 | ~170 | 求积规则与代数精度、插值型求积、梯形/Simpson 公式与误差、Newton–Cotes 系数表 |
| §6.3 | Composite Quadrature and Multiple Integrals // 复化求积与多重积分 | ~160 | 复化梯形/Simpson 及其误差阶、张量积公式、矩形区域多重积分 |
| §6.4 | Richardson Extrapolation and Romberg Integration // Richardson 外推与 Romberg 积分 | ~160 | Richardson 外推原理、梯形误差偶次展开、Romberg 表与收敛阶 |
| §6.5 | Gaussian Quadrature // Gauss 型求积公式 | ~180 | 节点-权重联立、$2n-1$ 次代数精度、节点为正交多项式零点、Gauss–Legendre 误差与算例 |
| §6.6 | Adaptive Quadrature // 自适应求积 | ~150 | Simpson 误差估计、递归细分策略、误差控制、自适应 Gauss–Kronrod 注记 |
| — | 章首导言 | ~30 | Part II 收官；「插值 → 求导/积分」主线 |

**组织主线**：先处理微分（§6.1，局部、舍入敏感），再处理积分（§6.2 固定节点 → §6.3 复化与多维 → §6.4 外推加速 → §6.5 最优节点 → §6.6 自适应），形成「插值积分」的完整谱系。

**节序决策**：保持蓝图顺序。§6.2 的 Newton–Cotes 是 §6.3 复化与 §6.4 Romberg 的基础；§6.5 依赖 §5.4 正交多项式；§6.6 用 §6.2/§6.3 的 Simpson 误差估计。

## 二、组件频率预估

| 组件类型 | 数量 | 标签清单 |
|---|---|---|
| `#definition` | 11 | `<def:difference-quotients>`, `<def:quadrature-rule>`, `<def:algebraic-degree>`, `<def:newton-cotes>`, `<def:tensor-product-quadrature>`, `<def:richardson-extrapolation>`, `<def:romberg-integration>`, `<def:gaussian-quadrature>`, `<def:adaptive-quadrature>`, `<def:composite-trapezoidal>`, `<def:composite-simpson>` |
| `#theorem` | 10 | `<thm:trapezoidal-error>`, `<thm:simpson-error>`, `<thm:composite-trapezoidal-error>`, `<thm:composite-simpson-error>`, `<thm:trapezoidal-expansion>`, `<thm:romberg-convergence>`, `<thm:gauss-quadrature-existence>`, `<thm:gauss-legendre-error>`, `<thm:tensor-product-error>`, `<thm:adaptive-error-control>` |
| `#proposition` | 5 | `<prop:difference-quotient-errors>`, `<prop:newton-cotes-degree>`, `<prop:simpson-error-estimate>`, `<prop:richardson-elimination>`, `<prop:gauss-weight-positivity>`（或并入存在性定理） |
| `#corollary` | 1 | `<cor:gauss-legendre-constant>`（或并入误差定理） |
| `#example` | 5 | `<ex:difference-quotients>`, `<ex:newton-cotes-comparison>`, `<ex:composite-quadrature>`, `<ex:romberg-table>`, `<ex:gauss-legendre>`, `<ex:adaptive-simpson>`（6 个，实际按表） |
| `#note` / `#caution` | ~8 | 中心差商最优步长、高阶 Newton–Cotes 与 Runge、Romberg 与自适应对比、Gauss 与 Clenshaw–Curtis、自适应 Gauss–Kronrod、误差估计可靠性 |
| `#figure` | 2 | `<fig:quadrature-convergence>`, `<fig:adaptive-quadrature>` |
| `#tex-table` | 2 | Newton–Cotes 公式表；Gauss–Legendre 节点/权重表 |

## 三、各节知识点、组件与标签

### §6.1 Numerical Differentiation // 数值微分

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 前向/后向/中心差商定义 | `#definition` `<def:difference-quotients>` + `eq:difference-quotients` | 回链 §1.5 `prop:optimal-step-size`；引出插值求导观点 |
| 误差展开：前向/后向 $O(h)$、中心 $O(h^2)$；给出展开式 | `#proposition` `<prop:difference-quotient-errors>` + `eq:difference-expansions` | 证明：Taylor 展开；回链 §2.4 收敛阶 |
| 高阶公式：五点中心差商 $O(h^4)$、二阶中心差商 $O(h^2)$ | 普通 prose + `eq:five-point-derivative`、`eq:second-derivative` | 可由插值多项式求导得到；回链 Ch3 插值余项；不单独设定理 |
| 舍入误差与最优步长（中心差商） | `#note(title: "Optimal step for the central difference")` + `eq:central-optimal-step` | 回链 §1.5 `prop:optimal-step-size`、`fig:optimal-step-size`；$h^* = (3 epsilon slash M)^(1 slash 3)$，最小误差 $O(epsilon^(2 slash 3))$ |
| 算例：$f(x)=x^3$ 在 $x=1$ 的三种差商误差对比 | `#example` `<ex:difference-quotients>` | $h=0.1, 0.01$；展示 $O(h)$ 与 $O(h^2)$ |
| 外推思想：$2 D_+(h/2) - D_+(h)$ 消去 $h$ 项 | 普通 prose | 前瞻 §6.4；回链 §1.5 L821 |
| 对插值多项式求导的一般观点与 Runge 警示 | `#note(title: "Differentiating an interpolant")` | 回链 Ch3 `thm:interpolation-error`、Ch3 L1642；高阶等距差分不稳定 |

### §6.2 Newton–Cotes Formulas // Newton–Cotes 公式

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 求积规则：$Q(f) = sum_i A_i f(x_i)$；插值型权重 $A_i = integral_a^b ell_i(x) dif x$ | `#definition` `<def:quadrature-rule>` + `eq:quadrature-rule` | 回链 Ch3 `def:lagrange-basis`、`def:interpolation-problem` |
| 代数精度定义 | `#definition` `<def:algebraic-degree>` | 最大 $m$ 使规则对所有次数 $<= m$ 的多项式精确 |
| Newton–Cotes 定义：等距节点 $x_i = a + i h$，$h=(b-a)/n$；闭型/开型 | `#definition` `<def:newton-cotes>` + `eq:newton-cotes-weights` | 回链 Ch3 Lagrange 基 |
| 代数精度定理：插值型 $n+1$ 节点至少 $n$ 次；节点对称且 $n$ 为偶数时至少 $n+1$ 次 | `#proposition` `<prop:newton-cotes-degree>` | 证明：插值精确性 + 对称性消去奇函数部分 |
| 梯形公式与误差：$T = (b-a)/2 [f(a)+f(b)]$，误差 $-(b-a)^3/12 f''(xi)$ | `#theorem` `<thm:trapezoidal-error>` + `eq:trapezoidal-rule` | 证明：积分插值余项，$(x-a)(x-b)$ 定号 |
| Simpson 公式与误差：$(b-a)/6[f(a)+4f(m)+f(b)]$，误差 $-(b-a)^5/2880 f^((4))(xi)$ | `#theorem` `<thm:simpson-error>` + `eq:simpson-rule` | 证明：Hermite 三次插值（$m$ 为二重节点）积分；回链 `thm:hermite-error` |
| Newton–Cotes 系数表（梯形、Simpson、Simpson 3/8、Boole） | `#tex-table`（无标签） | 列出节点权重、代数精度、误差主项 |
| 算例：$integral_0^1 x^3 dif x$ 或 $integral_0^1 e^x dif x$ 比较梯形与 Simpson | `#example` `<ex:newton-cotes-comparison>` | 展示代数精度差异 |
| 高阶 Newton–Cotes 与 Runge 现象 | `#note(title: "High-order Newton–Cotes and Runge")` | 回链 Ch3 `fig:runge-phenomenon`；等距高阶不稳定，实际用复化低阶 |

### §6.3 Composite Quadrature and Multiple Integrals // 复化求积与多重积分

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 复化梯形：$h=(b-a)/n$，$T_n = h[1/2 f(x_0)+sum_(i=1)^(n-1) f(x_i)+1/2 f(x_n)]$ | `#definition` `<def:composite-trapezoidal>` + `eq:composite-trapezoidal` | 回链 §6.2 梯形公式 |
| 复化梯形误差：$-(b-a)/12 h^2 f''(xi)$，$O(h^2)$ | `#theorem` `<thm:composite-trapezoidal-error>` | 证明：逐段误差求和 + 介值定理 |
| 复化 Simpson（$n$ 偶）：$S_n = h/3[f_0+4 sum_"odd"+2 sum_"even"+f_n]$ | `#definition` `<def:composite-simpson>` + `eq:composite-simpson` | 回链 §6.2 Simpson 公式 |
| 复化 Simpson 误差：$-(b-a)/180 h^4 f^((4))(xi)$，$O(h^4)$ | `#theorem` `<thm:composite-simpson-error>` | 证明：逐段 Simpson 误差求和 |
| 张量积求积：$Q(f) = sum_i sum_j A_i B_j f(x_i, y_j)$，误差 $O(h^p + k^q)$ | `#definition` `<def:tensor-product-quadrature>` + `eq:tensor-product`；`#theorem` `<thm:tensor-product-error>` | 证明：Fubini + 一维误差估计；矩形区域；一般区域用变换/指示函数 |
| 算例：复化梯形/Simpson 求 $integral_0^1 e^x dif x$，$n=2,4,8$ | `#example` `<ex:composite-quadrature>` | 给出误差数值 |
| 图：复化梯形与 Simpson 的误差-节点数双对数图 | `#figure` `<fig:quadrature-convergence>` | 见第八节 |

### §6.4 Richardson Extrapolation and Romberg Integration // Richardson 外推与 Romberg 积分

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| Richardson 外推定义：$A(h) = A + c_1 h^(p_1) + c_2 h^(p_2) + dots.c$，$R(h) = (2^(p_1) A(h/2)-A(h))/(2^(p_1)-1)$ | `#definition` `<def:richardson-extrapolation>` + `eq:richardson` | 回链 §2.4 收敛阶、§1.5 L821；例：$2 D_+(h/2)-D_+(h)$ |
| 外推消去主项命题：$R(h) = A + O(h^(p_2))$ | `#proposition` `<prop:richardson-elimination>` | 证明：代入展开比较 $h^(p_1)$ 系数 |
| 复化梯形误差偶次展开（Euler–Maclaurin）：$T(h) = I + a_2 h^2 + a_4 h^4 + dots.c$ | `#theorem` `<thm:trapezoidal-expansion>` | 证明思路：Euler–Maclaurin 求和公式；只陈述 $C^(2m)$ 情形 |
| Romberg 积分定义与递推：$R_(k,0)=T_(2^k)$，$R_(k,j) = (4^j R_(k,j-1)-R_(k-1,j-1))/(4^j-1)$ | `#definition` `<def:romberg-integration>` + `eq:romberg-recursion` | 回链 §6.3 复化梯形 |
| Romberg 收敛阶：$R_(k,j)$ 误差 $O(h_k^(2j+2))$ | `#theorem` `<thm:romberg-convergence>` | 证明：由偶次展开逐列消元归纳 |
| 算例：$integral_0^1 e^x dif x$ 的 Romberg 表（3–4 层） | `#example` `<ex:romberg-table>` | 给出表格数值 |
| Romberg 与自适应对比、非光滑函数风险 | `#note(title: "Romberg versus adaptive methods")` | 回链 §6.6；高外推对非光滑 f 敏感 |

### §6.5 Gaussian Quadrature // Gauss 型求积公式

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| Gauss 求积定义：$Q_n(f)=sum_(i=1)^n w_i f(x_i)$，权重/节点自由选取，目标代数精度 $2n-1$ | `#definition` `<def:gaussian-quadrature>` + `eq:gaussian-quadrature` | 回链 §6.2 `def:algebraic-degree`；对比 Newton–Cotes 固定节点 |
| Gauss 求积存在唯一性：节点为 $p_n$ 的零点（$p_n$ 关于权重 $w$ 正交），权重 $w_i = integral w ell_i$；正权；代数精度 $2n-1$ | `#theorem` `<thm:gauss-quadrature-existence>` | 证明：`thm:orthogonal-polynomial-zeros`（零点实单根）+ 多项式除法；正权用 $ell_i^2$ 精确性 |
| 正权性质 | `#proposition` `<prop:gauss-weight-positivity>`（或并入定理） | 证明：$w_i = integral w ell_i^2 > 0$（次数 $2n-2 <= 2n-1$） |
| Gauss–Legendre 公式：$w=1$，$[-1,1]$，节点为 $P_n$ 零点；误差公式 | `#theorem` `<thm:gauss-legendre-error>` + `eq:gauss-legendre-error` | 证明：Hermite 插值（节点二重）+ $integral P_n^2 = 2/(2n+1)$；回链 `thm:hermite-error`、`prop:classical-orthogonal-polynomials` |
| Gauss–Legendre 节点/权重表（$n=1,2,3$） | `#tex-table`（无标签） | $n=1$: $x=0,w=2$；$n=2$: $plus.minus 1 slash sqrt(3), w=1$；$n=3$: $0, plus.minus sqrt(3 slash 5)$，权重 $8 slash 9, 5 slash 9$ |
| 算例：$integral_(-1)^1 e^x dif x$ 用 $n=2,3$ Gauss–Legendre | `#example` `<ex:gauss-legendre>` | 与精确值 $2 sinh(1)$ 比较 |
| 复化 Gauss、Gauss–Kronrod 与 Clenshaw–Curtis 简注 | `#note(title: "Composite Gauss and Gauss–Kronrod")` | 回链 Ch5 Chebyshev；节点不嵌套，自适应 Gauss 用 Kronrod 嵌入对 |

### §6.6 Adaptive Quadrature // 自适应求积

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 自适应求积思想：局部误差估计驱动区间细分；目标总误差 $<= "tol"$ | 普通 prose + `#definition` `<def:adaptive-quadrature>` | 回链 §6.3 复化、§6.2 Simpson |
| Simpson 误差估计：$S(a,b)$ 与 $S(a,m)+S(m,b)$，误差 $I - S_2 approx (S_2 - S)/15$ | `#proposition` `<prop:simpson-error-estimate>` + `eq:simpson-error-estimate` | 证明：Simpson 误差 $C h^5$ 的 $1/16$ 缩放；回链 §6.2 |
| 自适应 Simpson 算法：递归/栈，误差 $<= "tol"$ 接受，否则均分 $[a,m],[m,b]$，容差各 $1 slash 2$；最大深度保护 | `#definition` `<def:adaptive-quadrature>` + `eq:adaptive-simpson` | 给出伪代码/递归公式 |
| 误差控制与终止性：接受面板局部误差之和 $<= "tol"$；连续性保证有限深度终止（除病态） | `#theorem` `<thm:adaptive-error-control>` | 证明：容差分配与求和；提醒误差估计可能低估 |
| 算例：$integral_0^1 sqrt(x) dif x$ 或 $1 slash (1+100(x-0.3)^2)$ 的自适应 Simpson | `#example` `<ex:adaptive-simpson>` | 展示细分集中处与误差 |
| 图：自适应区间细分示意 | `#figure` `<fig:adaptive-quadrature>` | 见第八节 |
| 实践：Gauss–Kronrod、优先级队列全局自适应、奇异点拆分、安全因子与最大深度 | `#note(title: "Adaptive Gauss–Kronrod and safeguards")` | 回链 §6.5 |

## 四、逻辑链路图

**向上依赖**

```
Analyse Mathématique：Taylor 公式、微积分基本定理、介值定理
        ──► §6.1 差商误差、§6.2/§6.3 积分误差
本笔记 §1.3 prop:fl-rounding-model + §1.4 prop:cancellation-amplification
        ──► §6.1 舍入误差与最优步长
本笔记 §1.5 prop:optimal-step-size + fig:optimal-step-size（L788–L818）
        ──► §6.1 前向差商平衡（引用）、中心差商最优步长
本笔记 §2.4 def:order-of-convergence + prop:digits-per-step（L1158–L1170）
        ──► §6.1/§6.3/§6.4 的 O(h^p) 语言（兑现 L1189）
本笔记 Ch3 def:lagrange-basis + def:interpolation-problem + thm:interpolation-error
        ──► §6.2 插值型求积、§6.1 微分误差
本笔记 Ch3 def:hermite-interpolation + thm:hermite-error
        ──► §6.2 Simpson 误差、§6.5 Gauss–Legendre 误差
本笔记 Ch3 L1642（数值微分与插值精度平衡）
        ──► §6.1 注记 Differentiating an interpolant（兑现）
本笔记 Ch3 fig:runge-phenomenon
        ──► §6.2 注记 High-order Newton–Cotes and Runge
本笔记 Ch5 def:orthogonal-polynomials + prop:classical-orthogonal-polynomials + thm:orthogonal-polynomial-zeros
        ──► §6.5 Gauss 节点与 Gauss–Legendre 误差（兑现 L2512）
本笔记 Ch5 def:chebyshev-polynomial + prop:chebyshev-properties
        ──► §6.5 注记 Clenshaw–Curtis 与 Gauss 对比
```

**横向链路**

```
§6.1 def:difference-quotients ──► prop:difference-quotient-errors ──► ex:difference-quotients
        └──► 注记 中心差商最优步长 / 外推引子

§6.2 def:quadrature-rule ──► def:algebraic-degree
        ├──► def:newton-cotes ──► prop:newton-cotes-degree
        ├──► thm:trapezoidal-error（梯形公式）
        └──► thm:simpson-error（Hermite 三次插值）

§6.3 def:composite-trapezoidal ──► thm:composite-trapezoidal-error
        ├──► def:composite-simpson ──► thm:composite-simpson-error
        ├──► def:tensor-product-quadrature ──► thm:tensor-product-error
        └──► fig:quadrature-convergence

§6.4 def:richardson-extrapolation ──► prop:richardson-elimination
        ├──► thm:trapezoidal-expansion（偶次展开）
        ├──► def:romberg-integration ──► thm:romberg-convergence ──► ex:romberg-table
        └──► 注记 Romberg vs adaptive

§6.5 def:gaussian-quadrature ──► thm:gauss-quadrature-existence
        ├──► prop:gauss-weight-positivity
        ├──► thm:gauss-legendre-error ──► ex:gauss-legendre
        └──► 注记 复化 Gauss / Gauss–Kronrod

§6.6 prop:simpson-error-estimate ──► def:adaptive-quadrature
        ├──► thm:adaptive-error-control
        ├──► ex:adaptive-simpson
        ├──► fig:adaptive-quadrature
        └──► 注记 Adaptive Gauss–Kronrod
```

**向下兑现**

```
Ch11 / Ch12（Numerical ODEs）：数值微分公式用于有限差分格式；积分公式用于积分方程/守恒量
其他笔记（Probabilités / Statistiques 等）：数值积分与 Gauss 求积作为工具
```

## 五、承诺追踪

| 类型 | 位置 | 内容 | 处理 |
|---|---|---|---|
| 兑现 | §1.5 L821 | 外推思想在 §6.4 展开 | §6.1 引子 + §6.4 `def:richardson-extrapolation` |
| 兑现 | §2.4 L1189 | Ch6 的估计属「迭代收敛阶」第二类（$O(h^p)$） | §6.1/§6.3/§6.4 用 $O(h^p)$ 与收敛阶语言 |
| 兑现 | Ch3 L1642 | 数值微分与插值精度的平衡在 Ch6 分析 | §6.1 `#note(title: "Differentiating an interpolant")` |
| 兑现 | Ch5 L2512 | 正交多项式零点用于 Gauss 求积 | §6.5 `thm:gauss-quadrature-existence` |
| 回指 | §1.5 `prop:optimal-step-size`、`fig:optimal-step-size` | 前向差商最优步长 | §6.1 引用，不重推；补中心差商 |
| 埋下 | §6.5 `thm:gauss-quadrature-existence` | Gauss 节点/权重用于自适应 Gauss–Kronrod | §6.6 注记；Ch12 数值积分应用 |
| 保留 | Ch3 `thm:interpolation-error`、`thm:hermite-error` | 已完整证明 | 本章作为证明工具引用 |

## 六、证明策略表

| 定理/命题 | 证明策略 | 关键工具 |
|---|---|---|
| `<prop:difference-quotient-errors>` | Taylor 展开 $f(x plus.minus h)$ 到 $h^3$ 或 $h^4$，代入差商 | Taylor 公式 |
| `<prop:newton-cotes-degree>` | 插值型权重使规则对 $Pi_n$ 精确；对称节点下 $n$ 偶数时 $n+1$ 次奇函数部分积分为零且规则对称求和为零 | Lagrange 基、对称性 |
| `<thm:trapezoidal-error>` | $f - p_1 = f''(xi_x)/2 (x-a)(x-b)$ 积分；$(x-a)(x-b)$ 定号用积分中值定理 | `thm:interpolation-error`、介值定理 |
| `<thm:simpson-error>` | 取 Hermite 三次插值在 $a,m,m,b$（$m$ 为二重节点），其积分等于 Simpson 规则；误差积分 $integral f^((4))(xi_x)/4! (x-a)(x-m)^2(x-b)$ | `thm:hermite-error`、定号积分 |
| `<thm:composite-trapezoidal-error>` | 逐段梯形误差求和，$sum h^3 = (b-a)h^2$，用 $f''$ 介值定理合并 | §6.2 梯形误差、介值定理 |
| `<thm:composite-simpson-error>` | 逐段 Simpson 误差求和，$sum h^5 = (b-a) h^4$ | §6.2 Simpson 误差、介值定理 |
| `<thm:tensor-product-error>` | Fubini：先对 $x$ 用一维规则，再对 $y$ 用一维规则；误差相加 | Fubini、一维误差估计 |
| `<prop:richardson-elimination>` | 将 $A(h)$ 与 $A(h/2)$ 展开代入 $R(h)$，$h^(p_1)$ 项系数相消 | 渐近展开 |
| `<thm:trapezoidal-expansion>` | Euler–Maclaurin 求和公式（或对 $f in C^(2m)$ 分部积分展开）；只给陈述与思路 | Euler–Maclaurin、分部积分 |
| `<thm:romberg-convergence>` | 对 $j$ 归纳：若 $R_(k,j-1)$ 误差为 $sum_(l >= j) c_l h_k^(2l)$，外推消去 $h_k^(2j)$ 项，余项从 $h_k^(2j+2)$ 起 | §6.4 偶次展开、Richardson 消元 |
| `<thm:gauss-quadrature-existence>` | 取 $p_n$ 的零点（实单根）为节点；对 $q = p_n s + r$（$deg s, r < n$）用正交性与插值精确性得 $2n-1$ 次；唯一性由正交性强制 $p_n$ 为节点多项式 | `thm:orthogonal-polynomial-zeros`、多项式除法 |
| `<prop:gauss-weight-positivity>` | $ell_i^2$ 次数 $2n-2 <= 2n-1$，精确性给出 $w_i = integral w ell_i^2 > 0$ | 代数精度 |
| `<thm:gauss-legendre-error>` | Hermite 插值在 $n$ 个节点二重（$2n$ 条件），误差 $integral f^((2n))(xi_x)/(2n)! omega^2$；$omega = c P_n$，$integral P_n^2 = 2/(2n+1)$，得常数 | `thm:hermite-error`、Legendre 范数 |
| `<prop:simpson-error-estimate>` | 设 $I - S = C h^5$（$h$ 半宽）；两半区间误差和 $C h^5/16$；$S_2 - S = (15/16) C h^5$，故 $I - S_2 approx (S_2 - S)/15$ | Simpson 误差渐近式 |
| `<thm:adaptive-error-control>` | 递归分配容差 $1/2$；接受面板满足局部误差 $<=$ 分配容差，求和 $<= "tol"$；连续性使误差随 $h -> 0$ 趋零，有限深度终止 | 递归、误差估计 |

## 七、公式编号规划

| 标签 | 公式 | 说明 |
|---|---|---|
| `<eq:difference-quotients>` | $D_+$, $D_-$, $D_0$ 定义 | 三种差商 |
| `<eq:difference-expansions>` | $D_+(h) = f' + h/2 f'' + h^2/6 f''' + dots.c$ 等 | 误差展开 |
| `<eq:five-point-derivative>` | $(-f(x+2h)+8f(x+h)-8f(x-h)+f(x-2h))/(12h)$ | 五点中心差商 |
| `<eq:central-optimal-step>` | $h^* = (3 epsilon slash M)^(1 slash 3)$ | 中心差商最优步长 |
| `<eq:quadrature-rule>` | $Q(f) = sum_(i=0)^n A_i f(x_i)$，$A_i = integral_a^b ell_i(x) dif x$ | 插值型求积 |
| `<eq:newton-cotes-weights>` | $A_i = (b-a) C_i^((n))$（等距节点权重） | Newton–Cotes 权重 |
| `<eq:trapezoidal-rule>` | $T(f) = (b-a)/2[f(a)+f(b)]$，误差 $-(b-a)^3/12 f''(xi)$ | 梯形公式 |
| `<eq:simpson-rule>` | $S(f) = (b-a)/6[f(a)+4f(m)+f(b)]$，误差 $-(b-a)^5/2880 f^((4))(xi)$ | Simpson 公式 |
| `<eq:composite-trapezoidal>` | $T_n = h[1/2 f_0 + sum_(i=1)^(n-1) f_i + 1/2 f_n]$ | 复化梯形 |
| `<eq:composite-simpson>` | $S_n = h/3[f_0 + 4 sum_"odd" + 2 sum_"even" + f_n]$ | 复化 Simpson |
| `<eq:tensor-product>` | $Q(f) = sum_(i,j) A_i B_j f(x_i, y_j)$ | 张量积求积 |
| `<eq:richardson>` | $R(h) = (2^(p_1) A(h/2)-A(h))/(2^(p_1)-1)$ | Richardson 外推 |
| `<eq:romberg-recursion>` | $R_(k,j) = (4^j R_(k,j-1)-R_(k-1,j-1))/(4^j-1)$ | Romberg 递推 |
| `<eq:gaussian-quadrature>` | $Q_n(f) = sum_(i=1)^n w_i f(x_i)$，代数精度 $2n-1$ | Gauss 求积 |
| `<eq:gauss-legendre-error>` | 误差 $= ((b-a)^(2n+1) (n!)^4)/((2n+1)[(2n)!]^3) f^((2n))(xi)$ | Gauss–Legendre 误差 |
| `<eq:adaptive-simpson>` | 自适应 Simpson 递归与误差估计公式 | 自适应算法 |

## 八、图片规划

| # | 文件名 | 标签 | 内容 | 布局 | 优先级 |
|---|---|---|---|---|---|
| 1 | `quadrature-convergence.svg` | `<fig:quadrature-convergence>` | 对 $integral_0^1 e^x dif x$，复化梯形与复化 Simpson 的绝对误差随子区间数 $n$（$n=2,4,8,16,32,64$）的双对数图；两条直线斜率分别为 $-2$ 与 $-4$，标出参考斜率 | 单面板（双对数） | A |
| 2 | `adaptive-quadrature.svg` | `<fig:adaptive-quadrature>` | 自适应 Simpson 对 $f(x)=1 slash (1+100(x-0.3)^2)$ 在 $[0,1]$ 上的最终面板：上图函数曲线 + 按深度着色的细分点竖线；下图面板长度（对数坐标）随位置变化，展示峰值附近细分密集、远处稀疏 | 2×1 | A |

- 图 1 放 §6.3；图 2 放 §6.6。
- 写作时用 `wiki/assets/null.svg` 占位；完成后写 `scripts/quadrature-convergence.py`、`scripts/adaptive-quadrature.py`，`uv run` 生成 SVG，PNG 预览核验。

## 九、教材对照

| 教材 | 对应内容 | 本章差异 |
|---|---|---|
| 李庆扬《数值分析》第 5 版第 7 章 | 数值微分、Newton–Cotes、复化求积、Romberg、Gauss 求积、自适应 | 统一以「插值求导/积分」为主线；显式回链 §1.5 最优步长与 §5.4 正交多项式；增加张量积误差与自适应误差控制 |
| Burden & Faires 第 10 版第 4 章 | 数值微分、Richardson 外推、Newton–Cotes、复化、Romberg、Gauss 求积、自适应 | 增加代数精度对称性证明、Simpson 误差的 Hermite 证明、Gauss–Legendre 误差推导 |

## 十、写作顺序建议

1. 章首导言 + §6.1（差商、误差、最优步长、算例）→ 编译验证
2. §6.2（求积规则、代数精度、梯形/Simpson 误差、表、算例）→ 编译验证
3. §6.3（复化梯形/Simpson、张量积、算例、图占位）→ 编译验证
4. §6.4（Richardson、梯形偶次展开、Romberg、算例）→ 编译验证
5. §6.5（Gauss 存在性、正权、Gauss–Legendre 误差、表、算例）→ 编译验证
6. §6.6（误差估计、自适应算法、误差控制、算例、图占位）→ 编译验证
7. 生成两张图脚本与 SVG，替换占位并最终 `typst compile` 退出码 0

每节写完执行 `[_\^]([a-zA-Z]+)\(` 与 `§` 自查（正文不得出现 `§x.y`）。

## 十一、决策记录

| 决策点 | 选定方案 | 理由 |
|---|---|---|
| §6.1 最优步长 | 前向差商引用 §1.5 的 `prop:optimal-step-size`，本节补中心差商 | 避免重复；§1.5 已承诺中心差商 $h^*=(3epsilon slash M)^{1/3}$ |
| §6.5 存在性 | 完整证明 $2n-1$ 次代数精度、节点为正交多项式零点、权重为正 | 核心定理；回链 §5.4 零点定理 |
| 配图 | 2 张：复化求积收敛对比、自适应细分 | 分别对应 §6.3 与 §6.6 的核心直觉 |

## 十二、风险与写入时机

- 当前 `initial.typ` 中 Ch6 为占位一级标题（L2695），其后紧接 Part III 与 Ch7；现在写入 Ch6 不会造成编号错位。
- 注意 Typst 数学中的 `"T"` 引号成对、`sum_"odd"` 类下标需加引号、`O(h^2)` 写法与 `O` 字体；写完逐节编译。
- 图 1 需验证斜率与理论一致；图 2 的自适应算法需与正文误差估计一致，确保面板数合理。
