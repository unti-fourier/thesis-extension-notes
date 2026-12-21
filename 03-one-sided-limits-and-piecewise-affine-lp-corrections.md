# From one-sided limits to piecewise affine LP corrections

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed. No Lean verification is claimed. Priority is unconfirmed.*

Section 3 of *Continuous LP corrections in polyhedral balls* gives a reachability and continuous selection test. Here we specialize to piecewise affine data. The proof uses elementary support enumeration and interpolation. The extra question is whether a continuous choice can be made polygonal with a controlled number of bends. A moving objective can make the graph of the budget constraint curved even within one affine piece.

## 1. Setting and result

On a compact real interval of positive length, fix a real matrix $A$ of arbitrary rank and a polyhedral norm $N(v)=\max_j H_jv$ with finitely many fixed rows. Write
$$
P_t=\{x\ge0:Ax=b(t)\},\qquad
Q_t=P_t\cap\{x:N(x-z(t))\le R(t)\}.
$$
Let $V(t)$ and $W(t)$ be the minima of $c(t)^\top x$ on $P_t$ and $Q_t$, respectively. Set
$$
D_t=\{x\in Q_t:c(t)^\top x\le V(t)+s(t)\},\qquad
\sigma(t)=V(t)+s(t)-W(t).
$$
The data $b,c,z,R,s$ are affine on each open piece of a finite subdivision, with finite actual values at the knots. We first allow jumps. Require $R,s\ge0$, $P_t$ nonempty with finite minimum, $Q_t$ nonempty, and $\sigma(t)\ge0$ at every time, including the actual knots. Section 2 gives finite checks for these requirements. Once the full minimum is defined, the conditions $Q_t\ne\varnothing$ and $\sigma(t)\ge0$ together express pointwise feasibility of the correction. The sets $P_t$ may be unbounded. The ball bounds all $Q_t$ uniformly since $z,R$ are bounded. All $D_t$ are nonempty compact convex sets.

Refine the input subdivision until on each open cell there is an affine minimizer on $P_t$ and an affine minimizer $w(t)$ on $Q_t$. Call all subdivision points, including the two endpoints, knots. Use $T_{\tau,-}$ and $T_{\tau,+}$ for the one-sided Hausdorff limits of $D_t$ from incident cells. Omit a missing side.

**Theorem.** These limits exist and are given by linear inequalities in Section 3. The following are equivalent.

1. At every knot $\tau$ the set $D_\tau\cap T_{\tau,-}\cap T_{\tau,+}$ is nonempty.
2. There is a continuous choice $x(t)\in D_t$ on the whole interval.
3. There is a continuous piecewise affine choice with at most two additional interior breakpoints per refined cell.

Any prescribed knot values in the displayed intersections can be used in item 3. For continuous data the incident limits lie in $D_\tau$, so it suffices to intersect the available sides. For continuous data **without prescribed values**, one additional interior breakpoint per cell suffices. Both bounds can be necessary. With rational input, including the norm rows and initial knots, all tests and constructions for these bounds can use rational arithmetic, with rational prescriptions if any.

## 2. Computing the cells

Lift $Q_t$ to the nonnegative variables $(x,\ell)$ by adding $Hx+\ell=R(t)\mathbf1+Hz(t)$ and zeros to the cost vector. The lift of any feasible $x$ is unique. For either fixed standard-form matrix $M$, check feasibility by enumerating independent column supports, including the empty support. Each candidate on a support is affine in the right-hand side by a fixed left inverse. Test the equations and positivity on that exact support.

For the full problem exclude a negative-cost direction $v\ge0$, $Mv=0$ by testing the vertices of the fixed slice $\sum_i v_i=1$, doing nothing if empty. Such a direction at a feasible time makes the infimum $-\infty$. Otherwise any feasible point can be reduced to independent positive support without increasing cost. Orient a dependence inside its support to have nonpositive cost. If this orientation is nonnegative, it has zero cost and can be reversed. Move until a coordinate first vanishes and repeat. With zero objective the same argument justifies the feasibility check. The finite candidate list gives attainment whenever the tests pass.

For a feasible point with positive support $I$, optimality is equivalent to nonnegative cost on
$$
Mv=0,\qquad v_{I^c}\ge0.
$$
These directions allow small positive steps and include every difference to a competitor. Test the vertices of the fixed compact system obtained with $v=v^+-v^-$, $v^\pm\ge0$, $v^-_{I^c}=0$ and $\sum_i(v_i^++v_i^-)=1$. Every nonzero direction is represented up to positive scaling. All vertex cost tests are affine in time. Thus the validity sets of the optimal candidates have endpoints found by linear tests alone. Refine using these endpoints and check actual knots separately. This avoids taking roots of pairwise quadratic cost differences.

