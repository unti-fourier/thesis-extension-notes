# When do pointwise LP corrections admit a continuous choice?

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. Priority is unconfirmed.*

We give an exact test at changes of the optimal face for a scalar objective budget with a distance bound. A separate test handles unions of supports. A three-variable example shows why even uniform strict margins on the individual supports can leave a gap between pointwise and continuous correction.

## 1. Moving the right-hand side without increasing excess cost

Let $P(b)=\{x\in\mathbb R^n:x\ge0,\ Ax=b\}$ for a fixed real matrix of arbitrary rank. Write $m_b(c)$ for the minimum of $c^\top x$ on this set. We use Euclidean distances.

**Transfer lemma.** For feasible $b,b'$ and a common objective $c$ with finite minimum, each $x\in P(b)$ has a counterpart $x'\in P(b')$ satisfying
$$
\|x'-x\|\le H_A\|b'-b\|,\qquad
c^\top x'-m_{b'}(c)\le c^\top x-m_b(c).
$$
The same constant works for all objectives and excess budgets, including zero.

Indeed, finiteness on one feasible fibre rules out a negative-cost nonnegative kernel vector. On every feasible fibre one can then reduce any point to independent positive support without increasing cost. For a dependence within the support, choose a kernel direction of nonpositive cost with a negative coordinate. If the descending orientation is nonnegative, its cost must be zero and we can reverse it. Move to the first coordinate hitting zero and repeat. Each independent support gives at most one point per fibre, so a minimum is attained among a finite list, including the empty support when feasible.

Take an optimizer $y'$ at $b'$ and write $y'-x=Dv$ with $v\ge0$ and $D$ diagonal with signs $\pm1$. Minimize $\|h\|_1$ subject to $0\le h\le v$ and $ADh=b'-b$. This compact problem contains $v$. On the positive support $J$ of a minimizer, $AD$ has no nonzero nonnegative kernel vector supported there, since a small multiple could be subtracted. For nonempty $J$ the minimum of $\|ADu\|$ on the nonnegative unit $\ell^1$ simplex supported in $J$ is therefore positive. Take $H_A$ to be the maximum of zero and the reciprocals of these minima over all such sign and support pairs. This gives $\|h\|_1\le H_A\|b'-b\|$, also for $h=0$.

Both $x'=x+Dh$ and $y=y'-Dh$ lie coordinatewise between $x$ and $y'$. Their right-hand sides are $b'$ and $b$. Now $c^\top(x'-y')=c^\top(x-y)$ proves the bound.

## 2. A test at a change of optimal face

On a compact time interval of positive length take continuous $b,c,z,R,s$, with $R,s\ge0$. Assume every $P_t=P(b(t))$ is feasible and every minimum is finite. Set
$$
B_t=\{x:\|x-z(t)\|\le R(t)\},\qquad
D_t=B_t\cap\{x\in P_t:c(t)^\top x-m_{b(t)}(c(t))\le s(t)\}.
$$
Assume $D_t\ne\varnothing$ at every time. The reference $z(t)$ need not be feasible.

For $q\in D_\tau$ freeze only the right-hand side and put
$$
g_\tau(t,q)=c(t)^\top q-m_{b(\tau)}(c(t)),\qquad
K_\tau=\left\{q\in D_\tau:\limsup_{t\to\tau,\ t\ne\tau}
\frac{g_\tau(t,q)}{s(t)}\le1\right\}.
$$
Use $0/0=0$ and $a/0=+\infty$ for $a>0$. Take limits within the interval.

**Theorem.** $K_\tau$ consists exactly of the points $q\in D_\tau$ with $\operatorname{dist}(q,D_t)\to0$ as $t\to\tau$. Lower semicontinuity at $\tau$ means $K_\tau=D_\tau$. If this equality fails at only finitely many times, a continuous correction exists exactly when every $K_\tau$ is nonempty. When this holds one may prescribe a value in $K_\tau$ at each of finitely many distinct times.

