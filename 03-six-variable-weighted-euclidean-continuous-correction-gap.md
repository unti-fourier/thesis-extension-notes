# The cost of continuity in a six-variable correction problem

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The results have not been verified in Lean, and priority is unconfirmed.*

How much does continuity cost when correcting a moving point? In the six-variable linear program below, the pointwise distance from a Lipschitz reference path to the admissible set is of order $t^2$ near zero. The best continuous corrections have error $O(t)$, and none has error $o(t)$. If a path keeps switching between the two branches arbitrarily near zero, its error has a strictly positive limit superior.

We give an exact formula for the pointwise distance at small times and sharp asymptotic constants for continuous paths in a weighted Euclidean norm. For one choice of weights, the best uniform approximation factor on certain intervals containing a switch is $\sqrt{154/129}$ even as their lengths tend to zero. We explain which intervals give this gap and when the factor tends to one.

## 1. The program and the admissible corrections

For $0<t<1/2$ put
$$
\delta=t^2,\qquad m=\delta/2,\qquad v=t\sin(\log t),\qquad
a=|v|/2,\qquad b=1-a,\qquad
\xi=\frac{v}{\delta},\qquad \lambda=|\xi|=\frac a m.
$$
Write $[u]_+=\max\{u,0\}$. In the coordinate order $(x_1,x_2,y_1,y_2,r,k)$, let $P_t$ consist of the nonnegative vectors satisfying
$$
y_i-x_i+r+k=1\quad(i=1,2),\qquad x_1+x_2-2r=\delta.
$$
Let $A$ denote the matrix of these equations in the displayed order. The objective is to minimize $6\delta k$. Our reference point $z=z(t)$ has coordinates
$$
x_1=y_1=m+[v]_+,\qquad x_2=y_2=m+[-v]_+,\qquad r=a,\qquad k=b.
$$
It is feasible since $a+b=1$ and $x_1+x_2=\delta+2a$. It extends to $z(0)=(0,0,0,0,0,1)$ as a Lipschitz path because $v'(t)=\sin(\log t)+\cos(\log t)$ is bounded and $|v(t)|\le t$.

Fix $1\le c<6/5$. For $p\ge0$ let $S(p)$ be the set of its strictly positive coordinates. A point $p\in P_t$ is **admissible** if there exist an optimal point $z^\ast\in P_t$ and a multiplier $\mu\in\mathbb R^3$ such that the same reduced cost vector $\rho=6\delta e_k-A^\top\mu$ satisfies
$$
\rho_\ell\le c\delta\quad(\ell\in S(p)),\qquad
\rho_\ell\ge-c\delta\quad(\ell\in S(z^\ast)).
$$
Here $e_k$ is the coordinate vector for $k$. Both witnesses may be chosen afresh for each time and point. We impose no further sign condition on $\rho$.

**Geometry of the test.** The admissible set is
$$
\mathcal A(t)=F_t\cup B_1(t)\cup B_2(t),\qquad
F_t=P_t\cap\{k=0\},\qquad B_j(t)=P_t\cap\{x_j=0\}.
$$

To prove this, take $j\in\{1,2\}$, set $i=3-j$ and temporarily order the coordinates as $(x_i,x_j,y_i,y_j,r,k)$. The point $(2+\delta,0,2+\delta,0,1,0)$ is feasible and attains zero. Hence $F_t$ is the optimal face. Each of its points can serve as its own witness with $\mu=0$. For $B_j(t)$ use the displayed optimal point and $\mu=\delta(\nu_1,\nu_2,\tau)$ with $(\nu_i,\nu_j,\tau)=(1,4,2)$. In this order the normalized residual is
$$
g=\rho/\delta=(\nu_i-\tau,\nu_j-\tau,-\nu_i,-\nu_j,2\tau-\nu_i-\nu_j,6-\nu_i-\nu_j)
=(-1,2,-1,-4,-1,1).
$$
The sole entry above $1$ is at $x_j$, and on the support $\{x_i,y_i,r\}$ of the optimal witness all three entries equal $-1$.

