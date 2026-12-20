# A positive gap in omitted capacities and an equality test for a fixed sequence

**Work in progress. Unrefereed. Priority unassessed.** This is a written argument. The results of this note have not been checked in Lean.

This companion to *A real capacity cutoff with a fixed set of cluster labels* and *The sharp factor at a fixed capacity ratio* considers a positive gap before the first omitted row. The gap can improve the uniform mass bound. For a given weight sequence, at most two critical capacities determine whether equality holds. A two-weight example shows how the best factor for scaling every measure can be strictly smaller than the ratio of optimal masses.

## 1. Capacities and labels

We use the [common-measure formulation](06-discrete-pair-groupoid-common-measure-constant.md) for a countably infinite discrete pair groupoid with the two-sided raw $I$-norm. Let $m=\inf_i w_i>0$ and put

$$
R=\{w_i:i\in\mathbb N\},\qquad
D=\bigcap_{n\ge0}\overline{\{w_i:i\ge n\}},
$$

with closures in $[0,\infty)$. The set $R$ records actual capacities. The set $D$ records finite subsequential limits, including values repeated infinitely often.

For $b>0$, let $K_D(b)$ be the smallest weakly closed, convex, downward closed set of finite positive measures on $Y=[0,\infty]$ containing all finite slot measures

$$
\sum_j\frac{\ell_j^2}{b c_j}\delta_{c_j},
\qquad c_j\in D,\quad 0\le\ell_j\le c_j,\quad \sum_j\ell_j\le b.
$$

Labels may repeat and the empty list gives zero. Weak convergence uses continuous tests on $Y$. Downward closure uses the measure order. Every mass is at most one by $\ell_j^2/c_j\le\ell_j$ and the constant test one.

Fix $a\in R$, $a\le B<\infty$, and $g>0$. Set $C=B+g$ and assume $R\cap(B,C)=\varnothing$. Define

$$
S=R\cap(B,\infty),\qquad
K=\bigcap_{b\in R}K_D(b),\qquad
K_B=\bigcap_{b\in R,\ b\le B}K_D(b).
$$

Thus $S\subseteq[C,\infty)$. If $C\in R$, it is the first omitted capacity. We retain the same $D$ in both intersections. Write $M$ and $M_B$ for the suprema of $\mu(Y)$ over $K$ and $K_B$. The latter relaxes only row constraints. We make no identification of $M_B^{-1}$ with an amenability constant of a reduced groupoid.

## 2. Sharp bound with a prescribed gap

For every **$x>0$**, write $x=q+t$ with $q=\lfloor x\rfloor$ and $0\le t<1$. Define

$$
\lambda(x)=\frac{q+t^2}{q+t}=1-\frac{t(1-t)}{x}.
$$

For any $b,b_0>0$ the one-row scaling rule gives

$$
\lambda(b/b_0)K_D(b_0)\subseteq K_D(b).
$$

Indeed, take $q$ copies of a list at $b_0$ and one copy with all lengths multiplied by $t$, using $x=b/b_0$. The length is at most $b$ and the mass at each label scales by $\lambda(x)$. The preimage of $K_D(b)$ under this scaling is weakly closed, convex and downward closed, so the rule passes to the hull. For $0<x<1$ there are no full copies and $\lambda(x)=x$.

Put $A(z)=\min_{x\ge z}\lambda(x)$ for $z\ge1$ and $L_g=A(C/a)$. As $a$ is retained, scaling from $a$ to each omitted row and using downward closure gives

$$
L_g K_B\subseteq K\subseteq K_B,\qquad
L_g M_B\le M\le M_B.
$$

For $M_B>0$ define $\kappa=\sup\{u\in[0,1]:uK_B\subseteq K\}$. Then $L_g\le\kappa\le M/M_B$. The uniform bound is a direct corollary of the one-row rule. Section 3 shows that both lower bounds are attained over sequences with the prescribed $a,B,g$, even when $C$ must occur.

Write $z=C/a=k+r$, $k=\lfloor z\rfloor$ and $0\le r<1$. Set

$$
\tau_k=\sqrt{k(k+1)}-k,\qquad
\sigma_k=\tau_{k+1}+\sqrt{k+2}-\sqrt{k+1}.
$$

