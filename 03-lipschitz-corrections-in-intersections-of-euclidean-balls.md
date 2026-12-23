# Lipschitz corrections in intersections of Euclidean balls

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

With a budget measured from the original LP value, **any finite number of Euclidean balls preserves the implication from continuous to Lipschitz selection** for continuous piecewise polynomial data on an interval. Projecting each centre separately can give points that all miss another ball. The minimizer of the largest squared-distance excess supplies a replacement. Linearizing every ball at the proposed anchor gives a polyhedral distance test with sharp factor two.

The value of the problem after imposing the balls can have a square-root term. We give a separate classification for a ceiling measured from that value. In this second problem a square root can be unavoidable for every selection, already for two balls with affine radii. The same two balls admit an affine correction under a polynomial allowance measured from the LP value. We also treat values prescribed on arbitrary closed sets, including sets with infinitely many gaps. For the LP budget, if all the balls and the budget can be met simultaneously at each time, any obstruction to continuity in kernel dimension $k\ge2$ can already be witnessed by at most $k-1$ balls. This count is sharp.

## 1. Two choices of budget

Let $T$ be a compact real interval of positive length. Fix finite real matrices $A,H$ with $n\ge1$ columns and arbitrary ranks. The rows of $H$ may be absent. Let $m\ge1$ be finite. The vector and scalar data $b,f,c,s,z_i,R_i$ are continuous and polynomial on the pieces of a finite subdivision of $T$, with $s,R_i\ge0$. All balls use the same Euclidean norm. The centres need not be feasible. Put
\[
\begin{aligned}
 P_t&=\{x\in\mathbb R^n:x\ge0,\ Ax=b(t)\},&
 Q_t&=P_t\cap\{Hx\le f(t)\},\\
 q_i(t,x)&=\|x-z_i(t)\|^2-R_i(t)^2,&
 G_t&=\{x\in Q_t:q_i(t,x)\le0\quad(1\le i\le m)\}.
\end{aligned}                                                     \tag{1}
\]
Use the three minima
\[
 V(t)=\min_{P_t}c(t)^\top x,\qquad
 U(t)=\min_{Q_t}c(t)^\top x,\qquad
 W(t)=\min_{G_t}c(t)^\top x.                                      \tag{2}
\]
Assume $G_t\ne\varnothing$ and $V(t)$ finite at every time. The linear problems can have unbounded feasible and optimal sets. Attainment is justified below. We have $V\le U\le W$. With no optional rows $U=V$. In particular $W$ includes the curved cuts and generally requires more than a linear program.

For a ceiling $\beta$ write
\[
 D_t=\{x\in G_t:c(t)^\top x\le\beta(t)\}.
\]
We distinguish two problems.

- **LP budget.** Take $\beta=V+s$. Pointwise feasibility is exactly $W-V\le s$ at every time. Assume it throughout this problem. The allowance remaining after all cuts is $V+s-W$.
- **Budget relative to the constrained minimum.** Take $\beta=W+s$. Pointwise feasibility follows from the assumptions on (1)–(2). Here $s=0$ requests an optimizer on $G_t$. Although the input $s$ is piecewise polynomial, $W+s-V$ need not be.

A correction selects $x(t)\in D_t$. For $0<\alpha\le1$ we require one finite constant for $\|x(t)-x(u)\|\le L|t-u|^\alpha$ over all pairs. The exponent one is Lipschitz regularity. A free choice has no assigned values. It asks for the existence of at least one path of the stated regularity. We allow further finite subdivision and impose no bound on the number of joins.

For an actual time $\tau$ use all incident sides and define
\[
\begin{aligned}
 K_0(\tau)&=\{p\in D_\tau:\operatorname{dist}(p,D_t)\to0\},\\
 K_\alpha(\tau)&=\{p\in D_\tau:\operatorname{dist}(p,D_t)
                                =O(|t-\tau|^\alpha)\}.
\end{aligned}                                                     \tag{3}
\]
The subscript zero denotes continuity. A shared anchor at an interior time must be the same vector for the left and right tests.

**Theorem 1 (LP budget).** For every finite $n$ and $m$ we have $K_0=K_1$ everywhere. The following are equivalent.

1. There is a continuous correction.
2. At the finitely many marks constructed below $K_0$ is nonempty.
3. There is a continuous piecewise rational correction.
4. There is a Lipschitz correction.

Any finite list of values in $K_0$ at distinct times can be imposed in item 3 under item 2. Rational refers to functions of time with real coefficients and removable endpoint singularities. There is no requirement that a prescribed value have rational coordinates.

**Theorem 2 (constrained minimum).** With $\beta=W+s$, continuous selection is equivalent to nonemptiness of all the marked $K_0$ and implies a $1/2$-Hölder selection. If there is a continuous selection, the largest attainable exponent in $(0,1]$ is exactly one or $1/2$. It is one exactly when every marked $K_1$ is nonempty. Section 4 gives finite tests. If the exponent is $1/2$, at least one obstructing side has a singleton limiting fibre. A two-ball example in §8 attains this loss.

**Theorem 3 (closed prescriptions, both budgets).** For any $0<\alpha\le1$, an $\alpha$-Hölder prescription on a closed subset extends with that exponent precisely when all marked $K_\alpha$ are nonempty and the prescribed values belong to $K_\alpha$ at their times. The constant may increase. The same assertion for continuity uses $K_0$. In these two problems, whenever a free Lipschitz selection exists, every Lipschitz prescription on a closed subset with values in \(K_0\) extends to a Lipschitz selection.

The last assertion has content for the second budget. For more general allowances a single prescribed endpoint can reduce the attainable exponent even though a free constant selection exists.

## 2. One simultaneous repair and a sharp linearization bound

Use a common box $\|x\|_\infty\le M$ strictly containing all balls, chosen also to contain the bounded optimizer branches of $Q_t$ from §3. Put
\[
 C_t=Q_t\cap\{c(t)^\top x\le\beta(t),\ \|x\|_\infty\le M\}.
\]
Thus $D_t$ is the cut of the polytope $C_t$ by the balls. To treat $G_t$ alone omit the budget row. The box leaves all the ball intersections unchanged.

Suppress time for a moment. Define
\[
\begin{aligned}
 \ell_i(x)&=-2z_i^\top x+\|z_i\|^2-R_i^2,\\
 F(x)&=\max_i q_i(x)=\|x\|^2+\max_i\ell_i(x),\\
 w&=\arg\min_{x\in C} F(x),\qquad \Delta=-F(w).
\end{aligned}                                                     \tag{4}
\]
This squared-distance margin $\Delta$ differs from the objective slack $\beta-W$. The common quadratic term gives, for $0\le\lambda\le1$,
\[
 F((1-\lambda)x+\lambda y)
 \le (1-\lambda)F(x)+\lambda F(y)-\lambda(1-\lambda)\|x-y\|^2.
\]
Consequently $w$ is unique. Applying this inequality from $w$ towards $y$ and letting the positive step tend to zero gives
\[
 F(y)-F(w)\ge\|y-w\|^2\quad(y\in C).                               \tag{5}
\]
In particular the ball intersection in $C$ is nonempty exactly when $\Delta\ge0$. In that case $w\in D$ and $\Delta=0$ forces $D=\{w\}$.

If $y\in C$ has excess $E=F(y)>0$, move towards $w$ with weight $E/(E+\Delta)$. Convexity restores all ball inequalities and (5) bounds the displacement by
\[
 \frac{E}{E+\Delta}\|y-w\|
 \ \le\ \frac{E}{\sqrt{E+\Delta}}\ \le\ \sqrt E .                   \tag{6}
\]
For $E\le0$ keep $y$. This construction uses a pointwise feasible intersection. For a direct check of the last bound when $E>0$, one may instead move towards any $x\in D$ with weight $\min(1,E/\|x-y\|^2)$. The common negative quadratic term in the segment inequality proves feasibility and the displacement is at most $\sqrt E$.

