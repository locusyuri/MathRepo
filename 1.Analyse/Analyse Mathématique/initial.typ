#import "../../TypstTemplate/math-notes.typ": *

#set document(
  title: "Analyse Mathématique",
  author: "Violet",
  date: datetime.today(),
)

#show: apply-style

// --------------------------------------------------------------------------
// Cover + Outline
// --------------------------------------------------------------------------

#make-cover(
  "Analyse Mathématique", // 数学分析
  "Violet",
  subtitle: "A notebook for mathematical analysis",
  institute: "Notiz Mathematiques",
  date: datetime.today().display(),
  version: "v0.1.0",
  extra-info: "This is a notebook for mathematical analysis.",
)

#make-outline(depth: 2, title: "Contents")

// --- Part I: 极限与连续性 ---
#part("Limits and Continuity") // 极限与连续
= Preliminaries // 预备知识

== Notations // 符号说明

For an interval $I$, an open interval $(a, b)$ and a closed interval $[a, b]$,
we denote $C(I)$, $C(a, b)$ and $C[a, b]$
as the set of continuous _univariate_ functions on $I$, $(a, b)$ and $[a, b]$ respectively.
Similarly, the following notations are used#footnote[
  Other notations include: $R[a, b]$ (denoting Riemann integrable functions on $[a, b]$),
  $B[a, b]$ (denoting bounded functions on $[a, b]$), etc.
]:

#tex-table(
  ([Notation], [Meaning]),
  ([$D(I)$], [Set of derivative (differential) functions on $I$]),
  ([$D(a, b)$], [Set of derivative (differential) functions on $(a, b)$]),
  ([$D[a, b]$], [Set of derivative (differential) functions on $[a, b]$]),
  ([$D^(k)(I)$], [Set of $k$-th order derivative (differential) functions on $I$]),
  ([$U(x_0, rho)$], [Neighborhood of $x_0$ with radius $rho$: ${x : abs(x - x_0) < rho}$]),
  (
    [$accent(U, circle)(x_0, rho)$],
    [Deleted (punctured) neighborhood of $x_0$ with radius $rho$: ${x : 0 < abs(x - x_0) < rho}$],
  ),
  ([$bb(N), bb(Z), bb(Q), bb(R), bb(C)$], [Sets of natural, integer, rational, real and complex numbers]),
  ([$norm(bold(x))$], [Euclidean norm of $bold(x) in bb(R)^n$: $norm(bold(x)) = sqrt(bold(x) dot bold(x))$]),
  ([$dif x$], [Differential of the variable $x$]),
  (
    [$bold(e)$, $bold(e)_i$],
    [Unit vector in $bb(R)^n$; $bold(e)_i$: the standard orthonormal basis vector with $1$ in the $i$-th position],
  ),
  ([$bold(i), bold(j), bold(k)$], [Coordinate unit vectors of $bb(R)^3$]),
  ([$colon.eq$], ["Is defined as": the left-hand side is defined to be the right-hand side]),
)

Let $U subset bb(R)^n$ be an open set, and $bold(f): U -> bb(R)^m$ be a $C^k$ mapping:

- $k = 0$: $bold(f)$ is a continuous mapping;
- $0 < k < +oo$: $f_i$ has continuous partial derivatives up to order $k$, $i = 1, 2, dots, m$;
- $k = +oo$: $f_i$ has continuous partial derivatives of all orders, $i = 1, 2, dots, m$;
- $k = omega$: $f_i$ is real analytic, i.e., in the neighborhood of any point
  $x^0 = (x_1^0, x_2^0, dots, x_n^0) in U$, $f_i$ can be expanded into a convergent
  ($n$-dimensional) power series, $i = 1, 2, dots, m$.

Let $C^(k)(U, bb(R)^m)$ denote the set of $C^k$ mappings from $U$ to $bb(R)^m$.

Sometimes, we use subscripts $i$ to denote the partial derivative with respect to the $i$-th variable,
for example, for the function $f(x^2 + y^2 + z^2, x y z)$, we write $f_2 colon.eq (partial f) / (partial (x y z))$,
and similarly for higher-order partial derivatives, e.g., $f_(12) colon.eq (partial^2 f(u, v)) / (partial v partial u)$.

== Trigonometric Formulas // 三角公式

*Product-to-Sum Formulas:*
$
  sin alpha cos beta & = 1 / 2 [sin(alpha + beta) + sin(alpha - beta)] \
  cos alpha sin beta & = 1 / 2 [sin(alpha + beta) - sin(alpha - beta)] \
  cos alpha cos beta & = 1 / 2 [cos(alpha + beta) + cos(alpha - beta)] \
  sin alpha sin beta & = -1 / 2 [cos(alpha + beta) - cos(alpha - beta)]
$

*Sum and Difference Formulas:*
$
  sin(alpha + beta) & = sin alpha cos beta + cos alpha sin beta \
  sin(alpha - beta) & = sin alpha cos beta - cos alpha sin beta \
  cos(alpha + beta) & = cos alpha cos beta - sin alpha sin beta \
  cos(alpha - beta) & = cos alpha cos beta + sin alpha sin beta
$

*Sum-to-Product Formulas:*
$
  sin alpha + sin beta & = 2 sin((alpha + beta) / 2) cos((alpha - beta) / 2) \
  sin alpha - sin beta & = 2 sin((alpha - beta) / 2) cos((alpha + beta) / 2) \
  cos alpha + cos beta & = 2 cos((alpha + beta) / 2) cos((alpha - beta) / 2) \
  cos alpha - cos beta & = -2 sin((alpha + beta) / 2) sin((alpha - beta) / 2)
$

*Double Angle Formulas:*
$
  sin 2 alpha & = 2 sin alpha cos alpha \
  cos 2 alpha & = cos^2 alpha - sin^2 alpha = 2 cos^2 alpha - 1 = 1 - 2 sin^2 alpha \
  tan 2 alpha & = (2 tan alpha) / (1 - tan^2 alpha)
$

*Half Angle Formulas:*
$
  sin(alpha / 2) & = plus.minus sqrt((1 - cos alpha) / 2) \
  cos(alpha / 2) & = plus.minus sqrt((1 + cos alpha) / 2) \
  tan(alpha / 2) & = (1 - cos alpha) / (sin alpha) = (sin alpha) / (1 + cos alpha)
$

*Power-Reducing Formulas:*
$
  sin^2 alpha & = (1 - cos 2 alpha) / 2 \
  cos^2 alpha & = (1 + cos 2 alpha) / 2
$

*Angle Decomposition Formulas:*
$
  sin^2 alpha - sin^2 beta & = sin(alpha + beta) sin(alpha - beta) \
  cos^2 alpha - sin^2 beta & = cos(alpha + beta) cos(alpha - beta)
$

#figure(
  image("img/trig-magic-hexagon.svg", width: 52%),
  caption: [The three gray triangles of trigonometric functions.],
) <fig:trig-triangle>

#property(name: "Geometric Remarks")[
  - On each gray triangle (@fig:trig-triangle), the sum of the squares of the two numbers above
    is equal to the square of the number below: $sin^2 x + cos^2 x = 1$,
    $tan^2 x + 1 = sec^2 x$, and $cot^2 x + 1 = csc^2 x$.
  - The three trigonometric functions in the clockwise direction have the following properties:
    $tan x = (sin x) / (cos x)$, $cot x = (cos x) / (sin x)$, etc.
  - The two trigonometric functions on each diagonal are reciprocals of each other:
    $sin x csc x = 1$, $cos x sec x = 1$, and $tan x cot x = 1$.
] <prop:trig-triangle-remarks>

#theorem(name: "Weierstrass Substitution")[
  Let $t = tan(x / 2)$. Then:
  $
    sin x & = (2 t) / (1 + t^2) \
    cos x & = (1 - t^2) / (1 + t^2) \
    dif x & = 2 / (1 + t^2) dif t.
  $
] <thm:weierstrass-substitution>

== Common Inequalities // 常用不等式

Some common inequalities:
$
  x / (1 + x) < ln(1 + x) < x, quad x > 0;
$

#theorem(name: "Mean Value Inequalities")[
  For $n$ positive numbers $a_1, a_2, dots, a_n$,
  $
    (a_1 + a_2 + dots + a_n) / n >= root(n, a_1 a_2 dots a_n) >= n / (1 / a_1 + 1 / a_2 + dots + 1 / a_n),
  $
  that is, the arithmetic mean (Arithmetic) is not less than the geometric mean (Geometric),
  which is not less than the harmonic mean (Harmonic).
  Equality holds if and only if $a_1 = a_2 = dots = a_n$.
] <thm:mean-inequalities>

#proof[
  *First proof.* We show $(a_1 + a_2 + dots + a_n) / n >= root(n, a_1 a_2 dots a_n)$.
  The cases $n = 1, 2$ are clear; for $n = 2^k$ ($k in bb(N)^+$) the inequality follows from $(a + b) / 2 >= sqrt(a b)$.
  For $n != 2^k$, choose $l in bb(N)^+$ with $2^(l - 1) < n < 2^l$ and write $bar(a) = root(n, a_1 a_2 dots a_n)$.
  Adjoining $(2^l - n)$ copies of $bar(a)$ and applying the power-of-two case to these $2^l$ positive numbers gives
  $
    1 / 2^l [a_1 + a_2 + dots + a_n + (2^l - n) bar(a)] >= (a_1 a_2 dots a_n bar(a)^(2^l - n))^(1 / 2^l) = bar(a),
  $
  which rearranges to $(a_1 + a_2 + dots + a_n) / n >= root(n, a_1 a_2 dots a_n)$.
  Applying the same argument to $1 / a_1, 1 / a_2, dots, 1 / a_n$ yields
  $root(n, a_1 a_2 dots a_n) >= n / (1 / a_1 + 1 / a_2 + dots + 1 / a_n)$.
]

#proof[
  *Second proof (via #link(<thm:bernoulli>)[Bernoulli's inequality]).* Let
  $A_n = (a_1 + a_2 + dots + a_n) / n$ and $G_n = root(n, a_1 a_2 dots a_n)$.
  Clearly $A_n / A_(n - 1) - 1 > -1$, so Bernoulli's inequality gives
  $
    (1 + (A_n / A_(n - 1) - 1))^n >= 1 + n (A_n / A_(n - 1) - 1) = (n A_n - (n - 1) A_(n - 1)) / A_(n - 1) = a_n / A_(n - 1).
  $
  Multiplying by $A_(n - 1)^n$ and iterating,
  $
    A_n^n >= a_n A_(n - 1)^(n - 1) >= a_n a_(n - 1) A_(n - 2)^(n - 2) >= dots >= a_1 a_2 dots a_n,
  $
  hence $A_n >= G_n$. The harmonic mean part is obtained as in the first proof.
]

#lemma(name: "Newton's Binomial Theorem")[
  For real numbers $x, y$ and a nonnegative integer $n$:
  $
    (x + y)^n = sum_(k = 0)^n binom(n, k) x^(n - k) y^k.
  $
] <lem:newton-binomial>

#theorem(name: "Bernoulli's Inequality")[
  For every real $x > -1$ and integer $n >= 1$,
  $
    (1 + x)^n >= 1 + n x,
  $
  with equality if and only if $n = 1$ or $x = 0$.
  For $0 < n < 1$ the inequality reverses: $(1 + x)^n <= 1 + n x$.
] <thm:bernoulli>

#proof[
  The cases $n = 1$ and $x = 0$ are trivial. For $n > 1$ and $x > 0$, by #link(<lem:newton-binomial>)[Newton's binomial theorem],
  $(1 + x)^n = 1 + n x + binom(n, 2) x^2 + dots > 1 + n x$.
  For $-1 < x < 0$,
  $
    (1 + x)^n - 1 = x [1 + (1 + x) + (1 + x)^2 + dots + (1 + x)^(n - 1)] > n x,
  $
  since the bracketed sum is less than $n$ while $x < 0$.
]

#corollary(name: "Consequences of Bernoulli's Inequality")[
  + Let $A > 0$ and $A + B > 0$. For $n in bb(N)^+$,
    $(A + B)^n >= A^n + n A^(n - 1) B$, with equality if and only if $B = 0$.
  + For $x >= 0$ and $n in bb(N)^+$,
    $(1 + x)^n >= 1 + (n (n - 1)) / 2 x^2$.
  + If $a_i > -1$ ($i = 1, 2, dots, n$) and the $a_i$ are of the same sign, then
    $product_(i = 1)^n (1 + a_i) >= 1 + sum_(i = 1)^n a_i$.
] <cor:bernoulli-consequences>

#proof[
  + Substitute $x = B / A$ in #link(<thm:bernoulli>)[Bernoulli's inequality].
  + Expand $(1 + x)^n$ by #link(<lem:newton-binomial>)[Newton's binomial theorem] and keep the first three terms.
  + We argue by induction on $n$. The case $n = 1$ is clear. Assume the claim for $n = k$;
    for $n = k + 1$ suppose without loss of generality $a_i > 0$ (the other sign is similar). Then
    $
      product_(i = 1)^(k + 1) (1 + a_i) & = (1 + a_(k + 1)) product_(i = 1)^k (1 + a_i) \
                                        & = (1 + a_(k + 1)) (1 + sum_(i = 1)^k a_i) \
                                        & = 1 + sum_(i = 1)^(k + 1) a_i.
    $
]

#theorem(name: "Triangle Inequality")[
  For all $a, b in bb(R)$,
  $
    abs(abs(a) - abs(b)) <= abs(a + b) <= abs(a) + abs(b).
  $
] <thm:triangle-inequality>

#proof[
  For all $a, b in bb(R)$ we have $-abs(a) abs(b) <= a b <= abs(a) abs(b)$, hence
  $
    abs(a)^2 - 2 abs(a) abs(b) + abs(b)^2 <= a^2 + 2 a b + b^2 <= abs(a)^2 + 2 abs(a) abs(b) + abs(b)^2.
  $
  The left-hand side is $(abs(a) - abs(b))^2$ and the right-hand side is $(abs(a) + abs(b))^2$;
  taking square roots gives the claim.
]

#theorem(name: "Cauchy-Schwarz Inequality")[
  For real numbers $a_1, a_2, dots, a_n$ and $b_1, b_2, dots, b_n$,
  $
    (sum_(i = 1)^n a_i b_i)^2 <= (sum_(i = 1)^n a_i^2)(sum_(i = 1)^n b_i^2),
  $
  with equality if and only if the ratios $a_i / b_i$ are all equal,
  or one of the two sequences vanishes identically.
] <thm:cauchy-schwarz>

#proof[
  Introduce a parameter $lambda$ and consider the nonnegative quadratic form
  $
    0 <= sum_(i = 1)^n (lambda a_i + b_i)^2 = lambda^2 sum_(i = 1)^n a_i^2 - 2 lambda sum_(i = 1)^n a_i b_i + sum_(i = 1)^n b_i^2.
  $
  If $a_1 = a_2 = dots = a_n = 0$ the claim is clear; otherwise the coefficient of $lambda^2$ is nonzero,
  so the discriminant of this quadratic in $lambda$ is nonpositive, i.e.,
  $(sum_(i = 1)^n a_i b_i)^2 <= (sum_(i = 1)^n a_i^2)(sum_(i = 1)^n b_i^2)$.
]

#corollary(name: "Vector and Integral Forms of Cauchy-Schwarz")[
  - *Vector form:* for $bold(a) = (a_1, a_2, dots, a_n)$ and $bold(b) = (b_1, b_2, dots, b_n)$,
    $abs(bold(a)) abs(bold(b)) >= abs(bold(a) dot bold(b))$.
  - *Integral form:* $(integral f(x) g(x) dif x)^2 <= (integral f(x)^2 dif x)(integral g(x)^2 dif x)$.
] <cor:cauchy-schwarz-forms>

#theorem(name: "Carlson's Inequality")[
  For positive numbers,
  $
    (x_1 + y_1 + dots)(x_2 + y_2 + dots) dots (x_n + y_n + dots) >= [(product_(i = 1)^n x_i)^(1 / n) + (product_(i = 1)^n y_i)^(1 / n) + dots]^n,
  $
  equivalently,
  $
    (x_1^n + y_1^n + dots)(x_2^n + y_2^n + dots) dots (x_n^n + y_n^n + dots) >= (product_(i = 1)^n x_i + product_(i = 1)^n y_i + dots)^n.
  $
] <thm:carlson>

#theorem(name: "Lagrange's Identity")[
  $
    sum_(i = 1)^n a_i^2 sum_(i = 1)^n b_i^2 - (sum_(i = 1)^n a_i b_i)^2
    = 1 / 2 sum_(k = 1)^n sum_(i = 1)^n (a_k b_i - a_i b_k)^2.
  $
] <thm:lagrange-identity>

#theorem(name: "Ky Fan's Inequality")[
  Let $0 < x_i <= 1 / 2$ for $i = 1, 2, dots, n$. Then
  $
    (product_(i = 1)^n x_i) / ((sum_(i = 1)^n x_i)^n) <= (product_(i = 1)^n (1 - x_i)) / ((sum_(i = 1)^n (1 - x_i))^n).
  $
] <thm:fan-ky>

#proof[
  *Step 1 ($n = 2$).* For $x_1 != x_2$ a direct computation gives
  $
    (x_1 x_2) / ((1 - x_1)(1 - x_2)) - ((x_1 + x_2) / ((1 - x_1) + (1 - x_2)))^2
    = ((x_1 - x_2)^2 (x_1 + x_2 - 1)) / (2 (1 - x_1)(1 - x_2)(2 - x_1 - x_2)) < 0, quad (1)
  $
  because $x_1 + x_2 <= 1$; for $x_1 = x_2$ the inequality follows by a limit argument. Hence
  $
    (x_1 x_2) / ((1 - x_1)(1 - x_2)) <= ((x_1 + x_2) / ((1 - x_1) + (1 - x_2)))^2.
  $

  *Step 2 ($n = 2^m$).* Pairing the $2^m$ numbers, applying (1) to each pair and iterating $m$ times yields
  $
    (product_(i = 1)^(2^m) x_i) / (product_(i = 1)^(2^m) (1 - x_i)) <= ((sum_(i = 1)^(2^m) x_i) / (sum_(i = 1)^(2^m) (1 - x_i)))^(2^m).
  $

  *Step 3 (reverse induction).* Suppose the inequality holds for some $n >= 2$ and let
  $A = (x_1 + dots + x_(n - 1)) / (n - 1)$. Applying it to the $n$ numbers $x_1, dots, x_(n - 1), A$
  and simplifying gives the inequality for the $n - 1$ numbers $x_1, dots, x_(n - 1)$.
  Together with Step 2 this proves the theorem for all $n$.
]

#note[
  The arithmetic-geometric mean inequality can be viewed as the limiting form of Ky Fan's inequality:
  applying #link(<thm:fan-ky>)[Ky Fan's inequality] to the $n$ numbers $x_1 / a, dots, x_n / a$, where $a in bb(R)^+$ and $0 < x_i < a / 2$,
  and letting $a -> +oo$ recovers #link(<thm:mean-inequalities>)[the mean value inequalities].
]

#example(name: "A Logarithmic Inequality")[
  Let $k in bb(N)^+$. Prove that
  $
    k / (n + k) < ln(1 + k / n) < k / n.
  $
] <ex:log-inequality>

#solution[
  By the AM-GM inequality applied to the $n + 1$ numbers $1, 1 + k / n, dots, 1 + k / n$,
  $
    (1 + k / n)^n < ((1 + n (1 + k / n)) / (n + 1))^(n + 1) = (1 + k / (n + 1))^(n + 1),
  $
  and similarly $(n / (n + k))^(n + k) < ((n + 1) / (n + 1 + k))^(n + k + 1)$,
  so $(1 + k / n)^(n + k)$ is decreasing in $n$.
  Since $lim_(n -> oo) (1 + k / n)^n = e^k$, we obtain $(1 + k / n)^n < e^k < (1 + k / n)^(n + k)$.
  Taking natural logarithms gives $k / (n + k) < ln(1 + k / n) < k / n$.
]

#example(name: "Bounds for the Factorial")[
  Prove that
  $
    ((n + 1) / e)^n < n! < e ((n + 1) / e)^(n + 1).
  $
] <ex:factorial-bounds>

#solution[
  From $(1 + 1 / n)^n < e < (1 + 1 / n)^(n + 1)$, taking $n = 1, 2, dots, n$ gives
  $(2 / 1)^1 < e < (2 / 1)^2$, $(3 / 2)^2 < e < (3 / 2)^3$, $dots$, $((n + 1) / n)^n < e < ((n + 1) / n)^(n + 1)$.
  Multiplying all these inequalities,
  $
    ((n + 1)^n) / n! < e^n < ((n + 1)^(n + 1)) / n!,
  $
  which rearranges to $((n + 1) / e)^n < n! < e ((n + 1) / e)^(n + 1)$.
]

#example(name: "Bounds for a Power Sum")[
  Let $S_n = 1 + 2^2 + 3^3 + dots + n^n$, where $n in bb(N)^+$. Show that for $n >= 2$,
  $
    n^n (1 + 1 / (4 (n - 1))) <= S_n <= n^n (1 + 2 / (e (n - 1))).
  $
] <ex:power-sum-bounds>

#solution[
  The case $n = 2$ is immediate. Let $u_n = n^n$ and $v_n = (1 - 1 / n)^n$.
  Then $u_(n - 1) / u_n = ((n - 1) / n)^n dot 1 / (n - 1) = v_n / (n - 1)$.
  The sequence $v_n$ is increasing with limit $e^(-1)$, and $v_2 = 1 / 4 < v_n < e^(-1)$ for $n >= 3$.

  For the upper bound, $S_(n - 1) = u_1 + u_2 + dots + u_(n - 1) < (n - 1) u_(n - 1) = (n - 1)^n < n^n = u_n$,
  so $S_n < 2 u_n$. Moreover $S_(n - 1) < 2 u_(n - 1) = 2 u_n dot v_n / (n - 1) < 2 u_n / (e (n - 1))$, hence
  $
    S_n = S_(n - 1) + u_n < u_n (1 + 2 / (e (n - 1))).
  $

  For the lower bound, since $v_n > v_2 = 1 / 4$ we have $u_(n - 1) = u_n dot v_n / (n - 1) > u_n / (4 (n - 1))$,
  whence for $n >= 3$,
  $
    S_n = S_(n - 2) + u_(n - 1) + u_n > u_(n - 1) + u_n > u_n (1 + 1 / (4 (n - 1))).
  $

  Combining the two estimates gives the claim.
]

== Factorial Power // 阶乘幂

#definition(name: "Rising and Falling Factorials")[
  Rising factorials and falling factorials can be expressed in multiple notations.

  The Pochhammer symbol, introduced by Leo August Pochhammer, is one of the commonly used notations,
  represented as $x^((n))$ or $(x)_n$.

  Ronald Graham, Donald Ervin Knuth, and Oren Patashnik introduced the symbols
  $x^(overline(n))$ and $x^(underline(n))$ in their book _Concrete Mathematics_.

  *Definitions:*
  - *Rising factorial:*
    $
      x^overline(n) = x (x + 1) (x + 2) dots (x + n - 1) = ((x + n - 1)!) / ((x - 1)!).
    $
  - *Falling factorial:*
    $
      x^underline(n) = x (x - 1) (x - 2) dots (x - n + 1) = (x!) / ((x - n)!).
    $

  *Relationships:*
  - Relationship between rising and falling factorials:
    $
      x^overline(n) = (x + n - 1)^underline(n).
    $
  - Relationship with factorial:
    $
      1^overline(n) = n^underline(n) = n!.
    $
] <def:factorial-power>

// B2: ch02 Limits of Sequences and Continuity of Real Number System（序列极限与实数系连续性）
= Limits of Sequences and Continuity of Real Number System // 序列极限与实数系连续性

== Convergent Sequences // 收敛序列

=== Convergent Sequences // 收敛序列

#definition(name: "Convergent Sequence")[
  A sequence ${x_n}$ in a metric space $X$ is said to be *convergent* if there exists $a in X$
  with the following property:

  for every $epsilon > 0$ there exists $N in bb(N)^+$
  such that $d(x_n, a) < epsilon$ for all $n > N$.
  In this case ${x_n}$ is said to converge to $a$, written $lim_(n -> oo) x_n = a$;
  otherwise it is said to be *divergent*.
] <def:convergent-sequence>

In the one-dimensional Euclidean space $bb(R)$, where the distance is given directly by the absolute value $d(x, y) = abs(x - y)$, the above definition takes a more intuitive form: the sequence ${x_n}$ of real numbers is said to be *convergent* if there exists $a in bb(R)$ such that
$ forall epsilon > 0, exists N in bb(N)^+, forall n > N: abs(x_n - a) < epsilon. $
In this case ${x_n}$ is said to converge to $a$, written $lim_(n -> oo) x_n = a$. In what follows, this chapter is developed entirely in the one-dimensional Euclidean space, and metric spaces will not be mentioned again unless necessary.


#note[
  + In the definition, both "$n > N$" and "$d(x_n, a) < epsilon$" may be replaced by "$>=$",
    and the definition remains correct.
  + $lim_(n -> oo) a_n = A$ if and only if, for every $epsilon > 0$,
    there are only finitely many terms outside the interval $(A - epsilon, A + epsilon)$.
]

#note[
  $lim_(n -> oo) x_n = 0$ if and only if $lim_(n -> oo) abs(x_n) = 0$;
  however, for $a != 0$, $lim_(n -> oo) x_n = a$ does not imply $lim_(n -> oo) abs(x_n) = a$.
]

#definition(name: "Bounded Sequence")[
  A sequence ${x_n}$ that has both an upper bound and a lower bound is called a *bounded sequence*;
  equivalently, there exists $M in bb(R)^+$ such that $abs(x_n) <= M$ for $n = 1, 2, 3, dots$.
] <def:bounded-sequence>

=== Properties of Convergent Sequences // 收敛序列的性质

#proposition(name: "Properties of Convergent Sequences")[
  + *Uniqueness:* the limit of a convergent sequence is unique.
  + *Boundedness:* a convergent sequence is necessarily bounded.
  + *Order preservation:* let ${x_n}$ and ${y_n}$ both converge with
    $lim_(n -> oo) x_n = a$, $lim_(n -> oo) y_n = b$, and $a < b$;
    then there exists $N in bb(N)^+$ such that $x_n < y_n$ for all $n > N$. In particular:
    - if $lim_(n -> oo) y_n = b > 0$, then there exists $N in bb(N)^+$
      with $y_n > b / 2 > 0$ for all $n > N$;
    - if $lim_(n -> oo) x_n = a$, $lim_(n -> oo) y_n = b$, and $x_n < y_n$ for all $n > N$,
      then $a <= b$.
  + *Squeeze:* if $x_n <= y_n <= z_n$ for all $n > N_0$ and $lim_(n -> oo) x_n = lim_(n -> oo) z_n = a$,
    then $lim_(n -> oo) y_n = a$.
  + *Arithmetic operations:* let $lim_(n -> oo) x_n = a$ and $lim_(n -> oo) y_n = b$. Then:
    - $lim_(n -> oo) (alpha x_n + beta y_n) = alpha a + beta b$ for constants $alpha, beta$;
    - $lim_(n -> oo) (x_n y_n) = a b$;
    - $lim_(n -> oo) x_n / y_n = a / b$ for $b != 0$;
    - if $a >= 0$ and $x_n >= 0$, then $lim_(n -> oo) sqrt(x_n) = sqrt(a)$.
] <prop:convergent-sequence-properties>

#caution[
  The limits must exist before the arithmetic rules can be applied.
  The rules extend to finitely many sequences, but not to infinitely many:
  for instance, $lim_(n -> oo) underbrace(1 / n + 1 / n + dots + 1 / n, n "terms") = 1$ rather than $0$.
]

#proof[
  + Let ${x_n}$ have limits $a$ and $b$. For every $epsilon > 0$ there exist $N_1, N_2$
    with $abs(x_n - a) < epsilon / 2$ for $n > N_1$ and $abs(x_n - b) < epsilon / 2$ for $n > N_2$.
    Taking $N = max(N_1, N_2)$, for $n > N$ we have
    $abs(a - b) = abs(a - x_n + x_n - b) <= abs(x_n - a) + abs(x_n - b) < epsilon$.
    Since $epsilon$ is arbitrarily close to $0$, $a = b$.
  + Let ${x_n}$ converge to $a$. Taking $epsilon = 1$, there exists $N$
    with $abs(x_n - a) < 1$ for $n > N$, i.e., $a - 1 < x_n < a + 1$.
    Taking $M = max(abs(x_1), abs(x_2), dots, abs(x_N), abs(a) + 1)$,
    we have $abs(x_n) <= M$ for all $n$.
  + Taking $epsilon = (b - a) / 2 > 0$, by $lim_(n -> oo) x_n = a$ there exists $N_1$
    with $x_n < (a + b) / 2$ for $n > N_1$; similarly there exists $N_2$
    with $y_n > (a + b) / 2$ for $n > N_2$.
    Taking $N = max(N_1, N_2)$, for $n > N$ we have $x_n < (a + b) / 2 < y_n$.
    - It suffices to apply the order-preservation property to the constant sequence $x_n = b / 2$.
    - The strict inequality may be lost in the limit: for example, $a_n = 1 / (4 n)$ and $b_n = 1 / (2 n)$
      satisfy $a_n < b_n$ for all $n >= 1$, yet $lim_(n -> oo) a_n = lim_(n -> oo) b_n = 0$.
  + For every $epsilon > 0$, since $lim_(n -> oo) x_n = a$ there exists $N_1$
    with $a - epsilon < x_n$ for $n > N_1$;
    since $lim_(n -> oo) z_n = a$ there exists $N_2$ with $z_n <= a + epsilon$ for $n > N_2$.
    Taking $N = max(N_0, N_1, N_2)$, for $n > N$ we have
    $a - epsilon < x_n <= y_n <= z_n <= a + epsilon$, i.e., $abs(y_n - a) < epsilon$.
  + Since $lim_(n -> oo) x_n = a$, there exists $X > 0$ with $abs(x_n) < X$ for all $n$,
    and for every $epsilon > 0$ there exists $N_1$ with $abs(x_n - a) < epsilon$ for $n > N_1$;
    likewise there exists $N_2$ with $abs(y_n - b) < epsilon$ for $n > N_2$.
    Taking $N = max(N_1, N_2)$, for $n > N$ we have
    $
      abs(alpha x_n + beta y_n - (alpha a + beta b)) & <= abs(alpha) abs(x_n - a) + abs(beta) abs(y_n - b) \
                                                     & < (abs(alpha) + abs(beta)) epsilon,
    $
    and
    $
      abs(x_n y_n - a b) = abs(x_n (y_n - b) + b (x_n - a)) < (X + abs(b)) epsilon,
    $
    so items 1 and 2 hold.
    For item 3, by the corollary of the order-preservation property there exists $N_0$
    with $abs(y_n) > abs(b) / 2$ for $n > N_0$; taking $N = max(N_0, N_1, N_2)$, for $n > N$ we have
    $
      abs(x_n / y_n - a / b)
      = abs(b (x_n - a) - a (y_n - b)) / abs(y_n b)
      < (2 (abs(a) + abs(b))) / abs(b)^2 epsilon.
    $
    For item 4, it suffices to note
    $abs(sqrt(x_n) - sqrt(a)) <= sqrt(abs(x_n - a)) < sqrt(epsilon)$.
]

=== Cauchy's First Limit Theorem and the Fitting Method // 柯西第一极限定理与拟合法

#proposition(name: "Cauchy's First Limit Theorem")[
  Let $lim_(n -> oo) x_n = l$. Then
  $
    lim_(n -> oo) (x_1 + x_2 + dots + x_n) / n = l.
  $
] <prop:cauchy-proposition>

#note[
  + In the proposition, $l$ can also be $+oo$ or $-oo$.
  + Let $lim_(n -> oo) x_n = l$. Then
    $
      lim_(n -> oo) (x_1 + x_2 + dots + x_n) / n
      = lim_(n -> oo) root(n, x_1 x_2 dots x_n)
      = lim_(n -> oo) n / (1 / x_1 + 1 / x_2 + dots + 1 / x_n)
      = l.
    $
]

This can be proved directly by #link(<thm:stolz-cesaro>)[the Stolz theorem];
on top of that, it can also be proved by the *fitting method*.

#proof[
  First suppose that $l$ is finite. The fitting method fits the limit $l$ into the same average form: write
  $ l = frac(l + l + dots + l, n) quad (n "terms"), $
  so that
  $ abs((x_1 + x_2 + dots + x_n) / n - l) = frac(abs((x_1 - l) + (x_2 - l) + dots + (x_n - l)), n). $
  Let $epsilon > 0$. Since $lim_(n -> oo) x_n = l$, there exists $N in bb(N)^+$ such that $abs(x_n - l) < epsilon$ for all $n > N$; in particular, the sequence $(x_n - l)$ is bounded, so there exists $M > 0$ such that $abs(x_k - l) <= M$ for all $k in bb(N)^+$. Now divide the sum into two units at the index $N$: for $n > N$,
  $
    abs((x_1 + x_2 + dots + x_n) / n - l) <= frac(abs(x_1 - l) + dots + abs(x_N - l), n) + frac((n - N) epsilon, n) <= frac(N M, n) + epsilon.
  $
  Hence $limsup_(n -> oo) abs((x_1 + x_2 + dots + x_n) / n - l) <= epsilon$. Since $epsilon > 0$ is arbitrary, the limit is $0$, i.e.,
  $ lim_(n -> oo) (x_1 + x_2 + dots + x_n) / n = l. $

  For $l = +oo$: for any $M > 0$ there exists $N in bb(N)^+$ such that $x_n > 2 M$ for all $n > N$. Let $C = abs(x_1) + dots + abs(x_N)$. For $n > N$,
  $ (x_1 + x_2 + dots + x_n) / n >= frac((n - N) dot 2 M - C, n) = 2 M - frac(2 M N + C, n), $
  hence $liminf_(n -> oo) (x_1 + x_2 + dots + x_n) / n >= 2 M$; since $M > 0$ is arbitrary, the limit is $+ oo$. The case $l = -oo$ is analogous.
]

#note[
  To prove $lim_(n -> oo) x_n = A$, the key is to show that $abs(x_n - A)$ can be arbitrarily small.
  For this purpose, it is generally recommended to simplify the expression of $x_n$ as much as possible.
  However, in some cases, $A$ can also be transformed into a form similar to $x_n$.

  This method is called the *fitting method*.
  The core idea behind the method of fitting is to appropriately divide into units of $1$ for analysis.
]

== Indeterminate Form // 未定式

=== Infinitely Large Quantities and Infinitesimal Quantities // 无穷大量与无穷小量

#definition(name: "Infinitesimal Quantity")[
  A sequence converging to $0$ is called an *infinitesimal quantity*.
] <def:infinitesimal-quantity>

#definition(name: "Infinite Quantity")[
  A sequence ${x_n}$ is called an *infinite quantity* if for any given $G > 0$,
  there exists $N in bb(N)^+$ such that $abs(x_n) > G$ for all $n > N$,
  written $lim_(n -> oo) x_n = oo$.

  If an infinite quantity ${x_n}$ is positive (negative) from some term on,
  it is called a positive (negative) infinite quantity, written $lim_(n -> oo) x_n = plus.minus oo$;
  they are collectively called infinite quantities of fixed sign.
] <def:infinite-quantity>

#theorem(name: "Arithmetic of Infinite and Infinitesimal Quantities")[
  + Let $x_n != 0$. Then ${x_n}$ is an infinite quantity
    if and only if ${1 / x_n}$ is an infinitesimal quantity.
  + Let ${x_n}$ be an infinite quantity and $lim_(n -> oo) y_n = b != 0$.
    Then both ${x_n y_n}$ and ${x_n / y_n}$ are infinite quantities.
  + Let ${x_n}$ be an infinite quantity and $abs(y_n) >= delta > 0$ for all $n >= N_0$.
    Then ${x_n y_n}$ is an infinite quantity.
] <thm:infinite-infinitesimal-quantity>

#proof[
  + ($=>$) Let ${x_n}$ be an infinite quantity. For every $epsilon > 0$, take $G = 1 / epsilon > 0$;
    there exists $N$ with $abs(x_n) > G = 1 / epsilon$ for $n > N$, hence $abs(1 / x_n) < epsilon$.
    ($<=$) Let ${1 / x_n}$ be an infinitesimal quantity. For every $G > 0$, take $epsilon = 1 / G > 0$;
    there exists $N$ with $abs(1 / x_n) < 1 / G = epsilon$ for $n > N$, hence $abs(x_n) > G$,
    i.e., ${x_n}$ is an infinite quantity.
  + The proofs of items 2 and 3 are easy and omitted.
]

=== Indeterminate Forms // 未定式

#definition(name: "Indeterminate Form")[
  Using $+oo$, $-oo$, $oo$ and $0$ to denote positive infinite quantities, negative infinite quantities,
  infinite quantities of indefinite sign, and infinitesimal quantities, respectively,
  the limits of the types $oo plus.minus oo$, $0 dot oo$, $0 / 0$ and $oo / oo$, and so on,
  have indeterminate outcomes; limits of such types are called *indeterminate forms*.
] <def:indeterminate-form>

#theorem(name: "Stolz-Cesàro Theorem")[
  *Type $0 / 0$:* Let ${a_n}$ and ${b_n}$ be two infinitesimal sequences,
  where ${a_n}$ is also strictly monotonically decreasing. If
  $
    lim_(n -> oo) (b_(n + 1) - b_n) / (a_(n + 1) - a_n) = l quad (text("finite or ") plus.minus oo),
  $
  then
  $
    lim_(n -> oo) a_n / b_n = l.
  $

  *Type $text("*") / oo$:* Let ${a_n}$ be a strictly monotonically increasing sequence
  of divergent large quantities. If
  $
    lim_(n -> oo) (b_(n + 1) - b_n) / (a_(n + 1) - a_n) = l quad (text("finite or ") plus.minus oo),
  $
  then
  $
    lim_(n -> oo) a_n / b_n = l.
  $
] <thm:stolz-cesaro>

#note[
  + The inverse proposition of the Stolz theorem does not hold.
  + If $a_1$ is an undefined infinite quantity $oo$, the Stolz theorem does not hold.
]

#theorem(name: "Silverman-Toeplitz Theorem")[
  Let
  $
    mat(y_1; y_2; dots.v; y_n; dots.v)
    = mat(a_(11), 0, dots, 0; a_(21), a_(22), dots, 0; dots.v, dots.v, dots.down, dots.v; a_(n 1), a_(n 2), dots, a_(n n); dots.v, dots.v, , dots.v)
    mat(x_1; x_2; dots.v; x_n; dots.v),
  $
  where the infinite triangular matrix satisfies:
  + $forall j, lim_(n -> oo) a_(n j) = 0$ (every column sequence converges to $0$);
  + $sup_(i in bb(N)) sum_(j = 1)^i abs(a_(i j)) < oo$ (the absolute row sums are bounded).
  And $lim_(n -> oo) x_n = l$. We denote $y_n$ as the weighted sum sequence: $y_n = sum_(j = 1)^n a_(n j) x_j$.
  Then the following results hold:
  + If $l = 0$, then $lim_(n -> oo) y_n = 0$.
  + If $l != 0$ and $lim_(n -> oo) sum_(j = 1)^n a_(i j) = 1$, then $lim_(n -> oo) y_n = l$.
] <thm:silverman-toeplitz>

== Subsequences // 子列

=== Subsequences // 子列

#definition(name: "Subsequence")[
  Let ${x_n}$ be a sequence and let $n_1 < n_2 < dots < n_k < n_(k + 1) < dots$
  be a strictly increasing sequence of positive integers.
  Then $x_(n_1), x_(n_2), dots$ also forms a sequence, called a *subsequence* of ${x_n}$,
  denoted ${x_(n_k)}$. Clearly $n_k >= k$ for $k in bb(N)$.
] <def:subsequence>

#proposition(name: "Properties of Subsequences")[
  + If ${x_n}$ converges to $a$, then every subsequence of ${x_n}$ converges to $a$;
    the contrapositive is often used to prove divergence.
  + If both the odd subsequence and the even subsequence of ${x_n}$ converge to $a$,
    then ${x_n}$ converges to $a$.
  + If ${x_(2 k)}$, ${x_(2 k + 1)}$ and ${x_(3 k)}$ all converge, then ${x_n}$ converges.
] <prop:subsequence-properties>

#proof[
  + From $lim_(n -> oo) x_n = a$, for every $epsilon > 0$ there exists $N$
    with $abs(x_n - a) < epsilon$ for all $n > N$. Take $K = N$;
    for $k > K$ we have $n_k > k > K > N$, hence $abs(x_(n_k) - a) < epsilon$.
  + For every $epsilon_1 > 0$ there exists $N_1$ with $abs(x_(2 n + 1) - a) < epsilon_1$ for $n > N_1$;
    for every $epsilon_2 > 0$ there exists $N_2$ with $abs(x_(2 n) - a) < epsilon_2$ for $n > N_2$.
    Taking $N = max(2 N_1 + 1, 2 N_2)$, for $n > N$ we get
    $abs(x_n - a) < max(epsilon_1, epsilon_2)$, hence ${x_n}$ converges to $a$.
  + Let the limits of the three subsequences be $alpha, beta, gamma$ respectively.
    The subsequence ${x_(6 k - 3)}$ is contained in both ${x_(2 k + 1)}$ and ${x_(3 k)}$, so $alpha = gamma$;
    the subsequence ${x_(6 k)}$ is contained in both ${x_(2 k)}$ and ${x_(3 k)}$, so $beta = gamma$.
    Hence $alpha = beta$, and ${x_n}$ converges to the same limit by item 2.
]

=== Upper Limits and Lower Limits // 上极限与下极限

A limit of a convergent subsequence of ${x_n}$ is called a *limit point* (cluster point) of the sequence.

#definition(name: "Upper and Lower Limits (First Definition)")[
  Let ${x_n}$ be a sequence, and let $E$ be the set of limits of all its convergent subsequences
  in the extended real number system, i.e., $E = {x \| lim_(k -> oo) x_(n_k) = x}$.
  Clearly $E$ is nonempty (and bounded for a bounded sequence), so its supremum and infimum exist;
  write $H = sup E$ and $h = inf E$, called the *limit superior* and the *limit inferior* of ${x_n}$:
  $
    H = limsup_(n -> oo) x_n, quad h = liminf_(n -> oo) x_n.
  $
] <def:limsup-first>

#proposition(name: "Maximality of the Limit Superior and Inferior")[
  With the notation of #link(<def:limsup-first>)[the first definition], $H = max E$ and $h = min E$.
] <prop:limsup-maximal>

#proof[
  It suffices to show $H = sup E in E$; suppose instead $H in.not E$.

  *Step 1.* We first construct a strictly increasing sequence ${xi_k} subset E$ with $lim_(k -> oo) xi_k = H$.
  Since $H in.not E$, for every $epsilon > 0$ there exists $x in E$ with $H - epsilon < x < H$.
  Taking $epsilon_1 = 1$, there is $xi_1 in E$ with $H - 1 < xi_1 < H$.
  Taking $epsilon_2 = min(1 / 2, H - xi_1) > 0$, there is $xi_2 in E$ with $H - epsilon_2 < xi_2 < H$,
  where $xi_1 <= H - epsilon_2 < xi_2$. Iterating with $epsilon_k = min(1 / k, H - xi_(k - 1)) > 0$
  produces a strictly increasing sequence ${xi_k}$ in $E$ with $lim_(k -> oo) xi_k = H$.

  *Step 2.* Since each $xi_k$ is a cluster point of ${x_n}$, there exist indices $n_1 < n_2 < dots$
  with $xi_k - 1 / k < x_(n_k) < xi_k + 1 / k$ for every $k$.
  Letting $k -> oo$ gives $lim_(k -> oo) x_(n_k) = lim_(k -> oo) xi_k = H$, i.e., $H in E$,
  contradicting the assumption.
]

#proposition(name: "Epsilon-Characterization of the Limit Superior")[
  Let ${x_n}$ be a bounded sequence. Then:
  + $H = limsup_(n -> oo) x_n$ if and only if for every $epsilon > 0$:
    (i) there exists $N in bb(N)^+$ with $x_n < H + epsilon$ for all $n > N$;
    (ii) infinitely many terms of ${x_n}$ satisfy $x_n > H - epsilon$.
  + $h = liminf_(n -> oo) x_n$ if and only if for every $epsilon > 0$:
    (i) there exists $N in bb(N)^+$ with $x_n > h - epsilon$ for all $n > N$;
    (ii) infinitely many terms of ${x_n}$ satisfy $x_n < h + epsilon$.
] <prop:limsup-epsilon>

#proof[
  We prove item 1; item 2 is symmetric.
  ($=>$) Since $H$ is the largest cluster point of ${x_n}$, for every $epsilon > 0$
  the interval $[H + epsilon, +oo)$ contains at most finitely many terms of ${x_n}$.
  Let $n_0$ be the largest index among these finitely many terms; taking $N = n_0$
  gives $x_n < H + epsilon$ for all $n > N$, which is (i).
  Since $H$ is a cluster point of ${x_n}$, infinitely many terms lie in the $epsilon$-neighborhood of $H$,
  and these satisfy $x_n > H - epsilon$, which is (ii).

  ($<=$) By (i), $limsup_(n -> oo) x_n <= H + epsilon$ for every $epsilon > 0$,
  hence $limsup_(n -> oo) x_n <= H$.
  By (ii), $limsup_(n -> oo) x_n >= H - epsilon$ for every $epsilon > 0$,
  hence $limsup_(n -> oo) x_n >= H$.
  Therefore $limsup_(n -> oo) x_n = H$.
]

#theorem(name: "Convergence Criterion via Upper and Lower Limits")[
  A bounded sequence ${x_n}$ converges if and only if
  $
    limsup_(n -> oo) x_n = liminf_(n -> oo) x_n.
  $
] <thm:bounded-convergence-limsup>

#definition(name: "Upper and Lower Limits (Second Definition)")[
  Let ${x_n}$ be a bounded sequence and set
  $
    b_n = sup_(k >= n) x_k, quad a_n = inf_(k >= n) x_k.
  $
  Then ${a_n}$ is increasing and bounded above, and ${b_n}$ is decreasing and bounded below,
  so both converge. Define
  $
    H = lim_(n -> oo) b_n = lim_(n -> oo) sup_(k >= n) x_k, quad
    h = lim_(n -> oo) a_n = lim_(n -> oo) inf_(k >= n) x_k.
  $
] <def:limsup-second>

#theorem(name: "Equivalence of the Two Definitions of Upper and Lower Limits")[
  With the notation of #link(<def:limsup-second>)[the second definition],
  $H$ is the largest cluster point of ${x_n}$ and $h$ is the smallest one,
  i.e., the two definitions of #link(<def:limsup-first>)[the upper and lower limits] agree: $H = max E$, $h = min E$.
] <thm:limsup-equivalence>

#proof[
  *Step 1.* Let $xi$ be any cluster point of ${x_n}$ (finite, $+oo$ or $-oo$). We show $h <= xi <= H$.
  Let $lim_(k -> oo) x_(n_k) = xi$. For every $k$ we have $a_(n_k) <= x_(n_k) <= b_(n_k)$;
  letting $k -> oo$ yields $h <= xi <= H$.

  *Step 2.* We construct subsequences with limits $H$ and $h$; consider $H$.
  - If $H$ is finite, take $epsilon_k = 1 / k$ for $k = 1, 2, dots$.
    From $b_1 = sup_(i >= 1) x_i$ choose $n_1$ with $b_1 - 1 < x_(n_1) <= b_1$;
    from $b_(n_1) = sup_(i > n_1) x_i$ choose $n_2 > n_1$ with $b_(n_1) - 1 / 2 < x_(n_2) <= b_(n_1)$, and so on:
    from $b_(n_k) = sup_(i > n_k) x_i$ choose $n_(k + 1) > n_k$ with $b_(n_k) - 1 / (k + 1) < x_(n_(k + 1)) <= b_(n_k)$.
    Letting $k -> oo$ gives $lim_(k -> oo) x_(n_k) = lim_(k -> oo) b_(n_k) = lim_(n -> oo) b_n = H$.
  - If $H = +oo$ (i.e., ${x_n}$ is unbounded above), one can similarly select a subsequence
    diverging to $+oo$; the case $H = -oo$ has been handled by the convergence of ${b_n}$.
  The construction for $h$ is entirely analogous. Hence $H = max E$ and $h = min E$.
]

#theorem(name: "Arithmetic of Upper and Lower Limits")[
  Let ${x_n}$ and ${y_n}$ be two sequences.
  - *Addition:*
    + $limsup_(n -> oo) (x_n + y_n) <= limsup_(n -> oo) x_n + limsup_(n -> oo) y_n$,
      $liminf_(n -> oo) (x_n + y_n) >= liminf_(n -> oo) x_n + liminf_(n -> oo) y_n$.
    + If $lim_(n -> oo) x_n$ exists, then
      $limsup_(n -> oo) (x_n + y_n) = lim_(n -> oo) x_n + limsup_(n -> oo) y_n$,
      $liminf_(n -> oo) (x_n + y_n) = lim_(n -> oo) x_n + liminf_(n -> oo) y_n$.
      (The right-hand sides must not be indeterminate, e.g., $(+oo) + (-oo)$.)
  - *Multiplication:*
    + If $x_n >= 0$ and $y_n >= 0$, then
      $limsup_(n -> oo) (x_n y_n) <= limsup_(n -> oo) x_n dot limsup_(n -> oo) y_n$,
      $liminf_(n -> oo) (x_n y_n) >= liminf_(n -> oo) x_n dot liminf_(n -> oo) y_n$.
    + If $lim_(n -> oo) x_n = x$ with $0 < x < +oo$, then
      $limsup_(n -> oo) (x_n y_n) = lim_(n -> oo) x_n dot limsup_(n -> oo) y_n$,
      $liminf_(n -> oo) (x_n y_n) = lim_(n -> oo) x_n dot liminf_(n -> oo) y_n$.
] <thm:limsup-arithmetic>

== Completeness of the Real Numbers // 实数系的完备性

=== Dedekind Completeness // 戴德金完备性

#definition(name: "Dedekind Cut")[
  Let $bb(A)$ and $bb(B)$ be two nonempty sets of rational numbers such that
  $bb(Q) = bb(A) union bb(B)$ and $a < b$ for all $a in bb(A)$, $b in bb(B)$;
  then $bb(A)$ and $bb(B)$ are said to form a *cut* of $bb(Q)$, denoted $bb(A) | bb(B)$.

  For any cut $bb(A) | bb(B)$ of $bb(Q)$, exactly one of the following four cases holds:
  + $bb(A)$ has a largest element and $bb(B)$ has no smallest;
  + $bb(A)$ has no largest element and $bb(B)$ has a smallest;
  + $bb(A)$ has no largest element and $bb(B)$ has no smallest;
  + $bb(A)$ has a largest element and $bb(B)$ has a smallest.

  Case 4 is impossible. If case 3 occurs, the cut $bb(A) | bb(B)$ is said to define an
  *irrational number* $c$, with $a < c < b$ for all $a in bb(A)$, $b in bb(B)$.

  The set consisting of all rationals together with all irrational numbers defined in case 3
  is called the set of real numbers, denoted $bb(R)$.

  Similarly, two nonempty sets of real numbers $tilde(bb(A))$ and $tilde(bb(B))$
  with $tilde(bb(A)) union tilde(bb(B)) = bb(R)$ and $a < b$ for all $a in tilde(bb(A))$, $b in tilde(bb(B))$
  are said to form a *cut* of $bb(R)$, denoted $tilde(bb(A)) | tilde(bb(B))$.
] <def:dedekind-cut>

#theorem(name: "Dedekind's Theorem")[
  Let $tilde(bb(A)) | tilde(bb(B))$ be a cut of the real number set $bb(R)$.
  Then either $tilde(bb(A))$ has a largest element, or $tilde(bb(B))$ has a smallest element.
] <thm:dedekind>

#proof[
  Let $bb(A)$ and $bb(B)$ be the sets of rational numbers in $tilde(bb(A))$ and $tilde(bb(B))$, respectively;
  they form a cut $bb(A) | bb(B)$ of $bb(Q)$, which falls into one of the cases 1--3
  of #link(<def:dedekind-cut>)[the definition of a Dedekind cut].

  *Case 1.* Let $a_0$ be the largest element of $bb(A)$. Then $a_0$ is also the largest element of $tilde(bb(A))$:
  if some $tilde(a) in tilde(bb(A))$ satisfied $a_0 < tilde(a)$, by the density of the rationals
  there would exist a rational $a$ with $a_0 < a < tilde(a)$, contradicting the maximality of $a_0$ in $bb(A)$.
  Moreover $tilde(bb(B))$ has no smallest element: for any $tilde(b) in tilde(bb(B))$,
  since $a_0 < tilde(b)$ there exists a rational $b$ with $a_0 < b < tilde(b)$,
  and then $b in bb(B) subset tilde(bb(B))$ with $b < tilde(b)$.

  *Case 2.* Symmetric to case 1.

  *Case 3.* Let $c$ be the irrational number determined by the cut, with $a < c < b$
  for all $a in bb(A)$, $b in bb(B)$. Since $c in bb(R) = tilde(bb(A)) union tilde(bb(B))$,
  either $c in tilde(bb(A))$ or $c in tilde(bb(B))$.
  If $c in tilde(bb(A))$, then $c$ must be the largest element of $tilde(bb(A))$:
  otherwise some $tilde(a) in tilde(bb(A))$ with $c < tilde(a)$ would again produce a rational number in $(c, tilde(a))$,
  contradicting the definition of $c$; similarly, $c in tilde(bb(B))$ forces $c$ to be the smallest element of $tilde(bb(B))$.
]

=== Least Upper Bound Property // 确界原理

#definition(name: "Supremum and Infimum")[
  Let $S$ be a set of real numbers. A number $beta$ is called the *supremum* (least upper bound) of $S$,
  written $beta = sup S$, if:
  + $beta$ is an upper bound of $S$: $x <= beta$ for all $x in S$;
  + no number smaller than $beta$ is an upper bound of $S$: $forall epsilon > 0, exists x in S : x > beta - epsilon$.

  The *infimum* (greatest lower bound) $inf S$ is defined similarly.
] <def:sup-inf>

#theorem(name: "Principle of Existence of Suprema")[
  Every nonempty set of real numbers that is bounded above (below) has a supremum (infimum).
] <thm:supremum-existence>

#proof[
  Let $S$ be a nonempty set of real numbers bounded above, and let
  $tilde(bb(B)) = {y \| y >= t" for all "t in S}$ be the set of upper bounds of $S$, with $tilde(bb(A))$ its complement.
  Then $tilde(bb(A)) | tilde(bb(B))$ is a cut of $bb(R)$, so by #link(<thm:dedekind>)[Dedekind's theorem]
  either $tilde(bb(A))$ has a largest element or $tilde(bb(B))$ has a smallest one.

  For any $x in tilde(bb(A))$, $x$ is not an upper bound of $S$, so there exists $t in S$ with $x < t$.
  Then $x^* = (x + t) / 2$ satisfies $x < x^* < t$, and $x^* < t$ shows that $x^*$ is still not an upper bound of $S$,
  i.e., $x^* in tilde(bb(A))$; since $x < x^*$, $x$ is not the largest element of $tilde(bb(A))$.
  Hence $tilde(bb(A))$ has no largest element, so $tilde(bb(B))$ has a smallest element,
  which is precisely the supremum of $S$.
]

#theorem(name: "Archimedean Property")[
  For all $x, y in bb(R)$ with $x > 0$, there exists $n in bb(N)^+$ such that $n x > y$.
] <thm:archimedean>

#proof[
  Suppose not; then $n x <= y$ for all $n in bb(N)^+$, i.e., $y$ is an upper bound of the set
  $A = {n x \| n in bb(N)^+}$. By #link(<thm:supremum-existence>)[the principle of existence of suprema],
  $A$ has a supremum $alpha$. Then $alpha - x$ is not an upper bound of $A$,
  so there exists $m in bb(N)^+$ with $m x > alpha - x$, i.e., $alpha < (m + 1) x$;
  but $(m + 1) x in A$, a contradiction.
]

=== Monotone Convergence Theorem // 单调有界原理

#theorem(name: "Monotone Convergence Theorem")[
  A monotone bounded sequence of real numbers converges.
] <thm:monotone-convergence>

#proof[
  Suppose ${x_n}$ is increasing and bounded above. By #link(<thm:supremum-existence>)[the principle of existence of suprema],
  the set formed by ${x_n}$ has a supremum $beta$ satisfying:
  (1) $x_n <= beta$ for all $n in bb(N)^+$;
  (2) for every $epsilon > 0$ there exists $x_(n_0)$ with $x_(n_0) > beta - epsilon$.
  Taking $N = n_0$, for all $n > N$ we have
  $beta - epsilon < x_(n_0) <= x_n <= beta$, i.e., $abs(x_n - beta) < epsilon$.
  Hence $lim_(n -> oo) x_n = beta$. The decreasing case is symmetric.
]

=== Bolzano-Weierstrass Theorem // 列紧性

#theorem(name: "Bolzano-Weierstrass Theorem")[
  Every bounded sequence of real numbers has a convergent subsequence.
  Equivalently, every bounded infinite set of real numbers has at least one cluster point
  (sequential compactness on a closed interval $[a, b]$).
] <thm:bolzano-weierstrass>

#proof[
  Let ${x_n}$ be bounded, so that $a_1 <= x_n <= b_1$ for all $n = 1, 2, 3, dots$.
  Bisect $[a_1, b_1]$ into $[a_1, (a_1 + b_1) / 2]$ and $[(a_1 + b_1) / 2, b_1]$;
  at least one of them contains infinitely many terms of ${x_n}$; call it $[a_2, b_2]$.
  Repeating this construction yields a nested sequence of closed intervals ${[a_k, b_k]}$,
  each containing infinitely many terms of ${x_n}$. By #link(<thm:nested-interval>)[the nested interval theorem],
  there exists $xi in bb(R)$ with $xi = lim_(k -> oo) a_k = lim_(k -> oo) b_k$.

  Now choose $x_(n_1)$ among the terms lying in $[a_1, b_1]$;
  since $[a_2, b_2]$ contains infinitely many terms, choose one with index $n_2 > n_1$, and so on.
  This produces a subsequence with $a_k <= x_(n_k) <= b_k$ for every $k$,
  and the squeeze theorem gives $lim_(k -> oo) x_(n_k) = xi$.
]

#note[
  If ${x_n}$ is unbounded, then there exists a subsequence ${x_(n_k)}$ with
  $lim_(k -> oo) x_(n_k) = oo$: since ${x_n}$ is unbounded, for every $M > 0$
  there are infinitely many terms with $abs(x_n) > M$;
  picking one for $M = 1, 2, 3, dots$ in turn yields a subsequence diverging to infinity.
]

=== Nested Interval Theorem // 闭区间套定理

#definition(name: "Nested Closed Intervals")[
  A sequence of closed intervals ${[a_n, b_n]}$ is called a *nested sequence of closed intervals* if:
  (1) $[a_(n + 1), b_(n + 1)] subset [a_n, b_n]$ for $n = 1, 2, 3, dots$;
  (2) $lim_(n -> oo) (b_n - a_n) = 0$.
] <def:nested-intervals>

#theorem(name: "Nested Interval Theorem")[
  If ${[a_n, b_n]}$ is a nested sequence of closed intervals, then there exists a unique real number $xi$
  belonging to all of the intervals $[a_n, b_n]$, and
  $
    xi = lim_(n -> oo) a_n = lim_(n -> oo) b_n.
  $
] <thm:nested-interval>

#proof[
  Since $a_1 <= a_2 <= dots <= a_(n - 1) <= a_n <= b_n <= dots <= b_(n - 1) <= b_1$,
  the sequence ${a_n}$ is increasing and bounded above, and ${b_n}$ is decreasing and bounded below,
  so both converge by #link(<thm:monotone-convergence>)[the monotone convergence theorem].
  Let $lim_(n -> oo) a_n = xi$; then
  $
    lim_(n -> oo) b_n = lim_(n -> oo) (b_n - a_n) + lim_(n -> oo) a_n = xi,
  $
  and $a_n <= xi <= b_n$ for all $n$, i.e., $xi$ belongs to every closed interval.
  If some $xi'$ also belonged to every $[a_n, b_n]$, then by the squeeze theorem
  $xi' = lim_(n -> oo) a_n = lim_(n -> oo) b_n = xi$, proving uniqueness.
]

=== Cauchy Completeness // 柯西完备性

#definition(name: "Cauchy Sequence")[
  A sequence ${x_n}$ is called a *Cauchy sequence* if for any $epsilon > 0$,
  there exists a positive integer $N$ such that when $m, n > N$,
  $
    abs(x_n - x_m) < epsilon.
  $
] <def:cauchy-sequence>

#theorem(name: "Cauchy Convergence Criterion for Sequences")[
  A sequence ${x_n}$ converges if and only if it is a Cauchy sequence.
] <thm:cauchy-criterion>

#proof[
  We prove the criterion in $bb(R)$.
  *Necessity.* Let ${x_n}$ converge to $a$. For every $epsilon > 0$ there exists $N in bb(N)$
  such that for $n > N$, $abs(x_n - a) < epsilon$. Hence for $m, n > N$,
  $
    abs(x_m - x_n) <= abs(x_m - a) + abs(x_n - a) < 2 epsilon.
  $
  *Sufficiency.* First, a Cauchy sequence is bounded: taking $epsilon_0 = 1$,
  there exists $N_0$ with $abs(x_n - x_(N_0 + 1)) < 1$ for all $n > N_0$.
  Let $M = max(abs(x_1), abs(x_2), dots, abs(x_(N_0 + 1))) + 1$; then $abs(x_n) < M$ for all $n$.

  By #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem], ${x_n}$ has a convergent subsequence
  ${x_(n_k)}$ with $lim_(k -> oo) x_(n_k) = xi$.
  Furthermore, for every $epsilon > 0$ there exists $N in bb(N)$ such that $abs(x_n - x_m) < epsilon$
  for $m, n > N$; taking $m = n_k$ with $k$ large enough that $n_k > N$ and letting $k -> oo$
  gives $abs(x_n - xi) <= epsilon$. Hence $lim_(n -> oo) x_n = xi$.
]

#caution[
  The proposition "$lim_(n -> oo) a_n = a$ if and only if $lim_(n -> oo) abs(a_(n + p) - a_p) = 0$
  for any natural number $p$" is wrong: the condition must hold *simultaneously* for all $p in bb(N)$,
  whereas the leading $forall epsilon > 0$ in the definition means "for each given ...".
]

#definition(name: "Completeness")[
  A set $E$ is called *complete* if $E$ is a closed set and every point of $E$ is a limit point of $E$,
  i.e., $E = overline(E)$, which is equivalent to: Cauchy sequences in $E$ are exactly the
  convergent sequences in $E$.
] <def:completeness>

=== Heine-Borel Theorem // 有限覆盖定理

#definition(name: "Open Cover")[
  Let $[a, b] subset union.big_(alpha) cal(O)_alpha$, where each $cal(O)_alpha$ is an open set.
  Then ${cal(O)_alpha}$ is called an *open cover* of $[a, b]$.
] <def:open-cover>

#theorem(name: "Heine-Borel Finite Covering Theorem")[
  If ${cal(O)_alpha}$ is an open cover of $[a, b]$, then there exists a finite subcollection
  ${cal(O)_1, cal(O)_2, dots, cal(O)_n}$ of ${cal(O)_alpha}$ that still covers $[a, b]$,
  i.e., $[a, b] subset union.big_(i = 1)^n cal(O)_i$.
  In brief: every open cover of $[a, b]$ admits a finite subcover.
] <thm:heine-borel>

=== Equivalence of the Completeness Theorems // 完备性定理的等价性

#theorem(name: "Equivalence of the Completeness Theorems")[
  The following theorems are mutually equivalent:
  + #link(<thm:dedekind>)[Dedekind's theorem];
  + #link(<thm:supremum-existence>)[the principle of existence of suprema];
  + #link(<thm:monotone-convergence>)[the monotone convergence theorem];
  + #link(<thm:nested-interval>)[the nested interval theorem];
  + #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem];
  + #link(<thm:heine-borel>)[the Heine-Borel finite covering theorem];
  + #link(<thm:cauchy-criterion>)[the Cauchy convergence criterion].
] <thm:completeness-equivalence>

The Cauchy convergence criterion expresses the *completeness* of the real numbers,
while the principle of existence of suprema (Dedekind's theorem) expresses their *continuity*;
the mutual derivability of these theorems shows that
*the continuity of the real numbers is equivalent to their completeness*.

#note[
  The dependency structure is:
  Dedekind's theorem $->$ the principle of existence of suprema $->$ the monotone convergence theorem
  $->$ the nested interval theorem $->$ the Bolzano-Weierstrass theorem $->$ the Cauchy convergence criterion.
  Each theorem can also be used as the starting point to derive the others,
  so any one of them may be taken as the foundation of the real number system.

  Several implications have already been established above:
  suprema $=>$ monotone convergence (its proof), monotone convergence $=>$ nested intervals (its proof),
  nested intervals $=>$ Bolzano-Weierstrass (its proof),
  and Bolzano-Weierstrass $=>$ Cauchy (the sufficiency part of its proof).
  Below we record three more representative derivations.
]

#proposition(name: "Nested Intervals Imply the Existence of Suprema")[
  #link(<thm:nested-interval>)[The nested interval theorem] implies
  #link(<thm:supremum-existence>)[the principle of existence of suprema].
] <prop:nested-implies-suprema>

#proof[
  Let $S$ be a nonempty set of real numbers bounded above, and let $T$ be the set of upper bounds of $S$.
  It suffices to show that $T$ has a smallest element, i.e., that $S$ has a supremum.
  Pick $a_1 in.not T$ and $b_1 in T$; clearly $a_1 < b_1$. Write $m_n = (a_n + b_n) / 2$ and set
  $[a_(n + 1), b_(n + 1)] = [a_n, m_n]$ if $m_n in T$, and $[a_(n + 1), b_(n + 1)] = [m_n, b_n]$ otherwise.
  This produces a nested sequence of closed intervals ${[a_n, b_n]}$
  with $a_n in.not T$ and $b_n in T$ for all $n = 1, 2, 3, dots$.

  By #link(<thm:nested-interval>)[the nested interval theorem], there exists a unique real number $xi$
  belonging to all the intervals, with $xi = lim_(n -> oo) a_n = lim_(n -> oo) b_n$.

  It remains to show that $xi$ is the smallest element of $T$, i.e., the supremum of $S$.
  If $xi in.not T$, i.e., $xi$ is not an upper bound of $S$, then there exists $x in S$ with $xi < x$;
  since $lim_(n -> oo) b_n = xi$, for $n$ large enough we have $b_n < x$, contradicting $b_n in T$. Hence $xi in T$.
  If some $eta in T$ satisfied $eta < xi$, then since $lim_(n -> oo) a_n = xi$,
  for $n$ large enough we have $eta < a_n$; since $a_n in.not T$,
  there exists $y in S$ with $y > a_n > eta$, contradicting $eta in T$.
  Therefore $xi = sup S$.
]

#proposition(name: "Cauchy Criterion Implies the Monotone Convergence Theorem")[
  #link(<thm:cauchy-criterion>)[The Cauchy convergence criterion] implies
  #link(<thm:monotone-convergence>)[the monotone convergence theorem].
] <prop:cauchy-implies-monotone>

#proof[
  Suppose the increasing bounded sequence ${x_n}$ did not converge.
  Then ${x_n}$ is not a Cauchy sequence: there exist $epsilon_0 > 0$ and indices $m > n > N$
  (for every $N$) with $x_m - x_n >= epsilon_0$.
  Set $N_1 = 1$: there exist $m_1 > m_0 >= N_1$ with $x_(m_1) - x_(m_0) >= epsilon_0$.
  Set $N_2 = m_1$: there exist $m_2 > m_1$ with $x_(m_2) - x_(m_1) >= epsilon_0$, and so on:
  setting $N_k = m_(k - 1)$, there exist $m_k > m_(k - 1)$ with $x_(m_k) - x_(m_(k - 1)) >= epsilon_0$.
  Summing up, $x_(m_k) - x_(m_0) >= k epsilon_0 -> +oo$ as $k -> oo$,
  contradicting the boundedness of ${x_n}$.
]

#proposition(name: "Cauchy Criterion Implies the Nested Interval Theorem")[
  #link(<thm:cauchy-criterion>)[The Cauchy convergence criterion] implies
  #link(<thm:nested-interval>)[the nested interval theorem].
] <prop:cauchy-implies-nested>

#proof[
  Let ${[a_n, b_n]}$ be a nested sequence of closed intervals.
  For $m > n$ we have $0 <= a_m - a_n < b_n - a_n -> 0$ as $n -> oo$,
  so ${a_n}$ is a Cauchy sequence and converges to some $xi$; then
  $
    lim_(n -> oo) b_n = lim_(n -> oo) (b_n - a_n) + lim_(n -> oo) a_n = xi.
  $
  Since ${a_n}$ is increasing and ${b_n}$ is decreasing,
  $xi$ is the unique real number belonging to all the intervals $[a_n, b_n]$.
]

== Iterative Sequences // 迭代序列

Iteration is the standard device for solving an equation $phi(x) = x$: start from a guess $x_0$ and compute $x_(n+1) = phi(x_n)$.
Whether the resulting sequence converges, and how fast, is decided by two conditions developed in this section: a *contraction* condition, which forces convergence, and a *monotonicity* condition, which makes the orbit monotone and therefore convergent.

=== Fixed Points and Cobweb Diagrams // 不动点与蛛网图

#definition(name: "Iteration and Fixed Points")[
  Let $phi$ be defined on an interval $I$ with $phi(I) subset I$.
  The sequence
  $
    x_(n+1) = phi(x_n), quad quad n = 0, 1, 2, dots.c,
  $
  is the *iterative sequence* generated by $phi$ from $x_0 in I$, and the set ${x_n}$ is the *orbit* of $x_0$.
  A point $x^* in I$ with $phi(x^*) = x^*$ is a *fixed point* of $phi$.
  A fixed point is *attracting* if the orbits of all nearby starting points converge to it, and *repelling* otherwise.
] <def:fixed-point-iteration>

The geometry of iteration is recorded by the *cobweb diagram*: draw the graph $y = phi(x)$ and the diagonal $y = x$, then move vertically from $(x_n, x_n)$ to $(x_n, x_(n+1))$ on the graph, and horizontally back to $(x_(n+1), x_(n+1))$ on the diagonal.
Repeating this construction gives a staircase when $phi$ is increasing near the fixed point, a spiral when $phi$ is decreasing, and an outward path when $phi$ pushes points away from the fixed point.

#figure(
  image("img/iteration-cobweb.svg", width: 92%),
  caption: [Cobweb diagrams for $x_(n+1) = phi(x_n)$. (a) Monotone convergence for an increasing $phi$. (b) Oscillating convergence for a decreasing $phi$. (c) Divergence when $phi$ pushes points away from the fixed point.],
) <fig:iteration-cobweb>

A diagram is evidence, not a proof: the staircase in panel (a) visibly approaches the intersection of the graph with the diagonal, but convergence still has to be shown.

=== Contraction Mappings // 压缩映射

#theorem(name: "Banach's Contraction Mapping Theorem")[
  Let $I$ be a closed interval and $phi: I -> I$ a *contraction*, i.e.
  $
    abs(phi(x) - phi(y)) <= L abs(x - y), quad quad x, y in I,
  $
  for some constant $L < 1$.
  Then $phi$ has a unique fixed point $x^* in I$, and for every $x_0 in I$ the iterative sequence $x_(n+1) = phi(x_n)$ converges to $x^*$.
] <thm:banach-fixed-point>

#proof[
  For $n >= 1$,
  $
    abs(x_(n+1) - x_n) = abs(phi(x_n) - phi(x_(n-1))) <= L abs(x_n - x_(n-1)) <= dots.c <= L^n abs(x_1 - x_0).
  $
  Hence, for $m > n$,
  $
    abs(x_m - x_n) <= sum_(k=n)^(m-1) abs(x_(k+1) - x_k) <= L^n / (1 - L) abs(x_1 - x_0),
  $
  and the right-hand side tends to $0$, so ${x_n}$ is a Cauchy sequence.
  Its limit $x^*$ lies in $I$ because $I$ is closed.

  Passing to the limit in $x_(n+1) = phi(x_n)$ and using the continuity of $phi$ (a contraction is Lipschitz, hence continuous) gives $x^* = phi(x^*)$.

  If $y^* in I$ is another fixed point, then
  $
    abs(x^* - y^*) = abs(phi(x^*) - phi(y^*)) <= L abs(x^* - y^*),
  $
  and $L < 1$ forces $abs(x^* - y^*) = 0$.
]

#proposition(name: "Convergence Rate of a Contraction")[
  Under the hypotheses of #link(<thm:banach-fixed-point>)[the contraction mapping theorem], for every $n >= 1$,
  $
    abs(x_n - x^*) & <= L^n / (1 - L) abs(x_1 - x_0), \
    abs(x_(n+1) - x^*) & <= L / (1 - L) abs(x_(n+1) - x_n), \
    abs(x_(n+1) - x^*) & <= L abs(x_n - x^*).
  $
  Any such value $L < 1$ is a Lipschitz constant for $phi$, and the smallest one is called the *best Lipschitz constant*.
] <prop:contraction-rate>

#proof[
  The third estimate is the contraction inequality applied to $x_n$ and $x^*$.
  The first follows by letting $m -> oo$ in the Cauchy estimate of #link(<thm:banach-fixed-point>)[the theorem].

  For the second, note that $abs(x_(k+1) - x_k) <= L^(k - n) abs(x_(n+1) - x_n)$ for $k >= n$; letting $m -> oo$ in
  $
    abs(x_m - x_(n+1)) <= sum_(k=n+1)^(m-1) abs(x_(k+1) - x_k)
  $
  gives $abs(x^* - x_(n+1)) <= L/(1 - L) abs(x_(n+1) - x_n)$.
]

#example(name: "Iteration of the Cosine")[
  Show that for every $x_0 in [0, 1]$ the sequence $x_(n+1) = cos x_n$ converges, and identify the limit.
] <ex:iteration-cosine>

#solution[
  Since $cos$ decreases on $[0, 1]$, the interval $[0, 1]$ is mapped into $[cos 1, 1] subset [0, 1]$.
  For $x, y in [0, 1]$, the identity $cos x - cos y = -2 sin((x + y)/2) sin((x - y)/2)$ and the inequality $abs(sin t) <= abs(t)$ give
  $
    abs(cos x - cos y) <= 2 sin(1) dot abs(x - y)/2 = sin(1) abs(x - y),
  $
  because $(x + y)/2 in [0, 1]$ and $sin$ is increasing there.
  Since $sin(1) < 1$, $cos$ is a contraction of $[0, 1]$, and #link(<thm:banach-fixed-point>)[the contraction mapping theorem] yields convergence to the unique fixed point, i.e. to the unique solution of $x = cos x$.
]

=== Monotone Iteration // 单调迭代

#theorem(name: "Monotone Iteration Theorem")[
  Let $I = [a, b]$ be a closed interval and $phi: I -> I$ continuous and increasing.
  Then for every $x_0 in I$ the iterative sequence $x_(n+1) = phi(x_n)$ converges to a fixed point of $phi$.
  If $x_1 >= x_0$ the orbit is increasing, and if $x_1 <= x_0$ it is decreasing.
] <thm:monotone-iteration>

#proof[
  Suppose $x_1 >= x_0$.
  Applying the increasing function $phi$ repeatedly gives
  $
    x_0 <= x_1 <= x_2 <= dots.c,
  $
  and the orbit is bounded because it lies in $I$.
  By #link(<thm:monotone-convergence>)[the monotone convergence theorem] it has a limit $x^* in [a, b]$, and passing to the limit in $x_(n+1) = phi(x_n)$ with the continuity of $phi$ gives $x^* = phi(x^*)$.
  The case $x_1 <= x_0$ is analogous.
]

#example(name: "Iteration of $sqrt(2 + x)$")[
  Show that for $x_0 in [0, 2]$ the sequence $x_(n+1) = sqrt(2 + x_n)$ converges, and find the limit.
] <ex:iteration-sqrt-two>

#solution[
  The map $phi(x) = sqrt(2 + x)$ is increasing and maps $[0, 2]$ into $[sqrt(2), 2] subset [0, 2]$.
  For $0 <= x <= 2$ one has $phi(x) - x >= 0$, since $2 + x >= x^2$; hence the orbit is increasing, and #link(<thm:monotone-iteration>)[the monotone iteration theorem] applies.
  The limit $x^*$ satisfies $x^* = sqrt(2 + x^*)$, i.e. $(x^*)^2 - x^* - 2 = 0$, and $x^* >= 0$ leaves $x^* = 2$.
]

#example(name: "Iteration of $1 + 1/x$")[
  Show that for $x_0 = 1$ the sequence $x_(n+1) = 1 + 1/x_n$ converges, and find the limit.
] <ex:iteration-golden-ratio>

#solution[
  Here $x_1 = 2$ and $x_2 = 3/2$, and the interval $J = [3/2, 2]$ is mapped by $phi(x) = 1 + 1/x$ into $[3/2, 5/3] subset J$.
  For $x, y in J$,
  $
    abs(phi(x) - phi(y)) = abs(x - y) / (x y) <= 4/9 abs(x - y),
  $
  so $phi$ is a contraction of $J$, and #link(<thm:banach-fixed-point>)[the contraction mapping theorem] gives convergence.
  The limit satisfies $x^* = 1 + 1/x^*$, i.e. $(x^*)^2 - x^* - 1 = 0$, and $x^* > 0$ leaves $x^* = (1 + sqrt(5))/2$.
]

#example(name: "Babylonian Square Root Iteration")[
  Let $A > 0$ and $x_0 > sqrt(A)$.
  Show that $x_(n+1) = (x_n + A/x_n)/2$ decreases to $sqrt(A)$, and that
  $
    x_(n+1) - sqrt(A) <= (x_n - sqrt(A))^2 / (2 sqrt(A)).
  $
] <ex:babylonian-sqrt>

#solution[
  The arithmetic-geometric mean inequality gives $x_(n+1) >= sqrt(A)$, with equality only for $x_n = sqrt(A)$.
  On $[sqrt(A), +oo)$ the map $phi(x) = (x + A/x)/2$ is increasing, because for $y >= x >= sqrt(A)$,
  $
    phi(y) - phi(x) = (y - x)/2 (1 - A/(x y)) >= 0,
  $
  and $phi(x) <= x$ there.
  Hence the orbit decreases to a limit $x^* >= sqrt(A)$, and passing to the limit gives $x^* = (x^* + A/x^*)/2$, i.e. $x^* = sqrt(A)$.
  Finally,
  $
    x_(n+1) - sqrt(A) = (x_n - sqrt(A))^2 / (2 x_n) <= (x_n - sqrt(A))^2 / (2 sqrt(A)).
  $
]

#caution(title: "Iteration may fail to converge")[
  The map $phi(x) = 2x$ has the fixed point $0$, but $x_(n+1) = 2x_n$ diverges for every $x_0 != 0$; the map $phi(x) = 1 - x$ has period $2$, since $x_(n+1) = 1 - x_n$ alternates between $x_0$ and $1 - x_0$.
  Neither map is a contraction ($L = 2$ and $L = 1$ respectively), so #link(<thm:banach-fixed-point>)[the contraction mapping theorem] does not apply.
]

#note[
  When $phi$ is differentiable, the contraction condition can be tested with the derivative: if $abs(phi'(x^*)) < 1$ at a fixed point, then $phi$ is a contraction of some neighborhood of $x^*$ and the iteration converges locally, while $abs(phi'(x^*)) > 1$ makes nearby orbits move away.
  Both statements follow from #link(<thm:lagrange-mvt>)[Lagrange's mean value theorem] in *Differential Mean Value Theorems*.
]

// B3: ch03 Limits and Continuity of Functions（函数的极限与连续性）
= Limits and Continuity of Functions // 函数的极限与连续性

== Limits of Functions // 函数的极限

=== Definition of Limit // 极限的定义

#definition(name: "Limit of a Function")[
  Let $f$ be defined on a deleted neighborhood $accent(U, circle)(x_0, rho) subset D_f$ of $x_0$,
  where $rho > 0$. If there exists a real number $A$ such that for every $epsilon > 0$
  there exists $delta > 0$ with
  $
    abs(f(x) - A) < epsilon quad quad "whenever" quad quad 0 < abs(x - x_0) < delta,
  $
  then $A$ is called the *limit* of $f$ at $x_0$, written $lim_(x -> x_0) f(x) = A$.
  If no such $A$ exists, the limit of $f$ at $x_0$ is said not to exist.
] <def:limit-of-function>

#note[
  The condition is $0 < abs(x - x_0) < delta$ rather than $0 <= abs(x - x_0) < delta$
  because $f$ need not be defined at $x_0$ itself.
]

#definition(name: "One-Sided Limits")[
  Let $f$ be defined on $(x_0 - rho, x_0)$ with $rho > 0$. If there exists $B in bb(R)$
  such that for every $epsilon > 0$ there exists $delta > 0$ with $abs(f(x) - B) < epsilon$
  whenever $-delta < x - x_0 < 0$, then $B$ is called the *left limit* of $f$ at $x_0$,
  written $lim_(x -> x_0^-) f(x) = f(x_0^-) = B$.
  The *right limit* $f(x_0^+)$ is defined analogously.
] <def:one-sided-limit>

#note[
  Uniqueness, order preservation and the arithmetic rules remain valid for one-sided limits.
  Clearly, $lim_(x -> x_0) f(x)$ exists if and only if both one-sided limits
  $f(x_0^-)$ and $f(x_0^+)$ exist and are equal.
]

#definition(name: "Extended Limits")[
  The definition of a limit extends to four kinds of behavior of the function value
  and six kinds of behavior of the independent variable. Each notion of limit is obtained
  by choosing one row from each of the two tables below, with the quantifier structure
  "for every $epsilon > 0$ (respectively $G > 0$), there exists $delta > 0$
  (respectively $X > 0$), such that for all $x$ satisfying the left condition,
  the right condition holds."

  #tex-table(
    ([As $x -> dots$], [The condition on $x$]),
    ([$x -> x_0$], [$0 < abs(x - x_0) < delta$]),
    ([$x -> x_0^+$], [$0 < x - x_0 < delta$]),
    ([$x -> x_0^-$], [$-delta < x - x_0 < 0$]),
    ([$x -> oo$], [$abs(x) > X$]),
    ([$x -> +oo$], [$x > X$]),
    ([$x -> -oo$], [$x < -X$]),
  )

  #tex-table(
    ([As $f(x) -> dots$], [The condition on $f(x)$]),
    ([a finite $A$], [$abs(f(x) - A) < epsilon$]),
    ([$oo$], [$abs(f(x)) > G$]),
    ([$+oo$], [$f(x) > G$]),
    ([$-oo$], [$f(x) < -G$]),
  )
] <def:extended-limit>

#proposition(name: "Properties of Function Limits")[
  Let $lim_(x -> x_0) f(x) = A$.
  + *Uniqueness:* if also $lim_(x -> x_0) f(x) = B$, then $A = B$.
  + *Order preservation:* if $lim_(x -> x_0) g(x) = B$ with $A > B$, then there exists
    $delta > 0$ such that $f(x) > g(x)$ whenever $0 < abs(x - x_0) < delta$. In particular:
    - if $A != 0$, then there exists $delta > 0$ with $abs(f(x)) > abs(A) / 2$
      whenever $0 < abs(x - x_0) < delta$;
    - if $lim_(x -> x_0) g(x) = B$ and $g(x) <= f(x)$ for all $x$ with $0 < abs(x - x_0) < r$,
      then $B <= A$.
  + *Local boundedness:* there exists $delta > 0$ such that $f$ is bounded on
    $accent(U, circle)(x_0, delta)$.
  + *Squeeze:* if $g(x) <= f(x) <= h(x)$ for all $x$ with $0 < abs(x - x_0) < r$ and
    $lim_(x -> x_0) g(x) = lim_(x -> x_0) h(x) = A$, then $lim_(x -> x_0) f(x) = A$.
  + *Arithmetic operations:* if $lim_(x -> x_0) g(x) = B$, then
    $lim_(x -> x_0) (alpha f(x) + beta g(x)) = alpha A + beta B$ for constants $alpha, beta$,
    $lim_(x -> x_0) (f(x) g(x)) = A B$, and $lim_(x -> x_0) f(x) / g(x) = A / B$ for $B != 0$.
] <prop:limit-of-function-properties>

#proof[
  The proofs follow the pattern of #link(<prop:convergent-sequence-properties>)[those for sequences];
  we only indicate the arguments for the first two items.
  + For every $epsilon > 0$ there exist $delta_1, delta_2 > 0$ with $abs(f(x) - A) < epsilon / 2$
    for $0 < abs(x - x_0) < delta_1$ and $abs(f(x) - B) < epsilon / 2$
    for $0 < abs(x - x_0) < delta_2$. Taking $delta = min(delta_1, delta_2)$, the triangle
    inequality gives $abs(A - B) < epsilon$ for all admissible $x$; since $epsilon$ is arbitrary,
    $A = B$.
  + Take $epsilon = (A - B) / 2 > 0$; then $f(x) > (A + B) / 2 > g(x)$ in some deleted
    neighborhood of $x_0$.
    - Since $abs(abs(f(x)) - abs(A)) <= abs(f(x) - A)$, we have $lim_(x -> x_0) abs(f(x)) = abs(A)$;
      applying order preservation to the constant $abs(A) / 2$ yields the claim.
    - Suppose $B > A$. By order preservation there exists $delta > 0$ with $g(x) > f(x)$
      whenever $0 < abs(x - x_0) < delta$. Taking $eta = min(delta, r)$, on the punctured
      neighborhood of radius $eta$ we get both $g(x) <= f(x)$ and $g(x) > f(x)$, a contradiction.
]

#example(name: "Limit of a Composite Function")[
  Let $lim_(x -> a) f(x) = A$ with $a >= 0$. Show that $lim_(x -> sqrt(a)) f(x^2) = A$.
] <ex:limit-composition-square>

#proof[
  For every $epsilon > 0$ there exists $delta_1 > 0$ such that $abs(f(x) - A) < epsilon$
  whenever $0 < abs(x - a) < delta_1$. Take $delta = min(1, delta_1 / (1 + 2 sqrt(a)))$.
  When $0 < abs(x - sqrt(a)) < delta$ we have $0 < abs(x + sqrt(a)) < 1 + 2 sqrt(a)$, hence
  $
    0 < abs(x^2 - a) = abs(x - sqrt(a)) abs(x + sqrt(a)) < delta_1,
  $
  and therefore $abs(f(x^2) - A) < epsilon$.
]

#example(name: "Comparison of Growth Rates")[
  As $x -> +oo$,
  $
    x^x >> floor(x)! >> a^x >> x^alpha >> ln^k x quad quad quad (a > 1, alpha > 0, k > 0),
  $
  that is, the quotient of each pair of adjacent quantities tends to $0$ in the indicated order.
] <ex:growth-comparison>

#proof[
  + $lim_(x -> +oo) floor(x)! / x^x = 0$: let $n = floor(x)$. At least $floor(n / 2)$ of the
    factors $1, 2, dots, n$ do not exceed $x / 2$, while every factor is at most $x$, so
    $
      n! <= (x / 2)^(floor(n / 2)) dot x^(n - floor(n / 2)),
    $
    hence $n! / x^n <= 2^(-floor(n / 2)) -> 0$ as $x -> +oo$.
  + $lim_(x -> +oo) a^x / floor(x)! = 0$: keeping only the factors larger than $n / 2$ gives
    $n! >= (n / 2)^(n / 2)$ for $n >= 2$, hence with $n = floor(x)$,
    $
      a^x / n! <= a^(x + 1) (2 / n)^(n / 2) <= a (a^4 dot 4 / x)^(x / 4),
    $
    which is at most $a (1 / 2)^(x / 4) -> 0$ once $x >= 8 a^4$.
  + $lim_(x -> +oo) x^alpha / a^x = 0$: for $n = floor(x)$ we have
    $0 < x^alpha / a^x <= (n + 1)^alpha / a^n = a t_(n + 1)$ where $t_n = n^alpha / a^n$.
    The quotient $t_(n + 1) / t_n = (1 + 1 / n)^alpha / a$ decreases to $1 / a < 1$,
    so $t_(n + 1) < t_n$ for all sufficiently large $n$; being eventually decreasing and bounded
    below, ${t_n}$ converges, and passing to the limit in
    $t_(n + 1) = t_n dot (1 + 1 / n)^alpha / a$ yields $l = l / a$, i.e., $l = 0$.
    Hence $x^alpha / a^x -> 0$.
  + $lim_(x -> +oo) (ln^k x) / x^alpha = 0$: substituting $t = ln x$, the quotient becomes
    $t^k / e^(alpha t) = t^k / (e^alpha)^t -> 0$ by the previous item applied with $a = e^alpha > 1$.
]

#example(name: "Two Important Limits")[
  $
    lim_(x -> oo) (1 + 1 / x)^x = e quad quad "and" quad quad lim_(x -> 0) (sin x) / x = 1.
  $
] <ex:two-important-limits>

#proof[
  + First let $x -> +oo$. For $x >= 1$, writing $n = floor(x)$,
    $
      (1 + 1 / (n + 1))^n < (1 + 1 / x)^x < (1 + 1 / n)^(n + 1).
    $
    As $x -> +oo$ we have $n -> oo$, and both bounds tend to $e$
    (recall $lim_(n -> oo) (1 + 1 / n)^n = e$), so the squeeze for function limits gives
    $lim_(x -> +oo) (1 + 1 / x)^x = e$.
    For $x -> -oo$, substitute $y = -x$:
    $
      lim_(x -> -oo) (1 + 1 / x)^x
      = lim_(y -> +oo) (1 - 1 / y)^(-y)
      = lim_(y -> +oo) (1 + 1 / (y - 1))^(y - 1) (1 + 1 / (y - 1))
      = e.
    $
  + Since $(sin x) / x$ is an even function, it suffices to consider $x -> 0^+$.
    For $0 < x < pi / 2$, comparing the areas of the triangle $O A B$, the circular sector
    and the triangle spanned by the tangent line in the unit circle gives
    $sin x < x < tan x$; dividing by $sin x > 0$ yields $cos x < (sin x) / x < 1$.
    Since $0 < 1 - cos x = 2 sin^2(x / 2) <= x^2 / 2 -> 0$, we have $cos x -> 1$ as $x -> 0^+$,
    and the squeeze gives $lim_(x -> 0^+) (sin x) / x = 1$.
]

#example(name: "Viète's Formula")[
  Compute $lim_(n -> oo) product_(k = 1)^n cos(x / 2^k)$ and deduce Viète's formula
  $
    2 / pi
    = sqrt(1 / 2) sqrt(1 / 2 + 1 / 2 sqrt(1 / 2))
    sqrt(1 / 2 + 1 / 2 sqrt(1 / 2 + 1 / 2 sqrt(1 / 2))) dots.h.c
  $
] <ex:viete-formula>

#proof[
  Multiplying and dividing by $sin(x / 2^n)$ and iterating the double-angle formula,
  $
    product_(k = 1)^n cos(x / 2^k)
    = (cos(x / 2) cos(x / 2^2) dots cos(x / 2^n) sin(x / 2^n)) / sin(x / 2^n)
    = (sin x) / (2^n sin(x / 2^n)).
  $
  Since $lim_(t -> 0) (sin t) / t = 1$, with $t = x / 2^n -> 0$ we obtain
  $lim_(n -> oo) 2^n sin(x / 2^n) = x$, hence the product tends to $(sin x) / x$.
  Taking $x = pi / 2$, the limit equals $2 / pi$.
  On the other hand, iterating $cos theta = sqrt(1 / 2 + 1 / 2 cos 2 theta)$ with $x = pi / 2$ gives
  $cos(x / 2) = sqrt(1 / 2)$,
  $cos(x / 4) = sqrt(1 / 2 + 1 / 2 sqrt(1 / 2))$, and so on, so the infinite product collapses
  to Viète's formula.
]

=== Limits of Functions and Sequences // 函数极限与数列极限

#theorem(name: "Heine's Theorem")[
  Let $f$ be a function defined on a deleted neighborhood $accent(U, circle)(x_0)$ of $x_0$.
  The following two statements are equivalent:
  + $lim_(x -> x_0) f(x) = A$.
  + For any sequence ${x_n} subset accent(U, circle)(x_0)$ with $lim_(n -> oo) x_n = x_0$,
    the sequence ${f(x_n)}$ satisfies $lim_(n -> oo) f(x_n) = A$.
] <thm:heine-theorem>

#proof[
  + ($=>$) Since $lim_(x -> x_0) f(x) = A$, for every $epsilon > 0$ there exists $delta > 0$
    such that $abs(f(x) - A) < epsilon$ whenever $0 < abs(x - x_0) < delta$.
    Since $lim_(n -> oo) x_n = x_0$ with $x_n != x_0$, for this $delta$ there exists $N$
    such that $0 < abs(x_n - x_0) < delta$ for all $n > N$.
    Hence $abs(f(x_n) - A) < epsilon$ for $n > N$, i.e., $lim_(n -> oo) f(x_n) = A$.
  + ($<=$) Suppose $f$ does not tend to $A$ at $x_0$: there exist $epsilon_0 > 0$ and,
    for every $delta > 0$, some $x$ with $0 < abs(x - x_0) < delta$ but $abs(f(x) - A) >= epsilon_0$.
    Taking $delta_k = 1 / k$, we obtain inductively points $x_k$ with
    $0 < abs(x_k - x_0) < 1 / k$ and $abs(f(x_k) - A) >= epsilon_0$.
    Then $x_n != x_0$, $lim_(n -> oo) x_n = x_0$, yet ${f(x_n)}$ cannot converge to $A$,
    contradicting the hypothesis.
]

#theorem(name: "Weak Form of Heine's Theorem")[
  $lim_(x -> x_0) f(x)$ exists if and only if for any sequence
  ${x_n} subset accent(U, circle)(x_0)$ with $lim_(n -> oo) x_n = x_0$,
  the sequence ${f(x_n)}$ converges.
] <thm:weak-heine-theorem>

#note[
  The weak Heine theorem does not require the sequences ${f(x_n)}$
  to converge to the same number.
]

#proof[
  By #link(<thm:heine-theorem>)[Heine's theorem] it suffices to show the necessity.
  Suppose, to the contrary, that there exist two sequences ${x_n'}$ and ${x_n''}$ in
  $accent(U, circle)(x_0)$ with $x_n' != x_0$, $x_n'' != x_0$,
  $lim_(n -> oo) x_n' = lim_(n -> oo) x_n'' = x_0$, but
  $lim_(n -> oo) f(x_n') != lim_(n -> oo) f(x_n'')$ (one of them may fail to converge).
  Interleave them into ${x_n}$ by $x_(2n - 1) = x_n'$ and $x_(2n) = x_n''$.
  Then $x_n != x_0$ and $lim_(n -> oo) x_n = x_0$, but ${f(x_n)}$ has two subsequences
  with different limits, hence diverges -- a contradiction.
]

#theorem(name: "Cauchy Convergence Criterion for Functions")[
  The limit $lim_(x -> +oo) f(x)$ exists and is finite if and only if
  for every $epsilon > 0$ there exists $X > 0$ such that
  $abs(f(x') - f(x'')) < epsilon$ for all $x', x'' > X$.
] <thm:cauchy-criterion-function>

#proof[
  + ($=>$) Let $lim_(x -> +oo) f(x) = A$. For every $epsilon > 0$ there exists $X > 0$
    with $abs(f(x') - A) < epsilon / 2$ and $abs(f(x'') - A) < epsilon / 2$ for all $x', x'' > X$;
    hence $abs(f(x') - f(x'')) <= abs(f(x') - A) + abs(f(x'') - A) < epsilon$.
  + ($<=$) For every $epsilon > 0$ choose $X > 0$ as in the criterion.
    Pick any sequence ${x_n}$ with $x_n -> +oo$; then there exists $N$ such that
    $x_n, x_m > X$, hence $abs(f(x_n) - f(x_m)) < epsilon$, for all $m, n > N$.
    Thus ${f(x_n)}$ is a Cauchy sequence and converges by
    #link(<thm:cauchy-criterion>)[the Cauchy convergence criterion for sequences].
    If ${y_n}$ is another sequence with $y_n -> +oo$, the interleaved sequence
    $x_1, y_1, x_2, y_2, dots$ also tends to $+oo$, so ${f(x_n)}$ and ${f(y_n)}$
    must have the same limit. By #link(<thm:heine-theorem>)[Heine's theorem],
    $lim_(x -> +oo) f(x)$ exists and is finite.
]

#note[
  Heine's theorem and the Cauchy convergence criterion take different forms for different
  extended limits, but the content is always the same.
]

== Continuous Functions // 连续函数

=== Continuity at a Point // 一点连续

#definition(name: "Continuity at a Point")[
  Let $f$ be defined in a neighborhood $U(x_0)$ of $x_0$. If
  $lim_(x -> x_0) f(x) = f(x_0)$, i.e.,
  $
    forall epsilon > 0, exists delta > 0, forall x (abs(x - x_0) < delta) : abs(f(x) - f(x_0)) < epsilon,
  $
  then $f$ is said to be *continuous at* $x_0$, and $x_0$ is called a *continuity point*
  of $f$.

  Equivalently, writing $Delta x = x - x_0$ and
  $Delta y = f(x_0 + Delta x) - f(x_0)$, continuity at $x_0$ means $lim_(Delta x -> 0) Delta y = 0$.
] <def:continuity-at-point>

#caution[
  Unlike the limit, continuity at $x_0$ presupposes that $f$ is defined at $x_0$
  (indeed in a whole neighborhood of $x_0$).
]

#note[
  Continuity realizes the interchange of the limit and the function symbol:
  $lim_(x -> x_0) f(x) = f(lim_(x -> x_0) x) = f(x_0)$.
  In essence, continuity at $x_0$ says that the *limit value equals the function value*.
]

#definition(name: "Oscillation")[
  For $delta > 0$, the *oscillation* of $f$ on the neighborhood $U(a, delta)$ is
  $
    omega_(f)(a, delta) = sup_(x in U(a, delta)) f(x) - inf_(x in U(a, delta)) f(x),
  $
  and $omega_(f)(a) = lim_(delta -> 0^+) omega_(f)(a, delta)$ is called
  the *oscillation of $f$ at the point $a$*.
] <def:oscillation>

#proposition(name: "Oscillation Criterion for Continuity")[
  The function $f$ is continuous at $a$ if and only if $omega_(f)(a) = 0$.
] <prop:oscillation-continuity>

#proof[
  If $f$ is continuous at $a$, then for every $epsilon > 0$ there exists $delta > 0$ with
  $abs(f(x) - f(a)) < epsilon$ on $U(a, delta)$, hence
  $f(a) - epsilon < f(x) < f(a) + epsilon$ and $omega_(f)(a, delta) <= 2 epsilon$;
  letting $delta -> 0^+$ and then $epsilon -> 0^+$ gives $omega_(f)(a) = 0$.
  Conversely, if $omega_(f)(a) = 0$, then for every $epsilon > 0$ there exists $delta > 0$
  with $omega_(f)(a, delta) < epsilon$; for $x in U(a, delta)$,
  $f(x) - f(a) <= sup f - inf f < epsilon$, i.e., $abs(f(x) - f(a)) < epsilon$,
  so $f$ is continuous at $a$.
]

=== Continuity on an Interval // 区间上的连续性

#definition(name: "Continuity on an Interval")[
  + $f$ is *continuous on the open interval* $(a, b)$ if it is continuous at every point
    of $(a, b)$.
  + $f$ is *left-continuous* (*right-continuous*) at $x_0$ if
    $lim_(x -> x_0^-) f(x) = f(x_0)$ (respectively $lim_(x -> x_0^+) f(x) = f(x_0)$).
  + $f$ is *continuous on the closed interval* $[a, b]$ if it is continuous on $(a, b)$,
    right-continuous at the left endpoint $a$, and left-continuous at the right endpoint $b$.
  + $f$ is *continuous on an interval* $I$ if it is continuous at every point of $I$,
    with one-sided continuity required at endpoints contained in $I$; equivalently, for every
    $x_0 in I$ and $epsilon > 0$ there exists $delta > 0$ such that
    $abs(f(x) - f(x_0)) < epsilon$ for all $x in I$ with $abs(x - x_0) < delta$.
] <def:continuity-on-interval>

#note[
  $f$ is continuous at $x_0$ if and only if it is both left- and right-continuous there.
  However, the existence of both one-sided limits does not imply the existence of the limit:
  continuity compares each one-sided limit with the function value,
  which already forces the two one-sided limits to agree.
]

=== Discontinuity Points // 间断点

#definition(name: "Discontinuity Points")[
  If $f$ is not continuous at $x_0$, then $f$ is said to be *discontinuous* at $x_0$,
  and $x_0$ is called a *discontinuity point* of $f$. Discontinuity points are divided
  into three classes:
  + *First kind:* both one-sided limits $f(x_0^-)$ and $f(x_0^+)$ exist but are unequal.
    Such a point is also called a *jump point*, and the difference $f(x_0^+) - f(x_0^-)$
    is called the *jump* of $f$ at $x_0$.
  + *Second kind:* at least one of the one-sided limits does not exist.
  + *Third kind:* both one-sided limits exist and are equal, but are different from
    $f(x_0)$, or $f$ is not defined at $x_0$. Such a point is called a *removable* discontinuity.
] <def:discontinuity-point>

#note[
  A third-kind discontinuity can be turned into a continuity point by redefining the function
  value there; such points are therefore also called *removable*.

  For example, $x_0 = 0$ is a first-kind discontinuity of $f(x) = "sgn"(x)$ with jump $2$,
  while $f(x) = x sin(1 / x)$, undefined at $0$, has both one-sided limits equal to $0$,
  so $0$ is a removable discontinuity.

  Many textbooks group the first and third kinds together as discontinuities of the first kind
  (both one-sided limits exist) and call the second kind discontinuities of the second kind.
]

#example(name: "The Riemann Function")[
  Define
  $
    R(x) = cases(
      1 / p quad & x = q / p quad (p, q "coprime integers with" p > 0, q != 0),
      1 quad & x = 0,
      0 quad & x "irrational".
    )
  $
  Show that $lim_(x -> x_0) R(x) = 0$ at every point $x_0$; in other words,
  every irrational point is a continuity point of $R$, and every rational point
  is a third-kind discontinuity.
] <ex:riemann-function>

#proof[
  Since $R$ is periodic with period $1$, it suffices to work on $[0, 1]$.
  For each positive integer $k$ there are only finitely many rationals in $[0, 1]$
  whose denominator does not exceed $k$.
  Let $x_0 in [0, 1]$ and $epsilon > 0$ be given; set $k = floor(1 / epsilon)$ and let
  $r_1, r_2, dots, r_n$ be the rationals in $[0, 1]$ with denominator at most $k$.
  Take $delta = min_(1 <= i <= n, r_i != x_0) abs(r_i - x_0)$, which is positive.
  For $x in [0, 1]$ with $0 < abs(x - x_0) < delta$: if $x$ is irrational then $R(x) = 0$;
  if $x = q / p$ is rational, its denominator satisfies $p > k$, hence
  $R(x) = 1 / p <= 1 / (k + 1) < epsilon$.
  In both cases $abs(R(x) - 0) < epsilon$, so $lim_(x -> x_0) R(x) = 0$.
]

#example(name: "Discontinuities of Monotone Functions")[
  The discontinuities of a monotone function on an interval $(a, b)$ are all of the first kind,
  and there are at most countably many of them.
] <ex:monotone-discontinuities>

#proof[
  Assume $f$ is increasing; since $f$ is defined everywhere, it suffices to show that
  both one-sided limits exist at every point.
  Let $x_0 in (a, b)$. The set ${f(x) | x in (a, x_0)}$ is bounded above, so it has a supremum
  $alpha = sup_(x in (a, x_0)) f(x)$, and $f(x) <= alpha$ for all $x < x_0$.
  By the definition of the supremum, for every $epsilon > 0$ there exists
  $x' in (a, x_0)$ with $f(x') > alpha - epsilon$. Taking $delta = x_0 - x' > 0$,
  for $-delta < x - x_0 < 0$ we have $x' < x < x_0$, hence
  $
    -epsilon < f(x') - alpha <= f(x) - alpha <= 0.
  $
  This proves $lim_(x -> x_0^-) f(x) = alpha$; similarly
  $lim_(x -> x_0^+) f(x) = beta$ with $beta = inf_(x in (x_0, b)) f(x)$, and
  $f(x_0^-) <= f(x_0) <= f(x_0^+)$. This is the *one-sided limit theorem for monotone functions*.

  Now suppose $f$ has infinitely many discontinuities.
  If $x_0$ is a discontinuity, then $f(x_0^-) < f(x_0^+)$, and the open interval
  $(f(x_0^-), f(x_0^+))$ is called the *jump interval* of $x_0$.
  We claim that the jump intervals of distinct discontinuities are pairwise disjoint.
  Let $x_1 > x_0$ be another discontinuity and pick $x, x'$ with $x_0 < x < x' < x_1$;
  monotonicity gives $f(x) <= f(x')$.
  Fixing $x'$ and letting $x -> x_0^+$, the one-sided limit theorem and the comparison
  of limits give $f(x_0^+) <= f(x')$; then letting $x' -> x_1^-$ gives
  $f(x_0^+) <= f(x_1^-)$.
  Therefore
  $
    f(x_0^-) <= f(x_0^+) <= f(x_1^-) <= f(x_1^+),
  $
  so $(f(x_0^-), f(x_0^+)) and (f(x_1^-), f(x_1^+))$ are disjoint.
  Each jump interval contains a rational number, and disjoint intervals contain distinct
  rationals; since $bb(Q)$ is countable, the set of discontinuities is at most countable.
]

#example(name: "Continuity of a Piecewise Limit")[
  Study the continuity of $f(x) = lim_(n -> oo) (x^n - 1) / (x^n + 1)$.
] <ex:limit-piecewise>

#solution[
  For $abs(x) < 1$, $x^n -> 0$, so $f(x) = -1$; for $abs(x) > 1$, $x^n -> oo$, so $f(x) = 1$;
  $f(1) = 0$; and the limit diverges at $x = -1$, where $f$ is undefined. Hence
  $
    f(x) = cases(
      -1 quad & abs(x) < 1,
      0 quad & x = 1,
      1 quad & abs(x) > 1.
    )
  $
  On $(-oo, -1)$, $(-1, 1)$ and $(1, +oo)$ the function is constant, hence continuous.
  At $x = 1$ the one-sided limits are $-1$ and $1$, and at $x = -1$ they are $1$ and $-1$;
  both points are first-kind (jump) discontinuities.
]

=== Arithmetic of Continuous Functions // 连续函数的四则运算

#theorem(name: "Arithmetic of Continuous Functions")[
  Let $lim_(x -> x_0) f(x) = f(x_0)$ and $lim_(x -> x_0) g(x) = g(x_0)$. Then:
  + $lim_(x -> x_0) (alpha f(x) + beta g(x)) = alpha f(x_0) + beta g(x_0)$
    for constants $alpha, beta$;
  + $lim_(x -> x_0) f(x) g(x) = f(x_0) g(x_0)$;
  + $lim_(x -> x_0) f(x) / g(x) = f(x_0) / g(x_0)$ for $g(x_0) != 0$.
] <thm:arithmetic-continuous>

This is an immediate consequence of the arithmetic of function limits
(#link(<prop:limit-of-function-properties>)[item 5]).

=== Inverse, Composite and Elementary Functions // 反函数、复合函数与初等函数

#theorem(name: "Existence of Inverse Functions")[
  If $y = f(x)$, $x in D_f$, is strictly increasing (strictly decreasing), then it admits
  an inverse function $x = f^(-1)(y)$, $y in R_f$, which is also strictly increasing
  (strictly decreasing).
] <thm:inverse-function-existence>

#proof[
  Assume $y = f(x)$ is strictly increasing. For $x', x'' in D_f$ with $y' = f(x')$ and
  $y'' = f(x'')$, monotonicity gives $x' < x'' ==> y' < y''$, so distinct points have
  distinct images; this guarantees the uniqueness of the preimage, hence the inverse
  $x = f^(-1)(y)$, $y in R_f$, exists. For $y' < y''$ the preimages satisfy $x' < x''$
  (otherwise $x' >= x''$ would force $y' >= y''$), so $f^(-1)$ is strictly increasing.
]

#theorem(name: "Continuity of Inverse Functions")[
  If $y = f(x)$ is continuous and strictly increasing on the closed interval $[a, b]$ with
  $f(a) = alpha$ and $f(b) = beta$, then its inverse $x = f^(-1)(y)$ is continuous and
  strictly increasing on $[alpha, beta]$.
] <thm:inverse-function-continuity>

#proof[
  *Step 1: the range is $f([a, b]) = [alpha, beta]$.*
  Monotonicity gives $f([a, b]) subset [alpha, beta]$. Conversely, let $gamma in (alpha, beta)$
  and set $S = {x | x in (a, b), f(x) < gamma}$. By continuity of $f$ at $a$, the set $S$
  is nonempty, and it is bounded above by $b$; hence $xi_0 = sup S$ exists and lies in $(a, b)$.
  Since $f$ is strictly increasing, $f(x) < gamma$ for $x < xi_0$ and $f(x) > gamma$ for
  $x > xi_0$. By the one-sided limit theorem for monotone functions
  (#link(<ex:monotone-discontinuities>)[the first part of the example on monotone functions]),
  $f(xi_0^-) <= gamma <= f(xi_0^+)$, and continuity of $f$ at $xi_0$ yields
  $f(xi_0) = f(xi_0^-) = f(xi_0^+) = gamma$.
  Hence $gamma in f([a, b])$, and together with $f(a) = alpha$, $f(b) = beta$ we conclude
  $f([a, b]) = [alpha, beta]$. By #link(<thm:inverse-function-existence>)[the existence theorem],
  $f^(-1)$ exists and is strictly increasing on $[alpha, beta]$.

  *Step 2: continuity of $f^(-1)$ on $(alpha, beta)$.*
  Let $y_0 in (alpha, beta)$ and $f^(-1)(y_0) = x_0 in (a, b)$. For every $epsilon > 0$
  (taken small enough that $[x_0 - epsilon, x_0 + epsilon] subset (a, b)$), set
  $y_1 = f(x_0 - epsilon)$ and $y_2 = f(x_0 + epsilon)$, and take
  $delta = min(y_0 - y_1, y_2 - y_0) > 0$.
  Whenever $abs(y - y_0) < delta$, strict monotonicity gives
  $x_0 - epsilon < f^(-1)(y) < x_0 + epsilon$, i.e., $abs(f^(-1)(y) - f^(-1)(y_0)) < epsilon$.
  At the endpoints it suffices to prove right-continuity at $alpha$ and left-continuity
  at $beta$, which is analogous.
]

#theorem(name: "Continuity of Composite Functions")[
  If $u = g(x)$ is continuous at $x_0$ with $g(x_0) = u_0$, and $y = f(u)$ is continuous
  at $u_0$, then the composite $y = f(g(x))$ is continuous at $x_0$.
] <thm:composite-continuity>

#proof[
  For every $epsilon > 0$ there exists $eta > 0$ such that $abs(f(u) - f(u_0)) < epsilon$
  whenever $abs(u - u_0) < eta$. For this $eta > 0$, since $lim_(x -> x_0) g(x) = g(x_0) = u_0$,
  there exists $delta > 0$ such that $abs(g(x) - u_0) < eta$ whenever $abs(x - x_0) < delta$.
  Therefore $abs(f(g(x)) - f(g(x_0))) < epsilon$ whenever $abs(x - x_0) < delta$.
]

#example(name: "Continuity of the Exponential Function")[
  The exponential function $f(x) = a^x$ with $a > 0$, $a != 1$ is continuous on $(-oo, +oo)$.
] <ex:exponential-continuous>

#proof[
  Fix $x_0 in (-oo, +oo)$. Since $a^x - a^(x_0) = a^(x_0) (a^(x - x_0) - 1)$,
  it suffices to prove $lim_(t -> 0) a^t = 1$.
  + As $t -> 0^+$: if $a > 1$, then for $t in (0, 1)$,
    $
      1 < a^t <= a^(1 / floor(1 / t)),
    $
    and since $lim_(n -> oo) root(n, a) = 1$, the squeeze gives $lim_(t -> 0^+) a^t = 1$.
    If $0 < a < 1$, then by the arithmetic of limits,
    $lim_(t -> 0^+) a^t = 1 / (lim_(t -> 0^+) (1 / a)^t) = 1$.
  + As $t -> 0^-$: substitute $u = -t$ to get
    $lim_(t -> 0^-) a^t = lim_(u -> 0^+) 1 / a^u = 1$.

  Combining the two one-sided limits gives $lim_(t -> 0) a^t = 1$, hence $f$ is continuous
  at every $x_0$.
]

#example(name: "Continuity of Power Functions")[
  For every real $alpha$, the power function $f(x) = x^alpha$ is continuous on $(0, +oo)$.
] <ex:power-continuous>

#proof[
  Since $f(x) = x^alpha = e^(alpha ln x)$ for $x in (0, +oo)$, the claim follows from
  the continuity of $e^x$ and $ln x$ together with
  #link(<thm:composite-continuity>)[the continuity of composite functions].
  (The continuity of $ln x$ on $(0, +oo)$ follows from
  #link(<thm:inverse-function-continuity>)[the inverse function continuity theorem]
  applied to $e^x$.)
]

#theorem(name: "Continuity of Elementary Functions")[
  Every elementary function is continuous on its defining intervals.
] <thm:elementary-continuous>

#note[
  Trigonometric and exponential functions are continuous by their definitions and
  #link(<ex:exponential-continuous>)[the example above]; inverse trigonometric and
  logarithmic functions are continuous by
  #link(<thm:inverse-function-continuity>)[the inverse function continuity theorem];
  power functions are continuous by #link(<ex:power-continuous>)[composition];
  and the arithmetic operations preserve continuity by
  #link(<thm:arithmetic-continuous>)[the arithmetic theorem].
]

#caution[
  The restriction to defining *intervals* excludes degenerate domains consisting of isolated
  points: for example, $f(x) = sqrt(x) + sqrt(-x)$ has domain ${0}$, where the notion of
  continuity at $0$ is not applicable, since $f$ is not defined in any neighborhood of $0$.
]

=== Topological Characterization and Density Arguments // 拓扑刻画与稠密性论证

#example(name: "Continuity via Inverse Images of Open Sets")[
  Let $f$ be defined on the real axis $X = bb(R)$. Then $f$ is continuous on $bb(R)$
  if and only if the inverse image of every open set is open, i.e., for every open set $O$
  in the $y$-axis, the set $f^(-1)(O) = {x | f(x) in O}$ is open in $bb(R)$.
] <ex:continuous-open-preimage>

#proof[
  + ($=>$) It suffices to show that for every $x_0 in f^(-1)(O)$ there exists $delta > 0$
    with $(x_0 - delta, x_0 + delta) subset f^(-1)(O)$.
    Since $x_0 in f^(-1)(O)$, we have $y_0 = f(x_0) in O$; as $O$ is open, there exists
    $epsilon > 0$ with $(y_0 - epsilon, y_0 + epsilon) subset O$.
    By continuity of $f$ at $x_0$ there exists $delta > 0$ such that
    $f((x_0 - delta, x_0 + delta)) subset (y_0 - epsilon, y_0 + epsilon) subset O$.
    Hence $(x_0 - delta, x_0 + delta) subset f^(-1)(O)$, so $f^(-1)(O)$ is open.
  + ($<=$) Fix $x_0 in bb(R)$, $y_0 = f(x_0)$, and let $epsilon > 0$.
    By hypothesis, $f^(-1)((y_0 - epsilon, y_0 + epsilon))$ is open and contains $x_0$;
    hence there exists $delta > 0$ with
    $(x_0 - delta, x_0 + delta) subset f^(-1)((y_0 - epsilon, y_0 + epsilon))$, i.e.,
    $
      f((x_0 - delta, x_0 + delta)) subset (f(x_0) - epsilon, f(x_0) + epsilon),
    $
    which is precisely the continuity of $f$ at $x_0$.
]

#note[
  This example builds a bridge between analysis and topology:
  continuity is characterized purely by the behavior of inverse images of open sets,
  with no reference to $epsilon$-$delta$ quantifiers.
]

#example(name: "Functions Agreeing on a Dense Set")[
  If $f$ and $g$ are continuous on $(-oo, +oo)$ and $f(x) = g(x)$ at every rational point,
  then $f(x) equiv g(x)$ on $bb(R)$.
] <ex:continuous-agree-dense>

#proof[
  It suffices to show $f(x) = g(x)$ at every irrational point $x$.
  Choose a sequence of rationals ${r_n}$ converging to $x$, for instance the decimal
  truncations
  $
    r_n = (floor(10^n x)) / 10^n = (10^n x - theta_(x, n)) / 10^n, quad quad 0 <= theta_(x, n) < 1,
  $
  which satisfy $r_n -> x$. Since $f(r_n) = g(r_n)$ for all $n$, continuity gives
  $
    f(x) = lim_(n -> oo) f(r_n) = lim_(n -> oo) g(r_n) = g(x).
  $
]

#example(name: "Existence of the Minimal Positive Period")[
  A nonconstant continuous periodic function on $bb(R)$ has a minimal positive period.
] <ex:minimal-period>

#proof[
  + The set of positive periods of $f$ is bounded below by $0$, so by the completeness of
    $bb(R)$ its infimum $T_0 = inf {T > 0 | T "is a period"}$ exists with $T_0 >= 0$.
  + $T_0$ is a period: by the definition of the infimum there exist positive periods $T_n$
    with $T_n -> T_0$. For every $x in bb(R)$, continuity gives
    $
      f(x + T_0) = f(x + lim_(n -> oo) T_n) = lim_(n -> oo) f(x + T_n) = f(x),
    $
    so $T_0$ is a period of $f$.
  + $T_0 > 0$: suppose $T_0 = 0$; then $T_n -> 0$, so the integer multiples of the periods
    of $f$ are dense in $bb(R)$. For any $x in bb(R)$ there exists a sequence of such
    multiples ${x_n}$ with $x_n -> x$, and each $x_n$ is an integer multiple of a period,
    so $f(x_n) = f(0)$. Hence
    $
      f(x) = f(lim_(n -> oo) x_n) = lim_(n -> oo) f(x_n) = f(0),
    $
    i.e., $f(x) equiv f(0)$, contradicting that $f$ is nonconstant. Therefore $T_0 > 0$.
]

== Infinitesimal and Infinite Quantities // 无穷大量与无穷小量

=== Infinitesimal Quantities and Their Comparison // 无穷小量及其比较

#definition(name: "Infinitesimal Function")[
  If $lim_(x -> x_0) f(x) = 0$, then $f$ is called an *infinitesimal quantity* as $x -> x_0$,
  denoted $f(x) = o(1) quad (x -> x_0)$.
] <def:infinitesimal-function>

#note[
  An infinitesimal quantity is a variable tending to $0$; the point $x -> x_0$
  may be replaced by any of the other five approaches in #link(<def:extended-limit>)[the table]
  (including $x -> oo$).
]

#definition(name: "Comparison of Infinitesimals")[
  Let $u(x)$ and $v(x)$ be two infinitesimal quantities as $x -> x_0$; compare the limit
  of $u(x) / v(x)$:
  + If $lim_(x -> x_0) u(x) / v(x) = 0$, then $u(x)$ tends to $0$ faster than $v(x)$;
    $u$ is said to be an *infinitesimal of higher order* than $v$, or $v$ one of
    *lower order* than $u$, written
    $
      u(x) = o(v(x)) quad quad (x -> x_0).
    $
  + If there exists $A > 0$ such that $abs(u(x) / v(x)) <= A$ in some deleted neighborhood
    of $x_0$, then $u(x) / v(x)$ is said to be a *bounded quantity*, written
    $
    u(x) = O(v(x)) quad (x -> x_0).
    $ If moreover there exists $a > 0$ with
    $a <= abs(u(x) / v(x)) <= A$ in some deleted neighborhood, then $u$ and $v$ are said to be
    *infinitesimals of the same order*. Clearly, if $lim_(x -> x_0) u(x) / v(x) = c != 0$,
    then $u$ and $v$ are of the same order.
  + If $lim_(x -> x_0) u(x) / v(x) = 1$, then $u$ and $v$ are said to be
    *equivalent infinitesimals*, written
    $
      u(x) tilde.op v(x) quad quad (x -> x_0),
    $
    which can also be written as $u(x) = v(x) + o(v(x)) quad (x -> x_0)$.
] <def:comparison-infinitesimals>

#caution[
  Strictly speaking, $u(x) = o(v(x))$ means $u(x) in o(v(x))$, where $o(v(x))$ is the
  *set* of functions that are infinitesimals of higher order than $v(x)$;
  therefore the reversed writing $o(v(x)) = u(x)$ is meaningless.
]

#proposition(name: "Rules for the $o$ Notation")[
  As $x -> 0$, for $m > 0$ and $n > 0$ the following rules hold:
  + *Absorption under addition:* $o(x^m) plus.minus o(x^n) = o(x^(min(m, n)))$;
  + *Accumulation under multiplication:*
    $x^m o(x^n) = o(x^(m + n))$ and $o(x^m) o(x^n) = o(x^(m + n))$;
  + *Invariance under constants:* $k o(x^n) = o(x^n)$ and
    $o(k x^n) = o(x^n)$ for $k != 0$ (where $k$ may be replaced by any bounded function);
  + *Composition:* $o(x + o(x)) = o(x)$ and $o(o(x)) = o(x)$.
] <prop:o-operations>

#note(title: "Common Equivalent Infinitesimals")[
  As $x -> 0$:
  $
    sin x tilde.op x, quad tan x tilde.op x, quad arcsin x tilde.op x, quad
    arctan x tilde.op x, quad 1 - cos x tilde.op 1 / 2 x^2, \
    tan x - x tilde.op 1 / 3 x^3, quad x - sin x tilde.op 1 / 6 x^3, quad
    tan x - sin x tilde.op 1 / 2 x^3, quad arcsin x - x tilde.op 1 / 6 x^3, quad
    x - arctan x tilde.op 1 / 3 x^3, \
    e^x - 1 tilde.op x, quad a^x - 1 tilde.op x ln a, quad ln(1 + x) tilde.op x, quad
    log_a (1 + x) tilde.op x / (ln a), quad (1 + x)^alpha - 1 tilde.op alpha x, \
    x - ln(1 + x) tilde.op 1 / 2 x^2, quad ln(x + sqrt(1 + x^2)) tilde.op x.
  $
  Here $x$ may be replaced throughout by any function tending to $0$.
]

=== Infinite Quantities and Their Comparison // 无穷大量及其比较

#definition(name: "Infinite Function")[
  If $lim_(x -> x_0) f(x) = oo$ (or $plus.minus oo$), then $f$ is called an
  *infinite quantity* as $x -> x_0$.
] <def:infinite-function>

#definition(name: "Comparison of Infinite Quantities")[
  Let $u(x)$ and $v(x)$ be two infinite quantities as $x -> x_0$; compare the limit
  of $u(x) / v(x)$:
  + If $lim_(x -> x_0) u(x) / v(x) = oo$, then $u(x)$ tends to infinity faster than $v(x)$;
    $u$ is said to be an *infinite quantity of higher order* than $v$, or $v$ one of
    *lower order* than $u$.
  + If there exists $A > 0$ such that $abs(u(x) / v(x)) <= A$ in some deleted neighborhood
    of $x_0$, then $u(x) / v(x)$ is a *bounded quantity*, written
    $u(x) = O(v(x)) quad (x -> x_0)$. If moreover there exists $a > 0$ with
    $a <= abs(u(x) / v(x)) <= A$ in some deleted neighborhood, then $u$ and $v$ are said to be
    *infinite quantities of the same order*. Clearly, if $lim_(x -> x_0) u(x) / v(x) = c != 0$,
    then $u$ and $v$ are of the same order.
  + If $lim_(x -> x_0) u(x) / v(x) = 1$, then $u$ and $v$ are said to be
    *equivalent infinite quantities*, written $u(x) tilde.op v(x) quad (x -> x_0)$.
] <def:comparison-infinite>

=== The Equivalence Replacement Principle // 等价量替换原理

#theorem(name: "Equivalence Replacement Principle")[
  + *Product replacement:* let $alpha(x)$, $beta(x)$, $beta'(x)$ be defined in a deleted
    neighborhood of $x_0$ with $beta(x) tilde.op beta'(x) quad (x -> x_0)$. Then:
    - if $lim_(x -> x_0) alpha(x) beta(x) = A$, then $lim_(x -> x_0) alpha(x) beta'(x) = A$;
    - if $lim_(x -> x_0) alpha(x) / beta(x) = A$, then $lim_(x -> x_0) alpha(x) / beta'(x) = A$.
  + *Sum and difference replacement:* let $alpha$, $alpha'$, $beta$, $beta'$ be defined in a
    deleted neighborhood of $x_0$ with $alpha tilde.op alpha'$, $beta tilde.op beta'$
    $(x -> x_0)$ and $lim_(x -> x_0) alpha'(x) / beta'(x) = c$ with $c != 1$. If
    $lim_(x -> x_0) (alpha(x) - beta(x)) = A$, then
    $lim_(x -> x_0) (alpha'(x) - beta'(x)) = A$.
] <thm:equivalence-replacement>

#proof[
  For the product replacement,
  $lim_(x -> x_0) alpha beta' = lim (alpha beta) dot (beta' / beta) = A dot 1 = A$ and
  $lim_(x -> x_0) alpha / beta' = lim alpha / beta dot beta / beta' = A dot 1 = A$
  by the arithmetic of limits.

  For the sum and difference replacement, the hypotheses give
  $lim_(x -> x_0) alpha / beta = lim (alpha / alpha') dot (alpha' / beta') dot (beta' / beta) = 1 dot c dot 1 = c$.
  Since $alpha' - beta' = beta' (alpha' / beta' - 1)$ and $alpha - beta = beta (alpha / beta - 1)$,
  we have
  $
    (alpha' - beta') / (alpha - beta)
    = beta' / beta dot (alpha' / beta' - 1) / (alpha / beta - 1)
    -> 1 dot (c - 1) / (c - 1)
    = 1,
  $
  where $c != 1$ guarantees that the denominator does not vanish in the limit. Hence
  $alpha' - beta' tilde.op alpha - beta$, and
  $lim (alpha' - beta') = lim (alpha' - beta') / (alpha - beta) dot (alpha - beta) = 1 dot A = A$.
]

#caution(title: "Precautions for Equivalence Replacement")[
  + The quantities being replaced must be infinitesimal quantities
    (tending to $0$ in the limit at hand).
  + *The replacement must be applied to the whole expression, not to a part of it.*
    When computing $lim f(x) plus.minus g(x)$, if both limits exist they may be computed
    separately and added; but if one of them fails to exist, the replacement
    must be applied to the whole expression at once.
]

#note[
  Equivalence replacement is essentially the approximation of the limit by the first term
  of the Taylor expansion: every problem solvable by equivalent replacement is solvable
  by Taylor's formula, but not conversely. Products and quotients are always safe, because
  the first Taylor term (the equivalent infinitesimal) survives the multiplication;
  sums and differences may cancel the first terms, in which case higher-order terms are
  needed and the replacement fails. This is exactly what the sum and difference replacement
  covers: if $lim alpha / beta = c != 1$ (the first Taylor terms do not coincide), then
  $alpha - beta tilde.op alpha' - beta'$; if $c != -1$ (the first terms are not opposite),
  then $alpha + beta tilde.op alpha' + beta'$.
]

#note[
  Letting $pi(x)$ denote the number of primes not exceeding $x$, the prime number theorem
  states that
  $
    pi(x) tilde.op x / (ln x) quad quad (x -> +oo).
  $
]

== Continuous Functions on Closed Intervals // 闭区间上的连续函数

=== Concerning Theorems // 相关定理

Throughout this section, $f in C[a, b]$ denotes a function continuous on $[a, b]$
in the notation introduced in the Notations section.

#theorem(name: "Boundedness Theorem")[
  If $f in C[a, b]$, then $f$ is bounded on $[a, b]$.
] <thm:boundedness-closed>

#proof[
  *First proof (bisection and nested intervals).*
  Suppose $f$ is unbounded on $[a, b]$. Bisect $[a, b]$; at least one of the two halves
  is a closed interval on which $f$ is unbounded -- select one such half and iterate.
  This produces a sequence of nested closed intervals $[a_n, b_n]$ with
  $b_n - a_n = (b - a) / 2^n -> 0$, on each of which $f$ is unbounded.
  By #link(<thm:nested-interval>)[the nested interval theorem], there exists a unique
  $xi$ belonging to all the $[a_n, b_n]$, with
  $lim_(n -> oo) a_n = lim_(n -> oo) b_n = xi$.
  Since $f$ is continuous at $xi$, there exist $delta > 0$ and $M > 0$ with
  $abs(f(x)) <= M$ for all $x in U(xi, delta) inter [a, b]$.
  For all sufficiently large $n$ we have $[a_n, b_n] subset U(xi, delta) inter [a, b]$,
  so $f$ is bounded on these $[a_n, b_n]$ -- a contradiction.

  *Second proof (via the Bolzano-Weierstrass theorem).*
  Suppose $f in C[a, b]$ is unbounded. Then for every $G > 0$ there exists
  $x in [a, b]$ with $abs(f(x)) > G$; taking $G_n = n$ produces a sequence ${x_n}$
  with $abs(f(x_n)) > n$, i.e., $f(x_n) -> oo$.
  By #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem], some subsequence
  ${x_(n_(k))}$ converges: $lim_(k -> oo) x_(n_(k)) = xi in [a, b]$.
  By continuity, $lim_(k -> oo) f(x_(n_(k))) = f(xi)$, which contradicts
  $abs(f(x_(n_(k)))) > n_k -> oo$.
]

#theorem(name: "Extreme Value Theorem")[
  If $f in C[a, b]$, then $f$ attains its maximum and minimum values on $[a, b]$: there exist
  $xi, eta in [a, b]$ such that $f(xi) <= f(x) <= f(eta)$ for all $x in [a, b]$.
] <thm:extreme-value>

#proof[
  By #link(<thm:boundedness-closed>)[the boundedness theorem], the range
  $R_f = {f(x) | x in [a, b]}$ is bounded, so $alpha = inf R_f$ and $beta = sup R_f$ exist.
  It suffices to show that some $xi in [a, b]$ satisfies $f(xi) = alpha$; the case of $beta$
  is analogous.
  For every $x in [a, b]$ we have $f(x) >= alpha$, and for every $epsilon > 0$ there exists
  $x in [a, b]$ with $f(x) < alpha + epsilon$. Taking $epsilon_n = 1 / n$ produces a sequence
  ${x_n} subset [a, b]$ with $alpha <= f(x_n) < alpha + 1 / n$.
  By #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem], some subsequence
  ${x_(n_(k))}$ converges to some $xi in [a, b]$. By continuity of $f$ at $xi$ and the squeeze,
  $
    f(xi) = lim_(k -> oo) f(x_(n_(k))) = f(lim_(k -> oo) x_(n_(k))) = alpha.
  $
]

#theorem(name: "Bolzano's Zero-Point Theorem")[
  If $f in C[a, b]$ and $f(a) f(b) < 0$, then there exists $xi in (a, b)$
  with $f(xi) = 0$.
] <thm:zero-point-existence>

#proof[
  *First proof (supremum of the negative set).*
  Assume $f(a) < 0 < f(b)$ and set $V = {x | f(x) < 0, x in [a, b]}$, which is nonempty
  and bounded above; let $xi = sup V$. We show $xi in (a, b)$ and $f(xi) = 0$.
  By continuity and the sign of $f$ at the endpoints, there exist $delta_1, delta_2 > 0$
  with $f(x) < 0$ for all $x in [a, a + delta_1]$ and $f(x) > 0$ for all
  $x in [b - delta_2, b]$. Hence $a + delta_1 <= xi <= b - delta_2$, so $xi in (a, b)$.
  Take $x_n in V$ with $x_n -> xi$; since $f(x_n) < 0$, continuity gives
  $f(xi) = lim_(n -> oo) f(x_n) <= 0$.
  If $f(xi) < 0$, then by continuity there exists $delta > 0$ with $f(x) < 0$ on $U(xi, delta)$,
  contradicting $xi = sup V$. Hence $f(xi) = 0$.

  *Second proof (bisection).*
  Set $a_1 = a$, $b_1 = b$. Whenever $f((a_k + b_k) / 2) = 0$ we are done; otherwise, if
  $f((a_k + b_k) / 2) < 0$ set $a_(k + 1) = (a_k + b_k) / 2$, $b_(k + 1) = b_k$, while if
  $f((a_k + b_k) / 2) > 0$ set $a_(k + 1) = a_k$, $b_(k + 1) = (a_k + b_k) / 2$.
  If the process never hits a zero, it produces a nested sequence $[a_n, b_n]$ with
  $f(a_n) < 0 < f(b_n)$. By #link(<thm:nested-interval>)[the nested interval theorem],
  there exists $xi$ with $xi = lim_(n -> oo) a_n = lim_(n -> oo) b_n$, and by continuity,
  $
    f(xi) = lim_(n -> oo) f(a_n) <= 0, quad quad f(xi) = lim_(n -> oo) f(b_n) >= 0,
  $
  hence $f(xi) = 0$.
]

#theorem(name: "Intermediate Value Theorem")[
  If $f in C[a, b]$, then $f$ attains every value between its minimum
  $m = min_(x in [a, b]) f(x)$ and its maximum $M = max_(x in [a, b]) f(x)$.
] <thm:intermediate-value>

#proof[
  By #link(<thm:extreme-value>)[the extreme value theorem], there exist $xi, eta in [a, b]$
  with $f(xi) = m$ and $f(eta) = M$; assume $xi < eta$ (the case $xi > eta$ is symmetric,
  and $xi = eta$ means $f$ is constant). Let $C$ be any value with $m < C < M$ and set
  $phi(x) = f(x) - C$, which is continuous on $[a, b]$ with $phi(xi) < 0 < phi(eta)$.
  By #link(<thm:zero-point-existence>)[Bolzano's zero-point theorem], there exists
  $zeta in (xi, eta)$ with $phi(zeta) = 0$, i.e., $f(zeta) = C$.
]

#example(name: "Fixed Points of Continuous Self-Maps")[
  If $f in C[a, b]$ and $f([a, b]) subset [a, b]$, then there exists $xi in [a, b]$
  with $f(xi) = xi$; such a point is called a *fixed point* of $f$.
] <ex:fixed-point-interval>

#proof[
  We show that $g(x) = f(x) - x$ has a zero. Since $f([a, b]) subset [a, b]$, we have
  $g(a) = f(a) - a >= 0$ and $g(b) = f(b) - b <= 0$.
  If $g(a) = 0$ or $g(b) = 0$ we are done; otherwise $g(a) > 0 > g(b)$ and the claim follows
  from #link(<thm:zero-point-existence>)[Bolzano's zero-point theorem].
]

#note[
  Compare with #link(<thm:banach-fixed-point>)[the Banach fixed-point theorem]:
  there, contractivity was used to *construct* the fixed point by iteration, while here
  mere continuity already guarantees existence.
]

=== Uniform Continuity and Lipschitz Continuity // 一致连续与 Lipschitz 连续

#definition(name: "Uniform Continuity")[
  Let $f$ be defined on an interval $I$. If for every $epsilon > 0$ there exists
  $delta > 0$ such that
  $
    abs(f(x') - f(x'')) < epsilon quad quad "whenever" quad quad x', x'' in I, abs(x' - x'') < delta,
  $
  then $f$ is said to be *uniformly continuous* on $I$.
] <def:uniform-continuity>

#note[
  In ordinary continuity the $delta$ depends on both $epsilon$ and the point $x_0$;
  in uniform continuity $delta$ depends only on $epsilon$ and works for all points
  simultaneously. Clearly, uniform continuity on $I$ implies continuity on $I$,
  but the converse fails; geometrically, uniform continuity means that the graph is
  "not steep without bound" over the whole interval. Counterexamples:
  $f(x) = x^2$ is continuous but not uniformly continuous on $bb(R)$, since
  $abs((x + h)^2 - x^2) = abs(2 x h + h^2)$ grows without bound as $x -> oo$
  for fixed $h$; whereas $f(x) = sqrt(x)$ is uniformly continuous on $(0, 1)$
  (extend it continuously to $[0, 1]$ and apply
  #link(<thm:cantor-theorem>)[Heine-Cantor theorem]) yet satisfies no Lipschitz condition,
  since $abs(sqrt(x) - sqrt(y)) / abs(x - y) -> oo$ as $x, y -> 0^+$.
]

#theorem(name: "Sequential Criterion for Uniform Continuity")[
  Let $f$ be defined on an interval $I$. Then $f$ is uniformly continuous on $I$ if and only
  if for any two sequences ${x_n'}$, ${x_n''}$ with $x_n', x_n'' in I$ satisfying
  $lim_(n -> oo) (x_n' - x_n'') = 0$, we have
  $lim_(n -> oo) (f(x_n') - f(x_n'')) = 0$.
] <thm:uniform-continuity-criterion>

#proof[
  + ($=>$) Let $f$ be uniformly continuous on $I$. For every $epsilon > 0$ choose $delta > 0$
    as in #link(<def:uniform-continuity>)[the definition]. For any sequences
    ${x_n'}$, ${x_n''}$ in $I$ with $x_n' - x_n'' -> 0$, there exists $N$ such that
    $abs(x_n' - x_n'') < delta$ for $n > N$, hence $abs(f(x_n') - f(x_n'')) < epsilon$
    for $n > N$, i.e., $f(x_n') - f(x_n'') -> 0$.
  + ($<=$) Suppose $f$ is not uniformly continuous on $I$: there exist $epsilon_0 > 0$ and,
    for every $delta > 0$, points $x', x'' in I$ with $abs(x' - x'') < delta$ but
    $abs(f(x') - f(x'')) >= epsilon_0$.
    Taking $delta_n = 1 / n$ produces sequences ${x_n'}$, ${x_n''}$ in $I$ with
    $abs(x_n' - x_n'') < 1 / n$ but $abs(f(x_n') - f(x_n'')) >= epsilon_0$.
    Then $x_n' - x_n'' -> 0$ while $f(x_n') - f(x_n'')$ cannot converge to $0$,
    contradicting the hypothesis.
]

#definition(name: "Lipschitz Continuity")[
  If there exists a constant $L > 0$ such that for any $x_1, x_2 in I$,
  $
    abs(f(x_1) - f(x_2)) <= L abs(x_1 - x_2),
  $
  then $f$ is called *Lipschitz continuous* on $I$, and $f$ is said to satisfy
  the *Lipschitz condition* on $I$. In particular, if $L < 1$, then $f$ is called
  a *contraction mapping* on $I$.
] <def:lipschitz-continuity>

#note[
  + If $f$ is Lipschitz continuous on $I$, then $f$ is uniformly continuous on $I$:
    for every $epsilon > 0$, simply take $delta = epsilon / L$.
  + If $f$ is uniformly continuous on $I$, then $f$ is continuous on $I$.
  + Neither converse holds; see the counterexamples following
    #link(<def:uniform-continuity>)[the definition of uniform continuity]
    ($x^2$ on $bb(R)$) and above ($sqrt(x)$ on $(0, 1)$).
  + If $f in D_I$ with $abs(f'(x)) <= M$ on $I$, then $f$ is Lipschitz continuous with
    constant $M$ (by the mean value theorem), hence uniformly continuous; see also
    #link(<ex:derivative-criterion>)[the derivative criterion below].
]

#theorem(name: "Heine-Cantor Theorem")[
  If $f in C[a, b]$, then $f$ is uniformly continuous on $[a, b]$.
] <thm:cantor-theorem>

#proof[
  Suppose $f$ is not uniformly continuous on $[a, b]$: there exist $epsilon_0 > 0$ and,
  for every $delta > 0$, points $x', x'' in [a, b]$ with $abs(x' - x'') < delta$ but
  $abs(f(x') - f(x'')) >= epsilon_0$. Taking $delta_n = 1 / n$ produces sequences
  ${x_n'}$, ${x_n''}$ in $[a, b]$ with $abs(x_n' - x_n'') < 1 / n$ and
  $abs(f(x_n') - f(x_n'')) >= epsilon_0$.
  Since ${x_n'}$ is bounded, #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem]
  provides a convergent subsequence: $lim_(k -> oo) x'_(n_(k)) = xi in [a, b]$.
  For the subsequence ${x_n''}$ with the same indices we have
  $
    lim_(k -> oo) x''_(n_(k)) = lim_(k -> oo) (x'_(n_(k)) + (x''_(n_(k)) - x'_(n_(k)))) = xi,
  $
  since $abs(x''_(n_(k)) - x'_(n_(k))) < 1 / n_k -> 0$.
  By continuity of $f$ at $xi$,
  $lim_(k -> oo) f(x'_(n_(k))) = lim_(k -> oo) f(x''_(n_(k))) = f(xi)$,
  hence $f(x'_(n_(k))) - f(x''_(n_(k))) -> 0$, contradicting
  $abs(f(x'_(n_(k))) - f(x''_(n_(k)))) >= epsilon_0$.
]

#corollary(name: "Extension to the Endpoints of an Open Interval")[
  Let $f$ be continuous on a finite open interval $(a, b)$. Then $f$ is uniformly continuous
  on $(a, b)$ if and only if both one-sided limits $f(a^+)$ and $f(b^-)$ exist.
] <cor:boundary-extension>

#proof[
  + ($<=$) Define
    $
      g(x) = cases(
        f(a^+) quad & x = a,
        f(x) quad & a < x < b,
        f(b^-) quad & x = b,
      )
    $
    The existence of the one-sided limits makes $g$ continuous on the closed interval
    $[a, b]$, so $g$ is uniformly continuous on $[a, b]$ by
    #link(<thm:cantor-theorem>)[Heine-Cantor theorem]; restricting the domain preserves
    uniform continuity, so $f = bar(g)$ is uniformly continuous on $(a, b)$.
  + ($=>$) For every $epsilon > 0$ choose $delta > 0$ such that
    $abs(f(x') - f(x'')) < epsilon$ for all $x', x'' in (a, b)$ with $abs(x' - x'') < delta$.
    Pick any sequence ${x_n} subset (a, b)$ with $x_n -> a$; being convergent, ${x_n}$
    is a Cauchy sequence, so there exists $N$ with $abs(x_n - x_m) < delta$, hence
    $abs(f(x_n) - f(x_m)) < epsilon$, for all $m, n > N$.
    Thus ${f(x_n)}$ is a Cauchy sequence and converges; by
    #link(<thm:heine-theorem>)[Heine's theorem], $f(a^+) = lim_(x -> a^+) f(x)$ exists.
    The existence of $f(b^-)$ is proved analogously.
]

#proposition(name: "Approximation Problem")[
  Let $phi$ be uniformly continuous on $[a, +oo)$ and let $f$ be continuous on $[a, +oo)$
  with $lim_(x -> +oo) (f(x) - phi(x)) = 0$. Then $f$ is uniformly continuous on $[a, +oo)$.
] <prop:approximation-problem>

#example(name: "A Criterion on $[a, +oo)$")[
  If $f in C[a, +oo)$ and $lim_(x -> +oo) f(x) = A$ is finite, then $f$ is uniformly
  continuous on $[a, +oo)$.
] <ex:uniform-continuous-halfline>

#proof[
  By the Cauchy criterion for functions (#link(<thm:cauchy-criterion-function>)[function version]),
  for every $epsilon > 0$ there exists $X > 0$ such that $abs(f(x') - f(x'')) < epsilon$
  for all $x', x'' > X$ in $[a, +oo)$.
  Since $f$ is continuous on the compact interval $[a, X + 1]$, it is uniformly continuous
  there by #link(<thm:cantor-theorem>)[Heine-Cantor theorem]: there exists $delta_0 > 0$ such that
  $abs(f(x_1) - f(x_2)) < epsilon$ for all $x_1, x_2 in [a, X + 1]$ with
  $abs(x_2 - x_1) < delta_0$.
  Set $delta = min(delta_0, 1)$. For any $x_1, x_2$ with $abs(x_1 - x_2) < delta$,
  there are three cases:
  + $x_1, x_2 in [X, +oo)$: the first estimate gives $abs(f(x_1) - f(x_2)) < epsilon$;
  + $x_1 in [X, +oo)$ and $x_2 in [a, X]$ (or vice versa): since $abs(x_1 - x_2) < delta <= 1$,
    both points lie in $[a, X + 1]$, so the second estimate applies;
  + $x_1, x_2 in [a, X]$: again the second estimate applies.

  In all cases $abs(f(x_1) - f(x_2)) < epsilon$, so $f$ is uniformly continuous on
  $[a, +oo)$.
]

#caution(title: "A Wrong Proof")[
  A tempting but *wrong* argument runs as follows:
  + by the Cauchy criterion, for every $epsilon > 0$ there exists $X > 0$ with
    $abs(f(x') - f(x'')) < epsilon$ for $x', x'' > X$; by the arbitrariness of $epsilon$,
    $f$ is uniformly continuous on $[X, +oo)$;
  + by Heine-Cantor theorem, $f$ is uniformly continuous on $[a, X + 1]$;
  + hence $f$ is uniformly continuous on $[a, +oo)$.

  The error is in the first step: the $X$ provided by the Cauchy criterion *depends on*
  $epsilon$, so as $epsilon$ varies, $X$ moves; the fixed-interval conclusion
  "$f$ is uniformly continuous on $[X, +oo)$" cannot be drawn.
  The correct proof above fixes a single $X + 1$ and glues the two pieces together
  with the overlap of width $1$.
]

#example(name: "Boundedness on an Open Interval")[
  If $f$ is uniformly continuous on $(a, b)$, then $f$ is bounded on $(a, b)$.
] <ex:bounded-open-interval>

#proof[
  Take $epsilon = 1$ in the definition of uniform continuity: there exists $delta > 0$
  such that $abs(f(x_1) - f(x_2)) < 1$ for all $x_1, x_2 in (a, b)$ with
  $abs(x_1 - x_2) < delta$.
  Choose $n in bb(N)^+$ with $(b - a) / n < delta$ and subdivide $(a, b)$ into $n$ equal
  parts with division points $x_k = a + k (b - a) / n$, $k = 0, 1, dots, n$.
  For every $x in (a, b)$ there exists $k$ with $x_k <= x <= x_(k + 1)$, so
  $
    abs(x - (x_k + x_(k + 1)) / 2) <= x_(k + 1) - x_k < delta,
  $
  and hence
  $
    abs(f(x)) <= abs(f(x) - f((x_k + x_(k + 1)) / 2)) + abs(f((x_k + x_(k + 1)) / 2))
    <= 1 + max_(0 <= k <= n - 1) abs(f((x_k + x_(k + 1)) / 2)),
  $
  which is a finite bound.
]

#example(name: "The Derivative Criterion")[
  Let $f in C[0, +oo)$, let $f$ be differentiable on $(0, +oo)$, and suppose
  $lim_(x -> +oo) abs(f'(x)) = A$. Then $f$ is uniformly continuous on $[0, +oo)$
  if and only if $A$ is finite.
] <ex:derivative-criterion>

#proof[
  + $A$ finite: since $lim_(x -> +oo) abs(f'(x)) = A$, there exists $N > 0$ with
    $abs(f'(x)) < A + 1$ for all $x > N$.
    By the Lagrange mean value theorem, for $x_1 > x_2 > N$ there exists
    $xi in (x_2, x_1)$ with $f(x_1) - f(x_2) = f'(xi) (x_1 - x_2)$, hence
    $abs(f(x_1) - f(x_2)) < (A + 1) abs(x_1 - x_2)$:
    $f$ satisfies the Lipschitz condition on $[N, +oo)$ and is uniformly continuous there.
    On $[0, N + 1]$, $f$ is uniformly continuous by #link(<thm:cantor-theorem>)[Heine-Cantor theorem];
    as in #link(<ex:uniform-continuous-halfline>)[the previous example], the two pieces glue
    together, so $f$ is uniformly continuous on $[0, +oo)$.
  + $A$ infinite: since $lim_(x -> +oo) abs(f'(x)) = +oo$, for every $G > 0$ there exists
    $X > 0$ with $abs(f'(x)) > G$ for all $x > X$.
    Fix $epsilon_0 = 1$. For any $delta > 0$, choose $G > 1 / delta$ and set
    $x' = 2 X$, $x'' = 2 X + 1 / G$; then $x', x'' > X$ and
    $abs(x' - x'') = 1 / G < delta$, while the mean value theorem gives some
    $xi$ between $x'$ and $x''$ with
    $
      abs(f(x') - f(x'')) = abs(f'(xi)) abs(x' - x'') > G dot 1 / G = 1 = epsilon_0.
    $
    Hence $f$ is not uniformly continuous on $[0, +oo)$.
]

#note[
  This provides a convenient test: for $f in D_I$, boundedness of $f'$ on $I$
  implies uniform continuity of $f$ on $I$; and if $abs(f'(x)) -> +oo$ at infinity,
  uniform continuity fails.
]

#example(name: "Periodic Functions Are Uniformly Continuous")[
  A continuous periodic function on $bb(R)$ is uniformly continuous on $bb(R)$.
] <ex:uniform-continuous-periodic>

#proof[
  Let $T$ be a period of $f$. By #link(<thm:cantor-theorem>)[Heine-Cantor theorem] applied on
  $[-T, 2 T]$, for every $epsilon > 0$ there exists $delta_1 > 0$ such that
  $abs(f(x') - f(x'')) < epsilon$ for all $x', x'' in [-T, 2 T]$ with
  $abs(x' - x'') < delta_1$.
  Given $x', x'' in bb(R)$ with $abs(x' - x'') < delta_1$, shift $x'$ by an integer multiple
  of $T$ into $[0, T]$; then both shifted points lie in $[-T, 2 T]$ and their distance is
  unchanged, while periodicity leaves $f$ unchanged. Hence
  $d = min(delta_1, T)$ works globally.
]

#example(name: "Images of Cauchy Sequences")[
  Let $I$ be a finite interval and let $f$ be defined on $I$. Then $f$ is uniformly
  continuous on $I$ if and only if $f$ maps every Cauchy sequence in $I$ to a Cauchy sequence.
] <ex:cauchy-mapping>

#proof[
  + ($=>$) For every $epsilon > 0$ choose $delta > 0$ as in the definition of uniform
    continuity. If ${x_n} subset I$ is a Cauchy sequence, there exists $N$ with
    $abs(x_m - x_n) < delta$ for all $m, n > N$; hence $abs(f(x_m) - f(x_n)) < epsilon$
    for all $m, n > N$, so ${f(x_n)}$ is a Cauchy sequence.
  + ($<=$) Suppose $f$ is not uniformly continuous on $I$: there exist $epsilon_0 > 0$ and
    sequences with $abs(x_n - x_n') < 1 / n$ but $abs(f(x_n) - f(x_n')) >= epsilon_0$.
    Since $I$ is finite, #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem]
    gives a convergent subsequence $x_(n_(k)) -> eta$ with the same-index subsequence
    satisfying $x'_(n_(k)) -> eta$ as well.
    The interleaved sequence $x_(n_(1)), x'_(n_(1)), x_(n_(2)), x'_(n_(2)), dots$ converges
    (both strands converge to $eta$), hence is a Cauchy sequence; but its image under $f$
    contains pairs with $abs(f(x_(n_(k))) - f(x'_(n_(k)))) >= epsilon_0$,
    so the image is not a Cauchy sequence -- a contradiction.
]

#note[
  The finiteness of $I$ is used only in the sufficiency; for infinite intervals
  the necessity still holds.
]

== Period Three Implies Chaos // 周期三蕴含混沌

// §3.5：tex 中完全为空，内容取自 md L1864–1905（周期三蕴含混沌）；
// 外链图片不可用，跳过；各引理与定理 md 均未给出证明，保持原状

=== One-Dimensional Iterative Dynamical Systems // 一维迭代动力系统

#definition(name: "One-Dimensional Iterative Dynamical System")[
  A recurrence $x_(n+1) = f(x_n) quad (n in bb(N)_+)$ is called a
  *one-dimensional iterative dynamical system* (or *one-dimensional discrete
  dynamical system*) in the theory of dynamical systems. Starting from an
  initial value $x_0$, iteration generates a sequence ${x_n}_(n >= 0)$, called
  the *orbit* determined by $x_0$. If for some orbit ${x_n}$ there exists a
  positive integer $p$ such that $x_(n+p) = x_n$ for all $n >= 0$, the orbit is
  called a *periodic orbit* with period $p$, and its points are called
  *periodic points*. The smallest such $p$ is the *minimal period* of the orbit.
  A periodic orbit of period $1$ is a fixed point in the sense of #link(<def:fixed-point-iteration>)[Iteration and Fixed Points].
] <def:one-dimensional-iteration>

=== The Li-Yorke Theorems // Li-Yorke 定理

#note[
  Throughout this subsection, $f^n$ denotes the $n$-fold iterate of $f$:
  $
    f^(n)(x) = underbrace(f(f(dots f(x) dots)), [n "folds"]).
  $
]

#lemma(name: "Fixed-Point Lemma")[
  Let $I$ be a bounded closed interval and $f in C(I)$. If $f(I) supset I$,
  then $f$ has a fixed point in $I$.
] <lem:cover-fixed-point>

#lemma(name: "Subinterval Covering Lemma")[
  Let $I, J$ be two bounded closed intervals and $f in C(I)$. If $f(I) supset J$,
  then there exists a closed subinterval $I' subset I$ such that $f(I') = J$.
] <lem:cover-subinterval>

#lemma(name: "Cyclic Covering Lemma")[
  Let $f$ be a continuous function defined on bounded closed intervals
  $I_0, I_1, dots, I_(n-1)$ satisfying
  $
    f(I_0) supset I_1, quad f(I_1) supset I_2, quad dots, quad
    f(I_(n-2)) supset I_(n-1), quad f(I_(n-1)) supset I_0.
  $
  Then there exists a point $x_0$ such that $f^(n)(x_0) = x_0$ and
  $f^(i)(x_0) in I_i$ for $i = 1, 2, dots, n-1$.
] <lem:cover-cyclic>

#theorem(name: "The First Li-Yorke Theorem")[
  Let $I$ be an interval, $f in C(I)$ with $f(I) subset I$. Suppose there exist
  points $a, b, c, d in I$ such that
  $
    f(a) = b, quad f(b) = c, quad f(c) = d, quad quad
    d <= a < b < c quad "or" quad d >= a > b > c.
  $
  Then $f$ admits periodic orbits with minimal period $p$ for every positive
  integer $p$.
] <thm:li-yorke-first>

#theorem(name: "The Second Li-Yorke Theorem")[
  Let $I$ be an interval, $f in C(I)$ with $f(I) subset I$. Then there exists an
  uncountable set $S$ in the interval $I$ such that for any two points
  $x, y in S$ with $x != y$, the orbits ${f^(n)(x)}$ and ${f^(n)(y)}$ generated by
  iteration have the following properties:
  + $limsup_(n -> oo) abs(f^(n)(x) - f^(n)(y)) > 0$;
  + $liminf_(n -> oo) abs(f^(n)(x) - f^(n)(y)) = 0$;
  + $limsup_(n -> oo) abs(f^(n)(x) - f^(n)(p)) > 0$, where $p$ is any periodic point
    of $f$.
] <thm:li-yorke-second>

#definition(name: "Li-Yorke Chaos")[
  Let $f$ be defined on an interval $I$ with $f(I) subset I$. If the following
  conditions hold:
  + The minimal periods of the periodic points of $f$ are unbounded;
  + There exists an uncountable subset $S$ of $I$ such that for any two points
    $x, y in S$ with $x != y$,
    $
      limsup_(n -> oo) abs(f^(n)(x) - f^(n)(y)) > 0, quad quad
      liminf_(n -> oo) abs(f^(n)(x) - f^(n)(y)) = 0;
    $
  then the dynamical system generated by iteration of $f$ is called *chaotic*.
] <def:li-yorke-chaos>

== Functional Equations // 函数方程

// §3.6：tex 中完全为空，内容取自 md L1907–2005（函数方程）

=== Classical Functional Equations // 经典函数方程

#proposition(name: "Classical Functional Equations")[
  The following elementary functions give the canonical solutions of several
  classical functional equations:
  + $f(x) = a x$ satisfies
    $
      f(x + y) = f(x) + f(y) quad quad (forall x, y in bb(R));
    $
  + $f(x) = a^x quad (a > 0)$ satisfies
    $
      f(x + y) = f(x) dot f(y) quad quad (forall x, y in bb(R));
    $
  + $f(x) = log_a x quad (a > 0)$ satisfies
    $
      f(x y) = f(x) + f(y) quad quad (forall x, y > 0);
    $
  + $f(x) = x^a$ satisfies
    $
      f(x y) = f(x) dot f(y) quad quad (forall x, y > 0);
    $
  + $f(x) = cos a x$ and $g(x) = cosh a x$ satisfy
    $
      f(x + y) + f(x - y) = 2 f(x) dot f(y) quad quad (forall x, y in bb(R));
    $
  + $f(x) = cos a x$ and $g(x) = sin a x$ satisfy the system of functional
    equations
    $
      cases(
        f(x + y) = f(x) f(y) - g(x) g(y),
        g(x + y) = f(x) g(y) + f(y) g(x),
      ) quad quad (forall x, y in bb(R)).
    $
] <prop:classic-functional-equations>

=== The Cauchy Equation // Cauchy 方程

#example(name: "The Cauchy Equation")[
  The unique solution of the functional equation
  $
    f(x + y) = f(x) + f(y) quad quad (forall x, y in bb(R))
  $
  that is continuous at $x = 0$ is $f(x) = a x$, where $a$ is a constant.
] <ex:cauchy-equation>

#proof[
  *Step 1: Homogeneity, $f(c x) = c f(x)$ for all $c in bb(R)$.*

  + ($n in bb(N)$) We prove $f(n x) = n f(x)$ by induction. For $n = 2$,
    $f(2 x) = f(x + x) = f(x) + f(x)$ holds. Assume $f((n-1) x) = (n-1) f(x)$;
    then $f(n x) = f((n-1) x + x) = (n-1) f(x) + f(x) = n f(x)$.
  + ($r in bb(Q)^+$) Setting $y = n x$ gives $f(y) = n f(y / n)$, i.e.,
    $f(y / n) = f(y) / n$. Combining this with the previous item yields
    $f(m / n dot y) = m / n dot f(y)$ for all $m, n in bb(N)$, hence
    $f(r x) = r f(x)$ for all $r in bb(Q)^+$.
  + ($r in bb(Q)$) From $f(x) = f(0 + x) = f(0) + f(x)$ we get $f(0) = 0$;
    hence $f(x) + f(-x) = f(0) = 0$, i.e., $f(x) = -f(-x)$. Applying the
    previous item with $x = m / n dot y$ gives
    $f(- m / n dot y) = -f(m / n dot y) = - m / n dot f(y)$, hence
    $f(r x) = r f(x)$ for all $r in bb(Q)$.
  + (Continuity everywhere) For any $x_0 in bb(R)$, write $x = x_0 + Delta x$;
    since $f$ is continuous at $0$ and $f(0) = 0$,
    $
      lim_(x -> x_0) f(x) & = lim_(Delta x -> 0) f(x_0 + Delta x) \
                          & = lim_(Delta x -> 0) [f(x_0) + f(Delta x)] \
                          & = f(x_0) + lim_(Delta x -> 0) f(Delta x) \
                          & = f(x_0),
    $
    so $f$ is continuous at every point of $bb(R)$.
  + ($c in bb(R)$) The two continuous functions $c arrow.r f(c x)$ and
    $c arrow.r c f(x)$ agree at every rational $c$ by the first three items; by
    #link(<ex:continuous-agree-dense>)[the density argument] they agree for all
    $c in bb(R)$, i.e., $f(c x) = c f(x)$.

  *Step 2: Conclusion.* Taking $c = x$ and $x = 1$ in Step 1 gives
  $f(x) = f(1 dot x) = x f(1)$; setting $a = f(1)$ yields $f(x) = a x$.
]

=== The d'Alembert Equation // d'Alembert 方程

#example(name: "The d'Alembert Equation")[
  The continuous solutions of
  $
    f(x + y) + f(x - y) = 2 f(x) dot f(y) quad quad (forall x, y in bb(R))
  $
  that are not identically zero on the real axis $bb(R)$ are $f(x) = cos a x$
  or $f(x) = cosh a x$, where $a$ is a constant.
] <ex:dalembert-equation>

#note[
  Indeed, $cos x = (e^("i"x) + e^(-"i"x)) / 2$ and
  $cosh x = (e^x + e^(-x)) / 2$: the trigonometric and hyperbolic families are
  the two faces of one and the same functional equation.
]

#proof[
  *Step 1: $f(0) = 1$ and $f$ is even.* Setting $y = 0$ in the equation gives
  $2 f(x) = 2 f(x) f(0)$; since $f != 0$ identically, this forces $f(0) = 1$.
  Setting $x = 0$ gives $f(y) + f(-y) = 2 f(y)$, i.e., $f$ is even.

  *Step 2: Construction of the parameter.* Since $f(0) = 1$ and $f$ is
  continuous, by the local sign-preserving property there exists $c > 0$ such
  that $f(x) > 0$ for all $x in [0, c]$. Two cases:

  (a) If $f(c) <= 1$: since $0 < f(c) <= 1$ and $cos$ maps $[0, pi / 2]$
  bijectively onto $[0, 1]$, there exists $theta in [0, pi / 2]$ with
  $f(c) = cos theta$. Rewrite the equation as
  $f(x + y) = 2 f(x) f(y) - f(x - y)$. Setting $x = y = c$ gives
  $
    f(2 c) = 2 f(c)^2 - f(0) = 2 cos^2 theta - 1 = cos 2 theta.
  $
  We now prove $f(n c) = cos n theta$ by strong induction. The cases
  $n = 1, 2$ have just been established. Assume
  $f((n-2) c) = cos (n-2) theta$ and $f((n-1) c) = cos (n-1) theta$; setting
  $x = (n-1) c$, $y = c$ gives
  $
    f(n c) = 2 cos (n-1)theta cos theta - cos (n-2)theta = cos n theta.
  $
  Hence
  $
    f(n c) = cos n theta quad quad forall n in bb(N). quad quad (1)
  $
  Setting $x = y = c / 2$ gives
  $f(c / 2)^2 = 1 / 2 (cos theta + 1) = cos^2 (theta / 2)$; since
  $c / 2 in [0, c]$, we have $f(c / 2) > 0$, so $f(c / 2) = cos (theta / 2)$.
  By induction, if $f(c / 2^(n-1)) = cos (theta / 2^(n-1))$, setting
  $x = y = c / 2^n$ gives
  $
    f(c / 2^n)^2 = 1 / 2 (cos (theta / 2^(n-1)) + 1) = cos^2 (theta / 2^n),
  $
  and again $f(c / 2^n) > 0$, so
  $
    f(c / 2^n) = cos (theta / 2^n). quad quad (2)
  $
  Combining (1) and (2), $f(m / 2^n dot c) = cos (m / 2^n dot theta)$ for all
  $m, n$. Since the set ${p / q | p, q in bb(N)_+}$ is dense in the positive
  real axis, for every $x > 0$ there exist numbers $x_i$ of the form
  $m / 2^n$ with $x_i -> x$; then $f(x_i c) = cos (x_i theta)$, and by
  continuity $f(x c) = lim_(i -> oo) f(x_i c) = cos (theta x)$. Since $f$ is
  even and $f(0) = 1$, this holds for all $x in bb(R)$. Substituting $x c = y$
  and writing $a = theta / c$ yields $f(y) = cos a y$.

  (b) If $f(c) > 1$: the argument is entirely similar, with $cosh$ in place of
  $cos$ (since $cosh$ maps $[0, +oo)$ bijectively onto $[1, +oo)$, there exists
  $theta >= 0$ with $f(c) = cosh theta$, and every identity above survives with
  $cosh$ substituting for $cos$).
]

=== Equations Reducible by Substitution // 可代入化归的方程

#note[
  The following two problems are solved by the substitution method: a suitable
  change of variables reduces them to the results already proved above.
]

#example(name: "The Exponential Equation")[
  The unique continuous solution of
  $
    f(x + y) = f(x) dot f(y) quad quad (forall x, y in bb(R))
  $
  that is not identically zero on the real axis $bb(R)$ is $f(x) = a^x$, where
  $a > 0$ is a constant.
] <ex:exponential-equation>

#proof[
  *Step 1: Positivity, $f(x) > 0$.* Since $f$ is not identically zero, there exists
  $x_0 in bb(R)$ with $f(x_0) != 0$. Setting $y = x_0 - x$ in the equation
  gives $f(x) dot f(x_0 - x) = f(x_0) != 0$, hence $f(x) != 0$ for all $x$.
  Furthermore,
  $
    f(x) = f(x / 2 + x / 2) = f(x / 2)^2 > 0.
  $

  *Step 2: Substitution.* If $f(1) = 1$, then $f(x) = f(x / 2)^2 equiv 1 = 1^x$
  and we are done; otherwise set $F(x) = log_a f(x)$ with $a = f(1) > 0$,
  $a != 1$. Then $F$ is continuous and satisfies
  $F(x + y) = F(x) + F(y)$ for all $x, y in bb(R)$. By
  #link(<ex:cauchy-equation>)[the Cauchy equation], $F(x) = a_1 x$; but
  $F(1) = log_a a = 1$, so $a_1 = F(1) = 1$, i.e., $F(x) = x$. Therefore
  $f(x) = a^(F(x)) = a^x$ with $a = f(1) > 0$.
]

#example(name: "The Logarithmic Equation")[
  The unique continuous solution of
  $
    f(x y) = f(x) + f(y) quad quad (forall x, y > 0)
  $
  that is not identically zero on $(0, +oo)$ is $f(x) = b log_a x$, where
  $a > 0$ and $b$ are constants.
] <ex:logarithmic-equation>

#proof[
  Fix any $a > 1$ and set $g(x) = f(a^x)$. Then $g$ is continuous on $bb(R)$
  and
  $
    g(x + y) & = f(a^(x + y)) \
             & = f(a^x dot a^y) \
             & = f(a^x) + f(a^y) \
             & = g(x) + g(y),
  $
  so by #link(<ex:cauchy-equation>)[the Cauchy equation] $g(x) = b x$ for some
  constant $b$. For $x > 0$, writing $x = a^(log_a x)$ gives
  $
    f(x) = f(a^(log_a x)) = g(log_a x) = b log_a x.
  $
]

// --- Part II: 一元函数微积分 ---
#part("Single-variable Calculus") // 一元函数微积分
= Differential // 微分学

== Differential and Derivative // 微分与导数

=== Differentiability and the Derivative // 可微性与导数

#definition(name: "Differential")[
  Let $y = f(x)$ and $x_0$ be a point of its domain. If there exists a number
  $g(x_0)$, depending only on $x_0$ and not on $Delta x$, such that
  $
    Delta y = g(x_0) Delta x + o(Delta x) quad quad (Delta x -> 0),
  $
  where $g(x_0) Delta x$ is called the *linear principal part* of $Delta y$,
  then $f$ is said to be *differentiable* at $x_0$, and $g(x_0) Delta x$ is
  called the *differential* of $f$ at $x_0$. If $f$ is differentiable at every
  point of an interval, it is said to be differentiable on that interval.

  When $Delta x -> 0$, the increment $Delta x$ of the independent variable is
  written $(dif) x$, and the linear principal part $g(x) Delta x$ of $Delta y$
  is written $dif y$; hence
  $
    dif y = g(x) dif x.
  $
] <def:differential>

#note[
  Differentiability at an endpoint of a closed interval is understood via
  one-sided derivatives. Geometrically, $(dif) y$ is the increment of the
  ordinate of the tangent line at the point. Clearly $g(x_0)$ is the limit of
  the ratio $(Delta y) / (Delta x)$ as $Delta x -> 0$.
]

#note(title: "Weierstrass Function")[
  Differentiability implies continuity, but not conversely: the Weierstrass
  function $W(x) = sum_(n = 0)^oo a^n cos(b^n pi x)$ with $a in (0, 1)$ and
  $b = 2k + 1$ $(k in NN)$ is continuous everywhere and differentiable
  nowhere.
  #figure(
    image("img/weierstrass-function.svg", width: 100%),
    caption: [The Weierstrass function with $a = 1 / 2$, $b = 3$ (partial sums): continuous everywhere but differentiable nowhere. Panel (b) zooms into the shaded window of (a); the graph exhibits the same oscillatory character at every scale.],
  ) <fig:weierstrass-function>
]

#definition(name: "Derivative")[
  Let $y = f(x)$ and $x_0$ be a point of its domain. If the limit
  $
    lim_(Delta x -> 0) (Delta y) / (Delta x)
    = lim_(Delta x -> 0) (f(x_0 + Delta x) - f(x_0)) / (Delta x)
  $
  exists, then $f$ is said to be *derivable* at $x_0$, and the limit is called
  the *derivative* of $f$ at $x_0$, denoted $f'(x_0)$ (also $y'(x_0)$,
  $((dif f) / (dif x))|_(x = x_0)$). Equivalently,
  $
    f'(x_0) = lim_(x -> x_0) (f(x) - f(x_0)) / (x - x_0).
  $
] <def:derivative>

#theorem(name: "Equivalence of Differentiability and Derivability")[
  A function $y = f(x)$ is differentiable at a point $x$ if and only if it is
  derivable at $x$. For functions of one variable, differentiability and
  derivability at a point are equivalent notions.
] <thm:differentiability-derivability>

#proof[
  ($=>$) Assume $Delta y = g(x_0) Delta x + o(Delta x)$. Dividing by
  $Delta x != 0$ gives $(Delta y) / (Delta x) = g(x_0) + o(Delta x) / (Delta x)$,
  so the limit of $(Delta y) / (Delta x)$ exists and equals $g(x_0)$.

  ($<=$) Assume $lim_(Delta x -> 0) (Delta y) / (Delta x) = f'(x_0)$, i.e.,
  $(Delta y) / (Delta x) = f'(x_0) + o(1)$; hence
  $Delta y = f'(x_0) Delta x + o(1) Delta x$ with $o(1) Delta x = o(Delta x)$.
]

#note[
  The expansion $Delta y = f'(x_0) Delta x + o(Delta x)$ $(Delta x -> 0)$ is
  called the *infinitesimal increment formula*. It uses the equivalent
  description of a limit
  $lim_(x -> x_0) f(x) = A <=> f(x) = A + o(1)$ as $x -> x_0$.
]

#definition(name: "One-Sided Derivatives")[
  The *left derivative* and *right derivative* of $f$ at $x_0$ are
  $
    f'_- (x_0) & = lim_(x -> x_0^-) (f(x) - f(x_0)) / (x - x_0), \
    f'_+ (x_0) & = lim_(x -> x_0^+) (f(x) - f(x_0)) / (x - x_0).
  $
  The function $f$ is derivable at $x_0$ if and only if both one-sided
  derivatives exist and are equal.
] <def:one-sided-derivatives>

#caution[
  Distinguish $f'_+ (x_0)$, the right derivative of $f$ at $x_0$, from
  $f'(x_0^+)$, the limit of the derivative function $f'$ at $x_0$. The two
  notions are unrelated in general.
]

#example(name: "A Difference Quotient Criterion")[
  Let $f$ be continuous at $x = 0$ and suppose
  $lim_(x -> 0) (f(2 x) - f(x)) / x = A$. Then $f'(0)$ exists and
  $f'(0) = A$.
] <ex:difference-quotient-criterion>

#proof[
  We must show $lim_(x -> 0) (f(x) - f(0)) / x = A$. By hypothesis, for any
  $epsilon > 0$ there is $delta > 0$ such that for all $abs(x) < delta$,
  $A - epsilon / 2 < (f(2 x) - f(x)) / x < A + epsilon / 2$. Substituting
  $x / 2^(k - 1)$ for $x$ $(k in NN)$ keeps the estimate valid, so
  $
    (A - epsilon / 2) / 2^k < (f(x / 2^(k - 1)) - f(x / 2^k)) / x
    < (A + epsilon / 2) / 2^k.
  $
  Summing over $k = 1, dots, n$ and using
  $sum_(k = 1)^n [f(x / 2^(k - 1)) - f(x / 2^k)] = f(x) - f(x / 2^n)$ together
  with $sum_(k = 1)^n 1 / 2^k = 1 - 1 / 2^n$ yields
  $
    (1 - 1 / 2^n)(A - epsilon / 2) < (f(x) - f(x / 2^n)) / x
    < (1 - 1 / 2^n)(A + epsilon / 2).
  $
  Letting $n -> oo$: since $x / 2^n -> 0$ and $f$ is continuous at $0$,
  $f(x / 2^n) -> f(0)$, whence
  $abs((f(x) - f(0)) / x - A) <= epsilon / 2 < epsilon$. Therefore $f'(0) = A$.
]

=== Basic Differential Rules and Formulas // 基本求导与微分法则

#tex-table(
  ([], [Derivative Rules], [Differential Rules]),
  ([Linear Combination], [$(c_1 f + c_2 g)' = c_1 f' + c_2 g'$], [$(dif)(c_1 f + c_2 g) = c_1 (dif) f + c_2 (dif) g$]),
  ([Product Rule], [$(f g)' = f' g + f g'$], [$(dif)(f g) = g (dif) f + f (dif) g$]),
  ([Quotient Rule], [$(f / g)' = (f' g - f g') / g^2$], [$(dif)(f / g) = (g (dif) f - f (dif) g) / g^2$]),
  ([Inverse Function], [$[f^(-1)]'(y) = 1 / f'(x)$], [$(dif) x = (dif) y / f'(x) = [f^(-1)]'(y) (dif) y$]),
  ([Chain Rule], [$[f(g(x))]' = f'(u) g'(x) quad (u = g(x))$], [$(dif)[f(g(x))] = f'(u) g'(x) (dif) x$]),
)

#tex-table(
  ([Derivative], [Differential]),
  ([$(C)' = 0$], [$(dif)(C) = 0 dot (dif) x = 0$]),
  ([*Elementary functions*], []),
  ([$(x^alpha)' = alpha x^(alpha - 1)$], [$(dif)(x^alpha) = alpha x^(alpha - 1) (dif) x$]),
  ([$(sin x)' = cos x$], [$(dif)(sin x) = cos x (dif) x$]),
  ([$(cos x)' = -sin x$], [$(dif)(cos x) = -sin x (dif) x$]),
  ([$(tan x)' = sec^2 x$], [$(dif)(tan x) = sec^2 x (dif) x$]),
  ([$(cot x)' = -csc^2 x$], [$(dif)(cot x) = -csc^2 x (dif) x$]),
  ([$(sec x)' = tan x sec x$], [$(dif)(sec x) = tan x sec x (dif) x$]),
  ([$(csc x)' = -cot x csc x$], [$(dif)(csc x) = -cot x csc x (dif) x$]),
  ([*Inverse trigonometric functions*], []),
  ([$(arcsin x)' = 1 / sqrt(1 - x^2)$], [$(dif)(arcsin x) = (dif) x / sqrt(1 - x^2)$]),
  ([$(arccos x)' = -1 / sqrt(1 - x^2)$], [$(dif)(arccos x) = -(dif) x / sqrt(1 - x^2)$]),
  ([$(arctan x)' = 1 / (1 + x^2)$], [$(dif)(arctan x) = (dif) x / (1 + x^2)$]),
  ([ $("arccot" x)' = -1 / (1 + x^2)$], [$(dif)("arccot" x) = -(dif) x / (1 + x^2)$]),
  ([*Exponential and logarithmic functions*], []),
  ([$(a^x)' = ln a dot a^x, quad (e^x)' = e^x$], [$(dif)(a^x) = ln a dot a^x (dif) x, quad (dif)(e^x) = e^x (dif) x$]),
  (
    [$(log_a x)' = 1 / (x ln a), quad (ln x)' = 1 / x$],
    [$(dif)(log_a x) = (dif) x / (x ln a), quad (dif)(ln x) = (dif) x / x$],
  ),
  ([*Hyperbolic functions*], []),
  ([$("sh" x)' = "ch" x$], [$(dif)("sh" x) = "ch" x (dif) x$]),
  ([$("ch" x)' = "sh" x$], [$(dif)("ch" x) = "sh" x (dif) x$]),
  ([$("th" x)' = "sech"^2 x$], [$(dif)("th" x) = "sech"^2 x (dif) x$]),
  ([$("cth" x)' = -"csch"^2 x$], [$(dif)("cth" x) = -"csch"^2 x (dif) x$]),
  ([*Inverse hyperbolic functions*], []),
  ([$("arcsh" x)' = 1 / sqrt(1 + x^2)$], [$(dif)("arcsh" x) = (dif) x / sqrt(1 + x^2)$]),
  ([$("arcch" x)' = 1 / sqrt(x^2 - 1)$], [$(dif)("arcch" x) = (dif) x / sqrt(x^2 - 1)$]),
  ([$("arcth" x)' = ("arccth" x)' = 1 / (1 - x^2)$], [$(dif)("arcth" x) = (dif)("arccth" x) = (dif) x / (1 - x^2)$]),
  ([*A useful special case*], []),
  (
    [$[ln(x + sqrt(x^2 + a^2))]' = 1 / sqrt(x^2 + a^2)$],
    [$(dif)[ln(x + sqrt(x^2 + a^2))] = (dif) x / sqrt(x^2 + a^2)$],
  ),
)

=== Invariance of the Form of Differentials and Parametric Differentiation // 一阶微分形式不变性与参数方程求导

#theorem(name: "Invariance of the Form of the First-Order Differential")[
  Since $dif[f(u)] = f'(u) (dif) u$ holds whether $u$ is the independent
  variable or an intermediate variable, the differential of $y = f(u)$ has one
  and the same form in both cases. This property is called the *invariance of
  the form of the first-order differential*.
] <thm:invariance-of-differential>

#example(name: "Implicit Differentiation")[
  Find the derivative of the implicit function $y = y(x)$ determined by
  $sin y^2 = cos sqrt(x)$.
] <ex:implicit-differentiation>

#proof[
  *Method 1: differentiate both sides with respect to $x$.*
  $
    cos y^2 dot 2 y y' = -sin sqrt(x) dot 1 / (2 sqrt(x)),
  $
  so
  $
    y' = -(sin sqrt(x)) / (4 sqrt(x) y cos y^2).
  $

  *Method 2: take differentials of both sides.* By
  #link(<thm:invariance-of-differential>)[the invariance of the form of the
    first-order differential],
  $
    cos y^2 (dif)(y^2) = -sin sqrt(x) (dif)(sqrt(x)),
  $
  that is, $2 y cos y^2 (dif) y = -sin sqrt(x) dot (dif) x / (2 sqrt(x))$.
  Dividing by $(dif) x$ gives the same result
  $(dif y) / (dif x) = -(sin sqrt(x)) / (4 sqrt(x) y cos y^2)$.
]

#theorem(name: "Differentiation of Parametric Equations")[
  Let $x$ and $y$ be determined by the parametric equations
  $x = phi(t)$, $y = psi(t)$, $alpha <= t <= beta$, where $phi$ and $psi$ are
  differentiable and $phi'(t) != 0$. Then
  $
    (dif y) / (dif x) = (dif y) / (dif t) dot (dif t) / (dif x) = (psi'(t)) / (phi'(t)).
  $
  This may also be viewed as the quotient of the differentials
  $dif y = psi'(t) (dif) t$ and $dif x = phi'(t) (dif) t$.
] <thm:parametric-differentiation>

== Higher-Order Derivatives // 高阶导数

#definition(name: "Derivatives of Higher Order")[
  Let $y = f(x)$. If the $(n - 1)$-st derivative $f^((n - 1))(x)$ is still a
  derivable function, its derivative $f^((n))(x)$ is called the *$n$-th
  derivative* of $f$, and $f$ is said to be $n$ times derivable. Clearly, if
  the $n$-th derivative exists, then all derivatives of order below $n$ exist.
] <def:higher-order-derivative>

Some useful formulas of higher-order derivatives:
$
          (a^x)^((n)) & = (ln a)^n a^x \
  (sin alpha x)^((n)) & = alpha^n sin(alpha x + (n pi) / 2) \
  (cos alpha x)^((n)) & = alpha^n cos(alpha x + (n pi) / 2) \
         (ln x)^((n)) & = (-1)^(n - 1) (n - 1)! / x^n \
      (x^alpha)^((n)) & = alpha (alpha - 1) dots (alpha - n + 1) x^(alpha - n),
$

In order to obtain the higher-order derivatives of a linear combination and a
product of two or more functions, we need the following theorems.

#theorem(name: "Linear Operation of Higher-Order Derivatives")[
  If $f, g in D^((n))(I)$, then for any constants $c_1, c_2 in bb(R)$,
  $
    (c_1 f + c_2 g)^((n)) = c_1 f^((n)) + c_2 g^((n)).
  $
] <thm:linear-operation-higher-order>

#theorem(name: "Leibniz's Formula")[
  If $f, g in D^((n))(I)$, then
  $
    (f g)^((n)) = sum_(k = 0)^n binom(n, k) f^((k)) g^((n - k)).
  $
] <thm:leibniz-formula>

#caution[
  Note the distinction:
  - $dif x^2$ represents the square of the differential of the independent
    variable, i.e., $(dif x)^2$;
  - $dif^2 x$ represents the second differential of the independent variable,
    $dif(dif x)$;
  - $dif(x^2)$ represents the differential of $x^2$, which is $2 x (dif) x$.
]

#note[
  In general $(dif)^n y = f^((n))(x) (dif) x^n$. The invariance of form holds
  only for *first-order* differentials: in fact, if $u$ is an intermediate
  variable, then $(dif)^2 y = f''(u) (dif) u^2 + f'(u) (dif)^2 u$, and the
  extra term $f'(u) (dif)^2 u$ breaks the invariance.
]

#example(name: "A Flat Function")[
  Let
  $
    f(x) = cases(e^(-1 / x^2) quad & x != 0, 0 quad & x = 0).
  $
  Then $f^((n))(0) = 0$ for all $n in NN^+$.
] <ex:flat-function>

#proof[
  We argue by induction on $n$. First,
  $
    f'(0) = lim_(x -> 0) (e^(-1 / x^2) - 0) / (x - 0) = lim_(x -> 0) (1\/x) / e^(1\/x^2) = lim_(y -> oo) y / e^(y^2) = 0,
  $
  by the substitution $y = 1 / x$. Assume $f^((n - 1))(0) = 0$. By Leibniz's
  formula, for $x != 0$,
  $
    f^((n - 1))(x) = p(1\/x) e^(-1 / x^2),
  $
  where $p(1\/x)$ denotes some polynomial in $1 / x$. Therefore
  $
    f^((n))(0) = lim_(x -> 0) (p(1\/x) e^(-1 / x^2) - 0) / (x - 0) = lim_(y -> oo) (y p(y)) / e^(y^2) = 0,
  $
  since the exponential dominates any polynomial.
]

#note[
  The graph of $f$ is extremely flat near $x = 0$: this function shows that a
  non-constant function may have all derivatives of every order vanish at a
  point.
]

#example(name: "A Smooth Bridge between Two Constants")[
  Extend the constant function $u(x) equiv 0$ on $(-oo, 0]$ and the constant
  function $v(x) equiv 1$ on $[1, +oo)$ to an infinitely differentiable
  function on $(-oo, +oo)$ with values in $[0, 1]$.
] <ex:smooth-bridge>

#proof[
  Set
  $
    g(x) = cases(0 quad & x <= 0, e^(-1 / x^2) quad & x > 0),
  $
  which is infinitely differentiable by #link(<ex:flat-function>)[the flat
    function above]. Then
  $
    f(x) = g(x) / (g(x) + g(1 - x))
  $
  meets the requirements: for $x <= 0$ we have $f(x) = 0$; for $x >= 1$ we have
  $f(x) = 1$; and for $0 < x < 1$ both $g(x)$ and $g(1 - x)$ are positive, so
  $0 < f(x) < 1$. The denominator never vanishes, and $f$ is infinitely
  differentiable as a quotient of infinitely differentiable functions.
]

== Differential Mean Value Theorems // 微分中值定理

#definition(name: "Argmax and Argmin")[
  Let $f$ be defined on $(a, b)$ and $x_0 in (a, b)$. If there exists a
  neighbourhood $U(x_0, delta) subset (a, b)$ on which $f(x) <= f(x_0)$, then
  $x_0$ is called an argument of the maximum point of $f$, and $f(x_0)$ is
  referred to as the corresponding argument of the maximum (abbreviated
  $"argmax"$).

  The definition of the argmin is analogous.
] <def:argmax-argmin>

#note[
  A function may have infinitely many extremum points in an interval, e.g.,
  $f(x) = sin(1\/x)$ on $(0, 1)$. The definition of an extremum point involves
  neither continuity nor derivability: on $(0, 1)$ every rational point of the
  Riemann function is a maximum point and every irrational point a minimum
  point, by the same argument as the one showing that the Riemann function has
  limit $0$ at every point.
]

#lemma(name: "Fermat's Lemma: Vanishing Derivative at an Extremum")[
  If $f$ is differentiable at a local extremum point $x_0$, then $f'(x_0) = 0$.
] <lem:fermat-stationary-point>

#proof[
  Suppose $x_0$ is a local maximum point (the minimum case is analogous). By
  definition there is $U(x_0, delta)$ with $f(x) <= f(x_0)$ on it. Then for
  $x < x_0$ the difference quotient satisfies
  $(f(x) - f(x_0)) / (x - x_0) >= 0$, while for $x > x_0$ it satisfies
  $(f(x) - f(x_0)) / (x - x_0) <= 0$. Since $f$ is derivable at $x_0$,
  $f'(x_0) = f'_- (x_0) >= 0$ and $f'(x_0) = f'_+ (x_0) <= 0$, whence
  $f'(x_0) = 0$.
]

#theorem(name: "Rolle's Theorem")[
  If $f in C[a, b]$, $f in D(a, b)$ and $f(a) = f(b)$, then there exists
  $xi in (a, b)$ such that $f'(xi) = 0$.

  _*Enhanced version:*_ if $f in D(a, b)$ on a finite or infinite
  interval $(a, b)$, and $lim_(x -> a^+) f(x) = lim_(x -> b^-) f(x)$, then
  there exists $xi in (a, b)$ such that $f'(xi) = 0$.
] <thm:rolle>

#proof[
  By the extreme value theorem there exist $xi, eta in [a, b]$ with
  $f(xi) = M$ and $f(eta) = m$, where $M$ and $m$ are the maximum and minimum
  of $f$ on $[a, b]$. If $M = m$, then $f$ is constant and every point of
  $(a, b)$ serves as $xi$. If $M > m$, then at least one of $M$, $m$ differs
  from $f(a) = f(b)$; say $M = f(xi) > f(a) = f(b)$. Then $xi in (a, b)$ is a
  local maximum point, and Fermat's lemma gives $f'(xi) = 0$.
]

#theorem(name: "Lagrange's Mean Value Theorem")[
  If $f in C[a, b]$ and $f in D(a, b)$, then there exists $xi in (a, b)$ such
  that
  $
    f'(xi) = (f(b) - f(a)) / (b - a).
  $
] <thm:lagrange-mvt>

#proof[
  *Auxiliary function.* Let
  $phi(x) = f(x) - f(a) - (f(b) - f(a)) / (b - a) dot (x - a)$. Then
  $phi in C[a, b]$, $phi in D(a, b)$, and $phi(a) = phi(b) = 0$. By Rolle's
  theorem there exists $xi in (a, b)$ with $phi'(xi) = 0$, i.e.,
  $f'(xi) = (f(b) - f(a)) / (b - a)$.
]

#proof[
  *Determinant form.* The auxiliary function may also be written as
  $
    Delta(x) = mat(b - a, x - a; f(b) - f(a), f(x) - f(a)),
  $
  twice the signed area of the triangle through $(a, f(a))$, $(b, f(b))$ and
  $(x, f(x))$. One checks $Delta(a) = Delta(b) = 0$, so Rolle's theorem yields
  $xi in (a, b)$ with $Delta'(xi) = 0$. Since
  $Delta'(x) = (b - a) f'(x) - (f(b) - f(a))$, the conclusion follows.
]

#note[
  The conclusion of Lagrange's theorem is usually called the *Lagrange
  formula*. Its equivalent forms, collectively known as the *finite increment
  formula*, are
  $
    f(b) - f(a) = f'(xi) (b - a) = f'(a + theta (b - a)) (b - a), quad theta in (0, 1),
  $
  or, increment-wise, $Delta y = f'(x + theta Delta x) Delta x$ with
  $theta in (0, 1)$.
]

#theorem(name: "Cauchy's Mean Value Theorem")[
  If $f, g in C[a, b]$, $f, g in D(a, b)$ and $g'(x) != 0$ for all $x in (a, b)$,
  then there exists $xi in (a, b)$ such that
  $
    (f'(xi)) / (g'(xi)) = (f(b) - f(a)) / (g(b) - g(a)).
  $
] <thm:cauchy-mvt>

#proof[
  First $g(b) != g(a)$; otherwise Rolle's theorem would give some
  $x in (a, b)$ with $g'(x) = 0$. Let
  $
    F(x) = f(x) - f(a) - (f(b) - f(a)) / (g(b) - g(a)) dot (g(x) - g(a)).
  $
  Then $F(a) = F(b) = 0$, and Rolle's theorem provides $xi in (a, b)$ with
  $F'(xi) = 0$, i.e.,
  $
    f'(xi) = (f(b) - f(a)) / (g(b) - g(a)) dot g'(xi),
  $
  which is the assertion after division by $g'(xi) != 0$.
]

#note[
  Cauchy's mean value theorem can be read as the parametric form of Lagrange's
  mean value theorem applied to the curve $(g(x), f(x))$.
]

#note[
  The following types of problems commonly appear in proofs related to
  intermediate values in differential calculus:
  + Prove the existence of a point $xi$ such that $F(xi, f(xi), f'(xi)) = 0$.
    Problems of this type are generally solved by constructing an auxiliary
    function and applying Rolle's theorem. The commonly used auxiliary
    functions include:

    #tex-table(
      ([Target equation], [Auxiliary function]),
      ([$xi f'(xi) + f(xi) = 0$], [$x f(x)$]),
      ([$xi f'(xi) + n f(xi) = 0$], [$x^n f(x)$]),
      ([$xi f'(xi) - f(xi) = 0$], [$f(x) / x$]),
      ([$f'(xi) + lambda f(xi) = 0$], [$e^(lambda x) f(x)$]),
      ([$f'(xi) + f(xi) = 0$], [$e^x f(x)$]),
      ([$f'(xi) - f(xi) = 0$], [$e^(-x) f(x)$]),
    )

  + Prove the existence of two points $xi, eta$ (i.e., two intermediate values)
    such that $F(xi, f(xi), f'(xi), eta, f(eta), f'(eta)) = 0$. These problems
    can be divided into the following categories:

    #terms(
      terms.item(
        [$xi != eta$],
        [Problems of this type usually occur on one and the same
          interval $[a, b]$, and employ theorems of *double* differentiation
          intermediate values such as the Lagrange mean value theorem or Cauchy's
          mean value theorem. The specific choice of auxiliary functions often
          includes terms like $xi$ and other variables determined after
          *decomposition*.],
      ),
      terms.item(
        [$xi = eta$],
        [Such problems cannot occur within one and the same interval
          $[a, b]$. They use double differentiation mean value theorems by
          *splitting* $[a, b]$ into two intervals $[a, c]$ and $[c, b]$, and
          applying the Lagrange mean value theorem separately to each interval.
          Here, the *selection* of $xi$ and $eta$ is key.],
      ),
    )

  + As a rule, when the conditions of a theorem involve additional constraints
    about *higher-order* derivatives, it is necessary to use Taylor's
    intermediate value theorem.
]

#example(name: "Boundedness from a Bounded Derivative")[
  Let $f in C[1, +oo)$, $f in D(1, +oo)$, and suppose $e^(-x^2) f'(x)$ is
  bounded on $(1, +oo)$. Then $x e^(-x^2) f(x)$ is also bounded on
  $(1, +oo)$.
] <ex:boundedness-mvt>

#proof[
  Write $abs(e^(-x^2) f'(x)) <= M$ on $(1, +oo)$. We first bound $e^(-x^2) f(x)$.
  For $x > 1$, applying Cauchy's mean value theorem to $f$ and $e^(x^2)$ on
  $[1, x]$ gives a point $xi in (1, x)$ with
  $
    abs(f(x) / e^(x^2)) <= (abs(f(x) - f(1))) / (e^(x^2) - e) + abs(f(1)) / e
    = abs(f'(xi)) / (2 xi e^(xi^2)) + abs(f(1)) / e
    <= M / 2 + abs(f(1)) / e.
  $
  Now apply Cauchy's mean value theorem to $x f(x)$ and $e^(x^2)$ on $[1, x]$:
  $
    abs(x f(x)) / e^(x^2) <= (abs(x f(x) - f(1))) / (e^(x^2) - e) + abs(f(1)) / e
    = abs(xi f'(xi) + f(xi)) / (2 xi e^(xi^2)) + abs(f(1)) / e.
  $
  Since $xi > 1$,
  $
    abs(xi f'(xi) + f(xi)) / (2 xi e^(xi^2))
    <= abs(f'(xi)) / (2 e^(xi^2)) + abs(f(xi)) / (2 e^(xi^2))
    <= M / 2 + 1 / 2 (M / 2 + abs(f(1)) / e),
  $
  using the bound on $e^(-xi^2) f(xi)$ obtained in the first step. Hence
  $abs(x f(x)) / e^(x^2) <= 3 M / 4 + 3 abs(f(1)) / (2 e)$, i.e.,
  $x e^(-x^2) f(x)$ is bounded.
]

#example(name: "A Determinant Identity via Cauchy")[
  Let $f in C[a, b] inter D(a, b)$ with $a b > 0$. Show that there exists
  $xi in (a, b)$ such that
  $
    1 / (b - a) mat(a, b; f(a), f(b)) = xi f'(xi) - f(xi).
  $
] <ex:determinant-identity>

#proof[
  Since $a b > 0$, the functions $phi(x) = f(x) / x$ and $psi(x) = 1 / x$ are
  continuous on $[a, b]$ and differentiable on $(a, b)$, with
  $psi'(x) = -1 / x^2 != 0$. By Cauchy's mean value theorem there exists
  $xi in (a, b)$ such that
  $
    (f(b) / b - f(a) / a) / (1 / b - 1 / a)
    = (phi'(xi)) / (psi'(xi))
    = ((xi f'(xi) - f(xi)) / xi^2) / (-1 / xi^2)
    = f(xi) - xi f'(xi).
  $
  The left-hand side equals $(a f(b) - b f(a)) / (a - b)$, so after moving the
  sign,
  $
    1 / (b - a) mat(a, b; f(a), f(b)) = xi f'(xi) - f(xi).
  $
]

#example(name: "A Second-Order Mean Value Relation")[
  Let $f in C[a, b] inter D^((2))((a, b))$. Show that there exists $eta in (a, b)$
  such that
  $
    f(b) + f(a) - 2 f((a + b) / 2) = ((b - a) / 2)^2 f''(eta).
  $
] <ex:second-order-mvt>

#proof[
  Set $g(x) = f(x) - f(x - (b - a) / 2)$, defined for
  $x in [(a + b) / 2, b]$. Then
  $g((a + b) / 2) = f((a + b) / 2) - f(a)$ and
  $g(b) = f(b) - f((a + b) / 2)$. Applying Lagrange's mean value theorem to
  $g$ on $[(a + b) / 2, b]$ yields a point $xi in ((a + b) / 2, b)$ with
  $
    f(b) - 2 f((a + b) / 2) + f(a)
    = g(b) - g((a + b) / 2)
    = g'(xi) dot (b - a) / 2
    = [f'(xi) - f'(xi - (b - a) / 2)] dot (b - a) / 2.
  $
  Since $xi - (b - a) / 2 > a$, applying Lagrange's mean value theorem once
  more to $f'$ on $[xi - (b - a) / 2, xi]$ gives $eta in (a, b)$ with
  $f'(xi) - f'(xi - (b - a) / 2) = f''(eta) dot (b - a) / 2$, which completes
  the proof.
]

#example(name: "A Differential Inequality Forces Zero")[
  Let $f in D[0, +oo)$ with $f(0) = 0$, and suppose there exists $A > 0$ such
  that $abs(f'(x)) <= A abs(f(x))$ for all $x in [0, +oo)$. Then $f(x) equiv 0$ for
  $x >= 0$.
] <ex:differential-inequality-zero>

#proof[
  *Step 1: $f$ vanishes on $[0, 1 / (2 A)]$.* Since $abs(f)$ is continuous, it
  attains a maximum $M$ at some $x_1 in [0, 1 / (2 A)]$. By Lagrange's mean
  value theorem there is $xi in (0, x_1)$ with
  $
    M = abs(f(x_1)) = abs(f(0) + f'(xi) x_1) = abs(f'(xi)) x_1 <= A abs(f(xi)) x_1
    <= A M dot 1 / (2 A) = M / 2.
  $
  Hence $M = 0$ and $f equiv 0$ on $[0, 1 / (2 A)]$.

  *Step 2: induction.* Suppose $f equiv 0$ on $[0, i / (2 A)]$. Repeating the
  argument of Step 1 on the interval $[i / (2 A), (i + 1) / (2 A)]$—now using
  $f(i / (2 A)) = 0$ as the base point—shows $f equiv 0$ there as well. By
  induction $f(x) equiv 0$ for all $x >= 0$.
]

#example(name: "Roots of the Legendre Polynomials")[
  The $n$-th Legendre polynomial is defined by
  $
    P_n (x) = 1 / (2^n n!) dot (dif^n) / (dif x^n) (x^2 - 1)^n quad (n = 0, 1, 2, dots).
  $
  Show that $P_n$ has exactly $n$ distinct real roots, all lying in $(-1, 1)$.
] <ex:legendre-roots>

#proof[
  Write $q_(2 n - m)(x) = (dif^m) / (dif x^m) (x^2 - 1)^n$ for the polynomial
  of degree $2 n - m$. By Leibniz's formula applied to
  $(x^2 - 1)^n = (x - 1)^n (x + 1)^n$, every term of $q_(2 n - m)$ contains the
  factors $(x - 1)$ and $(x + 1)$ whenever $m < n$; hence each
  $q_(2 n - m)$ ($m = 0, 1, dots, n - 1$) has the roots $plus.minus 1$.

  For $m = 0$, $q_(2 n) = (x^2 - 1)^n$ has exactly the two simple roots
  $plus.minus 1$. By Rolle's theorem $q'_(2 n)$ has a root $x_(11) in (-1, 1)$;
  applying Rolle's theorem again, $q'_(2 n - 1)$ has at least one root in each
  of $(-1, x_(11))$ and $(x_(11), 1)$, say $x_(21)$ and $x_(22)$. Induction on
  $m$ then shows that $q_(2 n - m)$ has at least $m + 2$ distinct roots in
  $[-1, 1]$:
  $
    -1, x_(m 1), x_(m 2), dots, x_(m m), 1 quad (m = 0, 1, dots, n - 1).
  $
  Taking $m = n - 1$, the polynomial $q_(n + 1)$ has at least $n + 1$ distinct
  roots in $[-1, 1]$. One further application of Rolle's theorem shows that
  $q_n = q'_(n + 1)$ has at least $n$ distinct roots in $(-1, 1)$. Since $q_n$
  has degree $n$, the fundamental theorem of algebra bounds its number of
  roots by $n$, so $q_n$---and hence $P_n$---has exactly $n$ distinct real
  roots, all of them in $(-1, 1)$.
]

The first few Legendre polynomials are
$
  P_0 (x) = 1, quad P_1 (x) = x, quad P_2 (x) = (3 x^2 - 1) / 2, quad
  P_3 (x) = (5 x^3 - 3 x) / 2.
$

#example(name: "Undetermined Coefficients and a Prescribed Third Derivative")[
  Let $f in C^((3))[-1, 1]$ with $f(-1) = 0$, $f(1) = 1$, and $f'(0) = 0$.
  Show that there exists $xi in (-1, 1)$ such that $f'''(xi) = 3$.
] <ex:undetermined-coefficients>

#proof[
  *Undetermined coefficients.* Set
  $
    F(x) = f(x) - 1 / 2 x^3 + a x^2 + b x + c,
  $
  so that $f'''(xi) = 3$ is equivalent to $F'''(xi) = 0$. It suffices to choose
  $a$, $b$, $c$ so that $F$ has enough zeros. Taking $c = -f(0)$ gives
  $F(0) = 0$; taking $a = f(0) - 1 / 2$ and $b = 0$ gives
  $
    F(1) = 1 - 1 / 2 + a + b + c = 0, quad F(-1) = 0 + 1 / 2 + a - b + c = 0.
  $
  Thus $F$ vanishes at the three distinct points $-1, 0, 1$. By Rolle's
  theorem there exist $eta_1 in (-1, 0)$ and $eta_2 in (0, 1)$ with
  $F'(eta_1) = F'(eta_2) = 0$. Moreover
  $
    F'(x) = f'(x) - 3 / 2 x^2 + 2 (f(0) - 1 / 2) x,
  $
  so $F'(0) = f'(0) = 0$, which gives $F'$ three distinct zeros
  $eta_1 < 0 < eta_2$. Rolle's theorem applied twice more yields two distinct
  zeros $zeta_1 in (eta_1, 0)$ and $zeta_2 in (0, eta_2)$ of $F''$, and finally
  a zero $xi in (zeta_1, zeta_2) subset (-1, 1)$ of $F'''$, i.e.,
  $f'''(xi) = 3$.
]

== Theorems about Derivatives // 关于导数的定理

#theorem(name: "Darboux's Intermediate Value Theorem for Derivatives")[
  If $f in D[a, b]$, then $f'$ has the intermediate value property: for every
  real number $k$ between $f'_+ (a)$ and $f'_- (b)$, there exists at least one
  $xi in [a, b]$ such that $f'(xi) = k$. In particular, if
  $f'_+ (a) dot f'_- (b) < 0$, then there exists $xi in (a, b)$ with
  $f'(xi) = 0$.
] <thm:darboux>

#proof[
  Let $F(x) = f(x) - k x$. Then $F in D[a, b]$ and
  $F'_+ (a) F'_- (b) <= 0$, since $k$ lies between $f'_+ (a)$ and $f'_- (b)$.

  If $F'_+ (a) F'_- (b) = 0$, then $F'_+ (a) = 0$ or $F'_- (b) = 0$, and we may
  take $xi = a$ or $xi = b$.

  If $F'_+ (a) F'_- (b) < 0$, suppose for instance $F'_+ (a) > 0$ and
  $F'_- (b) < 0$. By the sign-preserving property of limits there is
  $delta_1 > 0$ with $(F(x) - F(a)) / (x - a) > 0$, i.e., $F(x) > F(a)$, for
  $x in (a, a + delta_1)$; likewise there is $delta_2 > 0$ with
  $(F(x) - F(b)) / (x - b) < 0$, i.e., $F(x) > F(b)$, for
  $x in (b - delta_2, b)$. In particular $xi != a, b$. Since $F$ is continuous
  on $[a, b]$, it attains its maximum at some $xi in (a, b)$, and Fermat's
  lemma gives $F'(xi) = 0$, i.e., $f'(xi) = k$.
]

#theorem(name: "Limit of Derivatives Theorem")[
  If $f in C(U(x_0))$ and $f in D(accent(U, circle)(x_0))$, and
  $lim_(x -> x_0) f'(x) = A$, then $f$ is differentiable at $x_0$ and
  $f'(x_0) = A$.
] <thm:limit-of-derivative>

#proof[
  For $x in accent(U, circle)(x_0)$, Lagrange's mean value theorem applied on
  the interval between $x_0$ and $x$ provides a point $xi$ between $x_0$ and
  $x$ such that
  $
    (f(x) - f(x_0)) / (x - x_0) = f'(xi).
  $
  As $x -> x_0$, the point $xi$ is squeezed to $x_0$, so
  $
    f'(x_0) = lim_(x -> x_0) (f(x) - f(x_0)) / (x - x_0) = lim_(xi -> x_0) f'(xi) = A.
  $
]

#corollary(name: "Derivatives Have No Discontinuities of the First Kind")[
  If $f in D(a, b)$, then its derivative $f'$ can only have discontinuities of
  the second kind.
] <cor:derivative-second-kind>

#proof[
  Suppose $x_0 in (a, b)$ is a discontinuity of $f'$ which is not of the second
  kind; then the one-sided limits $f'(x_0^-)$ and $f'(x_0^+)$ exist and are
  finite. Since $f$ is continuous at $x_0$, the theorem on the limit of
  derivatives (applied one-sidedly) gives
  $
    f'(x_0^-) = f'_- (x_0), quad f'(x_0^+) = f'_+ (x_0),
  $
  while derivability of $f$ at $x_0$ gives
  $f'_- (x_0) = f'_+ (x_0) = f'(x_0)$. Hence $f'(x_0^-) = f'(x_0^+) = f'(x_0)$,
  i.e., $f'$ is continuous at $x_0$—a contradiction.
]

#example(name: "A Derivative with a Second-Kind Discontinuity")[
  For
  $
    f(x) = cases(x^2 sin(1\/x) quad & x != 0, 0 quad & x = 0),
  $
  the derivative is
  $
    f'(x) = cases(2 x sin(1\/x) - cos(1\/x) quad & x != 0, 0 quad & x = 0).
  $
  The limit $lim_(x -> 0) f'(x)$ does not exist, so $x = 0$ is a discontinuity
  of the second kind of $f'$.
] <ex:derivative-second-kind-discontinuity>

#example(name: "Constant Functions from Vanishing Derivatives")[
  (1) If $f in D(a, b)$ and $f'(x) equiv 0$ on $(a, b)$, then $f$ is constant
  on $(a, b)$.

  (2) If $f, g in C(I)$ and $f'(x) = g'(x)$ except at finitely many points,
  then $f(x) = g(x) + C$ on $I$ for some constant $C$.
] <ex:vanishing-derivative-constant>

#proof[
  (1) For any two points $x_1 < x_2$ in $(a, b)$, Lagrange's mean value theorem
  gives $f(x_2) - f(x_1) = f'(xi) (x_2 - x_1) = 0$, so $f$ takes the same value
  at any two points.

  (2) Let $F = f - g$, and let $x_1 < x_2 < dots < x_n$ be the (at most
  finitely many) points where possibly $F' != 0$. These points split $I$ into
  finitely many subintervals on each of which $F' equiv 0$, so by (1) $F$ is
  constant on each of them. Since $F$ is continuous on $I$, the constants agree
  across the junction points, and $F$ is constant on all of $I$.
]

#note[
  In fact, the hypothesis $lim_(x -> x_0) f'(x) = A$ already shows that
  $f in D(accent(U, circle)(x_0))$. The mnemonic for this theorem is:
  continuity + existence of the limit of the derivative $=>$ the derivative at
  the point exists and equals $A$.
]

== Taylor Theorem // 泰勒定理

=== L'Hôpital's Rule // 洛必达法则

#theorem(name: "L'Hôpital's Rule")[
  Let $f, g$ be differentiable on $(a, a + d]$ with $g'(x) != 0$ there, and
  suppose that $lim_(x -> a^+) f(x) = lim_(x -> a^+) g(x) = 0$, or that
  $lim_(x -> a^+) g(x) = oo$. If $lim_(x -> a^+) (f'(x)) / (g'(x))$ exists
  (finite or infinite), then
  $
    lim_(x -> a^+) (f(x)) / (g(x)) = lim_(x -> a^+) (f'(x)) / (g'(x)).
  $
] <thm:lhopital>

#caution[
  The rule requires $f$ and $g$ to be defined on a (one-sided) punctured
  neighborhood of the point in question. Moreover, the non-existence of
  $lim_(x -> a^+) (f'(x)) / (g'(x))$ says nothing about whether
  $lim_(x -> a^+) (f(x)) / (g(x))$ exists—it only means that the rule cannot
  be applied.
]

#proof[
  *Case 1: $f -> 0$ and $g -> 0$.* Extend $f$ and $g$ by
  $bar(f)(x) = cases(0 quad & x = a, f(x) quad & x > a)$ and likewise for
  $bar(g)$. Then $bar(f), bar(g) in C[a, a + d]$ and both are differentiable on
  $(a, a + d)$. For $x > a$, Cauchy's mean value theorem provides a point
  $xi in (a, x)$ with
  $
    (f(x)) / (g(x)) = (bar(f)(x) - bar(f)(a)) / (bar(g)(x) - bar(g)(a)) = (f'(xi)) / (g'(xi)).
  $
  As $x -> a^+$ we have $xi -> a^+$, so the right-hand side tends to
  $lim_(x -> a^+) (f'(x)) / (g'(x))$, which proves the claim.

  *Case 2: $g -> oo$.* Fix $x_0 in (a, a + d]$. For $x != x_0$,
  $
    (f(x)) / (g(x))
    = (f(x) - f(x_0)) / (g(x)) + (f(x_0)) / (g(x))
    = [1 - (g(x_0)) / (g(x))] dot (f(x) - f(x_0)) / (g(x) - g(x_0)) + (f(x_0)) / (g(x)).
  $
  Let $A = lim_(x -> a^+) (f'(x)) / (g'(x))$. Given $epsilon > 0$, choose
  $rho > 0$ such that $abs((f'(t)) / (g'(t)) - A) < epsilon$ whenever
  $0 < t - a < rho$, and set $x_0 = a + rho$. By Cauchy's mean value theorem,
  for every $x in (a, x_0)$ there is $xi in (x, x_0)$ with
  $(f(x) - f(x_0)) / (g(x) - g(x_0)) = (f'(xi)) / (g'(xi))$, hence
  $abs((f(x) - f(x_0)) / (g(x) - g(x_0)) - A) < epsilon$. Since
  $g(x) -> oo$ as $x -> a^+$, replacing $rho$ by some $delta in (0, rho)$
  ensures that for $0 < x - a < delta$,
  $abs(1 - (g(x_0)) / (g(x))) < 2$ and $abs((f(x_0)) / (g(x))) < epsilon$.
  Combining the estimates,
  $
    abs((f(x)) / (g(x)) - A) <= abs(1 - (g(x_0)) / (g(x))) dot abs((f(x) - f(x_0)) / (g(x) - g(x_0)) - A) + abs((f(x_0)) / (g(x))) < 3 epsilon,
  $
  which completes the proof.
]

#example(name: "A Limit from the Sum of a Function and Its Derivative")[
  Let $f in D(bb(R))$. If $lim_(x -> +oo) [f(x) + f'(x)] = A$, then
  $lim_(x -> +oo) f(x) = A$ and $lim_(x -> +oo) f'(x) = 0$.
] <ex:sum-function-derivative-limit>

#proof[
  Since $e^x -> oo$ as $x -> +oo$, L'Hôpital's rule (in the
  $oo \/ oo$ form) gives
  $
    lim_(x -> +oo) f(x)
    = lim_(x -> +oo) (e^x f(x)) / (e^x)
    = lim_(x -> +oo) (e^x f(x) + e^x f'(x)) / (e^x)
    = lim_(x -> +oo) [f(x) + f'(x)] = A.
  $
  Consequently
  $lim_(x -> +oo) f'(x) = lim_(x -> +oo) [f(x) + f'(x)] - lim_(x -> +oo) f(x) = A - A = 0$.
]

#note[
  More generally, if $lim_(x -> +oo) [f(x) + 1 / q f'(x)] = A$ for some
  $q > 0$, the same argument with $e^(q x)$ in place of $e^x$ yields
  $lim_(x -> +oo) f(x) = A$.
]

=== Taylor Formula // 泰勒公式

#theorem(name: "Taylor's Formula with Peano Remainder")[
  Let $f$ have an $n$-th derivative at $x_0$. Then there is a neighborhood of
  $x_0$ on which
  $
    f(x) = p_n (x) + r_n (x),
  $
  where
  $
    p_n (x) = f(x_0) + f'(x_0)(x - x_0) + (f''(x_0)) / (2!) (x - x_0)^2 + dots + (f^((n))(x_0)) / (n!) (x - x_0)^n
  $
  is the $n$-th Taylor polynomial of $f$ at $x_0$, and
  $r_n (x) = o((x - x_0)^n)$ as $x -> x_0$ is called the Peano remainder.
] <thm:taylor-peano>

#note[
  The hypothesis that $f^((n))(x_0)$ exists guarantees that $f$ is defined in
  some neighborhood of $x_0$ and that all derivatives $f^((k))$ with
  $k <= n - 1$ exist in that neighborhood; only $f^((n))$ is required at the
  single point $x_0$.
]

#proof[
  Set $r_n (x) = f(x) - sum_(k = 0)^n (f^((k))(x_0)) / (k!) (x - x_0)^k$; it
  suffices to show $r_n (x) = o((x - x_0)^n)$. Clearly
  $r_n (x_0) = r'_n (x_0) = dots = r_n^((n - 1))(x_0) = 0$. Applying
  L'Hôpital's rule repeatedly, each quotient satisfying the $0 \/ 0$
  hypothesis,
  $
    lim_(x -> x_0) (r_n (x)) / ((x - x_0)^n)
    = lim_(x -> x_0) (r'_n (x)) / (n (x - x_0)^(n - 1))
    = dots = lim_(x -> x_0) (r_n^((n - 1))(x)) / (n (n - 1) dots 2 (x - x_0)).
  $
  Since $r_n^((n - 1))(x) = f^((n - 1))(x) - f^((n - 1))(x_0) - f^((n))(x_0)(x - x_0)$,
  the last limit can be rewritten—without L'Hôpital, since $f^((n))$ may
  exist only at $x_0$—as
  $
    1 / n! lim_(x -> x_0) [(f^((n - 1))(x) - f^((n - 1))(x_0)) / (x - x_0) - f^((n))(x_0)]
    = 1 / n! [f^((n))(x_0) - f^((n))(x_0)] = 0,
  $
  where the final step uses the definition of $f^((n))(x_0)$.
]

#theorem(name: "Taylor's Formula with Lagrange Remainder")[
  Let $f^((n))$ be continuous on $[a, b]$ and differentiable on $(a, b)$.
  Then for any $x_0, x in [a, b]$,
  $
    f(x) = p_n (x) + r_n (x), quad
    r_n (x) = (f^((n + 1))(xi)) / ((n + 1)!) (x - x_0)^(n + 1),
  $
  where $p_n$ is the $n$-th Taylor polynomial of $f$ at $x_0$ and $xi$ lies
  strictly between $x_0$ and $x$.
] <thm:taylor-lagrange>

#note[
  For $n = 0$ this reduces to $f(x) = f(x_0) + f'(xi)(x - x_0)$, i.e., to
  Lagrange's mean value theorem.
]

#proof[
  Fix $x in [a, b]$ with $x != x_0$ and write $g(t) = (t - x_0)^(n + 1)$.
  The remainder $r_n (t) = f(t) - p_n (t)$ satisfies
  $r_n (x_0) = r'_n (x_0) = dots = r_n^((n))(x_0) = 0$, and likewise
  $g(x_0) = g'(x_0) = dots = g^((n))(x_0) = 0$. Applying Cauchy's mean value
  theorem $n + 1$ times,
  $
    (r_n (x)) / (g(x))
    = (r'_n (xi_1)) / ((n + 1)(xi_1 - x_0)^n)
    = (r''_n (xi_2)) / ((n + 1) n (xi_2 - x_0)^(n - 1))
    = dots = (r_n^((n))(xi_n)) / ((n + 1)! (xi_n - x_0))
    = (r_n^((n + 1))(xi)) / ((n + 1)!),
  $
  where each $xi_j$ lies strictly between its predecessor and $x$, so
  $x_0 < xi_n < xi < x$ (the order reverses if $x < x_0$). Since
  $r_n^((n + 1))(t) = f^((n + 1))(t)$ and $g(x) = (x - x_0)^(n + 1)$, this is
  the asserted formula.
]

#example(name: "A Third-Derivative Mean Value Formula")[
  Let $f in D^((3))[a, b]$. Show that there exists $c in (a, b)$ such that
  $
    f(b) = f(a) + f'((a + b) / 2)(b - a) + 1 / 24 f'''(c) (b - a)^3.
  $
] <ex:third-derivative-midpoint>

#proof[
  *Undetermined constant.* Let $k$ be the constant for which
  $
    f(b) = f(a) + f'((a + b) / 2)(b - a) + 1 / 24 k (b - a)^3;
  $
  it suffices to find $c in (a, b)$ with $f'''(c) = k$. Define
  $
    g(x) = f(x) - f(a) - f'((a + x) / 2)(x - a) + 1 / 24 k (x - a)^3,
  $
  so that $g(a) = g(b) = 0$. By Rolle's theorem there is $xi in (a, b)$ with
  $
    0 = g'(xi)
    = f'(xi) - f'((a + xi) / 2) - f''((a + xi) / 2) (xi - a) / 2 + 1 / 8 k (xi - a)^2.
  $
  On the other hand, expanding $f'(xi)$ about the midpoint $(a + xi) / 2$ by
  Taylor's formula with Lagrange remainder (second order) gives
  $
    f'(xi) = f'((a + xi) / 2) + f''((a + xi) / 2) (xi - a) / 2 + 1 / 2 f'''(c) ((xi - a) / 2)^2
  $
  for some $c$ between $(a + xi) / 2$ and $xi$. Substituting this into the
  equation above yields $0 = (xi - a)^2 / 8 dot [k - f'''(c)]$, hence
  $f'''(c) = k$.
]

=== Maclaurin Formula // 麦克劳林公式

Taylor's formula at $x_0 = 0$ is called the *Maclaurin formula*.

#lemma(name: "Derivative of the Taylor Polynomial")[
  If $f$ has $n + 2$ derivatives in some neighborhood of $x_0$, then the
  derivative of its $(n + 1)$-th degree Taylor polynomial is exactly the
  $n$-th degree Taylor polynomial of $f'$.
] <lem:taylor-polynomial-derivative>

Some common Maclaurin formulas are as follows:
$
  e^x = 1 + x / 1! + x^2 / 2! + x^3 / 3! + dots + x^n / n! + o(x^n), \
  ln(1 + x) = x - x^2 / 2 + x^3 / 3 - dots + (-1)^(n - 1) x^n / n + o(x^n), \
  sin x = x - x^3 / 3! + x^5 / 5! - dots + (-1)^(n - 1) (x^(2 n - 1)) / ((2 n - 1)!) + o(x^(2 n)), \
  cos x = 1 - x^2 / 2! + x^4 / 4! - dots + (-1)^n (x^(2 n)) / ((2 n)!) + o(x^(2 n + 1)), \
  arctan x = x - x^3 / 3 + x^5 / 5 - dots + (-1)^(n - 1) (x^(2 n - 1)) / (2 n - 1) + o(x^(2 n)), \
  arcsin x = x + 1 / 2 dot x^3 / 3 + (1 dot 3) / (2 dot 4) dot x^5 / 5 + dots + ((2 n - 1)!!) / ((2 n)!!) dot x^(2 n + 1) / (2 n + 1) + o(x^(2 n + 2)).
$

In particular,
$
  (1 + x)^alpha = sum_(k = 0)^n binom(alpha, k) x^k + o(x^n),
$
- if $alpha = n in bb(N)^+$, this is Newton's binomial formula
  $(1 + x)^n = 1 + binom(n, 1) x + binom(n, 2) x^2 + dots + binom(n, n) x^n$;
- if $alpha = 1 / 2$, then $(1 + x)^(1 / 2) = 1 + 1 / 2 x - 1 / 8 x^2 + dots$;
- if $alpha = -1$, then $(1 + x)^(-1) = 1 - x + x^2 - x^3 + dots$;
- if $alpha = -1 / 2$, then $(1 + x)^(-1 / 2) = 1 - 1 / 2 x + 3 / 8 x^2 - dots$.

#note(title: "Lagrange Remainders of the Common Formulas")[
  The same formulas with Lagrange remainder $r_n =
  (f^((n + 1))(theta x)) / ((n + 1)!) x^(n + 1)$, $theta in (0, 1)$, read:
  $
    e^x = sum_(k = 0)^n x^k / k! + (e^(theta x)) / ((n + 1)!) x^(n + 1),
  $
  $
    (1 + x)^alpha = sum_(k = 0)^n binom(alpha, k) x^k + binom(alpha, n + 1) x^(n + 1) (1 + theta x)^(alpha - n - 1).
  $
  In particular, for $alpha = plus.minus 1$,
  $
    1 / (1 + x) = 1 - x + x^2 - x^3 + dots + (-1)^n x^n + (-1)^(n + 1) x^(n + 1) / (1 + theta x)^(n + 2),
  $
  $
    1 / (1 - x) = 1 + x + x^2 + dots + x^n + x^(n + 1) / (1 - theta x)^(n + 2).
  $
]

=== Euler and Bernoulli Numbers // 欧拉数与伯努利数

#definition(name: "Euler Numbers")[
  The Euler numbers $E_n$ are defined by the Taylor series expansion of the
  hyperbolic secant function:
  $
    "sech" x = 2 / (e^x + e^(-x)) = sum_(n = 0)^oo E_n x^n / n!.
  $
  The odd-indexed Euler numbers are all zero, and the even-indexed ones have
  alternating signs. Some values are:
  $
    E_0 = 1, quad E_2 = -1, quad E_4 = 5, quad E_6 = -61, quad E_8 = 1385.
  $
] <def:euler-numbers>

#definition(name: "Bernoulli Numbers")[
  The Bernoulli numbers $B_n$ are defined by the Taylor series expansion of
  the function $x / (e^x - 1)$:
  $
    x / (e^x - 1) = sum_(n = 0)^oo B_n x^n / n!.
  $
  Some values are:
  $
    B_0 = 1, quad B_2 = 1 / 6, quad B_4 = -1 / 30, quad B_6 = 1 / 42, quad B_8 = -1 / 30.
  $
  Notably, all odd-indexed Bernoulli numbers except $B_1 = -1 / 2$ are zero.
] <def:bernoulli-numbers>

#note[
  Euler and Bernoulli numbers are widely used in number theory, combinatorics,
  and numerical analysis. For example, in the infinite series
  $
    sum_(n = 1)^oo 1 / n^(2 k) = (-1)^(k - 1) ((2 pi)^(2 k)) / (2 (2 k)!) B_(2 k), quad k in bb(N)^+,
  $
  the case $k = 1$ gives the famous Basel problem result
  $sum_(n = 1)^oo 1 / n^2 = pi^2 / 6$.
]

With the help of the Bernoulli numbers,
$
  tan x = sum_(n = 1)^oo ((-4)^n (1 - 4^n) B_(2 n)) / ((2 n)!) x^(2 n - 1)
  = x + x^3 / 3 + 2 / 15 x^5 + dots.
$

== Properties of Functions // 函数的性质

=== Monotonicity and Convexity // 单调性与凸性

#definition(name: "Convex Function")[
  A function $f$ is called *convex* on an interval $I$ if for any
  $x_1, x_2 in I$ and $t in [0, 1]$, the following inequality holds:
  $
    f(t x_1 + (1 - t) x_2) <= t f(x_1) + (1 - t) f(x_2).
  $
  If the inequality is strict for $x_1 != x_2$ and $t in (0, 1)$, then $f$ is
  called *strictly convex* on $I$. Conversely, if the inequality is reversed,
  then $f$ is called *concave* (or *concave down*) on $I$.
] <def:convex-function>

A related concept is that of *inflection points*: a point on the graph of a
function at which the concavity changes.

#figure(
  image("img/convex-function.svg", width: 95%),
  caption: [A convex function: the chord between any two points of the graph lies above the graph.],
) <fig:convex-function>

#theorem(name: "Equivalent Definitions of Convexity")[
  Besides the defining chord inequality, a function $f$ on an interval $I$ is
  convex under each of the following conditions:
  + *Jensen definition:* $f((x_1 + x_2) / 2) <= (f(x_1) + f(x_2)) / 2$ for
    all $x_1, x_2 in I$;
  + $f((x_1 + x_2 + dots + x_n) / n) <= (f(x_1) + f(x_2) + dots + f(x_n)) / n$
    for all $x_1, dots, x_n in I$;
  + the tangent line at every point of the graph lies below the graph.

  Statements (2) and (3) are equivalent. When $f$ is continuous, statements
  (1), (2), and (3) are equivalent. When $f$ is differentiable, all four
  statements are equivalent.
] <thm:equivalent-convexity>

#proof[
  *Step 1: (2) $<=>$ (3).* That (3) implies (2) is the case $n = 2$. For the
  converse, first prove (3) for $n = 2^k$ by repeated halving:
  $
       & f((x_1 + dots + x_(2^k)) / 2^k)
         = f(((x_1 + dots + x_(2^(k - 1))) / 2^(k - 1) + (x_(2^(k - 1) + 1) + dots + x_(2^k)) / 2^(k - 1)) / 2) \
    <= & 1 / 2 [f((x_1 + dots + x_(2^(k - 1))) / 2^(k - 1)) + f((x_(2^(k - 1) + 1) + dots + x_(2^k)) / 2^(k - 1))]
         <= (f(x_1) + dots + f(x_(2^k))) / 2^k,
  $
  so (3) holds for every $n = 2^k$. Then proceed by downward induction:
  assuming (3) for $n + 1$, set $A = (x_1 + dots + x_k) / k$, so that
  $A = (x_1 + dots + x_k + A) / (k + 1)$; applying (3) with $n + 1$ points
  $x_1, dots, x_k, A$ gives
  $
    f(A) <= (f(x_1) + dots + f(x_k) + f(A)) / (k + 1),
  $
  and after multiplying by $k + 1$, subtracting $f(A)$, and dividing by $k$,
  $
    f((x_1 + dots + x_k) / k) <= (f(x_1) + dots + f(x_k)) / k,
  $
  which is (3) for $n = k$.

  *Step 2: (1) $<=>$ (2) when $f$ is continuous.* That (1) implies (2) is
  the case $t = 1 / 2$. For the converse, combine (2) and (3) into the
  $n$-point Jensen inequality
  $f((x_1 + dots + x_n) / n) <= (f(x_1) + dots + f(x_n)) / n$. For a rational
  weight $t = m / n in (0, 1)$,
  $
    f(t x_1 + (1 - t) x_2)
    = f((m x_1 + (n - m) x_2) / n)
    <= (m f(x_1) + (n - m) f(x_2)) / n
    = t f(x_1) + (1 - t) f(x_2).
  $
  For an irrational $t in (0, 1)$, choose rational $t_j in (0, 1)$ with
  $t_j -> t$; by continuity of $f$,
  $
      & f(t x_1 + (1 - t) x_2)
        = f(lim_(j -> oo) [t_j x_1 + (1 - t_j) x_2]) \
    = & lim_(j -> oo) f(t_j x_1 + (1 - t_j) x_2)
        <= t f(x_1) + (1 - t) f(x_2),
  $
  which is (1).

  *Step 3: (4).* In the differentiable case, the equivalence of (4) with (1)
  follows from
  #link(<thm:derivative-criteria-monotonicity-convexity>)[the derivative criteria theorem] below, whose sufficiency
  proof shows that an increasing derivative forces every tangent line to lie
  below the graph, i.e., convexity.
]

#theorem(name: "Jensen's Inequality")[
  If $f$ is convex on an interval $I$, then for any
  $x_1, x_2, dots, x_n in I$ and any $t_1, t_2, dots, t_n > 0$ with
  $t_1 + t_2 + dots + t_n = 1$,
  $
    f(t_1 x_1 + t_2 x_2 + dots + t_n x_n) <= t_1 f(x_1) + t_2 f(x_2) + dots + t_n f(x_n).
  $
  In particular, when $t_1 = t_2 = dots = t_n = 1 / n$, it reduces to statement
  (3) of #link(<thm:equivalent-convexity>)[the theorem on equivalent characterizations of convexity]. The reversed inequality holds for
  concave functions.
] <thm:jensen>

#proof[
  Induction on $n$. The case $n = 1$ is trivial, and $n = 2$ is exactly the
  definition of convexity. Suppose the inequality holds for $n - 1$, and let
  $x_1, dots, x_n in I$ with weights $t_1, dots, t_n > 0$,
  $sum_(i = 1)^n t_i = 1$. Set
  $
    mu = t_n, quad bar(x) = (sum_(i = 1)^(n - 1) t_i x_i) / (1 - mu),
  $
  so that $sum_(i = 1)^(n - 1) t_i / (1 - mu) = 1$ and
  $sum_(i = 1)^n t_i x_i = (1 - mu) bar(x) + mu x_n$. By convexity,
  $
    f(sum_(i = 1)^n t_i x_i) <= (1 - mu) f(bar(x)) + mu f(x_n),
  $
  and the induction hypothesis applied with weights $t_i / (1 - mu)$ gives
  $f(bar(x)) <= sum_(i = 1)^(n - 1) t_i f(x_i) / (1 - mu)$. Combining the two
  estimates yields the assertion.
]

#note(title: "A Taylor Proof When $f in D^((2))(I)$")[
  Let $bar(x) = sum_(i = 1)^n t_i x_i$. Taylor's formula with Lagrange
  remainder at $bar(x)$ gives, for each $i$,
  $
    f(x_i) = f(bar(x)) + f'(bar(x))(x_i - bar(x)) + 1 / 2 f''(xi_i)(x_i - bar(x))^2,
  $
  with $xi_i$ between $x_i$ and $bar(x)$. Multiplying by $t_i$ and summing,
  the linear terms cancel since $sum_(i = 1)^n t_i (x_i - bar(x)) = 0$, and
  the quadratic terms are non-negative, whence Jensen's inequality.
]

Next, we present derivative-based criteria for monotonicity and convexity:

#theorem(name: "Derivative Criteria for Monotonicity and Convexity")[
  + If $f in D(I)$, then $f$ is increasing (decreasing) on $I$ if and only if
    $f'(x) >= 0$ ($f'(x) <= 0$) for all $x in I$.
  + If $f in D^((2))(I)$, then $f$ is convex (concave) on $I$ if and only if
    $f''(x) >= 0$ ($f''(x) <= 0$) for all $x in I$.
] <thm:derivative-criteria-monotonicity-convexity>

#proof[
  (1) *Sufficiency.* For $x_1 < x_2$ in $I$, Lagrange's mean value theorem
  gives $f(x_2) - f(x_1) = f'(xi)(x_2 - x_1)$ with $xi in (x_1, x_2)$. If
  $f' >= 0$ on $I$, then $f(x_2) - f(x_1) >= 0$; if $f' > 0$ except possibly
  at finitely many points, the difference is even $> 0$, giving strict
  monotonicity. *Necessity.* If $f$ is increasing, then for
  $x, x_0 in I$ with $x != x_0$ the difference quotient
  $(f(x_0) - f(x)) / (x_0 - x) >= 0$; letting $x_0 -> x$ yields
  $f'(x) >= 0$ on $I$.

  (2) *Sufficiency.* Since $f'' >= 0$, the function $f'$ is increasing on
  $I$. Let $x_1 < x_2$ in $I$ and $x_0 = lambda x_1 + (1 - lambda) x_2$ with
  $lambda in (0, 1)$, so that $x_1 < x_0 < x_2$. By Lagrange's mean value
  theorem on $[x_1, x_0]$ and $[x_0, x_2]$, there exist $eta_1 in (x_1, x_0)$
  and $eta_2 in (x_0, x_2)$ with
  $
    f(x_1) - f(x_0) = f'(eta_1)(x_1 - x_0), quad
    f(x_2) - f(x_0) = f'(eta_2)(x_2 - x_0).
  $
  Since $f'$ is increasing, $f'(eta_1) <= f'(x_0) <= f'(eta_2)$; as
  $x_1 - x_0 < 0 < x_2 - x_0$, this gives
  $
    f(x_1) >= f(x_0) + f'(x_0)(x_1 - x_0), quad
    f(x_2) >= f(x_0) + f'(x_0)(x_2 - x_0).
  $
  Multiplying these by $lambda$ and $1 - lambda$ respectively and adding, the
  linear terms cancel because
  $lambda (x_1 - x_0) + (1 - lambda)(x_2 - x_0) = 0$, whence
  $lambda f(x_1) + (1 - lambda) f(x_2) >= f(x_0) = f(lambda x_1 + (1 - lambda) x_2)$:
  $f$ is convex. *Necessity.* By convexity, for $x in I$ and
  $Delta x > 0$ with $x plus.minus Delta x in I$,
  $
    (f(x + Delta x) + f(x - Delta x)) / 2 >= f(x),
  $
  i.e., $f(x + Delta x) - f(x) >= f(x) - f(x - Delta x)$. For $x_1 < x_2$ in
  $I$ put $Delta x_n = (x_2 - x_1) / n$ and iterate:
  $
    f(x_2) - f(x_2 - Delta x_n)
    >= f(x_2 - Delta x_n) - f(x_2 - 2 Delta x_n)
    >= dots >= f(x_1 + Delta x_n) - f(x_1),
  $
  hence
  $
    (f(x_2) - f(x_2 - Delta x_n)) / (Delta x_n) >= (f(x_1 + Delta x_n) - f(x_1)) / (Delta x_n).
  $
  Letting $n -> oo$ gives $f'(x_2) >= f'(x_1)$, so $f'$ is increasing and
  therefore $f'' >= 0$ on $I$.
]

#note[
  If $f'(x) > 0$ ($f''(x) > 0$) for all $x in I$, then $f$ is strictly
  increasing (strictly convex) on $I$. Even though the condition weakens to
  holding except at finitely many points, the conclusion of strict
  monotonicity (convexity) still holds. For example, $f(x) = x^3$ is strictly
  increasing on $bb(R)$ despite $f'(0) = 0$.
]

#theorem(name: "Inflection Point Criteria")[
  Let $f$ be twice differentiable on $(x_0 - delta, x_0) union (x_0, x_0 + delta)$.
  If $f''$ has opposite signs on $(x_0 - delta, x_0)$ and
  $(x_0, x_0 + delta)$, then $(x_0, f(x_0))$ is an inflection point of the
  curve $y = f(x)$; if the signs agree, it is not. Conversely, if $f$ is
  twice differentiable on $(x_0 - delta, x_0 + delta)$ and $(x_0, f(x_0))$ is
  an inflection point, then $f''(x_0) = 0$.
] <thm:inflection-points>

#note[
  When searching for inflection points, one must consider not only the points
  where $f''(x) = 0$ but also the points where $f''$ does not exist.
]

=== Argmax and Argmin // 最大值点与最小值点

#definition(name: "Stationary Point")[
  Stationary points are points where the first derivative of a function is
  *zero or non-existent*.
] <def:stationary-point>

Stationary points can be classified into three types:

#terms(
  terms.item([Argmax and argmin points], [Points where the function attains its local maximum or minimum values.]),
  terms.item([Inflection points], [Points where the function changes concavity.]),
  terms.item([Trivial points], [Points that are neither local maxima nor local minima.]),
)

=== Asymptote // 渐近线

#definition(name: "Asymptotes of a Curve")[
  If the distance from the point $(x, f(x))$ of the curve $y = f(x)$ to the
  line $y = a x + b$ tends to $0$ as $x -> +oo$ (or $x -> -oo$), then
  $y = a x + b$ is called an asymptote of the curve: a *horizontal asymptote*
  when $a = 0$, and an *oblique asymptote* otherwise.

  The line $y = a x + b$ is an asymptote of the curve $y = f(x)$ if and only
  if $lim_(x -> plus.minus oo) [f(x) - (a x + b)] = 0$ (the limit being taken
  in the direction under consideration), in which case
  $
    a = lim_(x -> plus.minus oo) (f(x)) / x, quad b = lim_(x -> plus.minus oo) [f(x) - a x].
  $
  If the relation holds as $x -> oo$ in both directions at once, the same
  line is asymptotic to the curve in both directions.

  Besides, if $lim_(x -> a^+) f(x) = plus.minus oo$ or
  $lim_(x -> a^-) f(x) = plus.minus oo$, then the vertical line $x = a$ is
  called a *vertical asymptote* of the curve.
] <def:asymptote>

== Applications // 应用

The criteria for extreme points and the boundedness estimates below are the
standard tools for analysing the local and global behaviour of functions.

=== Extreme Value Tests // 极值点判定

All extreme points of a function must lie among the points where
$f'(x) = 0$ (the stationary points) and the points where $f'$ does not exist.

#theorem(name: "Criteria for Extreme Points")[
  Let $f$ be defined in a neighborhood of $x_0$ and continuous at $x_0$.

  *First criterion.* Suppose $f in D((x_0 - delta, x_0) union (x_0, x_0 + delta))$
  for some $delta > 0$:
  - if $f' >= 0$ on $(x_0 - delta, x_0)$ and $f' <= 0$ on
    $(x_0, x_0 + delta)$, then $x_0$ is a local maximum point;
  - if $f' <= 0$ on $(x_0 - delta, x_0)$ and $f' >= 0$ on
    $(x_0, x_0 + delta)$, then $x_0$ is a local minimum point;
  - if $f'$ has the same sign on both sides, then $x_0$ is not an extreme
    point.

  *Second criterion.* Suppose $f'(x_0) = 0$ and $f''(x_0)$ exists:
  - if $f''(x_0) < 0$, then $x_0$ is a local maximum point;
  - if $f''(x_0) > 0$, then $x_0$ is a local minimum point;
  - if $f''(x_0) = 0$, the criterion is inconclusive.

  *Third criterion.* Suppose $f$ has $n + 1$ continuous derivatives in a
  neighborhood of $x_0$ and
  $f'(x_0) = f''(x_0) = dots = f^((n))(x_0) = 0$ with
  $f^((n + 1))(x_0) != 0$:
  - if $n$ is even, then $x_0$ is not an extreme point;
  - if $n$ is odd, then $x_0$ is a strict extreme point: a strict local
    minimum when $f^((n + 1))(x_0) > 0$, and a strict local maximum when
    $f^((n + 1))(x_0) < 0$.
] <thm:extreme-point-criteria>

#note[
  When $f''$ is continuous at $x_0$, the second criterion is the third
  criterion with $n = 1$.
]

#proof[
  We prove the third criterion. Taylor's formula with Peano remainder at
  $x_0$ gives
  $
    f(x) = f(x_0) + (f^((n + 1))(x_0)) / ((n + 1)!) (x - x_0)^(n + 1) + o((x - x_0)^(n + 1)),
  $
  hence
  $
    f(x) - f(x_0) = [(f^((n + 1))(x_0)) / ((n + 1)!) + (o((x - x_0)^(n + 1))) / ((x - x_0)^(n + 1))] (x - x_0)^(n + 1).
  $
  The bracket tends to $(f^((n + 1))(x_0)) / ((n + 1)!)$ as $x -> x_0$, so on
  a sufficiently small neighborhood it has the sign of
  $f^((n + 1))(x_0)$. If $n$ is even, then $n + 1$ is odd, so
  $(x - x_0)^(n + 1)$ changes sign across $x_0$ and so does
  $f(x) - f(x_0)$: the point $x_0$ is not an extreme point. If $n$ is odd,
  then $(x - x_0)^(n + 1) > 0$ on a punctured neighborhood, so
  $f(x) - f(x_0)$ keeps the sign of $f^((n + 1))(x_0)$ throughout: a strict
  local minimum when $f^((n + 1))(x_0) > 0$ and a strict local maximum when
  $f^((n + 1))(x_0) < 0$.
]

=== Estimates of Bounds // 界的估计

#note[
  A typical problem of this type is to bound $f'$ using bounds for $f$ and
  $f''$.
]

#example(name: "Bounding the Derivative on [0, 1]")[
  Let $f in D^((2))[0, 1]$ with $abs(f(x)) <= A$ and $abs(f''(x)) <= B$ on $[0, 1]$.
  Show that $abs(f'(x)) <= 2 A + 1 / 2 B$ for all $x in [0, 1]$.
] <ex:bound-derivative-0-1>

#proof[
  Fix $c in [0, 1]$. Taylor's formula with Lagrange remainder (first order)
  at $c$ gives, for $x in [0, 1]$,
  $
    f(x) = f(c) + f'(c)(x - c) + 1 / 2 f''(xi)(x - c)^2,
  $
  with $xi$ between $x$ and $c$. In particular,
  $
    f(0) = f(c) - f'(c) c + 1 / 2 f''(xi_1) c^2, quad
    f(1) = f(c) + f'(c)(1 - c) + 1 / 2 f''(xi_2)(1 - c)^2
  $
  with $xi_1, xi_2 in [0, 1]$. Subtracting the first identity from the
  second,
  $
    f'(c) = f(1) - f(0) - 1 / 2 [f''(xi_2)(1 - c)^2 - f''(xi_1) c^2],
  $
  hence, since $(1 - c)^2 + c^2 <= 1 - c + c = 1$,
  $
    abs(f'(c)) <= abs(f(1)) + abs(f(0)) + 1 / 2 [abs(f''(xi_2)) (1 - c)^2 + abs(f''(xi_1)) c^2] <= 2 A + 1 / 2 B.
  $
  Since $c$ was arbitrary, the claim follows.
]

#example(name: "A Landau-Type Inequality")[
  Let $f in D^((2))(-oo, +oo)$ with $M_0 = sup_(x in bb(R)) abs(f(x)) < +oo$ and
  $M_2 = sup_(x in bb(R)) abs(f''(x)) < +oo$. Then
  $M_1 = sup_(x in bb(R)) abs(f'(x)) < +oo$ and $M_1^2 <= 2 M_0 M_2$.
] <ex:landau-inequality>

#proof[
  Taylor's formula with Lagrange remainder gives, for $h > 0$,
  $
    f(x + h) = f(x) + f'(x) h + 1 / 2 f''(xi) h^2, quad
    f(x - h) = f(x) - f'(x) h + 1 / 2 f''(eta) h^2,
  $
  with $xi$ between $x$ and $x + h$, and $eta$ between $x$ and $x - h$.
  Subtracting and rearranging,
  $
    2 f'(x) h = f(x + h) - f(x - h) - 1 / 2 [f''(xi) - f''(eta)] h^2,
  $
  hence
  $
    2 abs(f'(x)) h <= 2 M_0 + h^2 M_2, quad "i.e." quad abs(f'(x)) <= M_0 / h + h M_2 / 2 quad "for every" h > 0.
  $
  If $M_0 = 0$ then $f equiv 0$ and hence $f' equiv 0$; if $M_2 = 0$, letting
  $h -> oo$ in the estimate forces $f' equiv 0$. In both cases the claim is
  trivial. Otherwise choose $h = sqrt(2 M_0 / M_2)$, which minimizes the
  right-hand side, to obtain $abs(f'(x)) <= sqrt(2 M_0 M_2)$ for every $x$;
  taking the supremum over $x$ yields $M_1 <= sqrt(2 M_0 M_2)$, i.e.,
  $M_1^2 <= 2 M_0 M_2$.
]

#example(name: "The Derivative Vanishes at Infinity")[
  Let $phi in D^((2))[0, +oo)$. If $lim_(x -> +oo) phi(x)$ exists and
  $phi''$ is bounded on $[0, +oo)$, then $lim_(x -> +oo) phi'(x) = 0$.
] <ex:derivative-vanishes-infinity>

#proof[
  Write $A = lim_(x -> +oo) phi(x)$ and let $M > 0$ with
  $abs(phi''(x)) <= M$. For $h > 0$,
  $
    phi(x + h) = phi(x) + phi'(x) h + 1 / 2 phi''(xi) h^2,
  $
  so
  $
    abs(phi'(x)) <= 1 / h [abs(phi(x + h) - A) + abs(A - phi(x))] + 1 / 2 M h.
  $
  Given $epsilon > 0$, first choose $h > 0$ so small that
  $M h / 2 < epsilon / 2$; fixing this $h$, choose $X > 0$ so large that
  $1 / h [abs(phi(x + h) - A) + abs(A - phi(x))] < epsilon / 2$ for all
  $x > X$. Then $abs(phi'(x)) < epsilon$ for all $x > X$, which proves the
  claim.
]

// B5: ch05 Indefinite Integral（不定积分）——P1-1/R5：扩为 5 节

= Indefinite Integral // 不定积分

== Antiderivatives and Indefinite Integrals // 原函数与不定积分

The differential calculus asks: given a function, find its derivative. The
theory of the indefinite integral asks the inverse question: given the
derivative, recover the original function.

#definition(name: "Antiderivative and Indefinite Integral")[
  Let $f$ be defined on an interval $I$. If there exists a function $F$ such
  that
  $ F'(x) = f(x) quad "or equivalently" quad dif F(x) = f(x) dif x $
  for all $x in I$, then $F$ is called an *antiderivative* of $f$ on $I$. The
  totality of all antiderivatives of $f$ is called the *indefinite integral*
  of $f$, denoted by
  $ integral f(x) dif x, $
  where $integral$ is the integral sign, $f(x)$ is the integrand, and $x$ is
  the variable of integration.
] <def:indefinite-integral>

If $F$ is one antiderivative of $f$ on $I$, then so is $F + C$ for any
constant $C$; conversely, any two antiderivatives of $f$ differ only by a
constant on $I$, since a function with vanishing derivative on an interval is
constant. Hence the indefinite integral is the whole family
$ integral f(x) dif x = F(x) + C, $
and in each formula below the constant $C$ denotes an arbitrary constant that
may differ from line to line.

#proposition(name: "Linearity of the Indefinite Integral")[
  If $f$ and $g$ have antiderivatives on $I$, then for any constants
  $k_1, k_2$, the function $k_1 f + k_2 g$ also has an antiderivative on $I$,
  and
  $ integral [k_1 f(x) + k_2 g(x)] dif x = k_1 integral f(x) dif x + k_2 integral g(x) dif x. $
] <prop:linearity-integrals>

#proof[
  Differentiating the right-hand side gives $k_1 f(x) + k_2 g(x)$, so it is
  an antiderivative of $k_1 f + k_2 g$. The identity should be understood as
  saying that the two sides represent the same *family* of functions: the two
  arbitrary constants on the right coalesce into a single one. In particular,
  when $k_1 = k_2 = 0$, the right-hand side is understood as the constant
  $C$.
]

== Basic Integration Formulas // 基本积分公式

The following table collects the antiderivatives that occur most frequently;
they should be memorized. Here and below $a$ denotes a positive constant with
$a != 1$, and $C$ is an arbitrary constant.

#tex-table(
  ([Integral], [Result]),
  ([$integral a dif x$], [$a x + C$]),
  ([$integral x^n dif x$], [$(x^(n + 1)) / (n + 1) + C$ #h(1em) ($n != -1$)]),
  ([$integral (dif x) / x$], [$ln abs(x) + C$]),
  ([$integral e^x dif x$], [$e^x + C$]),
  ([$integral a^x dif x$], [$(a^x) / (ln a) + C$]),
  ([$integral ln x dif x$], [$x ln x - x + C$]),
  ([$integral sin x dif x$], [$-cos x + C$]),
  ([$integral cos x dif x$], [$sin x + C$]),
  ([$integral tan x dif x$], [$-ln abs(cos x) + C$]),
  ([$integral cot x dif x$], [$ln abs(sin x) + C$]),
  ([$integral sec x dif x$], [$ln abs(sec x + tan x) + C$]),
  ([$integral csc x dif x$], [$ln abs(csc x - cot x) + C$]),
  ([$integral sec x tan x dif x$], [$sec x + C$]),
  ([$integral csc x cot x dif x$], [$-csc x + C$]),
  ([$integral sec^2 x dif x$], [$tan x + C$]),
  ([$integral csc^2 x dif x$], [$-cot x + C$]),
  ([$integral (dif x) / sqrt(a^2 - x^2)$], [$arcsin(x / a) + C$]),
  ([$integral (-dif x) / sqrt(a^2 - x^2)$], [$arccos(x / a) + C$]),
  ([$integral (dif x) / (a^2 + x^2)$], [$(1 / a) arctan(x / a) + C$]),
  ([$integral (-dif x) / (a^2 + x^2)$], [$(1 / a) "arccot"(x / a) + C$]),
  ([$integral (dif x) / (x^2 - a^2)$], [$(1 / (2 a)) ln abs((x - a) / (x + a)) + C$]),
  ([$integral (dif x) / sqrt(x^2 + a^2)$], [$ln abs(x + sqrt(x^2 + a^2)) + C$]),
  ([$integral (dif x) / sqrt(x^2 - a^2)$], [$ln abs(x + sqrt(x^2 - a^2)) + C$ #h(1em) ($x > a$ or $x < -a$)]),
  ([$integral sinh x dif x$], [$cosh x + C$]),
  ([$integral cosh x dif x$], [$sinh x + C$]),
)

Each entry is verified directly by differentiation.

== Two Common Integration Methods // 两种常用积分法

#definition(name: "Substitution Method")[
  *First substitution (differential assembling).* If
  $integral f(u) dif u = F(u) + C$ and $u = u(x)$ is differentiable, then
  $ integral f(u(x)) u'(x) dif x = F(u(x)) + C. $

  *Second substitution (inverse substitution).* If $integral f(x) dif x$
  exists, $x = x(t)$ is differentiable and admits an inverse $t = t(x)$, and
  $ integral f(x(t)) x'(t) dif t = F(t) + C, $
  then
  $ integral f(x) dif x = F(t(x)) + C. $
] <def:substitution-method>

#definition(name: "Integration by Parts")[
  Let $u(x)$ and $v(x)$ be differentiable, and suppose that at least one of
  $u(x) v'(x)$ and $u'(x) v(x)$ has an antiderivative. Then
  $ integral u(x) v'(x) dif x = u(x) v(x) - integral v(x) u'(x) dif x, $
  or, written with differentials,
  $ integral u dif v = u v - integral v dif u. $
] <def:integration-by-parts>

#note[
  In applying integration by parts, the classical mnemonic ranks the function
  types as *inverse trigonometric -- logarithmic -- power -- trigonometric --
  exponential*: a function standing later in this list is preferentially
  taken together with $dif x$ to play the role of $dif v$.
]

Some common substitutions are as follows:

#terms(
  terms.item(
    [Trigonometric substitution],
    [When restoring variables, auxiliary right triangles are often utilized.
      - $sqrt(a^2 - x^2)$: take $x = a sin t$ or $x = a cos t$;
      - $sqrt(a^2 + x^2)$: take $x = a tan t$ or $x = a sinh t$;
      - $sqrt(x^2 - a^2)$: take $x = a sec t$ or $x = a cosh t$.
    ],
  ),
  terms.item(
    [Irrational substitution],
    [If the integrand contains $root(x, n)$, use the substitution
      $t = root(x, n)$; if it contains
      $root((alpha x + beta) / (gamma x + delta), n)$, use
      $t = root((alpha x + beta) / (gamma x + delta), n)$.],
  ),
  terms.item(
    [Reciprocal substitution],
    [If the degree of the numerator in $x$ is lower than that of the
      denominator, use the substitution $x = 1 / t$ to reduce the degree.],
  ),
)

#example(name: "Elementary Trigonometric Integrals")[
  Compute $integral tan x dif x$ and $integral sec x dif x$.
] <ex:tangent-secant-integrals>

#proof[
  Assemble the differential of the denominator:
  $ integral tan x dif x = integral (sin x)/(cos x) dif x = - integral ((cos x)')/(cos x) dif x = - ln abs(cos x) + C. $
  For the secant, multiply numerator and denominator by $cos x$, substitute
  $u = sin x$, and split $1 / (1 - u^2)$ into partial fractions
  $1 / (1 - u^2) = 1 / 2 (1 / (1 - u) + 1 / (1 + u))$:
  $
      & integral (dif x)/(cos x)
        = integral (cos x dif x)/(cos^2 x)
        = integral ((sin x)')/(1 - sin^2 x) dif x \
    = & 1 / 2 ln ((1 + sin x)/(1 - sin x)) + C
        = ln abs((1 + sin x)/(cos x)) + C
        = ln abs(sec x + tan x) + C.
  $
]

#example(name: "A Quadratic Radical by Sine Substitution")[
  Compute $integral sqrt(a^2 - x^2) dif x$.
] <ex:sqrt-a2-minus-x2>

#proof[
  Take $x = a sin t$ with $t in (-pi/2, pi/2)$, so that
  $dif x = a cos t dif t$ and $sqrt(a^2 - x^2) = a cos t$. Then
  $
    integral sqrt(a^2 - x^2) dif x
    = a^2 integral cos^2 t dif t
    = a^2 / 2 integral (1 + cos 2t) dif t
    = a^2 / 2 (t + (sin 2t) / 2) + C.
  $
  Restoring $t = arcsin(x / a)$ and
  $sin 2t = 2 sin t cos t = (2 x sqrt(a^2 - x^2)) / a^2$ gives
  $ integral sqrt(a^2 - x^2) dif x = x / 2 sqrt(a^2 - x^2) + a^2 / 2 arcsin(x / a) + C. $
]

#example(name: "A Quadratic Radical Solved by Parts")[
  Compute $integral sqrt(x^2 + a^2) dif x$; the integral of
  $sqrt(x^2 - a^2)$ is handled analogously.
] <ex:sqrt-x2-plus-a2>

#proof[
  Integrate by parts with $u = sqrt(x^2 + a^2)$, $dif v = dif x$:
  $
    integral sqrt(x^2 + a^2) dif x
    = x sqrt(x^2 + a^2) - integral (x^2 dif x)/(sqrt(x^2 + a^2))
    = x sqrt(x^2 + a^2) - integral ((x^2 + a^2) - a^2)/(sqrt(x^2 + a^2)) dif x
  $
  $
    = x sqrt(x^2 + a^2) - integral sqrt(x^2 + a^2) dif x + a^2 integral (dif x)/(sqrt(x^2 + a^2)).
  $
  The unknown integral reappears on the right, so solving for it as an
  equation and using the table entry
  $integral (dif x)/(sqrt(x^2 + a^2)) = ln abs(x + sqrt(x^2 + a^2))$ yields
  $ integral sqrt(x^2 + a^2) dif x = 1 / 2 (x sqrt(x^2 + a^2) + a^2 ln abs(x + sqrt(x^2 + a^2))) + C. $
]

#example(name: "A Recurrence from Integration by Parts")[
  Let $I_n = integral (dif x) / (x^2 + a^2)^n$ with $n >= 1$. Then
  $
    I_1 = 1 / a arctan(x / a) + C, quad
    I_n = (2n - 3) / (2 a^2 (n - 1)) I_(n - 1) + x / (2 a^2 (n - 1) (x^2 + a^2)^(n - 1)) quad (n >= 2).
  $
] <ex:recurrence-in>

#proof[
  The case $n = 1$ is a table entry. For $n >= 2$, write
  $a^2 = (x^2 + a^2) - x^2$:
  $
    a^2 I_n
    = integral ((x^2 + a^2) - x^2)/(x^2 + a^2)^n dif x
    = I_(n - 1) - integral (x^2 dif x)/(x^2 + a^2)^n.
  $
  For the last integral, integrate by parts with $u = x$ and
  $dif v = x (dif x) / (x^2 + a^2)^n$, for which
  $v = - 1 / (2 (n - 1) (x^2 + a^2)^(n - 1))$:
  $
    integral (x^2 dif x)/(x^2 + a^2)^n
    = - x / (2 (n - 1) (x^2 + a^2)^(n - 1)) + 1 / (2 (n - 1)) I_(n - 1).
  $
  Substituting back and dividing by $a^2$ gives the recurrence.
]

#example(name: "A Quartic Denominator by Pairing")[
  Compute $integral (dif x) / (1 + x^4)$.
] <ex:pairing-fourth-degree>

#proof[
  Pair the integral with $N(x) = integral (x^2 dif x) / (1 + x^4)$ and divide
  numerators and denominators by $x^2$. For the difference,
  $
    M(x) - N(x)
    = integral (1 - x^2)/(1 + x^4) dif x
    = - integral (1 - 1 / x^2)/(x^2 + 1 / x^2) dif x
    = - integral (dif (x + 1 / x)) / ((x + 1 / x)^2 - 2)
  $
  $
    = - 1 / (2 sqrt(2)) ln ((x^2 - sqrt(2) x + 1)/(x^2 + sqrt(2) x + 1)) + C_1,
  $
  where $dif (x + 1 / x) = (1 - 1 / x^2) dif x$ was used. For the sum,
  $
    M(x) + N(x)
    = integral (1 + x^2)/(1 + x^4) dif x
    = integral (1 + 1 / x^2)/(x^2 + 1 / x^2) dif x
    = integral (dif (x - 1 / x)) / ((x - 1 / x)^2 + 2)
    = 1 / sqrt(2) arctan((x^2 - 1) / (sqrt(2) x)) + C_2.
  $
  Solving this linear system for
  $M(x) = integral (dif x) / (1 + x^4)$:
  $
    integral (dif x) / (1 + x^4)
    = 1 / (4 sqrt(2)) ln ((x^2 + sqrt(2) x + 1)/(x^2 - sqrt(2) x + 1))
    + 1 / (2 sqrt(2)) arctan((x^2 - 1) / (sqrt(2) x)) + C.
  $
  The formula holds on $(0, +oo)$ and on $(-oo, 0)$ separately, with the
  constant adjusted on each interval, since the arctangent term jumps at
  $x = 0$.
]

== Integration of Rational Functions // 有理函数的积分

A *rational function* is a quotient of two polynomials. By polynomial
division, every rational function is the sum of a polynomial and a *proper*
rational fraction (one whose numerator has smaller degree than its
denominator). Polynomials integrate term by term, so it suffices to integrate
proper fractions.

#theorem(name: "Integration of Rational Functions")[
  Let $p / q$ be a proper rational fraction with real coefficients, and let
  the denominator factor over $bb(R)$ as
  $ q(x) = product_(k = 1)^i (x - alpha_k)^(m_k) dot product_(k = 1)^j (x^2 + 2 xi_k x + eta_k^2)^(n_k), $
  where the quadratic factors are irreducible ($eta_k^2 > xi_k^2$) and
  pairwise coprime. Then $p / q$ admits a unique decomposition into partial
  fractions
  $
    p(x) / q(x)
    = sum_(k = 1)^i sum_(r = 1)^(m_k) lambda_(k r) / (x - alpha_k)^r
    + sum_(k = 1)^j sum_(r = 1)^(n_k) (mu_(k r) x + nu_(k r)) / (x^2 + 2 xi_k x + eta_k^2)^r
  $
  with real constants. Consequently, the integration of any rational function
  reduces to two types only:
  $
    integral (dif x) / (x - alpha)^n = cases(
      ln abs(x - alpha) + C quad & n = 1,
      - 1 / ((n - 1) (x - alpha)^(n - 1)) + C quad & n >= 2,
    )
  $
  and
  $ integral (mu x + nu) / (x^2 + 2 xi x + eta^2)^r dif x. $
  The latter is reduced, by completing the square
  $x^2 + 2 xi x + eta^2 = (x + xi)^2 + (eta^2 - xi^2)$ and splitting
  $mu x + nu = mu (x + xi) + (nu - mu xi)$, to linear terms integrated
  directly and to the power recursion of
  #link(<ex:recurrence-in>)[the recurrence example].
] <thm:rational-integration>

#theorem(name: "Chebyshev's Theorem")[
  The integral of the *binomial differential*
  $ integral x^m (a + b x^n)^p dif x quad (m, n, p in bb(Q)) $
  can be reduced to the integral of a rational function --- that is, computed
  in elementary terms --- if and only if one of the following holds:
  + $p in bb(Z)$: substitute $x = t^N$, where $N$ is the common denominator
    of the fractions $m$ and $n$;
  + $(m + 1) / n in bb(Z)$: substitute $a + b x^n = t^N$, where $N$ is the
    denominator of the fraction $p$;
  + $(m + 1) / n + p in bb(Z)$: substitute $a x^(-n) + b = t^N$, where $N$ is
    the denominator of the fraction $p$.
] <thm:chebyshev>

== Integration of Trigonometric Rational Functions // 三角有理函数的积分

A *trigonometric rational function* is a quotient of polynomials in $sin x$
and $cos x$, written $R(sin x, cos x)$.

#theorem(name: "Universal Trigonometric Substitution")[
  For any rational function $R$, the substitution $t = tan(x / 2)$
  rationalizes the integrand:
  $
    sin x = (2 t)/(1 + t^2), quad
    cos x = (1 - t^2)/(1 + t^2), quad
    dif x = (2 dif t)/(1 + t^2),
  $
  so that
  $
    integral R(sin x, cos x) dif x
    = integral R((2 t)/(1 + t^2), (1 - t^2)/(1 + t^2)) (2 dif t)/(1 + t^2),
  $
  which is the integral of a rational function of $t$.
] <thm:universal-substitution>

#proof[
  These identities are the double-angle formulas rewritten: with
  $t = tan(x / 2)$ one has
  $sin x = (2 tan(x / 2)) / (1 + tan^2(x / 2))$ and
  $cos x = (1 - tan^2(x / 2)) / (1 + tan^2(x / 2))$; differentiating
  $x = 2 arctan t$ gives $dif x = (2 dif t) / (1 + t^2)$.
]
= Definite Integral // 定积分

== Riemann Integral // Riemann积分

The definite integral is motivated by the computation of areas of curved
regions: partition the domain, sum the areas of approximating rectangles, and
take a limit as the partition is refined.

#definition(name: "Riemann Integral")[
  Let $f(x)$ be a bounded function defined on $[a, b]$. Take any set of
  division points ${x_i}_(i=0)^n$ on $[a, b]$ to form a partition
  $P: a = x_0 < x_1 < dots.c < x_n = b$, and choose arbitrary points
  $xi_i in [x_(i-1), x_i]$. Denote the length of the sub-interval
  $[x_(i-1), x_i]$ as $Delta x_i = x_i - x_(i-1)$, and let
  $lambda = max_(1 <= i <= n) (Delta x_i)$. If the limit
  $ lim_(lambda -> 0) sum_(i=1)^n f(xi_i) Delta x_i $
  exists, and its value is independent of the partition $P$ and of the choice
  of the points $xi_i$, then $f(x)$ is said to be *Riemann integrable* on
  $[a, b]$.

  The summation
  $ S_n = sum_(i=1)^n f(xi_i) Delta x_i $
  is called the *Riemann sum*, and its limit $I$ is called the *definite
  integral* of $f(x)$ on $[a, b]$, denoted by
  $ I = integral_a^b f(x) dif x, $
  where $a$ and $b$ are called the lower and upper limits of the definite
  integral, respectively.

  Alternatively, the definition can be expressed as:
  $
    exists I, forall epsilon > 0, exists delta > 0, "s.t." forall P
    (lambda = max_(1 <= i <= n) (Delta x_i) < delta), forall {xi_i}:
    abs(sum_(i=1)^n f(xi_i) Delta x_i - I) < epsilon.
  $
] <def:riemann-integral>

#note[
  The construction of the Riemann integral follows the scheme
  partition $->$ intermediate points $->$ summation $->$ take the limit.
]

#proposition(name: "Basic Facts on Integrable Functions")[
  Let $f$ be Riemann integrable on $[a, b]$.
  1. *Uniqueness*: the limit of the Riemann sums is unique.
  2. *Boundedness*: $f$ is bounded on $[a, b]$.
] <prop:integrable-basic-facts>

#proof[
  1. If both $I_1$ and $I_2$ were limits of the Riemann sums, then for any
    partition fine enough the same Riemann sum $S_n$ would satisfy both
    $abs(S_n - I_1) < epsilon / 2$ and $abs(S_n - I_2) < epsilon / 2$, whence
    $abs(I_1 - I_2) < epsilon$ for all $epsilon > 0$, i.e. $I_1 = I_2$. This is
    the same argument as for the uniqueness of limits of sequences.
  2. Suppose, for contradiction, that $f$ is unbounded on $[a, b]$. Take
    $epsilon = 1$ in the definition: there is $delta > 0$ such that for every
    partition $P$ with $lambda < delta$ and every choice of intermediate
    points,
    $ abs(I) - 1 < abs(sum_(i=1)^n f(xi_i) Delta x_i) < abs(I) + 1. $
    Fix such a partition and suppose $f$ is unbounded on the first
    sub-interval $[x_0, x_1]$ (the argument is identical for any other one).
    Then $xi_1 in [x_0, x_1]$ can be chosen so that
    $ abs(f(xi_1) Delta x_1) > abs(I) + abs(sum_(j=2)^n f(xi_j) Delta x_j) + 1. $
    Writing $I_1 = abs(sum_(j=2)^n f(xi_j) Delta x_j)$ for brevity, we get
    $
      abs(I) + 1 > abs(sum_(j=1)^n f(xi_j) Delta x_j)
      >= abs(f(xi_1) Delta x_1) - I_1 > abs(I) + I_1 + 1 - I_1 = abs(I) + 1,
    $
    a contradiction.
]

#note[
  Bounded functions need not be Riemann integrable: the Dirichlet function
  $
    cases(D_1(x) = 1 quad & x in QQ, D_1(x) = 0 quad & x "irrational")
  $
  is bounded but not integrable, since every Riemann sum equals either $1$
  or $0$ depending on the choice of intermediate points.
]

=== Darboux Sums // Darboux和

#definition(name: "Darboux Sums")[
  Let the supremum and infimum of $f(x)$ on $[a, b]$ be $M$ and $m$,
  respectively, so that clearly $m <= f(x) <= M$. Let the supremum and
  infimum of $f(x)$ on $[x_(i-1), x_i]$ be $M_i$ and $m_i$
  ($i = 1, 2, dots.c, n$), respectively, i.e.
  $
    M_i = sup {f(x) | x in [x_(i-1), x_i]}, quad
    m_i = inf {f(x) | x in [x_(i-1), x_i]}.
  $

  After fixing the partition $P$, define the sums
  $
    overline(S)(P) = sum_(i=1)^n M_i Delta x_i, quad
    underline(S)(P) = sum_(i=1)^n m_i Delta x_i,
  $
  which are called the *Darboux upper sum* and the *Darboux lower sum*
  corresponding to the partition $P$, respectively.
] <def:darboux-sums>

#proposition(name: "Properties of Darboux Sums")[
  1. $underline(S)(P) <= sum_(i=1)^n f(xi_i) Delta x_i <= overline(S)(P)$.
  2. If a new partition is formed by adding division points to the original
    one, then the upper sum does not increase and the lower sum does not
    decrease.
  3. Let $bold(overline(S))$ denote the set of Darboux upper sums and
    $bold(underline(S))$ the set of Darboux lower sums. For any
    $overline(S)(P_1) in bold(overline(S))$,
    $underline(S)(P_2) in bold(underline(S))$, it always holds that
    $ m(b - a) <= underline(S)(P_2) <= overline(S)(P_1) <= M(b - a). $
  4. Let $L = inf {overline(S)(P) | overline(S)(P) in bold(overline(S))}$ and
    $l = sup {underline(S)(P) | underline(S)(P) in bold(underline(S))}$,
    which are called the *upper integral* and the *lower integral*,
    respectively. It always holds that $l <= L$.
  5. (*Darboux's theorem*) For any $f in B[a, b]$ it always holds that
    $
      lim_(lambda -> 0) overline(S)(P) = L, quad
      lim_(lambda -> 0) underline(S)(P) = l.
    $
] <prop:darboux-sums>

#proof[
  Statement (1) is immediate from the definition, and (4) follows from (3)
  upon taking infimum and supremum.

  *Proof of (2).* Let $P$ be a partition with division points
  ${x_i}_(i=1)^n$, and let $P'$ be obtained from $P$ by inserting a single
  new point $x' in (x_(i-1), x_i)$. Let $M'_i, M''_i$ be the suprema of $f$
  on $[x_(i-1), x']$ and $[x', x_i]$ respectively; then clearly
  $M'_i <= M_i$ and $M''_i <= M_i$, whence
  $ M'_i (x' - x_(i-1)) + M''_i (x_i - x') <= M_i (x' - x_(i-1)) + M_i (x_i - x') = M_i (x_i - x_(i-1)). $
  All other terms of $overline(S)(P')$ coincide with those of
  $overline(S)(P)$, so $overline(S)(P') <= overline(S)(P)$; the statement for
  lower sums is analogous. Repeated insertion yields the general claim.

  *Proof of (3).* Any partition of $[a, b]$ can be viewed as arising from the
  trivial partition $a = x_0 < x_1 = b$ by inserting division points, so by
  (2) we get $m(b - a) <= underline(S)(P_2)$ and
  $overline(S)(P_1) <= M(b - a)$. For the middle inequality: if $P_1 = P_2$
  it holds with equality; otherwise, let $P$ be the common refinement of
  $P_1$ and $P_2$; by (2),
  $ underline(S)(P_2) <= underline(S)(P) <= overline(S)(P) <= overline(S)(P_1). $

  *Proof of (5).* We prove the statement for upper sums; the lower case is
  analogous. Suppose first $M > m$ (for $M = m$ the function is constant and
  all sums equal $M(b-a)$).
  + Since $L$ is the infimum of $bold(overline(S))$, for any $epsilon > 0$
    there exists $overline(S)(P') in bold(overline(S))$ with
    $L <= overline(S)(P') < L + epsilon / 2$, where
    $P': a = x'_0 < x'_1 < dots.c < x'_p = b$.
  + Take
    $
      delta = min {Delta x'_1, Delta x'_2, dots.c, Delta x'_p,
        epsilon / (2(p-1)(M-m))}.
    $
  + Let $P: a = x_0 < x_1 < dots.c < x_n = b$ be any partition with
    $lambda = max_(1 <= i <= n) (Delta x_i) < delta$.
  + Insert the points ${x'_j}_(j=0)^p$ into ${x_i}_(i=1)^n$ (i.e. merge
    $P'$ into $P$) to form a new partition $P^*$. Since $P^*$ refines both
    $P$ and $P'$, statement (2) gives
    $overline(S)(P^*) <= overline(S)(P)$ and $overline(S)(P^*) <= overline(S)(P')$.
    Classify the intervals of $P$ into two types:
    - $(x_(i-1), x_i)$ contains none of the inserted points: the
      corresponding terms of $overline(S)(P)$ and $overline(S)(P^*)$ are then
      both $M_i Delta x_i$;
    - $(x_(i-1), x_i)$ contains an inserted point: there are at most $p - 1$
      such intervals, since only $x'_1, dots.c, x'_(p-1)$ can lie in the
      interior. Moreover, since $Delta x_i < delta <= Delta x'_j$ for all
      $i, j$, each of these intervals contains exactly one inserted point
      $x'_j$: two of them, say $x'_j, x'_(j+1)$, would force
      $Delta x_i > x'_(j+1) - x'_j = Delta x'_(j+1) >= delta$, a
      contradiction. For such an interval the difference of the
      corresponding terms is at most
      $
        M_i (x_i - x_(i-1)) - [M'_i (x'_j - x_(i-1)) + M''_i (x_i - x'_j)]
        <= (M - m) (x_i - x_(i-1)) < (M - m) delta,
      $
      where $M'_i, M''_i$ are the suprema of $f$ on the two sub-intervals cut
      out by $x'_j$.
    Summing over the intervals of the second type,
    $ overline(S)(P) - overline(S)(P^*) < (p - 1)(M - m) delta <= epsilon / 2. $
    Therefore
    $
      0 <= overline(S)(P) - L = [overline(S)(P) - overline(S)(P^*)]
      + [overline(S)(P^*) - overline(S)(P')] + [overline(S)(P') - L]
      < epsilon / 2 + 0 + epsilon / 2 = epsilon.
    $
    This proves $lim_(lambda -> 0) overline(S)(P) = L$.
]

=== The Riemann-Stieltjes Integral // Riemann-Stieltjes积分

#definition(name: "Riemann-Stieltjes Integral")[
  Let $alpha$ be a bounded, monotonically increasing function on $[a, b]$.
  For every partition $P$ of $[a, b]$, let
  $Delta alpha_i = alpha(x_i) - alpha(x_(i-1))$ (clearly $Delta alpha_i >= 0$).
  For a bounded real function $f(x)$ on $[a, b]$, define the Stieltjes upper
  and lower sums
  $
    overline(S)(P, alpha) = sum_(i=1)^n M_i Delta alpha_i, quad
    underline(S)(P, alpha) = sum_(i=1)^n m_i Delta alpha_i,
  $
  and the upper and lower integrals
  $
    L = inf {overline(S)(P, alpha) | overline(S)(P, alpha) in bold(overline(S))},
    quad
    l = sup {underline(S)(P, alpha) | underline(S)(P, alpha) in bold(underline(S))},
  $
  where $bold(overline(S))$ and $bold(underline(S))$ are the sets of
  Stieltjes upper and lower sums, respectively. If $L = l$, then
  $ integral_a^b f(x) dif alpha(x) = L = l, $
  and $f(x)$ is said to be *Riemann-Stieltjes integrable* on $[a, b]$ with
  respect to $alpha$, or simply Stieltjes integrable.
] <def:riemann-stieltjes-integral>

When $alpha(x) = x$, this reduces to the Riemann integral. However, in
general $alpha(x)$ need not even be continuous. The properties of Darboux
sums carry over verbatim to Stieltjes sums.

== Integrability Criteria // 可积性判据

#theorem(name: "Integrability Criteria")[
  A bounded function $f(x)$ is Riemann integrable on $[a, b]$ if and only if
  one of the following equivalent conditions holds.

  1. *First criterion (equality of upper and lower integrals)*: with the
    notation of #link(<prop:darboux-sums>)[Darboux sums],
    $
      forall P (lambda = max_(1 <= i <= n) (Delta x_i) < delta):
      lim_(lambda -> 0) overline(S)(P) = L = l
      = lim_(lambda -> 0) underline(S)(P).
    $
  2. *Second criterion (vanishing of the oscillation sum)*: letting
    $omega_i = M_i - m_i$ denote the oscillation of $f(x)$ on
    $[x_(i-1), x_i]$, the sum of oscillations tends to zero:
    $
      lim_(lambda -> 0) sum_(i=1)^n omega_i Delta x_i = 0
      quad (lambda = max_(1 <= i <= n) (Delta x_i)).
    $
    - *Corollary 1*: continuous functions on closed intervals are
      integrable.
    - *Corollary 2*: monotonic functions on closed intervals are
      integrable.
  3. *Third criterion (small oscillation partition)*: for every
    $epsilon > 0$ there exists a partition $P$ such that
    $ sum_(i=1)^n omega_i Delta x_i < epsilon. $
    - *Corollary 1*: the total length of the sub-intervals on which the
      oscillation cannot be made arbitrarily small can be made arbitrarily
      small, i.e. for all $epsilon, eta > 0$ there exists $P$ such that
      $ sum_(omega_i >= eta) Delta x_i < epsilon. $
    - *Corollary 2*: bounded functions with only finitely many
      discontinuities on a closed interval are integrable.
] <thm:integrability-criteria>

#proof[
  *First criterion.* ($==>=$) By the definition of Darboux sums, for every
  partition $P$,
  $ underline(S)(P) <= sum_(i=1)^n f(xi_i) Delta x_i <= overline(S)(P). $
  If $lim_(lambda -> 0) overline(S)(P) = lim_(lambda -> 0) underline(S)(P) = I$,
  then taking the limit squeezes the Riemann sum to $I$, so $f$ is integrable
  with integral $I$. ($==>=$) Suppose $f$ is integrable with integral $I$.
  Given $epsilon > 0$, take $delta > 0$ as in the definition and fix a
  partition $P$ with $lambda < delta$. Since $M_i$ is the supremum of $f$ on
  $[x_(i-1), x_i]$, we may choose $xi_i$ with
  $0 <= M_i - f(xi_i) < epsilon / (2(b-a))$; then
  $abs(sum_(i=1)^n f(xi_i) Delta x_i - I) < epsilon / 2$. Moreover,
  $
    abs(overline(S)(P) - sum_(i=1)^n f(xi_i) Delta x_i)
    = sum_(i=1)^n [M_i - f(xi_i)] Delta x_i
    < epsilon / (2(b-a)) dot (b-a) = epsilon / 2.
  $
  Hence
  $abs(overline(S)(P) - I) <= abs(sum f(xi_i) Delta x_i - I) + abs(overline(S)(P) - sum f(xi_i) Delta x_i) < epsilon$,
  i.e. $lim_(lambda -> 0) overline(S)(P) = I$; the lower sum is treated
  identically.

  *Second criterion.* By the first criterion it suffices to observe that
  $
    sum_(i=1)^n omega_i Delta x_i
    = sum_(i=1)^n (M_i - m_i) Delta x_i
    = overline(S)(P) - underline(S)(P)
    -> limits L - l.
  $
  The limit vanishes exactly when $L = l$.

  *Corollary 1 (continuity).* A continuous function on $[a, b]$ is uniformly
  continuous (Heine-Cantor theorem, #link(<thm:cantor-theorem>)[Heine-Cantor]). Given
  $epsilon > 0$, choose $delta > 0$ with $abs(f(x) - f(y)) < epsilon / (b-a)$
  whenever $abs(x - y) < delta$; for any partition with $lambda < delta$ we have
  $omega_i < epsilon / (b - a)$, whence
  $sum omega_i Delta x_i < epsilon$.

  *Corollary 2 (monotonicity).* Suppose $f$ is increasing (the other case is
  analogous); then $omega_i = f(x_i) - f(x_(i-1))$ and
  $
    sum_(i=1)^n omega_i Delta x_i <= lambda sum_(i=1)^n omega_i
    = lambda [f(b) - f(a)],
  $
  since every $Delta x_i <= lambda$. Taking
  $lambda < epsilon / (f(b) - f(a))$ makes the sum $< epsilon$. (If
  $f(b) = f(a)$ then $f$ is constant and the claim is trivial.)

  *Third criterion.* ($==>$) This is immediate from the second criterion.
  ($<==$) Suppose that for some partition
  $P': a = x'_0 < dots.c < x'_p = b$ we have
  $overline(S)(P') - underline(S)(P') < epsilon / 3$. Take
  $
    delta = min {Delta x'_1, dots.c, Delta x'_p,
      epsilon / (3(p-1)(M-m))}
  $
  (as in Darboux's theorem we may assume $M > m$). Let
  $P: a = x_0 < dots.c < x_n = b$ be any partition with $lambda < delta$, and
  let $P^*$ be the common refinement of $P$ and $P'$. Repeating the estimates
  from the proof of Darboux's theorem, the terms of
  $overline(S)(P) - overline(S)(P^*)$ and of
  $underline(S)(P^*) - underline(S)(P)$ coming from intervals containing an
  inserted point add up to less than $epsilon / 3$ each, while refinement
  never increases upper sums nor decreases lower sums, so
  $
    overline(S)(P^*) - overline(S)(P') <= 0, quad
    underline(S)(P') - underline(S)(P^*) <= 0.
  $
  Therefore
  $
       & 0 \
    <= & overline(S)(P) - underline(S)(P) \
     = & [overline(S)(P) - overline(S)(P^*)] + [overline(S)(P^*) - overline(S)(P')]
         + [overline(S)(P') - underline(S)(P')] + [underline(S)(P') - underline(S)(P^*)]
         + [underline(S)(P^*) - underline(S)(P)] \
     < & epsilon / 3 + 0 + epsilon / 3 + 0 + epsilon / 3 = epsilon.
  $
  Since $sum omega_i Delta x_i = overline(S)(P) - underline(S)(P)$, the second
  criterion yields integrability.

  *Corollary 1 (small total length of large oscillation).* Assume
  $m <= f <= M$ (the case $M = m$ being trivial). ($<==$) For
  $epsilon > 0$ set $epsilon' = epsilon / (2(M - m))$ and
  $eta = epsilon / (2(b - a))$. By hypothesis there is $P$ with
  $sum_(omega_i >= eta) Delta x_i < epsilon'$, and then
  $
    sum_(i=1)^n omega_i Delta x_i
    = sum_(omega_i >= eta) omega_i Delta x_i + sum_(omega_i < eta) omega_i Delta x_i
    <= (M - m) sum_(omega_i >= eta) Delta x_i + eta sum_(omega_i < eta) Delta x_i
    < (M - m) epsilon' + eta (b - a) < epsilon.
  $
  By the third criterion $f$ is integrable. ($==>$) By the third criterion,
  for all $epsilon, eta > 0$ there is $P$ with
  $sum omega_i Delta x_i < epsilon eta$. Then
  $
    eta sum_(omega_i >= eta) Delta x_i
    <= sum_(omega_i >= eta) omega_i Delta x_i
    <= sum_(i=1)^n omega_i Delta x_i < epsilon eta,
  $
  hence $sum_(omega_i >= eta) Delta x_i < epsilon$.

  *Corollary 2 (finitely many discontinuities).* Let
  $x_1 < dots.c < x_k$ be the discontinuity points of $f$ and let
  $omega = M - m$ be the oscillation of $f$ on $[a, b]$; if $omega = 0$ then
  $f$ is constant and integrable, so assume $omega > 0$. Given $epsilon > 0$,
  take the $x_j$ as division points of a partition and enclose each $x_j$ in
  an open interval, the total length of all these intervals being
  $< epsilon / (2 omega)$. Refine the partition so that every sub-interval
  meeting one of these neighborhoods lies inside it; the total length of the
  sub-intervals of this first class is then $< epsilon / (2 omega)$, and on
  them $omega_i <= omega$. On every remaining (closed) sub-interval $f$ is
  continuous, and there are finitely many of them, so $f$ is uniformly
  continuous on their union: after further refinement,
  $omega_i < epsilon / (2(b - a))$ there. Splitting the oscillation sum,
  $
    sum_(i=1)^n omega_i Delta x_i
    <= omega dot epsilon / (2 omega) + epsilon / (2(b-a)) dot (b - a)
    = epsilon,
  $
  and the third criterion gives integrability.
]

#note(title: "Techniques for Proving Integrability")[
  1. If $sum_(i=1)^n omega_i$ is bounded, use
    $sum_(i=1)^n omega_i Delta x_i <= (b - a) sum_(i=1)^n omega_i$ (as in
    the proof of integrability of monotone functions);
  2. Prove $omega_i < epsilon$ for every $i$, whence
    $sum omega_i Delta x_i < epsilon sum Delta x_i = epsilon (b - a)$;
  3. Split the oscillation sum
    $sum omega_i Delta x_i = sum' omega_i Delta x_i + sum'' omega_i Delta x_i$,
    where $omega_i < epsilon / (b - a)$ in the first sum, while the total
    length of the sub-intervals entering the second sum is
    $< epsilon / Omega$, with $Omega$ the oscillation of $f$ on the whole
    interval;
  4. If $omega_i^f <= omega_i^g$ on each sub-interval (the oscillations of
    $f$ and $g$), integrability of $g$ implies integrability of $f$ (e.g.
    of $abs(f)$ from that of $f$).
]

#example(name: "The Riemann Function is Integrable")[
  Prove that the Riemann function
  $ R(x) = cases(1/q quad & x = p/q "in lowest terms", 0 quad & x "irrational") $
  is Riemann integrable on $[0, 1]$.
] <ex:riemann-function-integrable>

#proof[
  Given $epsilon > 0$, the condition $R(x) = 1/q >= epsilon / 2$ forces
  $q <= 2 / epsilon$, so only finitely many points of $[0, 1]$ satisfy
  $R(x) > epsilon / 2$; call them $x_1, dots.c, x_k$. Take
  $delta = epsilon / (4k)$ and a partition $P$ with $lambda < delta$. Split
  the oscillation sum $sum omega_i Delta x_i = sum' omega_i Delta x_i + sum'' omega_i Delta x_i$,
  where $sum'$ runs over the sub-intervals containing one of the points
  $x_1, dots.c, x_k$ and $sum''$ over the rest. On the sub-intervals counted
  by $sum'$ we have $omega_i <= 1$, and there are at most $2k$ of them, so
  $sum' omega_i Delta x_i <= 2k lambda < epsilon / 2$. On the remaining
  sub-intervals every point satisfies $R(x) < epsilon / 2$, so
  $omega_i <= epsilon / 2$ and
  $sum'' omega_i Delta x_i <= (epsilon / 2) sum'' Delta x_i <= epsilon / 2$.

  Hence $sum omega_i Delta x_i < epsilon$, and the third criterion gives
  integrability.
]

#example(name: "Pointwise Vanishing Implies Zero Integral")[
  Suppose that at every point of $[a, b]$ the function $f$ has limit $0$.
  Prove that $f in R[a, b]$ and $integral_a^b f(x) dif x = 0$.
] <ex:pointwise-vanishing>

#proof[
  Fix $x_0 in [a, b]$. Since $lim_(x -> x_0) f(x) = 0$, for every
  $epsilon_1 > 0$ there is $delta_(x_0) > 0$ such that
  $abs(f(x)) < epsilon_1$ for all $x in accent(U, circle)(x_0, delta_(x_0))$.
  The open family $union.big_(x_0 in [a,b]) U(x_0, delta_(x_0))$ covers $[a, b]$,
  so by the Heine-Borel theorem it admits a finite subcover; consequently,
  outside a finite set $x_1, dots.c, x_r$ we have $abs(f(x)) < epsilon_1$
  throughout $[a, b]$.

  Now let $epsilon > 0$, take $epsilon_1 = epsilon / (4(b-a))$, and choose
  $M > max{f(x_1), dots.c, f(x_r), epsilon_1}$ so large that
  $abs(f(x)) <= M$ on all of $[a, b]$. Take a partition $P$ for which the total
  length of the sub-intervals containing some exceptional point
  $x_1, dots.c, x_r$ is $< epsilon / (4M)$ — possible since there are only
  finitely many of them — and split
  $sum omega_i Delta x_i = sum' omega_i Delta x_i + sum'' omega_i Delta x_i$
  accordingly. On the first class $omega_i <= 2M$, so
  $sum' omega_i Delta x_i <= 2M dot epsilon / (4M) = epsilon / 2$; on the
  second class $omega_i <= 2 epsilon_1$, so
  $sum'' omega_i Delta x_i <= 2 epsilon_1 (b - a) = epsilon / 2$. Hence
  $sum omega_i Delta x_i <= epsilon$ for arbitrarily small $epsilon$, which
  proves integrability.

  Finally, for any $epsilon > 0$ only finitely many points satisfy
  $abs(f(x)) >= epsilon$; choosing all intermediate points outside this finite
  set gives $abs(sum f(xi_i) Delta x_i) < epsilon (b - a)$, hence
  $lim_(lambda -> 0) sum_(i=1)^n f(xi_i) Delta x_i = 0$ and
  $integral_a^b f(x) dif x = 0$.
]

=== Lebesgue's Theorem // Lebesgue定理

#definition(name: "Null Set")[
  A set $E subset RR$ is called a *null set* (or a set of measure zero) if
  for any $epsilon > 0$ there exists a countable collection of open intervals
  ${I_n | n in NN^*}$ such that
  $ E subset union.big_(i=1)^oo I_n quad "and" quad sum_(i=1)^oo abs(I_n) < epsilon, $
  where $abs(I_n)$ denotes the length of $I_n$.
] <def:null-set>

If some property holds for all $x in A$ except for a null set $E subset A$,
we say that the property holds *almost everywhere* on $A$.

#proposition(name: "Properties of Null Sets")[
  1. Every at most countable set is a null set.
  2. A countable union of null sets is again a null set.
  3. Any subset of a null set is a null set.
] <prop:null-sets>

#lemma(name: "Oscillation Lemmas")[
  Let $f$ be bounded on $[a, b]$.
  1. With $omega$ the oscillation of $f$ on $[a, b]$,
    $ omega = sup {f(y_1) - f(y_0) | y_0, y_1 in [a, b]}. $
  2. $f(x)$ is continuous at a point $x_0$ if and only if the oscillation of
    $f$ at $x_0$ is zero, i.e. $omega_f (x_0) = 0$.
  3. Let $D(f)$ be the set of discontinuities of $f$ on $[a, b]$. For
    $delta > 0$, denote $D_delta = {x in [a, b] | omega_f (x) >= delta}$.
    Then
    $ D(f) = union.big_(n=1)^oo D_(1\/n). $
  4. If there exists a sequence of open intervals $(alpha_j, beta_j)$
    ($j = 1, 2, dots.c$) such that
    $D(f) subset union.big_(j=1)^oo (alpha_j, beta_j)$, and if
    $K = [a, b] \ union.big_(j=1)^oo (alpha_j, beta_j)$, then:
    $
      forall epsilon > 0, exists delta > 0, "s.t." forall x in K, y in [a, b]
      (abs(x - y) < delta): abs(f(x) - f(y)) < epsilon.
    $
] <lem:oscillation-lemmas>

Recall that for $x in [a, b]$ we write $omega_f (x, delta)$ for the
oscillation of $f$ on $U(x, delta) inter [a, b]$ and
$omega_f (x) = inf_(delta > 0) omega_f (x, delta)$ for the oscillation of $f$
at $x$; statement 2 above says that continuity at $x$ is equivalent to
$omega_f (x) = 0$.

#proof[
  *Lemma 1.* Let $M, m$ be the supremum and infimum of $f$ on $[a, b]$, so
  $omega = M - m$ by definition. For any $y_1, y_2 in [a, b]$ we have
  $m <= f(y_i) <= M$, hence
  $abs(f(y_1) - f(y_2)) <= M - m = omega$. Conversely, for any $epsilon > 0$
  there exist $y_1, y_2$ with $f(y_1) > M - epsilon / 2$ and
  $f(y_2) < m + epsilon / 2$, so
  $abs(f(y_1) - f(y_2)) >= f(y_1) - f(y_2) > M - m - epsilon = omega - epsilon$.
  Combining both estimates gives the claimed identity.

  *Lemma 2.* ($==>$) If $f$ is continuous at $x$, then for every
  $epsilon > 0$ there is $delta > 0$ with $abs(f(y) - f(x)) < epsilon / 2$ for
  all $y in U(x, delta)$; hence for $y_1, y_2 in U(x, delta)$,
  $ abs(f(y_1) - f(y_2)) <= abs(f(y_1) - f(x)) + abs(f(x) - f(y_2)) < epsilon, $
  so $omega_f (x, delta) <= epsilon$. Letting $delta -> 0^+$ gives
  $0 <= omega_f (x) <= epsilon$, and since $epsilon$ is arbitrary,
  $omega_f (x) = 0$. ($<==$) If $omega_f (x) = 0$, then for every
  $epsilon > 0$ there is $delta > 0$ with $omega_f (x, delta) < epsilon$;
  hence $abs(f(x) - f(y)) <= omega_f (x, delta) < epsilon$ for all
  $y in U(x, delta)$, which is continuity at $x$.

  *Lemma 3.* By Lemma 2 every point of $D_(1\/n)$ is a discontinuity point,
  so $union.big_(n=1)^oo D_(1\/n) subset D(f)$. Conversely, take $x in D(f)$;
  then $omega_f (x) > 0$, and choosing $m$ large enough that
  $omega_f (x) >= 1\/m$ gives $x in D_(1\/m)$. Hence
  $D(f) subset union.big_(n=1)^oo D_(1\/n)$.

  *Lemma 4.* Suppose the claim fails. Then there exist $epsilon_0 > 0$, a
  sequence $delta_n = 1\/n$, and points $s_n in K$, $t_n in [a, b]$ with
  $abs(s_n - t_n) < 1\/n$ but $abs(f(s_n) - f(t_n)) >= epsilon_0$. Since
  ${s_n} subset K subset [a, b]$, the Bolzano-Weierstrass theorem yields a
  subsequence ${s_(k_n)}$ converging to some $s^*$. Clearly $s^* in K$ (as
  $K$ is closed) and
  $
    abs(t_(k_n) - s^*) <= abs(t_(k_n) - s_(k_n)) + abs(s_(k_n) - s^*)
    < 1\/k_n + abs(s_(k_n) - s^*) -> 0,
  $
  so $t_(k_n) -> s^*$ as well. But $s^* in K$ is a continuity point of $f$,
  so letting $n -> oo$ in $abs(f(s_(k_n)) - f(t_(k_n))) >= epsilon_0$ gives
  $0 = abs(f(s^*) - f(s^*)) >= epsilon_0$, a contradiction.
]

#theorem(name: "Lebesgue's Theorem")[
  Let $f in B[a, b]$. Then $f$ is Riemann integrable on $[a, b]$ if and only
  if $f$ is continuous almost everywhere on $[a, b]$.
] <thm:lebesgue>

#proof[
  ($==>$) It suffices to show that $D_delta$ is a null set for every
  $delta > 0$; then each $D_(1\/n)$ is null and, by Lemma 3 and the
  countability of null unions, so is $D(f)$. Fix $delta > 0$. By
  integrability, for every $epsilon > 0$ there is a partition
  $P: a = x_0 < x_1 < dots.c < x_m = b$ with
  $sum_(i=1)^m omega_i Delta x_i < delta epsilon / 2$. If
  $x in D_delta$ is not one of the division points, then
  $x in (x_(i-1), x_i)$ for some $i$, and there is $r > 0$ with
  $(x - r, x + r) subset (x_(i-1), x_i)$; hence the oscillation of $f$ on
  $[x_(i-1), x_i]$ satisfies $omega_i >= omega_f (x) >= delta$. Writing
  $sum'$ for the sub-sum over the $i$ with $D_delta inter (x_(i-1), x_i) != emptyset$,
  we get
  $
    delta epsilon / 2 > sum_(i=1)^m omega_i Delta x_i >= sum' omega_i Delta x_i
    >= delta sum' Delta x_i, quad "whence" quad sum' Delta x_i < epsilon / 2.
  $
  Consequently
  $ D_delta subset (union.big' (x_(i-1), x_i)) union {x_0, x_1, dots.c, x_m}, $
  and covering each division point $x_j$ by an interval of length
  $epsilon / (2(m+1))$ gives a countable cover of $D_delta$ with total length
  $
    sum' Delta x_i + (m+1) epsilon / (2(m+1)) < epsilon / 2 + epsilon / 2
    = epsilon.
  $
  Hence $D_delta$ is a null set.

  ($<==$) Suppose $D(f)$ is a null set, and let $omega$ be the oscillation
  of $f$ on $[a, b]$ (the case $omega = 0$ is trivial). For every
  $epsilon > 0$ there is a family of open intervals
  ${(alpha_i, beta_i) | i = 1, 2, dots.c}$ covering $D(f)$ with
  $ sum_(i=1)^oo (beta_i - alpha_i) < epsilon / (2 omega). $
  Set $K = [a, b] \ union.big_(i=1)^oo (alpha_i, beta_i)$. By Lemma 4
  there is $delta > 0$ such that $abs(x - y) < delta$ with $x in K$ and
  $y in [a, b]$ implies $abs(f(x) - f(y)) < epsilon / (4(b - a))$. Take a
  partition $P: a = x_0 < x_1 < dots.c < x_n = b$ with
  $lambda = max_(1 <= i <= n) (Delta x_i) < delta$, and split
  $sum omega_i Delta x_i = sum_1 omega_i Delta x_i + sum_2 omega_i Delta x_i$,
  where $sum_1$ runs over the $i$ with $K inter (x_(i-1), x_i) != emptyset$ and
  $sum_2$ over the rest.
  + For $sum_1$: pick $y_i in K inter (x_(i-1), x_i)$; then for
    $z_1, z_2 in [x_(i-1), x_i]$,
    $
      abs(f(z_1) - f(z_2)) <= abs(f(z_1) - f(y_i)) + abs(f(z_2) - f(y_i))
      < 2 dot epsilon / (4(b-a)) = epsilon / (2(b-a)),
    $
    so $omega_i <= epsilon / (2(b-a))$ and
    $sum_1 omega_i Delta x_i < epsilon / (2(b-a)) (b-a) = epsilon / 2$.
  + For $sum_2$: since $omega_i <= omega$, we have
    $sum_2 omega_i Delta x_i <= omega sum_2 Delta x_i$. If
    $x in (x_(i-1), x_i)$ meets no point of $K$, then the whole interval lies
    in $union (alpha_i, beta_i)$, so
    $sum_2 Delta x_i <= sum_(i=1)^oo (beta_i - alpha_i) < epsilon / (2 omega)$,
    and hence $sum_2 omega_i Delta x_i <= epsilon / 2$.
  Combining both estimates, $sum_(i=1)^n omega_i Delta x_i < epsilon$ for
  arbitrarily small $epsilon$, so $f$ is integrable by the third criterion.
]

== Properties of Definite Integrals // 定积分的性质

#proposition(name: "Properties of Riemann Integrals")[
  1. *Linearity*: if $f, g in R[a, b]$ and $k_1, k_2$ are constants, then
    $k_1 f + k_2 g in R[a, b]$ and
    $
      integral_a^b [k_1 f(x) + k_2 g(x)] dif x
      = k_1 integral_a^b f(x) dif x + k_2 integral_a^b g(x) dif x.
    $
  2. *Integrability of products*: if $f, g in R[a, b]$, then $f g in R[a, b]$.
    In general, however,
    $
      integral_a^b f(x) g(x) dif x
      != (integral_a^b f(x) dif x)(integral_a^b g(x) dif x).
    $
  3. *Monotonicity*: if $f, g in R[a, b]$ and $f(x) >= g(x)$ (respectively
    $f(x) > g(x)$) on $[a, b]$, then
    $
      integral_a^b f(x) dif x >= integral_a^b g(x) dif x
      quad (integral_a^b f(x) dif x > integral_a^b g(x) dif x).
    $
    - *Corollary 1*: if $f in C[a, b]$ with $f >= 0$ and $f$ not identically
      zero, then $integral_a^b f(x) dif x > 0$;
    - *Corollary 2*: if $f in R[a, b]$ with $f > 0$, then
      $integral_a^b f(x) dif x > 0$.
  4. *Integrability of the absolute value*: if $f in R[a, b]$, then
    $abs(f) in R[a, b]$ and
    $ abs(integral_a^b f(x) dif x) <= integral_a^b abs(f(x)) dif x; $
    the converse of this property is false.
  5. *Additivity over intervals*: if $f in R[a, b]$, then for every
    $c in [a, b]$, $f$ is integrable on $[a, c]$ and on $[c, b]$;
    conversely, if $f in R[a, c]$ and $f in R[c, b]$, then $f in R[a, b]$
    and
    $
      integral_a^b f(x) dif x = integral_a^c f(x) dif x
      + integral_c^b f(x) dif x.
    $
] <prop:riemann-integral-properties>

#proof[
  *Linearity.* For every partition and every choice of intermediate points,
  $
    sum_(i=1)^n [k_1 f(xi_i) + k_2 g(xi_i)] Delta x_i
    = k_1 sum_(i=1)^n f(xi_i) Delta x_i + k_2 sum_(i=1)^n g(xi_i) Delta x_i.
  $
  Letting $lambda -> 0$ and using the integrability of $f$ and $g$ yields
  the claim.

  *Integrability of products.* Since $f, g in R[a, b]$, both are bounded:
  $abs(f), abs(g) <= M$ on $[a, b]$. For any two points $hat(x), tilde(x)$ of
  $[x_(i-1), x_i]$,
  $
    abs(f(hat(x)) g(hat(x)) - f(tilde(x)) g(tilde(x)))
    <= abs(f(hat(x)) - f(tilde(x))) dot abs(g(hat(x)))
    + abs(f(tilde(x))) dot abs(g(hat(x)) - g(tilde(x)))
    <= M [abs(f(hat(x)) - f(tilde(x))) + abs(g(hat(x)) - g(tilde(x)))].
  $
  If $omega_i$ is the oscillation of $f g$ on $[x_(i-1), x_i]$ and
  $omega'_i, omega''_i$ those of $f$ and $g$, this reads
  $omega_i <= M(omega'_i + omega''_i)$, whence
  $
    0 <= sum_(i=1)^n omega_i Delta x_i
    <= M (sum_(i=1)^n omega'_i Delta x_i + sum_(i=1)^n omega''_i Delta x_i)
    -> 0 quad "as" quad lambda -> 0
  $
  by the second criterion.

  *Monotonicity ($>=$).* It suffices to show $integral_a^b f >= 0$ for
  $f >= 0$: every Riemann sum of a non-negative function is non-negative,
  and the inequality survives the limit.

  *Monotonicity ($>$).* By the preceding part $integral_a^b f >= 0$; it
  remains to exclude $integral_a^b f = 0$. Suppose it vanished. Then the
  Darboux upper sums satisfy $lim_(lambda -> 0) sum_(i=1)^n M_i Delta x_i = 0$,
  i.e. for every $epsilon > 0$ there is $delta > 0$ with
  $sum_(i=1)^n M_i Delta x_i < (b - a) epsilon$ for every partition with
  $lambda < delta$; hence at least one sub-interval $[x_(i-1), x_i]$ carries
  $0 <= M_i < epsilon$, and by additivity $integral_c^d f = 0$ for every
  $[c, d] subset [x_(i-1), x_i]$. Inductively we construct closed intervals
  $[a_1, b_1] supset [a_2, b_2] supset dots.c$ with $b_n - a_n < 1\/n$ and
  $0 <= f <= 1\/n$ on $[a_n, b_n]$: at the $n$-th step apply the argument
  above to $[a_(n-1), b_(n-1)]$ with $epsilon_n = 1\/n$ and $delta < 1\/n$.
  The nested interval theorem yields a unique $xi$ in all of them, and
  $0 <= f(xi) <= 1\/n$ for every $n$ forces $f(xi) = 0$, contradicting
  $f > 0$.

  *Corollary 1.* Take $x_0$ with $f(x_0) > 0$. By continuity there is
  $[alpha, beta]$ with $x_0 in [alpha, beta] subset [a, b]$ on which
  $f(x) >= f(x_0) / 2$. By additivity and monotonicity,
  $
    integral_a^b f(x) dif x >= integral_alpha^beta f(x) dif x
    >= integral_alpha^beta f(x_0)/2 dif x = f(x_0)/2 (beta - alpha) > 0.
  $

  *Corollary 2.* Every Riemann sum is positive, so $integral_a^b f >= 0$.
  Suppose $integral_a^b f = 0$; then $lim_(lambda -> 0) sum_(i=1)^n M_i Delta x_i = 0$
  for the Darboux upper sums, so for every $epsilon_1 > 0$ there is a
  partition with $sum_(i=1)^n M_i Delta x_i < epsilon_1 (b - a)$, which
  forces $M_i < epsilon_1$ for at least one sub-interval $[a_1, b_1]$ —
  otherwise every term would satisfy $M_i Delta x_i >= epsilon_1 Delta x_i$
  and the sum would be $>= epsilon_1 (b - a)$. Repeating the argument inside
  $[a_1, b_1]$ produces nested intervals $[a_n, b_n]$ with
  $sup_(a_n <= x <= b_n) f <= epsilon_n$ and $epsilon_n -> 0$; by the nested
  interval theorem some $xi$ belongs to all of them, and
  $0 <= f(xi) <= epsilon_n$ for all $n$ gives $f(xi) = 0$, contradicting
  $f > 0$.

  *Integrability of $abs(f)$.* For any two points,
  $abs(abs(f(hat(x))) - abs(f(tilde(x)))) <= abs(f(hat(x)) - f(tilde(x)))$, so the
  argument of the product case gives $abs(f) in R[a, b]$. Since
  $-abs(f) <= f <= abs(f)$, monotonicity yields
  $-integral_a^b abs(f) <= integral_a^b f <= integral_a^b abs(f)$, i.e.
  $abs(integral_a^b f) <= integral_a^b abs(f)$.

  *Additivity over intervals.* Let $f in R[a, b]$ and $c in [a, b]$. By the
  third criterion there is a partition of $[a, b]$ with
  $sum omega_i Delta x_i < epsilon$; inserting $c$ as an additional division
  point (upper sums do not increase, lower sums do not decrease) we may
  assume $c$ is one of them. Splitting the oscillation sum over $[a, c]$ and
  over $[c, b]$ shows that each part is $< epsilon$, so $f$ is integrable on
  both. The converse is proved by taking the common refinement of partitions
  of $[a, c]$ and $[c, b]$. When all three integrals exist, the additivity
  of Riemann sums passes to the limit and gives the identity.
]

#example(name: "A Positive Integral Forces a Positive Lower Bound")[
  Let $f in R[a, b]$ with $I = integral_a^b f(x) dif x > 0$. Prove that
  there exist $[c, d] subset [a, b]$ and $mu > 0$ such that
  $f(x) >= mu$ on $[c, d]$.
] <ex:positive-integral-subinterval>

#proof[
  By the order-preserving property of limits, there is a partition
  $P: a = x_0 < x_1 < dots.c < x_n = b$ such that for every choice of
  intermediate points $sum_(i=1)^n f(xi_i) Delta x_i > I / 2 > 0$. For this
  fixed partition, taking the infimum over all choices of the $xi_i$ on each
  sub-interval gives
  $sum_(i=1)^n m_i Delta x_i >= I / 2 > 0$, where $m_i$ is the infimum of
  $f$ on $[x_(i-1), x_i]$. Hence at least one term satisfies
  $m_k Delta x_k > 0$, i.e. $m_k > 0$. Taking $mu = m_k$ and
  $[c, d] = [x_(k-1), x_k]$ completes the proof.
]

#theorem(name: "Integral Mean Value Theorems")[
  *First integral mean value theorem.* Let $f, g in R[a, b]$ with $g(x)$ of
  constant sign on $[a, b]$. Then there exists $eta in [m, M]$ such that
  $ integral_a^b f(x) g(x) dif x = eta integral_a^b g(x) dif x, $
  where $m, M$ denote the infimum and supremum of $f$ on $[a, b]$,
  respectively. In particular, if $f in C[a, b]$, then there exists
  $xi in [a, b]$ with
  $ integral_a^b f(x) g(x) dif x = f(xi) integral_a^b g(x) dif x. $
  - *Corollary*: if $f in C[a, b]$, then $xi$ may be chosen in $(a, b)$.

  *Second integral mean value theorem (Bonnet's formula).* Let
  $f in R[a, b]$.
  - If $g$ is decreasing and $g >= 0$ on $[a, b]$, then there exists
    $xi in [a, b]$ with
    $ integral_a^b f(x) g(x) dif x = g(a) integral_a^xi f(x) dif x. $
  - If $g$ is increasing and $g >= 0$ on $[a, b]$, then there exists
    $eta in [a, b]$ with
    $ integral_a^b f(x) g(x) dif x = g(b) integral_eta^b f(x) dif x. $

  In general, if $g$ is monotonic on $[a, b]$, then there exists
  $xi in [a, b]$ with
  $
    integral_a^b f(x) g(x) dif x
    = g(a) integral_a^xi f(x) dif x + g(b) integral_xi^b f(x) dif x.
  $
] <thm:integral-mean-value>

#proof[
  *First mean value theorem.* Since $g$ does not change sign, suppose
  $g >= 0$ (the other case is analogous). Then
  $m g(x) <= f(x) g(x) <= M g(x)$, and monotonicity gives
  $
    m integral_a^b g(x) dif x <= integral_a^b f(x) g(x) dif x
    <= M integral_a^b g(x) dif x.
  $
  If $integral_a^b g > 0$, take $eta = (integral_a^b f g) / (integral_a^b g) in
  [m, M]$; if $integral_a^b g = 0$ the inequality forces
  $integral_a^b f g = 0$ as well and any $eta in [m, M]$ will do. When
  $f in C[a, b]$, the intermediate value theorem provides $xi in [a, b]$
  with $f(xi) = eta$.

  *Corollary ($xi in (a, b)$).* Three situations are trivial:
  + $integral_a^b g = 0$: then $integral_a^b f g = f(xi) integral_a^b g = 0$
    for every $xi$, so any point of $(a, b)$ works;
  + $M = m$: then $f$ is constant and again any $xi$ works;
  + $eta in (m, M)$: the intermediate value theorem directly gives
    $xi in (a, b)$ with $f(xi) = eta$.
  Otherwise assume $g >= 0$, so that $integral_a^b g > 0$, and suppose
  $eta = m$ (the case $eta = M$ is analogous). By
  #link(<ex:positive-integral-subinterval>)[the auxiliary example] applied
  to $g$, there exist $[c, d] subset [a, b]$ and $mu > 0$ with
  $g >= mu$ on $[c, d]$. Both $f - m$ and $g$ are non-negative, and
  $eta = m$ means $integral_a^b (f - m) g = 0$; hence
  $
    0 = integral_a^b (f(x) - m) g(x) dif x
    >= integral_c^d (f(x) - m) g(x) dif x
    >= mu integral_c^d (f(x) - m) dif x >= 0.
  $
  Therefore $integral_c^d (f - m) dif x = 0$ with $f - m in C[c, d]$,
  $f - m >= 0$, so $f equiv m$ on $[c, d]$ (Corollary 1 of monotonicity).
  Any point of $(c, d) subset (a, b)$ is then a valid choice of $xi$.

  *Second mean value theorem (decreasing case).* Let
  $P: a = x_0 < x_1 < dots.c < x_n = b$ be a partition and write
  $
             & integral_a^b f(x) g(x) dif x
               = sum_(i=0)^(n-1) integral_(x_i)^(x_(i+1)) f(x) g(x) dif x \
           = & sum_(i=0)^(n-1) integral_(x_i)^(x_(i+1)) f(x) [g(x) - g(x_i)] dif x
               + sum_(i=0)^(n-1) integral_(x_i)^(x_(i+1)) f(x) g(x_i) dif x \
    colon.eq & I_1 + I_2.
  $
  Since $f in R[a, b]$, it is bounded: $abs(f) <= L$. Since $g$ is decreasing
  and $g >= 0$, we have $0 <= g(x_i) - g(x_(i+1))$ for every $i$ and
  $sum_(i=0)^(n-1) omega_i^g = g(a) - g(b) colon.eq R$ where $omega_i^g$ denotes
  the oscillation of $g$ on $[x_i, x_(i+1)]$. With
  $lambda = max_i Delta x_i$,
  $
    abs(I_1) <= sum_(i=0)^(n-1) integral_(x_i)^(x_(i+1)) abs(f(x)) abs(g(x) - g(x_i)) dif x
    <= L sum_(i=0)^(n-1) omega_i^g Delta x_i <= L R lambda -> 0.
  $
  Now set $F(x) = integral_a^x f(t) dif t$, so that
  $integral_(x_i)^(x_(i+1)) f dif x = F(x_(i+1)) - F(x_i)$ and
  $F(x_0) = F(a) = 0$. An Abel transform (summation by parts) gives
  $
    I_2 = sum_(i=0)^(n-1) g(x_i) [F(x_(i+1)) - F(x_i)]
    = sum_(i=1)^(n-1) F(x_i) [g(x_(i-1)) - g(x_i)] + F(x_n) g(x_(n-1)).
  $
  Since $g$ is decreasing, $g(x_(i-1)) - g(x_i) >= 0$, and since
  $g >= 0$ we may bound the last term by $F(x_n) g(x_(n-1)) <= M g(x_(n-1))$
  where $m, M$ are bounds for $F$ on $[a, b]$ (which exists and is
  continuous, hence bounded). Summing the inequalities
  $m [g(x_(i-1)) - g(x_i)] <= F(x_i) [g(x_(i-1)) - g(x_i)] <= M [g(x_(i-1)) - g(x_i)]$
  over $i = 1, dots.c, n-1$ and appending the last term,
  $ m g(a) <= I_2 <= M g(a), quad "i.e." quad m <= I_2 / g(a) <= M $
  (if $g(a) = 0$ then $g equiv 0$ and the claim is trivial). Letting
  $lambda -> 0$ in $I = I_1 + I_2$ with $abs(I_1) -> 0$ yields
  $m g(a) <= I <= M g(a)$, and by the intermediate value theorem applied to
  the continuous function $F$, there exists $xi in [a, b]$ with
  $F(xi) = integral_a^xi f dif x = I / g(a)$. Multiplying by $g(a)$ gives
  $I = g(a) integral_a^xi f(x) dif x$.

  The increasing case is symmetric, and the general form follows by applying
  the decreasing case to $tilde(g)(x) = g(x) - g(b) >= 0$ (when $g$ is
  decreasing) or $tilde(g)(x) = g(x) - g(a) >= 0$ (when $g$ is increasing)
  and expanding.
]

#note[
  Concerning the first integral mean value theorem:
  - If $f in C[a, b]$ is replaced by $f in R[a, b]$, the conclusion with a
    value $f(xi)$ fails;
  - If $f in R[a, b]$ and $integral f(x) dif x$ exists (i.e. $f$ has an
    antiderivative), the conclusion holds.
]

=== Integrability of Composite Functions // 复合函数的可积性

#proposition(name: "Integrability of Composite Functions")[
  - *Outer continuous, inner integrable*: if $f in R[a, b]$ with
    $A <= f(x) <= B$ and $g in C[A, B]$, then the composite
    $g(f(x)) in R[a, b]$.
  - *Outer integrable, inner continuous*: the composite need not be
    integrable.
  - *Both inner and outer integrable*: the composite need not be integrable;
    in fact, even when both inner and outer functions are non-integrable,
    the composite may still be integrable.
] <prop:composite-integrability>

#proof[
  We prove the first statement. Since $g in C[A, B]$, it is bounded, say
  $abs(g) <= M$, and uniformly continuous: for every $epsilon > 0$ there is
  $delta > 0$ with
  $abs(g(u') - g(u'')) < epsilon / (2(b-a))$ whenever $u', u'' in [A, B]$,
  $abs(u' - u'') < delta$. Since $f in R[a, b]$, the third criterion (in the
  form of its Corollary 1) provides a partition $P$ with
  $sum_(omega_i (f) >= delta) Delta x_i < epsilon / (4M)$. Splitting the
  oscillation sum of $g dot f$,
  $
    sum_(i=1)^n omega_i (g dot f) Delta x_i
    = sum_(omega_i (f) < delta) omega_i (g dot f) Delta x_i
    + sum_(omega_i (f) >= delta) omega_i (g dot f) Delta x_i.
  $
  On sub-intervals with $omega_i (f) < delta$ the oscillation of $f$ is
  below $delta$, so $omega_i (g dot f) < epsilon / (2(b-a))$; on the
  remaining ones $omega_i (g dot f) <= 2M$. Therefore
  $
    sum_(i=1)^n omega_i (g dot f) Delta x_i
    < epsilon/(2(b-a)) (b-a) + 2M dot epsilon/(4M) = epsilon,
  $
  and the third criterion gives $g dot f in R[a, b]$.

  Alternatively, by Lebesgue's theorem: since $g$ is continuous, every
  discontinuity of $g dot f$ is a discontinuity of $f$, so
  $D(g dot f) subset D(f)$; the latter is a null set by integrability of
  $f$, hence so is the former, and $g dot f$ is integrable.
]

#note(title: "Counterexamples to the Remaining Cases")[
  - *Outer integrable, inner continuous*: let $A subset [0, 1]$ be a Cantor
    set of positive measure with adjacent intervals $(a_i, b_i)$. Define
    $
      f(x) = cases(0 quad & 0 <= x < 1, 1 quad & x = 1) quad quad
      g(x) = cases(
        1 quad & x in A,
        1 - 1/2 (b_i - a_i) + abs(x - 1/2 (a_i + b_i)) quad & x in (a_i, b_i)
      )
    $
    extending $g$ by continuity onto $A$ (it satisfies a Lipschitz
    condition). Then $f in R[0, 1]$ and $g in C[0, 1]$, yet
    $f(g(x)) = cases(1 quad & x in A, 0 quad & "otherwise")$ is
    discontinuous at every point of $A$, and since $m(A) > 0$ the composite
    is not integrable.
  - *Both integrable, composite not*: on $[0, 1]$ take the Riemann function
    $f$ and $g(y) = cases(1 quad & 0 < y <= 1, 0 quad & y = 0)$; both
    are integrable, but $g(f(x))$ equals the Dirichlet function, which is
    not integrable.
  - *Both non-integrable, composite integrable*: for two Dirichlet
    functions $f, g$, the composite $g(f(x)) equiv 0$ is integrable.
]

#example(name: "Continuity of the Integral under Translations")[
  Let $f in R[a - h_0, b + h_0]$ for some $h_0 > 0$. Prove that
  $ lim_(h -> 0) integral_a^b abs(f(x + h) - f(x)) dif x = 0. $
] <ex:translation-continuity>

#proof[
  Since $f$ is integrable on a larger interval, it is bounded there: say
  $abs(f) <= M$ on $[a - h_0, b + h_0]$. Given $epsilon > 0$, split $[a, b]$
  into $n$ equal sub-intervals of length $Delta x = (b-a)/n$ with $n$ so
  large that $Delta x < min(h_0, epsilon / (8M))$ and
  $sum_(i=1)^n omega_i Delta x < epsilon / 6$, which is possible by the
  second criterion. Denote by $omega_0$ and $omega_(n+1)$ the oscillations
  of $f$ on $[a - Delta x, a]$ and $[b, b + Delta x]$; both are at most
  $2M$. Since
  $
    integral_a^b abs(f(x+h) - f(x)) dif x
    = sum_(i=1)^n integral_(x_(i-1))^(x_i) abs(f(x+h) - f(x)) dif x,
  $
  and for $x in [x_(i-1), x_i]$ with $abs(h) < Delta x$ the point $x + h$ lies
  in $[x_(i-2), x_(i+1)]$, we have
  $abs(f(x+h) - f(x)) <= omega_(i-1) + omega_i + omega_(i+1)$, where
  $x_(-1) = a - Delta x$ and $x_(n+1) = b + Delta x$. Hence
  $
       & integral_a^b abs(f(x+h) - f(x)) dif x \
    <= & sum_(i=1)^n [integral_(x_(i-1))^(x_i) abs(f(x+h) - f(x_(i))) dif x
           + integral_(x_(i-1))^(x_i) abs(f(x_i) - f(x)) dif x] \
    <= & Delta x sum_(i=1)^n (omega_(i-1) + omega_i + omega_(i+1)) + Delta x sum_(i=1)^n omega_i \
    <= & 4 sum_(i=1)^n omega_i Delta x + (omega_0 + omega_(n+1)) Delta x \
     < & 4 dot epsilon/6 + 4M dot epsilon/(8M) < epsilon.
  $
  This proves the claim.
]

== Fundamental Theorem of Calculus // 微积分基本定理

=== Newton-Leibniz Formula // Newton-Leibniz公式

Having established the integrability theory, we now turn to the bridge
between differential and integral calculus.

#definition(name: "Variable Limit Integrals")[
  Let $f(x) in R[a, b]$. Define
  $
    F(x) = integral_a^x f(t) dif t quad quad "and" quad quad
    F(x) = integral_x^b f(t) dif t,
  $
  which are referred to as the *variable upper limit integral* and the
  *variable lower limit integral*, respectively.
] <def:variable-limit-integrals>

#proposition(name: "Properties of Variable Limit Integrals")[
  1. *Continuity of the primitive*: $F in C[a, b]$. In fact the variable
    upper limit integral satisfies a Lipschitz condition on $[a, b]$ and is
    therefore uniformly continuous on the closed interval.
  2. (*Fundamental theorem of calculus*) Let $x_0 in [a, b]$ be a point at
    which $f(x)$ is continuous. Then
    $ F'(x_0) = f(x_0). $
  3. (*Existence of primitives*) If $f in C[a, b]$, then $F in D[a, b]$ and
    $F'(x) = f(x)$.
  4. *Rule of derivation*: if
    $F(x) = integral_(u(x))^(v(x)) f(t) dif t$ with $u, v$ differentiable,
    then
    $ F'(x) = f(v(x)) v'(x) - f(u(x)) u'(x). $
    In fact, this formula is the simplified version of #link(<thm:leibniz-rule-parameter>)[Leibniz's rule].
] <prop:variable-limit-integrals>

#proof[
  1. By additivity over intervals, for $x, x + Delta x in [a, b]$,
    $
      F(x + Delta x) - F(x) = integral_x^(x + Delta x) f(t) dif t,
    $
    so, with $M, m$ the supremum and infimum of $f$ on $[a, b]$,
    $abs(F(x + Delta x) - F(x)) <= max(abs(m), M) abs(Delta x)$: the
    variable upper limit integral satisfies a Lipschitz condition, hence is
    continuous (in fact uniformly continuous) on $[a, b]$.
  2. By statement 1, $F(x_0 + h) - F(x_0) = integral_(x_0)^(x_0 + h) f(t) dif t$,
    so for $h != 0$,
    $
      (F(x_0 + h) - F(x_0)) / h - f(x_0)
      = 1/h integral_(x_0)^(x_0 + h) [f(t) - f(x_0)] dif t.
    $
    Since $f$ is continuous at $x_0$, for every $epsilon > 0$ there exists
    $delta > 0$ such that $abs(f(t) - f(x_0)) < epsilon$ whenever
    $abs(t - x_0) < delta$. For $0 < abs(h) < delta$ every $t$ between $x_0$
    and $x_0 + h$ satisfies $abs(t - x_0) <= abs(h) < delta$, hence
    $
      abs((F(x_0 + h) - F(x_0)) / h - f(x_0))
      <= 1/(abs(h)) integral_(x_0)^(x_0 + h) abs(f(t) - f(x_0)) dif t
      <= 1/(abs(h)) dot epsilon abs(h) = epsilon,
    $
    i.e. $F'(x_0) = lim_(h -> 0) (F(x_0 + h) - F(x_0)) / h = f(x_0)$.
  3. Immediate from statement 2: a function continuous on $[a, b]$ is
    continuous at every point, so $F' = f$ holds at every point of
    $[a, b]$.
  4. Fix $c in [a, b]$ and write
    $ F(x) = integral_c^(v(x)) f(t) dif t - integral_c^(u(x)) f(t) dif t. $
    At every point $x$ where $f$ is continuous at $u(x)$ and $v(x)$, the
    chain rule together with statement 2 makes the derivative of the first
    term equal to $f(v(x)) v'(x)$ and that of the second equal to
    $f(u(x)) u'(x)$; subtracting yields the rule. In particular the rule
    holds throughout when $f in C[a, b]$.
]

#note[
  Differentiation lowers the smoothness of a function (a primitive is
  differentiable, yet its derivative may have discontinuities of the second
  kind), whereas integration improves smoothness.
]

#note(title: "The Riemann Function has no Primitive")[
  The variable upper limit integral of the Riemann function is identically
  zero, hence is not a primitive of it. Indeed, every discontinuity of the
  Riemann function is removable, while a function possessing a primitive has
  the intermediate value property (Darboux property), and a function with
  the Darboux property cannot have removable or jump discontinuities.
  Therefore the Riemann function has no primitive.
]

#note[
  If an integrable function possesses a primitive, then every primitive
  differs from the variable upper limit integral only by a constant: the
  difference of the two is continuous by statement 1 and has zero
  derivative at every continuity point of $f$, and the continuity points
  form a dense set.
]

#example(name: "Integrable and Discontinuous, yet with a Primitive")[
  On $[-1, 1]$ let
  $
    f(x) = cases(sin(1/x) quad & x != 0, 0 quad & x = 0) quad quad
    g(x) = cases(x^2 cos(1/x) quad & x != 0, 0 quad & x = 0) quad quad
    phi(x) = cases(2x cos(1/x) quad & x != 0, 0 quad & x = 0).
  $
  Although $f$ has a discontinuity at $x = 0$, it possesses the primitive
  $ F(x) = g(x) - integral_0^x phi(t) dif t. $
] <ex:antiderivative-of-discontinuous>

#proof[
  For $x != 0$ we have $g'(x) = 2x cos(1/x) + sin(1/x) = phi(x) + f(x)$,
  hence $F'(x) = g'(x) - phi(x) = f(x)$. At the origin, $F(0) = 0$ and, as
  $h -> 0$,
  $
    abs(g(h) / h) = abs(h cos(1/h)) -> 0, quad
    abs(1/h integral_0^h phi(t) dif t)
    <= 1/(abs(h)) integral_0^(abs(h)) 2t dif t = abs(h) -> 0,
  $
  so $F'(0) = lim_(h -> 0) F(h) / h = 0 = f(0)$. Thus $F' = f$ on all of
  $[-1, 1]$ even though $f$ is discontinuous (of oscillation type) at the
  origin; $f$ is nevertheless integrable there, having only one
  discontinuity.
]

#example(name: "A Derivative that is Not Integrable")[
  Let
  $
    f(x) = cases(x^2 sin(1/x^2) quad & x != 0, 0 quad & x = 0) quad
    "on" quad [-1, 1].
  $
  Then $f$ has a finite derivative at every point of $[-1, 1]$, namely
  $
    f'(x) = cases(
      2x sin(1/x^2) - (2/x) cos(1/x^2) quad & x != 0,
      0 quad & x = 0
    ),
  $
  yet $f'$ is unbounded on $[-1, 1]$, and hence not Riemann integrable
  there.
] <ex:nonintegrable-derivative>

#proof[
  For $x != 0$ the chain rule gives
  $f'(x) = 2x sin(1/x^2) - (2/x) cos(1/x^2)$, and
  $f'(0) = lim_(h -> 0) (h^2 sin(1/h^2)) / h = lim_(h -> 0) h sin(1/h^2) = 0$.
  Take $x_k = 1 / sqrt(2k pi)$, so that $1/(x_k^2) = 2k pi$ and
  $cos(1/x_k^2) = 1$; then
  $ f'(x_k) = 2x_k sin(2k pi) - 2/x_k = -2 sqrt(2k pi) -> -oo quad (k -> oo), $
  so $f'$ is unbounded, and an unbounded function is never Riemann
  integrable.
]

#note[
  *A bounded function with a primitive that is not integrable.* Volterra
  constructed a differentiable function whose derivative is bounded but not
  Riemann integrable: the derivative is discontinuous on a set of positive
  measure (a "fat" Cantor set), cf. Lebesgue's theorem. Together with the
  two examples above this shows that integrability of a function and the
  existence of a primitive imply neither the one nor the other.
]

#theorem(name: "Newton-Leibniz Formula")[
  Let $f in C[a, b]$ and let $F(x)$ be a primitive of $f$ on $[a, b]$. Then
  $ integral_a^b f(x) dif x = F(b) - F(a). $

  *Generalized Newton-Leibniz formula.* Let $f in R[a, b]$, $F in C[a, b]$,
  and let $F'(x) = f(x)$ hold except at finitely many points. Then again
  $ integral_a^b f(x) dif x = F(b) - F(a). $
] <thm:newton-leibniz>

#proof[
  For the first statement: the variable upper limit integral and $F$ are
  both primitives of $f$ (the former by statement 3 of
  #link(<prop:variable-limit-integrals>)[the properties of variable limit
    integrals]), so they differ by a constant:
  $integral_a^x f(t) dif t = F(x) + C$. Setting $x = a$ yields
  $C = -F(a)$; setting $x = b$ then gives
  $integral_a^b f(x) dif x = F(b) - F(a)$.

  For the generalized statement: take a partition
  $P: a = x_0 < x_1 < dots.c < x_n = b$ whose division points contain the
  finitely many points where $F'(x) != f(x)$. On each closed interval
  $[x_(i-1), x_i]$ the function $F$ is continuous, and on the open interval
  it is differentiable with $F' = f$ there; by Lagrange's mean value
  theorem there exists $xi_i in (x_(i-1), x_i)$ such that
  $ F(x_i) - F(x_(i-1)) = F'(xi_i)(x_i - x_(i-1)) = f(xi_i) Delta x_i. $
  Summation over $i$ gives
  $F(b) - F(a) = sum_(i=1)^n f(xi_i) Delta x_i$. Letting
  $lambda = max_(1 <= i <= n) (Delta x_i) -> 0$, the Riemann sums converge
  to the integral, whence $integral_a^b f(x) dif x = F(b) - F(a)$.
]

#example(name: "Limit of a Difference Quotient of Integrals")[
  Let $f in R[A, B]$, and let $a, b in (A, B)$ be two continuity points of
  $f$. Prove that
  $ lim_(h -> 0) integral_a^b (f(x + h) - f(x)) / h dif x = f(b) - f(a). $
] <ex:difference-quotient-limit>

#proof[
  For $abs(h)$ small enough $[a + h, b + h] subset (A, B)$, so $f$ is
  integrable on $[a + h, b + h]$ by additivity over intervals. Substituting
  $u = x + h$ in the first integral,
  $
    integral_a^b (f(x + h) - f(x)) / h dif x
    = 1/h (integral_(a + h)^(b + h) f(u) dif u - integral_a^b f(x) dif x).
  $
  Additivity over intervals rewrites the bracket as
  $
    integral_b^(b + h) f(x) dif x - integral_a^(a + h) f(x) dif x.
  $
  Since $a$ and $b$ are continuity points of $f$, statement 2 of
  #link(<prop:variable-limit-integrals>)[the fundamental theorem of
    calculus] gives
  $lim_(h -> 0) 1/h integral_a^(a + h) f(x) dif x = f(a)$ and
  $lim_(h -> 0) 1/h integral_b^(b + h) f(x) dif x = f(b)$ (the same
  two-sided limit for $h < 0$), whence
  $lim_(h -> 0) integral_a^b (f(x + h) - f(x)) / h dif x = f(b) - f(a)$.
]

#example(name: "Integrability Criterion for Derivatives")[
  Let $F'(x)$ exist at every point of $[a, b]$. Then
  $ F' in R[a, b] <=> exists g in R[a, b]: F(x) - F(a) = integral_a^x g(t) dif t. $
] <ex:derivative-integrability>

#proof[
  (*Necessity.*) If $F' in R[a, b]$, take $g = F'$. For any partition
  $a = x_0 < x_1 < dots.c < x_n = x$ of $[a, x]$, Lagrange's mean value
  theorem provides $xi_i in (x_(i-1), x_i)$ with
  $F(x_i) - F(x_(i-1)) = F'(xi_i) Delta x_i$, so
  $F(x) - F(a) = sum_(i=1)^n F'(xi_i) Delta x_i$ is a Riemann sum of $F'$;
  since $F'$ is integrable, letting the mesh tend to zero yields
  $F(x) - F(a) = integral_a^x F'(t) dif t$.

  (*Sufficiency.*) Suppose $g in R[a, b]$ with
  $F(x) - F(a) = integral_a^x g(t) dif t$. Take a partition
  $P: a = x_0 < x_1 < dots.c < x_n = b$ and denote
  $m_i^g = inf {g(x) | x in [x_(i-1), x_i]}$,
  $M_i^g = sup {g(x) | x in [x_(i-1), x_i]}$, and
  $omega_i^g = M_i^g - m_i^g$. For $x, x + Delta x in [x_(i-1), x_i]$ with
  $Delta x != 0$,
  $
    (F(x + Delta x) - F(x)) / (Delta x)
    = 1/(Delta x) integral_x^(x + Delta x) g(t) dif t,
  $
  and since $m_i^g <= g(x) <= M_i^g$ on this sub-interval,
  $m_i^g <= (F(x + Delta x) - F(x)) / (Delta x) <= M_i^g$. Letting
  $Delta x -> 0$ yields $m_i^g <= F'(x) <= M_i^g$ for every
  $x in [x_(i-1), x_i]$. Hence the oscillation of $F'$ on
  $[x_(i-1), x_i]$ satisfies
  $omega_i^(F') <= M_i^g - m_i^g = omega_i^g$, and therefore
  $
    0 <= sum_(i=1)^n omega_i^(F') Delta x_i <= sum_(i=1)^n omega_i^g Delta x_i.
  $
  Since $g in R[a, b]$, the right-hand side can be made smaller than
  $epsilon$ for a suitable partition by the third criterion, and the same
  partition makes the left-hand side smaller than $epsilon$; by the third
  criterion again, $F' in R[a, b]$.
]

=== Common Questions concerning Integrals // 关于积分的常见问题

#note[
  Problems concerning integrals fall into the following categories.
  - *A. Estimation of integral values*
    - A1: estimating the value of an integral by means of Darboux sums;
    - A2: estimates via transformations and their applications (variable
      substitution, integration by parts, squeezing the integrand or the
      interval of integration, differential mean value theorems, Taylor
      formula).
  - *B. Integral inequalities*
    - B1: proving integral inequalities by differential methods;
    - B2: proving integral inequalities via inequalities between the
      integrands;
    - B3: integrating an inequality (variable limit integrals).
  - *C. Miscellaneous*
    - C1: comprehensive problems;
    - C2: solving functional equations by means of integrals;
    - C3: integral properties of convex functions.
  - *D. Technical tricks*
    - D1: monotonicity;
    - D2: symmetry;
    - D3: differentiating so as to obtain a differential equation;
    - D4: extremal principle;
    - D5: zeros of the integrand;
    - D6: logarithmic derivatives.
]

== Calculation of Definite Integrals // 定积分的计算

The two fundamental tools for computing definite integrals are inherited
directly from the indefinite integral.

#theorem(name: "Substitution in Definite Integrals")[
  Let $f in C[a, b]$, and let $x = phi(t)$ satisfy $phi' in R[alpha, beta]$,
  $phi([alpha, beta]) subset [a, b]$, $phi(alpha) = a$, $phi(beta) = b$. Then
  $ integral_a^b f(x) dif x = integral_alpha^beta f(phi(t)) phi'(t) dif t. $
] <thm:definite-substitution>

#corollary(name: "Monotone Substitution")[
  If $f in R[a, b]$ (instead of $f in C[a, b]$), the conclusion still holds
  provided $phi$ is strictly increasing on $[alpha, beta]$ with
  $phi(alpha) = a$ and $phi(beta) = b$.
] <cor:monotone-substitution>

#theorem(name: "Integration by Parts for Definite Integrals")[
  Let $u'(x), v'(x) in R[a, b]$. Then
  $ integral_a^b u(x) dif v(x) = (u(x) v(x)) |_a^b - integral_a^b v(x) dif u(x). $
] <thm:definite-integration-by-parts>

#proof[
  Since $u$ and $v$ are differentiable on $[a, b]$, the product rule gives
  $(u v)' = u' v + u v'$ at every point. Moreover $u, v in C[a, b]$, so the
  products $u' v$ and $u v'$ are integrable (one factor continuous, the other
  integrable), whence $(u v)' in R[a, b]$ with $u v$ as an antiderivative.
  By the #link(<thm:newton-leibniz>)[generalized Newton-Leibniz formula],
  $ integral_a^b (u'(x) v(x) + u(x) v'(x)) dif x = u(b) v(b) - u(a) v(a), $
  which is exactly the asserted identity after rearrangement.
]

#proposition(name: "Symmetry of Definite Integrals")[
  Let $f in R[c, d]$, put $s = (c + d)/2$, and denote by $tilde(f)(x) = f(c + d - x)$ the reflection of $f$ in the midpoint of $[c, d]$.
  + *Interval reproduction:* $integral_c^d f(x) dif x = integral_c^d tilde(f)(x) dif x$.
  + *Even reflection:* if $tilde(f) = f$, then $integral_c^d f(x) dif x = 2 integral_c^s f(x) dif x$.
  + *Odd reflection:* if $tilde(f) = -f$, then $integral_c^d f(x) dif x = 0$.
  + *General reflection:* if $f + tilde(f) = g$, then $integral_c^d f(x) dif x = integral_c^s g(x) dif x$.
] <prop:integral-symmetry>

#proof[
  The substitution $x = c + d - t$ maps $[c, d]$ onto itself and reverses it, which gives the first identity.
  If $tilde(f) = f$, the two halves $[c, s]$ and $[s, d]$ carry equal integrals; if $tilde(f) = -f$, they carry opposite ones. The second and third identities follow.

  For the fourth, write $f = (g + (f - tilde(f)))/2$.
  The second summand is odd about $s$ and contributes nothing, so $integral_c^d f = 1/2 integral_c^d g$.
  Since $g = f + tilde(f)$ is always even about $s$, this equals $integral_c^s g$.
]

The case $c = 0$, $d = a$, in which the reflection is $x -> a - x$, is the form that occurs in most computations.
The standard uses of the reproduction identity are collected in *Interval Reproduction*.

#proposition(name: "Periodicity of Definite Integrals")[
  Let $f$ be an integrable periodic function with period $T$. Then for every
  $a$,
  $ integral_a^(a + T) f(x) dif x = integral_0^T f(x) dif x. $
] <prop:integral-periodicity>

#example(name: "Wallis's Recursion Formula")[
  Prove the recursion formula (Wallis formula) by the method of recursion:
  $
    integral_0^(pi/2) sin^n x dif x
    = integral_0^(pi/2) cos^n x dif x
    = cases((n - 1)!! / n!! dot pi / 2 quad & "if" n "is even", (n - 1)!! / n!! quad & "if" n "is odd")
  $
] <ex:wallis>

#solution[
  The equality of the two integrals is the exchange of $sin$ and $cos$ recorded in
  *Interval Reproduction*, realized by the substitution $t = pi/2 - x$.
  Integration by parts yields
  $
    I_n & = integral_0^(pi/2) sin^(n - 1) x dif (-cos x) \
        & = (-sin^(n - 1) x cos x) |_0^(pi/2) + integral_0^(pi/2) cos x dif (sin^(n - 1) x) \
        & = (n - 1) integral_0^(pi/2) sin^(n - 2) x cos^2 x dif x \
        & = (n - 1) I_(n - 2) - (n - 1) I_n,
  $
  whence $I_n = (n - 1) / n I_(n - 2)$ for $n >= 2$, and therefore
  $
    I_n = cases((n - 1)!! / n!! quad & "if" n = 2k + 1, (n - 1)!! / n!! dot pi / 2 quad & "if" n = 2k) quad (k in bb(N)).
  $
]

#note[
  The first formula gives rise to the Wallis product.
]

#note[
  For integrals of the form $integral_alpha^beta sin^m x cos^n x dif x$: when
  one of $m, n$ is odd, the value can be obtained directly by substitution;
  when both are even, one generally has to lower the powers to $1$ by
  trigonometric identities first. However, when $alpha = 0$ and $beta = pi/2$,
  the recursion above applies as soon as one of $m, n$ is even.
]

#example(name: "Simpson's Rule")[
  // 万能公式
  If $p(x)$ is a polynomial of degree at most $3$, then
  $ integral_a^b p(x) dif x = 1/6 (p(a) + 4 p((a + b) / 2) + p(b)) (b - a). $
] <ex:simpson-formula>

#example(name: "A Collection of Computations")[
  Evaluate:
  + $I = integral_0^1 (ln(1 + x)) / (1 + x^2) dif x$;
  + $integral_0^(pi/2) (sin^2 x) / (sin x + cos x) dif x$;
  + $integral_0^2 ((x - 1)^2 + 1) / ((x - 1)^2 + x^2 (x - 2)^2) dif x$;
  + $integral_0^(pi/2) sin x ln(sin x) dif x$.
] <ex:integral-computations>

#solution[
  + Substitute $x = tan t$:
    $
      I & = integral_0^(pi/4) ln(1 + tan t) dif t
          = integral_0^(pi/4) ln((sin t + cos t) / (cos t)) dif t \
        & = integral_0^(pi/4) ln((sqrt(2) cos(pi/4 - t)) / (cos t)) dif t \
        & = integral_0^(pi/4) ln sqrt(2) dif t
          + integral_0^(pi/4) ln cos(pi/4 - t) dif t
          - integral_0^(pi/4) ln cos t dif t.
    $
    Moreover, by #link(<prop:integral-symmetry>)[the symmetry of definite integrals] and the substitution $u = pi/4 - t$,
    $integral_0^(pi/4) ln cos(pi/4 - t) dif t = integral_0^(pi/4) ln cos u dif u$.
    The last two integrals cancel, and therefore
    $I = integral_0^(pi/4) ln sqrt(2) dif t = pi/8 ln 2$.
  + By #link(<prop:integral-symmetry>)[the symmetry of definite integrals] and the substitution $x = pi/2 - t$ the integral equals
    $integral_0^(pi/2) (cos^2 x) / (sin x + cos x) dif x$. Hence
    $
      integral_0^(pi/2) (sin^2 x) / (sin x + cos x) dif x
      & = 1/2 integral_0^(pi/2) (sin^2 x + cos^2 x) / (sin x + cos x) dif x \
      & = 1/2 integral_0^(pi/2) (dif x) / (sin x + cos x) \
      & = 1/(2 sqrt(2)) integral_0^(pi/2) (dif x) / (sin(x + pi/4))
      = ln(1 + sqrt(2)) / sqrt(2),
    $
    the last step using
    $integral_(pi/4)^((3 pi)/4) (dif u) / (sin u) = ln tan((3 pi)/8) - ln tan(pi/8) = 2 ln(1 + sqrt(2))$
    under the substitution $u = x + pi/4$.
  + Let $f(x) = ((x - 1)^2 + 1) / ((x - 1)^2 + x^2 (x - 2)^2)$. Then
    $
      F_1 (x) = cases(arctan((x (x - 2)) / (x - 1)) quad & "if" x in [0, 1), pi/2 quad & "if" x = 1)
    $
    is an antiderivative of $f$ on $[0, 1]$, and
    $
      F_2 (x) = cases(arctan((x (x - 2)) / (x - 1)) quad & "if" x in (1, 2], -pi/2 quad & "if" x = 1)
    $
    is an antiderivative of $f$ on $[1, 2]$. By additivity over sub-intervals
    and the #link(<thm:newton-leibniz>)[Newton-Leibniz formula] on each piece,
    $
      integral_0^2 f(x) dif x = F_1 (x) |_0^1 + F_2 (x) |_1^2 = pi.
    $
  + Since $sin x ln(sin x) = O(1)$ as $x -> 0^+$, the integral is a proper
    one. Integration by parts gives
    $
      I & = integral_0^(pi/2) ln(sin x) dif (1 - cos x) \
        & = (1 - cos x) ln(sin x) |_0^(pi/2) - integral_0^(pi/2) (1 - cos x) dif (ln(sin x)) \
        & = -integral_0^(pi/2) (1 - cos x) (cos x) / (sin x) dif x \
        & = -integral_0^(pi/2) (sin x cos x) / (1 + cos x) dif x \
        & = integral_0^(pi/2) (-sin x + (sin x) / (1 + cos x)) dif x \
        & = (cos x - ln(1 + cos x)) |_0^(pi/2) \
        & = ln 2 - 1.
    $
]

#caution[
  In item 3 one must not regard $arctan((x (x - 2)) / (x - 1))$ as an
  antiderivative on $[0, 2]$ and apply the Newton-Leibniz formula directly:
  it has a discontinuity at $x = 1$ inside $[0, 2]$, so it cannot be an
  antiderivative there. One should split the integral over $[0, 1]$ and
  $[1, 2]$ by additivity and apply the Newton-Leibniz formula to each piece.
  Cauchy gave a similar example:
  $integral_0^((3 pi)/4) (sin x) / (1 + cos^2 x) dif x$.
]

=== Interval Reproduction // 区间再现

The first item of #link(<prop:integral-symmetry>)[the symmetry proposition] says that integrating $f$ over $[c, d]$ and integrating its reflection in the midpoint give the same number.
The formula is rarely used on its own; what makes it useful is that the reproduced copy can be added to, or subtracted from, the original.

Three patterns cover almost all applications.

- *Eliminating a linear factor.* If $f(sin x)$ is unchanged by $x -> pi - x$, then the reproduced copy of $x$ cancels $x$ itself:
  $ integral_0^pi x f(sin x) dif x = pi/2 integral_0^pi f(sin x) dif x. $
- *Exchanging $sin$ and $cos$.* On $[0, pi/2]$ the reflection $x -> pi/2 - x$ swaps the two functions, so
  $ integral_0^(pi/2) f(sin x, cos x) dif x = integral_0^(pi/2) f(cos x, sin x) dif x; $
  in particular $integral_0^(pi/2) sin^n x dif x = integral_0^(pi/2) cos^n x dif x$.
- *Averaging a fraction to a constant.* If $g(x) + g(c + d - x) = 1$, the integral equals half the length of the interval.
  For instance $integral_0^(pi/2) (dif x)/(1 + tan^alpha x) = pi/4$ for every real $alpha$, because $tan(pi/2 - x) = 1/(tan x)$.

#example(name: "Eliminating a Linear Factor")[
  Evaluate
  $ I = integral_0^pi (x sin x)/(1 + cos^2 x) dif x. $
] <ex:reproduction-eliminating-factor>

#solution[
  Without the factor $x$ the integrand is unchanged by $x -> pi - x$, since $sin(pi - x) = sin x$ and $cos^2 (pi - x) = cos^2 x$.
  Adding the reproduced copy therefore merges the two copies of $x$ into the constant $pi$:
  $ 2 I = integral_0^pi (x + pi - x) (sin x)/(1 + cos^2 x) dif x = pi integral_0^pi (sin x)/(1 + cos^2 x) dif x. $

  Since $(-arctan(cos x))' = (sin x)/(1 + cos^2 x)$,
  $ integral_0^pi (sin x)/(1 + cos^2 x) dif x = -arctan(cos x) |_0^pi = pi/4 + pi/4 = pi/2, $
  and hence $I = pi^2/4$.
]

#example(name: "Symmetrizing a Trigonometric Fraction")[
  Show that for every real $alpha$,
  $ integral_0^(pi/2) (dif x)/(1 + tan^alpha x) = pi/4. $
] <ex:reproduction-symmetrizing-fraction>

#solution[
  Put $g(x) = 1/(1 + tan^alpha x)$ and apply the general reflection identity on $[0, pi/2]$.
  Since $tan(pi/2 - x) = 1/(tan x)$,
  $ g(x) + g(pi/2 - x) = 1/(1 + tan^alpha x) + (tan^alpha x)/(1 + tan^alpha x) = 1, $
  so
  $ integral_0^(pi/2) g(x) dif x = integral_0^(pi/4) dif x = pi/4. $

  Dividing numerator and denominator of $(sin^alpha x)/(sin^alpha x + cos^alpha x)$ by $cos^alpha x$ turns the integrand into $(tan^alpha x) / (1 + tan^alpha x) = 1 - g(x)$, whose integral over $[0, pi/2]$ is $pi/2 - pi/4 = pi/4$. Hence
  $ integral_0^(pi/2) (sin^alpha x)/(sin^alpha x + cos^alpha x) dif x = pi/4 $
  as well.
]

== Integral Inequalities // 积分不等式

#theorem(name: "Integral Inequalities")[
  + *Hadamard inequality.* Let $f$ be convex on $(a, b)$. Then for every pair
    $x_1, x_2 in (a, b)$ with $x_1 < x_2$,
    $
      f((x_1 + x_2) / 2) <= 1/(x_2 - x_1) integral_(x_1)^(x_2) f(t) dif t
      <= (f(x_1) + f(x_2)) / 2.
    $
  + *Schwarz inequality.* Let $f, g in R[a, b]$. Then
    $
      (integral_a^b f(x) g(x) dif x)^2
      <= integral_a^b f^2 (x) dif x dot integral_a^b g^2 (x) dif x.
    $
  + *Hölder inequality.* Let $f, g in R[a, b]$, and let $p, q$ be conjugate
    exponents, i.e. $p > 0$, $q > 0$, $1/p + 1/q = 1$. Then
    $
      integral_a^b abs(f(x) g(x)) dif x
      <= (integral_a^b abs(f(x))^p dif x)^(1/p)
      (integral_a^b abs(g(x))^q dif x)^(1/q).
    $
  + *Young inequality.* Let $y = f(x) in C[0, +oo)$ be strictly increasing
    with $f(0) = 0$, and denote its inverse function by $x = f^(-1) (y)$. Then
    $
      integral_0^a f(x) dif x + integral_0^b f^(-1) (y) dif y >= a b
      quad (a > 0, b > 0).
    $
  + *Minkowski inequality.* Let $f, g in R[a, b]$. Then
    $
      lr({integral_a^b (f(x) + g(x))^2 dif x})^(1/2)
      <= lr({integral_a^b f^2 (x) dif x})^(1/2)
      + lr({integral_a^b g^2 (x) dif x})^(1/2).
    $
  + *Chebyshev inequality.* Call $f, g$ *similarly ordered* if
    $forall x_1, x_2: (f(x_1) - f(x_2))(g(x_1) - g(x_2)) >= 0$. Then
    $
      integral_a^b f(x) dif x dot integral_a^b g(x) dif x
      <= (b - a) integral_a^b f(x) g(x) dif x.
    $

    *Discrete form.* Let the sequences ${a_n}$ and ${b_n}$ be similarly
    ordered, i.e. $forall i, j: (a_i - a_j)(b_i - b_j) >= 0$. Then
    $
      (sum_(i=1)^n a_i)(sum_(i=1)^n b_i) <= n sum_(i=1)^n a_i b_i.
    $
    If the sequences are oppositely ordered, the inequality reverses.
] <thm:integral-inequalities>

#proof[
  We prove the Hölder inequality. If $f equiv 0$ or $g equiv 0$, the
  inequality is trivial; otherwise set
  $
    phi(x) = abs(f(x)) / (integral_a^b abs(f(x))^p dif x)^(1/p), quad
    psi(x) = abs(g(x)) / (integral_a^b abs(g(x))^q dif x)^(1/q), quad x in [a, b].
  $
  By the positivity part of the
  #link(<prop:riemann-integral-properties>)[properties of the Riemann
    integral], $integral_a^b abs(f(x))^p dif x > 0$ and
  $integral_a^b abs(g(x))^q dif x > 0$. The elementary Hölder inequality
  $a b <= a^p / p + b^q / q$ gives
  $phi(x) psi(x) <= phi(x)^p / p + psi(x)^q / q$, i.e.
  $
    (abs(f(x) g(x))) / ((integral_a^b abs(f(x))^p dif x)^(1/p) (integral_a^b abs(g(x))^q dif x)^(1/q))
    <= (abs(f(x))^p) / (p integral_a^b abs(f(x))^p dif x)
    + (abs(g(x))^q) / (q integral_a^b abs(g(x))^q dif x),
    quad x in [a, b].
  $
  Integrating both sides over $[a, b]$ and using the linearity of the
  integral,
  $
    (integral_a^b abs(f(x) g(x)) dif x) / ((integral_a^b abs(f(x))^p dif x)^(1/p) (integral_a^b abs(g(x))^q dif x)^(1/q))
    <= 1/p + 1/q = 1.
  $
  Multiplying both sides by
  $(integral_a^b abs(f(x))^p dif x)^(1/p) (integral_a^b abs(g(x))^q dif x)^(1/q)$
  yields the claim.
]

#example(name: "An Integral Inequality for Convex Functions")[
  Let $f(t)$ be convex on $[0, 1]$. Prove that
  $
    integral_0^1 t (1 - t) f(t) dif t
    <= 1/3 integral_0^1 (t^3 + (1 - t)^3) f(t) dif t.
  $
] <ex:convex-integral-inequality>

#proof[
  Since $f$ is convex on $[0, 1]$, for any $t in (0, 1)$ and $x in [0, 1]$ we
  have the convex combination
  $ t = (1 - t)(t x) + t (1 - x + t x), $
  whence
  $ f(t) <= (1 - t) f(t x) + t f(1 - x + t x). $
  Integrating both sides with respect to $x$ from $0$ to $1$ and evaluating
  the two integrals by the substitutions $u = t x$ and $u = 1 - (1 - t) x$,
  respectively, we get
  $
    f(t) <= (1 - t) integral_0^1 f(t x) dif x + t integral_0^1 f(1 - x + t x) dif x
    = (1 - t)/t integral_0^t f(x) dif x + t/(1 - t) integral_t^1 f(x) dif x.
  $
  Multiplying both sides by $t (1 - t)$ and integrating with respect to $t$
  from $0$ to $1$, we have
  $
    integral_0^1 t (1 - t) f(t) dif t
    <= integral_0^1 (1 - t)^2 [integral_0^t f(x) dif x] dif t
    + integral_0^1 t^2 [integral_t^1 f(x) dif x] dif t.
  $
  Changing the order of integration on the right-hand side,
  $
    integral_0^1 (1 - t)^2 [integral_0^t f(x) dif x] dif t
    = integral_0^1 f(x) [integral_x^1 (1 - t)^2 dif t] dif x
    = 1/3 integral_0^1 (1 - x)^3 f(x) dif x,
  $
  and similarly
  $integral_0^1 t^2 [integral_t^1 f(x) dif x] dif t = 1/3 integral_0^1 x^3 f(x) dif x$.
  Thus the desired inequality is proven.
]

== Applications of Definite Integrals // 定积分的应用


=== Polar Coordinate System // 极坐标系

#text(size: 8.5pt)[#tex-table(
  ([Category], [Explicit Cartesian Equation], [Parametric Cartesian Equation], [Polar Equation]),
  (
    [Equation],
    [$y = f(x), x in [a, b]$],
    [$x = x(t), y = y(t), t in [T_1, T_2]$],
    [$r = r(theta), theta in [alpha, beta]$],
  ),
  (
    [Area of a plane region],
    [$integral_a^b f(x) dif x$],
    [$integral_(T_1)^(T_2) abs(y(t) x'(t)) dif t$],
    [$1/2 integral_alpha^beta r^2 (theta) dif theta$],
  ),
  (
    [Infinitesimal arc length],
    [$dif l = sqrt(1 + [f'(x)]^2) dif x$],
    [$dif l = sqrt([x'(t)]^2 + [y'(t)]^2) dif t$],
    [$dif l = sqrt(r^2 (theta) + r'^2 (theta)) dif theta$],
  ),
  (
    [Curve length],
    [$integral_a^b sqrt(1 + [f'(x)]^2) dif x$],
    [$integral_(T_1)^(T_2) sqrt([x'(t)]^2 + [y'(t)]^2) dif t$],
    [$integral_alpha^beta sqrt(r^2 (theta) + r'^2 (theta)) dif theta$],
  ),
  (
    [Volume of a solid of revolution],
    [$pi integral_a^b [f(x)]^2 dif x$],
    [$pi integral_(T_1)^(T_2) y^2 (t) x'(t) dif t$],
    [$2/3 pi integral_alpha^beta r^3 (theta) sin theta dif theta$],
  ),
  (
    [Surface area of a solid of revolution],
    [$2 pi integral_a^b f(x) sqrt(1 + [f'(x)]^2) dif x$],
    [$2 pi integral_(T_1)^(T_2) y(t) sqrt([x'(t)]^2 + [y'(t)]^2) dif t$],
    [$2 pi integral_alpha^beta r(theta) sin theta sqrt(r^2 (theta) + r'^2 (theta)) dif theta$],
  ),
)] // 曲率小节：md 为空节，不迁

// B7: ch07 Improper Integral（反常积分）
= Improper Integral // 反常积分

The Riemann integral presupposes a bounded integrand on a finite interval.
Relaxing either requirement leads to improper integrals: the infinite
integrals over unbounded intervals and the defective integrals of unbounded
functions. Throughout this chapter, "integrable" refers to this improper
sense unless stated otherwise.

== Infinite and Defective Integrals // 无穷积分与瑕积分

#definition(name: "Infinite Integral")[
  Let $f(x)$ be defined on $[a, +oo)$ and Riemann integrable on every finite
  subinterval $[a, A] subset [a, +oo)$. If the limit
  $ lim_(A -> +oo) integral_a^A f(x) dif x $
  exists, then the improper integral $integral_a^(+oo) f(x) dif x$ is said to
  *converge* (or $f(x)$ is said to be *integrable* on $[a, +oo)$), and its
  value is
  $ integral_a^(+oo) f(x) dif x = lim_(A -> +oo) integral_a^A f(x) dif x; $
  otherwise the integral is said to *diverge*.
] <def:infinite-integral>

#note[
  The integral $integral_(-oo)^(+oo) f(x) dif x$ converges only when both
  $integral_a^(+oo) f(x) dif x$ and $integral_(-oo)^a f(x) dif x$ converge.
]

#definition(name: "Defective Integral")[
  Let $f(x)$ be unbounded in the left neighbourhood of $x = b$. If for every
  $eta in (0, b - a)$ the function $f(x)$ is bounded and Riemann integrable
  on $[a, b - eta]$, and the limit
  $ lim_(eta -> 0^+) integral_a^(b - eta) f(x) dif x $
  exists, then the improper integral $integral_a^b f(x) dif x$ is said to
  *converge* (or the unbounded function $f(x)$ is said to be *integrable* on
  $[a, b]$), with
  $ integral_a^b f(x) dif x = lim_(eta -> 0^+) integral_a^(b - eta) f(x) dif x; $
  otherwise the integral is said to *diverge*.
] <def:defective-integral>

#note[
  Infinite integrals and defective integrals can often be converted into one
  another, e.g. by a substitution such as $x = 1/t$.
]

#note[
  For improper integrals, linearity, order-preservation and additivity over
  intervals still hold; however, two (improperly) integrable functions need
  not have an integrable product.
]

#example(name: "p-Integrals")[
  For the infinite integral
  $ integral_1^(+oo) (dif x) / x^p $
  the integral converges to $1/(p - 1)$ when $p > 1$ and diverges when
  $p <= 1$. For the defective integral
  $ integral_0^1 (dif x) / x^p $
  the integral converges to $1/(1 - p)$ when $p < 1$ and diverges when
  $p >= 1$.
] <ex:p-integrals>

#solution[
  For $p != 1$,
  $ integral_1^A (dif x) / x^p = (A^(1 - p) - 1) / (1 - p) $
  has a finite limit as $A -> +oo$ exactly when $1 - p < 0$; for $p = 1$ the
  integral equals $ln A -> +oo$. Similarly,
  $ integral_eta^1 (dif x) / x^p = (1 - eta^(1 - p)) / (1 - p) $
  has a finite limit as $eta -> 0^+$ exactly when $1 - p > 0$; for $p = 1$ it
  equals $-ln eta -> +oo$.
]

#definition(name: "Cauchy Principal Value")[
  If the limit
  $ lim_(A -> +oo) integral_(-A)^A f(x) dif x = lim_(A -> +oo) (F(A) - F(-A)) $
  converges, its value is called the *Cauchy principal value* of
  $integral_(-oo)^(+oo) f(x) dif x$, denoted by
  $ (upright("cpv")) integral_(-oo)^(+oo) f(x) dif x. $
  When $integral_(-oo)^(+oo) f(x) dif x$ converges, it equals its Cauchy
  principal value; however, a divergent integral may still possess a Cauchy
  principal value.
] <def:cauchy-principal-value>

== Convergence Tests for Improper Integrals // 反常积分审敛法

#definition(name: "Absolute and Conditional Convergence")[
  Let $f(x) in R[a, A] subset [a, +oo)$, and suppose
  $integral_a^(+oo) abs(f(x)) dif x$ converges. Then
  $integral_a^(+oo) f(x) dif x$ is said to be *absolutely convergent* (or
  $f(x)$ is *absolutely integrable* on $[a, +oo)$).

  If $integral_a^(+oo) f(x) dif x$ converges but is not absolutely
  convergent, then $integral_a^(+oo) f(x) dif x$ is said to be *conditionally
  convergent*.
] <def:abs-cond-convergence-integral>

=== Infinite Integrals // 无穷积分

#theorem(name: "Cauchy Convergence Criterion for Infinite Integrals")[
  The necessary and sufficient condition for the convergence of the infinite
  integral $integral_a^(+oo) f(x) dif x$ is
  $
    forall epsilon > 0, exists A_0 > max{a, 0}, forall A', A'' > A_0:
    abs(integral_(A')^(A'') f(x) dif x) < epsilon.
  $
] <thm:cauchy-criterion-infinite-integral>

#proof[
  Set $F(A) = integral_a^A f(x) dif x$. By
  #link(<def:infinite-integral>)[definition], the improper integral converges
  if and only if $lim_(A -> +oo) F(A)$ exists and is finite. By the Cauchy
  criterion for function limits, this holds if and only if for every
  $epsilon > 0$ there is $A_0 > max{a, 0}$ such that for all
  $A', A'' > A_0$,
  $ abs(F(A') - F(A'')) = abs(integral_(A')^(A'') f(x) dif x) < epsilon, $
  which is precisely the asserted condition.
]

#corollary(name: "Absolute Convergence Implies Convergence")[
  If $integral_a^(+oo) abs(f(x)) dif x$ converges, then so does
  $integral_a^(+oo) f(x) dif x$.
] <cor:absolute-implies-convergence>

#proof[
  For $A', A'' > A_0$,
  $ abs(integral_(A')^(A'') f(x) dif x) <= integral_(A')^(A'') abs(f(x)) dif x < epsilon, $
  so #link(<thm:cauchy-criterion-infinite-integral>)[the Cauchy criterion]
  applies to $f$ itself.
]

#theorem(name: "Comparison Tests for Infinite Integrals")[
  + *Comparison test.* Let $f(x), g(x)$ be defined on $[a, +oo)$ with
    $0 <= f(x) <= K g(x)$ for a constant $K > 0$. Then
    (i) if $integral_a^(+oo) g(x) dif x$ converges, so does
    $integral_a^(+oo) f(x) dif x$;
    (ii) if $integral_a^(+oo) f(x) dif x$ diverges, so does
    $integral_a^(+oo) g(x) dif x$.
  + *Limit form.* Let $f(x), g(x) > 0$ on $[a, +oo)$ and
    $lim_(x -> +oo) f(x) / g(x) = l$. Then
    (i) if $0 <= l < +oo$ and $integral_a^(+oo) g(x) dif x$ converges, so
    does $integral_a^(+oo) f(x) dif x$;
    (ii) if $0 < l <= +oo$ and $integral_a^(+oo) g(x) dif x$ diverges, so
    does $integral_a^(+oo) f(x) dif x$.
    In particular, for $0 < l < +oo$ the two integrals converge or diverge
    simultaneously.
  + *Comparison with p-integrals.* Let $f(x) >= 0$ on
    $[a, +oo) subset (0, +oo)$.
    (i) if $f(x) <= K / x^p$ and $p > 1$, then $integral_a^(+oo) f(x) dif x$
    converges;
    (ii) if $f(x) >= K / x^p$ and $p <= 1$, then $integral_a^(+oo) f(x) dif x$
    diverges.
  + *Limit form with p-integrals.* Let $f(x) >= 0$ on
    $[a, +oo) subset (0, +oo)$ and $lim_(x -> +oo) x^p f(x) = l$. Then
    (i) if $0 <= l < +oo$ and $p > 1$, then $integral_a^(+oo) f(x) dif x$
    converges;
    (ii) if $0 < l <= +oo$ and $p <= 1$, then $integral_a^(+oo) f(x) dif x$
    diverges.
] <thm:comparison-tests-infinite-integral>

#theorem(name: "Abel-Dirichlet Test")[
  The infinite integral $integral_a^(+oo) f(x) g(x) dif x$ converges if
  either of the following two conditions is satisfied:
  - *Abel*: $integral_a^(+oo) f(x) dif x$ converges, and $g(x)$ is monotonic
    and bounded on $[a, +oo)$.
  - *Dirichlet*: $F(A) = integral_a^A f(x) dif x$ is bounded on $[a, +oo)$,
    $g(x)$ is monotonic on $[a, +oo)$, and $lim_(x -> +oo) g(x) = 0$.
] <thm:abel-dirichlet-infinite-integral>

#proof[
  *Abel.* Suppose $abs(g(x)) <= M$ for all $x in [a, +oo)$. Since
  $integral_a^(+oo) f(x) dif x$ converges,
  #link(<thm:cauchy-criterion-infinite-integral>)[the Cauchy criterion]
  provides $A_0 > max{a, 0}$ such that for all $A'' > A' > A_0$,
  $ abs(integral_(A')^(A'') f(x) dif x) < epsilon / (2 M). $
  By the general form of the second integral mean value theorem
  (#link(<thm:integral-mean-value>)[Bonnet's formula]), there exists
  $xi in [A', A'']$ with
  $
    integral_(A')^(A'') f(x) g(x) dif x
    = g(A') integral_(A')^(xi) f(x) dif x + g(A'') integral_(xi)^(A'') f(x) dif x,
  $
  hence
  $
    abs(integral_(A')^(A'') f(x) g(x) dif x) & <= abs(g(A')) abs(integral_(A')^(xi) f(x) dif x)
                                               + abs(g(A'')) abs(integral_(xi)^(A'') f(x) dif x) \
                                             & < M dot epsilon / (2 M) + M dot epsilon / (2 M) = epsilon.
  $
  By the Cauchy criterion, $integral_a^(+oo) f(x) g(x) dif x$ converges.

  *Dirichlet.* Since $F(A)$ is bounded, writing
  $M = sup_(A >= a) abs(F(A))$ gives
  $abs(integral_u^v f(x) dif x) = abs(F(v) - F(u)) <= 2 M$ for all
  $v > u >= a$. As $g(x) -> 0$, for every $epsilon > 0$ there is $A_0$ such
  that $abs(g(x)) < epsilon / (4 M)$ for all $x > A_0$. For $A'' > A' > A_0$,
  Bonnet's formula again yields $xi in [A', A'']$ with
  $
    abs(integral_(A')^(A'') f(x) g(x) dif x) & <= abs(g(A')) abs(integral_(A')^(xi) f(x) dif x)
                                               + abs(g(A'')) abs(integral_(xi)^(A'') f(x) dif x) \
                                             & < epsilon / (4 M) dot 2 M + epsilon / (4 M) dot 2 M = epsilon,
  $
  and the Cauchy criterion concludes the proof.
]

=== Defective Integrals // 瑕积分

#theorem(name: "Cauchy Convergence Criterion for Defective Integrals")[
  The defective integral $integral_a^b f(x) dif x$ (singularity at the upper
  limit $b$) converges if and only if
  $
    forall epsilon > 0, exists delta > 0, forall eta', eta'' in (0, delta):
    abs(integral_(b - eta')^(b - eta'') f(x) dif x) < epsilon.
  $
] <thm:cauchy-criterion-defective-integral>

#theorem(name: "Comparison with p-Integrals for Defective Integrals")[
  Let $f(x) >= 0$ on $[a, b)$, and suppose that on some left neighbourhood
  $[b - eta_0, b)$ of $b$ there is a constant $K > 0$ such that:
  + *Comparison.* (i) if $f(x) <= K / (b - x)^p$ and $p < 1$, then
    $integral_a^b f(x) dif x$ converges; (ii) if $f(x) >= K / (b - x)^p$ and
    $p >= 1$, then $integral_a^b f(x) dif x$ diverges.
  + *Limit form.* If $lim_(x -> b^-) (b - x)^p f(x) = l$, then
    (i) $0 <= l < +oo$ and $p < 1$ imply convergence;
    (ii) $0 < l <= +oo$ and $p >= 1$ imply divergence.
] <thm:comparison-tests-defective-integral>

#theorem(name: "Abel-Dirichlet Test for Defective Integrals")[
  The defective integral $integral_a^b f(x) g(x) dif x$ (singularity at the
  upper limit $b$) converges if either of the following two conditions is
  satisfied:
  - *Abel*: $integral_a^b f(x) dif x$ converges, and $g(x)$ is monotonic and
    bounded on $[a, b)$.
  - *Dirichlet*: $F(eta) = integral_a^(b - eta) f(x) dif x$ is bounded on
    $(0, b - a]$, $g(x)$ is monotonic on $[a, b)$, and
    $lim_(x -> b^-) g(x) = 0$.
] <thm:abel-dirichlet-defective-integral>

=== Examples // 例题

#example(name: "Convergence and Divergence Discussions")[
  Discuss the convergence of the following improper integrals:
  $
    & (1) quad integral_0^(+oo) (sin x) / x^p dif x quad (p > 0), \
    & (2) quad integral_0^(+oo) (sin x) / (x^p + sin x) dif x, \
    & (3) quad integral_0^(1/e) (dif x) / (x^p ln x) quad (p > 0), \
    & (4) quad integral_0^1 sin(1/x) / x^p dif x quad (p < 2).
  $
] <ex:improper-convergence>

#solution[
  *1).* First let $0 < p <= 1$. Since
  $(sin x) / x^p = x^(1 - p) dot (sin x) / x$ has a finite limit at $x = 0^+$
  (namely 0 for $p < 1$ and 1 for $p = 1$), $x = 0$ is not a singular point.
  On $[1, +oo)$ the factor $1/x^p$ decreases to 0 while
  $abs(integral_1^A sin x dif x) <= 2$ is bounded, so
  $integral_1^(+oo) (sin x) / x^p dif x$ converges by
  #link(<thm:abel-dirichlet-infinite-integral>)[Dirichlet's test]. It does
  not converge absolutely: on $[1, +oo)$,
  $ abs((sin x) / x^p) >= (sin^2 x) / x^p = 1 / (2 x^p) - (cos 2 x) / (2 x^p), $
  where $integral_1^(+oo) (cos 2 x) / (2 x^p) dif x$ converges (Dirichlet's
  test again) while $integral_1^(+oo) 1/(2 x^p) dif x$ diverges for
  $p <= 1$; hence $integral_1^(+oo) (sin^2 x) / x^p dif x$ diverges, and the
  comparison test forces $integral_1^(+oo) abs((sin x) / x^p) dif x$ to diverge
  too. The original integral is therefore conditionally convergent for
  $0 < p <= 1$.

  Now let $p > 1$, so that $x = 0$ is a singular point. Split the integral at
  $x = 1$:
  $ I_1 = integral_0^1 (sin x) / x^p dif x, quad I_2 = integral_1^(+oo) (sin x) / x^p dif x. $
  For $I_2$, $abs((sin x) / x^p) <= 1/x^p$ with $p > 1$, so $I_2$ converges
  absolutely. For $I_1$, $(sin x) / x^p tilde.op x^(1 - p)$ as $x -> 0^+$, so
  by the limit-form comparison with p-integrals $I_1$ converges (the
  integrand being of constant sign near 0, this is absolute convergence)
  precisely when $1 - p > -1$, i.e. $p < 2$, and diverges to $+oo$ when
  $p >= 2$. In summary, the integral is conditionally convergent for
  $0 < p <= 1$, absolutely convergent for $1 < p < 2$, and divergent for
  $p >= 2$.

  *2).* For $p > 0$ the integrand stays bounded near $x = 0^+$ (it tends to 0
  for $p < 1$, to $1/2$ for $p = 1$ and to 1 for $p > 1$), so only
  $integral_1^(+oo)$ needs discussion. The identity
  $ (sin x) / (x^p + sin x) = (sin x) / x^p - (sin^2 x) / (x^p (x^p + sin x)) $
  follows by direct combination. The first term on the right converges
  conditionally for $0 < p <= 1$ and absolutely for $p > 1$ (item 1). For the
  second term, whose integrand is non-negative on $[1, +oo)$:
  - if $0 < p <= 1/2$, then since $x^p + 1 <= 2 x^p$ for $x >= 1$,
    $ (sin^2 x) / (x^p (x^p + sin x)) >= (sin^2 x) / (x^p (x^p + 1)) >= (sin^2 x) / (2 x^(2p)), $
    and $integral_1^(+oo) (sin^2 x) / x^(2p) dif x$ diverges for $2p <= 1$
    (write $sin^2 x = (1 - cos 2 x)/2$: the $cos$ term converges by
    Dirichlet's test while $integral_1^(+oo) (dif x) / x^(2p)$ diverges);
    hence the second integral diverges, and so does the original one;
  - if $p > 1/2$, then for $x$ large enough (say $x >= 2^(1/p)$, so that
    $x^p - 1 > 0$),
    $ 0 <= (sin^2 x) / (x^p (x^p + sin x)) <= 1 / (x^p (x^p - 1)) tilde.op 1 / x^(2p) quad (x -> +oo), $
    and $2p > 1$ makes the right-hand side integrable; hence the second
    integral converges, and the original integral converges exactly as the
    first term does.
  In summary, the integral diverges for $0 < p <= 1/2$, converges
  conditionally for $1/2 < p <= 1$, and converges absolutely for $p > 1$.

  *3).* On $(0, 1/e]$ we have $ln x <= -1$, so $x = 0$ is the only singular
  point.
  - If $0 < p < 1$, take $q = (1 + p)/2 in (p, 1)$. Then
    $ lim_(x -> 0^+) (1/(x^p abs(ln x))) / (1/x^q) = lim_(x -> 0^+) x^(q - p) / abs(ln x) = 0, $
    and $integral_0^(1/e) (dif x) / x^q$ converges since $q < 1$; by the
    limit-form comparison (#link(<thm:comparison-tests-defective-integral>)[defective version]) the original integral converges.
  - If $p > 1$, take $q = (1 + p)/2 in (1, p)$. Then the same limit equals
    $+oo$, while $integral_0^(1/e) (dif x) / x^q$ diverges since $q > 1$; by
    the limit form (case $l = +oo$) the original integral diverges.
  - If $p = 1$, then for every $eta in (0, 1/e)$,
    $ integral_eta^(1/e) (dif x) / (x ln x) = ln abs(ln x) |_eta^(1/e) = -ln(- ln eta) -> -oo quad (eta -> 0^+), $
    so the integral diverges.
  In summary, the integral converges for $0 < p < 1$ and diverges for
  $p >= 1$.

  *4).* Substitute $t = 1/x$:
  $ integral_0^1 sin(1/x) / x^p dif x = integral_1^(+oo) t^(p - 2) sin t dif t. $
  Since $t^(p - 2) = 1/t^(2 - p)$ decreases to 0 (here $p < 2$) and
  $abs(integral_1^A sin t dif t) <= 2$,
  #link(<thm:abel-dirichlet-infinite-integral>)[Dirichlet's test] shows that
  the integral converges. For absolute convergence: if $p < 1$, then
  $abs(sin(1/x) / x^p) <= 1/x^p$ and $integral_0^1 (dif x) / x^p$ converges, so
  the integral is absolutely convergent. If $1 <= p < 2$, then on $(0, 1]$
  $ abs(sin(1/x) / x^p) >= (sin^2(1/x)) / x^p = 1 / (2 x^p) - cos(2/x) / (2 x^p), $
  where
  $integral_0^1 cos(2/x) / x^p dif x = integral_1^(+oo) cos 2 t dot t^(p - 2) dif t$
  converges by Dirichlet's test while $integral_0^1 (dif x) / (2 x^p)$ diverges
  for $p >= 1$; hence the integral is only conditionally convergent.
  In summary, the integral is absolutely convergent for $p < 1$ and
  conditionally convergent for $1 <= p < 2$.
]

#note(title: "Sums and Differences of Improper Integrals")[
  + absolutely convergent $plus.minus$ absolutely convergent = absolutely
    convergent;
  + absolutely convergent $plus.minus$ conditionally convergent =
    conditionally convergent;
  + if one summand diverges, the sum diverges unless an exact cancellation
    occurs.
]

#example(name: "An Exercise on the Logarithmic Integral")[
  Show that the improper integral
  $ integral_0^1 (ln x) / (1 - x^2) dif x $
  converges, and compute its value.
] <ex:logarithmic-integral>

== Special Integrals // 特殊积分

The integrals collected here are the ones that come out in closed form, and they recur throughout analysis and in applications.
They are grouped by the device that evaluates them rather than by the interval of integration.

- *Scaling and translation.* A substitution $x = alpha t + beta$ turns a whole family of integrals into a single one; the Froullani formula and the general Gaussian integral are the two systematic instances.
- *Completing the square.* Every exponent that is quadratic in the variable — with a linear term, a constant term, or complex coefficients — reduces to $e^(-u^2)$ after one translation and one dilation.
- *Summation of a kernel.* When the integrand hides a geometric series, term-by-term integration collapses to its constant term; the Dirichlet, Fejér and Poisson kernels are the prototypes.

=== Definite Integrals // 特殊定积分

#example(name: "The Dirichlet Kernel")[
  Show that for every $n in bb(N)$,
  $ integral_0^pi sin((n + 1/2) x) / sin(x/2) dif x = pi. $
  The integrand $D_n (x) = sin((n + 1/2) x) / sin(x/2)$ is called the
  *Dirichlet kernel*.
] <ex:dirichlet-kernel>

#solution[
  Since $lim_(x -> 0) D_n (x) = 2 n + 1$ is finite, the integrand extends
  continuously to $[0, pi]$ and the integral is proper. The identity
  $ 2 sin(x/2) (1/2 + sum_(k=1)^n cos k x) = sin((n + 1/2) x) $
  follows by telescoping, since
  $2 sin(x/2) cos k x = sin((k + 1/2) x) - sin((k - 1/2) x)$. Hence
  $ 1/2 D_n (x) = 1/2 + sum_(k=1)^n cos k x, $
  and integrating term by term over $[0, pi]$ — each term satisfies
  $integral_0^pi cos k x dif x = (sin(k pi))/k = 0$ — yields
  $ integral_0^pi D_n (x) dif x = 2 (1/2 dot pi) = pi. $
]

#example(name: "The Fejér Integral")[
  For every $n in bb(N)$,
  $ integral_0^pi ((sin(n x/2)) / (sin(x/2)))^2 dif x = n pi. $
] <ex:fejer-integral>

#solution[
  Away from $x = 0$, the integrand is the squared modulus of a geometric sum,
  $ (sin(n x/2)/sin(x/2))^2 = abs(sum_(k=0)^(n-1) e^("i"k x))^2. $
  Expanding the square and collecting the terms with $j - k = m$ gives
  $ abs(sum_(k=0)^(n-1) e^("i"k x))^2 = n + 2 sum_(m=1)^(n-1) (n - m) cos(m x). $
  Every cosine integrates to $sin(m pi)/m = 0$ over $[0, pi]$, so only the constant term survives and the integral equals $n pi$.
  The integrand has a removable singularity at $x = 0$ — its limit there is $n^2$ — hence it is Riemann integrable on $[0, pi]$ and the term-by-term integration above is legitimate.
]

=== Improper Integrals // 特殊反常积分

#example(name: "The Euler Integral")[
  Show that
  $ I = integral_0^(pi/2) ln sin x dif x = integral_0^(pi/2) ln cos x dif x = -pi/2 ln 2. $
] <ex:euler-integral>

#solution[
  The integral converges: near $x = 0$, $ln sin x tilde.op ln x$ and
  $integral_0^epsilon abs(ln x) dif x$ converges. The substitution $x = 2 t$
  gives
  $
    I & = 2 integral_0^(pi/4) ln sin 2 t dif t
        = 2 integral_0^(pi/4) ln(2 sin t cos t) dif t \
      & = pi/2 ln 2 + 2 integral_0^(pi/4) ln sin t dif t
        + 2 integral_0^(pi/4) ln cos t dif t.
  $
  By #link(<prop:integral-symmetry>)[the symmetry of definite integrals], the substitution $t = pi/2 - u$ transforms the last integral into
  $2 integral_(pi/4)^(pi/2) ln sin t dif t$. Therefore
  $
    I = pi/2 ln 2 + 2 (integral_0^(pi/4) + integral_(pi/4)^(pi/2)) ln sin t dif t
    = pi/2 ln 2 + 2 I,
  $
  and solving for $I$ yields $I = -pi/2 ln 2$.
]

#example(name: "The Dirichlet Integral")[
  Show that
  $ integral_0^(+oo) (sin x) / x dif x = pi/2. $
] <ex:dirichlet-integral>

#solution[
  The integral converges conditionally by
  #link(<thm:abel-dirichlet-infinite-integral>)[Dirichlet's test], since
  $1/x -> 0$ monotonically and $abs(integral_0^A sin x dif x) <= 2$.
  By #link(<ex:dirichlet-kernel>)[the Dirichlet kernel integral],
  $ integral_0^pi sin((n + 1/2) x) / (2 sin(x/2)) dif x = pi/2 quad (n in bb(N)). $
  Compare $1/x$ with $1/(2 sin(x/2))$: the difference
  $ f(x) = 1/x - 1/(2 sin(x/2)) = O(x) quad (x -> 0) $
  — indeed $2 sin(x/2) - x = O(x^3)$ — so $f$ extends continuously to
  $[0, pi]$ with $f(0) = 0$. By the Riemann-Lebesgue lemma (if
  $h in R[0, pi]$, then
  $lim_(lambda -> +oo) integral_0^pi h(x) sin(lambda x) dif x = 0$),
  $ lim_(n -> oo) integral_0^pi f(x) sin((n + 1/2) x) dif x = 0. $
  Consequently,
  $
    lim_(n -> oo) integral_0^pi sin((n + 1/2) x) / x dif x
    & = lim_(n -> oo) integral_0^pi sin((n + 1/2) x) / (2 sin(x/2)) dif x \
    & = pi/2.
  $
  On the other hand, the substitution $t = (n + 1/2) x$ gives
  $ integral_0^pi sin((n + 1/2) x) / x dif x = integral_0^((n + 1/2) pi) (sin t) / t dif t. $
  Letting $n -> oo$ and using the convergence of
  $integral_0^(+oo) (sin t) / t dif t$, we conclude
  $integral_0^(+oo) (sin t) / t dif t = pi/2$.
]

#example(name: "A Special Oscillatory Integral")[
  For $a > b > 0$ with $b$ even, consider
  $ integral_0^(+oo) (dif x) / (1 + x^a sin^b x). $
  The case $a = 6, b = 2$ is depicted in
  #link(<fig:special-integral-graph>)[the figure below].
] <ex:special-oscillatory-integral>

#solution[
  The integrand is continuous and positive on $[0, +oo)$, so the improper integral converges exactly when its partial integrals stay bounded.
  Split $[0, +oo)$ into periods and estimate each of them.

  *Step 1 (the $k$-th period).* On $[k pi, (k+1) pi]$ put $u = x - k pi in [0, pi]$.
  Since $b$ is even, $sin^b x = sin^b u$, and since $x >= k pi$,
  $ integral_(k pi)^((k+1) pi) (dif x)/(1 + x^a sin^b x) <= integral_0^pi (dif u)/(1 + (k pi)^a sin^b u). $

  *Step 2 (size of one period).* On $[0, pi/2]$ one has $sin u >= 2 u/pi$, and the substitution $s = 2 u/pi$ followed by $s = A^(-1/b) w$ with $A = (k pi)^a$ gives
  $
    integral_0^(pi/2) (dif u)/(1 + A sin^b u) & <= integral_0^(pi/2) (dif u)/(1 + A (2 u/pi)^b)
                                                = pi/2 integral_0^1 (dif s)/(1 + A s^b) \
                                              & = pi/2 A^(-1/b) integral_0^(A^(1/b)) (dif w)/(1 + w^b)
                                                <= pi/2 C_b (k pi)^(-a/b),
  $
  where $C_b = integral_0^(+oo) (dif w)/(1 + w^b) < +oo$ because $b >= 2$.
  The half $[pi/2, pi]$ is handled by the substitution $u = pi - v$ and gives the same bound, so
  $ integral_(k pi)^((k+1) pi) (dif x)/(1 + x^a sin^b x) <= C (k pi)^(-a/b). $

  *Step 3 (summation).* The hypothesis $a > b$ means $a/b > 1$, so $sum_k k^(-a/b)$ converges and the partial integrals are bounded.
  Hence the improper integral converges.
]

#figure(
  image("img/oscillatory-integral-graph.svg", width: 95%),
  caption: [Graph of $y = 1 / (1 + x^6 sin^2 x)$.],
) <fig:special-integral-graph>

#example(name: "Discrete Form of the Gamma Function")[
  For every non-negative integer $n$, show that
  $ I_n = integral_0^(+oo) e^(-x) x^n dif x = n!. $
] <ex:gamma-discrete>

#solution[
  For $n = 0$, $I_0 = integral_0^(+oo) e^(-x) dif x = 1$ directly from the
  definition. For $n >= 1$, integration by parts gives
  $ I_n = (-e^(-x) x^n) |_0^(+oo) + n integral_0^(+oo) e^(-x) x^(n - 1) dif x = n I_(n - 1), $
  since $x^n e^(-x) -> 0$ as $x -> +oo$ and the lower limit contributes 0.
  Induction yields $I_n = n!$ for all $n$.
]

=== Froullani Integral // Froullani 积分

The Froullani formula evaluates a whole family of improper integrals at once.
It uses only the behaviour of $f$ at the two ends of $(0, +oo)$, and the answer is proportional to $ln(b/a)$.

#proposition(name: "The Froullani Integral")[
  Let $f$ be continuous on $(0, +oo)$, and suppose that the limits $f(0^+)$ and $f(+oo)$ exist and are finite.
  Then for all $a, b > 0$ the integral
  $ integral_0^(+oo) (f(a x) - f(b x)) / x dif x $
  converges and
  $ integral_0^(+oo) (f(a x) - f(b x)) / x dif x = (f(0^+) - f(+oo)) ln(b/a). $
] <prop:froullani-integral>

#proof[
  Assume first $b > a$, and fix $0 < epsilon < A < +oo$ with $b epsilon < a A$.
  The substitutions $u = a x$ and $u = b x$ give
  $
    integral_epsilon^A (f(a x) - f(b x)) / x dif x
    & = integral_(a epsilon)^(a A) f(u)/u dif u - integral_(b epsilon)^(b A) f(u)/u dif u \
    & = integral_(a epsilon)^(b epsilon) f(u)/u dif u - integral_(a A)^(b A) f(u)/u dif u.
  $

  On $[a epsilon, b epsilon]$ the function $f$ is continuous and $1/u$ has constant sign, so #link(<thm:integral-mean-value>)[the first integral mean value theorem] provides $xi_epsilon in [a epsilon, b epsilon]$ with
  $ integral_(a epsilon)^(b epsilon) f(u)/u dif u = f(xi_epsilon) ln(b/a). $
  Likewise there is $eta_A in [a A, b A]$ with
  $ integral_(a A)^(b A) f(u)/u dif u = f(eta_A) ln(b/a). $

  As $epsilon -> 0^+$ one has $xi_epsilon -> 0^+$, hence $f(xi_epsilon) -> f(0^+)$; as $A -> +oo$ one has $eta_A -> +oo$, hence $f(eta_A) -> f(+oo)$.
  The two pieces depend on $epsilon$ and $A$ separately, so both limits exist and the improper integral converges, with the announced value.
  For $b < a$ exchange the roles of $a$ and $b$: both sides change sign, so the identity is preserved.
]

The general statement is followed by its two classical instances.

#example(name: "The Exponential Froullani Integral")[
  Show that for $a, b > 0$,
  $ integral_0^(+oo) (e^(-a x) - e^(-b x)) / x dif x = ln(b/a). $
] <ex:froullani-exponential>

#solution[
  Take $f(x) = e^(-x)$ in #link(<prop:froullani-integral>)[the Froullani formula].
  Its end values are $f(0^+) = 1$ and $f(+oo) = 0$, so the integral equals $(1 - 0) ln(b/a) = ln(b/a)$.
]

#example(name: "The Arctangent Froullani Integral")[
  Show that for $a, b > 0$,
  $ integral_0^(+oo) (arctan(a x) - arctan(b x)) / x dif x = pi/2 ln(a/b). $
] <ex:froullani-arctangent>

#solution[
  Take $f(x) = arctan x$ in #link(<prop:froullani-integral>)[the Froullani formula].
  Its end values are $f(0^+) = 0$ and $f(+oo) = pi/2$, so the integral equals $(0 - pi/2) ln(b/a) = pi/2 ln(a/b)$.
  The variant $f(x) = arctan(1/x) = pi/2 - arctan x$ has the end values exchanged and gives $pi/2 ln(b/a)$, which is the same identity with $a$ and $b$ interchanged.
]

#note(title: "On the Hypotheses")[
  The existence of the two end limits is used by the proof, but it is not necessary for convergence.
  With $f(x) = sin x$ both limits fail, yet the integral equals $0$, since by #link(<ex:dirichlet-integral>)[the Dirichlet integral]
  $ integral_0^(+oo) (sin(a x) - sin(b x)) / x dif x = pi/2 - pi/2 = 0 quad (a, b > 0). $
  The formula is therefore sufficient, not necessary.

  A second reading is that the integral only sees the two end values of $f$: replacing $f$ by $f + g$, where $g$ is continuous on $(0, +oo)$ with $g(0^+) = g(+oo) = 0$, leaves the value unchanged.
  Two immediate consequences are that $a = b$ gives $0$, and that $f(0^+) = f(+oo)$ gives $0$ for all $a, b$.
]

=== Gaussian Integrals // 高斯积分

Every integral whose exponent is a quadratic in the variable reduces to a single number after one translation and one dilation.
That number is the value of $integral_bb(R) e^(-u^2) dif u$, which is computed elsewhere and is taken as the starting point here.

#note(title: "The Base Value")[
  The value
  $ integral_(-oo)^(+oo) e^(-u^2) dif u = sqrt(pi) $
  is obtained in #link(<ex:poisson-integral-gaussian>)[*Multiple Integrals*] by evaluating $integral.double_(bb(R)^2) e^(-(x^2 + y^2)) dif x dif y$ in polar coordinates.
  Every formula below is a consequence of this single number, so the polar computation is not repeated here.
]

#proposition(name: "The General Gaussian Integral")[
  Let $a > 0$ and $b, c in bb(R)$.
  Then
  $ integral_(-oo)^(+oo) e^(-a x^2 + b x + c) dif x = sqrt(pi/a) e^(c + b^2/(4 a)). $
] <prop:gaussian-integral>

#proof[
  *Step 1 (completing the square).* The exponent is
  $ -a x^2 + b x + c = -a (x - b/(2 a))^2 + c + b^2/(4 a). $

  *Step 2 (translation).* The substitution $t = x - b/(2 a)$ shifts the line rigidly, hence
  $ integral_(-oo)^(+oo) e^(-a x^2 + b x + c) dif x = e^(c + b^2/(4 a)) integral_(-oo)^(+oo) e^(-a t^2) dif t. $

  *Step 3 (dilation).* The substitution $u = sqrt(a) t$ gives
  $ integral_(-oo)^(+oo) e^(-a t^2) dif t = 1/sqrt(a) integral_(-oo)^(+oo) e^(-u^2) dif u = sqrt(pi/a), $
  and the last factor is the base value recorded at the beginning of this subsection.
]

The case $a = 1$, $b = c = 0$ is the classical Euler-Poisson integral.

#example(name: "The Euler-Poisson Integral")[
  Show that
  $ integral_(-oo)^(+oo) e^(-x^2) dif x = sqrt(pi), quad quad integral_0^(+oo) e^(-x^2) dif x = sqrt(pi)/2, $
  and more generally that $integral_0^(+oo) e^(-a x^2) dif x = sqrt(pi/a)/2$ for every $a > 0$.
] <ex:euler-poisson-integral>

#solution[
  The two-sided value is #link(<prop:gaussian-integral>)[the general formula] with $a = 1$ and $b = c = 0$.
  Since $e^(-x^2)$ is even, the integral over $(0, +oo)$ is half of it.
  For general $a > 0$ the same evenness applies to $e^(-a x^2)$, and the dilation of the proof above gives $sqrt(pi/a)/2$.
]

#note(title: "The Most General Form")[
  Two extensions of #link(<prop:gaussian-integral>)[the general formula] are used constantly.

  + *Euclidean space.* Let $A$ be a symmetric positive definite $n times n$ matrix, $b in bb(R)^n$ and $c in bb(R)$.
    Then
    $ integral_(bb(R)^n) e^(-A x dot x + b dot x + c) dif x = pi^(n/2)/(sqrt("det"(A))) e^(c + 1/4 b dot A^(-1) b). $
    The exponent is the most general negative definite quadratic form with a linear term, and $n = 1$ recovers the formula above.
    The proof is an orthogonal change of variable $x = Q y$ that diagonalizes $A$: the integral factors into $n$ copies of the one-dimensional formula, and $"det"(A)$ is the product of the eigenvalues.

  + *Complex parameters.* Let $a in bb(C)$ with $Re a > 0$, and $b, c in bb(C)$.
    The same formula holds, with $sqrt(a)$ denoting the branch characterized by $Re sqrt(a) > 0$.
    The complex $a$ is reached by analytic continuation in the half-plane $Re a > 0$, where both sides are analytic and agree on the positive real axis.
    A complex $b$ costs nothing: $abs(e^(b x)) = e^((Re b) x)$ is dominated by $e^(-(Re a) x^2/2)$ at infinity, so no integrability is lost.
    Taking $b = "i" beta$ and $c = "i" gamma$ gives the *oscillatory Gaussian integral*, whose real part is computed next.
    The boundary case $Re a = 0$ is outside this continuation — it produces the Fresnel integrals below, which need a separate limiting argument.
]

#example(name: "The Cosine Gaussian Integral")[
  Show that for $a > 0$ and $beta in bb(R)$,
  $
    integral_(-oo)^(+oo) e^(-a x^2) cos(beta x) dif x = sqrt(pi/a) e^(-beta^2/(4 a)), quad quad integral_(-oo)^(+oo) e^(-a x^2) sin(beta x) dif x = 0.
  $
] <ex:cosine-gaussian-integral>

#solution[
  Take $b = "i" beta$ and $c = 0$ in the complex form of #link(<prop:gaussian-integral>)[the general formula].
  The modulus of the integrand is $e^(-a x^2)$, which is integrable, so real and imaginary parts may be separated:
  $
    integral_(-oo)^(+oo) e^(-a x^2) e^("i" beta x) dif x = integral_(-oo)^(+oo) e^(-a x^2) cos(beta x) dif x + "i" integral_(-oo)^(+oo) e^(-a x^2) sin(beta x) dif x.
  $
  The left side equals $sqrt(pi/a) e^(-beta^2/(4 a))$, a real number, so the imaginary part vanishes and the real part is the asserted value.
  The vanishing of the sine integral also follows from the oddness of $x -> e^(-a x^2) sin(beta x)$.
]

These two integrals are the real and imaginary parts of the Fourier transform of the Gaussian $e^(-a x^2)$.

#example(name: "The Fresnel Integrals")[
  Show that
  $ integral_0^(+oo) cos(x^2) dif x = integral_0^(+oo) sin(x^2) dif x = sqrt(2 pi)/4. $
] <ex:fresnel-integrals>

#solution[
  *Step 1 (convergence).* The substitution $u = x^2$ turns the complex integral into
  $ integral_0^(+oo) e^("i"x^2) dif x = 1/2 integral_0^(+oo) u^(-1/2) e^("i"u) dif u, $
  which converges by #link(<thm:abel-dirichlet-infinite-integral>)[Dirichlet's test], since $u^(-1/2)$ decreases to $0$.
  Its real and imaginary parts are the two Fresnel integrals, so both converge.

  *Step 2 (value for $Re a > 0$).* For $epsilon > 0$ put $a = epsilon - "i"$, so that $Re a > 0$, and apply the complex form with $b = c = 0$:
  $ I(epsilon) = integral_0^(+oo) e^(-(epsilon - "i") x^2) dif x = 1/2 sqrt(pi/(epsilon - "i")). $

  *Step 3 (limit $epsilon -> 0^+$).* The integrand $e^("i"x^2)$ is not absolutely integrable, so dominated convergence is not available.
  Split at a fixed $R$: on $[0, R]$ the integrands converge boundedly, while after $u = x^2$, #link(<thm:integral-mean-value>)[the second integral mean value theorem] applied to the decreasing factor $u^(-1/2) e^(-epsilon u)$ gives
  $ abs(integral_R^(+oo) e^(-(epsilon - "i") x^2) dif x) <= C R^(-1/2) quad (0 <= epsilon <= 1), $
  uniformly in $epsilon$.
  Hence $I(epsilon) -> integral_0^(+oo) e^("i"x^2) dif x$ as $epsilon -> 0^+$.

  *Step 4 (evaluation).* Since $-i = e^(-"i" pi/2)$, the branch of the square root gives $sqrt(-"i") = e^(-"i" pi/4)$, hence
  $ integral_0^(+oo) e^("i"x^2) dif x = sqrt(pi)/2 e^("i" pi/4) = sqrt(2 pi)/4 (1 + "i"). $
  Taking real and imaginary parts gives the two asserted values.
]

=== Poisson Kernel Integrals // 泊松核积分

The Poisson kernel is the trigonometric kernel whose expansion is a geometric series.
Its total mass is the last integral of this section that comes out without any integration by parts.

#definition(name: "Poisson Kernel of the Unit Circle")[
  For $0 <= r < 1$ the *Poisson kernel* is
  $ K_r (x) = (1 - r^2) / (1 - 2 r cos x + r^2), quad quad x in bb(R). $
] <def:poisson-kernel-circle>

The kernel is positive, because $1 - 2 r cos x + r^2 = abs(1 - r e^("i"x))^2 > 0$ and $1 - r^2 > 0$.
Taking real parts in the geometric expansion
$ (1 + r e^("i"x))/(1 - r e^("i"x)) = 1 + 2 sum_(n=1)^oo (r e^("i"x))^n $
gives the Fourier expansion
$ K_r (x) = 1 + 2 sum_(n=1)^oo r^n cos(n x). $

#example(name: "The Poisson Kernel Integral")[
  Show that for every $0 <= r < 1$,
  $ integral_(-pi)^(pi) K_r (x) dif x = 2 pi. $
] <ex:poisson-kernel-integral>

#solution[
  The substitution $t = tan(x/2)$ maps $(-pi, pi)$ onto $bb(R)$ and gives
  $ cos x = (1 - t^2)/(1 + t^2), quad quad dif x = (2 dif t)/(1 + t^2), $
  hence
  $ 1 - 2 r cos x + r^2 = ((1 - r)^2 + (1 + r)^2 t^2)/(1 + t^2). $
  Therefore
  $
    integral_(-pi)^(pi) K_r (x) dif x & = 2 (1 - r^2) integral_(-oo)^(+oo) (dif t)/((1 - r)^2 + (1 + r)^2 t^2) \
                                      & = 2 (1 - r^2) dot pi/((1 - r)(1 + r))
                                        = 2 pi,
  $
  where the elementary integral $integral_(-oo)^(+oo) (dif t)/(alpha^2 + beta^2 t^2) = pi/(alpha beta)$ was used for $alpha, beta > 0$.
]

The same value is immediate from the Fourier expansion: the series converges normally on $[-pi, pi]$, every cosine integrates to $0$ over a full period, and the constant term contributes $2 pi$.

#note(title: "The Poisson Integral Operator")[
  Because $K_r > 0$ and $integral_(-pi)^(pi) K_r = 2 pi$, the mass of the kernel concentrates near $x = 0$ as $r -> 1^-$.
  Consequently the *Poisson integral*
  $ u(r, x) = 1/(2 pi) integral_(-pi)^(pi) K_r (x - t) f(t) dif t $
  of a $2 pi$-periodic function $f in R[-pi, pi]$ tends to $(f(x^+) + f(x^-))/2$ as $r -> 1^-$; in particular $u(r, x) -> f(x)$ at every continuity point of $f$.
  This is the classical construction of the harmonic extension of $f$ to the unit disk, and it is the prototype of an approximate identity.
  The name should not be confused with #link(<ex:poisson-integral-gaussian>)[the plane Gaussian integral] of *Multiple Integrals*, which inherited the same historical label.
]

== Common Questions // 常见问题

=== Square Integrable // 平方可积

#definition(name: "Square Integrable Function")[
  If $f(x) in R[a, +oo)$ and
  $ integral_a^(+oo) f^2 (x) dif x $
  converges, then $f(x)$ is called a *square integrable function* on
  $[a, +oo)$. For defective integrals the definition is similar.
] <def:square-integrable>

For one-variable functions, the relationships among the integrability of
$f(x)$, $abs(f(x))$ and $f^2 (x)$ are depicted in
#link(<fig:integrability-relationships>)[the diagram below] and made precise
by the following proposition.

#figure(
  image("img/integrability-relations.svg", width: 95%),
  caption: [Relationships among integrability, absolute integrability, and square integrability.],
) <fig:integrability-relationships>

#proposition(name: "Relations among Integrability, Absolute Integrability and Square Integrability")[
  + Integrability and square integrability imply neither the other.
  + For infinite integrals, square integrability and absolute integrability
    imply neither the other.
  + For defective integrals, square integrability implies absolute
    integrability, but not conversely.
] <prop:square-integrable-relations>

#proof[
  + *Integrable but not square integrable.* For the infinite integral take
    $f(x) = n^2$ on $[n, n + 1/n^4)$ and $f(x) = 0$ on
    $[n + 1/n^4, n + 1)$ for $n = 1, 2, dots.c$. Then
    $
      integral_1^(+oo) f(x) dif x = sum_(n=1)^oo n^2 dot 1/n^4 = sum_(n=1)^oo 1/n^2 < +oo,
      quad integral_1^(+oo) f^2 (x) dif x = sum_(n=1)^oo n^4 dot 1/n^4 = sum_(n=1)^oo 1 = +oo.
    $
    For the defective integral take $f(x) = 1/sqrt(x)$ on $(0, 1]$:
    $integral_0^1 f(x) dif x = 2 < +oo$ but
    $integral_0^1 f^2 (x) dif x = integral_0^1 (dif x) / x = +oo$.
  + *Square integrable but not integrable.* Take $f(x) = 1/x$ on $(1, +oo)$:
    $integral_1^(+oo) (dif x) / x^2$ converges while
    $integral_1^(+oo) (dif x) / x$ diverges.
  + *Square integrable but not absolutely integrable (infinite case).* Take
    $f(x) = (sin x) / x$ on $(1, +oo)$: the integral converges conditionally
    (item 1 of #link(<ex:improper-convergence>)[the example above]), yet
    $integral_1^(+oo) (sin^2 x) / x dif x$ diverges by the same computation.
  + *Absolutely integrable but not square integrable.* Take $f(x) = n$ on
    $union.big_(n=2)^oo [n, n + 1/n^3]$ and $f(x) = 0$ elsewhere. Then
    $integral_1^(+oo) abs(f(x)) dif x = sum_(n=2)^oo n dot 1/n^3 = sum_(n=2)^oo 1/n^2 < +oo$
    while
    $integral_1^(+oo) f^2 (x) dif x = sum_(n=2)^oo n^2 dot 1/n^3 = sum_(n=2)^oo 1/n = +oo$.
    A smooth alternative on $(0, +oo)$ is $f(x) = x / (1 + x^6 sin^2 x)$.
  + *Square integrable implies absolutely integrable (defective case).*
    Since $abs(f(x)) <= (1 + f^2 (x)) / 2$ and the interval $[a, b]$ is
    finite,
    $ integral_a^b abs(f(x)) dif x <= (b - a)/2 + 1/2 integral_a^b f^2 (x) dif x < +oo. $
    (On an infinite interval this argument breaks down — the constant $1$ is
    no longer integrable — which is exactly why item 2 above is possible.)
    The converse fails: $f(x) = 1/sqrt(x)$ on $(0, 1]$ is absolutely
    integrable but not square integrable, as computed above.
]

=== Behaviour of the Integrand at Infinity // 无穷远处的性质

Convergence of an improper integral does not force the integrand to vanish at
infinity. For the convergent integral
$ integral_0^(+oo) (dif x) / (1 + x^6 sin^2 x) $
whose integrand is depicted in
#link(<fig:special-integral-graph>)[the figure of the previous section], the
integrand satisfies
$
  f(k pi) = 1, quad
  f(k pi + pi/2) = 1 / (1 + (k pi + pi/2)^6) -> 0
  quad (k -> +oo),
$
so $lim_(x -> +oo) f(x)$ does not exist — in particular it does not tend to
$0$. Even unbounded oscillation is possible: the integrand
$f(x) = x / (1 + x^6 sin^2 x)$ again yields a convergent integral, since on
the $k$-th period
$
  integral_(k pi)^((k+1) pi) x / (1 + x^6 sin^2 x) dif x & <= (k+1) pi integral_0^pi (dif u) / (1 + (k pi)^6 sin^2 u) \
                                                         & = ((k+1) pi^2) / sqrt(1 + (k pi)^6) = O(k^(-2)),
$
yet $f(k pi) = k pi -> +oo$ while $f(k pi + pi/2) -> 0$, so
$limsup_(x -> +oo) f(x) = +oo$ and $liminf_(x -> +oo) f(x) = 0$.

In the first example $f$ stays bounded; the second one shows that even
unbounded oscillation is compatible with convergence. In both cases the limit at infinity fails to exist. The next statement shows that this is the only obstruction: whenever the limit does exist, its value is forced.

#proposition(name: "Limit at Infinity of a Convergent Integral")[
  Let $integral_a^(+oo) f(x) dif x$ converge. If $lim_(x -> +oo) f(x)$ exists
  (as a finite number), then it must be equal to $0$.
] <prop:vanishing-at-infinity>

The proof is immediate: if $lim_(x -> +oo) f(x) = L != 0$, then
$abs(f(x)) >= abs(L)/2$ for all sufficiently large $x$, so the comparison test
makes $integral_a^(+oo) f(x) dif x$ diverge.

The proposition only excludes a non-zero limit, and by itself says nothing
about existence. Adding a mild regularity assumption removes the oscillations
of the examples above and makes the limit exist.

#theorem(name: "Vanishing at Infinity under Uniform Continuity")[
  Let $integral_a^(+oo) f(x) dif x$ converge, and let $f(x)$ be uniformly
  continuous on $[a, +oo)$. Then $lim_(x -> +oo) f(x) = 0$.
] <thm:uniform-continuity-vanishing>

#proof[
  *First proof (by contradiction).* Suppose $f(x)$ does not tend to $0$:
  there exists $epsilon_0 > 0$ such that for every $A > 0$ some $x_1 > A$
  satisfies $abs(f(x_1)) > epsilon_0$. By uniform continuity there is
  $delta > 0$ such that $abs(x' - x'') < delta$ implies
  $abs(f(x') - f(x'')) < epsilon_0 / 2$. By the Cauchy criterion with
  $epsilon = epsilon_0 delta / 2$ there is $A_0 > max{a, 0}$ such that
  $abs(integral_(A')^(A'') f(x) dif x) < epsilon_0 delta / 2$ for all
  $A'' > A' > A_0$; in the negation above take $A = A_0$, obtaining
  $x_1 > A_0$. Then for every $x in [x_1, x_1 + delta]$,
  $ abs(f(x)) >= abs(f(x_1)) - abs(f(x) - f(x_1)) > epsilon_0 / 2, $
  and $f(x)$ has the same sign as $f(x_1)$: otherwise
  $abs(f(x) - f(x_1)) >= abs(f(x_1)) > epsilon_0 > epsilon_0 / 2$, contrary
  to the choice of $delta$. Without loss of generality assume $f > 0$ on
  $[x_1, x_1 + delta]$; then
  $ abs(integral_(x_1)^(x_1 + delta) f(x) dif x) >= epsilon_0 / 2 dot delta, $
  contradicting the Cauchy criterion with $A' = x_1$ and $A'' = x_1 + delta$.
  Hence $lim_(x -> +oo) f(x) = 0$.

  *Second proof (via the first mean value theorem).* Fix $epsilon > 0$. By
  uniform continuity there is $delta > 0$ such that
  $abs(f(x') - f(x'')) < epsilon$ whenever $abs(x' - x'') < delta$. By
  convergence and the Cauchy criterion there is $A_0 >= a$ such that for all
  $A'' > A > A_0$,
  $ abs(integral_A^(A'') f(x) dif x) < (epsilon delta) / 2. $
  Take $A'' = A + delta/2$: since $f$ is continuous (uniform continuity
  implies continuity), #link(<thm:integral-mean-value>)[the first integral
    mean value theorem] provides $xi in (A, A + delta/2)$ with
  $ abs(integral_A^(A + delta/2) f(x) dif x) = abs(f(xi)) dot delta/2, $
  whence $abs(f(xi)) < epsilon$. Since $abs(A - xi) < delta/2 < delta$,
  $ abs(f(A)) <= abs(f(A) - f(xi)) + abs(f(xi)) < 2 epsilon. $
  As $epsilon > 0$ was arbitrary, $lim_(x -> +oo) f(x) = 0$.
]

#example(name: "Further Behaviour at Infinity")[
  Prove the following statements.
  + If $integral_a^(+oo) f(x) dif x$ and $integral_a^(+oo) f'(x) dif x$ both
    converge and $f$ is continuously differentiable, then
    $lim_(x -> +oo) f(x) = 0$.
  + If $integral_a^(+oo) f(x) dif x$ converges and $f$ is monotone decreasing
    on $[a, +oo)$, then $lim_(x -> +oo) x f(x) = 0$.
  + If $integral_a^(+oo) f(x) dif x$ converges and $x f(x)$ is monotone
    decreasing on $[a, +oo)$, then $lim_(x -> +oo) x f(x) ln x = 0$.
] <ex:infinity-exercises>

// ✅ Part II 里程碑：ch01–ch07 全部迁移完成（B1–B7）

// --- Part III: 无穷级数 ---
#part("Infinite Series") // 无穷级数
// B8: ch08 Numerical Series（数项级数）
= Numerical Series // 数项级数

== Convergence of Numerical Series // 数项级数的收敛性

// §1 tex 为空节，从 md L14–30 回收级数基本概念

#definition(name: "Numerical Series and Its Convergence")[
  Let $x_1, x_2, dots, x_n, dots$ be a countable family of real numbers. The formal sum
  $
    x_1 + x_2 + dots.c + x_n + dots.c
  $
  is called a *numerical series*, denoted by $sum_(n=1)^oo x_n$, where $x_n$ is called the general term of the series.

  Let $S_n = sum_(k=1)^n x_k$. The sequence $(S_n)$ is called the *sequence of partial sums* of the series. If $(S_n)$ converges to a finite number $S$, then the series $sum_(n=1)^oo x_n$ is said to *converge*, and $S$ is called its *sum*, written $S = sum_(n=1)^oo x_n$. If $(S_n)$ diverges, then the series is said to *diverge*.
] <def:numerical-series>

#proposition(name: "Basic Properties of Convergent Series")[
  + *Necessary condition.* If $sum_(n=1)^oo x_n$ converges, then $lim_(n -> oo) x_n = 0$.
  + *Linearity.* If $sum_(n=1)^oo a_n$ and $sum_(n=1)^oo b_n$ both converge and $c in bb(R)$, then $sum_(n=1)^oo c a_n$ and $sum_(n=1)^oo (a_n plus.minus b_n)$ also converge, with
    $
      sum_(n=1)^oo c a_n = c sum_(n=1)^oo a_n, quad quad sum_(n=1)^oo (a_n plus.minus b_n) = sum_(n=1)^oo a_n plus.minus sum_(n=1)^oo b_n.
    $
  + *Finitely many terms.* Deleting or appending finitely many terms does not affect the convergence or divergence of a series.
  + *Associativity.* If $sum_(n=1)^oo x_n$ converges and its terms are grouped into brackets without changing their order, the resulting series
    $
      (x_1 + dots.c + x_(n_1)) + (x_(n_1 + 1) + dots.c + x_(n_2)) + dots.c
    $
    also converges and has the same sum. Conversely, if a bracketed series converges and within each bracket the terms have one and the same sign, then the original series also converges and has the same sum.
] <prop:series-basic-properties>

== Positive Term Series and Its Convergence Tests // 正项级数及其判别法

#definition(name: "Positive Term Series")[
  If all terms of the series $sum_(n=1)^oo x_n$ are non-negative real numbers, i.e., $x_n >= 0$ (respectively $x_n > 0$) for $n = 1, 2, dots$, then the series is called a *positive term series* (respectively a *strictly positive term series*).
] <def:positive-term-series>

#note[
  A positive term series converges if and only if the sequence of its partial sums is bounded. If the partial sums are unbounded, the series must diverge to $+oo$.
]

=== Comparison Tests // 比较判别法

#theorem(name: "Comparison Test")[
  Let $sum_(n=1)^oo a_n$ and $sum_(n=1)^oo b_n$ be positive term series.
  + *Basic form.* If there exists $N in bb(N)$ such that $a_n <= b_n$ for all $n > N$, then:
    + if $sum_(n=1)^oo b_n$ converges, then $sum_(n=1)^oo a_n$ also converges;
    + if $sum_(n=1)^oo a_n$ diverges, then $sum_(n=1)^oo b_n$ also diverges.
  + *Limit form.* Suppose
    $
      lim_(n -> oo) a_n / b_n = l quad quad ("allowing" \, l = +oo).
    $
    Then:
    + if $0 < l < +oo$, the two series converge or diverge simultaneously;
    + if $l = 0$ and $sum_(n=1)^oo b_n$ converges, then $sum_(n=1)^oo a_n$ also converges;
    + if $l = +oo$ and $sum_(n=1)^oo b_n$ diverges, then $sum_(n=1)^oo a_n$ also diverges.
] <thm:comparison-test-series>

=== Cauchy and d'Alembert Tests // Cauchy 判别法与 d'Alembert 判别法

#theorem(name: "Cauchy's Root Test and d'Alembert's Ratio Test")[
  + *Cauchy test (root test).* Let $sum_(n=1)^oo a_n$ be a positive term series.
    + If there exist $q in [0, 1)$ and $N in bb(N)$ such that $root(a_n, n) <= q < 1$ for all $n >= N$, then the series converges.
    + If $root(a_n, n) >= 1$ for infinitely many $n$, then the series diverges.
    + *Limit form.* If $limsup_(n -> +oo) root(a_n, n) = r$, then the series converges when $0 <= r < 1$ and diverges when $r > 1$; the test fails when $r = 1$.
  + *d'Alembert test (ratio test).* Let $sum_(n=1)^oo a_n$ be a strictly positive term series.
    + If there exist $q in [0, 1)$ and $N in bb(N)$ such that $a_(n+1) / a_n <= q < 1$ for all $n >= N$, then the series converges.
    + If $a_(n+1) / a_n >= 1$ for all $n >= N$, then the series diverges.
    + *Limit form.* The series converges if $limsup_(n -> +oo) a_(n+1) / a_n = r < 1$ and diverges if $liminf_(n -> +oo) a_(n+1) / a_n = r' > 1$; the test fails when $r = 1$ or $r' = 1$.
] <thm:cauchy-dalembert-tests>

#note[
  Theoretically the Cauchy test is stronger than the d'Alembert test, but the latter is sometimes more convenient to apply.
]

#proof[
  *Cauchy test.* If $root(a_n, n) <= q < 1$ for $n >= N$, then $a_n <= q^n$ for $n >= N$, and the series converges by comparison with the geometric series $sum_(n=1)^oo q^n$. If $root(a_n, n) >= 1$ for infinitely many $n$, then $a_n >= 1$ for infinitely many $n$, so $(a_n)$ does not tend to zero and the series diverges.

  For the limit form, let $r = limsup_(n -> +oo) root(a_n, n)$. If $r < 1$, choose $q$ with $r < q < 1$; by the property of the limit superior there exists $N$ such that $root(a_n, n) < q$ for all $n > N$, which reduces to the basic case. If $r > 1$, then $root(a_n, n) > 1$ for infinitely many $n$, which reduces to the second case. When $r = 1$ the test fails: $sum_(n=1)^oo 1 / n^2$ converges and $sum_(n=1)^oo 1 / n$ diverges, yet both have $r = 1$.

  *d'Alembert test.* The basic forms follow directly: if $a_(n+1) / a_n <= q < 1$ for $n >= N$, then $a_n <= a_N q^(n - N)$ for $n >= N$, and comparison with the geometric series yields convergence; if $a_(n+1) / a_n >= 1$ for $n >= N$, then $(a_n)$ is non-decreasing from index $N$ on with $a_n >= a_N > 0$, so $(a_n)$ does not tend to zero.

  For the limit form it suffices to establish the chain
  $
    liminf_(n -> +oo) a_(n+1) / a_n <= liminf_(n -> +oo) root(a_n, n) <= limsup_(n -> +oo) root(a_n, n) <= limsup_(n -> +oo) a_(n+1) / a_n:
  $
  the middle inequality is trivial, and the right inequality combined with the Cauchy limit form proves convergence whenever $limsup a_(n+1) / a_n < 1$. To prove the right inequality, set $bar(r) = limsup_(n -> +oo) a_(n+1) / a_n$. For every $epsilon > 0$ there exists $N$ such that $a_(n+1) / a_n < bar(r) + epsilon$ for all $n > N$. Iterating gives
  $
    a_n < (bar(r) + epsilon)^(n - N - 1) dot a_(N+1) quad quad (n > N + 1),
  $
  hence
  $
    limsup_(n -> +oo) root(a_n, n) <= limsup_(n -> +oo) root((bar(r) + epsilon)^(n - N - 1) a_(N+1), n) = bar(r) + epsilon.
  $
  Letting $epsilon -> 0^+$ completes the proof. For divergence, if $r' = liminf a_(n+1) / a_n > 1$, then $limsup root(a_n, n) >= liminf root(a_n, n) >= r' > 1$, and the Cauchy test yields divergence.
]

=== Raabe, Bertrand and Gauss Tests // Raabe、Bertrand 与 Gauss 判别法

#theorem(name: "Raabe and Bertrand Tests")[
  Let $sum_(n=1)^oo a_n$ be a strictly positive term series.
  + *Raabe test.*
    + If there exist $r > 1$ and $N_0 in bb(N)$ such that $n (a_n / a_(n+1) - 1) >= r$ for all $n > N_0$, then the series converges.
    + If there exists $N_0 in bb(N)$ such that $n (a_n / a_(n+1) - 1) <= 1$ for all $n > N_0$, then the series diverges.
    + *Limit form.* The series converges if $liminf_(n -> +oo) n (a_n / a_(n+1) - 1) = l > 1$, and diverges if $limsup_(n -> +oo) n (a_n / a_(n+1) - 1) = l' < 1$; the test fails when $l = 1$ or $l' = 1$.
  + *Bertrand test.* The series converges if
    $
      liminf_(n -> +oo) ln n [n (a_n / a_(n+1) - 1) - 1] = l > 1,
    $
    and diverges if $limsup_(n -> +oo) ln n [n (a_n / a_(n+1) - 1) - 1] = l' < 1$; the test fails when $l = 1$ or $l' = 1$.
] <thm:raabe-bertrand-tests>

#theorem(name: "Gauss Test")[
  Let $sum_(n=1)^oo a_n$ be a strictly positive term series, and suppose
  $
    a_n / a_(n+1) = 1 + 1/n + delta / (n ln n) + o(1 / (n ln n)) quad quad (n -> +oo).
  $
  Then the series converges when $delta > 1$, diverges when $delta < 1$, and the test fails when $delta = 1$.
] <thm:gauss-test>

#theorem(name: "Generalized Gauss Test")[
  Let $sum_(n=1)^oo a_n$ be a strictly positive term series, and suppose
  $
    a_n / a_(n+1) = 1 + 1/n + delta_n / (n ln n) + o(1 / (n ln n)) quad quad (n -> +oo),
  $
  where $lim_(n -> oo) delta_n = delta in bb(R)$. Then the series converges when $delta > 1$, diverges when $delta < 1$, and the test fails when $delta = 1$.
] <thm:generalized-gauss-test>

#proof(name: "of the Raabe test")[
  It suffices to prove the basic forms; the limit form follows by inserting any number strictly between $1$ and the corresponding limit inferior (resp. limit superior).

  *Convergence.* Assume $n (a_n / a_(n+1) - 1) >= r$ for $n > N_0$ with $r > 1$, and pick $alpha in (1, r)$. Since
  $
    lim_(n -> oo) ((1 + 1/n)^alpha - 1) / (1/n) = lim_(x -> 0) ((1 + x)^alpha - 1) / x = alpha < r,
  $
  for all sufficiently large $n$ we have $(1 + 1/n)^alpha < 1 + r / n$. Hence for $n > max{N_0, N}$,
  $
    a_n / a_(n+1) >= 1 + r / n > (1 + 1/n)^alpha = (n+1)^alpha / n^alpha,
  $
  i.e., $n^alpha a_n > (n+1)^alpha a_(n+1)$. Thus $(n^alpha a_n)$ is eventually decreasing and positive, hence bounded above: there exists $M > 0$ with $a_n <= M / n^alpha$ for all large $n$. Since $alpha > 1$, the series $sum_(n=1)^oo M / n^alpha$ converges, and the comparison test yields the convergence of $sum_(n=1)^oo a_n$.

  *Divergence.* Assume $n (a_n / a_(n+1) - 1) <= 1$ for $n > N_0$. Then $a_n / a_(n+1) <= 1 + 1/n = (n+1) / n$, i.e., $n a_n <= (n+1) a_(n+1)$: the sequence $(n a_n)_(n > N_0)$ is non-decreasing, so $n a_n >= N_0 a_(N_0) > 0$ and therefore
  $
    a_n >= N_0 a_(N_0) / n quad quad (n > N_0).
  $
  Since the harmonic series diverges, the comparison test yields the divergence of $sum_(n=1)^oo a_n$.
]

#note(title: "Refinements of the Bertrand Test")[
  Considering series such as
  $
    sum_(n=3)^oo 1 / (n ln n (ln ln n)^p), quad quad sum_(n=9)^oo 1 / (n ln n ln ln n (ln ln n)^p), quad quad dots.c,
  $
  one obtains ever finer tests of the same flavor, which are collectively known as the Bertrand tests.
]

#note(title: "Genealogy of the Tests")[
  All the criteria above are derived from the comparison test:
  - comparing positive term series with the geometric series yields the Cauchy test and the d'Alembert test;
  - comparing with the slower-converging series $sum_(n=1)^oo 1 / n^alpha$ ($alpha > 1$) yields the Raabe test;
  - comparing with the even slower-converging series $sum_(n=1)^oo 1 / (n ln^alpha n)$ ($alpha > 1$) yields the Gauss test.

  In general, the slower the convergence of the series used for comparison, the sharper the derived criterion.
]

=== Integral Test // 积分判别法

#theorem(name: "Cauchy Integral Test")[
  Let $f$ be defined on $[a, +oo)$ with $f(x) >= 0$, and Riemann integrable on every finite interval $[a, A]$. Let $(a_n)$ be a monotonically increasing sequence with
  $
    a = a_1 < a_2 < dots.c < a_n < dots.c,
  $
  and set $u_n = integral_(a_n)^(a_(n+1)) f(x) dif x$. Then the improper integral $integral_a^(+oo) f(x) dif x$ and the positive term series $sum_(n=1)^oo u_n$ converge or diverge to $+oo$ simultaneously, and moreover
  $
    integral_a^(+oo) f(x) dif x = sum_(n=1)^oo u_n = sum_(n=1)^oo integral_(a_n)^(a_(n+1)) f(x) dif x.
  $
] <thm:cauchy-integral-test-series>

#proof[
  Let $(S_n)$ be the sequence of partial sums of $sum_(n=1)^oo u_n$. For every $A > a$ there exists $n in bb(N)$ with $a_n <= A < a_(n+1)$, whence
  $
    S_(n-1) <= integral_a^A f(x) dif x <= S_n.
  $
  If $(S_n)$ is bounded, i.e., $sum_(n=1)^oo u_n$ converges, then $A mapsto integral_a^A f(x) dif x$ is increasing and bounded above, so the improper integral converges and, by the squeeze theorem, shares the limit of $(S_n)$.
  If $(S_n)$ is unbounded, i.e., $sum_(n=1)^oo u_n$ diverges to $+oo$, then $integral_a^A f(x) dif x >= S_(n-1) -> +oo$ as $A -> +oo$. This proves the equivalence and the identity $integral_a^(+oo) f(x) dif x = sum_(n=1)^oo u_n$.

  In particular, when $f$ is monotonically decreasing take $a_n = n$. For $n >= N = floor(a) + 1$ one has
  $
    f(n+1) <= u_n = integral_n^(n+1) f(x) dif x <= f(n),
  $
  so by the comparison test $sum_(n=1)^oo f(n)$ and $sum_(n=1)^oo u_n$ share the same convergence behavior.
]

=== Cauchy Condensation Test // Cauchy 凝聚判别法

#theorem(name: "Cauchy Condensation Test")[
  Let $(a_n)$ be a monotonically decreasing sequence of positive numbers. Then the positive term series $sum_(n=1)^oo a_n$ converges if and only if the condensed series
  $
    sum_(n=0)^oo 2^n a_(2^n) = a_1 + 2 a_2 + 4 a_4 + dots.c + 2^n a_(2^n) + dots.c
  $
  converges.
] <thm:cauchy-condensation>

#proof[
  Grouping the terms of a positive term series into brackets does not affect its convergence. Since $(a_n)$ is decreasing,
  $
    sum_(n=1)^oo a_n & = a_1 + (a_2 + a_3) + (a_4 + dots.c + a_7) + dots.c \
                     & <= a_1 + 2 a_2 + 4 a_4 + dots.c = sum_(n=0)^oo 2^n a_(2^n),
  $
  while
  $
    sum_(n=1)^oo a_n & = a_1 + a_2 + (a_3 + a_4) + (a_5 + dots.c + a_8) + dots.c \
                     & >= a_1 + a_2 + 2 a_4 + 4 a_8 + dots.c = a_1 + 1/2 sum_(n=1)^oo 2^n a_(2^n).
  $
  Hence each of the two series controls the other up to a constant factor, and they converge or diverge simultaneously.
]

== General Term Series and Its Convergence Tests // 一般项级数及其判别法

=== Cauchy Convergence Criterion // 级数的 Cauchy 收敛准则

#theorem(name: "Cauchy Convergence Criterion for Series")[
  The necessary and sufficient condition for the convergence of the series $sum_(n=1)^oo x_n$ is:
  $
    forall epsilon > 0, exists N in bb(N), forall m > n > N:
    abs(x_(n+1) + x_(n+2) + dots.c + x_m) = abs(sum_(k=n+1)^m x_k) < epsilon.
  $
] <thm:cauchy-criterion-series>

=== Alternating Series and the Leibniz Test // 交错级数与 Leibniz 判别法

#definition(name: "Alternating Series and Leibniz Series")[
  A series of the form
  $
    sum_(n=1)^oo x_n = sum_(n=1)^oo (-1)^(n-1) u_n quad quad (u_n > 0)
  $
  is called an *alternating series*. If moreover $(u_n)$ is monotonically decreasing and $lim_(n -> oo) u_n = 0$, then the series is called a *Leibniz series*.
] <def:alternative-series>

#theorem(name: "Leibniz Test")[
  Every Leibniz series converges.
] <thm:leibniz-test>

#proof[
  We verify the Cauchy criterion. For $p in bb(N)^+$,
  $
    abs(x_(n+1) + x_(n+2) + dots.c + x_(n+p)) = abs(u_(n+1) - u_(n+2) + u_(n+3) - dots.c + (-1)^(p+1) u_(n+p)).
  $
  If $p$ is odd, this quantity equals
  $
    (u_(n+1) - u_(n+2)) + (u_(n+3) - u_(n+4)) + dots.c + (u_(n+p-2) - u_(n+p-1)) + u_(n+p) > 0,
  $
  and also $u_(n+1) - (u_(n+2) - u_(n+3)) - dots.c - (u_(n+p-1) - u_(n+p)) <= u_(n+1)$. If $p$ is even, it equals
  $
    (u_(n+1) - u_(n+2)) + dots.c + (u_(n+p-1) - u_(n+p)) >= 0,
  $
  and also $u_(n+1) - (u_(n+2) - u_(n+3)) - dots.c - u_(n+p) < u_(n+1)$. In both cases the monotonicity of $(u_n)$ is used, and
  $
    abs(x_(n+1) + x_(n+2) + dots.c + x_(n+p)) <= u_(n+1)
  $
  holds for all $p in bb(N)^+$. Since $u_n -> 0$, for every $epsilon > 0$ there exists $N$ such that $u_(n+1) < epsilon$ for all $n > N$; hence $abs(sum_(k=n+1)^(n+p) x_k) < epsilon$ for all $p$, and the Cauchy criterion yields convergence.
]

=== Abel Transform and the Abel-Dirichlet Tests // Abel 变换与 Abel-Dirichlet 判别法

#theorem(name: "Abel Transform (Discrete Integration by Parts / Summation by Parts)")[
  Let $(a_n)$ and $(b_n)$ be two sequences, and set $B_k = sum_(i=1)^k b_i$. Then for any $p in bb(N)^+$,
  $
    sum_(k=1)^p a_k b_k = a_p B_p - sum_(k=1)^(p-1) (a_(k+1) - a_k) B_k.
  $
  #align(center, image("img/abel-transform.svg", width: 50%))
] <thm:abel-transform>



#proof[
  Since $b_k = B_k - B_(k-1)$ (with the convention $B_0 = 0$),
  $
    sum_(k=1)^p a_k b_k & = a_1 B_1 + sum_(k=2)^p a_k (B_k - B_(k-1)) \
                        & = a_1 B_1 + sum_(k=2)^p a_k B_k - sum_(k=2)^p a_k B_(k-1) \
                        & = sum_(k=1)^(p-1) a_k B_k - sum_(k=1)^(p-1) a_(k+1) B_k + a_p B_p \
                        & = a_p B_p - sum_(k=1)^(p-1) (a_(k+1) - a_k) B_k.
  $
]

#lemma(name: "Abel's Lemma (Discrete Second Integral Mean Value Theorem)")[
  Let $(a_n)$, $(b_n)$ be two sequences such that $(a_n)$ is monotonic and $(B_k) = (sum_(i=1)^k b_i)$ is bounded, say $abs(B_k) <= M$. Then for any $p in bb(N)^+$,
  $
    abs(sum_(k=1)^p a_k b_k) <= M (abs(a_1) + 2 abs(a_p)).
  $
] <lem:abel-lemma>

#proof[
  By the Abel transform,
  $
    abs(sum_(k=1)^p a_k b_k) <= abs(a_p B_p) + sum_(k=1)^(p-1) abs(a_(k+1) - a_k) dot abs(B_k) <= M (abs(a_p) + sum_(k=1)^(p-1) abs(a_(k+1) - a_k)).
  $
  Since $(a_n)$ is monotonic, the differences $a_(k+1) - a_k$ all have the same sign, so
  $
    sum_(k=1)^(p-1) abs(a_(k+1) - a_k) = abs(sum_(k=1)^(p-1) (a_(k+1) - a_k)) = abs(a_p - a_1).
  $
  Combining the two estimates,
  $
    abs(sum_(k=1)^p a_k b_k) <= M (abs(a_p) + abs(a_p - a_1)) <= M (abs(a_1) + 2 abs(a_p)).
  $
]

#theorem(name: "Abel-Dirichlet Test")[
  The series $sum_(n=1)^oo a_n b_n$ converges provided one of the following two conditions is satisfied:
  + *Abel.* $(a_n)$ is a bounded monotonic sequence and $sum_(n=1)^oo b_n$ converges.
  + *Dirichlet.* $(a_n)$ is a monotonic sequence with $lim_(n -> oo) a_n = 0$, and the partial sums $B_n = sum_(k=1)^n b_k$ are bounded.
] <thm:abel-dirichlet-series>

#proof[
  + *Abel.* Let $abs(a_n) <= M$. Since $sum_(n=1)^oo b_n$ converges, for every $epsilon > 0$ there exists $N$ such that $abs(sum_(k=n+1)^(n+p) b_k) < epsilon$ for all $n > N$ and all $p in bb(N)^+$. Applying the Abel lemma to the tails, whose $b$-partial sums are bounded by $epsilon$,
    $
      abs(sum_(k=n+1)^(n+p) a_k b_k) < epsilon (abs(a_(n+1)) + 2 abs(a_(n+p))) <= 3 M epsilon.
    $
  + *Dirichlet.* Since $a_n -> 0$, for every $epsilon > 0$ there exists $N$ with $abs(a_n) < epsilon$ for all $n > N$. Let $abs(sum_(i=1)^n b_i) <= M$ for all $n$, and put $B'_k = sum_(i=n+1)^(n+k) b_i$ ($k = 1, dots, p$). Then
    $
      abs(B'_k) = abs(sum_(i=1)^(n+k) b_i - sum_(i=1)^n b_i) <= 2 M,
    $
    and the Abel lemma gives
    $
      abs(sum_(k=n+1)^(n+p) a_k b_k) < 2 M (abs(a_(n+1)) + 2 abs(a_(n+p))) <= 6 M epsilon.
    $
  In both cases the Cauchy convergence criterion for series yields the convergence of $sum_(n=1)^oo a_n b_n$.
]

#example(name: "Convergence of $sum_(n=1)^oo a_n sin n x$")[
  Let $(a_n)$ be monotonic with $lim_(n -> oo) a_n = 0$. Show that the series $sum_(n=1)^oo a_n sin n x$ converges for every real number $x$.
] <ex:ad-test-application>

#solution[
  If $x = 2 k pi$ for some $k in bb(Z)$, every term vanishes and the series converges trivially. Assume $x$ is not an integral multiple of $2 pi$. Telescoping gives, for all $n in bb(N)^+$,
  $
    2 sin(x/2) dot sum_(k=1)^n sin k x = cos(x/2) - cos((2n+1) x / 2),
  $
  hence $abs(sum_(k=1)^n sin k x) <= 1 / abs(sin(x/2))$ for all $n$: the partial sums of $(sin n x)$ are bounded. By the Dirichlet test (applied with $b_n = sin n x$), the series converges.
]

== Absolute and Conditional Convergence // 绝对收敛与条件收敛

#definition(name: "Absolute and Conditional Convergence of Series")[
  If the series $sum_(n=1)^oo abs(x_n)$ converges, then the series $sum_(n=1)^oo x_n$ is said to be *absolutely convergent*.

  If the series $sum_(n=1)^oo x_n$ converges but is not absolutely convergent, then $sum_(n=1)^oo x_n$ is said to be *conditionally convergent*.
] <def:abs-cond-convergence-series>

#note[
  Absolute convergence implies convergence: by the triangle inequality, $abs(sum_(k=n+1)^m x_k) <= sum_(k=n+1)^m abs(x_k)$, so the Cauchy criterion transfers from $sum abs(x_n)$ to $sum x_n$. Consequently, for a conditionally convergent series one always has $sum_(n=1)^oo abs(x_n) = +oo$.
]

=== Positive and Negative Derived Series // 正负导出级数

#definition(name: "Positive and Negative Derived Series")[
  For a series $sum_(n=1)^oo a_n$, the *positive derived series* $sum_(n=1)^oo a_n^+$ and the *negative derived series* $sum_(n=1)^oo a_n^-$ are defined by
  $
    a_n^+ = (abs(a_n) + a_n) / 2 = cases(a_n quad & a_n > 0, 0 quad & a_n <= 0), quad quad a_n^- = (abs(a_n) - a_n) / 2 = cases(-a_n quad & a_n < 0, 0 quad & a_n >= 0):
  $
  $a_n^+$ collects the positive terms of $(a_n)$, while $a_n^-$ collects the absolute values of the negative terms.
] <def:positive-derived-series>

#proposition(name: "Properties of the Derived Series")[
  The decompositions
  $
    sum_(n=1)^oo x_n = sum_(n=1)^oo x_n^+ - sum_(n=1)^oo x_n^-, quad quad sum_(n=1)^oo abs(x_n) = sum_(n=1)^oo x_n^+ + sum_(n=1)^oo x_n^-
  $
  hold in the extended sense (the two sides are simultaneously finite or $+oo$). Moreover:
  + If $sum_(n=1)^oo x_n$ converges absolutely, then both $sum_(n=1)^oo x_n^+$ and $sum_(n=1)^oo x_n^-$ converge.
  + If $sum_(n=1)^oo x_n$ converges conditionally, then both $sum_(n=1)^oo x_n^+$ and $sum_(n=1)^oo x_n^-$ diverge to $+oo$.
] <prop:derived-series-properties>

#proof[
  For the first assertion, note that $0 <= x_n^+ <= abs(x_n)$ and $0 <= x_n^- <= abs(x_n)$; since $sum_(n=1)^oo abs(x_n)$ converges, both derived series converge by the comparison test.

  For the second assertion, suppose $sum_(n=1)^oo x_n$ converges conditionally and assume, for contradiction, that $sum_(n=1)^oo x_n^+$ converges. Then from $sum x_n^- = sum x_n^+ - sum x_n$ the series $sum_(n=1)^oo x_n^-$ would converge as well, whence $sum_(n=1)^oo abs(x_n) = sum x_n^+ + sum x_n^-$ would converge, contradicting the hypothesis. Hence $sum_(n=1)^oo x_n^+ = +oo$, and the same argument shows $sum_(n=1)^oo x_n^- = +oo$.
]

=== Rearrangements of Series // 级数的更序与重排

#definition(name: "Rearranged Series")[
  Let $sum_(n=1)^oo a_n$ be a series and let $phi: bb(N)^+ -> bb(N)^+$ be a bijection. The series $sum_(n=1)^oo a_(phi(n))$ is called a *rearrangement* of $sum_(n=1)^oo a_n$, denoted by $sum_(n=1)^oo a_n'$.
] <def:rearranged-series>

#theorem(name: "Commutativity for Absolutely Convergent Series")[
  If $sum_(n=1)^oo x_n$ converges absolutely, then every rearrangement $sum_(n=1)^oo x_n'$ also converges absolutely and has the same sum:
  $
    sum_(n=1)^oo x_n' = sum_(n=1)^oo x_n.
  $
] <thm:commutative-absolute-series>

#proof[
  + First suppose $sum_(n=1)^oo x_n$ is a positive term series. For every $n$, the partial sum $sum_(k=1)^n x_k'$ consists of terms drawn from $(x_k)$, so
    $
      sum_(k=1)^n x_k' <= sum_(k=1)^oo x_k,
    $
    which shows that $sum x_n'$ converges with $sum x_n' <= sum x_n$. Conversely, $sum_(n=1)^oo x_n$ is itself a rearrangement of $sum_(n=1)^oo x_n'$, so $sum x_n <= sum x_n'$. Therefore the two sums coincide.
  + Now suppose $sum_(n=1)^oo x_n$ is an absolutely convergent series with terms of arbitrary sign. Then $sum x_n^+$ and $sum x_n^-$ converge, with
    $
      sum x_n = sum x_n^+ - sum x_n^-, quad quad sum abs(x_n) = sum x_n^+ + sum x_n^-.
    $
    For the rearrangement, form $sum x_n'^+$ and $sum x_n'^-$; since $x_n'^+ = x_(phi(n))^+$ and $x_n'^- = x_(phi(n))^-$, these are rearrangements of $sum x_n^+$ and $sum x_n^-$ respectively. By the positive term case,
    $
      sum x_n'^+ = sum x_n^+, quad quad sum x_n'^- = sum x_n^-.
    $
    Hence $sum_(n=1)^oo abs(x_n') = sum x_n'^+ + sum x_n'^- = sum x_n^+ + sum x_n^- < +oo$, so $sum x_n'$ converges absolutely, and
    $
      sum_(n=1)^oo x_n' = sum x_n'^+ - sum x_n'^- = sum x_n^+ - sum x_n^- = sum_(n=1)^oo x_n.
    $
]

#theorem(name: "Riemann Rearrangement Theorem")[
  Let $sum_(n=1)^oo x_n$ be conditionally convergent. Then for every $a$ with $-oo <= a <= +oo$ there exists a rearrangement $sum_(n=1)^oo x_n'$ of $sum_(n=1)^oo x_n$ such that
  $
    sum_(n=1)^oo x_n' = a.
  $
] <thm:riemann-rearrangement>

#proof[
  By #link(<prop:derived-series-properties>)[the properties of the derived series], conditional convergence yields
  $
    sum_(n=1)^oo x_n^+ = sum_(n=1)^oo x_n^- = +oo, quad quad lim_(n -> oo) x_n^+ = lim_(n -> oo) x_n^- = 0.
  $

  *The case of finite $a$.* Add the positive terms $x_1^+, x_2^+, dots$ in their original order until the running sum first exceeds $a$: there is a smallest $n_1$ with $x_1^+ + dots.c + x_(n_1)^+ > a$. Then subtract the absolute values of the negative terms $x_1^-, x_2^-, dots$ in their original order until the sum first drops below $a$: there is a smallest $m_1$ with
  $
    x_1^+ + dots.c + x_(n_1)^+ - x_1^- - dots.c - x_(m_1)^- < a.
  $
  Continuing in the same way produces indices $n_1 < n_2 < dots.c$ and $m_1 < m_2 < dots.c$ such that after the $k$-th round the partial sum lies between $a - x_(m_k)^-$ and $a + x_(n_k)^+$. The resulting series is a rearrangement of $sum_(n=1)^oo x_n$ whose partial sums oscillate around $a$ with amplitude $max{x_(n_k)^+, x_(m_k)^-} -> 0$ as $k -> oo$; hence its sum equals $a$.

  *The cases $a = plus.minus oo$.* The construction is analogous: for $a = +oo$ one inserts blocks of positive terms large enough to push the partial sums to $+oo$, adding negative terms only to keep the process running; the case $a = -oo$ is symmetric.
]

=== Products of Series // 级数的乘法

#definition(name: "Products of Series")[
  Given two series $sum_(n=1)^oo a_n$ and $sum_(n=1)^oo b_n$, arrange all products $a_i b_j$ ($i, j = 1, 2, dots$) into the infinite matrix
  $
    mat(a_1 b_1, a_1 b_2, a_1 b_3, dots.c; a_2 b_1, a_2 b_2, a_2 b_3, dots.c; a_3 b_1, a_3 b_2, a_3 b_3, dots.c; dots.v, dots.v, dots.v, dots.v).
  $
  Since a series is not invariant under rearrangement of its terms, the sum depends on the order in which the products are added. Two classical arrangements are:
  + *Diagonal arrangement (Cauchy product).* Set $c_n = sum_(i+j=n+1) a_i b_j$, i.e., $c_1 = a_1 b_1$, $c_2 = a_1 b_2 + a_2 b_1$, and so on. The series $sum_(n=1)^oo c_n$ is called the *Cauchy product* of the two series. Convergence of $sum_(n=1)^oo a_n$ and $sum_(n=1)^oo b_n$ alone does not guarantee convergence of the Cauchy product.
  + *Square arrangement.* Set
    $
      d_n = a_1 b_n + dots.c + a_n b_n + a_n b_(n-1) + dots.c + a_n b_1 = (sum_(i=1)^n a_i) b_n + a_n (sum_(j=1)^(n-1) b_j).
    $
    Whenever $sum_(n=1)^oo a_n$ and $sum_(n=1)^oo b_n$ converge, the series $sum_(n=1)^oo d_n$ converges and
    $
      sum_(n=1)^oo d_n = (sum_(n=1)^oo a_n)(sum_(n=1)^oo b_n).
    $
] <def:series-product>

#theorem(name: "Product of Absolutely Convergent Series")[
  If $sum_(n=1)^oo a_n$ and $sum_(n=1)^oo b_n$ are both absolutely convergent, then the series obtained by arranging the products $a_i b_j$ ($i, j = 1, 2, dots$) in any order is absolutely convergent, and its sum equals
  $
    (sum_(n=1)^oo a_n)(sum_(n=1)^oo b_n).
  $
] <thm:absolute-convergence-product>

== Comparison of Convergence Speed of Series // 级数收敛速度的比较

The series $sum_(n=1)^oo a_n$ is said to converge *faster* than the series $sum_(n=1)^oo b_n$ if
$
  lim_(n -> oo) a_n / b_n = 0.
$

#theorem(name: "Du Bois-Reymond's Theorem")[
  For a given convergent positive term series $sum_(n=1)^oo a_n$, there always exists a convergent strictly positive term series $sum_(n=1)^oo b_n$ such that
  $
    lim_(n -> oo) a_n / b_n = 0.
  $
] <thm:du-bois-reymond-theorem>

#theorem(name: "Abel's Theorem on Divergence Speed")[
  For a given divergent positive term series $sum_(n=1)^oo a_n$, there always exists a divergent positive term series $sum_(n=1)^oo b_n$ such that
  $
    lim_(n -> oo) b_n / a_n = 0.
  $
] <thm:abel-divergence-speed>

#note[
  The above two theorems imply that neither the slowest converging nor the slowest diverging positive term series exists.
]

== Infinite Products // 无穷乘积

=== Infinite Products // 无穷乘积（tex 空壳 leftbarTitle 升级；定义与收敛判别从 md 回收）

#definition(name: "Infinite Product")[
  Let $p_1, p_2, dots, p_n, dots$ ($p_n != 0$) be a countable sequence of real numbers. The product
  $
    p_1 dot p_2 dots.c p_n dots.c
  $
  is called an *infinite product*, denoted by $product_(n=1)^oo p_n$, and $p_n$ is called the general term of the product.

  Let $P_n = product_(k=1)^n p_k$; the sequence $(P_n)$ is called the sequence of partial products. If $(P_n)$ converges to a non-zero finite number $P$, then the infinite product is said to converge, and $P$ is called its product, written $product_(n=1)^oo p_n = P$. If $(P_n)$ diverges or converges to $0$, then the infinite product is said to diverge.
] <def:infinite-product>

#theorem(name: "Criterion for Convergence of Infinite Products")[
  Let $p_n > 0$ for all $n$. Then the infinite product $product_(n=1)^oo p_n$ converges if and only if the series $sum_(n=1)^oo ln p_n$ converges.
] <thm:infinite-product-criterion>

#corollary(name: "First-Order Criterion")[
  Let $a_n > 0$ or $-1 < a_n < 0$ for all $n$. Then the infinite product $product_(n=1)^oo (1 + a_n)$ converges if and only if the series $sum_(n=1)^oo a_n$ converges.
] <cor:infinite-product-first>

#corollary(name: "Second-Order Criterion")[
  Let $a_n > -1$ for all $n$, and suppose $sum_(n=1)^oo a_n$ converges. Then the infinite product $product_(n=1)^oo (1 + a_n)$ converges if and only if the series $sum_(n=1)^oo a_n^2$ converges.
] <cor:infinite-product-second>

#definition(name: "Absolute Convergence of Infinite Products")[
  When the series $sum_(n=1)^oo ln p_n$ converges absolutely, the infinite product $product_(n=1)^oo p_n$ is said to converge absolutely.
] <def:abs-convergence-infinite-product>

#proposition(name: "Equivalences for Absolute Convergence")[
  Let $a_n > -1$ ($n = 1, 2, dots$). Then the following three statements are equivalent:
  + the infinite product $product_(n=1)^oo (1 + a_n)$ converges absolutely;
  + the infinite product $product_(n=1)^oo (1 + abs(a_n))$ converges;
  + the series $sum_(n=1)^oo abs(a_n)$ converges.
] <prop:abs-convergence-product-equivalences>

=== Two Formulas // 两个重要公式

#theorem(name: "Wallis's Formula")[
  $
    lim_(n -> oo) 1 / (2n + 1) ((2n)!! / (2n - 1)!!)^2 = pi / 2.
  $
  Equivalently, as $n -> +oo$,
  $
    (2n)!! / (2n - 1)!! tilde.op sqrt(pi n), quad quad (n!)^2 2^(2n) / (2n)! tilde.op sqrt(pi n).
  $
] <thm:wallis-formula>

#note[
  The proof is based on the recurrence of the Wallis integral $I_n = integral_0^(pi/2) sin^n x dif x$, established in #link(<ex:wallis>)[the example on the definite integral].
]

#theorem(name: "Stirling's Formula")[
  For every $m in bb(N)$, as $n -> +oo$,
  $
    &ln n! \
    =&ln sqrt(2 pi) + (n + 1/2) ln n - n \ &+ sum_(k=1)^m B_(2k) / (2k(2k - 1) n^(2k - 1)) + theta_n dot B_(2m + 2) / ((2m + 1)(2m + 2) n^(2m + 1)), quad quad 0 < theta_n < 1,
  $
  where $B_(2k)$ denote the Bernoulli numbers. In particular, the simplified form reads
  $
    n! tilde.op sqrt(2 pi n) (n / e)^n quad quad (n -> +oo),
  $
  and more precisely,
  $
    n! = sqrt(2 pi n) (n / e)^n e^(c_n), quad quad 1 / (12n + 1) < c_n < 1 / (12n).
  $
] <thm:stirling-formula>

== Special Series // 特殊级数

*Geometric series.*
$
  sum_(n=0)^oo q^n = 1 / (1 - q),
$
which converges when $abs(q) < 1$ and diverges otherwise.

*Telescoping series.*
$
  sum_(n=1)^oo (a_n - a_(n+1)) = a_1 - lim_(n -> oo) a_(n+1),
$
which converges when $lim_(n -> oo) a_n$ exists and diverges otherwise.

*$p$-series (hyperharmonic series).*
$
  sum_(n=1)^oo 1 / n^p
$
converges when $p > 1$ and diverges otherwise.

*$q$-series.*
$
  sum_(n=2)^oo 1 / (n ln^q n)
$
converges when $q > 1$ and diverges otherwise.

*Generalized $q$-series.*
$
  sum_(n=3)^oo 1 / (n ln n (ln ln n) dots.c (ln^((k-1)) n)(ln^((k)) n)^q),
$
where $ln^((k)) n$ denotes the $k$-th iterated logarithm, converges when $q > 1$ and diverges otherwise.

In mathematics, the Gauss hypergeometric function (or ordinary hypergeometric function) $attach(F, bl: 2, t: 1)(a, b; c; x)$ is a function defined by the hypergeometric series; many special functions arise as its special cases or limits, and the solutions of all second-order linear ordinary differential equations with three regular singular points can be expressed in terms of hypergeometric functions.

#definition(name: "Hypergeometric Series")[
  For $a, b, c > 0$ and $x >= 0$, the *hypergeometric series* is
  $
    attach(F, bl: 2, t: 1)(a, b; c; x) = sum_(n=0)^oo (a^overline(n) b^overline(n)) / (c^overline(n)) dot x^n / n!,
  $
  where $x^overline(n)$ denotes the rising factorial.
] <def:hypergeometric-series>

The series converges when $0 <= x < 1$ and diverges when $x > 1$; when $x = 1$, it converges if $c > a + b$ and diverges if $c <= a + b$.

#note[
  The classification follows from the d'Alembert test when $x != 1$, since the ratio of consecutive terms tends to $x$; for $x = 1$ it follows from the Raabe test, since
  $
    t_n / t_(n+1) = ((n + c)(n + 1)) / ((n + a)(n + b)) = 1 + (c - a - b + 1) / n + O(1/n^2),
  $
  so the quantity $n (t_n / t_(n+1) - 1) -> c - a - b + 1$ exceeds $1$ exactly when $c > a + b$.
]

Many ordinary functions can be represented by hypergeometric series:
$
  ln(1 + x) = x dot attach(F, bl: 2, t: 1)(1, 1; 2; -x), quad quad (1 - x)^(-a) = attach(F, bl: 2, t: 1)(a, 1; 1; x), quad quad arcsin x = x dot attach(F, bl: 2, t: 1)(1/2, 1/2; 3/2; x^2).
$

= Series of Functions // 函数项级数

== Pointwise and Uniform Convergence // 点态收敛与一致收敛

=== Pointwise Convergence // 点态收敛

#definition(name: "Function Term Series")[
  Let $u_(n)(x)$ ($n = 1, 2, 3, dots$) be a sequence of functions with a common domain $E$. The sum of these infinitely many functions
  $
    sum_(n=1)^oo u_(n)(x)
  $
  is called a *function term series*.

  For any fixed point $x_0 in E$, if the numerical series $sum_(n=1)^oo u_(n)(x_0)$ converges, then the function term series is said to converge at $x_0$, or equivalently, $x_0$ is called a *convergence point* of $sum_(n=1)^oo u_(n)(x)$. The set of all convergence points is called the *domain of convergence* of $sum_(n=1)^oo u_(n)(x)$.
] <def:function-term-series>

#definition(name: "Pointwise Convergence")[
  Let the domain of convergence of the function term series $sum_(n=1)^oo u_(n)(x)$ be $D subset.eq E$. Then the series defines a function $S(x)$ on $D$, where
  $
    S(x) = sum_(n=1)^oo u_(n)(x), quad quad x in D.
  $
  The function $S(x)$ is called the *sum function* of the series, and the series is said to *converge pointwise* to $S(x)$ on $D$.
] <def:pointwise-convergence>

Define the *partial sum function* of the series as
$
  S_(n)(x) = sum_(k=1)^n u_(k)(x).
$
It is evident that the set of all $x$ for which $(S_(n)(x))$ converges is precisely $D$, and on $D$ we have
$
  S(x) = lim_(n -> oo) S_(n)(x) = lim_(n -> oo) sum_(k=1)^n u_(k)(x).
$
Conversely, given a sequence of functions $(S_(n)(x))$ ($x in E$), the definitions
$
  u_1(x) = S_1(x), quad quad u_(n+1)(x) = S_(n+1)(x) - S_(n)(x) quad quad (n = 1, 2, dots)
$
recover the corresponding function term series. Thus the convergence behavior of a function term series and that of the corresponding sequence of partial sum functions are essentially the same.

However, pointwise convergence has certain limitations.

*Continuity.* The sum of finitely many continuous functions satisfies additive continuity:
$
  lim_(x -> x_0) [u_1(x) + dots.c + u_(n)(x)] = lim_(x -> x_0) u_1(x) + dots.c + lim_(x -> x_0) u_(n)(x).
$
If this property could be extended to infinitely many functions — that is, if $u_(n)(x)$ is continuous on $D$, then the sum function $S(x) = sum_(n=1)^oo u_(n)(x)$ would also be continuous on $D$, with
$
  lim_(x -> x_0) sum_(n=1)^oo u_(n)(x) = sum_(n=1)^oo lim_(x -> x_0) u_(n)(x),
$
meaning that *the limit operation and infinite summation can be interchanged* (the series can be evaluated termwise) — then, for the sequence of partial sums, the limit function $S(x) = lim_(n -> oo) S_(n)(x)$ would be continuous on $D$ and the two limit operations could be interchanged:
$
  lim_(x -> x_0) lim_(n -> oo) S_(n)(x) = lim_(n -> oo) lim_(x -> x_0) S_(n)(x).
$
Unfortunately, under pointwise convergence this property does *not* hold.

*Derivability.* The sum of finitely many differentiable functions satisfies additive differentiability:
$
  [u_1(x) + dots.c + u_(n)(x)]' = u_1'(x) + dots.c + u_n'(x).
$
If this property could be extended to infinitely many functions — that is, if $u_(n)(x)$ is differentiable on $D$, then the sum function would also be differentiable on $D$, with
$
  [sum_(n=1)^oo u_(n)(x)]' = sum_(n=1)^oo u_n'(x),
$
meaning that *the differentiation operation and infinite summation can be interchanged* (the series can be differentiated termwise) — then, for the sequence of partial sums, the limit function would be differentiable on $D$ and the two operations could be interchanged:
$
  [lim_(n -> oo) S_(n)(x)]' = lim_(n -> oo) S_n'(x).
$
Unfortunately, under pointwise convergence this property does *not* hold.

*Integrability.* The sum of finitely many integrable functions satisfies additive integrability:
$
  integral_a^b [u_1(x) + dots.c + u_(n)(x)] dif x = integral_a^b u_1(x) dif x + dots.c + integral_a^b u_(n)(x) dif x.
$
If this property could be extended to infinitely many functions — that is, if $u_(n)(x)$ is integrable on $[a, b] subset.eq D$, then the sum function would also be integrable on $[a, b]$, with
$
  integral_a^b sum_(n=1)^oo u_(n)(x) dif x = sum_(n=1)^oo integral_a^b u_(n)(x) dif x,
$
meaning that *the integration operation and infinite summation can be interchanged* (the series can be integrated termwise) — then, for the sequence of partial sums, the limit function would be integrable on $[a, b]$ and the two operations could be interchanged:
$
  integral_a^b lim_(n -> oo) S_(n)(x) dif x = lim_(n -> oo) integral_a^b S_(n)(x) dif x.
$
Unfortunately, under pointwise convergence this property does *not* hold.

#example(name: "Counter-Examples for Pointwise Convergence")[
  *Discontinuity of the sum function.* Let $S_(n)(x) = x^n$ on the interval $-1 < x <= 1$. Then $(S_(n)(x))$ converges to
  $
    S(x) = cases(0 quad quad (-1 < x < 1), 1 quad quad (x = 1)),
  $
  and each $S_(n)(x)$ is continuous, but the limit function $S(x)$ is discontinuous (hence not differentiable) at $x = 1$.

  *Failure of termwise differentiation.* Let $S_(n)(x) = sin(n x) / sqrt(n)$ on $(-oo, +oo)$. Then $(S_n)$ converges to $S(x) = 0$, so $S'(x) = 0$. But $S_n'(x) = sqrt(n) cos(n x)$ does not converge to $S'(x) = 0$.

  *Non-integrability of the sum function.* Let
  $
    S_(n)(x) = cases(1 quad quad (x dot n! in bb(Z)), 0 quad quad (x dot n! in.not bb(Z))) quad quad x in [0, 1].
  $
  For every $n$, $S_(n)(x)$ is bounded on $[0, 1]$ and has at most finitely many discontinuities (at the points $x = k / n!$), so $S_(n)(x) in R[0, 1]$. However, for irrational $x$ we have $S_(n)(x) = 0$ for all $n$, while for $x = q \/ p in bb(Q)$ ($p in bb(N)^+$, $q in bb(N)$, $q <= p$) we have $S_(n)(x) = 1$ for all $n >= p$. Hence the limit function $S(x)$ is the Dirichlet function, which is not Riemann integrable on $[0, 1]$.

  *Failure of termwise integration.* Let $S_(n)(x) = n x (1 - x^2)^n$ on $[0, 1]$. Then $(S_(n)(x))$ converges to $S(x) = 0$, and $S_(n)(x), S(x) in R[0, 1]$ for every $n$. But
  $
    integral_0^1 S_(n)(x) dif x = n / (2(n + 1)) -> 1 != integral_0^1 S(x) dif x = 0 quad quad (n -> oo).
  $
] <ex:pointwise-counterexamples>

=== Uniform Convergence // 一致收敛

#definition(name: "Uniform Convergence")[
  Let $(S_(n)(x))$ ($x in D$) be a sequence of functions. If
  $
    forall epsilon > 0, exists N(epsilon) in bb(N)^+, forall n > N(epsilon): abs(S_(n)(x) - S(x)) < epsilon quad quad (forall x in D),
  $
  then $(S_n)$ is said to *converge uniformly* to $S(x)$ on $D$, denoted by
  $
    S_(n)(x) arrows.rr^(D) S(x).
  $
  If the partial sum sequence of the function term series $sum_(n=1)^oo u_(n)(x)$ ($x in D$) converges uniformly to $S(x)$ on $D$, then the series is said to converge uniformly to $S(x)$ on $D$.
] <def:uniform-convergence>

Obviously, if the partial sum sequence of $sum_(n=1)^oo u_(n)(x)$ satisfies $S_(n)(x) arrows.rr^(D) S(x)$, then $u_(n)(x) arrows.rr^(D) 0$.

#theorem(name: "Cauchy Criterion for Uniform Convergence")[
  The necessary and sufficient condition for the sequence of functions $(S_(n)(x))$ to converge uniformly on $D$ is
  $
    forall epsilon > 0, exists N in bb(N)^+, forall m > n > N: abs(S_(m)(x) - S_(n)(x)) < epsilon quad quad (forall x in D).
  $
  Correspondingly, the necessary and sufficient condition for the function term series $sum_(n=1)^oo u_(n)(x)$ to converge uniformly on $D$ is
  $
    forall epsilon > 0, exists N in bb(N)^+, forall m > n > N: abs(sum_(i=n+1)^m u_(i)(x)) < epsilon quad quad (forall x in D).
  $
] <thm:cauchy-criterion-uniform-convergence>

#theorem(name: "Necessary and Sufficient Conditions for Uniform Convergence")[
  Let $(S_(n)(x))$ converge pointwise to $S(x)$ on $D$. Then $S_(n)(x) arrows.rr^(D) S(x)$ if and only if:
  + $lim_(n -> oo) d(S_n, S) = lim_(n -> oo) sup_(x in D) abs(S_(n)(x) - S(x)) = 0$;
  + for any sequence $(x_n)$ with $x_n in D$, it holds that
    $
      lim_(n -> oo) (S_(n)(x_n) - S(x_n)) = 0.
    $
] <thm:ns-conditions-uniform-convergence>

#proof[
  *Item 1.* Suppose first that $S_(n)(x) arrows.rr^(D) S(x)$. Then for every $epsilon > 0$ there exists $N$ such that $abs(S_(n)(x) - S(x)) < epsilon / 2$ for all $n > N$ and all $x in D$, whence $d(S_n, S) <= epsilon / 2 < epsilon$ for all $n > N$, i.e. $lim_(n -> oo) d(S_n, S) = 0$. Conversely, if $lim_(n -> oo) d(S_n, S) = 0$, then for every $epsilon > 0$ there exists $N$ such that $d(S_n, S) < epsilon$ for all $n > N$, which means $abs(S_(n)(x) - S(x)) < epsilon$ for all $x in D$, i.e. $S_(n)(x) arrows.rr^(D) S(x)$.

  *Item 2.* If $S_(n)(x) arrows.rr^(D) S(x)$, then $d(S_n, S) -> 0$ ($n -> oo$), and for any sequence $(x_n)$ with $x_n in D$,
  $
    abs(S_(n)(x_n) - S(x_n)) <= d(S_n, S) -> 0 quad quad (n -> oo).
  $
  Conversely, suppose $S_n$ does *not* converge uniformly to $S$ on $D$: there exists $epsilon_0 > 0$ such that for every $N$ there exist $n > N$ and $x in D$ with $abs(S_(n)(x) - S(x)) >= epsilon_0$. Taking $N_1 = 1$ yields $n_1 > N_1$ and $x_(n_1) in D$ with $abs(S_(n_1)(x_(n_1)) - S(x_(n_1))) >= epsilon_0$; taking $N_2 = n_1$ yields $n_2 > n_1$ and $x_(n_2)$ with the same property; and so on. For the remaining indices choose $x_m in D$ arbitrarily. The resulting sequence $(x_n)$ in $D$ has a subsequence $(x_(n_k))$ with $abs(S_(n_k)(x_(n_k)) - S(x_(n_k))) >= epsilon_0$, so $lim_(n -> oo) (S_(n)(x_n) - S(x_n)) = 0$ is impossible — a contradiction.
]

With the concept of uniform convergence, the flaws of pointwise convergence can be remedied, and the following properties can be established.

#proposition(name: "Continuity under Uniform Convergence")[
  Let $f_(n)(x) arrows.rr^(I subset.eq bb(R)) f(x)$. If $f_(n)(x)$ is continuous at $x_0 in I$ for every $n$, then $f(x)$ is also continuous at $x_0$. In particular, if $f_(n)(x) in C(I)$, then $f(x) in C(I)$.

  *Termwise limit.* If $sum_(n=1)^oo u_(n)(x) arrows.rr^(I subset.eq bb(R)) S(x)$ and $u_(n)(x) in C(I)$, then the sum function $S(x) in C(I)$.
] <prop:continuity-uniform-convergence>

#proposition(name: "Integrability under Uniform Convergence")[
  Let $f_(n)(x) arrows.rr^([a, b]) f(x)$. If $f_(n)(x) in R[a, b]$, then $f(x) in R[a, b]$, and
  $
    lim_(n -> oo) integral_a^b f_(n)(x) dif x = integral_a^b lim_(n -> oo) f_(n)(x) dif x = integral_a^b f(x) dif x.
  $

  *Termwise integration.* If $sum_(n=1)^oo u_(n)(x) arrows.rr^([a, b]) S(x)$ and $u_(n)(x) in R[a, b]$, then $S(x) in R[a, b]$.
] <prop:integrability-uniform-convergence>

#proposition(name: "Differentiability under Uniform Convergence")[
  Let $f_n'(x) arrows.rr^([a, b]) sigma(x)$. If there exists $x_0 in [a, b]$ such that $lim_(n -> oo) f_(n)(x_0) = a$, then there exists a function $f$ such that $f_(n)(x) arrows.rr^([a, b]) f(x)$ and $f'(x) = sigma(x)$.

  *Termwise differentiation.* If $sum_(n=1)^oo u_n'(x) arrows.rr^([a, b]) sigma(x)$ and there exists $x_0 in [a, b]$ such that $sum_(n=1)^oo u_(n)(x_0)$ converges to $a$, then there exists a function $S$ such that $sum_(n=1)^oo u_(n)(x) arrows.rr^([a, b]) S(x)$ and $S'(x) = sigma(x)$.

  *Corollary.* If we add the condition $f_n'(x) in C[a, b]$, the conclusion still holds and the proof becomes simpler.
] <prop:differentiability-uniform-convergence>

#note[
  Since continuity and differentiability are both local properties, it suffices to have uniform convergence internally closed on $(a, b)$ to ensure that $f(x)$ is continuous or differentiable.
]

=== Quasi-Uniform Convergence // 准一致收敛

#definition(name: "Quasi-Uniform Convergence")[
  The sequence of functions $(S_(n)(x))$ is said to converge *quasi-uniformly* on the interval $[a, b]$ if it converges pointwise to $S(x)$ on $[a, b]$ and
  $
    forall epsilon > 0, forall N in bb(N)^+, exists N_0 > N "s.t." forall x in [a, b], exists n_x in [N, N_0] (n_x in bb(N)^+): abs(S_(n_x)(x) - S(x)) < epsilon.
  $
] <def:quasi-uniform-convergence>

== Uniform Convergence Tests // 一致收敛判别法

=== Weierstrass Test (M-Test) // Weierstrass 判别法（M-判别法）

#theorem(name: "Weierstrass Test (M-Test)")[
  If there exists a convergent positive term series $sum_(n=1)^oo a_n$ such that
  $
    abs(u_(n)(x)) <= a_n, quad quad forall x in E, n = 1, 2, 3, dots,
  $
  then the function term series $sum_(n=1)^oo u_(n)(x)$ converges uniformly on $E$. The positive term series $sum_(n=1)^oo a_n$ is called a *majorant series* of $sum_(n=1)^oo u_(n)(x)$.

  If the convergent positive term series $sum_(n=1)^oo a_n$ is replaced by a uniformly convergent series of functions $sum_(n=1)^oo a_(n)(x)$, the conclusion still holds.
] <thm:weierstrass-m-test>

=== Abel-Dirichlet Test // Abel-Dirichlet 判别法

#theorem(name: "Abel-Dirichlet Test")[
  If the series of functions $sum_(n=1)^oo a_(n)(x) b_(n)(x)$ ($x in E$) satisfies at least one of the following two conditions, then it converges uniformly on $E$:
  + *Abel.* The sequence $(a_(n)(x_0))$ is monotonic for every $x_0 in E$, the sequence of functions $(a_(n)(x))$ is uniformly bounded on $E$, and the series $sum_(n=1)^oo b_(n)(x)$ converges uniformly on $E$.
  + *Dirichlet.* The sequence $(a_(n)(x_0))$ is monotonic for every $x_0 in E$ and $a_(n)(x) -> 0$ uniformly on $E$, while the partial sums $B_(n)(x) = sum_(k=1)^n b_(k)(x)$ are uniformly bounded on $E$.
] <thm:abel-dirichlet-uniform>

=== Dini's Theorem // Dini 定理

#theorem(name: "Dini's Theorem")[
  Let the sequence of functions $(S_(n)(x))$ converge pointwise to $S(x)$ on the closed interval $[a, b]$. If
  + $S_(n)(x) in C[a, b]$ ($n = 1, 2, 3, dots$);
  + $S(x) in C[a, b]$;
  + the sequence $(S_(n)(x_0))$ is monotonic for every $x_0 in [a, b]$,

  then $S_(n)(x) arrows.rr^([a, b]) S(x)$.
] <thm:dini-theorem>

#proof(name: "of Dini's theorem (by contradiction)")[
  Suppose, for contradiction, that $S_(n)(x)$ does not converge uniformly to $S(x)$ on $[a, b]$: there exists $epsilon_0 > 0$ such that for every $N$ there exist $n > N$ and $x in [a, b]$ with $abs(S_(n)(x) - S(x)) >= epsilon_0$. Taking successively $N = 1, n_1, n_2, dots$ produces indices $n_1 < n_2 < dots.c$ and points $x_1, x_2, dots.c in [a, b]$ with
  $
    abs(S_(n_k)(x_k) - S(x_k)) >= epsilon_0 quad quad (k = 1, 2, dots).
  $
  By the Bolzano-Weierstrass theorem the sequence $(x_k)$ has a convergent subsequence; without loss of generality let $x_k -> xi in [a, b]$. By pointwise convergence there exists $N$ with $abs(S_(N)(xi) - S(xi)) < epsilon_0 / 2$. Since $S_(n)(x), S(x) in C[a, b]$, the function $S_(N)(x) - S(x)$ is continuous at $xi$, so there exists $K$ such that
  $
    abs(S_(N)(x_k) - S(x_k)) < epsilon_0 quad quad (k > K).
  $
  By monotonicity of $(S_(n)(x_0))$ for every $x_0$, when $n > N$ and $k > K$,
  $
    abs(S_(n)(x_k) - S(x_k)) <= abs(S_(N)(x_k) - S(x_k)) < epsilon_0.
  $
  Since $n_k -> oo$, for $k$ large enough both $k > K$ and $n_k > N$ hold, whence $abs(S_(n_k)(x_k) - S(x_k)) < epsilon_0$ — contradicting the construction.
]

#proof(name: "of Dini's theorem (finite cover)")[
  Let $r_(n)(x) = S(x) - S_(n)(x)$. Since $(S_(n)(x_0))$ is monotonic for every $x_0 in [a, b]$, assume without loss of generality that it is increasing; then $r_(n)(x) >= 0$, $r_(n)(x) -> 0$ pointwise, and $r_(n+1)(x) <= r_(n)(x)$ on $[a, b]$. Fix $epsilon > 0$ and let $E_n$ denote the set of points $x in [a, b]$ with $r_(n)(x) < epsilon$. Each $E_n$ is open in $[a, b]$ since $r_n$ is continuous, the sets are increasing ($E_n subset.eq E_(n+1)$), and $union.big_(n=1)^oo E_n = [a, b]$ by pointwise convergence. By the Heine-Borel theorem, finitely many of them cover $[a, b]$; since the sets are increasing, $E_(n_1) subset.eq dots.c subset.eq E_(n_p)$ and $union.big_(j=1)^p E_(n_j) = [a, b]$ for some indices $n_1 < dots.c < n_p$. Let $N = n_p$. Then for every $n > N$ and every $x in [a, b]$, we have $x in E_(n_j) subset.eq E_N subset.eq E_n$ for some $j$, i.e. $r_(n)(x) < epsilon$. Since $epsilon > 0$ was arbitrary, $S_(n)(x) arrows.rr^([a, b]) S(x)$.
]

#note[
  Removing the condition of monotonicity, the Arzelà-Borel theorem becomes a result of quasi-uniform convergence.
]

= Power Series // 幂级数

== Power Series and Its Convergence Radius

=== Definition and Convergence Radius // 幂级数与收敛半径

#definition(name: "Power Series")[
  A *power series* is a function term series of the form
  $
    sum_(n=0)^oo a_n (x - x_0)^n = a_0 + a_1 (x - x_0) + dots.c + a_n (x - x_0)^n + dots.c quad quad (a_n in bb(R)),
  $
  For convenience one usually takes $x_0 = 0$ and studies only series of the form
  $
    sum_(n=0)^oo a_n x^n = a_0 + a_1 x + dots.c + a_n x^n + dots.c,
  $
  since the general case reduces to this one by the substitution $y = x - x_0$.
] <def:power-series>

#theorem(name: "Cauchy-Hadamard Theorem")[
  For the power series $sum_(n=0)^oo a_n x^n$, let
  $
    A = limsup_(n -> +oo) root(n, abs(a_n)),
  $
  and define the *radius of convergence* $R$ by
  $
    R = cases(+oo quad quad (A = 0), 1/A quad quad (A in (0 comma +oo)), 0 quad quad (A = +oo)).
  $
  Then the power series converges absolutely when $abs(x) < R$, diverges when $abs(x) > R$, and the behaviour at the endpoints $x = plus.minus R$ must be examined separately.
] <thm:cauchy-hadamard>

#theorem(name: "d'Alembert's Ratio Test for the Radius of Convergence")[
  If for the power series $sum_(n=0)^oo a_n x^n$ with $a_n != 0$ the limit
  $
    lim_(n -> oo) abs(a_(n+1) / a_n) = A
  $
  exists, then the radius of convergence is $R = 1 / A$.
] <thm:dalembert-radius>

#note[
  d'Alembert's formula cannot be applied directly to power series with missing terms (those with some $a_n = 0$), since the ratio $a_(n+1) \/ a_n$ is then undefined for infinitely many indices; the Cauchy-Hadamard theorem, however, still applies.
]

#proposition(name: "Operations on Power Series and the Radius")[
  Let $sum_(n=0)^oo a_n x^n$ and $sum_(n=0)^oo b_n x^n$ be power series with radii of convergence $R_1$ and $R_2$ respectively. Then:
  + the sum $sum_(n=0)^oo (a_n + b_n) x^n$ has radius of convergence $R >= min(R_1, R_2)$;
  + the termwise product $sum_(n=0)^oo a_n b_n x^n$ has radius of convergence $R >= R_1 R_2$;
  + the Cauchy product $(sum_(n=0)^oo a_n x^n) (sum_(n=0)^oo b_n x^n)$ has radius of convergence $R >= min(R_1, R_2)$.
] <prop:power-series-algebra>

=== Abel's Theorems // Abel 定理

#theorem(name: "Abel's First Theorem")[
  If the power series $sum_(n=0)^oo a_n x^n$ converges at a point $x = x_0 != 0$, then it converges absolutely on the whole interval $abs(x) < abs(x_0)$. If it diverges at $x = x_1$, then it diverges at every point with $abs(x) > abs(x_1)$.
] <thm:abel-first-theorem>

#theorem(name: "Abel's Second Theorem")[
  Let the power series $sum_(n=0)^oo a_n x^n$ have radius of convergence $R$. Then:
  + the series converges uniformly on $(-R, R)$ inner-closed, i.e. uniformly on every compact subinterval of $(-R, R)$;
  + if the series converges at $x = R$ (respectively at $x = -R$), then it converges uniformly on every closed interval $[a, R] subset.eq (-R, R]$ (respectively $[-R, a] subset.eq [-R, R)$);
  + in other words, the power series converges uniformly on every closed interval contained in its domain of convergence.
] <thm:abel-second-theorem>

#corollary(name: "Abel's Endpoint Continuity Theorem")[
  Let the power series $sum_(n=0)^oo a_n x^n$ have radius of convergence $R$. If the series converges at $x = R$ (respectively at $x = -R$), then its sum function $S(x)$ is left-continuous at $x = R$ (respectively right-continuous at $x = -R$).
] <cor:abel-endpoint-continuity>

If suitable conditions are imposed on the coefficients $a_n$, the converse of Abel's second theorem holds:

#theorem(name: "Tauber's Theorem")[
  Let $sum_(n=0)^oo a_n x^n$ be a power series with radius of convergence $1$, and suppose $lim_(x -> 1^(-)) sum_(n=0)^oo a_n x^n = A in bb(R)$. Then:
  + if $lim_(n -> oo) n a_n = 0$, then $sum_(n=0)^oo a_n = A$;
  + if $a_n >= 0$ ($n = 0, 1, 2, dots$), then $sum_(n=0)^oo a_n = A$.
] <thm:tauber-theorem>

#proof(name: "of Item 1")[
  From $lim_(n -> oo) n a_n = 0$ we get, writing $b_n = n abs(a_n)$, that $lim_(n -> oo) b_n = 0$; by #link(<thm:stolz-cesaro>)[the Stolz-Cesàro theorem],
  $
    lim_(n -> oo) (b_1 + b_2 + dots.c + b_n) / n = lim_(n -> oo) (sum_(k=0)^n k abs(a_k)) / n = 0.
  $
  Since $lim_(x -> 1^(-)) sum_(n=0)^oo a_n x^n = A in bb(R)$, we also have
  $
    lim_(n -> oo) abs(sum_(k=0)^oo a_k (1 - 1/n)^k - A) = 0.
  $
  Hence for every $epsilon > 0$ there exists $N$ such that for all $n > N$,
  $
    0 <= (sum_(k=0)^n k abs(a_k)) / n < epsilon / 3, quad quad k abs(a_k) < epsilon / 3 quad (k > N), quad quad abs(sum_(k=0)^oo a_k (1 - 1/n)^k - A) < epsilon / 3.
  $
  Writing $x = 1 - 1/n$ and splitting $sum_(k=0)^n a_k - A$ into three parts,
  $
    abs(sum_(k=0)^n a_k - A) <= abs(sum_(k=0)^n a_k (1 - x^k)) + abs(sum_(k=n+1)^oo a_k x^k) + abs(sum_(k=0)^oo a_k x^k - A).
  $
  For the first term, since $1 - x^k = (1 - x)(1 + x + x^2 + dots.c + x^(k-1))$,
  $
    abs(sum_(k=0)^n a_k (1 - x^k)) = abs(sum_(k=1)^n a_k (1 - x)(1 + x + dots.c + x^(k-1))) <= sum_(k=1)^n abs(a_k) (1 - x) k = (sum_(k=1)^n k abs(a_k)) / n < epsilon / 3.
  $
  For the second term, using $k abs(a_k) < epsilon / 3$ for $k > N$,
  $
    abs(sum_(k=n+1)^oo a_k x^k) <= 1 / n sum_(k=n+1)^oo k abs(a_k) x^k < epsilon / (3n) sum_(k=n+1)^oo x^k <= epsilon / (3n) dot 1 / (1 - x) = epsilon / (3n dot 1/n) < epsilon / 3,
  $
  where the last step uses $x = 1 - 1/n$. The third term satisfies $abs(sum_(k=0)^oo a_k x^k - A) < epsilon / 3$ by construction. Combining the three estimates yields $abs(sum_(k=0)^n a_k - A) < epsilon$, i.e. $sum_(n=0)^oo a_n = A$.
]

=== Analytic Properties of the Sum Function // 和函数的分析性质

#theorem(name: "Properties of the Sum Function")[
  Let the power series $sum_(n=0)^oo a_n x^n$ have radius of convergence $R$ and sum function $S(x)$. Then:
  + $S(x) in C(-R, R)$;
  + $S(x)$ is differentiable on $(-R, R)$ and the series may be differentiated termwise:
    $
      S'(x) = (sum_(n=0)^oo a_n x^n)' = sum_(n=0)^oo n a_n x^(n-1),
    $
    and the differentiated series still has radius of convergence $R$;
  + $S(x) in C^(oo)(-R, R)$, and termwise differentiation of any order is allowed with the radius of convergence unchanged;
  + for every $x in (-R, R)$ the series may be integrated termwise:
    $
      integral_0^x S(t) dif t = integral_0^x (sum_(n=0)^oo a_n t^n) dif t = sum_(n=0)^oo a_n / (n + 1) x^(n+1),
    $
    and the integrated series still has radius of convergence $R$.
] <thm:power-series-properties>

#caution[
  Although the radius of convergence is unchanged, the domain of convergence may enlarge after termwise integration and may shrink after termwise differentiation.
]

#example(name: "Computing Sums via Termwise Operations")[
  *1.* Show that for $x in (-1, 1)$,
  $
    sum_(n=1)^oo (-1)^n / (2n - 1) x^(2n-1) = x - 1/3 x^3 + 1/5 x^5 - dots.c = arctan x.
  $
  For every $x in (-1, 1)$ there exists $delta > 0$ with $x in [-1 + delta, 1 - delta]$. For the series $sum_(n=1)^oo (-1)^(n-1) x^(2n-2)$ the partial sums are $S_(n)(x) = (1 - (-x^2)^n) / (1 + x^2)$, so $S_(n)(x) -> S(x) = 1 / (1 + x^2)$ on $[-1 + delta, 1 - delta]$. Since $d(S_(n), S) = abs(-(-x^2)^n / (1 + x^2)) -> 0$ ($n -> oo$), we have $S_(n)(x) arrows.rr^([-1 + delta, 1 - delta]) S(x)$. By termwise integration,
  $
    integral_0^x sum_(n=1)^oo (-1)^(n-1) t^(2n-2) dif t = sum_(n=1)^oo (-1)^n / (2n - 1) x^(2n-1) = integral_0^x (dif t) / (1 + t^2) = arctan x, quad quad x in (-1, 1).
  $
  #note[
    Here the domain of convergence of $sum_(n=1)^oo (-1)^(n-1) x^(2n-2)$ is $(-1, 1)$, but after termwise integration the series $sum_(n=1)^oo (-1)^n \/ (2n - 1) x^(2n-1)$ converges on $[-1, 1]$.
  ]

  *2.* Show that for $x in (-1, 1)$, $sum_(n=1)^oo n x^n = x / (1 - x)^2$. Since $sum_(n=0)^oo x^n -> 1 / (1 - x)$ on $(-1, 1)$, termwise differentiation gives $sum_(n=1)^oo n x^(n-1)$; moreover, for every $0 < rho < 1$ and $x in [-rho, rho]$ we have $abs(n x^(n-1)) <= n rho^(n-1)$, and since $limsup_(n -> +oo) root(n, n rho^(n-1)) <= rho < 1$ the series $sum_(n=1)^oo n rho^(n-1)$ converges, so by #link(<thm:weierstrass-m-test>)[Weierstrass' test] the series $sum_(n=1)^oo n x^(n-1)$ converges uniformly on $[-rho, rho]$, i.e. inner-closed uniformly on $(-1, 1)$. By termwise differentiation,
  $
    (dif)/(dif x) sum_(n=1)^oo x^n = sum_(n=1)^oo n x^(n-1) = (dif)/(dif x) 1 / (1 - x) = 1 / (1 - x)^2,
  $
  and multiplying both sides by $x$ gives $sum_(n=1)^oo n x^n = x / (1 - x)^2$.

  *3.* Compute $sum_(n=1)^oo (2n + 1) / 3^n$. Consider $sum_(n=0)^oo x^n = 1 / (1 - x)$ on $(-1, 1)$; differentiating termwise and multiplying by $x$ gives $sum_(n=1)^oo n x^n = x / (1 - x)^2$. Setting $x = 1/3$ yields $sum_(n=1)^oo (1/3)^n = 1/2$ and $sum_(n=1)^oo n (1/3)^n = 3/4$. Hence
  $
    sum_(n=1)^oo (2n + 1) / 3^n = 2 sum_(n=1)^oo n (1/3)^n + sum_(n=1)^oo (1/3)^n = 2 dot 3/4 + 1/2 = 2.
  $

  *4.* Compute the sum function of $sum_(n=0)^oo (n^2 + 1) / (2^n n!) x^n$. Split
  $
    sum_(n=0)^oo (n^2 + 1) / (2^n n!) x^n = sum_(n=1)^oo n / (2^n (n-1)!) x^n + sum_(n=1)^oo 1 / (2^n n!) x^n,
  $
  and all three series have convergence domain $(-oo, +oo)$. First, $sum_(n=1)^oo 1 / (2^n n!) x^n = sum_(n=1)^oo 1/(n!) (x/2)^n = e^(x/2) - 1$. Next let $S(x) = sum_(n=1)^oo n / ((n-1)!) x^(n-1)$; by termwise integration,
  $
    integral_0^x S(t) dif t = sum_(n=1)^oo 1 / ((n-1)!) x^n = sum_(n=0)^oo 1/(n!) x^(n+1) = x e^x,
  $
  so differentiating both sides gives $S(x) = e^x (1 + x)$. Therefore
  $
    sum_(n=1)^oo n / (2^n (n-1)!) x^n = x/2 sum_(n=1)^oo n / ((n-1)!) (x/2)^(n-1) = x/2 S(x/2) = x/2 (1 + x/2) e^(x/2),
  $
  and consequently
  $
    sum_(n=0)^oo (n^2 + 1) / (2^n n!) x^n = e^(x/2) (1 + x/2 + x^2/4).
  $
] <ex:power-series-sums>

== Expanding Functions into Power Series

#definition(name: "Smooth Function")[
  Let $f(x)$ be a function defined on an interval $I$. If $f(x)$ is continuous, then $f(x)$ is called a $C^0$ function on $I$; if $f(x)$ has a continuous derivative of order $n$ ($n >= 1$), then $f(x)$ is called a $C^n$ function on $I$; if for any $n in bb(N)$, $f(x)$ has a continuous $n$-th derivative, then $f(x)$ is called a $C^oo$ function on $I$, also known as a *smooth function*.
] <def:smooth-function>

#definition(name: "Real Analytic Function")[
  Let $f(x)$ be a function defined on an interval $I$. If for any point $x_0 in I$ there exists a power series expansion of $f(x)$ at $x_0$,
  $
    f(x) = sum_(n=0)^oo a_n (x - x_0)^n
  $
  that converges to $f(x)$ in some neighborhood of $x_0$, then $f(x)$ is called a *(real) analytic function* on $I$.

  Or equivalently, $f(x)$ is analytic on $I$ if for any point $x_0 in I$, the Taylor series of $f(x)$ at $x_0$ converges pointwise to $f(x)$ in some neighborhood of $x_0$, that is,
  $
    T(x) = sum_(n=0)^oo (f^((n))(x_0)) / (n!) (x - x_0)^n -> f(x).
  $
  The set of all real analytic functions on $I$ is usually denoted by $C^(omega)(I)$.
] <def:real-analytic-function>

#definition(name: "Taylor Series")[
  Suppose $f(x)$ has derivatives of all orders at $x_0$. Then from $f(x)$ one can form the formal power series
  $
    sum_(n=0)^oo (f^((n))(x_0)) / (n!) (x - x_0)^n,
  $
  called the *Taylor series* of $f(x)$ at $x_0$, written
  $
    f(x) tilde.op sum_(n=0)^oo (f^((n))(x_0)) / (n!) (x - x_0)^n.
  $
  In particular, when $x_0 = 0$, the series $sum_(n=0)^oo (f^((n))(0)) / (n!) x^n$ is also called the *Maclaurin series* of $f(x)$.
] <def:taylor-series>

#theorem(name: "Uniqueness of Power Series Expansion")[
  If $f(x)$ can be expanded on some neighborhood $U(x_0)$ as a power series $sum_(n=0)^oo a_n (x - x_0)^n$, then this expansion is unique, and it is precisely the Taylor series of $f(x)$ at $x_0$.

  One says that $f(x)$ is *Taylor expandable* on $U(x_0)$ if
  $
    f(x) = sum_(n=0)^oo (f^((n))(x_0)) / (n!) (x - x_0)^n, quad quad x in U(x_0).
  $
] <thm:uniqueness-power-series-expansion>

#note[
  Passing from smooth functions to analytic functions, the following three questions arise for a function $f(x)$ that is infinitely differentiable at $x_0$:
  + Does there exist a neighborhood $U(x_0)$ on which $f(x)$ is infinitely differentiable?
  + Does the formal Taylor series written down from $f(x)$ necessarily have a positive radius of convergence?
  + If the Taylor series of $f(x)$ at $x_0$ has a positive radius of convergence, is the sum function of the series on its domain of convergence equal to $f(x)$?

  The answer to all three questions is *no*; see #link(<ex:smooth-not-analytic>)[the counter-examples below].
]

#example(name: "Smooth but Not Analytic")[
  *Counter-example 1 (failure of Item 1: $C^oo$ at a point but in no neighborhood).* For every natural number $k$, construct a function $h_k$ that is $C^k$-smooth but not $C^(k+1)$-smooth: start from a function that is continuous everywhere but nowhere differentiable (such as the Weierstrass function $f(x) = sum_(n=0)^oo a^n cos(b^n pi x)$ with $0 < a < 1$, $b$ a positive odd number and $a b > 1 + (3 pi) / 2$) and integrate it $k$ times; each integration raises the order of smoothness by one, while the original non-differentiability is preserved in a higher derivative.

  Introduce a smooth function $g_k$ matching the derivatives of $h_k$ up to order $k$ at $plus.minus 1$: $g_k^((i))(plus.minus 1) = h_k^((i))(plus.minus 1)$ ($i = 0, 1, 2, dots, k$). Then $f_k = h_k - g_k$ satisfies $f_k^((i))(plus.minus 1) = 0$ ($i = 0, 1, 2, dots, k$), vanishes outside $[-1, 1]$, and is $C^k$ but not $C^(k+1)$ on $[-1, 1]$.

  On each interval $(1/(n+1), 1/n)$, place a width-scaled copy $tilde(f)_n$ of $f_n$, so that it is $C^n$ but not $C^(n+1)$ on that interval and vanishes outside it; then scale its height so that $abs(tilde(f)_n^((i))) <= e^(-(n+1)^2)$ for $i = 0, 1, 2, dots, n$ (this is possible because these derivatives are bounded). Define
  $
    f(x) = cases(tilde(f)_n quad quad (x in (1/(n+1), 1/n)), f(-x) quad quad (x < 0), 0 quad quad (x = 0)).
  $
  Near the origin the derivatives of $f$ decay faster than any polynomial or exponential (similar to the classical smooth transition function $e^(-1/x^2)$), and induction shows $f^((k))(0) = 0$ for all $k >= 0$, so $f$ is infinitely differentiable at $x = 0$. However, every neighborhood $(-epsilon, epsilon)$ of the origin contains infinitely many subintervals $(1/(k+1), 1/k)$, on which $f$ is $C^k$-smooth but not $C^(k+1)$-smooth. Hence, no matter how small the neighborhood, $f$ cannot be a $C^oo$ function on it.

  *Counter-example 2 (failure of Item 2: formal Taylor series divergent except at the center).* Let
  $
    f(x) = sum_(n=0)^oo (sin 2^n x) / (n!).
  $
  *Step 1: $f$ is $C^oo$.* By induction,
  $
    u_n^((k))(x) = ((sin 2^n x) / (n!))^((k)) = (2^n)^k sin(2^n x + (k pi) / 2) / (n!),
  $
  so $abs(u_n^((k))(x)) <= (2^n)^k / (n!) = (2^k)^n / (n!)$. Since $(2^k)^(n+1) / ((n+1)!) dot (n!) / (2^k)^n = (2^k) / (n+1) -> 0$ ($n -> +oo$), the series $sum_(n=0)^oo (2^k)^n / (n!)$ converges (to $e^(2^k)$), and by #link(<thm:weierstrass-m-test>)[Weierstrass' test] the series $sum_(n=0)^oo u_n^((k))(x)$ converges uniformly on $(-oo, +oo)$ for every $k$. Hence
  $
    f^((k))(x) = (sum_(n=0)^oo u_(n)(x))^((k)) = sum_(n=0)^oo u_n^((k))(x) = sum_(n=0)^oo ((2^n)^k sin(2^n x + (k pi) / 2)) / (n!),
  $
  i.e. $f(x)$ has derivatives of all orders on $(-oo, +oo)$, so $f$ is a $C^oo$ function.

  *Step 2: the formal Taylor series of $f$ at $0$ diverges for every $x != 0$.* Setting $x = 0$ in the formula above,
  $
    f^((k))(0) = cases(sum_(n=0)^oo (-1)^l (2^(2l+1))^n / (n!) quad quad (k = 2l + 1), 0 quad quad (k = 2l)) = cases((-1)^l e^(2^(2l+1)) quad quad (k = 2l + 1), 0 quad quad (k = 2l)).
  $
  Therefore the Taylor series of $f(x)$ at $x_0 = 0$ can be written as
  $
    sum_(k=0)^oo (f^((k))(0)) / (k!) x^k = sum_(l=0)^oo (-1)^l e^(2^(2l+1)) / ((2l+1)!) x^(2l+1).
  $
  For its terms $a_l = (-1)^l e^(2^(2l+1)) x^(2l+1) / ((2l+1)!)$, d'Alembert's ratio test gives
  $
    lim_(l -> oo) abs(a_(l+1) / a_l) = lim_(l -> oo) (e^(3 dot 2^(2l+1)) x^2) / ((2l+2)(2l+3)) = cases(+oo quad quad (x != 0), 0 quad quad (x = 0)),
  $
  so the series diverges for every $x != 0$.

  *Counter-example 3 (failure of Item 3: Taylor series convergent, but not to $f$).* Let
  $
    f(x) = cases(e^(-1/x) quad quad (x > 0), 0 quad quad (x <= 0)).
  $
  Then $f(x)$ is a $C^oo$ function, and $f^((n))(0) = 0$ for all $n = 0, 1, 2, dots$, i.e. all derivatives of $f(x)$ vanish at $x = 0$. Its Taylor series $sum_(n=0)^oo (f^((n))(0)) / (n!) x^n = sum_(n=0)^oo 0 / (n!) x^n$ therefore converges to $0$, not to $f(x)$ itself.
] <ex:smooth-not-analytic>

#theorem(name: "Power Series Are Taylor Series")[
  Every power series is a Taylor series: if $f(x) = sum_(n=0)^oo a_n (x - x_0)^n$ holds on some neighborhood of $x_0$, then $a_n = f^((n))(x_0) / (n!)$ for all $n$.
] <thm:power-series-are-taylor-series>

#theorem(name: "A Necessary and Sufficient Condition for Taylor Expansion")[
  Let $f(x) in C^oo$ on $U(x_0)$. Then $f(x)$ is Taylor expandable on $U(x_0)$ if and only if, writing
  $
    f(x) = sum_(k=0)^n (f^((k))(x_0)) / (k!) (x - x_0)^k + R_(n)(x),
  $
  one has $lim_(n -> oo) R_(n)(x) = 0$.
] <thm:taylor-expandable-necessary-sufficient>

#theorem(name: "Sufficient Conditions for Taylor Expansion")[
  Let $f(x) in C^oo$ on $U(x_0)$. Each of the following conditions is sufficient for $f(x)$ to be Taylor expandable on $U(x_0)$:
  + there exist $C, R > 0$ such that $abs(f^((k))(x)) <= C dot (k!) / R^k$ for all $k$ and all $x in U(x_0)$;
  + there exist $M > 0$ and $N$ such that $abs(f^((n))(x)) < M$ for all $n > N$ and all $x in U(x_0)$.
] <thm:taylor-expandable-sufficient>

#theorem(name: "Taylor's Formula with Integral (Cauchy) Remainder")[
  Let $f(x)$ have derivatives up to order $n$ at $x_0$. Then there exists a neighborhood of $x_0$ such that for every point $x$ in it,
  $
    f(x) = p_(n)(x) + r_(n)(x),
  $
  where
  $
    p_(n)(x) = f(x_0) + f'(x_0)(x - x_0) + (f''(x_0)) / (2!) (x - x_0)^2 + dots.c + (f^((n))(x_0)) / (n!) (x - x_0)^n
  $
  is the $n$-th Taylor polynomial of $f(x)$, and
  $
    r_(n)(x) = 1 / (n!) integral_(x_0)^x f^((n+1))(t) (x - t)^n dif t
  $
  is the *integral form of the remainder*. Applying the first mean value theorem for integrals,
  $
    r_(n)(x) = 1 / (n!) f^((n+1))(xi) (x - xi)^n (x - x_0),
  $
  where $xi$ lies between $x$ and $x_0$; the resulting expression is called the *Cauchy form of the remainder*.
] <thm:taylor-cauchy-remainder>

=== Common Maclaurin Series // 常用 Maclaurin 级数

$
  e^x = sum_(n=0)^oo x^n / (n!) = 1 + x + x^2 / (2!) + dots.c, quad quad x in (-oo, +oo), \
  ln(1 + x) = sum_(n=1)^oo (-1)^(n-1) x^n / n = x - x^2 / 2 + x^3 / 3 - dots.c, quad quad x in (-1, 1], \
  sin x = sum_(n=0)^oo (-1)^n x^(2n+1) / ((2n+1)!) = x - x^3 / (3!) + x^5 / (5!) - dots.c, quad quad x in (-oo, +oo), \
  cos x = sum_(n=0)^oo (-1)^n x^(2n) / ((2n)!) = x - x^2 / (2!) + x^4 / (4!) - dots.c, quad quad x in (-oo, +oo), \
  1 / (1 - x) = sum_(n=0)^oo x^n = 1 + x + x^2 + dots.c, quad quad x in (-1, 1), \
  (1 + x)^alpha = sum_(n=0)^oo binom(alpha, n) x^n = 1 + alpha x + (alpha (alpha - 1)) / 2 x^2 + dots.c, quad quad cases(x in (-1, 1) quad (alpha <= -1), x in (-1, 1] quad (-1 < alpha < 0), x in [-1, 1] quad (alpha > 0)), \
  arctan x = sum_(n=0)^oo (-1)^n x^(2n+1) / (2n + 1) = x - x^3 / 3 + x^5 / 5 - dots.c, quad quad x in [-1, 1], \
  arcsin x = sum_(n=0)^oo ((2n)!) / (4^n (n!)^2 (2n + 1)) x^(2n+1) = x + 1/6 x^3 + 3/40 x^5 + 5/112 x^7 + 35/1152 x^9 + dots.c, quad quad x in (-1, 1), \
  sec x = sum_(n=0)^oo (-1)^n (E_(2n)) / ((2n)!) x^(2n) = 1 + 1/2 x^2 + 5/24 x^4 + 61/720 x^6 + dots.c, \
  tan x = sum_(n=0)^oo (B_(2n) (-4)^n (1 - 4^n)) / ((2n)!) x^(2n-1) = x + 1/3 x^3 + 2/15 x^5 + dots.c,
$
where $E_(2n)$ denote the Euler numbers and $B_(2n)$ the Bernoulli numbers.

== Smooth Approximation of Functions // 平滑函数的近似

This section uses two approximation modes, matched to the regularity of the target function.

- *Uniform approximation*: $abs(f - g) < epsilon$ at every point of the interval, i.e. convergence in the supremum norm. It requires the target $f$ to be continuous — a uniform limit of continuous functions is continuous — and is the mode of the smooth-approximation theorem and of both Weierstrass approximation theorems below.
- *Integral approximation*: $integral_a^b abs(f - g) dif x < epsilon$, i.e. convergence in the $L^1$ mean. It works for merely Riemann integrable $f$, whose discontinuities rule out uniform approximation by continuous functions; this is the mode of the approximation theorem below and of the examples, one of which uses the one-sided variant $p <= f <= q$ with $integral_a^b (q - p) dif x < epsilon$.

Uniform approximation implies integral approximation on a finite interval, since $integral_a^b abs(f - g) dif x <= (b - a) dot sup_(x in [a, b]) abs(f(x) - g(x))$; the converse fails in general.

We first approximate Riemann integrable functions by continuous functions, and continuous functions by smooth functions, respectively.

=== Riemann Integrable Functions, Continuous Functions and Smooth Functions // Riemann 可积函数、连续函数和平滑函数


#theorem(name: "Approximation of Riemann Integrable Functions by Continuous Functions")[
  Let $f(x) in R[a, b]$. For any $epsilon > 0$, there exists a function $g(x) in C[a, b]$ such that
  $
    integral_a^b abs(f(x) - g(x)) dif x < epsilon.
  $
] <thm:continuous-approximates-integrable>

#proof[
  Let $epsilon > 0$.
  Since $f in R[a, b]$, there exists a partition $a = x_0 < x_1 < dots.c < x_n = b$ such that
  $
    sum_(i=1)^n omega_i Delta x_i < epsilon,
  $
  where $omega_i$ is the oscillation of $f$ on $[x_(i-1), x_i]$.

  Let $g in C[a, b]$ be the polygonal line joining the points $(x_i, f(x_i))$.
  On $[x_(i-1), x_i]$ the value $g(x)$ is a convex combination of $f(x_(i-1))$ and $f(x_i)$, hence
  $
    abs(f(x) - g(x)) <= omega_i, quad quad x in [x_(i-1), x_i],
  $
  and therefore
  $
    integral_a^b abs(f(x) - g(x)) dif x <= sum_(i=1)^n omega_i Delta x_i < epsilon.
  $
]

#definition(name: "Landau Kernels")[
  For $n in bb(N)$, the *Landau kernel* is
  $
    L_(n)(s) = c_(n) (1 - s^2)^n quad quad (abs(s) <= 1), quad quad c_(n)^(-1) = integral_(-1)^1 (1 - s^2)^n dif s.
  $
  For a bounded function $f$ on an interval $I subset bb(R)$, the *Landau averaging operator* is
  $
    A_(n)[f](x) = integral_(x-1)^(x+1) f(u) L_(n)(u - x) dif u,
  $
  defined for every $x$ with $[x - 1, x + 1] subset I$.
] <def:landau-kernels>

#proposition(name: "Properties of Landau Kernels")[
  + Normalization: $L_(n) >= 0$ and $integral_(-1)^1 L_(n)(s) dif s = 1$.
  + Concentration: for every $delta in (0, 1)$,
  $
    integral_(delta <= abs(s) <= 1) L_(n)(s) dif s <= 4 sqrt(n) (1 - delta^2)^n quad -> quad 0 quad (n -> oo).
  $
  + Smoothing: if $f in C(I)$ and $[x - 1, x + 1] subset I$, then $A_(n)[f]$ is $C^n$ in a neighborhood of $x$, and for $k <= n$,
  $
    dif^k/(dif x^k) A_(n)[f](x) = (-1)^k c_(n) integral_(x-1)^(x+1) f(u) (partial^k) / (partial u^k) (1 - (u - x)^2)^n dif u.
  $
] <prop:landau-kernel-properties>

#proof[
  Normalization is the definition of $c_(n)$.
  For the concentration, note first that for $n >= 2$ and $abs(s) <= 1 / sqrt(n)$ one has $(1 - s^2)^n >= (1 - 1/n)^n >= 1/4$ (the sequence $(1 - 1/n)^n$ is increasing for $n >= 2$), hence $c_(n)^(-1) >= 1 / (2 sqrt(n))$ and $c_(n) <= 2 sqrt(n)$; for $n = 1$ one has $c_(1) = 3 / 4 <= 2$ directly.
  Since $(1 - s^2)^n <= (1 - delta^2)^n$ on $delta <= abs(s) <= 1$, the outside mass is at most $2 c_(n) (1 - delta^2)^n <= 4 sqrt(n) (1 - delta^2)^n$.

  For the smoothing, differentiate under the integral sign.
  The boundary terms produced by the Leibniz rule all contain the factor $L_(n)(plus.minus 1) = 0$; for $k <= n$ the boundary terms of the higher derivatives contain $(1 - s^2)^n$ differentiated at most $k$ times, which still vanishes at $s = plus.minus 1$, so the $k$-th derivative is obtained by differentiating the kernel $k$ times, as stated.
]

#theorem(name: "Approximation of Continuous Functions by Smooth Functions")[
  Let $f(x) in C[a, b]$. For every $m in bb(N)$ and $epsilon > 0$, there exists a function $g(x) in C^m [a, b]$ such that
  $
    abs(f(x) - g(x)) < epsilon, quad quad forall x in [a, b].
  $
] <thm:smooth-approximates-continuous>

#proof[
  Affinely map $[a, b]$ to $[0, 1]$, extend $f$ continuously to $[-1, 2]$ (for instance, constantly), and consider the Landau averaging operator of #link(<def:landau-kernels>)[the definition above]:
  $
    g_(n)(x) = A_(n)[f](x) = c_(n) integral_(-1)^1 f(x + s) (1 - s^2)^n dif s, quad quad x in [0, 1].
  $

  *Smoothness.* By the smoothing property of #link(<prop:landau-kernel-properties>)[the proposition above], $g_(n) in C^n$ on $[0, 1]$, since the boundary terms of the Leibniz rule all contain the factor $L_(n)(plus.minus 1) = 0$.
  Hence $g_(n) in C^m$ once $n >= m$.

  *Convergence.* Let $epsilon > 0$ and choose $delta in (0, 1)$ such that $abs(s) < delta$ implies $abs(f(x + s) - f(x)) < epsilon / 2$ for all $x in [0, 1]$.
  By the normalization and the concentration of #link(<prop:landau-kernel-properties>)[the proposition above],
  $
    abs(g_(n)(x) - f(x)) & <= integral_(abs(s) < delta) abs(f(x + s) - f(x)) L_(n)(s) dif s + 2 M integral_(delta <= abs(s) <= 1) L_(n)(s) dif s \
    & <= epsilon / 2 + 8 M sqrt(n) (1 - delta^2)^n,
  $
  where $M = sup_(x in [0, 1]) abs(f(x))$.
  Since $sqrt(n) (1 - delta^2)^n -> 0$, the right-hand side is $< epsilon$ for all $x in [0, 1]$ once $n$ is large enough.

  An affine change of variable carries $g_(n)$ back to $[a, b]$.
]

Once the first approximation theorem below is established, the stronger statement with $C^oo$ follows immediately, since polynomials are $C^oo$.

=== Weierstrass Approximation Theorems // Weierstrass 近似定理

The proof below uses the Bernstein polynomials; their algebraic theory — the basis property, the partition of unity and the moment identities — is developed in the polynomial part of the number theory notebook (*Théorie des Nombres*, *The Bernstein Basis*). Here we only recall the notation and the two identities that the estimate consumes.

For $n in bb(N)$ and $k = 0, 1, dots.c, n$ put
$
  b_(n,k)(x) = binom(n, k) x^k (1 - x)^(n-k),
$
and for a bounded $f$ on $[0, 1]$ let $B_n f(x) = sum_(k=0)^n f(k/n) b_(n,k)(x)$. The basis is a partition of unity and carries the second moment
$
  sum_(k=0)^n b_(n,k)(x) = 1,
  quad quad
  sum_(k=0)^n (k/n - x)^2 b_(n,k)(x) = (x (1 - x))/n <= 1/(4 n).
$
The Landau kernels were introduced in the previous subsection.

#note[
  A third averaging device, the *Fejér kernel*, is needed for the second approximation theorem below.
  It is studied in detail in *Cesàro Summation and Fejér Kernel* of the *Analyse Harmonique* notes; here we only use the Fejér integral identity #link(<ex:fejer-integral>)[proved earlier in this note].
]

On this basis, the Weierstrass approximation theorems are stated as follows:

#theorem(name: "Weierstrass First Approximation Theorem")[
  Let $f(x) in C[a, b]$. For any $epsilon > 0$, there exists a polynomial $P(x)$ such that
  $
    abs(f(x) - P(x)) < epsilon, quad quad forall x in [a, b].
  $
] <thm:weierstrass-first-approximation>

#proof(name: "via Bernstein polynomials")[
  It suffices to prove the statement on $[0, 1]$: the affine change of variable
  $x = a + (b - a) t$ carries a polynomial in $t$ into a polynomial in $x$ with the same uniform error.

  Consider the Bernstein polynomials $B_n f$ recalled above.
  By the moment identities, for every $x in [0, 1]$,
  $
    abs(f(x) - B_n f(x)) & <= sum_(k=0)^n b_(n,k)(x) abs(f(x) - f(k/n)).
  $
  *Estimate.* Let $epsilon > 0$. By uniform continuity there is $delta > 0$ such that $abs(x - y) < delta$ implies $abs(f(x) - f(y)) < epsilon / 2$, and $M = sup_(x in [0, 1]) abs(f(x))$ is finite.
  Splitting the indices according to whether $abs(k/n - x) < delta$ or not,
  $
    abs(f(x) - B_(n) f(x)) & <= epsilon / 2 + 2 M sum_(abs(k/n - x) >= delta) b_(n,k)(x) \
                           & <= epsilon / 2 + (2 M) / delta^2 sum_(k=0)^n (k/n - x)^2 b_(n,k)(x) \
                           & <= epsilon / 2 + M / (2 n delta^2).
  $
  The last term is $< epsilon / 2$ once $n > M / (epsilon delta^2)$, hence $abs(f(x) - B_(n) f(x)) < epsilon$ for all $x in [0, 1]$ and all sufficiently large $n$.
]

#proof(name: "from the second approximation theorem")[
  Assume the #link(<thm:weierstrass-second-approximation>)[second approximation theorem].
  It suffices to prove the statement on $[-1, 1]$.

  Given $f in C[-1, 1]$, set $g(theta) = f(cos theta)$.
  Then $g$ is continuous, $2 pi$-periodic and even.
  By the second theorem, for every $epsilon > 0$ there exists a trigonometric polynomial
  $
    T(theta) = A_0 / 2 + sum_(k=1)^n (A_k cos k theta + B_k sin k theta)
  $
  with $abs(g(theta) - T(theta)) < epsilon$ for all $theta$.

  Replace $T$ by its even part
  $
    S(theta) = (T(theta) + T(-theta)) / 2 = A_0 / 2 + sum_(k=1)^n A_k cos k theta.
  $
  Since $g$ is even, $abs(g(theta) - S(theta)) = abs((g(theta) - T(theta) + g(-theta) - T(-theta)) / 2) < epsilon$.

  Let $T_(k)$ be the Chebyshev polynomials, defined by $T_(0) = 1$, $T_(1)(x) = x$ and $T_(k+1)(x) = 2 x T_(k)(x) - T_(k-1)(x)$.
  The addition formula $cos(k theta + theta) + cos(k theta - theta) = 2 cos theta cos k theta$ shows by induction that $cos k theta = T_(k)(cos theta)$.

  Hence $P(x) = A_0 / 2 + sum_(k=1)^n A_k T_(k)(x)$ is a polynomial, and for every $x in [-1, 1]$, taking $theta in [0, pi]$ with $x = cos theta$,
  $
    abs(f(x) - P(x)) = abs(g(theta) - S(theta)) < epsilon.
  $
  An affine change of variable carries the result to $[a, b]$.
]

#theorem(name: "Weierstrass Second Approximation Theorem")[
  Let $f(x)$ be a continuous function with period $2 pi$. For any $epsilon > 0$, there exists a trigonometric polynomial
  $
    T_(n)(x) = A_0 / 2 + sum_(k=1)^n A_k cos(k x) + B_k sin(k x)
  $
  such that
  $
    T_(n)(x) arrows.rr f(x).
  $
] <thm:weierstrass-second-approximation>

#proof(name: "via the Fejér kernel")[
  Since $f$ is $2 pi$-periodic, we may integrate over $[-pi, pi]$ after any shift.
  For $n in bb(N)$ define the *Fejér kernel*
  $
    F_(n)(t) = 1 / (2 n pi) (sin(n t / 2) / sin(t / 2))^2 quad (t != 0), quad quad F_(n)(0) = n / (2 pi),
  $
  and the *Fejér mean*
  $
    sigma_(n) f(x) = integral_(-pi)^(pi) f(x - t) F_(n)(t) dif t.
  $
  By #link(<ex:fejer-integral>)[the Fejér integral], $F_(n) >= 0$ and
  $
    integral_(-pi)^(pi) F_(n)(t) dif t = 1.
  $

  *The mean is a trigonometric polynomial.* The expansion obtained in #link(<ex:fejer-integral>)[the Fejér integral] gives
  $
    F_(n)(t) = 1 / (2 pi) lr(1 + 2 sum_(j=1)^(n-1) (1 - j/n) cos j t).
  $
  Substituting and shifting the argument $s = x - t$,
  $
    integral_(-pi)^(pi) f(x - t) cos j t dif t = cos j x integral_(-pi)^(pi) f(s) cos j s dif s + sin j x integral_(-pi)^(pi) f(s) sin j s dif s,
  $
  hence
  $
    sigma_(n) f(x) = A_0 / 2 + sum_(j=1)^(n-1) (1 - j/n) (A_j cos j x + B_j sin j x),
  $
  where
  $
    A_j = 1 / pi integral_(-pi)^(pi) f(s) cos j s dif s, quad quad B_j = 1 / pi integral_(-pi)^(pi) f(s) sin j s dif s.
  $

  *Uniform convergence.* Let $epsilon > 0$ and choose $delta in (0, pi)$ such that $abs(s) < delta$ implies $abs(f(x + s) - f(x)) < epsilon / 2$ for all $x$.
  For $delta <= abs(t) <= pi$ one has $sin(t / 2) >= sin(delta / 2)$, hence $F_(n)(t) <= 1 / (2 n pi sin^2(delta / 2))$, and consequently
  $
    abs(sigma_(n) f(x) - f(x))
    & <= integral_(abs(t) < delta) abs(f(x - t) - f(x)) F_(n)(t) dif t + 2 M integral_(delta <= abs(t) <= pi) F_(n)(t) dif t \
    & <= epsilon / 2 + (2 M) / (n sin^2(delta / 2)),
  $
  where $M = sup abs(f)$.
  The right-hand side is $< epsilon$ for all sufficiently large $n$, uniformly in $x$, so $T_(n-1) = sigma_(n) f$ has the required form.
]

#example(name: "Approximation by Step and Continuous Functions")[
  A function $p: [a, b] -> bb(R)$ is called a *step function* on $[a, b]$ if there exists a partition $a = x_0 < x_1 < dots.c < x_n = b$ such that $p$ is constant on each open subinterval $(x_(i-1), x_i)$, $i = 1, 2, dots, n$.
  Let $f(x)$ be Riemann integrable on $[a, b]$. Show that:

  *1.* For every $epsilon > 0$ there exist step functions $p, q$ on $[a, b]$ with $p <= f <= q$ on $[a, b]$ and
  $
    integral_a^b [q(x) - p(x)] dif x < epsilon.
  $
  *2.* For every $epsilon > 0$ there exist $p, q in C[a, b]$ with $p(x) <= f(x) <= q(x)$ ($x in [a, b]$) and
  $
    integral_a^b [q(x) - p(x)] dif x < epsilon.
  $
] <ex:step-continuous-approximation>

#solution(name: "of Item 1")[
  Since $f(x) in R[a, b]$, for every $epsilon > 0$ there exists a partition $P$ with $sum_(i=1)^n omega_i Delta x_i < epsilon$, where $omega_i$ is the oscillation of $f$ on the $i$-th subinterval.
  Take $q(x)$ and $p(x)$ to be the supremum and infimum of $f$ on each subinterval, respectively; then $p <= f <= q$ and the integral inequality holds.
]

#solution(name: "of Item 2")[
  Since $f(x) in R[a, b]$, for every $epsilon > 0$ there exists a partition $P$ ($a = x_0 < x_1 < dots.c < x_n = b$) with $sum_(i=1)^n omega_i Delta x_i < epsilon$, i.e. $overline(S)(P) - underline(S)(P) < epsilon$, and there exists $M > 0$ with $abs(f(x)) <= M$.
  Choose $delta < min_(1 <= i <= n) lr({(Delta x_i) / 2})$ with $4 M delta (n - 1) < epsilon / 2$.

  On each closed subinterval $[x_(i-1) + delta, x_i - delta]$, set $q(x) = M_i$ and $p(x) = m_i$ (the supremum and infimum of $f$ there).
  In the neighborhood $[x_i - delta, x_i + delta]$ of each partition point, let $q(x)$ rise linearly from $M_i$ to $max lr({M_i, M_(i+1)})$ on $[x_i - delta, x_i]$ and fall linearly to $M_(i+1)$ on $[x_i, x_i + delta]$; then $q(x) >= f(x)$ throughout, since $f(x) <= M_i$ on the left part and $f(x) <= M_(i+1)$ on the right part.
  Construct $p(x)$ analogously.
  The continuous functions $q(x)$ and $p(x)$ then satisfy
  $
    integral_a^b q(x) dif x <= overline(S)(P) + epsilon / 2, quad quad integral_a^b p(x) dif x >= underline(S)(P) - epsilon / 2,
  $
  and the conclusion follows.
]

#example(name: "Approximation by Successively Better Classes of Functions")[
  Let $f(x) in R[a, b]$. Show that for every $epsilon > 0$ there exists a function $g$ with
  $
    integral_a^b abs(f(x) - g(x)) dif x < epsilon,
  $
  where $g$ is respectively: *1.* a step function; *2.* a piecewise linear (polygonal) function; *3.* a continuous function; *4.* a continuously differentiable function.
] <ex:successive-approximation>

#solution(name: "of Item 1")[
  Since $f(x) in R[a, b]$, for every $epsilon > 0$ there exists a partition $P$ with $sum_(i=1)^n omega_i Delta x_i < epsilon$.
  Set $g(x) = f(x_i)$ for $x in (x_(i-1), x_i)$; the values at the partition points may be chosen arbitrarily.
]

#solution(name: "of Items 2 and 3")[
  A polygonal function is in particular continuous.
  For every $epsilon > 0$, divide $[a, b]$ into $n$ equal parts, let $x_i = a + (b - a) / n dot i$ ($i = 0, 1, dots, n$), and choose $n$ so large that $sum_(i=1)^n omega_i Delta x_i < epsilon$.
  Let $y = f_(n)(x)$ be the polygonal line joining the points $(x_i, f(x_i))$.
  For any $x in [x_(i-1), x_i]$,
  $
       & abs(f_(n)(x) - f(x)) \
     = & abs((x_i - x) / (x_i - x_(i-1)) [f(x_(i-1)) - f(x)] + (x - x_(i-1)) / (x_i - x_(i-1)) [f(x_i) - f(x)]) \
    <= & (x_i - x) / (x_i - x_(i-1)) omega_i + (x - x_(i-1)) / (x_i - x_(i-1)) omega_i \
     = & omega_i.
  $
  Hence
  $
    integral_a^b abs(f_(n)(x) - f(x)) dif x = sum_(i=1)^n integral_(x_(i-1))^(x_i) abs(f_(n)(x) - f(x)) dif x <= sum_(i=1)^n omega_i Delta x_i < epsilon.
  $
]

#solution(name: "of Item 4")[
  A Riemann integrable function can be approximated by a continuous function, and by #link(<thm:weierstrass-first-approximation>)[the Weierstrass first approximation theorem] a continuous function can be approximated by a polynomial (in particular a continuously differentiable function); combining the two gives the result.
]

// --- Part IV: 多元微积分本体（决策③：ch11–13） ---
#part("Multivariable Calculus") // 多元微积分
// B11: ch11 Limits and Continuity in Euclidean Spaces（欧氏空间上的极限与连续性）
= Limits and Continuity in Euclidean Spaces // 欧氏空间上的极限与连续性

#note(title: "Prerequisites")[
  The point-set notions of $bb(R)^n$ — neighborhoods, interior and boundary points, accumulation and isolated points, closure, open and closed sets, and compact sets — are developed in *Real Numbers* of *Théorie des Ensembles*.
  They are used below without being repeated.
  The only notation we add is the open ball
  $
    U(bold(x)_0, delta) = {bold(x) in bb(R)^n | norm(bold(x) - bold(x)_0) < delta},
  $
  which extends the one-dimensional notation of *Notations*.
  Recall that in $bb(R)^n$ a set is compact if and only if it is closed and bounded (Heine-Borel).
]

== Point Sequences and Limits // 点列与极限

=== Sequences in Euclidean Space // 欧氏空间中的点列

A sequence ${bold(x)_k}$ in $bb(R)^n$ converges to $bold(x)$ if $norm(bold(x)_k - bold(x)) -> 0$; this is the Euclidean case of the limit defined in *Real Numbers*.
Write $bold(x)_k = (x_(1,k), x_(2,k), dots.c, x_(n,k))$ and $bold(x) = (x_1, x_2, dots.c, x_n)$.
Convergence can then be tested one coordinate at a time.

#proposition(name: "Coordinatewise Convergence")[
  A sequence ${bold(x)_k}$ in $bb(R)^n$ converges to $bold(x)$ if and only if $x_(i,k) -> x_i$ for every $i = 1, 2, dots.c, n$.
] <prop:coordinatewise-convergence>

#proof[
  For every $k$ and every $i$,
  $
    abs(x_(i,k) - x_i) <= norm(bold(x)_k - bold(x)) <= sum_(j=1)^n abs(x_(j,k) - x_j).
  $
  If the norm tends to $0$, the left inequality forces $x_(i,k) -> x_i$.
  If all coordinates converge, the right-hand side tends to $0$, and the middle term is squeezed to $0$.
]

#theorem(name: "Bolzano-Weierstrass Theorem in $bb(R)^n$")[
  Every bounded sequence in $bb(R)^n$ has a convergent subsequence.
] <thm:bolzano-weierstrass-euclidean>

#proof[
  We argue by induction on $n$.
  For $n = 1$ the claim is #link(<thm:bolzano-weierstrass>)[the Bolzano-Weierstrass theorem] on the real line.

  Assume the claim holds in $bb(R)^(n-1)$ and let ${bold(x)_k}$ be bounded in $bb(R)^n$.
  The truncated points $(x_(1,k), dots.c, x_(n-1,k))$ form a bounded sequence in $bb(R)^(n-1)$, so passing to a subsequence we may assume that the first $n - 1$ coordinates converge.
  The last coordinates of this subsequence form a bounded sequence of real numbers, so a further subsequence makes them converge.
  For this sub-subsequence all coordinates converge, hence the points converge by #link(<prop:coordinatewise-convergence>)[coordinatewise convergence].
]

#theorem(name: "Cauchy Criterion in $bb(R)^n$")[
  A sequence in $bb(R)^n$ converges if and only if it is a Cauchy sequence.
] <thm:cauchy-criterion-euclidean>

#proof[
  If ${bold(x)_k}$ converges to $bold(x)$, then
  $
    norm(bold(x)_k - bold(x)_l) <= norm(bold(x)_k - bold(x)) + norm(bold(x) - bold(x)_l)
  $
  gives the Cauchy property.

  Conversely, let ${bold(x)_k}$ be Cauchy.
  Since $abs(x_(i,k) - x_(i,l)) <= norm(bold(x)_k - bold(x)_l)$, each coordinate sequence is Cauchy in $bb(R)$ and converges by #link(<thm:cauchy-criterion>)[the Cauchy criterion on the real line].
  Then #link(<prop:coordinatewise-convergence>)[coordinatewise convergence] gives the convergence of ${bold(x)_k}$.
]

#example(name: "Coordinatewise Convergence in the Plane")[
  Show that $bold(x)_k = (1/k, (-1)^k / k)$ converges to $(0, 0)$, while $bold(y)_k = (1/k, (-1)^k)$ does not converge.
]

#solution[
  Both coordinates of $bold(x)_k$ tend to $0$, so #link(<prop:coordinatewise-convergence>)[coordinatewise convergence] applies.
  The second coordinate of $bold(y)_k$ alternates between $1$ and $-1$ and has no limit.
]

=== Limits of Multivariable Functions // 多元函数的极限

#definition(name: "Limit of a Multivariable Function")[
  Let $D subset bb(R)^n$, let $bold(x)_0$ be an accumulation point of $D$, and let $bold(f): D -> bb(R)^m$.
  A point $bold(a) in bb(R)^m$ is called the *limit* of $bold(f)$ at $bold(x)_0$ if for every $epsilon > 0$ there exists $delta > 0$ such that
  $
    bold(x) in D, quad 0 < norm(bold(x) - bold(x)_0) < delta quad => quad norm(bold(f)(bold(x)) - bold(a)) < epsilon.
  $
  In this case we write
  $
    lim_(bold(x) -> bold(x)_0) bold(f)(bold(x)) = bold(a).
  $
] <def:limit-of-multivariable-function>

#proposition(name: "Limit Laws")[
  Let $bold(f), bold(g): D -> bb(R)^m$ have limits $bold(a)$ and $bold(b)$ at the accumulation point $bold(x)_0$ of $D$.
  Then:
  + the limit of $bold(f)$ is unique;
  + $bold(f) + bold(g) -> bold(a) + bold(b)$, and $lambda bold(f) -> lambda bold(a)$ for every $lambda in bb(R)$;
  + if $m = 1$, then $f g -> a b$, and $f / g -> a / b$ provided $b != 0$ and $g$ does not vanish near $bold(x)_0$;
  + if $m = 1$ and $abs(f(bold(x))) <= h(bold(x))$ for $bold(x) in D$ with $h(bold(x)) -> 0$, then $f(bold(x)) -> 0$.
] <prop:limit-of-multivariable-function-properties>

#theorem(name: "Sequential Criterion for Limits")[
  Let $D$, $bold(x)_0$ and $bold(f)$ be as above.
  Then $lim_(bold(x) -> bold(x)_0) bold(f)(bold(x)) = bold(a)$ if and only if $bold(f)(bold(x)_k) -> bold(a)$ for every sequence ${bold(x)_k} subset D backslash {bold(x)_0}$ with $bold(x)_k -> bold(x)_0$.
] <thm:sequential-criterion-multivariable>

#proof[
  Assume the limit is $bold(a)$ and let ${bold(x)_k} subset D backslash {bold(x)_0}$ converge to $bold(x)_0$.
  Given $epsilon > 0$, take $delta > 0$ from the definition of the limit; for all large $k$ the point $bold(x)_k$ satisfies $0 < norm(bold(x)_k - bold(x)_0) < delta$, hence $norm(bold(f)(bold(x)_k) - bold(a)) < epsilon$.

  Conversely, suppose the limit is not $bold(a)$.
  Then some $epsilon > 0$ has the property that for every $k$ there is $bold(x)_k in D$ with $0 < norm(bold(x)_k - bold(x)_0) < 1/k$ and $norm(bold(f)(bold(x)_k) - bold(a)) >= epsilon$.
  The sequence ${bold(x)_k}$ converges to $bold(x)_0$ but $bold(f)(bold(x)_k)$ does not converge to $bold(a)$, a contradiction.
]

#example(name: "A Limit That Exists")[
  Show that
  $
    lim_((x, y) -> (0, 0)) (x^2 y) / (x^2 + y^2) = 0.
  $
]

#solution[
  For $(x, y) != (0, 0)$,
  $
    abs((x^2 y) / (x^2 + y^2)) = (x^2) / (x^2 + y^2) abs(y) <= abs(y),
  $
  so the conclusion follows from the squeeze item of #link(<prop:limit-of-multivariable-function-properties>)[the limit laws].
]

#example(name: "A Limit That Fails")[
  Show that $(x y) / (x^2 + y^2)$ has no limit at the origin.
] <ex:limit-fails-multivariable>

#solution[
  Along the line $y = k x$ with $x -> 0$,
  $
    (x y) / (x^2 + y^2) = k / (1 + k^2),
  $
  which depends on $k$.
  By #link(<thm:sequential-criterion-multivariable>)[the sequential criterion], different limits along different sequences rule out the existence of the multiple limit.
]

=== Iterated Limits // 累次极限

#definition(name: "Iterated Limits")[
  Let $f$ be defined on a deleted neighborhood of $(x_0, y_0)$ in $bb(R)^2$.
  If for every $y$ near $y_0$ the limit $phi(y) = lim_(x -> x_0) f(x, y)$ exists, and if $phi(y) -> A$ as $y -> y_0$, then $A$ is called the *iterated limit*
  $
    lim_(y -> y_0) lim_(x -> x_0) f(x, y) = A.
  $
  The iterated limit with the two limits interchanged is defined analogously.
] <def:iterated-limits>

#theorem(name: "Multiple Limit Implies Iterated Limit")[
  Suppose $f$ is defined on a deleted neighborhood of $(x_0, y_0)$ and $lim_((x, y) -> (x_0, y_0)) f(x, y) = A$.
  If $phi(y) = lim_(x -> x_0) f(x, y)$ exists for every $y$ in some deleted neighborhood of $y_0$, then $lim_(y -> y_0) phi(y) = A$.
] <thm:double-limit-implies-iterated>

#proof[
  Let $epsilon > 0$ and take $delta > 0$ with $abs(f(x, y) - A) < epsilon$ whenever $0 < norm((x, y) - (x_0, y_0)) < delta$.
  Fix $y$ with $0 < abs(y - y_0) < delta/2$.
  For every $x$ with $0 < abs(x - x_0) < delta/2$ the point $(x, y)$ lies in the punctured ball of radius $delta$, so $abs(f(x, y) - A) < epsilon$.
  Letting $x -> x_0$ gives $abs(phi(y) - A) <= epsilon$ for all such $y$, which is the claim.
]

#caution(title: "Iterated limits do not imply a multiple limit")[
  For
  $
    f(x, y) = (x y) / (x^2 + y^2) quad ((x, y) != (0, 0)), quad quad f(0, 0) = 0,
  $
  both iterated limits at the origin are $0$, while the multiple limit does not exist by #link(<ex:limit-fails-multivariable>)[the example above].
]

#example(name: "Iterated Limits May Differ")[
  Show that the two iterated limits of $f(x, y) = (x^2 - y^2) / (x^2 + y^2)$ at the origin are different.
]

#solution[
  For fixed $y != 0$, $lim_(x -> 0) f(x, y) = -1$, hence $lim_(y -> 0) lim_(x -> 0) f(x, y) = -1$.
  For fixed $x != 0$, $lim_(y -> 0) f(x, y) = 1$, hence the other iterated limit equals $1$.
]

== Continuous Mappings // 连续映射

#definition(name: "Continuity of a Mapping")[
  Let $D subset bb(R)^n$, $bold(x)_0 in D$ and $bold(f): D -> bb(R)^m$.
  The mapping $bold(f)$ is *continuous at* $bold(x)_0$ if for every $epsilon > 0$ there exists $delta > 0$ such that
  $
    bold(x) in D, quad norm(bold(x) - bold(x)_0) < delta quad => quad norm(bold(f)(bold(x)) - bold(f)(bold(x)_0)) < epsilon.
  $
  It is *continuous on* $D$ if it is continuous at every point of $D$.
] <def:continuity-of-mapping>

#definition(name: "Relative Openness")[
  Let $D subset bb(R)^n$.
  A set $A subset D$ is *open in* $D$ if $A = D inter U$ for some open set $U subset bb(R)^n$, and *closed in* $D$ if $D backslash A$ is open in $D$.
] <def:relative-openness>

#definition(name: "Uniform Continuity of a Mapping")[
  A mapping $bold(f): D -> bb(R)^m$ is *uniformly continuous* on $D$ if for every $epsilon > 0$ there exists $delta > 0$ such that
  $
    bold(x), bold(y) in D, quad norm(bold(x) - bold(y)) < delta quad => quad norm(bold(f)(bold(x)) - bold(f)(bold(y))) < epsilon.
  $
] <def:uniform-continuity-multivariable>

#theorem(name: "Continuity and Open Preimages")[
  Let $D subset bb(R)^n$ and $bold(f): D -> bb(R)^m$.
  Then $bold(f)$ is continuous on $D$ if and only if $bold(f)^(-1)(G)$ is open in $D$ for every open set $G subset bb(R)^m$.
] <thm:continuity-open-preimage>

#proof[
  Assume first that $bold(f)$ is continuous and let $G$ be open.
  Every $bold(x) in bold(f)^(-1)(G)$ has $bold(f)(bold(x)) in G$, so there is $eta_(bold(x)) > 0$ with
  $
    bold(f)(U(bold(x), eta_(bold(x))) inter D) subset G.
  $
  The set
  $
    U = union.big_(bold(x) in bold(f)^(-1)(G)) U(bold(x), eta_(bold(x)))
  $
  is open and satisfies $D inter U = bold(f)^(-1)(G)$, so the preimage is open in $D$.

  Conversely, assume that preimages of open sets are open in $D$, and let $bold(x)_0 in D$ and $epsilon > 0$.
  The ball $G = U(bold(f)(bold(x)_0), epsilon)$ is open, so $bold(f)^(-1)(G) = D inter U$ for some open $U$.
  Since $bold(x)_0 in U$, some $delta > 0$ satisfies $U(bold(x)_0, delta) subset U$; then $bold(x) in D$ with $norm(bold(x) - bold(x)_0) < delta$ gives $bold(f)(bold(x)) in G$.
]

#theorem(name: "Sequential Criterion for Continuity")[
  A mapping $bold(f): D -> bb(R)^m$ is continuous at $bold(x)_0 in D$ if and only if $bold(f)(bold(x)_k) -> bold(f)(bold(x)_0)$ for every sequence ${bold(x)_k} subset D$ with $bold(x)_k -> bold(x)_0$.
] <thm:continuity-sequential-criterion>

#proof[
  If $bold(x)_0$ is isolated in $D$, every sequence in $D$ converging to it is eventually equal to it and the condition holds.

  Otherwise $bold(x)_0$ is an accumulation point of $D$, and the statement is #link(<thm:sequential-criterion-multivariable>)[the sequential criterion for limits] applied with $bold(a) = bold(f)(bold(x)_0)$.
  Sequences that meet $bold(x)_0$ are handled by deleting those terms, which does not affect the convergence of the remaining subsequence.
]

#theorem(name: "Componentwise Continuity")[
  A mapping $bold(f) = (f_1, f_2, dots.c, f_m): D -> bb(R)^m$ is continuous at $bold(x)_0$ if and only if every component $f_i$ is continuous at $bold(x)_0$.
] <thm:componentwise-continuity>

#proof[
  For every $bold(x) in D$,
  $
    max_(1 <= i <= m) abs(f_(i)(bold(x)) - f_(i)(bold(x)_0)) <= norm(bold(f)(bold(x)) - bold(f)(bold(x)_0)) <= sum_(i=1)^m abs(f_(i)(bold(x)) - f_(i)(bold(x)_0)).
  $
  The left inequality turns continuity of $bold(f)$ into continuity of every component; the right one turns continuity of the components into continuity of $bold(f)$.
]

#proposition(name: "Operations on Continuous Mappings")[
  Let $bold(f), bold(g): D -> bb(R)^m$ be continuous at $bold(x)_0 in D$.
  Then $bold(f) + bold(g)$ and $lambda bold(f)$ are continuous at $bold(x)_0$.
  If $m = 1$, then $f g$ is continuous at $bold(x)_0$, and $f / g$ is continuous there provided $g(bold(x)_0) != 0$.
  If $bold(g): D -> bb(R)^k$ is continuous at $bold(x)_0$ and $bold(f): bold(g)(D) -> bb(R)^m$ is continuous at $bold(g)(bold(x)_0)$, then $bold(f) compose bold(g)$ is continuous at $bold(x)_0$.
] <prop:continuity-mapping-operations>

#example(name: "Continuous Elementary Functions in $bb(R)^n$")[
  Show that polynomials in $x_1, dots.c, x_n$ are continuous on $bb(R)^n$, that rational functions are continuous where the denominator does not vanish, and that $bold(x) mapsto norm(bold(x))$ is continuous.
]

#solution[
  Constants and the coordinate functions $bold(x) mapsto x_i$ are continuous, and #link(<prop:continuity-mapping-operations>)[the operations above] preserve continuity under sums, products and quotients, which gives the first two claims.
  For the norm, the reverse triangle inequality gives
  $
    abs(norm(bold(x)) - norm(bold(y))) <= norm(bold(x) - bold(y)),
  $
  so the norm is even Lipschitz.
]

#caution(title: "Separate continuity is not continuity")[
  Define $f: bb(R)^2 -> bb(R)$ by
  $
    f(x, y) = (x y) / (x^2 + y^2) quad ((x, y) != (0, 0)), quad quad f(0, 0) = 0.
  $
  For each fixed $y$ the function $x mapsto f(x, y)$ is continuous at $x = 0$, and for each fixed $x$ the function $y mapsto f(x, y)$ is continuous at $y = 0$.
  Yet $f$ is not continuous at the origin by #link(<ex:limit-fails-multivariable>)[the example above].
]

=== Continuous Mappings on Compact Sets // 紧集上的连续映射

// B11 P0-1 补全：原 tex 中的空壳标题 "Continuous Mappings on Compact Sets" 在此重建。

#theorem(name: "Continuous Image of a Compact Set")[
  Let $K subset bb(R)^n$ be compact and $bold(f): K -> bb(R)^m$ continuous.
  Then $bold(f)(K)$ is compact.
] <thm:continuous-image-compact>

#proof[
  Let ${G_alpha}$ be an open cover of $bold(f)(K)$ in $bb(R)^m$.
  By #link(<thm:continuity-open-preimage>)[the open-preimage criterion], each $bold(f)^(-1)(G_alpha)$ equals $K inter U_alpha$ for some open set $U_alpha subset bb(R)^n$.
  Every $bold(x) in K$ satisfies $bold(f)(bold(x)) in G_alpha$ for some $alpha$, hence $bold(x) in U_alpha$; so ${U_alpha}$ is an open cover of $K$.
  Compactness gives finitely many indices $alpha_1, dots.c, alpha_N$ with $K subset U_(alpha_1) union dots.c union U_(alpha_N)$.
  For $bold(x) in K$, the point $bold(x)$ lies in some $U_(alpha_i)$, hence in $K inter U_(alpha_i) = bold(f)^(-1)(G_(alpha_i))$, so $bold(f)(bold(x)) in G_(alpha_i)$.
  Thus $bold(f)(K) subset G_(alpha_1) union dots.c union G_(alpha_N)$.
]

#theorem(name: "Extreme Value Theorem in $bb(R)^n$")[
  Let $K subset bb(R)^n$ be nonempty and compact, and let $f: K -> bb(R)$ be continuous.
  Then $f$ is bounded on $K$ and attains its maximum and minimum.
] <thm:extreme-value-multivariable>

#proof[
  By #link(<thm:continuous-image-compact>)[the previous theorem] $f(K)$ is a compact subset of $bb(R)$, hence closed and bounded.
  A nonempty closed bounded subset of $bb(R)$ contains its supremum and infimum, so there are points $bold(x)_max, bold(x)_min in K$ with
  $
    f(bold(x)_max) = sup_(bold(x) in K) f(bold(x)), quad quad f(bold(x)_min) = inf_(bold(x) in K) f(bold(x)).
  $
]

#theorem(name: "Heine-Cantor Theorem in $bb(R)^n$")[
  Let $K subset bb(R)^n$ be compact and $bold(f): K -> bb(R)^m$ continuous.
  Then $bold(f)$ is uniformly continuous on $K$.
] <thm:heine-cantor-multivariable>

#proof[
  Suppose not.
  Then there is $epsilon > 0$ such that for every $k in bb(N)$ there exist $bold(x)_k, bold(y)_k in K$ with
  $
    norm(bold(x)_k - bold(y)_k) < 1/k, quad quad norm(bold(f)(bold(x)_k) - bold(f)(bold(y)_k)) >= epsilon.
  $
  Since $K$ is bounded, #link(<thm:bolzano-weierstrass-euclidean>)[Bolzano-Weierstrass] yields a subsequence $bold(x)_(k_j) -> bold(x)$; as $K$ is closed, $bold(x) in K$.
  Then $bold(y)_(k_j) -> bold(x)$ as well, and continuity at $bold(x)$ makes both $bold(f)(bold(x)_(k_j))$ and $bold(f)(bold(y)_(k_j))$ tend to $bold(f)(bold(x))$, contradicting the lower bound $epsilon$.
]

#corollary(name: "Continuous Inverse on a Compact Set")[
  Let $K subset bb(R)^n$ be compact and $bold(f): K -> bb(R)^m$ continuous and injective.
  Then $bold(f)^(-1): bold(f)(K) -> K$ is continuous.
] <cor:inverse-continuous-compact>

#proof[
  Let $bold(y)_k = bold(f)(bold(x)_k)$ converge to $bold(y) = bold(f)(bold(x))$ in $bold(f)(K)$.
  If $bold(x)_k$ did not converge to $bold(x)$, some $epsilon > 0$ and a subsequence would satisfy $norm(bold(x)_(k_j) - bold(x)) >= epsilon$.
  By #link(<thm:bolzano-weierstrass-euclidean>)[Bolzano-Weierstrass] a further subsequence would converge to some $bold(z) in K$ with $norm(bold(z) - bold(x)) >= epsilon$.
  Continuity would give $bold(f)(bold(z)) = bold(y) = bold(f)(bold(x))$, contradicting injectivity.
  Hence $bold(x)_k -> bold(x)$, and $bold(f)^(-1)$ is continuous by #link(<thm:continuity-sequential-criterion>)[the sequential criterion].
]

#example(name: "Distance to a Compact Set")[
  Let $K subset bb(R)^n$ be nonempty and compact and let $bold(a) in bb(R)^n$.
  Show that there exists $bold(x)^* in K$ such that
  $
    norm(bold(a) - bold(x)^*) = "dist"(bold(a), K) colon.eq inf_(bold(x) in K) norm(bold(a) - bold(x)).
  $
] <ex:distance-attained-to-compact>

#solution[
  The function $bold(x) mapsto norm(bold(a) - bold(x))$ is continuous on $K$, being the composition of the norm with the continuous map $bold(x) mapsto bold(a) - bold(x)$.
  By #link(<thm:extreme-value-multivariable>)[the extreme value theorem] it attains its minimum on the compact set $K$.
]

#note[
  For $n = 1$ these results reduce to #link(<thm:boundedness-closed>)[boundedness on a closed interval], #link(<thm:extreme-value>)[the extreme value theorem] and #link(<thm:cantor-theorem>)[Heine-Cantor theorem].
  No separate Heine-Borel theorem for $bb(R)^n$ is needed: compactness enters through the open-cover definition, and closedness of compact sets is used only in the last two proofs.
]

=== Continuous Mappings on Connected Sets // 连通集上的连续映射

#definition(name: "Connected Set")[
  A set $S subset bb(R)^n$ is *connected* if it is not the union of two nonempty disjoint sets that are open in $S$.
  Equivalently, $S$ is not the union of two nonempty disjoint sets that are closed in $S$.
] <def:connected-set>

#definition(name: "Path-Connected Set")[
  A *path* in $S subset bb(R)^n$ is a continuous mapping $gamma: [0, 1] -> bb(R)^n$ whose range lies in $S$; the points $gamma(0)$ and $gamma(1)$ are its starting and ending points.
  The set $S$ is *path-connected* if any two of its points are the starting and ending points of a path in $S$, and *polygonally connected* if such a path can always be chosen to be a polygonal line.
] <def:path-connected-set>

#definition(name: "Region")[
  A connected open set is called an *(open) region*; its closure is called a *closed region*.
] <def:region>

#lemma(name: "Connected Subsets of the Real Line")[
  A subset of $bb(R)$ is connected if and only if it is an interval.
] <lem:connected-subsets-of-real-line>

#proof[
  Assume $I$ is an interval and $I = A union B$ with $A, B$ nonempty, disjoint and open in $I$.
  Take $a in A$ and $b in B$ with $a < b$, and set $c = sup(A inter [a, b])$.
  Since $A$ is closed in $I$, one has $c in A$, and $c != b$, so $c < b$.
  Since $A$ is open in $I$, some $delta > 0$ satisfies $I inter (c - delta, c + delta) subset A$, which gives points of $A inter [a, b]$ larger than $c$, contradicting the definition of $c$.
  Hence $I$ is connected.

  Conversely, if $S$ is not an interval, there are $a < b < c$ with $a, c in S$ and $b in.not S$.
  Then $S inter (-oo, b)$ and $S inter (b, oo)$ are nonempty, disjoint and open in $S$, so $S$ is not connected.
]

#lemma(name: "Closure of a Connected Set")[
  If $S subset bb(R)^n$ is connected, then $overline(S)$ is connected.
] <lem:closure-connected>

#proof[
  Suppose $overline(S) = A union B$ with $A, B$ nonempty, disjoint and open in $overline(S)$; then both are also closed in $overline(S)$.
  If $S inter A$ and $S inter B$ were both nonempty, they would separate $S$, which is impossible.
  Hence $S subset A$ or $S subset B$; in the first case $overline(S) subset A$ because $A$ is closed in $overline(S)$ and $S$ is dense, so $B$ is empty, a contradiction.
]

#theorem(name: "Path-Connected Sets are Connected")[
  Every path-connected subset of $bb(R)^n$ is connected.
] <thm:path-connected-implies-connected>

#proof[
  Suppose $S$ is path-connected and $S = A union B$ with $A, B$ nonempty, disjoint and open in $S$.
  Choose $bold(x) in A$ and $bold(y) in B$, together with a path $gamma: [0, 1] -> bb(R)^n$ in $S$ from $bold(x)$ to $bold(y)$.
  Then $gamma^(-1)(A)$ and $gamma^(-1)(B)$ are nonempty, disjoint and open in $[0, 1]$, and their union is $[0, 1]$, contradicting #link(<lem:connected-subsets-of-real-line>)[the connectedness of an interval].
]

#theorem(name: "Open Connected Sets are Polygonally Connected")[
  Let $D subset bb(R)^n$ be open and connected.
  Then any two points of $D$ can be joined by a polygonal line in $D$.
] <thm:open-connected-path-connected>

#proof[
  Fix $bold(x)_0 in D$ and let $A$ be the set of points of $D$ that can be joined to $bold(x)_0$ by a polygonal line in $D$.
  The set $A$ is nonempty, and $A$ and $D backslash A$ are both open in $D$.

  If $bold(x) in A$, choose $r > 0$ with $U(bold(x), r) subset D$; every $bold(y) in U(bold(x), r)$ is joined to $bold(x)$ by the segment $[bold(x), bold(y)] subset U(bold(x), r) subset D$, hence lies in $A$.

  If $bold(x) in D backslash A$, choose $r > 0$ with $U(bold(x), r) subset D$; if some $bold(y) in A$ lay in $U(bold(x), r)$, then $bold(x)$ would be reachable from $bold(x)_0$ through $bold(y)$, a contradiction, so $U(bold(x), r) subset D backslash A$.

  Since $D$ is connected and $A$ is nonempty, the complement $D backslash A$ must be empty.
]

#theorem(name: "Continuous Image of a Connected Set")[
  Let $S subset bb(R)^n$ be connected and $bold(f): S -> bb(R)^m$ continuous.
  Then $bold(f)(S)$ is connected.
] <thm:continuous-image-connected>

#proof[
  Suppose $bold(f)(S) = A union B$ with $A, B$ nonempty, disjoint and open in $bold(f)(S)$.
  Then $bold(f)^(-1)(A)$ and $bold(f)^(-1)(B)$ are nonempty, disjoint and open in $S$ by #link(<thm:continuity-open-preimage>)[the open-preimage criterion], and their union is $S$, contradicting connectedness.
]

#corollary(name: "Intermediate Value Theorem")[
  Let $S subset bb(R)^n$ be connected and $f: S -> bb(R)$ continuous.
  If $bold(a), bold(b) in S$ and $f(bold(a)) < c < f(bold(b))$, then $f(bold(x)) = c$ for some $bold(x) in S$.
] <cor:intermediate-value-multivariable>

#proof[
  By #link(<thm:continuous-image-connected>)[the previous theorem] $f(S)$ is a connected subset of $bb(R)$, hence an interval by #link(<lem:connected-subsets-of-real-line>)[the lemma above].
  It contains $f(bold(a))$ and $f(bold(b))$, so it contains every intermediate value $c$.
]

#corollary(name: "Continuous Image of a Path-Connected Set")[
  The continuous image of a path-connected set is path-connected.
] <cor:image-path-connected>

#proof[
  If $gamma: [0, 1] -> S$ is a path and $bold(f): S -> bb(R)^m$ is continuous, then $bold(f) compose gamma$ is a path in $bold(f)(S)$.
]

#caution(title: "Connected does not imply path-connected")[
  Let
  $
    S = {(x, sin(1/x)) | 0 < x <= 1} union ({0} times [-1, 1]).
  $
  The graph is path-connected, hence connected, and its closure is $S$, so $S$ is connected by #link(<lem:closure-connected>)[the closure lemma].
  It is not path-connected (@fig:topologist-sine-curve): a path from a point of the vertical segment to a point of the graph would have to pass through graph points with arbitrarily small $x$, where $sin(1/x)$ oscillates between $-1$ and $1$, and uniform continuity of the path on $[0, 1]$ rules this out.
]

#figure(
  image("img/topologist-sine-curve.svg", width: 76%),
  caption: [The topologist's sine curve. (a) The graph together with the vertical segment. (b) A path leaving the vertical segment would have to cross graph points with arbitrarily small $x$.],
) <fig:topologist-sine-curve>

// B12: ch12 Multi-variable Differential Calculus（多元微分学）
= Multi-variable Differential Calculus // 多元微分学

== Directional Derivatives and Total Differential // 方向导数与全微分

=== Directional Derivative // 方向导数

#definition(name: "Directional Derivative")[
  Let $U subset.eq bb(R)^n$ be an open set, $f: U -> bb(R)^1$, $bold(e)$ be a unit vector in $bb(R)^n$, and $bold(x)^0 in U$. Define
  $
    u(t) = f(bold(x)^0 + t bold(e)).
  $
  If the derivative of $u$ at $t = 0$
  $
    u'(0) = lim_(t -> 0) frac(u(t) - u(0), t) = lim_(t -> 0) frac(f(bold(x)^0 + t bold(e)) - f(bold(x)^0), t)
  $
  exists and is finite, it is called the *directional derivative* of $f$ at $bold(x)^0$ in the direction $bold(e)$, denoted by $(partial f)/(partial bold(e))(bold(x)^0)$. It is the rate of change of $f$ at $bold(x)^0$ in the direction $bold(e)$.
] <def:directional-derivative>

Consider the following set of unit coordinate vectors: $bold(e)_1, bold(e)_2, dots, bold(e)_n$. Let $bold(e)_i = (0, 0, dots, 0, 1, 0, dots, 0)$ denote the standard orthonormal basis in $bb(R)^n$, where the 1 appears in the $i$-th position. That is,
$
  chevron.l bold(e)_i, bold(e)_j chevron.r = & delta_(i j) = cases(1 quad & i = j, 0 quad & i != j).
$
For a function $f$, the directional derivative of $f$ at the point $bold(x)^0$ in the direction of $bold(e)_i$ is called the $i$-th first-order *partial derivative* of $f$ at $bold(x)^0$, denoted by
$
  frac(partial f, partial x_i)(bold(x)^0) quad "or" quad D_i f(bold(x)^0) quad "or" quad f_(x_i)(bold(x)^0) quad (i = 1, 2, dots, n).
$
$D_i = (partial)/(partial x_i)$ is called the $i$-th partial differential operator ($i = 1, 2, dots, n$).

// 注：tex 原文求和式为笔误（e_i = sum_(i=0)^n e_i cos alpha_i），已修正为 e = sum_(i=1)^n e_i cos alpha_i。
Let $bold(e) = sum_(i=1)^n bold(e)_i cos alpha_i$ be a unit vector, where $sum_(i=1)^n cos^2 alpha_i = 1$. If $(partial f)/(partial x_i)$ is continuous at $bold(x)^0$, then the directional derivative of $f$ at $bold(x)^0$ along the direction $bold(e)$ is given by:
$
  frac(partial f, partial bold(e))(bold(x)^0) = sum_(i=1)^n frac(partial f, partial x_i)(bold(x)^0) cos alpha_i = nabla f(bold(x)^0) dot bold(e).
$
This is the formula for *expressing a directional derivative using partial derivatives*. The symbol $nabla$ is called "nabla" which will be introduced as follows.

#note[
  Let $bold(e)$ be a direction. Then $norm(-bold(e)) = norm(bold(e)) = 1$, which implies that $-bold(e)$ is also a direction. At this point, we have
  $
    frac(partial f, partial (-bold(e)))(bold(x)^0) = - frac(partial f, partial bold(e))(bold(x)^0).
  $
]

#definition(name: "Jacobian Matrix (Gradient)")[
  Let
  $
    J f(bold(x)) = mat(D_1 f(bold(x)), D_2 f(bold(x)), dots, D_n f(bold(x))),
  $
  which is called the *Jacobian matrix* of the function $f$ at the point $bold(x)$ (a $1 times n$ matrix), whose counterpart is the first-order derivative of a single-variable function.

  Henceforth, we represent the point $bold(x)$ in $bb(R)^n$ and its increments $bold(h)$ as column vectors. In this way, the differential of the function can be expressed using matrix multiplication as follows:
  $
    dif f(bold(x)^0)(Delta bold(x)) = J f(bold(x)^0) Delta bold(x).
  $
  The Jacobian matrix of the function $f$ is also frequently denoted as $"grad" f$ (or $nabla f$), that is,
  $
    nabla f(bold(x)) = "grad" f(bold(x)) = J f(bold(x)),
  $
  which is called the *gradient* of the scalar function $f$.
] <def:jacobian-matrix>

=== Total Differential // 全微分

#definition(name: "Total Differential")[
  Let $U subset.eq bb(R)^n$ be an open set, $f: U -> bb(R)^1$, $bold(x)^0 in U$, and $Delta bold(x) = mat(Delta x_1, Delta x_2, dots, Delta x_n)^"T" in bb(R)^n$. If
  $
    f(bold(x)^0 + Delta bold(x)) - f(bold(x)^0) = bold(A) Delta bold(x) + o(norm(Delta bold(x))) quad (norm(Delta bold(x)) -> 0),
  $
  where $bold(A) = mat(A_1, A_2, dots, A_n)$ are constants independent of $Delta bold(x)$, then the function $f$ is said to be *differentiable* at the point $bold(x)^0$, and the linear main part $bold(A) Delta bold(x) = sum_(i=1)^n A_i Delta x_i$ is called the *total differential* of $f$ at $bold(x)^0$, denoted as
  $
    dif f(bold(x)^0)(Delta bold(x)) = bold(A) Delta bold(x).
  $
  If $f$ is differentiable at every point in the open set $U$, then $f$ is called a differentiable function on $U$.
] <def:total-differential>

#theorem(name: "Necessary and Sufficient Conditions for Differentiability")[
  + *Necessary condition.* If an $n$-variable function $f$ is differentiable at the point $bold(x)^0$, then $f$ is continuous at $bold(x)^0$ and possesses first-order partial derivatives $(partial f)/(partial x_i)(bold(x)^0)$ at $bold(x)^0$ for $i = 1, 2, dots, n$, and
    $
      bold(A) = (A_1, A_2, dots, A_n) = J f(bold(x)^0) = (D_1 f(bold(x)^0), D_2 f(bold(x)^0), dots, D_n f(bold(x)^0)).
    $
    However, the converse is not true.
  + *Sufficient condition.* Let $U subset.eq bb(R)^n$ be an open set, and let $f: U -> bb(R)^1$ be an $n$-variable function. If $J f = (D_1 f, D_2 f, dots, D_n f)$ is continuous at $bold(x)^0$ (i.e. $(partial f)/(partial x_i)$ is continuous at $bold(x)^0$ for $i = 1, 2, dots, n$), then $f$ is differentiable at $bold(x)^0$. However, the converse is not necessarily true.
] <thm:conditions-of-differentiability>

// 注：tex 中两处 footnote（模板不支持脚注）转为下述 note 与正文。
#note(title: "The total differential formula")[
  The formula $dif f(bold(x)^0)(Delta bold(x)) = sum_(i=1)^n (partial f)/(partial x_i)(bold(x)^0) Delta x_i$ is referred to as the *total differential formula*, and the more common form is
  $
    dif f(x_0, y_0) = frac(partial f, partial x)(x_0, y_0) dif x + frac(partial f, partial y)(x_0, y_0) dif y.
  $
]

#note[
  The continuity of the derivative function at $bold(x)^0$ implies that the original function $f$ is differentiable in some neighborhood of $bold(x)^0$. In fact, the sufficient condition can be relaxed to require that one partial derivative exists at the point, while the remaining $n - 1$ partial derivative functions are continuous at that point.
]

#proof(name: "of the sufficient condition (relaxed version)")[
  Take the function of three variables as an example. Assume the 3-ary function $f: bb(R)^3 -> bb(R)$ meets:
  + There exists $f_(z)(x_0, y_0, z_0)$.
  + The partial derivative functions $f_(x)(x, y, z)$ and $f_(y)(x, y, z)$ are continuous at $(x_0, y_0, z_0)$, i.e. there are partial derivatives in some neighborhood of $(x_0, y_0, z_0)$.

  Consider the total increment of $f$ at the point $(x_0, y_0, z_0)$:
  $
    Delta f & = underbrace(f(x_0 + Delta x, y_0 + Delta y, z_0 + Delta z) - f(x_0, y_0 + Delta y, z_0 + Delta z), I_1) \
            & quad + underbrace(f(x_0, y_0 + Delta y, z_0 + Delta z) - f(x_0, y_0, z_0 + Delta z), I_2) \
            & quad + underbrace(f(x_0, y_0, z_0 + Delta z) - f(x_0, y_0, z_0), I_3).
  $

  For $I_1, I_2$, by #link(<thm:lagrange-mvt>)[Lagrange's mean value theorem] of unary functions, there exist $theta_1, theta_2 in (0, 1)$ such that
  $
    I_1 = f_(x)(x_0 + theta_1 Delta x, y_0 + Delta y, z_0 + Delta z) Delta x, \
    I_2 = f_(y)(x_0, y_0 + theta_2 Delta y, z_0 + Delta z) Delta y.
  $
  Then, by the continuity of their partial derivatives at $(x_0, y_0, z_0)$, we have
  $
    lim_(Delta x, Delta y, Delta z -> 0) I_1 = f_(x)(x_0, y_0, z_0) Delta x, quad
    lim_(Delta x, Delta y, Delta z -> 0) I_2 = f_(y)(x_0, y_0, z_0) Delta y.
  $
  They can be expressed in terms of infinitesimals ($rho = sqrt(Delta x^2 + Delta y^2 + Delta z^2)$):
  $
    I_1 = f_(x)(x_0, y_0, z_0) Delta x + alpha_1 Delta x, quad alpha_1 -> 0 (rho -> 0), \
    I_2 = f_(y)(x_0, y_0, z_0) Delta y + alpha_2 Delta y, quad alpha_2 -> 0 (rho -> 0).
  $
  For $I_3$, by the definition of the partial derivative $f_(z)(x, y, z)$ at $(x_0, y_0, z_0)$, we have
  $
    I_3 = f_(z)(x_0, y_0, z_0) Delta z + alpha_3 Delta z, quad alpha_3 -> 0 (rho -> 0).
  $
  Accordingly,
  $
    Delta f &= (f_(x)(x_0, y_0, z_0) Delta x + alpha_1 Delta x) + (f_(y)(x_0, y_0, z_0) Delta y + alpha_2 Delta y) + (f_(z)(x_0, y_0, z_0) Delta z + alpha_3 Delta z) \
    &= f_(x)(x_0, y_0, z_0) Delta x + f_(y)(x_0, y_0, z_0) Delta y + f_(z)(x_0, y_0, z_0) Delta z + (alpha_1 Delta x + alpha_2 Delta y + alpha_3 Delta z).
  $
  Apparently,
  $
    lim_(rho -> 0) frac(alpha_1 Delta x + alpha_2 Delta y + alpha_3 Delta z, rho) = 0,
  $
  i.e. $alpha_1 Delta x + alpha_2 Delta y + alpha_3 Delta z = o(rho)$. Therefore, $f(x, y, z)$ is differentiable at $(x_0, y_0, z_0)$, which completes the proof.
]

#note(title: "At some point")[
  + The existence of partial derivatives at a point does not necessarily imply their continuity at that point. A classic counterexample is
    $
      f(x, y) = cases(frac(x y, x^2 + y^2) quad & (x, y) != (0, 0), 0 quad & (x, y) = (0, 0)).
    $
    Here, $f_(x)(0, 0) = 0$ and $f_(y)(0, 0) = 0$, but $f_(x)(x, y)$ and $f_(y)(x, y)$ are not continuous at $(0, 0)$.
  + *Partial derivatives bounded $=>$ continuous.* If the partial derivatives exist and are bounded in a neighborhood of a point, then they are continuous at that point.
  + Even if all directional derivatives exist at a point and the function is continuous at that point, it does not necessarily imply that the function is differentiable at that point. A classic counterexample is
    $
      f(x, y) = cases(frac(x^3, x^2 + y^2) quad & (x, y) != (0, 0), 0 quad & (x, y) = (0, 0)),
    $
    where all directional derivatives of $f$ exist at $(0, 0)$ and $f$ is continuous at $(0, 0)$, but $f$ is not differentiable at $(0, 0)$. Another counterexample is
    $
      f(x, y) = sqrt(abs(x y)),
    $
    which is continuous at $(0, 0)$ and has all directional derivatives equal to $0$ at $(0, 0)$, but is not differentiable at $(0, 0)$.
]

#proof(name: "of Item 2 of the note above")[
  Take the function of two variables as an example. Assume the bivariate function $f: bb(R)^2 -> bb(R)$ meets: $(partial f)/(partial x)$ and $(partial f)/(partial y)$ exist and are bounded in some neighborhood of $(x_0, y_0)$.

  Consider the total increment of $f$ at the point $(x_0, y_0)$:
  $
    Delta f & = (f(x_0 + Delta x, y_0 + Delta y) - f(x_0, y_0 + Delta y)) \
            & quad + (f(x_0, y_0 + Delta y) - f(x_0, y_0)).
  $
  By Lagrange's mean value theorem of unary functions, there exist $theta_1, theta_2 in (0, 1)$ such that
  $
    Delta f = f_(x)(x_0 + theta_1 Delta x, y_0 + Delta y) Delta x + f_(y)(x_0, y_0 + theta_2 Delta y) Delta y.
  $
  Since $(partial f)/(partial x)$ and $(partial f)/(partial y)$ are bounded in some neighborhood of $(x_0, y_0)$,
  $
    lim_((Delta x, Delta y) -> (0, 0)) Delta f = 0,
  $
  i.e. $f(x, y)$ is continuous at $(x_0, y_0)$, which completes the proof.
]

== Higher-Order Partial Derivatives and Differentiability // 高阶偏导数与可微性

=== Higher-Order Partial Derivatives // 高阶偏导数

If the first-order partial derivative of $f$, $(partial f)/(partial x_i)$, itself possesses partial derivatives, then the second-order partial derivative of $f$ is defined, and is denoted as follows (the first is also called the *mixed partial derivative*):
$
  f_(x_i x_j) = frac(partial^2 f, partial x_i partial x_j) = frac(partial, partial x_j)(frac(partial f, partial x_i)), quad
  f_(x_i x_i) = frac(partial^2 f, partial x_i^2) = frac(partial, partial x_i)(frac(partial f, partial x_i)), quad i, j = 1, 2, dots, n.
$
Similarly, higher-order partial derivatives of order $3, 4, dots, m, dots$ can be defined.

The following theorem provides the conditions under which mixed partial derivatives are equal.

#theorem(name: "Conditions for Equality of Mixed Partial Derivatives")[
  + Let $U subset.eq bb(R)^2$ be an open set, and $f: U -> bb(R)$ be a function of two variables. If the partial derivatives $f_(x), f_(y)$ and $f_(x y)$ exist in some neighborhood of $(x_0, y_0) in U$, and $f_(x y)$ is continuous at $(x_0, y_0)$, then $f_(y x)$ also exists at $(x_0, y_0)$, and
    $
      f_(y x)(x_0, y_0) = f_(x y)(x_0, y_0).
    $
  + Let $U subset.eq bb(R)^n$ be an open set, and $f: U -> bb(R)$ be a function of $n$ variables. If the partial derivatives $f_(x_i), f_(x_j)$ and $f_(x_i x_j)$ exist in some neighborhood of $bold(x)^0 = (x_1^0, x_2^0, dots, x_n^0) in U$, and $f_(x_i x_j)$ is continuous at $bold(x)^0$, then $f_(x_j x_i)$ exists at $bold(x)^0$, and
    $
      f_(x_j x_i)(bold(x)^0) = f_(x_i x_j)(bold(x)^0).
    $
] <thm:mixed-partials-equality>

#note[
  A more commonly used (though stronger) sufficient condition is that *both* mixed partial derivatives $f_(x y)$ and $f_(y x)$ exist and are continuous in a neighborhood of the point.

  Under this condition the conclusion follows immediately by applying the theorem twice, and in practice most functions encountered (polynomials, exponentials, trigonometric functions, etc.) satisfy it automatically.
]


// 注：tex 中该定理的 proof 环境为空（无内容来源），按空壳处理原则不编造证明。

=== Higher-Order Differentiability // 高阶可微性

Suppose $z = f(x, y)$ has continuous partial derivatives in the domain $U subset.eq bb(R)^2$. Then $z$ is differentiable, and
$
  dif z = frac(partial z, partial x) dif x + frac(partial z, partial y) dif y.
$
If $z$ also has continuous second-order partial derivatives, then $(partial z)/(partial x)$ and $(partial z)/(partial y)$ are also differentiable, and thus $dif z$ is differentiable. We call the differential of $dif z$ the *second-order differential* of $z$, denoted as
$
  dif^2 z = dif(dif z).
$
In general, based on the $k$-th order differential $dif^k z$ of $z$, its $(k + 1)$-th order differential (if it exists) is defined as
$
  dif^(k + 1) z = dif(dif^k z), quad k = 1, 2, dots.
$
Due to the fact that for the independent variables $x$ and $y$, we always have
$
  dif^2 x = dif(dif x) = 0, quad dif^2 y = dif(dif y) = 0,
$
the second-order differential of $z = f(x, y)$ is given by
$
  dif^2 z &= dif(dif z) \
  &= dif(frac(partial z, partial x)) dif x + frac(partial z, partial x) dif^2 x + dif(frac(partial z, partial y)) dif y + frac(partial z, partial y) dif^2 y \
  &= (frac(partial^2 z, partial x^2) dif x + frac(partial^2 z, partial x partial y) dif y) dif x + (frac(partial^2 z, partial y partial x) dif x + frac(partial^2 z, partial y^2) dif y) dif y \
  &= frac(partial^2 z, partial x^2) (dif x)^2 + 2 frac(partial^2 z, partial x partial y) dif x dif y + frac(partial^2 z, partial y^2) (dif y)^2,
$
where $(dif x)^2$ and $(dif y)^2$ denote $dif^2 x$ and $dif^2 y$ respectively.

If we treat $partial / (partial x)$ and $partial / (partial y)$ as operators for partial differentiation and define
$
  (frac(partial, partial x))^2 = frac(partial^2, partial x^2), quad (frac(partial, partial y))^2 = frac(partial^2, partial y^2), quad frac(partial, partial x) frac(partial, partial y) = frac(partial^2, partial x partial y),
$
then the formulas for the first and second differentials can be written as
$
  dif z = (dif x frac(partial, partial x) + dif y frac(partial, partial y)) z,
$
$
  dif^2 z = (dif x frac(partial, partial x) + dif y frac(partial, partial y))^2 z.
$
Similarly, we define
$
  (frac(partial, partial x))^p (frac(partial, partial y))^q = frac(partial^(p + q), partial x^p partial y^q) = frac(partial^q, partial y^q) (frac(partial, partial x))^p, quad (p, q = 1, 2, dots).
$
It is easy to use mathematical induction to prove the formula for higher-order differentials:
$
  dif^k z = (dif x frac(partial, partial x) + dif y frac(partial, partial y))^k z, quad k = 1, 2, dots.
$
For an $n$-variable function $u = f(x_1, x_2, dots, x_n)$, higher-order differentials can be similarly defined, and the following holds:
$
  dif^k u = (dif x_1 frac(partial, partial x_1) + dif x_2 frac(partial, partial x_2) + dots + dif x_n frac(partial, partial x_n))^k u, quad k = 1, 2, dots.
$

== Differential of Vector-Valued Functions // 向量值函数的微分

Consider a vector-valued function (mapping) $bold(f): U -> bb(R)^m$ defined on a domain $U subset.eq bb(R)^n$:
$
  bold(f): U -> bb(R)^m, \
  bold(x) mapsto bold(y) = bold(f)(bold(x)).
$
Expressed in coordinate vector form:
$
  bold(y) = mat(y_1; y_2; dots.v; y_m)
  = mat(f_1(x_1, x_2, dots, x_n); f_2(x_1, x_2, dots, x_n); dots.v; f_(m)(x_1, x_2, dots, x_n)),
  quad bold(x) = mat(x_1; x_2; dots.v; x_n) in U.
$

#definition(name: "Jacobian Matrix")[
  If each component function $f_(i)(x_1, x_2, dots, x_n)$ ($i = 1, 2, dots, m$) is partially differentiable at $bold(x)^0$, then all first-order partial derivatives of the vector-valued function $bold(f)$ at $bold(x)^0$ exist, and we define the $m times n$ matrix
  $
    J bold(f)(bold(x)^0) = (frac(partial f_i, partial x_j)(bold(x)^0))_(m times n) = mat(
      frac(partial f_1, partial x_1)(bold(x)^0), frac(partial f_1, partial x_2)(bold(x)^0), dots, frac(partial f_1, partial x_n)(bold(x)^0);
      frac(partial f_2, partial x_1)(bold(x)^0), frac(partial f_2, partial x_2)(bold(x)^0), dots, frac(partial f_2, partial x_n)(bold(x)^0);
      dots.v, dots.v, dots.down, dots.v;
      frac(partial f_m, partial x_1)(bold(x)^0), frac(partial f_m, partial x_2)(bold(x)^0), dots, frac(partial f_m, partial x_n)(bold(x)^0)
    )
  $
  called the *Jacobian matrix* of $bold(f)$ at $bold(x)^0$, also denoted by $bold(f)'(bold(x)^0)$ or $D bold(f)(bold(x)^0)$. This generalizes #link(<def:jacobian-matrix>)[the Jacobian matrix (gradient) of scalar functions]: for the special case $m = 1$, i.e. the $n$-variable scalar function $z = f(x_1, x_2, dots, x_n)$, the Jacobian matrix is the $1 times n$ row vector
  $
    f'(bold(x)^0) = (frac(partial f, partial x_1)(bold(x)^0), frac(partial f, partial x_2)(bold(x)^0), dots, frac(partial f, partial x_n)(bold(x)^0)),
  $
  which is exactly the gradient $"grad" f(bold(x)^0) = nabla f(bold(x)^0)$.
] <def:jacobian-matrix-mapping>
// 注：tex 原文此处称"则 f 在 x⁰ 处可微"，数学上有误（偏导存在不蕴涵可微），已修正为"一阶偏导数均存在"。

#definition(name: "Differentiability of Vector-Valued Functions")[
  Let $bold(f): U -> bb(R)^m$ and $bold(x)^0 in U$. If there exists an $m times n$ matrix $A$ that depends only on $bold(x)^0$ (and not on $Delta bold(x)$), such that in the neighborhood of $bold(x)^0$,
  $
    Delta bold(y) = bold(f)(bold(x)^0 + Delta bold(x)) - bold(f)(bold(x)^0) = A Delta bold(x) + o(norm(Delta bold(x)))
  $
  (where $Delta bold(x) = (Delta x_1, Delta x_2, dots, Delta x_n)^"T"$ is a column vector and $norm(Delta bold(x))$ denotes its norm), then $bold(f)$ is said to be *differentiable at* $bold(x)^0$ as a vector-valued function, and $A Delta bold(x)$ is called the *differential* of $bold(f)$ at $bold(x)^0$, denoted as $dif bold(y)$. If we denote $Delta bold(x)$ by $dif bold(x)$ ($dif bold(x) = (dif x_1, dif x_2, dots, dif x_n)^"T"$), then
  $
    dif bold(y) = A dif bold(x).
  $

  If the vector-valued function $bold(f)$ is differentiable at every point in $U$, then $bold(f)$ is said to be differentiable on $U$.
] <def:vector-differentiability>

#proposition(name: "Differential and Jacobian Matrix")[
  If the vector-valued function $bold(f)$ is differentiable at $bold(x)^0$, then each component function $f_(i)$ is differentiable at $bold(x)^0$ (in particular, all first-order partial derivatives of $bold(f)$ exist there), and the matrix $A$ in the definition is uniquely determined:
  $
    A = J bold(f)(bold(x)^0), quad quad dif bold(y) = J bold(f)(bold(x)^0) dif bold(x).
  $
] <prop:vector-differential-jacobian>

#proof[
  Fix $j in {1, 2, dots, n}$ and take the increment $Delta bold(x) = t bold(e)_j$ ($t in bb(R)$, $t -> 0$), where $bold(e)_j$ is the $j$-th standard basis vector. The differentiability condition gives
  $
    bold(f)(bold(x)^0 + t bold(e)_j) - bold(f)(bold(x)^0) = t A bold(e)_j + o(abs(t)).
  $
  Its $i$-th component reads
  $
    f_(i)(bold(x)^0 + t bold(e)_j) - f_(i)(bold(x)^0) = t A_(i j) + o(abs(t)),
  $
  which is precisely the differentiability at $t = 0$ of the single-variable function $t mapsto f_(i)(bold(x)^0 + t bold(e)_j)$, with derivative $A_(i j)$. Hence all partial derivatives $frac(partial f_i, partial x_j)(bold(x)^0) = A_(i j)$ exist, and $A$ coincides entrywise with the Jacobian matrix $J bold(f)(bold(x)^0)$. Since these limits are uniquely determined by $bold(f)$ and $bold(x)^0$, the matrix $A$ is unique.
]

Consequently, if $bold(f)$ is differentiable on $U$, the *derivative* of $bold(f)$ on $U$ is the mapping
$
  bold(x) in U mapsto J bold(f)(bold(x)),
$
whose value at each point is the Jacobian matrix.

#definition(name: "Continuous Differentiability ($C^1$ class)")[
  If every component function $f_(i)(x_1, x_2, dots, x_n)$ ($i = 1, 2, dots, m$) of $bold(f)$ has continuous partial derivatives at $bold(x)^0$, then every entry of the Jacobian matrix $J bold(f)$ is continuous at $bold(x)^0$. In this case, $bold(f)$ is said to have a *continuous derivative* at $bold(x)^0$ as a vector-valued function. If $J bold(f)$ is continuous at every point in $U$, then $bold(f)$ is said to have a continuous derivative on $U$, written $bold(f) in C^1(U)$ (or simply $bold(f) in C^1$).
] <def:vector-continuous-differentiability>

#corollary(name: "Continuous Partial Derivatives Imply Differentiability")[
  If every component function $f_(i)$ of $bold(f)$ has continuous partial derivatives at $bold(x)^0$, then $bold(f)$ is differentiable at $bold(x)^0$, and
  $
    dif bold(y) = J bold(f)(bold(x)^0) dif bold(x).
  $
] <cor:vector-continuous-differentiable>

#proof[
  By the sufficient condition in #link(<thm:conditions-of-differentiability>)[the necessary and sufficient conditions for differentiability], each component $f_(i)$ is differentiable at $bold(x)^0$, with
  $
    dif f_(i) = sum_(j=1)^n frac(partial f_i, partial x_j)(bold(x)^0) dif x_j, quad i = 1, 2, dots, m.
  $
  Collecting the components in matrix form,
  $
    Delta bold(y) = J bold(f)(bold(x)^0) dif bold(x) + bold(o)(rho), quad quad frac(norm(bold(o)(rho)), rho) -> 0 quad (rho = norm(dif bold(x)) -> 0),
  $
  so $bold(f)$ is differentiable at $bold(x)^0$ in the sense of #link(<def:vector-differentiability>)[the definition above], and the matrix $A$ equals $J bold(f)(bold(x)^0)$ by #link(<prop:vector-differential-jacobian>)[the proposition above].
]

#proposition(name: "Componentwise Criterion")[
  A vector-valued function $bold(f): U -> bb(R)^m$ is continuous at $bold(x)^0$, possesses first-order partial derivatives at $bold(x)^0$, or is differentiable at $bold(x)^0$, if and only if each of its component functions $f_(i)(x_1, x_2, dots, x_n)$ ($i = 1, 2, dots, m$) is continuous at $bold(x)^0$, possesses first-order partial derivatives at $bold(x)^0$, or is differentiable at $bold(x)^0$, respectively.
] <prop:vector-componentwise-criterion>

Indeed, continuity and the existence of partial derivatives are defined through componentwise limits, so they hold if and only if they hold for every component; for differentiability, the necessity is #link(<prop:vector-differential-jacobian>)[the proposition above], while the sufficiency follows by applying the definition to each component and collecting the terms in matrix form.
// 注：tex 原文将 Jacobian 矩阵、连续导数与可微性三个定义以编号列表混排，未使用 definition 组件与标签，且未建立可微性定义中矩阵 A 与 Jacobian 矩阵的联系；本次重构按"Jacobian 定义 → 可微性定义 → 桥梁命题 → C¹ 定义 → 充分条件推论 → 分量判据"重排，补充标签与短证明，并将 $bold(f)'$、$D bold(f)$、$J_(bold(f))$ 记号统一为 $J bold(f)$。

== Derivatives of Composite Mappings (Chain Rule) // 复合映射的求导（链式法则）
// 注：tex 原文中二元复合特例（含链式图与矩阵公式）为裸文本且 proof 为空（按空壳处理原则不编造证明），"Homogeneous Functions" 命题混合了 Euler 特征方程与三条推广性质且齐次函数本身未定义；本次重构将特例升级为命题组件，齐次函数部分拆分为"Euler 定理 + 进一步性质"独立小节（齐次函数定义见常微分方程笔记，按跨笔记规范以文字提及），口诀式 note 改写为完整陈述句。

#theorem(name: "Chain Rule")[
  Let $U subset.eq bb(R)^l$ and $V subset.eq bb(R)^n$ be open sets, and let $bold(g): U -> V$ and $bold(f): V -> bb(R)^m$ be mappings. If $bold(g)$ has a derivative at $bold(u)^0 in U$ and $bold(f)$ is differentiable at $bold(x)^0 = bold(g)(bold(u)^0)$, then the composite mapping $bold(f) compose bold(g)$ is differentiable at $bold(u)^0$, and
  $
    J(bold(f) compose bold(g))(bold(u)^0) = J bold(f)(bold(x)^0) J bold(g)(bold(u)^0).
  $
] <thm:chain-rule>

#note[
  In short: the outer function is required to be differentiable, the inner function is required to have a derivative (i.e., to be differentiable as a mapping); under these conditions the composite is differentiable, and its Jacobian matrix is the product of the two Jacobians.
]

#proposition(name: "Chain Rule for Two-Variable Composite Functions")[
  Let $z = f(x, y)$ with $(x, y) in D_f subset.eq bb(R)^2$, $bold(g): D_g -> bb(R)^2$, $(u, v) mapsto (x(u, v), y(u, v))$, and $bold(g)(D_g) subset.eq D_f$; then we have the composite function
  $
    z = f compose bold(g) = f[x(u, v), y(u, v)], quad (u, v) in D_g.
  $
  $
    bb(R)^2 ->^(bold(g): "derivative") bb(R)^2 ->^(f: "differentiable") bb(R)
  $
  If $bold(g)$ has a derivative at $(u_0, v_0) in D_g$ and $f$ is differentiable at $(x_0, y_0) = bold(g)(u_0, v_0)$, then $z = f compose bold(g)$ is differentiable at $(u_0, v_0)$, and at the point
  $
    mat(delim: "[", frac(partial z, partial u), frac(partial z, partial v))
    = mat(delim: "[", frac(partial z, partial x), frac(partial z, partial y))
    mat(
      delim: "[",
      frac(partial x, partial u), frac(partial x, partial v);
      frac(partial y, partial u), frac(partial y, partial v)
    ).
  $
] <prop:chain-rule-two-variable>

This follows from #link(<thm:chain-rule>)[the chain rule] by substituting the Jacobians $J bold(f) = (frac(partial f, partial x), frac(partial f, partial y))$ and $J bold(g) = mat(delim: "[", frac(partial x, partial u), frac(partial x, partial v); frac(partial y, partial u), frac(partial y, partial v))$ into the matrix product.

=== Applications // 应用

As an important application of the chain rule, we have the following theorem on the *differentiation of determinants*.

#theorem(name: "Differentiation of Determinants")[
  For
  $
    Delta(t) = mat(
      delim: "|",
      a_(11)(t), a_(12)(t), dots, a_(1 n)(t);
      a_(21)(t), a_(22)(t), dots, a_(2 n)(t);
      dots.v, dots.v, dots.down, dots.v;
      a_(n 1)(t), a_(n 2)(t), dots, a_(n n)(t)
    ),
  $
  where each element $a_(i j)(t)$ is differentiable with respect to $t$, then $Delta(t)$ is differentiable with respect to $t$, and
  $
    frac(dif Delta(t), dif t) = sum_(j=1)^n
    mat(
      delim: "|",
      a_(11)(t), a_(12)(t), dots, a_(1 n)(t);
      a_(21)(t), a_(22)(t), dots, a_(2 n)(t);
      dots.v, dots.v, dots.down, dots.v;
      frac(dif, dif t) a_(1 j)(t), frac(dif, dif t) a_(2 j)(t), dots, frac(dif, dif t) a_(n j)(t);
      dots.v, dots.v, dots.down, dots.v;
      a_(n 1)(t), a_(n 2)(t), dots, a_(n n)(t)
    ),
  $
  where in each determinant on the right-hand side, the $j$-th column is replaced by the derivative of the $j$-th column of $Delta(t)$.
] <thm:determinant-differentiation>

=== Homogeneous Functions and Euler's Theorem // 齐次函数与 Euler 定理

Recall that $f(x, y)$ is called a *homogeneous function of degree $m$* if $f(t x, t y) = t^m f(x, y)$ for all $t > 0$; the formal definition is given in the Homogeneous Equations section of the Ordinary Differential Equations note. The following theorem characterizes homogeneity through a first-order partial differential equation.

#theorem(name: "Euler's Theorem for Homogeneous Functions")[
  Let $f(x, y) in C^1$. Then $f$ is a homogeneous function of degree $m$ if and only if
  $
    x frac(partial f, partial x) + y frac(partial f, partial y) = m f(x, y).
  $
] <thm:euler-homogeneous>

// 注：tex 原文将 Euler 特征方程、二阶推广、偏导齐次性与增长估计合并为一个 "Homogeneous Functions" 命题，本次拆分为上述 Euler 定理与下述进一步性质命题；tex 原文两处 proof 环境均为空（无内容来源），按空壳处理原则不编造证明。

#proposition(name: "Further Properties of Homogeneous Functions")[
  + Let $f(x, y) in C^2$ be a homogeneous function of degree $m$. Then
    $
      (x frac(partial, partial x) + y frac(partial, partial y))^2 f(x, y) = m(m - 1) f(x, y),
    $
    where
    $
      (x frac(partial, partial x) + y frac(partial, partial y))^2 =
      x^2 frac(partial^2, partial x^2) + 2 x y frac(partial^2, partial x partial y) + y^2 frac(partial^2, partial y^2),
    $
    which is just a formal notation, not an operator multiplication.
  + Let $f(x, y) in C^2$ be a homogeneous function of degree $m$. Then $f_(x)(x, y)$ and $f_(y)(x, y)$ are homogeneous functions of degree $m - 1$.
  + Let $f(x, y) in C(bb(R)^2 backslash lr({(0, 0)}))$ be a homogeneous function of degree $m$. Then
    $
      abs(f(x, y)) <= C rho^m, quad rho = sqrt(x^2 + y^2),
    $
    where $C = max_(rho = 1) abs(f(x, y))$.
] <prop:homogeneous-properties>
// 注：tex 原文 Item 2 的"where"式漏写算子平方（(x∂/∂x + y∂/∂y) = x²∂²/∂x² + ...），已补平方。

#example(name: "Euler's Equation for Homogeneous Functions of Degree Zero")[
  Let $f(x, y)$ be a differentiable function on $bb(R)^2$ satisfying the equation
  $
    x frac(partial f, partial x) + y frac(partial f, partial y) = 0.
  $
  Prove that $f(x, y)$ is constant along every ray issuing from the origin, i.e. $f$ is homogeneous of degree 0.
] <ex:euler-equation-degree-zero>
== Mean Value Theorem and Taylor's Formula // 中值定理与泰勒公式

=== Mean Value Theorem // 中值定理

#definition(name: "Convex Region")[
  Let $D subset.eq bb(R)^n$ be a region. If every line segment connecting any two points $bold(x)_0, bold(x)_1 in D$ (denoted by $overline(bold(x)_0 bold(x)_1)$) is entirely contained in $D$, i.e. for any $lambda in [0, 1]$ we have
  $
    bold(x)_0 + lambda (bold(x)_1 - bold(x)_0) in D,
  $
  then $D$ is called a *convex region*.
] <def:convex-region>

#theorem(name: "Lagrange's Mean Value Theorem")[
  Let $f$ be *differentiable* on *a convex region* $D subset.eq bb(R)^n$. For any two points $bold(a), bold(b) in D$, there exists a point $bold(xi) in overline(bold(a) bold(b))$ such that
  $
    f(bold(b)) - f(bold(a)) = J f(bold(xi))(bold(b) - bold(a)).
  $
] <thm:multivariable-lagrange-mvt>

// 注：tex 中该定理的 proof 环境为空（无内容来源），按空壳处理原则不编造证明。

For mappings, Lagrange's mean value theorem can not be generalized directly; we need to introduce the inner product:

// 注：tex 原文对线段端点与内积方向向量均用 a（记号冲突），方向向量已改为 c。
#theorem(name: "Lagrange's Mean Value Theorem for Mappings")[
  Let $bold(f): D -> bb(R)^m$ be *differentiable* on *an open set* $D subset.eq bb(R)^n$. For any two points $bold(a), bold(b) in D$, there exists a point $bold(xi) in overline(bold(a) bold(b))$ such that
  $
    bold(c) dot [bold(f)(bold(b)) - bold(f)(bold(a))] =
    bold(c) dot [J bold(f)(bold(xi))(bold(b) - bold(a))],
    quad forall bold(c) in bb(R)^m.
  $
] <thm:lagrange-mvt-mappings>

#note[
  If it does not contain the inner product, then it is not necessarily true. For example, let
  $
    bold(f)(t) = (cos t, sin t), quad t in [0, 2 pi],
  $
  then
  $
    J bold(f)(t) = (-sin t, cos t).
  $
  Note that $bold(f)(2 pi) = bold(f)(0)$; then there does not exist $theta in (0, 1)$ such that
  $
    bold(f)(2 pi) - bold(f)(0) = J bold(f)(theta dot 2 pi)(2 pi - 0).
  $
  In fact,
  $
    J bold(f)(t) != 0, quad forall t in [0, 2 pi].
  $
]

And we have a global estimation for the difference of mappings:

#theorem(name: "Quasi-Differential Mean Value Theorem for Mappings")[
  Let $bold(f): D -> bb(R)^m$ be *differentiable* on *a convex region* $D subset.eq bb(R)^n$. For any two points $bold(a), bold(b) in D$, there exists a point $bold(xi) in overline(bold(a) bold(b))$ such that
  $
    norm(bold(f)(bold(b)) - bold(f)(bold(a))) <= norm(J bold(f)(bold(xi))) dot norm(bold(b) - bold(a)).
  $
] <thm:quasi-differential-mvt>

#corollary(name: "Vanishing Jacobian Implies a Constant Mapping")[
  Let $D$ be a region in $bb(R)^n$. If for any $bold(x) in D$ we have
  $
    J bold(f)(bold(x)) = 0,
  $
  then $bold(f)$ is a constant mapping on $D$.
]

// 注：tex 中该推论的 proof 环境为空（无内容来源），按空壳处理原则不编造证明。

=== Taylor's Formula // 泰勒公式

#theorem(name: "Taylor's Formula")[
  + *Lagrange's remainder.* Let $D subset.eq bb(R)^n$ be a convex region, and let $f: D -> bb(R)$ have $m + 1$ continuous partial derivatives. For $bold(x)^0 = (x_1^0, x_2^0, dots, x_n^0) in D$ and $bold(x) = (x_1, x_2, dots, x_n) in D$, there exists $bold(xi) in overline(bold(x)^0 bold(x))$ such that
    $
      f(bold(x)) = f(bold(x)^0)
      + sum_(k=1)^m 1/(k!) (sum_(i=1)^n (x_i - x_i^0) frac(partial, partial x_i))^k f(bold(x)^0)
      + 1/((m + 1)!) (sum_(i=1)^n (x_i - x_i^0) frac(partial, partial x_i))^(m + 1) f(bold(xi)).
    $
  + *Peano's remainder.* Let $D subset.eq bb(R)^n$ be a convex region, and let $f: D -> bb(R)$ have $m$ continuous partial derivatives. Then
    $
      f(bold(x)) = f(bold(x)^0)
      + sum_(k=1)^m 1/(k!) sum_(i_1, i_2, dots, i_k = 1)^n
      frac(partial^k f, partial x_(i_1) partial x_(i_2) dots partial x_(i_k))(bold(x)^0)
      product_(j=1)^k (x_(i_j) - x_(i_j)^0)
      + R_(m)(bold(x) - bold(x)^0),
    $
    where $R_(m)(bold(x) - bold(x)^0) = O(norm(bold(x) - bold(x)^0)^(m + 1))$ or $o(norm(bold(x) - bold(x)^0)^m)$, as $norm(bold(x) - bold(x)^0) -> 0$.
] <thm:multivariable-taylor-formula>

In applications, particularly important is the expression of the first three terms in Taylor's formula, which is given as (let $x_1 - x_1^0$ be denoted by $Delta x_1$, and similarly for other variables; $Delta bold(x) = (Delta x_1, Delta x_2, dots, Delta x_n)$):
$
  f(bold(x)) = f(bold(x)^0) + J f(bold(x)^0)(Delta bold(x))
  + 1/(2!) (Delta bold(x)) H f(bold(x)^0) (Delta bold(x))^"T" + dots,
$
where the matrix
$
  H f(bold(x)^0) = mat(
    delim: "[",
    frac(partial^2 f, partial x_1^2), frac(partial^2 f, partial x_1 partial x_2), dots, frac(partial^2 f, partial x_1 partial x_n);
    frac(partial^2 f, partial x_2 partial x_1), frac(partial^2 f, partial x_2^2), dots, frac(partial^2 f, partial x_2 partial x_n);
    dots.v, dots.v, dots.down, dots.v;
    frac(partial^2 f, partial x_n partial x_1), frac(partial^2 f, partial x_n partial x_2), dots, frac(partial^2 f, partial x_n^2)
  )_(bold(x)^0)
$
is called the *Hessian matrix* of the function $f$.

== Implicit Function Theorem // 隐函数定理

=== Implicit Mapping // 隐映射（原 leftbarTitle 非空壳，升级为小节）

// 注：tex 定理标签 "thm:Implicit Function Theorem" 含空格不合法，迁移后改为 <thm:implicit-function-theorem>。
#theorem(name: "Implicit Function Theorem")[
  Let $U subset bb(R)^(n + 1)$ be an open set, and $F: U -> bb(R)$ be an $(n + 1)$-variable function. If:
  + $F in C^k (U, bb(R))$, where $1 <= k <= +oo$;
  + $F(bold(x)^0, y^0) = 0$, where $bold(x)^0 = (x_1^0, x_2^0, dots, x_n^0) in bb(R)^n$, $y^0 in bb(R)$, and $(bold(x)^0, y^0) in U$ (i.e., the equation $F(bold(x), y) = 0$ has a solution $(bold(x)^0, y^0)$);
  + $F'_(y)(bold(x)^0, y^0) != 0$,

  then there exists an open interval $I times J$ containing $(bold(x)^0, y^0)$ ($I$ being an open interval in $bb(R)^n$ containing $bold(x)^0$, and $J$ being an open interval in $bb(R)$ containing $y^0$), as shown in @fig:implicit-function, such that:
  + $forall bold(x) in I$, the equation $F(bold(x), y) = 0$ has a unique solution $y = f(bold(x))$, where $f: I -> J$ is an $n$-variable function (called the *implicit function* $f$, hidden within the equation $F(bold(x), f(bold(x))) = 0$, though not necessarily explicitly expressed);
  + $y^0 = f(bold(x)^0)$;
  + $f in C^k (I, bb(R))$;
  + when $bold(x) in I$,
    $
      frac(partial f, partial x_i) = frac(partial y, partial x_i) = - frac(F_(x_i)(bold(x), y), F_(y)(bold(x), y)), quad i = 1, 2, dots, n,
    $
    where $y = f(bold(x))$.
] <thm:implicit-function-theorem>
// 注：tex 该式偏导记号为 F_x，结合 i = 1, ..., n 的遍历语境统一为 F_(x_i)。

#figure(
  image("img/implicit-function.svg", width: 75%),
  caption: [Implicit function.],
) <fig:implicit-function>

#proof[
  We give the proof for the single-variable case $n = 1$ in full; the general case $n > 1$ follows by induction on $n$, and we omit the routine details. Without loss of generality, assume $F_(y)(x^0, y^0) > 0$.

  // 注：tex 证明中矩形 D* 的点写作 (x_0, y_0)，与定理中的 (x^0, y^0) 不一致，已统一为后者。
  *Existence of the implicit function.* By the continuity of $F_y$ and $F_(y)(x^0, y^0) > 0$, there exists a closed rectangle
  $
    D^* = lr({(x, y) | abs(x - x^0) <= alpha, abs(y - y^0) <= beta}) subset U
  $
  on which $F_(y)(x, y) > 0$. Thus, for fixed $x^0$, the function $F(x^0, y)$ is strictly monotonically increasing within $[y^0 - beta, y^0 + beta]$; furthermore, since $F(x^0, y^0) = 0$, it follows that
  $
    F(x^0, y^0 - beta) < 0, quad F(x^0, y^0 + beta) > 0.
  $
  // 注：tex 原文线段条件写作 "x = x^0 + rho"，与后文 x̄ ∈ (x^0 - rho, x^0 + rho) 矛盾，按标准证明改为 abs(x - x^0) <= rho。
  Due to the continuity of $F(x, y)$ within $D^*$, there exists $rho > 0$ such that on the segment $abs(x - x^0) <= rho, y = y^0 + beta$ we have $F(x, y) > 0$, and on the segment $abs(x - x^0) <= rho, y = y^0 - beta$ we have $F(x, y) < 0$. Therefore, for any point $overline(x) in (x^0 - rho, x^0 + rho)$, viewing $F(overline(x), y)$ as a single-variable function of $y$, it is continuous within $[y^0 - beta, y^0 + beta]$, and from the previous discussion we know
  $
    F(overline(x), y^0 - beta) < 0, quad F(overline(x), y^0 + beta) > 0.
  $
  According to #link(<thm:zero-point-existence>)[Bolzano's zero-point theorem], there exists $overline(y) in [y^0 - beta, y^0 + beta]$ such that $F(overline(x), overline(y)) = 0$; furthermore, because $F_(y)(x, y) > 0$ within $D^*$, this $overline(y)$ is unique. Denote the corresponding relationship as $overline(y) = f(overline(x))$; then the function $y = f(x)$ is defined within $(x^0 - rho, x^0 + rho)$ and satisfies $F(x, f(x)) = 0$, and clearly $y^0 = f(x^0)$.

  *Continuity of the implicit function.* We further prove that $y = f(x)$ is continuous on $(x^0 - rho, x^0 + rho)$. Let $overline(x) in (x^0 - rho, x^0 + rho)$ be any point. For any given $epsilon > 0$ ($epsilon$ sufficiently small), since $F(overline(x), overline(y)) = 0$ with $overline(y) = f(overline(x))$, from the previous discussion we know
  $
    F(overline(x), overline(y) - epsilon) < 0, quad F(overline(x), overline(y) + epsilon) > 0.
  $
  // 注：tex 原文邻域与函数值均写作 O(x^0, delta) 与 f(x^0)，而此段证明的是 f 在 x̄ 处的连续性，已统一改为 O(overline(x), delta) 与 f(overline(x))。
  Furthermore, due to the continuity of $F(x, y)$ on $D^*$, there exists $delta > 0$ such that
  $
    F(x, overline(y) - epsilon) < 0, quad F(x, overline(y) + epsilon) > 0, quad "when" x in O(overline(x), delta).
  $
  By reasoning similar to the previous discussion, it can be obtained that when $x in O(overline(x), delta)$, the corresponding implicit function value must satisfy $f(x) in (overline(y) - epsilon, overline(y) + epsilon)$, i.e.,
  $
    abs(f(x) - f(overline(x))) < epsilon.
  $
  This implies that $y = f(x)$ is continuous on $(x^0 - rho, x^0 + rho)$.

  *Differentiability of the implicit function.* Finally, we prove that $y = f(x)$ is differentiable on $(x^0 - rho, x^0 + rho)$. Let $overline(x) in (x^0 - rho, x^0 + rho)$ be any point.
  // 注：tex 原文 "取 Δx 使 x̄ = x + Δx ∈ (x^0 - rho, x^0 + rho)" 记号混乱，且 "ȳ + Δy = f(x̄)" 误写（两处均为 f(x̄)），已分别改为 overline(x) + Delta x 与 f(overline(x) + Delta x)。
  Take $Delta x$ sufficiently small such that $overline(x) + Delta x in (x^0 - rho, x^0 + rho)$. Denote $overline(y) = f(overline(x))$ and $overline(y) + Delta y = f(overline(x) + Delta x)$. Clearly,
  $
    F(overline(x), overline(y)) = 0 quad "and" quad F(overline(x) + Delta x, overline(y) + Delta y) = 0.
  $
  Using #link(<thm:multivariable-lagrange-mvt>)[the mean value theorem for multi-variable functions], we obtain
  $
    0
    & = F(overline(x) + Delta x, overline(y) + Delta y) - F(overline(x), overline(y)) \
    & = F_(x)(overline(x) + theta Delta x, overline(y) + theta Delta y) Delta x + F_(y)(overline(x) + theta Delta x, overline(y) + theta Delta y) Delta y,
  $
  where $0 < theta < 1$. Note that $F_y != 0$ on $D^*$; hence
  $
    frac(Delta y, Delta x) = - frac(F_(x)(overline(x) + theta Delta x, overline(y) + theta Delta y), F_(y)(overline(x) + theta Delta x, overline(y) + theta Delta y)).
  $
  Letting $Delta x -> 0$ and considering the continuity of $F_x$ and $F_y$, we obtain
  $
    frac(dif y, dif x) |_(x = overline(x)) = - frac(F_(x)(overline(x), overline(y)), F_(y)(overline(x), overline(y))),
  $
  that is,
  $
    f'(overline(x)) = - frac(F_(x)(overline(x), overline(y)), F_(y)(overline(x), overline(y))).
  $

  Since $F_(x)$ and $F_(y)$ are continuous, $f$ is continuous, and $F_(y) != 0$ on $D^*$, the right-hand side is a continuous function of $overline(x)$; hence $f'$ is continuous, i.e. $f in C^1$ on $(x^0 - rho, x^0 + rho)$. For $k >= 2$, repeatedly differentiating this formula and invoking $F in C^k$ yields $f in C^k$ by induction on $k$.
]

#note[
  From the proof process of the implicit function theorem, it can be observed that if only the continuity of the implicit function $y = f(bold(x))$ is required, then the theorem can be restated as follows: if
  + $F in C (U, bb(R))$;
  + $F(bold(x)^0, y^0) = 0$;
  + $F(bold(x)^0, y)$ is strictly monotonic with respect to $y$,

  then the implicit function $y = f(bold(x))$ determined by the equation $F(bold(x), y) = 0$ is continuous on $I$.
]

#theorem(name: "Implicit Mapping Theorem")[
  Let $U subset bb(R)^(n + m)$ be an open set, and $bold(F): U -> bb(R)^m$ be a mapping. If:
  + $bold(F) in C^k (U, bb(R)^m)$, $1 <= k <= +oo$;
  + $bold(F)(bold(x)^0, bold(y)^0) = bold(0)$, where $bold(x)^0 = (x_1^0, x_2^0, dots, x_n^0)$, $bold(y)^0 = (y_1^0, y_2^0, dots, y_m^0)$, and $(bold(x)^0, bold(y)^0) in U$ (implying that the system $bold(F)(bold(x), bold(y)) = bold(0)$ has a solution at $(bold(x)^0, bold(y)^0)$);
  + the determinant
    $
      det mat(
        frac(partial F_1, partial y_1), dots, frac(partial F_1, partial y_m);
        dots.v, dots.down, dots.v;
        frac(partial F_m, partial y_1), dots, frac(partial F_m, partial y_m)
      )_((bold(x)^0, bold(y)^0)) = det J_(bold(y)) bold(F)(bold(x)^0, bold(y)^0) != 0,
    $

  then there exists an open neighborhood $I times J subset U subset bb(R)^(n + m)$ containing $(bold(x)^0, bold(y)^0)$ such that:
  + for all $bold(x) in I$, the system $bold(F)(bold(x), bold(y)) = bold(0)$ has a unique solution $bold(y) = bold(f)(bold(x))$, where $bold(f): I -> J$ is a mapping (called the *implicit mapping* $bold(f)$, hidden in $bold(F)(bold(x), bold(f)(bold(x))) = bold(0)$);
  + $bold(y)^0 = bold(f)(bold(x)^0)$;
  + $bold(f) in C^k (I, bb(R)^m)$;
  + for $bold(x) in I$,
    $
      J bold(f) & = - (J_(bold(y)) bold(F))^(-1) J_(bold(x)) bold(F) \
                & = - mat(
                    frac(partial F_1, partial y_1), dots, frac(partial F_1, partial y_m);
                    dots.v, dots.down, dots.v;
                    frac(partial F_m, partial y_1), dots, frac(partial F_m, partial y_m)
                  )^(-1)
                  mat(
                    frac(partial F_1, partial x_1), dots, frac(partial F_1, partial x_n);
                    dots.v, dots.down, dots.v;
                    frac(partial F_m, partial x_1), dots, frac(partial F_m, partial x_n)
                  ),
    $
    where $bold(y) = bold(f)(bold(x))$.
] <thm:implicit-mapping-theorem>
// 注：tex 未提供本定理的证明，按空壳处理原则不编造证明。

#example(name: "Derivatives of an Implicitly Defined System")[
  Suppose that the system
  $
    cases(F(y - z, x + z) = 0, G(y / z, x z) = 0)
  $
  where $F, G in C^1$, defines implicit functions
  $
    cases(x = x(z), y = y(z)).
  $
  Find $(dif x) / (dif z)$ and $(dif y) / (dif z)$.
] <ex:implicit-system-derivatives>

#note[
  Here $F_1$ denotes the partial derivative of $F$ with respect to its first variable, which is equivalent to $F_u$ in $F(u, v)$; other notations follow similarly.
]

#solution[
  *Method 1: Direct Derivative.* Differentiating both sides of the equations with respect to $z$ gives
  $
    F_(1)(y' - 1) + F_(2)(x' + 1) = 0, \
    G_(1)((y' z - y) / z^2) + G_(2)(x' z + x) = 0.
  $
  // 注：tex 原文 Method 1 中 dx/dz 的分母误写为 z(F_2 G_1 F_1 G_2 z^2)（漏减号），已按 Method 2 及 dy/dz 的分母改为 z(F_2 G_1 - F_1 G_2 z^2)。
  Solving the system gives
  $
    (dif x) / (dif z) = frac(z G_(1)(F_1 - F_2) - F_(1)(y G_1 - x z^2 G_2), z (F_2 G_1 - F_1 G_2 z^2)), \
    (dif y) / (dif z) = frac(F_(2)(y G_1 - x z^2 G_2) - G_2 z^3 (F_1 - F_2), z (F_2 G_1 - F_1 G_2 z^2)).
  $

  *Method 2: Implicit Function Theorem.* By #link(<thm:implicit-mapping-theorem>)[the implicit mapping theorem], we have
  $
    mat((dif x) / (dif z); (dif y) / (dif z)) & = - mat(
                                                  frac(partial F, partial x), frac(partial F, partial y);
                                                  frac(partial G, partial x), frac(partial G, partial y)
                                                )^(-1)
                                                mat(frac(partial F, partial z); frac(partial G, partial z)) \
                                              & = mat(
                                                  frac(z G_(1)(F_1 - F_2) - F_(1)(y G_1 - x z^2 G_2), z (F_2 G_1 - F_1 G_2 z^2));
                                                  frac(F_(2)(y G_1 - x z^2 G_2) - G_2 z^3 (F_1 - F_2), z (F_2 G_1 - F_1 G_2 z^2))
                                                ).
  $
]

#example(name: "Partial Derivative of an Implicitly Defined Function")[
  Let $u(x, y)$ be the function solved from the implicit functions defined by the system
  $
    cases(u = f(x, y, z, t), g(y, z, t) = 0, h(z, t) = 0)
  $
  where $f, g, h in C^1$ and $frac(partial(g, h), partial(z, t)) != 0$. Find $frac(partial u, partial y)$.
] <ex:implicit-u-partial-y>

#solution[
  *Method 1.* Since $frac(partial(g, h), partial(z, t)) != 0$ and $g, h in C^1$, the system $g(y, z, t) = 0, h(z, t) = 0$ determines, by #link(<thm:implicit-mapping-theorem>)[the implicit mapping theorem], the functions
  $
    cases(z = z(y), t = t(y))
  $
  Differentiating both sides with respect to $y$ gives
  $
    g_y + g_z (dif z) / (dif y) + g_t (dif t) / (dif y) = 0, \
    h_z (dif z) / (dif y) + h_t (dif t) / (dif y) = 0.
  $
  Moreover, $u$ is a function of $x$ and $y$: $u = u(x, y) = f(x, y, z(y), t(y))$. Thus
  $
    frac(partial u, partial y) = f_2 + f_3 (dif z) / (dif y) + f_4 (dif t) / (dif y).
  $
  Solving the above equations gives
  $
    frac(partial u, partial y) = f_y - g_(y)(f_z h_t - f_t h_z) frac(partial(g, h), partial(z, t))^(-1).
  $

  *Method 2.* Consider the system
  $
    cases(F(x, y, z, t, u) = u - f(x, y, z, t) = 0, g(y, z, t) = 0, h(z, t) = 0)
  $
  Since $frac(partial(F, g, h), partial(u, z, t)) = frac(partial(g, h), partial(z, t)) != 0$, by #link(<thm:implicit-mapping-theorem>)[the implicit mapping theorem], we have
  $
    cases(u = u(x, y), z = z(x, y), t = t(x, y))
  $
  Differentiating both sides with respect to $y$ gives
  $
    u_y - f_y - f_z z_y - f_t t_y = 0, \
    g_y + g_z z_y + g_t t_y = 0, \
    h_z z_y + h_t t_y = 0.
  $
  Solving the above equations gives the same result.
]

=== Inverse Mapping // 逆映射（原 leftbarTitle 非空壳，升级为小节）

// 注：tex 原文 "bold(f)(bold(x)^0 = bold(y)^0)" 漏右括号，已改为 bold(f)(bold(x)^0) = bold(y)^0。
#theorem(name: "Local Inverse Mapping Theorem")[
  Let $U subset bb(R)^n$ be an open set, and $bold(f): U -> bb(R)^n$ be a mapping. If:
  + $bold(f) in C^k (U, bb(R)^n)$, $1 <= k <= +oo$;
  + at the point $bold(x)^0 in U$, the Jacobian determinant $det J bold(f)(bold(x)^0) != 0$,

  then there exist open neighborhoods $V subset U$ of $bold(x)^0$ and $W subset bb(R)^n$ of $bold(f)(bold(x)^0) = bold(y)^0$ such that:
  + the restriction of $bold(f)$ to $V$, denoted as $bold(f) |_V: V -> W$, is a bijection;
  + the inverse mapping $bold(f)^(-1): W -> V$ exists and belongs to $C^k (W, bb(R)^n)$;
  + for any $bold(y) = bold(f)(bold(x)) in W$,
    $
      J bold(f)^(-1)(bold(y)) = [J bold(f)(bold(x))]^(-1),
    $
    where $bold(x) = bold(f)^(-1)(bold(y))$.

  In this case, the restriction $bold(f) |_V$ is called a *local $C^k$ diffeomorphism*.
] <thm:local-inverse-mapping-theorem>
// 注：tex 未提供本定理的证明，按空壳处理原则不编造证明。

If, in addition, the mapping is injective on the entire domain, then a global inverse mapping theorem can be established.

#theorem(name: "Inverse Mapping Theorem")[
  Let $U subset bb(R)^n$ be a convex region, and $bold(f): U -> bb(R)^n$ be a mapping. If:
  + $bold(f) in C^k (U, bb(R)^n)$, $1 <= k <= +oo$;
  + $bold(f)$ is injective on $U$;
  + for any $bold(x) in U$, the Jacobian determinant $det J bold(f)(bold(x)) != 0$,

  then $bold(f): U -> bold(f)(U)$ is a bijection, and the inverse mapping $bold(f)^(-1): bold(f)(U) -> U$ exists and belongs to $C^k (bold(f)(U), bb(R)^n)$.
] <thm:inverse-mapping-theorem>
// 注：tex 原文无单射条件，条件不足——反例：指数映射 (e^x cos y, e^x sin y) 在凸区域 bb(R)^2 上 Jacobian 处处非零但因 y 方向周期 2π 而不单射；本次修正补充单射条件。

#note[
  The injectivity assumption cannot be dropped: the exponential mapping $(e^x cos y, e^x sin y)$ has a nowhere-vanishing Jacobian determinant on the convex domain $bb(R)^2$, yet it is not injective due to its $2 pi$-periodicity in $y$.
]

#example(name: "Transforming a Partial Differential Equation")[
  Use the substitutions
  $
    x = t, quad y = t / (1 + t u), quad z = t / (1 + t v)
  $
  to transform the equation
  $
    x^2 frac(partial z, partial x) + y^2 frac(partial z, partial y) = z^2
  $
  into an equation with dependent variable $v$ and independent variables $t, u$.
] <ex:pde-substitution-transform>

// 注：tex 中该例题未给出解答，按空壳处理原则不编造。

== Extremum of Multi-variable Functions // 多元函数的极值

=== Unconditional Extremum // 无条件极值（原 leftbarTitle 非空壳，升级为小节）

// 注：tex 原题 "Fermat's Three Villiges Problem" 拼写有误，已改为 Villages。
#proposition(name: "Fermat's Three Villages Problem")[
  There are three villages located at points $A$, $B$, and $C$ on a flat plane. A supply station needs to be established at point $P$ on the plane, such that the total distance from $P$ to the three villages $A$, $B$, and $C$ is minimized. Such a point $P$ is called the *Fermat point* of the triangle $A B C$, which can be determined as follows:
  + If any angle of the triangle $A B C$ is greater than or equal to $120 deg$, then the Fermat point is the vertex of that angle.
  + If all angles of the triangle $A B C$ are less than $120 deg$, then the Fermat point $P$ is located inside the triangle $A B C$, and the angles between the segments $P A$, $P B$, and $P C$ are all equal to $120 deg$.
] <prop:fermat-point>

// 注：tex 中该命题未给出证明，不编造。

=== Conditional Extremum // 条件极值（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Conditional Extremum")[
  Let $f: D -> bb(R)$ be a function with $n + m$ variables defined on an open set $D subset.eq bb(R)^(n + m)$, and let $bold(Phi): D -> bb(R)^m$ be a mapping, $M = lr({bold(x) in D | bold(Phi)(bold(x)) = bold(0)})$. If there exists $bold(x)^0 in M$ satisfying the constraints such that
  $
    f(bold(x)^0) <= f(bold(x)) quad ("or" quad f(bold(x)^0) >= f(bold(x)))
  $
  for all $bold(x) in M$, then $f$ is said to have a *conditional minimum* (or *maximum*) at the point $bold(x)^0$ under the given constraints.
] <def:conditional-extremum>

#theorem(name: "Lagrange Multiplier Method")[
  Let $f: D -> bb(R)$ be a function with $n + m$ variables defined on an open set $D subset.eq bb(R)^(n + m)$, and let $bold(Phi): D -> bb(R)^m$ be a mapping, $M = lr({bold(x) in D | bold(Phi)(bold(x)) = bold(0)})$. If:
  + $f in C^1 (D, bb(R))$, $bold(Phi) in C^1 (D, bb(R)^m)$;
  + $"rank"(J bold(Phi)(bold(x)^0)) = m$;
  + $bold(x)^0$ is a conditional extremum point of $f$ on $M$,

  then there exist $lambda_1, lambda_2, dots, lambda_m in bb(R)$ such that
  $
    nabla f(bold(x)^0) + sum_(i=1)^m lambda_i nabla Phi_(i)(bold(x)^0) = bold(0).
  $
] <thm:lagrange-multiplier-method>
// 注：tex 结论写作 "= 0"，因该式为 bb(R)^(n + m) 中的向量等式，改为 bold(0)；tex 中该定理未给出证明，不编造。

= Multiple Integrals // 多重积分

== Multiple Integrals on Bounded Closed Regions // 有界闭区域上的多重积分

_How to define a region with measurable area?_ Generally speaking, there are two approaches to define regions with measurable area:
+ Consider the integral over a closed rectangle, and then extend it to a bounded closed region within the rectangle with the help of characteristic functions;
+ Define that a bounded closed region $D$ is measurable if $forall epsilon > 0$, there exist two polygonal regions $Sigma_1$ and $Sigma_2$ consisting of finite rectangles, such that $Sigma_1 subset D subset Sigma_2$ and the area of $Sigma_2 backslash Sigma_1$ is less than $epsilon$.

=== Definition of Multiple Integral // 多重积分的定义（原 leftbarTitle 非空壳，升级为小节）

Here, we introduce the definition of double integrals using the first approach.

Initially, we define the double integral on a closed interval (rectangle).

#definition(name: "Double Integral on a Closed Interval")[
  Let $I = [a, b] times [c, d]$ be a closed interval in $bb(R)^2$ (i.e., each boundary is parallel to the coordinate axes). Partition $[a, b]$:
  $
    T_x: a = x_0 < x_1 < dots < x_n = b.
  $
  Partition $[c, d]$:
  $
    T_y: c = y_0 < y_1 < dots < y_m = d.
  $
  Two sets of parallel lines $x = x_i , (i = 0, 1, dots, n)$ and $y = y_j , (j = 0, 1, dots, m)$ divide $I$ into $n times m$ subrectangles:
  $
    [x_(i-1), x_i] times [y_(j-1), y_j], quad i = 1, dots, n, quad j = 1, dots, m.
  $

  The union of these $k$ subrectangles forms a partition $T = T_x times T_y = lr({I_1, I_2, dots, I_k})$. For each $bold(xi)^i in I_i , (i = 1, 2, dots, k)$, define the *Riemann sum* (also called a sum of integrals) as:
  $
    sum_(i=1)^k f(bold(xi)^i) v(I_i),
  $
  where $v(I_i)$ is the area of the rectangle $I_i$, i.e., the product of its length and width. Denote:
  $
    lambda = max("diam"(I_1), "diam"(I_2), dots, "diam"(I_k)),
  $
  where $"diam"(I)$ is the diagonal length of the rectangle $I$, and $lambda$ is called the modulus or width of the partition $T$. The points
  $
    bold(xi) = (bold(xi)^1, bold(xi)^2, dots, bold(xi)^k) in I_1 times I_2 times dots times I_k
  $
  are called sampling points for the Riemann sum.

  If there exists $J in bb(R)$, such that $forall epsilon > 0$, there exists $delta > 0$, such that when $lambda < delta$, for all $bold(xi) in I_1 times I_2 times dots times I_k$, we have:
  $
    abs(sum_(i=1)^k f(bold(xi)^i) v(I_i) - J) < epsilon,
  $
  then $f$ is said to be Riemann integrable on $I$, and:
  $
    J = lim_(lambda -> 0) sum_(i=1)^k f(bold(xi)^i) v(I_i) colon.eq
    integral.double_I f(x, y) dif x dif y quad "or" quad
    integral_I f dif v quad "or" quad integral_I f.
  $

  The function $f$ is said to have a double integral on $I$, or simply $f$ is integrable on $I$. Here $f$ is called the integrand, $I$ is called the integration region, and $dif v = dif x dif y$ is called the integration element.
] <def:double-integral-closed-interval>

The defined double integral possesses properties similar to those of single-variable integrals.

On the basis of the above definition, we can extend it to the case of a bounded set.

#definition(name: "Double Integral on a Bounded Set")[
  Let $Omega subset bb(R)^2$ be a bounded set, and $f: Omega -> bb(R)$ a two-dimensional function. Define:
  $
    f_(Omega)(bold(x)) = f_(Omega)(x, y) = cases(
      f(x, y) quad & "if" quad bold(x) = (x, y) in Omega,
      0 quad & "if" quad bold(x) = (x, y) in.not Omega,
    )
  $
  and call this the *zero extension* (or *characteristic function*) of $f$. For any closed interval $I sup Omega$, if $f_(Omega)$ is Riemann integrable on $I$, then $f$ is said to be *Riemann integrable* on $Omega$ (abbreviated as integrable). The integral of $f$ on $Omega$, denoted as:
  $
    integral.double_Omega f(x, y) dif x dif y =
    integral_Omega f dif v = integral_Omega f = integral_Omega f_(Omega) =
    integral.double_I f_(Omega)(x, y) dif x dif y,
  $
  represents the Riemann integral of $f$ on $Omega$.
] <def:double-integral-bounded-set>
// 注：tex 该式积分元素记作大写 "dV"，与前文定义的 dv 不一致，统一为 dif v。

In the above definition, the integral $integral_Omega f$ is independent of the choice of the closed interval $I$ containing $Omega$ (this confirms the consistency of the definition).

It is worth noting that all the definitions and properties of double integrals can be _extended_ to triple integrals and higher-dimensional integrals without excessive inconvenience.

=== About the Second Approach // 关于第二种途径（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Set with Zero Area and Set with Zero Measure (Null Set)")[
  Let $A subset bb(R)^2$. If for any $epsilon > 0$, there exist _finitely many_ closed intervals $I_1, I_2, dots, I_k$ such that:
  $
    union.big_(i=1)^k I_i sup A, quad "and" quad sum_(i=1)^k v(I_i) < epsilon,
  $
  then $A$ is called a *set with zero area*.

  Let $A subset bb(R)^2$. If for any $epsilon > 0$, there exist at most _countably many_ closed intervals $I_1, I_2, dots, I_k, dots$ such that:
  $
    union.big_(i=1)^oo I_i sup A, quad "and" quad sum_(i=1)^oo v(I_i) < epsilon,
  $
  then $A$ is called a *set with zero measure* (*null set*).
] <def:zero-area-null-set>

#definition(name: "Set with Finite Area")[
  Let $Omega subset bb(R)^2$ be a bounded set. If the constant function $1$ is integrable on $Omega$, then $Omega$ is called a *set with finite area*, and the area of $Omega$ is defined as:
  $
    v(Omega) = integral_Omega 1 = integral.double_Omega dif x dif y = integral_I 1_Omega.
  $
] <def:set-finite-area>

Obviously, $Omega$ is a set with zero area if and only if $Omega$ has finite area and $v(Omega) = integral_Omega 1 = 0$.

#proposition(name: "Measurability of Bounded Closed Regions")[
  A bounded closed region $Omega subset bb(R)^2$ is measurable if and only if its boundary $partial Omega$ is a set with zero area.
] <prop:measurable-zero-area-boundary>
// 注：tex 中该命题未加标签，迁移后补 <prop:measurable-zero-area-boundary>；tex 未给出证明，不编造。

In the definition of multiple integrals derived from the second approach, the key point is the division $T$ of the bounded closed region $Omega$ into two polygonal regions $Sigma_1$ and $Sigma_2$. With the above statements, we can see that the division $T$ is implemented by a net of infinitely many curves with zero area.

=== Necessary and Sufficient Conditions for Integrability // 可积性的充要条件（原 leftbarTitle 非空壳，升级为小节）

#proposition(name: "A Necessary and Sufficient Condition for Integrability")[
  Let $f in R(D)$ be a non-negative function. Then $integral.double_D f(x, y) dif x dif y = 0$ if and only if for any continuous point $(x, y) in D$, $f(x, y) = 0$.
] <prop:nonnegative-zero-integral>
// 注：tex 中该命题未加标签，迁移后补 <prop:nonnegative-zero-integral>；tex 未给出证明，不编造。

== Properties of Multiple Integrals // 多重积分的性质

=== Reduction of Double Integral to Iterated Integral // 化二重积分为累次积分（原 leftbarTitle 非空壳，升级为小节）

// 注：tex 定理标签 "thm:Reduction of Double Integral to Iterated Integral on a Closed Interval" 含空格不合法，迁移后改为 <thm:reduction-double-iterated-closed-interval>。
#theorem(name: "Reduction of Double Integral to Iterated Integral on a Closed Interval")[
  Let $f$ be integrable on the closed interval $I = [a, b] times [c, d]$.

  If $forall x in [a, b]$, the integral $phi(x) = integral_c^d f(x, y) dif y$ exists, then $phi$ is integrable on $[a, b]$, and:
  $
    integral.double_I f =
    integral_a^b (integral_c^d f(x, y) dif y) dif x colon.eq
    integral_a^b dif x integral_c^d f(x, y) dif y.
  $

  Similarly, if $forall y in [c, d]$, the integral $psi(y) = integral_a^b f(x, y) dif x$ exists, then $psi$ is integrable on $[c, d]$, and:
  $
    integral.double_I f =
    integral_c^d (integral_a^b f(x, y) dif x) dif y colon.eq
    integral_c^d dif y integral_a^b f(x, y) dif x.
  $
] <thm:reduction-double-iterated-closed-interval>

#note[
  That is, if $f in C(I)$, then the two iterated integrals above both exist, and they are equal to the double integral of $f$ on $I$ (they can exchange the order of integration).
]

On the basis of the above theorem, we can extend it to the case of a bounded region.

// 注：tex 未给出该定理标签，迁移后补 <thm:reduction-double-iterated-bounded-set>；tex "a set with infinite area" 系笔误，改为 finite area；tex 第一式外层为 dy、内层为 dx，与切片 Omega_x（固定 x）的定义矛盾，修正为外层 dx、内层 dy。
#theorem(name: "Reduction of Double Integral to Iterated Integral on a Bounded Set")[
  Let $Omega subset bb(R)^2$ be a set with finite area, and $f: Omega -> bb(R)$ be bounded and continuous, as shown in @fig:double-integral-bounded-set. Denote the vertical projection of $Omega$ onto the $x$-axis as:
  $
    I = lr({x in bb(R) | exists y "such that" (x, y) in Omega}).
  $

  If $forall x in I$, the slice $Omega_x = lr({y in bb(R) | (x, y) in Omega})$ is an interval (possibly reducing to a single point), then:
  $
    integral_Omega f = integral_I dif x integral_(Omega_x) f(x, y) dif y.
  $

  Similarly, denote the vertical projection of $Omega$ onto the $y$-axis as:
  $
    J = lr({y in bb(R) | exists x "such that" (x, y) in Omega}).
  $

  If $forall y in J$, the slice $Omega_y = lr({x in bb(R) | (x, y) in Omega})$ is an interval (possibly reducing to a single point), then:
  $
    integral_Omega f = integral_J dif y integral_(Omega_y) f(x, y) dif x.
  $
] <thm:reduction-double-iterated-bounded-set>

#figure(
  image("img/integral-img.svg", width: 95%),
  caption: [Double integral on a bounded set.],
) <fig:double-integral-bounded-set>
// 注：tex 图片标签 "fig:Double Integral on a Bounded Set" 含空格不合法，迁移后改为 <fig:double-integral-bounded-set>。

In particular, let:
$
  Omega = lr({(x, y) in bb(R)^2 | y_(1)(x) <= y <= y_(2)(x), a <= x <= b}),
$
where the functions $y_1$ and $y_2$ are continuous on $[a, b]$ (@fig:double-integral-bounded-set) and the function $f$ is integrable on $Omega$. If $forall x in [a, b]$, the single-variable integral
$
  integral_(y_(1)(x))^(y_(2)(x)) f(x, y) dif y
$
exists, then:
$
  integral_Omega f = integral_a^b dif x integral_(y_(1)(x))^(y_(2)(x)) f(x, y) dif y.
$
A region of this form is called a *type X region*; similarly, one can define a *type Y region*.

According to #link(<thm:reduction-double-iterated-closed-interval>)[the reduction theorem on a closed interval], we can derive the formula of multiplicative property for double integral.

#theorem(name: "Multiplicative Property of Double Integrals")[
  Let $f in C([a, b])$ and $g in C([c, d])$. Then the function $h(x, y) = f(x) g(y)$ is integrable on the closed interval $I = [a, b] times [c, d]$, and:
  $
    integral.double_I h(x, y) dif x dif y =
    (integral_a^b f(x) dif x)(integral_c^d g(y) dif y).
  $
] <thm:double-integral-product-formula>
// 注：tex 中该定理未给出证明，不编造。

#example(name: "Chebyshev's Integral Inequality")[
  Let $p in R[a, b]$ with $p(x) > 0$ for all $x in [a, b]$, and let $f(x)$ and $g(x)$ have the same monotonicity on $[a, b]$. Prove that
  $
    integral_a^b p(x) f(x) dif x integral_a^b p(x) g(x) dif x <=
    integral_a^b p(x) dif x integral_a^b p(x) f(x) g(x) dif x.
  $
] <ex:chebyshev-integral-inequality>

#proof[
  Let
  $
    I = integral_a^b p(x) dif x integral_a^b p(x) f(x) g(x) dif x -
    integral_a^b p(x) f(x) dif x integral_a^b p(x) g(x) dif x,
  $
  then
  $
    I = integral_a^b integral_a^b p(x) p(y) g(y) (f(y) - f(x)) dif x dif y,
  $
  similarly,
  $
    I = integral_a^b integral_a^b p(x) p(y) g(x) (f(x) - f(y)) dif x dif y.
  $
  Then
  $
    2I = integral_a^b integral_a^b p(x) p(y) (f(x) - f(y)) (g(x) - g(y)) dif x dif y >= 0,
  $
  which implies
  $
    I >= 0.
  $
  The proof is complete.
]
// 注：tex 证明第一式误作 g(y)(f(x) - f(y))（该式实为 -I），末式误作 (g(y) - g(x))(f(x) - f(y))（在 f、g 同单调时 <= 0），均已修正；由 f、g 同单调性知 (f(x) - f(y))(g(x) - g(y)) >= 0，故 I >= 0。

== Calculation of Multiple Integrals // 多重积分的计算

=== Variable Substitution in Multiple Integrals // 多重积分中的变量替换（原 leftbarTitle 非空壳，升级为小节）

#theorem(name: "Change of Variables in Double Integrals")[
  Let $Omega subset bb(R)^2$ be an open set, and let the mapping
  $
    bold(F): Omega -> bb(R)^2, quad (u, v) arrow.bar bold(F)(u, v) = (x(u, v), y(u, v))
  $
  satisfy the following conditions:
  + $bold(F) in C^1 (Omega, bb(R)^2)$;
  + $frac(partial (x, y), partial (u, v)) = det J bold(F)(u, v) != 0, quad bold(p) = (u, v) in Omega$;
  + $bold(F)$ is injective.

  If the set $Delta$ is a set with finite area and $overline(Delta) subset Omega$, and $f$ is continuous on $bold(F)(Omega)$, then $bold(F)(Delta)$ is also a set with finite area, and:
  $
    integral.double_(bold(F)(Delta)) f =
    integral.double_Delta (f compose bold(F)) abs(det J bold(F)),
  $
  i.e.,
  $
    integral.double_(bold(F)(Delta)) f(x, y) dif x dif y =
    integral.double_Delta f(x(u, v), y(u, v)) abs(frac(partial (x, y), partial (u, v))) dif u dif v.
  $
] <thm:variable-substitution-double-integral>
// 注：tex 条件 2 "det JF(u, v) = det JF(p)" 两式冗余（p 即 (u, v)），合并为一式；"i.e." 式中 F(Delta) 未加粗，与定理他处不一致，统一为 bold(F)；tex 未给出证明，不编造。

For triple and higher-dimensional integrals, the variable substitution theorem is similar to the above theorem.

Some common variable substitutions in multiple integrals are as follows:

*Polar Coordinates.*
$
  cases(
    x = r cos theta,
    y = r sin theta,
  )
  quad quad
  cases(
    r = sqrt(x^2 + y^2) quad & r >= 0,
    theta = arctan(y / x) quad & x != 0 "and" theta in [0, 2pi],
  )
$
and
$
  frac(partial (x, y), partial (r, theta)) = r.
$

#figure(
  image("img/polar-coordinates.svg", width: 38%),
  caption: [Polar coordinates.],
) <fig:polar-coordinates>

*Cylindrical Coordinate System.*
$
  cases(
    x = r cos theta,
    y = r sin theta,
    z = z,
  )
  quad quad
  cases(
    r = sqrt(x^2 + y^2) quad & r >= 0,
    theta = arctan(y / x) quad & x != 0 "and" theta in [0, 2pi],
    z = z,
  )
$
and
$
  frac(partial (x, y, z), partial (r, theta, z)) = r.
$
// 注：tex 该式 Jacobian 分母误作 (r, theta, varphi)，与变换变量 (r, theta, z) 不符，已修正为 (r, theta, z)。

#figure(
  image("img/cylindrical-coordinates.svg", width: 48%),
  caption: [Cylindrical coordinate system.],
) <fig:cylindrical-coordinates>

*Spherical Coordinate System.*
$
  cases(
    x = r sin phi.alt cos theta,
    y = r sin phi.alt sin theta,
    z = r cos phi.alt,
  )
  quad quad
  cases(
    r = sqrt(x^2 + y^2 + z^2) quad & r >= 0,
    phi.alt = arccos(z / r) quad & r != 0 "and" phi.alt in [0, pi],
    theta = arctan(y / x) quad & x != 0 "and" theta in [0, 2pi],
  )
$
and
$
  frac(partial (x, y, z), partial (r, theta, phi.alt)) = r^2 sin phi.alt.
$

#figure(
  image("img/spherical-coordinates.svg", width: 48%),
  caption: [Spherical coordinate system.],
) <fig:spherical-coordinates>
// 注：tex 原为柱面+球面合绘的 coordinate.png（未加标签），现按用户要求拆分为三张独立配图，
// 分别置于三种坐标变换公式之后：<fig:polar-coordinates>、<fig:cylindrical-coordinates>、<fig:spherical-coordinates>。

=== Calculation of Double Integrals // 二重积分的计算

#example(name: "A Double Integral in Polar Coordinates")[
  Calculate $I = integral.double_D e^(-(x^2 + y^2)) dif x dif y$,
  where $D$ is the disk $x^2 + y^2 <= R^2$.
] <ex:double-integral-polar>

#solution[
  The region $D$ and the integrand $e^(-(x^2 + y^2))$ are both naturally expressed in polar coordinates.
  Under $x = r cos theta$, $y = r sin theta$,
  the disk becomes $0 <= r <= R$, $0 <= theta <= 2 pi$,
  and the area element is $dif x dif y = r dif r dif theta$.
  Hence
  $
    I = integral_0^(2 pi) dif theta integral_0^R e^(-r^2) r dif r
    = 2 pi dot [-1/2 e^(-r^2)]_0^R
    = pi (1 - e^(-R^2)).
  $
  Passing to the limit $R -> oo$ gives the improper integral
  $integral.double_(bb(R)^2) e^(-(x^2 + y^2)) dif x dif y = pi$,
  which is used in #link(<ex:poisson-integral-gaussian>)[the Poisson integral example] below.
]

#note[
  Polar coordinates are the first choice when the region is a disk, an annulus or a sector,
  or when the integrand contains $x^2 + y^2$ or $y/x$.
]

#example(name: "Swapping the Order of Integration")[
  Calculate $I = integral_0^1 dif x integral_x^1 e^(-y^2) dif y$.
] <ex:swap-order-integration>

#solution[
  The function $e^(-y^2)$ has no elementary antiderivative in $y$,
  so the iterated integral cannot be evaluated in the given order.
  The region of integration is the type X region
  $D = lr({(x, y) in bb(R)^2 | 0 <= x <= 1, x <= y <= 1})$.
  Rewriting it as a type Y region gives
  $D = lr({(x, y) in bb(R)^2 | 0 <= y <= 1, 0 <= x <= y})$.
  Hence
  $
    I = integral_0^1 dif y integral_0^y e^(-y^2) dif x
    = integral_0^1 y e^(-y^2) dif y
    = 1/2 (1 - e^(-1)).
  $
]

*Symmetry shortcuts.* Before any computation, check the following three devices.

- *Odd/even symmetry.* If $D$ is symmetric about the $y$-axis and $f$ is odd in $x$,
  then $integral.double_D f = 0$;
  if $f$ is even in $x$, then $integral.double_D f = 2 integral.double_(D inter {x >= 0}) f$.
  The analogous statements hold for symmetry about the $x$-axis and parity in $y$.
- *Cyclic symmetry.* If $D$ is symmetric about the line $y = x$ (for instance a disk),
  then $integral.double_D f(x, y) = integral.double_D f(y, x)$;
  in particular $integral.double_D x^2 = integral.double_D y^2 = 1/2 integral.double_D (x^2 + y^2)$.
- *Centroid formula.* For a region $D$ with area $S_D$ and centroid $(bar(x), bar(y))$,
  $integral.double_D x = bar(x) S_D$ and $integral.double_D y = bar(y) S_D$.

#example(name: "Symmetry in a Double Integral")[
  Calculate $I = integral.double_D (x + y + x^2 y) dif x dif y$,
  where $D$ is the disk $x^2 + y^2 <= R^2$.
] <ex:double-integral-symmetry>

#solution[
  The disk is symmetric about both coordinate axes.
  + The term $x$ is odd in $x$, so its integral over $D$ vanishes.
  + The term $y$ is odd in $y$, so its integral over $D$ vanishes.
  + For each fixed $x$, the term $x^2 y$ is odd in $y$, so its integral vanishes as well.
  It remains to compute $integral.double_D x^2 dif x dif y$.
  By cyclic symmetry,
  $
    integral.double_D x^2 dif x dif y
    = 1/2 integral.double_D (x^2 + y^2) dif x dif y.
  $
  In polar coordinates the latter is
  $
    1/2 integral_0^(2 pi) dif theta integral_0^R r^2 dot r dif r
    = 1/2 dot 2 pi dot R^4/4
    = (pi R^4)/4.
  $
  Hence $I = (pi R^4)/4$.
]

#example(name: "The Centroid Formula")[
  Calculate $I = integral.double_D x dif x dif y$,
  where $D$ is the disk $(x - 2)^2 + (y - 3)^2 <= 4$.
] <ex:double-integral-centroid>

#solution[
  The centroid of $D$ is $(2, 3)$ and its area is $4 pi$.
  By the centroid formula $integral.double_D x dif x dif y = bar(x) S_D$,
  we get $I = 2 dot 4 pi = 8 pi$ without any integration.
]

*Generalized polar coordinates.* For the ellipse $x^2/a^2 + y^2/b^2 <= 1$,
use the substitution $x = a r cos theta$, $y = b r sin theta$,
whose Jacobian is $frac(partial (x, y), partial (r, theta)) = a b r$,
with $0 <= r <= 1$, $0 <= theta <= 2 pi$.

#example(name: "Generalized Polar Coordinates")[
  Calculate $I = integral.double_D (1 - x^2/a^2 - y^2/b^2) dif x dif y$,
  where $D$ is the ellipse $x^2/a^2 + y^2/b^2 <= 1$.
] <ex:generalized-polar-coordinates>

#solution[
  Under the substitution above, $D$ becomes the unit disk and the integrand becomes $1 - r^2$.
  Hence
  $
    I = integral_0^(2 pi) dif theta integral_0^1 (1 - r^2) a b r dif r
    = 2 pi a b dot 1/4
    = (pi a b)/2.
  $
  As a check, taking the integrand $1$ gives the area of the ellipse:
  $integral.double_D 1 dif x dif y = 2 pi a b integral_0^1 r dif r = pi a b.$
]

=== Calculation of Triple Integrals // 三重积分的计算（原 leftbarTitle 非空壳，升级为小节）

#example(name: "Triple Integral of a Cone")[
  Calculate $I = integral.triple_Omega z^2 dif x dif y dif z$, where $Omega$ is the cone defined by $z^2 = frac(h^2, R^2) (x^2 + y^2)$ and $z = h$ (@fig:cone).
] <ex:triple-integral-cone>
// 注：tex 例题标签 "eg:Triple Integral of Cone" 含空格不合法，迁移后改为 <ex:triple-integral-cone>；tex 未给出解答，不编造。

#figure(
  image("img/cone.svg", width: 40%),
  caption: [Cone example.],
) <fig:cone>
// 注：tex 图片标签 "fig:Cone" 含空格不合法，迁移后改为 <fig:cone>。

#example(name: "Project Method Example")[
  Calculate $I = integral.triple_Omega x y dif x dif y dif z$, where $Omega$ is the region defined by $0 <= z <= x y$, $0 <= y <= 1 - x$, $0 <= x <= 1$ (@fig:project-method-example).
] <ex:project-method-example>
// 注：tex 例题/图片标签含空格不合法，迁移后改为 <ex:project-method-example> / <fig:project-method-example>；tex 未给出解答，不编造。

#figure(
  image("img/project-method-example.svg", width: 40%),
  caption: [Project method example.],
) <fig:project-method-example>

With the help of the examples above, we can derive *two methods for calculating triple integrals*.

*First 2 then 1 (Section Method).* Fix one variable (e.g., $z$), first perform a double integral over the other two variables (e.g., $x, y$) on the "section region" corresponding to the fixed variable, and then perform a definite integral over the fixed variable ($z$) within its range of values.

This method is convenient when the area of the section region is easy to calculate, or when the integrand is only related to the "later-integrated variable" (e.g., only related to $z$).

In #link(<ex:triple-integral-cone>)[the cone example], the following steps are taken:

+ Determine the range of $z$: $z in [0, h]$.
+ Determine the section region $D_z$: for a fixed $z$, $D_z$ is the region on the $x y$-plane satisfying $frac(h^2, R^2) (x^2 + y^2) <= z^2$, which is a circle with radius $frac(R, h) z$.
+ Split the integral:
  $
    I = integral_0^h (integral.double_(D_z) z^2 dif x dif y) dif z.
  $
  Since $z^2$ is independent of $x$ and $y$, it can be factored out: $I = integral_0^h z^2 (integral.double_(D_z) dif x dif y) dif z$.
+ Calculate the double integral (area of the section):
  $
    integral.double_(D_z) dif x dif y = pi (frac(R, h) z)^2 = pi frac(R^2, h^2) z^2.
  $
+ Calculate the definite integral:
  $
    I = integral_0^h z^2 dot pi frac(R^2, h^2) z^2 dif z = frac(pi R^2 h^3, 5).
  $

*First 1 then 2 (Project Method).* Fix two variables (e.g., $x, y$), first perform a definite integral over the third variable (e.g., $z$) on the "vertical line segment" corresponding to the fixed variables, and then perform a double integral over the fixed two variables ($x, y$) on their "projection region".

This method is convenient when the projection region of the integral region on a certain coordinate plane (e.g., the $x y$-plane) is easy to determine, and the upper and lower limits of a single variable (e.g., $z$) can be easily expressed by the other two variables.

In #link(<ex:project-method-example>)[the project method example], the following steps are taken:

+ Determine the projection region $D_(x y)$: $D_(x y)$ is the region on the $x y$-plane bounded by $x + y <= 1$, $x >= 0$, and $y >= 0$, which can be expressed as $0 <= x <= 1$ and $0 <= y <= 1 - x$.
+ Determine the range of $z$: $z in [0, x y]$ (since $z$ is bounded below by $z = 0$ and above by $z = x y$).
+ Split the integral:
  $
    I = integral.double_(D_(x y)) (integral_0^(x y) x y dif z) dif x dif y,
  $
  split the double integral on $D_(x y)$ as $I = integral_0^1 dif x integral_0^(1 - x) dif y integral_0^(x y) x y dif z$. (Since $x y$ is independent of $z$, it can be factored out without affecting the integral: $I = integral_0^1 dif x integral_0^(1 - x) x y dif y integral_0^(x y) dif z$.)
+ Calculate the inner integral (with respect to $z$):
  $
    integral_0^(x y) x y dif z = x y dot integral_0^(x y) dif z = x y dot z bar_0^(x y) = x y dot x y = x^2 y^2.
  $
+ Calculate the middle integral (with respect to $y$): substitute the result of the inner integral,
  $
    integral_0^(1 - x) x^2 y^2 dif y = x^2 dot frac(y^3, 3) bar_0^(1 - x) = frac(x^2 (1 - x)^3, 3).
  $
+ Calculate the outer integral (with respect to $x$): substitute the result of the middle integral:
  $
    integral_0^1 frac(x^2 (1 - x)^3, 3) dif x & = frac(1, 3) integral_0^1 (x^2 - 3 x^3 + 3 x^4 - x^5) dif x \
    & = frac(1, 3) (frac(x^3, 3) - frac(3 x^4, 4) + frac(3 x^5, 5) - frac(x^6, 6) bar_0^1) \
    & = frac(1, 3) (frac(1, 3) - frac(3, 4) + frac(3, 5) - frac(1, 6)) \
    & = frac(1, 180).
  $

Some tips for choosing between the two methods (take the two examples above as reference):

#tex-table(
  ([First 2 then 1 (Section Method)], [First 1 then 2 (Project Method)]),
  ([Section area $D_z$ is easy to calculate], [Projection region $D_(x y)$ is easy to determine]),
  (
    [Integrand is only related to $z$],
    [Upper and lower limits of $z$ can be easily expressed by the other two variables $x, y$],
  ),
)
// 注：tex 表格末行第二列漏 "of"（"Upper and lower limits z"），已补。

#example(name: "A Triple Integral in Spherical Coordinates")[
  Calculate $I = integral.triple_Omega (x^2 + y^2 + z^2) dif V$,
  where $Omega$ is the ball $x^2 + y^2 + z^2 <= R^2$.
] <ex:triple-integral-spherical>

#solution[
  In spherical coordinates $x = r sin phi.alt cos theta$, $y = r sin phi.alt sin theta$, $z = r cos phi.alt$,
  the ball is $0 <= r <= R$, $0 <= phi.alt <= pi$, $0 <= theta <= 2 pi$,
  and the volume element is $dif V = r^2 sin phi.alt dif r dif phi.alt dif theta$.
  The integrand becomes $r^2$, hence
  $
    I = integral_0^(2 pi) dif theta integral_0^pi sin phi.alt dif phi.alt integral_0^R r^4 dif r
    = 2 pi dot 2 dot R^5/5
    = (4 pi R^5)/5.
  $
]

#example(name: "A Region between a Cone and a Sphere")[
  Calculate $I = integral.triple_Omega z dif V$,
  where $Omega$ is the region above the cone $z = sqrt(x^2 + y^2)$
  and inside the sphere $x^2 + y^2 + z^2 <= R^2$.
] <ex:triple-integral-cone-sphere>

#solution[
  In spherical coordinates the cone $z = sqrt(x^2 + y^2)$ is given by $phi.alt = pi/4$,
  and the sphere by $r = R$.
  Hence
  $
    I = integral_0^(2 pi) dif theta integral_0^(pi/4) sin phi.alt dif phi.alt integral_0^R r cos phi.alt dot r^2 dif r
    = 2 pi dot (integral_0^(pi/4) sin phi.alt cos phi.alt dif phi.alt) dot R^4/4
    = 2 pi dot 1/4 dot R^4/4
    = (pi R^4)/8.
  $
]

A rough guide for choosing coordinates is collected below.

#tex-table(
  ("Situation", "Recommended coordinates"),
  ([Disk, annulus, sector; integrand contains $x^2 + y^2$ or $y/x$], [Polar coordinates]),
  ([Cylinder, cone, paraboloid of revolution; integrand contains $x^2 + y^2$], [Cylindrical coordinates]),
  ([Ball, spherical shell, cone; integrand contains $x^2 + y^2 + z^2$], [Spherical coordinates]),
  ([Ellipse, ellipsoid], [Generalized polar / spherical coordinates]),
  ([Rectangle, triangle, polygon], [Cartesian coordinates]),
)

#example(name: "Volume Bounded by a Sphere and a Cylinder")[
  Find the volume of the region bounded by the half *Viviani's curve*: the sphere $x^2 + y^2 + z^2 <= a^2$ and the cylinder $x^2 + y^2 <= a x$ ($a > 0$), as shown in @fig:viviani.
]
// 注：tex 该例题无标题、未给出解答，不编造。

#figure(
  image("img/viviani.svg", width: 70%),
  caption: [Viviani's curve.],
) <fig:viviani>
// 注：tex 该图无 caption 与标签，迁移后补 caption 与 <fig:viviani>；原位图重绘为脚本绘制 SVG（scripts/viviani.py）。

#solution[
  Use cylindrical coordinates $x = r cos theta$, $y = r sin theta$, $z = z$.
  The cylinder $x^2 + y^2 <= a x$ becomes $r^2 <= a r cos theta$,
  i.e. $0 <= r <= a cos theta$ with $-pi/2 <= theta <= pi/2$,
  while the sphere gives $-sqrt(a^2 - r^2) <= z <= sqrt(a^2 - r^2)$.
  Hence the volume is
  $
    V = integral_(-pi/2)^(pi/2) dif theta integral_0^(a cos theta) r dif r integral_(-sqrt(a^2 - r^2))^(sqrt(a^2 - r^2)) dif z
    = 2 integral_(-pi/2)^(pi/2) dif theta integral_0^(a cos theta) r sqrt(a^2 - r^2) dif r.
  $
  The inner integral evaluates to
  $
    integral_0^(a cos theta) r sqrt(a^2 - r^2) dif r
    = [-1/3 (a^2 - r^2)^(3/2)]_0^(a cos theta)
    = a^3/3 (1 - abs(sin theta)^3),
  $
  so
  $
    V = (2 a^3)/3 integral_(-pi/2)^(pi/2) (1 - abs(sin theta)^3) dif theta
    = (2 a^3)/3 (pi - 4/3)
    = (2 pi a^3)/3 - (8 a^3)/9.
  $
]

A standard pipeline for computing a multiple integral:

1. *Inspect symmetry.* Kill zero terms by odd/even parity, use cyclic symmetry or the centroid formula.
2. *Choose coordinates.* Match the region and the integrand (see the table above).
3. *Determine the region.* Write the region as inequalities in the chosen coordinates.
4. *Reduce to iterated integrals.* For triple integrals decide between the section method and the projection method.
5. *Evaluate from the inside out.* Apply the one-variable integration rules at each stage.

#caution(title: "Common Mistakes in Multiple Integrals")[
  - Forgetting the Jacobian factor: $r$ in polar and cylindrical coordinates, $r^2 sin phi.alt$ in spherical coordinates.
  - Writing inconsistent limits when swapping the order of integration; redraw the region first.
  - Applying symmetry without checking both the symmetry of the region and the parity of the integrand.
  - Confusing the spherical angle: the cone $z = sqrt(x^2 + y^2)$ corresponds to $phi.alt = pi/4$, not $pi/2$.
]

== Improper Multiple Integrals // 反常多重积分

Improper multiple integrals can also be classified into two types: infinite integrals and defective integrals.

#definition(name: "Infinite Multiple Integral")[
  Let $D subset bb(R)^2$ be an unbounded region, whose boundary consists of finite or countably many smooth curves, and $f: D -> bb(R)$ be a function which is integrable on any measurable bounded closed set $D' subset D$. If there exists an increasing sequence of bounded closed regions $lr({D_k})$ such that
  $
    D_1 subset D_2 subset dots subset D_k subset dots, quad
    union.big_(k=1)^oo D_k = D,
  $
  which is called an *exhaustion* of $D$, and for each $k$ the integral $I(D_k) = integral.double_(D_k) f$ exists, and the limit
  $
    I = lim_(k -> oo) I(D_k)
  $
  exists, then $I$ is called the *improper multiple integral* of $f$ on $D$, denoted as
  $
    I = integral.double_D f = lim_(k -> oo) integral.double_(D_k) f.
  $
] <def:infinite-multiple-integral>
// 注：tex 中该定义未加标签，迁移后补 <def:infinite-multiple-integral>。

#note[
  There are also other ways to define improper multiple integrals, such as using limit definitions based on the distance to infinity. They are equivalent to the above definition.
]

#theorem(name: "Absolute Convergence of Improper Multiple Integrals")[
  An improper multiple integral is integrable if and only if it is absolutely integrable.
] <thm:improper-multiple-absolute-convergence>
// 注：tex 中该定理未加标签与证明，迁移后补标签，证明暂留空，不编造。

#note(
  title: [Absolute versus conditional convergence in one and several variables],
)[
  This theorem reveals a genuine difference between one-dimensional and multi-dimensional improper integrals, and it is worth emphasizing because the statement runs counter to the intuition built in the one-dimensional theory.

  For improper integrals on $bb(R)$, absolute convergence and (conditional) convergence are two distinct notions: for example, $integral_1^oo (sin x)/x dif x$ converges, yet its absolute value diverges. In several variables, however, the theorem asserts that the two notions coincide: an improper multiple integral converges precisely when it converges absolutely, so *conditional convergence can never occur*.

  The heuristic reason is that one-dimensional conditional convergence relies essentially on a *specific order* in which the domain is exhausted (the cancellation between the positive and the negative parts is arranged along the single direction of the real line). For a domain in $bb(R)^n$ there is no canonical order of exhaustion: convergence must hold regardless of how the domain is enlarged, and this order-independence forces the positive and the negative parts each to be integrable, which is exactly absolute convergence.
]


#theorem(name: "Reduction of Improper Double Integrals to Iterated Integrals")[
  Let $f(x, y)$ be continuous on $D = [a, +oo) times [c, +oo)$. If both iterated integrals
  $
    integral_a^(+oo) dif x integral_c^(+oo) f(x, y) dif y quad "and" quad integral_a^(+oo) dif x integral_c^(+oo) abs(f(x, y)) dif y
  $
  exist, then $f$ is integrable in the improper sense on $D$, and
  $ integral.double_(D) f(x, y) dif x dif y = integral_a^(+oo) dif x integral_c^(+oo) f(x, y) dif y. $
] <thm:improper-double-iterated>

#proof[
  Write $G(x) = integral_c^(+oo) abs(f(x, y)) dif y$ (convergent for every $x$ by hypothesis) and $M = integral_a^(+oo) G(x) dif x < oo$.

  + *The absolute value integral exists and equals $M$.* For the rectangular exhaustion $D_(A, B) = [a, A] times [c, B]$ with $A > a$, $B > c$, the reduction theorem on bounded closed rectangles gives
    $ integral.double_(D_(A, B)) abs(f(x, y)) dif x dif y = integral_a^A dif x integral_c^B abs(f(x, y)) dif y, $
    whose right-hand side is nondecreasing in each of $A$ and $B$ and bounded by $M$; letting first $B -> +oo$ and then $A -> +oo$ shows that its supremum equals $M$. Hence $integral.double_D abs(f) dif x dif y$ exists and equals $M$ (since $abs(f) >= 0$, the value is independent of the chosen exhaustion).

  + *Integrability of $f$.* Since $f$ is absolutely integrable on $D$, #link(<thm:improper-multiple-absolute-convergence>)[the absolute convergence theorem] shows that $f$ itself is integrable in the improper sense on $D$.

  + *Identification with the iterated integral.* By the reduction theorem on rectangles and the triangle inequality,
    $
      abs(integral.double_D f dif x dif y - integral_a^A dif x integral_c^B f dif y) <= M - integral.double_(D_(A, B)) abs(f) dif x dif y -> 0 quad (A, B -> +oo),
    $
    while on the other hand
    $
      abs(integral_a^(+oo) dif x integral_c^(+oo) f dif y - integral_a^A dif x integral_c^B f dif y)
      & <= integral_A^(+oo) dif x integral_c^(+oo) abs(f) dif y + integral_a^A dif x integral_B^(+oo) abs(f) dif y \
      & <= integral_A^(+oo) G(x) dif x + M - integral.double_(D_(A, B)) abs(f) dif x dif y -> 0,
    $
    since the tail of the convergent integral $M$ and the defect $M - integral.double_(D_(A, B)) abs(f) dif x dif y$ both tend to $0$. Comparing the two estimates yields the asserted equality.
]

This result, combined with the same argument with the roles of $x$ and $y$ exchanged, also yields the equality of the two iterated integrals. Compare #link(<thm:infinite-infinite-interchange>)[the interchange theorem on an unbounded rectangle], which treats the same problem under inner-closed uniform convergence instead of absolute convergence, and can therefore also handle conditionally convergent iterated integrals.

#example(name: "Poisson Integral")[
  Calculate
  $
    integral.double_(bb(R)^2) e^(-(x^2 + y^2)) dif x dif y,
  $
  and find the value of the Poisson integral
  $
    integral_(-oo)^(+oo) e^(-x^2) dif x.
  $
] <ex:poisson-integral-gaussian>
// 注：tex 中该例题未给出解答；以下解答为按 P2 计划补全。

#solution[
  First evaluate the double integral in polar coordinates:
  $
    integral.double_(bb(R)^2) e^(-(x^2 + y^2)) dif x dif y
    = integral_0^(2 pi) dif theta integral_0^oo e^(-r^2) r dif r
    = 2 pi dot 1/2
    = pi.
  $
  On the other hand, by the multiplicative property of double integrals on rectangles (used here in the improper sense, in accordance with #link(<thm:improper-double-iterated>)[the reduction theorem for improper double integrals]),
  $
    integral.double_(bb(R)^2) e^(-(x^2 + y^2)) dif x dif y
    = (integral_(-oo)^(+oo) e^(-x^2) dif x)(integral_(-oo)^(+oo) e^(-y^2) dif y)
    = (integral_(-oo)^(+oo) e^(-x^2) dif x)^2.
  $
  Equating the two expressions and noting that the single integral is positive yields
  $
    integral_(-oo)^(+oo) e^(-x^2) dif x = sqrt(pi).
  $
]

// --- Part V: 几何应用与高级积分（决策③：ch14–16） ---
#part("Calculus Applications in Several Variables") // 多元微积分的应用
// B14: ch14 Introduction to Curve and Surface Theory（曲线与曲面论导论，决策①改章名）
= Introduction to Curve and Surface Theory // 曲线与曲面论导论
// 注（P1-2）：原章名 "Introduction to Surface Theory"，因本章混入曲线内容（弧长、曲率），
// 按 §3.4 决策①改名为 "Introduction to Curve and Surface Theory"，与 Preface 表述对齐。

== Parameterization of Surface // 参数化曲面

#definition(name: "Parameterization of Surface")[
  Let $Delta$ be an open subset in $bb(R)^s$, and $bold(r): Delta -> bb(R)^n$ be a mapping, where
  $
    bold(u) = (u_1, u_2, dots, u_s) -> bold(x)(bold(u)) = (x_1 (u_1, u_2, dots, u_s), x_2 (u_1, u_2, dots, u_s), dots, x_n (u_1, u_2, dots, u_s)).
  $
  Then $M = bold(r)(Delta) = {bold(r)(bold(u)) | bold(u) in Delta}$ is called an $s$-dimensional *surface (patch)*, and $bold(r)(bold(u))$ is referred to as the parameterization of $M$.

  When $bold(r)(bold(u)) in C^k$ ($k >= 0$), $bold(r)$ or $M$ is called an $s$-dimensional $C^k$ surface.

  If $bold(r) in C^k$ ($k >= 1$), $bold(r)$ or $M$ is called an *$s$-dimensional $C^k$ smooth surface*.

  When
  $
    "rank"(bold(r)'_1 (bold(u)^0), bold(r)'_2 (bold(u)^0), dots, bold(r)'_s (bold(u)^0)) = "rank" mat(
      frac(partial r_1, partial u_1), dots.c, frac(partial r_1, partial u_s);
      dots.v, dots.down, dots.v;
      frac(partial r_n, partial u_1), dots.c, frac(partial r_n, partial u_s),
    )_(bold(u)^0) = s,
  $
  we call $bold(u)^0$ or $bold(r)(bold(u)^0)$ a *regular point* of the surface $M$. Otherwise, it is called a *singular point*.

  If every point of $M$ is a regular point, then $M$ is called an *$s$-dimensional $C^k$ regular surface*.

  At regular points, ${bold(r)'_1, dots, bold(r)'_s}$ are linearly independent.
] <def:surface-parameterization>
// 注：tex 标签 "def:Parameterization of Surface" 含空格，迁移时改名为 def:surface-parameterization。

When $s = 1$, $t$ represents the parameter, a one-dimensional surface is commonly referred to as a *curve*. Considering a $C^k$ ($k >= 1$) curve $bold(r)(t)$, we have
$ bold(r)'(t) = (r_1' (t), r_2' (t), dots, r_n' (t)). $
If $bold(r)(t)$ is a regular point, then
$ "rank"(bold(r)'(t)) = "rank"(r_1' (t), r_2' (t), dots, r_n' (t)) = 1, $
which is equivalent to $bold(r)'(t) != 0$, which means $r_1' (t), r_2' (t), dots, r_n' (t)$ are not all zero.

We refer to $bold(r)'(t)$ as the *tangent vector* of the curve $bold(r)(t)$ at point $t$. When $t$ varies, a tangent vector field along the curve $bold(r)(t)$ is obtained. If $bold(r)(t)$ is a regular curve, $frac(bold(r)'(t), norm(bold(r)'(t)))$ is the unit tangent vector field along the curve $bold(r)(t)$. It should be emphasized that $bold(r)'(t)$ or $frac(bold(r)'(t), norm(bold(r)'(t)))$ always points in the direction of increasing parameter $t$.

== Tangent Space and Normal Space // 切空间与法空间

#definition(name: "Tangent Space and Normal Space")[
  Let $M$ be an $s$-dimensional smooth surface in $bb(R)^n$ defined above, and $bold(u)^0$ be a regular point of $M$. The *tangent space* of $M$ at point $bold(r)(bold(u)^0)$ is the linear space spanned by $s$ tangent vectors:
  $ T_(bold(u)^0) M = "span"{bold(r)'_1 (bold(u)^0), bold(r)'_2 (bold(u)^0), dots, bold(r)'_s (bold(u)^0)}. $
  Accordingly, the *normal space* of $M$ at point $bold(r)(bold(u)^0)$ is the orthogonal complement of the tangent space:
  $ N_(bold(u)^0) M = (T_(bold(u)^0) M)^perp. $
] <def:tangent-normal-space>
// 注：tex 中该定义无标签，迁移时补加。

Some special cases of tangent space and normal space expressions are given below:

=== Curve // 曲线的切线与法平面

When $n = 3, s = 1$, $M$ is a curve in three-dimensional space.

+ If the curve is parameterized as
  $ bold(r)(t) = (x(t), y(t), z(t)), quad t in I subset.eq bb(R), $
  at the regular point $bold(r)(t^0) = (x(t^0), y(t^0), z(t^0))$, the tangent line and normal plane are:
  $
    T_(t^0) M = "span"{bold(r)'(t^0)}: quad frac(x - x(t^0), x' (t^0)) = frac(y - y(t^0), y' (t^0)) = frac(z - z(t^0), z' (t^0)),
  $
  $
    N_(t^0) M: quad & x' (t^0)(x - x(t^0)) + y' (t^0)(y - y(t^0)) + z' (t^0)(z - z(t^0)) = 0 \
                    & <=> quad bold(r)'(t^0) dot (bold(r) - bold(r)(t^0)) = 0.
  $

+ If the curve is described by the system
  $ cases(F(x, y, z) = 0, G(x, y, z) = 0) $
  and the regular point is $bold(x)^0 = (x^0, y^0, z^0)$. For the Jacobian matrix
  $
    J = mat(
      F_x (bold(x)^0), F_y (bold(x)^0), F_z (bold(x)^0);
      G_x (bold(x)^0), G_y (bold(x)^0), G_z (bold(x)^0),
    ),
  $
  since $"rank" J = 2$, without loss of generality, assume
  $
    frac(partial (F, G), partial (y, z)) = mat(
      delim: "|",
      F_y (bold(x)^0), F_z (bold(x)^0);
      G_y (bold(x)^0), G_z (bold(x)^0),
    ) != 0.
  $
  By #link(<thm:implicit-mapping-theorem>)[the implicit mapping theorem], we can express
  $ y = f(x), quad z = g(x), quad x in U(x^0) subset.eq bb(R). $
  Then
  $
    f' (x^0) = frac(frac(partial (F, G), partial (z, x))(bold(x)^0), frac(partial (F, G), partial (y, z))(bold(x)^0)), quad
    g' (x^0) = frac(frac(partial (F, G), partial (x, y))(bold(x)^0), frac(partial (F, G), partial (y, z))(bold(x)^0)).
  $
  Therefore, the tangent line and normal plane at point $bold(x)^0$ are:
  $
    T_(x^0) M: quad frac(x - x^0, 1) = frac(y - y^0, f' (x^0)) = frac(z - z^0, g' (x^0))
    <=> frac(x - x^0, frac(partial (F, G), partial (y, z))(bold(x)^0)) = frac(y - y^0, frac(partial (F, G), partial (z, x))(bold(x)^0)) = frac(z - z^0, frac(partial (F, G), partial (x, y))(bold(x)^0)),
  $
  $
    N_(x^0) M: quad frac(partial (F, G), partial (y, z))(bold(x)^0)(x - x^0) + frac(partial (F, G), partial (z, x))(bold(x)^0)(y - y^0) + frac(partial (F, G), partial (x, y))(bold(x)^0)(z - z^0) = 0.
  $

=== Surface // 曲面的切平面与法线

When $n = 3, s = 2$, $M$ is a surface in three-dimensional space.

+ If the surface can be described explicitly as
  $ z = f(x, y), quad (x, y) in D subset.eq bb(R)^2, $
  at the regular point $overline(bold(x))^0 = (x^0, y^0, z^0)$ ($bold(x)^0 = (x^0, y^0)$), the tangent plane and normal line are:
  $ T_(bold(x)^0) M: quad z - z^0 = f_x (bold(x)^0)(x - x^0) + f_y (bold(x)^0)(y - y^0), $
  $ N_(bold(x)^0) M: quad frac(x - x^0, f_x (bold(x)^0)) = frac(y - y^0, f_y (bold(x)^0)) = frac(z - z^0, -1), $
  where the expression of $T_(bold(x)^0) M$ is derived from the total differential of $z = f(x, y)$ at point $bold(x)^0$:
  $ dif z = f_x (bold(x)^0) dif x + f_y (bold(x)^0) dif y. $

+ If the surface is parameterized as
  $ bold(r)(u, v) = (x(u, v), y(u, v), z(u, v)), quad (u, v) in D subset.eq bb(R)^2, $
  let $overline(bold(x))^0 = (x^0, y^0, z^0)$ be a regular point, and let $(u^0, v^0)$ be the corresponding parameters, i.e. $bold(r)(u^0, v^0) = overline(bold(x))^0$. For the Jacobian matrix
  $
    J = mat(
      x_u bar_((u^0, v^0)), x_v bar_((u^0, v^0));
      y_u bar_((u^0, v^0)), y_v bar_((u^0, v^0));
      z_u bar_((u^0, v^0)), z_v bar_((u^0, v^0)),
    ),
  $
  since $"rank" J = 2$, without loss of generality, assume
  $
    frac(partial (x, y), partial (u, v)) bar_((u^0, v^0)) = mat(
      delim: "|",
      x_u bar_((u^0, v^0)), x_v bar_((u^0, v^0));
      y_u bar_((u^0, v^0)), y_v bar_((u^0, v^0)),
    ) != 0.
  $
  By #link(<thm:inverse-mapping-theorem>)[the inverse mapping theorem], the system
  $ cases(x = x(u, v), y = y(u, v)) $
  admits an inverse mapping in a neighborhood of $(u^0, v^0)$:
  $ cases(u = u(x, y), v = v(x, y)) $
  with $u(x^0, y^0) = u^0$ and $v(x^0, y^0) = v^0$. Then we obtain the explicit representation of the surface:
  $ z = z(u(x, y), v(x, y)). $
  Therefore, the tangent plane and normal line at point $overline(bold(x))^0$ are:
  $
    T_(bold(x)^0) M: quad frac(partial (y, z), partial (u, v)) bar_((u^0, v^0))(x - x^0) + frac(partial (z, x), partial (u, v)) bar_((u^0, v^0))(y - y^0) + frac(partial (x, y), partial (u, v)) bar_((u^0, v^0))(z - z^0) = 0,
  $
  $
    N_(bold(x)^0) M: quad frac(x - x^0, frac(partial (y, z), partial (u, v)) bar_((u^0, v^0))) = frac(y - y^0, frac(partial (z, x), partial (u, v)) bar_((u^0, v^0))) = frac(z - z^0, frac(partial (x, y), partial (u, v)) bar_((u^0, v^0))).
  $

== Intrinsic Geometry // 内在几何
// 注：tex 首句 "This two sections" 语法笔误已修正为 "These two sections"。

These two sections will introduce the first and second fundamental forms of surfaces, which can be all generalized to higher-dimensional manifolds; here, we only discuss the case of two-dimensional surfaces in three-dimensional space.

Let $Delta subset bb(R)^2$ be an open set, and $bold(r): Delta -> bb(R)^3$ be a $C^k$ ($k >= 2$) smooth regular surface parameterization, $M = bold(r)(Delta)$, where $bold(u) = (u, v) -> bold(r)(u, v) = (x(u, v), y(u, v), z(u, v))$. We can obtain that:

+ $bold(r) in C^k (Delta, bb(R)^3)$;
+ For any $p = (u, v) in Delta$, write $bold(r)_u$ and $bold(r)_v$ for the partial derivatives of $bold(r)$ with respect to $u$ and $v$:
  $
    bold(r)_u (u, v) = lr((frac(partial x, partial u), frac(partial y, partial u), frac(partial z, partial u))), quad
    bold(r)_v (u, v) = lr((frac(partial x, partial v), frac(partial y, partial v), frac(partial z, partial v))).
  $
  Then $"rank"(bold(r)_u (u, v), bold(r)_v (u, v)) = 2$, that is, $bold(r)_u (u, v)$ and $bold(r)_v (u, v)$ are linearly independent.

At this time, the tangent space $T_p M = "span"(bold(r)_u (u, v), bold(r)_v (u, v))$, which is a subspace of $bb(R)^3$. Hence, it inherits the inner product from $bb(R)^3$.

The first fundamental form is the metric that a surface inherits from its ambient Euclidean space $bb(R)^3$. It is essentially a symmetric positive-definite bilinear form defined on the tangent space, which allows us to _measure lengths, angles, and areas on the surface_.

#definition(name: "First Fundamental Form")[
  In the above conditions, for any point $p = (u, v) in Delta$, the *first fundamental form* of the surface $M$ at point $p$ is defined as: for any tangent vectors $bold(w)_1, bold(w)_2 in T_p M$,
  $ upright(I)_p (bold(w)_1, bold(w)_2) colon.eq bold(w)_1 dot bold(w)_2, $
  which is a symmetric positive-definite bilinear form on the tangent space $T_p M$. This form is also called the *Riemann metric* or *metric tensor*, denoted as $upright(I)_p$ or $g_p$.
] <def:first-fundamental-form>
// 注：tex 中 "Riemann metric of metric tensor" 的 "of" 为笔误，已修正为 "or"。

For convenience, we express $upright(I)_p$ in the basis ${bold(r)_u, bold(r)_v}$ of the tangent space $T_p M$. Define:
$
  & E(u, v) := upright(I)_p (bold(r)_u, bold(r)_u) = bold(r)_u dot bold(r)_u = norm(bold(r)_u)^2, \
  & F(u, v) := upright(I)_p (bold(r)_u, bold(r)_v) = bold(r)_u dot bold(r)_v, \
  & G(u, v) := upright(I)_p (bold(r)_v, bold(r)_v) = bold(r)_v dot bold(r)_v = norm(bold(r)_v)^2,
$
which are called the *Gauß coefficients*.

Then the matrix representation of the first fundamental form $upright(I)_p$ under the basis ${bold(r)'_u, bold(r)'_v}$ is
$ upright(I)_p = mat(E, F; F, G), $
which is symmetric and positive-definite.

The quadratic form corresponding to this bilinear form is also commonly called the first fundamental form, denoted as $dif s^2$. For a tangent vector $bold(w) in T_p M$, it represents the square of the length of that vector:
$ dif s^2 := upright(I)_p (bold(w), bold(w)) = norm(bold(w))^2. $
If $bold(w)$ is the tangent vector to the curve $gamma(t) = bold(r)(u(t), v(t))$, given by $gamma'(t) = bold(r)_u u' (t) + bold(r)_v v' (t)$, then $dif s^2$ is conventionally written as
$ dif s^2 = E dif u^2 + 2F dif u dif v + G dif v^2. $
Here, $dif u$ and $dif v$ are the coordinates under the basis ${dif u, dif v}$, representing the components of the tangent vector $(u', v')$. This is a long-standing notation, and strictly speaking, it represents the value of the quadratic form on the vector $(u', v')$.

=== Arc Length // 弧长

#definition(name: "Arc Length")[
  Let $C = overparen(A B)$ be a curve in the $bb(R)^2$ plane (or in $bb(R)^3$ space, even in a higher-dimensional Euclidean space), take any partition $A = P_0, P_1, dots, P_n = B$, which divides the curve $C$ into $n$ segments, denoted as $T$. Then connect every two adjacent points $P_(i-1)$ and $P_i$ with a straight line segment, obtaining $n$ chords $overline(P_(i-1) P_i)$ ($i = 1, 2, dots, n$), which in turn form an inscribed polygonal line of $C$. Let
  $ norm(T) = max_(1 <= i <= n) norm(P_(i-1) P_i), quad s_T = sum_(i=1)^n norm(P_(i-1) P_i). $
  If the limit
  $ lim_(norm(T) -> 0) s_T = s, $
  namely,
  $ forall epsilon > 0, exists delta > 0 "s.t." forall T (norm(T) < delta): abs(s_T - s) < epsilon, $
  and the limit is independent of the choice of partition $T$, then $C$ is said to be *rectifiable*, and the limit $s$ is called the *arc length* of the curve $C$.
] <def:rectifiable-curve>
// 注：tex 中两处 footnote（模板不支持脚注）已并入定义正文（括号补充）与下述定理；
// 2026-10-11：ch06 应用章的同名定义与定理（def:arc-length、thm:rectifiable-condition）已按用户裁决删除，
// 本节成为全库唯一定义（含分割独立性条件），Glossary 索引已改指本节标签。

#theorem(name: "Sufficient Condition for Rectifiability of Curves")[
  Let the curve $C$ in $bb(R)^2$ be given by the parametric equations $(x, y) = (x(t), y(t))$, $t in [alpha, beta]$, and let it be a $C^1$ smooth regular curve, i.e. $x(t)$ and $y(t)$ are continuously differentiable and $x'^2 (t) + y'^2 (t) != 0$ (a curve $C$ satisfying this condition is called a regular curve; also see #link(<def:surface-parameterization>)[the definition of surface parameterization]). Then $C$ is rectifiable, and its arc length is
  $ s = integral_alpha^beta sqrt(x'^2 (t) + y'^2 (t)) dif t. $
] <thm:rectifiability-of-curves>
// 注：tex 原文 "called a regular point" 按语义修正为 "called a regular curve"。

The theorem above gives a sufficient condition for rectifiability. The following theorem of Jordan gives a characterization of rectifiable curves in terms of functions of bounded variation, a class of functions defined and studied systematically in the Analyse Réelle note.

#theorem(name: "Jordan's Theorem on Rectifiable Curves")[
  A curve $C$ in $bb(R)^2$ defined by the parametric equations
  $ (x, y) = (x(t), y(t)), quad t in [a, b], $
  is rectifiable if and only if both $x(t)$ and $y(t)$ are of bounded variation on $[a, b]$.
] <thm:jordan-rectifiable-curves>

// 注：ch14 原末尾 "Bounded Variation Functions" 一节（定义、性质、常见例子、Jordan 分解）已迁至 Analyse Réelle 笔记 Section 4.4；本定理依赖的 BV 概念以文字提及来源（跨笔记不使用 #link）。
// 注：tex 中本节末尾的 "Stieltjes Integral" leftbarTitle 为空壳（无任何内容），未迁移。

=== Area // 面积
// 注：tex 中 "Schwartz" 为拼写笔误，数学史通名为 Schwarz（Schwarz lantern），已统一修正；
// tex 中两处 "????" 占位垃圾行已删除。

For convenience, we study the area of a surface patch $M$ parameterized by $bold(r)(u, v): Delta -> bb(R)^3$ over the domain $Delta subset.eq bb(R)^2$.

Similar to the definition of arc length, we try to define the area of surface patch $M$ by approximating it with inscribed polygonal surfaces. However, this definition does not hold, as demonstrated by Schwarz's counterexample, known as *Schwarz's lantern*.

In this counterexample, we can obtain the incorrect conclusion that $pi = 4$. Here is a brief description of the construction of Schwarz's lantern:

Consider a cylinder with height $1$ and base radius $1/2$ (the left in @fig:schwarzs-lantern). Its lateral surface area is $2 pi r h = 2 pi times 1/2 times 1 = pi$.

Divide the cylinder into four cylinders of equal height, and place seven equally spaced red dots on each circle (the middle in @fig:schwarzs-lantern). Then connect these red dots to form a polygonal surface (the right in @fig:schwarzs-lantern).

#figure(
  image("img/schwarz-lantern.svg", width: 92%),
  caption: [Schwarz's lantern construction on a cylinder.],
) <fig:schwarzs-lantern>

This particular lantern has $4$ horizontal triangular bands, and on each level there are $7$ equally spaced red dots, which can be expressed as $b = 4, p = 7$.

To obtain increasingly precise approximations of the cylindrical lanterns, simply increase the number of bands and points (@fig:schwarzs-lantern-refined).

#figure(
  image("img/schwarz-lantern-refinement.svg", width: 95%),
  caption: [More precise approximations of Schwarz's lantern.],
) <fig:schwarzs-lantern-refined>

In fact, we can assign particular values to $b$ and $p$ to make the area of the polygonal surface approach any value greater than $pi$:
$ A(b, p) = b p sin(pi / p) sqrt((1/b)^2 + ((1 - cos(pi / p)) / 2)^2). $
In particular, if $b / p^2 -> c$ as $b, p -> oo$, then $A(b, p) -> pi sqrt(1 + pi^4 c^2 / 16)$, so by choosing the ratio $c$ appropriately, the areas of the approximating polyhedral surfaces can converge to any number not less than $pi$.

We derive the area of $M$ using the first fundamental form. Consider a small rectangle $Delta u times Delta v$ in the parameter domain $Delta$, which is mapped to a small parallelogram on the surface $M$ by the parameterization $bold(r)(u, v)$. The two adjacent sides of this parallelogram can be approximated by the tangent vectors
$ bold(r)_u Delta u, quad bold(r)_v Delta v. $
The area of this parallelogram is given by the magnitude of the cross product of these two vectors:
$ norm(bold(r)_u times bold(r)_v) Delta u Delta v. $
Using the properties of the dot product and the first fundamental form, we have
$ norm(bold(r)_u times bold(r)_v) = sqrt(E G - F^2). $
Therefore, the area element $dif A$ on the surface $M$ is
$ dif A = sqrt(E G - F^2) dif u dif v. $
Integrating over the entire parameter domain $Delta$, we obtain the total area of the surface patch $M$:
$ "Area"(M) = integral.double_Delta sqrt(E G - F^2) dif u dif v. $

== Extrinsic Geometry // 外在几何

The *second fundamental form* is a symmetric bilinear form defined on the tangent space that measures the change in the normal vector of a surface, thereby describing the _extrinsic curvature_ of the surface relative to its ambient space $bb(R)^3$.

On the regular surface patch $M$ defined at the beginning of the last section, we can define a continuous unit normal vector field $bold(n): M -> bb(S)^2$, where $bb(S)^2$ is the unit sphere in $bb(R)^3$:
$ bold(n)(p) = frac(bold(r)_u times bold(r)_v, norm(bold(r)_u times bold(r)_v)) (p). $
This mapping $bold(n)$ from the surface to the unit sphere is called the *Gauß map*. The second fundamental form is defined by studying the differential of the Gauß map.

#definition(name: "Second Fundamental Form")[
  Under the above conditions, for any point $p = (u, v) in Delta$, the *second fundamental form* of the surface $M$ at point $p$ is a symmetric bilinear form on the tangent space $T_p M$, which is defined as: for any tangent vectors $bold(w)_1, bold(w)_2 in T_p M$,
  $ upright(II)_p (bold(w)_1, bold(w)_2) := -dif_p bold(n) (bold(w)_1) dot bold(w)_2, $
  where $dif_p bold(n): T_p M -> T_(bold(n)(p)) bb(S)^2$ is the differential (or Jacobian) of the Gauß map at point $p$.

  The linear operator associated with $dif_p bold(n)$, defined as $W_p (bold(w)) = -dif_p bold(n) (bold(w))$, is called the *Weingarten map* or *shape operator*, and it is a linear operator from $T_p M$ to itself. Therefore, the second fundamental form can also be written as
  $ upright(II)_p (bold(w)_1, bold(w)_2) = W_p (bold(w)_1) dot bold(w)_2. $
] <def:second-fundamental-form>
// 注：tex 中定义后的两条 footnote（模板不支持脚注）移至下方正文说明。

Two remarks on this definition are in order:

- Since $bold(n)(p)$ is a unit vector, $T_(bold(n)(p)) bb(S)^2$ is the plane orthogonal to $bold(n)(p)$, and $T_p M$ itself is also orthogonal to $bold(n)(p)$; it follows that $dif_p bold(n) (bold(w)_1)$ and $bold(w)_2$ lie in the same plane, and their dot product is well-defined.
- The negative sign in this definition is a convention, which makes the principal curvatures of a convex surface (like a sphere) positive.

For convenience, we express $upright(II)_p$ in the basis ${bold(r)_u, bold(r)_v}$ of the tangent space $T_p M$. Define:
$
  & L(u, v) := upright(II)_p (bold(r)_u, bold(r)_u) = W_p (bold(r)_u) dot bold(r)_u = bold(r)_(u u) dot bold(n); \
  & M(u, v) := upright(II)_p (bold(r)_u, bold(r)_v) = W_p (bold(r)_u) dot bold(r)_v = bold(r)_(u v) dot bold(n); \
  & N(u, v) := upright(II)_p (bold(r)_v, bold(r)_v) = W_p (bold(r)_v) dot bold(r)_v = bold(r)_(v v) dot bold(n),
$
Then the matrix representation of the second fundamental form $upright(II)_p$ under the basis ${bold(r)_u, bold(r)_v}$ is
$ upright(II)_p = mat(L, M; M, N), $
which is symmetric, but not necessarily positive-definite. And its sign reflects the way the surface is curved.

The quadratic form associated with this bilinear form, also denoted by $upright(II)$, is an expression for the normal curvature:
$ upright(II) = L dif u^2 + 2M dif u dif v + N dif v^2. $
For a unit tangent vector $bold(w) in T_p M$, the value of $upright(II)_p (bold(w), bold(w))$ is the normal curvature of the surface in the direction of $bold(w)$, denoted $k_n (bold(w))$.

=== Curvature // 曲率（原 leftbarTitle 非空壳，升级为小节）

Curvature is a mathematical quantity describing the "bending" degree of a geometric object, such as a curve or a surface.

The meaning of curvature varies for geometric objects of different dimensions:

- Curvature on a curve: describes the degree to which the curve deviates from a straight line.
- For a surface, the description of curvature is more complex, involving directionality—the bending of a surface can be completely different in different directions.

The curvature of a surface is usually classified into the following typical types: normal curvature, principal curvatures, mean curvature, Gaussian curvature, etc.

#definition(name: "Curvature of a Curve")[
  Let $C$ be a $C^2$ smooth regular curve in $bb(R)^3$, parameterized by arc length $t$:
  $ bold(r)(t) = (x(t), y(t), z(t)), quad t in [a, b]. $
  The unit tangent vector of the curve at point $t$ is
  $ bold(T)(t) = bold(r)'(t) = (x' (t), y' (t), z' (t)). $
  The *curvature* of the curve at point $t$ is defined as the magnitude of the derivative of the unit tangent vector with respect to arc length:
  $ kappa(t) = norm(frac(dif bold(T)(t), dif t)) = frac(norm(bold(r)'(t) times bold(r)''(t)), norm(bold(r)'(t))^3). $
  Geometrically, curvature measures how quickly the curve changes direction at point $t$.

  If the best-fit circle is found based on the tangent and normal at a certain point, the radius of this circle is called the *radius of curvature* $R$, and the curvature is its reciprocal:
  $ kappa = 1 / R. $
  This fitted circle is called the *osculating circle* of the curve at that point.
] <def:curvature-of-curve>

Some special cases of curvature are given below:

+ For a plane curve given by $y = f(x)$, the curvature at point $x$ is
  $ kappa(x) = frac(abs(f'' (x)), (1 + (f' (x))^2)^(3/2)). $
+ For a circle with radius $R$, the curvature is constant:
  $ kappa = 1 / R. $

== Oriented Surface // 定向曲面（原 tex 空节，P0-3 补全）

The second type of surface integral in the next chapter requires selecting a *side* of the surface: the value of the integral changes sign when the side is flipped. This section gives the precise mathematical meaning of such a selection, namely the *orientation* of a surface.

Recall that a regular surface patch $M$ admits the Gauß map $bold(n)(p) = frac(bold(r)_u times bold(r)_v, norm(bold(r)_u times bold(r)_v)) (p)$, which is a continuous unit normal vector field on $M$. An orientation is nothing but a continuous choice of such a field.

#definition(name: "Orientation of a Surface")[
  Let $M$ be a $C^1$ regular surface in $bb(R)^3$, i.e. a surface covered by regular surface patches (see #link(<def:surface-parameterization>)[the definition of surface parameterization]). A *continuous unit normal vector field* on $M$ is a continuous mapping $bold(n): M -> bb(S)^2$ such that $bold(n)(p) perp T_p M$ for every $p in M$. If such a field exists on all of $M$, then $M$ is called *orientable*, and the choice of one such field $bold(n)$ is called an *orientation* of $M$; the pair $(M, bold(n))$ is called an *oriented surface*.

  A connected orientable surface admits exactly two orientations: if $bold(n)$ is an orientation, then so is $-bold(n)$, and there are no others. The two choices are called the two *sides* of the surface; a surface with two sides is also called a *two-sided surface*.
] <def:surface-orientation>
// 注：原 tex 本节为空（P0-3），本节内容为补全；"two-sided surface" 并入本定义末段，不再单独设定义。

#note[
  Not every surface is orientable. The standard counterexample is the *Möbius strip*: gluing a rectangular paper strip with a half twist produces a surface on which a unit normal vector, transported continuously around the strip, returns pointing in the opposite direction (@fig:mobius-strip). Hence no continuous unit normal vector field exists on the Möbius strip; it is *non-orientable* and has only one side.
]

#figure(
  image("img/mobius-strip.svg", width: 55%),
  caption: [The Möbius strip: transporting a unit normal vector continuously around the strip returns the opposite vector.],
) <fig:mobius-strip>

#property(name: "Induced Orientation of a Parameterization")[
  Let $bold(r): Delta -> bb(R)^3$ be a regular parameterization of a surface patch $M$. Then
  $ bold(n)(p) = frac(bold(r)_u times bold(r)_v, norm(bold(r)_u times bold(r)_v)) (p) $
  defines a continuous unit normal vector field on $M$; hence every regular parameterization induces an orientation on its image, called the *induced orientation*. The positive side is the one into which $bold(r)_u times bold(r)_v$ points.

  Swapping the parameters $(u, v) -> (v, u)$ reverses the cross product and thus flips the induced orientation. More generally, a change of parameters $(u, v) = (u(tilde(u), tilde(v)), v(tilde(u), tilde(v)))$ preserves the induced orientation if and only if its Jacobian determinant is positive.
] <prop:parameterization-induced-orientation>

In particular, for a surface given explicitly by $z = g(x, y)$ over a domain $D subset.eq bb(R)^2$, taking $x, y$ as the parameters yields the unit normal
$ bold(n) = frac(lr((-g_x, -g_y, 1)), sqrt(1 + g_x^2 + g_y^2)). $
Choosing $bold(n)$ (rather than $-bold(n)$) as the unit normal is called the *upward side* of the surface, and the opposite choice is the *downward side*. This is precisely the convention used when the second type of surface integral is reduced to a double integral over the projection domain in the next chapter.

#note[
  If an oriented surface has a piecewise smooth boundary curve, its orientation induces an orientation on the boundary, which prescribes how the boundary is traversed relative to the chosen normal field. The precise convention will be made explicit in the next chapter, when Stokes' formula is established.
]


// B15: ch15 Line Integrals and Surface Integrals（曲线积分与曲面积分）

= Line Integrals and Surface Integrals // 曲线积分与曲面积分

== Line Integrals and Surface Integrals of Scalar Fields // 标量场的曲线积分与曲面积分

=== Line Integral of Scalar Field // 标量场的曲线积分（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Line Integral of Scalar Field")[
  Let $L$ be a rectifiable continuous curve in $bb(R)^3$, whose endpoints are $A$ and $B$, and let $f(x, y, z)$ be bounded on $L$. Partition $L$ into $n$ segments by the points $A = P_0, P_1, ..., P_n = B$, and select a point $bold(xi)_i$ on each segment $P_(i-1) P_i$ ($i = 1, 2, ..., n$). Denote the length of the segment $P_(i-1) P_i$ by $Delta s_i$ ($i = 1, 2, ..., n$), and form the sum:
  $ sum_(i=1)^n f(bold(xi)_i) Delta s_i. $
  If when $lambda$ (the length of the longest segment) tends to $0$, the above sum tends to a limit $I$ independent of the partition and the choice of the points $bold(xi)_i$, then $I$ is called the *line integral of the scalar field $f$ along the curve $L$*, denoted as
  $ integral_L f dif s, $
  that is,
  $ I = integral_L f(bold(xi)) dif s = lim_(lambda -> 0) sum_(i=1)^n f(bold(xi)_i) Delta s_i. $
] <def:line-integral-scalar-field>

#theorem(name: "Computation of Line Integrals of Scalar Fields")[
  Let $L$ be a $C^1$ smooth regular curve parameterized by $bold(x)(t) = (x(t), y(t), z(t))$, $t in [alpha, beta]$, and let $f$ be continuous on $L$. Then
  $
    integral_L f dif s & = integral_alpha^beta f(bold(x)(t)) norm(bold(x)'(t)) dif t \
                       & = integral_alpha^beta f(x(t), y(t), z(t)) sqrt((x'(t))^2 + (y'(t))^2 + (z'(t))^2) dif t.
  $
] <thm:line-integral-scalar-computation>

In particular, if the plane curve $L$ is given by $y = y(x)$, $x in [a, b]$, then
$ integral_L f dif s = integral_a^b f(x, y(x)) sqrt(1 + (y'(x))^2) dif x. $

#example(name: "Line Integral of a Scalar Field over an Upper Semicircle")[
  Calculate $I = integral_L (x + y) dif s$,
  where $L$ is the upper semicircle $x^2 + y^2 = R^2$ with $y >= 0$.
] <ex:line-integral-scalar-semicircle>

#solution[
  Parametrize $L$ by $x = R cos t$, $y = R sin t$, $t in [0, pi]$.
  Then $dif s = sqrt(x'^2 + y'^2) dif t = R dif t$, and
  $
    I = integral_0^pi (R cos t + R sin t) R dif t
    = R^2 [(sin t - cos t)]_0^pi
    = 2 R^2.
  $
  Alternatively, the term $x$ vanishes by odd symmetry,
  and the centroid formula for $y$ gives the same value:
  $integral_L y dif s = bar(y) s = (2 R)/pi dot pi R = 2 R^2.$
]

#example(name: "Arc Length of a Cycloid")[
  Find the length of one arch of the cycloid
  $x = a (t - sin t)$, $y = a (1 - cos t)$, $0 <= t <= 2 pi$.
] <ex:cycloid-arclength>

#solution[
  The arc length is $s = integral_L 1 dif s$.
  Since
  $
    sqrt(x'^2 + y'^2) = sqrt(a^2 (1 - cos t)^2 + a^2 sin^2 t)
    = 2 a sin(t/2),
  $
  we obtain
  $
    s = integral_0^(2 pi) 2 a sin(t/2) dif t
    = 8 a.
  $
]

=== Surface Integrals of Scalar Fields // 标量场的曲面积分（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Surface Integral of Scalar Field")[
  Let $Sigma$ be a piecewise smooth surface in $bb(R)^3$, and let $f(x, y, z)$ be bounded on $Sigma$. Partition $Sigma$ into $n$ small pieces $Delta Sigma_1, Delta Sigma_2, ..., Delta Sigma_n$ with smooth curve webs, and select a point $bold(xi)_i$ on each piece $Delta Sigma_i$ ($i = 1, 2, ..., n$). Denote the area of the piece $Delta Sigma_i$ by $Delta S_i$ ($i = 1, 2, ..., n$), and form the sum:
  $ sum_(i=1)^n f(bold(xi)_i) Delta S_i. $
  If when $lambda$ (the area of the largest piece) tends to $0$, the above sum tends to a limit $I$ independent of the partition and the choice of the points $bold(xi)_i$, then $I$ is called the *surface integral of the scalar field $f$ over the surface $Sigma$*, denoted as
  $ integral.double_Sigma f dif S, $
  that is,
  $ I = integral.double_Sigma f(bold(xi)) dif S = lim_(lambda -> 0) sum_(i=1)^n f(bold(xi)_i) Delta S_i. $
] <def:surface-integral-scalar-field>

#theorem(name: "Computation of Surface Integrals of Scalar Fields")[
  Let $Sigma$ be a piecewise smooth surface parameterized by $bold(r)(u, v) = (x(u, v), y(u, v), z(u, v))$, $(u, v) in D$, and let $f$ be continuous on $Sigma$. Suppose $x, y, z$ have continuous first-order partial derivatives with respect to $u$ and $v$ on $D$, and the associated Jacobian matrix
  $
    J = mat(
      frac(partial x, partial u), frac(partial x, partial v);
      frac(partial y, partial u), frac(partial y, partial v);
      frac(partial z, partial u), frac(partial z, partial v),
    )
  $
  is of full rank. Then
  $
    integral.double_Sigma f dif S & = integral.double_D f(bold(r)(u, v)) norm(frac(partial bold(r), partial u) times frac(partial bold(r), partial v)) dif u dif v \
    & = integral.double_D f(x(u, v), y(u, v), z(u, v)) sqrt(E G - F^2) dif u dif v,
  $
  where $E, G, F$ are the Gauß coefficients of the surface $Sigma$.
] <thm:surface-integral-scalar-computation>
// 注：tex 原定理称 Sigma 为 "closed surface"，但参数化计算公式并不要求封闭性，判定为误植，已去除。

In particular, if the surface $Sigma$ is given by $z = z(x, y)$, $(x, y) in D$, then
$
  integral.double_Sigma f dif S = integral.double_D f(x, y, z(x, y)) sqrt(1 + lr((frac(partial z, partial x)))^2 + lr((frac(partial z, partial y)))^2) dif x dif y.
$

#example(name: "Surface Integral over a Sphere")[
  Calculate $I = integral.double_Sigma z^2 dif S$,
  where $Sigma$ is the sphere $x^2 + y^2 + z^2 = R^2$.
] <ex:surface-integral-scalar-sphere>

#solution[
  By cyclic symmetry,
  $integral.double_Sigma x^2 dif S = integral.double_Sigma y^2 dif S = integral.double_Sigma z^2 dif S$,
  so
  $
    I = 1/3 integral.double_Sigma (x^2 + y^2 + z^2) dif S
    = 1/3 R^2 "Area"(Sigma)
    = 1/3 R^2 dot 4 pi R^2
    = (4 pi R^4)/3.
  $
  A direct computation via the parametrization
  $x = R sin phi.alt cos theta$, $y = R sin phi.alt sin theta$, $z = R cos phi.alt$
  (with $dif S = R^2 sin phi.alt dif phi.alt dif theta$) confirms the value:
  $
    I = integral_0^(2 pi) dif theta integral_0^pi R^2 cos^2 phi.alt dot R^2 sin phi.alt dif phi.alt
    = 2 pi R^4 dot 2/3
    = (4 pi R^4)/3.
  $
]

#example(name: "Surface Integral over a Cone")[
  Calculate $I = integral.double_Sigma z dif S$,
  where $Sigma$ is the part of the cone $z = sqrt(x^2 + y^2)$ with $0 <= z <= h$.
] <ex:surface-integral-scalar-cone>

#solution[
  Write $z = z(x, y) = sqrt(x^2 + y^2)$ and let $D$ be the projection $x^2 + y^2 <= h^2$.
  Then
  $
    dif S = sqrt(1 + z_x^2 + z_y^2) dif x dif y = sqrt(2) dif x dif y,
  $
  and the integral becomes
  $
    I = integral.double_D sqrt(x^2 + y^2) dot sqrt(2) dif x dif y
    = sqrt(2) integral_0^(2 pi) dif theta integral_0^h r^2 dif r
    = (2 sqrt(2) pi h^3)/3.
  $
]

== Vector Differential Operators <sec:vector-differential-operators> // 向量微分算子

The gradient of a scalar function was introduced in #link(<def:jacobian-matrix>)[Chapter 5] as $nabla f = "grad" f$. For a vector field, two further first-order operators play the same fundamental role; they are conveniently produced by a single formal device.

#definition(name: "Nabla Operator")[
  The formal vector
  $
    nabla = bold(i) frac(partial, partial x) + bold(j) frac(partial, partial y) + bold(k) frac(partial, partial z)
  $
  is called the *nabla operator* (or Hamilton operator).
] <def:nabla-operator>

The operator combines with scalar and vector fields by the rules of vector algebra: the product $nabla f$ with a scalar field $f$ is the gradient of $f$, while the dot product $nabla dot bold(f)$ and the cross product $nabla times bold(f)$ with a vector field $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ are the two first-order operators defined below.

#note[
  Strictly speaking, an *operator* is a mapping from functions to functions, in contrast with an ordinary function (numbers to numbers) and a *functional* (functions to numbers). Operators are studied systematically in functional analysis, which lies beyond the scope of this note.
]

#definition(name: "Laplacian")[
  The composition of the nabla operator with itself,
  $
    Delta f = nabla dot (nabla f) = f_(x x) + f_(y y) + f_(z z),
  $
  is called the *Laplace operator* (or *Laplacian*) of the scalar field $f$.
] <def:laplacian>

It appears in Green's identities in #link(<cor:green-first-identity>)[the next section] and will be used freely thereafter.

#definition(name: "Divergence")[
  Let $bold(f)(x, y, z) = P bold(i) + Q bold(j) + R bold(k)$, where $P, Q, R$ are differentiable at the point in question. The scalar
  $
    "div" bold(f) = nabla dot bold(f) = frac(partial P, partial x) + frac(partial Q, partial y) + frac(partial R, partial z)
  $
  is called the *divergence* of the field $bold(f)$ at that point.
] <def:divergence>

A field with $nabla dot bold(f) equiv 0$ on a region is called *solenoidal* (or source-free) there.

#definition(name: "Curl")[
  Let $bold(f)(x, y, z) = P bold(i) + Q bold(j) + R bold(k)$, where $P, Q, R$ are differentiable at the point in question. The vector
  $
    "curl" bold(f) = nabla times bold(f) = mat(
      delim: "|",
      bold(i), bold(j), bold(k);
      frac(partial, partial x), frac(partial, partial y), frac(partial, partial z);
      P, Q, R,
    )
  $
  is called the *curl* (or rotation) of the field $bold(f)$ at that point.
] <def:curl>

A field with $nabla times bold(f) equiv bold(0)$ on a region is called *irrotational* there.

#property(name: "Rules for Divergence and Curl")[
  Let $u$ be a differentiable scalar field and $bold(f), bold(g)$ differentiable vector fields. Then:
  + Linearity: $nabla dot (alpha bold(f) + beta bold(g)) = alpha nabla dot bold(f) + beta nabla dot bold(g)$ and $nabla times (alpha bold(f) + beta bold(g)) = alpha nabla times bold(f) + beta nabla times bold(g)$ for constants $alpha, beta$.
  + Product rules:
    $
      nabla dot (u bold(f)) = nabla u dot bold(f) + u (nabla dot bold(f)), quad nabla times (u bold(f)) = nabla u times bold(f) + u (nabla times bold(f)).
    $
  + Compositions: $nabla times (nabla f) = bold(0)$ and $nabla dot (nabla times bold(f)) = 0$.
] <prop:div-curl-calculus>

#proof[
  The linearity and product rules follow by expanding in coordinates and applying the ordinary product rule componentwise. For the composition identities, every term of the coordinate expansions cancels in pairs by the equality of mixed second-order partial derivatives; for instance, the $bold(i)$-component of $nabla times (nabla f)$ is $frac(partial, partial y) frac(partial f, partial z) - frac(partial, partial z) frac(partial f, partial y) = 0$, and the others are analogous.
]

The composition identities above are the differential shadow of the conservative-field theory: the vanishing of $nabla times (nabla f)$ is the coordinate counterpart of the fact that an exact $1$-form is closed.

== Differential Forms and Exterior Differentiation // 微分形式与外微分

In the previous subsection, the second type of line integral was re-expressed as the integral of a $1$-form $omega = P dif x + Q dif y + R dif z$ along the oriented curve, and the surface integrals to be defined below are built on symbols such as $dif y and dif z$. All these integrands are instances of *differential forms*; moreover, Green's formula admits the unified shape $integral.cont_(partial limits(M)^harpoon.rt) omega = integral.double_(limits(M)^harpoon.rt) dif omega$, and so will Stokes' and Gauß's formulas. This section sets up the algebra of differential forms together with its computation engine, the *exterior differentiation*; a final ingredient, the Hodge star operator, converts the tangential (work) pairing into the normal (flux) pairing.

=== Differential Forms and the Wedge Product // 微分形式与楔积

#definition(name: "Differential Forms")[
  Let $omega$ be an expression of the form
  $
    omega = sum_(1 <= i_1 < i_2 < ... < i_k <= n) f_(i_1 i_2 ... i_k)(x_1, x_2, ..., x_n) dif x_(i_1) and dif x_(i_2) and ... and dif x_(i_k),
  $
  where the coefficient functions $f_(i_1 i_2 ... i_k)$ are defined on $U subset.eq bb(R)^n$. If the coefficients are continuous (resp. of class $C^r$), $omega$ is called a continuous (resp. $C^r$) *differential $k$-form* on $U$. A *$0$-form* is simply a function $f: U -> bb(R)$. By convention, every $k$-form with $k > n$ on $bb(R)^n$ is $0$.
] <def:differential-form>

The low-dimensional forms used throughout this chapter are the following.

#tex-table(
  ([Space], [$0$-form], [$1$-form], [$2$-form], [$3$-form]),
  ([$bb(R)$], [$f(x)$], [$P(x) dif x$], [$0$], [$0$]),
  ([$bb(R)^2$], [$f(x, y)$], [$P dif x + Q dif y$], [$P dif x and dif y$], [$0$]),
  (
    [$bb(R)^3$],
    [$f(x, y, z)$],
    [$P dif x + Q dif y + R dif z$],
    [$P dif y and dif z + Q dif z and dif x + R dif x and dif y$],
    [$f dif x and dif y and dif z$],
  ),
)

#definition(name: "Wedge Product")[
  The wedge product $and$ of differentials is subject to the following rules:
  + *Anticommutativity*: $dif x_i and dif x_j = -dif x_j and dif x_i$; in particular, $dif x_i and dif x_i = 0$.
  + *Associativity*: $(dif x_i and dif x_j) and dif x_k = dif x_i and (dif x_j and dif x_k)$.
  + *Bilinearity*: the wedge product is linear in each factor; in particular, wedging with a $0$-form is ordinary multiplication, $f and dif x_i = f dif x_i$.
] <def:wedge-product>

In computational terms, $dif x_i$ records the increment of the $i$-th coordinate, and a $k$-form attaches a signed number to each $k$-dimensional volume element; the three rules above are all that is needed for calculation. Two consequences follow immediately: the wedge product of a $k$-form and an $l$-form is a $(k + l)$-form, and every wedge product involving more than $n$ differentials in $bb(R)^n$ vanishes, which explains the last convention in #link(<def:differential-form>)[the definition of differential forms].

#example(name: "Wedge Products")[
  Simplify the $2$-form $omega = (x^2 dif y - y^2 dif x) and (dif x + dif z)$ in $bb(R)^3$.
] <ex:wedge-computation>

#solution[
  Distribute the product by bilinearity and drop the vanishing terms:
  $
    omega = x^2 dif y and dif x - y^2 dif x and dif x + x^2 dif y and dif z - y^2 dif x and dif z = -x^2 dif x and dif y + x^2 dif y and dif z - y^2 dif x and dif z,
  $
  where $dif y and dif x = -dif x and dif y$ and $dif x and dif x = 0$ were used. The result is indeed a $2$-form, as the degree rule predicts.
]

=== Exterior Differentiation and Its Properties // 外微分及其性质

#definition(name: "Exterior Differentiation")[
  Let $omega$ be a $k$-form on $bb(R)^n$,
  $
    omega = sum_(1 <= i_1 < i_2 < ... < i_k <= n) f_(i_1 i_2 ... i_k)(x_1, x_2, ..., x_n) dif x_(i_1) and dif x_(i_2) and ... and dif x_(i_k),
  $
  where $f_(i_1 i_2 ... i_k)$ are functions with continuous first-order partial derivatives. The *exterior differentiation* of $omega$ is defined as
  $
    dif omega = sum_(1 <= i_1 < i_2 < ... < i_k <= n) dif f_(i_1 i_2 ... i_k)(x_1, x_2, ..., x_n) and dif x_(i_1) and dif x_(i_2) and ... and dif x_(i_k),
  $
  where
  $
    dif f = frac(partial f, partial x_1) dif x_1 + frac(partial f, partial x_2) dif x_2 + ... + frac(partial f, partial x_n) dif x_n,
  $
] <def:exterior-differentiation>

By the definition, the exterior differentiation of a $k$-form is a $(k + 1)$-form; the inner summand $dif f$ is precisely the total differential of the coefficient function, and it generalizes to a form whose coefficients are precisely the components of the gradient $nabla f$ of $f$. We first record the algebraic rules obeyed by $dif$; the coordinate formulas used in actual computation are unwrapped in the theorem below.

#property(name: "Properties of Exterior Differentiation")[
  #terms(
    terms.item(
      [Linearity],
      [$dif(alpha omega + beta eta) = alpha dif omega + beta dif eta$, where $alpha, beta$ are constants.],
    ),
    terms.item(
      [Leibniz Rule],
      [$dif(omega and eta) = dif omega and eta + (-1)^k omega and dif eta$, where $omega$ is a $k$-form.],
    ),
    terms.item([Nilpotency], [$dif(dif omega) = 0$.]),
  )
] <prop:exterior-differentiation-properties>

The nilpotency is the alternating-algebra avatar of the equality of mixed second-order partial derivatives: every term of $dif(dif omega)$ either contains two identical differentials or cancels by anticommutativity. The sign $(-1)^k$ in the Leibniz rule is obtained by induction on the degree $k$ of $omega$: each time $dif$ passes one factor of $omega$ on its way to $eta$, the sign flips once, which is why $dif$ is a derivation of the *graded* algebra of forms rather than an ordinary one. The nilpotency also subsumes the two composition identities of #link(<prop:div-curl-calculus>)[the calculus of divergence and curl]: applied to the $0$-form $f$ it is $nabla times (nabla f) = bold(0)$, and applied to the work $1$-form $P dif x + Q dif y + R dif z$ it is $nabla dot (nabla times bold(f)) = 0$.

#theorem(name: "Coordinate Formulas for Exterior Differentiation")[
  + For a $1$-form $omega = P dif x + Q dif y$ in $bb(R)^2$,
    $
      dif omega = (frac(partial Q, partial x) - frac(partial P, partial y)) dif x and dif y.
    $
  + For a $1$-form $omega = P dif x + Q dif y + R dif z$ in $bb(R)^3$,
    $
      dif omega = (frac(partial R, partial y) - frac(partial Q, partial z)) dif y and dif z + (frac(partial P, partial z) - frac(partial R, partial x)) dif z and dif x + (frac(partial Q, partial x) - frac(partial P, partial y)) dif x and dif y.
    $
  + For a $2$-form $omega = P dif y and dif z + Q dif z and dif x + R dif x and dif y$ in $bb(R)^3$,
    $
      dif omega = (frac(partial P, partial x) + frac(partial Q, partial y) + frac(partial R, partial z)) dif x and dif y and dif z.
    $
] <thm:exterior-derivative-computation>

#proof[
  It suffices to illustrate the computation on the first formula; the other two follow from the same procedure. By the definition of the exterior differentiation and bilinearity,
  $
    dif omega = (frac(partial P, partial x) dif x + frac(partial P, partial y) dif y) and dif x + (frac(partial Q, partial x) dif x + frac(partial Q, partial y) dif y) and dif y.
  $
  The anticommutativity rule kills the terms containing $dif x and dif x$ and $dif y and dif y$, and converts $dif y and dif x$ into $-dif x and dif y$; collecting the remaining coefficients yields the formula. For the second formula one collects the coefficients of $dif y and dif z$, $dif z and dif x$, and $dif x and dif y$; for the third, those of $dif x and dif y and dif z$. In each case, the equality of mixed second-order partial derivatives is what merges the contributions of a single coefficient.
]

#example(name: "Exterior Differentiation in the Plane")[
  Compute $dif omega$ for the $1$-form $omega = x^2 y dif x - x y^2 dif y$ on $bb(R)^2$.
] <ex:exterior-derivative-2d>

#solution[
  By the first coordinate formula,
  $
    dif omega = (frac(partial(-x y^2), partial x) - frac(partial(x^2 y), partial y)) dif x and dif y = (-y^2 - x^2) dif x and dif y.
  $
  Substituting this into Green's formula yields, for every oriented closed region $limits(M)^harpoon.rt$,
  $
    integral.cont_(partial limits(M)^harpoon.rt) x^2 y dif x - x y^2 dif y = -integral.double_(limits(M)^harpoon.rt) (x^2 + y^2) dif x dif y,
  $
  which the reader may compare with the direct statement of #link(<thm:green-theorem>)[Green's theorem].
]

#example(name: "Exterior Differentiation in Space")[
  Compute $dif omega$ in $bb(R)^3$ for the following forms:
  + $omega = -y dif x + x dif y$;
  + $omega = x dif y and dif z + y dif z and dif x + z dif x and dif y$.
] <ex:exterior-derivative-3d>

#solution[
  + For the first form, all terms of the second coordinate formula vanish except the $dif x and dif y$ one:
    $
      dif omega = (frac(partial x, partial x) - frac(partial(-y), partial y)) dif x and dif y = 2 dif x and dif y.
    $
  + For the second form, the third coordinate formula gives
    $
      dif omega = (1 + 1 + 1) dif x and dif y and dif z = 3 dif x and dif y and dif z.
    $
    This is precisely the $2$-form whose integral over a closed surface was evaluated through Gauß's formula in #link(<ex:gauss-completion>)[an earlier example]; its exterior derivative is the form integrated over the enclosed volume there.
]

=== Reading the Exterior Derivative via Nabla // 外微分的 nabla 读法

The three coordinate formulas admit a uniform reading through the operators $nabla$, $nabla dot$, and $nabla times$ of #link(<sec:vector-differential-operators>)[the preceding section]: writing $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ for the field formed by the coefficients, the single operation $dif$ subsumes the three first-order operators of vector analysis, as summarized below.

#tex-table(
  ([Form $omega$], [$dif omega$], [Reading via $nabla$]),
  ([$f$ ($0$-form)], [$dif f$], [the coefficients are the components of $nabla f$]),
  (
    [$P dif x + Q dif y$ in $bb(R)^2$],
    [$(Q_x - P_y) dif x and dif y$],
    [$(nabla times bold(f)) dot bold(k)$ for the planar field $bold(f) = P bold(i) + Q bold(j)$],
  ),
  (
    [$P dif x + Q dif y + R dif z$ in $bb(R)^3$],
    [the second coordinate formula],
    [the coefficients are the components of $nabla times bold(f)$],
  ),
  (
    [$P dif y and dif z + Q dif z and dif x + R dif x and dif y$],
    [$(P_x + Q_y + R_z) dif x and dif y and dif z$],
    [$nabla dot bold(f) dif x and dif y and dif z$],
  ),
)

These formulas are the computational core of the theorems of the next section: the coefficient in the first formula is exactly the integrand obtained by #link(<thm:green-theorem>)[Green's theorem]; the three coefficients in the second formula are the entries of the determinant appearing in #link(<thm:stokes-theorem>)[Stokes' theorem]; and the coefficient in the third formula is the integrand of #link(<thm:gauss-theorem>)[Gauß's theorem]. The whole ladder is illustrated in @fig:exterior-ladder.

#figure(
  image("img/exterior-ladder.svg", width: 90%),
  caption: [The ladder of differential forms: exterior differentiation raises the degree by one, and each rung corresponds to one of the coordinate formulas; the integral theorems of the next section compare a $k$-form integral over an oriented region with a $(k + 1)$-form integral over its boundary.],
) <fig:exterior-ladder>

#example(name: "Exterior Derivative from a Vector Field")[
  For the field $bold(f)(x, y, z) = x y bold(i) + y z bold(j) + z x bold(k)$, form the work $1$-form $omega = x y dif x + y z dif y + z x dif z$ and the flux $2$-form $eta = x y dif y and dif z + y z dif z and dif x + z x dif x and dif y$. Compute $dif omega$ and $dif eta$, and compare with $nabla times bold(f)$ and $nabla dot bold(f)$.
] <ex:exterior-derivative-from-field>

#solution[
  By the second coordinate formula,
  $
    dif omega = -y dif y and dif z - z dif z and dif x - x dif x and dif y,
  $
  which is exactly $(nabla times bold(f)) dot (dif y and dif z, dif z and dif x, dif x and dif y)$, since $nabla times bold(f) = -y bold(i) - z bold(j) - x bold(k)$. By the third coordinate formula,
  $
    dif eta = (y + z + x) dif x and dif y and dif z = (nabla dot bold(f)) dif x and dif y and dif z.
  $
]

=== The Hodge Star Operator and the Dictionary // Hodge 星算子与字典

#definition(name: "Hodge Star Operator")[
  In $bb(R)^2$ and $bb(R)^3$, the *Hodge star operator* $star$ is the linear map sending a $k$-form to an $(n - k)$-form defined by the following action on the basis forms:
  #tex-table(
    ([Form $omega$], [$star omega$ in $bb(R)^2$], [$star omega$ in $bb(R)^3$]),
    ([$1$], [$dif x and dif y$], [$dif x and dif y and dif z$]),
    ([$dif x$], [$dif y$], [$dif y and dif z$]),
    ([$dif y$], [$-dif x$], [$dif z and dif x$]),
    ([$dif z$], [--], [$dif x and dif y$]),
    ([$dif x and dif y$], [$1$], [$dif z$]),
    ([$dif y and dif z$], [--], [$dif x$]),
    ([$dif z and dif x$], [--], [$dif y$]),
    ([$dif x and dif y and dif z$], [--], [$1$]),
  )
] <def:hodge-star>

The star operator converts tangential data into normal data. For a planar field $bold(f) = F_1 bold(i) + F_2 bold(j)$, the star image of the work form is $star (F_1 dif x + F_2 dif y) = F_1 dif y - F_2 dif x$, which is precisely the flux $1$-form of the dictionary below; for a spatial field $bold(f) = P bold(i) + Q bold(j) + R bold(k)$, the star image is $star (P dif x + Q dif y + R dif z) = P dif y and dif z + Q dif z and dif x + R dif x and dif y$, which is precisely the flux $2$-form. The rotation rule $bold(n) dif s = (dif y, -dif x)$ behind the divergence form of Green's theorem is thus the geometric face of the two relations $star dif x = dif y$ and $star dif y = -dif x$. One checks from the table that applying $star$ twice returns $star star omega = (-1)^(k (n - k)) omega$ for a $k$-form in $bb(R)^n$.

#note(
  title: "Fields, Forms, and the Star Operator",
)[
  Two cautions keep the roles of the objects straight. First, a vector field and a differential form are different kinds of object: at each point a vector field supplies a direction, while a $k$-form takes $k$ directions and returns a number, and on a bare space there is no canonical way to pass between the two. Second, every correspondence used above is an extra structure of Euclidean geometry: the work form $bold(f)^flat$, read "$bold(f)$ flat" and defined by $bold(f)^flat (bold(v)) = bold(f) dot bold(v)$, is produced by the standard inner product, and the star operator depends on both the inner product and the choice of orientation. The precise language -- tangent and cotangent spaces, Riemannian metrics, the musical isomorphisms $flat$ and $sharp$, and the general Hodge star on manifolds -- belongs to differential geometry and is not needed in this note.
]

#note[
  The Laplacian of #link(<def:laplacian>)[the preceding section] fits into the same machinery: applying the definitions of $star$ and $dif$ to $dif f$ yields, in both $bb(R)^2$ and $bb(R)^3$,
  $
    Delta f = star dif star (dif f),
  $
  so the Laplacian is a composition of exterior differentiations and star operators; this is the reading under which it enters Green's identities below.
]

The integration of differential forms is defined in the next section: a $1$-form is integrated along an oriented curve, and a $2$-form over an oriented surface. With this in place, Green's, Stokes', and Gauß's formulas all take the unified shape
$
  integral_(partial limits(Omega)^harpoon.rt) omega = integral_(limits(Omega)^harpoon.rt) dif omega.
$
The following dictionary pairs each form with the vector integral it encodes, where $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ in space and $bold(f) = F_1 bold(i) + F_2 bold(j)$ in the plane; the two flux rows are exactly the star images $star (bold(f)^flat)$ of the work form computed above, and the last row is the flux pairing that converts Green's theorem into the two-dimensional divergence theorem.

#tex-table(
  ([Form], [Vector integral], [Interpretation]),
  (
    [$P dif x + Q dif y + R dif z$],
    [$integral_(limits(L)^harpoon.rt) bold(f) dot bold(tau) dif s$],
    [work along a curve / circulation],
  ),
  (
    [$P dif y and dif z + Q dif z and dif x + R dif x and dif y$],
    [$integral.double_(limits(Sigma)^harpoon.rt) bold(f) dot bold(n) dif S$],
    [flux across a surface],
  ),
  (
    [$F_1 dif y - F_2 dif x$ in $bb(R)^2$],
    [$integral.cont_(limits(Gamma)^harpoon.rt) bold(f) dot bold(n) dif s$],
    [outward flux of a planar field],
  ),
)

== Line Integrals and Surface Integrals of Vector Fields // 向量场的曲线积分与曲面积分

=== Line Integral of Vector Field // 向量场的曲线积分（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Line Integral of Vector Field")[
  Let $limits(L)^harpoon.rt$ be an oriented smooth curve in $bb(R)^3$, whose endpoints are $A$ and $B$. Take the unit tangent vector $bold(tau) = (cos alpha, cos beta, cos gamma)$ at each point of $limits(L)^harpoon.rt$, making it consistent with the orientation of $limits(L)^harpoon.rt$. Let $bold(f)(x, y, z) = P(x, y, z) bold(i) + Q(x, y, z) bold(j) + R(x, y, z) bold(k)$ be a vector-valued function on $limits(L)^harpoon.rt$. Then
  $
    integral_(limits(L)^harpoon.rt) bold(f) dot bold(tau) dif bold(s)
    = integral_(limits(L)^harpoon.rt) [P cos alpha + Q cos beta + R cos gamma] dif s
  $
  is called the *line integral of the vector field $bold(f)$ along the oriented curve $limits(L)^harpoon.rt$* (if the right-hand side exists).
] <def:line-integral-vector-field>

Consider a differential arc length element $dif s$ at a point $(x, y, z)$ on the curve $L$. We form the vector $dif bold(s) = bold(tau) dif s$, where $bold(tau) = (cos alpha, cos beta, cos gamma)$ represents the unit tangent vector of the curve $L$ at $(x, y, z)$, pointing along the direction of $L$. The projection of $dif s$ onto the $x$-axis is given by $cos alpha dif s$. Therefore, we denote
$ dif x = cos alpha dif s, quad dif y = cos beta dif s, quad dif z = cos gamma dif s. $
Thus, the second type of line integral can be expressed as
$
  integral_(limits(L)^harpoon.rt) bold(f) dot bold(tau) dif s
  = integral_(limits(L)^harpoon.rt) bold(f) dif bold(s)
  = integral_(limits(L)^harpoon.rt) P(x, y, z) dif x + Q(x, y, z) dif y + R(x, y, z) dif z.
$
This line integral is also referred to as the integral of the $1$-form
$ omega = P(x, y, z) dif x + Q(x, y, z) dif y + R(x, y, z) dif z. $
The second type of line integral of $omega$ along the curve $limits(L)^harpoon.rt$ is denoted as
$ integral_(limits(L)^harpoon.rt) omega. $

#theorem(name: "Computation of Line Integrals of Vector Fields")[
  Let $limits(L)^harpoon.rt$ be a $C^1$ smooth regular oriented curve parameterized by $bold(x)(t) = (x(t), y(t), z(t))$, $t in [alpha, beta]$, and let $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ be continuous on $limits(L)^harpoon.rt$. Then
  $
    integral_(limits(L)^harpoon.rt) bold(f) dot bold(tau) dif s
    & = integral_alpha^beta bold(f)(bold(x)(t)) dot bold(x)'(t) dif t \
    & = integral_alpha^beta [P(x(t), y(t), z(t)) x'(t) + Q(x(t), y(t), z(t)) y'(t) + R(x(t), y(t), z(t)) z'(t)] dif t.
  $
] <thm:line-integral-vector-computation>

In particular, if the plane curve $limits(L)^harpoon.rt$ is given by $y = y(x)$, $x: a -> b$, then
$ integral_(limits(L)^harpoon.rt) bold(f) dot bold(tau) dif s = integral_a^b bold(f)(x, y(x)) dot (1, y'(x)) dif x. $
// 注：tex 原式在 dot (1, y'(x)) 后多乘了 sqrt(1 + (y'(x))^2)，由 tau dif bold(s) = (1, y'(x)) dif x 可知该因子应已消去，判定为笔误，已删除。

The two kinds of line integrals are related by
$
  integral_(limits(L)^harpoon.rt) P dif x + Q dif y + R dif z
  = integral_L (P cos alpha + Q cos beta + R cos gamma) dif s,
$
where $cos alpha$, $cos beta$, $cos gamma$ are the direction cosines of the unit tangent vector consistent with the orientation of $limits(L)^harpoon.rt$.
This relation allows the symmetry devices of scalar integrals to be applied to vector integrals.

#example(name: "Line Integral of a Vector Field")[
  Calculate $I = integral_(limits(L)^harpoon.rt) y dif x - x dif y$,
  where $limits(L)^harpoon.rt$ is the ellipse $x^2/a^2 + y^2/b^2 = 1$ traversed counterclockwise.
] <ex:line-integral-vector-ellipse>

#solution[
  Parametrize the ellipse by $x = a cos t$, $y = b sin t$, $t: 0 -> 2 pi$.
  Then $dif x = -a sin t dif t$, $dif y = b cos t dif t$, and
  $
    I = integral_0^(2 pi) (b sin t)(-a sin t) - (a cos t)(b cos t) dif t
    = -a b integral_0^(2 pi) (sin^2 t + cos^2 t) dif t
    = -2 pi a b.
  $
  As a check, Green's theorem gives the same value:
  $
    I = integral.double_D (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y
    = integral.double_D (-1 - 1) dif x dif y
    = -2 pi a b.
  $
]

#example(name: "A Path-Independent Line Integral")[
  Calculate $I = integral_(limits(L)^harpoon.rt) y dif x + x dif y$,
  where $limits(L)^harpoon.rt$ is any smooth curve from $(0, 0)$ to $(1, 1)$.
] <ex:line-integral-path-independent>

#solution[
  Here $P = y$ and $Q = x$ satisfy $frac(partial Q, partial x) = 1 = frac(partial P, partial y)$,
  so the integral is independent of the path.
  The form is exact with potential $u(x, y) = x y$,
  hence $I = u(1, 1) - u(0, 0) = 1$.
]

#definition(name: "Circulation")[
  Let $limits(Gamma)^harpoon.rt$ be a closed oriented smooth curve and $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ a continuous vector field on it. The value
  $
    integral.cont_(limits(Gamma)^harpoon.rt) bold(f) dot bold(tau) dif s = integral.cont_(limits(Gamma)^harpoon.rt) P dif x + Q dif y + R dif z,
  $
  where $bold(tau)$ is the unit tangent of $limits(Gamma)^harpoon.rt$, is called the *circulation* of $bold(f)$ along $limits(Gamma)^harpoon.rt$.
] <def:circulation>

The circulation measures the extent to which the field rotates along the curve in the chosen direction; Stokes' theorem below will convert it into a surface integral of the curl.

=== Surface Integral of Vector Field // 向量场的曲面积分（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Surface Integral of Vector Field")[
  Let $limits(Sigma)^harpoon.rt$ be an oriented smooth surface in $bb(R)^3$ (see #link(<def:surface-orientation>)[surface orientation]), and let $bold(f)(x, y, z) = P(x, y, z) bold(i) + Q(x, y, z) bold(j) + R(x, y, z) bold(k)$ be a vector-valued function on $limits(Sigma)^harpoon.rt$. Each point of the surface is assigned a unit normal vector $bold(n) = (cos alpha, cos beta, cos gamma)$. Then
  $
    integral.double_(limits(Sigma)^harpoon.rt) bold(f) dot bold(n) dif S
    = integral.double_(limits(Sigma)^harpoon.rt) [P cos alpha + Q cos beta + R cos gamma] dif S
  $
  is called the *surface integral of the vector field $bold(f)$ over the oriented surface $limits(Sigma)^harpoon.rt$* (if the right-hand side exists).
] <def:surface-integral-vector-field>

Consider a differential area element $dif S$ at a point $(x, y, z)$ on the surface $Sigma$. We form the vector $dif bold(S) = bold(n) dif S$, where $bold(n) = (cos alpha, cos beta, cos gamma)$ represents the unit normal vector of the surface $Sigma$ at $(x, y, z)$, pointing along the orientation of $Sigma$. The projection of $dif S$ onto the $y z$-plane is given by $cos alpha dif S$. Therefore, we denote
$ dif y and dif z = cos alpha dif S, quad dif z and dif x = cos beta dif S, quad dif x and dif y = cos gamma dif S. $
// 注：tex 原文写作 "onto the x-axis"（且该处 dif 误加粗），按 dy∧dz = cos alpha dif S 的几何含义改为向 yz 平面的投影。
Thus, the surface integral can be expressed as
$
  integral.double_(limits(Sigma)^harpoon.rt) bold(f) dot bold(n) dif S
  = integral.double_(limits(Sigma)^harpoon.rt) P dif y and dif z + Q dif z and dif x + R dif x and dif y
  = integral.double_(limits(Sigma)^harpoon.rt) P dif y dif z + Q dif z dif x + R dif x dif y,
$
where $dif y dif z$ is the simplified notation for $dif y and dif z$, etc. This surface integral is also referred to as the integral of the $2$-form
$ omega = P(x, y, z) dif y and dif z + Q(x, y, z) dif z and dif x + R(x, y, z) dif x and dif y. $
The second type of surface integral of $omega$ over the surface $limits(Sigma)^harpoon.rt$ is denoted as
$ integral.double_(limits(Sigma)^harpoon.rt) omega. $

#theorem(name: "Computation of Surface Integrals of Vector Fields")[
  Let $limits(Sigma)^harpoon.rt$ be a smooth oriented surface parameterized by $bold(r)(u, v) = (x(u, v), y(u, v), z(u, v))$, $(u, v) in D$, where $D$ is a closed region with piecewise smooth boundary in the $u v$-plane, and let $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ be continuous on $limits(Sigma)^harpoon.rt$. Suppose $x, y, z$ have continuous first-order partial derivatives with respect to $u$ and $v$ on $D$, and the associated Jacobian matrix is of full rank. Then
  $
    integral.double_(limits(Sigma)^harpoon.rt) bold(f) dot bold(n) dif S
    & = integral.double_(limits(Sigma)^harpoon.rt) [P cos alpha + Q cos beta + R cos gamma] dif S \
    & = integral.double_D bold(f)(bold(r)(u, v)) dot lr((frac(partial bold(r), partial u) times frac(partial bold(r), partial v))) dif u dif v \
    & = plus.minus integral.double_D [P(x(u, v), y(u, v), z(u, v)) frac(partial (y, z), partial (u, v)) + Q(x(u, v), y(u, v), z(u, v)) frac(partial (z, x), partial (u, v)) \
      & quad quad + R(x(u, v), y(u, v), z(u, v)) frac(partial (x, y), partial (u, v))] dif u dif v,
  $
  where the sign $plus.minus$ depends on whether the orientation of $limits(Sigma)^harpoon.rt$ is consistent with the direction of $lr((frac(partial bold(r), partial u) times frac(partial bold(r), partial v)))$ (cf. #link(<prop:parameterization-induced-orientation>)[the orientation induced by a parameterization]).
] <thm:surface-integral-vector-computation>

#note(title: "Differential Elements via the Tangent Map and Pullback")[
  Every conversion formula in this chapter---for $dif s$, $dif bold(s)$, $dif S$, $dif bold(S)$, and for the area and volume elements in change of variables---is the same geometric operation: a parameterization $bold(r): D subset.eq bb(R)^k -> bb(R)^n$ ($k <= n$) maps an infinitesimal parallelotope in the parameter domain linearly, through its tangent map (differential) $dif bold(r)$, to an infinitesimal parallelotope in the tangent space of its image.
  The conversion factor is the $k$-dimensional size of this image parallelotope, with a sign added when orientation is retained.

  *Tangent map (pushforward).*
  At a regular point, $dif bold(r)$ sends the coordinate increments of the parameter domain to tangent vectors of the image:
  $ dif u mapsto bold(r)_u dif u, quad dif v mapsto bold(r)_v dif v, quad dif t mapsto bold(r)'(t) dif t, $
  for a surface $bold(r)(u, v)$ and a curve $bold(r)(t)$, respectively.
  Thus an infinitesimal rectangle with sides $dif u$ and $dif v$ becomes the parallelogram spanned by $bold(r)_u dif u$ and $bold(r)_v dif v$, while an interval $dif t$ becomes the tangent vector $bold(r)'(t) dif t$.
  In coordinates, $dif bold(r)$ is represented by the Jacobian matrix $J$, whose columns are the tangent vectors; the $k$-dimensional volume scaling of this linear map is what all the formulas below compute.

  *Size: scalar (first-kind) elements.*
  Keeping only the size of the image parallelotope gives
  $ dif s = norm(bold(r)'(t)) dif t, quad dif S = norm(bold(r)_u times bold(r)_v) dif u dif v = sqrt(E G - F^2) dif u dif v, $
  while for a map between domains of the same dimension ($k = n$) the $k$-volume is scaled by $abs("det" J)$:
  $ dif x dif y = abs("det" J) dif u dif v, quad dif V = abs("det" J) dif u dif v dif w, $
  for example $dif x dif y = r dif r dif theta$ in polar coordinates.
  The factor is always a positive scalar, because orientation has been discarded.

  *Orientation: vector (second-kind) elements.*
  Retaining the direction of the mapping gives
  $ dif bold(s) = bold(tau) dif s = bold(r)'(t) dif t, quad dif bold(S) = bold(n) dif S = plus.minus (bold(r)_u times bold(r)_v) dif u dif v, $
  where the sign chooses between the two orientations of the surface and reverses when the parameterization orientation is reversed.
  Here no norm is taken, since taking a norm would erase the orientation; this is the geometric content of the theorem above and of the coordinate projections $dif y and dif z$, $dif z and dif x$, $dif x and dif y$.

  *Pullback.*
  A differential $k$-form is an oriented infinitesimal $k$-volume element, and the wedge product encodes its alternating orientation.
  For a smooth parameterization $bold(r): D -> M = bold(r)(D)$, the pullback $bold(r)^* omega$ replaces the coordinates of $omega$ by $bold(r)$ and its differentials by the differentials of the coordinate functions; integrating over the parameter domain gives
  $ integral_M omega = integral_D bold(r)^* omega. $
  Pulling back the flux form $omega = P dif y and dif z + Q dif z and dif x + R dif x and dif y$ along $bold(r)(u, v)$ yields
  $ bold(r)^* omega = bold(f)(bold(r)(u, v)) dot (bold(r)_u times bold(r)_v) dif u and dif v, $
  which is exactly the integrand in #link(<thm:surface-integral-vector-computation>)[the theorem above]; the sign $plus.minus$ records whether the orientation of $Sigma$ agrees with the orientation induced by the parameterization.
  Pulling back a scalar density instead gives the corresponding norm or absolute determinant, i.e. the first-kind formula: orientation is automatically retained by forms and automatically discarded by densities.

  *Why determinants and Gram determinants.*
  When $k = n$, the Jacobian matrix $J$ is square and the $k$-volume scaling is $abs("det" J)$.
  When $k < n$, as for a curve or surface in $bb(R)^3$, $J$ is an $n times k$ matrix and has no determinant of its own; the $k$-volume of its image is
  $ sqrt("det"(J^"T" J)) = norm(bold(r)_u times bold(r)_v) = sqrt(E G - F^2) $
  for a surface, since $J^"T" J = mat(E, F; F, G)$.
  Both cases are the same statement: the tangent map sends the unit parameter parallelotope to the image parallelotope, and the conversion factor is the $k$-dimensional volume of the latter, signed or unsigned.

  Finally, the exterior derivative commutes with pullback, $dif(bold(r)^* omega) = bold(r)^*(dif omega)$, and the vector operators $nabla$, $nabla times$, and $nabla dot$ are the coordinate expressions of $dif$ and the Hodge star $star$ from #link(<def:hodge-star>)[the preceding section]; this is why Green's, Stokes', and Gauß's formulas all take the form $integral_(partial M) omega = integral_M dif omega$, which after a pullback to a parameter domain is an ordinary integral of a single differential form.
]

In particular, if the surface $limits(Sigma)^harpoon.rt$ is given by $z = z(x, y)$, $(x, y) in D_(x y)$, where $D_(x y)$ is a closed region with piecewise smooth boundary in the $x y$-plane, and $R(x, y, z)$ is continuous on $D_(x y)$, then
$
  integral.double_(limits(Sigma)^harpoon.rt) R(x, y, z) dif x dif y = plus.minus integral.double_(D_(x y)) R(x, y, z(x, y)) dif x dif y,
$
where the sign $plus.minus$ depends on whether the orientation of $limits(Sigma)^harpoon.rt$ is upward or downward.

The two kinds of surface integrals are related by
$
  integral.double_(limits(Sigma)^harpoon.rt) P dif y dif z + Q dif z dif x + R dif x dif y
  = integral.double_Sigma (P cos alpha + Q cos beta + R cos gamma) dif S,
$
where $cos alpha$, $cos beta$, $cos gamma$ are the direction cosines of the unit normal consistent with the orientation of $limits(Sigma)^harpoon.rt$.

For a surface $z = z(x, y)$ oriented upward, the unit normal is
$bold(n) = (-z_x, -z_y, 1) / sqrt(1 + z_x^2 + z_y^2)$,
and the three terms reduce to one double integral over the projection $D_(x y)$:
$
  integral.double_(limits(Sigma)^harpoon.rt) P dif y dif z + Q dif z dif x + R dif x dif y
  = integral.double_(D_(x y)) (-P z_x - Q z_y + R) dif x dif y,
$
with the whole sign reversed for the downward orientation.
This *one-projection method* avoids projecting onto three coordinate planes separately.

#example(name: "Surface Integral of a Vector Field by One Projection")[
  Calculate $I = integral.double_(limits(Sigma)^harpoon.rt) x dif y dif z + y dif z dif x + z dif x dif y$,
  where $limits(Sigma)^harpoon.rt$ is the upper hemisphere $z = sqrt(R^2 - x^2 - y^2)$ oriented upward.
] <ex:surface-integral-vector-one-projection>

#solution[
  For $z = sqrt(R^2 - x^2 - y^2)$ we have $z_x = -x/z$ and $z_y = -y/z$.
  By the one-projection formula,
  $
    I = integral.double_(D_(x y)) (x^2/z + y^2/z + z) dif x dif y
    = integral.double_(D_(x y)) (x^2 + y^2 + z^2)/z dif x dif y
    = integral.double_(D_(x y)) R^2/z dif x dif y,
  $
  where $D_(x y)$ is the disk $x^2 + y^2 <= R^2$.
  In polar coordinates,
  $
    I = integral_0^(2 pi) dif theta integral_0^R R^2/sqrt(R^2 - r^2) r dif r
    = 2 pi R^2 dot [-sqrt(R^2 - r^2)]_0^R
    = 2 pi R^3.
  $
]

#definition(name: "Flux")[
  Let $limits(Sigma)^harpoon.rt$ be an oriented smooth surface with unit normal field $bold(n)$ pointing to the chosen side, and let $bold(f)$ be a continuous vector field on it. The value
  $
    integral.double_(limits(Sigma)^harpoon.rt) bold(f) dot bold(n) dif S
  $
  is called the *flux* of $bold(f)$ across $limits(Sigma)^harpoon.rt$ (with respect to the chosen side).
] <def:flux>

For a closed surface the normal is always taken to point outward unless stated otherwise. The flux measures the net amount of field passing through the surface in the direction of $bold(n)$; Gauß's theorem below will convert the flux through a closed surface into a volume integral of the divergence.

== Stokes' Formula // 斯托克斯公式

// 注：tex 中本节开头的 "Newton-Leibniz Formula" leftbarTitle 为空壳（无任何内容），未迁移。

#note(
  title: "Physical Reading of Divergence and Curl",
)[
  Let $bold(f)$ be a $C^1$ vector field. The *divergence* is the volume density of outward flux: for a small closed region $Omega$ of volume $V$ containing the point $P$, the quantity $1/V integral.double.double_(partial Omega) bold(f) dot bold(n) dif S$ approximates $nabla dot bold(f)(P)$, and the approximation becomes an equality in the limit $Omega -> P$. Dually, the component $(nabla times bold(f)) dot bold(n)$ is the area density of circulation: for a small oriented disk $Sigma$ with unit normal $bold(n)$, boundary $Gamma$, and area $S$, the circulation of $bold(f)$ around $Gamma$ is approximated by $S dot ((nabla times bold(f)) dot bold(n))$. The formulas of this section make these density statements integral: Gauß's theorem sums the flux density over a volume, while Green's and Stokes' theorems sum the circulation density over an oriented surface; for Green's theorem the relevant component is $Q_x - P_y$, the $bold(k)$-component of the curl of the planar field $(P, Q, 0)$.
]

=== Green's Formula // 格林公式（原 leftbarTitle 非空壳，升级为小节）

Consider two kinds of special oriented closed regions in the $x y$-plane, as shown in @fig:special-region-1. As for the first region $limits(M)^harpoon.rt$, it consists of four oriented curves:

#terms(
  terms.item([$limits(C_1)^harpoon.rt$], [$y = phi_1 (x)$, $x in [a, b]$.]),
  terms.item([$limits(C_2)^harpoon.rt$], [$x = b$, $y in [phi_1 (b), phi_2 (b)]$; it can be reduced to a point.]),
  terms.item([$limits(C_3)^harpoon.rt$], [$y = phi_2 (x)$, $x in [a, b]$.]),
  terms.item([$limits(C_4)^harpoon.rt$], [$x = a$, $y in [phi_1 (a), phi_2 (a)]$; it can be reduced to a point.]),
)

The second region is similar.

#figure(
  image("img/green-special-regions.svg", width: 95%),
  caption: [Two special oriented closed regions.],
) <fig:special-region-1>

Denote $integral.cont_(partial limits(M)^harpoon.rt)$ as the line integral along the boundary of the region $limits(M)^harpoon.rt$; then we have the following lemma.

#lemma(name: "Green's Lemma on Special Regions")[
  + Let $partial limits(M)^harpoon.rt$ be the boundary of the first region in @fig:special-region-1, and let $P(x, y) in C^1 (M)$. Then
    $
      integral.cont_(partial limits(M)^harpoon.rt) P dif x = -integral.double_(limits(M)^harpoon.rt) frac(partial P, partial y) dif x and dif y.
    $
  + Let $partial limits(M)^harpoon.rt$ be the boundary of the second region in @fig:special-region-1, and let $Q(x, y) in C^1 (M)$. Then
    $
      integral.cont_(partial limits(M)^harpoon.rt) Q dif y = integral.double_(limits(M)^harpoon.rt) frac(partial Q, partial x) dif x and dif y.
    $
] <lem:green-special-regions>

#theorem(name: "Green's Theorem")[
  Let $limits(M)^harpoon.rt$ be an oriented closed region in $bb(R)^2$, and $omega = P dif x + Q dif y in C^1 (M)$. If $partial limits(M)^harpoon.rt$ can be split into finitely many first and second regions in @fig:special-region-1 simultaneously (non-overlapping, no shared interior points), then
  $
    integral.cont_(partial limits(M)^harpoon.rt) P dif x + Q dif y
    & = integral.double_(limits(M)^harpoon.rt) (frac(partial Q, partial x) - frac(partial P, partial y)) dif x and dif y \
    & = integral.double_M (frac(partial Q, partial x) - frac(partial P, partial y)) dif x dif y,
  $
  where $dif x and dif y$ is the directed area element, while $dif x dif y$ is the unsigned area element. Equivalently,
  $
    integral.cont_(partial limits(M)^harpoon.rt) omega = integral.double_(limits(M)^harpoon.rt) dif omega,
  $
  where $partial limits(M)^harpoon.rt$ is the induced orientation of $limits(M)^harpoon.rt$.
] <thm:green-theorem>

#note[
  The induced orientation mentioned above is characterized as follows. For a plane region $limits(M)^harpoon.rt$ with positive (counterclockwise) orientation, the induced orientation of the boundary $partial limits(M)^harpoon.rt$ is such that the region always lies on the left when one walks along the boundary with this orientation. For an oriented surface $limits(M)^harpoon.rt$ in $bb(R)^3$ (as in Gauß's and Stokes' theorems below), the induced orientation of the boundary curve $partial limits(M)^harpoon.rt$ is determined by the chosen unit normal field of the surface: walking along the boundary with the head pointing along the normal, the surface lies on the left; in particular, for Gauß's formula, the boundary surface $partial limits(M)^harpoon.rt$ adopts the outward normal orientation.
] <note:induced-orientation>
// 兑现 P0-3（§14.5）边界诱导定向前瞻承诺。

#corollary(name: "Divergence Form of Green's Theorem")[
  Let $limits(M)^harpoon.rt$ be an oriented closed region in $bb(R)^2$ with positively oriented boundary, and let $bold(f) = P bold(i) + Q bold(j) in C^1 (limits(M)^harpoon.rt)$. Then
  $
      & integral.cont_(partial limits(M)^harpoon.rt) (-Q dif x + P dif y) =
        integral.cont_(partial limits(M)^harpoon.rt) bold(f) dot bold(n) dif s \
    = & integral.double_(limits(M)^harpoon.rt) (frac(partial P, partial x) + frac(partial Q, partial y)) dif x dif y
        = integral.double_(limits(M)^harpoon.rt) nabla dot bold(f) dif x dif y,
  $
  where $bold(n)$ is the unit outward normal along $partial limits(M)^harpoon.rt$.
] <cor:green-divergence-form>

#proof[
  Apply #link(<thm:green-theorem>)[Green's theorem] to the $1$-form $omega = P dif y - Q dif x$, whose exterior derivative is
  $
    dif omega = (frac(partial P, partial x) + frac(partial Q, partial y)) dif x and dif y.
  $
  Along the positively oriented boundary, the outward flux element satisfies $bold(n) dif s = (dif y, -dif x)$, so $integral.cont_(partial limits(M)^harpoon.rt) bold(f) dot bold(n) dif s = integral.cont_(partial limits(M)^harpoon.rt) P dif y - Q dif x$, and the assertion follows.
]

This is the two-dimensional divergence theorem: it converts the integral of $nabla dot bold(f)$ over a planar region into the outward flux through its boundary, and it is the planar special case of #link(<thm:gauss-theorem>)[Gauß's theorem].

Substituting particular fields in the divergence form yields the two classical integral identities of potential theory, in which $Delta$ denotes the Laplacian of #link(<def:laplacian>)[the preceding section].

#corollary(name: "Green's First Identity")[
  Let $limits(M)^harpoon.rt$ be an oriented closed region in $bb(R)^2$ with positively oriented piecewise smooth boundary, let $u in C^1 (limits(M)^harpoon.rt)$ and $v in C^2 (limits(M)^harpoon.rt)$. Then
  $
    integral.double_(limits(M)^harpoon.rt) nabla dot (u nabla v) dif x dif y =
    integral.double_(limits(M)^harpoon.rt) (nabla u dot nabla v + u Delta v) dif x dif y = integral.cont_(partial limits(M)^harpoon.rt) u frac(partial v, partial n) dif s,
  $
  where $frac(partial v, partial n) = nabla v dot bold(n)$ is the directional derivative of $v$ along the outward unit normal $bold(n)$.
] <cor:green-first-identity>

#corollary(name: "Green's Second Identity")[
  Under the hypotheses of #link(<cor:green-first-identity>)[Green's first identity] with $u, v in C^2 (limits(M)^harpoon.rt)$,
  $
    integral.double_(limits(M)^harpoon.rt) nabla dot (u nabla v - v nabla u) dif x dif y =
    integral.double_(limits(M)^harpoon.rt) (u Delta v - v Delta u) dif x dif y = integral.cont_(partial limits(M)^harpoon.rt) (u frac(partial v, partial n) - v frac(partial u, partial n)) dif s.
  $
] <cor:green-second-identity>

#proof[
  For the first identity, apply #link(<cor:green-divergence-form>)[the divergence form] to the field $bold(f) = u nabla v$: by the product rule of #link(<prop:div-curl-calculus>)[the calculus of divergence and curl], $nabla dot (u nabla v) = nabla u dot nabla v + u Delta v$, while $bold(f) dot bold(n) = u nabla v dot bold(n) = u frac(partial v, partial n)$. The second identity follows by interchanging $u$ and $v$ in the first identity and subtracting, which eliminates the symmetric term $nabla u dot nabla v$.
]

#example(name: "Green's Theorem with a Completing Line Segment")[
  Calculate $I = integral_L (e^x sin y - y) dif x + (e^x cos y - 1) dif y$,
  where $L$ is the upper semicircle $x^2 + y^2 = 2 x$ ($y >= 0$) from $O(0, 0)$ to $A(2, 0)$.
] <ex:green-completion>

#solution[
  Let $P = e^x sin y - y$ and $Q = e^x cos y - 1$.
  Then
  $
    frac(partial Q, partial x) - frac(partial P, partial y) = e^x cos y - (e^x cos y - 1) = 1.
  $
  The curve $L$ is not closed.
  Complete it with the line segment $L_1$ from $A(2, 0)$ back to $O(0, 0)$ along the $x$-axis;
  then $L + L_1$ is the positively oriented boundary of the upper half disk
  $D = lr({(x, y) in bb(R)^2 | (x - 1)^2 + y^2 <= 1, y >= 0})$.
  On $L_1$ we have $y = 0$ and $dif y = 0$, so $P dif x + Q dif y = 0$,
  and Green's theorem yields
  $
    I + integral_(L_1) P dif x + Q dif y = integral.double_D 1 dif x dif y = pi/2.
  $
  Therefore $I = pi/2$.
]

=== Gauß's Formula // 高斯公式（原 leftbarTitle 非空壳，升级为小节）

Consider three kinds of special oriented closed surfaces in $bb(R)^3$, as shown in @fig:special-region-2. As for the first surface $limits(M)^harpoon.rt$ ($limits(M)^harpoon.rt$ adopts the positive orientation (right-hand system), and $partial limits(M)^harpoon.rt$ adopts the outward normal orientation), it consists of three oriented surfaces:

#terms(
  terms.item([$limits(Sigma_1)^harpoon.rt$], [$z = phi_1 (x, y)$, $(x, y) in Delta_1$.]),
  terms.item([$limits(Sigma_2)^harpoon.rt$], [$z = phi_2 (x, y)$, $(x, y) in Delta_1$.]),
  terms.item(
    [$limits(Sigma_3)^harpoon.rt$],
    [A cylindrical surface taking $partial Delta_1$ as the directrix, with the generatrix paralleling to the $O z$-axis; of course, it can also be reduced to a closed curve.],
  ),
)

The second and third surfaces are similar.

#figure(
  image("img/gauss-special-surfaces.svg", width: 95%),
  caption: [Three special oriented closed surfaces (only the first two are shown).],
) <fig:special-region-2>

Denote $integral.surf_(partial limits(M)^harpoon.rt)$ as the surface integral over the boundary of the region $limits(M)^harpoon.rt$; then we have the following lemma.

#lemma(name: "Gauß's Lemma on Special Regions")[
  + Let $partial limits(M)^harpoon.rt$ be the boundary of the first surface in @fig:special-region-2, and let $R(x, y, z) in C^1 (M)$. Then
    $
      integral.surf_(partial limits(M)^harpoon.rt) R dif x and dif y = integral.vol_(limits(M)^harpoon.rt) frac(partial R, partial z) dif x and dif y and dif z.
    $
  + Let $partial limits(M)^harpoon.rt$ be the boundary of the second surface in @fig:special-region-2, and let $P(x, y, z) in C^1 (M)$. Then
    $
      integral.surf_(partial limits(M)^harpoon.rt) P dif y and dif z = integral.vol_(limits(M)^harpoon.rt) frac(partial P, partial x) dif x and dif y and dif z.
    $
  + Let $partial limits(M)^harpoon.rt$ be the boundary of the third surface in @fig:special-region-2, and let $Q(x, y, z) in C^1 (M)$. Then
    $
      integral.surf_(partial limits(M)^harpoon.rt) Q dif z and dif x = integral.vol_(limits(M)^harpoon.rt) frac(partial Q, partial y) dif x and dif y and dif z.
    $
] <lem:gauss-special-regions>

#theorem(name: "Gauß's Theorem")[
  Let $limits(Omega)^harpoon.rt$ be an oriented closed region in $bb(R)^3$, and $omega = P dif y and dif z + Q dif z and dif x + R dif x and dif y in C^1 (M)$. If $partial limits(Omega)^harpoon.rt$ can be split into finitely many first, second and third regions in @fig:special-region-2 simultaneously (non-overlapping, no shared interior points), then
  $
    integral.surf_(partial limits(Omega)^harpoon.rt) P dif y and dif z + Q dif z and dif x + R dif x and dif y
    = integral.vol_(limits(Omega)^harpoon.rt) (frac(partial P, partial x) + frac(partial Q, partial y) + frac(partial R, partial z)) dif x and dif y and dif z,
  $
  or, in vector form, with $bold(f) = P bold(i) + Q bold(j) + R bold(k)$ and $bold(n)$ the outward unit normal of $partial limits(Omega)^harpoon.rt$,
  $
    integral.surf_(partial limits(Omega)^harpoon.rt) bold(f) dot bold(n) dif S
    = integral.vol_(limits(Omega)^harpoon.rt) nabla dot bold(f) dif x and dif y and dif z,
  $
  or equivalently,
  $
    integral.surf_(partial limits(Omega)^harpoon.rt) omega = integral.vol_(limits(Omega)^harpoon.rt) dif omega,
  $
  where $partial limits(Omega)^harpoon.rt$ is the induced orientation of $limits(Omega)^harpoon.rt$.
] <thm:gauss-theorem>
// 注：tex 中该定理 "then:" 连续重复两次，且分割条件误引 fig:SpecialRegion1（应为 fig:SpecialRegion2），均已修正。

#example(name: "Gauß's Theorem with a Completing Disk")[
  Calculate $I = integral.double_(limits(Sigma)^harpoon.rt) x dif y dif z + y dif z dif x + z dif x dif y$,
  where $limits(Sigma)^harpoon.rt$ is the upper hemisphere $z = sqrt(R^2 - x^2 - y^2)$ oriented upward.
] <ex:gauss-completion>

#solution[
  The surface $limits(Sigma)^harpoon.rt$ is not closed.
  Add the disk $Sigma_1 = lr({(x, y, z) in bb(R)^3 | x^2 + y^2 <= R^2, z = 0})$ oriented downward;
  then $Sigma + Sigma_1$ bounds the upper half ball $Omega$ with the outward orientation.
  By Gauß's theorem,
  $
    I + integral.double_(limits(Sigma_1)^harpoon.rt) x dif y dif z + y dif z dif x + z dif x dif y
    = integral.triple_Omega (1 + 1 + 1) dif V
    = 3 dot (2 pi R^3)/3
    = 2 pi R^3.
  $
  On $Sigma_1$ the normal is $(0, 0, -1)$,
  so only the $z$-term survives; since $z = 0$ on $Sigma_1$, the integral over $Sigma_1$ vanishes.
  Hence $I = 2 pi R^3$.
]

=== Stokes' Formula // 斯托克斯定理（原 leftbarTitle 非空壳，升级为小节）

#theorem(name: "Stokes' Theorem")[
  Let $limits(M)^harpoon.rt$ be an oriented smooth surface in $bb(R)^3$ with boundary $partial limits(M)^harpoon.rt$, and $omega = P dif x + Q dif y + R dif z in C^1 (M)$. Then
  $
    integral.cont_(partial limits(M)^harpoon.rt) P dif x + Q dif y + R dif z
    & = integral.double_(limits(M)^harpoon.rt) (frac(partial R, partial y) - frac(partial Q, partial z)) dif y and dif z \
    & quad + (frac(partial P, partial z) - frac(partial R, partial x)) dif z and dif x + (frac(partial Q, partial x) - frac(partial P, partial y)) dif x and dif y \
    & = integral.double_(limits(M)^harpoon.rt) mat(
      delim: "|",
      dif y and dif z, dif z and dif x, dif x and dif y;
      frac(partial, partial x), frac(partial, partial y), frac(partial, partial z);
      P, Q, R,
    ) \
    & = integral.double_(limits(M)^harpoon.rt) mat(
      delim: "|",
      cos alpha, cos beta, cos gamma;
      frac(partial, partial x), frac(partial, partial y), frac(partial, partial z);
      P, Q, R,
    ) dif S \
    & = integral.double_(limits(M)^harpoon.rt) (nabla times bold(f)) dot bold(n) dif S,
  $
  or, in vector form, with $bold(f) = P bold(i) + Q bold(j) + R bold(k)$, $bold(tau)$ the unit tangent of $partial limits(M)^harpoon.rt$ and $bold(n)$ the unit normal of $limits(M)^harpoon.rt$ consistent with its orientation,
  $
    integral.cont_(partial limits(M)^harpoon.rt) bold(f) dot bold(tau) dif s
    = integral.double_(limits(M)^harpoon.rt) (nabla times bold(f)) dot bold(n) dif S,
  $
  or equivalently,
  $
    integral.cont_(partial limits(M)^harpoon.rt) omega = integral.double_(limits(M)^harpoon.rt) dif omega,
  $
  where $partial limits(M)^harpoon.rt$ is the induced orientation of $limits(M)^harpoon.rt$.
] <thm:stokes-theorem>
// 注：tex 中该定理条件写作 omega in C^1(Sigma)，与曲面记号 M 不一致，已统一为 C^1(M)。

#example(name: "Stokes' Formula for a Triangle")[
  Calculate $I = integral.cont_(limits(Gamma)^harpoon.rt) z dif x + x dif y + y dif z$,
  where $limits(Gamma)^harpoon.rt$ is the boundary of the triangle cut from the plane $x + y + z = 1$
  by the coordinate planes,
  oriented counterclockwise as seen from the positive $z$-axis.
] <ex:stokes-triangle>

#solution[
  Let $Sigma$ be the triangular part of the plane $x + y + z = 1$ in the first octant.
  The unit normal induced by the orientation of $limits(Gamma)^harpoon.rt$ is
  $bold(n) = 1/sqrt(3) (1, 1, 1)$,
  so $cos alpha = cos beta = cos gamma = 1/sqrt(3)$.
  By Stokes' formula,
  $
    I = integral.double_Sigma (dif y dif z + dif z dif x + dif x dif y)
    = integral.double_Sigma (cos alpha + cos beta + cos gamma) dif S
    = sqrt(3) "Area"(Sigma).
  $
  The triangle has vertices $(1, 0, 0)$, $(0, 1, 0)$, $(0, 0, 1)$
  and side length $sqrt(2)$, hence $"Area"(Sigma) = sqrt(3)/2$.
  Therefore $I = sqrt(3) dot sqrt(3)/2 = 3/2$.
]

=== Computational Strategies and Common Mistakes // 计算策略与常见错误
The choice among the computational tools can be summarized as follows:


#tex-table(
  ("Situation", "Recommended tool"),
  ([Closed plane curve], [Green's theorem]),
  (
    [Non-closed plane curve, exact or simple integrand],
    [Parametrization, potential function, or completing line segment + Green],
  ),
  ([Closed surface], [Gauß's theorem]),
  ([Open surface with an easy completion], [Adding a disk or plane + Gauß]),
  ([Closed space curve], [Stokes' formula]),
  ([Space curve that is not closed], [Parametrization]),
)

#caution(title: "Common Mistakes in Line and Surface Integrals")[
  - Orientation signs: Green's theorem requires the positive boundary, Gauß's theorem the outward normal, Stokes' formula the right-hand orientation.
  - Singularities: never apply Green's or Gauß's theorem when the integrand is singular inside the region; dig a small hole instead.
  - After completing a curve or surface, subtract the integral over the added piece, with its correct sign.
  - For scalar integrals the lower limit of the parameter must be less than the upper limit; for vector integrals the limits follow the orientation, not their size.
]

A standard pipeline for a line or surface integral:

1. *Identify the kind.* Scalar integral (arc length / area) or vector integral (work / flux).
2. *Scalar integrals.* Parametrize or project, then evaluate the resulting one- or two-dimensional integral.
3. *Vector integrals.* Check closure first:
  - closed curve -> Green (plane) or Stokes (space);
  - closed surface -> Gauß;
  - otherwise parametrize directly, or complete the curve/surface and subtract.
4. *Check orientation and singularities* throughout the computation.

== Closed and Exact Differential Forms // 闭形式与恰当微分形式

#definition(name: "Closed and Exact Differential Forms")[
  Let $U subset.eq bb(R)^n$ be an open set and $omega$ be a $C^r$ ($r >= 1$) $k$-form on $U$.
  + If $dif omega = 0$, then $omega$ is called a *closed form*.
  + If there exists a $C^(r+1)$ $(k-1)$-form $eta$ such that $omega = dif eta$, then $omega$ is called an *exact differential form*.
] <def:closed-exact-forms>

#theorem(name: "Necessary Condition for Exactness")[
  Let $U subset.eq bb(R)^n$ be an open set and $omega$ be a $C^1$ $k$-form on $U$. If $omega$ is exact, then $omega$ is closed. The converse is not necessarily true.
] <thm:exact-implies-closed>

We only discuss the case of $1$-forms in $bb(R)^2$ below.

Let $omega = P(x, y) dif x + Q(x, y) dif y$ be a $C^1$ $1$-form on an open set $U subset.eq bb(R)^2$. For any points $A, B in U$, a piecewise smooth simple closed curve on $U$ is called a *path* from $A$ to $B$ if it starts at $A$ and ends at $B$.

For any path $limits(L)^harpoon.rt$ from $A$ to $B$, if
$ integral_(limits(L)^harpoon.rt) omega = integral_A^B omega, $
where the right-hand side is independent of the choice of the path $limits(L)^harpoon.rt$, then the line integral of $omega$ is said to be *path-independent* on $U$.

#theorem(name: "Path-Independence Criteria for $1$-Forms")[
  Let $U subset.eq bb(R)^2$ be a simply connected open region, and $omega = P(x, y) dif x + Q(x, y) dif y$ be a $C^1$ $1$-form on $U$. Then the following statements are equivalent:
  + $omega$ is exact on $U$, i.e., there exists a $C^2$ function $F(x, y)$ on $U$ such that
    $ dif F = omega = P dif x + Q dif y. $
    At this time, $F(x, y)$ is called a *potential function* of $omega$ on $U$, and
    $
      F(x, y) = integral_((x_0, y_0))^((x, y)) omega + C = integral_(x_0)^x P(t, y_0) dif t + integral_(y_0)^y Q(x, s) dif s + C,
    $
    where $(x_0, y_0)$ is a fixed point in $U$ and $C$ is an arbitrary constant.
  + $omega$ is closed on $U$, i.e.,
    $ frac(partial P, partial y) = frac(partial Q, partial x). $
  + The line integral of $omega$ is path-independent on $U$.
  + For any piecewise smooth simple closed curve $limits(L)^harpoon.rt$ on $U$,
    $ integral.cont_(limits(L)^harpoon.rt) omega = 0. $
] <thm:path-independence-criteria>
// 注：tex 原文写作 "U in R^2"，按单连通开集含义应为 "U subset.eq R^2"，已修正。

#example(name: "Integral of the Angle Form")[
  Calculate
  $ I = integral.cont_(limits(C)^harpoon.rt) frac(cos(bold(r), bold(n)), r) dif s, $
  where $limits(C)^harpoon.rt$ is a piecewise smooth simple closed curve, $bold(r) = (x, y)$, $r = norm(bold(r)) = sqrt(x^2 + y^2)$, and $bold(n)$ is the unit outward normal vector of $limits(C)^harpoon.rt$.
] <ex:angle-form-integral>
// 注：tex 原文未提供解答，此处解答为迁移时补写（经用户确认）。

#solution[
  Assume that $limits(C)^harpoon.rt$ is positively oriented. Since $bold(n) dif s = (dif y, -dif x)$, we have
  $ I = integral.cont_(limits(C)^harpoon.rt) frac(x dif y - y dif x, x^2 + y^2), $
  whose integrand is the *angle form* $omega = dif theta$, where $theta$ denotes the polar angle. Let $P = frac(-y, x^2 + y^2)$ and $Q = frac(x, x^2 + y^2)$; then
  $
    frac(partial Q, partial x) - frac(partial P, partial y) = frac(y^2 - x^2, (x^2 + y^2)^2) - frac(y^2 - x^2, (x^2 + y^2)^2) = 0,
  $
  wherever $(x, y) != (0, 0)$.

  + *The origin lies outside $limits(C)^harpoon.rt$.* Let $D$ be the interior of $limits(C)^harpoon.rt$. Since $P, Q in C^1$ on a neighborhood of the closed region $overline(D)$, #link(<thm:green-theorem>)[Green's theorem] yields
    $ I = integral.double_D 0 dif x dif y = 0. $
  + *The origin lies inside $limits(C)^harpoon.rt$.* Let $C_epsilon$ be the circle $x^2 + y^2 = epsilon^2$ oriented clockwise, with $epsilon > 0$ small enough that the disk it bounds lies inside $limits(C)^harpoon.rt$. Applying Green's theorem to the annular region between $limits(C)^harpoon.rt$ and $C_epsilon$, on whose closure $P, Q in C^1$, gives
    $ 0 = I + integral.cont_(limits(C_epsilon)^harpoon.rt) omega, $
    and the parametrization $x = epsilon cos t, y = epsilon sin t$ $(t: 2 pi -> 0)$ gives
    $ integral.cont_(limits(C_epsilon)^harpoon.rt) omega = integral_(2 pi)^0 dif t = -2 pi, $
    hence $I = 2 pi$.

  In summary,
  $ I = cases(2 pi quad & "if the origin lies inside" limits(C)^harpoon.rt, 0 quad & "otherwise") $
  (with the sign reversed if $limits(C)^harpoon.rt$ is negatively oriented), i.e., $I slash 2 pi$ is the number of turns that $limits(C)^harpoon.rt$ makes around the origin.
]

// B16: ch16 Integrals with Variable Parameters（变参积分）

= Integrals with Variable Parameters // 变参积分

== Definite Integrals with Variable Parameters // 变限定积分

#definition(name: "Definite Integral with Variable Parameters")[
  Let $f(x, y)$ be defined on $[a, b] times [c, d]$. For each fixed $y in [c, d]$, if the definite integral
  $ I(y) = integral_a^b f(x, y) dif x $
  exists, then $I(y)$ is called a *definite integral with variable parameter $y$*.
] <def:definite-integral-variable-parameter>

In the *proper* setting of the definition above, no uniform convergence is needed: continuity of $f$ alone already guarantees the existence, continuity, and integrability of $I(y)$, and differentiability follows under mild extra hypotheses. The next theorems collect these facts; their counterparts for improper integrals, where uniform convergence becomes essential, are developed in the subsequent sections.

#theorem(name: "Continuity of the Parameter Integral")[
  Let $f in C([a, b] times [c, d])$. Then $I(y) = integral_a^b f(x, y) dif x$ exists for every $y in [c, d]$ and belongs to $C[c, d]$; equivalently, for every $y_0 in [c, d]$,
  $ lim_(y -> y_0) integral_a^b f(x, y) dif x = integral_a^b lim_(y -> y_0) f(x, y) dif x, $
  that is, the limit and the integral can be interchanged.
] <thm:continuity-proper-parameter>

#proof[
  For each fixed $y in [c, d]$ the function $x -> f(x, y)$ is continuous on $[a, b]$, hence Riemann integrable (this is also immediate from #link(<thm:lebesgue>)[Lebesgue's criterion]), so $I(y)$ is well defined. Since $[a, b] times [c, d]$ is compact, $f$ is uniformly continuous on it: given $epsilon > 0$ there is $delta > 0$ such that $abs(f(x, y) - f(x, y_0)) < epsilon$ for all $x in [a, b]$ whenever $abs(y - y_0) < delta$. Then
  $ abs(I(y) - I(y_0)) <= integral_a^b abs(f(x, y) - f(x, y_0)) dif x <= (b - a) epsilon, $
  and since $epsilon > 0$ is arbitrary, $I$ is continuous at $y_0$. The interchange formula follows from $lim_(y -> y_0) f(x, y) = f(x, y_0)$ for every $x$.
]

#theorem(name: "Interchange of the Order of Integration")[
  Let $f in C([a, b] times [c, d])$ and $D = [a, b] times [c, d]$. Then $I(y) = integral_a^b f(x, y) dif x$ is integrable on $[c, d]$, and
  $
    integral.double_D f(x, y) dif x dif y = integral_c^d dif y integral_a^b f(x, y) dif x = integral_a^b dif x integral_c^d f(x, y) dif y,
  $
  that is, continuity guarantees integrability of the parameter integral, and the order of integration can be interchanged.
] <thm:interchange-proper-parameter>

This is precisely #link(<thm:reduction-double-iterated-closed-interval>)[the reduction theorem for double integrals] applied to a continuous integrand on a rectangle; compare the improper case, where the analogous exchange (#link(<thm:continuity-parameter>)[item (ii) of the continuity theorem]) requires uniform convergence.

#theorem(name: "Differentiation under the Integral Sign")[
  Let $f$ and $frac(partial f, partial y)$ be continuous on $[a, b] times [c, d]$. Then $I(y) = integral_a^b f(x, y) dif x$ is differentiable on $[c, d]$, and
  $ frac(dif I, dif y)(y) = integral_a^b frac(partial f, partial y)(x, y) dif x. $
] <thm:differentiability-proper-parameter>

#proof[
  Fix $y in [c, d]$ and let $h != 0$ be small. For each $x in [a, b]$, the mean value theorem applied to $t -> f(x, t)$ between $y$ and $y + h$ provides $theta(x) in (0, 1)$ with
  $ frac(f(x, y + h) - f(x, y), h) = frac(partial f, partial y)(x, y + theta(x) h). $
  Since $frac(partial f, partial y)$ is continuous on the compact rectangle $[a, b] times [c, d]$, it is uniformly continuous there: for every $epsilon > 0$ there is $delta > 0$ such that $abs(h) < delta$ implies $abs(frac(partial f, partial y)(x, y + theta(x) h) - frac(partial f, partial y)(x, y)) < epsilon$ for all $x$. Consequently,
  $
    abs(frac(I(y + h) - I(y), h) - integral_a^b frac(partial f, partial y)(x, y) dif x) <= (b - a) epsilon -> 0 quad "as" h -> 0,
  $
  which proves the formula.
]

The full version of Leibniz's rule below additionally allows the limits of integration to depend on the parameter.

#theorem(name: "Leibniz's Rule")[
  Let $f$ and $frac(partial f, partial x)$ be continuous on the rectangle $D = [alpha, beta] times [p, q]$, and let $a(x), b(x)$ be differentiable on $[alpha, beta]$ with values in $[p, q]$. Then
  $ F(x) = integral_(a(x))^(b(x)) f(x, t) dif t $
  is differentiable on $[alpha, beta]$, and
  $ F'(x) = f(x, b(x)) b'(x) - f(x, a(x)) a'(x) + integral_(a(x))^(b(x)) frac(partial f, partial x)(x, t) dif t. $
] <thm:leibniz-rule-parameter>

#proof[
  Write $F(x) = G(x, a(x), b(x))$ with
  $ G(x, u, v) = integral_u^v f(x, t) dif t. $
  By the fundamental theorem of calculus, $frac(partial G, partial v)(x, u, v) = f(x, v)$ and $frac(partial G, partial u)(x, u, v) = -f(x, u)$.

  For the partial derivative in $x$, uniform continuity of $frac(partial f, partial x)$ on $D$ gives, as $h -> 0$,
  $
    (G(x + h, u, v) - G(x, u, v)) / h
    = frac(1, h) integral_u^v integral_x^(x + h) frac(partial f, partial x)(s, t) dif s dif t
    -> integral_u^v frac(partial f, partial x)(x, t) dif t,
  $
  hence $frac(partial G, partial x)(x, u, v) = integral_u^v frac(partial f, partial x)(x, t) dif t$.

  All three partial derivatives of $G$ are continuous and $a, b$ are differentiable, so the chain rule yields
  $
    F'(x) = frac(partial G, partial x) + frac(partial G, partial u) a'(x) + frac(partial G, partial v) b'(x)
    = f(x, b(x)) b'(x) - f(x, a(x)) a'(x) + integral_(a(x))^(b(x)) frac(partial f, partial x)(x, t) dif t.
  $
]

#note(title: "Remark")[
  The rule unifies the two special cases recorded in #link(<prop:variable-limit-integrals>)[the variable-limit derivation rule] and in the improper theory of the next sections: with $a, b$ fixed and $f$ independent of $x$ it reduces to the former, while with fixed limits it matches the compact-limit form of #link(<thm:differentiation-parameter>)[differentiation under the integral sign].
]

#example(name: "A Parameter Integral with a Logarithm")[
  For $abs(y) < 1$, compute
  $ I(y) = integral_0^pi ln(1 + y cos x) dif x. $
] <ex:ln1pycosx>

#solution[
  The functions $ln(1 + y cos x)$ and its $y$-derivative $frac(cos x, 1 + y cos x)$ are continuous on $[0, pi] times [-1 + delta, 1 - delta]$ for every $delta in (0, 1)$, so #link(<thm:differentiability-proper-parameter>)[differentiation under the integral sign] applies at every point $y_0$ with $abs(y_0) < 1$:
  $ I'(y) = integral_0^pi frac(cos x, 1 + y cos x) dif x. $
  For $y != 0$, rewrite the integrand as $frac(cos x, 1 + y cos x) = frac(1, y)(1 - frac(1, 1 + y cos x))$. The half-angle substitution $t = tan(x / 2)$ turns the remaining integral into
  $
    integral_0^pi frac(dif x, 1 + y cos x) = integral_0^(+oo) frac(2 dif t, (1 + y) + (1 - y) t^2) = frac(pi, sqrt(1 - y^2)),
  $
  where the last step uses $integral_0^(+oo) frac(dif t, a + b t^2) = frac(pi, 2 sqrt(a b))$ for $a, b > 0$. Hence
  $ I'(y) = frac(1, y)(pi - frac(pi, sqrt(1 - y^2))) quad (y != 0). $
  By #link(<thm:continuity-proper-parameter>)[continuity of the parameter integral], $I(0) = integral_0^pi ln 1 dif x = 0$. Since $I'(y) -> 0$ as $y -> 0$, the derivative extends continuously to $y = 0$, and integrating from $0$ to $y$ yields
  $ I(y) = pi ln frac(1 + sqrt(1 - y^2), 2). $
  Differentiating the right-hand side reproduces the expression for $I'(y)$ above and gives $I'(0) = integral_0^pi cos x dif x = 0$, confirming the computation.
]

// 注：tex 原文 §16.2 "Elliptic Integrals" 仅有标题、无任何内容（docs/微分与积分.md 亦无相关素材），按空壳处理原则未迁移该节。

== Improper Integrals with Variable Parameters // 变参反常积分

There are two types of improper integrals with variable parameters: those on infinite intervals and those with unbounded integrands. Here we only give the definition of improper integrals on infinite intervals with variable parameters.

#definition(name: "Improper Integral with Variable Parameters")[
  Let $f(x, y)$ be defined on $[a, +oo) times [c, d]$. For some fixed $y_0 in [c, d]$, if the improper integral
  $ I(y_0) = integral_a^(+oo) f(x, y_0) dif x $
  converges, then $integral_a^(+oo) f(x, y) dif x$ is called convergent at $y_0$, and $y_0$ is called its *convergence point*.

  Let the set of all convergence points be $E$; then $E$ is the domain of definition of the improper integral with variable parameters
  $ I(y) = integral_a^(+oo) f(x, y) dif x, $
  also called the *convergence domain* of the improper integral $integral_a^(+oo) f(x, y) dif x$.
] <def:improper-integral-variable-parameter>

=== Uniform Convergence and Its Tests // 一致收敛及其判别（原 leftbarTitle 非空壳，升级为小节）

#definition(name: "Uniform Convergence of Improper Integrals with Variable Parameters")[
  Let $f(x, y)$ be defined on $[a, +oo) times [c, d]$, where $[c, d]$ is the convergence domain of the improper integral $integral_a^(+oo) f(x, y) dif x$. If for every $epsilon > 0$ there exists a number $A_0 > a$ independent of $y$, such that for all $A > A_0$ and for all $y in [c, d]$,
  $ abs(integral_a^A f(x, y) dif x - I(y)) = abs(integral_A^(+oo) f(x, y) dif x) < epsilon, $
  then the improper integral $integral_a^(+oo) f(x, y) dif x$ is said to be *uniformly convergent* on $[c, d]$.
] <def:uniform-convergence-parameter>

#theorem(name: "Cauchy Criterion for Uniform Convergence of Improper Integrals with Variable Parameters")[
  Let $f(x, y)$ be defined on $[a, +oo) times [c, d]$, where $[c, d]$ is the convergence domain of the improper integral $integral_a^(+oo) f(x, y) dif x$. The improper integral $integral_a^(+oo) f(x, y) dif x$ is uniformly convergent on $[c, d]$ if and only if for every $epsilon > 0$ there exists a number $A_0 > a$ independent of $y$, such that for all $A_1, A_2 > A_0$ and for all $y in [c, d]$,
  $ abs(integral_(A_1)^(A_2) f(x, y) dif x) < epsilon. $
] <thm:cauchy-criterion-parameter>

== Analysis Properties of Uniform Convergence // 一致收敛的分析性质

// 注：tex 原文该节开头存在一个空的 lemma 环境（无任何内容来源），按空壳处理原则删除。

#theorem(name: "Uniform Convergence and Continuity")[
  Let $f(x, y)$ be continuous on $[a, +oo) times [c, d]$, and let $integral_a^(+oo) f(x, y) dif x$ be uniformly convergent on $[c, d]$ with respect to $y$. Then:
  + $
      I(y) = integral_a^(+oo) f(x, y) dif x
    $
    is continuous on $[c, d]$, i.e.,
    $
      lim_(y -> y_0) integral_a^(+oo) f(x, y) dif x = integral_a^(+oo) lim_(y -> y_0) f(x, y) dif x, quad y_0 in [c, d],
    $
    that is, the limit and the integral can be interchanged.
  + $
      integral_c^d dif y integral_a^(+oo) f(x, y) dif x = integral_a^(+oo) dif x integral_c^d f(x, y) dif y,
    $
    that is, the order of integration can be interchanged.
] <thm:continuity-parameter>

When $[c, d]$ is replaced by $[c, +oo)$, the above theorem fails, but we have the following theorem.

#theorem(name: "Interchange of Order for Improper Integrals on an Unbounded Rectangle")[
  On the region $D = [a, +oo) times [c, +oo)$:
  + If $f(x, y)$ satisfies:
    + $f(x, y) in C(D)$;
    + $integral_a^(+oo) f(x, y) dif x$ converges inner-closed uniformly with respect to $y$ (i.e., uniformly on every compact subinterval of $[c, +oo)$), and $integral_c^(+oo) f(x, y) dif y$ converges inner-closed uniformly with respect to $x$ (i.e., uniformly on every compact subinterval of $[a, +oo)$);
    + one of the two integrals $integral_a^(+oo) dif x integral_c^(+oo) abs(f(x, y)) dif y$ or $integral_c^(+oo) dif y integral_a^(+oo) abs(f(x, y)) dif x$ converges;

    then
    $ integral_c^(+oo) dif y integral_a^(+oo) f(x, y) dif x = integral_a^(+oo) dif x integral_c^(+oo) f(x, y) dif y. $
  + If $f(x, y)$ satisfies:
    + $f(x, y) in C(D)$ and $f(x, y) >= 0$ on $D$;
    + the integral $integral_a^(+oo) f(x, y) dif x$, viewed as a function of $y$, belongs to $C[c, +oo)$, and the integral $integral_c^(+oo) f(x, y) dif y$, viewed as a function of $x$, belongs to $C[a, +oo)$;
    + one of the two integrals $integral_a^(+oo) dif x integral_c^(+oo) f(x, y) dif y$ or $integral_c^(+oo) dif y integral_a^(+oo) f(x, y) dif x$ converges;

    then
    $ integral_c^(+oo) dif y integral_a^(+oo) f(x, y) dif x = integral_a^(+oo) dif x integral_c^(+oo) f(x, y) dif y. $
] <thm:infinite-infinite-interchange>
// 注：tex 原文 Item 2 条件 (a) 写作 "f(x) >= 0 on D"，按上下文应为二元函数 f(x, y)，已修正。

#note(title: "Remark")[
  In both cases, the convergence of one of the two iterated integrals implies that the other converges as well and that the equality holds.
]

This theorem and #link(<thm:improper-double-iterated>)[the reduction theorem for improper double integrals] address the same interchange problem from two angles: the latter assumes absolute convergence of one iterated integral and directly yields the existence of the improper double integral, while the present result admits conditionally convergent iterated integrals at the price of inner-closed uniform convergence in both directions.


#theorem(name: "Uniform Convergence and Differentiation")[
  On the region $D = [a, +oo) times [c, d]$, if the following conditions are satisfied:
  + $frac(partial f, partial y)(x, y) in C(D)$;
  + $integral_a^(+oo) frac(partial f, partial y)(x, y) dif x$ converges uniformly with respect to $y$ on $[c, d]$;
  + there exists a point $y_0 in [c, d]$ such that $integral_a^(+oo) f(x, y_0) dif x$ converges;
  + for any $[alpha, beta] subset.eq [a, +oo)$, the integral $integral_alpha^beta f(x, y) dif x$ exists.

  Then $I(y) = integral_a^(+oo) f(x, y) dif x$ is differentiable on $[c, d]$, and
  $ frac(dif, dif y) integral_a^(+oo) f(x, y) dif x = integral_a^(+oo) frac(partial f, partial y)(x, y) dif x. $
] <thm:differentiation-parameter>
// 注：tex 原文该定理的区域写作 D = [a, +\infty] × [c, d]，无穷端点误用闭括号，已修正为 [a, +∞)。

#example(name: "A Frullani-Type Parameter Integral")[
  Let
  $ F(a) = integral_0^(+oo) 1 / t (1 - e^(-a t)) cos b t dif t, quad b != 0. $
  + Prove that $F(a) in C[0, +oo) inter D(0, +oo)$.
  + Find the expression of $F(a)$.
] <ex:frullani-cosine-parameter>
// 注：tex 原文该例题未提供解答。

=== Imbedding Method // 嵌入法（原 leftbarTitle 非空壳，升级为小节）

If $I = integral_a^b f(x) dif x$ is difficult to calculate directly, we can introduce a parameter $y$ and consider the integral
$ I(y) = integral_a^b f(x, y) dif x, $
and let $I = I(y_0)$ for some specific $y_0$. If we can calculate $I(y)$ and then take $y = y_0$, then we can obtain the value of $I$. This method is called the *imbedding method*.

#example(name: "Imbedding Method for a Logarithmic Integral")[
  Compute the integral
  $ I = integral_0^1 frac(ln(1 + x), 1 + x^2) dif x. $
] <ex:imbedding-ln1px>

#example(name: "Dirichlet Integral by the Imbedding Method")[
  Compute Dirichlet's integral
  $ I = integral_0^(+oo) frac(sin x, x) dif x. $
] <ex:dirichlet-integral-parameter>
// 注：tex 原文该例题的 solution 环境为空；此处解答按嵌入法补写（经用户确认），与反常积分章 #link(<ex:dirichlet-integral>)[the Dirichlet integral] 的 Riemann-Lebesgue 证明互为参照。

#solution[
  Introduce the parameter $y$ and define, for $y >= 0$,
  $ F(y) = integral_0^(+oo) e^(-y x) frac(sin x, x) dif x, $
  so that the desired value is $I = F(0)$.

  + *Differentiation under the integral ($y > 0$).* Let $f(x, y) = e^(-y x) (sin x) / x$ on $D = [0, +oo) times [c, d]$ with $0 < c < d$. Then $f$ and $frac(partial f, partial y)(x, y) = -e^(-y x) sin x$ are continuous on $D$ (with $f(0, y) = 1$), $integral_0^(+oo) f(x, y_0) dif x$ converges for any $y_0 > 0$ since $abs(f(x, y_0)) <= e^(-y_0 x)$, and $integral_0^(+oo) frac(partial f, partial y)(x, y) dif x$ converges uniformly on $[c, d]$ since $abs(frac(partial f, partial y)(x, y)) <= e^(-c x)$. By #link(<thm:differentiation-parameter>)[differentiation under the integral sign],
    $ F'(y) = -integral_0^(+oo) e^(-y x) sin x dif x = -frac(1, 1 + y^2), $
    where the last equality follows from the antiderivative
    $ integral e^(-y x) sin x dif x = -frac(e^(-y x) (y sin x + cos x), 1 + y^2) + C. $
  + *Determine $F$ on $(0, +oo)$.* Since $F'(y) = -1/(1+y^2)$ for all $y > 0$,
    $ F(y) = C - arctan y quad (y > 0). $
    Moreover, $abs(F(y)) <= integral_0^(+oo) e^(-y x) dif x = 1 / y -> 0$ as $y -> +oo$, so $C = pi / 2$ and
    $ F(y) = pi / 2 - arctan y quad (y > 0). $
  + *Continuity at $y = 0$.* We verify the Cauchy condition uniformly on $[0, 1]$. For $0 <= y <= 1$ and $0 < A_1 < A_2$, integrate by parts with $u(x) = e^(-y x) / x$, which is decreasing with $0 < u(x) <= 1 / x$ and $abs(u'(x)) <= 2 / x^2$ uniformly in $y$:
    $
      abs(integral_(A_1)^(A_2) e^(-y x) frac(sin x, x) dif x) = abs(integral_(A_1)^(A_2) u(x) sin x dif x) <= u(A_1) + u(A_2) + integral_(A_1)^(A_2) abs(u'(x)) dif x <= frac(4, A_1),
    $
    which tends to $0$ independently of $y$. Hence $integral_0^(+oo) f(x, y) dif x$ converges uniformly on $[0, 1]$ by #link(<thm:cauchy-criterion-parameter>)[the Cauchy criterion], and $F$ is continuous on $[0, 1]$ by #link(<thm:continuity-parameter>)[the continuity theorem].
  + *Conclusion.* Letting $y -> 0^+$,
    $ I = F(0) = lim_(y -> 0^+) (pi / 2 - arctan y) = pi / 2. $
]

== Euler Integrals // Euler 积分

=== Beta Function // Beta 函数（原 leftbarTitle 非空壳，升级为小节）

The Beta function can be defined in the following equivalent forms:
+ For $p > 0$, $q > 0$:
  $ B(p, q) = integral_0^1 t^(p - 1) (1 - t)^(q - 1) dif t. $
+ Via the substitution $t = u / (1 + u)$:
  $
    B(p, q) = integral_0^(+oo) frac(u^(p - 1), (1 + u)^(p + q)) dif u = integral_0^(+oo) frac(u^(q - 1), (1 + u)^(p + q)) dif u.
  $
+ Via the substitution $t = sin^2 theta$:
  $ B(p, q) = 2 integral_0^(pi / 2) sin^(2p - 1) theta cos^(2q - 1) theta dif theta. $

In particular, we have
$ B(1/2, 1/2) = pi, quad B(3/2, 1/2) = pi/2, quad B(1, 1) = 1. $

#property(name: "Properties of the Beta Function")[
  #terms(
    terms.item([Continuity], [$B(p, q) in C(U)$, where $U = {(p, q) | p > 0, q > 0}$.]),
    terms.item([Symmetry], [$B(p, q) = B(q, p)$.]),
    terms.item([Recurrence Relation], [$B(p, q) = (q - 1) / (p + q - 1) B(p, q - 1)$ for $p > 0$, $q > 1$.]),
  )
] <prop:beta-function-properties>

=== Gamma Function // Gamma 函数（原 leftbarTitle 非空壳，升级为小节）

The Gamma function can be defined in the following equivalent forms:
+ For $s > 0$:
  $ Gamma(s) = integral_0^(+oo) x^(s - 1) e^(-x) dif x. $
+ Via the limit:
  $ Gamma(s) = lim_(n -> oo) n! / (s(s + 1)(s + 2) ... (s + n)). $
+ Via the substitution $x = t^2$:
  $ Gamma(s) = 1 / 2 integral_0^(+oo) t^(2s - 1) e^(-t^2) dif t. $

In particular, we have
$ Gamma(1/2) = sqrt(pi), quad Gamma(3/2) = sqrt(pi) / 2, quad Gamma(1) = 1. $

#property(name: "Properties of the Gamma Function")[
  #terms(
    terms.item([Continuity], [$Gamma(s) in C(0, +oo)$.]),
    terms.item([Recurrence Relation], [$Gamma(s + 1) = s Gamma(s)$ for $s > 0$.]),
  )
] <prop:gamma-function-properties>

The Gamma function can be _extended_ to the whole complex plane except for the non-positive integers, where it has simple poles.

=== Relation between Beta and Gamma Functions // Beta 函数与 Gamma 函数的关系（原 leftbarTitle 非空壳，升级为小节）

#theorem(name: "Relation between the Beta and Gamma Functions")[
  There holds the following relation between the Beta and Gamma functions:
  $ B(p, q) = frac(Gamma(p) Gamma(q), Gamma(p + q)), quad p > 0, q > 0. $
] <thm:beta-gamma-relation>

Next, we give three important formulas about the Gamma function, which can be extended to the complex domain as well.

#theorem(name: "Bohr-Mollerup Theorem")[
  The Gamma function is the unique function $f$ defined on $(0, +oo)$ satisfying the following three conditions:
  + $f(x) > 0$ and $f(1) = 1$;
  + $f(x + 1) = x f(x)$ for all $x > 0$;
  + $ln f(x)$ is convex on $(0, +oo)$.
] <thm:bohr-mollerup>

#theorem(name: "Legendre's Duplication Formula")[
  For $s > 0$, there holds:
  $ Gamma(s) Gamma(s + 1/2) = frac(sqrt(pi), 2^(2s - 1)) Gamma(2s). $
] <thm:legendre-duplication>

#theorem(name: "Euler's Reflection Formula")[
  For $0 < s < 1$, there holds:
  $ Gamma(s) Gamma(1 - s) = pi / sin(pi s). $
] <thm:gamma-reflection>

#theorem(name: "Stirling's Formula")[
  $
    Gamma(s + 1) = sqrt(2 pi s) (s / e)^s exp(theta / (12 s)),
  $
  where $0 < theta < 1$. In particular, when $s = n in bb(N)$,
  $
    Gamma(n + 1) = n! = sqrt(2 pi n) (n / e)^n exp(theta / (12 n)),
  $
  where $0 < theta < 1$.
] <thm:stirling-formula-gamma>
// 注：级数章已有 <thm:stirling-formula>（n! 的渐近展开），此处标签追加 -gamma 后缀以避免冲突。

#example(name: "Integral Form of the Riemann Zeta Function")[
  Prove the integral form of the Riemann $zeta$ function:
  $ zeta(s) = sum_(n = 1)^oo 1 / n^s = 1 / Gamma(s) integral_0^(+oo) frac(x^(s - 1), e^x - 1) dif x, quad s > 1. $
] <ex:zeta-integral-form>

// --- Appendix ---
#part("Appendix") // 附录

= Glossary // 术语表

#{
  set heading(numbering: none)
  show heading.where(level: 2): it => {
    set par(first-line-indent: 0em)
    v(1.2em)
    text(size: 18pt, font: font-latin-title, weight: "bold", fill: color-title)[#it.body]
    v(0.5em)
  }

  [
    == A
    - *#link(<thm:abel-dirichlet-defective-integral>)[Abel Dirichlet Defective Integral]*
    - *#link(<thm:abel-dirichlet-infinite-integral>)[Abel Dirichlet Infinite Integral]*
    - *#link(<thm:abel-dirichlet-series>)[Abel Dirichlet Series]*
    - *#link(<thm:abel-dirichlet-uniform>)[Abel Dirichlet Uniform]*
    - *#link(<thm:abel-divergence-speed>)[Abel Divergence Speed]*
    - *#link(<cor:abel-endpoint-continuity>)[Abel Endpoint Continuity]*
    - *#link(<thm:abel-first-theorem>)[Abel First Theorem]*
    - *#link(<lem:abel-lemma>)[Abel Lemma]*
    - *#link(<thm:abel-second-theorem>)[Abel Second Theorem]*
    - *#link(<thm:abel-transform>)[Abel Transform]*
    - *#link(<def:abs-cond-convergence-integral>)[Abs Cond Convergence Integral]*
    - *#link(<def:abs-cond-convergence-series>)[Abs Cond Convergence Series]*
    - *#link(<def:abs-convergence-infinite-product>)[Abs Convergence Infinite Product]*
    - *#link(<prop:abs-convergence-product-equivalences>)[Abs Convergence Product Equivalences]*
    - *#link(<thm:absolute-convergence-product>)[Absolute Convergence Product]*
    - *#link(<cor:absolute-implies-convergence>)[Absolute Implies Convergence]*
    - *#link(<ex:ad-test-application>)[Ad Test Application]*
    - *#link(<def:alternative-series>)[Alternative Series]*
    - *#link(<ex:angle-form-integral>)[Angle Form Integral]*
    - *#link(<ex:antiderivative-of-discontinuous>)[Antiderivative of Discontinuous]*
    - *#link(<prop:approximation-problem>)[Approximation Problem]*
    - *#link(<def:rectifiable-curve>)[Arc Length]*
    - *#link(<thm:archimedean>)[Archimedean]*
    - *#link(<def:argmax-argmin>)[Argmax Argmin]*
    - *#link(<thm:arithmetic-continuous>)[Arithmetic Continuous]*
    - *#link(<def:asymptote>)[Asymptote]*

    == B
    - *#link(<ex:babylonian-sqrt>)[Babylonian Square Root Iteration]*
    - *#link(<thm:banach-fixed-point>)[Banach Fixed Point]*
    - *#link(<thm:bernoulli>)[Bernoulli]*
    - *#link(<cor:bernoulli-consequences>)[Bernoulli Consequences]*
    - *#link(<def:bernoulli-numbers>)[Bernoulli Numbers]*
    - *#link(<prop:beta-function-properties>)[Beta Function Properties]*
    - *#link(<thm:beta-gamma-relation>)[Beta Gamma Relation]*
    - *#link(<thm:bohr-mollerup>)[Bohr Mollerup]*
    - *#link(<thm:bolzano-weierstrass>)[Bolzano Weierstrass]*
    - *#link(<ex:bound-derivative-0-1>)[Bound Derivative 0 1]*
    - *#link(<cor:boundary-extension>)[Boundary Extension]*
    - *#link(<thm:bounded-convergence-limsup>)[Bounded Convergence Limsup]*
    - *#link(<ex:bounded-open-interval>)[Bounded Open Interval]*
    - *#link(<def:bounded-sequence>)[Bounded Sequence]*
    - *#link(<thm:boundedness-closed>)[Boundedness Closed]*
    - *#link(<ex:boundedness-mvt>)[Boundedness Mvt]*

    == C
    - *#link(<thm:cantor-theorem>)[Cantor Theorem]*
    - *#link(<thm:carlson>)[Carlson]*
    - *#link(<thm:cauchy-condensation>)[Cauchy Condensation]*
    - *#link(<thm:cauchy-criterion>)[Cauchy Criterion]*
    - *#link(<thm:cauchy-criterion-defective-integral>)[Cauchy Criterion Defective Integral]*
    - *#link(<thm:cauchy-criterion-function>)[Cauchy Criterion Function]*
    - *#link(<thm:cauchy-criterion-infinite-integral>)[Cauchy Criterion Infinite Integral]*
    - *#link(<thm:cauchy-criterion-parameter>)[Cauchy Criterion Parameter]*
    - *#link(<thm:cauchy-criterion-series>)[Cauchy Criterion Series]*
    - *#link(<thm:cauchy-criterion-uniform-convergence>)[Cauchy Criterion Uniform Convergence]*
    - *#link(<thm:cauchy-dalembert-tests>)[Cauchy Dalembert Tests]*
    - *#link(<ex:cauchy-equation>)[Cauchy Equation]*
    - *#link(<thm:cauchy-hadamard>)[Cauchy Hadamard]*
    - *#link(<prop:cauchy-implies-monotone>)[Cauchy Implies Monotone]*
    - *#link(<prop:cauchy-implies-nested>)[Cauchy Implies Nested]*
    - *#link(<thm:cauchy-integral-test-series>)[Cauchy Integral Test Series]*
    - *#link(<ex:cauchy-mapping>)[Cauchy Mapping]*
    - *#link(<thm:cauchy-mvt>)[Cauchy Mvt]*
    - *#link(<def:cauchy-principal-value>)[Cauchy Principal Value]*
    - *#link(<prop:cauchy-proposition>)[Cauchy Proposition]*
    - *#link(<thm:cauchy-schwarz>)[Cauchy Schwarz]*
    - *#link(<cor:cauchy-schwarz-forms>)[Cauchy Schwarz Forms]*
    - *#link(<def:cauchy-sequence>)[Cauchy Sequence]*
    - *#link(<thm:chain-rule>)[Chain Rule]*
    - *#link(<thm:chebyshev>)[Chebyshev]*
    - *#link(<ex:chebyshev-integral-inequality>)[Chebyshev Integral Inequality]*
    - *#link(<def:circulation>)[Circulation]*
    - *#link(<prop:classic-functional-equations>)[Classic Functional Equations]*
    - *#link(<def:closed-exact-forms>)[Closed Exact Forms]*
    - *#link(<thm:commutative-absolute-series>)[Commutative Absolute Series]*
    - *#link(<def:comparison-infinite>)[Comparison Infinite]*
    - *#link(<def:comparison-infinitesimals>)[Comparison Infinitesimals]*
    - *#link(<thm:comparison-test-series>)[Comparison Test Series]*
    - *#link(<thm:comparison-tests-defective-integral>)[Comparison Tests Defective Integral]*
    - *#link(<thm:comparison-tests-infinite-integral>)[Comparison Tests Infinite Integral]*
    - *#link(<def:completeness>)[Completeness]*
    - *#link(<thm:completeness-equivalence>)[Completeness Equivalence]*
    - *#link(<thm:composite-continuity>)[Composite Continuity]*
    - *#link(<prop:composite-integrability>)[Composite Integrability]*
    - *#link(<def:conditional-extremum>)[Conditional Extremum]*
    - *#link(<thm:conditions-of-differentiability>)[Conditions of Differentiability]*
    - *#link(<fig:cone>)[Cone]*
    - *#link(<def:connected-set>)[Connected Set]*
    - *#link(<def:continuity-at-point>)[Continuity At Point]*
    - *#link(<def:continuity-on-interval>)[Continuity on Interval]*
    - *#link(<thm:continuity-parameter>)[Continuity Parameter]*
    - *#link(<thm:continuity-proper-parameter>)[Continuity Proper Parameter]*
    - *#link(<prop:continuity-uniform-convergence>)[Continuity Uniform Convergence]*
    - *#link(<ex:continuous-agree-dense>)[Continuous Agree Dense]*
    - *#link(<thm:continuous-approximates-integrable>)[Continuous Approximates Integrable]*
    - *#link(<ex:continuous-open-preimage>)[Continuous Open Preimage]*
    - *#link(<prop:contraction-rate>)[Contraction Rate]*
    - *#link(<def:convergent-sequence>)[Convergent Sequence]*
    - *#link(<prop:convergent-sequence-properties>)[Convergent Sequence Properties]*
    - *#link(<def:convex-function>)[Convex Function]*
    - *#link(<fig:convex-function>)[Convex Function]*
    - *#link(<ex:convex-integral-inequality>)[Convex Integral Inequality]*
    - *#link(<def:convex-region>)[Convex Region]*
    - *#link(<ex:cosine-gaussian-integral>)[Cosine Gaussian Integral]*
    - *#link(<lem:cover-cyclic>)[Cover Cyclic]*
    - *#link(<lem:cover-fixed-point>)[Cover Fixed Point]*
    - *#link(<lem:cover-subinterval>)[Cover Subinterval]*
    - *#link(<def:curvature-of-curve>)[Curvature of Curve]*
    - *#link(<def:curl>)[Curl of a Vector Field]*
    - *#link(<fig:cylindrical-coordinates>)[Cylindrical Coordinates]*
    - *#link(<fig:spherical-coordinates>)[Spherical Coordinates]*
    - *#link(<fig:polar-coordinates>)[Polar Coordinates]*

    == D
    - *#link(<ex:dalembert-equation>)[Dalembert Equation]*
    - *#link(<thm:dalembert-radius>)[Dalembert Radius]*
    - *#link(<thm:darboux>)[Darboux]*
    - *#link(<prop:darboux-sums>)[Darboux Sums]*
    - *#link(<def:darboux-sums>)[Darboux Sums]*
    - *#link(<thm:dedekind>)[Dedekind]*
    - *#link(<def:dedekind-cut>)[Dedekind Cut]*
    - *#link(<def:defective-integral>)[Defective Integral]*
    - *#link(<def:definite-integral-variable-parameter>)[Definite Integral Variable Parameter]*
    - *#link(<thm:definite-integration-by-parts>)[Definite Integration by Parts]*
    - *#link(<thm:definite-substitution>)[Definite Substitution]*
    - *#link(<def:derivative>)[Derivative]*
    - *#link(<thm:derivative-criteria-monotonicity-convexity>)[Derivative Criteria Monotonicity Convexity]*
    - *#link(<ex:derivative-criterion>)[Derivative Criterion]*
    - *#link(<ex:derivative-integrability>)[Derivative Integrability]*
    - *#link(<cor:derivative-second-kind>)[Derivative Second Kind]*
    - *#link(<ex:derivative-second-kind-discontinuity>)[Derivative Second Kind Discontinuity]*
    - *#link(<ex:derivative-vanishes-infinity>)[Derivative Vanishes Infinity]*
    - *#link(<prop:derived-series-properties>)[Derived Series Properties]*
    - *#link(<thm:determinant-differentiation>)[Determinant Differentiation]*
    - *#link(<ex:determinant-identity>)[Determinant Identity]*
    - *#link(<ex:difference-quotient-criterion>)[Difference Quotient Criterion]*
    - *#link(<ex:difference-quotient-limit>)[Difference Quotient Limit]*
    - *#link(<thm:differentiability-derivability>)[Differentiability Derivability]*
    - *#link(<prop:differentiability-uniform-convergence>)[Differentiability Uniform Convergence]*
    - *#link(<def:differential>)[Differential]*
    - *#link(<def:differential-form>)[Differential Forms]*
    - *#link(<ex:differential-inequality-zero>)[Differential Inequality Zero]*
    - *#link(<thm:differentiability-proper-parameter>)[Differentiability Proper Parameter]*
    - *#link(<thm:differentiation-parameter>)[Differentiation Parameter]*
    - *#link(<thm:dini-theorem>)[Dini Theorem]*
    - *#link(<def:directional-derivative>)[Directional Derivative]*
    - *#link(<ex:dirichlet-integral>)[Dirichlet Integral]*
    - *#link(<ex:dirichlet-integral-parameter>)[Dirichlet Integral Parameter]*
    - *#link(<ex:dirichlet-kernel>)[Dirichlet Kernel]*
    - *#link(<def:discontinuity-point>)[Discontinuity Point]*
    - *#link(<def:divergence>)[Divergence]*
    - *#link(<cor:green-divergence-form>)[Divergence Form of Green's Theorem]*
    - *#link(<def:double-integral-bounded-set>)[Double Integral Bounded Set]*
    - *#link(<fig:double-integral-bounded-set>)[Double Integral Bounded Set]*
    - *#link(<def:double-integral-closed-interval>)[Double Integral Closed Interval]*
    - *#link(<thm:double-integral-product-formula>)[Double Integral Product Formula]*
    - *#link(<thm:du-bois-reymond-theorem>)[Du Bois Reymond Theorem]*

    == E
    - *#link(<thm:elementary-continuous>)[Elementary Continuous]*
    - *#link(<ex:reproduction-eliminating-factor>)[Eliminating a Linear Factor]*
    - *#link(<thm:equivalence-replacement>)[Equivalence Replacement]*
    - *#link(<thm:equivalent-convexity>)[Equivalent Convexity]*
    - *#link(<ex:euler-equation-degree-zero>)[Euler Equation Degree Zero]*
    - *#link(<ex:euler-integral>)[Euler Integral]*
    - *#link(<thm:euler-homogeneous>)[Euler's Theorem for Homogeneous Functions]*
    - *#link(<def:euler-numbers>)[Euler Numbers]*
    - *#link(<ex:euler-poisson-integral>)[Euler Poisson Integral]*
    - *#link(<thm:exact-implies-closed>)[Exact Implies Closed]*
    - *#link(<ex:exponential-continuous>)[Exponential Continuous]*
    - *#link(<ex:exponential-equation>)[Exponential Equation]*
    - *#link(<def:extended-limit>)[Extended Limit]*
    - *#link(<thm:exterior-derivative-computation>)[Exterior Derivative Computation]*
    - *#link(<ex:exterior-derivative-from-field>)[Exterior Derivative from a Field]*
    - *#link(<ex:exterior-derivative-2d>)[Exterior Derivative in the Plane]*
    - *#link(<ex:exterior-derivative-3d>)[Exterior Derivative in Space]*
    - *#link(<def:exterior-differentiation>)[Exterior Differentiation]*
    - *#link(<prop:exterior-differentiation-properties>)[Exterior Differentiation Properties]*
    - *#link(<fig:exterior-ladder>)[Exterior Ladder]*
    - *#link(<thm:extreme-point-criteria>)[Extreme Point Criteria]*
    - *#link(<thm:extreme-value>)[Extreme Value]*

    == F
    - *#link(<ex:frullani-cosine-parameter>)[Frullani-Type Parameter Integral]*
    - *#link(<ex:factorial-bounds>)[Factorial Bounds]*
    - *#link(<def:factorial-power>)[Factorial Power]*
    - *#link(<thm:fan-ky>)[Fan Ky]*
    - *#link(<ex:fejer-integral>)[Fejer Integral]*
    - *#link(<prop:homogeneous-properties>)[Further Properties of Homogeneous Functions]*
    - *#link(<lem:fermat-stationary-point>)[Fermat's Lemma: Vanishing Derivative at an Extremum]*
    - *#link(<prop:fermat-point>)[Fermat Point]*
    - *#link(<def:first-fundamental-form>)[First Fundamental Form]*
    - *#link(<def:fixed-point-iteration>)[Fixed Point Iteration]*
    - *#link(<ex:fixed-point-interval>)[Fixed Point Interval]*
    - *#link(<ex:flat-function>)[Flat Function]*
    - *#link(<def:flux>)[Flux of a Vector Field]*
    - *#link(<ex:fresnel-integrals>)[Fresnel Integrals]*
    - *#link(<prop:froullani-integral>)[Froullani Integral]*
    - *#link(<ex:froullani-arctangent>)[Froullani Arctangent]*
    - *#link(<ex:froullani-exponential>)[Froullani Exponential]*
    - *#link(<def:function-term-series>)[Function Term Series]*

    == G
    - *#link(<ex:gamma-discrete>)[Gamma Discrete]*
    - *#link(<prop:gamma-function-properties>)[Gamma Function Properties]*
    - *#link(<thm:gamma-reflection>)[Gamma Reflection]*
    - *#link(<lem:gauss-special-regions>)[Gauss Special Regions]*
    - *#link(<thm:gauss-test>)[Gauss Test]*
    - *#link(<thm:gauss-theorem>)[Gauss Theorem]*
    - *#link(<prop:gaussian-integral>)[Gaussian Integral]*
    - *#link(<thm:generalized-gauss-test>)[Generalized Gauss Test]*
    - *#link(<lem:green-special-regions>)[Green Special Regions]*
    - *#link(<thm:green-theorem>)[Green Theorem]*
    - *#link(<cor:green-first-identity>)[Green's First Identity]*
    - *#link(<cor:green-second-identity>)[Green's Second Identity]*
    - *#link(<ex:growth-comparison>)[Growth Comparison]*

    == H
    - *#link(<thm:heine-borel>)[Heine Borel]*
    - *#link(<thm:heine-theorem>)[Heine Theorem]*
    - *#link(<def:higher-order-derivative>)[Higher Order Derivative]*
    - *#link(<def:hodge-star>)[Hodge Star Operator]*
    - *#link(<def:hypergeometric-series>)[Hypergeometric Series]*

    == I
    - *#link(<ex:imbedding-ln1px>)[Imbedding Ln1px]*
    - *#link(<ex:implicit-differentiation>)[Implicit Differentiation]*
    - *#link(<fig:implicit-function>)[Implicit Function]*
    - *#link(<thm:implicit-function-theorem>)[Implicit Function Theorem]*
    - *#link(<thm:implicit-mapping-theorem>)[Implicit Mapping Theorem]*
    - *#link(<ex:implicit-system-derivatives>)[Implicit System Derivatives]*
    - *#link(<ex:implicit-u-partial-y>)[Implicit U Partial Y]*
    - *#link(<ex:improper-convergence>)[Improper Convergence]*
    - *#link(<def:improper-integral-variable-parameter>)[Improper Integral Variable Parameter]*
    - *#link(<thm:improper-double-iterated>)[Improper Double Iterated]*
    - *#link(<thm:improper-multiple-absolute-convergence>)[Improper Multiple Absolute Convergence]*
    - *#link(<def:indefinite-integral>)[Indefinite Integral]*
    - *#link(<def:indeterminate-form>)[Indeterminate Form]*
    - *#link(<note:induced-orientation>)[Induced Orientation]*
    - *#link(<def:infinite-function>)[Infinite Function]*
    - *#link(<thm:infinite-infinite-interchange>)[Infinite Infinite Interchange]*
    - *#link(<thm:infinite-infinitesimal-quantity>)[Infinite Infinitesimal Quantity]*
    - *#link(<def:infinite-integral>)[Infinite Integral]*
    - *#link(<def:infinite-multiple-integral>)[Infinite Multiple Integral]*
    - *#link(<def:infinite-product>)[Infinite Product]*
    - *#link(<thm:infinite-product-criterion>)[Infinite Product Criterion]*
    - *#link(<cor:infinite-product-first>)[Infinite Product First]*
    - *#link(<cor:infinite-product-second>)[Infinite Product Second]*
    - *#link(<def:infinite-quantity>)[Infinite Quantity]*
    - *#link(<def:infinitesimal-function>)[Infinitesimal Function]*
    - *#link(<def:infinitesimal-quantity>)[Infinitesimal Quantity]*
    - *#link(<ex:infinity-exercises>)[Infinity Exercises]*
    - *#link(<thm:inflection-points>)[Inflection Points]*
    - *#link(<thm:integrability-criteria>)[Integrability Criteria]*
    - *#link(<fig:integrability-relationships>)[Integrability Relationships]*
    - *#link(<prop:integrability-uniform-convergence>)[Integrability Uniform Convergence]*
    - *#link(<prop:integrable-basic-facts>)[Integrable Basic Facts]*
    - *#link(<ex:integral-computations>)[Integral Computations]*
    - *#link(<thm:integral-inequalities>)[Integral Inequalities]*
    - *#link(<thm:integral-mean-value>)[Integral Mean Value]*
    - *#link(<prop:integral-periodicity>)[Integral Periodicity]*
    - *#link(<prop:integral-symmetry>)[Integral Symmetry]*
    - *#link(<def:integration-by-parts>)[Integration by Parts]*
    - *#link(<thm:interchange-proper-parameter>)[Interchange Proper Parameter]*
    - *#link(<thm:intermediate-value>)[Intermediate Value]*
    - *#link(<thm:invariance-of-differential>)[Invariance of Differential]*
    - *#link(<thm:inverse-function-continuity>)[Inverse Function Continuity]*
    - *#link(<thm:inverse-function-existence>)[Inverse Function Existence]*
    - *#link(<thm:inverse-mapping-theorem>)[Inverse Mapping Theorem]*
    - *#link(<fig:iteration-cobweb>)[Iteration Cobweb]*
    - *#link(<ex:iteration-golden-ratio>)[Iteration of 1 + 1/x]*
    - *#link(<ex:iteration-sqrt-two>)[Iteration of sqrt(2 + x)]*
    - *#link(<ex:iteration-cosine>)[Iteration of the Cosine]*

    == J
    - *#link(<def:jacobian-matrix>)[Jacobian Matrix]*
    - *#link(<thm:jensen>)[Jensen]*
    - *#link(<thm:jordan-rectifiable-curves>)[Jordan Rectifiable Curves]*

    == L
    - *#link(<thm:lagrange-identity>)[Lagrange Identity]*
    - *#link(<thm:lagrange-multiplier-method>)[Lagrange Multiplier Method]*
    - *#link(<thm:lagrange-mvt>)[Lagrange Mvt]*
    - *#link(<thm:lagrange-mvt-mappings>)[Lagrange Mvt Mappings]*
    - *#link(<ex:landau-inequality>)[Landau Inequality]*
    - *#link(<def:laplacian>)[Laplace Operator]*
    - *#link(<thm:lebesgue>)[Lebesgue]*
    - *#link(<thm:legendre-duplication>)[Legendre Duplication]*
    - *#link(<ex:legendre-roots>)[Legendre Roots]*
    - *#link(<thm:leibniz-formula>)[Leibniz Formula]*
    - *#link(<thm:leibniz-test>)[Leibniz Test]*
    - *#link(<thm:leibniz-rule-parameter>)[Leibniz Rule Parameter]*
    - *#link(<thm:lhopital>)[Lhopital]*
    - *#link(<def:li-yorke-chaos>)[Li Yorke Chaos]*
    - *#link(<thm:li-yorke-first>)[Li Yorke First]*
    - *#link(<thm:li-yorke-second>)[Li Yorke Second]*
    - *#link(<ex:limit-composition-square>)[Limit Composition Square]*
    - *#link(<thm:limit-of-derivative>)[Limit of Derivative]*
    - *#link(<def:limit-of-function>)[Limit of Function]*
    - *#link(<prop:limit-of-function-properties>)[Limit of Function Properties]*
    - *#link(<ex:limit-piecewise>)[Limit Piecewise]*
    - *#link(<thm:limsup-arithmetic>)[Limsup Arithmetic]*
    - *#link(<prop:limsup-epsilon>)[Limsup Epsilon]*
    - *#link(<thm:limsup-equivalence>)[Limsup Equivalence]*
    - *#link(<def:limsup-first>)[Limsup First]*
    - *#link(<prop:limsup-maximal>)[Limsup Maximal]*
    - *#link(<def:limsup-second>)[Limsup Second]*
    - *#link(<thm:line-integral-scalar-computation>)[Line Integral Scalar Computation]*
    - *#link(<def:line-integral-scalar-field>)[Line Integral Scalar Field]*
    - *#link(<thm:line-integral-vector-computation>)[Line Integral Vector Computation]*
    - *#link(<def:line-integral-vector-field>)[Line Integral Vector Field]*
    - *#link(<thm:linear-operation-higher-order>)[Linear Operation Higher Order]*
    - *#link(<prop:linearity-integrals>)[Linearity Integrals]*
    - *#link(<def:lipschitz-continuity>)[Lipschitz Continuity]*
    - *#link(<thm:local-inverse-mapping-theorem>)[Local Inverse Mapping Theorem]*
    - *#link(<ex:log-inequality>)[Log Inequality]*
    - *#link(<ex:logarithmic-equation>)[Logarithmic Equation]*
    - *#link(<ex:logarithmic-integral>)[Logarithmic Integral]*
    - *#link(<ex:ln1pycosx>)[Integral ln(1 + y cos x)]*

    == M
    - *#link(<thm:mean-inequalities>)[Mean Inequalities]*
    - *#link(<prop:measurable-zero-area-boundary>)[Measurable Zero Area Boundary]*
    - *#link(<ex:minimal-period>)[Minimal Period]*
    - *#link(<thm:mixed-partials-equality>)[Mixed Partials Equality]*
    - *#link(<fig:mobius-strip>)[Mobius Strip]*
    - *#link(<thm:monotone-convergence>)[Monotone Convergence]*
    - *#link(<ex:monotone-discontinuities>)[Monotone Discontinuities]*
    - *#link(<thm:monotone-iteration>)[Monotone Iteration]*
    - *#link(<cor:monotone-substitution>)[Monotone Substitution]*
    - *#link(<thm:multivariable-lagrange-mvt>)[Multivariable Lagrange Mvt]*
    - *#link(<thm:multivariable-taylor-formula>)[Multivariable Taylor Formula]*

    == N
    - *#link(<def:nabla-operator>)[Nabla Operator]*
    - *#link(<prop:nested-implies-suprema>)[Nested Implies Suprema]*
    - *#link(<thm:nested-interval>)[Nested Interval]*
    - *#link(<def:nested-intervals>)[Nested Intervals]*
    - *#link(<lem:newton-binomial>)[Newton Binomial]*
    - *#link(<thm:newton-leibniz>)[Newton Leibniz]*
    - *#link(<ex:nonintegrable-derivative>)[Nonintegrable Derivative]*
    - *#link(<prop:nonnegative-zero-integral>)[Nonnegative Zero Integral]*
    - *#link(<thm:ns-conditions-uniform-convergence>)[Ns Conditions Uniform Convergence]*
    - *#link(<def:null-set>)[Null Set]*
    - *#link(<prop:null-sets>)[Null Sets]*
    - *#link(<def:numerical-series>)[Numerical Series]*

    == O
    - *#link(<prop:o-operations>)[O Operations]*
    - *#link(<def:one-dimensional-iteration>)[One Dimensional Iteration]*
    - *#link(<def:one-sided-derivatives>)[One Sided Derivatives]*
    - *#link(<def:one-sided-limit>)[One Sided Limit]*
    - *#link(<def:open-cover>)[Open Cover]*
    - *#link(<def:oscillation>)[Oscillation]*
    - *#link(<prop:oscillation-continuity>)[Oscillation Continuity]*
    - *#link(<lem:oscillation-lemmas>)[Oscillation Lemmas]*

    == P
    - *#link(<ex:p-integrals>)[P Integrals]*
    - *#link(<ex:pairing-fourth-degree>)[Pairing Fourth Degree]*
    - *#link(<prop:parameterization-induced-orientation>)[Parameterization Induced Orientation]*
    - *#link(<thm:parametric-differentiation>)[Parametric Differentiation]*
    - *#link(<thm:path-independence-criteria>)[Path Independence Criteria]*
    - *#link(<ex:pde-substitution-transform>)[Pde Substitution Transform]*
    - *#link(<def:pointwise-convergence>)[Pointwise Convergence]*
    - *#link(<ex:pointwise-counterexamples>)[Pointwise Counterexamples]*
    - *#link(<ex:pointwise-vanishing>)[Pointwise Vanishing]*
    - *#link(<def:poisson-kernel-circle>)[Poisson Kernel of the Unit Circle]*
    - *#link(<ex:poisson-kernel-integral>)[Poisson Kernel Integral]*
    - *#link(<def:positive-derived-series>)[Positive Derived Series]*
    - *#link(<ex:positive-integral-subinterval>)[Positive Integral Subinterval]*
    - *#link(<def:positive-term-series>)[Positive Term Series]*
    - *#link(<ex:power-continuous>)[Power Continuous]*
    - *#link(<def:power-series>)[Power Series]*
    - *#link(<prop:power-series-algebra>)[Power Series Algebra]*
    - *#link(<thm:power-series-are-taylor-series>)[Power Series Are Taylor Series]*
    - *#link(<thm:power-series-properties>)[Power Series Properties]*
    - *#link(<ex:power-series-sums>)[Power Series Sums]*
    - *#link(<ex:power-sum-bounds>)[Power Sum Bounds]*
    - *#link(<ex:project-method-example>)[Project Method Example]*
    - *#link(<fig:project-method-example>)[Project Method Example]*

    == Q
    - *#link(<thm:quasi-differential-mvt>)[Quasi Differential Mvt]*
    - *#link(<def:quasi-uniform-convergence>)[Quasi Uniform Convergence]*

    == R
    - *#link(<thm:raabe-bertrand-tests>)[Raabe Bertrand Tests]*
    - *#link(<thm:rational-integration>)[Rational Integration]*
    - *#link(<def:real-analytic-function>)[Real Analytic Function]*
    - *#link(<def:rearranged-series>)[Rearranged Series]*
    - *#link(<thm:rectifiability-of-curves>)[Rectifiability of Curves]*
    - *#link(<def:rectifiable-curve>)[Rectifiable Curve]*
    - *#link(<ex:recurrence-in>)[Recurrence in]*
    - *#link(<thm:reduction-double-iterated-bounded-set>)[Reduction Double Iterated Bounded Set]*
    - *#link(<thm:reduction-double-iterated-closed-interval>)[Reduction Double Iterated Closed Interval]*
    - *#link(<ex:riemann-function>)[Riemann Function]*
    - *#link(<ex:riemann-function-integrable>)[Riemann Function Integrable]*
    - *#link(<def:riemann-integral>)[Riemann Integral]*
    - *#link(<prop:riemann-integral-properties>)[Riemann Integral Properties]*
    - *#link(<thm:riemann-rearrangement>)[Riemann Rearrangement]*
    - *#link(<def:riemann-stieltjes-integral>)[Riemann Stieltjes Integral]*
    - *#link(<thm:rolle>)[Rolle]*
    - *#link(<prop:div-curl-calculus>)[Rules for Divergence and Curl]*

    == S
    - *#link(<fig:schwarzs-lantern>)[Schwarzs Lantern]*
    - *#link(<fig:schwarzs-lantern-refined>)[Schwarzs Lantern Refined]*
    - *#link(<def:second-fundamental-form>)[Second Fundamental Form]*
    - *#link(<ex:second-order-mvt>)[Second Order Mvt]*
    - *#link(<prop:series-basic-properties>)[Series Basic Properties]*
    - *#link(<def:series-product>)[Series Product]*
    - *#link(<def:set-finite-area>)[Set Finite Area]*
    - *#link(<thm:silverman-toeplitz>)[Silverman Toeplitz]*
    - *#link(<ex:simpson-formula>)[Simpson Formula]*
    - *#link(<thm:smooth-approximates-continuous>)[Smooth Approximates Continuous]*
    - *#link(<ex:smooth-bridge>)[Smooth Bridge]*
    - *#link(<def:smooth-function>)[Smooth Function]*
    - *#link(<ex:smooth-not-analytic>)[Smooth Not Analytic]*
    - *#link(<fig:special-integral-graph>)[Special Integral Graph]*
    - *#link(<ex:special-oscillatory-integral>)[Special Oscillatory Integral]*
    - *#link(<ex:reproduction-symmetrizing-fraction>)[Symmetrizing a Trigonometric Fraction]*
    - *#link(<fig:special-region-1>)[Special Region 1]*
    - *#link(<fig:special-region-2>)[Special Region 2]*
    - *#link(<ex:sqrt-a2-minus-x2>)[Sqrt A2 Minus X2]*
    - *#link(<ex:sqrt-x2-plus-a2>)[Sqrt X2 Plus A2]*
    - *#link(<def:square-integrable>)[Square Integrable]*
    - *#link(<prop:square-integrable-relations>)[Square Integrable Relations]*
    - *#link(<def:stationary-point>)[Stationary Point]*
    - *#link(<ex:step-continuous-approximation>)[Step Continuous Approximation]*
    - *#link(<thm:stirling-formula>)[Stirling Formula]*
    - *#link(<thm:stirling-formula-gamma>)[Stirling Formula Gamma]*
    - *#link(<thm:stokes-theorem>)[Stokes Theorem]*
    - *#link(<thm:stolz-cesaro>)[Stolz Cesaro]*
    - *#link(<def:subsequence>)[Subsequence]*
    - *#link(<prop:subsequence-properties>)[Subsequence Properties]*
    - *#link(<def:substitution-method>)[Substitution Method]*
    - *#link(<ex:successive-approximation>)[Successive Approximation]*
    - *#link(<ex:sum-function-derivative-limit>)[Sum Function Derivative Limit]*
    - *#link(<def:sup-inf>)[Sup Inf]*
    - *#link(<thm:supremum-existence>)[Supremum Existence]*
    - *#link(<thm:surface-integral-scalar-computation>)[Surface Integral Scalar Computation]*
    - *#link(<def:surface-integral-scalar-field>)[Surface Integral Scalar Field]*
    - *#link(<thm:surface-integral-vector-computation>)[Surface Integral Vector Computation]*
    - *#link(<def:surface-integral-vector-field>)[Surface Integral Vector Field]*
    - *#link(<def:surface-orientation>)[Surface Orientation]*
    - *#link(<def:surface-parameterization>)[Surface Parameterization]*

    == T
    - *#link(<def:tangent-normal-space>)[Tangent Normal Space]*
    - *#link(<ex:tangent-secant-integrals>)[Tangent Secant Integrals]*
    - *#link(<thm:tauber-theorem>)[Tauber Theorem]*
    - *#link(<thm:taylor-cauchy-remainder>)[Taylor Cauchy Remainder]*
    - *#link(<thm:taylor-expandable-necessary-sufficient>)[Taylor Expandable Necessary Sufficient]*
    - *#link(<thm:taylor-expandable-sufficient>)[Taylor Expandable Sufficient]*
    - *#link(<thm:taylor-lagrange>)[Taylor Lagrange]*
    - *#link(<thm:taylor-peano>)[Taylor Peano]*
    - *#link(<lem:taylor-polynomial-derivative>)[Taylor Polynomial Derivative]*
    - *#link(<def:taylor-series>)[Taylor Series]*
    - *#link(<ex:third-derivative-midpoint>)[Third Derivative Midpoint]*
    - *#link(<def:total-differential>)[Total Differential]*
    - *#link(<ex:translation-continuity>)[Translation Continuity]*
    - *#link(<thm:triangle-inequality>)[Triangle Inequality]*
    - *#link(<fig:trig-triangle>)[Trig Triangle]*
    - *#link(<prop:trig-triangle-remarks>)[Trig Triangle Remarks]*
    - *#link(<ex:triple-integral-cone>)[Triple Integral Cone]*
    - *#link(<ex:two-important-limits>)[Two Important Limits]*

    == U
    - *#link(<ex:undetermined-coefficients>)[Undetermined Coefficients]*
    - *#link(<def:uniform-continuity>)[Uniform Continuity]*
    - *#link(<thm:uniform-continuity-criterion>)[Uniform Continuity Criterion]*
    - *#link(<thm:uniform-continuity-vanishing>)[Uniform Continuity Vanishing]*
    - *#link(<ex:uniform-continuous-halfline>)[Uniform Continuous Halfline]*
    - *#link(<ex:uniform-continuous-periodic>)[Uniform Continuous Periodic]*
    - *#link(<def:uniform-convergence>)[Uniform Convergence]*
    - *#link(<def:uniform-convergence-parameter>)[Uniform Convergence Parameter]*
    - *#link(<thm:uniqueness-power-series-expansion>)[Uniqueness Power Series Expansion]*
    - *#link(<thm:universal-substitution>)[Universal Substitution]*

    == V
    - *#link(<prop:vanishing-at-infinity>)[Vanishing At Infinity]*
    - *#link(<ex:vanishing-derivative-constant>)[Vanishing Derivative Constant]*
    - *#link(<def:variable-limit-integrals>)[Variable Limit Integrals]*
    - *#link(<prop:variable-limit-integrals>)[Variable Limit Integrals]*
    - *#link(<thm:variable-substitution-double-integral>)[Variable Substitution Double Integral]*
    - *#link(<ex:viete-formula>)[Viete Formula]*
    - *#link(<fig:viviani>)[Viviani]*

    == W
    - *#link(<ex:wallis>)[Wallis]*
    - *#link(<thm:wallis-formula>)[Wallis Formula]*
    - *#link(<ex:wedge-computation>)[Wedge Computation]*
    - *#link(<def:wedge-product>)[Wedge Product]*
    - *#link(<thm:weak-heine-theorem>)[Weak Heine Theorem]*
    - *#link(<thm:weierstrass-first-approximation>)[Weierstrass First Approximation]*
    - *#link(<thm:weierstrass-m-test>)[Weierstrass M Test]*
    - *#link(<thm:weierstrass-second-approximation>)[Weierstrass Second Approximation]*
    - *#link(<thm:weierstrass-substitution>)[Weierstrass Substitution]*

    == Z
    - *#link(<def:zero-area-null-set>)[Zero Area Null Set]*
    - *#link(<thm:zero-point-existence>)[Zero Point Existence]*
    - *#link(<ex:zeta-integral-form>)[Zeta Integral Form]*
  ]
}

#bibliography("references.bib", title: "References", full: true)
