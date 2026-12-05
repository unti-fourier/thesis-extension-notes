# Endpoint mass of near-optimal fields for the critical full $I$-defect on $\partial F_2$

Unrefereed research note in progress, 5 December 2026. The perturbation and its proof have been independently checked on paper. The perturbation has not been verified in Lean.

## The endpoint statistic at fixed tolerance

Let $F_2$ have its standard symmetric generating set, $B_j$ its closed word ball about the identity, and $X=\partial F_2$ its boundary of infinite reduced words. The test radius is $m$, the support radius is $R=2m+1$, and $T=\log R$. All logarithms are natural. An admissible field is a continuous map $p:X\to\operatorname{Prob}(B_R)$. Extend each row by zero to $F_2$. Write $\lambda_g u(v)=u(g^{-1}v)$ and $\phi_y^p(v)=p_{vy}(v)$. The full defect and its optimum are

$$
D_m(p)=\max_{g\in B_m}\max\left\{
\sup_{x\in X}\|p_x-\lambda_g p_{g^{-1}x}\|_1,\,
\sup_{y\in X}\|\phi_y^p-\lambda_g\phi_y^p\|_1
\right\},\qquad I_m=\inf_p D_m(p).
$$

Both norms use counting measure. The second term uses the unnormalized source column of the same field. For a fixed integer $h_0\ge0$ and a Borel probability $\nu$ on $X$, let $\tau_{h_0}(p;\nu)$ be the probability of $|x\wedge v|>m+1+h_0$ when $x$ has law $\nu$ and $v$ has law $p_x$. Here $|x\wedge v|$ is their common prefix length.

**Theorem.** For each fixed $\varepsilon>0$ there are two sequences of admissible fields $v_{0,m},v_{1,m}$ and a constant $\kappa_\varepsilon>0$ such that, for all sufficiently large $m$,

$$
D_m(v_{i,m})\le I_m+\frac{\varepsilon}{T^2}\qquad(i=0,1).
$$

For every fixed $h_0\ge0$ these same fields satisfy

$$
\sup_{\nu\in\operatorname{Prob}(X)}
\left|T\bigl(\tau_{h_0}(v_{1,m};\nu)-\tau_{h_0}(v_{0,m};\nu)\bigr)
-\kappa_\varepsilon\right|\longrightarrow0 .
$$

Thus the boundary probability may be chosen anew at each radius. The convergence asserted for the mixtures concerns their difference.

## Two recovery fields

Set $\ell=\log(3/2)$. Use the following parameter pairs to construct $p_0,p_1$, suppressing their dependence on $m$.

$$
(\beta_0,\gamma_0)=\left(\frac23,\frac1{4\log3}\right),\qquad
(\beta_1,\gamma_1)=\left(\frac13,\frac1{2\log3}\right).
$$

For either pair let $s=\lfloor\gamma\log T\rfloor$, $S=s+1$, $n=m+S$, $K=n-1$, $J=m+1-s$, and $r=S/n$. For large $m$, put

$$
U(t)=\frac2{r+t}+\frac1{\max(1-t,\beta r)} \quad (0\le t\le1),
\qquad Z=\int_0^1 U(t)\,dt
=3\log(n/S)+1+\log(1/\beta)+2\log(1+r).
$$

The prefix row $q_x$ puts $w_i=Z^{-1}\int_{i/n}^{(i+1)/n}U(t)\,dt$ at the length-$i$ prefix of $x$ for $0\le i\le K$. Split each mass equally among the three neighbours pointing away from $x$ and repeat for $J$ steps to obtain $p_x$. Each row has mass one, depends on finitely many letters of $x$, and is supported in $B_{K+J}=B_R$.

**Range over all tests.** The rays from $e$ and $g$ towards $x$ meet after arms of lengths $A,B$ with $A+B=|g|$. Their common vertices, starting with the meeting point, give prefix overlap $O(A,B)=\sum_{j\ge0}\min(w_{A+j},w_{B+j})$, with weights outside the index range set to zero. For a fixed end every vertex has a unique ancestor $J$ steps towards that end. The sets of $3^J$ descendants of distinct ancestors are disjoint, so splitting preserves the counting $\ell^1$ norm of signed row differences. Left translation carries the end and its ancestors together. The range difference after splitting is therefore $2-2O(A,B)$.

Write $a=A/n$, $b=B/n$ and extend $U$ by zero. On each cell, $\min(\int f,\int g)\ge\int\min(f,g)$. Thus $ZO(A,B)\ge\int_0^\infty\min(U(a+t),U(b+t))\,dt$. If $a+b<1-r$, increasing both offsets equally to reach equality discards an initial interval of this nonnegative integral. Order the offsets as $a\ge b$ and, at equality, put $L=1-a=r+b$. On $[0,L/3]$ both densities are at least $1/(L-t)$, and on $[L/3,L]$ both are at least $2/(L+t)$. These inequalities use $\beta r\le2L/3$ and the crossing at $t=L/3$. Hence every test satisfies

$$
ZO(A,B)\ge\int_0^{L/3}\frac{dt}{L-t}
              +\int_{L/3}^{L}\frac{2\,dt}{L+t}=3\ell .
$$

One test bounds the minimum overlap from above. Choose $B\in\{1,2,3\}$ with $3\mid S+B$ and put $A=m-B$. For free generators $a_0,b_0$, the word $g=a_0^A b_0^B$ and end $x=a_0^\infty$ realize these arms. Now $L=(S+B)/n$, there are $S+B$ common cells, and $L/3$ is a cell boundary. Bound each minimum by the long-arm cell on the first third and the short-arm cell on the remaining two thirds. For $L\le1/4$ the corresponding densities are at most $1/(L-t)+4$ and $2/(L+t)+2$. This gives $ZO(A,B)\le3\ell+4L$ for this test.

