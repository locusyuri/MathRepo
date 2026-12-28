# 第 2 章「Matter Waves and the Uncertainty Principle // 物质波与不确定关系」写作大纲

> 状态：章首导言与 §2.1–§2.3 正文已全部写入（`6.Mathématiques appliquées/Mécanique quantique/initial.typ` L1065–L1443）；`wave-packet-dispersion.svg` 已由 `scripts/wave-packet-dispersion.py` 生成并替换占位图，`single-slit-uncertainty.svg` 暂为占位图，待编写 `scripts/single-slit-uncertainty.py`。
> 任务类型：**A 类新章规划**（该章目前仅有蓝图注释，正文尚无任何内容）。
> 教材基线：李艳华、王新顺《大学物理教程（下册）》第 2 版，第 21.2 节（@li2026）。
> 已确认决策：§2.2 采用「波包 + 群速度 + 定性展宽」，Gaussian 精确演化留给 §5.4；§2.3 以物理论证与例题为主，严格 Robertson/Fourier 证明后置 §4.6；配 2 张 A 级核心图。

## 零、章节定位与核心洞察

**章节定位**：Part I 的第二环，也是 Ch1 留下的两个悬问的正面回答。Ch1 证明了光是波粒二象的、旧量子论靠「外部强加量子化条件」工作且必然失效；本章用 de Broglie 关系把波概念接到实物粒子上，用波包与色散说明「局域化」与「确定动量」在 Fourier 结构下不能兼得，再用不确定关系宣告经典轨迹描述的终结。本章不建立波动方程、不给出概率幅规则，它的产出是**一个必须被形式化的对象（波包/波函数）和一个必须被解释的判据**，交给 Ch3–Ch5 接手。

**核心洞察**：**动量与能量确定的粒子是一条无限延展的平面波，而局域化的粒子必然是不同 $k$ 的平面波的叠加——局域化与动量确定性在 Fourier 变换下互为倒数。** de Broglie 关系 $p = planck k$、$E = planck omega$ 把这个纯数学事实翻译成物理陈述 $Delta x dot Delta p >= planck / 2$。驻波条件则进一步说明：旧量子论的角动量量子化只是「边界条件」的特例，不是一条独立假设。

**与既有内容的边界（SRP）**：

| 已有内容 | 位置 | 本章处理方式 |
|---|---|---|
| Fourier 变换定义、反演定理、Plancherel 定理 | `Analyse Harmonique`（`def:fourier-transform`、`thm:fourier-inversion`、`thm:plancherel`，章 *The Fourier Transform on $bb(R)$*、*L¹, L² and the Plancherel Theorem*、*Complements and Applications*） | §2.2 直接引用，不重证 |
| Gaussian 的 Fourier 变换与 Fourier 不确定性 | `Analyse Harmonique`（`prop:gauss-fourier-transform`、`eq:gauss-fourier`、`thm:heisenberg`，章 *Complements and Applications* 的 *Heisenberg's Uncertainty Principle*） | §2.3 的 `<ex:gaussian-packet>` 直接引用其结论；不把 Fourier 定理当作海森堡关系的证明搬来 |
| 色散关系、相速度与群速度、波包展宽量级 | `Optique`（`def:dispersion-relation`、`ex:wave-packet-spreading`，章 *Dispersion, Fourier Methods and Normal Modes*） | §2.2 只引用一般定义，把 de Broglie 色散关系代入计算 $v_g$ 与展宽量级 |
| 光的波粒二象性、光子动量、Compton 散射 | 本笔记 Ch1（`eq:photon-momentum`、`eq:compton-shift`、`thm:compton-shift`）与 `Optique` §14 | 只回指，不重述实验与推导 |
| Bohr 模型、Bohr 半径、能级公式、对应原理 | 本笔记 Ch1（`eq:bohr-radius`、`thm:bohr-energy`、`prop:bohr-correspondence`） | §2.1 只把角动量条件改写为驻波条件；不重推半径与能级 |
| 严格不确定关系（Robertson 不等式、一般不确定关系） | 本笔记 Ch4 §4.6（未写） | §2.3 仅作陈述、测量论证与量级估计，严格证明标注后置并链接到 Ch4 |
| Schrödinger 方程、定态、Gaussian 波包时间演化 | 本笔记 Ch5 §5.1/§5.4（未写） | 本章不写波动方程；平面波动方程来源与波包精确演化只作前瞻 |
| 概率幅与 Born 规则、归一化 | 本笔记 Ch4 §4.1–4.3（未写） | 本章只说「必须由概率幅描述」，不定义测量概率 |

**规模**：正文约 480–520 行，3 节，约 22 个新标签（含 7 个编号公式），2 张图。

## 一、结构方案

