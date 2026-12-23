# Sharp Hölder exponents for continuous LP corrections

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

Whenever a continuous selection exists for piecewise polynomial data on a compact interval, there is a Lipschitz, piecewise polynomial selection. Its degree can be bounded in terms of the degrees of the geometric right-hand sides alone. The answer changes for semialgebraic data, even if the inputs have arbitrarily many prescribed continuous derivatives. We give a finite test for the best exponent and a sharp uniform bound. The key feature of the LP is that only one inequality has a moving normal.

## 1. Setting and statements

Let $T$ be a compact real interval of positive length. Fix finite real matrices $A,H$ with $n$ columns, of arbitrary rank. Use continuous data $b,f,c,s$ with $s\ge0$ and put
\[
 \begin{aligned}
 P_t&=\{x\in\mathbb R^n:x\ge0,\ Ax=b(t)\},&
 Q_t&=P_t\cap\{Hx\le f(t)\},\\
 V(t)&=\min_{x\in P_t} c(t)^\top x,&
 W(t)&=\min_{x\in Q_t} c(t)^\top x,\\
 D_t&=\{x\in Q_t:c(t)^\top x\le V(t)+s(t)\},&
 \sigma(t)&=V(t)+s(t)-W(t).
 \end{aligned}
 \tag{1}
\]
Assume $P_t$ is feasible with finite value, $Q_t$ is nonempty and $\sigma(t)\ge0$ at all times. The fibres can be unbounded. The matrix $H$ may have no rows. A ball of moving centre and radius for a fixed polyhedral norm is included. The allowance is $s$ and the remaining allowance after imposing the geometric constraints is $\sigma$.

A selection takes values in $D_t$. For $0<\alpha\le1$ we require a single constant for the estimate
\[
 \|x(t)-x(u)\|_\infty\le C|t-u|^\alpha\qquad(t,u\in T).
 \tag{2}
\]
The choice of norm in (2) does not affect the exponent. Our distance formulas use the maximum norm. Write $\rho(t,p)=\operatorname{dist}_\infty(p,D_t)$ and, at $\tau\in T$, put
\[
 \begin{aligned}
 K_0(\tau)&=\{p\in D_\tau:\rho(t,p)=o(1)\},\\
 K_\alpha(\tau)&=\{p\in D_\tau:\rho(t,p)=O(|t-\tau|^\alpha)\}.
 \end{aligned}
 \tag{3}
\]
Both conditions use all available sides as $t\to\tau$. The subscript zero always refers to continuity. In the refinement notation of [S], $K_0=F_1$.

**Theorem 1 (polynomial data).** Suppose all data are piecewise polynomial on a finite subdivision, with the degrees of $b,f$ at most $m$. If a continuous selection exists, there is a continuous piecewise polynomial selection of degree at most $\max(1,m)$, hence a Lipschitz selection. It can keep any finitely many values of a given continuous selection. More generally, under this existence assumption, one may prescribe any values in $K_0$ at finitely many distinct times. On each cell refined for the input pieces, optimal branches and the prescriptions, at most two further interior joins are needed. This holds for rational or real coefficients.

**Theorem 2 (exact exponent test).** Suppose all data are continuous semialgebraic functions of time. There is a finite set of marks including the endpoints such that $K_\alpha(t)=D_t$ off the marks for $0\le\alpha\le1$. At the marks, membership is a finite test with affine equalities and inequalities, allowing strict inequalities and alternatives. For every $0<\alpha\le1$ the following are equivalent.

1. A selection satisfying (2) exists.
2. Every mark has a nonempty $K_\alpha$.

Under condition 2, a prescription on **any closed subset** of $T$ extends with exponent $\alpha$ if and only if it satisfies (2) there with some finite constant and its values belong to $K_\alpha$. The extension constant may change. The corresponding statement for continuity uses $K_0$ and a continuous prescription. Whenever continuous selection is possible, $K_0$ is stable under the refinement of [S].

**Theorem 3 (sharp degree bound).** For the semialgebraic data, use degree in the **value variable** of a nonzero polynomial relation $P(t,y)=0$ on each of finitely many open pieces. Bound this degree by $d_c$ for scalar cost components, $d_g$ for components of $b,f$, and $d_s$ for $s$, all positive integers. Constant terms are allowed. Within each group the entries can also be fixed affine combinations of continuous semialgebraic scalar functions with the indicated bound. Thus one can use the degrees of the centre and radius directly for a polyhedral ball. Put
\[
 \begin{aligned}
 L_g&=\max_{\substack{1\le i,j\le d_c\\1\le k\le d_g}}
                    \operatorname{lcm}(i,j,k),\\
 L_s&=\max_{1\le i\le d_c,\ 1\le j\le d_s}
                    \operatorname{lcm}(i,j),\qquad
 L=\max(L_g,L_s).
 \end{aligned}
 \tag{4}
\]
Then $K_{1/L}=K_0$ everywhere. Every continuously selectable instance admits a $1/L$-Hölder selection. With free or finitely prescribed values admitting a continuous choice, the best exponent in $(0,1]$ is attained and is a rational number of reduced denominator at most $L$. For each triple of bounds, $1/L$ is the best guarantee over this class, even with at most four variables, a fixed simplex, a fixed polyhedral norm, a feasible centre, positive constant radius, strictly positive allowance and only one time of zero remaining allowance. The sharp examples have no prescribed values. Their input functions may be taken $C^N$ for any given finite integer $N\ge1$.

The degree convention in (4) concerns scalar graphs in the time and value variables. An implicit description using additional variables can conceal much larger degrees. Section 6 also gives a sharp order bound for total degree in the two displayed variables.

## 2. A local rate test and a polynomial construction

