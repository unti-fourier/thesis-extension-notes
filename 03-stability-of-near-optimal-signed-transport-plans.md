# Stability of near-optimal signed transport plans with a product cost

**Work in progress · 2 December 2026.** Unrefereed research note. The proofs have been checked in writing and have no Lean formalization.

A signed transport plan can place positive and negative mass on the same row even when its prescribed marginal gives that row zero mass. For the cost $\int xy\,d|\sigma|$ on positive values, the excess cost bounds how far the negative mass can lie from the pair of smallest admissible values. This estimate identifies the weak-star limits of both Jordan parts. Conversely, every optimizer of the limiting problem is the weak-star limit of feasible plans with vanishing excess cost. The companion note treats the minimum cost and the possible negative masses of optimizers. [Stability of signed transport with a product cost](./03-stability-of-signed-transport-with-product-cost.md)

## A bound on the negative part

Fix a rectangle $R=[c,A]\times[d,B]$ with $0<c\le A$ and $0<d\le B$. Let $K\subset[c,A]$ and $J\subset[d,B]$ be nonempty compact sets, and let $\mu,\nu$ be probabilities on them. A feasible plan is a finite real signed Borel measure $\sigma$ on the full product $K\times J$ with coordinate marginals $\mu,\nu$. Write

$$
C(\sigma)=\int xy\,d|\sigma|,\qquad
V=\min_{\sigma\ {\rm feasible}} C(\sigma),\qquad
\Delta=C(\sigma)-V.
$$

We extend measures by zero to $R$. Weak-star convergence means convergence against every continuous function on $R$, and $\|\sigma\|_{\mathrm{TV}}=|\sigma|(R)$. The product probability is feasible and has cost at most $AB$. Since $C(\sigma)\ge cd\|\sigma\|_{\mathrm{TV}}$, a minimizing sequence has a weak-star convergent subsequence. Its limit preserves the marginals and the closed support constraint. The cost is weak-star lower semicontinuous because it is the total variation norm of the measure $xy\,\sigma$. Thus the minimum exists.

Put $a=\min K$, $b=\min J$ and write the Jordan decomposition as $\sigma=P-N$. Then

$$
\int \bigl[2b(x-a)+2a(y-b)+(x-a)(y-b)\bigr]\,dN
\ \le\ \Delta. \tag{1}
$$

**Proof.** Write $P_X,N_X$ for the first marginals and $P_Y,N_Y$ for the second. Since $P_X=\mu+N_X$, the density $r_X=dN_X/dP_X$ takes values in $[0,1]$. Define $r_Y$ in the same way. Starting at $(x,y)$ under $P$, send $x$ to $a$ with probability $r_X(x)$ and otherwise keep $x$. Independently given $(x,y)$, send $y$ to $b$ with probability $r_Y(y)$ and otherwise keep $y$. The resulting positive measure $P'$ has marginals $\mu+\ell\delta_a,\nu+\ell\delta_b$, where $\ell=N(R)$. Hence $P'-\ell\delta_{(a,b)}$ is feasible.

