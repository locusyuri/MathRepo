# 第 6 章「Numerical Integration and Differentiation // 数值积分与数值微分」重构大纲

> 状态：已按教材《数值积分与数值微分》（第 7 章，PDF 第 128–146 页及习题页）完成重构，正文位于 `6.Mathématiques appliquées/Analyse Numérique/initial.typ`。
> 任务类型：**B 类补全/重构**；原有微分优先结构改为教材顺序（积分引论 → 插值求积 → 复化 → Romberg → Gauss → 数值微分），现代扩展归入 §6.7。

## 一、结构方案

| 节 | 标题 | 核心内容 |
|---|---|---|
| §6.1 | Introduction to Quadrature // 求积公式引论 | 机械求积、误差、代数精度、稳定性、正权稳定、收敛性与多项式精确性收敛定理 |
| §6.2 | Interpolatory Quadrature and Newton–Cotes // 插值型求积与 Newton–Cotes 公式 | `=== Interpolatory Quadrature`（Lagrange 构造、余项、等价刻画）；`=== Newton–Cotes Formulas`（Cotes 系数、梯形/Simpson/Cotes 表）；`=== Even-Order Exactness and Remainders`（偶阶精度、余项） |
| §6.3 | Composite Quadrature // 复化求积 | `=== Composite Trapezoid, Simpson and Cotes`；`=== Convergence Order and Error Bounds`（收敛阶、误差限反求 n、函数表算例） |
| §6.4 | Richardson Extrapolation and Romberg Integration // Richardson 外推与 Romberg 积分 | `=== Trapezoidal Recursion`；`=== Romberg Formulas`（$S_n,C_n,R_n$ 与 $\sin x/x$ 表）；`=== General Richardson Extrapolation`（偶次展开与收敛定理） |
| §6.5 | Gaussian Quadrature // Gauss 求积公式 | `=== Gauss Points and Orthogonal Polynomials`（存在唯一、一般余项、正权、稳定）；`=== Gauss–Legendre Formulas`（区间变换、Legendre 节点表、误差） |
| §6.6 | Numerical Differentiation // 数值微分 | `=== Difference Quotients and Optimal Step`；`=== Interpolatory Differentiation and Three-Point Formulas`；`=== Five-Point Formulas and Worked Example` |
| §6.7 | Extensions: Multiple Integrals and Adaptive Quadrature // 扩展：多重积分与自适应求积 | `=== Tensor-Product Quadrature`；`=== Adaptive Quadrature` |

## 二、教材对照与代表习题

- 教材 7.1 引论 → §6.1；7.2 插值型求积与 Newton–Cotes → §6.2；7.3 复化求积 → §6.3；7.4 Romberg → §6.4；7.5 高斯 → §6.5；7.6 数值微分 → §6.6。
- 教材未涉及的多重积分与自适应求积保留为 §6.7 扩展。
- 采用/改写的代表习题：
  - 习题 1（对称三点公式最大代数精度）→ `<ex:quadrature-parameters>`；
  - 习题 6（复化梯形求 $\int_0^1 e^{-x} dx$ 使误差 $\le 10^{-6}$ 的 $n$）→ `<ex:composite-error-bound>`；
  - 教材例题 7.6（三点/五点导数对比）→ `<ex:five-point-derivative>`；
  - 教材例题 7.5（Romberg 表）→ `<ex:romberg-table>`。
- 例题去重：$e^x$ 只保留在 Gauss–Legendre 算例；复合求积保留 $e^x$ 误差表并增加 $e^{-x}$ 误差限算例；Romberg 用 $\sin x/x$。

## 三、关键标签与公式

- 新增定义/命题：`<def:quadrature-error>`、`<def:interpolatory-quadrature>`、`<prop:interpolatory-quadrature-remainder>`、`<prop:interpolatory-quadrature-characterization>`、`<def:quadrature-convergence>`、`<def:composite-cotes>`、`<thm:composite-cotes-error>`、`<def:quadrature-order>`、`<thm:gauss-remainder>`、`<cor:gauss-stability>`、`<prop:interpolatory-differentiation-error>`、`<prop:three-point-derivative-formulas>`。
- 新增公式：`<eq:quadrature-error>`、`<eq:interpolatory-remainder>`、`<eq:quadrature-stability>`、`<eq:quadrature-order>`、`<eq:composite-cotes>`、`<eq:romberg-simpsons>`、`<eq:romberg-cotes-romberg>`、`<eq:gauss-remainder>`、`<eq:interval-transform>`、`<eq:node-differentiation-error>`、`<eq:two-point-derivative>`、`<eq:three-point-derivative>`、`<eq:second-derivative>`。
- 保留关键既有标签：`<thm:trapezoidal-error>`（Ch11 引用）、`<thm:simpson-error>`、`<thm:composite-trapezoidal-error>`、`<thm:composite-simpson-error>`、`<thm:trapezoidal-expansion>`、`<thm:romberg-convergence>`、`<thm:gauss-quadrature-existence>`、`<thm:gauss-legendre-error>`、`<prop:simpson-error-estimate>`、`<def:adaptive-quadrature>`、`<thm:adaptive-error-control>` 等。

## 四、图片

- 保留 `<fig:quadrature-convergence>`（§6.3）。
- 保留 `<fig:adaptive-quadrature>`（§6.7）。
- 新增 `<fig:three-difference-quotients>`（§6.6）：前向/后向/中心差商的割线斜率与切线对比。
- 脚本：`scripts/quadrature-convergence.py`、`scripts/adaptive-quadrature.py`、`scripts/three-difference-quotients.py`。

## 五、写作与验证

- 顺序：§6.1 → §6.2 → §6.3 → §6.4 → §6.5 → §6.6 → §6.7，每节完成后编译。
- 最终 `typst compile --root . "6.Mathématiques appliquées/Analyse Numérique/initial.typ" "6.Mathématiques appliquées/Analyse Numérique/initial.pdf"` 通过。
- 蓝色规则复查：每个 `==` 下 `===` 数量为 0 或至少 2；无 `§x.y` 正文引用；无孤立 `===`。