| Range of $r$ | $L_g$ | All minimizers $x\ge z$ |
|---|---|---|
| $0\le r<\tau_k$ | $2\tau_k$ | $\sqrt{k(k+1)}$ |
| $\tau_k\le r<\sigma_k$ | $(k+r^2)/(k+r)$ | $z$ |
| $r=\sigma_k$ | $2\tau_{k+1}$ | $z$ and $\sqrt{(k+1)(k+2)}$ |
| $\sigma_k<r<1$ | $2\tau_{k+1}$ | $\sqrt{(k+1)(k+2)}$ |

On block $q\ge1$ the derivative is $1-q(q+1)/x^2$. The minima $2\tau_q$ increase strictly with $q$, so only the truncated first block and the next full block matter. On the increasing part of the first block, the switch follows from

$$
(k+r)(\lambda(k+r)-2\tau_{k+1})
=(r-\tau_{k+1})^2-(1-2\tau_{k+1}).
$$

The expression is negative at $\tau_k$ and positive at $1$. Its upper root is $\sigma_k$, with $\tau_k<1/2<\sigma_k<1$.

For the gain over the cutoff without a prescribed gap, let $y=B/a=n+s$ with $n=\lfloor y\rfloor$ and $u=g/a$. When $\tau_n\le s<\sigma_n$ and $s+u\le\sigma_n$, subtraction gives

$$
L_g-A(y)=u\left(1-\frac{n(n+1)}{y(y+u)}\right).
$$

At $s=\tau_n$ the gain is exactly $u^2/(y+u)$. For $s>\tau_n$ in this range it is linear to first order.

## 3. Attainment with the first omitted capacity fixed

Repeat $a$ infinitely often. Include $C$ once and, if needed, one more row $b_*=ax_*$ where $x_*$ is a minimizer in the table. Then $D=\{a\}$, $\min S=C$ and $M_B=1$.

At capacity $b$ the normalized lengths $\ell_j/a$ lie in $[0,1]$ with sum at most $b/a=q+t$. Transfer length from the smaller of two fractional entries to the larger until one hits zero or one. This increases the sum of squares. Iteration leaves at most one fractional entry, giving the maximum $q+t^2$ with $q$ full entries and the remainder $t$. Thus the largest feasible mass at $b$ is $\lambda(b/a)$, and $\kappa=M/M_B=L_g$. If we allow only the single omitted row $C$ in the one-label construction, the ratio is $\lambda(C/a)$, which can exceed $L_g$.

One can add any finite number of infinitely repeated labels $ja$ for distinct integers $j>C/a$. For a mass upper bound, split each slot of label $ja$ and length $\ell$ into $j$ slots of label $a$ and length $\ell/j$. This preserves total length and total mass. Conversely, every added capacity $ja$ admits $\delta_a$. The same sharp example therefore works with arbitrarily many labels.

## 4. Equality for a fixed sequence

Assume $M_B>0$. Intersect the minimizing capacities with the closure of the actual omitted rows in $(0,\infty)$.

$$
F=\{b\in\overline S:\lambda(b/a)=L_g\}.
$$

**Equality criterion.** If $F=\varnothing$, then $M>L_gM_B$. Otherwise put

$$
H_F=\bigcap_{b\in F}K_D(b),\qquad
U_F=\sup_{\nu\in H_F}\nu(Y).
$$

Then

$$
\boxed{M=L_g M_B\quad\Longleftrightarrow\quad U_F=L_g M_B.}
$$

In particular, in the middle interval $C/a=k+r$ with $\tau_k\le r<\sigma_k$, the condition $C\in R$ gives $F=\{C\}$. If also $C\in D$, then $\delta_C\in K_D(C)$, so $U_F=1>L_gM_B$.

**Proof.** The function $\lambda$ is continuous on $(0,\infty)$ and tends to one at infinity. Since $L_g<1$, outside any open neighborhood of $F$ the omitted rows have a uniform bound $\lambda(b/a)\ge c$ for some $L_g<c\le1$. Otherwise a minimizing sequence outside the neighborhood would be bounded and have a subsequence converging to a point of $F$. On retained rows $c\mu$ is feasible for every $\mu\in K_B$ by downward closure. If $F$ is empty this proves strictness.

For $b_i\in S$ tending to $b\in F$, each $\mu\in K$ satisfies $\lambda(b/b_i)\mu\in K_D(b)$. Weak closedness gives $K\subseteq H_F$. Hence $L_gM_B\le M\le U_F$.

