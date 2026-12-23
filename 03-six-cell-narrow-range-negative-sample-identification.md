# Identifying a negative sample when a right knot moves over a narrow range

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

In the six-cell family of [N], a noisy reading can be useful even when it cannot certify a violation at the time of measurement. We determine the exact error threshold for returning a genuinely negative sample in the range $0<B<d$ left open in [N] §5. Below the threshold a single classifying observation and a second, selected sample suffice. At the threshold two candidates with disjoint violation sets can produce the same display at every time. We also find that allowing a range of masses at the right knot and requiring its lower endpoint can give different answers, although the two mass conventions have the same threshold at $B=0$ and also agree for $B\ge d$.

## 1. Data, observations and result

**Candidates.** We use the finite-dimensional problem of [N] §2 and [J] §2. On $[0,6]$ impose nonnegativity and
\[
 \sum_k q_{jk}+d_j=\lambda_j(t)=\max(0,1-|t-j|)\quad(0\le j\le6),\qquad
 h-\sum_j d_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
The ball forces $h=1$ and all $d_j=0$. The option costs are $4-g_{jk}$, with zero auxiliary costs. The table gives $g_{jk}$ at $j-1,j,j+1$. Ignore entries outside the time domain, use zero at the other integers and interpolate affinely.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

Before imposing the ball and prescriptions the pointwise minimum is zero, attained with $q=0,d_j=\lambda_j,h=2$. In the ball the option mass is one. We test the ceiling 4 separately, so the true slack is $S(t)=g(t)\cdot q(t)$. Every structural candidate passes at the interpolation knots. Write $V(S)=\{t:S(t)<0\}$. Equality passes.

Let
\[
 \rho=\sqrt2-1,\qquad A=1-\rho,\qquad C=A/2,\qquad b_*=\frac4{4+A},
 \qquad 0<\varepsilon\le1/4,\qquad d=\rho\varepsilon .
\]
The scalar $d$ is distinct from the auxiliaries $d_j$. Fix $0<a_{\min}\le A$ and $b_*\le\beta\le1$. Choose $a_{\min}\le a\le A$ and $b_*\le b\le\beta$ with $b<1$. The full vector is interpolated affinely on every closed piece with shared values on the grid
\[
 0,\ a,\ 1,\ 1+b,\ 2,\ 3,\ 4,\ 5,\ 6 .
\]
There are no other pieces. Use the coordinates
\[
 r=1-b,\qquad c=\sqrt{Ar/b},\qquad b(c)=\frac A{A+c^2},\qquad
 m=\sqrt{A(1-\beta)/\beta},\qquad B=C-m .
\]
Thus $m\le c\le C$, excluding $c=0$ even at $\beta=1$. The width $B$ measures the range of $c$.

At the extra knots prescribe $q_{12}(a)=a\rho$ and $q_{12}(1+b)=r$. Write $Q=q_{22}(1+b)$ and $Q_*=b(\rho+2c)$. We distinguish two classes, both considered in [N].

| Class | Right mass restriction |
|---|---|
| $M$ | $Q_*\le Q\le b$ |
| $E$ | $Q=Q_*$ |

The restrictions apply at the indicated knots only. Allocations at integer times are real and free within the structural constraints. Write $\ell=q_{12}(1)$ and $u=q_{22}(2)$. The required changes of vector slope in the infinity norm are
\[
 J_a=\frac{|\ell-\rho|}{1-a}\ge\varepsilon,\qquad
 J_{1+b}=\max\left\{\frac{1-\ell}{b},\frac{|bu-Q|}{br}\right\}\ge\varepsilon .
 \tag{1}
\]
These formulas follow by differencing the slopes of the two-option groups, whose totals are affine across each extra knot.

**Information.** A deterministic strategy knows the class, the bounds and the error tolerance $\eta\ge0$. A single structural candidate, including both locations and all allocations, is fixed and hidden. The strategy chooses each exact real time $t_i$ from the preceding transcript and receives a real $Y_i$ with $|Y_i-S(t_i)|\le\eta$. Errors may depend on the history. No true sign bit is supplied. The guarantee must hold for every candidate and every allowed error sequence. The output must be a queried index with strictly negative true slack for every candidate consistent with the transcript. Write $I$ for the least worst-case number of queries, with $I=\infty$ when identification is impossible. We also allow a stronger experiment in which an entire function $Y$ with $\|Y-S\|_\infty\le\eta$ is given and the task is to name one violating time.

**Theorem 1.** For $K\in\{M,E\}$ and $0\le w\le d/5$ define
\[
 \begin{aligned}
 p&=C-w,\qquad L=d-w,\qquad n_M=p,\quad n_E=C,\\
 h_K(w)&=(1+d/A)p^2-(1-d/A)n_K^2,\\
 G_K(w)&=\frac{L^2}{2L+h_K(w)},\qquad
 s_K(w)=\frac{L}{2L+h_K(w)} .
 \end{aligned}
 \tag{2}
\]
Set
\[
 w=\min(B,d/5),\qquad \Delta_K(B)=\max\{\rho d,G_K(w)\}.
 \tag{3}
\]
For every $0\le B\le d$,
\[
 \min_{\substack{S_1,S_2\text{ from class }K\\ V(S_1)\cap V(S_2)=\varnothing}}
       \|S_1-S_2\|_\infty=\Delta_K(B),\qquad
 I=\begin{cases}
 2 & 2\eta<\Delta_K(B),\\
 \infty & 2\eta\ge\Delta_K(B).
 \end{cases}
 \tag{4}
\]
The norm is over the full time interval $[0,6]$. The stronger experiment succeeds under exactly the same strict inequality. The cutoff $d/5$ merely shortens the calculation. The transition to the constant $\rho d$ takes place strictly earlier, at a different width for each class. Section 5 gives the continuation to $B>d$.

## 2. One observation separates the two cases

The first jump in (1) gives the upper case $\ell\ge\rho+(1-a)\varepsilon$ or the lower case $\ell\le\rho-(1-a)\varepsilon$. The displacement is at least $d$ in magnitude. We first recall two formulas from [N] (6)–(7). On $[0,1]$ the first two groups give
\[
 S(t)=\frac{(t-A)^2}{\rho^2}
       -2(1-t)(t-a)_+\frac{\ell-\rho}{1-a}.
 \tag{5}
\]
Indeed $q_{12}(t)=\rho t+(\ell-\rho)(t-a)_+/(1-a)$. On $t=1+s$ with $0<s\le b$ put $x=1/s-1$. Here $q_{12}=\ell+(r-\ell)s/b$, $q_{22}=Qs/b$ and $S=(1-s)^2+s q_{12}-(1-s)q_{22}$. Hence
\[
 \begin{aligned}
 P(x)&=S(1+s)/s^2\\
 &=x^2+(\ell-Q/b)x+(1-\ell)c^2/A\\
 &=(x-c)^2+(\ell-\rho)(x-c^2/A)-(Q-Q_*)x/b .
 \end{aligned}
 \tag{6}
\]

In particular the slacks at the extra knots are $(a-A)^2/\rho^2$ and $r(1-Q)$. At an integer only its own group is active and the central entries of the table are nonnegative.

**A common violation in each case.** Put
\[
 t_L=A+\frac{\rho^2d}{1+2\rho d},\qquad
 t_R=1+\frac1{1+C},\qquad
 \mu=\frac{\rho^2d^2}{1+2\rho d}.
\]
In the upper case (5) at $t=A+v$, $0\le v\le\rho$, is bounded above by $(\rho^{-2}+2\varepsilon)v^2-2\rho\varepsilon v$. Its minimum gives $S(t_L)\le-\mu$. In the lower case $x=C$ is on the required piece since $c^2/A\le C/2$. For $B\le d$,
\[
 P(C)\le (C-c)^2-d(C-c^2/A)\le d^2-dC/2<0 ,
\]
as $d\le\rho/4<C/2$. Thus every lower candidate fails at $t_R$. In particular two candidates with disjoint violation sets must be in opposite cases.

**Separation on the left.** At $t_C=(1+A)/2$ subtract the square in (5). The upper residual is at most $-\rho d/2$ and the lower residual is at least $\rho d/2$, since $2(1-t_C)(t_C-a)\varepsilon\ge\rho d/2$. This separates the cases by at least $\rho d$.

**Separation on the right.** First take $B=w\le d/5$, so $p=m$. On $0<s\le1/2$ all candidates are on the first right piece and $x\ge1$. In (6) the coefficient of $\ell$ is $x-c^2/A>0$. Write $U_K$ for the lower envelope of the upper case and $D_-$ for the upper envelope of the lower case. Then
\[
 \begin{aligned}
 U_K(x)&=x^2+(d-A)x+(1-d/A)n_K^2,\\
 D_-(x)&=x^2-(2p+d)x+(1+d/A)p^2 .
 \end{aligned}
 \tag{7}
\]
For the upper case set $\ell=\rho+d$ and maximize $Q/b$. In $M$ we can take $Q/b=1$ at every $c$, so the minimum uses $c=p$. In $E$ we must take $Q/b=\rho+2c$. The derivative in $c$ is $-2x+2(1-d/A)c<0$, so the minimum uses $c=C$. For the lower case use $\ell=\rho-d$ and $Q/b=\rho+2c$ in both classes. The derivative $-2x+2(1+d/A)c$ is at most $-2+A+d<0$, so the maximum uses $c=p$. The candidates in §3 realize these bounds simultaneously for all these times.

The difference of the envelopes in actual slack units is
\[
 s^2(U_K-D_-)=2Ls-(2L+h_K)s^2 .
 \tag{8}
\]
On $0\le w\le d/5$ we have
\[
 0<Ad/2-(A+d)d/5\le h_E\le h_M=2dp^2/A\le Ad/2<\rho d .
 \tag{9}
\]
Indeed $h_E=Ad/2-(1+d/A)(Aw-w^2)$ and $h_M-h_E=(1-d/A)(C^2-p^2)$. The vertex of (8) is at $s_K\in(0,1/2)$ and its value is $G_K$. At $w=d/5$, $G_K<L/2=2d/5<\rho d$, so only the left separation is needed for every $B\ge d/5$.

**Decision rule.** When $\Delta_K=\rho d$, query $t_C$ and compare the reading with the square in (5). Otherwise $B<d/5$. Query $1+s_K$ and compare with the midpoint of $s_K^2U_K(x)$ and $s_K^2D_-(x)$, using $x=1/s_K-1$. An upper candidate gives the smaller side of the comparison on the left and the larger side on the right. Under $2\eta<\Delta_K$ the possible readings are strictly separated. Query and return $t_L$ in the upper case and $t_R$ in the lower case. This gives the finite strategy in (4) and a lower bound $\Delta_K$ on the distance of every opposite pair.

## 3. Attaining the distance on all six cells

For every $B$ take $w=\min(B,d/5)$ in (2), so $p=C-w\ge m$. Use $a=A$ in both witnesses. At the right knot and at time 1 take

| Witness | $c$ | $Q$ | $\ell$ |
|---|---|---|---|
| Plus, in class $K$ | $n_K$ | $b(n_K)$ | $\rho+d$ |
| Minus, in either class | $p$ | $b(p)(\rho+2p)$ | $\rho-d$ |

The plus witness in $E$ has $n_E=C$ and hence $Q=Q_*$. In $M$ it can use $Q=b(p)$ at the same location as the minus witness. In both rows set $u=1$, take option 1 at the integers 3 through 6 and use the required allocations at the remaining knots. Nonnegativity, the totals and the ball hold at the knots and pass to every closed piece by interpolation. Both witnesses have $J_a=\varepsilon$ and $J_{1+b}\ge(A-d)/b>\varepsilon$. In particular, no zero jump is used at the threshold.

**Disjoint violations.** The minus witness passes on $[0,1]$ by (5). The plus witness passes on its entire first right piece, including times beyond the range used to derive (7). In fact its polynomial is $U_K$ throughout that piece and
\[
 U_K(x)=\left(x-\frac{A-d}{2}\right)^2
 +(1-d/A)\bigl[n_K^2-C^2(1-d/A)\bigr].
\]
The bracket is at least
\[
 (C-w)^2-C^2(1-d/A)=C(d/2-2w)+w^2>0 .
\]
At $s=0$ the slack is 1. For either row, on its own $b\le s\le1$, interpolation gives $q_{12}=1-s$ and $q_{22}=Q+(1-Q)(s-b)/r$, so
\[
 S(1+s)=(1-Q)(1-s)^2/r\ge0 .
 \tag{10}
\]
On the last four cells the table gives, in order, $2v^2$, $2(1-v)^2$, $v^2$ and $(1-2v)^2+v^2$ in local time $0\le v\le1$. Thus the plus witness fails only on the left and the minus witness only on the right. Both fail somewhere by §2 applied with width $w$.

**Full distance.** Write $S_+,S_-$ for these witnesses. The maximum absolute difference on the left is $\rho d$, attained at $t_C$ by (5). On the common part of the first right pieces, (8) gives their exact difference. Its maximum is $G_K$, and it is bounded below by $-h_K$ since $2Ls(1-s)\ge0$. Inequality (9) controls its negative part. The remaining times require different checks for the two classes.

* In $M$ both right knots coincide. On $b(p)\le s\le1$, (10) bounds the absolute difference by $2w b(p)(1-b(p))\le w/2$.
* In $E$ the knots can differ. For $b_*\le s\le1$ the plus witness agrees with the minus witness at $c=C$ by (10). The latter differs from the minus witness at $p$ by at most $w$, including between the two knots. Indeed for a minus witness at $c=v$ the slack is $[1-(1+v)s]^2-ds(1-s/b(v))$ up to $s=b(v)$, and $(A/v-1)^2(1-s)^2$ thereafter. The first derivative with respect to $v$ is $-2s(1-s)+2(1+d/A)vs^2$, between $-1/2$ and $A+d<1$. On the other piece the absolute derivative is bounded by $2(A-v)v/A\le A/2$, since $1-s\le v^2/A$. The two formulas agree at the switch, crossed at most once. This is also [N] (11).

Since $w\le d/5<\rho d$ and the remaining four cells agree, the full distance is exactly $\max\{\rho d,G_K(w)\}$. This proves attainment of the minimum in (4).

If $2\eta\ge\Delta_K(B)$, the complete function $Y=(S_++S_-)/2$ is allowed for either fixed candidate. Every deterministic strategy receives the same readings on every query. No returned time works for both. Conversely, below the threshold the finite rule in §2 works even if repeated errors need not agree. The disjoint pair rules out one query because the first time must be chosen before any reading. This completes the proof of Theorem 1. $\square$

## 4. Where the threshold stops changing

At $B=0$, both values of $h_K$ are $Ad/2$, so $G_K(0)=b_*d/2>\rho d$. Thus the strict error threshold starts at $b_*d/4$. On $[0,d/5]$ both functions $G_K$ are strictly decreasing. Differentiating (2) gives
\[
 G_K'(w)=-\frac{L\big[(2+h_K'(w))L+2h_K(w)\big]}{(2L+h_K(w))^2}<0 .
