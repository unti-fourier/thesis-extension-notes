# A quadratic gain at the threshold for a finitely occurring weight

**Work in progress (WIP).** The mathematical argument and the full English text have passed an independent written check. Unreviewed. Priority unassessed. The results in this note have not been verified in Lean.

Two weights recur infinitely often. A third weight occurs a positive finite number of times. We ask how much mass is recovered by optimizing the distribution after imposing the third row, compared with scaling the old feasible set uniformly.

At the threshold where the old maximizer becomes feasible, the gain is usually linear in the distance to the threshold. For the recurrent weight ratio $\sqrt2$ it is quadratic. The loss from the original maximum remains linear even at that ratio.

## 1. Model and comparisons

Let the point weights $w_i$ on $\mathbb N$ take precisely the values $a,b,d$, with $a,b$ recurring infinitely often and $d$ occurring a positive finite number of times. Use units of $a>0$ and put

$$
q=b/a=1+t,\qquad \tfrac13\le t\le\tfrac23,\qquad
r=d/a,\qquad q<r<2.
$$

This range contains every active interval above $q$ in the [third recurrent weight calculation](06-discrete-pair-third-capacity-threshold.md), Sections 1 and 3–5. That note treats $d$ as a third recurrent label. The [retained row price note](06-discrete-pair-mass-ratio-and-retained-row-prices.md), Sections 1–4, retains just the lightest row and allows additional recurrent weights at least $2b$. Here the main comparison retains both of the original rows.

In matrix coordinates $T_{ij}=w_j f(i,j)$ let $A_w$ be the completion of the finitely supported matrices in the two-sided raw $I$-norm

$$
\|T\|_I=\max\left\{\sup_i\sum_j |T_{ij}|,
\quad \sup_j\frac{1}{w_j}\sum_i w_i |T_{ij}|\right\}.
$$

The finite cluster labels in our units are $1,q$. The exceptional value $r$ eventually disappears from all tails. Every actual weight still contributes its capacity constraint, and repeated copies of the same constraint have no effect.

For $w>0$ let $K_w$ be the smallest closed convex subset of the nonnegative quadrant that is downward closed in coordinatewise order and contains the vectors

$$
\sum_j\frac{\ell_j^2}{w c_j} e_{c_j},\qquad
c_j\in\{1,q\},\qquad 0\le\ell_j\le c_j,\qquad \sum_j\ell_j\le w.
$$

Here $e_1,e_q$ are the coordinate vectors. Lists are finite, labels may repeat and the empty list is allowed. Each vector has mass at most one since $\ell_j^2/c_j\le\ell_j$. The hulls are compact. Define

$$
K_{\rm old}=K_1\cap K_q,\qquad K=K_{\rm old}\cap K_r,\qquad
M_0=\max_{K_{\rm old}}(X+Y),\qquad M=\max_K(X+Y).
$$

The [common-measure formula](06-discrete-pair-groupoid-common-measure-constant.md) gives $\mathrm{AM}(A_w)=1/M$ and the original two-weight constant $1/M_0$. The constant is the infimum of uniform bounds for approximate diagonals in the projective tensor product. All optimizer statements here concern common mass vectors. Dividing a maximizer by its mass gives an optimal common probability.

For a cutoff $b\le B<d$ the retained maximum is $M_B=M_0$. Set

$$
\kappa_b=\max\{c\in[0,1]\mid c K_{\rm old}\subseteq K\},\qquad
\ell=M_0-M,\qquad G=M-\kappa_b M_0.
$$

Both $\ell$ and $G$ are nonnegative. The gain in the mass ratio over the inclusion coefficient is $G/M_0$. We will show that $\kappa_b M_0$ is also the best mass along the ray through the old maximizer.

## 2. Exact answer

Write

$$
A=1+t^2,\quad \lambda=A/q,\quad x=A/2,\quad y=(1-t)/2,\quad
\nu=(x,y),\quad R=2/A,\quad s=R-q,\quad u=r-q.
$$

The old maximizer is uniquely $\nu$, with $M_0=x+y=1-t(1-t)/2$. Define

$$
F=1+(r-1)^2,\qquad D(u)=u+\lambda(1-u),\qquad
\delta(u)=D(u)-\frac Fr=\frac{\lambda u(s-u)}{r}.
$$

**Proposition.** If $r\ge R$, then $K=K_{\rm old}$ and $\ell=G=0$. If $q<r<R$, put

$$
m(u)=\min\left\{\frac{q}{2(1-u)},\frac yu\right\},\qquad
\psi(u)=
\begin{cases}
(y-u)/(1-u),&u\le y,\\
\lambda(u-y)/u,&u\ge y.
\end{cases}
$$