Conversely, suppose $p$ is admissible with $p_k>0$. For any witnessing pair, write $g=\rho/\delta$ and choose $i$ maximizing $x_i^\ast$. Then $x_i^\ast,y_i^\ast>0$ because the sums of the two pairs are $\delta+2r^\ast$ and $2+\delta$, and $y_\ell^\ast-x_\ell^\ast=1-r^\ast$ is independent of $\ell$. For the other index $j$, if $p_{x_j}>0$, the common multiplier gives
$$
6=g_k+g_{x_j}-g_{x_i}-2g_{y_i}\le5c<6.
$$
Thus $p_{x_j}=0$, proving the claim.

The branches are disjoint for every positive time since $x_1+x_2=\delta+2r>0$. Along a continuous admissible path on any interval where $k>0$, the difference $x_1-x_2$ has constant nonzero sign. To move between the branches from one time with $k>0$ to another, the path must therefore meet $F_t$ at an intermediate time.

## 2. Weighted distances and the two projections

Let $w=(X_1,X_2,Y_1,Y_2,\gamma,\kappa)$ have fixed strictly positive entries. For a displacement $h$ define
$$
\|h\|_w^2=\sum_{i=1}^2(X_i h_{x_i}^2+Y_i h_{y_i}^2)+\gamma h_r^2+\kappa h_k^2.
$$
We measure errors in this norm, taking the square root of the displayed expression. Write
$$
D(t)=\operatorname{dist}_w(z(t),\mathcal A(t)),\qquad
D_j(t)=\operatorname{dist}_w(z(t),B_j(t)).
$$
For an interval $I\subset(0,1/2)$ write $\mathcal C(I)$ for the continuous paths $p$ on $I$ satisfying $p(t)\in\mathcal A(t)$ at every time. Write $d_p(t)=\|p(t)-z(t)\|_w$. We impose no speed bound and no regularity on the witnesses.

Set $C=X_1+X_2+Y_1+Y_2$. Changing $k$ to zero costs at least $\sqrt\kappa\,b$ in distance. To reach a branch, transfer the smaller $x$ coordinate, of size $m$, to the other one and keep $y_i=x_i$ for both indices, leaving $r,k$ unchanged. Thus
$$
D(t)\le\sqrt C\,m,\qquad \operatorname{dist}_w(z(t),F_t)\ge\sqrt\kappa\,b.
$$
In particular, $Cm^2<\kappa b^2$ suffices to exclude $F_t$ from the nearest points. This holds for every sufficiently small positive time. We will specify where this exclusion is needed.

### Projection onto a single branch

For $j\in\{1,2\}$ always put $i=3-j$. Define
$$
\begin{aligned}
\sigma_1&=1,\qquad \sigma_2=-1,\qquad M_j=1+2[\sigma_j\xi]_+,\qquad h_j=z_{x_j}=mM_j,\\
H&=Y_1+Y_2+\kappa,\qquad
L=Y_1+Y_2-\frac{(Y_1-Y_2)^2}{H},\qquad u_j=\frac{Y_i-Y_j}{H}.
\end{aligned}
$$
We have $L>0$ and $|u_j|<1$. Put
$$
\begin{aligned}
f_j(s)&=X_j+X_i(1-2s)^2+\gamma s^2+L(1-s)^2
              +H[u_j(1-s)-s]_+^2,\\
\eta_j&=\max\left\{\frac{2X_i+L}{4X_i+\gamma+L},
                 \frac{2(X_i+Y_i)}{4(X_i+Y_i)+\gamma+\kappa}\right\},\\
s_j&=\min\{\eta_j,\lambda/M_j\},\qquad
q_j=\min\{s_j,u_j(1-s_j)\}.
\end{aligned}
$$

