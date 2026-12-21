#import "../../TypstTemplate/math-notes.typ": *

#set document(
  title: "Chimie structurale",
  author: "Violet",
  date: datetime.today(),
)

#show: apply-style

// --------------------------------------------------------------------------
// Cover + Outline
// --------------------------------------------------------------------------

#make-cover(
  "Chimie structurale",
  "Violet",
  subtitle: "A notebook for structural chemistry",
  institute: "Notiz Mathematiques",
  date: datetime.today().display(),
  version: "v0.1.0",
  extra-info: "This is a notebook for structural chemistry.",
)

#make-outline(depth: 2, title: "Contents")

// ==========================================================================
// 目录蓝图 (Planned Outline)
// ==========================================================================
// 主线叙事：量子化学结论与对称性工具 → 化学键与电子结构 → 光谱表征 →
//           晶体与固体结构 → 次级键/超分子/软物质 → 进阶专题
//
// 本笔记的主线是"从微观电子结构到宏观凝聚态结构"：
// Part I 把量子力学结论编译成化学语言并建立势能面图像；
// Part II 建立分子对称性与群论应用工具（表示论本身归抽象代数）；
// Part III 用这些工具系统处理双原子、多原子、共轭、配位、金属有机与簇合物，
//         并把计算化学方法作为现代结构化学的定量延伸；
// Part IV 处理分子光谱与结构表征（谱学是结构信息的实验来源）；
// Part V 从分子上升到晶体与固体，建立点阵、空间群、典型结构与衍射方法；
// Part VI 处理分子间的弱相互作用、超分子与软物质；
// Part VII 收录轨道对称性、非绝热动力学、分子磁性/输运、纳米结构与数据驱动方法等专题。
//
// 教材基线（取多本经典教材的并集，知识点集合 ⊇ 教科书基线）：
// - 周公度、段连运《结构化学基础》（第5版，北京大学出版社，2017）：全 10 章
// - 徐光宪、王祥云《物质结构》（第2版，科学出版社，2010）：全 15 章
// - Cotton, Chemical Applications of Group Theory (3rd ed., Wiley, 1990)
// - Miessler, Fischer & Tarr, Inorganic Chemistry (5th ed., Pearson, 2014)
// - Atkins, de Paula & Keeler, Atkins' Physical Chemistry (11th ed., OUP, 2018)
// - Harris & Bertolucci, Symmetry and Spectroscopy (Dover, 1989)
// - Giacovazzo (ed.), Fundamentals of Crystallography (3rd ed., OUP, 2011)
// - Housecroft & Sharpe, Inorganic Chemistry (5th ed., Pearson, 2018)
// - Levine, Quantum Chemistry (7th ed., Pearson, 2014)
// - Jensen, Introduction to Computational Chemistry (3rd ed., Wiley, 2017)
// - Hollas, Modern Spectroscopy (4th ed., Wiley, 2004)
// - International Tables for Crystallography, Vol. A (6th ed., IUCr/Wiley, 2016)
//
// 职责边界 (SRP Boundaries)：
// - 本笔记负责：结构化学本体的全部内容——原子结构的化学结论与光谱项、
//   Born-Oppenheimer 近似与势能面、分子对称性与点群、特征标表的化学应用、
//   SALC 与简正振动分析、化学键理论（MO/VB/Hückel/配体场/金属有机/簇合物）、
//   计算结构化学方法、分子光谱与结构表征、晶体点阵/空间群/典型晶体结构/
//   X 射线与中子/电子衍射、固体结构—性能关系、次级键与超分子、
//   高分子/液晶/生物大分子结构、以及轨道对称性等进阶专题。
// - 量子力学公设、Schrödinger 方程、箱中粒子、线性谐振子、角动量、自旋、
//   氢原子严格解、微扰/变分法推导、Pauli 原理与全同粒子、散射理论
//   → Mécanique quantique；本笔记只在 Ch 2 汇集化学结论，并引用其符号与结论
// - 群的定义/子群/陪集/正规子群/同态/群作用/共轭类，以及**群表示论**
//   （矩阵表示、不可约表示、Schur 引理、大正交定理、特征标理论）
//   → Algèbre Abstraite；本笔记 Ch 4–5 只讲分子几何对称性、点群判定、
//   特征标表的查法与化学应用，不证明表示论定理
// - 本征值问题、对角化、Jordan 标准型、二次型、内积空间
//   → Algèbre Linéaire；本笔记的久期方程、矩阵表示与正交对角化均直接引用
// - 数值线性代数、插值/逼近、数值优化、ODE 数值解 → Analyse Numérique；
//   本笔记 Ch 13 只引用其算法作为计算化学的底层工具
// - 电磁波、辐射、光子与电磁场理论 → Optique / Électrodynamique；
//   本笔记 Ch 14–15 只引用辐射—物质相互作用的物理基础
// - 热力学定律、统计分布、相平衡一般理论 → Thermodynamique；
//   本笔记 Ch 13、18–23 只引用热力学/统计结论（如 Born-Haber 循环、相稳定性）
// - 描述性主族元素化学、有机反应机理与合成、配位反应动力学与催化循环
//   → 不属于本笔记；本笔记只保留结构、成键与轨道对称性相关部分
// - 二维材料/拓扑材料/超导的完整理论 → Mécanique quantique Part IV–V 及后续专题；
//   本笔记 Ch 23、Ch 31 只从结构化学角度作导论
//
// 与相关笔记的衔接：
// - Ch 2 直接引用 Mécanique quantique 的氢原子、角动量、自旋与多电子原子结论；
//   原子光谱项（微观状态、L-S 耦合、Hund 规则）是结构化学的新增内容，保留在此
// - Ch 4–5 假设 Algèbre Abstraite 已给出群表示论；结构化学只使用
//   可约表示分解公式、直积与特征标表，不重复群论基础
// - Ch 8 对 H2+ 与 H2 的 LCAO/变分处理只引用 Mécanique quantique 的结论，
//   不再重做变分积分；重点放在分子轨道能级图、化学键与光谱项
// - Ch 14–15 的跃迁速率与 Fermi 黄金规则、电偶极选律引用 Mécanique quantique；
//   本笔记聚焦分子光谱的能级模型、谱图解析与结构归属
// - Ch 18–23 的晶体学与固体结构自成体系；Ch 23 的能带理论只引用
//   Mécanique quantique 的 Bloch/紧束缚结论，侧重化学视角的结构—性能关系
//
// 修订记录：
// - 2026-12-21 v1（本版）：初版目录蓝图，7 Part / 32 Chapter。
//   Preliminaries 按仓库规范放在 Part I 第 1 章，其余章节编号整体顺延；
//   群表示论交给 Algèbre Abstraite，本笔记只保留 Ch 5 的特征标表化学应用；
//   量子力学推导全部引用 Mécanique quantique，本笔记只保留化学结论与势能面。

// ==========================================================================
// Part I — Foundations: Preliminaries, Atoms and Potential Energy Surfaces
// （基础：预备知识、原子结构与势能面）
// ==========================================================================
// 设计思路：主线的起点，把量子力学结果编译成结构化学的语言。
//           Ch 1 Preliminaries 集中符号、单位与跨笔记引用约定（按仓库规范
//           作为 Part I 第 1 章）；Ch 2 不重解 Schrödinger 方程，只保留
//           化学必需的原子光谱项、周期性质与相对论效应；
//           Ch 3 建立 Born-Oppenheimer 近似与势能面，这是后续所有分子结构、
//           光谱与反应路径讨论的共同舞台。
// 对应教材：周公度 Ch 1–2（量子力学基础与原子结构）；徐光宪 Ch 1–2；
//           Atkins Focus 7–8；Miessler Ch 2；Levine 相关章节（推导引用量子力学笔记）

// --- Chapter 1: Preliminaries (预备知识) ---

//   Section 1.1: Notations and Chemical Conventions (符号与化学约定)
//     - 元素符号、核素记号、原子单位与结构化学常用符号
//     - 电子组态、光谱项、点群与空间群记号约定
//     - 键级、形式电荷、氧化态、电子计数约定（18e、Wade 规则等）
//   Section 1.2: Units, Constants and Conversion Factors (单位、常数与换算)
//     - 原子单位制（a.u.）与 SI 单位换算
//     - 能量、波数、波长、频率、温度之间的换算
//     - 光谱学与晶体学常用单位与数据表说明
//   Section 1.3: Scope and Cross-References (范围与交叉引用)
//     - 本笔记与 Mécanique quantique、Algèbre Abstraite、Algèbre Linéaire、
//       Analyse Numérique 等笔记的分工与引用约定
//     - 全书章节依赖关系与阅读路径

