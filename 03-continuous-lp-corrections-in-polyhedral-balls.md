# Continuous LP corrections in polyhedral balls

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. Priority is unconfirmed.*

A positive allowance above the minimum of a linear program can be exhausted by the distance constraint. We give a compact example with constant positive allowance, fixed centre and fixed radius. We then identify the exact reachability test for moving polyhedral balls and characterize when positive allowance alone suffices for a fixed matrix and norm. Throughout, admissibility is a scalar inequality on the objective.

## 1. The two minima

On a compact interval of positive length let $b,c,z,R,s$ be continuous with $R,s\ge0$. For a fixed real matrix $A$ of arbitrary rank and a fixed norm $N$ on $\mathbb R^n$, put
$$
P_t=\{x\ge0:Ax=b(t)\},\qquad
Q_t=P_t\cap\{x:N(x-z(t))\le R(t)\}.
$$
Write $V_t(a)=\min_{P_t}a^\top x$ and $W_t(a)=\min_{Q_t}a^\top x$. We require $V_t(c(t))$ to be finite. The pointwise feasibility condition we will test or assume is
$$
D_t=\{x\in Q_t:c(t)^\top x\le V_t(c(t))+s(t)\}\ne\varnothing
$$
at every time. A continuous correction is a continuous choice $x(t)\in D_t$. The centre need not be feasible. Define
$$
\begin{gathered}\Delta(t)=W_t(c(t))-V_t(c(t)),\qquad \sigma(t)=s(t)-\Delta(t)\quad\text{for }Q_t\ne\varnothing.\\ \text{In that case, }\quad \sigma(t)\ge0\quad\Longleftrightarrow\quad D_t\ne\varnothing.\end{gathered}
$$
Thus $\sigma$ measures the allowance remaining after imposing the distance bound.

## 2. A switch with fixed geometry

First fix a bounded feasible polytope $P$ and a nonempty intersection $Q$ with a fixed closed norm ball. Let $c(h)=c_0+h d$ near zero and let $s>0$ be constant. If $\Delta(0)<s$, a minimizer on $Q$ at zero works on a neighbourhood by continuity. Consider the binding case $\Delta(0)=s$. Write
$$
F=\arg\min_P c_0^\top x,\quad E=\arg\min_Q c_0^\top x,\quad
[\alpha,\beta]=d^\top F .
$$

**Slope test.** The right and left limits attainable by budget-feasible points are respectively
$$
E\cap\{d^\top x\le\alpha\},\qquad E\cap\{d^\top x\ge\beta\}.
$$
Pointwise feasibility on both sides is equivalent to $[\alpha,\beta]\subseteq d^\top E$. Under this inclusion a continuous choice through zero exists exactly when $\alpha=\beta$.

Indeed, comparing the finitely many vertices of $P$ gives $V(c(h))=V(c_0)+h\alpha$ for small $h>0$, and the slope is $\beta$ for $h<0$. Every $x\in Q$ has $c_0^\top x\ge W(c_0)=V(c_0)+s$. Subtract this lower bound from the budget inequality to get the indicated slope restriction. Every limit belongs to $E$ by continuity. Conversely every point of either displayed set works unchanged on its side. Compactness and convexity of $E$ give the interval and intersection claims. This argument works for any norm.

**One example for two norms.** Use nonnegative variables $(x,y,u,v)$, put $q=x+y$, and impose
$$
q-u=1,\qquad q+v=5.
$$
For $-1/2\le t\le1/2$ take
$$
c(t)=(1+t,1-t,1,1),\quad s=1,\quad z=(2,2,3,1).
$$
Use either $N=\ell^\infty$ with $R=2$ or $N=\ell^1$ with $R=6$. The centre is feasible. The first distance is at least $|q-4|$ and the second at least $3|q-4|$. Thus $q\ge2$ on $Q$, and the entire segment $q=2$ in $P$ lies on each ball boundary. The cost is $4+q+t(x-y)$, so
$$
V(c(t))=5-|t|,\qquad W(c(t))=6-2|t|,\qquad \sigma(t)=|t|.
$$
The full and restricted minimizing faces at zero are $q=1$ and $q=2$. Their slope intervals are $[-1,1]$ and $[-2,2]$. At positive times every correction has $x\le1/2$ and $y\ge3/2$. At negative times the inequalities exchange roles. A continuous selection is impossible. Both budgets can even be strict at each nonzero time. For $t>0$ take $x=1/4$, $y=7/4+t/4$ and determine $u,v$ from the equations. For $t<0$ exchange $x,y$ in the construction at $|t|$.

