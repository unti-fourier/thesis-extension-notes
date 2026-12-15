# Budget recovery from pointwise reduced-cost bounds

*Research note in progress. Unrefereed. This is neither a paper nor a preprint. Priority is unconfirmed.*

The [polynomial-cost modulus criterion](03-budget-recovery-with-a-prescribed-modulus-of-continuity.md) constructs two paths on frozen optimal faces. Here we take two feasible paths as input and compare their costs using residuals. At each sufficiently small positive time we ask for at least one full-cost minimizer satisfying a lower bound on its own support. No mass bound on these input minimizers is needed. The key step is to shrink that particular support before comparing costs.

## A criterion for a prescribed endpoint

Fix a finite real matrix $A$ of arbitrary rank, an integer $d\ge1$ and $T>0$. Write

$$
P_t=\{y\ge0\mid Ay=b(t)\},\qquad c_t=f_t+t^d h,\qquad
H(y)=h^\top y,\qquad V_t=\inf_{y\in P_t} c_t^\top y.
$$

The vector $h$ is fixed. We call $\ell_t(y)=f_t^\top y$ the truncated cost and impose no polynomial form on $f_t$. The infimum uses the full feasible set. Only its values at zero and for sufficiently small positive times will be needed. Write $S(y)=\{i\mid y_i>0\}$ for nonnegative $y$.

Let $\omega$ be nondecreasing on $[0,T)$, with $\omega(0)=\lim_{t\downarrow0}\omega(t)=0$ and $\omega(a+r)\le\omega(a)+\omega(r)$ for $a,r\ge0$ with $a+r<T$. Suppose $u_t,z_t\in P_t$ for every $0\le t<T$, with $u_0=q$, $z_0=v$ and $g=H(q)-H(v)>0$. For $p=u,z$ assume

$$
\|p_t-p_r\|_2\le L_p\omega(|t-r|)\qquad(0\le t,r<T).
$$

At zero assume $f_0-A^\top\pi_0\ge0$ with equality on $S(q)$. The remaining hypotheses hold for **every sufficiently small positive** $t$. All bounds use fixed finite nonnegative constants.

Assume $\|b(t)\|_\infty\le B_b$. For $p=f,c$, put $\rho_p(t)=p_t-A^\top\pi_p(t)$ and $\varepsilon_p(t)=L_p t^d\omega(t)$. The reduced costs must satisfy

$$
\begin{aligned}
\rho_f(t)_i &\ge -\varepsilon_f(t) &&\text{for every column }i,\\
\rho_f(t)_i &\le  \varepsilon_f(t) &&\text{on }S(u_t)\cup S(z_t),\\
\rho_c(t)_i &\le  \varepsilon_c(t) &&\text{on }S(z_t).
\end{aligned}
$$

Finally, for each such $t$ assume there is a $w_t\in\arg\min_{y\in P_t}c_t^\top y$ with $\rho_c(t)_i\ge-\varepsilon_c(t)$ on $S(w_t)$.

Both full-cost bounds use **the same** $\pi_c(t)$ and $\varepsilon_c(t)$. The multipliers may vary with time. The existence of $w_t$ is pointwise. No continuous or measurable selection of minimizers is required.

**Theorem.** For any real-valued slack $s$, the following are equivalent.

1. For some $0<R<T$ there is a path $x$ with $x_0=q$ and a finite $L_x\ge0$ such that
   $$
   x_t\in P_t,\qquad c_t^\top x_t-V_t\le s(t)\qquad(0\le t\le R),
   $$
   and $\|x_t-x_r\|_2\le L_x\omega(|t-r|)$ for all $t,r\in[0,R]$.
2. With $a_+=\max(a,0)$,
   $$
   s(0)\ge0,\qquad \left(g-\frac{s(t)}{t^d}\right)_+=O(\omega(t))\qquad(t\downarrow0).
   $$

The path $x$ has no support restriction. The slack may be discontinuous, and $s(t)/t^d$ need not converge.

## Why a pointwise minimizer suffices

Fix a small $t>0$. If the columns on $S(w_t)$ are dependent, choose a nonzero kernel vector supported there. Both signs give feasible small steps, so optimality forces zero cost slope. Orient the vector to have a negative entry and move up to the first coordinate that reaches zero. Repetition gives a minimizer $y_t$ on independent columns with $S(y_t)\subseteq S(w_t)$. The same residual lower bound survives on every remaining coordinate. Equality of objective values alone fixes the scalar $\rho_c(t)^\top y_t$ and gives no control over which coordinates survive.

For each independent column set $S$ choose a left inverse $D_S$ of $A_S$ once. With $m(y)=\sum_i y_i$, set

$$
C_A=\max\Bigl(\{0\}\cup\{\|\mathbf{1}^\top D_S\|_1\mid S\text{ independent and nonempty}\}\Bigr).
$$

On $S=S(y_t)$ we have $(y_t)_S=D_S b(t)$, hence $m(y_t)\le C_A B_b$. Empty support gives zero mass directly. This single constant works through arbitrary support changes. The feasible sets themselves may be unbounded.

For any two points $a,b'$ in the same fibre the multiplier term cancels. Thus an upper bound $\varepsilon_p$ on $S(a)$ and a lower bound $-\varepsilon_p$ on $S(b')$ give