| 节 | 标题 | 预估行数 | 说明 |
|---|---|---|---|
| 章首 | 导言（无编号） | ~20 | 从 Ch1 的两条线索切入：实物粒子是否也有波动性？Bohr 的量子化条件从哪里来？给出本章「假设 → 数学后果 → 物理判决」三段式导航 |
| §2.1 | De Broglie Matter Waves // 德布罗意物质波 | ~170 | de Broglie 假设 + 平面物质波定义 + 相对论形式/电子波长算例 + Davisson–Germer 与双缝 + 互补原理 + Bohr 驻波解释 |
| §2.2 | Wave Packets and Dispersion // 波包与色散 | ~140 | 波包叠加与 Fourier 谱 + de Broglie 色散关系 + 群速度等于粒子速度 + 相速度辨析 + 展宽量级 |
| §2.3 | The Heisenberg Uncertainty Relation // 海森堡不确定关系 | ~180 | $Delta x dot Delta p >= planck / 2$ + 单缝衍射 + $gamma$ 射线显微镜 + 高斯最小波包 + 能量-时间关系与线宽 + 零点能与稳定性 + 从轨迹到概率的收束 |

**组织主线**：**假设**（§2.1 de Broglie 关系与驻波解释）→ **数学后果**（§2.2 叠加成波包、色散使波包展宽）→ **物理判决**（§2.3 局域化与确定动量不可兼得、轨迹失效、必须换用概率幅）→ 出路指向 Ch3–Ch5。

**节序决策**：保持蓝图顺序（§2.1 → §2.2 → §2.3）。§2.2 是 §2.3 的必要铺垫：不确定关系在本章的论证不是「测不准」，而是「波包必然具有有限宽度」的必然结果；若把 §2.3 提前，只能退化为单缝量级估计，失去与 Ch4 §4.6 的衔接。

## 二、组件频率预估

| 组件类型 | 数量 | 标签清单 / 说明 |
|---|---|---|
| `#postulate` | 1 | de Broglie 关系（假设框，无标签，由 `<eq:de-broglie>` 承载） |
| `#definition` | 2 | 平面 de Broglie 波 `<def:plane-matter-wave>`；波包 `<def:wave-packet>` |
| `#proposition` | 2 | `<prop:de-broglie-group-velocity>`、`<prop:bohr-standing-wave>` |
| `#law` | 2 | 位置-动量不确定关系（`<eq:uncertainty>`）；能量-时间关系（`<eq:energy-time>`） |
| `#example` | 8 | `<ex:electron-wavelength>`、`<ex:davisson-germer>`、`<ex:packet-spreading>`、`<ex:single-slit>`、`<ex:heisenberg-microscope>`、`<ex:gaussian-packet>`、`<ex:line-width>`、`<ex:zero-point-stability>` |
| `#caution` | 3 | 相速度超光速辨析；能量-时间关系的特殊地位；为什么放弃轨道 |
| `#note` | ~5 | 互补原理；假设缺什么；平面波不可归一化；$Delta$ 的含义；前瞻承诺（无标签） |
| `#figure` | 2 | `<fig:wave-packet-dispersion>`、`<fig:single-slit-uncertainty>` |
| 编号公式 | 7 | 见 §七 |

三条历史/概念性假设沿用 Ch1 的做法：de Broglie 关系用 `#postulate`（本章作为假设，Ch5 由平面波解导出），海森堡关系用 `#law`（实验与量级论证支撑，严格形式留给 §4.6），都不配 `#proof`。

## 三、各节知识点、组件与标签

### 章首导言（无编号，~20 行）

- 复述 Ch1 收尾的两句：光具有波粒二象性，而其相容量子描述尚未建立；旧量子论靠外加量子化条件，却无法处理氦与谱线强度。
- 提出本章的两个问题：① 实物粒子是否也有波动性？② Bohr 的 $m_e v r = n planck$ 能否从「波」导出？
- 给出本章路线：de Broglie 假设 → 驻波解释 → 波包与色散 → 不确定关系 → 为什么需要波函数。
- 说明本章只用 $h$、$planck$、$k = 2 pi / lambda$、$omega = 2 pi nu$ 四个记号，统一约定 $p = planck k$、$E = planck omega$，后续章节沿用。