**Proof.** First suppose $x(t)\in D_t$ tends to $q$. Transfer to $P_\tau$ with the objective $c(t)$, obtaining $u(t)\to q$ with frozen excess at most $s(t)$. Write
$$
\lambda=\min\bigl(\{1\}\cup\{u_i(t)/q_i:q_i>0\}\bigr)\longrightarrow1.
$$
Then $u-\lambda q\ge0$ has right-hand side $(1-\lambda)b(\tau)$. Its cost is at least $(1-\lambda)m_{b(\tau)}(c(t))$ by scaling, or by nonnegative recession cost when $\lambda=1$. Hence $\lambda g_\tau(t,q)\le s(t)$. This proves necessity by choosing nearest points whenever the distance tends to zero.

Conversely choose a frozen minimizer $w(t)$ from the finite list in Section 1. The list is bounded for this fixed right-hand side. With $r=g_\tau(t,q)/s(t)$ and $\theta=1/\max(1,r)$, using $1/\infty=0$, the point $\theta q+(1-\theta)w(t)$ meets the frozen budget. For $q\in K_\tau$ we have $\theta\to1$. Transfer back to $P_t$ to obtain budget-feasible $u(t)\to q$ before the distance cut.

The distance cut costs no extra margin. If $\operatorname{dist}(q,D_t)$ stayed bounded away from zero along a sequence, choose $p(t)\in D_t$ there and pass to a subsequence with $p(t)\to p\in B_\tau$, $p\ne q$. For any fixed $0<\eta<1$, $(1-\eta)q+\eta p$ lies strictly inside $B_\tau$ by strict convexity. Thus $(1-\eta)u(t)+\eta p(t)\in D_t$ eventually. Letting $\eta$ decrease contradicts the distance bound. For a ball of radius zero the two distinct limits are already impossible.

The transfer lemma in both directions at zero excess bounds the change of value for fixed $c$ by $H_A\|c\|\|b'-b\|$. At a fixed right-hand side the value is a finite minimum of linear forms on the costs considered. Hence the moving value is continuous. The $D_t$ have closed graph and are uniformly bounded. Wherever $K_\tau=D_\tau$, they are therefore Hausdorff continuous by compactness.

Mark the exceptional times, the endpoints and any prescribed times. Pick a point of $K_\tau$ at each mark, respecting prescriptions. Linearly interpolate the marked points and project the interpolant onto $D_t$ at each time. On each open piece this is continuous by compactness, Hausdorff continuity and uniqueness of Euclidean projection. At a mark the distance from the interpolant to $D_t$ tends to zero by the definition of $K_\tau$. This proves continuity there as well. Necessity follows from the first assertion.

## 3. When the test is finite

If $s(\tau)>0$, continuity of the frozen value gives $K_\tau=D_\tau$. Thus a positive objective allowance everywhere suffices even for a binding distance bound. With both inequalities strict at some feasible point at each time, one can also project each such point onto nearby $P_t$ and glue the resulting local choices by a partition of unity. Continuity of those projections follows from the transfer lemma with zero objective. Convexity keeps both bounds.

Suppose $c,s$ are continuous and piecewise polynomial on a finite subdivision. The other data can remain merely continuous. On a side $t=\tau\pm h$, $h\downarrow0$, the frozen minimum is one polynomial for small $h$ by the finite list. If $s$ has leading term $a h^d$ with $a>0$, require every coefficient of $g_\tau$ below degree $d$ to vanish and the coefficient at degree $d$ to be at most $a$. For identically zero allowance require identically zero gap. Impose all available sides on **the same** $q\in D_\tau$.

