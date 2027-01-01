#import "../../TypstTemplate/math-notes.typ": *

#set document(
  title: "Mécanique quantique",
  author: "Violet",
  date: datetime.today(),
)

#show: apply-style

// --------------------------------------------------------------------------
// Cover + Outline
// --------------------------------------------------------------------------

#make-cover(
  "Mécanique quantique",
  "Violet",
  subtitle: "A notebook for quantum mechanics",
  institute: "Notiz Physique",
  date: datetime.today().display(),
  version: "v0.2.0",
  extra-info: "This is a notebook for quantum mechanics.",
)

#make-outline(depth: 2, title: "Contents")

// ==========================================================================
// 目录蓝图 (Planned Outline)
// ==========================================================================
// 主线叙事：基础（旧量子论 + 数学语言 + 公设）→ 精确可解系统（一维/三维/自旋）→
//           方法（微扰/变分/WKB/散射）与多粒子 → 应用（核/粒子/固体/激光/超导）→ 进阶形式
//
// 教材基线：《大学物理》第 5 篇 量子物理（第 21 章 量子物理基础；第 22 章 原子核物理和
//           粒子物理简介；第 23 章 固体物理基础），机械工业出版社。
//           教材是知识点基线（必须全覆盖），但组织顺序按知识依赖重排；教材之外的标准
//           内容（形式体系深化、近似方法、散射、相对论量子力学、路径积分、量子信息）
//           作为 Part III 与 Part V 的扩展。
//
// 分 Part 依据（参考知名教材的分块方式）：
// - Griffiths, Introduction to Quantum Mechanics：12 章不分 Part，实际聚成
//   ①波函数与公设 ②一维/三维精确解（含角动量、氢原子、自旋）③全同粒子
//   ④近似方法（微扰/变分/WKB）⑤散射 ⑥相对论与专题
// - Sakurai, Modern Quantum Mechanics：7 章，①基本概念 ②量子动力学 ③角动量
//   ④对称性 ⑤近似方法 ⑥散射 ⑦全同粒子
// - Shankar, Principles of Quantum Mechanics：4 个 Part（数学基础 / 非相对论量子力学 /
//   近似方法 / 相对论量子力学），共 21 章
// - Cohen-Tannoudji, Mécanique quantique：卷 I 6 章（波与粒子 / 量子公设 / 一维势 /
//   ...），按「形式 → 应用」成对编排
// - 曾谨言《量子力学》：12 章，近似方法与散射居中，多粒子与场论收尾
// 共同结构是 4–5 个知识块：基础 → 精确解 → 方法（含多体）→ 应用 → 进阶。
// 本笔记取 5 Part、27 Chapter，与仓库其他笔记（Optique 4 Part、Électrodynamique 6 Part、
// Analyse Fonctionnelle 4 Part）的粒度一致，且 Part 内章数均衡（4/6/6/6/5）。
//
// 职责边界 (SRP Boundaries)：
// - 本笔记负责：量子力学公设与形式体系、Schrödinger 方程与精确解、角动量与自旋、
//   全同粒子、近似方法与散射、相对论量子力学与路径积分、量子信息；
//   以及教材第 22–23 章的核物理/粒子物理/固体/激光/超导导论（无其他笔记承担）。
// - 黑体辐射的统计推导（光子气体、Planck 公式、Stefan–Boltzmann、Wien、Rayleigh–Jeans）
//   → Thermodynamique §17.1–17.2；本笔记 Ch 1 仅作历史动机与结论引用
// - 光的量子性（Planck 定律、光电效应、Compton 散射）→ Optique §14.1–14.3；
//   本笔记 Ch 1 只复述结论并交叉引用，不重复推导
// - 电磁场量子化、Fock 态、光子统计、压缩态 → Optique Ch 15–17；
//   本笔记 §7.5 只保留抽象相干态（最小不确定态），场的量子化归 Optique
// - 激光速率方程与阈值条件 → Optique §19.1；本笔记 Ch 21 从原子物理层面讲
//   Einstein 系数与粒子数反转，激光器件细节引用 Optique
// - 量子密钥分发与光子纠缠实验 → Optique §19.2–19.3；本笔记 Ch 27 只讲抽象理论
// - Hilbert 空间/有界与无界算子/谱定理的完整证明 → Analyse Fonctionnelle；
//   本笔记 Ch 3 只陈述并直接使用
// - Fourier 变换、δ 函数与广义函数、Sobolev 空间 → Analyse Harmonique
// - 变分法、Hamilton 力学、Poisson 括号、Hamilton–Jacobi 理论 → Mécanique analytique；
//   本笔记 Ch 13（WKB）与 Ch 26（路径积分）直接引用其结论
// - 狭义相对论运动学与四维矢量 → Mécanique analytique Ch 19 / Électrodynamique Part VII；
//   本笔记 Ch 25 只引用
// - 量子统计分布（Bose–Einstein、Fermi–Dirac）→ Thermodynamique Ch 16–17；
//   本笔记 Ch 16 只引用其结论
//
// 与相关笔记的衔接：
// - Optique Part IV 明确要求本笔记提供 Hilbert 空间、算符与相干态的形式体系
//   （见 Optique 蓝图「职责边界」），故本笔记 Part I 必须自足，不能只留引用
// - Thermodynamique 第 17 章把 Planck 定律定位为「统计力学结果」，本笔记 Part I
//   把它定位为「量子论的历史起点」，两者视角互补，均在 Ch 1 交叉引用
// - Mécanique analytique 的 Hamilton–Jacobi 理论（Ch 14）与 WKB（本笔记 Ch 13）、
//   路径积分（本笔记 Ch 26）构成「经典—半经典—量子」三级对应
//
// 修订记录：
// - 2026-11-23 v1：7 Part / 27 章（旧量子论、数学与公设、一维、三维与自旋、近似与散射、
//   应用、进阶）。问题：Part 粒度过细，「旧量子论」与「数学与公设」其实同属基础块，
//   「精确解」被拆成一维与三维两块而中间缺少方法支撑。
// - 2026-11-23 v2（本版）：合并为 5 Part。旧 Part I + Part II → 新 Part I；旧 Part III +
//   Part IV → 新 Part II；旧 Part V + 旧 Ch 11（全同粒子）→ 新 Part III（Sakurai 的
//   「微扰 → 散射 → 全同粒子」顺序）；旧 Part VI → 新 Part IV；旧 Part VII → 新 Part V。
//   章内容与节划分不变，仅重排归属与编号。

// ==========================================================================
// Part I — Foundations: Waves, States and Postulates (量子论基础与公设)
// ==========================================================================
// 设计思路：把旧量子论、数学语言与五条公设收成一条连续论证链——
//           「经典物理为何失效 → 需要什么数学工具 → 用什么公设取代经典力学」。
//           教材 21.1–21.3.2 的知识点全部落在这里；光的量子性压缩为引用（Optique 已完整处理），
//           篇幅让给教材独有、且后续反复使用的 Bohr 模型与物质波。
//           Griffiths 把波函数、概率、不确定关系与旧量子论实验合为第 1 章，
//           Shankar 把数学基础单列 Part，本笔记取折中：四章同属一个基础 Part。
// 对应教材：21.1 量子论的出现；21.2 物质波与不确定关系；21.3.1–21.3.2 薛定谔方程与波函数条件

// --- Chapter 1: The Old Quantum Theory (旧量子论) ---

//   Section 1.1: Blackbody Radiation and Planck's Quantum Hypothesis (黑体辐射与普朗克能量子假说)
//     - 热辐射、黑体模型与基尔霍夫定律
//     - Stefan–Boltzmann 定律与 Wien 位移定律（引用 Thermodynamique §17.2）
//     - Rayleigh–Jeans 公式与紫外灾难（经典困难的定量表述）
//     - Planck 能量子假设、Planck 公式及其两个经典极限（推导引用 Optique §14.1）
//   Section 1.2: The Photoelectric Effect and Light Quanta (光电效应与光量子)
//     - === The Photoelectric Effect and the Light Quantum Hypothesis (光电效应与光量子假说)
//     - 光电效应的实验规律：饱和光电流、截止电压、红限频率、瞬时性
//     - Einstein 光量子假设与光电方程，逸出功与截止电压的测量
//     - === Wave-Particle Duality of Light (光的波粒二象性)：光子静质量、质量、动量
//     - === Compton Scattering (康普顿散射)：Compton 偏移公式与推导（引用 Optique §14.2–14.3）
//   Section 1.3: Atomic Spectra and Bohr's Model (原子光谱与玻尔氢原子理论)
//     - === The Hydrogen Spectrum (氢光谱规律)：波数、Rydberg 公式、Lyman/Balmer/Paschen/Brackett/Pfund 系
//     - === The Rutherford Model (卢瑟福模型)：核式模型与经典电动力学的两个困难
//     - === Bohr's Postulates (玻尔假设)：定态、跃迁频率条件、角动量量子化
//     - 轨道半径、能级公式、电离能与 Rydberg 常数的导出
//     - Franck–Hertz 实验：能级分立的直接验证
//     - 对应原理（大 n 极限）与旧量子论的局限（为何需要波动方程）

// --- Chapter 2: Matter Waves and the Uncertainty Principle (物质波与不确定关系) ---

//   Section 2.1: De Broglie Matter Waves (德布罗意物质波)
//     - === The de Broglie Hypothesis (德布罗意假设)
//     - de Broglie 关系 λ = h/p、ν = E/h 及其相对论形式
//     - 电子衍射实验（Davisson–Germer、Thomson）与双缝干涉
//     - 实物粒子的波粒二象性、互补原理
//     - Bohr 量子化条件的物质波解释（驻波条件）
//     - === The Born Interpretation (波恩解释)：概率波、|ψ|² 为概率密度、单值有限连续归一
//   Section 2.2: Wave Packets and Dispersion (波包与色散)
//     - 波包构造：平面波的叠加、Fourier 频谱（引用 Analyse Harmonique）
//     - 相速度与群速度、de Broglie 波的色散关系
//     - 波包扩散与「粒子」定位的困难
//   Section 2.3: The Heisenberg Uncertainty Relation (海森堡不确定关系)
//     - Δx·Δp ≥ ℏ/2 的表述与量级估计
//     - 单缝衍射与 γ 射线显微镜：测量论证
//     - 能量-时间不确定关系与能级自然宽度
//     - 零点能与定态稳定性的定性推论
//     - 从经典轨迹到概率描述：为何需要波函数（过渡到 Ch 3–4）

// --- Chapter 3: The Mathematical Language of Quantum Mechanics (量子力学的数学语言) ---

//   Section 3.1: State Vectors and Dirac Notation (态矢量与狄拉克符号)
//     - ket/bra、内积、范数、正交归一系
//     - 态空间即平方可积函数空间 L²（完备性证明引用 Analyse Fonctionnelle）
//     - 连续基与 δ 函数归一化
//   Section 3.2: Linear Operators and Their Algebra (线性算符及其代数)
//     - 线性算符、算符的加法/数乘/乘积、对易子与反对易子
//     - Hermite（自伴）算符与实本征值、正交本征函数系
//     - 幺正算符与内积保持、投影算符与正交分解
//   Section 3.3: Eigenvalue Problems and Spectral Decomposition (本征值问题与谱分解)
//     - 本征值、本征态、简并与本征子空间
//     - 分立谱与连续谱、谱定理（陈述，不证明）
//     - 完备性关系（closure relation）与单位分解
//   Section 3.4: Functions of Operators and Commutators (算符函数与对易关系)
//     - 算符函数、指数算符、时间演化算符 U(t)
//     - 对易子与相容可观测量、共同本征态
//     - 不确定性关系的一般形式（对易子的直接推论，详细推导见 §4.6）
//   Section 3.5: Representations and Basis Transformations (表象与基变换)
//     - 坐标表象与动量表象、波函数作为态矢量的投影
//     - 基变换、幺正矩阵、变换算符
//     - Fourier 变换即坐标表象与动量表象之间的幺正变换（引用 Analyse Harmonique）

// --- Chapter 4: Postulates of Quantum Mechanics (量子力学公设) ---

//   Section 4.1: The State Postulate (态公设与波函数)
//     - 微观态由波函数（态矢量）完全描述
//     - 波函数的标准条件：单值、有限、连续、平方可积
//     - 归一化条件与相对概率解释
//   Section 4.2: Observables as Hermitian Operators (可观测量与厄米算符)
//     - 可观测量 ↔ 厄米算符；力学量的算符化规则
//     - 位置、动量、角动量、Hamilton 量算符
//   Section 4.3: Measurement and Probability (测量与概率)
//     - 本征值即可能的测量值、Born 概率解释
//     - 期望值、方差与不确定度
//     - 测量塌缩、重复测量的可复现性
//     - 相容与不相容可观测量的测量次序
//   Section 4.4: Time Evolution and the Schrödinger Equation (时间演化与薛定谔方程)
//     - 时间演化算符与无穷小生成元
//     - 含时 Schrödinger 方程、定态与能量本征态
//     - 守恒量与概率守恒（连续性方程见 §5.2）
//   Section 4.5: The Superposition Principle (叠加原理)
//     - 线性叠加、干涉项与相位
//     - 叠加态与测量塌缩的关系、宏观可区分性
//   Section 4.6: The General Uncertainty Relation (一般不确定关系)
//     - Robertson 不等式、对易子与不确定度的定量关系
//     - 最小不确定态、Gaussian 波包
//     - 能量-时间关系的严格地位（非对易子推论）

// ==========================================================================
// Part II — Exactly Solvable Systems (精确可解系统)
// ==========================================================================
// 设计思路：教材 21.3.3–21.6.1 的主体，一条「从一维到三维、从无自旋到有自旋」的
//           精确解链：求解流程（Ch 5）→ 方势/δ 势（Ch 6）→ 谐振子（Ch 7）→
//           角动量与中心势（Ch 8）→ 氢原子（Ch 9）→ 自旋（Ch 10）。
//           Ch 8 先立角动量，氢原子只是其最重要的应用，避免旧设计里「氢原子章顺便讲角动量」。
//           轨道磁矩/正常塞曼留在 §9.5（未微扰图像），反常塞曼与精细结构移入 §11.4–11.5。
//           自由粒子与波包并入 §2.2 与 §5.4，一维散射并入 §6.3–6.6，不再单列。
// 对应教材：21.3.3 一维无限深方势阱；21.3.4 方势垒与隧道效应；21.4 一维线性谐振子；
//           21.5 氢原子的量子理论；21.6.1 施特恩-格拉赫实验与电子自旋

// --- Chapter 5: The Schrödinger Equation and Stationary States (薛定谔方程与定态) ---

//   Section 5.1: The Time-Independent Schrödinger Equation (定态薛定谔方程)
//     - 从平面波到波动方程的启发式建立、分离变量
//     - 定态、能量本征值问题的提法
//     - 一维求解流程：分区、通解、边界匹配、归一化
//   Section 5.2: Probability Current and Continuity (概率流与连续性方程)
//     - 概率流密度 j 与连续性方程
//     - 定态的概率流、实波函数与驻波图像
//   Section 5.3: Boundary and Normalization Conditions (边界条件与归一化)
//     - ψ 与 ψ′ 的连续性、势跃变处的匹配条件
//     - δ 势的导数跃变条件（预告 §6.5）
//     - 束缚态与散射态的判定标准
//   Section 5.4: The Free Particle and Wave Packets (自由粒子与波包)
//     - 平面波解、连续谱与 δ 归一化
//     - Gaussian 波包的时间演化、扩散与相干长度
//   Section 5.5: The Classical Limit: Ehrenfest Theorem (经典极限：埃伦费斯特定理)
//     - Ehrenfest 定理与 Newton 方程的期望值形式
//     - 对应原理的定量表述

// --- Chapter 6: One-Dimensional Potentials (一维势场) ---

//   Section 6.1: The Infinite Square Well (一维无限深方势阱)
//     - 能级量子化公式、波函数与节点数
//     - 零点能、宇称、正交完备性
//     - 与经典概率密度对比（大 n 极限）
//   Section 6.2: The Finite Square Well (有限深方势阱)
//     - 分区解与超越方程、束缚态数目与阱深/阱宽的关系
//     - 阱外指数衰减与穿透深度
//     - 无限深极限的回归
//   Section 6.3: Potential Step, Barrier and Tunneling (势阶、方势垒与隧道效应)
//     - E > V 与 E < V 的反射/透射系数
//     - 方势垒透射系数、薄垒/高垒近似、共振透射
//   Section 6.4: Tunneling Phenomena and Applications (隧道效应的应用)
//     - 扫描隧道显微镜（STM）与隧道电流的指数依赖
//     - α 衰变（与 §13.4 的 Gamow 因子呼应）
//     - 半导体隧道二极管、核聚变中的库仑势垒穿透
//   Section 6.5: The Delta-Function Potential (δ 函数势)
//     - δ 势的束缚态（唯一束缚态）与导数跃变
//     - δ 势散射：透射/反射系数
//   Section 6.6: Bound and Scattering States (束缚态与散射态)
//     - 两类态的光谱特征（分立 vs 连续）、边界条件差异
//     - 一维散射的 S 矩阵与共振（预告 Ch 15）

// --- Chapter 7: The Harmonic Oscillator (一维线性谐振子) ---

//   Section 7.1: The Oscillator Potential (谐振子的势函数)
//     - 经典振子回顾、抛物线近似与 Taylor 展开
//     - 无量纲化与特征长度/能量尺度
//   Section 7.2: Analytic Solution and Hermite Polynomials (解析解与厄米多项式)
//     - 级数解法、截断条件与能级量子化
//     - Hermite 多项式、归一化波函数
//   Section 7.3: Ladder Operators (升降算符方法)
//     - a、a† 的定义与对易关系
//     - 能级量子化公式、零点能
//     - 矩阵元与代数求解的优越性
//   Section 7.4: Wave Functions and Probability Densities (能级、波函数与概率密度)
//     - 各能级波函数图形、经典禁区内的指数衰减
//     - 概率密度随 n 的演化与对应原理
//   Section 7.5: Coherent States (相干态)
//     - 相干态的定义（湮灭算符本征态）、最小不确定性
//     - 与经典振子轨道的对应；场的相干态（压缩态）引用 Optique Ch 16
//   Section 7.6: Applications: Molecules and Phonons (应用：双原子分子与声子)
//     - 双原子分子振动光谱与零点能
//     - 声子、固体比热（引用 Thermodynamique §17.3）

// --- Chapter 8: Angular Momentum and Central Potentials (角动量与中心势) ---

//   Section 8.1: Separation of Variables in Spherical Coordinates (球坐标下的分离变量)
//     - 中心势的一般形式、球坐标 Laplacian
//     - 径向与角向变量的分离、角量子数的出现
//   Section 8.2: Angular Momentum Operators (角动量算符)
//     - L 算符的坐标表示、对易关系
//     - 升降算符 L± 与阶梯结构
//   Section 8.3: Eigenvalues and Spherical Harmonics (本征值与球谐函数)
//     - L²、L_z 的本征值与本征函数
//     - 球谐函数、角动量量子化的几何（矢量模型）
//   Section 8.4: The Radial Equation and Effective Potential (径向方程与有效势)
//     - u(r) = rR(r) 的一维化、离心势
//     - 原点与无穷远的渐近行为、边界条件
//   Section 8.5: Three-Dimensional Wells and Degeneracy (三维势阱与简并)
//     - 三维无限深方势阱的能级与简并度
//     - 对称性与简并的关系（预告 §24.3）

// --- Chapter 9: The Hydrogen Atom (氢原子) ---

//   Section 9.1: The Coulomb Potential and Radial Equation (库仑势与径向方程)
//     - 库仑势、无量纲化、渐近解与级数解
//   Section 9.2: Laguerre Polynomials and Radial Functions (拉盖尔多项式与径向函数)
//     - 截断条件与主量子数 n 的来源
//     - 径向波函数、归一化
//   Section 9.3: Energy Levels, Quantum Numbers and Degeneracy (能级、量子数与简并度)
//     - 能级公式（重现 Bohr 结果）、n/l/m 的取值与物理意义
//     - n² 重简并与库仑势的「偶然简并」
//   Section 9.4: Probability Distributions and the Electron Cloud (概率分布与电子云)
//     - 径向分布函数、最可几半径、平均半径
//     - 角分布与 s/p/d 轨道形状、电子云图像
//   Section 9.5: Orbital Magnetic Moment and the Normal Zeeman Effect (轨道磁矩与正常塞曼效应)
//     - 轨道磁矩、Bohr 磁子、Larmor 进动
//     - 正常 Zeeman 效应（能量移动的微扰处理见 §11.5）

// --- Chapter 10: Spin (电子自旋) ---

//   Section 10.1: The Stern-Gerlach Experiment (施特恩-格拉赫实验)
//     - 实验装置与结果：空间量子化的直接证据
//     - 碱金属基态的双线结构 → 自旋假设
//   Section 10.2: Spin Operators and Pauli Matrices (自旋算符与泡利矩阵)
//     - S²、S_z 的本征值与自旋量子数
//     - Pauli 矩阵、自旋态、Bloch 球表示
//   Section 10.3: Spin Precession and Magnetic Resonance (自旋进动与磁共振)
//     - 磁场中的 Larmor 进动、自旋态的时间演化
//     - 磁共振（NMR/MRI）的基本原理
//   Section 10.4: Addition of Angular Momenta (角动量耦合)
//     - 角动量相加、Clebsch–Gordan 系数
//     - 单态与三重态、自旋-轨道耦合与总角动量 J
//   Section 10.5: The Anomalous Zeeman Effect (反常塞曼效应)
//     - Landé g 因子、反常 Zeeman 分裂
//     - Paschen–Back 效应（强弱场过渡，详见 §11.5）

// ==========================================================================
// Part III — Approximation, Scattering and Many-Particle Systems (近似、散射与多粒子)
// ==========================================================================
// 设计思路：教材不涉及的「解不出精确解时怎么办」，同时承接多粒子问题。
//           顺序取自 Sakurai：微扰（Ch 11–12 定态/变分）→ 半经典（Ch 13 WKB）→
//           含时微扰与辐射（Ch 14）→ 散射（Ch 15）→ 全同粒子（Ch 16）。
//           把「全同粒子与多电子原子」放在本 Part 末尾的理由：
//           ① 交换能与 Hartree–Fock 需要先有 §12.4–12.5 的变分方法；
//           ② 电子排布与周期表需要 Ch 10 的自旋与 Pauli 原理；
//           ③ 它同时是 Part IV（核壳层、费米海、能带填充）的直接前提。
// 对应教材：扩展内容（超出教材第 21–23 章范围）；Ch 16 覆盖教材 21.6.2

// --- Chapter 11: Time-Independent Perturbation Theory (不含时微扰理论) ---

//   Section 11.1: Non-degenerate Perturbation Theory (非简并微扰理论)
//     - 一级与二级能量修正、一级波函数修正
//     - 微扰级数的收敛性与适用条件
//   Section 11.2: Degenerate Perturbation Theory (简并微扰理论)
//     - 简并子空间内的对角化、好量子数的选取
//     - 「微扰解除简并」的一般机制
//   Section 11.3: The Stark Effect (斯塔克效应)
//     - 基态（二级效应）与激发态（一级线性效应）
//     - 氢原子 Stark 效应与抛物线坐标
//   Section 11.4: Fine Structure of Hydrogen (氢原子的精细结构)
//     - 相对论动能修正、自旋-轨道耦合、Darwin 项
//     - 精细结构公式与能级移动的量级
//   Section 11.5: The Zeeman Effect (塞曼效应)
//     - 弱场（反常 Zeeman，Landé g 因子）与强场（Paschen–Back）
//     - 与 §9.5、§10.5 的分工

// --- Chapter 12: The Variational Method (变分法) ---

//   Section 12.1: The Variational Principle (变分原理)
//     - 能量泛函、基态能量上界定理
//   Section 12.2: Trial Wave Functions and Bounds (试探波函数与能量上界)
//     - 试探函数的构造原则、标度变换
//   Section 12.3: The Linear Variational Method (线性变分法)
//     - 基组展开、久期方程与广义本征值问题
//   Section 12.4: Application: The Helium Atom (应用：氦原子)
//     - 有效核电荷、屏蔽效应、基态能量估计
//   Section 12.5: The Hartree-Fock Idea (哈特里-福克方法概要)
//     - 自洽场、Slater 行列式与平均场
//     - 与 §16.4 电子排布、§20.2 能带理论的衔接

// --- Chapter 13: The WKB Approximation (WKB 半经典近似) ---

//   Section 13.1: The Semiclassical Expansion (半经典展开)
//     - ℏ 展开、缓变势条件
//   Section 13.2: WKB Wave Functions (WKB 波函数)
//     - 经典允许区与禁区中的解、指数因子
//   Section 13.3: Connection Formulas and Quantization (连接公式与量子化条件)
//     - 转折点附近的 Airy 函数匹配、Bohr–Sommerfeld 量子化
//   Section 13.4: Tunneling and Alpha Decay (隧穿与 α 衰变)
//     - Gamow 因子、势垒穿透概率的指数律
//     - 与 §6.4 的呼应、与 Mécanique analytique Ch 14 的经典极限对应

// --- Chapter 14: Time-Dependent Perturbation Theory and Radiation (含时微扰与辐射) ---

//   Section 14.1: The Interaction Picture and the Perturbation Series (相互作用绘景与微扰级数)
//     - 相互作用绘景（完整讨论见 §23.1）
//     - 一阶含时微扰解、跃迁振幅
//   Section 14.2: Transition Probabilities (跃迁概率)
//     - 跃迁概率的一阶表达式、长时间极限
//   Section 14.3: Fermi's Golden Rule (费米黄金规则)
//     - 态密度、跃迁速率
//   Section 14.4: Harmonic Perturbations and Selection Rules (简谐微扰与选择定则)
//     - 共振吸收/受激辐射、偶极近似
//     - 电偶极选择定则 Δl = ±1、Δm = 0, ±1
//   Section 14.5: Einstein Coefficients and Radiative Transitions (爱因斯坦系数与辐射跃迁)
//     - A、B 系数及其相互关系、自发辐射的量子解释
//     - 与 Ch 21（激光）的衔接
//   Section 14.6: Adiabatic and Sudden Approximations (绝热近似与突然近似)
//     - 绝热定理与 Berry 相位（简述，深入待专题）
//     - 突然近似与量子淬火

// --- Chapter 15: Scattering Theory (散射理论) ---

//   Section 15.1: Cross Sections and the Scattering Amplitude (散射截面与散射振幅)
//     - 微分截面、总截面、入射/散射流
//     - 一维散射的反射与透射系数（复用 §6.3）
//   Section 15.2: Partial Wave Analysis and Phase Shifts (分波分析与相移)
//     - 球面波展开、相移 δ_l、分波截面
//   Section 15.3: The Born Approximation (玻恩近似)
//     - 一阶 Born 振幅、Yukawa/Coulomb 势的散射
//   Section 15.4: The Optical Theorem (光学定理)
//     - 前向散射振幅与总截面的关系
//   Section 15.5: Low-Energy Scattering and the Scattering Length (低能散射与散射长度)
//     - s 波主导、散射长度、束缚态判据

// --- Chapter 16: Identical Particles and Many-Electron Atoms (全同粒子与多电子原子) ---

//   Section 16.1: Indistinguishability and Exchange Symmetry (全同粒子与交换对称性)
//     - 不可分辨性、交换算符与对称/反对称波函数
//     - 交换简并的消除（与 §12.4 氦原子衔接）
//   Section 16.2: Bosons, Fermions and the Pauli Principle (玻色子、费米子与泡利原理)
//     - 自旋-统计定理、Pauli 不相容原理
//     - 费米海与填充规则；Bose 凝聚（引用 Thermodynamique Ch 17）
//   Section 16.3: Helium and the Exchange Interaction (氦原子与交换相互作用)
//     - 氦原子能级、正氦与仲氦
//     - 交换能的来源及其对 Hund 规则的影响
//   Section 16.4: Electronic Configuration and the Periodic Table (电子排布与元素周期表)
//     - 四个量子数 (n, l, m_l, m_s) 与壳层/次壳层容量
//     - 能级次序、填充顺序与 Hund 规则
//     - 原子半径、电离能的周期性；元素周期表的结构解释
//   Section 16.5: Molecules and the Chemical Bond (分子与化学键)
//     - H₂⁺ 与 LCAO 近似、成键/反键轨道
//     - 共价键的量子力学解释；分子光谱（转动/振动/电子）

// ==========================================================================
// Part IV — Quantum Physics Applications: Nuclei, Particles and Solids (量子物理应用)
// ==========================================================================
// 设计思路：教材第 22–23 章的完整覆盖。这些内容属于「量子力学的应用与延伸」，
//           没有其他笔记承担（Thermodynamique 只做光子气体，Optique 只做激光的
//           场论/速率方程），故由本笔记以导论深度承担：保留教材结论与量级估计，
//           不展开量子场论、多体理论、BCS 推导细节。
//           排列「核 → 粒子 → 固体 → 激光 → 超导」与教材一致；激光放在固体之后，
//           因为受激辐射需要 §14.5 与 Ch 20 的能带图像。
//           本 Part 是全书唯一的「应用段」，前三个 Part 提供语言、解与方法。
// 对应教材：22.1 原子核的基本性质；22.2 结合能与放射性衰变；22.3 粒子物理简介；
//           23.1 固体的能带结构；23.2 半导体、绝缘体、导体；23.3 激光原理；23.4 超导电性

// --- Chapter 17: Basic Properties of Nuclei (原子核的基本性质) ---

//   Section 17.1: The Proton-Neutron Model (质子-中子模型)
//     - 核素、同位素、同量异位素；核半径与核密度
//     - 核的组成与电荷数/质量数
//   Section 17.2: Nuclear Spin and Magnetic Moments (核自旋与磁矩)
//     - 核自旋、核磁矩与核磁子
//     - 磁共振与 MRI 的物理基础（与 §10.3 衔接）
//   Section 17.3: The Nuclear Force (核力)
//     - 核力的短程性、饱和性、电荷无关性
//     - 核力的介子交换图像（定性）

// --- Chapter 18: Binding Energy and Radioactivity (结合能与放射性衰变) ---

//   Section 18.1: Mass Defect and Binding Energy (质量亏损与结合能)
//     - 质量亏损、结合能、平均结合能曲线
//     - 裂变与聚变的能量来源解释
//   Section 18.2: Nuclear Stability and Decay Modes (核的稳定性与衰变类型)
//     - 稳定核素图、中子-质子比
//     - α、β、γ 衰变及其守恒律
//   Section 18.3: The Radioactive Decay Law (放射性衰变定律)
//     - 指数衰变律、半衰期、平均寿命、活度
//     - 放射性定年（¹⁴C）与示踪应用
//   Section 18.4: Nuclear Fission and Fusion (核裂变与核聚变)
//     - 链式反应、临界质量、反应堆基本原理
//     - 聚变条件与太阳能源（与 §6.4 隧穿衔接）

// --- Chapter 19: Elementary Particles (粒子物理简介) ---

//   Section 19.1: Particle Properties and the Four Interactions (粒子特征与四种相互作用)
//     - 质量、电荷、自旋、寿命；四种基本相互作用的比较
//   Section 19.2: Classification of Particles (粒子的分类)
//     - 轻子、强子、规范玻色子；反粒子与粒子-反粒子对称
//   Section 19.3: Quarks and Hadron Structure (夸克与强子结构)
//     - 夸克的种类与电荷、色荷与禁闭
//     - 介子与重子的夸克组成
//   Section 19.4: Unification of Interactions (相互作用的统一)
//     - 电弱统一、大统一设想、标准模型的地位与局限

// --- Chapter 20: Electrons in Solids (固体中的电子) ---

//   Section 20.1: Crystal Structure and Classification (晶体结构与分类)
//     - 晶格、基元、Bravais 格子；单晶/多晶/非晶
//     - 密堆积与常见晶体结构
//   Section 20.2: The Origin of Energy Bands (能带的形成)
//     - 周期势中的电子、Bloch 定理（陈述）
//     - 能级分裂 → 能带 → 能隙；紧束缚与近自由电子图像
//   Section 20.3: Metals, Semiconductors and Insulators (导体、半导体与绝缘体)
//     - 能带填充、Fermi 能级、带隙宽度
//     - 三类固体的能带判据与电导率量级
//   Section 20.4: Doped Semiconductors (杂质半导体)
//     - 施主/受主、n 型与 p 型半导体
//     - 载流子浓度与温度依赖
//   Section 20.5: The p-n Junction and Devices (p-n 结与半导体器件)
//     - 接触势垒、耗尽层、正向/反向偏置
//     - 二极管、晶体管、太阳能电池、LED 的工作原理

// --- Chapter 21: Lasers (激光原理) ---

//   Section 21.1: Absorption, Spontaneous and Stimulated Emission (吸收、自发辐射与受激辐射)
//     - 三种基本过程的 Einstein 系数描述（复用 §14.5）
//   Section 21.2: Population Inversion and Optical Cavities (粒子数反转与光学谐振腔)
//     - 粒子数反转的实现（三能级/四能级）
//     - 谐振腔模式选择、阈值条件（细节引用 Optique §19.1）
//   Section 21.3: Laser Systems (激光器)
//     - 红宝石激光器、He–Ne 激光器、半导体激光器
//   Section 21.4: Properties of Laser Light (激光的特性)
//     - 单色性、方向性、相干性、高亮度
//   Section 21.5: Applications of Lasers (激光的应用)
//     - 加工、医疗、通信、信息存储、惯性约束聚变、量子技术

// --- Chapter 22: Superconductivity (超导电性) ---

//   Section 22.1: Basic Properties of Superconductors (超导的基本特性)
//     - 零电阻、Meissner 效应、临界温度/磁场/电流
//     - 超导体的电磁响应（London 方程，定性）
//   Section 22.2: BCS Theory and Cooper Pairs (BCS 理论与库珀对)
//     - 电子-声子相互作用、Cooper 对、能隙
//     - 同位素效应与比热跃变
//   Section 22.3: Classification of Superconductors (超导材料的分类)
//     - 第 I 类与第 II 类超导体、混合态与磁通涡旋
//     - 高温超导的现状与新动向
//   Section 22.4: The Josephson Effects (约瑟夫孙效应)
//     - 直流与交流 Josephson 效应、Josephson 结
//     - SQUID、电压基准、超导量子比特
//   Section 22.5: Applications of Superconductivity (超导的应用)
//     - 超导磁体、MRI、输电、磁悬浮、量子计算

// ==========================================================================
// Part V — Advanced Formalisms and Topics (进阶形式与专题)
// ==========================================================================
// 设计思路：教材范围之外的自洽进阶段，可在 Part I–IV 完成后按需写作。
//           顺序为「形式 → 对称性 → 相对论 → 路径积分 → 信息」：先把绘景、密度矩阵、
//           对称性讲清（Ch 23–24），再进入相对论量子力学（Ch 25）、路径积分（Ch 26），
//           最后用量子信息收束（Ch 27）。
//           原设计（7 Part 版）把路径积分、相对论量子力学、量子信息塞在同一 Part，
//           并在其前另设「量子动力学与相干态」章；该章内容已拆解：
//           相干态归 §7.5、Berry 相位归 §14.6、波包演化归 §5.4。
// 对应教材：扩展内容，标注「进阶、可选」

// --- Chapter 23: Pictures of Quantum Mechanics and the Density Matrix (绘景与密度矩阵) ---

//   Section 23.1: Schrödinger, Heisenberg and Interaction Pictures (三种绘景)
//     - 态与算符的分工、三者的等价性
//     - Heisenberg 运动方程
//   Section 23.2: The Density Operator: Pure and Mixed States (密度算符：纯态与混合态)
//     - 密度算符的定义与性质、纯态判据
//     - 系综诠释、部分迹与约化密度矩阵
//   Section 23.3: Measurement, Decoherence and the Classical Limit (测量、退相干与经典极限)
//     - 测量问题的诸诠释、环境诱导退相干
//     - 宏观可区分性与经典世界的涌现
//   Section 23.4: Entropy and Entanglement Measures (熵与纠缠度量)
//     - von Neumann 熵、纠缠熵
//     - 与 §27.2 的衔接

// --- Chapter 24: Symmetry and Conservation Laws (对称性与守恒律) ---

//   Section 24.1: Symmetry Transformations and Unitary Operators (对称变换与幺正算符)
//     - 变换群与 Wigner 定理（陈述）
//   Section 24.2: Translation Symmetry and Momentum Conservation (平移对称性与动量守恒)
//     - 平移算符、生成元与动量
//   Section 24.3: Rotation Symmetry and Angular Momentum (旋转对称性与角动量守恒)
//     - 转动算符、角动量作为生成元、简并与对称性的关系
//   Section 24.4: Parity and Time Reversal (宇称与时间反演)
//     - 宇称算符、宇称选择定则
//     - 时间反演与 Kramers 简并
//   Section 24.5: Noether's Theorem in Quantum Mechanics (量子力学中的诺特定理)
//     - 连续对称性 → 守恒量；与 Mécanique analytique Ch 10 的对应

// --- Chapter 25: Relativistic Quantum Mechanics (相对论量子力学) ---

//   Section 25.1: The Klein-Gordon Equation (克莱因-戈尔登方程)
//     - 相对论能量-动量关系、Klein–Gordon 方程的困难
//   Section 25.2: The Dirac Equation (狄拉克方程)
//     - Dirac 方程的建立、协变形式与自由粒子解
//   Section 25.3: Dirac Matrices, Spinors and Spin (狄拉克矩阵、旋量与自旋)
//     - γ 矩阵代数、四分量旋量
//     - 自旋 1/2 的内禀起源
//   Section 25.4: Antiparticles and Hole Theory (反粒子与空穴理论)
//     - 负能态、正电子、粒子-反粒子对称
//   Section 25.5: The Non-Relativistic Limit and the Pauli Equation (非相对论极限与泡利方程)
//     - 从 Dirac 到 Pauli 方程、自旋-轨道耦合的自动出现

// --- Chapter 26: The Path Integral Formulation (路径积分表述) ---

//   Section 26.1: Propagators and Green's Functions (传播子与格林函数)
//     - 时间演化核、传播子的性质与合成
//   Section 26.2: Feynman's Path Integral (费曼路径积分)
//     - 路径求和的定义、作用量权重
//     - 与 Schrödinger 方程的等价性
//   Section 26.3: The Classical Limit and Stationary Phase (经典极限与稳定相位)
//     - ℏ → 0、驻相近似、经典路径的主导地位
//   Section 26.4: Free Particle and Harmonic Oscillator (自由粒子与谐振子的路径积分)
//     - Gaussian 路径积分的精确计算
//   Section 26.5: Semiclassical Expansion and the WKB Limit (半经典展开与 WKB 极限)
//     - 与 Ch 13 的对应、隧穿的瞬子图像（简述）

// --- Chapter 27: Quantum Information and Entanglement (量子信息与纠缠) ---

//   Section 27.1: Qubits and Quantum Gates (量子比特与量子门)
//     - 二能级系统作为 qubit、Bloch 球、单/双比特门
//   Section 27.2: Entanglement and Bell States (纠缠与贝尔态)
//     - 张量积结构、四个 Bell 态
//   Section 27.3: Bell's Inequality and the EPR Paradox (贝尔不等式与 EPR 佯谬)
//     - EPR 论证、定域隐变量、CHSH 不等式与实验判决
//   Section 27.4: Quantum Teleportation (量子隐形传态)
//     - 传态协议、经典通信的必要性
//   Section 27.5: Quantum Computing and Cryptography (量子计算与量子密码)
//     - 量子并行、Deutsch–Jozsa/Grover/Shor 概览
//     - 量子密钥分发（光学实现引用 Optique §19.2）

// ==========================================================================
// 教材覆盖度映射 (Textbook Coverage)
// ==========================================================================
// | 教材位置 | 知识点 | 本笔记位置 | 备注 |
// |---|---|---|---|
// | 21.1.1 | 黑体辐射、Planck 能量子 | §1.1 | 推导引用 Optique §14.1 / Thermodynamique §17 |
// | 21.1.2 | 光电效应、光量子 | §1.2 | 引用 Optique §14.2 |
// | 21.1.3 | 玻尔氢原子理论 | §1.3 | 本笔记自足（Optique 不含） |
// | 21.2.1 | 物质波 | §2.1 | 直接对应 |
// | 21.2.2 | 实物粒子的波粒二象性 | §2.1 | 并入物质波 |
// | 21.2.3 | 不确定关系 | §2.3 + §4.6 | 定性 → 严格（Robertson） |
// | 21.3.1 | 薛定谔方程 | §4.4 + §5.1 | 公设侧 + 求解侧 |
// | 21.3.2 | 波函数标准条件与归一化 | §4.1 + §5.3 | 拆分 |
// | 21.3.3 | 一维无限深方势阱 | §6.1 | 直接对应 |
// | 21.3.4 | 一维方势垒、隧道效应 | §6.3 + §6.4 | 拆为理论 + 应用 |
// | 21.4.1 | 谐振子势函数 | §7.1 | 直接对应 |
// | 21.4.2 | 谐振子方程及求解 | §7.2 + §7.3 | 解析解 + 升降算符 |
// | 21.4.3 | 能级、波函数与概率密度 | §7.4 | 直接对应 |
// | 21.5.1 | 氢原子势函数 | §9.1 | 直接对应 |
// | 21.5.2 | 氢原子方程及求解 | §9.1–9.2 | 角向部分见 Ch 8 |
// | 21.5.3 | 电子概率分布 | §9.4 | 直接对应 |
// | 21.5.4 | 量子化条件、量子数、简并度 | §9.3 | 直接对应 |
// | 21.6.1 | Stern–Gerlach 实验、电子自旋 | §10.1–10.3 | 扩展为完整自旋章 |
// | 21.6.2 | 多电子原子中的电子分布 | §16.1–16.4 | 扩展为全同粒子章 |
// | 22.1.1 | 质子-中子模型 | §17.1 | 直接对应 |
// | 22.1.2 | 核自旋与磁矩 | §17.2 | 直接对应 |
// | 22.1.3 | 核力 | §17.3 | 直接对应 |
// | 22.2.1 | 结合能 | §18.1 | 直接对应 |
// | 22.2.2 | 核的稳定性 | §18.2 | 直接对应 |
// | 22.2.3 | 核衰变 | §18.2 | 直接对应 |
// | 22.2.4 | 放射性衰变定律 | §18.3 | 直接对应 |
// | 22.3.1 | 粒子特征、四种相互作用、分类 | §19.1–19.2 | 直接对应 |
// | 22.3.2 | 强子的夸克结构 | §19.3 | 直接对应 |
// | 22.3.3 | 相互作用的统一 | §19.4 | 直接对应 |
// | 23.1.1 | 晶体结构与分类 | §20.1 | 直接对应 |
// | 23.1.2 | 固体的能带 | §20.2 | 直接对应 |
// | 23.2.1 | 半导体/绝缘体/导体的能带 | §20.3 | 直接对应 |
// | 23.2.2 | 杂质半导体与 p-n 结 | §20.4–20.5 | 直接对应 |
// | 23.3.1–23.3.2 | 激光基本原理与激光器 | §21.1–21.3 | 与 Optique §19.1 分工 |
// | 23.3.3–23.3.4 | 激光特性与应用 | §21.4–21.5 | 直接对应 |
// | 23.4.1 | 超导基本特性 | §22.1 | 直接对应 |
// | 23.4.2 | 超导微观机制 | §22.2 | BCS 定性 |
// | 23.4.3 | 超导材料分类 | §22.3 | 直接对应 |
// | 23.4.4 | 约瑟夫孙效应及应用 | §22.4 | 直接对应 |
// | 23.4.5–23.4.6 | 超导新动向与工业应用 | §22.3 + §22.5 | 并入两节 |

// ==========================================================================
// 结构说明 (Structure Note)
// ==========================================================================
// 本笔记遵循「基础 → 精确解 → 方法与多粒子 → 应用 → 进阶」的五段式主线，
// 共 5 Part、27 Chapter，Part 内章数为 4/6/6/6/5。
//
// Part I（Ch 1–4）：基础块。教材 21.1–21.3.2。旧量子论 → 物质波与不确定关系 →
//   数学语言（Dirac 记号、算符、谱分解、表象）→ 五条公设与严格不确定关系。
// Part II（Ch 5–10）：精确可解系统。教材 21.3.3–21.6.1。求解流程 → 一维势场 →
//   谐振子 → 角动量与中心势 → 氢原子 → 自旋。
// Part III（Ch 11–16）：方法与多粒子。教材外工具段 + 教材 21.6.2。
//   定态微扰 → 变分 → WKB → 含时微扰与辐射 → 散射 → 全同粒子与多电子原子。
// Part IV（Ch 17–22）：应用块。教材 22.1–23.4 全覆盖：核性质、结合能与衰变、
//   粒子物理、固体电子、激光、超导，导论深度、结论导向。
// Part V（Ch 23–27）：进阶块。绘景与密度矩阵 → 对称性 → 相对论量子力学 →
//   路径积分 → 量子信息，标注「进阶、可选」，不阻塞前四个 Part。
//
// 教材覆盖：第 21 章 5 节 20 个知识点、第 22 章 3 节 10 个知识点、
//   第 23 章 4 节 15 个知识点，全部映射到上方覆盖度表，无遗漏。
// ==========================================================================

#part("Foundations: Waves, States and Postulates") // 量子论基础与公设

= The Old Quantum Theory <ch:quantum-hypothesis> // 旧量子论

Classical physics in 1900 could account for neither the spectrum of a hot body nor the stability of an atom.
This chapter records the three failures that forced the quantum hypothesis, in the order in which they were resolved: the blackbody spectrum, the photoelectric effect, and the spectrum of hydrogen.
The thread running through them is a single device — a quantisation condition imposed on a classical system from outside.
Planck quantised the energy of an oscillator, Einstein quantised the energy of the radiation field, and Bohr quantised the angular momentum of an electron.
Each device solved its own problem, none of them followed from a principle, and all of them eventually failed when pushed harder.
The purpose of the chapter is therefore to state the facts that later chapters must explain, not to build a theory.

== Blackbody Radiation and Planck's Quantum Hypothesis // 黑体辐射与普朗克能量子假说

Every body emits electromagnetic radiation, and the spectrum of that emission depends on temperature.
For most surfaces the spectrum also depends on the material, which makes a general law impossible.
The one case in which the material drops out is the ideal absorber.

#definition(name: "Blackbody")[
  A body is called a *blackbody* if it absorbs all radiation incident on it, at every wavelength, without reflection.
]

A blackbody is realised in practice by a cavity with a small hole: radiation entering the hole is absorbed after repeated reflection inside, and radiation leaving the hole is the emission of the cavity walls.

The relevant quantity is the *spectral exitance* $M_lambda$, the power emitted per unit area per unit wavelength interval.
For a blackbody it is a universal function of $lambda$ and $T$ alone.
Summing it over all wavelengths gives the *total exitance* $M$, the power emitted per unit area at all wavelengths,
$
  M = integral_0^oo M_lambda dif lambda.
$
The two measured regularities below concern exactly these two quantities: $M$ as a whole, and the position of the maximum of $M_lambda$.

#law(name: "Kirchhoff's Law of Thermal Radiation")[
  For any body in thermal equilibrium with radiation, the ratio of spectral exitance to spectral absorptance is the same function of $lambda$ and $T$ for all bodies; for a blackbody the absorptance is one, so this ratio is the blackbody spectral exitance $M_lambda$.
]

Kirchhoff's law reduces the problem to a single unknown function of two variables.
Two integrals of that function were measured long before it was known.

#law(name: "Stefan-Boltzmann Law")[
  The total exitance of a blackbody is
  $
    M = sigma T^4, quad sigma = 5.670 times 10^(-8) "W" dot "m"^(-2) dot "K"^(-4).
  $
]

#law(name: "Wien Displacement Law")[
  The wavelength at which the spectral exitance is maximal satisfies
  $
    lambda_"max" T = b, quad b = 2.898 times 10^(-3) "m" dot "K".
  $
]

@fig:blackbody-spectrum shows the measured family of curves, on which both regularities are visible at once: the peak moves towards shorter wavelengths as the temperature rises, and the area under each curve grows as $T^4$.

#figure(
  image("img/blackbody-spectrum.svg", width: 86%),
  caption: [Spectral exitance of a blackbody at four temperatures. Raising the temperature shifts the maximum towards shorter wavelengths and increases the total emitted power.],
  supplement: [Fig.],
) <fig:blackbody-spectrum>

These two laws fix the total power and the position of the peak, and say nothing about the shape of the curve between them.
The shape is what classical physics failed to produce.
Two formulas were proposed before Planck's, an empirical fit that describes the short-wavelength side of the curve and a classical calculation that describes the long-wavelength side.

Wien's formula was the first quantitative fit to the measured curves.
It multiplies a power law by an exponential cutoff,

#eq[$
  M_lambda = (alpha)/(lambda^5) e^(-beta / (lambda T)), quad alpha, beta > 0.
$] <eq:wien-law>

where $alpha$ and $beta$ are empirical constants chosen to fit a given curve.
The formula reproduces the data on the rising side of the peak, at wavelengths short compared with $lambda_"max"$.
It falls off too fast on the long-wavelength side, where experiment follows a power law in $lambda$ rather than an exponential.

Classical statistical mechanics supplied the complementary formula.
Treating the cavity field as a collection of standing waves, each mode carrying the equipartition energy $k_"B" T$, gives the Rayleigh-Jeans formula.

#eq[$
  M_lambda = (2 pi c k_"B" T) / (lambda^4).
$] <eq:rayleigh-jeans>

The formula agrees with experiment in the far infrared, at wavelengths much longer than $lambda_"max"$, and fails at short wavelengths, where the failure is not a small correction.
@fig:blackbody-classical puts the three candidates next to the data at $T = 1646 "K"$: the measurements follow Planck's curve along its whole length, follow Wien's curve on the rising side of the peak, and follow the Rayleigh-Jeans curve only on the far tail.

#figure(
  image("img/blackbody-classical.svg", width: 86%),
  caption: [Measured blackbody spectrum compared with the Planck, Wien and Rayleigh-Jeans formulas. Wien's curve falls too fast on the long-wavelength side, while the Rayleigh-Jeans curve diverges on the short-wavelength side.],
  supplement: [Fig.],
) <fig:blackbody-classical>

The disagreement of the classical curve is therefore not a matter of fitting a constant: the two limits fail in opposite directions, so no choice of parameters can repair the classical result.

#caution(title: "The ultraviolet catastrophe")[
  The Rayleigh-Jeans formula grows without bound as $lambda -> 0$, so the integral that defines $M$ diverges and the predicted total exitance is infinite.
  Since a cavity in thermal equilibrium with its walls would then radiate infinite power, the classical result is not merely inaccurate but impossible.
  Equipartition of energy over infinitely many field modes is the assumption that breaks.
]

Planck's step was not to question equipartition over the field modes but to question the energy of the oscillators in the wall that exchange energy with those modes.

#postulate(name: "Planck's Quantum Hypothesis")[
  The energy of an oscillator of frequency $nu$ in the cavity wall is restricted to the discrete values
  $
    E_n = n h nu, quad n = 0, 1, 2, dots,
  $
  with $h = 6.626 times 10^(-34) "J" dot "s"$, and radiation is emitted or absorbed only in units of $h nu$.
]

Replacing the equipartition average by a discrete Boltzmann average over these levels gives the distribution that carries Planck's name.

#eq[$
  M_lambda = (2 pi h c^2)/(lambda^5) dot 1 / (e^((h c)/(lambda k_"B" T)) - 1).
$] <eq:planck-law>

#note(title: "Where the derivation lives")[
  The counting of cavity modes and the discrete Boltzmann sum are carried out in *Photon Gas and Planck's Law* in the thermodynamics notebook and in *Blackbody Radiation and Planck's Law* in the optics notebook.
  This chapter records only the result and its limits, because the subject of this notebook begins where the classical mode counting stops.
]

The two limits of @eq:planck-law recover both earlier formulas, which is why the older results survive as approximations.
In the short-wavelength limit $h c / lambda >> k_"B" T$ the exponential dominates the denominator, and @eq:planck-law reduces to Wien's distribution of @eq:wien-law with $alpha = 2 pi h c^2$ and $beta = (h c) / k_"B"$.
In the long-wavelength limit $h c / lambda << k_"B" T$ the expansion $e^x - 1 approx x$ turns @eq:planck-law into the Rayleigh-Jeans formula of @eq:rayleigh-jeans.
The classical theory is thus the low-frequency limit of the quantum one, exactly as classical mechanics is the slow-speed limit of relativity.

The size of $h$ explains why the quantum structure of radiation went unnoticed for so long.

#example(name: "Why quantisation is invisible in daily life")[
  A quantum of visible light has energy $h nu approx 2 "eV"$, while the thermal energy at room temperature is $k_"B" T approx 0.026 "eV"$, so at optical frequencies the ratio $h nu / (k_"B" T)$ is of order eighty and quantisation is decisive.
  For a pendulum of frequency $1 "Hz"$, the quantum is $h nu approx 4 times 10^(-15) "eV"$, which at room temperature corresponds to an excitation number $n approx k_"B" T / (h nu) approx 10^(13)$.
  A ladder with $10^(13)$ rungs is a continuum for every practical purpose, so the classical description of a macroscopic oscillator is the correct one.
]

Planck himself treated the discrete energies as a formal device for obtaining the right formula, and tried for years to remove them from the theory.
The next experiment showed that the quantum was not a bookkeeping trick.

== The Photoelectric Effect and Light Quanta // 光电效应与光量子

=== The Photoelectric Effect and the Light Quantum Hypothesis // 光电效应与光量子假说

When light falls on a clean metal surface, electrons are emitted from it; the emitted electrons are called *photoelectrons*.
The effect was discovered by Hertz in 1887 and studied systematically by Lenard, and its regularities are simple enough to state in four lines.
A photocell is operated with a variable retarding voltage $U$: the current saturates at large positive $U$, and vanishes at a stopping voltage $U_c$ that measures the maximum kinetic energy of the emitted electrons.

#law(name: "The Photoelectric Effect: Empirical Laws")[
  - *Saturation current.* At fixed frequency the photocurrent rises with the accelerating voltage and saturates at a value $I_"m"$ proportional to the light intensity, that is, to the number of photons arriving per unit time.
  - *Stopping voltage.* The current vanishes at a stopping voltage $U_c$ independent of the intensity; it measures the maximum kinetic energy of the photoelectrons, $(1/2) m v^2 = e U_c$.
  - *Linear law.* $U_c = k nu - U_0$, where $k$ is a universal constant independent of the metal and $U_0$ depends on the metal; no current flows below the threshold frequency $nu_0 = U_0 / k$.
  - *Instantaneity.* Emission begins within $10^(-9) "s"$ of illumination, with no measurable delay even at very low intensity.
]

All four statements contradict the wave picture of light, and they do so in different ways.

#caution(title: "What the wave theory cannot explain")[
  - *Energy.* A classical wave spreads its energy continuously over the illuminated surface, so a single electron would need a long time to accumulate the escape energy $W$; the observed delay is unmeasurably short.
  - *Intensity.* Brighter light should eject faster electrons, whereas it ejects more electrons at the same speed.
  - *Frequency.* A wave of any frequency carries energy, so no threshold frequency should exist.
]

Einstein's proposal was to take Planck's quantum literally and apply it to the radiation field itself, not merely to the oscillators in the wall.

@fig:photoelectric isolates the two features that the wave theory cannot reproduce, and adds the linear law that makes the effect a measurement of $h$.

#figure(
  image("img/photoelectric.svg", width: 100%),
  caption: [Photoelectric effect. (a) Photocurrent against voltage for yellow light at two intensities and for blue light: the two yellow curves share the stopping voltage $U_(c 2)$ and differ only in saturation current, while the higher-frequency blue light starts at the more negative stopping voltage $U_(c 1)$ and saturates between the two yellow curves. (b) $U_c$ grows linearly with $nu$, the slope $h/e$ is the same for every metal, and the threshold is $nu_0 = W/h$.],
  supplement: [Fig.],
) <fig:photoelectric>

#postulate(name: "Einstein's Light Quantum Hypothesis")[
  Radiation of frequency $nu$ consists of quanta of energy $h nu$, and one quantum is absorbed by one electron as a whole.
]

Energy conservation for a single absorption event gives the photoelectric equation.

#eq[$
  (1)/(2) m v^2 = h nu - W, quad W = e U_0,
$] <eq:photoelectric>

where $v$ is the maximum speed of the emitted photoelectrons and $W$ is the work function of the metal.
Combining @eq:photoelectric with $e U_c = (1/2) m v^2$ gives $U_c = (h/e) nu - W/e$, which is the empirical linear law with the universal slope $k = h/e$ and the metal-dependent offset $U_0 = W/e$.

Setting $U_c = 0$ gives the threshold frequency of the metal.

#eq[$
  nu_0 = W / h = U_0 / k.
$] <eq:threshold-frequency>

Below $nu_0$ a single photon carries less energy than the work function, so no electron can escape however intense the beam; above it the stopping voltage grows with the universal slope $h / e$.

#example(name: "Measuring Planck's constant")[
  For a potassium surface the work function is $W = 2.2 "eV"$.
  Illumination at $lambda_1 = 400 "nm"$ gives $h nu_1 = 3.10 "eV"$ and $U_c = 0.90 "V"$, while $lambda_2 = 500 "nm"$ gives $h nu_2 = 2.48 "eV"$ and $U_c = 0.28 "V"$.
  The frequency difference is $Delta nu = c (1/lambda_1 - 1/lambda_2) approx 1.50 times 10^(14) "Hz"$, and the voltage difference is $Delta U_c = 0.62 "V"$.
  Hence $h = e Delta U_c / Delta nu approx 1.602 times 10^(-19) times 0.62 / (1.50 times 10^(14)) approx 6.6 times 10^(-34) "J" dot "s"$, in agreement with Planck's value.
]

=== Wave-Particle Duality of Light // 光的波粒二象性

The photoelectric effect is a statement about individual quanta of the radiation field, and it is natural to ask what else a quantum carries.
A photon travels at the speed of light, has no rest mass, and is characterised by its frequency $nu$ and its momentum $p$.

#eq[$
  m_0 = 0, quad E^2 = p^2 c^2 + m_0^2 c^4 => E = p c.
$] <eq:photon-rest-mass>

The vanishing rest mass is what forces $E = p c$, and with the Planck–Einstein relation $E = h nu$ it fixes the momentum of a photon of wavelength $lambda$.

#eq[$
  p = (h nu)/c = h/lambda.
$] <eq:photon-momentum>

The energy of the photon also defines an equivalent mass,

#eq[$
  m = (E)/(c^2) = (h nu)/(c^2) = (h)/(lambda c).
$] <eq:photon-mass>

This $m$ is the relativistic (inertial) mass of the traditional formulation, not a rest mass: $m_0 = 0$, and a particle with zero rest mass has no rest frame.
Modern usage quotes $E$ and $p$ instead, and the phrase "photon mass" always means $m_0$, which is zero.

The two pairs of quantities are the same two relations read from opposite sides: $E = h nu$ and $p = h/lambda$ turn the wave data $(nu, lambda)$ into the particle data $(E, p)$, and conversely.

#note(title: "Wave-particle duality")[
  Interference and diffraction require the wave picture, in which light is a field with wavelength $lambda$ and frequency $nu$, while the photoelectric effect and Compton scattering require the quantum picture, in which light is a stream of photons with energy $h nu$ and momentum $h/lambda$.
  No classical model carries both faces at once, and the resolution offered by quantum mechanics is not a compromise between them but a different kind of description, developed in *Matter Waves and the Uncertainty Principle*.
]

=== Compton Scattering // 康普顿散射

Compton's experiment sends X-rays (or gamma rays) of wavelength $lambda_0$ on graphite and records the radiation scattered at angle $phi$.
The spectrum of the scattered radiation has two components: an unshifted line at the incident wavelength $lambda_0$, and a shifted line at a longer wavelength $lambda > lambda_0$.
The increase $Delta lambda = lambda - lambda_0$ is the *Compton shift*, and the effect itself is the *Compton effect*.

The regularities of the data are simple enough to state before any model.

#law(name: "Compton Scattering: Empirical Laws")[
  - The scattered spectrum contains both the unshifted line at $lambda_0$ and the shifted line at $lambda > lambda_0$.
  - As the scattering angle $phi$ grows, the shift $Delta lambda$ grows and the unshifted line weakens; at $phi = 0$ there is no shift.
  - The shift $Delta lambda$ does not depend on the scattering material, while the intensities of the two lines do: light atoms such as carbon, whose electrons are loosely bound, scatter preferentially into the shifted line, and heavy atoms with tightly bound electrons enhance the unshifted line.
]

The photon picture explains all three facts at once by reading the process as a perfectly elastic collision between the photon and an electron that is free and at rest: one photon strikes one electron, transfers part of its energy and momentum, and the electron recoils.
Energy and momentum conservation then fix the outgoing wavelength, whereas the wave picture predicts no shift at all, because a classical scatterer re-radiates at the frequency it is driven at.

#theorem(name: "Compton Shift")[
  A photon of wavelength $lambda_0$ scattered through angle $phi$ by a free electron at rest emerges with a longer wavelength $lambda$, and the shift is
  #eq[$
    Delta lambda = lambda - lambda_0 = (h)/(m_e c)(1 - cos phi) = 2 lambda_"C" sin^2(phi/2).
  $] <eq:compton-shift>
] <thm:compton-shift>

#proof(name: "of the Compton shift")[
  *Step 1 — energy conservation.* With $gamma = 1/sqrt(1 - v^2/c^2)$ for the recoiling electron,
  $
    h nu_0 + m_e c^2 = h nu + gamma m_e c^2,
  $
  where $nu_0 = c/lambda_0$ and $nu = c/lambda$ are the incident and scattered frequencies.

  *Step 2 — momentum conservation.* Resolving the photon and electron momenta along and perpendicular to the incident direction, with $alpha$ the recoil angle of the electron,
  $
    (h nu_0)/c = (h nu)/c cos phi + gamma m_e v cos alpha,
  $
  $
    0 = (h nu)/c sin phi - gamma m_e v sin alpha.
  $

  *Step 3 — eliminate the electron.* Squaring and adding the two momentum equations removes $alpha$ and gives $gamma^2 m_e^2 v^2 c^2 = h^2 (nu_0^2 + nu^2 - 2 nu_0 nu cos phi)$, while Step 1 gives $gamma m_e c^2 = h (nu_0 - nu) + m_e c^2$.
  Eliminating $gamma$ and $v$ between these two relations leaves
  $
    h nu_0 nu (1 - cos phi) = m_e c^2 (nu_0 - nu).
  $

  *Step 4 — convert to wavelengths.* Dividing by $nu_0 nu$ turns the right-hand side into $m_e c^2 (1/nu - 1/nu_0) = m_e c (lambda - lambda_0)$, hence $Delta lambda = (h(1 - cos phi))/(m_e c)$.
  Using $1 - cos phi = 2 sin^2(phi/2)$ gives the half-angle form of @eq:compton-shift.
]

The scale of the shift is the Compton wavelength of the electron,

#eq[$
  lambda_"C" = (h)/(m_e c) = 2.43 times 10^(-12) "m" = 2.43 "pm".
$] <eq:compton-wavelength>

The predicted angular dependence is monotonic: the shift vanishes at $phi = 0$ and reaches twice the Compton wavelength at $phi = 180 degree$, where the photon is backscattered and the electron recoils forward with the largest energy.
Its size is a few percent of the wavelength for X-rays and unobservable in the visible, so the effect had to wait for X-ray sources.

#example(name: "Compton scattering of molybdenum $K alpha$ radiation")[
  The $K alpha$ line of molybdenum has $lambda_0 = 71.1 "pm"$, corresponding to a photon energy of $17.4 "keV"$.
  At $phi = 90 degree$ the shift is exactly one Compton wavelength, so $lambda = 73.5 "pm"$ and the photon energy falls to $16.9 "keV"$.
  The recoiling electron carries away the difference, $0.5 "keV"$ of kinetic energy, which is the quantity the detector measures.
]

#note(title: "The unshifted line")[
  The line at the original wavelength comes from scattering off electrons bound tightly enough that the recoil is shared by the whole atom.
  Its shift is smaller than the free-electron value by the ratio $m_e/M_"atom"$, which is unobservable even for carbon, so the two lines in the spectrum are the free and the bound cases rather than two competing theories.
]

#note(title: "Four-momentum shortcut")[
  The same shift follows in three lines from four-momentum conservation, and that route is taken in the optics notebook, together with the experimental history.
  The derivation above is kept here because the two conservation laws it uses are the ones this notebook will rely on from start to finish.
]

Together the photoelectric effect, the light-quantum hypothesis and Compton scattering force the question that the next chapter takes up: if radiation has both a wave and a particle face, why should matter not have both as well?

== Atomic Spectra and Bohr's Model // 原子光谱与玻尔氢原子理论

=== The Hydrogen Spectrum // 氢光谱规律

A discharge tube filled with hydrogen emits a small number of sharp lines rather than a continuous spectrum.
Discrete spectra are quoted in *wavenumbers* $tilde(nu) = 1/lambda$, the number of wavelengths per unit length, measured in $"m"^(-1)$.

Balmer reduced the four visible lines to a formula in 1885, and Rydberg generalised it to the whole spectrum.

#eq[$
  tilde(nu) = 1/lambda = R_"H" (1/m^2 - 1/n^2), quad m = 1, 2, 3, dots, quad n > m.
$] <eq:rydberg>

The same constant $R_"H" = 1.097 times 10^7 "m"^(-1)$ fits every series, which is the striking part of the formula.
The index $m$ names the series: $m = 1, 2, 3, 4, 5$ are the Lyman, Balmer, Paschen, Brackett and Pfund series.

#tex-table(
  ([Series], [Lower level $m$], [Spectral region], [First line]),
  ([Lyman], [$1$], [ultraviolet], [$121.6 "nm"$]),
  ([Balmer], [$2$], [visible], [$656.3 "nm"$]),
  ([Paschen], [$3$], [infrared], [$1875 "nm"$]),
  ([Brackett], [$4$], [infrared], [$4052 "nm"$]),
  ([Pfund], [$5$], [infrared], [$7460 "nm"$]),
)

=== The Rutherford Model // 卢瑟福模型

Nothing in classical physics explains either the discreteness of the lines or the numerical value of $R_"H"$.
The nuclear model of the atom, established by Rutherford's scattering experiments, made the difficulty sharper rather than smaller.
In Rutherford's model the positive charge and nearly all the mass of the atom sit in an extremely small nucleus at the centre, while the electrons move in the large space around it; alpha particles fired at a thin foil are deflected through large angles by this nucleus, whereas most pass almost straight through.

#caution(title: "Two failures of the nuclear model")[
  - *Stability.* An electron in a circular orbit is accelerating, so by Larmor's formula it radiates and spirals into the nucleus within about $10^(-11) "s"$; atoms do not collapse.
  - *Spectrum.* Radiation from a shrinking orbit would be continuous and its frequency would sweep upward as the orbit contracts, whereas the observed lines are sharp and fixed.
]

=== Bohr's Postulates // 玻尔假设

Bohr's response was to keep the orbit but to forbid radiation on it, and to allow radiation only in the passage between two orbits.

#postulate(name: "Bohr's Postulates")[
  1. *Stationary states.* An electron moves in certain circular orbits without radiating, each carrying a definite energy $E_n$.
  2. *Transition condition.* The atom changes from a state of energy $E_n$ to a state of energy $E_m$ by emitting or absorbing a photon of definite frequency,
     $
       h nu = abs(E_n - E_m).
     $
  3. *Quantisation of angular momentum.* The angular momentum $L = m_e v r$ takes only the discrete values
     $
       L = m_e v r = n planck, quad n = 1, 2, 3, dots.
     $
]

The postulates are inconsistent with classical electrodynamics by construction: the first denies the radiation that the third makes inevitable for an accelerating charge, and the second restores radiation only at the instants of transition.
That inconsistency is the honest description of the model — it is a patch on classical mechanics, not a replacement for it, and it is judged by what it computes.

For a circular orbit the Coulomb force supplies the centripetal acceleration, $e^2/(4 pi epsilon_0 r^2) = m_e v^2/r$.
Eliminating $v$ with the third postulate turns the allowed radii into a discrete set.

#eq[$
  r_n = n^2 a_0, quad a_0 = (epsilon_0 h^2)/(pi m_e e^2) = (4 pi epsilon_0 planck^2)/(m_e e^2) = 5.29 times 10^(-11) "m".
$] <eq:bohr-radius>

The length $a_0$ is the Bohr radius, the radius of the smallest allowed orbit; writing $r_n = n^2 r_1$ with $r_1 = a_0$, the allowed orbits grow as $n^2$, so the atom is mostly empty space already at $n = 10$.

#theorem(name: "Bohr Energy Levels")[
  The energy of the $n$-th stationary state of hydrogen is
  $
    E_n = (E_1)/(n^2), quad E_1 = - (m_e e^4)/(8 epsilon_0^2 h^2) = -13.6 "eV".
  $
] <thm:bohr-energy>

#proof(name: "of the Bohr energy levels")[
  *Step 1 — energy in terms of the radius.* The force balance gives $m_e v^2 = e^2/(4 pi epsilon_0 r)$, hence $T = e^2/(8 pi epsilon_0 r)$, while $V = -e^2/(4 pi epsilon_0 r)$; therefore $E = T + V = -e^2/(8 pi epsilon_0 r)$.

  *Step 2 — insert the quantised radius.* Substituting @eq:bohr-radius gives $E_n = -e^2/(8 pi epsilon_0 n^2 a_0) = -(m_e e^4)/(8 epsilon_0^2 h^2 n^2)$.

  *Step 3 — numerical value.* With the constants above the prefactor is $13.6 "eV"$, so the ground state lies $13.6 "eV"$ below the ionisation limit and the levels crowd towards zero as $n$ grows.
]

The empirical formula now follows from the model, which is the test the model had to pass.

#theorem(name: "Rydberg Constant from Bohr's Model")[
  The transition frequencies implied by #link(<thm:bohr-energy>)[*Bohr Energy Levels*] reproduce @eq:rydberg with
  $
    R_"H" = (m_e e^4)/(8 epsilon_0^2 h^3 c).
  $
] <thm:rydberg-constant>

#proof(name: "of the Rydberg constant")[
  The frequency condition gives $h c/lambda = E_n - E_m$.
  Inserting #link(<thm:bohr-energy>)[*Bohr Energy Levels*] and dividing by $h c$ yields
  $
    tilde(nu) = 1/lambda = (m_e e^4)/(8 epsilon_0^2 h^3 c)(1/m^2 - 1/n^2),
  $
  which is @eq:rydberg with the stated coefficient.
  Evaluating the coefficient from the constants gives $1.097 times 10^7 "m"^(-1)$, matching the spectroscopic value to four figures.
]

The agreement was decisive because $R_"H"$ had been measured spectroscopically long before 1913, so the model predicted a number that it had not been fitted to.

#example(name: "Ionisation and excitation energies")[
  The ground state of hydrogen is $E_1 = -13.6 "eV"$, so ionisation costs $13.6 "eV"$.
  At room temperature $k_"B" T approx 0.026 "eV"$, a factor of about five hundred smaller, which is why thermal collisions do not ionise atoms in ordinary matter.
  The first excited level lies $10.2 "eV"$ above the ground state, corresponding to the Lyman-$alpha$ line at $121.6 "nm"$.
]

The level structure and the three series are drawn in @fig:bohr-levels.

#figure(
  image("img/bohr-levels.svg", width: 88%),
  caption: [Energy levels of hydrogen in electronvolts, with the Lyman, Balmer and Paschen series marked by transition arrows.],
  supplement: [Fig.],
) <fig:bohr-levels>

#note(title: "Franck-Hertz experiment")[
  Electrons accelerated through mercury vapour lose energy in discrete amounts: the anode current falls at accelerating voltages separated by $4.9 "V"$, the energy of the first excited state of mercury.
  The experiment confirms discrete atomic levels without using spectroscopy, and it therefore tests the quantum hypothesis rather than a particular spectral formula.
]

One consistency condition must hold if the model is to be more than a numerical coincidence: at large quantum numbers the quantum and classical descriptions must merge.
Here it does, and the check is worth doing because it will reappear as a guiding principle throughout the notebook.

#proposition(name: "Correspondence Principle for the Bohr Atom")[
  For $n >> 1$ and $Delta n = 1$ the frequency of the emitted radiation equals the frequency of the classical circular motion in the same orbit.
] <prop:bohr-correspondence>

#proof(name: "of the correspondence principle")[
  For large $n$ the energy difference is approximated by a derivative,
  $
    h nu = E_(n+1) - E_n approx (dif E)/(dif n).
  $

  With $E_n = -A/n^2$ this gives $nu approx 2 A/(h n^3)$.

  The classical orbital frequency is $nu_"cl" = v/(2 pi r_n)$; using the force balance and @eq:bohr-radius it becomes $nu_"cl" = m_e e^4/(4 epsilon_0^2 h^3 n^3)$.

  Since $A = m_e e^4/(8 epsilon_0^2 h^2)$, the two frequencies coincide, and the quantum and classical pictures agree in the limit of large quantum numbers.
]

The model is nevertheless not a theory of the atom, and the reasons are worth stating explicitly, since each of them is repaired by a later chapter.

#caution(title: "Where the old quantum theory fails")[
  - *Mixed description.* The first postulate keeps a classical trajectory and the third forbids the radiation that classical electrodynamics requires from that trajectory; no single set of assumptions contains both.
  - *More than one electron.* Helium, the next atom in the table, is already out of reach: there is no rule for how two electrons share an orbit.
  - *Intensities.* The model gives the frequencies of the lines but says nothing about which lines are strong, and the correspondence argument is a consistency check rather than a calculation.
  - *Wrong quantisation.* The eigenvalues of angular momentum are $l(l+1)planck^2$ with component $m planck$, not $n planck$; Bohr's condition is accidentally right for the circular orbits of hydrogen only.
]

The escape from these difficulties is to drop the orbit rather than to patch it.
If the electron is a wave, the allowed states are the standing waves of that wave in the Coulomb potential, and the quantum conditions become boundary conditions instead of extra assumptions.
That step is taken in *Matter Waves and the Uncertainty Principle* and completed in *The Schrödinger Equation and Stationary States*, with the hydrogen spectrum recovered from first principles in *The Hydrogen Atom*.

= Matter Waves and the Uncertainty Principle <ch:matter-waves> // 物质波与不确定关系

The previous chapter ended with a proposal rather than a theory.
Radiation had been shown to have both a wave face and a particle face, and the old quantum theory had been shown to rest on assumptions imposed from outside mechanics.
The end of *Compton Scattering* left the question open: if radiation has both faces, why should matter not have both as well?
The end of *Bohr's Postulates* left a second question: if the orbit is to be dropped, where does the quantisation condition come from?

This chapter answers both questions in the form in which they were first posed, and stops one step short of a formalism.
De Broglie's hypothesis assigns a wavelength and a frequency to every free particle, and the standing-wave reading of Bohr's orbits turns a quantisation postulate into a boundary condition.
The hypothesis is then pushed to its consequence: a particle localised in space cannot be a single plane wave but a superposition of many, and the dispersion of matter waves makes such a superposition spread in time.
The resulting trade-off between localisation and momentum sharpness is the uncertainty relation, which ends the classical trajectory picture and leaves the state of a particle to be described by a wave function.

No new mathematics is developed here: the chapter uses only relativistic kinematics and the Fourier correspondence between a localised profile and its spectrum, taken from the harmonic analysis notebook.
Throughout the chapter $h$ is Planck's constant, $planck = h / (2 pi)$, $k = (2 pi)/lambda$ is the angular wavenumber and $omega = 2 pi nu$ is the angular frequency; the combinations $p = planck k$ and $E = planck omega$ are used from the start.
The formal status of the wave function is postponed to *Postulates of Quantum Mechanics*, and the equation that governs it to *The Schrödinger Equation and Stationary States*.

== De Broglie Matter Waves // 德布罗意物质波

=== The de Broglie Hypothesis // 德布罗意假设

In *Wave-Particle Duality of Light* the photon was given a momentum $p = h / lambda$ (@eq:photon-momentum), and Compton scattering confirmed that this momentum is exchanged like that of a particle.
The wave picture of light had become unavoidable through interference and diffraction, and the particle picture through the photoelectric effect and Compton scattering.
Neither picture can be removed, and neither can be made to contain the other within classical physics.

The question de Broglie asked in 1924 was the symmetric one: if a wave of light carries particle properties, does a particle of matter carry wave properties?
The answer proposed was a single quantitative rule, borrowed from the photon relation and applied to any free particle.

#postulate(name: "de Broglie Relations")[
  A free particle of momentum $p$ and energy $E$ has an associated wave of wavelength $lambda$ and frequency $nu$ given by
  #eq[$
    lambda = h/p = (2 pi planck)/p, quad nu = E/h = E/(2 pi planck).
  $] <eq:de-broglie>
  Equivalently, with $k = (2 pi)/lambda$ and $omega = 2 pi nu$,
  $
    p = planck k, quad E = planck omega.
  $
]

The first relation is the photon formula $p = h / lambda$ of @eq:photon-momentum turned around; the second extends the Einstein frequency condition $E = h nu$ from radiation to matter.
Neither follows from anything available in 1924: they are a hypothesis, and their justification is agreement with experiment and, eventually, derivation from a wave equation.
In *The Schrödinger Equation and Stationary States* the same relations will reappear as the wave parameters of a free-particle plane wave, so what is postulated here becomes a consequence of the theory built there.

A free particle of definite momentum and energy is therefore assigned a plane wave.

#definition(name: "Plane de Broglie Wave")[
  A free particle of definite momentum $bold(p) = planck bold(k)$ and definite energy $E = planck omega$ is assigned the plane wave
  #eq[$
    psi(bold(x), t) = A e^("i"(bold(k) dot bold(x) - omega t)),
  $] <eq:de-broglie-wave>
  where $A$ is a complex amplitude and $bold(k)$ is parallel to $bold(p)$.
] <def:plane-matter-wave>

The wave of @eq:de-broglie-wave fills all space with the same intensity $abs(A)^2$ and carries a single sharp momentum $planck bold(k)$.
It is the exact analogue of a monochromatic plane electromagnetic wave, and it is just as unlocalised: a particle with a perfectly definite momentum is nowhere in particular.
Whether such a wave can describe a real particle is the subject of *Wave Packets and Dispersion*; for now it is the elementary building block out of which localised states will be assembled.

For a relativistic particle the momentum and energy are $p = gamma m v$ and $E = gamma m c^2$, with $gamma = 1 / sqrt(1 - v^2 / c^2)$, so the wavelength is
$
  lambda = h / (gamma m v).
$
In the nonrelativistic limit the energy separates into a rest term and a kinetic term,
$
  E = m c^2 + (p^2)/(2 m) + dots.c,
$
and with $E = planck omega$ and $p = planck k$ this gives
$
  omega = (m c^2)/planck + (planck k^2)/(2 m).
$
The first term is independent of $k$; it shifts every frequency by the same amount, contributes the same phase to every plane wave, and therefore drops out of interference and out of the group velocity computed in the next section.
The $k$-dependent part is the free-particle dispersion relation of nonrelativistic quantum mechanics.
It is common to drop the rest term and write $E$ for the kinetic energy alone; this is legitimate for all interference phenomena but changes the phase velocity.
For a massless particle the same relations reduce to $E = p c$ and $lambda = h / p$, the photon formula of @eq:photon-momentum.

#example(name: "Electron wavelengths")[
  An electron accelerated from rest through $U = 100 "V"$ gains kinetic energy $e U = 100 "eV"$, which is negligible compared with its rest energy $m_e c^2 = 511 "keV"$.
  With $p = sqrt(2 m_e e U)$ and @eq:de-broglie,
  $
    lambda = h / sqrt(2 m_e e U) = (1.226 "nm") / sqrt(U \/ "V") = 0.123 "nm".
  $
  This is comparable with the spacing of atoms in a crystal, which is why electrons of a few hundred electronvolts diffract from crystals.
  At $1 "MeV"$ the nonrelativistic formula fails: the total energy is $E = 1.511 "MeV"$, so $p c = sqrt(E^2 - m_e^2 c^4) = 1.422 "MeV"$ and
  $
    lambda = (h c)/(p c) = (1240 "eV" dot "nm")/(1.422 times 10^6 "eV") = 0.87 "pm".
  $
  A relativistic electron therefore has a wavelength two orders of magnitude shorter than an electron of $100 "eV"$, and probes nuclear rather than atomic dimensions.
] <ex:electron-wavelength>

The hypothesis was testable because the predicted wavelength of an electron is of the order of a crystal spacing, where diffraction was already well understood for X-rays.
In 1927 Davisson and Germer scattered a beam of electrons from a nickel crystal and recorded the intensity as a function of angle.
Instead of a smooth distribution they found a pronounced maximum at $50 degree$ for electrons of $54 "eV"$, and the position of that maximum moved with the accelerating voltage.
A beam of particles had produced a diffraction pattern, with the crystal playing the role of the grating.

#example(name: "The Davisson-Germer peak")[
  Electrons of kinetic energy $54 "eV"$ have $p = sqrt(2 m_e E_k)$ and, by @eq:de-broglie, wavelength $lambda = 0.167 "nm"$.
  Scattering from a surface layer whose atomic rows are spaced $d = 0.215 "nm"$ apart produces a maximum when the path difference $d sin theta$ between neighbouring rows is an integer number of wavelengths, that is $d sin theta = n lambda$.
  At $theta = 50 degree$ and $n = 1$ the condition gives $lambda = d sin 50 degree = 0.215 times 0.766 "nm" = 0.165 "nm"$, in agreement with the de Broglie value to about one per cent.
  Here $theta$ is the angle between the incident beam and the detector, as in the experiment, and the relevant grating is the row structure of the surface.
] <ex:davisson-germer>

Thomson's electron-diffraction experiment sent higher-energy electrons through thin metal foils and produced concentric rings identical to X-ray powder patterns.
The same diffraction has since been observed with neutrons, with atoms, and with molecules large enough to carry thousands of atoms, so the wave face is a universal property of matter rather than a peculiarity of the electron.
For a body of mass $1 "g"$ moving at $1 "m/s"$ the de Broglie wavelength is $6.6 times 10^(-31) "m"$, which is why matter waves are invisible at everyday scales.

Interference is sharper evidence than diffraction because it shows that a single particle interferes with itself.
When electrons are sent through a double slit one at a time, each electron arrives at a single point of the screen, yet the arrival points accumulate into the same fringe pattern produced by a bright beam.
The pattern is built by individual localised events, and its spacing is fixed by the de Broglie wavelength exactly as for light in *Young's Double Slit* of the optics notebook.

If a detector is placed at one slit to record which way each electron passed, the fringes disappear and the two slits act as two independent sources.
The fringe visibility falls continuously as the amount of which-way information available increases, so the wave and particle behaviours trade against each other rather than coexisting in one measurement.

#note(title: "Complementarity")[
  Bohr's complementarity principle states that the wave and particle descriptions are mutually exclusive but jointly necessary: an experiment that reveals interference forbids path information, and an experiment that reveals the path destroys the fringes.
  The electron is neither a classical wave nor a classical particle with a hidden label; a description consistent with both faces is provided by a state amplitude whose squared modulus gives detection probabilities in *Postulates of Quantum Mechanics*, and whose superpositions produce the fringes.
  Complementarity is therefore a statement about what measurements can jointly reveal, not a licence to switch between two classical models.
]

One consequence of the de Broglie relation can be checked at once, because it removes an assumption that *The Old Quantum Theory* had to impose without justification.
Bohr's third postulate required the angular momentum of a circular orbit to be $m_e v r = n planck$.
If the electron is a wave on a circle, the circumference must contain an integer number of de Broglie wavelengths for the wave to close on itself.

#proposition(name: "Bohr Orbits as Standing Waves")[
  A wave of wavelength $lambda_n$ on a circular orbit of radius $r_n$ closes on itself if and only if
  #eq[$
    2 pi r_n = n lambda_n, quad n = 1, 2, 3, dots,
  $] <eq:bohr-standing-wave>
  and with $lambda_n = h / p_n = (2 pi planck)/p_n$ this condition is equivalent to $m_e v r_n = n planck$.
] <prop:bohr-standing-wave>

#proof(name: "of the standing-wave condition")[
  *Step 1 — closing condition.* A wave on a circle returns to its starting phase only if the circumference contains an integer number of wavelengths, $2 pi r_n = n lambda_n$.

  *Step 2 — insert de Broglie.* With @eq:de-broglie in the form $lambda_n = (2 pi planck)/p_n$, the condition becomes $2 pi r_n = n (2 pi planck)/(p_n)$, hence $p_n r_n = n planck$.

  *Step 3 — identify the momentum.* For the electron $p_n = m_e v_n$, so $m_e v_n r_n = n planck$, which is the third postulate of Bohr's model in *Bohr's Postulates*.
]

The derivation is a consistency check rather than a proof of Bohr's model: it takes the circular orbit for granted and borrows the wave picture only to fix the quantum number.
It nevertheless shows why the condition $m_e v r_n = n planck$ has the form it has — angular momentum is quantised because the circumference accommodates an integer number of wavelengths — and it is the exact sense in which a quantum condition becomes a boundary condition, as anticipated at the end of *The Old Quantum Theory*.

The picture fails where Bohr's model fails: a three-dimensional atom has spherical standing waves rather than a wave on a circle, the angular momentum eigenvalues are $l(l+1)planck^2$ with $l = 0, 1, 2, dots$, and Bohr's condition selects only the circular states of maximum projection.
The square well and the harmonic oscillator will show the same mechanism in full: the energy levels of *One-Dimensional Potentials* and *The Harmonic Oscillator* come from requiring a wave to vanish at a wall or to decay at infinity, not from an extra postulate.
The hydrogen spectrum itself is recovered from first principles in *The Hydrogen Atom*.

#note(title: "What the hypothesis does not supply")[
  The de Broglie relations fix the wavelength of a free particle but provide no equation that determines how a matter wave propagates in a potential; that equation is established in *The Schrödinger Equation and Stationary States*.
  They also give no rule for superposing waves of different momenta, which is precisely what a localised particle requires; that is the problem taken up in *Wave Packets and Dispersion*.
  They assign a complex amplitude to the wave but do not say what the amplitude means; that question is taken up next, and its formal answer is the state postulate of *Postulates of Quantum Mechanics*.
]

=== The Born Interpretation // 波恩解释

The de Broglie relation fixes a wavelength, but a wave needs an interpretation: what is oscillating, and what does the amplitude measure?
Born's answer is statistical.
Let $psi(bold(r), t)$ be the complex amplitude that describes the state of the particle at time $t$.
Its squared modulus is a probability density,

#eq[$
  rho(bold(r), t) = abs(psi(bold(r), t))^2, quad dif P = rho(bold(r), t) dif^3 r,
$] <eq:born-probability>

so that $dif P$ is the probability of detecting the particle, at time $t$, in the volume element $dif^3 r$ around the point $bold(r)$.
Matter waves are therefore *probability waves*: the particle is not smeared out over space, and each detection registers one particle at one place, but the distribution of the arrival points over many identical repetitions is given by $rho$.

Since the particle must be found somewhere, an admissible amplitude can be normalised,

#eq[$
  integral abs(psi(bold(r), t))^2 dif^3 r = 1.
$] <eq:born-normalisation>

The amplitude must moreover be single-valued, finite and continuous wherever the potential is finite, and its squared modulus must be integrable; these requirements are gathered and examined in *The State Postulate*.

The Born reading also turns the interference of the de Broglie wave into a statement about amplitudes rather than particles.
With two open slits the amplitude at a point of the screen is the sum $psi_1 + psi_2$ of the amplitudes from each slit, so
$
  abs(psi_1 + psi_2)^2 = abs(psi_1)^2 + abs(psi_2)^2 + 2 Re(overline(psi_1) psi_2),
$
and the cross term is the fringe pattern; closing one slit leaves only $abs(psi_j)^2$ and the arrival points fall into a single-slit band.
When a detector resolves the path, the cross term drops out of the measured distribution, which is the complementarity described above.

#note(title: "Status of the Born rule")[
  Here the rule is written for the position of a single particle in three-dimensional space, with $rho = abs(psi)^2$ the probability density.
  The general statement for an arbitrary observable is the Born rule of *Measurement and Probability* in *Postulates of Quantum Mechanics*, and the state it refers to is fixed by *The State Postulate*.
]

The next section asks what a localised matter wave looks like when many plane waves of different $k$ are superposed.

== Wave Packets and Dispersion // 波包与色散

A plane wave is the simplest matter wave and the least physical one, because its amplitude is spread over all space.
A real particle is localised, so its wave must be built from a range of plane waves, each with its own wavenumber and hence its own phase velocity.
The superposition of many plane waves is called a wave packet.

#definition(name: "Wave Packet")[
  A *wave packet* is a superposition of plane de Broglie waves with a continuous spectrum of wavenumbers,
  #eq[$
    psi(x, t) = 1 / (2 pi) integral_(-oo)^(oo) A(k) e^("i"(k x - omega(k) t)) dif k,
  $] <eq:wave-packet>
  where $A(k)$ is the spectral amplitude and $omega(k)$ is fixed by the de Broglie relations of *The de Broglie Hypothesis*.
] <def:wave-packet>

The profile of @eq:wave-packet is the inverse Fourier transform of the harmonic analysis notebook, with the factor $1 / (2 pi)$ on the inverse transform and the direct transform of the initial profile giving the spectral amplitude,
$
  A(k) = integral_(-oo)^(oo) psi(x, 0) e^(-"i" k x) dif x.
$
In three dimensions $x$ is replaced by $bold(x)$ and $k$ by $bold(k)$, the product $k x$ becomes $bold(k) dot bold(x)$, and the integration runs over $dif^3 k$; one dimension is enough to see the structure.

The function $abs(A(k))^2$ is the spectrum of the packet: it gives the weight with which wavenumber $k$ enters the superposition, in the same sense in which a Fourier spectrum gives the weight of each harmonic in *Dispersion, Fourier Methods and Normal Modes* of the optics notebook.
A packet narrow in $x$ is necessarily wide in $k$, and a packet close to a single wavenumber is necessarily extended in space.
The Plancherel theorem of the harmonic analysis notebook preserves the squared norm of the profile under the transform, so the packet cannot be concentrated in both $x$ and $k$ at once; the quantitative form of this exclusion is proved there as *Heisenberg's Uncertainty Principle*, and its physical reading is the subject of *The Heisenberg Uncertainty Relation*.

Every component $e^("i"(k x - omega(k) t))$ is a plane wave with a definite wavenumber, so it travels with its own phase velocity $v_(p)(k) = omega(k)/k$.
The packet as a whole is carried by the group velocity $v_(g)(k) = (dif omega)/(dif k)$; the definitions of the two velocities in a dispersive medium are those of *Dispersion and Group Velocity* in the optics notebook.
What distinguishes matter waves is the form of the dispersion relation $omega(k)$, which is nonlinear even for a free particle.

For a free nonrelativistic particle the rest term of *The de Broglie Hypothesis* is dropped and the dispersion relation is
#eq[$
  omega(k) = (planck k^2)/(2 m).
$] <eq:matter-dispersion>
The relativistic dispersion relation is $omega(k) = sqrt(c^2 k^2 + (m^2 c^4)/(planck^2))$; it tends to $c k$ for $m = 0$ and to @eq:matter-dispersion plus the constant rest frequency for small $k$.
Because $omega(k)$ is quadratic rather than linear, different wavenumbers travel at different speeds and the packet deforms as it moves.

#proposition(name: "Group Velocity of a Matter Wave")[
  The centre of a wave packet built from de Broglie waves moves with the group velocity
  $
    v_g = (dif omega)/(dif k) = p/m = v
  $
  in the nonrelativistic case, and with $v_g = (p c^2)/E = v$ in the relativistic case, where $v$ is the velocity of the particle.
  The phase velocity is $v_p = omega/k = E/p$, equal to $v/2$ nonrelativistically and to $c^2/v$ relativistically.
] <prop:de-broglie-group-velocity>

#proof(name: "of the group velocity")[
  *Step 1 — nonrelativistic case.* Differentiating @eq:matter-dispersion,
  $
    v_g = (dif omega)/(dif k) = (planck k)/m = p/m = v.
  $

  *Step 2 — relativistic case.* From $omega(k) = sqrt(c^2 k^2 + (m^2 c^4)/(planck^2))$,
  $
    v_g = (dif omega)/(dif k) = (c^2 k)/omega = (p c^2)/E.
  $
  Since $E = gamma m c^2$ and $p = gamma m v$, the right-hand side is $v$.

  *Step 3 — phase velocity.* With $v_p = omega/k = E/p$, the nonrelativistic $E = p^2 / (2 m)$ gives $v_p = p / (2 m) = v/2$, while the relativistic $E = gamma m c^2$ gives $v_p = (gamma m c^2)/(gamma m v) = c^2/v$.
]

The equality $v_g = v$ is the first quantitative link between the wave picture and classical mechanics: the envelope of the packet travels with the velocity of the particle that the packet is meant to describe.
The internal oscillations of the carrier wave move with $v_p$ and have no classical counterpart.

#caution(title: "Phase velocity does not violate relativity")[
  In the relativistic case $v_p = E/p = c^2/v$ exceeds $c$ whenever $v < c$; this is not a contradiction because phase velocity is not the speed of a signal.
  A phase velocity records how fast a crest of the infinite plane wave advances, and an infinite plane wave carries no information; what travels with the particle is the envelope of a packet, at $v_g = v < c$.
  The same point explains the energy convention: restoring the rest energy adds $m c^2 / planck$ to the frequency, hence $m c^2 / p$ to $v_p$, while leaving $v_g = (dif omega)/(dif k)$ unchanged because the added term is independent of $k$.
]

#example(name: "Spreading of a localised wave packet")[
  A packet whose initial spatial width is $sigma_0$ contains a spread of wavenumbers of order $Delta k approx 1 / sigma_0$.
  The group velocity of a nonrelativistic matter wave is $v_(g)(k) = planck k / m$, so components differing by $Delta k$ separate at a relative speed $Delta v_g = planck Delta k / m approx planck / (m sigma_0)$.
  After a time $t$ the packet has broadened by $Delta x approx Delta v_g t = (planck t)/(m sigma_0)$, which equals the original width when
  $
    t approx tau = (m sigma_0^2)/planck.
  $
  For an electron localised to $sigma_0 = 0.1 "nm"$, $tau approx 10^(-16) "s"$; for a $1 "g"$ body localised to $sigma_0 = 1 mu "m"$, $tau approx 10^(19) "s"$, far longer than the age of the universe.
  The same estimate for general dispersive waves appears in *Spreading of a Wave Packet* of the optics notebook; the exact Gaussian solution is worked out in *The Free Particle and Wave Packets*.
] <ex:packet-spreading>

@fig:wave-packet-dispersion draws the two faces of the same packet: the broadening envelope in space and the wavenumber spectrum that causes it.

#figure(
  image("img/wave-packet-dispersion.svg", width: 96%),
  caption: [Spreading and spectrum of a de Broglie wave packet. (a) A Gaussian packet at three successive times; the envelope translates at the group velocity $v_g$ and broadens because the components disperse. (b) The corresponding wavenumber spectrum $A(k)$: a narrow packet in space is a wide spectrum in $k$, and the two widths satisfy $Delta x dot Delta k >= 1/2$.],
  supplement: [Fig.],
) <fig:wave-packet-dispersion>

#note(title: "Plane waves are not normalizable")[
  A single plane wave has $abs(psi)^2 = abs(A)^2$ at every point and hence $integral abs(psi)^2 dif x = oo$; it describes a uniform beam of infinite extent rather than one particle.
  A physical particle must therefore be described by a packet, and a packet of finite width necessarily contains a range of $k$ and hence a range of momentum.
  The Plancherel theorem forbids both widths from vanishing together: the sharper the localisation, the broader the momentum distribution.
]

The wave packet therefore settles one point before any probability interpretation is available: localisation and sharp momentum are incompatible requirements on a matter wave.
What it does not yet supply is the rule that assigns a probability to a detection event, or the rule for adding the amplitudes of two paths; those belong to *The Mathematical Language of Quantum Mechanics* and *Postulates of Quantum Mechanics*.
The next section turns the incompatibility into the inequality that bears Heisenberg's name.

== The Heisenberg Uncertainty Relation // 海森堡不确定关系

The wave packet of *Wave Packets and Dispersion* is narrow in space only at the price of containing a wide range of wavenumbers.
That statement was made for one shape and one dimension; Heisenberg's relation is the general form of the trade-off and the reason the classical trajectory cannot survive in quantum mechanics.
It was first stated by Heisenberg in 1927 as a consequence of the quantum-mechanical measurement process; here it is stated as a law about any matter wave and supported by wave packets, diffraction and order-of-magnitude arguments.
The derivation from the postulates, in the form of the Robertson inequality, is given in *The General Uncertainty Relation*.

#law(name: "Heisenberg Uncertainty Relation")[
  For a particle described by a matter wave, the root-mean-square widths $Delta x$ and $Delta p$ of its position and momentum distributions about their mean values satisfy
  #eq[$
    Delta x dot Delta p >= planck / 2.
  $] <eq:uncertainty>
]

For a wave packet of profile $psi(x)$ and spectrum $A(k)$ the position width is the root-mean-square deviation of $abs(psi)^2$ about its mean, and the momentum width is $planck$ times the corresponding deviation of $abs(A)^2$ about its mean wavenumber.
The bound is a theorem about the Fourier transform of the profile, proved for general square-integrable functions as *Heisenberg's Uncertainty Principle* in the harmonic analysis notebook and recovered from the postulates in *The General Uncertainty Relation*; for a wave packet it is the quantitative form of the reciprocity noted in *Wave Packets and Dispersion*.
The factor $1 / 2$ is carried by the angular wavenumber $k$; with ordinary frequency $nu$ or wavelength $lambda$ the numerical coefficient changes.

#note(title: "What the relation says")[
  - It is not a statement about the accuracy of an instrument. The widths are properties of the state prepared, not of the apparatus used to read it; an ideal measurement cannot evade them because the state itself has no narrower joint distribution.
  - It is not the claim that a particle has a definite position and momentum that we are unable to know simultaneously. A state with definite position and definite momentum does not exist; the bound forbids the state, not merely the knowledge of it.
  - It concerns a single state and a pair of conjugate observables; widths of two different particles, or of the same particle at two different times, are not constrained by @eq:uncertainty.
  - Because $planck = 1.055 times 10^(-34) "J" dot "s"$, the product is invisible for macroscopic objects: a bead of mass $10^(-3) "kg"$ localised to $10^(-6) "m"$ has a minimum momentum spread of order $10^(-28) "kg" dot "m" dot "s"^(-1)$, which is undetectable.
]

The simplest quantitative illustration is diffraction through a slit, which prepares a state localised in the transverse direction and then lets the wave spread.

#example(name: "Single-slit diffraction and momentum spread")[
  A plane matter wave of wavelength $lambda$ and momentum $p = h / lambda$ falls on a slit of width $a$.
  Passage through the slit localises the particle transversely to $Delta x approx a$.
  The diffracted wave is concentrated in angles up to the first minimum of the single-slit pattern, $sin theta_1 = lambda / a$, so the transverse momentum acquires a spread
  $
    Delta p_x approx p sin theta_1 approx (p lambda)/a = h/a.
  $
  The product is therefore $Delta x dot Delta p_x approx h$, of the order required by @eq:uncertainty; the exact coefficient depends on the shape of the packet and on the definition of width.
  The argument sets no bound on $Delta p_x$ alone: a narrower slit gives a wider diffracted beam, and a wider slit gives a narrower one.
  The diffraction pattern itself is that of *Fraunhofer Diffraction: The Single Slit* in the optics notebook; only its interpretation is new.
] <ex:single-slit>

The two limits are drawn in @fig:single-slit-uncertainty: a wide slit leaves the transverse position poorly fixed and produces a narrow beam, while a narrow slit fixes the position well and spreads the beam over a wide angle.

#figure(
  image("img/single-slit-uncertainty.svg", width: 96%),
  caption: [Single-slit argument for the uncertainty relation. (a) A slit wide compared with the wavelength localises the transverse position weakly, so the diffracted beam is narrow and $Delta p_x$ is small. (b) A slit comparable with the wavelength localises the position strongly, so the beam spreads over a wide angle and $Delta p_x$ is large. In both panels $Delta x dot Delta p_x approx h$.],
  supplement: [Fig.],
) <fig:single-slit-uncertainty>

Heisenberg's own thought experiment replaces the slit by a microscope observing an electron, with light scattered from the electron entering the objective.

#example(name: "The Heisenberg microscope")[
  Suppose a microscope resolves the position of an electron by means of photons of wavelength $lambda$ entering a lens whose half-aperture angle is $epsilon$.
  The resolving power is $Delta x approx lambda / (2 sin epsilon)$.
  The scattered photon carries momentum $h / lambda$, and the transverse recoil it can impart lies within a range of order $Delta p approx (2 h sin epsilon)/lambda$.
  Multiplying gives $Delta x dot Delta p approx h$, again of the order required by @eq:uncertainty.
  Shorter-wavelength photons sharpen $Delta x$ but raise the photon momentum and hence $Delta p$; a wider aperture improves $Delta x$ at fixed wavelength but broadens the range of recoil.
  The argument makes the trade-off intuitive, but it overstates the role of the observer: the width $Delta p$ belongs to the state prepared by the interaction, not to a disturbance that occurs only when the measurement is read.
] <ex:heisenberg-microscope>

The bound is attained only by a Gaussian profile; the next example checks the constant $1 / 2$ and shows where it comes from.

#example(name: "The minimum-uncertainty Gaussian packet")[
  Take the normalised Gaussian profile at a fixed time,
  $
    psi(x) = (pi sigma^2)^(-1 / 4) e^(-x^2 / (2 sigma^2)).
  $
  By the Fourier transform of a Gaussian in the harmonic analysis notebook, its spectral amplitude is a Gaussian of reciprocal width,
  $
    A(k) prop e^(-(sigma^2 k^2)/2).
  $
  The variances computed from $abs(psi)^2$ and $abs(A)^2$ are $Delta x = sigma / sqrt(2)$ and $Delta k = 1 / (sqrt(2) sigma)$.
  With $p = planck k$ this gives $Delta x dot Delta p = planck Delta x dot Delta k = planck / 2$, so the Gaussian packet saturates @eq:uncertainty.
  The Gaussian is therefore called a minimum-uncertainty packet; its free evolution keeps the Gaussian form with a time-dependent width, as is worked out in *The Free Particle and Wave Packets*, and its oscillator counterpart is the coherent state of *Coherent States*.
] <ex:gaussian-packet>

The factor $1 / 2$ in @eq:uncertainty is therefore not an experimental uncertainty but the exact minimum product for a Gaussian; every other shape gives a larger product.

A second relation carrying the same name is obtained by replacing the spatial pair $(x, k)$ with the temporal pair $(t, omega)$, but the replacement is formal and the resulting statement has a different logical status.

#law(name: "Energy-Time Uncertainty Relation")[
  The energy width $Delta E$ of a state and the time $Delta t$ over which it persists are related by
  #eq[$
    Delta E dot Delta t approx planck.
  $] <eq:energy-time>
  For a state decaying exponentially with lifetime $tau$, the width $Gamma$ of its energy distribution satisfies the sharp relation $Gamma tau = planck$.
]

#caution(title: "The energy-time relation has a different status")[
  Time is a parameter rather than an observable in nonrelativistic quantum mechanics, and no self-adjoint operator represents it; the relation is therefore not the Robertson inequality of *The General Uncertainty Relation* applied to a commutator.
  It expresses two distinct facts that happen to carry the same name: the frequency spread that any pulse of finite duration must have, and the connection between the lifetime and the linewidth of an unstable state.
  The precise formulations of the two facts are given in *The General Uncertainty Relation*; the relation must not be read as implying a time operator, because no such operator exists in the nonrelativistic theory.
]

#example(name: "Natural linewidth")[
  An excited atomic state with lifetime $tau approx 10^(-8) "s"$ has an energy width
  $
    Gamma = planck / tau approx (1.055 times 10^(-34) "J" dot "s") / (10^(-8) "s") approx 1.1 times 10^(-26) "J" approx 6.6 times 10^(-8) "eV".
  $
  For a visible transition of photon energy $E approx 2 "eV"$, the relative width $Gamma / E approx 3 times 10^(-8)$ gives a wavelength width $Delta lambda approx 2 times 10^(-5) "nm"$ at $lambda = 500 "nm"$.
  Natural broadening is therefore negligible compared with Doppler broadening at ordinary temperatures; the first is derived in *Einstein Coefficients and Radiative Transitions*, the second in *Dispersion and Absorption* of the optics notebook, and together they set the linewidth discussed in *Properties of Laser Light*.
] <ex:line-width>

The uncertainty relation also fixes the size and the ground-state energy of a bound system, because confining a particle raises its kinetic energy.

#example(name: "Zero-point energy and the stability of the atom")[
  Suppose an electron is confined to a region of size $a$ around the nucleus. Its momentum is then uncertain by at least $Delta p approx planck / a$, so its kinetic energy is at least of order $Delta p^2 / (2 m_e) approx planck^2 / (2 m_e a^2)$.
  Adding the Coulomb attraction gives the estimate
  $
    E(a) approx (planck^2)/(2 m_e a^2) - (e^2)/(4 pi epsilon_0 a).
  $
  Minimising with respect to $a$ gives
  $
    a = (4 pi epsilon_0 planck^2)/(m_e e^2) = a_0, quad E_min = - (m_e e^4)/(2 (4 pi epsilon_0)^2 planck^2) = -13.6 "eV",
  $
  which reproduces the Bohr radius of @eq:bohr-radius and the ground-state energy of #link(<thm:bohr-energy>)[*Bohr Energy Levels*] to the accuracy of an order-of-magnitude argument.
  The collapse $a -> 0$ is impossible because the kinetic term diverges as $1 / a^2$, faster than the Coulomb term falls as $1 / a$; the uncertainty relation is what forbids the electron from settling on the nucleus.
  The same estimate with the nuclear size $a approx 10^(-14) "m"$ gives a confinement energy of order $10^2 "MeV"$, far above nuclear binding energies, which is why electrons are not constituents of nuclei; the electron emitted in beta decay is created in the decay, as discussed in *Nuclear Stability and Decay Modes*.
] <ex:zero-point-stability>

The same argument applied to a particle in a quadratic well gives the zero-point energy of a harmonic oscillator: minimising $planck^2 / (2 m x^2) + (1/2) m omega^2 x^2$ over the width $x$ gives $x^2 approx planck / (m omega)$ and $E approx planck omega / 2$.
The exact result, and its relation to the classical energy, is obtained in *The Harmonic Oscillator*.

The uncertainty relation, the spreading of wave packets and the standing-wave reading of quantisation combine into a single verdict on the old quantum theory.

#caution(title: "Why the orbit is abandoned")[
  - *The packet does not stay localised.* A wave packet of width $sigma_0$ spreads on the time scale $tau approx m sigma_0^2 / planck$; for an electron confined to atomic dimensions this is of order $10^(-16) "s"$, so no persistent trajectory exists.
  - *Position and momentum cannot both be sharp.* The inequality above forbids a joint distribution narrow in both variables, so a state cannot be labelled by a point $(x(t), p(t))$ of phase space.
  - *Stationary states are standing waves.* The quantisation conditions of Bohr's model are replaced by boundary conditions on a wave, as seen in *The de Broglie Hypothesis* and carried out in *The Schrödinger Equation and Stationary States*.
]

What replaces the orbit is a complex wave function whose superpositions interfere and whose squared modulus gives the probability of a detection.
That language is the subject of *The Mathematical Language of Quantum Mechanics* and *Postulates of Quantum Mechanics*, and the equation that propagates it is the subject of *The Schrödinger Equation and Stationary States*.
The rest of the notebook is the working out of this replacement.

= The Mathematical Language of Quantum Mechanics <ch:quantum-language> // 量子力学的数学语言

Chapter 2 left the description of a particle suspended between two pictures.
A wave packet localises a particle and superposes plane waves, and its joint width in position and momentum is bounded below by $planck / 2$; but a rule for the amplitude, an object that carries momentum and energy, and a way to combine statements about different observables had not yet been supplied.
The missing language is that of complex vector spaces with an inner product, of linear operators acting on them, and of bases in which those operators become matrices.
This chapter builds that language; it states no physical postulate and makes no claim that a vector of the space is a state of nature.

The separation is deliberate.
Dirac notation, spectral decomposition and the Fourier correspondence are mathematics and would be true in any Hilbert space; which vectors describe which physical situations, what the eigenvalues of which operators mean, and how a measurement selects one of them are postulates of *Postulates of Quantum Mechanics*.
The object of this chapter is therefore a dictionary: each mathematical item is introduced together with the physical item it will later carry, and each later reference to a state, an observable or a basis change points back to a definition here.

The route is five steps.
States are vectors, bras and kets in *State Vectors and Dirac Notation*; linear operators, their adjoints and the three distinguished classes — Hermitian, unitary and projection — in *Linear Operators and Their Algebra*.
Eigenvalue problems and the decomposition of an operator on its eigenbasis follow in *Eigenvalue Problems and Spectral Decomposition*; functions of operators, the exponential and the commutator in *Functions of Operators and Commutators*.
Finally *Representations and Basis Transformations* turns abstract vectors into wave functions and matrices, with the Fourier transform as the canonical change between position and momentum.

Conventions.
The scalar field is $bb(C)$; inner products are written $⟨phi|psi⟩$ and are linear in the second argument and conjugate-linear in the first.
The norm is $||psi|| = sqrt(⟨psi|psi⟩)$, an operator carries a hat when its role as an operator is stressed, and the identity on the space is $hat(1)$.
The Hilbert space is denoted $cal(H)$; for a spinless particle moving in one dimension its concrete realization is $L^2(bb(R))$, studied in the functional analysis notebook.

== State Vectors and Dirac Notation // 态矢量与狄拉克符号

Dirac notation packages two different objects — vectors and the linear functionals that pair with them — into a uniform symbol, and the inner product is the pairing between the two.
The notation is not new mathematics: it is the vector space language of the functional analysis notebook, written so that component sums and basis changes can be handled without indices.

#definition(name: "State Vector (Ket)")[
  A *ket* $|psi⟩$ is an element of a complex vector space $cal(H)$.
  Linear combinations of kets are formed with complex scalars,
  $
    |chi⟩ = alpha |phi⟩ + beta |psi⟩, quad alpha, beta in bb(C).
  $
  The zero vector is excluded from the set of state vectors.
] <def:ket>

A vector space by itself has no notion of length or angle; both come from an inner product.

#definition(name: "Inner Product")[
  The *inner product* is a map $cal(H) times cal(H) -> bb(C)$, written $⟨phi|psi⟩$, with the following properties for all kets and complex scalars:
  - conjugate symmetry: $⟨phi|psi⟩ = overline(⟨psi|phi⟩)$;
  - linearity in the second argument: $⟨phi|alpha psi + beta chi⟩ = alpha ⟨phi|psi⟩ + beta ⟨phi|chi⟩$;
  - positive definiteness: $⟨psi|psi⟩ >= 0$, with equality only for $|psi⟩ = 0$.
] <def:inner-product>

The positivity of the inner product makes $||psi|| = sqrt(⟨psi|psi⟩)$ a norm, so $cal(H)$ is a normed space.
The inner product also obeys the Cauchy–Schwarz inequality $abs(⟨phi|psi⟩) <= ||phi|| ||psi||$, with equality exactly when the two kets are proportional; the proof is the one of *Cauchy-Schwarz and Triangle Inequalities* in the functional analysis notebook.

#definition(name: "Bra")[
  For a fixed ket $|psi⟩$ the map $|phi⟩ |-> ⟨psi|phi⟩$ is linear, and its abstract name in Dirac notation is the *bra* $⟨psi|$.
  The correspondence $|psi⟩ |-> ⟨psi|$ is conjugate-linear: $alpha|psi⟩ + beta|phi⟩$ corresponds to $overline(alpha)⟨psi| + overline(beta)⟨phi|$.
] <def:bra>

Two kets are *orthogonal* if $⟨phi|psi⟩ = 0$, and a ket is *normalised* if $||psi|| = 1$.
A family of kets is orthonormal when every member is normalised and every distinct pair is orthogonal.

#definition(name: "Orthonormal Family")[
  A family ${|e_n⟩}$ is *orthonormal* if
  $
    ⟨e_m|e_n⟩ = delta_(m n),
  $ <eq:orthonormality>
  where $delta_(m n)$ is the Kronecker delta.
  It is *complete* if the only ket orthogonal to every $|e_n⟩$ is the zero ket; a complete orthonormal family is called an orthonormal basis.
] <def:orthonormal-set>

The adjective complete is what turns a family of oscillating functions into a basis; without it the expansion below would produce a residual that nothing controls.

#definition(name: "Hilbert Space of States")[
  The space $cal(H)$ of state vectors is a complex *Hilbert space*, that is, a complex vector space with an inner product whose induced norm is complete.
  For a spinless particle in one dimension the concrete realization is
  #eq[$
    cal(H) = L^2(bb(R)), quad ⟨phi|psi⟩ = integral_(-oo)^(oo) overline(phi(x)) psi(x) dif x,
  $] <eq:l2-inner-product>
  the space of square-integrable functions with $||psi||^2 = integral abs(psi(x))^2 dif x < oo$.
] <def:state-space>

Completeness of $L^2(bb(R))$ is proved in *Hilbert Spaces and Completion* of the functional analysis notebook and is not repeated here.
The wave packets of *Wave Packets and Dispersion* are elements of this space; a plane wave is not, since its norm diverges, as noted there.
The distinction between the Hilbert space and the larger space of distributions that contains the delta function is taken up again in *Representations and Basis Transformations*.

#theorem(name: "Expansion in an Orthonormal Basis")[
  Let ${|e_n⟩}$ be a complete orthonormal family in $cal(H)$ and let $|psi⟩ in cal(H)$.
  Then
  #eq[$
    |psi⟩ = sum_(n=1)^oo c_n |e_n⟩, quad c_n = ⟨e_n|psi⟩,
  $] <eq:discrete-expansion>
  and
  #eq[$
    ||psi||^2 = sum_(n=1)^oo abs(c_n)^2.
  $] <eq:parseval-discrete>
] <thm:orthonormal-expansion>

#proof(name: "of the expansion theorem")[
  Fix $N$ and set $S_N = sum_(n=1)^N ⟨e_n|psi⟩ |e_n⟩$.
  Orthonormality gives $⟨e_m|S_N⟩ = ⟨e_m|psi⟩$ for $m <= N$ and $⟨e_m|S_N⟩ = 0$ for $m > N$; expanding $||psi - S_N||^2$ with conjugate symmetry and linearity in the second slot yields
  $
    ||psi - S_N||^2 = ||psi||^2 - sum_(n=1)^N abs(⟨e_n|psi⟩)^2.
  $
  For $M > N$ the same calculation gives $||S_M - S_N||^2 = sum_(n=N+1)^M abs(⟨e_n|psi⟩)^2$, so the partial sums form a Cauchy sequence and converge to some $S in cal(H)$ by completeness of the space.
  For every $m$ we have $⟨e_m|psi - S⟩ = ⟨e_m|psi⟩ - ⟨e_m|psi⟩ = 0$, hence $S = psi$ by completeness of the family, and letting $N -> oo$ in the displayed identity gives Parseval's relation @eq:parseval-discrete.
]

The coefficients of an expansion carry the same information as the ket; this is the statement that expansion in a complete basis is an isometry of $cal(H)$ onto the space of square-summable sequences $(c_n)$.

#note(title: "Vectors and rays")[
  In this chapter proportional nonzero kets are distinct vectors, and only the zero vector is excluded.
  Whether $alpha|psi⟩$ and $|psi⟩$ describe the same physical state, and how the norm is fixed, belongs to *The State Postulate*; the mathematics of superposition needs the full vector space, not the set of rays.
]

#example(name: "The Fourier sine basis")[
  On $L^2(0, L)$ the functions
  $
    e_(n)(x) = sqrt(2/L) sin((n pi x)/L), quad n = 1, 2, dots,
  $
  form a complete orthonormal family with respect to $integral_0^L f(x) g(x) dif x$.
  Orthogonality follows from the product-to-sum identity for sines, which gives $integral_0^L sin((n pi x)/L) sin((m pi x)/L) dif x = (L/2) delta_(m n)$.
  Completeness is the Fourier sine series theorem of *Fourier Coefficients* in the harmonic analysis notebook, and Parseval's identity @eq:parseval-discrete reduces there to *Square Approximation and Parseval's Identity*.
  The expansion coefficients $c_n = integral_0^L e_(n)(x) psi(x) dif x$ are the sine coefficients of $psi$.
] <ex:fourier-sine-basis>

A discrete basis covers spaces with a countable expansion; the position and momentum states of a particle require a continuous label.

#definition(name: "Continuous Basis and Delta Normalisation")[
  A family ${|u⟩}$ indexed by a continuous parameter $u$ is a *continuous basis* with delta normalisation if
  #eq[$
    ⟨u|u'⟩ = delta(u - u'), quad integral |u⟩⟨u| dif u = hat(1),
  $] <eq:delta-normalization>
  where $delta$ is the Dirac delta distribution and the second relation holds on a dense domain of kets.
] <def:continuous-basis>

The position basis is the continuous basis defined by $⟨x|psi⟩ = psi(x)$ for every normalisable state.
The delta normalisation $⟨x|x'⟩ = delta(x - x')$ then gives the expansion
$
  |psi⟩ = integral psi(x) |x⟩ dif x, quad integral |x⟩⟨x| dif x = hat(1),
$
which is the continuous counterpart of @eq:discrete-expansion; the coefficient function is the wave function of *Wave Packets and Dispersion*.

#caution(title: "Continuous kets are not normalisable")[
  No vector of $cal(H)$ satisfies $⟨x|x'⟩ = delta(x - x')$: the delta is a distribution, not an $L^2$ function, and $|| |x⟩ ||$ is infinite.
  The continuous basis is a formal device; it is made rigorous by pairing with test functions, as in the theory of distributions of *Schwartz Space and Tempered Distributions* in the harmonic analysis notebook, or by smearing $|x⟩$ against a normalisable wave packet.
  Calculations with continuous kets are therefore always statements about matrix elements between normalisable states, in which the delta functions disappear after integration.
]

== Linear Operators and Their Algebra // 线性算符及其代数

A state vector by itself is static; a physical question about it is posed by an operator, which maps a ket to another ket or multiplies it by a number.
This section collects the algebra of linear operators and singles out the three classes that will carry physical meaning: Hermitian operators for observables, unitary operators for symmetries and basis changes, and projection operators for selective questions.

#definition(name: "Linear Operator")[
  A *linear operator* $hat(T)$ on $cal(H)$ is a map from a domain $"Dom"(hat(T)) subset.eq cal(H)$ into $cal(H)$ satisfying
  $
    hat(T)(alpha |phi⟩ + beta |psi⟩) = alpha hat(T)|phi⟩ + beta hat(T)|psi⟩
  $
  for all kets in its domain and all $alpha, beta in bb(C)$.
] <def:linear-operator>

Examples on $L^2(bb(R))$ are multiplication by $x$ and the differential expression $- "i" planck (dif)/(dif x)$.
Both are unbounded, so their domains have to be chosen with care; the general theory of unbounded operators and their adjoints is developed in *Unbounded Operators* of the functional analysis notebook.
Antilinear maps such as complex conjugation do not belong to this class; the bra-ket correspondence is the main antilinear operation used here.

Operators are added, multiplied by scalars and composed by the usual rules,
$
  (hat(A) + hat(B))|psi⟩ = hat(A)|psi⟩ + hat(B)|psi⟩, quad (hat(A) hat(B))|psi⟩ = hat(A)(hat(B)|psi⟩).
$
Composition is not commutative in general, and the failure of commutation carries the quantum content of the algebra.

#definition(name: "Commutator and Anticommutator")[
  The *commutator* of two operators is
  #eq[$
    [hat(A), hat(B)] = hat(A) hat(B) - hat(B) hat(A),
  $] <eq:commutator>
  and their *anticommutator* is
  #eq[$
    {hat(A), hat(B)} = hat(A) hat(B) + hat(B) hat(A).
  $] <eq:anticommutator>
] <def:commutator>

#proposition(name: "Identities of the Commutator")[
  For linear operators on a common domain and complex scalars, the commutator satisfies
  $
    [hat(A), hat(B)] = -[hat(B), hat(A)], quad [hat(A), hat(B) hat(C)] = [hat(A), hat(B)] hat(C) + hat(B) [hat(A), hat(C)],
  $
  and the Jacobi identity
  $
    [hat(A), [hat(B), hat(C)]] + [hat(B), [hat(C), hat(A)]] + [hat(C), [hat(A), hat(B)]] = 0.
  $
] <prop:commutator-identities>

#proof(name: "of the commutator identities")[
  Antisymmetry is immediate from @eq:commutator.
  For the Leibniz rule,
  $
    [hat(A), hat(B) hat(C)] = hat(A) hat(B) hat(C) - hat(B) hat(C) hat(A) = (hat(A) hat(B) - hat(B) hat(A)) hat(C) + hat(B)(hat(A) hat(C) - hat(C) hat(A)).
  $
  The Jacobi identity is obtained by adding its three cyclic permutations; each product of three operators appears once with a plus sign and once with a minus sign and cancels.
]

The adjoint of an operator is the operator defined through the inner product.

#definition(name: "Adjoint Operator")[
  The *adjoint* $hat(T)^†$ of an operator $hat(T)$ with dense domain is the operator defined by
  $
    ⟨phi|hat(T) psi⟩ = ⟨hat(T)^† phi|psi⟩
  $
  for all kets $phi, psi$ in the relevant domains.
] <def:adjoint-operator>

#proposition(name: "Properties of the Adjoint")[
  For operators with common dense domain and $alpha in bb(C)$,
  $
    (hat(T)^†)^† = hat(T), quad (alpha hat(T))^† = overline(alpha) hat(T)^†, quad (hat(S) hat(T))^† = hat(T)^† hat(S)^†.
  $
] <prop:adjoint-properties>

#proof(name: "of the adjoint properties")[
  Each identity is verified by moving the operator to the other side of the inner product: $⟨phi|hat(T) psi⟩ = ⟨hat(T)^† phi|psi⟩$ is the definition, and applying it twice returns $hat(T)$.
  The scalar $alpha$ leaves the bra-conjugate slot and therefore acquires a complex conjugate.
  For the product, $⟨phi|hat(S) hat(T) psi⟩ = ⟨hat(S)^† phi|hat(T) psi⟩ = ⟨hat(T)^† hat(S)^† phi|psi⟩$, which identifies $(hat(S) hat(T))^† = hat(T)^† hat(S)^†$.
]

#definition(name: "Hermitian (Self-Adjoint) Operator")[
  An operator $hat(A)$ is *Hermitian* or *self-adjoint* if $hat(A) = hat(A)^†$ on its domain.
] <def:hermitian-operator>

In a finite-dimensional space the domain condition is automatic and Hermitian and self-adjoint mean the same thing.
For differential operators on an infinite-dimensional space the distinction between symmetric and self-adjoint operators is the subject of *Symmetric and Self-Adjoint Operators* of the functional analysis notebook; on the dense domains used in this notebook the two coincide unless stated otherwise.
A nonzero ket satisfying $hat(A)|psi⟩ = a|psi⟩$ is an eigenvector with eigenvalue $a$; the systematic theory of this equation is the subject of *Eigenvalue Problems and Spectral Decomposition*, and the spectral properties of Hermitian operators are recorded here because they follow directly from the adjoint.

#theorem(name: "Spectrum of a Hermitian Operator")[
  Let $hat(A)$ be a Hermitian operator with eigenvector $|a⟩ != 0$ and eigenvalue $a$.
  Then $a$ is real, and eigenvectors belonging to distinct eigenvalues are orthogonal.
] <thm:hermitian-spectrum>

#proof(name: "of the Hermitian spectral properties")[
  Rescale so that $⟨a|a⟩ = 1$.
  From $hat(A)|a⟩ = a|a⟩$, taking the inner product with $⟨a|$ gives $⟨a|hat(A)|a⟩ = a$; taking the complex conjugate and using $hat(A)^† = hat(A)$ gives $overline(a) = ⟨hat(A) a|a⟩ = ⟨a|hat(A)|a⟩ = a$, so $a$ is real.

  For two eigenvectors with distinct real eigenvalues $a != b$, the same manipulation gives
  $
    a⟨b|a⟩ = ⟨b|hat(A)|a⟩ = ⟨hat(A) b|a⟩ = b⟨b|a⟩,
  $
  hence $(a - b)⟨b|a⟩ = 0$ and $⟨b|a⟩ = 0$.
]

#definition(name: "Unitary Operator")[
  An operator $hat(U)$ is *unitary* if
  $
    hat(U)^† hat(U) = hat(U) hat(U)^† = hat(1),
  $
  that is, if $hat(U)^† = hat(U)^(-1)$.
] <def:unitary-operator>

#proposition(name: "Unitary Operators Preserve Inner Products")[
  For a unitary operator $hat(U)$ and all kets $phi, psi$,
  $
    ⟨hat(U) phi|hat(U) psi⟩ = ⟨phi|psi⟩, quad ||hat(U) psi|| = ||psi||.
  $
] <prop:unitary-inner-product>

#proof(name: "of the unitary inner-product property")[
  Using the definition of the adjoint,
  $
    ⟨hat(U) phi|hat(U) psi⟩ = ⟨phi|hat(U)^† hat(U)|psi⟩ = ⟨phi|hat(1)|psi⟩ = ⟨phi|psi⟩,
  $
  and the norm identity follows by setting $phi = psi$.
]

A unitary operator is the linear map that preserves the geometry of $cal(H)$; in finite dimension it is represented by a unitary matrix, and its eigenvalues lie on the unit circle of the complex plane.
It is the natural mathematical form of a symmetry and of a change of orthonormal basis, both taken up in *Representations and Basis Transformations*.

#definition(name: "Projection Operator")[
  An operator $hat(P)$ is a *projection operator* if it is Hermitian and idempotent,
  $
    hat(P)^† = hat(P), quad hat(P)^2 = hat(P).
  $
] <def:projection-operator>

#proposition(name: "Projection and Orthogonal Decomposition")[
  Let $hat(P)$ be a projection operator and $|psi⟩$ a ket.
  Then $hat(P)|psi⟩$ and $(hat(1) - hat(P))|psi⟩$ are orthogonal and their sum is $|psi⟩$; the complementary operator $hat(1) - hat(P)$ is also a projection operator, and every eigenvalue of $hat(P)$ is $0$ or $1$.
] <prop:projection-properties>

#proof(name: "of the projection properties")[
  Using $hat(P)^2 = hat(P)$ and $hat(P)^† = hat(P)$,
  $
    ⟨psi|hat(P)(hat(1) - hat(P))|psi⟩ = ⟨psi|(hat(P) - hat(P)^2)|psi⟩ = 0,
  $
  and $hat(P)|psi⟩ + (hat(1) - hat(P))|psi⟩ = |psi⟩$.
  The complement satisfies $(hat(1) - hat(P))^2 = hat(1) - 2 hat(P) + hat(P)^2 = hat(1) - hat(P)$ and is Hermitian.
  If $hat(P)|psi⟩ = lambda |psi⟩$ with $|psi⟩ != 0$, then $hat(P)^2|psi⟩ = lambda^2 |psi⟩ = lambda |psi⟩$, so $lambda^2 = lambda$ and $lambda in {0, 1}$.
]

A rank-one projection is built from a single normalised ket: $|e⟩⟨e|$ maps any vector to its component along $|e⟩$.
Such projectors are the building blocks of the resolution of the identity in *Eigenvalue Problems and Spectral Decomposition* and of the measurement rule in *Measurement and Probability*.

#example(name: "A projection in two dimensions")[
  In $bb(C)^2$ with the standard orthonormal basis $|e_1⟩ = mat(delim: "(", 1; 0)$ and $|e_2⟩ = mat(delim: "(", 0; 1)$, the projector onto the first axis is
  $
    hat(P)_1 = |e_1⟩⟨e_1| = mat(delim: "(", 1, 0; 0, 0).
  $
  For the normalised vector $|psi⟩ = 1/sqrt(2) mat(delim: "(", 1; 1)$, one finds $hat(P)_1 |psi⟩ = 1/sqrt(2) |e_1⟩$ and $(hat(1) - hat(P)_1)|psi⟩ = 1/sqrt(2) |e_2⟩$, which are orthogonal as the proposition requires.
] <ex:projection-two-dim>

== Eigenvalue Problems and Spectral Decomposition // 本征值问题与谱分解

Operators of quantum theory are used through their eigenvalue equations: a measured number is an eigenvalue, and a state is expanded in the corresponding eigenvectors.
This section formalises the eigenvalue problem, distinguishes discrete from continuous spectra, and records the spectral theorem that stands behind every expansion of this form.

#definition(name: "Eigenvalue Problem")[
  A nonzero ket $|psi⟩$ is an *eigenvector* (or eigenket) of $hat(T)$ with *eigenvalue* $lambda$ if
  #eq[$
    hat(T)|psi⟩ = lambda |psi⟩.
  $] <eq:eigenvalue-equation>
  The set of all eigenvalues of $hat(T)$ is its *spectrum*, and the collection of all eigenvectors with eigenvalue $lambda$ together with the zero ket is the eigenspace of $lambda$.
] <def:eigenvalue-problem>

Because the eigenvalues of a Hermitian operator are real, the spectrum of a Hermitian operator lies on the real axis.
The distinction between a discrete spectrum and a continuous spectrum is the distinction between bound and scattering states that becomes physical in *Bound and Scattering States*.

#definition(name: "Eigenspace and Degeneracy")[
  For an eigenvalue $lambda$ of $hat(T)$ the *eigenspace* is
  $
    cal(E)_lambda = { |psi⟩ in cal(H) : hat(T)|psi⟩ = lambda |psi⟩ }.
  $
  The eigenvalue is *nondegenerate* if $dim cal(E)_lambda = 1$, and *degenerate* with degeneracy $g_lambda = dim cal(E)_lambda$ if $g_lambda > 1$.
] <def:degeneracy>

Every nonzero vector in $cal(E)_lambda$ is an eigenvector with the same eigenvalue, so the choice of basis inside a degenerate eigenspace is a matter of convenience.
An orthonormal basis of each eigenspace can be chosen by the Gram–Schmidt process of *Gram-Schmidt Process* in the functional analysis notebook.

#theorem(name: "Spectral Theorem for a Discrete Spectrum")[
  Let $hat(T)$ be a self-adjoint operator with a purely discrete spectrum (for instance a self-adjoint matrix, or a compact self-adjoint operator).
  Then there is a complete orthonormal family ${|e_n⟩}$ of eigenvectors with real eigenvalues $lambda_n$ such that
  #eq[$
    hat(T) = sum_(n=1)^oo lambda_n |e_n⟩⟨e_n|,
  $] <eq:spectral-decomposition>
  with each eigenvalue repeated as many times as the dimension of its eigenspace.
] <thm:spectral-theorem-discrete>

The theorem is proved in *Spectral Theorem for Compact Self-Adjoint Operators* and *Spectral Theorem and Functional Calculus* of the functional analysis notebook; it is stated here without proof because the discrete case is the only one used in the first half of this notebook.
Applied to a ket $|psi⟩$, @eq:spectral-decomposition produces the expansion @eq:discrete-expansion with coefficients $⟨e_n|psi⟩$, and the basis independence of the operator is exactly the equality of the two sides as maps on $cal(H)$.

#definition(name: "Completeness Relation")[
  For a complete orthonormal basis ${|e_n⟩}$ the *completeness relation*, also called the resolution of the identity, is
  #eq[$
    sum_(n=1)^oo |e_n⟩⟨e_n| = hat(1).
  $] <eq:closure-discrete>
  Its continuous counterpart is the integral relation of @eq:delta-normalization.
] <def:completeness-relation>

To see the content of the completeness relation, apply @eq:closure-discrete to a ket $|psi⟩$ and take the inner product with $⟨e_m|$: the left-hand side gives $⟨e_m|psi⟩$, and the right-hand side reproduces the coefficient formula of @eq:discrete-expansion.
The operators $|e_n⟩⟨e_n|$ are rank-one projectors, and *inserting a complete set of states* means replacing $hat(1)$ by one of the two completeness relations at a chosen point of a calculation.

With a basis fixed, an operator is represented by its matrix elements
#eq[$
  T_(m n) = ⟨e_m|hat(T)|e_n⟩.
$] <eq:matrix-elements>
Inserting the completeness relation on both sides of $hat(T)$ gives the action on an arbitrary ket as a double sum,
$
  hat(T)|psi⟩ = sum_(m, n) |e_m⟩ T_(m n) ⟨e_n|psi⟩,
$
which is the finite-dimensional matrix product written in Dirac notation.

#example(name: "Spectral decomposition of a Hermitian matrix")[
  Let
  $
    hat(A) = mat(delim: "(", 0, -"i"; "i", 0).
  $
  Its eigenvalues are $plus.minus 1$, with normalised eigenvectors
  $
    |e_+⟩ = 1/sqrt(2) mat(delim: "(", 1; "i"), quad |e_-⟩ = 1/sqrt(2) mat(delim: "(", 1; -"i").
  $
  They are orthogonal, since $⟨e_+|e_-⟩ = 1/2(1 + overline("i")(-"i")) = 1/2(1 - 1) = 0$, and the spectral decomposition @eq:spectral-decomposition reads
  $
    hat(A) = |e_+⟩⟨e_+| - |e_-⟩⟨e_-|.
  $
  This is the same matrix that will serve as a two-level Hamiltonian in *Functions of Operators and Commutators* and, after the postulates, as a two-state observable.
] <ex:hermitian-spectral-2x2>

Not every self-adjoint operator has a discrete spectrum.
The position operator on $L^2(bb(R))$ has every real number as a generalized eigenvalue, with the delta-normalised kets $|x⟩$ of @eq:delta-normalization; the momentum operator has the plane waves as generalized eigenvectors.
In a continuous spectrum the sum in @eq:spectral-decomposition is replaced by an integral over the spectral parameter, and the result is the spectral theorem for unbounded self-adjoint operators, whose measure-theoretic form is given in *Spectral Theorem and Functional Calculus* of the functional analysis notebook.

#caution(title: "Discrete and continuous spectra")[
  A single self-adjoint operator can have both kinds of spectrum: the hydrogen atom has a discrete set of bound-state energies below zero and a continuum of positive energies above it, as shown in *The Hydrogen Atom*.
  In a discrete spectrum the eigenvectors are normalisable and the completeness relation is a sum; in a continuous spectrum the generalized eigenvectors are delta-normalised and the completeness relation is an integral.
  The two normalisations must not be mixed in one sum: a normalisable state expands in the discrete basis with coefficients $⟨e_n|psi⟩$, while a scattering state is treated with the continuum conventions of *Scattering Theory*.
]

== Functions of Operators and Commutators // 算符函数与对易关系

Addition and multiplication of operators generate new operators, and the applications of the theory need more: powers, exponentials, inverses and operators that can be assigned simultaneous values.
This section defines functions of operators on the spectral representation, introduces the exponential and the time evolution operator, and collects the commutator identities that control compatibility.

#definition(name: "Function of an Operator")[
  For a self-adjoint operator with discrete spectrum, a function $f$ on the spectrum defines the *operator function*
  #eq[$
    f(hat(T)) = sum_(n=1)^oo f(lambda_n) |e_n⟩⟨e_n|,
  $] <eq:operator-function>
  where $hat(T) = sum_n lambda_n |e_n⟩⟨e_n|$ is the spectral decomposition of @eq:spectral-decomposition.
  For a bounded operator the same definition is given by the power series $f(hat(T)) = sum_(n=0)^oo a_n hat(T)^n$ whenever the series converges.
] <def:function-of-operator>

The spectral form shows why functions of a self-adjoint operator are easy to handle: they do not mix eigenvectors, they only multiply each eigenvalue by $f(lambda_n)$.
The general functional calculus, including continuous spectra and unbounded operators, is the one of *Spectral Theorem and Functional Calculus* in the functional analysis notebook.

#definition(name: "Exponential of an Operator")[
  For an operator $hat(T)$ the *exponential* is
  #eq[$
    e^(hat(T)) = sum_(n=0)^oo (hat(T)^n)/(n!) = hat(1) + hat(T) + (hat(T)^2)/(2!) + dots.c.
  $] <eq:exponential-series>
] <def:exponential-operator>

For a matrix the series converges and reduces to a polynomial in the matrix by the Cayley–Hamilton theorem; for an unbounded self-adjoint operator it is defined through @eq:operator-function with $f(lambda) = e^(lambda)$ on the domain of analytic vectors.
When two operators do not commute the naive product rule fails, and the failure is measured by the commutator through the Baker–Campbell–Hausdorff formula, which is not needed here.

#definition(name: "Time Evolution Operator")[
  For a self-adjoint operator $hat(H)$ and a real parameter $t$, the *time evolution operator* is
  #eq[$
    hat(U)(t) = e^(-"i" hat(H) t / planck).
  $] <eq:time-evolution-operator>
] <def:time-evolution-operator>

#proposition(name: "Properties of the Time Evolution Operator")[
  The operator $hat(U)(t) = e^(-"i" hat(H) t / planck)$ satisfies
  $
    hat(U)(t)^† = hat(U)(-t), quad hat(U)(t + s) = hat(U)(t) hat(U)(s), quad hat(U)(t)^† hat(U)(t) = hat(1).
  $
] <prop:time-evolution-properties>

#proof(name: "of the time evolution properties")[
  Let $hat(A) = -"i" hat(H) t / planck$.
  The adjoint of the series @eq:exponential-series is the series of $hat(A)^† = "i" hat(H) t / planck = -hat(A)$, hence $hat(U)(t)^† = e^(-hat(A)) = hat(U)(-t)$.

  Since the two series are powers of the same operator $hat(H)$, the binomial theorem rearranges the product term by term into the exponential of the sum, which gives $hat(U)(t) hat(U)(s) = hat(U)(t + s)$.

  Finally $hat(U)(t)^† hat(U)(t) = hat(U)(-t) hat(U)(t) = hat(U)(0) = hat(1)$, so $hat(U)(t)$ is unitary.
]

A unitary time evolution operator preserves the inner product and hence the norm of every ket, as required by the probabilistic interpretation in *The State Postulate*.
Its infinitesimal form, $hat(U)(t) = hat(1) - "i" hat(H) t / planck + dots.c$ for small $t$, is the mathematical content of the Schrödinger equation of *Time Evolution and the Schrödinger Equation*.
The physical identification of $hat(H)$ with energy is part of *Observables as Hermitian Operators*; here it is an arbitrary self-adjoint operator.

#example(name: "Exponential of a two-level matrix")[
  The matrix $hat(A)$ of *Spectral decomposition of a Hermitian matrix* satisfies $hat(A)^2 = hat(1)$, so its exponential is
  $
    e^("i" theta hat(A)) = cos theta hat(1) + "i" sin theta hat(A), quad theta in bb(R),
  $
  and its spectral form @eq:operator-function reads
  $
    e^("i" theta hat(A)) = e^("i" theta) |e_+⟩⟨e_+| + e^(-"i" theta) |e_-⟩⟨e_-|.
  $
  The operator is unitary, and it becomes the time evolution operator $hat(U)(t) = e^(-"i" hat(H) t / planck)$ with $hat(H) = hat(A)$ and $theta = -t / planck$.
] <ex:exponential-two-level>

Operators that commute can be diagonalised together, and this is the algebraic content of compatibility.

#theorem(name: "Commuting Operators and Common Eigenbasis")[
  Let $hat(A)$ and $hat(B)$ be self-adjoint operators with discrete spectrum and finite-dimensional eigenspaces (for instance Hermitian matrices, or compact self-adjoint operators).
  Then they possess a common complete orthonormal basis of eigenvectors if and only if
  $
    [hat(A), hat(B)] = 0.
  $
] <thm:commuting-observables>

#proof(name: "of the simultaneous eigenbasis theorem")[
  If a common complete orthonormal basis ${|n⟩}$ exists, then $hat(A)hat(B)|n⟩ = a_n b_n |n⟩ = hat(B)hat(A)|n⟩$ for every basis ket, and completeness extends the equality to all kets, so the commutator vanishes.

  Conversely, suppose that $[hat(A), hat(B)] = 0$ and let $|psi⟩$ be an eigenvector of $hat(A)$ with eigenvalue $a$.
  Then
  $
    hat(A)(hat(B)|psi⟩) = hat(B) hat(A)|psi⟩ = a(hat(B)|psi⟩),
  $
  so $hat(B)$ maps the eigenspace $cal(E)_a$ into itself.
  Restricted to the finite-dimensional space $cal(E)_a$ the operator $hat(B)$ is Hermitian and can be diagonalised there; choosing an orthonormal eigenbasis of $hat(B)$ in each $cal(E)_a$ and taking the union over all $a$ gives a complete orthonormal family of common eigenvectors.
]

When $[hat(A), hat(B)] = 0$ the two operators are called *compatible*; in *Measurement and Probability* they are the pairs of observables that can be measured to definite values simultaneously and whose order of measurement does not matter.
When the degeneracy of $hat(A)$ is non-trivial, $hat(B)$ need not be a function of $hat(A)$; it is diagonalised inside each eigenspace, and an extra observable may be needed to label the resulting basis — a situation met with angular momentum and spin in *Addition of Angular Momenta*.

#proposition(name: "Canonical Commutator")[
  The position and momentum operators of *Representations and Basis Transformations* satisfy
  #eq[$
    [hat(x), hat(p)] = "i" planck.
  $] <eq:canonical-commutator>
] <prop:canonical-commutator>

#proof(name: "of the canonical commutator")[
  Acting on a smooth square-integrable function $psi$, with $hat(x) psi(x) = x psi(x)$ and $hat(p) psi(x) = -"i" planck psi'(x)$,
  $
    [hat(x), hat(p)] psi = -"i" planck x psi'(x) - (-"i" planck)(x psi(x))' = -"i" planck x psi'(x) + "i" planck(psi(x) + x psi'(x)) = "i" planck psi(x),
  $
  so the two operators agree on a dense domain.
]

The noncommutativity of position and momentum is a mathematical fact about the derivative of a product; its physical consequence is the uncertainty relation.
For any normalized ket $|psi⟩$ and Hermitian operators $hat(A)$, $hat(B)$ define the mean value and the uncertainty
$
  ⟨hat(A)⟩ = ⟨psi|hat(A)|psi⟩, quad Delta A = ||(hat(A) - ⟨hat(A)⟩) psi||,
$
with $Delta B$ defined in the same way.

#proposition(name: "Robertson Inequality (General Uncertainty Relation)")[
  For all normalized kets $|psi⟩$ and Hermitian operators $hat(A)$, $hat(B)$ whose mean values exist,
  #eq[$
    Delta A dot Delta B >= 1/2 abs(⟨psi|[hat(A), hat(B)]|psi⟩).
  $] <eq:robertson-preview>
] <prop:robertson-preview>

The inequality is proved by applying the Cauchy–Schwarz inequality to the two vectors $(hat(A) - ⟨hat(A)⟩)|psi⟩$ and $(hat(B) - ⟨hat(B)⟩)|psi⟩$ and separating the real and imaginary parts of their inner product; the complete proof, the equality conditions and the special status of time are all treated in *The General Uncertainty Relation*.
For $hat(A) = hat(x)$ and $hat(B) = hat(p)$ the canonical commutator @eq:canonical-commutator turns @eq:robertson-preview into the uncertainty relation @eq:uncertainty of *The Heisenberg Uncertainty Relation*.
Compatible operators have $[hat(A), hat(B)] = 0$, and the inequality then allows $Delta A$ and $Delta B$ to vanish together, in agreement with #link(<thm:commuting-observables>)[*Commuting Operators and Common Eigenbasis*].

== Representations and Basis Transformations // 表象与基变换

Abstract kets and operators become concrete numbers once a basis is chosen.
This section defines the representation of kets and operators in an orthonormal basis, treats the position and momentum representations as the two most important examples, and shows that the Fourier transform is precisely the unitary change between them.

#definition(name: "Representation in a Basis")[
  Let ${|e_n⟩}$ be a complete orthonormal basis of $cal(H)$.
  The *representation* of a ket $|psi⟩$ is the column of components $c_n = ⟨e_n|psi⟩$, and the *matrix* of an operator $hat(T)$ is the array $T_(m n) = ⟨e_m|hat(T)|e_n⟩$ of @eq:matrix-elements.
  Expansion @eq:discrete-expansion and the double sum after @eq:matrix-elements express the ket and the operator through these arrays.
] <def:representation>

The array depends on the chosen basis, while the physical predictions of the theory will not; a change of basis is therefore a change of coordinates on the same vector space and must preserve every inner product and every eigenvalue.

#definition(name: "Unitary Change of Basis")[
  Let ${|e_n⟩}$ and ${|f_n⟩}$ be two complete orthonormal bases of $cal(H)$.
  Their *change-of-basis matrix* has entries
  #eq[$
    U_(m n) = ⟨e_m|f_n⟩,
  $] <eq:basis-matrix>
  and the *transformation operator* carrying each old basis ket to the corresponding new one is
  $
    hat(S) = sum_(n=1)^oo |f_n⟩⟨e_n|, quad hat(S)|e_n⟩ = |f_n⟩.
  $
] <def:basis-transformation>

#proposition(name: "Unitary Transformation of Components and Matrices")[
  With the notation above, the transformation operator $hat(S)$ is unitary, the matrix $U = (U_(m n))$ satisfies $U^† U = U U^† = I$, and the components and matrix elements transform as
  $
    c'_n = ⟨f_n|psi⟩ = sum_m overline(U_(m n)) c_m, quad T'_(m n) = ⟨f_m|hat(T)|f_n⟩ = sum_(k, l) overline(U_(k m)) T_(k l) U_(l n).
  $
  In matrix notation, $c' = U^† c$ and $T' = U^† T U$.
] <prop:basis-transformation-unitary>

#proof(name: "of the unitary basis transformation")[
  The matrix element of $hat(S)^† hat(S)$ in the old basis is
  $
    ⟨e_m|hat(S)^† hat(S)|e_n⟩ = ⟨hat(S)e_m|hat(S)e_n⟩ = ⟨f_m|f_n⟩ = delta_(m n),
  $
  so $hat(S)^† hat(S) = hat(1)$, and the same calculation gives $hat(S) hat(S)^† = hat(1)$; hence $hat(S)$ is unitary and $U$ is a unitary matrix.
  In the old basis the entries of $hat(S)$ are $⟨e_m|hat(S)|e_n⟩ = ⟨e_m|f_n⟩ = U_(m n)$.

  Inserting the completeness relation of the old basis in $⟨f_n|psi⟩$ gives $c'_n = sum_m ⟨f_n|e_m⟩⟨e_m|psi⟩ = sum_m overline(U_(m n)) c_m$.
  Inserting it twice in $⟨f_m|hat(T)|f_n⟩$ gives $T'_(m n) = sum_(k, l) ⟨f_m|e_k⟩ T_(k l) ⟨e_l|f_n⟩ = sum_(k, l) overline(U_(k m)) T_(k l) U_(l n)$.
]

Thus a change of basis is an active unitary transformation of the space: the kets and operators keep their geometry, while the components and matrices transform by $U^†$ and $U$ on the two sides.
The trace and the spectrum of an operator, being independent of the basis, are invariant under such a transformation.

The position basis of @eq:delta-normalization gives the *coordinate representation*.
The coordinate wave function is the component of the ket along $⟨x|$,
#eq[$
  psi(x) = ⟨x|psi⟩, quad ⟨phi|psi⟩ = integral_(-oo)^(oo) overline(phi(x)) psi(x) dif x,
$] <eq:coordinate-representation>
and the position and momentum operators act as multiplication and differentiation,
#eq[$
  hat(x) psi(x) = x psi(x), quad hat(p) psi(x) = -"i" planck (dif psi)/(dif x).
$] <eq:coordinate-operators>
The domain of $hat(p)$ consists of the square-integrable functions whose distributional derivative is square-integrable; on this domain the boundary terms that would spoil the Hermiticity of $hat(p)$ vanish, in agreement with the canonical commutator @eq:canonical-commutator.

The momentum basis consists of the generalized eigenvectors $|p⟩$ of $hat(p)$,
$
  hat(p)|p⟩ = p|p⟩, quad ⟨p|p'⟩ = delta(p - p').
$
Solving the differential equation of @eq:coordinate-operators for the eigenvalue $p$ gives the plane waves, and the delta normalisation fixes the constant:

#eq[$
  ⟨x|p⟩ = 1/sqrt(2 pi planck) e^("i" p x / planck).
$] <eq:position-momentum-overlap>

The *momentum-space wave function* is the component along $⟨p|$, obtained by inserting the position completeness relation,
#eq[$
  tilde(psi)(p) = ⟨p|psi⟩ = 1/sqrt(2 pi planck) integral_(-oo)^(oo) e^(-"i" p x / planck) psi(x) dif x.
$] <eq:momentum-wavefunction>
In the momentum representation the two canonical operators exchange their roles:

#eq[$
  hat(p) tilde(psi)(p) = p tilde(psi)(p), quad hat(x) tilde(psi)(p) = "i" planck (dif tilde(psi))/(dif p).
$] <eq:momentum-representation-operators>

The map $cal(F)$ taking $psi(x)$ to $tilde(psi)(p)$ is the unitary operator that rotates the coordinate basis into the momentum basis.

#proposition(name: "The Fourier Transform is Unitary")[
  The map $cal(F): L^2(bb(R)) -> L^2(bb(R))$ defined by
  #eq[$
    (cal(F) psi)(p) = 1/sqrt(2 pi planck) integral_(-oo)^(oo) e^(-"i" p x / planck) psi(x) dif x
  $] <eq:fourier-unitary>
  is unitary from the coordinate representation to the momentum representation, with the momentum-space inner product $integral overline(tilde(phi)(p)) tilde(psi)(p) dif p$.
] <prop:fourier-unitary>

#proof(name: "of the unitarity of the Fourier transform")[
  Set $k = p / planck$ and write $hat(psi)(k) = integral e^(-"i" k x) psi(x) dif x$ for the Fourier transform of the harmonic analysis notebook.
  In terms of $g(k) = hat(psi)(k) / sqrt(2 pi)$ the definition @eq:fourier-unitary becomes $tilde(psi)(p) = g(p / planck) / sqrt(planck)$, and the Plancherel theorem of *Plancherel Theorem* in the harmonic analysis notebook gives
  $
    integral abs(tilde(psi)(p))^2 dif p = integral abs(g(k))^2 dif k = integral abs(psi(x))^2 dif x.
  $
  The same change of variables shows that $cal(F)$ is onto and preserves inner products, hence unitary.
]

The coordinate and momentum representations are therefore two bases of one Hilbert space, related by the unitary operator $cal(F)$, and the wave function and its Fourier transform carry the same information.
The uncertainty relation of *The Heisenberg Uncertainty Relation* is the statement that the two reciprocal Gaussians of *The minimum-uncertainty Gaussian packet* cannot both be sharp.
The same commutator @eq:canonical-commutator appears in the momentum representation with multiplication and differentiation exchanged, which is another way of saying that the two representations are unitarily equivalent.

With this dictionary of kets, bras, operators, spectra and representations in place, the next chapter can assign them physical meaning: which vectors are states, which Hermitian operators are observables, and how a measurement returns an eigenvalue and a probability.

= Postulates of Quantum Mechanics <ch:postulates> // 量子力学公设

Chapter 3 supplied the vocabulary but left every word uninterpreted.
This chapter attaches that vocabulary to experiment through a small number of postulates: a state is a normalised vector, observables are Hermitian operators, measurement yields eigenvalues with Born probabilities, and an isolated system evolves unitarily with the Hamiltonian as generator.
The postulates are not derived from anything more primitive; they are accepted because they are internally consistent and because their consequences agree with experiment.

The chapter proceeds from the state to the dynamics.
*The State Postulate* specifies which vectors are physical states and the standard conditions on a wave function; *Observables as Hermitian Operators* assigns an operator to every measurable quantity and fixes the basic operators.
*Measurement and Probability* states the Born rule, the expectation value, collapse and the order of measurements; *Time Evolution and the Schrödinger Equation* introduces the unitary evolution generated by the Hamiltonian and its consequences for stationary states and conserved quantities.
The superposition principle of *The Superposition Principle* is already built into the linear structure of $cal(H)$ and is stated separately because its physical content is easy to miss; *The General Uncertainty Relation* then proves the inequality previewed in Chapter 3 and settles the status of the energy-time relation.

Throughout the chapter a state is normalised unless stated otherwise, and an expectation value is written $⟨hat(A)⟩$; when a result is a probability density, the continuous-spectrum measure is understood as in *State Vectors and Dirac Notation*.

== The State Postulate // 态公设与波函数

The first postulate answers the question left open in Chapter 3: which vectors of $cal(H)$ describe physical systems, and what measure is attached to them.

#postulate(name: "State Postulate")[
  The state of a physical system at a given instant is completely described by a nonzero vector $|psi⟩$ of its Hilbert space $cal(H)$.
  Two nonzero vectors related by $|phi⟩ = alpha |psi⟩$ with $alpha in bb(C) without {0}$ describe the same physical state; it is convenient to choose the representative with $⟨psi|psi⟩ = 1$.
  For a spinless particle in one dimension the state is represented by the wave function $psi(x) = ⟨x|psi⟩$.
]

The squared modulus $rho(x) = abs(psi(x))^2$ is interpreted as a probability density in *Measurement and Probability*; for the moment the postulate fixes the scale of the wave function and identifies proportional vectors.

#definition(name: "Normalised State")[
  A state vector $|psi⟩$ is *normalised* if $⟨psi|psi⟩ = 1$.
  In the coordinate representation the condition reads
  #eq[$
    integral_(-oo)^(oo) abs(psi(x))^2 dif x = 1.
  $] <eq:normalisation>
] <def:normalised-state>

For an unnormalised wave function the ratio of the weights of two regions, $integral_A abs(psi)^2 dif x$ and $integral_B abs(psi)^2 dif x$, is unaffected by multiplying $psi$ by a constant.
This relative-probability content is what makes the normalisation convention harmless: no physical prediction depends on which representative of the ray is chosen, and the overall phase of a normalised state carries no information.

#note(title: "Standard conditions on a wave function")[
  - *Single-valued.* A wave function assigns one complex number to each point; a multi-valued amplitude would make the probability density and the superposition of amplitudes ambiguous.
  - *Finite.* The amplitude must remain finite in the physical region, since a divergence would give an infinite probability density or an infinite norm.
  - *Continuous.* A jump in $psi$ would force a delta function in the second derivative and hence an infinite kinetic-energy density; discontinuities are excluded except at infinitely singular potentials.
  - *Square-integrable.* The norm integral @eq:normalisation must converge, so $psi$ belongs to $L^2(bb(R))$; non-normalisable solutions are scattering states and are handled by delta normalisation in *Bound and Scattering States*.
  The first derivative need not be continuous when the potential has a delta singularity; the matching condition is derived in *Boundary and Normalization Conditions* and applied in *The Delta-Function Potential*.
]

#example(name: "Normalising an exponential wave function")[
  The function $psi(x) = A e^(-abs(x)/a)$ with $a > 0$ is single-valued, finite and continuous on the whole real line.
  Its norm squared is
  $
    integral_(-oo)^(oo) abs(psi(x))^2 dif x = A^2 integral_(-oo)^(oo) e^(-2 abs(x)/a) dif x = A^2 a,
  $
  so @eq:normalisation fixes $A = 1/sqrt(a)$ up to an arbitrary phase.
  The first derivative jumps at $x = 0$; this is permitted because the state is the bound state of the attractive delta potential of *The Delta-Function Potential*, where the jump in $psi'$ is matched to the strength of the potential.
] <ex:exponential-normalisation>

== Observables as Hermitian Operators // 可观测量与厄米算符

Classical mechanics assigns to every observable a real function on phase space; quantum mechanics assigns to it a Hermitian operator on $cal(H)$ and reads the possible values from its spectrum.

#postulate(name: "Observable Postulate")[
  Every physical observable is represented by a Hermitian (self-adjoint) operator $hat(A)$ on the Hilbert space of the system; the possible results of an ideal measurement of the observable are the eigenvalues of $hat(A)$, including the generalized eigenvalues of a continuous spectrum.
]

The real spectrum of a Hermitian operator, established in #link(<thm:hermitian-spectrum>)[*Spectrum of a Hermitian Operator*], is what makes the postulate compatible with the fact that a measurement result is a real number.
The orthogonality of eigenvectors belonging to distinct eigenvalues is what makes the assignment of outcomes unambiguous.
The postulate does not say which operator belongs to which quantity; that assignment is made by the quantisation rules below, guided by the classical limit and checked by experiment.

The basic observables in three dimensions are the position, momentum and orbital angular momentum operators,
#eq[$
  hat(bold(r)) = bold(r), quad hat(bold(p)) = -"i" planck nabla, quad hat(bold(L)) = hat(bold(r)) times hat(bold(p)).
$] <eq:basic-operator-definitions>
In the coordinate representation the first two act as multiplication and differentiation, in agreement with @eq:coordinate-operators; the angular momentum components read
$
  hat(L)_x = hat(y) hat(p)_z - hat(z) hat(p)_y, quad hat(L)_y = hat(z) hat(p)_x - hat(x) hat(p)_z, quad hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x.
$
The components do not commute with each other; their commutation algebra is derived in *Angular Momentum Operators* and leads to the quantised angular momentum of *Eigenvalues and Spherical Harmonics*.

For a particle of mass $m$ in a real potential $V$, the Hamiltonian is
#eq[$
  hat(H) = (hat(bold(p)) dot hat(bold(p)))/(2 m) + V(bold(r)) = - (planck^2)/(2 m) nabla^2 + V(bold(r)),
$] <eq:hamiltonian-operator>
which in one dimension reduces to $- (planck^2)/(2 m) (dif^2)/(dif x^2) + V(x)$.
The potential term is a multiplication operator in the coordinate representation, so no ordering problem arises there; in the momentum representation it becomes a differential operator of the same kind as the kinetic term in the coordinate representation.

The rule of correspondence is to write a classical observable as a function of coordinates and momenta, replace the coordinates and momenta by the operators above, and Hermitise every product whose factors do not commute.

#caution(title: "Ordering of noncommuting operators")[
  A classical monomial such as $x p$ has no unique quantum image: $hat(x) hat(p)$ and $hat(p) hat(x)$ differ by $"i" planck$ and neither is Hermitian, while the symmetrised combination $(hat(x) hat(p) + hat(p) hat(x))/2$ is Hermitian.
  The replacement rule is therefore not a mechanical substitution; the operator is fixed by Hermiticity, by the correspondence with classical mechanics in the limit $planck -> 0$, and ultimately by experiment.
  Quadratic combinations such as $hat(p)^2$ and functions of $hat(x)$ alone raise no ordering issue.
]

#note(title: "Complete sets of commuting observables")[
  When an eigenvalue of $hat(A)$ is degenerate, one eigenvalue does not label the state uniquely; a maximal set of pairwise commuting Hermitian operators whose common eigenbasis is complete supplies the missing labels, as guaranteed by #link(<thm:commuting-observables>)[*Commuting Operators and Common Eigenbasis*].
  Angular momentum and spin provide the standard example in *Addition of Angular Momenta*, where the pair $hat(bold(L))^2$, $hat(L)_z$ and then $hat(bold(S))^2$, $hat(S)_z$ label the states.
]

== Measurement and Probability // 测量与概率

The state and observable postulates say what exists and what can be asked; the measurement postulate says how an answer is extracted from a state and an observable.

#postulate(name: "Measurement Postulate (Born Rule)")[
  Let $hat(A)$ be an observable with discrete eigenvalues $a$, let $hat(P)_a$ be the projector onto the eigenspace of $a$, and let the system be in a normalised state $|psi⟩$.
  The probability of obtaining the result $a$ in an ideal measurement is
  #eq[$
    P(a) = ⟨psi|hat(P)_a|psi⟩.
  $] <eq:born-rule>
  For a nondegenerate eigenvalue $a_n$ the projector is $|a_n⟩⟨a_n|$ and
  #eq[$
    P(a_n) = abs(⟨a_n|psi⟩)^2.
  $] <eq:born-nondegenerate>
  For a continuous spectrum the probability of obtaining a value in an interval $dif a$ is $abs(⟨a|psi⟩)^2 dif a$.
]

The coefficients $c_n = ⟨a_n|psi⟩$ of the expansion are called *probability amplitudes*; their squared moduli are probabilities, and their relative phases become observable only when amplitudes of different alternatives are combined, as in *The Superposition Principle*.
Because the projectors of a complete orthonormal basis sum to the identity, the probabilities of all outcomes sum to one, and the Born rule is compatible with the normalisation of the state.
The postulate describes an ideal measurement, one that disturbs the measured observable no further than the projection postulate below states; real apparatuses approximate this idealisation.

#definition(name: "Expectation Value and Variance")[
  For a normalised state $|psi⟩$ the *expectation value* of an observable $hat(A)$ is
  #eq[$
    ⟨hat(A)⟩ = ⟨psi|hat(A)|psi⟩ = sum_n a_n P(a_n),
  $] <eq:expectation-value>
  and its *variance* is
  #eq[$
    (Delta A)^2 = ⟨(hat(A) - ⟨hat(A)⟩)^2⟩ = ⟨hat(A)^2⟩ - ⟨hat(A)⟩^2.
  $] <eq:variance>
  The positive square root $Delta A$ is the *uncertainty* of $hat(A)$ in the state.
] <def:expectation-variance>

The expectation value is the mean of the outcomes of many independent measurements on identical preparations, not the result of a single measurement.
The variance measures the spread of those outcomes about the mean; it vanishes if and only if the state is an eigenstate of $hat(A)$, in which case every measurement returns the corresponding eigenvalue with certainty.
For a continuous spectrum the sums in @eq:expectation-value are replaced by integrals over the spectral parameter, with $P(a) dif a$ as the probability measure.

#proposition(name: "Expectation Value from the Born Rule")[
  For a normalised state and an observable with discrete spectrum, the probabilities of @eq:born-rule sum to one, and their first moment equals the expectation value @eq:expectation-value.
] <prop:expectation-born>

#proof(name: "of the expectation-value identity")[
  Insert the completeness relation $sum_a hat(P)_a = hat(1)$: $sum_a P(a) = ⟨psi|sum_a hat(P)_a|psi⟩ = ⟨psi|psi⟩ = 1$.
  Grouping the spectral decomposition @eq:spectral-decomposition by eigenvalues gives $hat(A) = sum_a a hat(P)_a$, hence
  $
    ⟨psi|hat(A)|psi⟩ = sum_a a ⟨psi|hat(P)_a|psi⟩ = sum_a a P(a).
  $
]

#postulate(name: "Projection Postulate")[
  If an ideal measurement of an observable $hat(A)$ yields the eigenvalue $a$, the state immediately after the measurement is the normalised projection onto the eigenspace of $a$,
  #eq[$
    |psi_"after"⟩ = (hat(P)_a |psi⟩)/(sqrt(⟨psi|hat(P)_a|psi⟩)),
  $] <eq:projection-collapse>
  and an immediate second measurement of the same observable yields $a$ with probability one.
]

The repeatability statement follows from $hat(P)_a^2 = hat(P)_a$: the projected state has $hat(P)_a|psi_"after"⟩ = |psi_"after"⟩$, so the probability of $a$ on repetition is one.
If the eigenvalue is degenerate, the projected state is only known to lie in the eigenspace; further measurements of a complete set of commuting observables are needed to select a basis vector inside it, as in *Observables as Hermitian Operators*.

#example(name: "Measurement of a two-level observable")[
  Return to the Hermitian matrix $hat(A)$ of *Spectral decomposition of a Hermitian matrix*, with eigenvalues $plus.minus 1$ and eigenstates $|e_+⟩$, $|e_-⟩$.
  The state $|psi⟩ = mat(delim: "(", 1; 0)$ expands as
  $
    |psi⟩ = 1/sqrt(2)(|e_+⟩ + |e_-⟩),
  $
  so @eq:born-rule gives $P(+1) = P(-1) = 1/2$.
  The expectation value is $⟨hat(A)⟩ = (+1)(1/2) + (-1)(1/2) = 0$, and $⟨hat(A)^2⟩ = 1$, so the variance @eq:variance is $Delta A = 1$.
  If the outcome $+1$ is recorded, @eq:projection-collapse leaves the state in $|e_+⟩$; an immediate repetition returns $+1$ with probability one.
] <ex:two-level-measurement>

#caution(title: "Collapse is an effective update rule")[
  The projection postulate describes the statistical update of the state conditioned on a recorded outcome; it is not a dynamical process added to the Schrödinger equation, and it does not specify a physical mechanism.
  The loss of interference when a which-path detector is present is accounted for by the entanglement of the system with the measuring apparatus, discussed in *Measurement, Decoherence and the Classical Limit*.
  Until then the rule is used operationally: one state before the outcome is known, one projected state after it.
]

Two observables can be measured together only when their operators commute; otherwise the order of the measurements matters.

#proposition(name: "Joint Measurement of Compatible Observables")[
  Let $hat(A)$ and $hat(B)$ be commuting observables with a common complete orthonormal eigenbasis ${|a, b⟩}$, where the labels include any degeneracy label chosen inside a joint eigenspace.
  For a normalised state $|psi⟩ = sum_(a, b) c_(a b) |a, b⟩$, the probability of the outcome labelled by $(a, b)$ is $abs(c_(a b))^2$, and it does not depend on whether $A$ is measured before $B$ or $B$ before $A$.
] <prop:compatible-joint>

#proof(name: "of the joint probability for compatible observables")[
  Since the two observables commute, their eigenspace projectors commute: $hat(P)_a hat(Q)_b = hat(Q)_b hat(P)_a$.
  Measuring $A$ first and then $B$ gives the joint probability $||hat(Q)_b hat(P)_a psi||^2$, while measuring $B$ first and then $A$ gives $||hat(P)_a hat(Q)_b psi||^2$; equality of the projectors makes the two expressions identical, and in the common eigenbasis both equal $abs(c_(a b))^2$.
]

For noncommuting observables no common eigenbasis exists, and the ordered probabilities $||hat(P)_b hat(P)_a psi||^2$ and $||hat(P)_a hat(P)_b psi||^2$ differ in general.
This is the algebraic content of the statement that the two observables are incompatible: there is no joint sharp preparation and the second measurement disturbs the first, as the canonical pair $[hat(x), hat(p)] = "i" planck$ illustrates.
Detailed examples of incompatible pairs, including spin components, are given in *Spin*.

== Time Evolution and the Schrödinger Equation // 时间演化与薛定谔方程

The postulates so far refer to a single instant; the dynamics of an isolated system is generated by the Hamiltonian.

#postulate(name: "Time Evolution Postulate")[
  The state vector of an isolated system evolves unitarily; for a time-independent Hamiltonian $hat(H)$,
  #eq[$
    |psi(t)⟩ = hat(U)(t, t_0)|psi(t_0)⟩, quad hat(U)(t, t_0) = e^(-"i" hat(H)(t - t_0) / planck).
  $] <eq:unitary-evolution>
  The generator $hat(H)$ is the Hamiltonian, whose eigenvalues are the possible energies of the system.
]

The operator $hat(U)(t, t_0)$ is the time evolution operator of *Functions of Operators and Commutators*, and its unitarity is the property of #link(<prop:time-evolution-properties>)[*Properties of the Time Evolution Operator*].
For a Hamiltonian that depends on time the exponential is replaced by a time-ordered exponential, which is needed in *Time-Dependent Perturbation Theory and Radiation*; in this chapter $hat(H)$ is time-independent.

#proposition(name: "The Schrödinger Equation")[
  Under @eq:unitary-evolution with time-independent $hat(H)$, a differentiable state satisfies
  #eq[$
    "i" planck (dif |psi(t)⟩)/(dif t) = hat(H)|psi(t)⟩.
  $] <eq:time-dependent-schrodinger>
] <prop:schrodinger-equation>

#proof(name: "of the Schrödinger equation")[
  Differentiating the exponential series @eq:exponential-series with $hat(T) = -"i" hat(H)(t - t_0)/planck$ term by term gives
  $
    "i" planck (dif hat(U))/(dif t) = "i" planck ((-"i" hat(H))/planck) hat(U) = hat(H) hat(U),
  $
  and applying both sides to $|psi(t_0)⟩$ yields @eq:time-dependent-schrodinger.
  Conversely, the linear differential equation @eq:time-dependent-schrodinger with initial condition $|psi(t_0)⟩$ has the unique solution @eq:unitary-evolution, so the differential and integral forms are equivalent.
]

#definition(name: "Stationary State")[
  An eigenstate of the Hamiltonian, $hat(H)|E⟩ = E|E⟩$, is called a *stationary state* with energy $E$.
] <def:stationary-state>

#proposition(name: "Time Dependence of an Energy Eigenstate")[
  An energy eigenstate evolves as
  #eq[$
    |psi_(E)(t)⟩ = e^(-"i" E (t - t_0) / planck) |E⟩,
  $] <eq:stationary-state-evolution>
  so every probability density and every expectation value of a time-independent observable is independent of time.
] <prop:stationary-properties>

#proof(name: "of the stationary-state properties")[
  In the exponential series applied to $|E⟩$, every $hat(H)^n$ acts as multiplication by $E^n$, so $hat(U)(t, t_0)|E⟩$ is the phase displayed in @eq:stationary-state-evolution.
  The phase has modulus one, hence $abs(⟨x|psi_(E)(t)⟩)^2 = abs(⟨x|E⟩)^2$ and $⟨psi_(E)(t)|hat(A)|psi_(E)(t)⟩ = ⟨E|hat(A)|E⟩$ for every time-independent $hat(A)$.
]

A general solution of @eq:time-dependent-schrodinger with time-independent $hat(H)$ is a superposition of stationary states,
#eq[$
  |psi(t)⟩ = sum_n c_n e^(-"i" E_n (t - t_0) / planck) |E_n⟩, quad c_n = ⟨E_n|psi(t_0)⟩.
$] <eq:energy-superposition>
The relative phases of different energy components advance at the Bohr frequencies $(E_m - E_n)/planck$; the frequency condition of *The Old Quantum Theory* reappears here as the oscillation frequency of interference between two energy eigenstates.
A single energy eigenstate has no such internal phase evolution, while a superposition generally has time-dependent probability distributions and expectation values.

#proposition(name: "Conservation of the Norm")[
  If $|psi(t)⟩$ solves @eq:time-dependent-schrodinger with a Hermitian Hamiltonian, then $d/(d t)⟨psi(t)|psi(t)⟩ = 0$.
] <prop:norm-conservation>

#proof(name: "of norm conservation")[
  Differentiating the norm and using @eq:time-dependent-schrodinger together with its adjoint gives
  $
    (dif)/(dif t)⟨psi|psi⟩ = (i/planck)⟨psi|hat(H)|psi⟩ - (i/planck)⟨psi|hat(H)|psi⟩ = 0,
  $
  since $⟨psi|hat(H)|psi⟩$ is real for Hermitian $hat(H)$.
]

#proposition(name: "Conserved Quantities")[
  Let $hat(A)$ be a time-independent Hermitian operator commuting with $hat(H)$. Then for every solution of @eq:time-dependent-schrodinger,
  $
    (dif)/(dif t)⟨hat(A)⟩ = (1)/(i planck)⟨[hat(A), hat(H)]⟩ = 0.
  $
] <prop:conservation>

#proof(name: "of conservation of expectation values")[
  Using @eq:time-dependent-schrodinger and its adjoint,
  $
    (dif)/(dif t)⟨hat(A)⟩ = (i/planck)⟨psi|hat(H) hat(A)|psi⟩ - (i/planck)⟨psi|hat(A) hat(H)|psi⟩ = (1)/(i planck)⟨[hat(A), hat(H)]⟩.
  $
  If $[hat(A), hat(H)] = 0$ the derivative vanishes.
]

The Hamiltonian commutes with itself, so energy is conserved for every isolated system; any operator commuting with $hat(H)$ has a conserved expectation value and, by the measurement rule, conserved probabilities for its outcomes.
The local form of probability conservation is the continuity equation for the probability density, derived in *Probability Current and Continuity*.

#example(name: "Oscillation of a two-level superposition")[
  Take the two-level Hamiltonian $hat(H) = hat(A)$ of *Spectral decomposition of a Hermitian matrix*, with eigenvalues $plus.minus 1$ and eigenstates $|e_+⟩$, $|e_-⟩$.
  The initial state $|e_1⟩ = (|e_+⟩ + |e_-⟩)/sqrt(2)$ evolves as
  $
    |psi(t)⟩ = 1/sqrt(2)(e^(-"i" t / planck)|e_+⟩ + e^("i" t / planck)|e_-⟩).
  $
  In the standard basis this is $|psi(t)⟩ = cos(t / planck)|e_1⟩ + sin(t / planck)|e_2⟩$, so the probability of finding the system in $|e_2⟩$ is $sin^2(t / planck)$.
  The oscillation frequency is the energy gap $2/planck$, in agreement with the Bohr frequency condition, while the expectation value of $hat(H)$ remains zero at all times.
] <ex:two-level-evolution>

== The Superposition Principle // 叠加原理

Linearity of $cal(H)$ has been used silently in every expansion so far; the superposition principle assigns that linearity physical content: if two states are possible, any linear combination is possible, and amplitudes add.

#postulate(name: "Superposition Postulate")[
  If $|psi_1⟩$ and $|psi_2⟩$ are possible states of a system, then every nonzero vector $alpha|psi_1⟩ + beta|psi_2⟩$ with $alpha, beta in bb(C)$, normalised if desired, is also a possible state.
  For time evolution and for the calculation of amplitudes, superpositions combine linearly: the amplitude of an alternative is the sum of the amplitudes of the ways leading to it.
]

In the coordinate representation, for a superposition $psi = c_1 psi_1 + c_2 psi_2$, the probability density contains a cross term,
#eq[$
  abs(psi(x))^2 = abs(c_1 psi_1(x))^2 + abs(c_2 psi_2(x))^2 + 2 Re(overline(c_1 psi_1(x)) c_2 psi_2(x)).
$] <eq:interference-density>
The last term is the interference term; it depends on the relative phase between the two amplitudes and is the reason a superposition is not a statistical mixture.
When the two components belong to orthogonal eigenspaces of the observable being measured, the cross terms vanish after projection and the Born probabilities are the sum of the squared moduli; interference then appears in another observable or in the spatial probability density.

#proposition(name: "Global and Relative Phase")[
  Multiplying an entire state by $e^("i" phi)$ with real $phi$ changes no probability and no expectation value.
  Multiplying one component of a superposition by a relative phase changes the interference term @eq:interference-density and, in general, changes the probabilities of observables that do not commute with the projector onto that component.
] <prop:phase>

#proof(name: "of the phase properties")[
  For a global phase, $e^("i" phi)$ cancels in $⟨psi|hat(A)|psi⟩$ and has modulus one in $abs(⟨a_n|psi⟩)^2$.
  For a relative phase write $psi = c_1 psi_1 + c_2 e^("i" phi) psi_2$; the cross term in @eq:interference-density is proportional to $e^("i" phi)$ and changes with $phi$, while the diagonal terms do not.
]

#example(name: "Electron double-slit superposition")[
  An electron reaching a screen through two slits is described before detection by the superposition
  $
    psi(x) = 1/sqrt(2)(psi_1(x) + psi_2(x)),
  $
  where $psi_1$ and $psi_2$ are the amplitudes for passage through one slit or the other.
  At a point $x$ the probability density is
  $
    abs(psi(x))^2 = 1/2 abs(psi_1(x))^2 + 1/2 abs(psi_2(x))^2 + Re(overline(psi_1(x)) psi_2(x)),
  $
  whose last term produces the fringes of *The de Broglie Hypothesis* and of *Young's Double Slit* in the optics notebook.
  If the path is recorded by orthogonal detector states $|d_1⟩$ and $|d_2⟩$, the cross term vanishes after tracing over the detector and the pattern reduces to the sum of the two single-slit profiles; this is the which-path loss of interference of *Complementarity*.
] <ex:double-slit-superposition>

#caution(title: "Superposition is not ignorance")[
  The cross term in @eq:interference-density is absent from a mixture of $psi_1$ and $psi_2$ with probabilities $abs(c_1)^2$ and $abs(c_2)^2$; a superposition is therefore not the statement that the system is "really" in one component and we do not know which.
  A measurement in a basis that distinguishes the components produces a single outcome with the Born probabilities and projects the state, so the superposition is not observed as a superposition of macroscopic apparatus readings.
  For macroscopically distinct components the relative phase leaks into the environment and the cross term becomes unobservable; the density-matrix description and the emergence of classical probabilities are given in *The Density Operator: Pure and Mixed States* and *Measurement, Decoherence and the Classical Limit*.
]

== The General Uncertainty Relation // 一般不确定关系

The inequality previewed in Chapter 3 is now proved from the measurement postulates; its content is the Cauchy–Schwarz inequality applied to the vectors obtained by acting with the deviations of two observables.

#theorem(name: "Robertson Inequality")[
  Let $hat(A)$ and $hat(B)$ be Hermitian operators and $|psi⟩$ a normalised state for which the expectation values and variances are finite.
  Then
  #eq[$
    Delta A dot Delta B >= 1/2 abs(⟨psi|[hat(A), hat(B)]|psi⟩).
  $] <eq:robertson>
] <thm:robertson>

#proof(name: "of the Robertson inequality")[
  Define $hat(A)_0 = hat(A) - ⟨hat(A)⟩ hat(1)$ and $hat(B)_0 = hat(B) - ⟨hat(B)⟩ hat(1)$, and set $|f⟩ = hat(A)_0|psi⟩$, $|g⟩ = hat(B)_0|psi⟩$.
  Then $(Delta A)^2 = ⟨f|f⟩$ and $(Delta B)^2 = ⟨g|g⟩$, and the Cauchy–Schwarz inequality gives
  $
    (Delta A)^2 (Delta B)^2 >= abs(⟨f|g⟩)^2.
  $
  The inner product is
  $
    ⟨f|g⟩ = ⟨psi|hat(A)_0 hat(B)_0|psi⟩ = 1/2 ⟨psi|{hat(A)_0, hat(B)_0}|psi⟩ + 1/2 ⟨psi|[hat(A), hat(B)]|psi⟩,
  $
  because the commutator of the shifted operators equals $[hat(A), hat(B)]$.
  The anticommutator is Hermitian, so its expectation value is real; the commutator is anti-Hermitian, so its expectation value is purely imaginary.
  Therefore
  $
    abs(⟨f|g⟩)^2 = 1/4 abs(⟨psi|{hat(A)_0, hat(B)_0}|psi⟩)^2 + 1/4 abs(⟨psi|[hat(A), hat(B)]|psi⟩)^2 >= 1/4 abs(⟨psi|[hat(A), hat(B)]|psi⟩)^2,
  $
  and taking square roots yields @eq:robertson.
]

Equality in @eq:robertson requires both saturation of Cauchy–Schwarz, $|g⟩ = c|f⟩$, and the vanishing of the real part of $⟨f|g⟩$, which forces $c$ to be purely imaginary.
The minimum-uncertainty states therefore satisfy
#eq[$
  (hat(B) - ⟨hat(B)⟩)|psi⟩ = "i" lambda (hat(A) - ⟨hat(A)⟩)|psi⟩, quad lambda in bb(R).
$] <eq:minimal-uncertainty-condition>

#example(name: "Minimum-uncertainty Gaussian packets")[
  For $hat(A) = hat(x)$ and $hat(B) = hat(p)$ the condition @eq:minimal-uncertainty-condition reads
  $
    -"i" planck psi'(x) - p_0 psi(x) = "i" lambda (x - x_0) psi(x),
  $
  with $x_0 = ⟨hat(x)⟩$, $p_0 = ⟨hat(p)⟩$ and $lambda in bb(R)$.
  Rearranging and integrating gives
  $
    psi(x) = A exp(i p_0 (x - x_0)/planck - (lambda)/(2 planck)(x - x_0)^2).
  $
  Normalisability requires $lambda > 0$; the result is the Gaussian packet of *The minimum-uncertainty Gaussian packet*, with $Delta x = sqrt(planck/(2 lambda))$ and $Delta p = sqrt(planck lambda/2)$, so that $Delta x dot Delta p = planck/2$.
  The equality states for position and momentum are therefore precisely the Gaussian wave packets of *Wave Packets and Dispersion*; their free evolution is followed in *The Free Particle and Wave Packets*.
] <ex:minimal-gaussian>

For the canonical commutator @eq:canonical-commutator the theorem reproduces $Delta x dot Delta p >= planck/2$, the uncertainty relation @eq:uncertainty of *The Heisenberg Uncertainty Relation*, and the Gaussian packets are the states that attain the bound.
Minimum-uncertainty states for other pairs solve @eq:minimal-uncertainty-condition; for the harmonic oscillator they are the coherent states of *Coherent States*.

#example(name: "Angular-momentum uncertainty")[
  The angular momentum components satisfy $[hat(L)_x, hat(L)_y] = "i" planck hat(L)_z$, as derived in *Angular Momentum Operators*.
  The inequality @eq:robertson then gives
  $
    Delta L_x dot Delta L_y >= (planck/2) abs(⟨hat(L)_z⟩).
  $
  For an eigenstate of $hat(L)_z$ with eigenvalue $m planck$, $m != 0$, the product of the uncertainties of $L_x$ and $L_y$ is at least $abs(m) planck^2/2$; the two transverse components cannot both be sharp, which is the quantitative content of the vector model of *Eigenvalues and Spherical Harmonics*.
] <ex:angular-uncertainty>

#caution(title: "The energy-time relation is not an operator uncertainty")[
  Time is a parameter in nonrelativistic quantum mechanics, not an observable represented by a self-adjoint operator; there is no commutator $[hat(t), hat(H)]$ from which @eq:robertson could produce a relation between an energy width and a time width.
  A self-adjoint operator conjugate to a Hamiltonian bounded below cannot exist (Pauli's theorem), so the familiar relation $Delta E dot Delta t approx planck$ cannot be a literal instance of the general uncertainty relation.
  It appears in two precise forms instead: the lifetime–width identity $Gamma tau = planck$ for exponentially decaying states, and the Mandelstam–Tamm inequality below for the rate at which an observable changes.
]

#proposition(name: "Mandelstam–Tamm Relation")[
  Let $hat(H)$ be a time-independent Hamiltonian, $hat(B)$ a time-independent observable, and $|psi(t)⟩$ a solution of @eq:time-dependent-schrodinger for which $Delta E$ and $Delta B$ are finite.
  When the rate of change of the mean value is nonzero, define
  $
    Delta t_B = (Delta B)/(abs((dif)/(dif t)⟨hat(B)⟩)).
  $
  Then
  #eq[$
    Delta E dot Delta t_B >= planck/2.
  $] <eq:mandelstam-tamm>
] <prop:mandelstam-tamm>

#proof(name: "of the Mandelstam–Tamm relation")[
  Applying @eq:robertson to $hat(H)$ and $hat(B)$ gives
  $
    Delta E dot Delta B >= 1/2 abs(⟨[hat(H), hat(B)]⟩).
  $
  From @eq:time-dependent-schrodinger and its adjoint, for a time-independent observable,
  $
    (dif)/(dif t)⟨hat(B)⟩ = (i/planck)⟨[hat(H), hat(B)]⟩,
  $
  so $abs(⟨[hat(H), hat(B)]⟩) = planck abs((dif)/(dif t)⟨hat(B)⟩)$.
  Substituting this identity into the inequality and dividing by the rate gives @eq:mandelstam-tamm.
]

The Mandelstam–Tamm time is not a property of the state alone: it is the time scale on which a chosen observable changes by one standard deviation, so different observables in the same state give different $Delta t_B$.
The exact lifetime–width relation for an unstable state follows from the survival amplitude and is derived in *Time-Dependent Perturbation Theory and Radiation*; resonances are discussed in *Scattering Theory*.

#part("Exactly Solvable Systems") // 精确可解系统

= The Schrödinger Equation and Stationary States <ch:schrodinger-stationary> // 薛定谔方程与定态

Chapter 4 derived the time-dependent Schrödinger equation from the postulate of unitary evolution; the equation is general, while most calculable problems are stationary.
When the Hamiltonian is independent of time, separation of variables reduces the dynamics to an eigenvalue problem in space alone, and the quantisation of energy becomes a consequence of boundary conditions rather than an extra assumption.
This chapter develops that reduction, together with the tools needed to use it: the probability current, the matching conditions at a discontinuity of the potential, the free-particle spectrum, and the classical limit of expectation values.

The route is five sections.
*The Time-Independent Schrödinger Equation* motivates the equation from plane waves, separates the time variable and states the one-dimensional solving procedure.
*Probability Current and Continuity* records local probability conservation and the vanishing current of a stationary state; *Boundary and Normalization Conditions* states how solutions are matched and how bound states are distinguished from scattering states.
*The Free Particle and Wave Packets* solves the simplest potential and follows the exact spreading of a Gaussian packet; *The Classical Limit: Ehrenfest Theorem* connects expectation values to Newton's equations.

Throughout, the potential is real and the state is a function of one coordinate unless a three-dimensional expression is displayed; the general operator form of the Hamiltonian is that of @eq:hamiltonian-operator.

== The Time-Independent Schrödinger Equation // 定态薛定谔方程

The plane wave of *The de Broglie Hypothesis* already contains the time dependence of a free particle; using it as a guide shows where the spatial eigenvalue equation comes from.

For a free particle the plane wave $psi(x, t) = A e^("i"(k x - omega t))$ with the dispersion relation @eq:matter-dispersion satisfies
#eq[$
  "i" planck (dif)/(dif t) e^("i"(k x - omega t)) = planck omega e^("i"(k x - omega t)) = (planck^2 k^2)/(2 m) e^("i"(k x - omega t)) = - (planck^2)/(2 m) (dif^2)/(dif x^2) e^("i"(k x - omega t)).
$] <eq:plane-wave-equation>
Adding a potential and replacing the energy and momentum of the classical relation $E = p^2/(2 m) + V(x)$ by the operators $E -> "i" planck (dif)/(dif t)$ and $p -> -"i" planck (dif)/(dif x)$ produces the coordinate form of the Schrödinger equation,
#eq[$
  "i" planck (dif psi)/(dif t) = - (planck^2)/(2 m) (dif^2 psi)/(dif x^2) + V(x) psi.
$] <eq:tdse-1d>
The construction is heuristic and shows why the Hamiltonian of @eq:hamiltonian-operator plays the role of the generator; the equation itself is the postulate @eq:time-dependent-schrodinger of Chapter 4, here written in the coordinate representation of @eq:coordinate-operators.

Assume now that $V$ depends on $x$ alone.
A separated solution $psi(x, t) = φ(x) f(t)$ substituted into @eq:tdse-1d and divided by $φ f$ gives
$
  "i" planck (1/f) (dif f)/(dif t) = (- (planck^2)/(2 m) (dif^2 φ)/(dif x^2) + V(x) φ)/(φ).
$
The left-hand side depends only on $t$ and the right-hand side only on $x$, so both must equal a constant $E$ with the dimensions of energy.
The time equation integrates to $f(t) = e^(-"i" E t \/ planck)$, and the spatial equation is the time-independent Schrödinger equation,
#eq[$
  - (planck^2)/(2 m) (dif^2 φ)/(dif x^2) + V(x) φ = E φ.
$] <eq:time-independent-schrodinger>
In operator form this is $hat(H) φ = E φ$, the eigenvalue equation of the Hamiltonian on the spatial part of the state.

#proposition(name: "Separation of Variables")[
  For a time-independent potential $V(x)$, every separated solution of @eq:tdse-1d has the form $psi_(E)(x,t) = φ_(E)(x) e^(-"i" E t \/ planck)$, where $φ_E$ and $E$ solve @eq:time-independent-schrodinger.
  Conversely, every normalisable solution of @eq:tdse-1d is a superposition of such stationary solutions with coefficients given by @eq:energy-superposition.
] <prop:separation>

#proof(name: "of the separation statement")[
  The direct implication is the calculation above.
  For the converse, the self-adjoint Hamiltonian admits a complete orthonormal family of eigenfunctions (or a continuous analogue) by the spectral theorem of *Eigenvalue Problems and Spectral Decomposition*; expanding the initial state in that basis and applying @eq:unitary-evolution term by term gives @eq:energy-superposition.
]

#definition(name: "Energy Eigenvalue Problem")[
  For a time-independent Hamiltonian, the *energy eigenvalue problem* is to find the numbers $E$ and nonzero functions $φ_E$ satisfying @eq:time-independent-schrodinger subject to the boundary conditions imposed by the potential.
  The number $E$ is an *energy eigenvalue*, the function $φ_E$ is an *energy eigenfunction*, and the set of all energy eigenvalues is the *energy spectrum*.
] <def:energy-eigenproblem>

Because the Hamiltonian is Hermitian, the energy eigenvalues are real; the orthogonality of eigenfunctions belonging to distinct energies follows from #link(<thm:hermitian-spectrum>)[*Spectrum of a Hermitian Operator*].
The eigenvalue problem is a boundary-value problem: a general solution of the second-order equation contains two free constants per region, and the conditions at boundaries and at infinity restrict the acceptable values of $E$.
In a finite region with confining walls this restriction leaves a discrete set of energies; on an unbounded region it leaves a continuous range, as the contrast between *Bound and Scattering States* makes precise.

#note(title: "A one-dimensional solving procedure")[
  + *Divide into regions.* Split the line at discontinuities of $V$ and at the turning points where $E = V(x)$; in each piece the sign of $E - V$ decides whether the general solution oscillates or is exponential.
  + *General solution in each region.* For constant $V$ the solutions are $e^(plus.minus "i" k x)$ with $k = sqrt(2 m (E - V))/planck$ when $E > V$, and $e^(plus.minus kappa x)$ with $kappa = sqrt(2 m (V - E))/planck$ when $E < V$.
  + *Boundary conditions.* Require finiteness and square-integrability at infinity for bound states, or the incoming/outgoing wave structure of scattering states.
  + *Matching.* Impose the continuity lines of *Boundary and Normalization Conditions* at each finite discontinuity; the resulting homogeneous linear system has a nonzero solution only for special values of $E$.
  + *Quantisation and normalisation.* Solve the determinantal condition for the allowed $E$, then fix the overall constant of each eigenfunction by @eq:normalisation.
]

The procedure is carried out for the square well, the step, the barrier and the delta potential in *One-Dimensional Potentials*, and for the oscillator and the Coulomb problem in *The Harmonic Oscillator* and *The Hydrogen Atom*.

== Probability Current and Continuity // 概率流与连续性方程

The Born rule gives $rho = abs(psi)^2$ as a probability density at one instant; the Schrödinger equation determines how this density moves.

#definition(name: "Probability Density and Current")[
  For a normalised wave function $psi(x, t)$ the *probability density* is
  #eq[$ rho(x, t) = abs(psi(x, t))^2, $] <eq:probability-density>
  and the *probability current density* is
  #eq[$
    j(x,t) = (planck)/(2 m "i")(overline(psi) (dif psi)/(dif x) - psi (dif overline(psi))/(dif x)) = (planck)/(m) Im(overline(psi) (dif psi)/(dif x)).
  $] <eq:probability-current>
  In three dimensions the current is the vector $bold(j) = (planck)/(2 m "i")(overline(psi) nabla psi - psi nabla overline(psi))$.
] <def:probability-current>

#proposition(name: "Continuity Equation")[
  If $psi(x, t)$ solves @eq:tdse-1d with a real potential $V(x)$, then the density and current of @eq:probability-current satisfy
  #eq[$
    (dif rho)/(dif t) + (dif j)/(dif x) = 0.
  $] <eq:continuity>
] <prop:continuity>

#proof(name: "of the continuity equation")[
  From @eq:tdse-1d and its complex conjugate, with real $V$,
  $
    (dif rho)/(dif t) = overline(psi) (dif psi)/(dif t) + psi (dif overline(psi))/(dif t) = ("i" planck)/(2 m)(overline(psi) (dif^2 psi)/(dif x^2) - psi (dif^2 overline(psi))/(dif x^2)).
  $
  The right-hand side is the negative $x$-derivative of the current @eq:probability-current, which is @eq:continuity.
]

Integrated over an interval, @eq:continuity reads $(dif)/(dif t) integral_a^b rho dif x = j(a,t) - j(b,t)$: probability leaves a region only through its boundaries.
For a normalisable state $j$ vanishes at infinity, so the total probability is conserved, in agreement with #link(<prop:norm-conservation>)[*Conservation of the Norm*].

In three dimensions the same argument with the divergence theorem gives the local conservation law $(dif rho)/(dif t) + nabla dot bold(j) = 0$.

#proposition(name: "Current of a Stationary State")[
  For a stationary state $psi_(E)(x,t) = φ_(E)(x) e^(-"i" E t \/ planck)$ the density $rho = abs(φ_E)^2$ and the current $j$ are independent of time.
  If $φ_E$ is real up to a constant phase, then $j = 0$.
] <prop:stationary-current>

#proof(name: "of the stationary-state current")[
  The time-dependent phase cancels between $psi$ and $overline(psi)$ in both @eq:probability-density and @eq:probability-current, leaving $rho = abs(φ_E)^2$ and $j = (planck/m) Im(overline(φ_E) φ_E')$, neither of which depends on $t$.
  If $φ_E = e^("i" alpha) abs(φ_E)$ with constant real $alpha$, then $overline(φ_E) φ_E' = abs(φ_E)(abs(φ_E))'$ is real, so its imaginary part and hence $j$ vanish.
]

In one dimension a nondegenerate bound state can always be chosen real, so it carries no probability current; it is a standing wave, a superposition of equal-amplitude waves travelling in opposite directions with cancelling currents.
A degenerate combination of stationary states can carry a nonzero current, as the free particle plane wave below shows.

#example(name: "Current of a plane wave")[
  For $psi(x, t) = A e^("i"(k x - omega t))$ the density is $rho = abs(A)^2$ and @eq:probability-current gives
  $
    j = (planck)/(m) abs(A)^2 k = (p)/(m) abs(A)^2 = v abs(A)^2,
  $
  the current of a uniform stream of particles with density $abs(A)^2$ moving at velocity $v = planck k/m$.
  A real standing wave $A cos(k x) e^(-"i" omega t)$ is a superposition of the plane waves $plus.minus k$ with equal amplitudes; their currents cancel and $j = 0$.
] <ex:plane-wave-current>

== Boundary and Normalization Conditions // 边界条件与归一化

A solution of the second-order equation @eq:time-independent-schrodinger is determined in each region by two constants; the standard conditions of *The State Postulate* and the continuity of the physical state reduce them to an eigenvalue problem.

#proposition(name: "Matching at a Finite Discontinuity")[
  Let $V(x)$ be bounded and have only a finite jump at $x_0$.
  An energy eigenfunction of @eq:time-independent-schrodinger and its first derivative are continuous at $x_0$,
  #eq[$
    φ(x_0^+) = φ(x_0^-), quad φ'(x_0^+) = φ'(x_0^-).
  $] <eq:matching-finite>
] <prop:matching-finite>

#proof(name: "of the matching conditions")[
  Integrate @eq:time-independent-schrodinger over the interval $[x_0 - epsilon, x_0 + epsilon]$:
  $
    - (planck^2)/(2 m) (φ'(x_0 + epsilon) - φ'(x_0 - epsilon)) + integral_(x_0 - epsilon)^(x_0 + epsilon) (V(x) - E) φ(x) dif x = 0.
  $
  Since $V$ is bounded near $x_0$ and $φ$ is continuous, the integral is of order $epsilon$ and tends to zero; hence $φ'$ has no jump at $x_0$.
  Continuity of $φ$ itself is one of the standard conditions of *The State Postulate*: a jump would produce a delta function in $φ''$ that a bounded potential cannot balance.
]

At an infinite wall the potential no longer satisfies the boundedness hypothesis: if $V = +oo$ for $x > 0$, normalisability forces $φ(0) = 0$, while $φ'$ may jump.
This Dirichlet condition is the boundary condition used for the infinite square well of *The Infinite Square Well*.

A potential that is itself a delta function requires integrating the singularity explicitly.

#proposition(name: "Derivative Jump at a Delta Potential")[
  For $V(x) = g delta(x - x_0)$ and a wave function bounded and continuous at $x_0$, the derivative has the jump
  #eq[$
    φ'(x_0^+) - φ'(x_0^-) = (2 m g)/(planck^2) φ(x_0).
  $] <eq:delta-jump>
] <prop:delta-jump>

#proof(name: "of the delta-potential jump condition")[
  Integrating @eq:time-independent-schrodinger from $x_0 - epsilon$ to $x_0 + epsilon$, the bounded parts of $V$ and the energy term contribute $O(epsilon)$ and vanish, while the delta contributes $g φ(x_0)$.
  The result is
  $
    - (planck^2)/(2 m)(φ'(x_0^+) - φ'(x_0^-)) + g φ(x_0) = 0,
  $
  which is @eq:delta-jump.
]

The wave function remains continuous at $x_0$; only its slope jumps, and the sign of the jump follows the sign of $g$: a repulsive delta raises the slope, an attractive delta lowers it.
The bound state and the scattering amplitudes of this potential are computed in *The Delta-Function Potential*.

#definition(name: "Bound and Scattering States")[
  Let $V_+ = lim_(x -> oo) V(x)$ and $V_- = lim_(x -> -oo) V(x)$ be the asymptotic values of the potential.
  - A *bound state* has energy below both asymptotic thresholds, $E < V_+$ and $E < V_-$; its wave function decays in the classically forbidden regions at both ends and is normalisable, and bound-state energies form a discrete set.
  - A *scattering state* has energy above at least one asymptotic threshold; its wave function oscillates at one or both ends and cannot be normalised, and scattering energies form a continuous range with the delta normalisation of *The Free Particle and Wave Packets*.
] <def:bound-scattering>

#note(title: "Recognising bound and scattering states")[
  - *Normalisability.* A bound state has finite norm and decays at both ends; a scattering state fails @eq:normalisation and is delta-normalised.
  - *Classical regions.* A bound state has a finite classically allowed interval where $E > V$ and classically forbidden tails where $E < V$; a scattering state has an unbounded classically allowed region on at least one side.
  - *Spectrum.* Bound-state energies are discrete; scattering energies form a continuum; a potential may support both kinds, as the finite square well of *The Finite Square Well* does.
  - *Conditions at infinity.* For a bound state require $φ -> 0$ as $abs(x) -> oo$; for a scattering state prescribe incoming and outgoing wave amplitudes, whose ratios are the reflection and transmission data of *Potential Step, Barrier and Tunneling*.
]

== The Free Particle and Wave Packets // 自由粒子与波包

The free particle is the simplest potential and the one whose spectrum is entirely continuous; it also displays the exact spreading that was estimated in Chapter 2.

For $V = 0$ the time-independent equation @eq:time-independent-schrodinger reads
$
  - (planck^2)/(2 m) (dif^2 φ)/(dif x^2) = E φ.
$
For $E > 0$ the solutions are $e^(plus.minus "i" k x)$ with $E = (planck^2 k^2)/(2 m)$; for $E < 0$ the solutions are real exponentials that grow at one end, so no normalisable solution exists.
Each $E > 0$ is doubly degenerate, the two independent solutions carrying momentum $plus.minus planck k$.

The momentum eigenfunctions are delta-normalised rather than normalised; with the convention of *Representations and Basis Transformations*,
#eq[$
  ⟨k|k'⟩ = delta(k - k'), quad ⟨x|k⟩ = 1/sqrt(2 pi) e^("i" k x),
$] <eq:free-k-normalization>
so the k-ket and the momentum ket $|p⟩$ of @eq:position-momentum-overlap are related by $|k⟩ = sqrt(planck) |p⟩$ when $p = planck k$.
The time-dependent plane wave of momentum $planck k$ is therefore
#eq[$
  psi_(k)(x,t) = 1/sqrt(2 pi) e^("i"(k x - omega_k t)), quad omega_k = (planck k^2)/(2 m).
$] <eq:free-plane-wave>

A general normalisable free state is a superposition of plane waves with a continuous spectrum,
#eq[$
  psi(x, t) = 1/sqrt(2 pi) integral_(-oo)^(oo) tilde(psi)(k) e^("i"(k x - omega_k t)) dif k, quad tilde(psi)(k) = ⟨k|psi⟩.
$] <eq:free-wave-packet>
Comparing with @eq:wave-packet of Chapter 2, the spectral amplitude $A(k)$ of that section is $sqrt(2 pi)$ times $tilde(psi)(k)$; the physics is the same, only the normalisation convention differs.

The time dependence of a packet is fixed by the quadratic dispersion relation $omega_k = planck k^2/(2m)$: the phase of each component advances at a different rate, so the packet translates and deforms.

#proposition(name: "Free Evolution of a Gaussian Wave Packet")[
  Take the normalised Gaussian packet with initial width $sigma_0$ and mean momentum $planck k_0$,
  $
    psi(x, 0) = (pi sigma_0^2)^(-1/4) e^(-x^2/(2 sigma_0^2)) e^("i" k_0 x), quad tilde(psi)(k,0) = ((sigma_0^2)/pi)^(1/4) e^(-(sigma_0^2 (k - k_0)^2)/2).
  $
  Under the free Schrödinger equation it evolves as
  #eq[$
    psi(x, t) = (pi sigma_0^2)^(-1/4) (1 + "i" t/tau)^(-1/2) exp(i k_0 x - "i" (planck k_0^2)/(2 m) t - ((x - v_g t)^2)/(2 sigma_0^2 (1 + "i" t/tau))),
  $] <eq:gaussian-evolution>
  where $tau = m sigma_0^2/planck$ and $v_g = planck k_0/m$.
  The probability density is
  #eq[$
    abs(psi(x, t))^2 = (1)/(sqrt(pi) sigma_0 sqrt(1 + (t/tau)^2)) exp(- ((x - v_g t)^2)/(sigma_0^2 (1 + (t/tau)^2))).
  $] <eq:gaussian-density>
] <prop:gaussian-evolution>

#proof(name: "of the Gaussian packet evolution")[
  Substitute $tilde(psi)(k,0)$ into @eq:free-wave-packet, change variable to $q = k - k_0$, and complete the square in the exponent; the Gaussian integral of *The Fourier Transform on $L^1$* leaves a prefactor and a remaining quadratic with complex coefficient.
  The result is @eq:gaussian-evolution, whose modulus squared gives @eq:gaussian-density.
  Expanding the second moment of @eq:gaussian-density about its mean gives
  $
    (Delta x)^2(t) = (sigma_0^2)/(2)(1 + (t/tau)^2),
  $
  while the momentum spread $Delta p = planck/(sqrt(2) sigma_0)$ is constant in time.
]

The centre of the packet moves with the group velocity $v_g = planck k_0/m$, the value found in *Wave Packets and Dispersion*, and the density keeps the Gaussian shape with the time-dependent width
#eq[$
  sigma(t) = sigma_0 sqrt(1 + (t/tau)^2), quad Delta x(t) = (sigma_0)/(sqrt(2)) sqrt(1 + (t/tau)^2).
$] <eq:gaussian-width>
The numerical spreading estimates of *The Heisenberg Uncertainty Relation* are the same $tau = m sigma_0^2/planck$; the exact formula replaces the order-of-magnitude argument and shows that the width grows linearly at late times, $Delta x approx (planck t)/(m sigma_0)$.
The envelope broadening at three times is drawn in @fig:wave-packet-dispersion.

#note(title: "Coherence length")[
  The wavenumber spread $Delta k = 1/(sqrt(2) sigma_0)$ is preserved by free evolution, because the weight $abs(tilde(psi)(k))^2$ of each momentum component does not change.
  The associated *coherence length* is the reciprocal scale $l_"coh" approx 1/(Delta k) = sqrt(2) sigma_0$, of order the initial envelope width; it is the distance over which the phase of the packet remains correlated and interference with a delayed copy is still visible.
  Optical coherence obeys the same reciprocal relation in *Coherence of Real Sources* of the optics notebook; a packet narrow in space has a short coherence length and a broad momentum spectrum, while a sharply peaked momentum distribution gives a long coherence length.
]

== The Classical Limit: Ehrenfest Theorem // 经典极限：埃伦费斯特定理

The free Gaussian packet already shows that a quantum wave packet moves like a classical particle at the level of its centre while spreading at the level of its width; Ehrenfest's theorem makes the first statement precise for a general potential.

#theorem(name: "Ehrenfest Theorem")[
  Let $hat(H) = hat(p)^2/(2 m) + V(hat(x))$ be the Hamiltonian of a particle in a smooth real potential $V$, and let $|psi(t)⟩$ solve @eq:time-dependent-schrodinger with the expectation values finite.
  Then
  #eq[$
    (dif)/(dif t)⟨hat(x)⟩ = (⟨hat(p)⟩)/(m), quad (dif)/(dif t)⟨hat(p)⟩ = -⟨V'(hat(x))⟩.
  $] <eq:ehrenfest>
] <thm:ehrenfest>

#proof(name: "of the Ehrenfest theorem")[
  For any time-independent observable $hat(A)$, the derivative formula derived in *Conserved Quantities* gives
  $
    (dif)/(dif t)⟨hat(A)⟩ = (1)/(i planck)⟨[hat(A), hat(H)]⟩.
  $
  For $hat(A) = hat(x)$ the canonical commutator @eq:canonical-commutator gives $[hat(x), hat(H)] = [hat(x), hat(p)^2/(2 m)] = "i" planck hat(p)/m$.
  For $hat(A) = hat(p)$ the commutator with the potential is $[hat(p), V(hat(x))] = -"i" planck V'(hat(x))$, as follows by letting $hat(p)$ act on the product $V(x) psi(x)$.
  Substituting the two commutators gives @eq:ehrenfest.
]

The first equation says that the mean position moves with the mean momentum divided by the mass; the second says that the mean momentum changes at the rate of the mean force.
If the potential varies slowly over the width of the packet, then $⟨V'(hat(x))⟩$ is well approximated by $V'(⟨hat(x)⟩)$, and the two equations become Newton's equations for the centre of the packet.

#proposition(name: "Quantitative Correspondence Principle")[
  Let $x_0 = ⟨hat(x)⟩$ and let $sigma_x^2 = ⟨(hat(x) - x_0)^2⟩$ be the position variance in a state with finite moments.
  For a potential with continuous third derivative,
  #eq[$
    ⟨V'(hat(x))⟩ = V'(x_0) + (1/2) V'''(x_0) sigma_x^2 + O(sigma_x^3).
  $] <eq:correspondence-expansion>
  Hence the mean equations @eq:ehrenfest reduce to the Newton equations for $x_0$ up to a correction of order $sigma_x^2 V'''(x_0)$, which is negligible when the packet is narrow compared with the scale over which the force varies.
] <prop:correspondence-quantitative>

#proof(name: "of the correspondence expansion")[
  Expand $V'(x)$ in a Taylor series about $x_0$:
  $
    V'(x) = V'(x_0) + V''(x_0)(x - x_0) + (1/2) V'''(x_0)(x - x_0)^2 + dots.c.
  $
  Taking expectations, the linear term vanishes because $⟨x - x_0⟩ = 0$, and the quadratic term gives $(1/2)V'''(x_0) sigma_x^2$, which is @eq:correspondence-expansion.
]

For a quadratic potential $V(x) = (1/2) m omega^2 x^2$ one has $V'''(x) = 0$, so the expansion is exact and the mean values obey @eq:ehrenfest with $V'(x) = m omega^2 x$ and no correction: the centre oscillates at the classical frequency $omega$.
#example(name: "Mean motion in a harmonic potential")[
  For $V(x) = (1/2) m omega^2 x^2$ the Ehrenfest equations are
  $
    (dif^2)/(dif t^2)⟨hat(x)⟩ = - omega^2 ⟨hat(x)⟩,
  $
  whose general solution is $⟨hat(x)⟩(t) = x_0 cos(omega t) + (⟨hat(p)⟩_0/(m omega)) sin(omega t)$.
  The centre follows the classical oscillation exactly for every state, while the width of the packet still spreads and contracts; the full stationary solutions are constructed in *The Harmonic Oscillator*.
] <ex:ehrenfest-oscillator>

#caution(title: "What the Ehrenfest theorem does not say")[
  The theorem concerns expectation values, not individual trajectories; an individual particle is not at $⟨hat(x)⟩$ and the wave packet need not remain narrow.
  The spreading of the free Gaussian packet in *The Free Particle and Wave Packets* shows that a state initially narrow in position becomes wide, after which $⟨V'(hat(x))⟩$ no longer samples the force at a single point.
  The classical limit therefore requires both a narrow packet and a smooth potential, or equivalently $planck -> 0$ with the action of the motion large compared with $planck$; the small parameter is the ratio of the de Broglie wavelength to the scale of variation of the potential, which is the regime of *The WKB Approximation*.
]

The correspondence principle of *The Old Quantum Theory* is the same statement in the language of spectra: for large quantum numbers the spacing of levels becomes small compared with the energies, and the Bohr frequency of a transition approaches the classical frequency of the corresponding motion.

= One-Dimensional Potentials <ch:one-dimensional-potentials> // 一维势场

Chapter 5 reduced the dynamics of a particle in a time-independent potential to the eigenvalue problem @eq:time-independent-schrodinger and supplied the matching conditions at discontinuities.
This chapter solves the standard one-dimensional potentials for which that procedure can be carried through exactly.
Each example isolates one feature of quantum mechanics: confinement produces a discrete spectrum, a finite well adds evanescent tails and a finite number of bound states, a step or barrier converts the problem into reflection and transmission, and an attractive delta potential shows how a point interaction supports a single bound state.

The route is six sections.
*The Infinite Square Well* solves the infinitely deep well and exhibits quantisation, nodes, parity and completeness.
*The Finite Square Well* replaces the infinite walls by a finite depth and derives the transcendental equations for bound states and their disappearance above a threshold.
*Potential Step, Barrier and Tunneling* introduces the scattering coefficients and the exponential suppression of transmission through a classically forbidden barrier.
*Tunneling Phenomena and Applications* connects that exponential to the scanning tunneling microscope, alpha decay, the tunnel diode and nuclear fusion.
*The Delta-Function Potential* treats a point interaction by the derivative jump of *Boundary and Normalization Conditions*; *Bound and Scattering States* compares the two spectral types and introduces the one-dimensional scattering matrix.

All potentials are real and time-independent, so the stationary states obey @eq:stationary-state-evolution and the energy eigenfunctions are denoted by $φ_(E)(x)$, with the superscripts $"in"$ and $"out"$ reserved for asymptotic amplitudes in the scattering sections.

== The Infinite Square Well // 一维无限深方势阱

The infinite square well is the simplest confining potential: a particle is free inside an interval of length $L$ and forbidden to leave it.
The potential is
$
  V(x) = cases(
    0 & "for" 0 < x < L,
    +oo & "otherwise"
  )
$
At the infinite walls the matching condition of #link(<prop:matching-finite>)[*Matching at a Finite Discontinuity*] degenerates into the Dirichlet condition of *Boundary and Normalization Conditions*: the wave function must vanish at the walls, $φ(0) = φ(L) = 0$, while its derivative need not be continuous there.

#proposition(name: "Spectrum of the Infinite Square Well")[
  Inside $(0, L)$ the energy $E > 0$ defines the wave number $k = sqrt(2 m E)/planck$.
  The allowed energies and normalised energy eigenfunctions are
  #eq[$
    E_n = (n^2 pi^2 planck^2)/(2 m L^2), quad n = 1, 2, 3, dots.c,
  $] <eq:isw-energies>
  #eq[$
    φ_(n)(x) = sqrt(2/L) sin((n pi x)/L), quad 0 < x < L,
  $] <eq:isw-eigenfunctions>
  extended by zero outside the well.
  Each level is nondegenerate and $φ_n$ has $n - 1$ nodes in $(0, L)$.
] <prop:isw-spectrum>

#proof(name: "of the infinite-square-well spectrum")[
  With $V = 0$ inside the well, @eq:time-independent-schrodinger reads $φ'' + k^2 φ = 0$, with general solution $A sin(k x) + B cos(k x)$.
  The condition $φ(0) = 0$ forces $B = 0$, and $φ(L) = 0$ then requires $A sin(k L) = 0$.
  A nontrivial solution needs $A != 0$, hence $k L = n pi$ with an integer $n$.
  The value $n = 0$ gives the zero function, and negative $n$ reproduces the same function up to sign, so $n = 1, 2, 3, dots.c$.
  Substituting $k_n = n pi/L$ into $E = planck^2 k^2/(2 m)$ gives @eq:isw-energies.
  For a fixed $n$ the solution is unique up to a constant, which fixes the nondegeneracy.
  Normalisation gives
  $
    abs(A)^2 integral_0^L sin^2((n pi x)/L) dif x = abs(A)^2 (L/2) = 1,
  $
  and choosing the phase of $A$ real and positive yields @eq:isw-eigenfunctions.
  The zeros of $sin(n pi x/L)$ inside $(0,L)$ occur at $x = m L/n$ with $m = 1, dots, n - 1$, which are the $n - 1$ nodes.
]

The energy spectrum grows quadratically with $n$, and the spacing between neighbouring levels,
$
  E_(n+1) - E_n = (2 n + 1) (pi^2 planck^2)/(2 m L^2) = (2 n + 1) E_1,
$
grows linearly with $n$, while the relative spacing $(E_(n+1) - E_n)/E_n approx 2/n$ tends to zero as $n -> oo$.
This decreasing relative spacing is the spectral form of the correspondence principle of *The Old Quantum Theory*.

The lowest energy is nonzero:
#eq[$
  E_1 = (pi^2 planck^2)/(2 m L^2) > 0.
$] <eq:isw-zero-point>
This is the *zero-point energy* of the well.
It cannot vanish because $E = 0$ would force $k = 0$, hence $φ = 0$ inside the well, which is not normalisable.
Physically, confinement in an interval of width $L$ limits the position spread and, through the uncertainty relation @eq:uncertainty, requires a momentum spread of order $planck/L$; the kinetic energy $p^2/(2m)$ is therefore bounded away from zero, and @eq:isw-zero-point is its exact minimum.
For an electron in a well of width $L = 1 upright("nm")$, $E_1 approx 0.38 upright("eV")$, while for a macroscopic well the spacing is far too small to be observed.

The parity of the eigenfunctions is a consequence of the symmetry of the well about its midpoint.
With the shifted coordinate $y = x - L/2$, the potential is even, and
$
  φ_(n)(L/2 + y) = (-1)^(n+1) φ_(n)(L/2 - y).
$
Thus the ground state $n = 1$ is even about the centre and has no node, the first excited state $n = 2$ is odd with one node at the centre, and parity alternates with $n$.
This is the one-dimensional instance of the general rule that every nondegenerate bound state of an even potential has definite parity and that the ground state is nodeless and even.

#proposition(name: "Orthonormality and Completeness of the Square-Well Basis")[
  The eigenfunctions @eq:isw-eigenfunctions satisfy
  #eq[$
    integral_0^L φ_(m)(x) φ_(n)(x) dif x = delta_(m n),
  $] <eq:isw-orthonormality>
  and every square-integrable function $f$ on $(0,L)$ has the expansion
  #eq[$
    f(x) = sum_(n=1)^oo c_n φ_(n)(x), quad c_n = integral_0^L φ_(n)(x) f(x) dif x,
  $] <eq:isw-expansion>
  convergent in the $L^2$ norm.
] <prop:isw-orthonormal>

#proof(name: "of orthonormality and completeness")[
  For orthonormality use the product-to-sum identity $sin A sin B = (1/2)[cos(A - B) - cos(A + B)]$ with $A = m pi x/L$ and $B = n pi x/L$.
  For $m != n$, both cosine terms integrate to zero over an integer number of half-periods, so the integral vanishes.
  For $m = n$, the first term integrates to $L/2$ and the second to zero, so the integral is $L/2$; the normalisation factor in @eq:isw-eigenfunctions then gives $delta_(m n)$.
  Completeness follows from the spectral theorem of *Eigenvalue Problems and Spectral Decomposition*: the Hamiltonian of the well is a self-adjoint operator whose spectrum is the discrete set @eq:isw-energies, so its normalised eigenfunctions form a complete orthonormal basis, and @eq:isw-expansion is the expansion @eq:discrete-expansion with the closure relation @eq:discrete-expansion replaced by @eq:closure-discrete.
  Equivalently, the functions $sqrt(2/L) sin(n pi x/L)$ are the orthonormal basis of the classical Fourier sine series on $(0, L)$.
]

A classical particle of energy $E$ moves between the walls with constant speed $v = sqrt(2 E/m)$, reversing direction at each elastic impact.
The period of the motion is $T = 2 L/v$, and the time spent in an interval of width $dif x$ is $2 dif x/v$ (once in each direction), so the probability density of a classical uniform ensemble is
#eq[$
  rho_"cl"(x) = (2 dif x)/(v T dif x) = 1/L.
$] <eq:isw-classical-density>
The quantum density is instead
#eq[$
  abs(φ_(n)(x))^2 = (1/L)(1 - cos((2 n pi x)/L)),
$] <eq:isw-quantum-density>
which oscillates between $0$ and $2/L$.

#example(name: "Classical limit of the square-well density")[
  Fix an interval $(x_1, x_2)$ of width $Delta x = x_2 - x_1$ and let $n$ be large.
  Integrating @eq:isw-quantum-density gives
  $
    integral_(x_1)^(x_2) abs(φ_(n)(x))^2 dif x = (Delta x)/L - (1/(2 n pi))[sin((2 n pi x_2)/L) - sin((2 n pi x_1)/L)].
  $
  The oscillatory term is bounded by $1/(n pi)$ and tends to zero as $n -> oo$, so the probability reduces to $Delta x/L$, the classical result @eq:isw-classical-density.
  The agreement holds for any measurement whose spatial resolution is coarser than the oscillation length $L/n$, while the fine fringes of @eq:isw-quantum-density remain a quantum interference effect with no classical counterpart.
] <ex:isw-classical-limit>

#caution(title: "Infinite walls are an idealisation")[
  The condition $φ = 0$ at a rigid wall implies a jump in $φ'$, which is permitted only because the potential is infinite there; a physical wall of finite height and thickness produces the evanescent tails and level shifts of *The Finite Square Well*.
  The model is therefore useful when the penetration depth is small compared with the width of the well, and its eigenvalues are upper bounds for the corresponding finite-well levels of the same width.
]

== The Finite Square Well // 有限深方势阱

A finite well removes the infinite walls and makes the classically forbidden region accessible, so the wave function is no longer forced to vanish at the edges but decays exponentially outside.
Consider the symmetric well
$
  V(x) = cases(
    0 & "for" abs(x) < a,
    V_0 & "for" abs(x) >= a
  )
$
with depth $V_0 > 0$ and width $2 a$.
The potential is even, and the spectrum separates into bound states with $0 < E < V_0$ and scattering states with $E > V_0$.
There is no bound state with $E <= 0$: for $E < 0$ the equation outside the well has real exponential solutions with no decaying choice on both sides, and $E = 0$ would require a nonconstant linear piece inside matched to a constant tail, which is impossible.

For a bound state set
#eq[$
  k = (sqrt(2 m E))/planck, quad κ = (sqrt(2 m (V_0 - E)))/planck, quad 0 < E < V_0.
$] <eq:finite-k-kappa>
Inside the well the solutions oscillate with wave number $k$; outside they decay with rate $κ$, so the only normalisable choices are $e^(-κ x)$ for $x > a$ and $e^(κ x)$ for $x < -a$.
It is convenient to introduce the dimensionless quantities
#eq[$
  z = k a, quad z_0 = (a sqrt(2 m V_0))/planck, quad κ a = sqrt(z_0^2 - z^2).
$] <eq:finite-z>
The dimensionless parameter $z_0$ satisfies $z_0^2 = (V_0)/(planck^2/(2 m a^2))$, and all bound-state properties depend on $V_0$ and $a$ only through this combination.

Because the potential is even, every bound state can be chosen to have definite parity.
The even and odd solutions are treated separately.

#proposition(name: "Bound States of the Finite Square Well")[
  The bound-state energies $0 < E < V_0$ are determined by the solutions $z in (0, z_0)$ of the transcendental equations
  #eq[$
    z tan z = sqrt(z_0^2 - z^2) quad "for even parity",
  $] <eq:finite-even>
  #eq[$
    -z cot z = sqrt(z_0^2 - z^2) quad "for odd parity",
  $] <eq:finite-odd>
  with $k = z/a$ and $E = planck^2 z^2/(2 m a^2)$.
  The corresponding wave functions are
  #eq[$
    φ_(e)(x) = cases(
      A cos(k x) & "for" abs(x) < a,
      C e^(-κ abs(x)) & "for" abs(x) >= a
    ),
  $] <eq:finite-even-wave>
  #eq[$
    φ_(o)(x) = cases(
      B sin(k x) & "for" abs(x) < a,
      C "sgn"(x) e^(-κ abs(x)) & "for" abs(x) >= a
    ),
  $] <eq:finite-odd-wave>
  with the constants fixed at $x = a$ by $A cos(k a) = C e^(-κ a)$ and $B sin(k a) = C e^(-κ a)$.
] <prop:finite-well>

#proof(name: "of the finite-square-well equations")[
  Inside the well @eq:time-independent-schrodinger becomes $φ'' + k^2 φ = 0$, whose even and odd solutions are $cos(k x)$ and $sin(k x)$.
  Outside, $φ'' - κ^2 φ = 0$ with the decaying choices displayed in @eq:finite-even-wave and @eq:finite-odd-wave.
  Continuity of $φ$ and $φ'$ at $x = a$, as required by #link(<prop:matching-finite>)[*Matching at a Finite Discontinuity*], is equivalent to continuity of the logarithmic derivative $φ'/φ$ there.
  For the even solution $φ_e'/φ_e = -k tan(k x)$ inside and $-κ$ outside, hence $-k tan(k a) = -κ$, which is @eq:finite-even after multiplying by $a$ and using @eq:finite-z.
  For the odd solution $φ_o'/φ_o = k cot(k x)$ inside and $-κ$ outside, hence $k cot(k a) = -κ$, which is @eq:finite-odd.
]

The transcendental equations @eq:finite-even and @eq:finite-odd cannot be solved in closed form; their roots are found graphically or numerically.
The left-hand sides oscillate and have poles, while the right-hand side is the quarter circle of radius $z_0$ in the $(z, y)$ plane with $y = sqrt(z_0^2 - z^2)$.
Each intersection inside $0 < z < z_0$ gives one bound state, and the two parity classes alternate along the $z$ axis.

The number of solutions can be read off from the intervals of positivity.
The function $z tan z$ is positive and increasing from $0$ to $+oo$ on each interval $(n pi, n pi + pi/2)$ with $n = 0, 1, 2, dots.c$, and the function $-z cot z$ is positive and increasing from $0$ to $+oo$ on each interval $(n pi + pi/2, (n+1) pi)$.
Since the right-hand side decreases from $z_0$ to $0$, there is exactly one intersection in every such interval that meets $(0, z_0)$.

#proposition(name: "Number of Bound States of the Finite Square Well")[
  For a value of $z_0$ that is not an integer multiple of $pi/2$, the number of bound states of @eq:finite-even and @eq:finite-odd is
  #eq[$
    N = floor((2 z_0)/pi) + 1.
  $] <eq:finite-count>
  In particular there is always at least one bound state, an odd bound state appears only when $z_0 > pi/2$, and one new bound state appears each time $z_0$ crosses a multiple of $pi/2$.
  At the threshold value $z_0 = n pi/2$ the new state has $κ = 0$ and is not normalisable, so it is not a bound state.
] <prop:finite-count>

#proof(name: "of the bound-state count")[
  The roots of @eq:finite-even lie one in each interval $(n pi, min(z_0, n pi + pi/2))$ that is nonempty, and the roots of @eq:finite-odd lie one in each interval $(n pi + pi/2, min(z_0, (n+1) pi))$ that is nonempty.
  Counting these intervals for $z_0$ between two consecutive multiples of $pi/2$ gives $N = floor(2 z_0/pi) + 1$.
  The first interval $(0, pi/2)$ is always present, which is the even ground state; the odd intervals begin at $z_0 = pi/2$.
  As $z_0$ reaches a multiple of $pi/2$, the corresponding root reaches $z = z_0$ where $sqrt(z_0^2 - z^2) = 0$, hence $κ = 0$ and the tail $e^(-κ abs(x))$ does not decay; this threshold solution is not square-integrable and marks the appearance of the next bound state just above the threshold.
]

Thus a shallow or narrow well ($z_0 < pi/2$) supports only an even bound state, whereas a deep or wide well supports alternating even and odd states.
The same parameter $z_0$ controls both depth and width: the count depends on them only through the product $a sqrt(V_0)$, so quadrupling the depth has the same effect on the count as doubling the width.
The odd states are absent in the shallow regime because an odd wave function must vanish at the centre and has a node there, which raises its kinetic energy above the shallow well's capacity.

Outside the well the probability density decays as
$
  abs(φ(x))^2 prop e^(-2 κ abs(x)),
$
so the amplitude penetrates a distance
#eq[$
  δ = 1/κ = planck/sqrt(2 m (V_0 - E)).
$] <eq:finite-penetration>
The length $δ$ is the *penetration depth* into the classically forbidden region.
It is large for states close to the top of the well ($κ -> 0$) and small for deep states ($κ$ large); it also grows as the well becomes shallow, which is why shallow wells have very extended tails.
The tail makes the effective width of the well larger than $2 a$, so the bound-state energies lie below the corresponding infinite-well levels of width $2 a$.

#example(name: "Penetration depth of an electron in a one-electron-volt well")[
  For an electron in a well of depth $V_0 = 1 upright("eV")$ and for a state well below the top, $V_0 - E approx 1 upright("eV")$.
  Using $planck^2/(2 m_e) approx 0.0381 upright("eV") dot upright("nm")^2$, @eq:finite-penetration gives
  $
    κ approx sqrt((1 upright("eV"))/(0.0381 upright("eV") dot upright("nm")^2)) approx 5.1 upright("nm")^(-1), quad δ approx 0.20 upright("nm").
  $
  A well of width $2 a = 1 upright("nm")$ therefore has a tail of about $20%$ of its width on each side, so the infinite-well approximation of *The Infinite Square Well* is only qualitatively accurate; a width of $10 upright("nm")$ would make the relative penetration small.
] <ex:finite-penetration>

In the limit $V_0 -> oo$ with $a$ fixed, $z_0 -> oo$ and the roots of @eq:finite-even and @eq:finite-odd approach the poles of $tan z$ and $cot z$: the even roots approach $pi/2, 3 pi/2, 5 pi/2, dots.c$ and the odd roots approach $pi, 2 pi, 3 pi, dots.c$, so altogether
$
  z_n -> (n pi)/2, quad k_n -> (n pi)/(2 a), quad n = 1, 2, 3, dots.c
$
The energies become
#eq[$
  E_n -> (n^2 pi^2 planck^2)/(8 m a^2) = (n^2 pi^2 planck^2)/(2 m (2 a)^2),
$] <eq:finite-infinite-limit>
which is @eq:isw-energies for a well of width $L = 2 a$.
At the same time $κ -> oo$ and $δ -> 0$, so the exterior tail collapses onto the walls and the boundary condition $φ(plus.minus a) = 0$ is recovered.
The finite square well therefore interpolates continuously between the shallow-well regime with a single weakly bound state and the infinite well with infinitely many levels.

== Potential Step, Barrier and Tunneling // 势阶、方势垒与隧道效应

A potential that tends to different constants at the two ends of the line, or a finite barrier on a constant background, turns the eigenvalue problem into a scattering problem.
For a stationary state with energy above at least one asymptotic threshold the wave function oscillates on at least one side, and the relevant data are the amplitudes of the incoming and outgoing waves rather than a discrete spectrum.
The probability currents of *Probability Current and Continuity* give the natural measures of reflection and transmission, because they count the flux of probability rather than the amplitude alone.

Consider first the potential step
$
  V(x) = cases(
    0 & "for" x < 0,
    V_0 & "for" x > 0
  )
$
with $V_0 > 0$, and a plane wave of energy $E > 0$ incident from the left.
Define the wave numbers
#eq[$
  k = (sqrt(2 m E))/planck, quad q = (sqrt(2 m (E - V_0)))/planck, quad κ = (sqrt(2 m (V_0 - E)))/planck,
$] <eq:step-wave-numbers>
where $k$ is used on the left, $q$ when $E > V_0$ on the right, and $κ$ when $0 < E < V_0$ on the right.
For a stationary scattering state the incident current is $j_"inc" = (planck k/m) abs(A)^2$ for an incident amplitude $A$, and the reflection and transmission coefficients are
#eq[$
  R = (abs(j_"ref"))/(j_"inc"), quad T = (j_"trans")/(j_"inc").
$] <eq:scattering-coefficients>
These definitions are the ratios of the outgoing probability fluxes to the incident flux, so $R + T = 1$ whenever probability is conserved.

#proposition(name: "Reflection and Transmission at a Potential Step")[
  Let a stationary wave of energy $E > 0$ be incident from the left on the step $V = 0$ for $x < 0$ and $V = V_0$ for $x > 0$.
  If $E > V_0$, then with $k$ and $q$ from @eq:step-wave-numbers,
  #eq[$
    R = ((k - q)/(k + q))^2, quad T = (4 k q)/(k + q)^2, quad R + T = 1.
  $] <eq:step-rt>
  If $0 < E < V_0$, the transmitted wave is evanescent and
  #eq[$
    B/A = (k - "i" κ)/(k + "i" κ), quad C/A = (2 k)/(k + "i" κ), quad R = 1, quad T = 0,
  $] <eq:step-evanescent>
  where the wave function is $A e^("i" k x) + B e^(-"i" k x)$ for $x < 0$ and $C e^(-κ x)$ for $x > 0$.
] <prop:potential-step>

#proof(name: "of the potential-step coefficients")[
  For $E > V_0$ write $psi(x) = A e^("i" k x) + B e^(-"i" k x)$ for $x < 0$ and $psi(x) = C e^("i" q x)$ for $x > 0$, with no wave incident from the right.
  Continuity of $psi$ and $psi'$ at $x = 0$, as in #link(<prop:matching-finite>)[*Matching at a Finite Discontinuity*], gives
  $
    A + B = C, quad "i" k (A - B) = "i" q C.
  $
  Eliminating $C$ yields $B/A = (k - q)/(k + q)$ and $C/A = 2 k/(k + q)$.
  The incident and reflected currents are both proportional to $k$, while the transmitted current is proportional to $q$:
  $
    j_"inc" = (planck k/m) abs(A)^2, quad j_"ref" = (planck k/m) abs(B)^2, quad j_"trans" = (planck q/m) abs(C)^2.
  $
  Substituting the amplitudes into @eq:scattering-coefficients gives @eq:step-rt, and the identity $(k - q)^2 + 4 k q = (k + q)^2$ verifies $R + T = 1$.
  For $0 < E < V_0$ the solution on the right must decay, so $psi(x) = C e^(-κ x)$ for $x > 0$.
  The same matching conditions read
  $
    A + B = C, quad "i" k (A - B) = -κ C,
  $
  whose solution is @eq:step-evanescent.
  Since $abs(k - "i" κ) = abs(k + "i" κ)$, the reflection amplitude has modulus one and $R = 1$.
  The transmitted wave is real up to the constant $C$, so its probability current vanishes by #link(<prop:stationary-current>)[*Current of a Stationary State*], hence $T = 0$.
]

For $E > V_0$ a classical particle always passes the step, merely changing speed; quantum mechanics instead gives $R > 0$ for every $V_0 != 0$.
The reflection is a wave effect at the discontinuity of the potential and disappears only in the limit $E >> V_0$, where $q -> k$ and @eq:step-rt gives $R -> 0$, $T -> 1$.
Near the threshold $E -> V_0^+$ one has $q -> 0$, so $T -> 0$ and $R -> 1$: a slow wave is almost completely reflected even though classically it has enough energy to pass.
Notice that $T$ is not $abs(C/A)^2 = 4 k^2/(k + q)^2$; the extra factor $q/k$ in @eq:step-rt is required by the different group velocities on the two sides.

For $0 < E < V_0$ the wave penetrates into the classically forbidden region as an evanescent tail $e^(-κ x)$ but carries no net probability current, so the reflection is total.
The penetration depth is again $δ = 1/κ$, the length over which the amplitude falls by $e^(-1)$.
When the region of elevated potential has finite width $L$, the tail can reach the far edge before vanishing, and a transmitted travelling wave appears: this is tunneling.

Now let the barrier be
$
  V(x) = cases(
    0 & "for" x < 0,
    V_0 & "for" 0 < x < L,
    0 & "for" x > L
  )
$
with $V_0 > 0$, and send a wave of energy $E > 0$ from the left.
For $0 < E < V_0$ the wave is evanescent inside the barrier; for $E > V_0$ it oscillates there with wave number $q$.

#proposition(name: "Transmission through a Rectangular Barrier")[
  For $0 < E < V_0$, the transmission coefficient is
  #eq[$
    T = (1 + (V_0^2 sinh^2(κ L))/(4 E (V_0 - E)))^(-1) = (1 + ((k^2 + κ^2)^2)/(4 k^2 κ^2) sinh^2(κ L))^(-1), quad R = 1 - T.
  $] <eq:barrier-below>
  For $E > V_0$, with $q$ from @eq:step-wave-numbers,
  #eq[$
    T = (1 + (V_0^2 sin^2(q L))/(4 E (E - V_0)))^(-1), quad R = 1 - T.
  $] <eq:barrier-above>
  The above-barrier transmission attains $T = 1$ at the resonance values
  #eq[$
    q L = n pi, quad n = 1, 2, 3, dots.c
  $] <eq:barrier-resonance>
] <prop:barrier-transmission>

#proof(name: "of the rectangular-barrier transmission")[
  Write the stationary wave in the three regions as
  $
    psi(x) = cases(
      A e^("i" k x) + B e^(-"i" k x) & "for" x < 0,
      C e^(κ x) + D e^(-κ x) & "for" 0 < x < L,
      F e^("i" k x) & "for" x > L
    )
  $
  for $0 < E < V_0$, with no incoming wave from the right.
  Matching $psi$ and $psi'$ at $x = 0$ and $x = L$ gives four equations:
  $
    A + B = C + D, quad "i" k (A - B) = κ (C - D),
  $
  $
    C e^(κ L) + D e^(-κ L) = F e^("i" k L), quad κ (C e^(κ L) - D e^(-κ L)) = "i" k F e^("i" k L).
  $
  Solving for $C$ and $D$ in terms of $F$ and substituting into the first pair yields the transmission amplitude
  #eq[$
    t = F/A = (e^(-"i" k L))/(cosh(κ L) - "i" ((k^2 - κ^2))/(2 k κ) sinh(κ L)).
  $] <eq:barrier-amplitude>
  Since $abs(t)^2 = 1/(cosh^2(κ L) + ((k^2 - κ^2)^2/(4 k^2 κ^2)) sinh^2(κ L))$, using $cosh^2 - sinh^2 = 1$ and
  $
    (k^2 + κ^2)^2/(4 k^2 κ^2) = (V_0^2)/(4 E (V_0 - E))
  $
  gives @eq:barrier-below.
  For $E > V_0$ the same matching applies with $κ -> -"i" q$, under which $cosh(κ L) -> cos(q L)$ and $sinh(κ L) -> -"i" sin(q L)$.
  The amplitude becomes
  $
    t = (e^(-"i" k L))/(cos(q L) - "i" ((k^2 + q^2))/(2 k q) sin(q L)),
  $
  and $abs(t)^2$ gives @eq:barrier-above.
  The transmission coefficient is again the flux ratio $T = abs(F/A)^2$, because the wave numbers on the two exterior sides are equal; at the values @eq:barrier-resonance the sine vanishes, so $T = 1$ and $R = 0$.
]

When the barrier is thick in the sense $κ L >> 1$, the hyperbolic functions are dominated by $e^(κ L)/2$.
Then @eq:barrier-below reduces to
#eq[$
  T approx (16 E (V_0 - E))/(V_0^2) e^(-2 κ L), quad κ L >> 1.
$] <eq:barrier-thin>
The exponential factor is the essential result: the transmission is controlled by the dimensionless product $κ L$, and the algebraic prefactor varies slowly with $E$ and $V_0$.
Adding to $L$ one penetration depth $δ = 1/κ$ multiplies $T$ by $e^(-2) approx 0.135$; a barrier a few penetration depths thicker becomes effectively impenetrable.
The exponent $2 κ L$ is the special case of the WKB integral $(2/planck) integral sqrt(2 m (V - E)) dif x$ for a constant barrier of height $V_0$, which is the general tool of *The WKB Approximation*.

For $E > V_0$ the transmission @eq:barrier-above oscillates between $1$ at the resonances @eq:barrier-resonance and smaller values in between.
The resonances occur when the barrier width is an integer number of half-wavelengths inside the barrier, $L = n lambda/2$ with $lambda = 2 pi/q$.
At such energies the waves reflected from the two edges interfere destructively and the barrier becomes transparent, a one-dimensional analogue of the transmission resonances of a thin film.
The condition is a standing-wave condition for the region $0 < x < L$; the same mechanism produces the resonances of a double-barrier structure in *Scattering Theory*.

#example(name: "Tunneling of an electron through a two-electron-volt barrier")[
  Take an electron of energy $E = 1 upright("eV")$ incident on a barrier of height $V_0 = 2 upright("eV")$ and width $L = 0.5 upright("nm")$.
  Using $planck^2/(2 m_e) approx 0.0381 upright("eV") dot upright("nm")^2$, the decay constant is
  $
    κ = sqrt((V_0 - E)/(0.0381 upright("eV") dot upright("nm")^2)) = sqrt((1)/(0.0381)) upright("nm")^(-1) approx 5.1 upright("nm")^(-1),
  $
  so $κ L approx 2.56$.
  With $V_0^2/(4 E (V_0 - E)) = 1$ and $sinh(2.56) approx 6.4$, @eq:barrier-below gives
  $
    T approx (1 + 41)^(-1) approx 0.024,
  $
  while the thick-barrier form @eq:barrier-thin gives $4 e^(-5.12) approx 0.024$, in good agreement.
  Doubling the width to $L = 1 upright("nm")$ raises $κ L$ to $5.12$ and lowers $T$ to about $1.4 times 10^(-4)$: the width enters the exponent, so a change by a factor of two alters the transmission by more than two orders of magnitude.
] <ex:barrier-electron>

== Tunneling Phenomena and Applications // 隧道效应的应用

The exponential dependence of @eq:barrier-thin on the barrier width and height makes tunneling observable whenever a classically forbidden region is only a few penetration depths wide.
The same formula, in the WKB form of *The WKB Approximation*, governs a wide range of phenomena from atomic imaging to nuclear decay.

The scanning tunneling microscope brings a sharp metallic tip within a nanometre of a conducting surface and maintains a small bias voltage $V_"bias"$ between them.
Electrons tunnel through the vacuum gap of width $d$; for a small bias the current is
#eq[$
  I prop V_"bias" exp(-2 κ d), quad κ = (sqrt(2 m_e Φ))/planck,
$] <eq:stm-current>
where $Φ$ is the effective barrier height, of order the work function of the tip and surface (a few electronvolts).
The exponential factor is the thin-barrier result @eq:barrier-thin with $κ L$ replaced by $κ d$ and the barrier height measured from the relevant electronic level.
Because the current is dominated by electrons from the closest atom of the tip, a lateral variation of the tip-sample distance of one atomic spacing changes the current by orders of magnitude; the tip therefore resolves individual atoms.
In constant-current mode a feedback loop adjusts the height so as to keep $I$ fixed, and the recorded height reproduces the surface topography; in spectroscopy mode the variation of $I$ or of $(dif I)/(dif V)$ with bias is used to probe the local electronic structure.

#example(name: "Exponential sensitivity of the tunneling current")[
  For a work function $Φ approx 4 upright("eV")$ the decay constant is
  $
    κ = (sqrt(2 m_e Φ))/planck approx 10.2 upright("nm")^(-1), quad 2 κ approx 20.5 upright("nm")^(-1).
  $
  If the gap increases by $Delta d = 0.1 upright("nm")$, @eq:stm-current gives
  $
    (I(d + Delta d))/(I(d)) = e^(-2 κ Delta d) approx e^(-2.05) approx 0.13.
  $
  A displacement of one tenth of a nanometre therefore changes the current by almost an order of magnitude; this is why the STM can resolve steps of atomic height and why the vertical position must be controlled to picometres.
] <ex:stm-sensitivity>

Alpha decay provides the nuclear counterpart.
Inside a heavy nucleus an alpha particle is bound by the strong force; outside the nuclear radius $R$ it faces the repulsive Coulomb barrier
$
  V_(C)(r) = (Z_d Z_α e^2)/(4 pi epsilon_0 r), quad Z_α = 2, quad Z_d = Z - 2,
$
where $Z$ is the charge number of the parent nucleus and $Z_d$ that of the daughter.
The alpha energy $E_α$ of a few MeV is well below the barrier height $V_(C)(R)$ of order $25$ to $30 upright("MeV")$ for heavy nuclei, so classical mechanics forbids escape.
In the WKB approximation the probability per encounter of crossing the barrier is
#eq[$
  P approx exp(-2 integral_R^b κ(r) dif r), quad κ(r) = (sqrt(2 m_α (V_(C)(r) - E_α)))/planck,
$] <eq:alpha-gamow>
where $b = Z_d Z_α e^2/(4 pi epsilon_0 E_α)$ is the outer turning point at which $V_(C)(b) = E_α$.
The integral is the *Gamow factor*, evaluated explicitly in *Tunneling and Alpha Decay*.
The decay rate is $lambda = f P$, where $f approx v/(2 R)$ is the frequency with which the alpha particle hits the barrier ($f approx 10^(21) upright("s")^(-1)$), and the half-life is $tau = (ln 2)/lambda$.
Because $κ(r)$ is proportional to $sqrt(V_C - E_α)$, a small change in $E_α$ or $Z_d$ changes the exponent by many units and hence changes the half-life by many orders of magnitude.
This is the content of the Geiger–Nuttall law: alpha emitters with slightly higher alpha energies have vastly shorter half-lives.

The tunnel diode is a semiconductor device that exploits the same exponential dependence at much lower energies.
It is a heavily doped $p$–$n$ junction whose depletion layer is only about $10 upright("nm")$ wide, so that the forbidden gap is thin enough for electrons to tunnel directly between the valence band on the $p$ side and the conduction band on the $n$ side.
Under a small forward bias the occupied states of the $n$ side line up with empty states of the $p$ side and a tunneling current flows; as the bias increases the bands move out of alignment and the tunneling current decreases, producing a region of negative differential resistance.
This negative resistance permits high-frequency oscillators and amplifiers, and the device is the first practical application of quantum tunneling in electronics (Esaki, 1957).

Nuclear fusion in stellar interiors relies on the same Coulomb barrier penetration.
The temperature in the solar core is about $1.5 times 10^7 upright("K")$, so the mean thermal energy $k_B T$ is of order $1 upright("keV")$, whereas the Coulomb barrier between two light nuclei is of order $10^2 upright("keV")$ to $1 upright("MeV")$.
Only the tail of the Maxwell–Boltzmann distribution reaches the barrier, and even those particles must tunnel through it.
The competition between the exponentially falling thermal tail $e^(-E/(k_B T))$ and the exponentially rising tunnel probability $e^(-"const"/sqrt(E))$ produces a narrow window of energies, the *Gamow peak*, around which most fusion reactions occur.
Because the tunnel factor is so sensitive to $E$, small changes in temperature produce large changes in the reaction rate; the explicit saddle-point evaluation of the Gamow peak is given in *The WKB Approximation*.

== The Delta-Function Potential // δ 函数势

A very narrow and strong well or barrier can be idealised by a delta function, $V(x) = g delta(x)$, where the coupling $g$ has dimensions of energy times length.
The delta potential is not an ordinary function but a distribution; its eigenfunctions are still ordinary functions that are continuous at the origin, while their derivatives jump according to #link(<prop:delta-jump>)[*Derivative Jump at a Delta Potential*].
The jump condition @eq:delta-jump is
#eq[$
  φ'(0^+) - φ'(0^-) = (2 m g)/(planck^2) φ(0),
$] <eq:delta-jump-recall>
and it replaces the two matching conditions $φ(0^+) = φ(0^-)$, $φ'(0^+) = φ'(0^-)$ at a finite discontinuity.

The attractive case $g = -α$ with $α > 0$ supports a bound state.

#proposition(name: "Bound State of the Attractive Delta Potential")[
  For $V(x) = -α delta(x)$ with $α > 0$ there is exactly one bound state, with energy
  #eq[$
    E_0 = - (m α^2)/(2 planck^2)
  $] <eq:delta-bound-energy>
  and normalised wave function
  #eq[$
    φ_0(x) = sqrt(κ) e^(-κ abs(x)), quad κ = (m α)/(planck^2).
  $] <eq:delta-bound-wave>
] <prop:delta-bound>

#proof(name: "of the delta-potential bound state")[
  A bound state has $E < 0$, so on each side of the origin @eq:time-independent-schrodinger reads $φ'' = κ^2 φ$ with $κ = sqrt(-2 m E)/planck > 0$.
  The only solution decaying at both ends is $φ(x) = A e^(-κ abs(x))$, which is already continuous at $x = 0$ with the same amplitude $A$ on both sides.
  Its derivative is $φ'(0^+) = -κ A$ and $φ'(0^-) = +κ A$, so the left-hand side of @eq:delta-jump-recall is $-2 κ A$.
  With $g = -α$ the right-hand side is $-(2 m α)/planck^2 A$, and equating the two gives
  $
    κ = (m α)/planck^2.
  $
  The energy is then $E = -planck^2 κ^2/(2 m) = -m α^2/(2 planck^2)$, which is @eq:delta-bound-energy.
  Normalisation gives $2 abs(A)^2 integral_0^oo e^(-2 κ x) dif x = abs(A)^2/κ = 1$, so $A = sqrt(κ)$ up to a phase, which yields @eq:delta-bound-wave.
  No odd bound state exists: an odd function decaying on both sides would have opposite values at $0^+$ and $0^-$, violating continuity at the origin, and no second even solution exists because @eq:delta-jump-recall fixes $κ$ uniquely.
]

The bound state is even and has a cusp at the origin: the wave function is continuous but its slope changes sign according to @eq:delta-jump-recall.
Its size is $1/κ = planck^2/(m α)$, so increasing the attraction $α$ makes the state both deeper, since $abs(E_0) prop α^2$, and more localised, since $1/κ prop 1/α$.
For a repulsive delta potential ($g = +α > 0$) the matching condition would require a negative $κ$, so there is no bound state at all.
This is the one-dimensional special feature that any short-range attractive potential, however weak, supports at least one bound state, which the delta potential realises in the simplest possible form.

For $E > 0$ the delta potential produces scattering rather than a bound state.

#proposition(name: "Scattering by a Delta Potential")[
  For $V(x) = g delta(x)$ and $E > 0$, let $k = sqrt(2 m E)/planck$ and
  #eq[$
    β = (m g)/(planck^2 k).
  $] <eq:delta-beta>
  The stationary wave function with unit incident amplitude from the left is
  #eq[$
    ψ(x) = cases(
      e^("i" k x) + B e^(-"i" k x) & "for" x < 0,
      C e^("i" k x) & "for" x > 0
    )
  $] <eq:delta-scattering-wave>
  with
  #eq[$
    B = (-"i" β)/(1 + "i" β), quad C = 1/(1 + "i" β).
  $] <eq:delta-amplitudes>
  The reflection and transmission coefficients are
  #eq[$
    R = (β^2)/(1 + β^2) = (m g^2)/(2 planck^2 E + m g^2), quad T = (1)/(1 + β^2) = (2 planck^2 E)/(2 planck^2 E + m g^2).
  $] <eq:delta-rt>
] <prop:delta-scattering>

#proof(name: "of delta-potential scattering")[
  For $E > 0$ the form @eq:delta-scattering-wave is the most general solution with incidence from the left and no incoming wave from the right.
  Continuity at $x = 0$ gives
  $
    1 + B = C.
  $
  The derivative on the right is $"i" k C$, while on the left it is $"i" k(1 - B)$; the jump at the origin is therefore $"i" k[C - (1 - B)] = 2 "i" k B$ after using continuity.
  The matching condition @eq:delta-jump-recall requires
  $
    2 "i" k B = (2 m g)/(planck^2) C, quad "i.e." quad B = (-"i" β) C,
  $
  where $β$ is @eq:delta-beta.
  Combining this with $C = 1 + B$ gives $C(1 + "i" β) = 1$, hence @eq:delta-amplitudes.
  Because the wave number $k$ is the same on both sides, the current ratio is simply the squared modulus of the amplitude ratio, so $R = abs(B)^2$ and $T = abs(C)^2$, which are @eq:delta-rt.
]

For weak coupling or high energy ($β -> 0$) the transmission tends to one and the delta potential becomes transparent; for strong coupling or low energy ($β -> oo$) the transmission tends to zero and the potential acts as a nearly perfect reflector.
The coefficients depend on $g^2$, so a repulsive and an attractive delta potential of equal strength reflect and transmit identically; the sign of $g$ affects only the phases of $B$ and $C$, while the attractive case additionally supports the bound state of @eq:delta-bound-wave.
The same matching technique applies to a periodic array of delta potentials, which models a one-dimensional crystal and is treated in the nearly-free-electron approximation of *The Origin of Energy Bands*.

== Bound and Scattering States // 束缚态与散射态

The potentials of this chapter exhibit the two spectral types classified in #link(<def:bound-scattering>)[*Bound and Scattering States*].
The infinite well has only bound states; the free particle and the potential step with $E > 0$ have only scattering states; the finite well and the attractive delta potential have both, a discrete bound level below the threshold and a continuous scattering spectrum above it.
This section collects the general statements and introduces the scattering matrix that organises the continuum.

#proposition(name: "Discrete Bound Spectrum and Continuous Scattering Spectrum")[
  Let $V$ be a real potential that tends to zero at both ends and is bounded except at finitely many points.
  - A bound state has $E < 0$, decays at both ends, is square-integrable, and the bound-state energies form a discrete set; in one dimension each bound-state energy is nondegenerate.
  - Every $E > 0$ is a scattering energy: the stationary solutions oscillate at both ends and cannot be normalised, and the scattering energies form the continuous interval $(0, oo)$.
  - Bound and scattering solutions belonging to different energies are orthogonal in the sense of distributions; the bound states are normalised as in @eq:normalisation and the scattering states are delta-normalised as in @eq:free-k-normalization.
] <prop:spectral-dichotomy>

#proof(name: "of the spectral dichotomy")[
  For $E < 0$ the equation has exponential solutions at infinity and square-integrability selects the decaying one on each side; matching at the finite singularities yields a homogeneous linear system whose determinant must vanish.
  Vanishing of a determinant of an analytic function of $E$ gives isolated energies, hence a discrete set.
  Nondegeneracy follows from the Wronskian: two solutions of @eq:time-independent-schrodinger at the same energy have $W = φ_1 φ_2' - φ_1' φ_2$ independent of $x$; if both decay at both ends, $W -> 0$ at infinity, so $W = 0$ everywhere and the two solutions are proportional.
  For $E > 0$ the solutions oscillate; prescribing the amplitude of the incoming wave from the left and requiring no incoming wave from the right leaves a unique solution for every $E > 0$ (except possibly isolated values where the matching matrix is singular), so the energies fill a continuum.
  Orthogonality between different energies follows from #link(<thm:hermitian-spectrum>)[*Spectrum of a Hermitian Operator*] for the discrete part and from the hermiticity of the Hamiltonian in the continuous case.
  A real potential allows the bound-state solutions to be chosen real, since $overline(φ)$ solves the same real equation and has the same energy.
]

The practical difference between the two problems lies in the boundary conditions.
For a bound state one demands decay at both infinities, which produces a homogeneous system whose solvability determines the allowed discrete energies.
For a scattering state one prescribes the amplitudes of the incoming waves, and the solution exists at every energy; the physical information is carried by the ratios of outgoing to incoming amplitudes, which form the scattering matrix.
Thus quantisation is replaced in the continuum by a scattering problem: instead of asking which energies are allowed, one asks how an incoming state is distributed among the outgoing channels.

For a potential that vanishes as $abs(x) -> oo$, the scattering states at energy $E = planck^2 k^2/(2 m) > 0$ can be described by their asymptotic amplitudes.

#definition(name: "One-Dimensional Scattering Matrix")[
  Let $V$ be a real potential with $V(x) -> 0$ as $abs(x) -> oo$, and let $E = planck^2 k^2/(2 m) > 0$.
  A general scattering solution of @eq:time-independent-schrodinger has the asymptotic form
  #eq[$
    ψ_(k)(x) = cases(
      a_L e^("i" k x) + b_L e^(-"i" k x) & "as" x -> -oo,
      b_R e^("i" k x) + a_R e^(-"i" k x) & "as" x -> +oo
    )
  $] <eq:scattering-asymptotics>
  where $a_L$ and $a_R$ are incoming amplitudes and $b_L$ and $b_R$ are outgoing amplitudes.
  The *scattering matrix* $S(k)$ is defined by
  #eq[$
    mat(delim: "[", b_L; b_R) = mat(delim: "[", r, t'; t, r') mat(delim: "[", a_L; a_R),
  $] <eq:scattering-matrix>
  so that $S_(11) = r$ is the reflection amplitude from the left, $S_(21) = t$ the transmission amplitude from the left, $S_(12) = t'$ the transmission amplitude from the right and $S_(22) = r'$ the reflection amplitude from the right, all at the same wave number $k$.
] <def:scattering-matrix-1d>

The signs in the exponents are fixed by the direction of propagation: on the left $e^("i" k x)$ moves to the right, so $a_L$ is incoming and $b_L$ is outgoing; on the right $e^(-"i" k x)$ moves to the left, so $a_R$ is incoming and $b_R$ is outgoing.
The definition of the scattering matrix makes sense for any real potential that falls off fast enough at infinity; for a potential with different asymptotic values one has different wave numbers on the two sides and must use flux-normalised amplitudes to keep the matrix unitary.

#proposition(name: "Unitarity and Reciprocity of the Scattering Matrix")[
  Let $V$ be real and vanish as $abs(x) -> oo$.
  Then the scattering matrix @eq:scattering-matrix is unitary,
  #eq[$
    S^† S = S S^† = hat(1),
  $] <eq:s-unitarity-matrix>
  which in components reads
  #eq[$
    abs(r)^2 + abs(t)^2 = 1, quad abs(t')^2 + abs(r')^2 = 1, quad overline(r) t' + overline(t) r' = 0.
  $] <eq:s-unitarity-components>
  Reciprocity gives $t = t'$ and $abs(r) = abs(r')$; if in addition $V$ is even, then $r = r'$.
] <prop:s-matrix>

#proof(name: "of unitarity and reciprocity")[
  For a stationary state the density is time independent, so @eq:continuity implies that the current $j$ is independent of $x$.
  Evaluating $j$ as $x -> -oo$ and as $x -> +oo$ gives
  $
    j = (planck k/m)(abs(a_L)^2 - abs(b_L)^2) = (planck k/m)(abs(b_R)^2 - abs(a_R)^2).
  $
  Rearranging,
  $
    abs(a_L)^2 + abs(a_R)^2 = abs(b_L)^2 + abs(b_R)^2
  $
  for arbitrary $a_L$, $a_R$; this is $⟨b|b⟩ = ⟨a|a⟩$ with $b = S a$, which holds for all vectors $a$ precisely when $S^† S = hat(1)$, i.e. when S is unitary.
  The components of $S^† S = hat(1)$ are @eq:s-unitarity-components.
  For $t = t'$, consider the solution with left incidence and the one with right incidence at the same energy; their Wronskian is constant in $x$, and evaluating it at $-oo$ and $+oo$ equates the two transmission amplitudes, $t = t'$ (the same argument as in the reciprocity theorem of *Scattering Theory*).
  Unitarity with $t = t'$ then gives $abs(r)^2 = abs(r')^2$.
  If $V$ is even, $ψ(-x)$ is a solution whenever $ψ(x)$ is, and $ψ(-x)$ has the same coefficient $r$ in the reflected wave from the right as $ψ(x)$ has from the left; hence $r = r'$.
]

For an even potential the scattering matrix is symmetric, $S = mat(delim: "[", r, t; t, r)$. It is therefore diagonal in the parity basis with basis vectors proportional to $(1, 1)$ and $(1, -1)$.
The corresponding eigenvalues are the even and odd channel amplitudes.

#proposition(name: "Phase Shifts for a Symmetric Potential")[
  Let $V$ be real and even. The eigenvalues of $S$ on the even and odd parity vectors are unimodular and can be written as
  #eq[$
    S_e = r + t = e^(2 "i" δ_e), quad S_o = r - t = e^(2 "i" δ_o),
  $] <eq:parity-eigenvalues>
  where $δ_e$ and $δ_o$ are real *phase shifts*.
  Then
  #eq[$
    r = (S_e + S_o)/2 = e^("i"(δ_e + δ_o)) cos(δ_e - δ_o), quad t = (S_e - S_o)/2 = "i" e^("i"(δ_e + δ_o)) sin(δ_e - δ_o),
  $] <eq:phase-shift-rt>
  and the transmission and reflection coefficients are
  #eq[$
    T = sin^2(δ_e - δ_o), quad R = cos^2(δ_e - δ_o).
  $] <eq:phase-shift-tr>
  For the free particle $S_e = 1$, $S_o = -1$, so $δ_e = 0$, $δ_o = pi/2$ and @eq:phase-shift-tr gives $T = 1$, $R = 0$.
] <prop:phase-shifts>

#proof(name: "of the phase-shift parametrisation")[
  For an even potential #link(<prop:s-matrix>)[*Unitarity and Reciprocity of the Scattering Matrix*] yields $r = r'$ and $t = t'$, so in the asymptotic basis $S = mat(delim: "[", r, t; t, r)$.
  A vector $(1, 1)$ is an eigenvector with eigenvalue $r + t$, and $(1, -1)$ with eigenvalue $r - t$.
  Unitarity of $S$ makes each eigenvalue unimodular, so they can be parametrised as $e^(2 "i" δ_e)$ and $e^(2 "i" δ_o)$ with real $δ_e$, $δ_o$.
  Adding and subtracting @eq:parity-eigenvalues gives @eq:phase-shift-rt, and taking squared moduli gives @eq:phase-shift-tr.
  For $V = 0$ the free particle has $r = 0$ and $t = 1$, hence $S_e = 1$ and $S_o = -1$, which yields the stated free values.
]

The resonance condition $T = 1$ is therefore $sin^2(δ_e - δ_o) = 1$, that is, $δ_e - δ_o = pi/2 + n pi$ with an integer $n$.
At such an energy the even and odd scattered waves differ in phase by an odd multiple of $pi/2$ and their transmission amplitudes add constructively, while the reflection amplitudes cancel.
In the vicinity of an isolated resonance at energy $E_R$ the transmission has the Breit–Wigner shape
#eq[$
  T(E) approx (Gamma^2/4)/((E - E_R)^2 + Gamma^2/4),
$] <eq:breit-wigner>
where $Gamma > 0$ is the width of the resonance.
The maximum is $T(E_R) = 1$, and $T$ falls to one half at $E = E_R plus.minus Gamma/2$.
The resonant state is a quasi-bound state trapped for a long time between the walls or barriers of the potential and then leaking out; its lifetime is
#eq[$
  tau = planck/Gamma,
$] <eq:resonance-lifetime>
the lifetime–width relation anticipated in *The General Uncertainty Relation* and derived dynamically in *Time-Dependent Perturbation Theory and Radiation*.
The resonances of the rectangular barrier above its top, @eq:barrier-resonance, are examples of this mechanism, and the general three-dimensional theory of resonances is developed in *Scattering Theory*.

#note(title: "Bound states and resonances as poles of the scattering matrix")[
  The scattering amplitude is a meromorphic function of $k$ after analytic continuation.
  A bound state of energy $E_0 = -planck^2 κ^2/(2 m)$ corresponds to a pole of $S(k)$ on the positive imaginary axis at $k = "i" κ$; for the attractive delta potential the transmission amplitude $t = 1/(1 + "i" β)$ has its pole where $1 + "i" β = 0$, that is, $k = "i" m α/planck^2$, which reproduces @eq:delta-bound-energy.
  A resonance corresponds to a pole at $k = k_R - "i" γ$ in the lower half-plane, with $E approx E_R - "i" Gamma/2$, where $E_R = planck^2 k_R^2/(2 m)$ and $Gamma = 2 planck^2 k_R γ/m$; near this pole the transmission takes the Breit–Wigner form @eq:breit-wigner.
  The analytic structure of $S$ and the relation between poles, bound states and resonances are treated systematically in *Scattering Theory*.
]

Chapter 6 has solved the exactly tractable one-dimensional models and displayed the three central mechanisms of nonrelativistic quantum mechanics: confinement quantises energy, classically forbidden regions produce exponential tails and tunneling, and an unbounded region produces a continuous scattering spectrum organised by the unitary matrix $S$.
The next chapter treats the harmonic oscillator, the other exactly solvable one-dimensional system and the prototype of a confining potential with equally spaced levels.

= The Harmonic Oscillator <ch:harmonic-oscillator> // 一维线性谐振子

Chapter 6 solved piecewise-constant potentials; the harmonic oscillator is the other exactly solvable one-dimensional system and the one that approximates every stable equilibrium.
Its equally spaced spectrum and Gaussian ground state make it the model for molecular vibrations, lattice modes and the quantized electromagnetic field, while its algebraic solution introduces the ladder operators that organise angular momentum and many-body theory.

The route is six sections.
*The Oscillator Potential* reviews the classical oscillator, derives the parabolic approximation to a stable minimum and introduces the natural length and energy scales.
*Analytic Solution and Hermite Polynomials* solves the differential equation by a power series, extracts the quantisation condition and constructs the Hermite eigenfunctions.
*Ladder Operators* factors the Hamiltonian, derives the spectrum algebraically and computes the matrix elements of position and momentum.
*Wave Functions and Probability Densities* compares the stationary densities with the classical distribution and states the correspondence principle.
*Coherent States* constructs the minimum-uncertainty wave packets that follow the classical orbit.
*Applications: Molecules and Phonons* applies the oscillator to molecular vibrations and to the heat capacity of solids.

The stationary equation is @eq:time-independent-schrodinger with the potential of *The Oscillator Potential*; the eigenfunctions are written $φ_(E)(x)$ and the corresponding kets $|E⟩$, as in *The Time-Independent Schrödinger Equation*.

== The Oscillator Potential // 谐振子的势函数

A classical particle of mass $m$ in the quadratic potential
#eq[$
  V(x) = (1/2) m omega^2 x^2
$] <eq:ho-potential>
has the Hamiltonian $H = p^2/(2 m) + (1/2) m omega^2 x^2$.
Hamilton's equation $m (dif^2 x)/(dif t^2) = -m omega^2 x$ has the general solution
#eq[$
  x(t) = A cos(omega t + phi),
$] <eq:ho-classical-solution>
with amplitude $A > 0$ and phase $phi$.
The energy is constant,
#eq[$
  E = (1/2) m omega^2 A^2,
$] <eq:ho-classical-energy>
and the period $T = 2 pi/omega$ is independent of the amplitude.
In phase space the orbit is an ellipse with semi-axes $A$ and $m omega A$, traversed clockwise at the constant angular rate $omega$.

The quadratic potential is the universal small-oscillation limit of a stable equilibrium.

#proposition(name: "Quadratic Approximation near a Stable Minimum")[
  Let $V$ be real and four times continuously differentiable near $x_0$, with $V'(x_0) = 0$ and $V''(x_0) > 0$.
  Set $m omega^2 = V''(x_0)$ and $y = x - x_0$.
  Then
  #eq[$
    V(x_0 + y) = V(x_0) + (1/2) m omega^2 y^2 + (1/6) V'''(x_0) y^3 + O(y^4).
  $] <eq:ho-taylor>
  If the motion has amplitude $y_0$ satisfying $abs(V'''(x_0)) y_0 << 3 m omega^2$, the cubic and higher terms are negligible compared with the quadratic term throughout the motion, and the system is approximated by a harmonic oscillator of mass $m$ and frequency $omega$ about $x_0$.
] <prop:quadratic-approximation>

#proof(name: "of the quadratic approximation")[
  Since $V'(x_0) = 0$, the linear Taylor term vanishes and the quadratic term is $(1/2)V''(x_0)y^2 = (1/2)m omega^2 y^2$.
  Dividing the cubic term by the quadratic term at displacement $y_0$ gives the dimensionless ratio $abs(V'''(x_0)) y_0/(3 m omega^2)$; when this is small, the cubic and higher terms change the force and the energy by a small fraction of the harmonic values.
  The constant $V(x_0)$ merely shifts the zero of energy and drops out of the equation of motion.
]

#example(name: "Small oscillations near a quartic minimum")[
  A particle in the potential $V(x) = (1/2) m omega^2 x^2 + (lambda/4) x^4$ with $lambda > 0$ has a stable minimum at $x = 0$ with curvature $V''(0) = m omega^2$.
  The quartic term is negligible compared with the quadratic term when $(lambda/4) y_0^4 << (1/2) m omega^2 y_0^2$, that is, $y_0^2 << 2 m omega^2/lambda$.
  The harmonic approximation therefore holds at small displacement and fails when the quartic term becomes comparable, which is the generic situation for molecular potentials of *Applications: Molecules and Phonons*.
] <ex:quartic-minimum>

The harmonic oscillator is therefore not merely one potential among many: every smooth potential with a nondegenerate minimum reduces to @eq:ho-potential near that minimum, and the accuracy of the reduction is controlled by the size of the anharmonic terms relative to the harmonic curvature.
The Ehrenfest example of *The Classical Limit: Ehrenfest Theorem* already showed that the mean position in a quadratic potential follows the classical orbit exactly; this chapter determines the full quantum spectrum and the stationary states that make that mean motion possible.

The quantum Hamiltonian is
#eq[$
  hat(H) = (hat(p)^2)/(2 m) + (1/2) m omega^2 hat(x)^2.
$] <eq:ho-hamiltonian>
The parameters $m$ and $omega$ determine a natural length and a natural energy,
#eq[$
  l = sqrt(planck/(m omega)), quad E_"sc" = planck omega,
$] <eq:ho-scales>
which reduce the eigenvalue problem to a parameter-free form.
Introduce the dimensionless coordinate $ξ = x/l$ and the dimensionless derivative $hat(D) = (dif)/(dif ξ)$.
Since $hat(p) = -"i" planck (dif)/(dif x) = -"i" planck/l hat(D) = -"i" sqrt(m planck omega) hat(D)$, the Hamiltonian becomes
#eq[$
  hat(H) = (planck omega)/2 (ξ^2 - hat(D)^2).
$] <eq:ho-scaled-hamiltonian>
The time-independent Schrödinger equation @eq:time-independent-schrodinger for an eigenfunction $φ(x)$ is therefore
#eq[$
  - (dif^2 φ)/(dif ξ^2) + ξ^2 φ = (2 E)/(planck omega) φ,
$] <eq:ho-scaled-schrodinger>
or, with $λ = 2 E/(planck omega)$,
$
  φ'' + (λ - ξ^2) φ = 0.
$
The length $l$ is called the *oscillator length*; it is the length scale of the ground-state wave packet.
The kinetic scale $(planck/l)^2/(2 m) = planck omega/2$ and the potential scale $(1/2) m omega^2 l^2 = planck omega/2$ are both of order $planck omega$, so the energy levels are expected to be of order $planck omega$; the exact spectrum turns out to be equally spaced with spacing $planck omega$.

The dimensionless equation @eq:ho-scaled-schrodinger contains no physical parameter: every harmonic oscillator is the same problem in units of $l$ and $planck omega$.
Changing $m$ or $omega$ only rescales the horizontal axis by $l$ and the vertical energy axis by $planck omega$, which is why the oscillator is a standard testing ground for approximation methods.

== Analytic Solution and Hermite Polynomials // 解析解与厄米多项式

The differential equation @eq:ho-scaled-schrodinger has no finite singularity; the quantisation of energy arises from the requirement that the solution at infinity be normalisable.

For large $abs(ξ)$ the term $ξ^2$ dominates the constant $λ$, so @eq:ho-scaled-schrodinger reduces to $φ'' approx ξ^2 φ$.
The two independent solutions behave as $e^(ξ^2/2)$ and $e^(-ξ^2/2)$ up to power prefactors; only the decaying one is normalisable.
Write
#eq[$
  φ(ξ) = e^(-ξ^2/2) H(ξ).
$] <eq:ho-hermite-ansatz>
Substituting @eq:ho-hermite-ansatz into @eq:ho-scaled-schrodinger gives the Hermite equation
#eq[$
  H'' - 2 ξ H' + (λ - 1) H = 0.
$] <eq:hermite-equation>
A power series
$
  H(ξ) = sum_(k=0)^oo a_k ξ^k
$
inserted into @eq:hermite-equation yields the recurrence
#eq[$
  a_(k+2) = (2 k - (λ - 1))/((k+2)(k+1)) a_k.
$] <eq:hermite-recurrence>
The recurrence couples only coefficients of the same parity, so the even and odd powers form two independent series.
For large $k$ the ratio $a_(k+2)/a_k$ tends to $2/k$, the same behaviour as the coefficients of $e^(ξ^2)$; a series that does not terminate therefore grows like $e^(ξ^2)$, and multiplying by $e^(-ξ^2/2)$ produces the non-normalisable solution $e^(ξ^2/2)$.
To obtain a normalisable wave function the series must terminate.
Termination occurs when the numerator in @eq:hermite-recurrence vanishes at some nonnegative integer $k = n$, that is,
$
  λ - 1 = 2 n.
$
The energy levels are therefore
#eq[$
  E_n = (λ_n)/(2) planck omega = (n + 1/2) planck omega, quad n = 0, 1, 2, dots.c
$] <eq:ho-energies>
The series of parity opposite to $n$ does not terminate for this value of $λ$, so its initial coefficient must be set to zero.
Each energy level is therefore associated with a polynomial of degree $n$ and definite parity, the *Hermite polynomial* $H_n$.

#definition(name: "Hermite Polynomials")[
  The *Hermite polynomial* $H_n$ of degree $n$ is defined by the Rodrigues formula
  #eq[$
    H_(n)(ξ) = (-1)^n e^(ξ^2) (dif^n)/(dif ξ^n) e^(-ξ^2),
  $] <eq:hermite-definition>
  and equivalently by the generating function
  #eq[$
    e^(2 ξ t - t^2) = sum_(n=0)^oo H_(n)(ξ) (t^n)/(n!).
  $] <eq:hermite-generating-function>
  The first few are $H_0 = 1$, $H_1 = 2 ξ$, $H_2 = 4 ξ^2 - 2$, $H_3 = 8 ξ^3 - 12 ξ$, and they satisfy
  #eq[$
    H_(n+1)(ξ) = 2 ξ H_(n)(ξ) - 2 n H_(n-1)(ξ), quad H_(n)'(ξ) = 2 n H_(n-1)(ξ).
  $] <eq:hermite-relations>
] <def:hermite-polynomials>

The generating function @eq:hermite-generating-function encodes the parity $H_(n)(-ξ) = (-1)^n H_(n)(ξ)$ and shows that $H_n$ is a polynomial of degree $n$ with leading coefficient $2^n$.
The recurrence @eq:hermite-relations follows by differentiating the generating function with respect to $t$ or $ξ$ and comparing powers of $t$.

#proposition(name: "Energy Levels and Eigenfunctions of the Harmonic Oscillator")[
  The normalisable solutions of @eq:time-independent-schrodinger for the oscillator @eq:ho-hamiltonian have the energies @eq:ho-energies and the normalised eigenfunctions
  #eq[$
    φ_(n)(x) = (1)/(sqrt(2^n n! sqrt(pi) l)) H_(n)(x/l) e^(-x^2/(2 l^2)).
  $] <eq:ho-eigenfunctions>
  Each level is nondegenerate; $φ_(n)$ has parity $(-1)^n$ and $n$ nodes in $(-oo, oo)$.
] <prop:ho-spectrum>

#proof(name: "of the harmonic-oscillator spectrum")[
  The asymptotic analysis leading to @eq:ho-hermite-ansatz and the recurrence @eq:hermite-recurrence shows that a normalisable solution exists precisely for $λ = 2 n + 1$, which gives @eq:ho-energies.
  The terminating polynomial is the Hermite polynomial of @eq:hermite-definition, so the solution is proportional to $H_(n)(x/l)e^(-x^2/(2 l^2))$.
  Writing $φ(x) = A_n H_(n)(x/l)e^(-x^2/(2 l^2))$ and changing the integration variable to $ξ = x/l$, the normalisation condition is
  $
    abs(A_n)^2 l integral_(-oo)^(oo) H_(n)(ξ)^2 e^(-ξ^2) dif ξ = 1.
  $
  The orthogonality relation @eq:hermite-orthogonality gives the integral as $sqrt(pi) 2^n n!$, hence $A_n = (l sqrt(pi) 2^n n!)^(-1/2)$, which is the prefactor in @eq:ho-eigenfunctions.
  The Hermite equation @eq:hermite-equation has a unique polynomial solution of degree $n$ up to a scalar, so each level is nondegenerate; the parity and the existence of $n$ simple real zeros are standard properties of the Hermite polynomial of degree $n$.
]

#proposition(name: "Orthogonality and Completeness of Hermite Functions")[
  The Hermite polynomials satisfy
  #eq[$
    integral_(-oo)^(oo) H_(m)(ξ) H_(n)(ξ) e^(-ξ^2) dif ξ = sqrt(pi) 2^n n! delta_(m n),
  $] <eq:hermite-orthogonality>
  and the functions @eq:ho-eigenfunctions form a complete orthonormal basis of $L^2(bb(R))$.
] <prop:hermite-orthogonality>

#proof(name: "of Hermite orthogonality and completeness")[
  Insert the generating function @eq:hermite-generating-function with parameters $t$ and $s$:
  $
    integral_(-oo)^(oo) e^(-ξ^2) e^(2 ξ t - t^2) e^(2 ξ s - s^2) dif ξ = e^(-t^2 - s^2) integral_(-oo)^(oo) e^(-ξ^2 + 2 ξ (t+s)) dif ξ = sqrt(pi) e^(2 t s).
  $
  Expanding both sides in powers of $t$ and $s$ gives
  $
    sum_(m,n) (t^m s^n)/(m! n!) integral_(-oo)^(oo) H_(m)(ξ) H_(n)(ξ) e^(-ξ^2) dif ξ = sqrt(pi) sum_(k=0)^oo (2 t s)^k/(k!).
  $
  Comparing coefficients of $t^m s^n$ yields @eq:hermite-orthogonality.
  Completeness follows from the fact that the functions @eq:ho-eigenfunctions are the eigenfunctions of the self-adjoint Hamiltonian @eq:ho-hamiltonian with discrete spectrum; the spectral theorem of *Eigenvalue Problems and Spectral Decomposition* gives a complete orthonormal family, so the normalised Hermite functions span $L^2(bb(R))$.
]

For $n = 0$ the formula @eq:ho-eigenfunctions gives the Gaussian ground state
#eq[$
  φ_0(x) = (pi l^2)^(-1/4) e^(-x^2/(2 l^2)).
$] <eq:ho-ground-state>
Its position and momentum uncertainties are
#eq[$
  Delta x = l/sqrt(2), quad Delta p = planck/(sqrt(2) l), quad Delta x Delta p = planck/2.
$] <eq:ho-ground-uncertainty>
The ground state therefore saturates the Robertson inequality @eq:robertson and is the minimum-uncertainty Gaussian packet satisfying @eq:minimal-uncertainty-condition with $lambda = m omega$ and centre $x_0 = 0$, $p_0 = 0$.
The zero-point energy $E_0 = planck omega/2$ is split equally between kinetic and potential energy, $⟨hat(T)⟩ = ⟨hat(V)⟩ = planck omega/4$, as follows from the Gaussian integrals or from the virial theorem for the quadratic potential.

The first excited state is odd and has one node at the origin, the second excited state is even with two nodes, and in general the parity alternates and the node count increases with $n$.
These features are the oscillator counterpart of the alternating parity and node count of the infinite square well, and they illustrate the general oscillation theorem for one-dimensional bound states.

== Ladder Operators // 升降算符方法

The series solution of *Analytic Solution and Hermite Polynomials* finds the spectrum by solving a differential equation.
A more efficient route uses the algebraic structure of the oscillator: the Hamiltonian can be factored into first-order operators, and the commutation relation alone determines the spectrum.

#definition(name: "Ladder Operators")[
  Let $l$ and $ξ$ be the oscillator length and dimensionless coordinate of *The Oscillator Potential*, and let $hat(D) = (dif)/(dif ξ)$.
  The *annihilation operator* $hat(a)$ and the *creation operator* $hat(a)^†$ are
  #eq[$
    hat(a) = (1)/(sqrt(2))(ξ + hat(D)), quad hat(a)^† = (1)/(sqrt(2))(ξ - hat(D)),
  $] <eq:ladder-operators>
  or equivalently, in terms of $hat(x)$ and $hat(p)$,
  #eq[$
    hat(a) = sqrt((m omega)/(2 planck)) hat(x) + ("i" hat(p))/sqrt(2 m planck omega), quad hat(a)^† = sqrt((m omega)/(2 planck)) hat(x) - ("i" hat(p))/sqrt(2 m planck omega).
  $] <eq:ladder-operators-xp>
  They satisfy the commutation relation
  #eq[$
    [hat(a), hat(a)^†] = 1.
  $] <eq:ladder-commutator>
] <def:ladder-operators>

The two forms @eq:ladder-operators and @eq:ladder-operators-xp are equivalent because $hat(p) = -"i" planck (dif)/(dif x)$ in the coordinate representation @eq:coordinate-operators and $planck/l = sqrt(m planck omega)$.
The operator $hat(a)$ is not Hermitian; its adjoint is the creation operator.

#proposition(name: "Factorization of the Harmonic Hamiltonian")[
  The Hamiltonian @eq:ho-hamiltonian can be written as
  #eq[$
    hat(H) = planck omega (hat(a)^† hat(a) + 1/2).
  $] <eq:ho-factorization>
] <prop:ho-factorization>

#proof(name: "of the factorization")[
  The derivative operator $hat(D)$ and the coordinate $ξ$ satisfy $[hat(D), ξ] = 1$.
  Hence
  $
    hat(a)^† hat(a) = (1/2)(ξ - hat(D))(ξ + hat(D)) = (1/2)(ξ^2 - hat(D)^2 - 1),
  $
  where the constant term comes from $ξ hat(D) - hat(D) ξ = -1$.
  Adding $1/2$ and multiplying by $planck omega$ gives
  $
    planck omega (hat(a)^† hat(a) + 1/2) = (planck omega)/2 (ξ^2 - hat(D)^2) = hat(H),
  $
  which is @eq:ho-factorization.
]

#definition(name: "Number Operator")[
  The *number operator* is
  #eq[$
    hat(N) = hat(a)^† hat(a).
  $] <eq:number-operator>
  It commutes with the Hamiltonian, $[hat(N), hat(H)] = 0$, and its commutators with the ladder operators are
  #eq[$
    [hat(N), hat(a)] = -hat(a), quad [hat(N), hat(a)^†] = hat(a)^†.
  $] <eq:number-commutators>
] <def:number-operator>

The commutators @eq:number-commutators follow directly from @eq:ladder-commutator; for example $[hat(a)^† hat(a), hat(a)] = hat(a)^† [hat(a), hat(a)] + [hat(a)^†, hat(a)] hat(a) = -hat(a)$.

#proposition(name: "Spectrum of the Harmonic Oscillator by Ladder Operators")[
  The eigenvalues of $hat(N)$ are the nonnegative integers $n = 0, 1, 2, dots.c$, each nondegenerate.
  The corresponding orthonormal eigenstates $|n⟩$ satisfy
  #eq[$
    hat(a)|n⟩ = sqrt(n)|n - 1⟩, quad hat(a)^†|n⟩ = sqrt(n + 1)|n + 1⟩,
  $] <eq:ladder-actions>
  and are generated from the ground state by
  #eq[$
    |n⟩ = ((hat(a)^†)^n)/(sqrt(n!)) |0⟩, quad hat(a)|0⟩ = 0.
  $] <eq:number-states>
  The energy eigenvalues are @eq:ho-energies, and the coordinate wave function of $|0⟩$ is the Gaussian @eq:ho-ground-state.
] <prop:ladder-spectrum>

#proof(name: "of the algebraic spectrum")[
  Suppose $hat(N)|n⟩ = n|n⟩$ with $|n⟩ != 0$.
  From @eq:number-commutators,
  $
    hat(N) hat(a)|n⟩ = (hat(a) hat(N) - hat(a))|n⟩ = (n - 1) hat(a)|n⟩, quad hat(N) hat(a)^†|n⟩ = (n + 1) hat(a)^†|n⟩.
  $
  Thus $hat(a)$ lowers and $hat(a)^†$ raises the eigenvalue by one.
  The norm of $hat(a)|n⟩$ is
  $
    ||hat(a)|n⟩||^2 = ⟨n|hat(a)^† hat(a)|n⟩ = n ⟨n|n⟩ = n,
  $
  so $n >= 0$ for every eigenstate.
  Repeating $hat(a)$ would eventually produce a state with negative eigenvalue unless the chain terminates; hence there is a lowest state $|0⟩$ with $hat(a)|0⟩ = 0$, whose eigenvalue is $n = 0$ because $hat(N)|0⟩ = hat(a)^† hat(a)|0⟩ = 0$.
  Starting from $|0⟩$ and applying $hat(a)^†$ generates states with eigenvalues $0, 1, 2, dots.c$.
  Since $||hat(a)^†|n⟩||^2 = ⟨n|hat(a) hat(a)^†|n⟩ = ⟨n|(hat(N) + 1)|n⟩ = n + 1$, the normalised state is obtained by $hat(a)^†|n⟩/sqrt(n + 1)$; with $|0⟩$ normalised, induction gives @eq:ladder-actions and @eq:number-states.
  The equation $hat(a)|0⟩ = 0$ in the coordinate representation is
  $
    (1)/(sqrt(2))(ξ φ_0 + φ_0') = 0, quad "hence" quad φ_0' = -ξ φ_0,
  $
  whose normalised solution is $φ_0(x) = (pi l^2)^(-1/4) e^(-x^2/(2 l^2))$, namely @eq:ho-ground-state.
  The Hermite eigenfunctions of *Analytic Solution and Hermite Polynomials* are the same orthonormal basis, so the spectrum is nondegenerate and the above states exhaust it.
]

#proposition(name: "Matrix Elements of Position and Momentum")[
  In the number basis,
  #eq[$
    hat(x) = (l)/(sqrt(2))(hat(a) + hat(a)^†), quad hat(p) = "i" sqrt((m planck omega)/2)(hat(a)^† - hat(a)).
  $] <eq:ho-xp-ladder>
  Therefore
  #eq[$
    ⟨m|hat(x)|n⟩ = (l)/(sqrt(2))(sqrt(n) delta_(m,n-1) + sqrt(n+1) delta_(m,n+1)),
  $] <eq:ho-x-matrix>
  #eq[$
    ⟨m|hat(p)|n⟩ = "i" sqrt((m planck omega)/2)(sqrt(n+1) delta_(m,n+1) - sqrt(n) delta_(m,n-1)).
  $] <eq:ho-p-matrix>
  In the state $|n⟩$,
  #eq[$
    ⟨hat(x)⟩ = ⟨hat(p)⟩ = 0, quad (Delta x)^2 = (planck)/(2 m omega)(2 n + 1), quad (Delta p)^2 = (m planck omega)/(2)(2 n + 1),
  $] <eq:ho-number-variances>
  and $(Delta x)(Delta p) = planck(n + 1/2)$.
] <prop:number-matrix-elements>

#proof(name: "of the matrix elements")[
  Inverting @eq:ladder-operators-xp gives @eq:ho-xp-ladder.
  Inserting @eq:ladder-actions between $⟨m|$ and $|n⟩$ gives @eq:ho-x-matrix and @eq:ho-p-matrix; the Kronecker deltas show that only states with $m = n plus.minus 1$ are connected, the exact selection rule $Delta n = plus.minus 1$.
  For the variances, $⟨hat(a)⟩ = ⟨hat(a)^†⟩ = 0$ and $⟨hat(a)^† hat(a)⟩ = n$, so
  $
    ⟨hat(x)^2⟩ = (l^2)/(2) ⟨hat(a)^2 + (hat(a)^†)^2 + 2 hat(N) + 1⟩ = (l^2)/(2)(2 n + 1),
  $
  and similarly $⟨hat(p)^2⟩ = (m planck omega/2)(2 n + 1)$; subtracting the square of the means @eq:ho-number-variances gives the stated variances.
]

The algebraic method obtains the entire spectrum from the commutation relation @eq:ladder-commutator and the positivity of the norm, without solving a differential equation.
The equal spacing is a direct consequence of $[hat(N), hat(a)^†] = hat(a)^†$: $hat(a)^†$ moves a state to the next level with a fixed energy increment $planck omega$.
The zero-point energy $planck omega/2$ is likewise not an arbitrary additive constant: it is the energy of the normalized ground state relative to the minimum of the potential, fixed by the commutation relation and tested by the molecular zero-point effects of *Applications: Molecules and Phonons*.
The algebraic structure generalises to angular momentum in *Angular Momentum Operators* and to bosonic field modes in *Coherent and Squeezed States* of the optics notebook, where the same relation $[hat(a), hat(a)^†] = 1$ creates excitations of a harmonic mode.

== Wave Functions and Probability Densities // 能级、波函数与概率密度

The eigenfunctions @eq:ho-eigenfunctions are Gaussian factors times Hermite polynomials, so they are localized near the origin and decay rapidly outside the classically allowed region.
For energy $E_n$ the classical turning points are determined by $(1/2) m omega^2 a_n^2 = E_n$, which gives
#eq[$
  a_n = sqrt((2 E_n)/(m omega^2)) = l sqrt(2 n + 1).
$] <eq:ho-turning-points>
Inside $abs(x) < a_n$ the wave function oscillates with $n$ nodes; outside it decays.
For large $abs(x)$ the dominant factor of @eq:ho-eigenfunctions is $e^(-x^2/(2 l^2))$, and the Hermite polynomial contributes only a power $x^n$, so the tail is Gaussian rather than a simple exponential.
This is the quadratic-potential form of the general exponential damping in a classically forbidden region; the WKB decay integral of *The WKB Approximation* gives the same exponent in the semiclassical limit.

The ground state $n = 0$ has no node and is concentrated in the allowed interval $abs(x) < l$; the first excited state $n = 1$ is odd and has a node at the origin; the state $n = 2$ is even with two nodes.
In general $φ_(n)$ has parity $(-1)^n$, $n$ simple zeros, and $n + 1$ maxima of $abs(φ_(n))^2$ in the classically allowed region.
The probability density of a stationary state is time independent, in agreement with #link(<prop:stationary-properties>)[*Time Dependence of an Energy Eigenstate*], and its current vanishes because $φ_(n)$ can be chosen real, in agreement with #link(<prop:stationary-current>)[*Current of a Stationary State*].

The classical ensemble of an oscillator with energy $E$ has amplitude $A = sqrt(2 E/(m omega^2))$ and position $x(t) = A cos(omega t + phi)$.
The particle spends more time near the turning points, where its speed is small, and less time near the origin, where its speed is maximal.
Over one period $T = 2 pi/omega$, the probability of finding the particle in $dif x$ is twice the transit time divided by $T$; with $θ = omega t + phi$ and $dif x = -A sin θ dif θ$, this yields
#eq[$
  rho_"cl"(x) = cases(
    (1)/(pi sqrt(A^2 - x^2)) & "for" abs(x) < A,
    0 & "otherwise"
  )
$] <eq:ho-classical-density>
The density diverges at the turning points as $(A - abs(x))^(-1/2)$, but the divergence is integrable because $integral_0^A dif x/sqrt(A^2 - x^2) = pi/2$.

#example(name: "Probability outside the turning point of the ground state")[
  For $n = 0$, the turning point is $a_0 = l$ and the density is $abs(φ_0(x))^2 = (pi l^2)^(-1/2) e^(-x^2/l^2)$.
  The probability of finding the particle in the classically forbidden region is therefore
  $
    P(abs(x) > l) = (2)/(sqrt(pi)) integral_1^oo e^(-u^2) dif u approx 0.157,
  $
  where the substitution $u = x/l$ was used.
  About $15.7%$ of the ground-state probability lies outside the classically allowed region; the tail is a direct consequence of the Gaussian decay and has no classical analogue.
] <ex:ho-forbidden-tail>

For large $n$ the quantum density oscillates rapidly between the turning points, while the classical density @eq:ho-classical-density varies smoothly except near the turning points.
Averaging $abs(φ_(n)(x))^2$ over an interval that contains many oscillations, or measuring with a resolution coarser than the local wavelength, yields the classical envelope $rho_"cl"(x)$ in the sense of distributions.
The quantum peaks become dense and their envelope approaches the classical $(A^2 - x^2)^(-1/2)$ profile; near the turning points the finite quantum peaks replace the integrable classical singularity over a layer of width comparable with the local oscillation wavelength.
The energy spacing $E_(n+1) - E_n = planck omega$ is constant, so the relative spacing $planck omega/E_n$ tends to zero as $n -> oo$; moreover the adjacent transition frequency $(E_(n+1) - E_n)/planck = omega$ equals the classical oscillation frequency, which is the spectral content of the correspondence principle of *The Old Quantum Theory* and *The Classical Limit: Ehrenfest Theorem*.
The matrix elements @eq:ho-x-matrix select precisely $n -> n plus.minus 1$, so the dipole transitions of the oscillator occur at the classical frequency $omega$.

== Coherent States // 相干态

The number states $|n⟩$ are stationary states with definite energy but indefinite phase, whereas a classical oscillator has a well-defined amplitude and phase and oscillates without changing its shape.
The *coherent states* are the normalised eigenstates of the annihilation operator; they saturate the uncertainty relation, keep their Gaussian shape under harmonic evolution, and their centres follow the classical orbit.

#definition(name: "Coherent State")[
  A *coherent state* $|alpha⟩$ with $alpha in bb(C)$ is a normalised eigenstate of the annihilation operator:
  #eq[$
    hat(a)|alpha⟩ = alpha|alpha⟩.
  $] <eq:ho-coherent-definition>
  Equivalently, it is obtained from the vacuum by the unitary displacement operator
  #eq[$
    |alpha⟩ = hat(cal(D))(alpha)|0⟩, quad hat(cal(D))(alpha) = exp(alpha hat(a)^† - overline(alpha) hat(a)).
  $] <eq:ho-coherent-displacement>
] <def:ho-coherent-state>

#proposition(name: "Properties of Harmonic-Oscillator Coherent States")[
  Let $alpha = abs(alpha) e^("i" phi)$ with $abs(alpha) >= 0$ and real $phi$.
  Then:
  - the expansion in number states is
  #eq[$
    |alpha⟩ = e^(-abs(alpha)^2/2) sum_(n=0)^oo (alpha^n)/(sqrt(n!)) |n⟩, quad ⟨alpha|alpha⟩ = 1;
  $] <eq:ho-coherent-expansion>
  - the mean position and momentum are
  #eq[$
    ⟨hat(x)⟩ = l sqrt(2) Re(alpha), quad ⟨hat(p)⟩ = sqrt(2 m planck omega) Im(alpha),
  $] <eq:ho-coherent-means>
  and the variances are those of the ground state,
  #eq[$
    (Delta x)^2 = (l^2)/(2), quad (Delta p)^2 = (m planck omega)/(2), quad (Delta x)(Delta p) = planck/2;
  $] <eq:ho-coherent-variances>
  - the time-evolved state is
  #eq[$
    |alpha(t)⟩ = e^(-"i" omega t/2) |alpha e^(-"i" omega t)⟩,
  $] <eq:ho-coherent-evolution>
  so that
  #eq[$
    ⟨hat(x)⟩(t) = l sqrt(2) abs(alpha) cos(omega t - phi), quad ⟨hat(p)⟩(t) = -sqrt(2 m planck omega) abs(alpha) sin(omega t - phi);
  $] <eq:ho-coherent-means-time>
  - the mean energy and number are
  #eq[$
    ⟨hat(H)⟩ = planck omega(abs(alpha)^2 + 1/2), quad ⟨hat(N)⟩ = abs(alpha)^2,
  $] <eq:ho-coherent-energy>
  and the number distribution is Poissonian,
  #eq[$
    P(n) = abs(⟨n|alpha⟩)^2 = e^(-abs(alpha)^2) (abs(alpha)^(2 n))/(n!).
  $] <eq:ho-coherent-poisson>
] <prop:ho-coherent-properties>

#proof(name: "of the coherent-state properties")[
  *Expansion.*
  Write $|alpha⟩ = sum_n c_n |n⟩$ and apply $hat(a)$ using @eq:ladder-actions: the eigenvalue equation gives $sqrt(n) c_n = alpha c_(n-1)$, hence $c_n = c_0 alpha^n/sqrt(n!)$.
  Normalisation $sum_n abs(c_n)^2 = 1$ gives $abs(c_0)^2 e^(abs(alpha)^2) = 1$; choosing the phase of $c_0$ real and positive yields @eq:ho-coherent-expansion.

  *Means and variances.*
  Using @eq:ladder-operators-xp and the eigenvalue equation together with $⟨alpha|hat(a)^† = overline(alpha)⟨alpha|$, the means are @eq:ho-coherent-means.
  For the second moments, the relation $[hat(a), hat(a)^†] = 1$ gives
  $
    ⟨hat(x)^2⟩ = (l^2)/(2) ⟨hat(a)^2 + (hat(a)^†)^2 + 2 hat(N) + 1⟩ = (l^2)/(2)(alpha^2 + overline(alpha)^2 + 2 abs(alpha)^2 + 1),
  $
  which equals $(l^2/2)(2 Re alpha)^2 + l^2/2$; subtracting the square of @eq:ho-coherent-means gives $(Delta x)^2 = l^2/2$, and the analogous calculation gives $(Delta p)^2 = m planck omega/2$.
  The product $planck/2$ saturates the Robertson inequality @eq:robertson, and the variances coincide with those of the ground state.

  *Time evolution.*
  Expanding $|alpha⟩$ in stationary states, the phase of the $n$-th term is $e^(-"i" (n + 1/2) omega t)$, so the sum is $e^(-"i" omega t/2)$ times @eq:ho-coherent-expansion with $alpha$ replaced by $alpha e^(-"i" omega t)$; this is @eq:ho-coherent-evolution.
  Inserting the replacement into @eq:ho-coherent-means gives @eq:ho-coherent-means-time.

  *Energy and number statistics.*
  From @eq:ho-coherent-expansion, $P(n) = abs(⟨n|alpha⟩)^2$ is the Poisson distribution @eq:ho-coherent-poisson, whose mean is $sum_n n P(n) = abs(alpha)^2$.
  Since $hat(H) = planck omega(hat(N) + 1/2)$ by @eq:ho-factorization, $⟨hat(H)⟩ = planck omega(abs(alpha)^2 + 1/2)$.
]

The coherent states are minimum-uncertainty wave packets with the same width $l/sqrt(2)$ as the ground state; only their centres are displaced.
In the coordinate representation the state $|alpha⟩$ is a displaced Gaussian,
#eq[$
  ψ_(alpha)(x) = (pi l^2)^(-1/4) exp(-((x - x_0)^2)/(2 l^2) + ("i" p_0 x)/(planck)),
$] <eq:ho-coherent-wavefunction>
where $x_0 = l sqrt(2) Re(alpha)$ and $p_0 = sqrt(2 m planck omega) Im(alpha)$; substituting this form in $hat(a)ψ = alpha ψ$ reproduces @eq:ho-coherent-definition.
Under the harmonic Hamiltonian the centre ($x_0(t), p_0(t)$) moves on the classical ellipse with frequency $omega$, while the width stays fixed.
For large $abs(alpha)$ the amplitude of the centre is $A = l sqrt(2) abs(alpha)$ and the classical energy is
$
  (1/2) m omega^2 A^2 = planck omega abs(alpha)^2 = ⟨hat(H)⟩ - planck omega/2,
$
so the relative quantum fluctuations of position and momentum are of order $1/abs(alpha)$ and the state becomes an increasingly faithful copy of the classical oscillator.
Unlike the free Gaussian packet of *The Free Particle and Wave Packets*, the coherent packet does not spread: the harmonic evolution rotates it in phase space without changing its width.

#note(title: "Coherent states are overcomplete")[
  Two coherent states are not orthogonal:
  $
    ⟨beta|alpha⟩ = exp(-(abs(alpha)^2 + abs(beta)^2)/2 + overline(beta) alpha), quad abs(⟨beta|alpha⟩)^2 = e^(-abs(alpha - beta)^2).
  $
  Despite this overlap they resolve the identity on the oscillator Hilbert space,
  $
    (1/pi) integral_(bb(C)) |alpha⟩⟨alpha| dif^2 alpha = hat(1),
  $
  where $dif^2 alpha$ denotes integration over the complex plane.
  This overcompleteness is why coherent states can represent a smooth classical phase-space distribution; the field-theoretic version and its application to optical coherence are developed in *Glauber Coherent States* of *Coherent and Squeezed States*.
]

The states of minimum uncertainty for the oscillator form a wider family than the coherent states.
Applying the squeeze operator $hat(S)(zeta) = exp(1/2(zeta^"*" hat(a)^2 - zeta (hat(a)^†)^2))$ to the vacuum or to a coherent state produces a *squeezed state*, which keeps the minimum uncertainty product $planck/2$ but reduces one quadrature variance below $l^2/2$ at the expense of the conjugate one.
The coherent states are the special case of equal quadrature variances; the general squeezed states, their generation and their role in quantum optics are treated in *Squeezed States* and *Coherent and Squeezed States* of the optics notebook.

== Applications: Molecules and Phonons // 应用：双原子分子与声子

The harmonic oscillator is not only a solvable model; it is the effective theory of small oscillations around any stable equilibrium.
Two standard realisations are the vibrational motion of diatomic molecules and the collective vibrations of crystal lattices.

For a diatomic molecule with atomic masses $m_1$, $m_2$ and positions $x_1$, $x_2$, the centre-of-mass and relative coordinates separate.
The relative motion is governed by the reduced mass
#eq[$
  mu = (m_1 m_2)/(m_1 + m_2)
$] <eq:molecular-reduced-mass>
and by an effective potential $U(r)$ that depends on the internuclear separation $r = abs(x_2 - x_1)$.
The function $U$ has a minimum at the equilibrium separation $r_0$, with $U'(r_0) = 0$.
Expanding about $r_0$ according to @eq:ho-taylor gives, with $y = r - r_0$ and $k = U''(r_0)$,
#eq[$
  U(r_0 + y) = U(r_0) + (1/2) mu omega^2 y^2 + O(y^3), quad omega = sqrt(k/mu),
$] <eq:molecular-potential>
so the vibrational Hamiltonian is approximately that of an oscillator of mass $mu$ and frequency $omega$.
Its levels are
#eq[$
  E_v = (v + 1/2) planck omega, quad v = 0, 1, 2, dots.c
$] <eq:molecular-levels>
where $v$ is the vibrational quantum number; the total vibrational energy $U(r_0) + E_v$ is negative when the dissociation limit $U(oo)$ is taken as zero.

The electric dipole moment of the molecule depends on the separation, $d(r)$.
Expanding $d(r_0 + y) = d(r_0) + d'(r_0) y + dots.c$, the transition matrix element between vibrational levels is proportional to $d'(r_0)⟨v'|y|v⟩$ plus higher-order terms.
By the selection rule @eq:ho-x-matrix, the matrix element $⟨v'|y|v⟩$ is nonzero only for $v' = v plus.minus 1$; in the harmonic approximation the molecule therefore absorbs or emits radiation only at the fundamental frequency
#eq[$
  omega = 2 pi nu, quad planck omega = h nu.
$] <eq:molecular-fundamental>
Anharmonic terms in $U$ and the nonlinearity of $d(r)$ produce weaker overtones with $v' = v plus.minus 2, 3, dots.c$, which are observed as small corrections to the harmonic spectrum.
For a homonuclear diatomic molecule such as $N_2$, symmetry makes $d'(r_0) = 0$, so the vibrational fundamental is infrared inactive; in a heteronuclear molecule such as HCl, $d'(r_0) != 0$ and the fundamental is strongly infrared active.
The transition probabilities and the detailed derivation of the dipole selection rule belong to *Time-Dependent Perturbation Theory and Radiation*; here the ladder-operator rule @eq:ho-x-matrix already explains the harmonic selection rule.

The lowest vibrational level has energy $planck omega/2$ above the minimum of $U$.
This *zero-point energy* means that the nuclei never rest at the equilibrium separation and that the dissociation energy measured from the ground state is
#eq[$
  D_0 = D_e - (1/2) planck omega + dots.c,
$] <eq:molecular-dissociation>
where $D_e = U(oo) - U(r_0)$ is the depth of the potential well and the dots include anharmonic corrections.
Replacing an atom by a heavier isotope changes $mu$ and hence $omega prop mu^(-1/2)$, which shifts both the vibrational frequency and the zero-point energy; this isotope effect is a direct spectroscopic signature of the quantum oscillator.

#example(name: "Vibrational frequency of hydrogen chloride")[
  For a hydrogen chloride molecule, the fundamental vibrational wavenumber is $tilde(nu) approx 2886 upright("cm")^(-1)$.
  The oscillator quantum is
  $
    planck omega = h c tilde(nu) approx 0.36 upright("eV").
  $
  With $mu approx 0.98 upright("u") approx 1.63 times 10^(-27) upright("kg")$, the angular frequency is $omega = 2 pi c tilde(nu) approx 5.4 times 10^(14) upright("s")^(-1)$ and the force constant is
  $
    k = mu omega^2 approx 4.8 times 10^2 upright("N") dot upright("m")^(-1).
  $
  The zero-point energy is $planck omega/2 approx 0.18 upright("eV")$, which is several percent of the bond dissociation energy; replacing hydrogen by deuterium changes $mu$ and shifts the absorption band to lower wavenumber.
] <ex:hcl-vibration>

In a crystal the atoms oscillate about their equilibrium lattice sites, and the harmonic approximation around the crystal equilibrium leads to a set of decoupled normal modes.
Each normal mode labelled by a branch $s$ and a wave vector $bold(q)$ behaves as an independent harmonic oscillator of frequency $omega_(s)(bold(q))$, so the vibrational energy levels of the crystal are
#eq[$
  E = sum_(s, bold(q)) planck omega_(s)(bold(q))(n_(s,bold(q)) + 1/2), quad n_(s,bold(q)) = 0, 1, 2, dots.c
$] <eq:phonon-spectrum>
A quantum of excitation of mode $(s, bold(q))$ is called a *phonon*; it carries energy $planck omega_(s)(bold(q))$ and crystal momentum $planck bold(q)$.
The zero-point term $sum planck omega/2$ is the energy of the lattice vibrations at absolute zero and cannot be removed by cooling; it contributes to the stability of the crystal and to the zero-point motion of the atoms.

The thermal average of an oscillator follows from the canonical distribution over its equally spaced levels.
For a single oscillator of frequency $omega$ the partition function is
$
  Z = sum_(n=0)^oo e^(-β planck omega(n + 1/2)) = (e^(-β planck omega/2))/(1 - e^(-β planck omega)), quad β = 1/(k_B T),
$
where $k_B$ is the Boltzmann constant, and the mean energy is $⟨E⟩ = - (partial ln Z)/(partial β)$.
The derivative gives
#eq[$
  ⟨E⟩ = planck omega(1/2 + 1/(e^(planck omega/(k_B T)) - 1)),
$] <eq:oscillator-thermal-energy>
in agreement with the Bose–Einstein occupation of a harmonic mode with zero chemical potential.
For a solid containing one mole of atoms, the classical equipartition value is $3 R$; the Einstein model approximates all $3 N_A$ modes by a single frequency $omega_E$ and gives the molar heat capacity
#eq[$
  C_V = 3 R (x_E)^2 (e^(x_E))/(e^(x_E) - 1)^2, quad x_E = (planck omega_E)/(k_B T).
$] <eq:einstein-heat-capacity>

#proposition(name: "Einstein Heat Capacity of a Harmonic Solid")[
  Under the harmonic approximation with a single frequency $omega_E$, the molar isochoric heat capacity of a monatomic solid is given by @eq:einstein-heat-capacity.
  It tends to the Dulong–Petit value $3 R$ for $k_B T >> planck omega_E$ and decreases exponentially for $k_B T << planck omega_E$.
] <prop:einstein-heat-capacity>

#proof(name: "of the Einstein heat capacity")[
  Differentiating @eq:oscillator-thermal-energy with respect to $T$ at constant volume gives the heat capacity of one oscillator (the constant zero-point term drops out of the derivative),
  $
    c_V = (dif⟨E⟩)/(dif T) = k_B (x)^2 (e^x)/(e^x - 1)^2, quad x = (planck omega)/(k_B T).
  $
  Multiplying by the number $3 N_A$ of oscillators in one mole of a monatomic solid, using $N_A k_B = R$, gives @eq:einstein-heat-capacity.
  For $x -> 0$ one has $e^x - 1 approx x$, so $x^2 e^x/(e^x - 1)^2 -> 1$ and $C_V -> 3 R$; for $x -> oo$ the factor behaves as $x^2 e^(-x)$ and tends to zero exponentially.
]

The Einstein model reproduces the Dulong–Petit law at high temperature but predicts an exponential freeze-out at low temperature.
The Debye model replaces the single frequency by the acoustic dispersion $omega = c_s q$ of the normal modes up to a cutoff and yields the observed $T^3$ law; the quantisation of lattice modes as phonons and the statistical derivation of the Debye heat capacity are given in *Phonons and Quantum Theory of Heat* of the thermodynamics notebook.

Chapter 7 has solved the harmonic oscillator by power series and by ladder operators, displayed its equally spaced spectrum and Gaussian ground state, constructed the coherent states that follow the classical orbit and applied the oscillator to molecular vibrations and lattice heat capacity.
The next chapter develops the angular momentum algebra, which uses the same ladder-operator method for the rotation group, and the following chapter uses the oscillator and angular momentum together to construct the hydrogen atom.

= Angular Momentum and Central Potentials <ch:angular-momentum-and-central-potentials> // 角动量与中心势

Chapters 6 and 7 solved one-dimensional potentials; atoms, nuclei and molecules are three-dimensional, and their dominant interactions depend only on the distance from a common centre.
A potential $V(r)$ that depends only on $r = abs(bold(r))$ is called a *central potential*; its rotation symmetry separates the stationary Schrödinger equation into a radial part and an angular part.

The route is five sections.
*Separation of Variables in Spherical Coordinates* writes the Laplacian in spherical coordinates and separates the radial and angular variables.
*Angular Momentum Operators* introduces the orbital angular momentum operators, their commutation algebra and the ladder operators $hat(L)_+$, $hat(L)_-$.
*Eigenvalues and Spherical Harmonics* derives the eigenvalues $planck^2 ℓ(ℓ+1)$ and $planck m$, constructs the spherical harmonics and explains the vector model.
*The Radial Equation and Effective Potential* reduces the radial problem to a one-dimensional half-line equation with a centrifugal barrier.
*Three-Dimensional Wells and Degeneracy* solves the spherical infinite well and connects degeneracy to rotational symmetry.

The framework developed here is used by *The Hydrogen Atom* in the next chapter, by the partial-wave analysis of *Scattering Theory* and by the general symmetry discussion of *Rotation Symmetry and Angular Momentum*.

== Separation of Variables in Spherical Coordinates // 球坐标下的分离变量

A central potential depends only on the radial coordinate:
#eq[$
  V(bold(r)) = V(r), quad r = abs(bold(r)).
$] <eq:central-potential>
The Hamiltonian is therefore
#eq[$
  hat(H) = (hat(bold(p))^2)/(2 m) + V(r) = - (planck^2)/(2 m) Δ + V(r),
$] <eq:central-hamiltonian>
where $Δ$ is the three-dimensional Laplacian in the coordinate representation @eq:coordinate-operators.

Introduce spherical coordinates
#eq[$
  x = r sin θ cos φ, quad y = r sin θ sin φ, quad z = r cos θ,
$] <eq:spherical-coordinates>
with $r in [0, oo)$, $θ in [0, π]$ and $φ in [0, 2 π)$.
The volume element is
#eq[$
  dif^3 r = r^2 sin θ dif r dif θ dif φ = r^2 dif r dif Ω, quad dif Ω = sin θ dif θ dif φ.
$] <eq:spherical-volume>
In these coordinates the Laplacian is
#eq[$
  Δ = (1)/(r^2) (partial)/(partial r)(r^2 (partial)/(partial r))
  + (1)/(r^2 sin θ) (partial)/(partial θ)(sin θ (partial)/(partial θ))
  + (1)/(r^2 sin^2 θ) (partial^2)/(partial φ^2).
$] <eq:spherical-laplacian>
The last two terms form the angular Laplacian, while the first is the radial part.

Substitute the separated ansatz
#eq[$
  ψ(r, θ, φ) = R(r) Y(θ, φ)
$] <eq:central-ansatz>
into the stationary equation @eq:time-independent-schrodinger with the Hamiltonian @eq:central-hamiltonian.
Dividing by $R Y$ and multiplying by $r^2$ gives
#eq[$
  (1)/(R) (dif)/(dif r)(r^2 (dif R)/(dif r)) + (2 m r^2)/(planck^2)(E - V(r)) = - (1)/(Y) [ (1)/(sin θ) (partial)/(partial θ)(sin θ (partial Y)/(partial θ)) + (1)/(sin^2 θ) (partial^2 Y)/(partial φ^2) ] = λ.
$] <eq:central-separation>
The left-hand side depends only on $r$ and the right-hand side only on the angles, so both equal a constant $λ$.
The radial and angular equations are therefore
#eq[$
  (1)/(r^2) (dif)/(dif r)(r^2 (dif R)/(dif r)) + [ (2 m)/(planck^2)(E - V(r)) - (λ)/(r^2) ] R = 0,
$] <eq:radial-equation-general>
#eq[$
  (1)/(sin θ) (partial)/(partial θ)(sin θ (partial Y)/(partial θ)) + (1)/(sin^2 θ) (partial^2 Y)/(partial φ^2) + λ Y = 0.
$] <eq:angular-equation-general>

The separation constant is fixed by the boundary conditions on the sphere.
The angular function must be single-valued, $Y(θ, φ + 2 π) = Y(θ, φ)$, and regular at the poles $θ = 0$ and $θ = π$; these conditions quantise $λ$ to
$
  λ = ℓ(ℓ+1), quad ℓ = 0, 1, 2, dots.c
$
where $ℓ$ is the *orbital angular momentum quantum number*.
For each $ℓ$ the equation in $φ$ produces the *magnetic quantum number* $m = -ℓ, -ℓ+1, dots, ℓ$, and the angular solutions are the spherical harmonics $Y_(ℓ)^(m)(θ, φ)$ constructed in *Eigenvalues and Spherical Harmonics*.
The radial function must be regular at $r = 0$ and normalisable at infinity; these conditions determine the allowed energies for a given $V(r)$ and $ℓ$.

#proposition(name: "Separation of Variables for a Central Potential")[
  For any central potential $V(r)$, the stationary states of @eq:time-independent-schrodinger can be chosen in the factorised form @eq:central-ansatz, where $R$ and $Y$ solve @eq:radial-equation-general and @eq:angular-equation-general with a common separation constant $λ$.
  The angular problem is independent of $V(r)$; its regular single-valued solutions exist only for $λ = ℓ(ℓ+1)$ with $ℓ = 0, 1, 2, dots.c$, and are labelled by $m = -ℓ, dots, ℓ$.
  The full normalisation is the product of radial and angular normalisations:
  #eq[$
    integral_0^oo abs(R(r))^2 r^2 dif r = 1, quad integral abs(Y(θ, φ))^2 dif Ω = 1,
  $] <eq:central-normalisation>
  for bound states.
] <prop:central-separation>

#proof(name: "of the separation for central potentials")[
  Substituting @eq:central-ansatz into @eq:time-independent-schrodinger with @eq:spherical-laplacian and dividing by $R Y$ yields @eq:central-separation.
  Since the two sides depend on independent variables, both are equal to a constant $λ$, which produces @eq:radial-equation-general and @eq:angular-equation-general.
  The angular operator is the negative of the angular part of the Laplacian on the sphere, a self-adjoint Sturm–Liouville operator on $L^2(S^2)$; its eigenfunctions are required to be single-valued and regular at the poles, which gives the discrete spectrum $λ = ℓ(ℓ+1)$ derived in *Eigenvalues and Spherical Harmonics*.
  The volume element @eq:spherical-volume factorises, so the three-dimensional normalisation splits into the product @eq:central-normalisation.
]

A crucial consequence is that the angular equation contains no trace of $V(r)$.
For a fixed $ℓ$, all $2 ℓ + 1$ values of $m$ therefore share the same radial equation and the same energy; every bound level of every central potential has at least a $2 ℓ + 1$ degeneracy.
This degeneracy is the first example of the relation between symmetry and degeneracy: the rotation invariance of $V(r)$ forces it, and the systematic theory is given in *Rotation Symmetry and Angular Momentum*.
Additional degeneracy between different $ℓ$ values is not generic for central potentials; the Coulomb potential of *The Hydrogen Atom* is the notable exception.

== Angular Momentum Operators // 角动量算符

Classically the orbital angular momentum is $bold(L) = bold(r) times bold(p)$.
In quantum mechanics the position and momentum vectors become Hermitian operators satisfying @eq:canonical-commutator, and the orbital angular momentum operator is their cross product:
#eq[$
  hat(bold(L)) = hat(bold(r)) times hat(bold(p)) = -"i" planck bold(r) times nabla.
$] <eq:angular-momentum-operator>
Its Cartesian components are
#eq[$
  hat(L)_x = hat(y) hat(p)_z - hat(z) hat(p)_y, quad hat(L)_y = hat(z) hat(p)_x - hat(x) hat(p)_z, quad hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x,
$] <eq:angular-momentum-components>
or, in the coordinate representation,
#eq[$
  hat(L)_x = -"i" planck (y (partial)/(partial z) - z (partial)/(partial y)), quad hat(L)_y = -"i" planck (z (partial)/(partial x) - x (partial)/(partial z)), quad hat(L)_z = -"i" planck (x (partial)/(partial y) - y (partial)/(partial x)).
$] <eq:angular-momentum-cartesian>
Each component is Hermitian, as follows from the Hermiticity of $hat(bold(r))$ and $hat(bold(p))$ and the antisymmetry of the cross product.

In spherical coordinates the components take the compact forms
#eq[$
  hat(L)_z = -"i" planck (partial)/(partial φ),
$] <eq:lz-spherical>
#eq[$
  hat(L)^2 = -planck^2 [ (1)/(sin θ) (partial)/(partial θ)(sin θ (partial)/(partial θ)) + (1)/(sin^2 θ) (partial^2)/(partial φ^2) ],
$] <eq:l2-spherical>
and
#eq[$
  hat(L)_+ = planck e^("i" φ)((partial)/(partial θ) + "i" cot θ (partial)/(partial φ)), quad hat(L)_- = -planck e^(-"i" φ)((partial)/(partial θ) - "i" cot θ (partial)/(partial φ)),
$] <eq:lpm-spherical>
where $hat(L)_+$ and $hat(L)_-$ are the ladder operators defined below.
The expression @eq:l2-spherical is exactly $-planck^2$ times the angular part of @eq:spherical-laplacian, so the angular equation @eq:angular-equation-general is the eigenvalue equation of $hat(L)^2$ with eigenvalue $planck^2 λ$.

#proposition(name: "Angular Momentum Commutation Relations")[
  The Cartesian components of the orbital angular momentum satisfy
  #eq[$
    [hat(L)_x, hat(L)_y] = "i" planck hat(L)_z, quad [hat(L)_y, hat(L)_z] = "i" planck hat(L)_x, quad [hat(L)_z, hat(L)_x] = "i" planck hat(L)_y,
  $] <eq:angular-commutators>
  and the Casimir operator $hat(L)^2 = hat(L)_x^2 + hat(L)_y^2 + hat(L)_z^2$ commutes with every component:
  #eq[$
    [hat(L)^2, hat(L)_i] = 0, quad i = x, y, z.
  $] <eq:l2-commutator>
  No two distinct components commute with each other, so $L_x$, $L_y$ and $L_z$ cannot be measured simultaneously; $hat(L)^2$ and one component, conventionally $hat(L)_z$, can.
] <prop:angular-commutators>

#proof(name: "of the angular momentum commutators")[
  Start from @eq:angular-momentum-components and the canonical relations $[hat(x)_i, hat(p)_j] = "i" planck delta_(i j)$ together with $[hat(x)_i, hat(x)_j] = [hat(p)_i, hat(p)_j] = 0$.
  A direct expansion gives, for example,
  $
    [hat(L)_x, hat(L)_y] = [hat(y) hat(p)_z - hat(z) hat(p)_y, hat(z) hat(p)_x - hat(x) hat(p)_z] = "i" planck(hat(x) hat(p)_y - hat(y) hat(p)_x) = "i" planck hat(L)_z,
  $
  and the other two relations follow by cyclic permutation of $x, y, z$.
  Finally,
  $
    [hat(L)^2, hat(L)_x] = [hat(L)_y^2, hat(L)_x] + [hat(L)_z^2, hat(L)_x] = hat(L)_y [hat(L)_y, hat(L)_x] + [hat(L)_y, hat(L)_x] hat(L)_y + hat(L)_z [hat(L)_z, hat(L)_x] + [hat(L)_z, hat(L)_x] hat(L)_z,
  $
  and substituting $[hat(L)_y, hat(L)_x] = -"i" planck hat(L)_z$ and $[hat(L)_z, hat(L)_x] = "i" planck hat(L)_y$ shows that the two terms cancel; the same applies to $hat(L)_y$ and $hat(L)_z$.
]

#definition(name: "Angular Momentum Ladder Operators")[
  The *raising* and *lowering* operators are
  #eq[$
    hat(L)_+ = hat(L)_x + "i" hat(L)_y, quad hat(L)_- = hat(L)_x - "i" hat(L)_y,
  $] <eq:angular-ladder-def>
  so that $hat(L)_+^† = hat(L)_-$ and
  #eq[$
    hat(L)_x = (hat(L)_+ + hat(L)_-)/(2), quad hat(L)_y = (hat(L)_+ - hat(L)_-)/(2 "i").
  $] <eq:angular-cartesian-ladder>
  They satisfy
  #eq[$
    [hat(L)_z, hat(L)_+] = planck hat(L)_+, quad [hat(L)_z, hat(L)_-] = -planck hat(L)_-, quad [hat(L)_+, hat(L)_-] = 2 planck hat(L)_z,
  $] <eq:angular-ladder-commutators>
  and, together with $hat(L)_z$, obey the identity
  #eq[$
    hat(L)^2 = hat(L)_z^2 + (1/2)(hat(L)_+ hat(L)_- + hat(L)_- hat(L)_+) = hat(L)_z^2 + hat(L)_+ hat(L)_- - planck hat(L)_z = hat(L)_z^2 + hat(L)_- hat(L)_+ + planck hat(L)_z.
  $] <eq:angular-l2-identity>
] <def:angular-ladder>

#proof(name: "of the ladder commutation relations")[
  Using the definition @eq:angular-ladder-def and the commutators @eq:angular-commutators,
  $
    [hat(L)_z, hat(L)_+] = [hat(L)_z, hat(L)_x] + "i" [hat(L)_z, hat(L)_y] = "i" planck hat(L)_y + "i" (-"i" planck hat(L)_x) = planck(hat(L)_x + "i" hat(L)_y) = planck hat(L)_+,
  $
  and the commutator with $hat(L)_-$ is obtained by changing the sign of $"i"$.
  The commutator $[hat(L)_+, hat(L)_-]$ follows from the same algebra.
  Expanding the product $hat(L)_+ hat(L)_- = (hat(L)_x + "i" hat(L)_y)(hat(L)_x - "i" hat(L)_y)$ gives
  $
    hat(L)_+ hat(L)_- = hat(L)_x^2 + hat(L)_y^2 - "i" [hat(L)_x, hat(L)_y] = hat(L)^2 - hat(L)_z^2 + planck hat(L)_z,
  $
  which is the first identity in @eq:angular-l2-identity; the corresponding expansion of $hat(L)_- hat(L)_+$ gives the third, and averaging them gives the second.
]

The commutation relations of this section are the quantum version of the classical Poisson-bracket algebra of angular momentum.
Because $hat(L)^2$ commutes with each component, it commutes with $hat(L)_z$ and with the ladder operators, so the ladder operators change the $z$-component without changing the total angular momentum.
This structure is exploited in *Eigenvalues and Spherical Harmonics* to obtain the spectrum of angular momentum algebraically, before solving the differential equation for the spherical harmonics.

== Eigenvalues and Spherical Harmonics // 本征值与球谐函数

The angular equation @eq:angular-equation-general contains no parameter of the potential; its spectrum is therefore a universal property of rotations.
Separating $Y(θ, φ) = Θ(θ) Φ(φ)$ and multiplying @eq:angular-equation-general by $sin^2 θ/(Θ Φ)$ gives
#eq[$
  (dif^2 Φ)/(dif φ^2) = -m^2 Φ,
$] <eq:azimuthal-equation>
#eq[$
  (1)/(sin θ) (dif)/(dif θ)(sin θ (dif Θ)/(dif θ)) + [ λ - (m^2)/(sin^2 θ) ] Θ = 0,
$] <eq:polar-equation>
where $m^2$ is the separation constant.
Single-valuedness on the circle requires $Φ(φ + 2 π) = Φ(φ)$, so $m$ must be an integer and
#eq[$
  Φ_(m)(φ) = (1)/(sqrt(2 π)) e^("i" m φ), quad m = 0, plus.minus 1, plus.minus 2, dots.c
$] <eq:azimuthal-solutions>
The polar equation @eq:polar-equation is regular only for $λ = ℓ(ℓ+1)$ with integer $ℓ >= abs(m)$; its solutions are the associated Legendre functions below.

The same spectrum follows algebraically from the commutation relations of *Angular Momentum Operators*, and the algebraic derivation also produces the ladder matrix elements.

#proposition(name: "Spectrum of Orbital Angular Momentum")[
  The Hermitian operators $hat(L)^2$ and $hat(L)_z$ possess simultaneous orthonormal eigenstates $|ℓ, m⟩$ with
  #eq[$
    hat(L)^2 |ℓ, m⟩ = planck^2 ℓ(ℓ + 1) |ℓ, m⟩, quad hat(L)_z |ℓ, m⟩ = planck m |ℓ, m⟩,
  $] <eq:angular-eigenvalues>
  where $ℓ = 0, 1, 2, dots.c$ and $m = -ℓ, -ℓ + 1, dots, ℓ$.
  For each $|ℓ, m⟩$ the ladder operators act as
  #eq[$
    hat(L)_+ |ℓ, m⟩ = planck sqrt((ℓ - m)(ℓ + m + 1)) |ℓ, m + 1⟩,
  $] <eq:ladder-angular-plus>
  #eq[$
    hat(L)_- |ℓ, m⟩ = planck sqrt((ℓ + m)(ℓ - m + 1)) |ℓ, m - 1⟩.
  $] <eq:ladder-angular-minus>
  The states with different $m$ at fixed $ℓ$ are degenerate in $hat(L)^2$ and, for any central potential, in the Hamiltonian.
] <prop:angular-spectrum>

#block(breakable: false)[
  #proof(name: "of the orbital-angular-momentum spectrum")[
    Since $[hat(L)^2, hat(L)_z] = 0$ by @eq:l2-commutator, Hermitian operators admit a common orthonormal eigenbasis, as in #link(<thm:commuting-observables>)[*Commuting Operators and Common Eigenbasis*]; write the eigenvalues as $planck^2 λ$ and $planck m$.
    In spherical coordinates @eq:lz-spherical gives $hat(L)_z = -"i" planck (partial)/(partial φ)$, so the eigenfunction of $hat(L)_z$ is proportional to $e^("i" m φ)$; single-valuedness under $φ -> φ + 2 π$ forces $m in bb(Z)$.

    From @eq:angular-ladder-commutators,
    $
      hat(L)_z hat(L)_+ |ℓ, m⟩ = (hat(L)_+ hat(L)_z + planck hat(L)_+) |ℓ, m⟩ = planck(m + 1) hat(L)_+ |ℓ, m⟩,
    $
    and similarly $hat(L)_z hat(L)_- |ℓ, m⟩ = planck(m - 1) hat(L)_- |ℓ, m⟩$; the ladder operators shift $m$ by one unit while preserving $λ$ because $[hat(L)^2, hat(L)_±] = 0$.
    The norms of the ladder states are obtained from @eq:angular-l2-identity:
    $
      ||hat(L)_+ |ℓ, m⟩||^2 = ⟨ℓ, m|hat(L)_- hat(L)_+ |ℓ, m⟩ = planck^2 [λ - m(m + 1)],
    $
    $
      ||hat(L)_- |ℓ, m⟩||^2 = ⟨ℓ, m|hat(L)_+ hat(L)_- |ℓ, m⟩ = planck^2 [λ - m(m - 1)].
    $
    Both must be nonnegative, so $λ >= m(m + 1)$ for all accessible $m$ in the ladder.
    Since $λ$ is fixed while $m$ changes by integers, the ladder must terminate: there is a highest state $|ℓ, ℓ⟩$ with $hat(L)_+ |ℓ, ℓ⟩ = 0$, giving $λ = ℓ(ℓ + 1)$, and a lowest state $|ℓ, -ℓ⟩$ with $hat(L)_- |ℓ, -ℓ⟩ = 0$, giving the same value with $m = -ℓ$.
    The value $ℓ = m_"max" = abs(m_"min")$ is an eigenvalue of $m$ and is therefore an integer; the allowed $m$ run through $-ℓ, -ℓ + 1, dots, ℓ$, a total of $2 ℓ + 1$ states.
    Applying $hat(L)_+$ to $|ℓ, m⟩$ and $hat(L)_-$ to $|ℓ, m⟩$, the squared norms above give the coefficients in @eq:ladder-angular-plus and @eq:ladder-angular-minus, up to phases that are fixed by the Condon–Shortley convention of @eq:spherical-harmonics-definition.
    The differential equation @eq:polar-equation has regular solutions precisely for these values and realizes every $ℓ$; the explicit solutions are constructed next.
  ]
]

The algebraic spectrum allows integer $ℓ$ and half-integer $ℓ$; for the orbital angular momentum the single-valuedness of $e^("i" m φ)$ retains only integer $ℓ$.
Half-integer values will reappear as the spin in *Spin*, where the internal state is not described by a single-valued function of $φ$.

For fixed $m$, the substitution $x = cos θ$ turns @eq:polar-equation into the associated Legendre equation.
Its regular solutions on $[-1, 1]$ exist only when $λ = ℓ(ℓ+1)$ with $ℓ >= abs(m)$, and are the associated Legendre functions $P_(ℓ)^(m)(x)$.

#definition(name: "Legendre Polynomials and Spherical Harmonics")[
  The *Legendre polynomial* $P_(ℓ)$ of degree $ℓ$ and the associated Legendre function $P_(ℓ)^(m)$ are defined for $m >= 0$ by
  #eq[$
    P_(ℓ)(x) = (1)/(2^ℓ ℓ!) (dif^ℓ)/(dif x^ℓ)(x^2 - 1)^ℓ, quad P_(ℓ)^(m)(x) = (-1)^m (1 - x^2)^(m/2) (dif^m)/(dif x^m) P_(ℓ)(x).
  $] <eq:associated-legendre>
  The *spherical harmonics* are
  #eq[$
    Y_(ℓ)^(m)(θ, φ) = sqrt((2 ℓ + 1)/(4 π) ((ℓ - m)!)/((ℓ + m)!)) P_(ℓ)^(m)(cos θ) e^("i" m φ), quad 0 <= m <= ℓ,
  $] <eq:spherical-harmonics-definition>
  and for negative $m$ they are defined by
  #eq[$
    Y_(ℓ)^(-m)(θ, φ) = (-1)^m overline(Y_(ℓ)^(m)(θ, φ)).
  $] <eq:spherical-harmonics-negative>
] <def:spherical-harmonics>

#proposition(name: "Orthonormality and Completeness of Spherical Harmonics")[
  The spherical harmonics satisfy the orthonormality relation
  #eq[$
    integral overline(Y_(ℓ')^(m')(Ω)) Y_(ℓ)^(m)(Ω) dif Ω = delta_(ℓ' ℓ) delta_(m' m),
  $] <eq:spherical-orthonormality>
  and are the simultaneous eigenfunctions
  #eq[$
    hat(L)^2 Y_(ℓ)^(m) = planck^2 ℓ(ℓ + 1) Y_(ℓ)^(m), quad hat(L)_z Y_(ℓ)^(m) = planck m Y_(ℓ)^(m),
  $] <eq:spherical-eigen>
  #eq[$
    hat(L)_+ Y_(ℓ)^(m) = planck sqrt((ℓ - m)(ℓ + m + 1)) Y_(ℓ)^(m + 1),
  $] <eq:spherical-ladder-plus>
  #eq[$
    hat(L)_- Y_(ℓ)^(m) = planck sqrt((ℓ + m)(ℓ - m + 1)) Y_(ℓ)^(m - 1).
  $] <eq:spherical-ladder-minus>
  They form a complete orthonormal basis of $L^2(S^2)$: every square-integrable function $f$ on the sphere has the expansion
  #eq[$
    f(θ, φ) = sum_(ℓ=0)^oo sum_(m=-ℓ)^ℓ c_(ℓ m) Y_(ℓ)^(m)(θ, φ), quad c_(ℓ m) = integral overline(Y_(ℓ)^(m)(Ω)) f(Ω) dif Ω,
  $] <eq:spherical-expansion>
  convergent in the $L^2(S^2)$ norm.
] <prop:spherical-harmonics>

#proof(name: "of spherical-harmonic orthonormality and completeness")[
  Integrating $overline(Y_(ℓ')^(m')) Y_(ℓ)^(m)$ over the sphere first in $φ$ gives $2 π delta_(m' m)$ from the orthogonality of $e^("i" m φ)$ on $[0, 2 π]$.
  The remaining θ integral is the Sturm–Liouville orthogonality of $P_(ℓ)^(m)(cos θ)$ with weight $sin θ$:
  $
    integral_(-1)^1 P_(ℓ')^(m)(x) P_(ℓ)^(m)(x) dif x = (2)/(2 ℓ + 1) ((ℓ + m)!)/((ℓ - m)!) delta_(ℓ' ℓ),
  $
  which follows from the associated Legendre equation and the boundary conditions at $x = plus.minus 1$.
  Combining this with the normalization factor in @eq:spherical-harmonics-definition yields @eq:spherical-orthonormality.

  The eigenvalue equations @eq:spherical-eigen follow by inserting @eq:spherical-harmonics-definition into @eq:angular-equation-general, which is equivalent to $hat(L)^2 Y = planck^2 ℓ(ℓ + 1) Y$ by @eq:l2-spherical, and by applying $hat(L)_z = -"i" planck (partial)/(partial φ)$; the ladder relations follow from the algebraic coefficients @eq:ladder-angular-plus and @eq:ladder-angular-minus, with phases fixed by the Condon–Shortley choice.
  Finally, @eq:spherical-eigen is the eigenvalue problem of the self-adjoint operator $hat(L)^2$ on the compact sphere; the spectral theorem gives a complete orthonormal set, which is precisely the set @eq:spherical-expansion.
]

For $ℓ = 0$ the only function is the constant $Y_(0)^(0) = 1/sqrt(4 π)$.
For $ℓ = 1$ the three functions are $Y_(1)^(0) = sqrt(3/(4 π)) cos θ$ and $Y_(1)^(plus.minus 1) = minus.plus sqrt(3/(8 π)) sin θ e^(plus.minus "i" φ)$; their real combinations are proportional to $x/r$, $y/r$ and $z/r$.
For $ℓ = 2$ the five functions include $Y_(2)^(0) = sqrt(5/(16 π))(3 cos^2 θ - 1)$; the complete list of five is obtained from @eq:spherical-harmonics-definition and @eq:spherical-harmonics-negative.

#example(name: "Lowest spherical harmonics")[
  Using $P_(0) = 1$, $P_(1)(x) = x$ and $P_(2)(x) = (1/2)(3 x^2 - 1)$ in @eq:associated-legendre gives
  $
    Y_(0)^(0)(θ, φ) = (1)/(sqrt(4 π)), quad Y_(1)^(0)(θ, φ) = sqrt((3)/(4 π)) cos θ,
  $
  $
    Y_(1)^(plus.minus 1)(θ, φ) = minus.plus sqrt((3)/(8 π)) sin θ e^(plus.minus "i" φ), quad Y_(2)^(0)(θ, φ) = sqrt((5)/(16 π))(3 cos^2 θ - 1).
  $
  The functions with $m != 0$ are complex; the real combinations
  $
    (Y_(1)^(-1) - Y_(1)^(1))/sqrt(2) prop sin θ cos φ, quad "i"(Y_(1)^(-1) + Y_(1)^(1))/sqrt(2) prop sin θ sin φ
  $
  are proportional to the Cartesian directions $x/r$ and $y/r$, while $Y_(1)^(0)$ is proportional to $z/r$.
] <ex:lowest-spherical-harmonics>

The reflection $θ -> π - θ$, $φ -> φ + π$ maps the direction $bold(r)$ to $-bold(r)$ and multiplies the spherical harmonics by $(-1)^ℓ$:
#eq[$
  Y_(ℓ)^(m)(π - θ, φ + π) = (-1)^ℓ Y_(ℓ)^(m)(θ, φ).
$] <eq:spherical-parity>
This parity will be used in *Parity and Time Reversal* to classify atomic states and to derive electric-dipole selection rules; it depends only on $ℓ$, not on $m$.

#note(title: "The vector model of angular momentum")[
  A simultaneous eigenstate $|ℓ, m⟩$ has sharp total angular momentum and sharp $z$-component:
  $
    abs(bold(L)) = planck sqrt(ℓ(ℓ + 1)), quad L_z = planck m, quad cos θ = (m)/(sqrt(ℓ(ℓ + 1))).
  $
  For $ℓ >= 1$, since $abs(m) <= ℓ < sqrt(ℓ(ℓ + 1))$, the vector can never point along the $z$-axis; its projection is quantised while the transverse components $L_x$, $L_y$ are uncertain because they do not commute with $L_z$.
  For $ℓ = 1$ the vector has length $sqrt(2) planck$ and projections $-planck$, $0$, $planck$, forming the three cone angles with cosines $-1/sqrt(2)$, $0$, $1/sqrt(2)$.
  The picture of a vector precessing on a cone about the $z$-axis is a semi-classical representation of @eq:angular-eigenvalues, not a literal orbit; the quantum uncertainty of the transverse components is essential.
] <note:vector-model>

== The Radial Equation and Effective Potential // 径向方程与有效势

The radial equation @eq:radial-equation-general still contains the first derivative of $R$.
The substitution
#eq[$
  u(r) = r R(r)
$] <eq:radial-substitution>
removes this term and turns the radial problem into a one-dimensional Schrödinger equation on the half-line $r > 0$.

#proposition(name: "Radial Reduction and Boundary Conditions")[
  With $u(r) = r R(r)$, the radial equation @eq:radial-equation-general becomes
  #eq[$
    - (planck^2)/(2 m) (dif^2 u)/(dif r^2) + V_"eff"(r) u = E u, quad V_"eff"(r) = V(r) + (planck^2 ℓ(ℓ + 1))/(2 m r^2), quad r > 0.
  $] <eq:radial-u-equation>
  The normalisation is $integral_0^oo abs(u(r))^2 dif r = 1$ and the regular boundary condition at the origin is
  #eq[$
    u(0) = 0.
  $] <eq:radial-u-boundary>
  Near the origin a regular solution behaves as
  #eq[$
    u(r) prop r^(ℓ + 1), quad R(r) prop r^ℓ, quad r -> 0.
  $] <eq:radial-origin>
  For a bound state of energy $E < 0$ with $V(r) -> 0$ at infinity, the outer behaviour is
  #eq[$
    u(r) prop e^(-κ r), quad κ = (sqrt(-2 m E))/planck, quad r -> oo.
  $] <eq:radial-infinity>
] <prop:radial-reduction>

#proof(name: "of the radial reduction")[
  With $R = u/r$, one has $R' = u'/r - u/r^2$ and
  $
    (1)/(r^2) (dif)/(dif r)(r^2 (dif R)/(dif r)) = (1)/(r^2) (dif)/(dif r)(r u' - u) = (1)/(r^2)(u' + r u'' - u') = (u'')/(r).
  $
  Substituting into @eq:radial-equation-general and multiplying by $r$ gives @eq:radial-u-equation.
  The second term of $V_"eff"$ is the *centrifugal barrier*, which is absent for $ℓ = 0$ and repulsive for $ℓ >= 1$.

  For the behaviour near $r = 0$, consider the corresponding potential to be less singular than $r^(-2)$; then the $ℓ(ℓ + 1)/r^2$ term dominates the radial equation.
  Trying $u prop r^s$ gives $s(s - 1) = ℓ(ℓ + 1)$, whose solutions are $s = ℓ + 1$ and $s = -ℓ$.
  The second solution gives $R = u/r prop r^(-ℓ - 1)$, which diverges at the origin for every $ℓ >= 0$ and is not square-integrable for $ℓ >= 1$; it is excluded by the regularity condition, and for $ℓ = 0$ it also violates $u(0) = 0$.
  The regular solution is therefore $u prop r^(ℓ + 1)$, which yields $R prop r^ℓ$ and @eq:radial-origin.

  At infinity, if $E < 0$ and $V(r) -> 0$, the equation reduces to $u'' = κ^2 u$ with $κ = sqrt(-2 m E)/planck$; the growing exponential is excluded by normalisability, leaving @eq:radial-infinity.
  For $E > 0$ the large-$r$ equation is instead $u'' + k^2 u = 0$ with $k = sqrt(2 m E)/planck$, and the solutions are oscillatory spherical waves rather than bound states.
]

The boundary condition @eq:radial-u-boundary is not a symmetry condition like the parity condition of a one-dimensional well: it is the requirement that $R = u/r$ remain finite at the origin and that the probability density $abs(R)^2 r^2$ be integrable there.
For $ℓ >= 1$ the centrifugal barrier pushes the wave function away from the origin: the probability density behaves as $r^(2 ℓ)$ near $r = 0$, so only states with $ℓ = 0$ can have a nonzero wave function at the origin.
As $ℓ$ increases, the barrier raises the energy of a state localized at radius $R_0$ approximately by $planck^2 ℓ(ℓ + 1)/(2 m R_0^2)$, which is the quantum analogue of the classical centrifugal kinetic energy.

For a free particle $V = 0$ the regular radial solutions are the spherical Bessel functions $j_(ℓ)(k r)$; the irregular spherical Bessel functions $y_(ℓ)(k r)$ are excluded at the origin.
For $ℓ = 0$ this is particularly simple.

#example(name: "Free particle with ℓ = 0")[
  For $V = 0$ and $ℓ = 0$, @eq:radial-u-equation is $u'' + k^2 u = 0$ with $k = sqrt(2 m E)/planck$.
  The condition $u(0) = 0$ selects $u(r) = A sin(k r)$, so
  $
    R(r) = A (sin(k r))/(r) = A k j_(0)(k r), quad j_(0)(x) = (sin x)/(x).
  $
  The function $R$ is finite at $r = 0$, where it tends to $A k$, and the radial probability density near the origin behaves as $r^2$, as required by @eq:radial-origin for $ℓ = 0$.
  The other independent solution $cos(k r)/r$ diverges at the origin and is not admissible.
] <ex:free-radial-l0>

For attractive well potentials the centrifugal barrier produces a family of bound states whose energies increase with $ℓ$ and whose wave functions are suppressed near the origin as $ℓ$ grows.
In a confined well with a hard wall at $r = a$, the boundary condition becomes $u(a) = 0$, exactly as in a one-dimensional infinite well; this is the content of *Three-Dimensional Wells and Degeneracy*.

== Three-Dimensional Wells and Degeneracy // 三维势阱与简并

A three-dimensional well confines a particle in all directions; the simplest spherical example is the infinite spherical well
#eq[$
  V(r) = cases(
    0 & "for" r < a,
    +oo & "for" r >= a
  ).
$] <eq:spherical-well-potential>
Inside the well $V = 0$, so the radial equation @eq:radial-u-equation reduces to
#eq[$
  - (dif^2 u)/(dif r^2) + (ℓ(ℓ + 1))/(r^2) u = k^2 u, quad k = (sqrt(2 m E))/planck, quad 0 < r < a.
$] <eq:spherical-well-radial-equation>
The regular solutions are expressed through the spherical Bessel functions.

#definition(name: "Spherical Bessel Functions")[
  The *spherical Bessel function* $j_(ℓ)$ of integer order $ℓ >= 0$ is defined by
  #eq[$
    j_(ℓ)(x) = (-x)^ℓ (1/x (dif)/(dif x))^ℓ (sin x)/(x).
  $] <eq:spherical-bessel>
  In particular $j_(0)(x) = (sin x)/x$ and $j_(1)(x) = (sin x)/(x^2) - (cos x)/x$.
  The regular solution of @eq:spherical-well-radial-equation is $u(r) = A r j_(ℓ)(k r)$, hence
  #eq[$
    R(r) = A j_(ℓ)(k r).
  $] <eq:spherical-well-radial>
] <def:spherical-bessel>

The boundary condition at the hard wall is $R(a) = 0$, because the wave function must vanish where the potential becomes infinite.
Thus $j_(ℓ)(k a) = 0$: the allowed wave numbers are determined by the positive zeros $x_(ℓ,n)$ of $j_(ℓ)$:
#eq[$
  j_(ℓ)(x_(ℓ,n)) = 0, quad k_(ℓ,n) = (x_(ℓ,n))/(a), quad n = 1, 2, 3, dots.c
$] <eq:spherical-well-zeros>
The energies are therefore
#eq[$
  E_(ℓ,n) = (planck^2 k_(ℓ,n)^2)/(2 m) = (planck^2 x_(ℓ,n)^2)/(2 m a^2), quad n = 1, 2, 3, dots.c
$] <eq:spherical-well-energies>
and the complete normalised eigenfunctions are
#eq[$
  ψ_(ℓ m n)(r, θ, φ) = N_(ℓ,n) j_(ℓ)((x_(ℓ,n) r)/a) Y_(ℓ)^(m)(θ, φ), quad m = -ℓ, -ℓ + 1, dots, ℓ,
$] <eq:spherical-well-eigenfunctions>
where $N_(ℓ,n)$ is fixed by the radial normalisation
#eq[$
  abs(N_(ℓ,n))^2 integral_0^a abs(j_(ℓ)((x_(ℓ,n) r)/a))^2 r^2 dif r = 1.
$] <eq:spherical-well-normalization>
The integer $n = 1, 2, dots.c$ is the *radial quantum number*; it labels the successive zeros of $j_(ℓ)$ for fixed $ℓ$.

#proposition(name: "Spectrum of the Spherical Infinite Well")[
  The bound states of the spherical infinite well @eq:spherical-well-potential have energies @eq:spherical-well-energies and eigenfunctions @eq:spherical-well-eigenfunctions, labelled by $n = 1, 2, dots.c$, $ℓ = 0, 1, 2, dots.c$ and $m = -ℓ, dots, ℓ$.
  Each level with given $(ℓ, n)$ is $2 ℓ + 1$ times degenerate, independently of the value of $ℓ$ and $n$.
] <prop:spherical-well-spectrum>

#block(breakable: false)[
  #proof(name: "of the spherical-well spectrum")[
    Inside the well $V = 0$ and the radial equation is @eq:spherical-well-radial-equation.
    The substitution $u(r) = r j_(ℓ)(k r)$ transforms it into the spherical Bessel equation
    $
      x^2 j_(ℓ)''(x) + 2 x j_(ℓ)'(x) + [x^2 - ℓ(ℓ + 1)] j_(ℓ)(x) = 0, quad x = k r,
    $
    whose regular solution at $x = 0$ is $j_(ℓ)(x)$ defined by @eq:spherical-bessel; the second solution $y_(ℓ)$ diverges at the origin and is excluded by the boundary condition @eq:radial-u-boundary.
    Imposing $R(a) = 0$ gives $j_(ℓ)(k a) = 0$, so $k a$ must be one of the positive zeros $x_(ℓ,n)$, which yields @eq:spherical-well-energies.
    The angular factor is $Y_(ℓ)^(m)(θ, φ)$ because the separation constant must equal $ℓ(ℓ+1)$ for the regular spherical harmonics; the radial normalisation fixes $N_(ℓ,n)$ in @eq:spherical-well-normalization.
    For fixed $ℓ$ and $n$, the energy @eq:spherical-well-energies does not depend on $m$, while $m$ runs over $2 ℓ + 1$ values; the corresponding eigenfunctions are orthogonal because the spherical harmonics are orthogonal and the radial functions are orthogonal for different zeros of $j_(ℓ)$.
  ]
]

#example(name: "Lowest levels of the spherical infinite well")[
  In units of $E_0 = planck^2/(2 m a^2)$, the first zeros give:
  - $(ℓ, n) = (0, 1)$: $x_(0,1) = π$, $E = π^2 E_0 approx 9.87 E_0$, degeneracy $1$;
  - $(ℓ, n) = (1, 1)$: $x_(1,1) approx 4.4934$, $E approx 20.19 E_0$, degeneracy $3$;
  - $(ℓ, n) = (2, 1)$: $x_(2,1) approx 5.7635$, $E approx 33.22 E_0$, degeneracy $5$;
  - $(ℓ, n) = (0, 2)$: $x_(0,2) = 2 π$, $E = 4 π^2 E_0 approx 39.48 E_0$, degeneracy $1$.
  The ordering interleaves radial and angular excitations: the first excited level is the $ℓ = 1$ state with threefold degeneracy, and the second radial excitation of the $ℓ = 0$ family lies above the first $ℓ = 2$ state.
] <ex:spherical-well-levels>

The degeneracy in $m$ is not a peculiarity of the infinite well; it is a consequence of rotational symmetry and holds for every central potential.

#proposition(name: "Rotational Degeneracy of Central Potentials")[
  Let $V(r)$ be a central potential and let $hat(H) = hat(p)^2/(2 m) + V(r)$.
  Then $hat(H)$ commutes with every component $hat(L)_i$, with $hat(L)^2$ and with $hat(L)_±$.
  Consequently, if $|n, ℓ, m⟩$ is a bound eigenstate with energy $E_(n ℓ)$, the ladder operators generate the $2 ℓ + 1$ states $|n, ℓ, m'⟩$ with the same energy; each $(n, ℓ)$ level is therefore at least $(2 ℓ + 1)$-fold degenerate.
] <prop:rotational-degeneracy>

#proof(name: "of rotational degeneracy")[
  A central potential is invariant under rotations, so the rotation generators $hat(L)_x$, $hat(L)_y$ and $hat(L)_z$ commute with $hat(H)$; equivalently, $hat(L)^2$ is a scalar operator and commutes with $hat(H)$ and with each component.
  By @eq:angular-ladder-def, $hat(L)_±$ are linear combinations of $hat(L)_x$ and $hat(L)_y$, so they also commute with $hat(H)$.
  If $hat(H)|n, ℓ, m⟩ = E|n, ℓ, m⟩$, then
  $
    hat(H) hat(L)_± |n, ℓ, m⟩ = hat(L)_± hat(H) |n, ℓ, m⟩ = E hat(L)_± |n, ℓ, m⟩,
  $
  so $hat(L)_± |n, ℓ, m⟩$ is either zero or an eigenstate with the same energy and magnetic quantum number $m plus.minus 1$.
  Applying $hat(L)_±$ repeatedly connects all $m' = -ℓ, dots, ℓ$; since these $2 ℓ + 1$ states are linearly independent (they have different eigenvalues of the Hermitian operator $hat(L)_z$), the level is at least $(2 ℓ + 1)$-fold degenerate.
  The general relation between continuous symmetries and degeneracies is developed in *Rotation Symmetry and Angular Momentum*.
]

This symmetry degeneracy is protected: any perturbation that preserves spherical symmetry commutes with $hat(L)^2$ and $hat(L)_z$, so it can shift the energy $E_(n ℓ)$ but cannot split the $2 ℓ + 1$ values of $m$.
Degeneracies between states with different $ℓ$ (or different $n$) are called *accidental* when they occur in a special potential, because a generic central perturbation removes them; the Coulomb potential of *The Hydrogen Atom* has an extra hidden symmetry that produces its $n^2$-fold degeneracy, to be analysed in that chapter.
Degeneracies can also arise from discrete symmetries, as in a cubic box whose three side lengths are equal; these are not continuous rotational degeneracies, but they are still symmetry-protected within the corresponding discrete symmetry group.

Chapter 8 has developed the quantum theory of central potentials: spherical coordinates separate the three-dimensional Schrödinger equation into a universal angular problem and a radial half-line problem, the algebra of angular momentum quantises $L^2$ and $L_z$, the spherical harmonics provide a complete basis on the sphere, and the radial equation reduces to a one-dimensional problem with a centrifugal barrier whose spherical well exhibits the characteristic $(2ℓ+1)$ rotational degeneracy.
The next chapter applies this framework to the Coulomb potential and obtains the hydrogen spectrum.

= The Hydrogen Atom <ch:hydrogen-atom> // 氢原子

Chapter 8 reduced every central potential to a radial half-line equation and solved the angular part universally; the Coulomb potential is the most important central potential because it describes the hydrogen atom and hydrogen-like ions.
The nonrelativistic hydrogen problem is one of the few realistic three-dimensional systems solved exactly; its solution yields the principal quantum number, the $n^2$ degeneracy, the electron orbitals, and the Bohr radius and energy levels that *The Old Quantum Theory* introduced as postulates.

The route is five sections.
*The Coulomb Potential and Radial Equation* sets up the reduced-mass Coulomb problem, scales it to a parameter-free radial equation and extracts the quantisation condition.
*Laguerre Polynomials and Radial Functions* identifies the truncated series with modified Laguerre polynomials and normalises the radial wave functions.
*Energy Levels, Quantum Numbers and Degeneracy* summarises the quantum numbers, reproduces the Bohr energies and explains the $n^2$ degeneracy.
*Probability Distributions and the Electron Cloud* describes radial probability densities, the most probable and mean radii, and the shapes of the $s$, $p$ and $d$ orbitals.
*Orbital Magnetic Moment and the Normal Zeeman Effect* derives the orbital magnetic moment, the Bohr magneton and the splitting of spectral lines in a uniform magnetic field.

The atom is treated first as a fixed point nucleus with charge $+Z e$, with the electron of mass $m_e$ and charge $-e$ moving in the Coulomb field.
The finite nuclear mass is restored through the reduced mass $mu$ of *The Coulomb Potential and Radial Equation*; spin, relativistic corrections and fine structure are absent here and are treated in *The Anomalous Zeeman Effect* and *Fine Structure of Hydrogen*.

== The Coulomb Potential and Radial Equation // 库仑势与径向方程

A hydrogen-like atom consists of a nucleus of charge $+Z e$ and an electron of charge $-e$; hydrogen is $Z = 1$, while $"He"^+$ corresponds to $Z = 2$ and $"Li"^(2+)$ to $Z = 3$.
For a nucleus of mass $m_N$ the two-body problem separates into the centre-of-mass motion and the relative motion of a particle of reduced mass
#eq[$
  mu = (m_e m_N)/(m_e + m_N)
$] <eq:hydrogen-reduced-mass>
in the central Coulomb potential
#eq[$
  V(r) = - (Z e^2)/(4 pi epsilon_0 r).
$] <eq:coulomb-potential>
The centre of mass moves freely and carries the total momentum; in the centre-of-mass frame the relative Hamiltonian is
#eq[$
  hat(H) = (hat(bold(p))^2)/(2 mu) + V(r).
$] <eq:coulomb-hamiltonian>
For hydrogen $mu approx 0.99946 m_e$, since $m_e/m_p approx 1.45 times 10^(-3)$; the difference from $m_e$ produces the small reduced-mass correction to the Bohr radius and to every energy level.

With the substitution $u(r) = r R(r)$ of *The Radial Equation and Effective Potential*, the radial equation @eq:radial-u-equation becomes
#eq[$
  - (planck^2)/(2 mu) (dif^2 u)/(dif r^2) + [ - (Z e^2)/(4 pi epsilon_0 r) + (planck^2 ℓ(ℓ + 1))/(2 mu r^2) ] u = E u.
$] <eq:coulomb-radial-equation>
Bound states have $E < 0$; introduce the decay constant, the dimensionless radius and the Coulomb length
#eq[$
  κ = (sqrt(-2 mu E))/planck, quad ρ = κ r, quad a = (4 pi epsilon_0 planck^2)/(mu Z e^2) = (m_e)/(mu) (a_0)/(Z),
$] <eq:coulomb-scales>
where $a_0 = 4 pi epsilon_0 planck^2/(m_e e^2)$ is the Bohr radius @eq:bohr-radius.
For hydrogen with $mu = m_e$ and $Z = 1$, $a = a_0$; for a hydrogen-like ion of charge $Z$, the length scale is $a_0/Z$.
The dimensionless parameter
#eq[$
  λ = (2 mu Z e^2)/(4 pi epsilon_0 planck^2 κ) = (2)/(a κ)
$] <eq:coulomb-lambda>
reduces @eq:coulomb-radial-equation to the parameter-free form
#eq[$
  u''(ρ) + [ -1 + (λ)/(ρ) - (ℓ(ℓ + 1))/(ρ^2) ] u(ρ) = 0, quad 0 < ρ < oo.
$] <eq:coulomb-dimensionless>
The boundary conditions are $u(0) = 0$ from regularity at the origin and $u(ρ) -> 0$ as $ρ -> oo$ from normalisability.

The asymptotic behaviour is again that of *The Radial Equation and Effective Potential*: near $ρ = 0$ the centrifugal term dominates and $u prop ρ^(ℓ + 1)$; for large $ρ$ the $-u$ term dominates and $u prop e^(plus.minus ρ)$, with only the decaying solution admissible.
Factor out both behaviours by setting
#eq[$
  u(ρ) = ρ^(ℓ + 1) e^(-ρ) w(ρ).
$] <eq:coulomb-ansatz>
Substitution into @eq:coulomb-dimensionless gives the equation for $w$:
#eq[$
  ρ w'' + 2(ℓ + 1 - ρ) w' + (λ - 2 ℓ - 2) w = 0.
$] <eq:coulomb-w-equation>

Expand $w$ in a power series,
$
  w(ρ) = sum_(k=0)^oo c_k ρ^k,
$
and insert it into @eq:coulomb-w-equation.
Collecting the coefficient of $ρ^k$ gives the recurrence
#eq[$
  c_(k+1) = (2(k + ℓ + 1) - λ)/((k+1)(k + 2 ℓ + 2)) c_k.
$] <eq:coulomb-recurrence>
For large $k$ the ratio $c_(k+1)/c_k$ tends to $2/k$, the same growth as the coefficients of $e^(2 ρ)$.
A nonterminating series would therefore make $w$ grow like $e^(2 ρ)$, so that $u = ρ^(ℓ+1) e^(-ρ) w$ grows like $e^ρ$ and is not normalisable.
Normalisability therefore requires the series to terminate: the numerator in @eq:coulomb-recurrence must vanish for some nonnegative integer $k = n_r$, giving
#eq[$
  λ = 2(n_r + ℓ + 1) equiv 2 n, quad n = n_r + ℓ + 1, quad n_r = 0, 1, 2, dots.c
$] <eq:coulomb-quantization>
The integer $n_r$ is the number of radial nodes and $n$ is the *principal quantum number*.
Since $n_r >= 0$, the allowed orbital quantum numbers are $ℓ = 0, 1, dots, n - 1$; for each $ℓ$ the magnetic quantum number runs over $m = -ℓ, dots, ℓ$.
From @eq:coulomb-scales and @eq:coulomb-lambda, $λ = 2 n$ gives $κ = 1/(n a)$, and therefore
#eq[$
  E_n = - (planck^2 κ^2)/(2 mu) = - (planck^2)/(2 mu a^2 n^2) = - (mu Z^2 e^4)/(2 (4 pi epsilon_0)^2 planck^2 n^2), quad n = 1, 2, 3, dots.c
$] <eq:hydrogen-energies>
The energy is negative and tends to zero from below as $n -> oo$; the ground state is $n = 1$ and has $ℓ = 0$, $m = 0$, $n_r = 0$.

The result @eq:hydrogen-energies coincides with the Bohr formula of #link(<thm:bohr-energy>)[*Bohr Energy Levels*] when the reduced mass is replaced by $m_e$; thus the old quantum theory guessed the correct spectrum of hydrogen, while the Schrödinger equation derives it from the radial boundary conditions and supplies the angular quantum numbers and wave functions that the Bohr model lacked.
Using @eq:coulomb-scales, the energy can also be written in terms of the Coulomb length $a$ as $E_n = - Z e^2/(8 pi epsilon_0 a n^2)$, which for $Z = 1$ and $mu = m_e$ gives the familiar $-13.6 upright("eV")/n^2$.

== Laguerre Polynomials and Radial Functions // 拉盖尔多项式与径向波函数

The terminating series of @eq:coulomb-recurrence defines a polynomial of degree $q = n - ℓ - 1$.
Changing variable to $x = 2 ρ$ turns the $w$ equation into the associated Laguerre equation, and the polynomial is the associated Laguerre polynomial $L_q^(2 ℓ + 1)$.

#definition(name: "Associated Laguerre Polynomials")[
  For integers $q >= 0$ and $α > -1$, the *associated Laguerre polynomial* is
  #eq[$
    L_(q)^(α)(x) = sum_(j=0)^q (-1)^j binom(q + α, q - j) (x^j)/(j!).
  $] <eq:laguerre-definition>
  It satisfies the differential equation
  #eq[$
    x y'' + (α + 1 - x) y' + q y = 0
  $] <eq:laguerre-differential-equation>
  and the orthogonality relation
  #eq[$
    integral_0^oo x^α e^(-x) L_(q)^(α)(x) L_(q')^(α)(x) dif x = ((q + α)!)/(q!) delta_(q q').
  $] <eq:laguerre-orthogonality>
] <def:laguerre-polynomials>

With $x = 2 ρ$ and $w(ρ) = y(x)$, equation @eq:coulomb-w-equation becomes
$
  x y'' + (2 ℓ + 2 - x) y' + (n - ℓ - 1) y = 0.
$
Comparing with @eq:laguerre-differential-equation identifies $α = 2 ℓ + 1$ and $q = n - ℓ - 1$, so
#eq[$
  w(ρ) prop L_(n - ℓ - 1)^(2 ℓ + 1)(2 ρ).
$] <eq:coulomb-laguerre-solution>
The polynomial has degree $q = n - ℓ - 1$, so it has $q$ positive zeros; these are the radial nodes of the wave function, in agreement with the node count of *The Radial Equation and Effective Potential*.

#proposition(name: "Bound States of the Hydrogen Atom")[
  The bound states of the Coulomb Hamiltonian @eq:coulomb-hamiltonian are labelled by three integers:
  #eq[$
    n = 1, 2, 3, dots.c, quad ℓ = 0, 1, dots, n - 1, quad m = -ℓ, -ℓ + 1, dots, ℓ,
  $] <eq:hydrogen-quantum-numbers>
  with energies @eq:hydrogen-energies.
  The normalised radial wave functions are
  #eq[$
    R_(n,ℓ)(r) = (2)/(n^2 a^(3/2)) sqrt(((n - ℓ - 1)!)/((n + ℓ)!)) e^(-r/(n a)) ((2 r)/(n a))^ℓ L_(n - ℓ - 1)^(2 ℓ + 1)((2 r)/(n a)),
  $] <eq:hydrogen-radial>
  and the full stationary wave functions are
  #eq[$
    ψ_(n,ℓ,m)(r, θ, φ) = R_(n,ℓ)(r) Y_(ℓ)^(m)(θ, φ).
  $] <eq:hydrogen-wavefunctions>
  The radial function has $n - ℓ - 1$ nodes in $0 < r < oo$, and its normalisation is $integral_0^oo abs(R_(n,ℓ)(r))^2 r^2 dif r = 1$.
] <prop:hydrogen-bound-states>

#proof(name: "of the hydrogen radial functions")[
  The recurrence @eq:coulomb-recurrence with $λ = 2 n$ terminates after $k = n - ℓ - 1$; setting $x = 2 ρ$ turns @eq:coulomb-w-equation into @eq:laguerre-differential-equation with $α = 2 ℓ + 1$ and $q = n - ℓ - 1$, which gives the polynomial dependence @eq:coulomb-laguerre-solution.
  The angular factor is $Y_(ℓ)^(m)(θ, φ)$ by the separation result of *Separation of Variables in Spherical Coordinates* and the angular spectrum of *Eigenvalues and Spherical Harmonics*.
  For the normalisation write $x = 2 r/(n a)$ and $R = A x^ℓ e^(-x/2) L_q^α(x)$; then $r^2 dif r = (n^3 a^3 x^2 dif x)/8$, so
  $
    integral_0^oo abs(R)^2 r^2 dif r = abs(A)^2 (n^3 a^3)/(8) integral_0^oo x^(α + 1) e^(-x) [L_q^α(x)]^2 dif x.
  $
  Using the Laguerre recurrence $x L_q^α = (2 q + α + 1) L_q^α - (q+1) L_(q+1)^α - (q+α) L_(q-1)^α$ and the orthogonality @eq:laguerre-orthogonality, the integral evaluates to
  $
    (2 q + α + 1) ((q + α)!)/(q!) = 2 n ((n + ℓ)!)/((n - ℓ - 1)!).
  $
  Setting the result equal to one gives $abs(A) = 2/(n^2 a^(3/2)) sqrt((n - ℓ - 1)!/(n + ℓ)!)$, which is the prefactor in @eq:hydrogen-radial.
]

#example(name: "Lowest hydrogen radial functions")[
  From @eq:hydrogen-radial with $L_(0)^(1) = 1$, $L_(1)^(1)(x) = 2 - x$ and $L_(0)^(3) = 1$, one obtains
  $
    R_(10)(r) = 2 a^(-3/2) e^(-r/a),
  $
  $
    R_(20)(r) = (1)/(2 sqrt(2) a^(3/2)) (2 - r/a) e^(-r/(2 a)), quad R_(21)(r) = (1)/(2 sqrt(6) a^(3/2)) (r/a) e^(-r/(2 a)).
  $
  The ground-state wave function is $ψ_(100)(r, θ, φ) = (π a^3)^(-1/2) e^(-r/a)$.
  The radial function $R_(20)$ has one radial node at $r = 2 a$, whereas $R_(21)$ has no radial node and vanishes at the origin as $r^1$.
] <ex:hydrogen-lowest-radial>

The ground-state radial function decays on the scale $a$, so $a$ is the characteristic size of the hydrogen atom in the sense of the exponential tail; the full probability distribution is analysed in *Probability Distributions and the Electron Cloud*.

== Energy Levels, Quantum Numbers and Degeneracy // 能级、量子数与简并度

The quantum numbers of @eq:hydrogen-quantum-numbers have distinct physical meanings.
The *principal quantum number* $n = n_r + ℓ + 1$ determines the energy @eq:hydrogen-energies and the shell (in spectroscopic notation $n = 1, 2, 3, dots.c$ corresponds to the $K, L, M, dots.c$ shells).
The *orbital quantum number* $ℓ = 0, 1, dots, n - 1$ determines the magnitude of the orbital angular momentum,
#eq[$
  abs(bold(L)) = planck sqrt(ℓ(ℓ + 1)),
$] <eq:hydrogen-orbital-magnitude>
and receives the spectroscopic letters $s, p, d, f, dots.c$ for $ℓ = 0, 1, 2, 3, dots.c$.
The *magnetic quantum number* $m = -ℓ, dots, ℓ$ determines its projection,
#eq[$
  L_z = planck m,
$] <eq:hydrogen-magnetic-projection>
with $2 ℓ + 1$ values; the fourth integer $n_r = n - ℓ - 1$ counts the radial nodes and is not independent.

For hydrogen $Z = 1$ and neglecting the small reduced-mass correction $μ -> m_e$, the energy levels are
#eq[$
  E_n = - (m_e e^4)/(8 epsilon_0^2 h^2 n^2) = - (13.6 upright("eV"))/(n^2),
$] <eq:hydrogen-ev-levels>
which are exactly the Bohr levels of #link(<thm:bohr-energy>)[*Bohr Energy Levels*].
The derivation here differs in principle from the Bohr model: the quantisation is not imposed by an angular momentum postulate, but follows from the requirement that the radial wave function be normalisable at infinity and regular at the origin.
The Bohr model also produced only circular orbits with $ℓ = n - 1$, whereas the Schrödinger equation allows every $ℓ = 0, dots, n - 1$ at the same energy.
Restoring the reduced mass replaces $m_e$ by $μ = m_e m_N/(m_e + m_N)$; for hydrogen this lowers all binding energies by about $0.05%$, and for deuterium the different reduced mass produces a small isotope shift of the spectral lines.

#proposition(name: "Degeneracy of the Hydrogen Energy Levels")[
  Let $E_n$ be the energy @eq:hydrogen-energies.
  For a fixed principal quantum number $n$, the allowed values $ℓ = 0, 1, dots, n - 1$ and $m = -ℓ, dots, ℓ$ give
  #eq[$
    g_n = sum_(ℓ=0)^(n-1) (2 ℓ + 1) = n^2
  $] <eq:hydrogen-degeneracy>
  linearly independent bound states with the same energy $E_n$.
  Thus the $n$-th hydrogen level is $n^2$-fold degenerate in the nonrelativistic theory without spin.
] <prop:hydrogen-degeneracy>

#proof(name: "of the hydrogen degeneracy")[
  The energy @eq:hydrogen-energies depends on $n$ and on no other quantum number.
  For fixed $n$ the orbital quantum number can take the $n$ values $ℓ = 0, 1, dots, n - 1$; for each $ℓ$ the magnetic quantum number takes $2 ℓ + 1$ values.
  The functions @eq:hydrogen-wavefunctions with different $(n, ℓ, m)$ are orthonormal because the spherical harmonics are orthonormal in $m$ and $ℓ$ and the radial functions are orthonormal in $n$ for fixed $ℓ$; hence the states are linearly independent.
  Counting them gives
  $
    sum_(ℓ=0)^(n-1) (2 ℓ + 1) = 2 (n-1) n/2 + n = n^2,
  $
  which is @eq:hydrogen-degeneracy.
]

The degeneracy in $m$ is the rotational degeneracy of every central potential, protected by invariance under rotations, as explained in *Three-Dimensional Wells and Degeneracy* and *Rotation Symmetry and Angular Momentum*.
The extra degeneracy between different values of $ℓ$ at the same $n$ is special to the $1/r$ Coulomb potential.
Classically, the Coulomb problem has the extra conserved Runge–Lenz vector, which makes bound orbits closed ellipses and enlarges the rotation symmetry to a hidden $"SO"(4)$ symmetry; quantum mechanically this hidden symmetry is responsible for the equality of the energies of the $n s$, $n p$, $n d$, $dots.c$ states with the same $n$.
For a generic central potential the energy depends separately on $n_r$ and $ℓ$, and only the $2 ℓ + 1$ degeneracy in $m$ remains, as the spherical well of *Three-Dimensional Wells and Degeneracy* illustrates.
Relativistic corrections, spin and the Lamb shift lift the $ℓ$ degeneracy and split the $n^2$-fold level; these effects are the subject of *Fine Structure of Hydrogen*.
With electron spin included, each orbital state has two spin orientations, so the total degeneracy becomes $2 n^2$ before fine structure is taken into account; spin is introduced in *Spin*.

#example(name: "The first three hydrogen shells")[
  The energies and spinless degeneracies of the first shells are:
  - $n = 1$: $E_1 = -13.6 upright("eV")$, $g_1 = 1$, the $1s$ state;
  - $n = 2$: $E_2 = -3.40 upright("eV")$, $g_2 = 4$, consisting of one $2s$ state and three $2p$ states;
  - $n = 3$: $E_3 = -1.51 upright("eV")$, $g_3 = 9$, consisting of one $3s$, three $3p$ and five $3d$ states.
  The gap between successive shells shrinks as $|E_n| prop 1/n^2$, so the highly excited states approach the ionisation threshold $E = 0$ and become nearly continuous; the Rydberg series of *The Old Quantum Theory* is encoded in the same formula.
] <ex:hydrogen-first-shells>

== Probability Distributions and the Electron Cloud // 概率分布与电子云

The wave function @eq:hydrogen-wavefunctions factorises into a radial function and a spherical harmonic, and the volume element @eq:spherical-volume factorises simultaneously.
The probability of finding the electron in the shell between radii $r$ and $r + dif r$ is
#eq[$
  P_(n,ℓ)(r) dif r = abs(R_(n,ℓ)(r))^2 r^2 dif r, quad integral_0^oo P_(n,ℓ)(r) dif r = 1,
$] <eq:radial-probability>
independently of $m$; the probability of finding it in the solid angle $dif Ω$ is
#eq[$
  dif P = abs(Y_(ℓ)^(m)(θ, φ))^2 dif Ω, quad integral abs(Y_(ℓ)^(m)(θ, φ))^2 dif Ω = 1.
$] <eq:angular-probability>
The factor $r^2$ in @eq:radial-probability is the volume of a thin spherical shell; it vanishes at the origin and makes the radial distribution differ from the density $abs(R)^2$ at small $r$.

For the ground state $n = 1$, $ℓ = 0$, @eq:hydrogen-radial gives $R_(10)(r) = 2 a^(-3/2)e^(-r/a)$, hence
#eq[$
  P_(10)(r) = (4 r^2)/(a^3) e^(-2 r/a).
$] <eq:ground-radial-probability>
The *most probable radius* is the position of the maximum of $P_(10)$:
#eq[$
  (dif P_(10))/(dif r) = 0 quad => quad r = a.
$] <eq:hydrogen-most-probable>
Thus the electron is most likely to be found at the Bohr radius $a$ (for hydrogen $a approx a_0$), but the distribution has a long tail and the mean radius is larger.

#proposition(name: "Mean Radius and Mean Inverse Radius")[
  For the hydrogen state $(n, ℓ, m)$,
  #eq[$
    ⟨r⟩_(n,ℓ) = (a)/(2)[3 n^2 - ℓ(ℓ + 1)],
  $] <eq:hydrogen-mean-radius>
  #eq[$
    ⟨1/r⟩_(n,ℓ) = (1)/(a n^2).
  $] <eq:hydrogen-mean-inverse-radius>
  In particular the ground-state mean radius is $⟨r⟩_(1,0) = 3 a/2$, while $⟨1/r⟩_(1,0) = 1/a$.
] <prop:hydrogen-mean-radii>

#proof(name: "of the mean radii")[
  The first expectation value is $⟨r⟩ = integral_0^oo r abs(R_(n,ℓ)(r))^2 r^2 dif r$; inserting @eq:hydrogen-radial and changing variable to $x = 2 r/(n a)$ expresses it as a Laguerre integral, which evaluates with the orthogonality and recurrence relations of @eq:laguerre-orthogonality to @eq:hydrogen-mean-radius.
  For the second, $⟨1/r⟩ = integral_0^oo abs(R_(n,ℓ)(r))^2 r dif r$; the Laguerre integrals give @eq:hydrogen-mean-inverse-radius, in agreement with the virial theorem for the Coulomb potential, which relates $⟨1/r⟩$ to the energy.
  For the ground state $n = 1, ℓ = 0$, direct integration of @eq:ground-radial-probability gives
  $
    ⟨r⟩ = (4)/(a^3) integral_0^oo r^3 e^(-2 r/a) dif r = (4)/(a^3) (3!)/(2/a)^4 = (3)/(2) a,
  $
  and $⟨1/r⟩ = (4/a^3) integral_0^oo r e^(-2r/a) dif r = 1/a$.
]

#example(name: "Most probable and mean radius of the ground state")[
  The radial distribution @eq:ground-radial-probability vanishes at $r = 0$ because of the volume factor $r^2$, rises to a maximum at $r = a$, and decays Gaussian-like for $r >> a$.
  The mean radius $⟨r⟩ = 3 a/2$ exceeds the most probable radius by $50%$, showing that the average is pulled outward by the exponential tail.
  The density $abs(ψ_(100))^2 = (π a^3)^(-1) e^(-2 r/a)$ is maximal at the origin, whereas the probability per unit radius $P_(10)$ vanishes there; the two functions answer different questions and should not be identified.
  For large $n$, @eq:hydrogen-mean-radius gives $⟨r⟩ approx (3/2) n^2 a$, of the same order as the Bohr radius $n^2 a_0$ of *The Old Quantum Theory*.
] <ex:hydrogen-radial-ground>

The radial node count $n - ℓ - 1$ and the angular node count $ℓ$ add to $n - 1$ nodes of the full wave function in three dimensions.
The radial distribution of an $(n, ℓ)$ state has $n - ℓ - 1$ zeros and extends to larger radii as $n$ grows.
The centrifugal barrier of *The Radial Equation and Effective Potential* makes the wave function vanish as $r^ℓ$ at the origin and raises the energy for a fixed radial node number; at fixed $n$ the effect on the mean radius is more subtle, and @eq:hydrogen-mean-radius shows that $⟨r⟩$ actually decreases with $ℓ$, so the $2s$ state is farther out on average than the $2p$ state even though the $2p$ density vanishes at the origin.

The angular distribution is governed by $abs(Y_(ℓ)^(m)(θ, φ))^2$.
For $ℓ = 0$ it is the constant $1/(4 π)$: every $s$ orbital is spherically symmetric.
For $ℓ = 1$ the three $p$ orbitals have directional shapes: $Y_(1)^(0) prop cos θ$ gives the $p_z$ density proportional to $cos^2 θ$ with two lobes along the $z$-axis, while the real combinations of $Y_(1)^(plus.minus 1) prop sin θ e^(plus.minus "i" φ)$ give $p_x$ and $p_y$ with densities proportional to $sin^2 θ cos^2 φ$ and $sin^2 θ sin^2 φ$.
For $ℓ = 2$ the five $d$ orbitals include the $d_(z^2)$ density proportional to $(3 cos^2 θ - 1)^2$, the $d_(x z)$ and $d_(y z)$ wave functions proportional to $sin θ cos θ cos φ$ and $sin θ cos θ sin φ$, and the $d_(x y)$ and $d_(x^2 - y^2)$ wave functions proportional to $sin^2 θ sin 2 φ$ and $sin^2 θ cos 2 φ$.
The labels $s, p, d, f$ for $ℓ = 0, 1, 2, 3$ are the spectroscopic notation; the parity of an orbital is $(-1)^ℓ$ by @eq:spherical-parity, so $s$ and $d$ orbitals are even and $p$ and $f$ orbitals are odd.

#note(title: "The electron cloud")[
  For a stationary state the probability density $abs(ψ_(n,ℓ,m))^2$ is time independent, in agreement with #link(<prop:stationary-properties>)[*Time Dependence of an Energy Eigenstate*]; it describes the distribution of electron positions obtained from many measurements on identical atoms, not a trajectory of a point electron.
  A common picture represents an orbital by a surface of constant probability density: the $1s$ cloud is a spherically symmetric blur centred at the nucleus with density maximum at the origin, the $2p$ cloud has two lobes separated by a nodal plane through the nucleus, and higher orbitals have additional radial and angular nodal surfaces.
  The complex harmonics $Y_(ℓ)^(m)$ carry a definite $z$-component of angular momentum and have azimuthally symmetric densities; real linear combinations such as $p_x, p_y, p_z$ are convenient for chemical bonding and carry no definite $m$, but span the same degenerate energy level.
] <note:hydrogen-electron-cloud>

== Orbital Magnetic Moment and the Normal Zeeman Effect // 轨道磁矩与正常塞曼效应

An electron moving in an atomic orbital is a circulating charge and therefore carries a magnetic dipole moment proportional to its orbital angular momentum.
In a uniform external magnetic field this moment couples to the field, splits the magnetic sublevels and produces the *normal Zeeman effect*.

For a charge $q$ in a circular orbit of radius $r$ and speed $v$, the current is $I = q v/(2 π r)$ and the enclosed area is $A = π r^2$, so the magnetic moment has magnitude $I A = q v r/2$.
Since the orbital angular momentum has magnitude $L = m_e v r$, this gives
#eq[$
  bold(mu)_L = (q)/(2 m_e) bold(L).
$] <eq:classical-gyromagnetic-ratio>
For an electron $q = -e$, so the magnetic moment is antiparallel to the angular momentum:
#eq[$
  hat(bold(mu))_L = - (e)/(2 m_e) hat(bold(L)).
$] <eq:orbital-magnetic-moment>
The ratio of magnetic moment to angular momentum is the gyromagnetic ratio $-e/(2 m_e)$; the same relation holds for noncircular orbits and for the quantum operator.

The natural unit of atomic magnetic moments is the *Bohr magneton*
#eq[$
  mu_B = (e planck)/(2 m_e) approx 9.274 times 10^(-24) "J" dot "T"^(-1) approx 5.788 times 10^(-5) "eV" dot "T"^(-1).
$] <eq:bohr-magneton>
For a state $|n, ℓ, m⟩$ the $z$-component of the orbital magnetic moment is
#eq[$
  ⟨hat(mu)_(L,z)⟩ = - (e)/(2 m_e) ⟨hat(L)_z⟩ = - mu_B m.
$] <eq:orbital-magnetic-moment-z>
The quantum number $m$ therefore measures the projection of the magnetic moment in units of $mu_B$, in addition to its interpretation as the projection of angular momentum in units of $planck$.

Put the atom in a uniform magnetic field $bold(B) = B bold(z)$.
The interaction Hamiltonian is the Zeeman term
#eq[$
  hat(H)_Z = - hat(bold(mu))_L dot bold(B) = (e B)/(2 m_e) hat(L)_z = (mu_B B)/(planck) hat(L)_z.
$] <eq:zeeman-hamiltonian>
Since $hat(H)_Z$ is proportional to $hat(L)_z$ and commutes with $hat(L)^2$ as well as with the Coulomb Hamiltonian @eq:coulomb-hamiltonian, the unperturbed eigenstates $|n, ℓ, m⟩$ are also eigenstates of $hat(H)_Z$.
Within first-order perturbation theory, which is adequate when $mu_B B$ is small compared with the Coulomb energy scale, the energies become
#eq[$
  E_(n,ℓ,m)(B) approx E_n + mu_B B m, quad m = -ℓ, -ℓ + 1, dots, ℓ,
$] <eq:zeeman-shift>
where $E_n$ is @eq:hydrogen-energies.
A level of given $ℓ$ is thus split into $2 ℓ + 1$ equally spaced magnetic sublevels separated by $mu_B B$; the $m = 0$ level is unaffected, while the $m > 0$ and $m < 0$ sublevels move up and down symmetrically.

Classically the same coupling produces the *Larmor precession*: the torque $bold(mu)_L times bold(B)$ makes the angular momentum precess about the field direction with angular frequency
#eq[$
  omega_L = (e B)/(2 m_e) = (mu_B B)/(planck).
$] <eq:larmor-frequency>
In the quantum description the Heisenberg equation for the mean angular momentum is
#eq[$
  (dif ⟨hat(bold(L))⟩)/(dif t) = bold(omega)_L times ⟨hat(bold(L))⟩, quad bold(omega)_L = omega_L bold(z),
$] <eq:larmor-precession>
which is the operator version of the classical precession.
The Larmor frequency equals the spacing of the Zeeman sublevels divided by $planck$: $omega_L = mu_B B/planck$.

#proposition(name: "Orbital Magnetic Moment and Normal Zeeman Splitting")[
  For hydrogen in a uniform magnetic field $bold(B) = B bold(z)$, the orbital magnetic moment operator is @eq:orbital-magnetic-moment and the Zeeman Hamiltonian is @eq:zeeman-hamiltonian.
  The first-order energy shifts of the states $|n, ℓ, m⟩$ are @eq:zeeman-shift, and an electric-dipole transition between levels with magnetic quantum numbers $m'$ and $m$ has frequency
  #eq[$
    omega = omega_0 + omega_(L)(m' - m), quad omega_0 = (E_(n') - E_n)/(planck), quad omega_L = (mu_B B)/(planck),
  $] <eq:zeeman-transition-frequency>
  where $E_(n)$ and $E_(n')$ are the unperturbed Coulomb energies.
  For the allowed magnetic differences $Delta m = m' - m = 0, plus.minus 1$, the line splits into the normal Zeeman triplet
  #eq[$
    omega = omega_0 - omega_L, quad omega_0, quad omega_0 + omega_L.
  $] <eq:normal-zeeman-triplet>
] <prop:orbital-zeeman>

#proof(name: "of the Zeeman splitting")[
  The gyromagnetic relation @eq:orbital-magnetic-moment follows from the classical current loop and is preserved by the quantum operator $hat(bold L)$; hence $hat(H)_Z = -(e/(2 m_e)) (hat(L)_z B) = mu_B B hat(L)_z/planck$.
  Acting on $|n, ℓ, m⟩$, the operator $hat(L)_z$ gives $planck m$, so the first-order energy shift is $Delta E = mu_B B m$.
  The unperturbed states are degenerate in $m$; because $hat(H)_Z$ is diagonal in the $|n, ℓ, m⟩$ basis, the diagonal elements give the correct first-order splitting without mixing, and the degeneracy is lifted linearly in $B$.
  The transition frequency follows from the energy difference of the two perturbed levels: $planck(omega - omega_0) = mu_B B(m' - m) = planck omega_(L)(m' - m)$.
  The electric-dipole selection rules $Delta ℓ = plus.minus 1$ and $Delta m = 0, plus.minus 1$ are derived from the transformation properties of the dipole operator in *Time-Dependent Perturbation Theory and Radiation*; the three values of $Delta m$ give the triplet @eq:normal-zeeman-triplet.
]

The three components have characteristic polarisations: the $Delta m = 0$ component is linearly polarised parallel to the magnetic field (the $pi$ component), while the $Delta m = plus.minus 1$ components are circularly polarised in the plane perpendicular to the field (the $sigma^+$ and $sigma^-$ components).
Viewed along the field only the $sigma$ components appear, while viewed perpendicular to the field the $pi$ component is strongest.
The name *normal* Zeeman effect refers to this simple triplet pattern obtained when the electron spin is neglected or when the relevant levels have zero total spin.
In hydrogen the electron spin of *Spin* doubles the number of levels and produces the *anomalous Zeeman effect* of *The Anomalous Zeeman Effect*; the systematic weak-field and strong-field treatments are given in *The Zeeman Effect*, and the splitting of the $ℓ$ levels by relativistic corrections is discussed in *Fine Structure of Hydrogen*.

#example(name: "Zeeman splitting in a one-tesla field")[
  For $B = 1 upright("T")$, the Zeeman energy is
  $
    mu_B B approx 5.788 times 10^(-5) upright("eV"),
  $
  and the Larmor frequency is
  $
    nu_L = (omega_L)/(2 π) = (mu_B B)/(2 π planck) approx 13.996 upright("GHz").
  $
  The three components of a normal Zeeman triplet are therefore separated by about $14 upright("GHz")$, an energy interval corresponding to a microwave photon of wavelength about $2.1 upright("cm")$.
  Compared with an optical transition such as the Balmer $alpha$ line at about $4.6 times 10^(14) upright("Hz")$, the relative splitting is of order $3 times 10^(-5)$, confirming that the Zeeman term is a small perturbation of the Coulomb spectrum at laboratory fields.
] <ex:zeeman-splitting>

The orbital magnetic moment also provides a direct interpretation of the magnetic quantum number $m$ in the vector model of *Eigenvalues and Spherical Harmonics*: the projection of $bold(L)$ is quantised in units of $planck$, and the magnetic moment is antiparallel to it with projection $-mu_B m$ for the electron.
The same coupling between angular momentum and a magnetic field governs the precession of magnetisation, the normal Zeeman effect in atomic spectra and the classical Larmor theorem; the spin magnetic moment, which has a gyromagnetic ratio approximately twice as large, is the subject of the next chapter.

Chapter 9 has solved the nonrelativistic Coulomb problem completely: the radial equation yields the principal quantum number and the Bohr energy formula, the Laguerre polynomials provide the radial wave functions, the quantum numbers $n, ℓ, m$ label $n^2$ degenerate bound states, the radial and angular distributions build the electron orbitals, and the orbital magnetic moment produces the Larmor precession and the normal Zeeman triplet.
The next chapter introduces spin, the intrinsic angular momentum that doubles the degeneracy and resolves the anomalous Zeeman effect.

= Spin <ch:spin> // 电子自旋

Chapter 9 solved the hydrogen atom with orbital degrees of freedom alone; including the electron spin doubles the degeneracy of every level to $2 n^2$ and resolves the anomalous Zeeman patterns that the orbital theory cannot explain.
Spin is an intrinsic angular momentum carried by elementary particles, with no classical analogue of a rotating body; it is the simplest quantum system with a finite-dimensional Hilbert space and the prototype of a qubit.

The route is five sections.
*The Stern-Gerlach Experiment* presents the experimental discovery of space quantisation and the hypothesis of electron spin.
*Spin Operators and Pauli Matrices* develops the algebra of spin-$1/2$ operators, the Pauli matrices, spinors and the Bloch sphere.
*Spin Precession and Magnetic Resonance* follows the time evolution of a spin in a magnetic field and explains the resonance principle of NMR and MRI.
*Addition of Angular Momenta* couples spin to orbital angular momentum, introduces Clebsch–Gordan coefficients and builds the total angular momentum $bold(J) = bold(L) + bold(S)$.
*The Anomalous Zeeman Effect* derives the Landé $g$ factor and compares the weak-field and strong-field limits.

The electron is taken to have spin $s = 1/2$; the same formalism, with different spin quantum numbers and gyromagnetic ratios, applies to protons, neutrons, nuclei and composite particles.
The relativistic origin of spin is treated in *Dirac Matrices, Spinors and Spin*, and the connection between spin and exchange statistics in *Bosons, Fermions and the Pauli Principle*.

== The Stern-Gerlach Experiment // 施特恩-格拉赫实验

In 1922 Stern and Gerlach directed a beam of silver atoms through an inhomogeneous magnetic field and observed the beam split into two discrete components instead of forming a continuous band.
The experiment was the first direct evidence of space quantisation and, after the identification of electron spin, became the canonical demonstration that a spin-$1/2$ degree of freedom has exactly two states along any measurement axis.

A magnetic dipole $bold(mu)$ in a magnetic field has energy $U = - bold(mu) dot bold(B)$.
If the field varies slowly in space, the force on the dipole is
#eq[$
  bold(F) = - nabla U = nabla(bold(mu) dot bold(B)).
$] <eq:magnetic-dipole-force>
In the Stern-Gerlach magnet the field is predominantly along $z$ with a strong gradient $partial B_z/partial z$, so the $z$-component of the force is
#eq[$
  F_z approx mu_z (partial B_z)/(partial z).
$] <eq:stern-gerlach-force>
Atoms emerge from an oven with essentially random orientations of their magnetic moments.
Classically $mu_z$ would be distributed continuously between $-abs(bold(mu))$ and $+abs(bold(mu))$, and the beam would produce a continuous band on the detector.

The observed pattern is different.
A beam of silver atoms splits into two well-separated spots symmetric about the undeflected position.
If the magnetic moment were generated by the orbital angular momentum of the valence electron, the magnetic quantum number would take $2 ℓ + 1$ values; the silver ground state has a single $5s$ valence electron with $ℓ = 0$, so the orbital moment vanishes and orbital space quantisation would predict no splitting at all.
The two spots therefore reveal a two-valued magnetic moment that does not come from orbital motion.

#proposition(name: "Two-Valued Deflection in the Stern-Gerlach Experiment")[
  For silver atoms the magnetic deflection takes two values $mu_z = plus.minus mu_B$ (more precisely $mu_z = -g_s mu_B m_s$ with $m_s = plus.minus 1/2$ and $g_s approx 2$), corresponding to two internal states $|↑⟩$ and $|↓⟩$ of spin projection $m_s = plus.minus 1/2$ along the field gradient.
  The deflection is proportional to $mu_z (partial B_z/partial z)$, so the two spots are separated symmetrically and their separation is proportional to the field gradient.
] <prop:stern-gerlach-two-valued>

The hypothesis of electron spin was proposed by Uhlenbeck and Goudsmit in 1925: the electron carries an intrinsic angular momentum $bold(S)$ of magnitude $sqrt(3)/2 planck$ and a magnetic moment approximately twice as large, in units of $mu_B$, as an orbital moment with the same angular momentum.
The two silver spots correspond to the two possible projections $S_z = plus.minus planck/2$ of this intrinsic spin, not to $2 ℓ + 1$ orbital projections.
The same two-valued degree of freedom explains the doublet structure of the alkali spectra: the yellow sodium lines, for example, are the familiar $D_2$ and $D_1$ doublet at $589.0$ and $589.6 upright("nm")$, arising from an excited $3p$ electron whose orbital state is split by its coupling to spin, as analysed in *Addition of Angular Momenta*.

#note(title: "Why spin is not a spinning ball")[
  It is tempting to picture the electron as a small charged sphere rotating about its axis, but this picture fails quantitatively: matching the spin angular momentum $sqrt(3) planck/2$ with the electron radius $r_e$ would require a surface speed far above the speed of light.
  Spin is an intrinsic degree of freedom described by a two-component spinor, not by a function of a spatial angle; it survives as $s = 1/2$ even for a pointlike electron.
  Its magnetic moment has a $g$ factor close to $2$, rather than the orbital value $1$, which is the defining signature of the anomalous Zeeman effect of *The Anomalous Zeeman Effect*.
]

#example(name: "Order of magnitude of the Stern-Gerlach force")[
  For an electron magnetic moment $mu_B = 9.27 times 10^(-24) upright("J") dot upright("T")^(-1)$ and a field gradient $partial B_z/partial z approx 10 upright("T") dot upright("m")^(-1)$, the force on a silver atom is of order $mu_B (partial B_z/partial z) approx 10^(-22) upright("N")$.
  With the silver atomic mass $m_"Ag" approx 1.8 times 10^(-25) upright("kg")$ this gives an acceleration of order $500 upright("m") dot upright("s")^(-2)$; over a flight distance of order $0.1 upright("m")$ at thermal speed $approx 500 upright("m") dot upright("s")^(-1)$ the deflection is of order $10^(-5) upright("m")$, detectable as a pair of separated traces on a glass plate.
  The two traces are symmetric around the undeflected beam, as follows from the opposite signs of $mu_z$ for $m_s = plus.minus 1/2$.
] <ex:stern-gerlach-estimate>

A single Stern-Gerlach measurement therefore yields only one of two results, $+planck/2$ or $-planck/2$, with probabilities $P_+$ and $P_-$ summing to one.
If the incoming beam is unpolarised, the two spots have equal intensity; if the beam is first filtered through a Stern-Gerlach magnet along $z$, re-measuring $S_z$ gives the same result with probability one, while measuring a perpendicular component gives equally probable outcomes — the experimental signature of noncommuting spin observables.

== Spin Operators and Pauli Matrices // 自旋算符与泡利矩阵

Spin is an angular momentum and obeys the same commutation algebra as the orbital angular momentum of *Angular Momentum Operators*, but it acts on an internal finite-dimensional space and admits half-integer quantum numbers.

#definition(name: "Spin Operators")[
  The spin operators $hat(S)_x$, $hat(S)_y$, $hat(S)_z$ are Hermitian operators on an internal Hilbert space satisfying
  #eq[$
    [hat(S)_x, hat(S)_y] = "i" planck hat(S)_z, quad [hat(S)_y, hat(S)_z] = "i" planck hat(S)_x, quad [hat(S)_z, hat(S)_x] = "i" planck hat(S)_y,
  $] <eq:spin-commutators>
  and the squared spin operator is $hat(S)^2 = hat(S)_x^2 + hat(S)_y^2 + hat(S)_z^2$.
  The simultaneous eigenstates $|s, m_s⟩$ satisfy
  #eq[$
    hat(S)^2 |s, m_s⟩ = planck^2 s(s + 1) |s, m_s⟩, quad hat(S)_z |s, m_s⟩ = planck m_s |s, m_s⟩,
  $] <eq:spin-eigenvalues>
  where $s = 0, 1/2, 1, 3/2, dots.c$ and $m_s = -s, -s + 1, dots, s$; the spin space has dimension $2 s + 1$.
] <def:spin-operators>

For a given $s$ the ladder operators $hat(S)_± = hat(S)_x plus.minus "i" hat(S)_y$ satisfy
#eq[$
  hat(S)_± |s, m_s⟩ = planck sqrt((s minus.plus m_s)(s plus.minus m_s + 1)) |s, m_s plus.minus 1⟩,
$] <eq:spin-ladder>
and $[hat(S)_z, hat(S)_±] = plus.minus planck hat(S)_±$, $[hat(S)^2, hat(S)_±] = 0$, exactly as in @eq:ladder-angular-plus and @eq:ladder-angular-minus with $ℓ$ replaced by $s$.
The proof of the spectrum is the algebraic proof of *Eigenvalues and Spherical Harmonics* repeated on the spin space: the ladder terminates because the norms are nonnegative, and the top and bottom weights determine the possible $s$.
The new feature is that $s$ can be a half-integer: the single-valuedness argument $e^("i" m φ)$ that quantised orbital angular momentum does not apply to the internal spin space.

The simplest and most important case is $s = 1/2$, the spin of the electron.
The spin space is then two-dimensional, with basis vectors
$
  |↑⟩ = |1/2, 1/2⟩, quad |↓⟩ = |1/2, -1/2⟩,
$
and the spin operators are represented by the Pauli matrices.

#definition(name: "Pauli Matrices")[
  The *Pauli matrices* are the $2 times 2$ matrices
  #eq[$
    hat(sigma)_x = mat(delim: "(", 0, 1; 1, 0), quad hat(sigma)_y = mat(delim: "(", 0, -"i"; "i", 0), quad hat(sigma)_z = mat(delim: "(", 1, 0; 0, -1).
  $] <eq:pauli-matrices>
  In the two-dimensional spin space the spin operators for $s = 1/2$ are
  #eq[$
    hat(S)_i = (planck)/(2) hat(sigma)_i, quad i = x, y, z.
  $] <eq:spin-pauli-relation>
] <def:pauli-matrices>

#proposition(name: "Algebra of Pauli Matrices")[
  The Pauli matrices satisfy
  #eq[$
    hat(sigma)_i^2 = hat(1), quad {hat(sigma)_i, hat(sigma)_j} = 2 delta_(i j) hat(1), quad [hat(sigma)_i, hat(sigma)_j] = 2 "i" ε_(i j k) hat(sigma)_k,
  $] <eq:pauli-algebra>
  and
  #eq[$
    hat(sigma)_i hat(sigma)_j = delta_(i j) hat(1) + "i" ε_(i j k) hat(sigma)_k.
  $] <eq:pauli-product>
  They are traceless, $op("tr") hat(sigma)_i = 0$, and have determinant $-1$.
] <prop:pauli-algebra>

#proof(name: "of the Pauli algebra")[
  Direct multiplication of the matrices @eq:pauli-matrices gives $hat(sigma)_x^2 = hat(sigma)_y^2 = hat(sigma)_z^2 = hat(1)$ and $hat(sigma)_x hat(sigma)_y = "i" hat(sigma)_z$, $hat(sigma)_y hat(sigma)_z = "i" hat(sigma)_x$, $hat(sigma)_z hat(sigma)_x = "i" hat(sigma)_y$; reversing the order of any two factors changes the sign, which gives the anticommutators and commutators in @eq:pauli-algebra.
  The identity @eq:pauli-product follows by combining the Kronecker delta and antisymmetric terms.
  The trace and determinant statements are immediate from the explicit matrices.
]

For $s = 1/2$ the squared spin operator is
#eq[$
  hat(S)^2 = (planck^2)/(4)(hat(sigma)_x^2 + hat(sigma)_y^2 + hat(sigma)_z^2) = (3)/(4) planck^2 hat(1),
$] <eq:spin-half-square>
which is the $s(s+1) = 3/4$ value of @eq:spin-eigenvalues.
The operators $hat(S)_x$, $hat(S)_y$ and $hat(S)_z$ do not commute, so they cannot be measured simultaneously; each has eigenvalues $plus.minus planck/2$.
In the $S_z$ basis the eigenstates of $S_x$ and $S_y$ are
#eq[$
  |↑_x⟩ = (1)/(sqrt(2)) mat(delim: "(", 1; 1), quad |↓_x⟩ = (1)/(sqrt(2)) mat(delim: "(", 1; -1),
$] <eq:spin-x-eigenstates>
#eq[$
  |↑_y⟩ = (1)/(sqrt(2)) mat(delim: "(", 1; "i"), quad |↓_y⟩ = (1)/(sqrt(2)) mat(delim: "(", 1; -"i").
$] <eq:spin-y-eigenstates>
Each overlap with $|↑⟩$ or $|↓⟩$ has squared modulus $1/2$, which is the quantum prediction of equal intensities in a rotated Stern-Gerlach measurement.

A general pure spin state of a spin-$1/2$ particle can be written as the spinor
#eq[$
  chi = mat(delim: "(", cos(θ/2); sin(θ/2) e^("i" φ)), quad 0 <= θ <= π, quad 0 <= φ < 2 π,
$] <eq:spinor-bloch>
up to an overall phase.
It is the eigenstate with eigenvalue $+planck/2$ of the component of spin along the unit vector
#eq[$
  bold(n) = (sin θ cos φ, sin θ sin φ, cos θ),
$] <eq:bloch-direction>
and the expectation values of the spin operators are
#eq[$
  ⟨hat(bold(S))⟩ = (planck)/(2) bold(n), quad ⟨hat(S)_z⟩ = (planck)/(2) cos θ, quad ⟨hat(S)_x⟩ = (planck)/(2) sin θ cos φ, quad ⟨hat(S)_y⟩ = (planck)/(2) sin θ sin φ.
$] <eq:bloch-expectation>
The direction $bold(n)$ is a point on the unit sphere, the *Bloch sphere*; the north pole $θ = 0$ is $|↑⟩$, the south pole $θ = π$ is $|↓⟩$, and orthogonal spin states correspond to antipodal points.
A mixed spin state is represented by a point inside the sphere, with the pure states on the surface; the spinor @eq:spinor-bloch carries a single physical state, while the overall phase is unobservable.

#proposition(name: "Bloch Sphere Representation of a Spin-1/2 State")[
  Every pure state of a spin-$1/2$ particle is represented by a unique point $bold(n)$ on the unit sphere via @eq:spinor-bloch, up to an overall phase; the expectation values of all three spin components are @eq:bloch-expectation.
  Two pure states are orthogonal precisely when their Bloch vectors are antipodal, and the probability of obtaining $+planck/2$ when measuring the spin along $bold(m)$ is $(1 + bold(n) dot bold(m))/2$.
] <prop:bloch-sphere>

#proof(name: "of the Bloch sphere representation")[
  A normalised spinor has two complex components, four real parameters; the normalisation removes one and the overall phase removes another, leaving two real parameters, which are $θ$ and $φ$ in @eq:spinor-bloch.
  Applying $hat(sigma)_x$, $hat(sigma)_y$ and $hat(sigma)_z$ to @eq:spinor-bloch and evaluating the expectation values gives @eq:bloch-expectation.
  The antipodal state is obtained by $θ -> π - θ$, $φ -> φ + π$, which is orthogonal to @eq:spinor-bloch because the two-component inner product vanishes.
  The probability of $+planck/2$ along $bold(m)$ is $abs(⟨bold(m), +|bold(n), +⟩)^2 = (1 + bold(n) dot bold(m))/2$, as follows by expanding the spinor in the eigenbasis of $hat(S) dot bold(m)$.
]

#example(name: "Sequential Stern-Gerlach measurements")[
  Prepare a beam in $|↑⟩$ by selecting the upper spot of a $z$-oriented Stern-Gerlach magnet.
  A second magnet oriented along $x$ now splits the beam into two equal components because $abs(⟨↑_x|↑⟩)^2 = abs(⟨↓_x|↑⟩)^2 = 1/2$.
  If the $|↑_x⟩$ component is selected and returned to a $z$-oriented magnet, it splits again into two equal components, since $abs(⟨↑|↑_x⟩)^2 = abs(⟨↓|↑_x⟩)^2 = 1/2$.
  The sequence $z -> x -> z$ therefore gives a definite $z$ result, a random $x$ result, and then a random $z$ result again: the measurement of $S_x$ destroys the previous $S_z$ information, which is the operational meaning of the commutator @eq:spin-commutators.
] <ex:sequential-stern-gerlach>

Spin is independent of the spatial degrees of freedom in the nonrelativistic description; a particle of spin $s$ has a wave function valued in a $(2s+1)$-component spinor space, and the full Hilbert space is the tensor product of the spatial and spin spaces.
The spin magnetic moment and its coupling to external fields are the subject of *Spin Precession and Magnetic Resonance*.

== Spin Precession and Magnetic Resonance // 自旋进动与磁共振

A spin magnetic moment couples to an external magnetic field in exactly the same way as the orbital moment of *Orbital Magnetic Moment and the Normal Zeeman Effect*, but with a different gyromagnetic ratio.
The resulting two-level Hamiltonian produces the precession of the spin and, when a transverse oscillating field matches the level splitting, the phenomenon of magnetic resonance.

The spin magnetic moment operator is
#eq[$
  hat(bold(mu))_s = - g_s (e)/(2 m_e) hat(bold(S)),
$] <eq:spin-magnetic-moment>
where the dimensionless *spin g factor* is
#eq[$
  g_s approx 2.002319
$] <eq:spin-g-factor>
in close agreement with the value $g_s = 2$ predicted by the Dirac equation of *The Dirac Equation*; the tiny difference $g_s - 2 approx 2.3 times 10^(-3)$ is the anomalous magnetic moment explained by quantum electrodynamics and measured to high precision in *Dirac Matrices, Spinors and Spin*.
The orbital relation of Chapter 9 has $g_L = 1$ by comparison; the factor of approximately two for the spin is the source of the anomalous Zeeman effect.
For a spin-$1/2$ electron the possible magnetic moments along a given axis are
#eq[$
  mu_(s,z) = - g_s mu_B m_s = minus.plus (g_s)/(2) mu_B approx minus.plus mu_B, quad m_s = plus.minus (1)/(2).
$] <eq:spin-magnetic-moment-z>

Put the electron in a uniform magnetic field $bold(B) = B bold(z)$.
The spin-dependent part of the Hamiltonian is
#eq[$
  hat(H)_s = - hat(bold(mu))_s dot bold(B) = (g_s mu_B B)/(planck) hat(S)_z = omega_s hat(S)_z,
$] <eq:spin-zeeman-hamiltonian>
with the *spin precession frequency*
#eq[$
  omega_s = (g_s mu_B B)/(planck) = (g_s e B)/(2 m_e).
$] <eq:spin-precession-frequency>
For $g_s = 2$ this is $omega_s = e B/m_e = 2 omega_L$, twice the orbital Larmor frequency @eq:larmor-frequency.
The energy eigenstates are $|↑⟩$ and $|↓⟩$, with eigenvalues
#eq[$
  E_↑ = plus (1)/(2) planck omega_s, quad E_↓ = - (1)/(2) planck omega_s, quad E_↑ - E_↓ = planck omega_s = g_s mu_B B.
$] <eq:spin-zeeman-levels>
Note that the state $|↑⟩$ has the higher energy for the electron: its magnetic moment is antiparallel to the spin and therefore antiparallel to the field, giving a positive energy $-bold(mu)_s dot bold(B)$.

Take an initial spinor described by the Bloch angles $(θ, φ)$ as in @eq:spinor-bloch.
Since $|↑⟩$ and $|↓⟩$ are energy eigenstates, each component acquires its phase $e^(-"i" E t/planck)$:
#eq[$
  chi(t) = mat(delim: "(", cos(θ/2) e^(-"i" omega_s t/2); sin(θ/2) e^("i" φ) e^("i" omega_s t/2)) = e^(-"i" omega_s t/2) mat(delim: "(", cos(θ/2); sin(θ/2) e^("i"(φ + omega_s t))).
$] <eq:spin-time-evolution>
The global phase is unobservable, so the state at time $t$ has the same polar angle $θ$ and azimuthal angle $φ + omega_s t$: the Bloch vector rotates about the field direction with angular velocity $omega_s$.
Accordingly,
#eq[$
  ⟨hat(bold(S))⟩(t) = (planck)/(2) (sin θ cos(φ + omega_s t), sin θ sin(φ + omega_s t), cos θ).
$] <eq:spin-precession-bloch>
The longitudinal component $⟨S_z⟩$ is constant, while the transverse components precess at $omega_s$; this is the quantum version of the classical Larmor precession of a magnetic moment, with the spin value $g_s approx 2$.

#proposition(name: "Spin Precession in a Uniform Magnetic Field")[
  For an electron spin coupled to a uniform magnetic field $bold(B) = B bold(z)$ by @eq:spin-zeeman-hamiltonian, the energy eigenstates are $|↑⟩$ and $|↓⟩$ with the splitting @eq:spin-zeeman-levels.
  A general initial spinor with Bloch angles $(θ, φ)$ evolves according to @eq:spin-time-evolution; its Bloch vector preserves $θ$ and precesses about $bold(B)$ at the frequency @eq:spin-precession-frequency, as expressed by @eq:spin-precession-bloch.
] <prop:spin-precession>

#proof(name: "of spin precession")[
  The Hamiltonian @eq:spin-zeeman-hamiltonian is $omega_s hat(S)_z$; the states $|↑⟩$ and $|↓⟩$ are its eigenstates with the eigenvalues @eq:spin-zeeman-levels because $hat(S)_z|↑⟩ = planck/2|↑⟩$ and $hat(S)_z|↓⟩ = -planck/2|↓⟩$.
  Expanding the initial state in this basis and multiplying each component by the corresponding phase factor gives @eq:spin-time-evolution.
  Comparing with the Bloch parametrisation @eq:spinor-bloch, the replaced azimuth $φ + omega_s t$ and unchanged $θ$ imply @eq:spin-precession-bloch, which is a rotation about the $z$-axis at constant angular frequency $omega_s$.
]

Magnetic resonance occurs when a small oscillating transverse field is added to the static field:
#eq[$
  bold(B)(t) = B bold(z) + B_1 cos(omega t) bold(x).
$] <eq:resonance-field>
The spin-dependent perturbation is
#eq[$
  hat(H)_1(t) = - hat(bold(mu))_s dot bold(B)_1(t) = (g_s mu_B B_1)/(planck) cos(omega t) hat(S)_x = (1)/(2) g_s mu_B B_1 cos(omega t) hat(sigma)_x.
$] <eq:resonance-hamiltonian>
The perturbation connects $|↑⟩$ and $|↓⟩$ because $hat(sigma)_x|↑⟩ = |↓⟩$ and $hat(sigma)_x|↓⟩ = |↑⟩$.
The transition probability is largest when the driving frequency matches the level splitting,
#eq[$
  planck omega = E_↑ - E_↓ = planck omega_s = g_s mu_B B, quad "i.e." quad omega = omega_s.
$] <eq:magnetic-resonance-condition>
At resonance the spin undergoes *Rabi oscillations* between $|↑⟩$ and $|↓⟩$ with angular frequency
#eq[$
  Omega_R = (g_s mu_B B_1)/(2 planck)
$] <eq:rabi-frequency>
in the rotating-wave approximation; out of resonance the oscillations are faster and have smaller amplitude, and the time-dependent perturbation treatment is given in *Time-Dependent Perturbation Theory and Radiation*.
The linearly polarised field $cos(omega t) bold(x)$ is the sum of two counter-rotating circular components; near resonance the component rotating in the same sense as the spin precession drives the transition, while the counter-rotating component averages out.

This resonance principle is the basis of both electron spin resonance and nuclear magnetic resonance.
In electron spin resonance the magnetic moment is the electron Bohr magneton and the resonance frequency is approximately $28 upright("GHz")$ per tesla; in nuclear magnetic resonance the relevant moment is the nuclear magnetic moment, smaller by the mass ratio $m_e/m_p$, so the resonance lies in the radiofrequency range.

#example(name: "Electron spin resonance and proton NMR frequencies")[
  For an electron spin with $g_s approx 2$,
  $
    nu_s = (omega_s)/(2 π) = (g_s mu_B B)/(2 π planck) approx 28.0 upright("GHz") dot (B)/(1 upright("T"));
  $
  at $B = 0.34 upright("T")$ the frequency is about $9.5 upright("GHz")$, the X-band of electron spin resonance.
  For a proton the nuclear gyromagnetic ratio is $gamma_p/(2 π) approx 42.58 upright("MHz") dot upright("T")^(-1)$; thus at $B = 1.5 upright("T")$ the proton resonance frequency is about $63.9 upright("MHz")$, and at $3 upright("T")$ it is about $127.7 upright("MHz")$, in the radiofrequency range.
  The ratio of the electron and proton resonance frequencies at the same field reflects the ratio of the magnetic moments, which is of order $10^3$ because of the much larger proton mass.
] <ex:nmr-esr-frequencies>

In nuclear magnetic resonance and magnetic resonance imaging the sample is placed in a strong static field, and a radiofrequency pulse at the resonance frequency tips the nuclear magnetisation away from the field.
After the pulse the transverse magnetisation precesses and decays with characteristic relaxation times $T_1$ and $T_2$, inducing a detectable signal.
In MRI additional magnetic field gradients make the resonance frequency depend on spatial position, so the detected NMR signal can be reconstructed into an image with contrast determined by the proton density and relaxation times.
The nuclear spin and nuclear magnetic moment are treated in *Nuclear Spin and Magnetic Moments*; here the essential quantum mechanism is the two-level resonance @eq:magnetic-resonance-condition shared with the electron spin.

== Addition of Angular Momenta // 角动量耦合

When a system has two angular momenta — for example the orbital momentum and spin of an electron, or the spins of two electrons — the Hilbert space is the tensor product of the two angular-momentum spaces, and the total angular momentum is the sum of the two operators.
The product basis and the coupled basis are related by Clebsch–Gordan coefficients; this section establishes the addition rule and applies it to spin-$1/2$ particles and to spin-orbit coupling.

#definition(name: "Total Angular Momentum of a Composite System")[
  Let $hat(bold(J))_1$ and $hat(bold(J))_2$ act on independent factors of a Hilbert space and satisfy two commuting copies of the angular-momentum algebra.
  The total angular momentum is
  #eq[$
    hat(bold(J)) = hat(bold(J))_1 + hat(bold(J))_2.
  $] <eq:total-angular-momentum>
] <def:total-angular-momentum>

Because the two factors commute, the total components satisfy the same algebra @eq:angular-commutators:
#eq[$
  [hat(J)_i, hat(J)_j] = "i" planck ε_(i j k) hat(J)_k, quad hat(J)^2 = sum_i hat(J)_i hat(J)_i.
$] <eq:total-angular-commutation>
The four operators $hat(J)_1^2$, $hat(J)_2^2$, $hat(J)^2$ and $hat(J)_z$ commute pairwise and form a complete set of commuting observables for the two angular momenta.
There are two natural orthonormal bases.

The *uncoupled basis* diagonalises $hat(J)_1^2$, $hat(J)_2^2$, $hat(J)_(1,z)$ and $hat(J)_(2,z)$:
#eq[$
  |j_1 j_2; m_1 m_2⟩ = |j_1 m_1⟩ |j_2 m_2⟩, quad m_1 = -j_1, dots, j_1, quad m_2 = -j_2, dots, j_2.
$] <eq:uncoupled-basis>
Its dimension is $(2 j_1 + 1)(2 j_2 + 1)$.
The *coupled basis* diagonalises $hat(J)_1^2$, $hat(J)_2^2$, $hat(J)^2$ and $hat(J)_z$:
#eq[$
  hat(J)^2 |j_1 j_2; J M⟩ = planck^2 J(J + 1) |j_1 j_2; J M⟩, quad hat(J)_z |j_1 j_2; J M⟩ = planck M |j_1 j_2; J M⟩.
$] <eq:coupled-basis>

#proposition(name: "Addition Rule for Two Angular Momenta")[
  For two angular momenta with quantum numbers $j_1$ and $j_2$, the total angular momentum quantum number takes the values
  #eq[$
    J = abs(j_1 - j_2), abs(j_1 - j_2) + 1, dots, j_1 + j_2,
  $] <eq:angular-addition-rule>
  and for each $J$ the magnetic quantum number takes the $2 J + 1$ values $M = -J, dots, J$.
  The dimensions agree:
  #eq[$
    sum_(J = abs(j_1 - j_2))^(j_1 + j_2) (2 J + 1) = (2 j_1 + 1)(2 j_2 + 1).
  $] <eq:angular-addition-dimension>
] <prop:angular-addition>

#proof(name: "of the angular-momentum addition rule")[
  In the uncoupled basis the state $|j_1, j_1⟩|j_2, j_2⟩$ has the maximal magnetic quantum number $M = j_1 + j_2$ and is annihilated by $hat(J)_+ = hat(J)_(1,+) + hat(J)_(2,+)$, because each term annihilates the highest-weight state of its factor.
  It is therefore the highest-weight state of a multiplet with $J = j_1 + j_2$, whose $2(j_1 + j_2) + 1$ states are generated by $hat(J)_-$.
  Orthogonalising with respect to this multiplet at $M = j_1 + j_2 - 1$ produces a highest-weight state with $J = j_1 + j_2 - 1$; repeating the construction produces multiplets with $J = j_1 + j_2, j_1 + j_2 - 1, dots$ until the lowering stops at $J = abs(j_1 - j_2)$.
  Below this value no highest-weight state is orthogonal to those already constructed; the dimension identity @eq:angular-addition-dimension confirms that all $(2 j_1 + 1)(2 j_2 + 1)$ product states have been accounted for.
  The addition rule is therefore @eq:angular-addition-rule.
]

The change of basis between the uncoupled and coupled bases is given by the Clebsch–Gordan coefficients:
#eq[$
  |j_1 j_2; J M⟩ = sum_(m_1 + m_2 = M) ⟨j_1 m_1 j_2 m_2 | J M⟩ |j_1 m_1⟩ |j_2 m_2⟩.
$] <eq:clebsch-gordan-expansion>
By convention the coefficients are real and chosen with a standard Condon–Shortley phase; they vanish unless $m_1 + m_2 = M$ and $abs(m_1) <= j_1$, $abs(m_2) <= j_2$, and they obey the orthogonality relations
#eq[$
  sum_(m_1,m_2) ⟨j_1 m_1 j_2 m_2 | J M⟩ ⟨j_1 m_1 j_2 m_2 | J' M'⟩ = delta_(J J') delta_(M M').
$] <eq:cg-orthogonality>
In practice the coefficients are obtained by starting from the highest-weight state and applying $hat(J)_-$ repeatedly, or from the recursion relations of the ladder operators; the phase and magnitude are fixed by normalisation.

#example(name: "Coupling two spin-1/2 particles")[
  For $j_1 = j_2 = 1/2$ the addition rule gives $J = 0$ and $J = 1$.
  The triplet $J = 1$ consists of
  $
    |1, 1⟩ = |↑↑⟩, quad |1, 0⟩ = (1)/(sqrt(2))(|↑↓⟩ + |↓↑⟩), quad |1, -1⟩ = |↓↓⟩,
  $
  and the singlet $J = 0$ is
  $
    |0, 0⟩ = (1)/(sqrt(2))(|↑↓⟩ - |↓↑⟩).
  $
  The triplet states are symmetric and the singlet state is antisymmetric under exchange of the two particles.
  The total spin quantum number $S = 1$ or $S = 0$ labels the triplet and singlet respectively; in a magnetic field the triplet splits into three levels while the singlet remains unshifted.
] <ex:two-spin-coupling>

For the orbital angular momentum of hydrogen coupled to the electron spin, $j_1 = ℓ$ and $j_2 = 1/2$, so the total angular momentum is
#eq[$
  j = ℓ + 1/2 quad "or" quad j = ℓ - 1/2,
$] <eq:hydrogen-total-j>
with the second value absent when $ℓ = 0$.
In the coupled basis the states are $|n, ℓ, j, m_j⟩$ with $m_j = -j, dots, j$; the magnetic quantum numbers satisfy $m_j = m_ℓ + m_s$, and the Clebsch–Gordan expansion reads
#eq[$
  |j = ℓ + 1/2, m_j⟩ = sqrt((ℓ + m_j + 1/2)/(2 ℓ + 1)) |m_ℓ = m_j - 1/2, ↑⟩ + sqrt((ℓ - m_j + 1/2)/(2 ℓ + 1)) |m_ℓ = m_j + 1/2, ↓⟩,
$] <eq:cg-l-plus>
#eq[$
  |j = ℓ - 1/2, m_j⟩ = -sqrt((ℓ - m_j + 1/2)/(2 ℓ + 1)) |m_ℓ = m_j - 1/2, ↑⟩ + sqrt((ℓ + m_j + 1/2)/(2 ℓ + 1)) |m_ℓ = m_j + 1/2, ↓⟩.
$] <eq:cg-l-minus>
For $ℓ = 0$ only the $j = 1/2$ state exists, with $m_j = plus.minus 1/2$.

The coupling of orbital and spin angular momenta also determines the spin-orbit interaction.
Relativistic expansion of the Dirac equation, or a classical estimate of the magnetic field produced by the nucleus in the electron's rest frame, yields an interaction of the form
#eq[$
  hat(H)_"SO" = xi(r) hat(bold(L)) dot hat(bold(S)),
$] <eq:spin-orbit-hamiltonian>
where the radial coefficient $xi(r)$ is proportional to $(1/r)(dif V)/(dif r)$ and includes the Thomas factor $1/2$; the full derivation is given in *The Non-Relativistic Limit and the Pauli Equation* and *Dirac Matrices, Spinors and Spin*.
The operators $hat(bold(L))^2$, $hat(bold(S))^2$, $hat(bold(J))^2$ and $hat(J)_z$ commute with $hat(H)_"SO"$, while $hat(L)_z$ and $hat(S)_z$ separately do not; hence $ℓ$, $s = 1/2$, $j$ and $m_j$ are good quantum numbers.
Using $hat(bold(J))^2 = hat(bold(L))^2 + hat(bold(S))^2 + 2 hat(bold(L)) dot hat(bold(S))$, the eigenvalues of the scalar product are
#eq[$
  ⟨hat(bold(L)) dot hat(bold(S))⟩ = (planck^2)/(2)[j(j+1) - ℓ(ℓ+1) - s(s+1)] = cases(
    (planck^2 ℓ)/(2) & "for" j = ℓ + 1/2,
    - (planck^2(ℓ+1))/(2) & "for" j = ℓ - 1/2
  ).
$] <eq:ls-eigenvalues>
The two $j$ values therefore split in energy, producing the fine-structure doublet of hydrogen and the alkali doublets such as the sodium $D_1$–$D_2$ pair; the quantitative fine-structure formula is derived in *Fine Structure of Hydrogen*.

#note(title: "Coupling schemes in many-electron atoms")[
  For several electrons the individual orbital momenta and spins can couple first to total $bold(L)$ and total $bold(S)$, which then couple to $bold(J)$ (Russell–Saunders or LS coupling), or each electron spin can couple to its own orbital momentum to form individual $j_i$ that then couple to $bold(J)$ (jj coupling).
  LS coupling is appropriate for light atoms where electrostatic interactions dominate the spin-orbit coupling; jj coupling is appropriate for heavy atoms where spin-orbit coupling is strong.
  Many-electron configurations, Hund's rules and the periodic table are developed in *Electronic Configuration and the Periodic Table*.
]

== The Anomalous Zeeman Effect // 反常塞曼效应

The orbital magnetic moment of *Orbital Magnetic Moment and the Normal Zeeman Effect* predicted a symmetric Zeeman triplet with a gyromagnetic ratio $g_L = 1$.
The electron spin has $g_s approx 2$, and an atom with both orbital and spin angular momentum has a total magnetic moment that is not parallel to its total angular momentum; the weak-field splitting is then governed by the Landé $g$ factor and produces the *anomalous Zeeman effect* observed in hydrogen and the alkali atoms.

For an electron with orbital and spin angular momenta, the total magnetic moment operator is
#eq[$
  hat(bold(mu)) = - (e)/(2 m_e)(hat(bold(L)) + g_s hat(bold(S))) approx - (mu_B)/(planck)(hat(bold(L)) + 2 hat(bold(S))).
$] <eq:anomalous-magnetic-moment>
In a weak magnetic field the Zeeman Hamiltonian
#eq[$
  hat(H)_Z = - hat(bold(mu)) dot bold(B) = (mu_B B)/(planck)(hat(L)_z + g_s hat(S)_z) approx (mu_B B)/(planck)(hat(L)_z + 2 hat(S)_z)
$] <eq:anomalous-zeeman-hamiltonian>
must be treated inside the degenerate subspace of fixed total angular momentum $bold(J) = bold(L) + bold(S)$.
The spin-orbit interaction of *Addition of Angular Momenta* couples $bold(L)$ and $bold(S)$ into $bold(J)$; when the fine-structure splitting is large compared with $mu_B B$, the good quantum numbers are $L$, $S$, $J$ and $M_J$, and the perturbation is diagonalised in the coupled basis $|L, S; J, M_J⟩$.

Within a fixed $J$ multiplet the vector operator $bold(L)$ is proportional to $bold(J)$ in its matrix elements, and similarly for $bold(S)$:
#eq[$
  ⟨hat(bold(L))⟩ = (⟨hat(bold(L)) dot hat(bold(J))⟩)/(planck^2 J(J + 1)) ⟨hat(bold(J))⟩, quad ⟨hat(bold(S))⟩ = (⟨hat(bold(S)) dot hat(bold(J))⟩)/(planck^2 J(J + 1)) ⟨hat(bold(J))⟩.
$] <eq:projection-theorem>
Using $hat(bold(J)) = hat(bold(L)) + hat(bold(S))$ gives
#eq[$
  hat(bold(L)) dot hat(bold(J)) = (1)/(2)(hat(J)^2 + hat(L)^2 - hat(S)^2), quad hat(bold(S)) dot hat(bold(J)) = (1)/(2)(hat(J)^2 + hat(S)^2 - hat(L)^2),
$] <eq:ls-j-identities>
whose eigenvalues are $planck^2[J(J+1)+L(L+1)-S(S+1)]/2$ and $planck^2[J(J+1)+S(S+1)-L(L+1)]/2$.

#proposition(name: "Landé g Factor and Weak-Field Zeeman Splitting")[
  In the weak-field regime $mu_B B << Delta E_"fine"$, the first-order Zeeman shift of a level with quantum numbers $L$, $S$, $J$ (with $J != 0$) is
  #eq[$
    Delta E_(J, M_J) = g_J mu_B B M_J, quad M_J = -J, -J + 1, dots, J,
  $] <eq:lande-zeeman-shift>
  where the *Landé g factor* is
  #eq[$
    g_J = g_L (J(J+1) + L(L+1) - S(S+1))/(2 J(J+1)) + g_S (J(J+1) + S(S+1) - L(L+1))/(2 J(J+1)).
  $] <eq:lande-g-factor>
  With $g_L = 1$ and $g_S = 2$, this reduces to
  #eq[$
    g_J = 1 + (J(J+1) + S(S+1) - L(L+1))/(2 J(J+1)).
  $] <eq:lande-g-factor-simple>
] <prop:lande-g>

#proof(name: "of the Landé g factor")[
  In the weak-field limit the unperturbed Hamiltonian is $hat(H)_0 = hat(H)_"Coulomb" + hat(H)_"SO"$, whose eigenstates are labelled by $L$, $S$, $J$, $M_J$.
  The Zeeman operator @eq:anomalous-zeeman-hamiltonian is proportional to $hat(L)_z + g_S hat(S)_z$; within the fixed $(L, S, J)$ subspace the projection theorem @eq:projection-theorem expresses the matrix elements of $hat(bold(L))$ and $hat(bold(S))$ as multiples of those of $hat(bold(J))$.
  Taking the $z$-component and inserting the eigenvalues @eq:ls-j-identities gives
  $
    ⟨hat(L)_z + g_S hat(S)_z⟩ = [ (J(J+1)+L(L+1)-S(S+1))/(2 J(J+1)) + g_S (J(J+1)+S(S+1)-L(L+1))/(2 J(J+1)) ] ⟨hat(J)_z⟩,
  $
  and putting $⟨hat(J)_z⟩ = planck M_J$ produces @eq:lande-zeeman-shift and @eq:lande-g-factor.
  For $J = 0$ the denominator vanishes and the first-order Zeeman shift is zero; the level does not split to first order.
]

Thus the magnetic sublevels are equally spaced with the *effective* spacing $g_J mu_B B$, which differs from one level to another.
An electric-dipole transition between an upper level $(L', S, J')$ and a lower level $(L, S, J)$ with magnetic quantum numbers $M_J'$ and $M_J$ has frequency
#eq[$
  planck omega = planck omega_0 + mu_B B(g_(J') M_J' - g_J M_J), quad omega_0 = (E^0_(J') - E^0_J)/(planck),
$] <eq:anomalous-zeeman-frequency>
with the selection rules $Delta M_J = 0, plus.minus 1$, $Delta J = 0, plus.minus 1$ (not $J = 0 -> J' = 0$) and $Delta S = 0$, $Delta L = plus.minus 1$ in the LS-coupling approximation.
Because $g_(J')$ and $g_J$ are generally different, the allowed transitions produce more than three lines, with spacings and relative intensities that depend on the pair of $J$ values; this is the anomalous Zeeman pattern.
The normal Zeeman triplet is recovered when $S = 0$ (so $J = L$ and $g_J = 1$) or when the orbital angular momentum is absent; for transitions between singlet states the Landé factors are both one and the triplet @eq:normal-zeeman-triplet is regained.

#example(name: "Landé g factors of the n = 2 hydrogen levels")[
  For the $2s$ state $L = 0$, $S = 1/2$, so $J = 1/2$ and @eq:lande-g-factor-simple gives $g_J = 2$.
  For the $2p$ state $L = 1$, $S = 1/2$: the two total angular momenta are $J = 1/2$ and $J = 3/2$.
  Inserting the values into @eq:lande-g-factor-simple gives
  $
    g_(J)(p, 1/2) = 1 + ((3/4) + (3/4) - 2)/(2 dot (3/4)) = 1 - (1)/(3) = (2)/(3),
  $
  $
    g_(J)(p, 3/2) = 1 + ((15/4) + (3/4) - 2)/(2 dot (15/4)) = 1 + (5/2)/(15/2) = (4)/(3).
  $
  The $2S_(1/2)$ and $2P_(1/2)$ levels both have $J = 1/2$ but different Landé factors $2$ and $2/3$, which is why transitions such as the Lyman-$alpha$ line split into a characteristic anomalous pattern rather than a simple triplet.
] <ex:lande-g-n2>

In the opposite limit, $mu_B B >> Delta E_"fine"$, the magnetic field dominates the spin-orbit coupling and $J$ ceases to be a good quantum number.
The Zeeman term @eq:anomalous-zeeman-hamiltonian is then diagonal in the basis $|m_L, m_S⟩$, with the first-order energy shifts
#eq[$
  Delta E_(m_L, m_S) = mu_B B(m_L + g_S m_S) approx mu_B B(m_L + 2 m_S).
$] <eq:paschen-back-shift>
This is the *Paschen–Back effect*.
Because the electric-dipole operator does not act on spin, the strong-field selection rules are $Delta m_S = 0$ and $Delta m_L = 0, plus.minus 1$; the spin-dependent part cancels in the transition energy, so the spectral lines regroup into a normal Zeeman triplet as the field is increased, although the intensities and the detailed level pattern differ from the weak-field limit.
At intermediate fields neither $J$ nor $(m_L, m_S)$ are exact good quantum numbers, the levels mix and the spectrum shows the full anomalous structure; the perturbation treatment through the weak, intermediate and strong regimes is developed in *The Zeeman Effect*, and the fine-structure splittings that set the crossover field are derived in *Fine Structure of Hydrogen*.

#note(title: "Normal, anomalous and Paschen–Back regimes")[
  - *Normal Zeeman* ($S = 0$ or orbital-only model): a triplet with spacing $mu_B B$, Landé factor $g_J = 1$.
  - *Anomalous Zeeman* (weak field, spin present): levels split by $g_J mu_B B M_J$ with Landé factors given by @eq:lande-g-factor; the spectral pattern has more than three components and depends on the $L$, $S$, $J$ values of the two levels.
  - *Paschen–Back* (strong field): the magnetic field decouples $bold(L)$ and $bold(S)$; the shifts are $mu_B B(m_L + 2 m_S)$ and the pattern approaches the normal triplet.
  The crossover occurs when $mu_B B$ is comparable with the fine-structure splitting between the $J$ levels, which is of order $alpha^2$ times the Coulomb energy; in hydrogen this corresponds to fields of a few tesla.
]

The anomalous Zeeman effect was the historical triumph of the spin hypothesis: the $g_s approx 2$ value inferred from the splitting patterns could not be explained by orbital angular momentum alone, and the systematic classification of Zeeman patterns in terms of $L$, $S$ and $J$ provided strong evidence for the vector addition rule of *Addition of Angular Momenta*.
Together with the fine-structure doublets of the alkali spectra, it showed that the electron must possess the intrinsic spin-$1/2$ degree of freedom introduced in *The Stern-Gerlach Experiment*.

Chapter 10 has introduced spin as an intrinsic two-state angular momentum, represented the spin-$1/2$ operators by the Pauli matrices on spinors and the Bloch sphere, followed the spin precession in a magnetic field together with the resonance principle of NMR and MRI, coupled orbital and spin angular momenta with Clebsch–Gordan coefficients and total $bold(J)$, and derived the Landé $g$ factor and the anomalous Zeeman pattern that distinguishes the weak-field and strong-field regimes.
The next chapter develops time-independent perturbation theory, which is needed to treat the fine structure and the Zeeman effect quantitatively.

// ==========================================================================
// References (参考文献)
// ==========================================================================
// 教材基线：@li2026（大学物理教程 下册，第 5 篇 量子物理）
// 结构与表述参照：@griffiths2018 @sakurai2021 @shankar1994 @cohen1977 @dirac1958
//   @landau1977 @feynman1965
// Part IV（核物理/固体/超导）参考：@eisberg1985 @kittel2005 @tinkham1996
// Part V（量子信息）参考：@nielsen2010
#bibliography("references.bib", title: "References", full: true)