### §2.1 De Broglie Matter Waves // 德布罗意物质波

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 从光子到实物粒子：光子动量 $p = h / lambda$ 的对称推广 | 普通 prose（引子） | 回链 `@eq:photon-momentum`、`@thm:compton-shift`；兑现 Ch1 L926 *Two faces of one object* 的悬问 |
| de Broglie 关系 $lambda = h / p$、$nu = E / h$，等价形式 $p = planck k$、$E = planck omega$ | `#postulate` + `<eq:de-broglie>` | 强调当时是假设；注明 Ch5 将由自由粒子平面波解导出同一关系；`#note` 提示不要把它当作原理 |
| 平面 de Broglie 波 $psi(bold(x), t) = A e^("i"(bold(k) dot bold(x) - omega t))$ | `#definition` `<def:plane-matter-wave>` + `<eq:de-broglie-wave>` | 三维写法；$abs(psi)$ 处处相等、非平方可积；作为 §2.2 波包叠加的基本单元，不在此宣称它是物理态 |
| 相对论形式与非相对论色散关系的来源 | 普通 prose + `#note` | $p = gamma m v$、$E = gamma m c^2$；非相对论极限 $E = p^2 / (2 m) -> omega = planck k^2 / (2 m)$（为 §2.2 `<eq:matter-dispersion>` 埋伏）；光子极限 $m = 0$ 回到 $E = p c$ |
| 电子波长算例：100 V 电子 $lambda approx h / sqrt(2 m_e e U) = 0.123 "nm"$；1 MeV 电子须用相对论公式给出 $lambda approx 0.87 "pm"$ | `#example` `<ex:electron-wavelength>` | 说明原子尺度（$0.1 "nm"$）的电子恰好满足 $lambda ~ a_0$，故电子衍射可用作结构探针；数值与 Ch1 的晶格尺度呼应 |
| Davisson–Germer 电子晶体衍射：54 eV 电子、Ni 原子列间距 $d = 0.215 "nm"$、$theta = 50 degree$ 处出现峰值；Bragg 型条件 $d sin theta = n lambda$ 给出 $lambda = 0.167 "nm"$ | 普通 prose + `#example` `<ex:davisson-germer>` | 实验意义：波长由 $sqrt(U)$ 决定、峰位随加速电压移动；与 X 射线衍射同构，直接证实物质波；写作时核对 Bethe 几何与掠射角口径 |
| 电子双缝与 which-way 信息：单电子逐个到达也积累出干涉条纹，获得路径信息则条纹消失 | 普通 prose + `#note(title: "Complementarity")` | 回指 `Optique` 的 *Young's Double Slit*（`fig:young-double-slit`）；Bohr 互补原理的表述；明确说明「不是波与粒子的折中，而是同一形式体系的两个侧面」，指向 Ch3–Ch4 |
| 波粒二象性的概念定位 | 普通 prose | 说明本章只确立「实物粒子有波长」，尚未回答「振幅是什么、为何概率」；为 §2.2 波包铺路 |
| Bohr 量子化条件的驻波解释：$2 pi r_n = n lambda_n$ 代入 `@eq:de-broglie` 得 $m_e v r_n = n planck$ | `#proposition` `<prop:bohr-standing-wave>` + `<eq:bohr-standing-wave>` | 证明见 §六；回链 `@eq:bohr-radius`；兑现 Ch1 L1063「驻波条件取代量子化假设」；同时标注局限：仍是经典圆轨道 + 驻波，仅对氢的圆轨道偶然正确，真正的边界条件量子化见 Ch5–Ch6，严格氢原子见 Ch9 |
| de Broglie 假设没有提供什么 | `#note(title: "What the hypothesis does not supply")` | 无波动方程（→ Ch5 §5.1）、无振幅的物理含义（→ Ch4 §4.1–4.3）、无干涉强度的规则（→ Ch3–Ch4）；由此引出 §2.2 的叠加问题 |

### §2.2 Wave Packets and Dispersion // 波包与色散

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 波包定义：平面波的连续叠加，振幅谱 $A(k)$ 由 Fourier 逆变换给出 | `#definition` `<def:wave-packet>` + `<eq:wave-packet>` | $psi(x, t) = 1 / sqrt(2 pi) integral A(k) e^("i"(k x - omega(k) t)) dif k$；回链 `Analyse Harmonique` 的 *Fourier Inversion Theorem*（`def:fourier-transform`、`thm:fourier-inversion`）；不重推变换公式 |
| 振幅谱 $A(k)$ 的物理意义：$abs(A(k))^2$ 给出各 $k$ 成分的权重（经典叠加意义下），谱宽 $Delta k$ 与波包空间宽度 $Delta x$ 互为倒数 | 普通 prose + 回链 `thm:plancherel` | 只作经典波包的权重解释，不提前使用 Born 规则；用 Gaussian 对（`prop:gauss-fourier-transform`）说明「窄包 ↔ 宽谱」 |
| 色散关系与相速度/群速度的一般定义 | 普通 prose，回链 `Optique` 的 *Dispersion and Group Velocity*（`def:dispersion-relation`） | 不重复定义 $v_p = omega / k$、$v_g = dif omega \/ dif k$；只说明本章要把 $omega(k)$ 具体化为 de Broglie 色散关系 |
| de Broglie 色散关系：非相对论 $omega(k) = planck k^2 / (2 m)$；相对论 $omega(k) = sqrt(m^2 c^4 \/ planck^2 + c^2 k^2)$ | 普通 prose + `<eq:matter-dispersion>` | 与 `Optique` 的非色散 $\omega = v k$ 对照；强调 $omega$ 非线性 → 波包展宽；这是与普通声波/光波色散不同的物理来源 |
| 群速度等于粒子速度：$v_g = dif omega \/ dif k = p / m = v$（非相对论），相对论下 $v_g = p c^2 / E = v$；同时相速度 $v_p = E / p$ | `#proposition` `<prop:de-broglie-group-velocity>` | 证明见 §六；说明波包中心以经典速度运动（经典对应的第一层含义）；为 Ch5 §5.5 Ehrenfest 定理埋伏 |
| 相速度超光速辨析：相对论情形 $v_p = c^2 / v > c$，非相对论 $v_p = v / 2$ | `#caution(title: "Phase velocity does not violate relativity")` | 相速度不是粒子速度也不传递能量/信息；信号由波包包络以 $v_g = v < c$ 传播；避免「de Broglie 波违反相对论」的误读 |
| 波包展宽量级：群速度色散系数 $alpha = dif^2 omega \/ dif k^2 = planck / m$，展宽时间 $tau ~ m sigma_0^2 / planck$ | `#example` `<ex:packet-spreading>` | 电子 $sigma_0 = 0.1 "nm"$ → $tau ~ 10^(-16) "s"$；$1 "g"$ 微粒 $sigma_0 = 1 mu "m"$ → $tau ~ 10^(19) "s"$；回链 `Optique` 的 *Spreading of a Wave Packet*（`ex:wave-packet-spreading`）；精确 Gaussian 演化与相干长度留给 Ch5 §5.4 |
| 平面波不是物理态 | `#note(title: "Plane waves are not normalizable")` | $abs(psi)^2 = abs(A)^2$ 常数 → $integral abs(psi)^2 dif x = oo$；物理粒子必须用波包描述，而波包必有 $Delta k > 0$ → 必有 $Delta p > 0$；由 Plancherel 可见局域化程度与谱宽不能同时无限小；此为 §2.3 的直接引子 |
| 从波包到概率解释的缺口 | 普通 prose | 波包暂定地给出了「可局域化的粒子」图像，但振幅与测量概率的关系、叠加态的干涉规则尚未定义；引出 §2.3 之后向 Ch3–Ch4 的过渡 |

