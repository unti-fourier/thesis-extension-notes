# Budget recovery with a prescribed modulus of continuity

*Research note in progress. Unrefereed. Priority for the budget criterion is unconfirmed.*

How much can a budget fall short of its endpoint target while still allowing a recovery path with a prescribed modulus of continuity? For a polynomial objective with a positive last-coefficient gap, the normalized shortfall can have the same order as the modulus. The estimate holds between every pair of times, including pairs with one time equal to zero.

## The criterion

For a finite real matrix $A$ of arbitrary rank, write $P(\beta)=\{x\ge 0\mid Ax=\beta\}$. Let $c(t)=\sum_{j=0}^d t^j c_j$ with $d\ge 1$, and put $H_j(x)=c_j^\top x$. Starting with $F_{-1}(\beta)=P(\beta)$, let $F_j(\beta)$ be the set of minimizers of $H_j$ on $F_{j-1}(\beta)$.

There is a radius $\varepsilon>0$, depending only on $A$, $c$ and $d$, with the following property. Fix any $\tau\in(0,\varepsilon)$ and assume that $c(\tau)^\top x$ is bounded below on one nonempty reference set $P(\beta_{\rm ref})$. This is a common freeze time for the full objective and its truncation $c_{<d}(t)=c(t)-t^dc_d$. For every feasible right-hand side $\beta$, their minimizing faces throughout $(0,\varepsilon)$ are $F_d(\beta)$ and $F_{d-1}(\beta)$, respectively.

Let $\omega:[0,\infty)\to[0,\infty)$ be continuous, nondecreasing and subadditive, with $\omega(0)=0$. Fix $0<T\le\varepsilon$. Assume $P(b(t))$ is nonempty for every $t\in[0,T)$ and, for some finite $L_b$, that

$$
\|b(t)-b(r)\|_2\le L_b\,\omega(|t-r|)\qquad(t,r\in[0,T)).
$$

Fix $q\in F_{d-1}(b(0))$ with positive gap

$$
g=H_d(q)-\min_{v\in F_{d-1}(b(0))}H_d(v)>0.
$$

The value $V(t)=\min_{x\in P(b(t))}c(t)^\top x$ is finite and attained for every $t\in[0,T)$. For any real-valued budget slack $s$, the following are equivalent.

1. There are $0<R<T$, a path $x:[0,R]\to\mathbb R^n$ and a finite $L\ge0$ such that $x(0)=q$. At every $t\in[0,R]$, the point $x(t)$ belongs to $P(b(t))$ and $c(t)^\top x(t)-V(t)\le s(t)$. On that same closed interval, $\|x(t)-x(r)\|_2\le L\omega(|t-r|)$ for **all** $t,r\in[0,R]$.
2. The slack satisfies $s(0)\ge0$ and, with $a_+=\max(a,0)$,

   $$
   \left(g-\frac{s(t)}{t^d}\right)_+=O(\omega(t))\qquad(t\downarrow0).
   $$

The slack may be discontinuous, and $s(t)/t^d$ need not have a limit. The Lipschitz criterion is the case $\omega(h)=h$, with a shortfall of order $t$. If $\omega$ vanishes near zero, condition 2 requires $s(t)\ge gt^d$ at every sufficiently small positive time, in addition to $s(0)\ge0$. On a sufficiently short interval the path is then constant at $q$.

## Proof

Choose $v\in F_d(b(0))$. At right-hand side $b(t)$, let $u(t)$ be the Euclidean nearest point to $q$ on the frozen truncated face, and $z(t)$ the nearest point to $v$ on the frozen full face. For each fixed objective and fixed projection point, this nearest-point map is Lipschitz on feasible right-hand sides. Its composition with $b$ therefore gives the two paths modulus bounds $L_u\omega$ and $L_z\omega$, with $u(0)=q$ and $z(0)=v$.

For necessity, $z(t)$ minimizes both objectives at positive times. Any budgeted path $x$ as in condition 1 consequently satisfies

$$
\frac{s(t)}{t^d}\ge H_d(x(t))-H_d(z(t))
 \ge g-\|c_d\|_2(L+L_z)\omega(t).
$$

At zero, $q$ minimizes $H_0$ and hence has excess exactly zero. This gives the separate condition on $s(0)$.