Only finitely many marks need these tests. Include polynomial breakpoints and isolated zeros of $s$. On a piece with $s\equiv0$, a feasible point with positive support $I$ is optimal precisely if $c^\top v\ge0$ for every $Av=0$ with $v_{I^c}\ge0$. Such directions allow small positive steps, and include differences to all feasible competitors. Test them by writing $v=v^+-v^-$ with nonnegative variables, allowing both to be positive, $v^-_{I^c}=0$ and total mass of the two parts one. Each nonzero direction admits such a normalization up to positive scale. This fixed standard-form test has a finite list of independent-support candidates, or is empty. Subdivide at roots of all nonzero candidate cost polynomials over all $I$. On the resulting open pieces optimality of each realizable support is constant for every frozen right-hand side. Hence $K_\tau=D_\tau$ there. The finite test presupposes pointwise feasibility of the distance cuts.

**Two variables.** On $[-1,1]$ take $x=(u,1-u)$, $0\le u\le1$, cost $(2+t,2)$, centre $(1/2,1/2)$ and radius one. For $s(t)=a|t|$, $0\le a\le1$, the left and right intervals in $u$ are $[1-a,1]$ and $[0,a]$. At zero all of $[0,1]$ is allowed. A continuous choice exists exactly for $a\ge1/2$, whereas lower semicontinuity at zero requires $a=1$. Taking $s(t)=t^2$ instead gives disjoint limiting singletons despite strict distance slack and positive allowance at every nonzero time.

## 4. Corrections tested on supports

For a different test let $S(x)=\{i:x_i>0\}$. A candidate $x\in P_t\cap B_t$ must admit an optimizer $w$ and one multiplier $\pi$ with
$$
\rho=c(t)-A^\top\pi,\qquad
\rho_i\le\varepsilon(t)\quad(i\in S(x)),\qquad
\rho_i\ge-\varepsilon(t)\quad(i\in S(w)).
$$
Here $\varepsilon(t)\ge0$ and witnesses may change freely. No global sign is imposed on $\rho$.

Call a label $I$ allowed if these inequalities have witnesses with the upper bound imposed on all of $I$. Its geometric set is $G_I(t)=P_t\cap B_t\cap\{x_{I^c}=0\}$. The admissible set is the union of these sets over allowed labels. A label is active if allowed with nonempty geometric set.

**Finite overlap test.** Suppose a finite subdivision makes the active labels and their pairwise intersection graph constant on every open piece. Assume pointwise admissibility. A continuous correction exists exactly when one can choose a connected component per piece and an admissible point at every subdivision mark belonging, on each incident piece, to $G_I$ at the mark for some label in its chosen component. The mark itself must pass the actual test even if a side label ceases to be allowed there.

Indeed, each active label has nonempty geometric endpoint sets by compactness. Apply Section 2 with zero objective, scalar allowance one and the fixed additional equations $x_{I^c}=0$. This keeps the entire ambient distance to $z(t)$ and gives Hausdorff continuity of the geometric sets up to both endpoints. A continuous path stays in one component on the open piece because the inverse images of the component unions form a finite disjoint closed cover relative to the piece. A subsequence with constant label yields the required endpoint memberships. Conversely join the two endpoint labels by a graph path. At successively increasing interior times choose points in the corresponding overlaps. Between consecutive anchors use projected interpolation within one label as in Section 2. This argument requires no continuity of the witnesses.