\]
Here $h_M'=-4dp/A\ge-2d$ and $h_E'=-2(1+d/A)p\ge-(A+d)$. Since $G_K(d/5)<\rho d$, there is exactly one transition width $w_K$ in $(0,d/5)$. The critical error decreases to $\rho d/2$ there and stays at that level. Equality in the error bound always fails, including at the transition width.

For an explicit quadratic test put $y=w/d$. Then $w_K/d$ is the unique zero on $[0,1/5]$ of
\[
 \begin{aligned}
 F_K(y)&=(1-y)^2-\rho\,[2(1-y)+H_K(y)],\\
 H_M(y)&=C-2dy+2d^2 y^2/A,\\
 H_E(y)&=C-(A+d)y+d(1+d/A)y^2 .
 \end{aligned}
 \tag{11}
\]
In fact $H_K(y)=h_K(dy)/d$, and $F_K(y)$ has the sign of $G_K(dy)-\rho d$. For $w>0$ in this range $h_E<h_M$, so $G_E>G_M$.

**A difference for every permitted jump bound.** Uniformly for $0<\varepsilon\le1/4$,
\[
 w_M<d/20<w_E .
 \tag{12}
\]
Indeed $H_M(1/20)\ge C-d/10\ge C-\rho/40$ and $H_E(1/20)\le C-A/20$ because $d<A$. Using $\rho^2=1-2\rho$,
\[
 F_M(1/20)\le\frac{571-1380\rho}{400}<0,\qquad
 F_E(1/20)\ge\frac{541-1300\rho}{400}>0 .
\]
The strict signs follow from $1951^2<2\cdot1380^2$ and $1841^2>2\cdot1300^2$. Thus with $B=d/20$ (take $\beta=b(C-d/20)$) and $\eta=\rho d/2$, class $M$ is ambiguous even with a full display, while class $E$ allows identification in two queries. Fixing $Q=Q_*$ changes the extremizing location of the plus witness. The common thresholds at the two ends of the range do not imply a common interpolation.