Lift $Q_t$ to $Y_t=\{\widehat x\ge0:M\widehat x=g(t)\}$ by
\[
 \widehat x=(x,f(t)-Hx),\quad
 M=\begin{pmatrix}A&0\\H&I\end{pmatrix},\quad
 g(t)=\binom{b(t)}{f(t)},\quad
 \widehat c(t)=(c(t),0).
\]
We use the finite support argument of [S] §3 and [K] §2. A negative-cost nonnegative kernel vector would contradict finite value. In a dependent positive support choose a nonzero kernel direction of nonpositive cost with at least one negative component. If the nonascending orientation is nonnegative, its cost must be zero, so reverse it. Move to the first zero and repeat. Thus every competitor can be replaced at no greater cost by one on independent columns. On each independent support a fixed left inverse gives the only candidate, linear in the right-hand side. Test the equations and nonnegativity, including the empty support. This proves attainment for both LPs and allows a uniformly bounded choice of optimizers. At fixed cost the change of value between feasible right-hand sides is bounded by a fixed matrix constant times the cost norm and the change of right-hand side, by [S] (8). At fixed right-hand side the finite list gives continuity in cost wherever the minima are finite. The same recession test applies on every nonempty fibre of the respective fixed matrix. Thus $V,W$ are continuous.

On polynomial pieces we can refine finitely by the signs of the feasibility tests and pairwise cost differences. For semialgebraic data the same finiteness follows from §3. On each resulting open cell choose optimal branches from the finite list of candidates with independent positive support. Their one-sided limits are feasible and optimal for the actual endpoint data. Take an incident side $t=\tau\pm h$, with $h>0$ measured into a cell. Write $\widehat w(h)$ for its lifted restricted optimizer, $\widehat k=\widehat w(0)$ for its limit, $I$ for its open-cell positive support, and $w(h),k$ for the original coordinates. For $p\in D_\tau$ let $\widehat p$ use the endpoint slack and define
\[
 G(h,p)=c(t)^\top(p-k),\qquad
 B(h,p)=
 \begin{cases}
 (1-\sigma(t)/G(h,p))_+ & G(h,p)>0,\\
 0 & G(h,p)=0 .
 \end{cases}
 \tag{5}
\]
Here and below $u_+=\max(u,0)$. In fact $k$ minimizes $c(t)$ on the frozen cut $Q_\tau$. Every difference from $\widehat k$ to another feasible endpoint lift lies in $\ker M$ and is nonnegative off $I$. Any such vector permits a small positive step at $\widehat w(h)$. Its cost is nonnegative, proving the assertion and $G\ge0$.

**Lemma 4 (a rate with regular geometry).** If $g$ is $\alpha$-Hölder on this closed side, the following are equivalent locally.

- The distance from $p$ to $D_t$ is $O(h^\alpha)$.
- $B(h,p)=O(h^\alpha)$.
- There is an $\alpha$-Hölder selection on a short closed side starting at $p$.

For necessity, choose $x_h\in D_t$ at the stated distance and lift at time $t$. Let
\[
 \theta_h=\min\big(\{1\}\cup
 \{\widehat x_{h,i}/\widehat p_i:i\notin I,\ \widehat p_i>0\}\big).
\]
The vector $\widehat x_h-\widehat w(h)-\theta_h(\widehat p-\widehat k)$ lies in $\ker M$ and is nonnegative off $I$. Its cost is therefore nonnegative. Consequently
\[
 \theta_h G(h,p)\le c(t)^\top(x_h-w(h))\le\sigma(t).
 \tag{6}
\]
The lift gives $1-\theta_h=O(h^\alpha)$, proving the second condition. Mere approach gives $1-\theta_h=o(1)$.

For sufficiency choose a short length $\delta>0$ and use the lift
\[
 \widehat y(h)=\widehat w(h)+
          \bigl(1-(h/\delta)^\alpha\bigr)(\widehat p-\widehat k),
 \qquad 0\le h\le\delta .
 \tag{7}
\]
The equations are exact. If $\widehat k_i=0$, nonnegativity is immediate. Otherwise $\widehat w_i(h)\ge\widehat k_i-C_i h^\alpha$ by the fixed left inverse. Choose $\delta^{-\alpha}\widehat k_i\ge C_i$ for all such $i$. This ensures nonnegativity, even where $\widehat p_i=0$. Also take $\delta$ small enough that $B(h,p)\le(h/\delta)^\alpha$. The excess over $W(t)$ is $(1-(h/\delta)^\alpha)G(h,p)\le\sigma(t)$. At zero use $p\in D_\tau$. Formula (7) is $\alpha$-Hölder between every two times and meets the optimal branch at $\delta$. The remaining implication follows by comparison with the selected point. $\square$

**Proof of Theorem 1.** For polynomial data the lift of $w$ is polynomial of degree at most $m$. Both $G$ and $\sigma$ are polynomial on the closed side. If $p\in K_0(\tau)$, (6) gives $B=o(1)$. Unless $G$ vanishes identically, it is positive on a sufficiently short punctured side. The ratio $\sigma/G$ then either tends to $+\infty$ or has a removable singularity with limit at least one. In both cases $B=O(h)$. Apply (7) with $\alpha=1$. At the two ends of a cell use lengths at most a third of its length, and follow $w$ between them. The added term in (7) has degree at most one, which gives the asserted degree and join bounds. A continuous selection supplies common anchors in $K_0$ at all marks. Prescribed times can be inserted before using the construction. $\square$