For each move to $(x',y')$ the product $(x-a)(y-b)$ can only decrease, so $xy-x'y'\ge b(x-x')+a(y-y')$. Integrating shows that the positive cost drops by at least $\int[b(x-a)+a(y-b)]\,dN$. Moving $N$ to $(a,b)$ reduces its cost by a further $\int(xy-ab)\,dN$. As $V\le C(P'-\ell\delta_{(a,b)})\le\int xy\,dP'+\ell ab$, adding the two decreases proves (1).

For $s>0$ and any Borel $E\subset K\cap[a+s,\infty)$, (1) gives

$$
N_X(E)\le\frac{\Delta}{2bs},\qquad
|\sigma|(E\times J)=\mu(E)+2N_X(E)\le\mu(E)+\frac{\Delta}{bs}. \tag{2}
$$

For columns at distance at least $s$ from $b$, the corresponding bounds are $\Delta/(2as)$ and $\nu(E')+\Delta/(as)$ for the column set $E'$. At an exact minimum, (1) forces $N=\ell\delta_{(a,b)}$. This last assertion also follows from equality in the companion note's negative-cost bound $\int xy\,dN\ge ab\ell$. Estimate (2) applies to plans of positive excess cost as well.

## Moving admissible values

Let $K_n,J_n$ be nonempty compact subsets of the same two intervals. Assume $\mu_n\Rightarrow\mu$, $\nu_n\Rightarrow\nu$ and $(a_n,b_n)=(\min K_n,\min J_n)\to(\alpha,\beta)$. The assertion also applies along any subsequence with these limits. Define

$$
K_*=\operatorname{supp}\mu\cup\{\alpha\},\qquad
J_*=\operatorname{supp}\nu\cup\{\beta\},\qquad R_*=K_*\times J_* .
$$

The minima of $K_*,J_*$ are $\alpha,\beta$. Indeed, for each $u<\alpha$ the open half-line $(-\infty,u)$ eventually has zero $\mu_n$-mass and hence zero $\mu$-mass. The same argument applies to $\nu$. Retaining $\alpha$ and $\beta$ permits a limiting minimum to carry zero marginal mass. Denote the minima of the transport problems on $K_n\times J_n$ and $R_*$ by $V_n$ and $V_*$.

**Lower bound and support.** Take feasible plans $\sigma_n$ with $\Delta_n=C(\sigma_n)-V_n\to0$ and write $\sigma_n=P_n-N_n$ in Jordan form. The bound $\|\sigma_n\|_{\mathrm{TV}}\le(AB+\Delta_n)/(cd)$ gives weak-star subsequential compactness of both parts. Take any jointly convergent subsequence, with $P_n\Rightarrow G$ and $N_n\Rightarrow H$. Since $b_n\ge d$ and $a_n\ge c$, (1) implies $\int[(x-a_n)+(y-b_n)]\,dN_n\to0$. The supports satisfy $x\ge a_n$, $y\ge b_n$. Thus replacing the integrand by $|x-\alpha|+|y-\beta|$ changes the integral by at most $(|a_n-\alpha|+|b_n-\beta|)N_n(R)\to0$. It follows that $H=\ell\delta_{(\alpha,\beta)}$ for some $\ell\ge0$.

Taking marginals gives $G_X=\mu+\ell\delta_\alpha$ and $G_Y=\nu+\ell\delta_\beta$. Positivity therefore puts all of $G$ on $R_*$. The signed plan $G-H$ is feasible there, and continuity of $xy$ on $R$ gives

$$
 V_*\le C(G-H)\le\int xy\,d(G+H)=\lim C(\sigma_n)
$$

along this subsequence. Applying this argument to minimizers along a subsequence realizing $\liminf V_n$ yields $V_*\le\liminf V_n$.

## Recovery of a prescribed limiting optimizer

Choose any optimizer $\sigma_*$ on $R_*$. By (1), its Jordan decomposition is $G-\ell\delta_{(\alpha,\beta)}$. Thus $G(R)=1+\ell$ and its marginals are $\mu+\ell\delta_\alpha$ and $\nu+\ell\delta_\beta$. We construct a positive $G_n$ with marginals $\mu_n+\ell\delta_{a_n}$ and $\nu_n+\ell\delta_{b_n}$ that converges to this particular $G$.

On the left axis, couple the old and new marginals of mass $1+\ell$ by their increasing quantiles at the same Lebesgue rank $u\in(0,1+\ell)$. Both quantiles equal their respective minima on the first $\ell$ units of rank, even if a minimum already carries an atom. For $u>\ell$ they are the quantiles of $\mu,\mu_n$ at rank $u-\ell$. Thus the integrated displacement is

$$
 \ell|\alpha-a_n|+\int_0^1 |Q_\mu(u)-Q_{\mu_n}(u)|\,du\ \longrightarrow\ 0.
$$

Here $Q_\mu$ is the increasing quantile and $F_\mu$ the distribution function. The last integral equals $\int_c^A|F_\mu(t)-F_{\mu_n}(t)|\,dt$, since the ranks whose two values straddle a threshold $t$ have length $|F_\mu(t)-F_{\mu_n}(t)|$. Weak convergence gives convergence at every continuity point of $F_\mu$, so bounded convergence applies. The same argument works on the right axis.

Disintegrate each of these two one-dimensional couplings over its old coordinate to obtain probability kernels. Such conditional distributions exist on compact real intervals. Given $(x,y)$ under $G$, apply the kernels independently to $x$ and $y$ and call the resulting measure $G_n$. Its marginals are the prescribed positive marginals and hence it is supported on $K_n\times J_n$. In the induced coupling of $G$ and $G_n$, the integrated sum of the coordinate displacements tends to zero by the two estimates above. Uniform continuity of each test function on $R$ then gives $G_n\Rightarrow G$.

Put $\eta_n=G_n-\ell\delta_{(a_n,b_n)}$. Subtraction restores exactly the marginals $\mu_n,\nu_n$ and gives $\eta_n\Rightarrow\sigma_*$. Allowing for cancellation at the new corner gives

$$
 V_n\ \le\ C(\eta_n)\ \le\ \int xy\,dG_n+\ell a_nb_n
 \ \longrightarrow\ \int xy\,dG+\ell\alpha\beta=V_* .
$$

Together with the lower bound this proves $V_n\to V_*$ and $C(\eta_n)-V_n\to0$ for the sequence recovering the prescribed $\sigma_*$. The construction allows $C(\eta_n)>V_n$ at finite stages.

## Limits of the Jordan parts

Return to any near-optimal sequence and any subsequence on which $\sigma_n\Rightarrow\sigma$. For every joint subsequential limit $G,H$ of its Jordan parts, the lower-bound argument gives $\sigma=G-H$ on $R_*$ and $H=\ell\delta_{(\alpha,\beta)}$. The value convergence just proved gives $\int xy\,d(G+H)=V_*$. The common mass of $G$ and $H$ is $v=\min\{G(\{(\alpha,\beta)\}),\ell\}$. Cancelling it in the Jordan decomposition gives

$$
 V_*\le C(\sigma)=V_*-2\alpha\beta\,v .
$$

As $\alpha\beta>0$, we have $v=0$. The limit $\sigma$ is optimal, and every such pair of limits equals $(\sigma^+,\sigma^-)$. Sequential weak-star compactness of the positive measures with a common mass bound now gives $\sigma_n^+\Rightarrow\sigma^+$ and $\sigma_n^-\Rightarrow\sigma^-$ along the entire subsequence on which the plans converge. In particular $|\sigma_n|\Rightarrow|\sigma|$ there. The argument uses convergence of the two minima and of the two marginal laws.

## A weak-star limit at total variation distance four

Let $0<h_n<1/2$ decrease to zero. Take $K_n=\{1,1+h_n,2,3\}$, $J_n=\{1,2,3\}$ and $\mu_n=\nu_n=\delta_3$. The plan

$$
 \sigma_*=\delta_{(1,3)}+\delta_{(3,1)}-\delta_{(1,1)}
$$

has cost $7$. To certify optimality, put $\phi(t)=2t-5/2$. On $[1,3]^2$, $xy-\phi(x)-\phi(y)=(x-2)(y-2)+1\ge0$ and $xy+\phi(x)+\phi(y)=(x+2)(y+2)-9\ge0$. Every feasible signed plan therefore costs at least $\int(\phi(x)+\phi(y))\,d\sigma=2\phi(3)=7$. Thus $V_n=V_*=7$.

Move the row at $1$ in $\sigma_*$ to $1+h_n$. The resulting plan

$$
 \sigma_n=\delta_{(1+h_n,3)}+\delta_{(3,1)}-\delta_{(1+h_n,1)}
$$

has the same marginals and cost $7+4h_n$. Its Jordan parts converge weak-star to those of $\sigma_*$. In $\sigma_n-\sigma_*$ the atom at $(3,1)$ cancels, leaving four distinct atoms of absolute mass one. Hence $\|\sigma_n-\sigma_*\|_{\mathrm{TV}}=4$ for every $n$. The row at $1+h_n$ has zero marginal mass and variation two, exactly the phenomenon allowed by (2) at distances tending to zero.

## Relation to earlier work

In the terminology of Eckstein and Nutz (2022), $G_n/(1+\ell)$ is a *shadow* of $G/(1+\ell)$. Their Definition 3.1 constructs it from the coordinate kernels. For the sum metric on the product, Lemma 3.2 gives its $W_1$ distance from the original coupling as the sum of the two marginal $W_1$ distances. Remark 3.8 uses shadows as recovery sequences for their regularized transport functional. Here the signed steps are (1), which identifies the limiting negative part, and subtraction of its mass at the new corner. Bogachev and Popova also give a perturbation estimate for a prescribed positive coupling in Theorem 3.1 of their author version. [Eckstein–Nutz, author version](https://arxiv.org/abs/2110.06798v3) · [Eckstein–Nutz, journal publication](https://doi.org/10.1137/21M145505X) · [Bogachev–Popova, author version](https://arxiv.org/abs/2111.13014)

Fixed probability marginals with a signed or complex transport plan occur in Lev and Ortega-Cerdà (2016) for the distance cost, and in Carroll, Massaneda and Ortega-Cerdà (2020, Proposition 1) for $|x-y|^p$ on $[0,1]$ with $p>1$. Here $xy\ge cd$ controls the total variation of near-optimal plans. Each unit of common mass that cancels at the limiting corner lowers the cost by $2\alpha\beta$. [Lev–Ortega-Cerdà](https://arxiv.org/abs/1210.8059) · [Carroll–Massaneda–Ortega-Cerdà](https://arxiv.org/abs/2003.03165v3)

A limited search of primary papers, public GitHub notes and README files, the Hexagon catalog, and Zenodo records on 2 December 2026 found no statement combining (1) with recovery for every optimizer on the augmented limiting ranges. Priority remains unverified.