## 5. Wider ranges and other success criteria

For $B>d$ the same pair from §3 at $w=d/5$ gives distance $\rho d$. Below half this distance the left classifier and [N] Lemma 4 suffice in at most three queries, as in [N] Theorem 2. There is also no closer pair with disjoint violation sets in the wider range. Two upper candidates share $t_L$, and opposite cases differ by at least $\rho d$ at the classifying observation $t_C$. For two lower candidates within distance $\rho d$ write $Y$ for the average of their true slacks at $3/2$. Then $\widehat p=1-4Y$ differs from $1-4S(3/2)$ by at most $2\rho d<d(1-d)$ for each candidate. By [N] Lemma 4 the same time
\[
 1+\frac1{1+f(\widehat p)},\qquad
 f(v)=1-\sqrt{1-\min(3/4,\max(0,v))}
\]
has negative slack for both. This proves the distance statement for all wider ranges as well, even for $m=0$ with $c=0$ excluded. It does not determine the optimal query count throughout $B>d$.

For $B\le d$, merely **sampling** some true negative value always takes two queries in the worst case, regardless of $\eta$. Use $t_L,t_R$ and the disjoint witnesses. If the true sign is supplied separately, two queries then also identify the index. By [N] Theorem 3 and §6, certification **from a single reading** via $Y_i+\eta<0$ is possible exactly when $2\eta<\mu$. Two queries suffice in that case. At $B=d/20$ with $\eta=\rho d/2$ the latter criterion fails in both classes since $\mu<\rho d$. The separation at $B=d/20$ concerns identification by inference from the family, with no sign bit.