In particular the polynomial side test is linear in the anchor. If $\sigma$ vanishes identically, require $G$ identically zero. Otherwise, if the initial term of $\sigma$ is $a h^j$, $a>0$, require all coefficients of $G$ below $j$ to vanish and its coefficient at $j$ to be at most $a$. This follows from (5)–(7) and includes $j=0$. With algebraic input coefficients, knots and finite prescriptions one may use real algebraic tests and choices. We do not require that the refined times or shared values be rational.

The degree bound cannot be lowered in general. The equation $x=t^m$ on $[0,1]$ forces degree $m$ when $m\ge1$. For constant geometry take $x+y=1$, $x,y\ge0$, cost $(t,0)$ and $s=1/4$ on $[-1,1]$. The endpoints require $x\ge3/4$ and $x\le1/4$, so no continuous piecewise constant choice exists. The affine choice $x=(1-t)/2$ has excess $|t|(1-|t|)/2\le1/8$.

**A role for degeneracy.** With semialgebraic data and $\alpha$-Hölder geometry, suppose that at every binding mark ($\sigma=0$) the incident restricted optimal branches can be chosen with a common limit. At a binding endpoint take its one available limit. These anchors have $G=0$ on the respective sides. At a mark of positive remaining allowance a restricted optimizer there gives $G\to0$ and hence $B=0$ locally. Formula (7) and the intervening branches give a global $\alpha$-Hölder choice with free anchors. In particular, singleton restricted minimizing faces at binding marks suffice. No common basis is required. Section 6 shows what is possible already with a one-dimensional binding face.

## 3. A distance LP with one moving column in its dual

**Scalar branches.** We record the one-variable facts used in the proof and explain the degree accounting. A continuous scalar function with semialgebraic graph satisfies a polynomial relation piece by piece. In a finite Boolean description of the graph by polynomial signs, at least one nonzero polynomial must vanish at each graph point, since otherwise there would be an open patch in the graph. Factors involving time alone give finitely many exceptional times. Take distinct irreducible factors involving the value variable, remove zeros of leading coefficients, discriminants and pairwise resultants, and subdivide. On each open interval the continuous function follows one simple real analytic root. The degree in the value variable of its factor is at most that of a defining polynomial. The same argument applies directly to a supplied piecewise relation.

On either side of an endpoint $\tau$, such a root has a convergent expansion in $h^{1/e}$, $h=|t-\tau|$, for some integer $1\le e\le d$ if the value degree is at most $d$. Here is the argument for this bound. Complexify the polynomial in $h$ and take a punctured disc small enough that its leading coefficient and discriminant never vanish there. The simple roots form local holomorphic sheets, and continuation around the puncture permutes at most $d$ roots. The cycle through the chosen sheet has length $e\le d$. Under $h=z^e$ the sheet is single-valued on the punctured disc, since each turn makes $e$ turns in $h$. The polynomial root bound $1+\max_{i<k}|a_i/a_k|$ for $\sum_{i=0}^k a_i y^i$ gives at most polynomial growth there. Hence the isolated singularity is a pole or removable, and boundedness on the positive real ray excludes a pole. The Taylor expansion in $z$ gives the assertion. We use this argument for the individual scalar inputs, before any matrix operations.

Finite sums and products of these branches have convergent expansions in a common fractional power locally. Quotients by nonzero germs have convergent Laurent expansions with finitely many negative powers. Thus a nonzero analytic expression made from these operations has finitely many zeros on a cell after splitting off poles. Indeed zeros cannot accumulate in the analytic interior, and each endpoint has an initial nonzero term unless the expression vanishes identically. These observations justify the finite sign subdivisions in §2 and below. An interior point on an analytic piece has $e=1$.

**The distance formula.** Encode the fixed constraints by $M_0x\le g_0(t)$, including $-I$, both signs of $A$ and the rows of $H$. Let
\[
 N(t)=\begin{pmatrix}M_0\\c(t)^\top\end{pmatrix},
 \qquad r(t)=\binom{g_0(t)}{V(t)+s(t)}.
\]
The symbol $r(t)$ here denotes a right-hand side. The maximum-norm distance is
\[
 \rho(t,p)=
 \max_{\lambda\ge0,\ \|N(t)^\top\lambda\|_1\le1}
       \lambda^\top(N(t)p-r(t)).
 \tag{8}
\]
The upper bound follows by comparing with any feasible $x$. For the reverse, a cube of radius $a\ge0$ about $p$ disjoint from $D_t$ makes the inequalities $N(t)(p+v)\le r(t)$, $-a\mathbf1\le v\le a\mathbf1$ infeasible. Farkas' alternative gives nonnegative multipliers $\lambda,\mu^+,\mu^-$ with
\[
 N(t)^\top\lambda+\mu^+-\mu^-=0,\qquad
 \lambda^\top(N(t)p-r(t))>a\mathbf1^\top(\mu^++\mu^-).
\]
The left side is positive, so $N(t)^\top\lambda\ne0$ by feasibility of $D_t$. Divide by its 1-norm and let $a$ tend upwards to the distance. At zero distance the zero multiplier suffices. The feasible multiplier polyhedron is pointed and the objective bounded above, so a maximizing vertex exists. Equivalently, add slacks to its finite inequality representation and use the support reduction of §2. The slack lift is affine and injective, and independent positive support gives a vertex.

Use the inequalities $\lambda^\top N(t)v\le1$ for $v\in\{-1,1\}^n$, together with $\lambda\ge0$. Enumerate vertices by square independent sets of active rows. Subdivide for the signs of determinants and vertex feasibility, keeping identically vanishing tests as equalities and discarding identically singular systems. Split for whether the last multiplier vanishes. This involves only the data, never the proposed anchor. Together with §2 this gives a finite set of marks. At the marks use the actual $D_\tau$ in (3).