// --- Chapter 2: Electronic Structure of Atoms: Chemical Consequences (原子的电子结构与化学结论) ---

//   Section 2.1: Hydrogen-Like Orbitals and the Orbital Model (类氢轨道与轨道模型)
//     - 类氢轨道的量子数 n、l、m 与轨道形状、相位、节点、径向分布
//     - 轨道等值面、电子云与化学中常用的轨道图像
//     - 轨道能量与简并度（结论，推导引用 Mécanique quantique）
//   Section 2.2: Many-Electron Atoms: Screening and Electron Configurations (多电子原子：屏蔽与电子组态)
//     - 独立电子近似、有效核电荷与屏蔽常数
//     - Slater 规则、电子排布、Aufbau 原理与 Hund 规则
//     - 电离能、电子亲和能、电负性、原子与离子半径的周期变化
//     - 镧系收缩与相对论效应对周期性质的影响
//   Section 2.3: Atomic Term Symbols and Atomic Spectra (原子光谱项与原子光谱)
//     - 微观状态、L-S 耦合与光谱项符号 (2S+1)L_J
//     - Hund 规则确定基态光谱项；j-j 耦合与重元素
//     - 原子光谱选律与 Zeeman/Stark 效应概要
//     - 原子光谱在元素分析与结构鉴定中的应用
//   Section 2.4: Periodic Properties and Relativistic Effects (周期性质与相对论效应)
//     - 原子结构参数与周期律的定量描述
//     - 相对论收缩、自旋-轨道分裂与重元素化学异常
//     - 周期表分区（s/p/d/f）与化学成键倾向

// --- Chapter 3: Born-Oppenheimer Approximation and Potential Energy Surfaces (Born-Oppenheimer 近似与势能面) ---

//   Section 3.1: Separation of Electronic and Nuclear Motion (电子运动与核运动的分离)
//     - 分子哈密顿量与 Born-Oppenheimer 近似（陈述与适用条件，引用量子力学）
//     - 电子能量对核坐标的依赖与有效势能面
//   Section 3.2: Potential Energy Surfaces and Molecular Geometries (势能面与分子构型)
//     - 势能面的驻点：极小值、鞍点、过渡态与反应路径
//     - 平衡构型、振动频率与势能面曲率
//     - 势能面的对称性与解离极限
//   Section 3.3: Electronic, Vibrational and Rotational Energy Scales (电子、振动与转动能量尺度)
//     - 三种运动的时间尺度与能量量级分离
//     -  Born-Oppenheimer 近似下的分子光谱层次（电子-振动-转动）
//   Section 3.4: Diabatic States, Avoided Crossings and Conical Intersections (绝热态、避免交叉与锥形交叉)
//     - 绝热与非绝热表象
//     - 避免交叉与电子态混合
//     - 锥形交叉与非绝热过程初步（详见 Ch 29）

// ==========================================================================
// Part II — Molecular Symmetry and Group-Theoretic Methods
// （分子对称性与群论方法）
// ==========================================================================
// 设计思路：对称性是结构化学的核心工具，位置放在成键之前，便于后续 MO 图、
//           配体场、选律和振动分析直接调用。群表示论（表示、特征标、
//           大正交定理、Schur 引理）由 Algèbre Abstraite 承担；
//           本 Part 只负责：几何对称操作与分子点群（Ch 4）、特征标表的化学
//           使用与可约表示分解（Ch 5）、SALC 与对称性 MO（Ch 6）、
//           简正振动与选律（Ch 7）。
// 对应教材：Cotton Ch 1–6（其中群论定义与表示论部分引用抽象代数笔记）；
//           周公度 Ch 4；徐光宪 Ch 4；Harris & Bertolucci Ch 1–3；Miessler Ch 4

// --- Chapter 4: Molecular Symmetry: Operations, Elements and Point Groups (分子对称：操作、元素与点群) ---

//   Section 4.1: Symmetry Operations and Symmetry Elements (对称操作与对称元素)
//     - 恒等 E、旋转 C_n、反映 σ、反演 i、旋转反映 S_n
//     - 对称元素与对称操作的对应关系
//     - 连续旋转轴与线性分子的对称性
//   Section 4.2: Products of Operations and Molecular Symmetry Groups (操作乘积与分子对称群)
//     - 对称操作乘法表与群封闭性
//     - 共轭类与对称操作的分类（群论定义引用 Algèbre Abstraite）
//   Section 4.3: Classification and Assignment of Point Groups (点群分类与判定)
//     - C、D、S、T、O、I 各点群族及 C∞v、D∞h
//     - 分子点群判定的流程图与典型分子示例
//     - 点群子群关系与分子构型变化下的对称性降低
//   Section 4.4: Symmetry Criteria for Molecular Properties (分子性质的对称性判据)
//     - 手性与旋光性的对称判据
//     - 偶极矩、极化率张量与对称性
//     - 对称性允许/禁阻的定性判断

// --- Chapter 5: Character Tables and Their Applications (特征标表及其应用) ---

//   Section 5.1: Representations and Characters: The Chemical Usage (表示与特征标：化学用法)
//     - 可约表示、不可约表示与特征标（工具引用 Algèbre Abstraite）
//     - 大正交定理与可约表示分解公式
//     - 化学问题中表示的来源：原子轨道、位移坐标、电子态
//   Section 5.2: Character Tables and Mulliken Symbols (特征标表与 Mulliken 符号)
//     - 特征标表的结构：类、特征标、基函数与操作
//     - Mulliken 符号与不可约表示命名
//     - 常用点群特征标表查表方法（完整表见附录 A）
//   Section 5.3: Direct Products and Symmetry Selection Rules (直积与对称性选律)
//     - 直积表示与分解
//     - 积分消失规则与矩阵元对称性
//     - 电子跃迁、振动跃迁与对称性选律
//   Section 5.4: Representations from Atomic Orbitals and Coordinates (由轨道与坐标构造表示)
//     - 由 s、p、d 轨道构造表示并约化
//     - 由笛卡尔坐标与核位移构造表示
//     - 典型分子的表示约化实例

// --- Chapter 6: Symmetry-Adapted Linear Combinations and Molecular Orbitals (对称性适配线性组合与分子轨道) ---

//   Section 6.1: Equivalent Atoms and Ligand Group Orbitals (等价原子与配体群轨道)
//     - 等价原子集合与配体轨道基组
//     - 配体群轨道的对称性分类
//   Section 6.2: Projection Operators and SALC Construction (投影算符与 SALC 构造)
//     - 投影算符公式及其化学用法（群表示论工具引用抽象代数）
//     - NH3、H2O、CH4、SF6、ML6 等 SALC 构造实例
//   Section 6.3: Symmetry of Central-Atom Orbitals (中心原子轨道的对称性)
//     - 中心原子 s、p、d 轨道的不可约表示归属
//     - 成键/非键/反键相互作用的对称性匹配条件
//   Section 6.4: Group-Theoretical Construction of Molecular Orbital Diagrams (用群论构造分子轨道图)
//     - 中心原子轨道与配体群轨道的组合
//     - 能级匹配、相互作用强弱与轨道混合
//     - 分子轨道对称性与电子占据

// --- Chapter 7: Molecular Vibrations and Symmetry Selection Rules (分子振动与对称性选律) ---

//   Section 7.1: Nuclear Displacement Representations and Degrees of Freedom (核位移表示与自由度)
//     - 3N 个笛卡尔位移的表示与 3N-6 / 3N-5 简正模数
//     - 平动、转动与振动的对称性分解
//   Section 7.2: Normal Modes and Irreducible Representations (简正模与不可约表示)
//     - 简正模的分类、简并度与不可约表示
//     - 振动模式的图形表示与对称性标记
//   Section 7.3: Infrared and Raman Activity (红外与 Raman 活性)
//     - 偶极矩变化与红外活性（跃迁偶极矩）
//     - 极化率变化与 Raman 活性
//     - 互斥规则、选律与对称性判据
//   Section 7.4: Symmetry Analysis of Vibrations: Worked Examples (简正振动对称性分析实例)
//     - H2O、CO2、NH3、CH4、苯等典型分子的完整分析
//     - 振动频率与结构信息的对应
//   Section 7.5: Vibronic Coupling and Jahn-Teller Symmetry (振电耦合与 Jahn-Teller 对称性)
//     - 电子态与振动模的耦合对称性
//     - Jahn-Teller 不稳定性与畸变模式的对称性条件
//     - 初步介绍，深入理论见 Ch 29