**Minimality in this class.** With pointwise feasibility, four variables are necessary for failure of continuous selection with bounded standard-form $P$, fixed ball, affine cost and constant positive allowance. With at most three variables a bounded nonempty standard-form fibre is at most one-dimensional or is a triangle. Indeed, a two-dimensional fibre requires rank one with a row of strictly one sign, since any nonzero nonnegative kernel direction would give unboundedness. In dimension at most one, a proper minimizing face is a point. For a triangle, the only remaining case is an optimal edge with $\alpha<\beta$. The parallel section at the strictly higher value $V(c_0)+s$ is a contracted copy of that edge, possibly a point, so its slope interval is too short to contain $[\alpha,\beta]$. This contradicts pointwise feasibility. At interval endpoints the one available side supplies a constant local choice by compactness and the slope test. Local constant choices glue by a partition of unity since each $D_t$ is convex.

## 3. Reachability with a moving polyhedral ball

Now take a polyhedral norm $N(v)=\max_j H_jv$ with fixed rows $H_j$. Introduce nonnegative slacks $\ell$. The lift of $Q_t$ is the standard-form fibre
$$
M\begin{pmatrix}x\\\ell\end{pmatrix}=
\begin{pmatrix}b(t)\\R(t)\mathbf{1}+Hz(t)\end{pmatrix},\qquad
M=\begin{pmatrix}A&0\\H&I\end{pmatrix},\qquad (x,\ell)\ge0 .
$$
Use objective $(c(t),0)$ and assume pointwise feasibility throughout the rest of the note. The slack is unique and varies continuously with $(t,x)$.

We recall the right-hand-side transfer argument from *When do pointwise LP corrections admit a continuous choice?* For a fixed matrix $M$, moving between two feasible right-hand sides $f,f'$ moves any feasible point by at most $L_M\|f'-f\|_2$ without increasing its excess for the **same** objective, provided its minimum is finite. Indeed, for a point $p$ at $f$ and an optimizer $p'$ at $f'$ write $p'-p=Dv$, with $v\ge0$ and $D$ diagonal with signs. Minimize $\|h\|_1$ over $0\le h\le v$, $MDh=f'-f$. On the positive support of a minimizer there is no nonzero nonnegative kernel vector of $MD$, since one could subtract a small multiple. On each such nonempty support $\|MDu\|_2$ has positive minimum on the closed nonnegative unit $\ell^1$ simplex of vectors supported there. Finitely many signs and supports give the bound on $\|h\|_1$, with $h=0$ immediate. Both $p+Dh$ and $p'-Dh$ are nonnegative and feasible for the exchanged right-hand sides. Their construction gives
$$
a^\top(p+Dh-p')=a^\top(p-(p'-Dh))
$$
for the common objective $a$, proving the excess bound.

For completeness, a finite minimum on one nonempty standard-form fibre rules out negative cost on the nonnegative kernel. Every feasible point on any fibre can then be reduced to independent positive support without increasing cost. Orient a dependence on its support to have nonpositive cost and a negative coordinate. If the chosen direction is nonnegative, its cost must be zero and one can reverse it. Move to the first zero and repeat. This proves attainment and a finite list of candidates at fixed right-hand side. Transfer of optimizers in both directions bounds the change of value at fixed cost by $L_M\|a\|_2\|f'-f\|_2$. The finite list at frozen right-hand side handles changes of cost. Applied to $A$ and $M$, these facts give continuity of both moving values and of $\sigma$.

**Reachability theorem.** For $p\in D_\tau$ set
$$
g^Q_\tau(t,p)=c(t)^\top p-W_\tau(c(t)),\qquad
K^Q_\tau=\left\{p\in D_\tau:
\limsup_{t\to\tau,\ t\ne\tau}\frac{g^Q_\tau(t,p)}{\sigma(t)}\le1\right\}.
$$
Use $0/0=0$, $a/0=+\infty$ for $a>0$ and limits within the time interval. Then
$$
p\in K^Q_\tau \quad\Longleftrightarrow\quad
\operatorname{dist}(p,D_t)\longrightarrow0.
$$
The numerator freezes the entire cut $Q_\tau$. The denominator uses the actual moving minima.