### §2.3 The Heisenberg Uncertainty Relation // 海森堡不确定关系

| 内容 | 组件/标签 | 备注 |
|---|---|---|
| 位置-动量不确定关系 $Delta x dot Delta p >= planck / 2$ | `#law(name: "Heisenberg Uncertainty Relation")` + `<eq:uncertainty>` | $Delta$ 是均方根偏差（标准差）；注明严格形式为 §4.6 的 Robertson 不等式，数学原型是 `Analyse Harmonique` 的 `thm:heisenberg`（$Delta x dot Delta omega >= 1/2$ 配合 $p = planck k$），本章不重证；等号由 `<ex:gaussian-packet>` 达到 |
| 不确定关系的含义 | `#note(title: "What the relation says")` | 三类文字误区逐一澄清：① 不是仪器误差；② 不是「测量打扰」的同义反复；③ 是对同一态的 $x$ 分布与 $p$ 分布宽度的联合约束（Fourier 共轭）；用 Ch1 的量子不可见性量级类比说明宏观物体为何看不出 |
| 单缝衍射论证：缝宽 $a$ 定位 $Delta x ~ a$；衍射角 $sin theta ~ lambda / a$；横向动量展宽 $Delta p_x ~ p lambda / a = h / a$；乘积 $~ h$ | `#example` `<ex:single-slit>` + `<fig:single-slit-uncertainty>` | 回链 `Optique` 的 *Fraunhofer Diffraction: The Single Slit*（`thm:fraunhofer-single-slit`）；说明量级论证只能给出 $h$，精确系数 $1 / 2$ 来自波包形状与方差定义（`<ex:gaussian-packet>`） |
| $gamma$ 射线显微镜：分辨本领 $Delta x ~ lambda / (2 sin epsilon)$；散射光子动量传递的不确定度 $Delta p ~ 2 h sin epsilon / lambda$；乘积 $~ h$ | `#example` `<ex:heisenberg-microscope>` | 经典 Heisenberg 论证；指出「测量扰动」只是启发性表述，真正的约束在态制备时就已存在；配图留给单缝图，不另画 |
| 高斯最小波包：取 $psi(x) prop e^(-x^2 / (2 sigma^2))$，其 Fourier 变换为同形高斯 $A(k) prop e^(-sigma^2 k^2 / 2)$，方差给出 $Delta x dot Delta p = planck / 2$ | `#example` `<ex:gaussian-packet>` | 直接引用 `Analyse Harmonique` 的 `eq:gauss-fourier`、`prop:gauss-fourier-transform`；说明等号由高斯达到 → 最小不确定态；前瞻 Ch5 §5.4 的时间演化、Ch7 §7.5 的相干态 |
| 能量-时间关系 $Delta E dot Delta t >~ planck$ | `#law(name: "Energy-Time Uncertainty Relation")` + `<eq:energy-time>` | 写清 $Delta t$ 的两种物理含义：态的准备时间/寿命；约定不同（半高宽与标准差）系数不同，指数衰变的精确关系为 $Gamma tau = planck$（$Gamma$ 为衰变宽度、$tau$ 为寿命） |
| 能量-时间关系的特殊地位 | `#caution(title: "The energy-time relation has a different status")` | 时间不是算符，没有 $[hat(t), hat(E)]$ 这样的对易子；它不是 §4.6 Robertson 不等式的特例，不能用「时间-能量共轭」来推导；严格讨论留到 §4.6 |
| 自然线宽：激发态寿命 $tau ~ 10^(-8) "s"$ → $Gamma = planck / tau ~ 6.6 times 10^(-8) "eV"$；可见光相对宽度 $~ 3 times 10^(-8)$ | `#example` `<ex:line-width>` | 与 Ch1 的谱线锐利性呼应；前瞻 Ch14 自发辐射与 Ch21 激光线宽；只作数量级说明，不推导线型 |
| 零点能与原子稳定性：$E(a) approx planck^2 / (2 m_e a^2) - e^2 / (4 pi epsilon_0 a)$ 最小化得 $a = a_0$、$E_min = -13.6 "eV"$；$a -> 0$ 时动能发散，电子不能坠核 | `#example` `<ex:zero-point-stability>` | 回链 `@eq:bohr-radius`、`@thm:bohr-energy`；同一论证用于「核内不能存在电子」：约束在 $10^(-14) "m"$ 的电子动能 $~ 10^2 "MeV"$ ≫ 核能标（衔接 Ch18 的 $beta$ 衰变）；谐振子零点能 $E_0 ~ planck omega / 2$ 由同一量级估计得到（严格结果 Ch7 §7.3） |
| 从轨迹到概率的收束 | `#caution(title: "Why the orbit is abandoned")` | 三条理由：① 局域波包必然展宽（§2.2）；② 共轭变量的联合约束禁止同时确定的 $(x, p)$（§2.3）；③ 定态是驻波而非轨道（§2.1）。结论：必须用波函数（概率幅）代替轨迹，叠加原理与 Schrödinger 方程由 Ch3–Ch5 建立；兑现 Ch1 L926/L1063，并回扣蓝图 L140「过渡到 Ch3–4」 |