**Linearize at the point being tested.** For any $p\in\mathbb R^n$ put
\[
 L_t(p)=\{x\in C_t:q_i(t,p)+2(p-z_i(t))^\top(x-p)\le0
                       \quad(1\le i\le m)\}.
\]
For Euclidean distances we have
\[
 \boxed{\quad\operatorname{dist}(p,L_t(p))
 \ \le\ \operatorname{dist}(p,D_t)
 \ \le\ 2\operatorname{dist}(p,L_t(p)).\quad}                       \tag{7}
\]
Indeed $D_t\subseteq L_t(p)$. At every $y\in L_t(p)$ each exact excess is at most $\|y-p\|^2$, by the exact Taylor remainder. Apply (6) to a nearest such $y$ and add distances. No angle between normals or uniform interior radius occurs. Section 8.2 attains equality with two positive constant radii and a fixed anchor in the initial fibre.

For a linear program use the maximum-norm distance $\delta(t,p)$ to $L_t(p)$, by minimizing $\rho\ge0$ subject to the rows of $L_t(p)$ and $-\rho\mathbf1\le x-p\le \rho\mathbf1$. Then
\[
 \delta(t,p)\le\operatorname{dist}(p,D_t)\le2\sqrt n\,\delta(t,p).
                                                                    \tag{8}
\]
This is a rate test. Feasibility of the outer linearization alone does not certify feasibility of the ball intersection.

## 3. Finite branches and the two time scales

### 3.1. The linear minima and the geometric cut

Here are details of the branch arguments, including rank loss. To put $Q_t$ in standard form, add nonnegative slacks for $H$. For either linear problem the cost is bounded below on its nonempty feasible set. Among the positive coordinates of a feasible vector, suppose the corresponding columns are dependent. Take a nonzero kernel direction on that support and choose the sign of nonpositive cost. If the direction has no negative coordinate, a ray is feasible and boundedness below forces the directional cost to be zero. Reverse the sign in that case. Moving up to the first zero now reduces the support without increasing cost. Iteration gives independent positive support, including the possibility of empty support.

On any such support a fixed left inverse recovers the nonzero coordinates from the right-hand side. Include the zero candidate for empty support. Check all equations as well as nonnegativity. The finite list dominates each feasible point in the sense that some feasible entry costs no more. This proves attainment and gives uniformly bounded optimizer choices. Subdivide at the finitely many roots of the nonzero polynomial feasibility tests and cost differences. On each open cell a fixed candidate is optimal for each LP. Both values are polynomial there. Independence is used to list candidates. We impose no rank, uniqueness, strict complementarity or common optimal basis hypothesis on the data.

Write $t=\tau\pm h$, $h\downarrow0$, at an end. A bounded polynomial feasible branch $u(h)$ has a feasible limit $k$ in the lifted standard form. For any feasible lifted point $p$ at $\tau$, set
\[
 \lambda(h)=\min\big(\{1\}\cup\{u_j(h)/k_j:k_j>0\}\big),\qquad
 y(h)=u(h)+\lambda(h)(p-k).                                             \tag{9}
\]
The point $y(h)$ is feasible at $t$ since $u(h)\ge\lambda(h)k$ and $p-k$ is in the fixed kernel. It equals $p+O(h)$ since $\lambda=1-O(h)$. Applying this comparison to an optimal branch proves that its limiting cost is the minimum at $\tau$. Thus $V,U$ are continuous. Choose $M$ in §2 with strict room for all the selected linear optimizers and all the balls, including the values at the marks.

For $p\in G_\tau$, transfer by (9) in $Q$ and discard the slacks. The point remains in the box for small $h$ and its maximum squared excess is at most $O(h)$. Formula (6) without the budget row gives a point of $G_t$ within $O(\sqrt h)$ of $p$. This proves inner approximation for each $p$. It is uniform for convergence by a finite net in the compact $G_\tau$. The reverse inclusion in shrinking neighbourhoods follows by compactness and the closed graph. Consequently $G$ is Hausdorff continuous and $W$ is continuous. We did not assume continuity of a chosen minimizer on $G_t$.

### 3.2. The constrained value has at most one square root on each piece

Split the boxed $Q_t$ into closed polyhedra on which a particular $\ell_i(t,x)$ is largest, ties allowed. The extra rows are linear in $x$ with polynomial coefficients. On region $i$ the simultaneous cut is exactly the cut by ball $i$.

At a fixed time on a nonempty cut region choose a cost minimizer nearest $z_i$ among its minimizers. Take independent rows $N$ spanning the active linear rows there, including the equality rows, with corresponding right-hand side $d$. Use the flat $Nx=d$, which can be the whole space. Write $a$ for the projection of $z_i$ onto the flat and $g$ for the projection of $c$ onto $\ker N$. Then
\[
 a=z_i-N^\top(NN^\top)^{-1}(Nz_i-d),\qquad
 g=c-N^\top(NN^\top)^{-1}Nc,\qquad \kappa=R_i^2-\|a-z_i\|^2.              \tag{10}
\]
For the empty row set the correction terms vanish. Here $\kappa\ge0$. The point minimizes cost on the full disk of radius $\sqrt\kappa$ about $a$ in the flat. A better disk point would give an improving short segment respecting all inactive inequalities. If $g=0$, the same segment argument towards $a$ uses the nearest-point tie break. Thus the candidate and value are
\[
 \begin{cases}
 a-\sqrt\kappa\,g/\|g\|,\quad c^\top a-\sqrt{\kappa\|g\|^2},&g\ne0,\\
 a,\quad c^\top a,&g=0 .
 \end{cases}                                                       \tag{11}
\]
Conversely retain only independent systems with a real disk and a candidate satisfying the full region constraints. Taking the lowest cost over all retained entries gives $W$.

These lists require just finite sign refinements. The projections and $\kappa$ are rational in time on nonsingular pieces. To test feasibility or compare the values, separate signs before squaring away a root, repeating for a second root when comparing two values. Identical equalities are retained. Thus only finitely many roots of nonzero polynomials are needed as additional marks. On a valid piece $a$ is bounded by the ball, $g$ by the cost norm, and $0\le\kappa\le R_i^2$. Their rational singularities at an end are removable. A nonnegative nonzero rational radicand there is $h^j$ times a positive analytic unit for an integer $j\ge0$. The zero radicand is harmless. In particular $W$ is analytic in $\sqrt h$ up to each end on its side. This step uses the common Euclidean quadratic term to reduce an intersection to finitely many single-disk problems.

### 3.3. The budget polytopes and the simultaneous minimizer

Use $r=1$ for $\beta=V+s$ and $r=2$ for $\beta=W+s$, and put $u=h^{1/r}$. In the second problem one can also use $r=1$ on any side with an analytic extension of $W$ in $h$. The polytopes $C_t$ have finite vertex lists from square independent systems of active rows. Lower-dimensional polytopes cause no exception. At a vertex the active normals span the ambient space, since otherwise both signs of a sufficiently short kernel step would be feasible. Every bounded polyhedron is the convex hull of its vertices, as also follows by stepping both ways to new active rows until the rank is full and expressing the starting point by interpolation.