## 6. Arithmetic checks by another route

We reconstructed the decision vectors at the knots and the cost entries from the option table in $\mathbb Q(\sqrt2)$. For each pair we took the union of their two grids. On each resulting closed piece, with local coordinate $v\in[0,1]$, we formed the coefficients of $(g_0+v\,\Delta g)\cdot(q_0+v\,\Delta q)$ by dot products. We checked endpoints and every interior quadratic vertex of each slack and their difference. This route computes the supremum from the original data without using the separating polynomial to locate the extrema.

* With $\varepsilon\in\{1/4,1/16,1/256\}$, $w=jd/100$ for $0\le j\le20$ and both classes, the 126 indexed pairs gave 1,068 closed pieces. In 60 pairs the right locations differed. We checked both vector jumps, nonnegativity of the masses, group totals, passage at all knots and disjoint violations. All distances equaled (3). On the common first right piece the maximizing $s$ and the value agreed with (2).
* We tested the two-query rule on 2,016 further indexed choices. For the same three jump bounds use $B/d\in\{0,1/25,1/20,3/50,1/5,1/2,1\}$, $c\in\{m,(m+C)/2,C\}$, $a\in\{A/2,A\}$ and $\ell\in\{0,\rho-(1-a)\varepsilon,\rho+(1-a)\varepsilon,1\}$. Use $u=0$ and option 1 at integers 3 through 6. In $M$ take both endpoints and the midpoint of the $Q$ interval, and in $E$ take the lower endpoint. Coincident indexed choices count separately. We verified the classification inequalities on true slacks and strict violation at the selected second time. The first probe was on the right for 672 choices.
* For $\varepsilon=1/4$, exact sign comparisons in (11) bracketed $10^9 w_M/d$ strictly between $48\,407\,575$ and $48\,407\,576$, and $10^9 w_E/d$ strictly between $60\,659\,106$ and $60\,659\,107$. The proof of (12) is uniform and uses no numerical estimate.

### Versions used

- [N] [*Finite precision in adaptive budget tests for a six-cell linear program*](03-six-cell-finite-precision-slack-feedback.md), §§1–6, especially Lemma 4, Theorems 2–3 and the narrow-range question in §5. SHA-256 0f87623bf5cf9f0f01a0a1259626d556a304d161e0e059f16bffe528d1842e10

- [J] [*Finite budget tests for moving knots with a minimum slope jump*](03-six-cell-slope-jump-bounds-and-finite-budget-tests.md), §§2–3, especially (1)–(2), the interpolation data and the witness completions. SHA-256 db5b03ebd7c350b0a1ba155468f5e266a995750037138ea32cb57a192f93218e