On an open cell, (8) is a maximum of finitely many functions $a_j(t,p)$ affine in $p$ with analytic coefficients. Include the zero function. With last multiplier zero the vertex is a vertex of the fixed face obtained by setting that multiplier to zero, so its value is affine in $p,g_0(t)$. With last multiplier positive, its zero-coordinate constraint cannot be active. Only the last column of the active matrix varies, and that column is homogeneous linear in $c(t)$. Cramer's rule gives a denominator linear in $c$, a constant numerator for the last multiplier and linear numerators in $c$ for all other multipliers. On the cell $V(t)=c(t)^\top U b(t)$ for a constant matrix $U$ by the full optimal branch. Consequently the value has the form
\[
 a_j(t,p)=
 \frac{\displaystyle\sum_i c_i(t)
       \left(A_i(p)+\sum_k B_{ik}g_{0,k}(t)\right)+D\,s(t)}
      {\displaystyle\sum_i E_i c_i(t)} .
 \tag{9}
\]
The $A_i$ are affine and all other displayed coefficients are constant for this vertex. The rows of $g_0$ include $b$. Flip both signs if necessary to make the denominator positive. Formula (9) is the reason that only three branch indices, irrespective of matrix size, enter (4).

**The finite test at a mark.** On the interior of a cell the analytic coefficients are locally Lipschitz. Since $\rho(u,p)=0$ for $p\in D_u$, (8) gives $\rho(t,p)\le C(1+\|p\|_\infty)|t-u|$ on compact subintervals of the open cell. Only the marks need tests.

Fix a side of a mark. Write each vertex value as $U(h,p)/J(h)$ with $J>0$ and $J=1$ for a fixed multiplier. Let $q$ be the order of $J$ in $h$. Expand $U$ in increasing powers of $h$, with coefficients affine in $p$. Use the following finite lists.

- For $K_\alpha$, $0<\alpha\le1$, retain the coefficients with power strictly below $q+\alpha$.
- For $K_0$ retain the coefficients with power at most $q$.

For each list require its first nonzero entry to be negative, or the whole list to vanish. The test is exact because (8) bounds the positive part of every such value and is their maximum together with zero. In particular a positive coefficient exactly at $q+\alpha$ is allowed for exponent $\alpha$, whereas a positive coefficient at $q$ fails continuity. Impose every test from both available sides on the **same** $p\in D_\tau$. This is a finite union of systems of strict and weak linear inequalities and equalities, with comparisons understood over the given real data. It does not require deciding signs of unspecified reals by an oracle-free numerical procedure.

Strict alternatives can matter. For $x_1+x_2=1$, $x\ge0$, no cut, $c(t)=(0,t)$ and $s(t)=t(1-\sqrt t)$ on $[0,1]$, the positive-time restriction is $x_2\le1-\sqrt t$. At zero $K_0$ is the whole segment, but $K_1$ omits its endpoint $x_2=1$. A closed-polytope description of every faster anchor set would therefore fail. This is the prescribed-endpoint example of [R]. Free selection there permits a constant path.

## 4. From approach rates to a path on the whole interval

The quantitative difficulty is to pass from a bound relative to a single time to (2) for every pair. We prove sufficiency in Theorem 2 first for positive $\alpha$. Necessity is immediate from (2).

Adjoin the marks to the closed prescription set $S$, using allowed values there and keeping the old ones. Adding finitely many points outside a closed set preserves an $\alpha$-Hölder bound, as the distance of each new point from the old nonempty set is positive. With no prescriptions start with the marks. Work on one closed cell at a time.

**Near either end.** At an endpoint $\tau$ with assigned value $p$, consider for $h>0$ the polytope
\[
 E(h)=D_{\tau\pm h}\cap\{x:\|x-p\|_\infty\le C h^\alpha\}.
 \tag{10}
\]
Choose $C$ large enough to ensure nonemptiness for all sufficiently small $h$ by (3), and to include all assigned values on this side by their Hölder bound. For some $\delta>0$ there is a fixed finite list of vertex functions whose convex hull equals $E(h)$ throughout $0<h\le\delta$. To see this, enumerate all independent square systems of active inequalities in the original coordinates. The added rows are constant. Every candidate coordinate and every feasibility residual is of the form
\[
 u(h)+h^\alpha v(h)
 \tag{11}
\]
with $u,v$ convergent Laurent series in a common fractional power of $h$. Determinants do not involve the box radius. The two exponent lists in (11) are locally finite and bounded below, even for irrational $\alpha$. After combining equal powers a nonzero germ has a first nonzero coefficient, so feasibility is eventually constant for each candidate. Singular systems are discarded. A nonempty bounded polyhedron is the convex hull of these vertices, also when its dimension drops. Indeed one can move in both directions in the null space of active rows until reaching more independent active rows and express the starting point as a convex combination, iterating to full active rank.

Each accepted vertex $v_j(h)$ satisfies $\|v_j(h)-p\|_\infty\le C h^\alpha$. In (11) for a component of $v_j-p$ all powers below $\alpha$ therefore vanish. Termwise differentiation gives a bound $C' h^{\alpha-1}$ on its derivative after decreasing $\delta$ if needed. This follows also by separating the two series for irrational $\alpha$ or using a common fractional power for rational $\alpha$. Integration and $h^\alpha-k^\alpha\le(h-k)^\alpha$ for $0\le k\le h$ give (2) for each vertex extended by $p$ at zero. Thus the endpoint estimates lead to two-time bounds even when the geometry itself has a worse exponent. Choose the two end intervals disjoint, with lengths less than a third of the cell length.