// ==========================================================================
// Part III — Chemical Bonding and Electronic Structure
// （化学键与电子结构）
// ==========================================================================
// 设计思路：Part II 的对称性工具在此全面投入使用。主线是"从最简单的双原子键
//           到多原子、共轭、配位、金属有机与簇合物，再到定量计算方法"：
//           Ch 8 双原子分子（LCAO/变分结论引用量子力学，重点在 MO 图与 VB）；
//           Ch 9 多原子定域键与几何构型；Ch 10 共轭体系与 Hückel 理论；
//           Ch 11 配位化合物与配体场理论；Ch 12 金属有机、簇合物与硼烷；
//           Ch 13 计算结构化学方法。该 Part 为本书最核心的化学成键理论块。
// 对应教材：周公度 Ch 3、5、6；徐光宪 Ch 3、5–8；Cotton Ch 7–9；
//           Miessler Ch 3、5、9–14；Atkins Focus 9；Levine 与 Jensen 相关章节

// --- Chapter 8: Diatomic Molecules: MO and VB Theories (双原子分子：分子轨道与价键理论) ---

//   Section 8.1: Bonding Concepts: H2+ and H2 from Known Results (成键概念：由已知结果看 H2+ 与 H2)
//     - 化学键的定义与类型概览
//     - H2+ 的 LCAO-MO 与变分结果（引用 Mécanique quantique）
//     - H2 的 MO 与 VB 处理、交换积分与共价键本质（结论性回顾）
//   Section 8.2: Homonuclear Diatomic MO Diagrams and s-p Mixing (同核双原子分子轨道图与 s-p 混合)
//     - 第二周期同核双原子分子的 MO 能级图
//     - s-p 混合对能级顺序的影响（B2、C2、N2、O2、F2）
//     - 键级、键长、键能与磁性
//   Section 8.3: Heteronuclear Diatomics and Bond Polarity (异核双原子分子与键极性)
//     - 异核双原子分子 MO 图与极性键
//     - 电负性差、偶极矩与离子性
//     - CO、NO、HF 等典型分子
//   Section 8.4: Valence Bond Theory, Resonance and Comparison with MO Theory (价键理论、共振与 MO 比较)
//     - 价键法的电子配对与共振
//     - VB 与 MO 的等价性与差异
//     - 电子相关与多参考特征初步
//   Section 8.5: Electronic States and Term Symbols of Diatomic Molecules (双原子分子电子态与光谱项)
//     - 分子光谱项符号与电子态分类
//     - 同核/异核双原子分子的电子态与选律
//     - 与 Ch 15 电子光谱的衔接

// --- Chapter 9: Polyatomic Molecules: Localized Bonds and Geometry (多原子分子：定域键与几何构型) ---

//   Section 9.1: VSEPR and Stereochemical Prediction (VSEPR 与立体化学预测)
//     - 电子对互斥模型与分子几何构型
//     - 孤对电子、多重键与畸变规则
//   Section 9.2: Hybridization and Localized Bond Orbitals (杂化轨道与定域键轨道)
//     - sp、sp2、sp3 杂化与不等价杂化
//     - Bent 规则、杂化模型的适用范围与局限
//   Section 9.3: Symmetry-Adapted MOs of Small Polyatomics (小多原子分子的对称性适配分子轨道)
//     - AH2、AH3、AH4 等分子的 MO 图（用 Ch 6 的 SALC 方法）
//     - Walsh 图与分子构型变化
//   Section 9.4: Electron-Deficient Bonding and Three-Center Bonds (缺电子成键与三中心键)
//     - 三中心二电子键与三中心四电子键
//     - 硼烷结构、styx 记号与缺电子多中心键
//     - 八隅律的扩展与电子计数

// --- Chapter 10: Conjugated Systems and Hückel Theory (共轭体系与 Hückel 理论) ---

//   Section 10.1: Hückel Approximations and the Secular Determinant (Hückel 近似与久期行列式)
//     - Hückel 近似：仅考虑相邻 p 轨道作用
//     - Coulomb 积分 α、共振积分 β 与久期行列式
//     - 用线性代数方法求解本征值与本征矢（引用 Algèbre Linéaire）
//   Section 10.2: π-Electron Energy Levels, Bond Orders and Charge Distributions (π 电子能级、键级与电荷分布)
//     - 乙烯、烯丙基、丁二烯、环丁二烯、苯等共轭体系的 Hückel 能级
//     - π 电子总能量、键级、电荷密度与自由价
//     - 分子轨道图与电子占据
//   Section 10.3: Aromaticity and Antiaromaticity (芳香性与反芳香性)
//     - Hückel 4n+2 规则
//     - 环电流、磁性与芳香稳定化
//     - 多环芳烃、杂环与 Möbius 芳香性初步
//   Section 10.4: Frontier Orbitals and Reactivity (前线轨道与反应活性)
//     - HOMO/LUMO 与前线轨道理论
//     - 亲电/亲核/自由基反应的轨道控制
//     - Fukui 函数与反应性描述符初步（详见 Ch 28）
//   Section 10.5: Beyond Hückel: Extended Hückel, PPP and Tight-Binding Models (超越 Hückel：扩展 Hückel、PPP 与紧束缚模型)
//     - 扩展 Hückel 方法与重叠积分
//     - Pariser-Parr-Pople 模型与电子相互作用
//     - 紧束缚 π 模型与固体能带的联系

// --- Chapter 11: Coordination Compounds and Ligand Field Theory (配位化合物与配体场理论) ---

//   Section 11.1: Coordination Polyhedra and Isomerism (配位多面体与异构现象)
//     - 配位数、配位多面体与配位几何
//     - 几何异构、光学异构与配位异构
//     - 配合物的结构表征概览
//   Section 11.2: Crystal Field Theory and Ligand Field Stabilization (晶体场理论与配体场稳定化)
//     - 八面体、四面体、平面四方形晶体场分裂
//     - 分裂能 Δ、配对能 P 与高/低自旋
//     - 晶体场稳定化能（CFSE）与 Jahn-Teller 畸变
//   Section 11.3: Ligand Field MO Theory and σ/π Bonding (配体场分子轨道理论与 σ/π 成键)
//     - 八面体 ML6 的 σ 成键分子轨道
//     - π 给体、π 受体与反馈 π 键
//     - 光谱化学序列的 MO 解释
//   Section 11.4: Electronic Spectra of Complexes (配合物电子光谱)
//     - d-d 跃迁、选律与谱带强度
//     - Tanabe-Sugano 图与 Racah 参数
//     - 电荷迁移跃迁与混合价配合物
//   Section 11.5: Magnetism and Spin States of Complexes (配合物磁性与自旋态)
//     - 自旋磁矩、轨道贡献与磁化率
//     - 自旋交叉与配位场变化
//     - 双核/多核配合物的交换耦合初步

// --- Chapter 12: Organometallic, Cluster and Cage Structures (金属有机、簇合物与笼状结构) ---

//   Section 12.1: Metal Carbonyls, Nitrosyls and Synergic σ-π Bonding (金属羰基、亚硝酰与 σ-π 协同成键)
//     - CO、NO 的配位方式与反馈 π 键
//     - 羰基红外频率与电子密度诊断
//     - 多核金属羰基的结构
//   Section 12.2: Alkene, Alkyne, Allyl and Arene Complexes (烯烃、炔烃、烯丙基与芳烃配合物)
//     - Dewar-Chatt-Duncanson 模型
//     - hapticity 与配位模式
//     - 夹心配合物与环多烯配合物
//   Section 12.3: Metal-Metal Bonds and Multiple Metal-Metal Bonds (金属-金属键与多重键)
//     - 金属-金属键的电子组态与键级
//     - 四重键、五重键与 δ 键
//     - 金属-金属键的长度与磁性判据
//   Section 12.4: Metal Clusters and Electron-Counting Rules (金属簇合物与电子计数规则)
//     - 18 电子规则与 16 电子规则
//     - Wade-Mingos 规则与多面体骨架电子对理论
//     - 等瓣相似（isolobal analogy）与簇合物反应性
//   Section 12.5: Boranes, Carboranes and Electron-Deficient Clusters (硼烷、碳硼烷与缺电子簇合物)
//     - closo/nido/arachno 结构系列
//     - 硼烷与碳硼烷的电子计数
//     - 与 Ch 9 缺电子成键的呼应