## 四、逻辑链路图

**向上依赖**（本文件已有标签 + 外部笔记）

```
本文件 Ch1:
  @eq:photon-momentum (L866) ──► §2.1 post:de Broglie（光子动量的对称推广）
  @eq:compton-shift (L876) + @thm:compton-shift ──► §2.1 导言（光的波粒二象性回顾）
  @eq:bohr-radius (L973) + @thm:bohr-energy (L982) + @prop:bohr-correspondence (L1037)
        ──► §2.1 prop:bohr-standing-wave（只改写角动量条件，不重推结果）
  Ch1 L926 *Two faces of one object* ──► §2.1 导言 + §2.3 收束（承诺兑现）
  Ch1 L1063 「驻波条件取代量子化假设」──► §2.1 prop:bohr-standing-wave（承诺兑现）

外部笔记:
  Analyse Harmonique: def:fourier-transform / thm:fourier-inversion ──► §2.2 def:wave-packet
  Analyse Harmonique: thm:plancherel ──► §2.2 note（窄包 ↔ 宽谱、非归一化）
  Analyse Harmonique: eq:gauss-fourier / prop:gauss-fourier-transform ──► §2.3 ex:gaussian-packet
  Analyse Harmonique: thm:heisenberg ──► §2.3 eq:uncertainty 后的 note（数学原型，不重证）
  Optique: def:dispersion-relation ──► §2.2 prop:de-broglie-group-velocity（只引用一般定义）
  Optique: ex:wave-packet-spreading ──► §2.3 ex:packet-spreading（量级估计，非重复）
  Optique: fig:young-double-slit ──► §2.1 note Complementarity（双缝实验的引用）
  Optique: thm:fraunhofer-single-slit ──► §2.3 ex:single-slit（衍射角公式的引用）
```

**横向链路**

```
§2.1:
  eq:de-broglie ──► def:plane-matter-wave (eq:de-broglie-wave)
        │                       │
        ├──► ex:electron-wavelength
        ├──► ex:davisson-germer ──► note Complementarity（波粒二象性的实验判决）
        └──► prop:bohr-standing-wave (eq:bohr-standing-wave) ──► 旧量子论的驻波重写
                                             │
§2.2:                                        ▼
  def:wave-packet (eq:wave-packet) ◄── Fourier 逆变换（Analyse Harmonique）
        │
        ├──► eq:matter-dispersion (omega = planck k^2 / (2m))
        │            │
        │            ├──► prop:de-broglie-group-velocity ──► caution（v_p > c）
        │            └──► ex:packet-spreading（展宽时间 tau ~ m sigma_0^2 / planck）
        │
        └──► note Plane waves are not normalizable（局部化 ⇔ 谱宽）
                          │
§2.3:                     ▼
  law: Heisenberg〈eq:uncertainty〉◄── Fourier 共轭（数学原型：Analyse Harmonique thm:heisenberg）
        │
        ├──► ex:single-slit ──► fig:single-slit-uncertainty
        ├──► ex:heisenberg-microscope
        ├──► ex:gaussian-packet（取等号，最小不确定态）
        ├──► law: Energy-Time〈eq:energy-time〉──► caution（E-t 特殊地位）
        │                                           └──► ex:line-width
        ├──► ex:zero-point-stability（氢原子尺度 + 核内无电子）
        └──► caution Why the orbit is abandoned ──► Ch3–Ch5 的入口
```

**向下兑现**