On each cell $V,W,\sigma$ have degree at most two, as products and sums of affine data. Check $\sigma\ge0$ using the two side endpoint values and any interior quadratic minimum. This does not require adding roots of $\sigma$ to the subdivision. For continuous data the actual values of $V$ and $W$ agree with their one-sided limits, as the support argument below shows. We assume no continuity of the set map $t\mapsto D_t$.

## 3. The one-sided polytope

At either end $\tau$ of a cell of length $L$, write $t=\tau\pm h$ with $0<h<L$ increasing into the cell. Use $h$ as the local variable, so $D_h$ below means $D_{\tau\pm h}$. Extend the affine data to $h=0$ from this side. In this section $Q_0$ denotes the cut formed with those extended data. Write
$$
c(h)=c_0+h c_1,\quad k=w(0),\quad
\sigma(h)=S_0+S_1h+S_2 h^2,\quad
g_i(p)=c_i^\top(p-k)\quad(i=0,1).
$$
At the right endpoint, the inward derivative is the negative of the time slope taken from within this cell. The side limit is
$$
T=\{p\in Q_0:g_0(p)\le S_0,\quad
              g_1(p)\le S_1\ \text{if }S_0=0\}.
$$
In the second case $g_0(p)=0$ is forced. There is no division by the allowance.

**Outer inclusion.** The lift of $w$ is nonnegative affine, so its positive support is constant throughout the open cell and can only shrink at its ends. The direction test in Section 2 therefore holds on that same cone for the limiting cost as well. It proves optimality of the extended branch at the end because all directions from its endpoint to competitors belong to this cone. The same argument applies to the full minimizer. In particular these extensions compute the one-sided values, even for degenerate supports.

For $x_h\in D_h$ the difference of its lift and the lift of $w(h)$ belongs to the same cone. Hence
$$
0\le c_0^\top(x_h-w(h)),\qquad
c_0^\top(x_h-w(h))+h c_1^\top(x_h-w(h))\le\sigma(h).
$$
Along any converging subsequence $h\downarrow0$, the limit $p$ belongs to $Q_0$ and satisfies $g_0(p)\le S_0$. If $S_0=0$, drop the first term, divide by $h$ and pass to the limit. This gives the second inequality without assuming a rate of convergence for $x_h$.

**An affine segment from every allowed point.** Given $p\in T$, choose $0<\delta\le L$, set $u=h/\delta$, and on $[0,\delta]$ take
$$
x(h)=(1-u)p+u w(\delta)=w(h)+(1-u)(p-k).
$$
Here cell endpoints refer to the corresponding one-sided data. Affine right-hand sides in the lift preserve feasibility. The remaining slack in the objective inequality is exactly
$$
\begin{aligned}
\sigma(h)-(1-u)(g_0(p)+h g_1(p))
={}&(1-u)^2(S_0-g_0(p))\\
&+u(1-u)\bigl(2S_0-g_0(p)+\delta(S_1-g_1(p))\bigr)\\
&+u^2\sigma(\delta).
\end{aligned}
$$
When $S_0=0$, every $\delta\le L$ works. When $S_0>0$, the middle coefficient tends to $2S_0-g_0(p)\ge S_0>0$ as $\delta\downarrow0$, so every sufficiently small positive $\delta$ works. This proves the inner inclusion for the whole side. Uniform boundedness gives the outer Hausdorff estimate by subsequences. Compactness of $T$ and a finite net give the inner Hausdorff estimate from the segments. In particular the formula is independent of the chosen minimizing branch.

## 4. Joining the segments

Continuity forces the knot test. Conversely choose one anchor from each knot intersection. In each cell use the two inward segments with lengths at most $L/3$ and follow $w$ between them. This proves the two-breakpoint bound even with jumps. For example, when $S_0>0$, one can use
$$
\delta=\min\{L/3,\ S_0/(1+\max(0,g_1(p)-S_1))\}.
$$
All knot intersections are linear feasibility tests. Rational nonempty intersections admit rational points, for example by vertex enumeration. The construction preserves rationality.

For continuous data the sign of the endpoint slack is shared by the incident cells. At every knot with positive slack and an outgoing cell choose the outgoing branch value as anchor. It is available from both sides because the side formula then gives the entire actual set. Choose the remaining anchors by the knot test. In each cell take the short segment at the right end first. If left slack is positive, follow $w$ up to this segment. If it is zero, the left segment can span the entire remaining length. Either way there is at most one interior bend.