For sufficiency, $u(t)$ and $z(t)$ have equal truncated costs. Thus the normalized excess of $u(t)$ equals $e(t)=H_d(u(t))-H_d(z(t))$ for $t>0$. Put $a=\|c_d\|_2(L_u+L_z)$, so $|e(t)-g|\le a\omega(t)$. Choose $B\ge0$ bounding the shortfall by $B\omega(t)$ near zero. Set $K=(a+B)/g$ and take $0<R<T$ small enough that the bound holds on $(0,R]$ and $K\omega(R)\le1$. With $w=\omega(t)$, the feasible mixture $x(t)=(1-Kw)u(t)+Kwz(t)$ starts at $q$. Its normalized excess on $(0,R]$ satisfies

$$
(1-Kw)e(t)\le (1-Kw)(g+aw)=g-Bw-Kaw^2\le s(t)/t^d.
$$

Monotonicity and subadditivity give $|\omega(t)-\omega(r)|\le\omega(|t-r|)$. The two paths stay within distance $D=\|q-v\|_2+(L_u+L_z)\omega(R)$ of each other on $[0,R]$. Taking differences of the mixture gives the required two-time bound with $L=\max(L_u,L_z)+KD$.

## Perturbation estimates for the frozen faces

For a fixed matrix $G$, Hoffman's theorem gives a constant $\kappa_G$ such that, for every nonempty $Q(h)=\{y:Gy\le h\}$ and every $x$,

$$
\operatorname{dist}(x,Q(h))\le\kappa_G\|(Gx-h)_+\|_2.
$$

The positive part is coordinatewise. This bounds the displacement needed to restore feasibility after a change in the right-hand side. [Hoffman (1952), *On Approximate Solutions of Systems of Linear Inequalities*, §2, pp. 263–264](https://nvlpubs.nist.gov/nistpubs/jres/049/jresv49n4p263_A1b.pdf#page=1)

For either frozen cost $\bar c$, append the row $\bar c^\top$ to $A$ to form $M$. The optimal face is $\{x\ge0:Mx=h\}$ at $h=(\beta,V_{\bar c}(\beta))$, where $V_{\bar c}$ is the frozen LP value. To project a fixed point $a$ onto this face, set $y=x-a$ and minimize $\tfrac12\|y\|_2^2$ subject to $-y\le a$ and $My=h-Ma$. Treat $h$ as the parameter and write the equality as two inequalities. This gives problem (13) with Hessian $I$. On the convex domain of feasible $h$, Theorem 4 gives a continuous piecewise-affine optimizer. [Bemporad, Morari, Dua and Pistikopoulos (2002), *The explicit linear quadratic regulator for constrained systems*, problem (13), p. 8, and Theorem 4, p. 10](https://cse.lab.imtlucca.it/~bemporad/publications/papers/automatica-mpqp.pdf#page=8)

Along any line segment, the largest slope norm of the finitely many affine pieces gives a Lipschitz bound in $h$. The fixed-cost LP value is a finite maximum of linear forms in $\beta$ on its feasible domain, so composition gives a Lipschitz bound in $\beta$ for the nearest point. The budget criterion also uses the last-coefficient identity and the time-dependent mixture in the proof above.

## A sharp Hölder exponent

On the segment $x_1+x_2=1$, $x\ge0$, take $c(t)=(0,t)$, $q=(0,1)$ and $s(t)=t(1-\sqrt t)$ on $[0,1]$. Here $d=g=1$, $V(t)=0$, and the normalized shortfall is $\sqrt t$. For $\omega(h)=h^\alpha$, $0<\alpha\le1$, recovery is possible exactly for $\alpha\le\tfrac12$. At the threshold the path $x(t)=(\sqrt t,1-\sqrt t)$ meets the budget with equality, and $\|x(t)-x(r)\|_2\le\sqrt2\,|t-r|^{1/2}$. Every budgeted path must have $x_1(t)\ge\sqrt t$ for $t>0$, which rules out larger exponents at $q$.

**Verification.** Lean 4.27.0 checked `StandardFormLP.PolynomialBudget.polynomial_modulus_budget_criterion`, including attainment and both directions on the closed recovery interval. The same module checked the reduction for a modulus that vanishes near zero. Lean also checked the Lipschitz case $\omega(h)=h$ as `StandardFormLP.PolynomialBudget.polynomial_two_time_budget_criterion`. The recorded axioms are `propext`, `Classical.choice` and `Quot.sound`. The Hölder example is a written application of the criterion.