**In the middle.** At each of the two new ends take the assigned point there if present, and otherwise any point of (10). On the intervening compact interval impose a fixed cube $\|x\|_\infty\le R$ with $R$ strictly larger than the norms of all prescriptions and new end values, and than a uniform bound for the restricted optimal branches in §2. This cap always contains a feasible point strictly inside the cube. Subdivide the middle for the vertex systems and their signs. There are finitely many pieces by §3, since all input branches and the chosen formula for $V$ are analytic through the ends of the middle interval. On each piece the bounded vertex functions extend analytically to the ends by cancellation of any removable poles. They are Lipschitz there.

At a middle subdivision point, every actual feasible point strictly inside the cube belongs to each incident limiting convex hull. Indeed it is approached on both sides by (8) and the local Lipschitz estimate of §3. The approximants remain inside the cube, and a convergent subsequence of convex weights gives membership in the limiting hull. Thus we may keep any assigned point, or choose such a strict-cap point if none is assigned. At the two ends of the middle interval the same argument uses the one adjacent middle piece. The tube on the other side already contains its prescribed end value. All additions to the closed prescription set are finite.

**Filling every gap with a uniform bound.** On any of the resulting closed pieces there are finitely many vertex paths with a common $\alpha$-Hölder constant $C_0$. Their convex hull is feasible everywhere and includes each assigned value on the piece, including the ends. Let $K$ be a Hölder constant of the enlarged prescription. On an open gap $(a,b)$ of the closed prescription set, represent the values at $a,b$ by convex combinations of the vertices there. Keep the two weight vectors constant along the gap to obtain paths $l(t),r(t)$, each with constant $C_0$. Use
\[
 x(t)=(1-\lambda(t))l(t)+\lambda(t)r(t),\qquad
 \lambda(t)=(t-a)/(b-a).
 \tag{12}
\]
Since $\|l(t)-r(t)\|_\infty\le(K+2C_0)(b-a)^\alpha$, the changing weight costs at most $(K+2C_0)|t-u|^\alpha$. Thus $K+3C_0$ works on every closed gap, regardless of its length. For points in different gaps compare via the first and last prescribed times between them. At most three increments are needed, and their sum is bounded using $\sum h_i^\alpha\le3^{1-\alpha}(\sum h_i)^\alpha$. Finally glue the finitely many closed pieces by the same concavity estimate. This proves (2), including for infinitely many prescribed times. With finitely many prescribed times and rational $\alpha$, all operations can be made semialgebraic.

**Continuity and stabilization.** At each non-mark the quantitative estimate of §3 gives $K_0=D_t$. If every $K_0$ is nonempty, the first refinement is stable. At a mark all sufficiently close distinct times are non-marks and so the approach test is unchanged. At a non-mark work in an open interval containing no marks. This proves stability. For completeness, $K_0(\tau)$ is closed and convex by the distance test, using that distance to a convex set is convex and 1-Lipschitz in the point. The continuous prescription assertion now follows from [S], Theorem 1, including for unbounded values. For a direct version of the gap construction near a mark, take a fixed cube containing the bounded prescription and a uniformly bounded optimizer at every time strictly in its interior. The expansions of §3 give all one-sided limiting vertex values in this cube. Prescribed mark values are in the limiting hulls by approach. Continuous vertex paths and a continuous prescription suffice for continuity in (12), since the oscillations tend to zero on gaps of vanishing length. This finishes Theorem 2. $\square$

## 5. The degree count and the stabilized fibres

We now prove the guarantee in Theorem 3. A large common denominator for the expansions of all data is unnecessary. On a fixed side choose one index $e$ from §3 for each scalar input branch. For fixed affine combinations, first expand the entries in terms of their scalar generators. Assign the indices to those generators. No algebraic independence is assumed. The orders occurring in sums of individual inputs lie in the **union** of their exponent grids $\mathbb Z_{\ge0}/e$. A product of two inputs with indices $i,k$ has exponents on the grid with denominator $\operatorname{lcm}(i,k)$. Cancellation can remove terms but cannot introduce powers outside these lists.

In (9) a nonzero numerator has initial exponent on a cost grid, a cost-times-geometry grid, or an allowance grid. The denominator has initial exponent on a single cost grid. Hence the order of a nonzero vertex value, the difference of these initial exponents, has reduced denominator at most $L$ in (4). The same holds for a vertex with last multiplier zero, by the geometry grids alone. This reasoning is applied **after** fixing $p$ and combining all cancellations in the numerator, before taking the quotient. We make no assertion that every higher term after division is on these small grids.

At a fixed anchor the finite maximum (8) is eventually zero or has the order of one of its positive terms. For $p\in K_0(\tau)$ a positive leading order is at least $1/L$. This gives $K_0=K_{1/L}$ and the selection conclusion by Theorem 2. For a chosen tuple of mark values the best simultaneous exponent, capped at one, is the minimum of one and the orders from all sides with a nonzero distance germ. It is attained by §4. Include finitely many prescribed times as marks. Taking the best among the possible tuples still attains a maximum, since all those exponents lie in the finite set
\[
 \{a/b:1\le a\le b\le L,\ a,b\ \text{integers}\}.
 \tag{13}
\]
Equivalently test (13) in descending order by §3. Neither compactness of the faster anchor sets nor a bound on the input coefficients is needed. The conclusion about a best exponent is for free or finitely prescribed anchors. An arbitrary infinite prescription can itself limit regularity.