Suppose $U_F>L_gM_B$. Choose $\nu\in H_F$ and $0<\rho<1$ with $\rho\nu(Y)>L_gM_B$. Near each $b_0\in F$ we have $\lambda(b/b_0)>\rho$, so $\rho\nu$ works on all rows in the union of these neighborhoods. On all other rows $c\mu$ works as above. Fix one $b_0\in F$. On every row $b\in R$ we have

$$
\lambda(b/b_0)\ge\gamma=\min\{m/b_0,1/2\}>0,
$$

using $\lambda(x)=x$ below one and $\lambda(x)\ge q/(q+1)$ for $q\ge1$. Thus $\gamma\nu\in K$.

Choose $0<\varepsilon<1$ so small that

$$
(1-\varepsilon)L_g/c+\varepsilon\rho/\gamma\le1.
$$

This is possible since $L_g/c<1$. For every $\mu\in K_B$ the measure

$$
(1-\varepsilon)L_g\mu+\varepsilon\rho\nu
$$

is feasible near $F$ by convexity. Elsewhere use the displayed coefficients on $c\mu$ and $\gamma\nu$, placing the balance on zero. Taking suprema gives $M\ge(1-\varepsilon)L_gM_B+\varepsilon\rho\nu(Y)>L_gM_B$. This proves the criterion without assuming a maximizing measure exists.

## 5. Same capacities, different mass ratios

Take $a=1$, $B=3/2$ and $C=8/5$. Here $g=1/10$, $A(B/a)=5/6$ and $L_g=17/20$. In both examples $R=\{1,8/5\}$ and $M_B=1$.

If $1$ occurs infinitely often and $8/5$ once, the one-label example gives $\kappa=M/M_B=17/20$.

If both weights recur infinitely often, put $q=8/5$ and write $\mu=x\delta_1+y\delta_q$. For $w\in\{1,q\}$, apply [inequality (4) of the two-cluster note](06-discrete-pair-groupoid-two-weight-clusters.md) to the slot amplitudes $\ell_j/c_j$ and divide by $w$. Since $c(w)=1/\lambda(w)$ in that note, this gives $x/\lambda(w)+(q/w)y\le1$. The inequality passes to the hull because the label set is finite and the coefficients are positive. The two axis intercepts are attained by light slots of lengths $1,w-1$ and by one heavy slot of length $w$, respectively. Convexity with zero therefore gives exactly the following two row triangles in the nonnegative quadrant

$$
x+\tfrac85 y\le1,\qquad \tfrac{20}{17}x+y\le1.
$$

The retained triangle contains $\delta_1$, so the second inequality forces $\kappa\le17/20$. The uniform bound gives equality. For a probability with heavy-label mass $\theta$, the reciprocal of its largest feasible scale is

$$
\max\{1+3\theta/5,\ 20/17-3\theta/17\}.
$$

The increasing and decreasing lines meet at $\theta=5/22$, where the minimum is $25/22$. The maximizing measure has $(x,y)=(17/25,1/5)$ and saturates both inequalities. Consequently

$$
\boxed{\kappa=17/20<22/25=M/M_B.}
$$

## 6. Which endpoint is open?

If $C\notin R$ and every omitted capacity satisfies $b>C$, then $K_B=K_C$ and the open-endpoint cutoff at $C$ applies. In the middle interval, every such sequence with $M_B>0$ satisfies $M>L_gM_B$. Indeed, either $F$ is empty or distinct omitted capacities approach $C$, forcing $C\in D$ and $U_F=1$. In that interval, one-label examples with a single omitted capacity decreasing to $C$ approach the bound across sequences.

If instead $C\in R$ and one requires that row to be retained, scaling from $C$ also supplies the factor $\lambda(b/C)$ for later rows. In the middle interval this gives a strictly larger uniform factor. Indeed, for $z=C/a$, the function $\max\{\lambda(x),\lambda(x/z)\}$ exceeds $L_g$ everywhere on $[z,\infty)$ because $z$ is the unique minimizer of $\lambda$ there and $\lambda(1)=1$. The function is continuous and tends to one at infinity.

The equality criterion is a written result whose priority has not been established. The mathematical argument and the full English text have passed independent written checks.