```
eq:de-broglie + def:plane-matter-wave ──► Ch5 §5.1（平面波解导出 de Broglie 关系）
                                         Ch4 §4.4（定态与时间演化）
prop:bohr-standing-wave ──► Ch6 §6.1（无限深方势阱：边界条件量子化）
                             Ch9 §9.3（氢原子严格解重现能级）
def:wave-packet + eq:matter-dispersion ──► Ch5 §5.4（Gaussian 波包时间演化、相干长度）
prop:de-broglie-group-velocity ──► Ch5 §5.5（Ehrenfest 定理：群速度 = 经典速度）
                                   Ch13（WKB 半经典波包）
eq:uncertainty ──► Ch4 §4.6（Robertson 不等式、最小不确定态）
                    Ch7 §7.5（相干态）
                    Ch8 §8.3（角动量不确定关系）
                    Ch13（WKB 的 ℏ 展开）
ex:gaussian-packet ──► Ch5 §5.4（Gaussian 波包演化）
                        Ch7 §7.5（最小不确定态）
ex:zero-point-stability ──► Ch6 §6.1（零点能）、Ch7 §7.3（E_0 = planck omega / 2）
                             Ch9 §9.4（原子尺度估计）
eq:energy-time + ex:line-width ──► Ch14 §14.3（Fermi 黄金规则与自然线宽）
                                   Ch21 §21.4（激光单色性）
caution Why the orbit is abandoned ──► Ch3（Dirac 记号与态矢量）→ Ch4（公设与 Born 规则）→ Ch5（Schrödinger 方程）
```

## 五、承诺追踪

| 类型 | 位置 | 内容 | 处理 |
|---|---|---|---|
| 兑现 | Ch1 L926 `#note(title: "Two faces of one object")` | "the resolution ... is developed in *Matter Waves and the Uncertainty Principle*" | §2.1 导言回应波粒二象性、§2.3 收束以波函数与概率幅给出出路 |
| 兑现 | Ch1 L1063（§1.3 结尾） | "If the electron is a wave, the allowed states are the standing waves ... That step is taken in *Matter Waves and the Uncertainty Principle*" | §2.1 `<prop:bohr-standing-wave>` 把 $m_e v r_n = n planck$ 重写为驻波条件，并注明边界条件量子化在 Ch5–Ch6 |
| 兑现 | Ch1 L1058（`caution` 旧量子论局限） | "Wrong quantisation ... Bohr's condition is accidentally right" | §2.1 驻波解释段说明其只对圆轨道成立；正式纠正见 Ch8 §8.3（`l(l+1)planck^2`） |
| 兑现 | 蓝图 L624 | "21.2.3 不确定关系 → §2.3 + §4.6，定性 → 严格（Robertson）" | §2.3 给陈述 + 物理论证 + 例题；严格证明标注后置 §4.6 |
| 埋下 | §2.1 `#note` | "de Broglie 关系将由 Ch5 §5.1 的平面波解导出" | Ch5 §5.1 写入时处理 |
| 埋下 | §2.1 `#note` | "真正的边界条件量子化在 Ch5–Ch6，氢原子在 Ch9" | Ch6 §6.1 / Ch9 §9.3 写入时处理 |
| 埋下 | §2.2 `#example` `<ex:packet-spreading>` / `#note` | "Gaussian 波包精确时间演化与相干长度见 Ch5 §5.4" | Ch5 §5.4 写入时处理 |
| 埋下 | §2.2 `#note` | "最小不确定态（Gaussian 波包）与相干态见 Ch7 §7.5" | Ch7 §7.5 写入时处理 |
| 埋下 | §2.3 `#note` | "严格 Robertson 不等式与一般不确定关系见 Ch4 §4.6" | Ch4 §4.6 写入时处理 |
| 埋下 | §2.3 `#caution` | "能量-时间关系的严格地位见 Ch4 §4.6" | Ch4 §4.6 写入时处理 |
| 埋下 | §2.3 `#example` `<ex:line-width>` | "自然线宽的自发辐射推导见 Ch14 §14.x" | Ch14 写入时处理 |
| 埋下 | §2.3 `#example` `<ex:zero-point-stability>` | "谐振子零点能见 Ch7 §7.3；核内无电子的能量论证衔接 Ch18 的 $beta$ 衰变" | Ch7 / Ch18 写入时处理 |
| 闭环 | — | 本章无等价性双向证明任务 | — |

## 六、证明策略表