**A quantitative statement about the field.** Write $F=K_0$ and assume its values are nonempty. At every fixed $\tau$ and for every finite $R$ there are $C,\delta>0$ such that
\[
 p\in F(\tau),\quad \|p\|_\infty\le R,\quad |t-\tau|<\delta
 \quad\Longrightarrow\quad
 \operatorname{dist}_\infty(p,F(t))\le C |t-\tau|^{1/L}.
 \tag{14}
\]
The constants may depend on $\tau,R$ and the data. On compact subintervals away from the marks we already have a uniform Lipschitz estimate. At a mark consider the affine functions $a_j(t,p)=v_j(t)^\top p+w_j(t)$ of §3. Their linear coefficients have 1-norm at most one. The constant term is bounded above by $\rho(t,0)$, uniformly bounded by §2. If $w_j$ diverges to minus infinity it contributes no positive part on the bounded set for small $h$. Otherwise all coefficients have finite limits. Subtracting their limits in (9) changes each numerator by a constant multiple of the denominator. The grid argument therefore bounds every coefficient's error by $O(h^{1/L})$. At every $p\in F(\tau)$ each finite limiting affine value is nonpositive, so taking the maximum yields (14). At nearby distinct times $F(t)=D_t$.

The direction of (14) matters. Hausdorff continuity can fail. For $x+y=1$, $x,y\ge0$, cost $(t,0)$ and slack $|t|/2$, the allowed $x$ on the two sides are $[1/2,1]$ and $[0,1/2]$, and the stabilized value at zero is $\{1/2\}$. The bounded-point restriction in (14) is needed as well. With $P_t=Q_t=\mathbb R_+$, $c(t)=t$ and $s=1$ on $[0,1]$, $F(0)=\mathbb R_+$ and $F(t)=[0,1/t]$ for $t>0$.

**A second derivation of the guarantee.** The geometric right-hand sides are $1/d_g$-Hölder by their expansions and the derivative argument of §4. At an approachable anchor use (6). If $B$ is positive near the mark, it is the ratio $(G-\sigma)/G$ tending to zero. Its denominator is linear in cost, and its numerator is a sum of terms linear in cost, products of cost with geometry, and allowance. The same order subtraction gives $B=O(h^{1/L})$, also true if it vanishes. Thus (7) gives the uniform exponent for finite anchors directly, independently of the dual distance formula. The distance test also handles exponents exceeding the regularity of the geometric data, for example when a rough moving constraint stays inactive.

## 6. Sharpness with free anchors

Write $h=t_+$ and $\ell=(-t)_+$ on $[-1,1]$. Choose an integer $N\ge1$ and put $M=N+1$ in this section. All nonintegral powers used for the input functions will have exponents greater than $N$. We will also take the integral input powers greater than $N$. The corresponding two-sided data are $C^N$, semialgebraic and described by rational coefficients.

**Choosing the powers.** Given positive integers $i,j,k$, set $\beta=1/\operatorname{lcm}(i,j,k)$. Choose
\[
 \lambda\in\tfrac1i\mathbb Z,\qquad
 \mu\in\tfrac1j\mathbb Z,\qquad
 \nu\in\tfrac1k\mathbb Z,\qquad
 \mu+\nu-\lambda=\beta .
 \tag{15}
\]
Indeed, with $L'=1/\beta$, the integers $L'/i,L'/j,L'/k$ have greatest common divisor one. Bézout's identity gives the equation. Shift $\mu,\nu$ separately by integers into $[N+1,N+2)$ and adjust $\lambda$ by the sum of the shifts. Then $\lambda>N$. For the two-index version take $\beta=1/\operatorname{lcm}(i,j)$, choose $\mu\in[N+2,N+3)$ on its grid and $\lambda=\mu-\beta$ on its grid by the same argument, with no $\nu$. For a positive rational exponent $a/b$ in lowest terms the right-hand branch $y=t^{a/b}$ satisfies $y^b=t^a$. The index bounds apply to the data even if the output exponent has a much larger denominator.

### 6.1 Two costs and one geometric coordinate

Use the full simplex
\[
 u+x+z+y=1,\qquad (u,x,z,y)\ge0.
\]
Set $m=h^\nu/8$. Use the unit ball of the norm $\max(2|u|,|x|,|z|,4|y|)$ centred at $(0,3/4-m,0,1/4+m)$. The centre is feasible, and on the simplex the ball gives exactly
\[
 u\le1/2,\qquad m\le y\le1/2+m.
\]
Take $s=1$ and the cost in the displayed coordinate order
\[
 c(t)=\left(0,\ 2-\tfrac12\ell^{M+1},\
      2+\tfrac12\ell^M-\tfrac12 h^\lambda,\
      2+\tfrac12\ell^M+\tfrac12 h^\mu\right).
 \tag{16}
\]
The basis consisting of $u$ alone is nondegenerate and strictly optimal for the full LP at all times, since each other cost is at least $3/2$. Thus $V=0$. At zero the restricted optimum is the two-dimensional face $u=1/2$ of the cut.

Put $e=1/2-u\ge0$ and $p=(1/2,1/2,0,0)$. For $t<0$ the budget is
\[
 2e+\tfrac12\ell^M(z+y)\le\tfrac12\ell^{M+1}x .
 \tag{17}
\]
The point $p$ is the unique restricted minimizer and $\sigma=\ell^{M+1}/4$. Every admissible path approaching zero from the left has $e\to0$ and $z+y\le\ell x\to0$. Thus continuity forces $p$ at zero although the value there is free.

For $t>0$ the restricted minimizer is $(1/2,0,1/2-m,m)$, giving
\[
 \sigma=\tfrac12 h^\lambda(1/2-m-h^\beta/8)
            \ \ge\ h^\lambda/8.
\]
The budget is precisely $2e+\tfrac12 h^\mu y\le\tfrac12 h^\lambda z$. Therefore
\[
 z\ge4h^{-\lambda}e+h^{\mu-\lambda}y,\qquad
 \tfrac12-x=z+y-e\ge(4h^{-\lambda}-1)e+
                         (1+h^{\mu-\lambda})y\ge m+h^\beta/8 .
 \tag{18}
\]
Equality throughout is realized by
\[
 (u,x,z,y)=(1/2,\ 1/2-m-h^\beta/8,\ h^\beta/8,\ m).
 \tag{19}
\]
All coordinates are nonnegative, the sum and ball conditions hold and the cost equals one. Thus the exact distance from $p$ is $m+h^\beta/8$ on the positive side. The positive coefficient of $e$ and the lower bound on $y$ force (19) at this distance. The path using $p$ for $t\le0$ and (19) for $t>0$ is $\beta$-Hölder on the whole interval. By (18) no selection has a larger exponent in $(0,1]$. In the local test, $G=h^\lambda/4$ and $B=2m+h^\beta/4$, twice the distance, providing a second calculation.

