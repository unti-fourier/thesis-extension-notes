# Saturated sets and the critical exponent for overlap certificates

For a fixed average overlap, a uniform deficit in the atomic edge weight on small sets and a square-integrable density for the remaining edges give a common $L^\infty$ bound on all maximizing probability densities. The sharp bound is the reciprocal of the infimum of the measures of the positive-measure saturated sets. Below $L^2$, a single kernel belonging to every $L^p$ with $1<p<2$ can admit an essentially unbounded optimizer.

The motivating example is the interval problem at ratio $1/3$, where the geometry of the moving edges gives the explicit upper estimate $144/7$. [Optimal depth laws at the one-third ratio](05-free-group-boundary-one-third-optimal-depth-laws.md#a-uniform-bound-for-every-optimal-density)

*Unrefereed work in progress. The critical estimate and the examples have independent written checks. The proofs in this supplement remain unformalized in Lean. Priority is unassessed.*

## The sharp bound for a fixed average

Let $(X,\nu)$ be a measure space with $0<\nu(X)<\infty$, and let $\Lambda$ be a finite positive measure on $X^2$ whose two coordinate marginals are absolutely continuous with respect to $\nu$. Write $\pi_1,\pi_2$ for the coordinate projections. Suppose a measurable share $a:X^2\to[0,1]$ allocates each edge to its endpoints with constant total density $c>0$.

$$
 (\pi_1)_\#(a\Lambda)+(\pi_2)_\#((1-a)\Lambda)=c\nu .
$$

For $F\in L^1_+(\nu)$ put $J_\Lambda(F)=\int_{X^2}\min(F(x),F(y))\,d\Lambda$. For measurable $E\subseteq X$ write $B(E)=\Lambda(E\times E)$. The weighted average of the two endpoint values bounds their minimum, so $J_\Lambda(F)\le c\int F\,d\nu$ and $B(E)\le c\nu(E)$. Call $E$ *saturated* when the latter inequality is an equality. The full space is saturated since $\Lambda(X^2)=c\nu(X)$, and the constant density $1/\nu(X)$ attains $c$.

**Proposition.** Let $\rho_\Lambda=\inf\{\nu(E):\nu(E)>0,\ B(E)=c\nu(E)\}$. With $1/0=+\infty$,

$$
 \sup\left\{\|F\|_\infty:F\ge0,\ \int F\,d\nu=1,\ J_\Lambda(F)=c\right\}
 =\frac{1}{\rho_\Lambda}.
$$

At equality the endpoint average exceeds the minimum by a nonnegative function of integral zero. Almost every edge therefore assigns positive weight only to endpoints attaining the smaller value. The same ordering holds after applying $r\mapsto\mathbf1_{\{r>t\}}$, so **every** superlevel set $E_t=\{F>t\}$, $t\ge0$, is saturated. Conversely, saturation for almost every $t$ implies equality for $F$ by integrating $B(E_t)$ in $t$.

For a saturating probability density, $0\le t<\|F\|_\infty$ gives $\nu(E_t)>0$ and $t\rho_\Lambda\le t\nu(E_t)\le1$. This proves the upper estimate when $\rho_\Lambda>0$. For the reverse estimate take **any** positive-measure saturated $E$. Its normalized indicator $F_E=\mathbf1_E/\nu(E)$ has $J_\Lambda(F_E)=B(E)/\nu(E)=c$ and $\|F_E\|_\infty=1/\nu(E)$. Sets with measures tending to the infimum give the claimed sharp bound, including the case $\rho_\Lambda=0$. When $\rho_\Lambda>0$, continuity from above as $t$ increases to $\|F\|_\infty$ also gives $\nu\{F=\|F\|_\infty\}\ge\rho_\Lambda$.

**Scope for a maximin.** Suppose a probability on a family of tests $J_u$ has average $J_\Lambda$ and put $Q(F)=\inf_u J_u(F)$. If $Q(F)=c$ for a probability density, then $J_\Lambda(F)=c$, so the upper estimate applies. Sharpness for $Q$ requires a separate all-test argument. In particular, to use the same indicator proof one must find saturated sets $E$ approaching $\rho_\Lambda$ for which $J_u(F_E)\ge c$ for **every** $u$. Saturation alone specifies their average.

## A small-set gap and the critical estimate

Write $\Lambda=A+k\nu^2$ with $A\ge0$, $k\ge0$ and $\nu^2=\nu\otimes\nu$. The measure $A$ can include the graphs of atomic test parameters. Assume there are $0<r_0\le\nu(X)$ and $0<\gamma\le c$ such that $A(E\times E)\le(c-\gamma)\nu(E)$ whenever $0<\nu(E)\le r_0$. Every saturated set in this range, of measure $e$, must satisfy

$$
 \gamma e\le\int_{E\times E}k\,d\nu^2 .
$$

For $2<p<\infty$, Hölder bounds the integral by $\|k\|_p e^{2-2/p}$. Thus $\rho_\Lambda\ge\min\{r_0,(\gamma/\|k\|_p)^{p/(p-2)}\}$, with lower bound $r_0$ if $k=0$.

At $p=2$ put $\omega_k(s)=\sup_{\nu^2(D)\le s}\|k\mathbf1_D\|_2$. Absolute continuity of the integral of $k^2$ gives $\omega_k(s)\to0$ as $s\downarrow0$. Since $\nu^2(E\times E)=e^2$, Cauchy–Schwarz bounds the integral by $e\,\omega_k(e^2)$. Choose $0<r\le r_0$ with $\omega_k(r^2)<\gamma$. Every positive-measure saturated set has measure greater than $r$, and the proposition gives $\|F\|_\infty\le1/r$ for all saturating probability densities. The same choice works across a family with common $r_0,\gamma$ if the integrals of the squared kernels are uniformly absolutely continuous.

## Examples that distinguish the hypotheses

Partition $[0,1)$ into half-open intervals $I_n$ of lengths $\ell_n>0$ and use Lebesgue measure. For $0\le u<1$ let $T_u$ translate each $I_n$ cyclically by $u\ell_n$. Take $J_u(F)=\int\min(F(x),F(T_u x))\,dx$ and average with arm probability $(\delta_{1/2}+du)/2$. The half-turn gives one graph measure. A uniform $u$ sends each fixed $x\in I_n$ uniformly across its interval. Hence

$$
 A=\tfrac12(\mathrm{id},T_{1/2})_\#dx,\qquad
 k(x,y)=\tfrac12\sum_n\ell_n^{-1}\mathbf1_{I_n\times I_n}(x,y),\qquad
 \|k\|_p^p=2^{-p}\sum_n\ell_n^{\,2-p}.
$$

Both marginals equal $dx$. Equal endpoint shares give $c=1$, and $A(E\times E)\le |E|/2$ gives $r_0=1$, $\gamma=1/2$. Each test has $J_u(F)\le1$ for probability densities. A density constant on each interval attains $1$ on every test.

**Dependence on the kernel at $p=2$.** With two intervals of lengths $\varepsilon$ and $1-\varepsilon$, the squared norm is always $\|k\|_2^2=1/2$. The normalized indicator of the first interval is optimal and has height $1/\varepsilon$. Thus the optimal heights across these certificates are unbounded even with $c,\gamma,r_0,\nu(X)$ and $\|k\|_2$ fixed.

**A single kernel below $p=2$.** Take $\ell_n=2^{-n}$ for $n\ge1$. The kernel belongs to every $L^p$ with $1<p<2$. The density $F|_{I_n}=n/2$ has mass $\frac12\sum_{n\ge1}n2^{-n}=1$ and infinite essential supremum. It attains the maximin since all tests preserve each interval.

**Loss of uniformity in the gap.** On the same dyadic partition put $\ell(x)=\ell_n$ on $I_n$. Replace $A$ by $(\mathrm{id},T_{1/2})_\#((1-\ell(x))\,dx)$ and take $k=\sum_n\mathbf1_{I_n\times I_n}\le1$. Each marginal of the new edge measure is still $dx$. For every $|E|>0$,

$$
 A(E\times E)\le\sum_n(1-\ell_n)|E\cap I_n|<|E|.
$$

On $E=I_n$ the relative deficit is exactly $\ell_n$, tending to zero. The same unbounded probability density takes equal values at both ends of every edge within each interval, so it saturates this modified average even with a bounded kernel.