For necessity transfer the lifts of nearby corrections converging to $p$ back to the frozen fibre, obtaining $u(t)\to\hat p$, the lift of $p$ at $\tau$, with excess at most $\sigma(t)$. Set $\lambda=\min(\{1\}\cup\{u_i(t)/\hat p_i:\hat p_i>0\})\to1$. Then $u-\lambda\hat p\ge0$ has right-hand side $(1-\lambda)f(\tau)$, where $f$ is the displayed lifted right-hand side. Scaling, or nonnegative recession cost for $\lambda=1$, gives $\lambda g^Q_\tau(t,p)\le\sigma(t)$.

Conversely, put $r=g^Q_\tau(t,p)/\sigma(t)$ and $\theta=1/\max(1,r)$ with $1/\infty=0$. Mix $p$ with any minimizer on $Q_\tau$ for $c(t)$, giving $p$ weight $\theta$. The frozen excess is at most $\sigma(t)$. Compactness and $\theta\to1$ give convergence to $p$. Transfer the lift to the moving fibre and discard the slack coordinates.

**Continuous selection.** Lower semicontinuity at $\tau$ is equivalent to $K^Q_\tau=D_\tau$. This holds if $\sigma(\tau)>0$. If $R(\tau)=0$, all nearby corrections converge to $z(\tau)$ by the distance bound alone. For a constant objective the equality holds everywhere, even at zero remaining allowance.

If equality fails at only finitely many times, continuous selection is equivalent to every $K^Q_\tau$ being nonempty. The sets $D_t$ are uniformly bounded with closed graph, so lower semicontinuity gives Hausdorff continuity at regular times. Mark the exceptional times and endpoints, choose an anchor in each $K^Q_\tau$, interpolate linearly, and take the Euclidean nearest point of $D_t$ to the interpolant. Uniqueness and compactness give continuity between marks. At a mark the distance from the interpolant to $D_t$ tends to zero by reachability.

If $c$ is polynomial on each piece of a finite subdivision, there are only finitely many exceptional times, even for merely continuous $b,z,R,s$. On a lifted positive support $I$, optimality amounts to nonnegative cost on directions $Mv=0$, $v_{I^c}\ge0$. They allow small positive steps and include every difference to a competitor. Test nonzero directions up to scale with $v=v^+-v^-$, $v^\pm\ge0$, $v^-_{I^c}=0$ and total mass of both parts one. The fixed standard-form tests have finite candidate lists. Cut at cost breakpoints and roots of their nonzero cost polynomials for all $I$. Inside each piece, whenever $\sigma(\tau)=0$, a frozen optimizer at $\tau$ remains optimal on the frozen fibre for nearby costs. Thus $g^Q_\tau$ vanishes there for every $p\in D_\tau$.

At a mark, on either available side $t=\tau\pm h$ with $h\downarrow0$, the frozen gap is eventually a polynomial by the finite list. An identically zero gap passes. For leading term $a h^j$ with $a>0$ the side test is exactly $a\le\liminf_{h\downarrow0}\sigma(\tau\pm h)/h^j$. Both sides must accept the same point.

## 4. Comparing the two tests

Write $g^P_\tau(t,p)=c(t)^\top p-V_\tau(c(t))$. The earlier test $\limsup_{t\to\tau,\ t\ne\tau}g^P_\tau(t,p)/s(t)\le1$ remains necessary by the same transfer and scaling argument on $A$. In the example of Section 2 it accepts all of $D_0$ since $s(0)>0$, whereas $K^Q_0$ is empty. Even $s(0)=0$ alone does not restore equivalence. Multiply both the cost and allowance in that example by $t^2$. At nonzero times nothing changes. At zero $D_0=Q$, and every point with $q=2$ passes the earlier test since its normalized frozen excess tends to one.

If $Q_t$ contains a full optimizer throughout a neighbourhood, then $\sigma=s$ and $g^Q_\tau\le g^P_\tau$, so both tests agree. This includes allowance identically zero there under pointwise feasibility. A change of optimal face can still preclude continuous selection.