The finite subdivision exists for continuous piecewise polynomial $b,c,z,R,\varepsilon$ with finitely many pieces. Enumerate the exact supports of $w$. Section 3 tests their optimality. Realizability of a support and the multiplier bounds are linear tests with fixed coefficients and polynomial right-hand sides. Eliminate variables by pairing lower and upper bounds, keeping strictness if either bound is strict. To test $G_I(t)\ne\varnothing$, enumerate $J\subseteq I$ and project $z(t)$ onto $Ax=b(t),\ x_{J^c}=0$. Check consistency, nonnegativity and squared distance. This suffices because at a nearest feasible point of support $J$ every direction in that affine slice allows small steps of both signs. The affine projection is linear in $(b,z)$ on consistent data by taking the inverse on the orthogonal complement of the kernel. Pairwise overlaps use $G_{I\cap I'}$. All these tests reduce to finitely many polynomial signs.

## 5. Uniform strict margins on individual supports do not ensure continuity

Take constant data
$$
A=(1,1,-1),\quad b=1,\quad c=(1,5/2,1/2),\quad
\varepsilon=1,\quad R=2/3 .
$$
The unique optimizer is $w=(1,0,0)$ since the cost is $1+3(x_2+x_3)/2$. Write $\pi=1+u$. Then $\rho=(-u,3/2-u,3/2+u)$. Positive $x_2$ requires $u\ge1/2$, and positive $x_3$ requires $u\le-1/2$. The admissible branches before the ball cut are precisely
$$
w+[0,1]d,\qquad w+[0,\infty)e,\qquad d=(-1,1,0),\quad e=(1,0,1).
$$
Use $u=3/4$ and $u=-3/4$ respectively. Both support inequalities have margin at least $1/4$.

Let $z(t)=w+(1-t)d+te$ on $[0,1]$. Up to $t=1/2$ use $w+(1-3t/2)d$ and afterwards use $w+(1-3(1-t)/2)e$. The squared error is $3\min(t,1-t)^2/2\le3/8<4/9$. Yet the only common point $w$ has squared distance $1/2+6(t-1/2)^2>4/9$. As $z_2(0)=z_3(1)=1>R$, the sign of $x_2-x_3$ must be positive at zero and negative at one. A continuous correction is impossible. Mixing points on opposite branches away from $w$ would make both coordinates positive. Even adding a scalar excess bound of two leaves these strict pointwise witnesses available.

**Minimality for fixed LP and fixed width.** With at most two variables, a singleton fibre is trivial. At rank zero the admissible set before the ball cut is a fixed coordinate face since $c\ge0$ and the zero optimizer is available. In the remaining nonsingleton case $\dim\ker A=1$. A constant cost on the fibre admits $\rho=0$. Otherwise the optimizer $w$ is unique. If a nonoptimal $x$ is admissible, $v=x-w$ satisfies $0<c^\top v=\rho^\top v\le\varepsilon\|v\|_1$ by the two support bounds. Then $\rho'=(c^\top v/\|v\|_1)\operatorname{sign}(v)$ certifies the whole fibre since $c-\rho'$ annihilates $\ker A$. If no such $x$ exists, pointwise feasibility leaves only $w$. In every case the nearest point of the fixed closed convex admissible set to the moving centre gives a continuous choice whenever the ball meets it.

**Local version.** For $0<h\le1$ replace $b,z,R$ by $h^2$, $h^2z((1+\sin(\log h))/2)$ and $2h^2/3$. Keep $A,c,\varepsilon$ fixed and extend the three new data by zero. The centre is Lipschitz since its derivative is $O(h)$ for positive $h$. Division by $h^2$ preserves the supports and reduces each positive time to the preceding example. The two extreme parameter values recur arbitrarily close to zero. Pointwise correction within the specified radius persists, but continuous correction within it fails on every right neighbourhood of zero. The scaled optimizer itself is within $O(h^2)$.

**Comparison.** In §§1–2 of *The cost of continuity in a six-variable correction problem*, set all six metric weights to one and write $\kappa$ for the residual width coefficient $c$. This gives the geometry for $0<t<1/2$, objective $6t^2 k$ and residual width $\kappa t^2$ with $1\le\kappa<6/5$. Within the feasible fibre the support test gives the union of $k=0$, $x_1=0$ and $x_2=0$. A ball of radius $Mt^2$ for fixed $M\ge1$ admits pointwise corrections and eventually excludes the first face since the reference has $k\to1$. The other faces cannot meet since $x_1+x_2=t^2+2r>0$. Every correction in the ball has $x_1-x_2=t\sin(\log t)+O(t^2)$, forcing opposite branches arbitrarily near zero. The active labels therefore admit no finite subdivision there. If the same width were used as a scalar objective allowance, the zero optimal value would require $k\le\kappa/6$, already incompatible with pointwise proximity.