// --- Chapter 13: Electronic Structure Methods and Computational Structural Chemistry (电子结构方法与计算结构化学) ---

//   Section 13.1: Hartree-Fock and Self-Consistent Field Methods (Hartree-Fock 与自洽场方法)
//     - 独立电子模型、Slater 行列式与有效单电子方程
//     - SCF 迭代流程
//     - Koopmans 定理与轨道能近似
//   Section 13.2: Basis Sets and Practical Approximations (基组与实用近似)
//     - Slater 型与 Gaussian 型基组
//     - 最小基、分裂价基、极化函数与弥散函数
//     - 基组重叠误差与计算成本
//   Section 13.3: Electron Correlation: CI, MCSCF, MP and Coupled Cluster (电子相关：CI、MCSCF、MP 与耦合簇)
//     - 动态相关与静态相关
//     - 组态相互作用、MCSCF/CASSCF
//     - Møller-Plesset 微扰与耦合簇方法
//   Section 13.4: Density Functional Theory (密度泛函理论)
//     - Hohenberg-Kohn 定理与 Kohn-Sham 方程
//     - LDA、GGA、杂化泛函与色散校正
//     - DFT 的适用范围与常见误差
//   Section 13.5: Semi-Empirical, Tight-Binding and Molecular Mechanics Methods (半经验、紧束缚与分子力学方法)
//     - 半经验方法（AM1/PM3 等）与紧束缚 DFTB
//     - 分子力学力场与势能函数
//     - QM/MM 与多尺度方法
//   Section 13.6: Potential Energy Surfaces, Geometry Optimization and Transition States (势能面、几何优化与过渡态)
//     - 势能面搜寻与优化算法（引用 Analyse Numérique）
//     - 频率计算与驻点性质判定
//     - 过渡态搜索与内禀反应坐标
//   Section 13.7: Excited States and Computational Spectroscopy (激发态与计算光谱)
//     - TD-DFT、EOM-CC、CASPT2 等方法概要
//     - 垂直激发、振子强度与光谱模拟
//     - 激发态几何与发射光谱
//   Section 13.8: Machine-Learning Potentials and Data-Driven Methods (机器学习势与数据驱动方法)
//     - 机器学习原子间势
//     - 描述符、训练集与泛化能力
//     - 数据驱动的性质预测与结构搜索初步

// ==========================================================================
// Part IV — Molecular Spectroscopy and Structure Determination
// （分子光谱与结构表征）
// ==========================================================================
// 设计思路：光谱是结构信息的实验来源，安排在电子结构理论之后、晶体与固体之前。
//           Ch 14 统一交代分子光谱原理（辐射-物质作用与选律，量子力学推导引用
//           Mécanique quantique），随后分为转动/振动（Ch 14）、电子/光电子（Ch 15）、
//           磁共振（Ch 16）与其他结构表征方法（Ch 17）。Ch 7 只做振动对称性分类，
//           本 Part 负责光谱的能级模型、实验技术与谱图解析，避免重复。
// 对应教材：周公度 Ch 3.5–3.6、Ch 6.6；徐光宪 Ch 9–11；
//           Atkins Focus 11–12；Hollas；Harris & Bertolucci；Miessler Ch 11

// --- Chapter 14: Rotational and Vibrational Spectroscopy (转动与振动光谱) ---

//   Section 14.1: Principles of Molecular Spectroscopy: Radiation-Matter Interaction and Selection Rules (分子光谱原理：辐射-物质相互作用与选律)
//     - 电磁波谱与分子运动的能量尺度
//     - 跃迁偶极矩、Einstein 系数与吸收/发射
//     - 选律、谱线强度与展宽机制（原理引用 Mécanique quantique Ch 14）
//   Section 14.2: Rotational Spectra and Rotational Constants (转动光谱与转动常数)
//     - 刚性转子能级与转动常数
//     - 离心畸变与同位素取代效应
//     - 微波光谱与分子结构测定
//   Section 14.3: Vibrational Spectra of Diatomics: Harmonic and Anharmonic Models (双原子分子振动光谱：谐振与非谐振模型)
//     - 谐振子能级与零点能（引用量子力学）
//     - Morse 势、非谐性与离解能
//     - 振动-转动耦合与谱带结构
//   Section 14.4: Rovibrational Spectra and Analysis (振转光谱与分析)
//     - 多原子分子的振转谱带
//     - 谱带轮廓、P/Q/R 支与转动结构
//     - 振动频率与力常数
//   Section 14.5: Infrared and Raman Techniques (红外与 Raman 技术)
//     - FTIR、色散型红外与样品技术
//     - Raman、共振 Raman 与 SERS
//     - 红外与 Raman 的互补性
//   Section 14.6: Characteristic Group Frequencies and Structure Elucidation (特征基团频率与结构解析)
//     - 常见官能团的红外特征频率
//     - 氢键、配位与结晶环境对频率的影响
//     - 光谱与分子结构的对应关系

// --- Chapter 15: Electronic Spectroscopy and Photoelectron Spectroscopy (电子光谱与光电子能谱) ---

//   Section 15.1: Electronic Transitions and Chromophores (电子跃迁与生色团)
//     - π→π*、n→π*、σ→σ*、d-d 与电荷迁移跃迁
//     - 发色团、助色团与共轭效应
//     - 电子光谱的选律与溶剂效应
//   Section 15.2: Franck-Condon Principle and Vibronic Structure (Franck-Condon 原理与振电结构)
//     - 电子跃迁中的核构型不变性
//     - Franck-Condon 因子与振动精细结构
//     - 势能面位移与谱带形状
//   Section 15.3: Fluorescence, Phosphorescence and Photophysics (荧光、磷光与光物理)
//     - Jablonski 图、内转换与系间窜越
//     - 荧光/磷光寿命与量子产率
//     - 激发态能量转移与电子转移初步
//   Section 15.4: Photoelectron Spectroscopy: UPS, XPS and Auger (光电子能谱：UPS、XPS 与 Auger)
//     - 光电子能谱原理与 Koopmans 定理
//     - 紫外光电子能谱（UPS）与分子轨道能级
//     - X 射线光电子能谱（XPS）、化学位移与俄歇电子
//   Section 15.5: Chiroptical Spectroscopy: ORD and CD (手性光谱：旋光色散与圆二色谱)
//     - 旋光性与光学活性
//     - ORD 与电子圆二色谱（ECD）
//     - 激子手性法与绝对构型测定

// --- Chapter 16: Magnetic Resonance Spectroscopy (磁共振波谱) ---

//   Section 16.1: NMR Fundamentals and Instrumentation (NMR 基础与仪器)
//     - 核自旋与 Zeeman 分裂（自旋基础引用量子力学）
//     - 化学位移的参考标度与脉冲傅里叶变换
//     - 样品、探头与基本脉冲序列
//   Section 16.2: Chemical Shifts and Electronic Structure (化学位移与电子结构)
//     - 抗磁屏蔽、各向异性与环电流效应
//     - 1H、13C、19F、31P 等常见核的化学位移
//     - 化学位移与电子结构/氢键/配位的关系
//   Section 16.3: Spin-Spin Coupling and Spectral Interpretation (自旋-自旋耦合与谱图解析)
//     - 标量耦合 J 与 Karplus 关系
//     - 一级谱与二级谱、自旋系统
//     - 去耦、NOE 与二维谱简介
//   Section 16.4: Relaxation, NOE and Two-Dimensional NMR (弛豫、NOE 与二维 NMR)
//     - 纵向/横向弛豫与相关时间
//     - 核 Overhauser 效应与距离约束
//     - COSY、HSQC、HMBC、NOESY 等二维实验
//   Section 16.5: Solid-State NMR and Magnetic Resonance Imaging (固体 NMR 与磁共振成像)
//     - 魔角旋转、交叉极化与固体 NMR 线宽来源
//     - 多晶型与局部结构测定
//     - MRI 基本原理与成像应用
//   Section 16.6: EPR/ESR Spectroscopy (电子顺磁共振谱)
//     - 电子自旋、g 因子与各向异性
//     - 超精细耦合、ENDOR 与 ESEEM
//     - 过渡金属配合物与自由基的 EPR

// --- Chapter 17: Mass Spectrometry and Other Structure-Characterization Methods (质谱与其他结构表征方法) ---