For $w$ split $C_t$ by the same maximum regions as in §3.2. In each nonempty region minimize the squared distance to $z_i$. The nearest point is the projection onto the flat of its active linear rows by the two signs of a short kernel step. Use (10) with the active rows of this region, retain feasible entries and take the smallest $F$. Formula (5) ensures agreement in a tie for the minimum.

On a further finite subdivision the feasible vertex lists, a formula for $w$, and the alternative $\Delta>0$ or $\Delta\equiv0$ are fixed on every open cell. We also separate the zeros of $\beta-U$ from its positive pieces. All tests here use rational operations on polynomial data and the scalar (11). Near an end the quotients are meromorphic in $u$ with at most finite-order poles. They have constant sign after shrinking the side, or vanish identically. Bounded branches have removable singularities. In particular the vertices, $w$ and $\Delta$ are analytic in $u$ up to the ends and analytic in time in the open cell. For the LP budget they are rational functions of time. Include all original data marks and the ends of $T$. This is the finite list of marks in the theorems.

At a mark we always use the actual data for $D_\tau$. The formulas continued from either side need not describe the entire actual fibre.

## 4. Limits, rate tests and finite prescriptions

### 4.1. The shared values at a mark

On an incident side use the subscript $h$ at positive times and the subscript $0$ for **side limits**. Let $C_0$ be the convex hull of the limiting vertices of $C_h$. Keeping the convex weights gives Hausdorff distance $O(u)$ between $C_h$ and $C_0$. By passing to limits in the minimum comparison, $w_0$ minimizes the limiting $F_0$ on $C_0$, and $\Delta_0\ge0$. Put
\[
 D_0=C_0\cap\{x:F_0(x)\le0\}.
\]
All limits of points of $D_h$ belong to $D_0\subset D_\tau$ by continuity. Conversely take $p\in D_0$. If $p=w_0$, use $w_h$. Otherwise $\Delta_0\ge\|p-w_0\|^2>0$ by (5). Transfer $p$ by convex weights to $C_h$ at cost $O(u)$. Its excess is at most $O(u)$ and (6) repairs it at cost $O(u)$ since $\Delta_h$ stays bounded away from zero. In fact the Hausdorff limit is $D_0$. For $\Delta_0>0$ the same estimates are uniform in both directions, and for $\Delta_0=0$ use (5) and $w_h\to w_0$.

We obtain
\[
 K_0(\tau)=D_\tau\cap\bigcap_{\text{incident sides}}C_0,\qquad
 K_{1/r}(\tau)=K_0(\tau).                                         \tag{12}
\]
Use the common $r$ from §3.3 in (12). In particular, the polyhedral limits alone give the extra tests on an actual feasible anchor. They are independent of the list of balls for the LP budget once the common box has been fixed. At any interior point of an open cell all vertices extend through the point, so $K_1(t)=D_t$. At a mark with $\beta(\tau)>U(\tau)$ one also has $K_0(\tau)=D_\tau$. Indeed transfer any $p\in D_\tau$ by (9), then remove a possible $o(1)$ budget excess by a vanishing mixture with a bounded $Q_t$ optimizer. This gives membership in every $C_0$.

The ordinary switch in [D] §3 remains possible with two balls. For $|t|\le1/4$ take $x=(v,1-v)\ge0$, cost $(t,0)$ and $s=t^2$. The balls with centres $(1/2,1/2),(1/3,2/3)$ and radii one contain the segment. Here $V=W=\min(t,0)$. The left condition is $v\ge1-|t|$ and the right one is $v\le t$, with the whole segment allowed at zero. Both choices of budget have pointwise feasible fibres and incompatible limiting values.

### 4.2. Testing the next order

Fix $p\in D_\tau$. In (8) use a distance variable $\rho$, with $0\le\rho\le2M$ so that the LP is bounded without changing its value. Its rows are polynomial in $h,p$ apart from $\beta$ in the right-hand side. Enumeration of vertex systems on the side gives an eventual minimizer for each fixed $p$, using (11) for the second budget. Thus $\delta(t,p)$ is either zero identically near the end or has an integral order in $u$. By (8), continuity at $p$ requires the constant term of $\delta$ to vanish on every side, and is equivalent to that condition. For exponent $\alpha>0$ the required order is at least $\lceil r\alpha\rceil$. In particular, for the constrained minimum,
\[
 K_\alpha=K_0\quad(0<\alpha\le1/2),\qquad
 K_\alpha=K_1\quad(1/2<\alpha\le1).                                \tag{13}
\]
In the second range test the constant and the linear coefficients in $\sqrt h$. There is no exponent strictly between $1/2$ and one at which a further loss can occur.

These are finite conditions even with the anchor left as a variable. Enumerate the square systems for $(x,\rho)$. For each fixed side it suffices that **some** eventually feasible vertex have the required order. A minimizing vertex gives necessity. Split on the order $d$ in $h$ of its determinant, discarding identically singular systems. There are finitely many possible orders since the matrix entries are polynomial in $h,p$. Eventual feasibility is tested by signs, using (11), separating signs before squaring and checking the first nonzero coefficient in $h$ of each resulting polynomial, with a separate zero case. The numerator of $\rho$ in Cramer's rule must vanish to order at least $rd+\lceil r\alpha\rceil$ in $u$, or at least $rd+1$ for continuity. The needed finite Taylor coefficients use only the known scalar ceiling on that side and polynomials in $p$. Thus each test uses a finite Boolean combination of real polynomial conditions on the same $p$, in addition to actual feasibility. No assertion about rational solutions or the cost of deciding those conditions is needed.

### 4.3. Building the paths

Given a passing anchor, take the vertex from §4.2 and its $x$ component $y$. The linearization implies $F_h(y)\le\|y-p\|^2$. Repair by (6). Refining locally for the sign of $F_h(y)$ and for which affine term is largest leaves a single formula on a sufficiently short side. The repaired arc is analytic in $u$ up to the end, since any bounded quotient has a removable pole. It is rational in time in the LP budget problem. It has the prescribed limit and the tested rate by (7)–(8) and the construction. For continuity alone the rate is at least $h^{1/r}$.

An analytic arc in $h^{1/r}$ satisfying $x(h)-p=O(h^\alpha)$ has derivative $O(h^{\alpha-1})$ in $h$ by its series. Integration and $|k^\alpha-h^\alpha|\le|k-h|^\alpha$ give the two-time estimate. To join $w_h$, use its weight $h/\epsilon$ on a short side $0\le h\le\epsilon$, starting from the repaired arc. This mixture preserves the rate, analyticity in $u$ and feasibility by convexity at each time. Opposite end intervals can be disjoint. Between them use $w$ on the compact middle, where it is analytic. Add any finite prescribed times as marks before this construction. Joining across finitely many ends keeps a global Hölder bound.

Necessity follows from (3) by restriction. This proves Theorem 1, the exponent and existence tests of Theorem 2, and the finite-prescription assertions. A rational formula with a removable singularity at an end has bounded derivative there after cancellation. An arbitrary closed prescription requires estimates uniform over its gaps.

## 5. A polyhedral lift for two-time estimates

Taking maxima could cause a different ball to control the excess at two nearby times. To keep the estimate uniform over the selected point, lift the maximum of the affine parts. Use a fixed $Y$ strictly larger than every $\ell_i$ on the common box over $T$. For $C$ as above, possibly with extra linear cuts, write
\[
 \mathcal E=\{(x,y):x\in C,\ \ell_i(x)\le y\le Y\ \text{for all }i\},
 \qquad J(x,y)=\|x\|^2+y .
\]
The minimizer of $J$ is $\Omega=(w,\nu)$ where $\nu=\max_i\ell_i(w)$. For $X=(x,y)\in\mathcal E$,
\[
 J(X)=-\Delta+\|x-w\|^2+L(X),\qquad
 L(X)=2w^\top(x-w)+y-\nu\ge0 .                                   \tag{14}
\]
The sign of $L$ follows by differentiating at the start of the segment from $\Omega$ to $X$. In particular for each lifted vertex $V_j=(a_j,b_j)$ the scalar $g_j=L(V_j)$ is nonnegative. A point of $D$ has a lowest lift with $y=\max_i\ell_i(x)$ and $J(X)=F(x)\le0$. The first coordinates of all these lifts are in the original decision space.