**Unnormalized source over all tests.** Write $y=u y'$ with $|u|=J$. The ancestor of $v$ towards $vy$ is $vu$ after $J$ steps, so $\phi_y^p(v)=3^{-J}\phi_{y'}^q(vu)$. Exactly $3^i$ reduced words of length $i$ can precede $y'$ without cancellation, including the empty word when $i=0$. Right translation permutes the column coordinates. For every $y,g$ this gives

$$
\|\phi_y^p-\lambda_g\phi_y^p\|_1
\le2\,3^{-J}\sum_{i=0}^K3^i w_i
\le3^{2s}\max_i w_i
\le\frac{(2+1/\beta)3^{2s}}{SZ}.
$$

This tends to zero for both fields, since $3^{2s}\le T$, $Z\sim3T$, and $S\to\infty$. The range defect tends to two. The two range estimates therefore bound the actual full defect by

$$
0\le (2-D_m(p))-\frac{6\ell}{Z}\le \frac{8L}{Z}=o(T^{-2}),
\qquad L=(S+B)/n .
$$

## Endpoint mass and the defect difference

Write $H=m+1+h_0$. A walk starting at depth $i\le H$ cannot enter the part of the tree beyond the edge between the length-$H$ and length-$(H+1)$ prefixes. From $i>H$, it leaves that part precisely when its first $i-H$ steps all return along the prefix and $J\ge i-H$. A turn onto a side branch prevents a later return. Reaching $H$ on the last step counts as leaving. For $K>H$ the tail is therefore the same at every end and has the finite expression

$$
\tau_{h_0}(p;\nu)=\sum_{i=H+1}^{K} w_i-
\sum_{j=1}^{\min(J,K-H)}3^{-j}w_{H+j}.
$$

The last $S$ cells cover $[1-r,1]$, where the integral of $U$ is $1+\log(1/\beta)+2\log(1+r)$. The threshold omits $h_0+2$ of these cells for large $m$. Returns cost at most $\max_i w_i/2$. Since $Z\max_i w_i\le(2+1/\beta)/S$, the difference between that integral and $Z\tau_{h_0}$ tends to zero uniformly in $\nu$.

Let $c_\beta=(1+\log(1/\beta))/3$ and $W=\log\log T$. From $n/R\to1/2$ and $S/\log T\to\gamma$ we obtain $Z/3=T-W-\log(2\gamma)+c_\beta+o(1)$. Combining this with the full defect estimate yields

$$
T\tau_{h_0}(p;\nu)\longrightarrow c_\beta,\qquad
\mathcal R_m(p):=T^2\left(2-D_m(p)-\frac{2\ell}{T}\right)-2\ell W
\longrightarrow2\ell\bigl(\log(2\gamma)-c_\beta\bigr).
$$

In particular, for every sequence of boundary probabilities $(\nu_m)$,

$$
\begin{aligned}
T\bigl(\tau_{h_0}(p_1;\nu_m)-\tau_{h_0}(p_0;\nu_m)\bigr)
   &\longrightarrow \frac{\log2}{3},\\
T^2\bigl(D_m(p_0)-D_m(p_1)\bigr)
   &\longrightarrow \frac{4\ell\log2}{3}.
\end{aligned}
$$

The second field has a larger scaled endpoint tail and a smaller full defect. In particular, $\liminf_m T^2(D_m(p_0)-I_m)\ge4\ell\log2/3$.

## Passing to any fixed tolerance

The earlier second-order estimate bounds the optimal centered remainder
$\mathcal R_m^*=T^2(2-I_m-2\ell/T)-2\ell W$ in absolute value by $160$ for $T\ge65536$. Since $\mathcal R_m^*-\mathcal R_m(p_i)=T^2(D_m(p_i)-I_m)$, one constant $C\ge1$ bounds both scaled optimality gaps for all large $m$. [Second-order estimate, equation (1)](https://github.com/unti-fourier/thesis-extension-notes/blob/2adcd004d1a55122599d5c51cf087dc99a7066da/05-f2-boundary-full-i-defect-critical-second-order.md)

Choose the same admissible $u_m$ for both mixtures with $D_m(u_m)\le I_m+T^{-3}$. For fixed $\varepsilon>0$ let $\theta=\min\{1/2,\varepsilon/(2C)\}$ and $v_{i,m}=(1-\theta)u_m+\theta p_i$. The row and column differences are linear in the field. Convexity of their norms and of the maximum gives, eventually,

$$
T^2(D_m(v_{i,m})-I_m)\le (1-\theta)/T+\theta C\le\varepsilon .
$$

The endpoint probability is linear in the field as well. At each end the $u_m$ contributions cancel exactly, giving the theorem with $\kappa_\varepsilon=\theta\log2/3$. As the tolerance decreases this separation may shrink. The endpoint coefficient for $o(T^{-2})$-accurate fields or exact minimizers, and convergence of $\mathcal R_m^*$, remain open.

Anantharaman–Delaroche’s Example 2.7(4) uses prefix probabilities for boundary amenability. Bardadyn, Kwaśniewski and McKee give the two counting-fibre norms and their maximum in equations (4.5)–(4.6). The fixed-tolerance endpoint comparison here concerns near minimizers of the maximum. A limited check of the primary literature and publicly indexed GitHub, Hexagon and Zenodo material found no matching statement. Priority is undetermined. [Anantharaman–Delaroche (2000 preprint)](https://arxiv.org/html/math/0005014) · [Bardadyn, Kwaśniewski and McKee (2025)](https://arxiv.org/html/2303.09997v4#S4)