Take a triple attaining $L_g$ to obtain its exponent. For example, $i=5,j=4,k=3$ and $(\lambda,\mu,\nu)=(27/5,11/4,8/3)$ give $\beta=1/60$ with $C^1$ data of scalar value degree at most five. The small difference is between the order of the forced cost $h^\mu m$ and the order of the cost saved per unit of $z$.

### 6.2 Allowance and cost, or two costs with fixed geometry

Use the simplex $u+x+z=1$ in the nonnegative orthant and the unit ball of $\max(2|u|,|x|,|z|)$ about $(0,1,0)$. It imposes $u\le1/2$. Write $p=(1/2,1/2,0)$, use the two-index powers, and put
\[
 c_u=0,\qquad c_z=2+\tfrac12\ell^M-\tfrac12 h^\lambda .
\]
In both variants $V=0$ with the same strictly optimal full basis. The negative side satisfies (17) with $y$ omitted, so it forces $p$. The binding face at zero is now a segment. On the positive side $W=1-h^\lambda/4$.

**Allowance variant.** Set $c_x=2-\ell^{M+1}/2$ and $s=1-h^\mu/8$. The remaining allowance for $t>0$ is $h^\lambda/4-h^\mu/8>0$, and the budget requires
\[
 z\ge4h^{-\lambda}e+h^\beta/4 .
 \tag{20}
\]
Use $u=1/2$, $z=h^\beta/4$ and $x=1/2-z$. This is feasible with equality and the distance from $p$ is exactly $h^\beta/4$. The test (5) gives $G=h^\lambda/4$ and $B=h^\beta/2$. Take $i\le d_c,j\le d_s$ attaining $L_s$. Together with §6.1 this proves sharpness in Theorem 3, with the same strict positivity of $\sigma$ away from zero on both sides. $\square$

**Fixed allowance variant.** Take $s=1$ and $c_x=2-\ell^{M+1}/2+h^\mu/2$. For $t>0$, $\sigma=h^\lambda/4$ and
\[
 z\ge\frac{h^\mu/2+(4+h^\mu)e}{h^\lambda+h^\mu}.
 \tag{21}
\]
At $e=0$ equality gives the exact distance $h^\beta/(2(1+h^\beta))$, achieved with $x=1/2-z$. This time $G=(h^\lambda+h^\mu)/4$ and again $B$ is twice the distance. In both variants use $p$ for $t\le0$. The selected $z$ is a Lipschitz function of $h^\beta$, and its lower bound excludes any higher exponent up to one. For $d_c\ge2$ the consecutive indices $d_c,d_c-1$ give $1/(d_c(d_c-1))$ with all geometry and allowance fixed. For example $(\lambda,\mu)=(5/2,3)$ gives a square-root obstruction with $C^1$ inputs, no prescribed value and only one binding time.

### 6.3 Total degree

Suppose each scalar graph piece admits a nonzero polynomial relation of total degree at most \(D\) in the original time and value variables. Then $L\le D^3$, giving exponent at least $D^{-3}$. The order cannot be improved uniformly even for $C^1$ data. Take an odd integer $d\ge3$ and the pairwise coprime indices $d,d-1,d-2$ in §6.1. With $N=1$ we have $2\le\mu,\nu<3$ and $\lambda<6$. Each one-sided scalar graph can be specified with total degree at most $6d$, including shifts and the sign choices for the branch. The negative-side inputs have degree at most three. For large $D$ take the largest odd $d\le D/6$. The best exponent in this example is $1/(d(d-1)(d-2))=O(D^{-3})$. This order refers to a bound per scalar graph piece in the original time and value variables, with no auxiliary variables. It does not concern polynomial functions of time, for which Theorem 1 applies.

### 6.4 A smooth boundary case outside the semialgebraic class

In the fixed allowance variant keep the geometry and define on $0<v\le1$
\[
 E(v)=\exp(-1/v),\qquad \omega(v)=1/\log(\mathrm e/v),
 \qquad E(0)=\omega(0)=0 .
\]
Replace the costs by
\[
 c_u=0,\quad
 c_x=2-\tfrac12\ell E(\ell)+\tfrac12 E(h)\omega(h),
 \qquad c_z=2+\tfrac12 E(\ell)-\tfrac12 E(h).
\]
They are smooth. Every derivative of $\omega$ on the punctured side is bounded by a fixed negative power of $v$ for its order, and multiplication by $E$ gives a flat extension. On the left the budget gives $4e+E(\ell)z\le\ell E(\ell)x$, again forcing $p$ at zero. On the right it gives
\[
 z\ge\frac{\omega(h)}{2(1+\omega(h))}
       +\frac{4+E(h)\omega(h)}{E(h)(1+\omega(h))}e .
 \tag{22}
\]
The full optimum is unchanged. The remaining allowance is $\ell E(\ell)/4$ on the left and $E(h)/4$ on the right. Taking $p$ on the left and equality in (22) with $e=0$ on the right gives a continuous selection and the exact right-side distance from $p$. For every $\alpha>0$, $\omega(h)/h^\alpha\to\infty$. Thus no positive Hölder exponent is possible, even though there is just one binding time, the restricted basis is fixed on each open side, and stabilization succeeds in one round. This failure concerns rates after successful selection. The smooth constructions in [S] §§5–6 concern failure of selection itself.