//   Section 17.1: Mass Spectrometry: Ionization, Isotopes and Fragmentation (质谱：电离、同位素与裂解)
//     - EI、ESI、MALDI、APCI 等电离方式
//     - 同位素峰与分子式推断
//     - 裂解规律与结构信息
//   Section 17.2: High-Resolution MS and Tandem MS (高分辨质谱与串联质谱)
//     - 高分辨质量与精确质量
//     - 碰撞诱导解离、MS/MS 与碎片解析
//     - 蛋白质组学与生物质谱概要
//   Section 17.3: X-Ray Absorption Spectroscopies: XANES, EXAFS and XRF (X 射线吸收谱：XANES、EXAFS 与 XRF)
//     - X 射线吸收边与近边结构（XANES）
//     - 扩展 X 射线吸收精细结构（EXAFS）与配位环境
//     - X 射线荧光（XRF）与元素分析
//   Section 17.4: Electron Microscopy and Scanning Probe Microscopy (电子显微与扫描探针显微)
//     - TEM/STEM、SEM 与电子衍射
//     - AFM、STM 与表面形貌
//     - 生物大分子 cryo-EM 概要
//   Section 17.5: Thermal Analysis, Surface Analysis and Diffraction Cross-References (热分析、表面分析与衍射交叉引用)
//     - TGA、DSC 与相变/分解行为
//     - BET、LEED 与表面分析概要
//     - XRD/中子/电子衍射的交叉引用（详见 Ch 22）
//   Section 17.6: Integrated Structure Elucidation Workflow (综合结构解析流程)
//     - 综合运用 NMR、MS、IR、UV-Vis、XRD 等确定结构
//     - 结构报告的规范与数据可信度
//     - 典型结构解析案例

// ==========================================================================
// Part V — Crystal Structures and Solid-State Structural Chemistry
// （晶体结构与固体结构化学）
// ==========================================================================
// 设计思路：从分子结构上升到晶体与固体。顺序为"点阵几何（Ch 18）→
//           晶体对称性与空间群（Ch 19）→ 金属/合金（Ch 20）→ 离子/共价/分子晶体
//           （Ch 21）→ 衍射方法（Ch 22）→ 固体电子结构与性质（Ch 23）"。
//           Ch 18–19 建立晶体学语言，Ch 20–21 给出典型结构类型，Ch 22 讲实验测定，
//           Ch 23 从结构联系性质（能带理论只引用量子力学，侧重化学视角）。
// 对应教材：周公度 Ch 7–9；徐光宪 Ch 12–14；Giacovazzo 全书；
//           Miessler Ch 7；Atkins Focus 15；Housecroft & Sharpe 固体与配位部分

// --- Chapter 18: Lattices, Unit Cells and Reciprocal Space (点阵、晶胞与倒易空间) ---

//   Section 18.1: Crystals, Lattices, Motifs and Unit Cells (晶体、点阵、基元与晶胞)
//     - 晶体的长程有序与非晶态
//     - 点阵、结构基元、晶胞与晶格参数
//     - 原胞与惯用胞
//   Section 18.2: Seven Crystal Systems and Fourteen Bravais Lattices (七大晶系与十四种 Bravais 点阵)
//     - 七大晶系与轴间关系
//     - 十四种 Bravais 点阵的分类与记号
//   Section 18.3: Miller Indices, Lattice Planes and Interplanar Spacings (Miller 指数、晶面与面间距)
//     - 晶向与晶面的 Miller 指数
//     - 面间距公式与晶面族
//     - 晶带与晶带定律
//   Section 18.4: Reciprocal Lattice and Diffraction Geometry (倒易点阵与衍射几何)
//     - 倒易基矢与倒易点阵
//     - 倒易点阵与晶面族的对应
//     - Ewald 球与衍射条件
//   Section 18.5: Crystal Density, Fractional Coordinates and Structural Descriptions (晶体密度、分数坐标与结构描述)
//     - 分数坐标、原子占位与等效位置
//     - 晶体密度与晶胞中分子数 Z
//     - 球棍模型、配位多面体与投影图

// --- Chapter 19: Crystal Symmetry and Space Groups (晶体对称性与空间群) ---

//   Section 19.1: Crystallographic Symmetry Operations and Crystallographic Point Groups (晶体学对称操作与晶体学点群)
//     - 点阵平移、螺旋轴、滑移面与反演轴
//     - 32 个晶体学点群与晶系的关系
//     - 宏观对称性与物理性质
//   Section 19.2: Space Groups: Notation, Classification and International Tables (空间群：记号、分类与国际表)
//     - 230 个空间群与空间群符号
//     - 简单/非简单空间群与等效点系
//     - International Tables 的查阅方法
//   Section 19.3: Wyckoff Positions, Site Symmetry and Equivalent Positions (Wyckoff 位置、位点对称性与等效位置)
//     - Wyckoff 位置与占位率
//     - 位点对称性与原子位移
//     - 结构描述中的对称性约束
//   Section 19.4: Phase Transitions, Twinning and Group-Subgroup Relations (相变、孪晶与群-子群关系)
//     - 对称性破缺与相变
//     - 孪晶与畴结构
//     - 群-子群关系与结构相变分类
//   Section 19.5: Quasicrystals and Aperiodic Order (准晶与非周期有序)
//     - 准晶的发现与结构特征
//     - 准周期性与衍射特征
//     - 非周期有序材料概览

// --- Chapter 20: Metals, Alloys and Defective Solids (金属、合金与缺陷固体) ---

//   Section 20.1: Metallic Bonding and Structures: An Electronic Perspective (金属键与结构的电子图像)
//     - 金属键的本质与电子海模型
//     - 能带图像概要（详见 Ch 23）
//     - 金属结构的近邻堆积倾向
//   Section 20.2: Close Packing: hcp, ccp/fcc and Interstitial Sites (密堆积：hcp、ccp/fcc 与间隙位置)
//     - 等径圆球密堆积与堆积效率
//     - ABAB（hcp）与 ABCABC（ccp/fcc）堆垛
//     - 四面体与八面体空隙
//   Section 20.3: Typical Metal Structures, Alloys and Hume-Rothery Rules (典型金属结构、合金与 Hume-Rothery 规则)
//     - 常见金属单质的结构与配位数
//     - 置换固溶体、间隙固溶体与金属间化合物
//     - Hume-Rothery 规则与电子化合物
//   Section 20.4: Point Defects, Dislocations and Non-Stoichiometry (点缺陷、位错与非化学计量)
//     - 空位、间隙原子与 Frenkel/Schottky 缺陷
//     - 位错与晶界
//     - 缺陷对电学、力学与扩散性质的影响

// --- Chapter 21: Ionic, Covalent and Molecular Crystals (离子、共价与分子晶体) ---

//   Section 21.1: Ionic Bonding, Lattice Energy and Born-Haber Cycles (离子键、晶格能与 Born-Haber 循环)
//     - 离子键的形成与离子势
//     - Madelung 常数、Born-Landé 与 Kapustinskii 方程
//     - Born-Haber 循环与热化学数据
//   Section 21.2: Radius-Ratio Rules and Pauling's Rules (半径比规则与 Pauling 规则)
//     - 离子半径与配位数
//     - 半径比规则及其适用性
//     - Pauling 规则与配位多面体连接
//   Section 21.3: Typical Ionic Structure Types (典型离子结构型)
//     - NaCl、CsCl、ZnS、CaF2、TiO2（金红石）、CaTiO3（钙钛矿）、尖晶石
//     - 结构型与化学计量/配位的关系
//     - 结构型的相互转变与固溶
//   Section 21.4: Covalent Networks, Silicates and Zeolites (共价网络、硅酸盐与沸石)
//     - 金刚石、石墨、氮化硼与二氧化硅
//     - 硅酸盐的岛状/链状/层状/架状结构
//     - 沸石与多孔骨架材料
//   Section 21.5: Molecular Crystals, Polymorphism and Polymorph Control (分子晶体、多晶型与晶型调控)
//     - 分子间作用与晶体堆积（详见 Ch 24）
//     - 多晶型、溶剂化物与共晶
//     - 多晶型对性质的影响与晶型调控

// --- Chapter 22: Diffraction Methods for Structure Determination (结构测定的衍射方法) ---