With $i$ first in each pair, the unique nearest point $Q_j(t)$ on $B_j(t)$ is
$$
(\delta+2a-2h_js_j,\ 0,\ \delta+2a-h_j(s_j+q_j),\ h_j(s_j-q_j),\ a-h_js_j,\ b+h_jq_j).
$$
Its distance satisfies
$$
D_j(t)=m\sqrt{E_j(\xi)},\qquad
E_j(\xi)=M_j^2 f_j(s_j)=\min_{0\le u\le\lambda} M_j^2 f_j(u/M_j).
$$

**Proof.** On $B_j(t)$ set $s=(a-r)/h_j$ and $q=(k-b)/h_j$. Solving the equations gives the displayed point with $(s,q)$ in place of $(s_j,q_j)$. Feasibility is exactly
$$
-b/h_j\le q\le s\le a/h_j=\lambda/M_j.
$$
These inequalities give $k,y_j,r\ge0$, and then $x_i=\delta+2r>0$ and $y_i=x_i+y_j>0$. The displacement from the reference point divided by $h_j$ is
$$
(1-2s,-1,1-s-q,-1+s-q,-s,q).
$$
Its squared norm is $U_j(s)+H(q-u_j(1-s))^2$, where
$$
U_j(s)=X_j+X_i(1-2s)^2+\gamma s^2+L(1-s)^2.
$$
First minimize over $q\le s$ without its lower bound. The choice $q=\min\{s,u_j(1-s)\}$ gives $f_j(s)$. Up to $s_0=u_j/(1+u_j)$ this is
$$
J_j(s)=X_j+Y_j+(X_i+Y_i)(1-2s)^2+(\gamma+\kappa)s^2,
$$
and from $s_0$ onward it is $U_j(s)$. Since $J_j-U_j=H(1+u_j)^2(s-s_0)^2$, we have $f_j'=\min\{J_j',U_j'\}$. The two affine derivatives have positive slopes, so their minimum vanishes at the larger of their zeros, namely $\eta_j$. Imposing $s\le\lambda/M_j$ gives the stated $s_j$, with $0\le s_j\le\eta_j<1$.

In particular $q_j>-1$, and $h_j\le m+|v|<5/8<b$. The omitted bound is strictly satisfied, so $Q_j$ has $k>0$. The squared norm is strictly convex on the branch, which gives uniqueness. The identities
$$
h_js_j=\min\{a,\eta_jh_j\},\qquad
h_jq_j=\min\{h_js_j,u_j(h_j-h_js_j)\}
$$
express the varying terms in $Q_j$ as minima and linear combinations of Lipschitz functions. Thus each projection extends to a Lipschitz path on $[0,1/2)$.

## 3. The threshold and the times of discontinuity

Let $E(\xi)=\min\{E_1(\xi),E_2(\xi)\}$. The formula in Section 2 defines $E_j$ for every real $\xi$. Since $f_j\ge X_j$ and $M_j\ge1$, $E$ is strictly positive. Whenever $F_t$ contains no nearest point we have
$$
D(t)=m\sqrt{E(\xi(t))},\qquad E(\xi)\ge\min(X_1,X_2)>0.
$$

**Threshold.** There is a unique $\Lambda=\Lambda_w$ such that
$$
\operatorname{sgn}(E_1(\xi)-E_2(\xi))=\operatorname{sgn}(\xi-\Lambda),\qquad
\operatorname{sgn}(\Lambda)=\operatorname{sgn}(Y_1-Y_2).
$$
Moreover $E(\xi)\le E_\ast:=E(\Lambda)$ for all $\xi$.

**Proof.** Assume $Y_1\ge Y_2$. Then $u_1\le0$, so the positive part in $f_1$ vanishes for every $s\ge0$. At zero,
$$
E_1(0)-E_2(0)=-\frac{(Y_1-Y_2)^2}{H}.
$$
For $\xi\ge0$, write $u=\xi q$ in the minimum defining $E_1$. The expression to minimize over $0\le q\le1$ is
$$
X_1(1+2\xi)^2+X_2[1+2\xi(1-q)]^2+\gamma\xi^2q^2+L[1+\xi(2-q)]^2.
$$
The first term increases strictly to infinity independently of $q$, and the remaining terms are nondecreasing for each $q$. Thus $E_1$ increases strictly to infinity. Meanwhile $M_2=1$ and the interval of minimization for $E_2$ expands, so $E_2$ is nonincreasing. Continuity gives the asserted unique crossing on this half-line.