$$
p_t^\top(a-b')=\rho_p(t)^\top(a-b')\le\varepsilon_p(t)\bigl(m(a)+m(b')\bigr).
$$

The endpoint bounds on $u,z$ give locally bounded masses. Choose $M$ bounding these and $m(y_t)$ on a common short interval. At zero the dual certificate gives $V_0=f_0^\top q$.

**Necessity.** Any path in 1 also has locally bounded mass. Let $M'$ bound the masses of $x_t,z_t$ there. Apply the $f$ comparison to $(z_t,x_t)$ and use $V_t\le c_t^\top z_t$. For small $t>0$,

$$
\frac{s(t)}{t^d}\ge H(x_t)-H(z_t)-2M'L_f\omega(t)
\ge g-\bigl(\|h\|_2(L_x+L_z)+2M'L_f\bigr)\omega(t).
$$

At zero the budget gives $s(0)\ge0$.

**Sufficiency.** Write $w=\omega(t)$ and choose $B\ge0$ bounding the shortfall by $Bw$. The $f$ comparison on $(u_t,z_t)$ and the $c$ comparison on $(z_t,y_t)$ yield

$$
\frac{c_t^\top(u_t-z_t)}{t^d}\le g+aw,\qquad
\frac{c_t^\top z_t-V_t}{t^d}\le 2ML_c w,\qquad
a=2ML_f+\|h\|_2(L_u+L_z).
$$

Set $K=(a+B+2ML_c)/g$. Choose $0<R<T$ so all positive-time estimates hold on $(0,R]$ and $K\omega(R)\le1$. The feasible mixture $x_t=(1-Kw)u_t+Kwz_t$ starts at $q$. For $0<t\le R$,

$$
\frac{c_t^\top x_t-V_t-s(t)}{t^d}
\le 2ML_c w+(1-Kw)(g+aw)-g+Bw=-Kaw^2\le0.
$$

At zero use $s(0)\ge0$. Since $|\omega(t)-\omega(r)|\le\omega(|t-r|)$, taking differences of the mixture gives
$L_x=\max(L_u,L_z)+K(\|v-q\|_2+(L_u+L_z)\omega(R))$. This proof never divides by $\omega(t)$. The point $y_t$ is used only for the cost comparison and never enters the mixture.

## Which support condition matters?

Suppose the upper bounds for $f$ and $c$ are certified on fixed sets $Z$ and $W$, respectively. It suffices to have $S(u_t)\subseteq Z$ and $S(z_t)\subseteq W\subseteq Z$. The direct support requirements for these upper bounds are $S(u_t)\subseteq Z$ and $S(z_t)\subseteq W\cap Z$. Unused columns need no nesting. The witness $w_t$ has its own lower-bound condition.

**Two columns.** The following counterexample shows what fails if one checks only $S(z_t)\subseteq W$ and drops the truncated upper bound there. Take $A=(1,1)$, $b(t)=1$, $Z=\{1\}$, $W=\{2\}$, $u_t=q=e_1$, $z_t=v=e_2$, $d=1$, $\omega(t)=t$, $h=e_1$ and $f_t=(0,t/2)$. With $\pi_0=\pi_f(t)=0$ and $\pi_c(t)=t/2$, the residuals are $(0,t/2)$ and $(t/2,0)$. All the remaining bounds hold with $L_f=L_c=0$ and $w_t=e_2$. Here $c_t=(t,t/2)$ and $V_t=t/2$. The slack $s(t)=t/2$ allows the constant path $q$, yet $g=1$ gives a shortfall of $1/2$ for every $t>0$. The missing comparison is $f_t^\top(z_t-q)=t/2$, which is not $O(t^2)$. Thus necessity can fail.

**Why the full-cost upper bound is separate.** Take $A=(1,1,1)$, $b(t)=1$, $f_t=0$, $h=(2,1,0)$, $u_t=q=e_1$, $z_t=v=e_2$, $d=1$ and $\omega(t)=t$. The minimizer $e_3$ satisfies the lower bound with multiplier zero. To satisfy both full-cost bounds one would need $t-L_ct^2\le\pi_c(t)\le L_ct^2$, impossible near zero. With $s(t)=t$ the shortfall vanishes, but the budget forces $2x_1(t)+x_2(t)\le1$ at positive times, ruling out convergence to $q$. Thus sufficiency can also fail if its reference bound is dropped.

## Verification and scope

Lean 4.27.0 checked the equivalence as `StandardFormLP.PolynomialBudget.explicit_paths_reduced_cost_budget_iff_of_pointwise_minimizers` in `PointwiseResidualBudgetIff`. It combines the support-preserving mass bound with the bounded-witness criterion. The recorded axioms are `propext`, `Classical.choice` and `Quot.sound`. The fixed-set interpretation and both examples are written checks.

The declaration takes the right-hand-side bound explicitly. On paper it also follows from $b(t)=Au_t$ and the estimate at $0$ for $u$. Constructing both input paths and finding multipliers and a minimizer satisfying the stated residual bounds remain separate tasks. Nonnegative cost on recession directions alone gives no such residual estimates for a specified multiplier.