//   Section 22.1: X-Ray Scattering, Atomic Form Factors and Bragg Diffraction (X 射线散射、原子形状因子与 Bragg 衍射)
//     - X 射线与物质相互作用
//     - 原子散射因子与结构因子概念
//     - Bragg 方程与衍射条件
//   Section 22.2: Structure Factors and Systematic Absences (结构因子与系统消光)
//     - 结构因子表达式与电子密度 Fourier 变换
//     - 系统消光与空间群识别
//     - 相位问题
//   Section 22.3: Single-Crystal X-Ray Diffraction and Structure Solution (单晶 X 射线衍射与结构解析)
//     - 单晶生长、数据收集与指标化
//     - 结构解析：Patterson 法与直接法
//     - 结构精修、R 因子与无序处理
//   Section 22.4: Powder Diffraction and Rietveld Refinement (粉末衍射与 Rietveld 精修)
//     - 粉末衍射几何与指标化
//     - Rietveld 全谱拟合
//     - 粉末衍射在相分析与结构测定中的应用
//   Section 22.5: Neutron and Electron Diffraction; Pair Distribution Function (中子/电子衍射与对分布函数)
//     - 中子衍射与同位素/磁性散射
//     - 电子衍射与微晶结构测定
//     - 对分布函数（PDF）与局部结构
//   Section 22.6: Crystallographic Data, CIF and Validation (晶体学数据、CIF 与结构验证)
//     - CIF 文件与晶体学数据库
//     - 结构报告的规范与常见错误
//     - 结构验证与数据质量评估

// --- Chapter 23: Electronic Structure and Properties of Solids (固体的电子结构与性质) ---

//   Section 23.1: Band Theory for Chemists (面向化学家的能带理论)
//     - Bloch 定理与周期势中的电子（推导引用量子力学）
//     - 紧束缚近似与近自由电子近似
//     - 能带、带隙与态密度
//   Section 23.2: Metals, Semiconductors and Insulators (金属、半导体与绝缘体)
//     - 能带填充与费米能级
//     - 金属、半导体与绝缘体的能带判据
//     - 有效质量与载流子
//   Section 23.3: Doping, Defects and Ionic Transport (掺杂、缺陷与离子输运)
//     - 施主/受主掺杂与载流子浓度
//     - 缺陷化学与离子导体
//     - 插层化合物与电极材料结构
//   Section 23.4: Magnetism and Superconductivity in Solids (固体磁性与超导电性)
//     - 固体磁性分类与交换作用
//     - 超导基本现象与结构特征
//     - 低维与关联电子材料初步
//   Section 23.5: Low-Dimensional Materials and Structure-Property Relations (低维材料与结构-性能关系)
//     - 二维材料、层状材料与界面
//     - 结构-性能关系与材料设计
//     - 计算与数据驱动方法在固体结构中的应用

// ==========================================================================
// Part VI — Secondary Bonds, Supramolecular and Soft-Matter Structure
// （次级键、超分子与软物质结构）
// ==========================================================================
// 设计思路：对应周公度 Ch 10 与徐光宪 Ch 15 的次级键/氢键/分子晶体内容，
//           并扩展到现代超分子化学与软物质。前两章为核心，后两章是跨学科拓展：
//           Ch 24 分子间作用力与次级键；Ch 25 超分子化学与自组装；
//           Ch 26 高分子与液晶；Ch 27 生物大分子与生物无机结构。
// 对应教材：周公度 Ch 10；徐光宪 Ch 15；Atkins Focus 14；
//           Housecroft & Sharpe 生物无机部分；Lehn 超分子化学相关文献

// --- Chapter 24: Intermolecular Interactions and Secondary Bonds (分子间相互作用与次级键) ---

//   Section 24.1: Electrostatic, Induction and Dispersion Interactions (静电、诱导与色散作用)
//     - 多极展开与静电相互作用
//     - 诱导偶极与极化率
//     - London 色散力与 Lennard-Jones 势
//   Section 24.2: Hydrogen Bonding (氢键)
//     - 氢键的几何、能量与分类（经典/非经典）
//     - 氢键对结构、谱学与性质的影响
//     - 强氢键与低-barrier 氢键
//   Section 24.3: σ-Hole Bonds: Halogen, Chalcogen and Pnictogen Bonds (σ-空穴键：卤键、硫属键与磷属键)
//     - σ-hole 与静电势分布
//     - 卤键、硫属键、磷属键与碳族键
//     - 在晶体工程与超分子中的作用
//   Section 24.4: π-π, Cation-π and van der Waals Interactions (π-π、阳离子-π 与范德华作用)
//     - π-π 堆积与芳香相互作用
//     - 阳离子-π、阴离子-π 与 CH-π
//     - 范德华半径与现代范德华力描述
//   Section 24.5: Crystal Packing, Supramolecular Synthons and Interaction Analysis (晶体堆积、超分子合成子与相互作用分析)
//     - 晶体密堆积原理与空隙
//     - 超分子合成子与氢键网络
//     - Hirshfeld 表面、能量分解与 CSD 统计分析

// --- Chapter 25: Supramolecular Chemistry and Self-Assembly (超分子化学与自组装) ---

//   Section 25.1: Molecular Recognition and Host-Guest Chemistry (分子识别与主-客体化学)
//     - 分子识别的基本原理
//     - 冠醚、环糊精、杯芳烃、穴状配体等主体分子
//     - 结合常数与热力学/动力学
//   Section 25.2: Self-Assembly and Supramolecular Architectures (自组装与超分子构筑)
//     - 氢键/配位/π 堆积驱动的自组装
//     - 胶束、囊泡、凝胶与超分子聚合物
//     - 协同性与自组装动力学
//   Section 25.3: Metal-Organic Frameworks and Covalent Organic Frameworks (金属-有机框架与共价有机框架)
//     - 网状化学与拓扑结构
//     - 孔隙率、比表面积与吸附性质
//     - MOF/COF 的功能设计
//   Section 25.4: Mechanically Interlocked Molecules and Molecular Machines (机械互锁分子与分子机器)
//     - 索烃、轮烷与分子结
//     - 分子开关与分子马达
//     - 拓扑化学与模板合成
//   Section 25.5: Crystal Engineering and Polymorphism Control (晶体工程与多晶型调控)
//     - 超分子合成子与晶体工程
//     - 多晶型筛选与预测
//     - 晶型与药物/材料性质

// --- Chapter 26: Polymers and Liquid Crystals (高分子与液晶) ---

//   Section 26.1: Polymer Chain Conformations and Polymer Crystals (高分子链构象与高分子晶体)
//     - 链构象、构型与柔顺性
//     - 高分子结晶、折叠链与片晶
//     - 结晶度与熔点
//   Section 26.2: Crystalline and Amorphous Polymers: Structure-Property Relations (半晶与非晶高分子：结构-性能关系)
//     - 晶区/非晶区模型
//     - 取向、玻璃化转变与力学性质
//     - 高分子结构表征方法概要
//   Section 26.3: Liquid Crystals and Liquid-Crystalline Phases (液晶与液晶相)
//     - 液晶分子的形状与相态
//     - 向列相、近晶相、胆甾相与柱状相
//     - 液晶相的表征与器件应用
//   Section 26.4: Soft Matter: Colloids, Gels, Micelles and Amphiphiles (软物质：胶体、凝胶、胶束与两亲分子)
//     - 软物质的自组装与介观尺度
//     - 胶体稳定性与表面活性剂聚集体
//     - 凝胶网络与软材料
//   Section 26.5: Polymer Characterization and Structure Determination (高分子结构表征)
//     - 分子量与分布
//     - 散射、热分析与谱学方法
//     - 链结构、聚集态与性能关联

// --- Chapter 27: Biomacromolecular and Bioinorganic Structures (生物大分子与生物无机结构) ---

//   Section 27.1: Protein Structure and Folding (蛋白质结构与折叠)
//     - 氨基酸、一级结构与肽键
//     - 二级结构：α 螺旋、β 折叠与 Ramachandran 图
//     - 三级/四级结构与折叠驱动力
//   Section 27.2: Nucleic Acid Structures (核酸结构)
//     - DNA/RNA 的组成与碱基配对
//     - 双螺旋结构、A/B/Z 型构象
//     - 高级结构与核酸-配体作用
//   Section 27.3: Lipids, Membranes and Carbohydrate Structures (脂质、生物膜与糖类结构)
//     - 脂质与双分子层
//     - 膜蛋白结构与膜环境
//     - 单糖、多糖与糖缀合物结构
//   Section 27.4: Metalloproteins and Bioinorganic Active Sites (金属蛋白与生物无机活性中心)
//     - 血红素、铁硫簇、铜蛋白与固氮酶
//     - 光合系统与金属酶活性位点
//     - 生物无机配合物的结构-功能关系
//   Section 27.5: Structural Methods in Biology (生物结构研究方法)
//     - X 射线晶体学、cryo-EM、NMR 与质谱
//     - 小角散射与冷冻电镜断层成像
//     - 结构生物学数据与验证