For $\xi=-h<0$ write $\Phi_j(u)=M_j^2 f_j(u/M_j)$. Dropping the nonnegative penalty for branch 2 gives, for $0\le u\le h$,
$$
\Phi_2(u)-\Phi_1(u)
\ge4(1+h-u)\bigl[X_2(h+u)+X_1(h-u)+Lh\bigr]>0.
$$
Evaluating at the minimizer for branch 2 gives $E_2>E_1$. Here $M_1=1$, so $E_1(\xi)\le E_1(0)$. On $[0,\Lambda]$ the smaller value is $E_1$, and on $[\Lambda,\infty)$ it is $E_2$. These comparisons give the global bound $E\le E_\ast$. Exchanging both pairs of indices replaces $\xi$ by $-\xi$ and proves the case $Y_1<Y_2$.

### When can a nearest point be chosen continuously?

On any interval where $F_t$ contains no nearest point, the exact criterion is
$$
\xi(t)\le\Lambda\ \text{throughout the interval}
\quad\text{or}\quad
\xi(t)\ge\Lambda\ \text{throughout the interval}.
$$
Indeed, one can use $Q_1$ in the first case and $Q_2$ in the second. If both strict inequalities occur, a continuous nearest path would have to change branches while keeping $k>0$, which is impossible.

A tie solves $\sin(\log t)=\Lambda t$. At an interior tie on such an interval, a change of sign of $\xi-\Lambda$ forces the two distinct one-sided limits $Q_1(t)$ and $Q_2(t)$, in one order or the other. A tangency permits the same branch on both sides. In fact,
$$
\xi'(t)=\frac{\cos(\log t)-\sin(\log t)}{t^2}.
$$
Every tie with $|\Lambda|t<1/\sqrt2$ is simple. If $\xi'=0$ at a tie, then $\xi''=-(\sin(\log t)+\cos(\log t))/t^3\ne0$ there.

All sufficiently small ties are crossings, one for each sufficiently large integer $n$, at
$$
t_n=e^{-n\pi}+(-1)^n\Lambda e^{-2n\pi}+O(e^{-3n\pi}).
$$
Indeed, any such root has $\log t=-n\pi+h$ with $h\to0$ since $\sin(\log t)\to0$. The equation is $\sin h=(-1)^n\Lambda e^{-n\pi}e^h$. The implicit function theorem at $(h,u)=(0,0)$ for $\sin h=u e^h$ gives a unique small solution $h=u+O(u^2)$. Exponentiating yields the expansion. Every pointwise nearest choice still converges to $z(0)$ by the bound $D(t)\le\sqrt C\,m$.

## 4. The best factor on a short interval containing a switch

Fix a bounded closed interval $J=[l,h]$ with $l<\Lambda<h$. There is a $T\in(0,1/2)$ such that for every closed interval $I\subset(0,T]$ with $\xi(I)=J$,
$$
\min_{p\in\mathcal C(I)}\ \max_{t\in I}\frac{d_p(t)}{D(t)}
=K_J,\qquad
K_J=\min_{j=1,2}\ \max_{\xi\in J}\sqrt{\frac{E_j(\xi)}{E(\xi)}}>1.
$$

**Proof.** The two maxima on the right are finite by continuity and positivity. Each branch loses strictly at one endpoint of $J$. Choose $T$ small enough that $\sqrt\kappa\,b/(\sqrt C\,m)>K_J$ for $0<t\le T$. This excludes $F_t$ from the nearest points and makes every visit to $F_t$ more expensive than $K_J$ in relative terms. Any path avoiding $F_t$ stays on one branch, where $d_p\ge D_j$. Taking $Q_j$ throughout $I$ for an index attaining the minimum in $K_J$ gives equality.