## 7. Checks and relation to earlier results

**Dual certificates for the three algebraic examples.** At $t>0$ write $a=h^\lambda$, $b'=h^\mu$. Use $U=a+b'$ for the fixed allowance variant of §6.2 and $U=a$ in the other two examples. Combine the budget row, the negative sum row and the upper bound on $u$, respectively, with weights
\[
 \frac2U,\qquad \frac{4-a}{U},\qquad \frac{4-a}{U}.
\]
The bound on $u$ is written as $u\le1/2$. In §6.1 also use $-y\le-m$ with weight $1+b'/a$. These nonnegative weights give the unit normal of the $x$ coordinate. The resulting right-hand side is $1/2$ minus the following quantity.

| Instance | Subtracted quantity |
| --- | --- |
| Two costs and geometry | $(1+b'/a)m$ |
| Moving allowance | $b'/(4a)$ |
| Two costs, fixed geometry and allowance | $b'/(2(a+b'))$ |

Thus (8) gives the same lower bounds on the distance from $p$ as the primal calculation, with equality by the displayed selections. The coefficient on the budget row can diverge even though the resulting normal has norm one.

**Rational checks.** These checks use exact arithmetic on finite inputs. The proofs of the order bounds and of two-time regularity are analytic.

- For the 512 triples $(d_c,d_g,d_s)\in\{1,\ldots,8\}^3$ we enumerated both maxima in (4). There were 365 cases of $L_g>L_s$, 97 of $L_s>L_g$ and 50 ties. For maximizing indices of each type we enumerated residues for the powers in (15) and its two-index version with $N=1$. In both constructions the desired difference was attained on the required grids.
- For each common degree bound from 1 to 8 we took maximizing indices for each type, breaking ties by lexicographically largest tuple. For $d_c=d_g=d_s$ the $L$ values were $1,2,6,12,60,60,210,280$. For the powers use the first working residues of $\mu,\nu$ in increasing lexicographic order in the intervals specified after (15), or of $\mu$ alone for two indices. In **each** of the three examples use the actual index lcm $L'$ for that example and the seven times $-1,-1/3,0$ and $t=v^{L'}$ for $v\in\{1,1/2,2/3,3/5\}$. All the powers at those times are rational.
- In the resulting 168 systems we used the original sum equation, nonnegativity, both signs of all ball inequalities, and finally the budget. We enumerated vertices by completing the sum equation to independent square systems with active rows, keeping feasible solutions and removing duplicates per system. Counts for the full, restricted and budget sets were 560, 872 and 536 vertices respectively. We checked the full optimum, both sides of the remaining allowance calculation, feasibility of the proposed nearest point and the lower bounds. At positive times the unique maximizer of $x$ in the budget set was the stated point. Each of the 96 dual certificates above also gave the required normal and bound. At zero we checked the binding face. On the left $p$ itself works. The maximum of $x$ there can be strictly greater than its value at the nearest point. At $t=-1/3$ with $N=1$ the maximum is $54/107>1/2$. We checked the forcing inequalities from (17) on all negative-time budget vertices.

**Scope and comparisons.**

- Sections 1–4 of [S] give the general continuous selection test and a truncation for unbounded fibres. The present interval problem stabilizes after the first test because the exceptional set is finite. Estimate (14) and the tests for faster choices address the rate at and across those marks.
- Section 3 of [P] gives frozen-cut reachability and the leading coefficient comparison for polynomial costs. Sections 2–4 of [K] give polygonal paths and bend bounds for affine inputs. Formula (7) keeps the entire polynomial branch and changes its displacement by a scalar factor. This accounts for the degree bound even when the objective has high degree. We do not claim the one-bend improvement of [K] for general polynomials, or rational values on an unchanged grid as considered in [I].
- The fixed-matrix estimate controls changes of geometry at a common cost. In (8)–(9) it is the **budget normal** that moves. The determinant of the corresponding system can vanish at a mark even with a strictly optimal fixed basis of the full LP.
- The criterion in [R] treats prescribed recovery at a positive last-coefficient gap, allowing discontinuous slack and a general modulus. The two-variable example there forces an exponent for a particular prescription. Our exact finite test uses semialgebraic data and allows both sides to constrain the same free value. The examples in §6 exclude higher exponents for every selection. No discontinuous-allowance extension of Theorem 2 is asserted.

### Companion editions compared

- [S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md). SHA-256 2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84

- [P] [*Continuous LP corrections in polyhedral balls*](03-continuous-lp-corrections-in-polyhedral-balls.md). SHA-256 833c3f6f97bdb8db53e0eb81ba551a73ae27dd41d472301e9dfde11ae4c184dd

- [K] [*From one-sided limits to piecewise affine LP corrections*](03-one-sided-limits-and-piecewise-affine-lp-corrections.md). SHA-256 408ff7c644eeebf27f4c84f2f449a39a1e05809ab82feb8ac50041670038ee66

- [I] [*Irrational knot values for LP corrections with continuous rational data*](03-irrational-knot-values-with-continuous-rational-data.md). SHA-256 f0ff1ad12a360cb5340e00a90afa287cb3875936e88e39d8f100b384b93661c2

- [R] [*Budget recovery with a prescribed modulus of continuity*](03-budget-recovery-with-a-prescribed-modulus-of-continuity.md). SHA-256 2da2f4ac311e6b72b40a720cca9e256ab33e89866a694595e477bb2cd8573d8f