// ==========================================================================
// Part VII — Advanced Topics in Structural Chemistry
// （结构化学进阶专题）
// ==========================================================================
// 设计思路：完整结构化学的深化与前沿衔接，不阻塞前六个 Part。
//           Ch 28 轨道对称性与反应结构；Ch 29 激发态结构与非绝热动力学；
//           Ch 30 分子磁性与电子输运；Ch 31 纳米结构、表面与低维材料；
//           Ch 32 结构数据库、化学信息学与机器学习。
// 对应教材：扩展内容（超出传统结构化学教材主干的现代专题）；
//           Woodward-Hoffmann、Domcke-Yarkony-Köppel、Kahn、Reich-Kent 等文献

// --- Chapter 28: Orbital Symmetry and Chemical Reaction Structure (轨道对称性与化学反应结构) ---

//   Section 28.1: Conservation of Orbital Symmetry and Woodward-Hoffmann Rules (轨道对称性守恒与 Woodward-Hoffmann 规则)
//     - 轨道对称性守恒原理
//     - 热/光化学条件下的对称性允许性
//     - 同面/异面与suprafacial/antarafacial
//   Section 28.2: Pericyclic Reactions: Electrocyclic, Cycloaddition and Sigmatropic (周环反应：电环化、环加成与 σ 迁移)
//     - 电环化反应与旋转方式
//     - 环加成与 [2+2]/[4+2] 选择定则
//     - σ 迁移重排与氢迁移
//   Section 28.3: Frontier Molecular Orbital Theory and Reactivity Descriptors (前线轨道理论与反应性描述符)
//     - FMO 相互作用与能隙
//     - Fukui 函数、硬度/软度与亲电/亲核性
//     - 轨道控制与电荷控制的竞争
//   Section 28.4: Transition-State Structure and Reaction Path Analysis (过渡态结构与反应路径分析)
//     - 过渡态几何与电子结构
//     - 反应路径计算与 IRC
//     - 动力学同位素效应与反应机理证据

// --- Chapter 29: Excited-State Structure and Nonadiabatic Dynamics (激发态结构与非绝热动力学) ---

//   Section 29.1: Excited-State Potential Energy Surfaces (激发态势能面)
//     - 电子激发态的类型与势能面形状
//     - 垂直激发与绝热激发
//     - 激发态平衡构型与发射
//   Section 29.2: Vibronic Coupling and Conical Intersections (振电耦合与锥形交叉)
//     - 绝热/非绝热耦合与振电耦合
//     - 锥形交叉的几何与拓扑
//     - 超快内转换与无辐射跃迁
//   Section 29.3: Jahn-Teller and Renner-Teller Effects (Jahn-Teller 与 Renner-Teller 效应)
//     - Jahn-Teller 定理与畸变模式
//     - 静态/动态 Jahn-Teller 效应
//     - Renner-Teller 效应与线性分子
//   Section 29.4: Photochemistry and Ultrafast Structural Dynamics (光化学与超快结构动力学)
//     - 光化学反应路径与激发态寿命
//     - 飞秒/皮秒光谱与时间分辨衍射
//     - 光致异构化与光生物学过程

// --- Chapter 30: Molecular Magnetism and Electron Transport (分子磁性与电子输运) ---

//   Section 30.1: Magnetic Susceptibility and Exchange Coupling (磁化率与交换耦合)
//     - 抗磁/顺磁/铁磁/反铁磁
//     - 磁化率测量与自旋态判定
//     - 交换耦合常数与磁轨道
//   Section 30.2: Spin Crossover and Single-Molecule Magnets (自旋交叉与单分子磁体)
//     - 自旋交叉配合物的热/光/压响应
//     - 单分子磁体与磁各向异性
//     - 分子量子比特初步
//   Section 30.3: Molecular Conductors and Organic Semiconductors (分子导体与有机半导体)
//     - 电荷转移配合物与导电聚合物
//     - 能带/跳跃输运机制
//     - 有机太阳能电池与晶体管材料的结构要求
//   Section 30.4: Molecular Spintronics and Quantum Coherence (分子自旋电子学与量子相干)
//     - 分子结与自旋输运
//     - 手性诱导自旋选择性
//     - 分子尺度量子相干初步

// --- Chapter 31: Nanostructures, Surfaces and Low-Dimensional Materials (纳米结构、表面与低维材料) ---

//   Section 31.1: Metal Clusters and Ligand-Protected Nanoclusters (金属簇与配体保护纳米团簇)
//     - 金属簇的电子壳层与超原子概念
//     - 配体保护金/银纳米团簇的结构
//     - 团簇的尺寸效应与性质
//   Section 31.2: Carbon Nanostructures: Fullerenes, Nanotubes and Graphene (碳纳米结构：富勒烯、纳米管与石墨烯)
//     - 富勒烯的几何与电子结构
//     - 碳纳米管的手性与电子性质
//     - 石墨烯与二维碳材料
//   Section 31.3: Two-Dimensional Materials and van der Waals Heterostructures (二维材料与范德华异质结)
//     - 石墨烯、过渡金属硫族化合物与 MXene
//     - 层间堆垛与异质结
//     - 二维材料的电子/光学性质
//   Section 31.4: Quantum Dots, Perovskite Nanocrystals and Porous Nanomaterials (量子点、钙钛矿纳米晶与多孔纳米材料)
//     - 量子限域效应与尺寸调控
//     - 卤化物钙钛矿的结构与稳定性
//     - 多孔纳米材料与 MOF/COF 纳米结构
//   Section 31.5: Surface Structure, Adsorption and Heterogeneous Catalysis (表面结构、吸附与多相催化)
//     - 表面重构、台阶与缺陷
//     - 吸附构型与表面键合
//     - 多相催化活性位点与结构-性能关系

// --- Chapter 32: Structural Databases, Chemoinformatics and Machine Learning (结构数据库、化学信息学与机器学习) ---

//   Section 32.1: Crystallographic and Chemical Databases (晶体学与化学数据库)
//     - CSD、ICSD、PDB、PubChem 与 Materials Project
//     - 数据库检索、清洗与质量控制
//     - 数据挖掘在结构化学中的应用
//   Section 32.2: Molecular and Crystal Structure Representations (分子与晶体结构表示)
//     - SMILES、InChI 与分子图表示
//     - 对称性感知的晶体结构表示
//     - 描述符与指纹
//   Section 32.3: Data-Driven Structure Prediction (数据驱动的结构预测)
//     - 晶体结构预测与能量面搜索
//     - 分子对接与构象生成
//     - 结构预测模型的评估与不确定性
//   Section 32.4: Machine-Learning Interatomic Potentials and Property Prediction (机器学习原子间势与性质预测)
//     - 机器学习原子间势（MLIP）的构造
//     - 性质预测模型与训练数据
//     - 主动学习与高精度模拟
//   Section 32.5: High-Throughput Screening and Automated Structure Determination (高通量筛选与自动化结构解析)
//     - 高通量计算与材料筛选
//     - 自动化衍射/谱学解析
//     - 数据驱动结构化学的工作流

// ==========================================================================
// 附录 (Appendices)
// ==========================================================================
// - Appendix A: Character Tables for Common Point Groups (常用点群特征标表)
// - Appendix B: SALC and Normal-Mode Examples (SALC 与简正模示例)
// - Appendix C: Crystal Systems, Bravais Lattices and Space-Group Quick Reference
//   (晶系、Bravais 点阵与空间群速查)
// - Appendix D: Spectroscopic Correlation Tables and Reference Data
//   (谱学相关表与参考数据：基团频率、化学位移等)
// - Appendix E: Physical Constants, Atomic Units and Conversion Factors
//   (物理常数、原子单位与换算)