Such intervals occur arbitrarily near zero. In the expansion of $t_n$ replace $\Lambda$ first by $l$ and then by $h$. Between the resulting two times $\log t=-n\pi+O(e^{-n\pi})$, so $\xi'$ has a fixed nonzero sign for all large $n$. The interval has length $(h-l)e^{-2n\pi}+O(e^{-3n\pi})$. Its approximation factor stays at $K_J$. If we also shrink $J$ to $\{\Lambda\}$, continuity gives $K_J\to1$. Thus there is no positive lower bound on $K_J-1$ uniform over all such ranges.

## 5. Sharp constants on a whole interval approaching zero

Fix any $0<R<1/2$ and let $\mathcal C_R=\mathcal C((0,R])$. Define
$$
\begin{aligned}
G_j&=\min_{0\le s\le1}f_j(s)=f_j(\eta_j),\\
A_j&=\min_{0\le s\le1/2}f_j(s)=f_j(\min\{\eta_j,1/2\}).
\end{aligned}
$$
Both are at least $X_j$. The two optimal limit superiors are
$$
\begin{aligned}
\min_{p\in\mathcal C_R}\limsup_{t\downarrow0}\frac{d_p(t)}{t}
  &=B_\ast:=\min_{j=1,2}\sqrt{A_j},\\
\min_{p\in\mathcal C_R}\limsup_{t\downarrow0}t\,\frac{d_p(t)}{D(t)}
  &=K_\ast:=2\min_{j=1,2}\sqrt{\frac{A_j}{G_{3-j}}}.
\end{aligned}
$$
In the second line one may replace $d_p/D$ by the relative excess $(d_p-D)/D$ since the scaled expressions differ by $t$.

**Proof.** On the side $\sigma_j\xi\le0$, we have $z_{x_j}\le z_{x_i}$, $M_j=1$ and $D_j=O_w(m)$. Once $\lambda\ge\eta_j$ on this side, $D_j=m\sqrt{G_j}$. On the other side, $M_j=1+2\lambda$ and
$$
\frac{\lambda}{M_j}=\frac12-\frac{1}{2M_j}.
$$
The function $\sqrt{f_j}$ is Lipschitz on $[0,1]$ since $f_j$ is continuously differentiable and bounded below by $X_j>0$. The argument $\min\{\eta_j,\lambda/M_j\}$ differs from $\min\{\eta_j,1/2\}$ by at most $1/(2M_j)$ and lies in $[0,1/2]$. Therefore, when $\sigma_j\xi>0$,
$$
D_j=(m+|v|)\sqrt{A_j}+O_w(m),\qquad
D_j\ge(m+|v|)\sqrt{A_j}.
$$

For all sufficiently small positive times with $\sigma_j\xi$ sufficiently large, the nearer branch is $i=3-j$ and $D=D_i=m\sqrt{G_i}$. For sufficiently negative $\sigma_j\xi$ we have $D=D_j$. On any fixed bounded range of $\xi$, $D_j/D$ stays bounded for small $t$ and $|\sin(\log t)|=t|\xi|=O(t)$. We obtain the following estimates uniformly as $t\downarrow0$.
$$
\begin{aligned}
\frac{D_j}{t}&=\sqrt{A_j}\,[\sigma_j\sin(\log t)]_++O_w(t),\\
t\frac{D_j}{D}&=2\sqrt{A_j/G_i}\,[\sigma_j\sin(\log t)]_++O_w(t).
\end{aligned}
$$
The times $\exp(-2\pi n\pm\pi/2)$ give the two signs of the sine at unit magnitude. Thus the leading coefficients are the exact limit superiors for $Q_j$.

If either limit superior for a path $p$ is finite, then $d_p=O(t)$, using $D\le\sqrt C\,m$ for the relative estimate. Since $b\to1$, this implies $p_k>0$ for all sufficiently small times. The path must then stay on one fixed branch, so $d_p\ge D_j$ there. Taking the better of the two branch projections for each criterion proves both equalities.