### 5.1. A two-time estimate near a singleton

Use a positive parameter $v$ tending to zero. Assume the nonempty cut has a fixed finite list of lifted vertex branches on a short open side, the first coordinates $a_j$ and $w$ are Lipschitz in $v$ up to the end, and
\[
 r_v=\max_{x\in D_v}\|x-w_v\|=O(v).
\]
Suppose for $G=\Delta,g_j$ and $1/2\le v'/v\le2$ that
\[
 |G(v')-G(v)|\le C_* G(v)\frac{|v'-v|}{v}.                         \tag{15}
\]
Identical zeros are allowed. Then the field, with limiting singleton $\{w_0\}$ at zero, is Hausdorff Lipschitz in $v$.

To prove this put $d=|v'-v|$. For noncomparable parameters use $\max(v,v')\le2d$, the radius bound and Lipschitz continuity of $w$. For comparable parameters start at $x\in D_v$. If $d\ge r_v$, take $w_{v'}$. Otherwise $0\le d<r_v\le\sqrt{\Delta_v}$. Write the lowest lift $X$ as $\sum_j\lambda_j V_j(v)$ with convex weights and use the same weights at $v'$ for $X'=(x',y')$. Then $\|x'-x\|=O(d)$, $\|x'-w_{v'}\|=O(r_v)$ and
\[
 \sum_j\lambda_j g_j(v)\le\Delta_v.
\]
The change in the squared norm term in (14) is $O(r_v d)$. Apply (15) before summing the nonnegative linear terms. This gives
\[
 F_{v'}(x')\le J(X')\le C\big(r_v d+\Delta_v d/v\big).
\]
Using (15) in reverse yields $\Delta_{v'}\ge c_*\Delta_v$ for a fixed $c_*>0$. When repair is needed, the first expression in (6) bounds its cost by
\[
 C'\big(r_v^2/\Delta_v+r_v/v\big)d=O(d).
\]
All constants are independent of $x$. Interchange the two times for the other directed distance. This proves the estimate. The lifted last coordinates need no separate Lipschitz estimate.

### 5.2. Tubes around compatible anchors

At a prescribed end value $p\in K_\alpha(\tau)$ set $v=h^\alpha$ and add the rows
\[
 \|x-p\|_\infty\le L v                                              \tag{16}
\]
to $C_h$ before the ball cut. Recompute $w,\Delta$ and the lifted vertices for these rows. For sufficiently large finite $L$, the tube meets $D_h$ for all small $h>0$ by (3) and includes all the nearby assigned values of an $\alpha$-Hölder prescription. Its cut has diameter at most $2\sqrt n\,Lv$.

We verify the other assumptions of §5.1, including for irrational $\alpha$. The new normals are fixed and the new right-hand sides are affine in $v$. On each independent row system the vertex coordinates and the projected candidates for $w$ have the form
\[
 A(h^{1/r})+v B(h^{1/r})
\]
with meromorphic coefficients at zero. This follows by solving the linear systems and using (10) in the maximum regions. The matrix inverses do not involve the new right-hand sides. The quantities in the sign tests, $\Delta$ and the $g_j$ use finite sums of powers of $v$ times such coefficients, after denominators in $h^{1/r}$ are absorbed. As functions of $v$ their convergent series have exponents in a finite union of translates of $(1/(r\alpha))\mathbb Z$, bounded below. Equal powers are combined. Either the function vanishes identically or it has a first power $v^\gamma$ with nonzero coefficient. Differentiating the finite collection of convergent Laurent series gives a derivative $O(v^{\gamma-1})$. In particular the signs stabilize on a short side. This gives the required fixed lists and (15) for the nonnegative functions, by comparison with their leading powers on comparable arguments.

All first coordinates of the lifted vertices and $w$ are within $O(v)$ of $p$ by (16). Applied after subtracting $p$, the derivative estimate gives Lipschitz continuity in $v$. Thus §5.1 applies to the entire tube cut. Between short end intervals the original field is Hausdorff Lipschitz in time on each compact middle piece. Indeed if $\Delta>0$, transfer by the analytic vertices of $C$ and repair the $O(|t-t'|)$ excess by (6) with a uniform positive margin. If $\Delta\equiv0$, use the singleton $w$.

### 5.3. Filling all the gaps

Add the finite marks to the given closed set of times, using compatible values at missing times. Adding finitely many points preserves a finite Hölder constant since each newly assigned point lies a positive distance from the former closed set when nonempty. On each cell use the end tubes and the original middle field. At the interior joins retain prescribed points or assign points of the tube cuts. This gives finitely many pieces, each with assigned ends, a closed prescription and a compact convex field Hausdorff Lipschitz in a monotone parameter. Use $v=h^\alpha$ at the ends and ordinary time on the middle.

On a gap $(a,b)$ follow increasing time from the assigned point at $a$ on grids uniform in that parameter, taking a nearest point of the next fibre. Interpolate in the parameter. The interpolants have the common Lipschitz constant of the field in that parameter and distance from the required fibres at most twice this constant times the mesh. Uniform boundedness and equicontinuity give a uniformly convergent subsequence with a feasible limit $l$. Similarly take $r_*$ from $b$ backwards. In original time these paths have a common $\alpha$-Hölder constant $C$ independent of the gap, by the power inequality in §4.3 and bounded length on the middle piece.

With $K$ a prescription constant, $\|l(t)-r_*(t)\|\le(K+2C)(b-a)^\alpha$. Blend with the weight $(t-a)/(b-a)$ on $r_*$ in original time. This preserves feasibility and both endpoint values. It has Hölder constant at most $K+3C$ on the gap since $d(b-a)^{\alpha-1}\le d^\alpha$ for $0\le d\le b-a$. For times in different gaps use the first and last assigned times between them, and sum the at most three estimates. This is uniform even for infinitely many gaps. The finite pieces then join.

For a merely continuous prescription, add the marks as before and interpolate in the ambient space across all gaps. The resulting map is continuous by uniform continuity on the assigned set. On each open cell project this map onto $D_t$. The projections are continuous there by Hausdorff continuity, compactness and uniqueness of Euclidean nearest points. At a mark with assigned value $p$ the distance of the interpolant to $D_t$ tends to zero by (3), so the chosen values join continuously. Necessity of the extension conditions follows by restriction. This proves the general extension tests of Theorem 3.

## 6. Where the constrained budget can lose Lipschitz regularity

**Proposition.** If $\beta=W+s$ and one side limit $D_0$ has two distinct points, the field on that short closed side, using its own limit, is Hausdorff Lipschitz in $h$. In particular every point of that side limit is accessible at linear rate.

Choose two feasible points at each small $h$ whose separation is bounded below by a positive constant, using §4.1. Their midpoint $m_h$ belongs to $D_h$ and satisfies $F_h(m_h)\le-\epsilon$ for some uniform $\epsilon>0$ by (4)–(5) or the segment inequality. The midpoint need not vary continuously. This strict simultaneous margin permits the following operation. If a transferred point obeys the linear constraints and violates the ball inequalities by at most $O(d)$, mixing by a weight $O(d)$ towards $m_h$ restores all the balls, keeping the linear constraints.

Consider the nonnegative gap
\[
 g(h)=W_h+s_h-U_h .
\]
If $g$ vanishes identically near the end, the ceiling equals $U_h$. The vertices of $C_h$ are then rational with removable singularities. Transfer by convex weights between times $h,k$ costs $O(|h-k|)$, and the midpoint operation proves the assertion.

Otherwise $g$ has a positive leading coefficient and order $\gamma\in\{0,1/2,1,3/2,\ldots\}$ by §3. Put $j=\lfloor\gamma\rfloor$ and $\lambda_h^*=g(h)/h^j$, bounded for small positive $h$. Take $N$ larger than its supremum there. Before applying the balls form
\[
 \mathcal P_h=\{(x,\lambda):x\in Q_h,\ \|x\|_\infty\le M,\
   c_h^\top x=U_h+h^j\lambda,\ 0\le\lambda\le N\}.                  \tag{17}
\]
It has a point with $\lambda=0$ from the bounded linear optimizer. Its data are polynomial on the side. Thus its bounded vertices have rational extensions, and transfer in both variables is Lipschitz after shortening. The midpoint $m_h$ lifts into (17) with $\lambda\le\lambda_h^*$. Intersecting (17) with the balls in the $x$ coordinates preserves Hausdorff Lipschitz continuity by the midpoint operation, since the lifted points remain bounded. No choice of a continuous optimizer has been used.

The minimum last coordinate on this intersection is exactly $(W_h-U_h)/h^j$. An optimizer on $G_h$ fits in (17) because $s_h\ge0$. This minimum is Lipschitz, by the Hausdorff estimate for the lifted intersection. Moreover $0\le s_h\le g(h)$ and $s_h$ is polynomial, so $s_h/h^j$ extends polynomially. It follows that $\lambda_h^*$ is Lipschitz up to the end. Its limit is **positive**. Otherwise its positive leading order $\gamma-j$ would be strictly between zero and one, contrary to the Lipschitz estimate.

Finally transfer the lift of any $x\in D_h$ in (17) to time $k$ at cost $O(|h-k|)$. It may exceed $\lambda_k^*$ by $O(|h-k|)$. Mix if necessary with a point of (17) at $k$ with last coordinate zero. Since $\lambda_k^*$ is bounded below, the mixing weight is $O(|h-k|)$. That point need not satisfy the balls. The resulting ball excess is still at most $O(|h-k|)$ by boundedness and regularity of the data. Mix with the lifted $m_k$ to remove this excess while preserving the normalized budget. Reversing times and passing to the side limit proves the proposition.

If a continuous selection exists but some $K_1$ is empty, at that mark some incident limit must be a singleton. Otherwise the proposition puts every value of $K_0$ in $K_1$. If a free Lipschitz selection exists, then at a mark with any singleton side its own value is the only possible member of $K_0$ and belongs to $K_1$. At all other marks use the proposition. This proves the remaining statements of Theorems 2–3.

When a continuous selection exists, a further necessary condition for loss of Lipschitz regularity is $s(\tau)=0$ at a mark with $K_1(\tau)=\varnothing$. Indeed if $s(\tau)>0$, (12) gives $K_0=D_\tau$ since $\beta(\tau)>U(\tau)$. If $G_\tau$ has two distinct points, a small segment from a constrained minimizer towards another point belongs to $D_\tau$. The proposition applies to every side. If $G_\tau$ is a singleton, minimize $F$ over boxed $Q_h$ without the budget row. The resulting branch is rational on the side and feasible in $G_h$. It converges to that singleton with linear error and satisfies the strict budget nearby by continuity. Thus every marked $K_0$ value is then in $K_1$. Also an obstructing side must have a nonanalytic constrained value in the original time, since otherwise §3.3 permits $r=1$ on it.

The polynomial allowance is important here. In the segment example of [R], $x_1+x_2=1$, $x\ge0$, $c=(0,t)$ and $s=t(1-\sqrt t)$ on $[0,1]$. Add any finite number of redundant balls. Both minima are zero. The constant $(1,0)$ works, but prescribing $(0,1)$ at zero forces $x_1(t)\ge\sqrt t$. This allowance is outside §1.

## 7. The whole set at contact under the LP budget

Here $\beta=V+s$. Use the subdivision from §3 and close each open cell by **its own two side limits**. On every such closed cell the field is Hausdorff $1/2$-Hölder. Indeed its vertices before cutting by the balls are Lipschitz by rational continuation. Transfer by weights and apply the last bound in (6) in both directions. A positive limiting $\Delta$ improves that estimate to Lipschitz by the first bound. The remaining question concerns a contact end with $\Delta_0=0$.

Write $p=w_0$, so $D_0=\{p\}$. Denote by $T_{C_0}(p)$ the polyhedral tangent cone, equivalently the directions allowing a sufficiently short nonnegative step from $p$ in $C_0$. Put
\[
 \begin{aligned}
 \Delta_h&=a h+O(h^2),\qquad a\ge0,\\
 \mathcal K&=\{d\in T_{C_0}(p):(p-z_i(0))^\top d\le0
                                  \text{ whenever }q_i(0,p)=0\},\\
 \mathcal U&=\{d\in\mathcal K:\|d\|\le\sqrt a\}.
 \end{aligned}                                                     \tag{18}
\]
Here $0$ denotes the local end in side coordinates. Each active sphere contributes a **weak inequality**. For one ball the projection condition also forces its reverse. For several balls equality for every active normal can be too restrictive.

**Theorem 4 (contact profile).** The side obeys
\[
 d_H\big(D_h,p+\sqrt h\,\mathcal U\big)=O(h).                       \tag{19}
\]
It fails to be Hausdorff Lipschitz precisely when $a>0$ and $\mathcal K\ne\{0\}$. In that case $d_H(D_h,\{p\})=\sqrt{ah}+O(h)$. The side still has the Lipschitz selection $w_h$ with value $p$ at the end.

To prove this, use the lifted polytopes of §5 without a tube. Their vertices and minimizers have rational side extensions, refining for the lifted vertex lists if necessary. Their limiting polytope is the same lift over $C_0$. One inclusion follows by continuity. For the other, transfer the first coordinate by weights and take the larger of the old last coordinate and the new maximum affine term. This stays below or at $Y$ and converges to the required last coordinate. Hence the limiting lifted vertices generate the entire lift even when some cease to be extreme.

First suppose $a>0$. For $x\in D_h$ write its lowest lift using convex weights on the lifted vertices. By (14),
\[
 \|x-w_h\|^2+\sum_j\lambda_j g_j(h)\le\Delta_h.
\]
The total weight on indices with $g_j(0)>0$ is $O(h)$. Transfer the remaining terms to time zero and replace all the discarded weight by $\Omega_0$. This gives a point $(x',y')$ within $O(h)$ of $x$ in its first coordinate, with $L_0(x',y')=0$. Consequently
\[
 y'=\nu_0-2p^\top(x'-p),\qquad
 y'\ge\ell_i(0,x')=\nu_0-2z_i(0)^\top(x'-p)
\]
for every active sphere. Thus $x'-p\in\mathcal K$. Its length is at most $\sqrt{ah}+O(h)$ by the squared norm bound and $w_h=p+O(h)$. Truncate radially in the cone to get the outer estimate in (19).

Conversely there is a common $\epsilon>0$ such that for every $d\in\mathcal U$ the point
\[
 X_0(d)=(p+\epsilon d,\ \nu_0-2\epsilon p^\top d)
\]
belongs to the limiting lift with $L_0=0$. The active rows of $C_0$ and the active affine lower bounds allow it by (18). Use boundedness of $\mathcal U$ and the finitely many strict slacks for the other rows, including the upper bound $Y$. Transfer by lifted vertex weights to $X_h(d)$ at uniform cost $O(h)$. Hence $L_h(X_h(d))=O(h)$. From $\Omega_h$ move towards $X_h(d)$ with weight $\sqrt h(1-K\sqrt h)/\epsilon$ for fixed $K>0$ and sufficiently small $h$. The resulting point has first coordinate $p+\sqrt h\,d+O(h)$. In (14) its squared norm and linear terms sum to at most
\[
 a h(1-K\sqrt h)^2+C h^{3/2}
\]
with $C$ independent of $d$ and of the factor $1-K\sqrt h$ in $[0,1]$. Choose $2Ka>C$ and shrink the side. Then the sum is at most $\Delta_h$. The point has $J\le0$ and its first coordinate lies in $D_h$. This proves the inner estimate. For $a=0$, (5) directly gives (19).

If $\mathcal U$ contains a nonzero vector it contains one of norm $\sqrt a$, giving the asserted square-root asymptotic. Otherwise $r_h=O(h)$ in §5.1. All the required functions there are rational with removable singularities, so (15) holds by their leading powers, now with $v=h$. This gives the full two-time Lipschitz estimate. Combining the ends and compact middle proves the criterion per closed cell. For Hausdorff continuity of the actual field across marks one additionally needs every side limit to equal the actual set there.

### 7.1. A distinction about polynomial corrections

For the LP budget, assuming the existence test passes, a continuous piecewise polynomial selection exists exactly when the rational $w$ is polynomial on every open cell where $\Delta\equiv0$. This criterion allows compatible finite prescriptions. We include the argument because rationality can be unavoidable even with two balls and an inactive objective ceiling.

Necessity follows from the singleton property and polynomial identity on a subinterval. On a cell with $\Delta>0$, use the rational side arcs in §4.3, with a positive weight on $w$ for $h>0$. All ball inequalities then have strictly positive slack on the short open side. At an interior time use that time's $w$ as the central value for both short sides. If $\beta>U$ on the cell, mix further by a weight $h^N$ with a polynomial optimizer of $Q_h$, with $N$ larger than the finite orders of all ball slacks. This preserves the leading terms of those slacks and gives strict budget slack.

Take a sufficiently high Taylor polynomial at the end of each such local arc. The analytic rational functions have finite vanishing order for each slack that is not identically zero. The tail can be made of strictly higher order than all such slacks. The fixed linear equalities, including identically active fixed inequalities, survive exactly once the Taylor degree covers their polynomial right-hand sides. If $\beta=U$ identically, every direction annihilating the active fixed rows allows both signs of a short step at the rational arc at each positive time nearby. The cost annihilates these directions by optimality in $Q_h$. The Taylor point differs by just such a direction, hence keeps the moving cost equality exactly. The fixed active list is stable after shrinking by rationality.

This gives local polynomial paths on the closed cell with its assigned ends. Use a finite neighbourhood cover, taking interior neighbourhoods avoiding both ends and each end neighbourhood avoiding the opposite end. Choose a fine mesh so the adjacent mesh intervals at each node fit in one such neighbourhood. On each mesh interval blend the two paths assigned to its ends by linear weights at the same time, subdividing at their own joins. Convexity preserves all constraints. On forced cells use the given polynomial $w$. This proves sufficiency as in [B] §6. We assert no degree bound for multiple balls.

## 8. Examples and limits on minimality

For the first four examples take $0\le t\le1/4$, no $H$, and
\[
 \begin{aligned}
 A&=(1,2,2),\quad b=15,\quad p=(3,3,3),\\
 e&=(2,-2,1)/3,\qquad f_*=(2,1,-2)/3,\\
 c&=(1,1,0)^\top=A^\top/3+f_*,\qquad
 g=(1,0,1)^\top=A^\top/3+e .
 \end{aligned}                                                     \tag{20}
\]
Use the displayed triples as column vectors where appropriate. The two directions are orthonormal in $\ker A$. At $x=p+u e+v f_*$ the two costs are $6+v$ and $6+u$. For $c$ the true LP has the same unique nondegenerate basic optimum $(0,0,15/2)$ throughout, with $V=0$. For $g$ use $(0,15/2,0)$. These claims follow from nonnegativity and the one equation. In §§8.1–8.4 all listed centres satisfy the equation and all the balls are contained in the strictly positive orthant, as is seen by comparing each centre coordinate with its radius.

### 8.1. Identical geometry with two different optimal exponents

Use cost $c$, centres $p\pm e$ and radii $1+t$. Set $\sigma=2t+t^2$. The lens in the plane is
\[
                u^2+v^2+2|u|\le\sigma.                             \tag{21}
\]

**LP budget.** Set $s=6-t$. The additional condition is $v\le-t$. The point $w=p-t f_*$ minimizes $u^2+v^2+2|u|-\sigma$ under this condition and $\Delta=2t$. It is an affine selection. The nearest possible distance from the initial singleton $\{p\}$ is exactly $t$ since $v\le-t$. A constant selection is impossible. Nevertheless the tip $p-\sqrt{\sigma}\,f_*$ belongs to $D_t$, with the largest possible distance $\sqrt{\sigma}$ from $p$. The cone in (18) is $u=0,\ v\le0$. This separates whole-set variation from forced motion even when no constant selection works.

Projecting either centre onto the linear budget polytope gives $p\pm e-t f_*$. It obeys its own ball but misses the other since $4+t^2>(1+t)^2$. Choosing a different one of the two single-centre projections cannot provide a selection.

**Constrained minimum.** Equation (21) gives
\[
 W=6-\sqrt{\sigma},\qquad x^*=p-\sqrt{\sigma}\,f_*                 \tag{22}
\]
with unique optimizer, including at zero. Each ball separately has minimum $5-t$ at its centre minus $(1+t)f_*$. Thus the singularity in (22) comes from their intersection. For $\beta=W+s$ with $s(0)=0$ the hypotheses give $s(t)=O(t)$ and every feasible point satisfies
\[
 \|x-p\|\ge\sqrt{\sigma}-s(t).
\]
Every selection starts at $p$ and fails every exponent above $1/2$. The path (22) attains $1/2$ by the square-root inequality. This conclusion includes $s(t)=t$, which has positive allowance at every positive time. If $s(0)>0$, the constant $p$ works near zero and can be blended into (22) on a compact positive subinterval where both work. This yields a Lipschitz selection.

In particular setting $s=0$ in the second problem cannot be used as a counterexample to Theorem 1. The effective allowance relative to $V$ would be $6-\sqrt{\sigma}$. Even Lipschitz continuity of $W$ alone does not settle the second problem. Replace $c$ by $t c$ and take $s=0$ there. Then $W=t(6-\sqrt{\sigma})$ is Lipschitz, but the unique positive-time optimizer still forces (22) and its limit. At zero the underlying LP then has a tie.

The same effect occurs at constant radii. Use centres $p\pm(1-t)e$ and both radii one. The lens now has
\[
 u^2+v^2+2(1-t)|u|\le2t-t^2.
\]
The preceding tip becomes $p-\sqrt{2t-t^2}\,f_*$. The LP budget $6-t$ still admits $p-t f_*$. The individual minima are both five.

### 8.2. Exact factor two with positive radii

Use cost $c$, $s=7$ in the LP budget, centres $p+t f_*\pm e$ and radii one. The balls touch at the single point $p+t f_*$. For the anchor $p$, the two linearizations are
\[
                         tv\pm u\ge t^2/2 .
\]
For $t>0$ they imply $v\ge t/2$, and $p+(t/2)f_*$ lies in the linearization and obeys every linear constraint. Thus the distances in (7) are $t/2$ and $t$ exactly. The touch point has positive coordinates. No shrinking radius is used.

### 8.3. One active sphere becomes strict along the limiting ray

Take cost $g$ and LP allowance six, so $u\le0$. Use centres $p+e,p+f_*$ and radii $1+t,1$. The squared excesses in the plane are
\[
 u^2+v^2-2u-\sigma,\qquad u^2+v^2-2v.
\]
At $u=0,\ v=\sigma/2$ they coincide. Writing $a_*=\sigma/2$, the convex combination of their half-gradients with weights $1-a_*,a_*$ is $(a_*-1,0)$. Its inner product with every displacement allowed by $u\le0$ there is nonnegative. This proves that $w=p+a_* f_*$ and
\[
 \Delta=\sigma-\sigma^2/4=2t-t^3-t^4/4.
\]
At zero the linear geometry requires $u\le0$, the first ball requires $u\ge0$ to first order and the second requires $v\ge0$. The cone is the half-ray $u=0,\ v\ge0$. Imposing both normal equalities would leave only zero. In fact $p+\sqrt{\sigma}\,f_*$ reaches the first sphere and is strictly inside the second for $t>0$. The first constraint and $u\le0$ imply that its distance from $p$ is maximal.

### 8.4. Persistent tangency can force rational pieces

Use cost $c$, LP allowance nine, centres $p$ and $p+(1-t^2)e+2t f_*$ and radii $1/2,1/2+t^2$. The distance between centres is $1+t^2$, the sum of the radii. Their unique common point is
\[
 p+\frac{(1-t^2)e+2t f_*}{2(1+t^2)}.
\]
Its cost is $6+t/(1+t^2)<9$. It is Lipschitz but its $e$ component relative to $p$ cannot equal a polynomial on any open subinterval, by polynomial division. Both balls are needed for this persistent tangency. The ceiling is redundant even on the individual planar disks.

### 8.5. What is minimal in the second problem?

For the LP budget there is no finite ball count or dimension giving a continuous but necessarily non-Lipschitz free selection. The following comparisons concern $\beta=W+s$.

- If $\dim\ker A=0$, feasibility fixes the point. If $\dim\ker A=1$ and every centre lies in $Ax=b(t)$, use a unit vector on the kernel and a polynomial particular solution on each piece. The polyhedral rows give interval bounds with fixed coefficients. The balls give intervals with endpoints equal to the centre coordinates along the line plus or minus the radii. The extreme endpoints of the simultaneous interval are piecewise polynomial. Comparing their costs makes $W$ piecewise polynomial. The proof with $r=1$ applies.
- Suppose each centre lies in $Ax=b(t)$ and each individual ball section by this flat is contained in $Q_t$. With a single ball,
\[
 W=c^\top z_1-R_1\|\operatorname{proj}_{\ker A} c\|.
\]
The square root in this norm is analytic on each side even at zeros, by factoring out the lowest common power of $h$ from the projected cost components, or taking the zero branch. Thus $r=1$ again works. Within this class, such a loss requires at least two balls and kernel dimension at least two. The example in (20)–(22) attains both minima simultaneously. The plane example (20) has a nontrivial equality. Ambient dimension two also suffices if no nontrivial equality is required. In the nonnegative quadrant take $p=(3,3)$, $e=(1,0)$, $f_*=(0,1)$, cost $(0,1)$ and the two balls of (21). Replace six by three in (22). In ambient dimension one, even without a centre condition, an interval or a polynomial singleton suffices.
- The qualification about the individual disks matters. Consider the nonnegative quadrant with no equalities, centre $(1,1)$, radius $1+t$, cost $(1,t)$ and zero allowance from $W$. For $t>0$ small the unique constrained optimizer is $x=(0,1-\sqrt{\sigma})$. Indeed, for $\rho=\sqrt{\sigma}$,
\[
 (1,t)=\frac{t}{\rho}\big((1,1)-x\big)+(1-t/\rho)(1,0).
\]
Both coefficients are positive. For every other point $y$ in the ball, $((1,1)-x)^\top(y-x)\ge\|y-x\|^2/2>0$. For feasible $y$ the first component of $y-x$ is nonnegative as well. At zero the ball meets $x_1=0$ only at $(0,1)$, the unique minimizer. Here $W=t(1-\sqrt{\sigma})$. A single ball clipped by a linear constraint therefore suffices for the loss under this second budget.
- If centres outside the equality flat are allowed, even a line in the plane works. With $x_1=1$, $x\ge0$, centre $(2,2)$, radius $1+t$ and cost $(0,1)$, the constrained optimizer is $(1,2-\sqrt{\sigma})$. In these last two examples $V=0$ and $W$ is the cost of the point displayed. No prescribed values are used.

## 9. A sharp bound on the number of balls needed to obstruct continuity

Theorem 1 rules out a loss of exponent among continuously solvable problems. The number of balls can still matter for the **existence** of a continuous choice.

**Theorem 5.** Use the LP budget and assume pointwise feasibility with all the balls. Put $k=\dim\ker A$. For $k\ge2$, a continuous correction exists exactly when every nonempty subfamily of at most $k-1$ balls admits a continuous correction with the same linear data and ceiling. Each subfamily may use its own path. The statement is unchanged with Lipschitz in place of continuous. The bound $k-1$ is sharp for every $k\ge2$, even with a simplex, constant rational centres in its equality flat, constant rational radii and balls contained in the positive orthant. In particular, two individually solvable balls can jointly obstruct continuity first at kernel dimension three.

**Proof.** Use a common box and the side polytopes of §4.1. The ceiling $V+s$ is independent of which balls are imposed. On an interior mark let $C^-,C^+$ be the two side limits. The test is exactly nonemptiness of
\[
               C^-\cap C^+\cap\bigcap_{i=1}^m
                        \overline B(z_i(\tau),R_i(\tau)).           \tag{23}
\]
Both side polytopes already lie in the actual linear constraints. Each side separately meets all the balls together by compactness and pointwise feasibility. The one-sided end tests therefore pass automatically.

Work in $Ax=b(\tau)$, of dimension $k$, restricting all the balls to that flat. In an inclusion-minimal empty intersection of finitely many convex sets there are at most $k+1$ members. Indeed take one point satisfying all other sets for each omitted member. If there are more than $k+1$ points, an affine dependence, split by signs and normalized, makes one point a convex combination on each of two disjoint lists of indices. For each set at least one combination uses only points in that set, a contradiction. This is the finite Helly argument.

An empty subintersection of (23) must contain both side polytopes. A minimal one therefore needs at most $k-1$ balls. If no ball is needed, include any one. A continuous selection for those balls would stay in the common box and give a shared limit in the empty intersection. This proves sufficiency. Necessity is by restriction and the Lipschitz assertion follows from Theorem 1. For $k=1$ any failure must already separate the two linear side limits in the box, so even a single one of the given balls would still fail. For $k=0$ the equality determines a continuous selection by feasibility.

Pointwise feasibility forces both side sets into the witness. Also, for $\beta=W+s$, removing balls and recomputing $W$ changes the linear cut. The subfamily comparison here holds the ceiling fixed.

### 9.1. A family attaining the bound

For $k\ge2$ put $L=k(k+1)$, $M_*=3L$, $p=M_*\mathbf1\in\mathbb R^{k+1}$. Take the simplex $\mathbf1^\top x=(k+1)M_*$, $x\ge0$, and write $y=x-p$. For $-1\le t\le1$ use
\[
 c(t)=|t|(\mathbf1-e_i),\qquad s(t)=|t|(kM_*-1),\qquad
 i=1\ \text{on the left},\quad i=2\ \text{on the right}.
\]
Here $e_i$ are the coordinate vectors. Both data are zero at zero and are continuous piecewise affine. The LP minimum is always zero, attained by putting all mass on coordinate $i$ when $t\ne0$. The left and right budgets for $t\ne0$ are exactly $y_1\ge1$ and $y_2\ge1$, respectively.

For $3\le j\le k+1$ use one ball with
\[
 z_j=p+L\left(e_j-\frac{\mathbf1}{k+1}\right),\qquad
 R=k^2+k/2-1/4 .
\]
All centres are feasible, $0<R<L$, and the smallest centre coordinate is $M_*-k>R$. Since $\mathbf1^\top y=0$ and $L^2 k/(k+1)-R^2=L/4-1/16$, ball $j$ means
\[
                   2L y_j\ge\|y\|^2+L/4-1/16.                     \tag{24}
\]
It forces $y_j>0$. At zero a continuous choice would have $y_1,y_2\ge1$ and all other coordinates positive, impossible for a vector of sum zero.

For each $i$ define $y^{(i)}=\tfrac32(\mathbf1-(k+1)e_i)$. Its sum is zero, its squared norm is $9L/4$ and $p+y^{(i)}$ is strictly positive. Every ball with $j\ne i$ has slack $L/2+1/16$ in (24). Use $i=2$ on the left, $i=1$ on the right, and either at zero. This proves full pointwise feasibility, even with budget slack $|t|/2$ at every nonzero time. If ball $j$ is dropped, the **constant** $p+y^{(j)}$ works on the whole interval. For $k=2$ this also checks the system without any balls. For $k=3$ the two centres are $(33,33,45,33)$ and $(33,33,33,45)$ with radius $41/4$ and total mass $144$.

Thus the joint obstruction is genuinely a shared-value failure. Neither an individual tangency nor a preference for a particular selection rule explains it.

## 10. Checks, comparisons and scope

### 10.1. Alternative computations

These are self-checks of the written arguments. Independent written checks of the mathematics and the full English text are complete.

- In (21) add the two displacement vectors from the centres to the lower tip. Their sum is $-2\sqrt{\sigma}\, f_*$. For $t>0$ the negative projected cost is therefore in the positive cone of the two active outward normals. Strict convexity of the disks gives uniqueness. Equivalently solve (10) in the three original coordinates with rows $A$ and $2(z_2-z_1)^\top$ and right-hand sides $15$ and $\|z_2\|^2-\|z_1\|^2$. Both projections of the centres give $p$, and the projected cost is $f_*$. The squared remaining radius is $\sigma$. For the moving centres of §8.1 the same calculation gives $2t-t^2$.
- For §8.2 the displacement from $p$ to the linearized foot is $1/8$ times the sum of the two vectors $2(z_i-p)$. The two inequalities are equalities there. This is a nearest-point certificate independent of the scalar lower bound on $v$.
- Exact rational substitution used $t=0$ and $t=2/(j^2-1)$ for integers $3\le j\le66$. Then $\sqrt{\sigma}=2j/(j^2-1)$ at the 64 positive times. The 65 tests in (20)–(22) included both individual projections, both individual minimizers, the joint value and the normal sum. The same 65 times checked the equal excesses, weighted normals and tip of §8.3, and the one-ball examples of §8.5. For the fixed radii use time $t/(1+t)$ and tip length $\sqrt{\sigma}/(1+t)$. The two versions of the lens gave 260 exact row-system checks, one for each centre at each tested time. We also checked the two squared tip lengths \(2t+t^2\) and \(2t-t^2\), the margin in §8.3, and the squared centre separation in §8.4 coefficient by coefficient.
- At $t=j/128$ for integers $0\le j\le32$, the two contacts of §§8.2 and 8.4 were checked in the original coordinates, including the linearized foot, distance ratio for $t>0$, centre separations, both boundary equalities at the touch point and the budget. The redundant-ball switch of §4.1 was checked at both signs.
- In §9.1 the identities for the cost slacks and the squared distances were checked directly in the original simplex coordinates for every integer $2\le k\le34$. This included 627 choices of the omitted coordinate and 13,651 point–ball comparisons, including the excluded balls. The analytic argument covers all $k\ge2$.

### 10.2. Relation to companion notes

[B] §§1–5 treat a single Euclidean ball with the LP budget. Its §7.1 has square-root Hausdorff growth and a constant choice. Its §§4–6 are the starting point for the two-time argument, the tube construction and polynomial approximation here. For multiple balls the individual projections in §8.1 both fail. Equations (4), (7) and (14) supply a simultaneous minimizer, a rate comparison and a lift with nonnegative linear terms. The active inequalities in (18) can give a proper half-ray. The alternate budget and the count in §9 are separate questions.

[P] §§1–3 distinguish original and restricted values and treat polyhedral cuts. In [H] §§1–4 the restricted linear minimum is denoted by $W$ and corresponds to $U$ here. A fixed polyhedral norm ball can be included using $H$. The piecewise polynomial conclusion for that linear geometry need not survive persistent curved contact, as §8.4 shows. [D] §§1–3 give transfer and a switch test, while its support-labelled unions in §§4–5 have different convexity properties. [S] §§1–4 address possible accumulation of switches. Here the finite formulas give only finitely many marks. [K] §§2–4 concern refined affine cells and joins. This note allows further subdivision. The last example of [R] has a nonpolynomial allowance and a prescribed initial value.

All the balls here have the same quadratic part in squared distance. The finite maximum regions and (14) rely on that fact. We make no assertion about different quadratic forms, an infinite collection of balls, general continuous inputs, a fixed interpolation grid or a prescribed bound on the number of joins.

### Companion editions compared

- [B] [*Lipschitz selections and tangency in Euclidean LP corrections*](03-lipschitz-selections-and-tangency-in-euclidean-lp-corrections.md). SHA-256 014973354c6734e7628f4208bb2652a62c8c340d1abcb7707f2def8cc96451da
- [H] [*Sharp Hölder exponents for continuous LP corrections*](03-sharp-holder-exponents-for-continuous-lp-corrections.md). SHA-256 ffb27832badae566b0b8ab0a01758cef0fd9131c677a08889c294a8f7b53acf5
- [D] [*When do pointwise LP corrections admit a continuous choice?*](03-continuous-lp-corrections-under-distance-budgets.md) SHA-256 e0ce969be031276e48f3609d63ea57c5f48841066be4b1efc1f54df064727d6b
- [P] [*Continuous LP corrections in polyhedral balls*](03-continuous-lp-corrections-in-polyhedral-balls.md). SHA-256 833c3f6f97bdb8db53e0eb81ba551a73ae27dd41d472301e9dfde11ae4c184dd
- [S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md). SHA-256 2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84
- [K] [*From one-sided limits to piecewise affine LP corrections*](03-one-sided-limits-and-piecewise-affine-lp-corrections.md). SHA-256 408ff7c644eeebf27f4c84f2f449a39a1e05809ab82feb8ac50041670038ee66
- [R] [*Budget recovery with a prescribed modulus of continuity*](03-budget-recovery-with-a-prescribed-modulus-of-continuity.md). SHA-256 2da2f4ac311e6b72b40a720cca9e256ab33e89866a694595e477bb2cd8573d8f