**No further breakpoints after refinement for optimality.** Use the subdivision from Section 2, refined so that both problems admit affine minimizers on each open cell. For chosen anchors interpolate them on a cell with normalized time $u\in[0,1]$. The lifted geometric inequalities hold. Write $V+s-c^\top x$ for this chord as $a(1-u)^2+2b u(1-u)+d u^2$. The endpoints give $a,d\ge0$. The exact additional test is $b\ge-\sqrt{ad}$, by completing a square or minimizing in $u/(1-u)$, including zero endpoint values by a limit. The coefficients are affine in the anchors. Thus existence on the given subdivision has a finite convex test by adding $r\ge0$, $r\ge-b$, $r^2\le ad$ per cell to the knot constraints. The rational construction above allows additional breakpoints and needs no such cone constraints.

## 5. Checks and sharpness

**A hidden knot.** In the four-variable example of Section 2 of *Continuous LP corrections in polyhedral balls*, write $q=x+y$, $u=q-1$, $v=5-q$, with nonnegative variables. The cost is $4+q+t(x-y)$, the allowance is one, and the centre is $(2,2,3,1)$. Either the $\ell^\infty$ ball of radius two or the $\ell^1$ ball of radius six forces $q\ge2$ and contains the whole segment $q=2$. For $|t|\le1/2$ the minima are $5-|t|$ and $6-2|t|$. Although the input data are affine, the optimal branches change at zero. There $S_0=0$, $S_1=1$ on each side. On $q=2$ the right test is $2x\le1$ and the left test is $2y\le1$. The intersection is empty. Testing only the original interval endpoints would miss the obstruction.

**One extra bend can be forced with continuous data.** On $[-1/2,3/2]$ let $a=\min(1,\max(0,t))$ and take nonnegative $(x,y,r,u,v)$ satisfying $x+y+r=1$, $u+v=4$. Use the unit $\ell^\infty$ ball with centre $(1/3,1/3,1/3,2+a,2-a)$, objective $tx+(1-t)y+(1+t)u$, and allowance
$$
s(t)=\begin{cases}
1+t & t\le0,\\
1+3t & 0\le t\le1,\\
2(1+t) & t\ge1 .
\end{cases}
$$
The ball imposes $1+a\le u\le3+a$ and leaves the simplex intact. Thus $V=\min(0,t,1-t)$ and $W=V+(1+t)(1+a)$. Outside $[0,1]$ the remaining allowance is zero and the unique restricted optimizers force $x=1$ at zero and $y=1$ at one by continuity. In the central cell $[0,1]$ there are affine optimal branches with $r=1$, and $\sigma=t(1-t)$. The forced chord has $x=1-t$, $y=t$, $u=1+t$. Its excess over $W$ is $2t(1-t)$, too large at every interior time. A single bend suffices by taking
$$
u=1+a,\qquad x=\max(1-2a,0),\qquad y=\max(2a-1,0)
$$
and filling the two sums. Indeed the simplex contribution is $t(1-2t)$ on the first half and $(1-t)(2t-1)$ on the second, each at most $t(1-t)$. The bend count refers to the displayed optimality cells, before inserting unnecessary cuts.

**Two bends for prescribed endpoints.** On $[0,1]$ use $x+y=1$, $u+v=4$, nonnegative variables, the unit $\ell^\infty$ ball about $(1/2,1/2,3-t,1+t)$, cost $x+(1+t)u$ and constant allowance $37/16$. We have $V=0$, $u\ge2-t$, $W=(1+t)(2-t)$ and $\sigma=A_0-t+t^2$ with $A_0=5/16$. Prescribe $x=A_0$, $u=2-t$ at both ends. Every correction satisfies $0\le x\le\sigma$. With at most one bend the first or last affine piece has length at least $1/2$, forcing $x\ge5/32$ at $1/4$ or $3/4$, where $\sigma=1/8$. Two bends work with $u=2-t$ and $x=\max(0,A_0-t,A_0-1+t)$. Indeed $\sigma\ge1/16$ and the two affine terms lie below $\sigma$ by $t^2$ and $(1-t)^2$, respectively. The same prescriptions can be imposed by jumps in the centre and radius at the endpoints, using radius zero there.

**Actual knot data matter.** On the simplex $x+y=1$ with an inactive ball and allowance $1/4$, minimize $x$ on both sides of a knot and $y$ at the knot. The side limits agree on $x\le1/4$, but the actual set requires $x\ge3/4$. This is why jumps require the three-set intersection.