### Attaining a limit superior and satisfying an eventual bound

For each of the two bounds below we ask whether some path in $\mathcal C_R$ satisfies it at **every sufficiently small positive time**. The exact conditions are
$$
\begin{aligned}
\exists p\in\mathcal C_R\ \exists T\in(0,R]\ \forall t\in(0,T]\quad d_p(t)\le Bt
   &\quad\Longleftrightarrow\quad B>B_\ast,\\
\exists p\in\mathcal C_R\ \exists T\in(0,R]\ \forall t\in(0,T]\quad d_p(t)/D(t)\le K/t
   &\quad\Longleftrightarrow\quad K>K_\ast.
\end{aligned}
$$
A strict enlargement works by the attained limit superior. A smaller coefficient is impossible by minimality. At the critical coefficient an eventual bound would again force a fixed branch $j$. At arbitrarily small times with $\sigma_j\sin(\log t)=1$,
$$
D_j\ge(t+m)\sqrt{A_j},\qquad D=m\sqrt{G_i}.
$$
At those times, $d_p/t\ge(1+t/2)B_\ast$ and $t\,d_p/D\ge(1+t/2)K_\ast$. Both critical coefficients therefore fail as eventual bounds.

## 6. Paths that switch branches infinitely often

Let $\mathcal S_R$ consist of those $p\in\mathcal C_R$ such that for **each** $j\in\{1,2\}$ and every $\epsilon>0$ there is a time $t\in(0,R]$ with
$$
t<\epsilon,\qquad p(t)\in B_j(t),\qquad p_k(t)>0.
$$
Continuity is required only at positive times. We require no extension to zero, no speed bound and no continuity of either witness. Visits confined to the intersections with $F_t$ do not count toward the two visit conditions.

For this class the sharp constants are
$$
\min_{p\in\mathcal S_R}\limsup_{t\downarrow0}d_p(t)=\sqrt H,\qquad
\min_{p\in\mathcal S_R}\limsup_{t\downarrow0}t^2\frac{d_p(t)}{D(t)}
=\frac{2\sqrt H}{\sqrt{E_\ast}}.
$$

**Lower bounds.** Choose two arbitrarily small times at which the path visits opposite branches with $k>0$. Between them $k$ must vanish. At the first and last zeros, continuity puts the path in the intersections of $F_t$ with the departing and arriving branches, respectively. In particular it visits both intersections arbitrarily close to zero.

On $F_t\cap B_j(t)$ the coordinates are given by
$$
x_i=\delta+2r,\quad x_j=0,\quad
y_i=1+\delta+r,\quad y_j=1-r,\quad k=0,\quad 0\le r\le1.
$$
Take the intersection for which the retained index $i$ satisfies $Y_i\ge Y_j$. The squared distance from the reference point there is
$$
H+2(Y_i-Y_j)r+(4X_i+Y_1+Y_2+\gamma)r^2+O_w(t).
$$
The estimate is uniform in $r$ because the displayed coordinates range over a bounded set, $\delta=t^2$ and $z(t)=z(0)+O(t)$. Both terms after $H$ in the polynomial are nonnegative. Along a sequence of such visits the distance is therefore at least $\sqrt H-o(1)$. Since $D(t)/t^2\le\sqrt{E_\ast}/2$ for all sufficiently small times, the relative lower bound follows as well.

**A path attaining both bounds.** Let $R_j(t)$ denote the point with $r=0$ in $F_t\cap B_j(t)$. Around each sufficiently small crossing time $t_n$ take the closed interval of half-length $t_n^3$. These intervals lie in $(0,R]$ and are disjoint for large $n$ since $t_{n+1}/t_n\to e^{-\pi}$. Outside them follow the nearer branch for small times. If the switch in increasing time is from branch $j$ to branch $i$, use three successive equal subintervals to pass through
$$
Q_j(t)\ \longrightarrow\ R_j(t)\ \longrightarrow\ R_i(t)\ \longrightarrow\ Q_i(t).
$$
On each third, interpolate linearly in the mixing fraction from zero to one, evaluating both points at the **current** time $t$. At each time the interpolated point belongs to $B_j(t)$ in the first third, $F_t$ in the middle third and $B_i(t)$ in the final third, by convexity of the corresponding set. The pieces meet continuously and the intervals accumulate only at zero. Beyond the last such interval in increasing time, continue its arriving branch up to $R$. The intervening open intervals give visits with $k>0$ to each branch arbitrarily near zero.