| 定理/命题/例题 | 证明策略 | 关键工具 |
|---|---|---|
| `<prop:bohr-standing-wave>` | 由驻波条件 $2 pi r_n = n lambda_n$ 与 `@eq:de-broglie` $lambda_n = h / p = 2 pi planck / p$ 消去 $lambda_n$，得 $p r_n = n planck$；代入 $p = m_e v$ 即 Bohr 第三假设 $m_e v r_n = n planck$；对照 Ch1 *Bohr's Postulates* 第三条 | `@eq:de-broglie`、`@eq:bohr-radius` |
| `<prop:de-broglie-group-velocity>` | 非相对论：$omega(k) = planck k^2 / (2 m)$ 求导 → $v_g = planck k / m = p / m = v$；相对论：$omega(k) = sqrt(m^2 c^4 / planck^2 + c^2 k^2)$ 链式求导 → $v_g = c^2 k / omega = p c^2 / E = v$；同式得 $v_p = omega / k = E / p$，代入非相对论 $E = p^2 / (2 m)$ 与相对论 $E = gamma m c^2$ 分别得 $v / 2$ 与 $c^2 / v$ | `@eq:de-broglie`、`@eq:matter-dispersion`、相对论能量-动量关系 |
| `<ex:gaussian-packet>` | 取归一化高斯 $psi(x) = (pi sigma^2)^(-1 / 4) e^(-x^2 / (2 sigma^2))$；由 `Analyse Harmonique` 的 `eq:gauss-fourier` 得 $A(k) prop (sigma^2 / pi)^(1 / 4) e^(-sigma^2 k^2 / 2)$（按本章 Fourier 约定核对 $2 pi$ 因子）；直接积分得 $Delta x = sigma / sqrt(2)$、$Delta k = 1 / (sqrt(2) sigma)$ → $Delta x dot Delta p = planck Delta x dot Delta k = planck / 2$ | `Analyse Harmonique` `<eq:gauss-fourier>`、`<prop:gauss-fourier-transform>` |
| `<ex:zero-point-stability>` | 把电子约束在尺度 $a$：$E(a) = planck^2 / (2 m_e a^2) - e^2 / (4 pi epsilon_0 a)$；$dif E / dif a = 0$ 给出 $a = (4 pi epsilon_0 planck^2) / (m_e e^2) = a_0$；代回得 $E_min = -m_e e^4 / (2 (4 pi epsilon_0)^2 planck^2) = -13.6 "eV"$，与 `@thm:bohr-energy` 一致（此处用 $planck^2 / (2 m_e a^2)$ 的量级代替精确动能算符，结论为量级估计） | `@eq:bohr-radius`、`@thm:bohr-energy` |

`#postulate`（de Broglie 关系）与 `#law`（两条不确定关系）不配 `#proof`；`<ex:single-slit>`、`<ex:heisenberg-microscope>`、`<ex:line-width>`、`<ex:electron-wavelength>`、`<ex:davisson-germer>` 为量级估计与数值代入，不设形式证明。

## 七、公式编号规划

| 标签 | 公式 | 说明 |
|---|---|---|
| `<eq:de-broglie>` | $lambda = h / p = 2 pi planck / p$，$nu = E / h$（等价 $p = planck k$，$E = planck omega$） | 全章及 Ch5 §5.1 的起点 |
| `<eq:de-broglie-wave>` | $psi(bold(x), t) = A e^("i"(bold(k) dot bold(x) - omega t))$ | 平面物质波，§2.2 叠加的基元 |
| `<eq:matter-dispersion>` | $omega(k) = planck k^2 / (2 m)$（非相对论） | §2.2 色散与展宽的出发点；相对论形式写在行内 |
| `<eq:bohr-standing-wave>` | $2 pi r_n = n lambda_n \<=> m_e v r_n = n planck$ | 驻波解释的核心等式，兑现 Ch1 承诺 |
| `<eq:wave-packet>` | $psi(x, t) = 1 / sqrt(2 pi) integral A(k) e^("i"(k x - omega(k) t)) dif k$ | 波包定义；后续 Ch5 §5.4 沿用 |
| `<eq:uncertainty>` | $Delta x dot Delta p >= planck / 2$ | 本章核心物理陈述；严格版见 Ch4 §4.6 |
| `<eq:energy-time>` | $Delta E dot Delta t >~ planck$（约定敏感；指数衰变 $Gamma tau = planck$） | 与 `<eq:uncertainty>` 配对但地位不同，见同行 `#caution` |

其余公式（相对论 de Broglie 波长、单缝 $sin theta = lambda / a$、显微镜 $Delta x ~ lambda / (2 sin epsilon)$、线宽 $Gamma = planck / tau$ 等）用行内数学或不编号的 display math。

## 八、图片规划

| # | 文件名 | 标签 | 内容 | 布局 | 优先级 |
|---|--------|------|------|------|--------|
| 1 | `wave-packet-dispersion.svg` | `<fig:wave-packet-dispersion>` | (a) 实空间：Gaussian de Broglie 波包在 $t = 0$、中等时间、较晚时间三个时刻的包络，包络中心按 $v_g$ 平移、宽度按色散规律展宽；(b) $k$ 空间：同一波包的 $abs(A(k))$ 谱，标出 $Delta k$ 与 $Delta x$ 的倒数关系，并与 (a) 的初始包宽对应标注 | 左右双面板，共用同一配色语言：实空间曲线按时间用蓝实线 / 橙虚线 / 红点线，$k$ 空间谱用绿色实线；坐标轴英文标注（$x$、$k$、$psi$、$abs(A)$） | **A 核心** |
| 2 | `single-slit-uncertainty.svg` | `<fig:single-slit-uncertainty>` | (a) 宽缝 $a >> lambda$：缝后波前近似平面、衍射角小、横向动量展宽小；(b) 窄缝 $a ~ lambda$：缝后波前显著弯曲、主极大角 $sin theta = lambda / a$ 大、横向动量展宽大；两面板下方各标 $Delta x ~ a$ 与 $Delta p_x ~ p lambda / a$，并标乘积 $~ h$ | 左右双面板；缝体灰色、入射/出射波前蓝色、$Delta p_x$ 扇形用淡红色填充、公式用 mathtext | **A 核心** |