Then

$$
\boxed{\quad
\kappa_b=1-\frac{\delta(u)}{D(u)},\qquad
\ell=\delta(u)m(u),\qquad G=\frac{\delta(u)}{D(u)}\psi(u).
\quad}
\tag{1}
$$

In this active interval, $M<M_0$. The gain $G$ is strictly positive except at $u=y$, where a nondegenerate segment of distributions maximizes the mass. The maximizer is unique everywhere else. The switch lies inside the active interval exactly for $q<\sqrt2$, since

$$
s-y=\frac{q(2-q^2)}{2A}.
\tag{2}
$$

### The two old rows

For nonnegative coordinates the two conditions are exactly

$$
U=X+qY\le1,\qquad V=X/\lambda+Y\le1,
$$

respectively. At capacity one the price is the sum of squared lengths, at most one. At capacity $q$, let $v$ be the total length assigned to label $1$. Transferring length between two fractional unit slots until one becomes full or empty can only increase the sum of squares if the larger slot receives the transfer. Thus the sum is at most $\phi(v)=\lfloor v\rfloor+(v-\lfloor v\rfloor)^2$. Hence

$$
V\le\frac{\phi(v)}{A}+(1-v/q)^2\le1.
$$

The right side is convex on each of $[0,1]$ and $[1,q]$. It equals one at $0,q$ and equals $1/A+t^2/q^2<1$ at $1$. The two axis intercepts for $U$ use single slots of length one. Those for $V$ use light lengths $1,t$ or one full heavy slot. This proves both descriptions by convexity.

The identity $X+Y=yU+xV$ and $U(\nu)=V(\nu)=1$ give the old maximum and uniqueness. The vertices of $K_{\rm old}$ are $0,(\lambda,0),\nu,(0,1/q)$.

### The exceptional row and uniform scaling

The following price and the segment attaining it are the two-label part of the mixed configuration in Section 3 of the third recurrent weight note.

$$
W=uU+\lambda(1-u)V=X+\frac{F-u^2}{q}Y\le F/r,
\qquad
P=(F/r,0),\quad Q=(u^2/r,q/r).
\tag{3}
$$

To prove necessity, fill any spare capacity with light slots. For the resulting fixed list of labels, a convex quadratic attains a maximum at a vertex of the box of lengths with sum $r$. Two strictly fractional entries permit a transfer in both directions. A vertex therefore has at most one fractional slot. There is exactly one full slot since $q<r<2$. The light label has the larger price per squared length since $F-u^2=A+2tu<q^2$ for $0<u<1$. The remainder after the full slot is less than one and can be put at the light label. The resulting lists have light lengths $1,r-1$ or a full heavy slot and light length $u$. They give $P,Q$, both of price $F/r$.

The bound passes to the hull. For $0\le Y\le q/r$ the segment $[P,Q]$ realizes the largest $X$ allowed by (3), and downward closure supplies all smaller nonnegative $X$. We use sufficiency only over this range of $Y$.

Since $y<q/r$ and $W(\nu)=D(u)$, the largest feasible multiple of $\nu$ is $c\nu$ with $c=\min\{1,F/(rD(u))\}$. The same $c$ works on the whole old polygon. Indeed $D(u)\ge\lambda$ gives $c\lambda\le F/r$. The heavy axis vertex $(0,1/q)$ already fits at $r$ by the two heavy lengths $q,u$, because

$$
\frac{q^2+u^2}{rq}-\frac1q=\frac{qt-u(1-u)}{rq}>0
$$

using $qt\ge4/9$. Convexity proves $\kappa_b=c$. This also proves the assertion for $\delta(u)\le0$.

### Optimization and attainment

Suppose $0<u<s$. With $e=1-U$ and $f=1-V$, every feasible vector satisfies

$$
e,f\ge0,\qquad ue+\lambda(1-u)f\ge\delta(u),\qquad
M_0-X-Y=ye+xf.
$$

The smaller cost per unit of the required deficit gives the lower bound $\delta(u)m(u)$ on the loss. Both possible optimal allocations can be checked on the actual segment in (3).

* If $u\le y$, the cheaper choice allows $e=0$. We have $U(P)=F/r<1$ and $U(Q)=(q^2+u^2)/r>1$. The intersection with $U=1$ on $[P,Q]$ has $f=\delta(u)/(\lambda(1-u))>0$.
* If $u\ge y$, take $f=0$. We have $V(Q)<1$ since $u<1-t<\lambda$. Also $V(P)>1$ since $r\ge q+y\ge5/3$ and $F/r-\lambda=(r-q)(1-2/(rq))>0$. The intersection with $V=1$ has $e=\delta(u)/u>0$.