Each $R_j(t)$ has distance $\sqrt H+O_w(t)$ by the expansion at $r=0$, and each $Q_j(t)$ has distance $O_w(t)$ by Section 5. Convexity of the norm gives the required absolute upper bound. On the interval about $t_n$, the estimate $|\xi'(t)|\le2/t^2$ gives $\xi(t)=\Lambda+O(t_n)$ uniformly. Hence $D(t)/t^2\to\sqrt{E_\ast}/2$ uniformly on this sequence of intervals. At all other sufficiently small times $d_p/D=1$. This proves the relative upper bound for the same path.

## 7. Exact values for one choice of weights

Take $w=(5,2,6,1,3,4)$. Then $C=14$, $H=11$, $L=52/11$ and $(u_1,u_2)=(-5/11,5/11)$. Throughout $0<t<1/2$,
$$
14m^2<7/32<9/4<4b^2,
$$
so $F_t$ is always farther than the nearer branch.

The minimizers of $f_1$ and $f_2$ are respectively $\eta_1=96/173$ and $\eta_2=162/305$, both larger than $1/2$. On $0\le\xi\le1/16$ we have $s_1=\xi/(1+2\xi)$, $s_2=\xi$, $q_1=-(5/11)(1-s_1)$ and $q_2=\xi$. Substitution gives
$$
\begin{aligned}
E_1(\xi)&=5(1+2\xi)^2+2+3\xi^2+\tfrac{52}{11}(1+\xi)^2,\\
E_2(\xi)&=3+11(1-2\xi)^2+7\xi^2,\\
E_1(\xi)-E_2(\xi)&=(32\xi-1)(25-8\xi)/11.
\end{aligned}
$$
The factorization on this interval and the unique crossing proved in Section 3 give $\Lambda=1/32$ and $E_\ast=12979/1024$. At a tie, in the original coordinate order,
$$
\begin{aligned}
Q_1&=(0,\delta,\delta/4,5\delta/4,0,1-\delta/4),\\
Q_2&=(\delta,0,\delta,0,0,1).
\end{aligned}
$$
Every tie is simple, and the jump in the nearest point has weighted length $\sqrt{195}\,\delta/4$.

For $J=[0,1/16]$, $E_1$ increases and $E_2$ decreases. The two worst squared factors are
$$
\frac{E_1(1/16)}{E_2(1/16)}=\frac{38513}{32241},\qquad
\frac{E_2(0)}{E_1(0)}=\frac{154}{129}.
$$
The second is smaller, so using $Q_2$ throughout gives $K_J=\sqrt{154/129}=1.09261084\ldots$. A visit to $F_t$ costs a factor greater than $(3/2)/(\sqrt{14}/8)>K_J$. Thus the formula holds for every closed interval with $\xi(I)=J$ in the stated time domain.

Finally, evaluating $f_j$ at $1/2$ and at $\eta_j$ gives
$$
(A_1,A_2)=(305/44,173/44),\qquad
(G_1,G_2)=(1191/173,1191/305).
$$
On $(0,R]$, the fixed choice $Q_2$ attains both $B_\ast=\sqrt{173/44}$ and $K_\ast=173/\sqrt{13101}$ as limit superiors. If both branches must be visited with $k>0$ arbitrarily near zero, the optimal absolute limit superior is $\sqrt{11}$ and the optimal limit superior of $t^2d_p/D$ is $64\sqrt{11/12979}$.

These conclusions concern only the stated six-variable data, fixed positive weights and $1\le c<6/5$. The residual width stays at $ct^2$ throughout each comparison.