**不画的图**：
- Davisson–Germer 角分布曲线（B 级降为 C：算例已给出峰位与波长，文字足以交代；避免 §2.1 出现第二张图）。
- $gamma$ 射线显微镜光路（C 级：几何文字可交代，且与单缝图承担同类论证）。
- 谱线 Lorentzian 线型（C 级：仅数量级说明）。

写作时用 `wiki/assets/null.svg` 复制为 `img/wave-packet-dispersion.svg` 与 `img/single-slit-uncertainty.svg` 占位；正文写完后在主题目录 `scripts/` 下新建 `wave-packet-dispersion.py` 与 `single-slit-uncertainty.py`（matplotlib，透明背景 SVG，英文标注），在仓库根 `uv run` 生成，并用 PNG 预览核验无重叠/越界后替换占位图。图 1 的数学自洽要求：Gaussian 波包在 $\omega = planck k^2 / (2 m)$ 下的宽度演化按精确解 $\sigma(t) = \sigma_0 sqrt(1 + (planck t / (2 m sigma_0^2))^2)$ 绘制（按脚本采用的宽度定义核对），$k$ 空间谱宽与初始实空间宽度满足 $Delta x dot Delta k = 1 / 2$。

## 九、参考资料对照

| 教材位置 | 教材内容 | 本章位置 | 差异与理由 |
|---|---|---|---|
| 21.2.1 物质波 | de Broglie 假设、电子衍射、驻波解释 | §2.1 | 全覆盖；补相对论形式与两个数值算例、补互补原理与「假设缺什么」的定位 |
| 21.2.2 实物粒子的波粒二象性 | 波粒二象性概念、双缝/路径信息 | §2.1 + §2.2 | 教材以概念叙述为主；本章把二象性落实为「平面波 vs 波包」的数学区分，并补 Fourier 谱与群速度 |
| 21.2.3 不确定关系 | $Delta x dot Delta p >= planck / 2$、单缝量级估计 | §2.3 + §4.6 | 保留教材口径；补 $gamma$ 显微镜、高斯最小波包、能量-时间与线宽、零点能估计；严格 Robertson 推导推到 §4.6，避免提前使用 Ch3–Ch4 的形式体系 |

参考教材选择：@cohen1977 第 1 章（*Waves and Particles*）提供「物质波 → 波包 → 不确定关系」的完整结构参照；@griffiths2018 第 1 章给出波函数与不确定关系的前置口径；@eisberg1985 提供 Davisson–Germer 等实验的历史与数据。

## 十、写作顺序建议

1. 章首导言 + §2.1 上半（`#postulate` + `<eq:de-broglie>`、`<def:plane-matter-wave>` + `<eq:de-broglie-wave>`、相对论 `#note`、`<ex:electron-wavelength>`）→ 编译验证
2. §2.1 下半（`<ex:davisson-germer>`、互补原理 `#note`、`<prop:bohr-standing-wave>` + `<eq:bohr-standing-wave>`、`#note("What the hypothesis does not supply")`）→ 编译验证
3. §2.2 全节（`<def:wave-packet>` + `<eq:wave-packet>`、`<eq:matter-dispersion>`、`<prop:de-broglie-group-velocity>`、相速度 `#caution`、`<ex:packet-spreading>`、不可归一化 `#note`）→ 编译验证
4. §2.3 上半（不确定关系 `#law` + `<eq:uncertainty>`、含义 `#note`、`<ex:single-slit>` + 图占位、`<ex:heisenberg-microscope>`、`<ex:gaussian-packet>`）→ 编译验证
5. §2.3 下半（能量-时间 `#law` + `<eq:energy-time>`、特殊地位 `#caution`、`<ex:line-width>`、`<ex:zero-point-stability>`、收束 `#caution`）→ 编译验证
6. 补两张图：复制 `wiki/assets/null.svg` → 写 `scripts/wave-packet-dispersion.py`、`scripts/single-slit-uncertainty.py` → `uv run` 生成 → PNG 预览核验 → 替换占位 → 编译验证
7. 交付前运行 `uv run scripts/check/check-typst-attachments.py "6.Mathématiques appliquées/Mécanique quantique/initial.typ"`（0 命中）并 `typst compile ... --root .`（exit code 0）

## 十一、需确认的决策点（已确认）

1. **§2.2 波包与色散深度**：选「波包 + 群速度 + 定性展宽」——Fourier 谱定义 + 群速度定理 + 展宽时间量级，Gaussian 精确演化留给 Ch5 §5.4；Fourier 细节引用 `Analyse Harmonique`，色散一般定义引用 `Optique`。
2. **§2.3 不确定关系论证方式**：选「物理论证 + 例题，严格证明后置」——本章给 $Delta x dot Delta p >= planck / 2$、单缝/显微镜/高斯最小波包/线宽/零点能例题；严格 Robertson 与能量-时间关系的地位留给 Ch4 §4.6。
3. **配图数量**：选「2 张核心图」——`wave-packet-dispersion.svg`（A 级）与 `single-slit-uncertainty.svg`（A 级）；Davisson–Germer 曲线、$gamma$ 显微镜光路、Lorentzian 线型均不画。