## 5. An exact condition for positive allowance alone

Fix $A$ and the polyhedral norm. Consider **all** continuous data as in Section 1 with $s>0$ everywhere. Pointwise feasibility always implies continuous selection if and only if the following static condition holds for every feasible fibre $P$, nonempty ball cut $Q$ and objective $a$ with finite minimum on $P$.

> Whenever $\min_Q a^\top x>\min_P a^\top x$, the minimizing face of $Q$ has a coordinatewise least point, one point below every other point of that face.

For sufficiency take the Euclidean minimum-norm point of $D_t$. At $\sigma(\tau)=0$, $D_\tau$ is the indicated minimizing face and its least point $p$ is this unique choice. For nearby costs some minimizing vertex of $Q_\tau$ lies in $D_\tau$, by the finite vertex list. Its difference from $p$ is a nonnegative kernel vector of $A$ and hence has nonnegative cost for $c(t)$. Thus $p$ itself minimizes the nearby costs on $Q_\tau$, giving reachability. At positive remaining allowance reachability is automatic. Every cluster point of the choices belongs to $D_\tau$ and has norm at most that of the reachable choice there. Uniqueness proves continuity without any finiteness assumption on switching times.

Conversely suppose a minimizing face $E$ in the condition lacks a least point. Two strictly positive linear objectives have distinct unique minimizing vertices on $E$. Indeed generic positive vectors avoid the finitely many vertex ties. If all selected the same vertex, approximation of each coordinate functional would make that vertex least. Perturb $a$ by $|t|$ times one such vector on each side of zero. Full minima stay finite, and the two restricted minima are attained at the distinct vertices for all sufficiently small nonzero times on their respective sides. Choose $s(t)$ equal to the difference of restricted and full minima, continuous and bounded away from zero locally. The required continuous selection is impossible.

**Reaching every point.** In the same universal statement with $s>0$, lower semicontinuity at every time holds if and only if every face in the static condition is a singleton. Sufficiency follows by compactness at zero remaining allowance and the reachability test elsewhere. If such a face has two distinct points, choose a strictly positive perturbation separating their costs and use the same perturbation on both sides in the preceding construction. Only the minimizers of that perturbation on the face can be reached.

For example, take $P=\mathbb R^2_+$, the $\ell^\infty$ ball $Q=[1,3]^2$, $c(t)=(1,t^2)$ and $s(t)=1+t^2$. The constant correction $(1,1)$ works. The earlier test accepts all of $D_0=\{1\}\times[1,3]$, while $D_t=\{(1,1)\}$ at nonzero times.

**Dimension consequences.** In dimension at least three every polyhedral norm admits a failure for some fixed matrix. Choose a point $u$ with both positive and negative coordinates in the relative interior of a unit-ball facet, possible by choosing a mixed-sign direction away from the finitely many lower-dimensional faces. Choose $a>0$ with $a^\top u=0$ and a facet functional $\phi$ minimized at $u$ with value $-1$. For a sufficiently large positive centre $z$, the translated unit ball and $z+2u$ are strictly positive. Use $P=\{x\ge0:a^\top x=a^\top z\}$. The restricted minimizing face for $\phi$ contains a segment through $z+u$ in a nonzero direction in $\ker a^\top\cap\ker\phi^\top$. The full value is strictly smaller by $z+2u$. Distinct points of $P$ are incomparable, so the condition fails. Adding a large multiple of $a$ makes all cost coordinates positive without changing the gap.

In dimension two, failure for some matrix is possible exactly when the unit polygon has a negative-slope edge. By central symmetry such an edge can be exposed by minimizing a strictly positive objective. Take $P=\mathbb R^2_+$ and translate the ball strictly inside it. That edge has no least point. Conversely a positive-rank matrix leaves at most a line, where a strict gap forces a singleton minimizing face on the cut. At rank zero a nonzero objective with finite minimum is coordinatewise nonnegative. Any nonsingleton minimizing edge of the cut lies along a coordinate axis or a polygon edge, and has a least point if no edge has negative slope. In dimension one the line argument suffices.

These dimension statements allow continuous variation of the cost and allowance. The four-variable minimality claim in Section 2 uses the narrower assumptions stated there.