Each intersection thus satisfies both old rows. The two costs agree exactly at $u=y$ because $y+q/2=1$. Away from the tie the cheaper allocation is forced, and $U,V$ determine the coordinates since $q>\lambda$. At $u=y$ the full equality set in deficit coordinates is the segment $ue+\lambda(1-u)f=\delta(u)$ in the nonnegative quadrant. Its distinct endpoints just constructed are feasible, so the full segment is feasible by convexity. The scaled old vector lies in its relative interior since $e=f=1-\kappa_b>0$. Finally $G=\delta(u)(M_0/D(u)-m(u))$ gives (1).

## 3. One-sided coefficients and the two degeneracies

**Theorem.** Fix $t$ with $s>0$ and write $h=R-r\downarrow0$. Then

$$
\ell=\frac{\lambda s}{R}m(s)h+O_t(h^2).
\tag{4}
$$

The coefficient is strictly positive. For $q\ne\sqrt2$ we have

$$
G=\frac{\lambda s}{R D(s)}\psi(s)h+O_t(h^2),
\tag{5}
$$

again with a strictly positive coefficient. For $q=\sqrt2$ the first nonzero term is

$$
\boxed{\quad
G=\frac{4(3-2\sqrt2)}{3}h^2+O(h^3),\qquad
\frac{M}{M_B}-\kappa_b=\frac{4(2-\sqrt2)}{9}h^2+O(h^3).
\quad}
\tag{6}
$$

On the other side, $r\ge R$, both loss and gain are zero. To use the ratio $d/b$ as the parameter, substitute $h=q(R/q-d/b)$. The change in the sharp amenability constant is $\ell/(M_0 M)$, so its linear coefficient in $h$ is the one in (4) divided by $M_0^2$.

**Proof.** Substitute $u=s-h$ in (1). The deficit is $\lambda s h/R+O_t(h^2)$. All remaining factors are smooth on the applicable one-sided branch. Equation (2) shows that $\psi(s)$ vanishes precisely at $q=\sqrt2$. In this case $s=y$, $D(y)=M_0$, and the branch approached from below gives $\psi(y-h)=h/(1-y+h)$. The coefficient of $h^2$ in $G$ is therefore

$$
\frac{\lambda y}{R M_0(1-y)}=\frac{4(3-2\sqrt2)}{3},
$$

using $R=1+1/\sqrt2$, $y=1-1/\sqrt2$ and $M_0=3y$. At the threshold itself the maximizer is still uniquely $\nu$ because the deficit has vanished.

**An interior corner.** When $q<\sqrt2$, $u=y$ is inside the active interval. The one-sided slopes of $G$ there, with respect to $r$, are

$$
-\frac{\delta(y)}{M_0(1-y)}
\quad\text{and}\quad
\frac{\lambda\delta(y)}{M_0 y}.
$$

Both are nonzero. The derivative of $M$ jumps upwards by $\delta(y)/(y(1-y))$, obtained by differentiating the two branches of $m$ at their common value one. As $q$ increases to $\sqrt2$ this corner meets $R$ and $\delta(y)$ tends to zero. This explains the exceptional order in (6).

**Collapse of the active interval.** Let $t_c$ be the unique positive root of $t_c+t_c^2+t_c^3=1$ and put $q_c=1+t_c$, $y_c=(1-t_c)/2$. For $t\ge t_c$ we have $s\le0$, so there is no active interval in $q<r<2$. This does not give a second quadratic contact at a fixed $t$.

There is a quadratic law in two parameters. As $t\uparrow t_c$ put $r=q+\xi s$. Uniformly for $0\le\xi\le1$, with the coincident row at $\xi=0$ understood by continuity,

$$
\ell=\frac{\xi(1-\xi)}{q_c^2}s^2+O(s^3),\qquad
G=\frac{y_c}{q_c}\xi(1-\xi)s^2+O(s^3).
\tag{7}
$$

Indeed $s<y$ eventually, so only the first branch occurs. Divide the exact formulas by $\xi(1-\xi)s^2$ in the interior. The factors left over are $x/[r(1-u)]$ and $\lambda(y-u)/[rD(u)(1-u)]$. Their denominators stay bounded away from zero, $x\to 1/q_c$, and $ds/dt=-1-4t/A^2$ gives $|t-t_c|=O(s)$. This proves the uniform error, including the endpoints where the quantities vanish. Maximizing over $\xi$ gives leading coefficients $1/(4q_c^2)$ and $y_c/(4q_c)$ for the respective peak loss and gain.

## 4. How the benchmark changes the answer

### Making the exceptional weight recurrent