// ==========================================================================
// 经典教材覆盖度映射 (Textbook Coverage)
// ==========================================================================
// | 教材位置 | 知识点 | 本笔记位置 | 备注 |
// |---|---|---|---|
// | 周公度 Ch 1 | 量子力学基础知识 | 引用 Mécanique quantique | 不重复推导；Ch 1 只做符号约定 |
// | 周公度 Ch 2 | 原子结构与原子光谱 | Ch 2 | 原子光谱项为新增/保留内容 |
// | 周公度 Ch 3 | 共价键与双原子分子（含分子光谱、光电子能谱） | Ch 8, Ch 14–15 | 光谱拆入 Part IV；H2+/H2 结论引用量子力学 |
// | 周公度 Ch 4 | 分子的对称性 | Ch 4–7 | 表示论部分引用 Algèbre Abstraite |
// | 周公度 Ch 5 | 多原子分子结构与性质（杂化、离域 MO、HMO、轨道对称性、硼烷等） | Ch 9, 10, 12, 28 | 硼烷入 Ch 12；轨道对称性入 Ch 28 |
// | 周公度 Ch 6 | 配位化合物（配体场、σ-π、金属-金属键、簇合物、磁性、NMR/EPR） | Ch 11–12, Ch 16, Ch 30 | 磁共振入 Part IV，磁性入 Ch 30 |
// | 周公度 Ch 7 | 晶体点阵、对称性、衍射、准晶/液晶 | Ch 18–19, Ch 22, Ch 26 | 完整覆盖 |
// | 周公度 Ch 8 | 金属结构、密堆积、合金、表面 | Ch 20, Ch 31 | 表面入 Ch 31 |
// | 周公度 Ch 9 | 离子化合物、晶格能、离子半径、硅酸盐 | Ch 21 | 完整覆盖 |
// | 周公度 Ch 10 | 次级键、氢键、范德华力、超分子、纳米与软物质 | Ch 24–27, Ch 31–32 | 现代内容拆分并扩展 |
// | 徐光宪 Ch 1–2 | 量子力学基础与原子结构/光谱 | 引用量子力学 + Ch 2 | 推导不重复 |
// | 徐光宪 Ch 3–4 | 双原子分子、分子对称性与群论 | Ch 8, Ch 4–7 | 表示论引用 Algèbre Abstraite |
// | 徐光宪 Ch 5–8 | 多原子、共轭分子、配位场、原子价小结 | Ch 9–12 | 原子价现代扩展入 Ch 28 |
// | 徐光宪 Ch 9–11 | 分子光谱、电性、磁性、磁共振、光电子能谱 | Ch 14–17, Ch 30 | 完整覆盖 |
// | 徐光宪 Ch 12–14 | 晶体点阵与 X 射线衍射、金属键、离子键 | Ch 18–23 | 完整覆盖 |
// | 徐光宪 Ch 15 | 范德华力、氢键、分子型晶体 | Ch 24, Ch 21.5 | 完整覆盖 |
// | Cotton Ch 1–4 | 群论定义与定理、分子对称性、群表示 | Algèbre Abstraite + Ch 4–5 | 群论/表示论归抽象代数；只保留分子对称 |
// | Cotton Ch 5–6 | 群论与量子力学、SALC | Ch 5–6 | 量子力学部分引用外部笔记 |
// | Cotton Ch 7–9 | 有机/无机 MO、配体场 | Ch 8–12 | 完整覆盖 |
// | Cotton Ch 10–11 | 分子振动、晶体学对称性 | Ch 7, Ch 19 | 完整覆盖 |
// | Miessler Ch 2–5 | 原子结构、简单成键、对称性、分子轨道 | Ch 2, Ch 4–10 | 完整覆盖 |
// | Miessler Ch 7 | 晶态固体 | Ch 18–23 | 完整覆盖 |
// | Miessler Ch 9–11 | 配位结构、成键、电子光谱 | Ch 11, Ch 15 | 配位反应机理/催化循环不在本笔记 |
// | Miessler Ch 13–14 | 金属有机化学、反应与催化 | Ch 12 | 只保留结构/成键；催化反应不入本笔记 |
// | Miessler Ch 16 | 生物无机 | Ch 27 | 导论深度 |
// | Atkins Focus 7–10 | 量子理论、原子结构、分子结构、分子对称性 | 量子力学 + Ch 2–10 | 量子理论推导引用外部笔记 |
// | Atkins Focus 11–12 | 分子光谱、磁共振 | Ch 14–16 | 完整覆盖 |
// | Atkins Focus 14–15 | 分子相互作用、固体 | Ch 24, Ch 18–23 | 完整覆盖 |
// | Harris & Bertolucci | 对称性、振动光谱、电子光谱、光电子能谱 | Ch 4–7, Ch 14–15 | 完整覆盖 |
// | Giacovazzo | 晶格、空间群、衍射、结构解析与精修 | Ch 18–22 | 完整覆盖 |
// | Levine / Jensen | 量子化学方法、基组、电子相关、DFT、PES、QM/MM | Ch 13 | 完整覆盖 |
// | Hollas | 转动、振动、电子、光电子、磁共振光谱 | Ch 14–17 | 完整覆盖 |
// | International Tables Vol. A | 空间群、Wyckoff 位置、等效点 | Ch 19 + Appendix C | 速查表放附录 |
//
// 覆盖说明：
// - 周公度 10 章、徐光宪 15 章的全部结构化学本体知识点均已覆盖；
// - 量子力学基础推导归 Mécanique quantique（Ch 2 只取化学结论）；
// - 群论基础与群表示论归 Algèbre Abstraite（Ch 4–5 只取分子对称性与化学应用）；
// - 描述性主族化学、配位反应机理、催化循环与有机合成不在本笔记范围。

// ==========================================================================
// 结构说明 (Structure Note)
// ==========================================================================
// 本笔记遵循"电子结构 → 对称性工具 → 化学键 → 光谱表征 → 晶体/固体 →
// 次级键/超分子 → 进阶专题"的七段式主线，共 7 Part、32 Chapter。
//
// Part I（Ch 1–3，基础）：Ch 1 Preliminaries（符号、单位、交叉引用约定）→
//   Ch 2 原子结构的化学结论（光谱项、周期性质、相对论效应）→
//   Ch 3 Born-Oppenheimer 近似与势能面。
// Part II（Ch 4–7，对称性工具）：点群与对称操作 → 特征标表应用（表示论引用抽象代数）→
//   SALC 与分子轨道 → 简正振动与选律。
// Part III（Ch 8–13，化学键与电子结构）：双原子 → 多原子定域键 → 共轭/Hückel →
//   配位化合物/配体场 → 金属有机与簇合物 → 计算化学方法。
// Part IV（Ch 14–17，光谱与表征）：转动/振动 → 电子/光电子 → 磁共振 →
//   质谱与其他表征方法。
// Part V（Ch 18–23，晶体与固体）：点阵与倒易空间 → 空间群 → 金属/合金/缺陷 →
//   离子/共价/分子晶体 → 衍射方法 → 固体电子结构与性质。
// Part VI（Ch 24–27，次级键与软物质）：分子间作用力/次级键 → 超分子与自组装 →
//   高分子与液晶 → 生物大分子与生物无机结构。
// Part VII（Ch 28–32，进阶专题）：轨道对称性与反应 → 激发态与非绝热动力学 →
//   分子磁性与输运 → 纳米结构/表面/低维材料 → 数据库、化学信息学与机器学习。
//
// 关键设计决策：
// 1. Preliminaries 作为 Part I 第 1 章（按仓库规范），后续章节编号整体顺延：
//    Part I 含 Ch 1–3，Part II 从 Ch 4 起，依此类推。
// 2. 不设"量子力学基础"独立章节：Ch 2 只保留结构化学特有的原子光谱项、
//    周期性质与相对论效应；Schrödinger 方程、氢原子严格解、微扰/变分法
//    全部引用 Mécanique quantique。
// 3. 群表示论交给 Algèbre Abstraite：本笔记 Ch 4 只讲几何对称操作与点群判定，
//    Ch 5 只讲特征标表的化学用法与表示分解操作，不证明群表示论定理。
// 4. 对称性放在化学键之前：Ch 4–7 的 SALC、简正模与选律直接服务 Ch 8–12 的
//    分子轨道、配体场与振动分析。
// 5. 光谱独立成 Part：Ch 7 只做振动对称性分析；Ch 14–17 负责光谱能级模型、
//    实验技术与谱图解析，避免经典教材中光谱分散在分子/配位/晶体各章的问题。
// 6. 晶体与固体独立成 Part：Ch 18–22 系统覆盖点阵、空间群、典型结构与衍射；
//    Ch 23 只从化学视角连接结构-性能，能带理论引用量子力学不重复推导。
// 7. 扩展现代内容：计算化学（Ch 13）、超分子/软物质/生物大分子（Ch 24–27）、
//    非绝热动力学（Ch 29）、分子磁性与输运（Ch 30）、纳米材料（Ch 31）、
//    数据库与机器学习（Ch 32）。
// 8. 查表型内容放入附录：特征标表、SALC/简正模示例、空间群速查、
//    谱学数据表与单位换算不占正文篇幅。
// ==========================================================================

#bibliography("references.bib", title: "References", full: true)

// 目录