If $d$ instead occurs infinitely often, let $M_{\rm rec}$ denote the resulting maximum. By Sections 1 and 5 of the third recurrent weight calculation, for $0<u<s$,

$$
L(u)=F/r+\frac{A-(1-t)u}{q},\qquad
M_{\rm rec}=M_0-\delta(u)/L(u).
$$

Thus the benefit of permitting $r$ as a label is

$$
M_{\rm rec}-M=\delta(u)\bigl(m(u)-1/L(u)\bigr).
$$

This benefit has strictly positive linear coefficient $\lambda s(m(s)-1/L(s))/R$ at every nonempty upper threshold, including $q=\sqrt2$. In fact for $0<u\le s$ we have $s=(1-t)-2t^2/A\le7(1-t)/10\le7/15$. Using $v+2/v-2\ge2\sqrt2-2$ at $v=q,r$ gives

$$
L(u)\ge4(\sqrt2-1)-u/2>\max\{7/5,\,2(1-u)/q\}.
$$

The first strict bound follows at $u=7/15$, the second from $2/q\le3/2$. Since $u/y\le7/5$, we have $L(u)>1/m(u)$ through the endpoint.

### Retaining only the lightest row

Now choose a different cutoff, $a\le B<b$. The retained maximum is one, attained at $e_1$. Denote the corresponding inclusion coefficient by $\kappa_a$. Then

$$
\kappa_a=\min\{\lambda,F/r\},\qquad
M-\kappa_a=M_0-\lambda-\ell
\quad\text{near }R\text{ when }s>0.
$$

Indeed a list at capacity one and a copy scaled in length by $w-1$ give the factor $\phi(w)/w$ at $w=q,r$. This passes to the hull since the preimage under positive scaling is closed, convex and downward closed. The pure light axis gives the matching upper bound by square packing. Near $R$ we have $R=2/A>2/q$ and $F/r-\lambda=(r-q)(1-2/(rq))$, so $\kappa_a=\lambda$. Here (4) controls the variation of the gap and the quadratic cancellation in (6) does not occur.

The sharp lower bound $1/45$ from the earlier recurrent examples also holds in this finite-exception model. For the inactive range,

$$
M-\kappa_a\ge M_0-\lambda=\frac{t(1-t)^2}{2q}\ge\frac1{45},
$$

since the middle expression decreases on $[1/3,2/3]$. Equality holds at $t=2/3$, $r=19/10$.

For the active range $t<t_c<5/9$. If $u\le y$, then $\ell=xu(s-u)/[(q+u)(1-u)]$. The denominator decreases in $u$, so $\ell\le As^2/[4q(q+y)]$ by $1-y=q/2$. For $y\le u<s$, the loss $y\lambda(s-u)/r$ decreases, so the same bound follows at $y$. Now $s^2<(1-t)^2/2$ and $A/(q+y)\le3/4$ by $8t^2-3t-1\le0$ on $[1/3,5/9]$. Hence

$$
M-\kappa_a>\frac{(t-3/16)(1-t)^2}{2(1+t)}>\frac1{45}.
$$

The middle function is log-concave on $[1/3,5/9]$ since the second derivative of its logarithm is $-1/(t-3/16)^2-2/(1-t)^2+1/(1+t)^2<0$. Its endpoint values are $7/288$ and $53/2268$.

## 5. Exact checks and scope

* For $q=4/3$, $r=8/5$, the finite-exception maximizer is $(5/11,9/22)$. Its mass is $19/22$, the best scaled mass is $68/79$, and the gain is $5/1738$. The third recurrent weight calculation gives $27/31$ in its own model.
* For $q=4/3$, $r=5/3$, the optimal segment joins $(7/15,2/5)$ and $(2/3,1/5)$. Both $M$ and $\kappa_bM_0$ are $13/15$, strictly below $M_0=8/9$.
* At $q=3/2$, $R=8/5$, the coefficients of $h$ in (4) and (5) are $25/576$ and $25/2448$.

As an arithmetic check I enumerated full slots and a possible remaining partial slot at either label, included the downward axis projections, and intersected the resulting supporting half-planes using rational arithmetic. The 142 tests with $q\le r<2$ included 64 active cases with $u<y$, four active ties, eight active cases with $u>y$ and 66 cases with the old optimum, including coincident rows. I also checked the two coefficients in (6) in $\mathbb Q(\sqrt2)$. The proofs above are independent of these tests.

The threshold for feasibility of the old vector and the mixed row segment already appear in the earlier three-label analysis. This note concerns the two-label optimization with an additional capacity, the equality of the ray and uniform scaling factors, and the resulting one-sided orders. It makes no assertion about attainment or uniqueness of approximate diagonals themselves.
