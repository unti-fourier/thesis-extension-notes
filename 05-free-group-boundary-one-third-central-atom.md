# Residual cuts and a strict upper bound for the central atom at radius ratio one third

For the free-group boundary problem at test-to-support radius ratio $1/3$, every fixed Borel dual $\mu$ at overlap threshold $\theta=20/53$ satisfies

$$
\boxed{\frac{6}{53}\le w=\mu(\{1/3\})<\frac{23}{106}}\,.
$$

The upper bound comes from a cut across three intervals on which a nine-interval density has the same height. Equality would determine the entire arm distribution. An explicit probability density exceeds the threshold for that distribution by $1/44944$.

## The overlap and its contact arms

Give $X=[0,3]$ Lebesgue measure $\lambda$. An arm $b\in[0,1]$ sends $x\in D_b=[b,1+2b]$ to $T_bx=x+2-2b\in[2-b,3]$. A fixed Borel dual at $\theta$ is a Borel probability measure $\mu$ on the arms for which

$$
J_F(b)=\int_{D_b}\min\{F(x),F(T_bx)\}\,dx,\qquad
L_\mu(F)=\int J_F(b)\,d\mu(b)\le\theta\int_X F\,d\lambda
\tag{1}
$$

holds for every nonnegative $F\in L^1(X)$. The same $\mu$ must work for every $F$.

Let $H$ take the successive heights $(7,6,7,5,2,6,7,6,7)$ on the nine intervals of length $1/3$. Its integral is $53/3$. Summing the smaller endpoint heights on cells of length $1/6$ gives

$$
\bigl(6J_H(j/6)\bigr)_{j=0}^6=(40,40,40,40,44,49,66).
$$

Between these knots the interval endpoints and the breakpoints of $H(x)$ and $H(T_bx)$ retain their order, so the overlap is affine there. Its minimum $20/3$ occurs exactly on $[0,1/2]$. Thus $3H/53$ has least overlap $\theta$, and testing (1) at $H$ forces $\mu([0,1/2])=1$ and $L_\mu(H)=\theta\int H$. Small constant perturbations of $H$ of both signs then give $\int(1+b)\,d\mu=3\theta$.

Put $\ell=1/3$, $I=[1/4,\ell)$ and $\rho(u)=1-2u$. Contact also determines the pairing of the arms. On $U=(1,5/3)$ the heights are 5 and 2. Whenever one endpoint of a contact arm lies there, its other endpoint has height at least 6, apart from interval boundaries. Testing bounded perturbations supported in $U$ with both signs gives

$$
k(z)=\int\bigl(\mathbf1_{\{z\le1+2b\}}+
                   \mathbf1_{\{z\ge2-b\}}\bigr)\,d\mu(b)
=\theta\quad\text{for almost every }z\in U .
$$

For $1<z<3/2$ this says $\mu([(z-1)/2,1/2])=\theta$. Taking limits through points of equality at the two ends gives $\mu((0,1/2])=\mu([1/4,1/2])=\theta$. The distributional derivative of $k$ on $U$ is the pushforward of $\mu$ under $b\mapsto2-b$ minus its pushforward under $b\mapsto1+2b$. Since $k$ is constant almost everywhere, the two pushforwards agree on $U$. For any Borel $B\subset I$, the preimage of $1+2B\subset U$ under $b\mapsto1+2b$ is $B$, and its preimage under $b\mapsto2-b$ is $\rho(B)$. Consequently, with $\eta=\mu|_I$ and $P=\eta(I)$,

$$
\mu=\frac{33}{53}\delta_0+w\delta_\ell+\eta+\rho_\#\eta,\qquad
2P+w=\frac{20}{53},\qquad
\int_I(\ell-u)\,d\eta(u)=\frac1{159}.
\tag{2}
$$

The last identity follows by substituting the decomposition into $\int b\,d\mu=7/53$. The endpoint pair $(1/4,1/2)$ is included, and the fixed point $\ell$ is counted once.

## The residual cut criterion

Give the edge set $E=\{(b,x):0\le b\le1,\ x\in D_b\}$ the measure $\nu=(\mu\otimes\lambda)|_E$. Write $p(b,x)=x$ and $q(b,x)=T_bx$. Both endpoint marginals are dominated by $\lambda$ since each $T_b$ is a translation. Values on band boundaries therefore have no effect, even if $\mu$ has atoms.

Assume the contact and moment identities $\mu([0,1/2])=1$ and $\nu(E)=3\theta$. Assign each edge of unequal heights entirely to its lower endpoint. Write $M$ for this forced load, $\tau$ for the measure on the remaining edges and $R$ for their residual capacity.

$$
M=p_\#(\nu|_{\{H(p)<H(q)\}})+q_\#(\nu|_{\{H(q)<H(p)\}}),\qquad
\tau=\nu|_{\{H(p)=H(q)\}},\qquad R=\theta\lambda-M .
$$

Then (1) holds **if and only if** every Borel $A\subset X$ satisfies

$$
\tau\bigl(\{p\in A,\ q\in A\}\bigr)\le R(A).
\tag{3}
$$

It suffices to test Borel subsets of each of the four individual height levels $2,5,6,7$, since the two endpoints of every edge counted by $\tau$ have the same height.

For necessity, test $H+\varepsilon\mathbf1_A$ with $0<\varepsilon<1$. On an unequal-height edge the smaller endpoint still determines the minimum. On an equal-height edge the minimum increases precisely when both endpoints belong to $A$. Subtracting equality at $H$ gives (3). Conversely, (3) implies $0\le R\le\theta\lambda$. Applying it to $\{F>t\}$ and integrating in $t$ bounds the equal-height contribution to $L_\mu(F)$ by $\int F\,dR$. On each remaining edge the minimum of the two $F$ values is bounded above by $F$ at the endpoint of lower $H$ height. These edges contribute at most $\int F\,dM$. Adding gives (1).

The cuts also yield a common measurable allocation. The available shares on equal-height edges form the weak-star compact interval $0\le a\le1$ in $L^\infty(E,\tau)$ with predual $L^1(E,\tau)$. A test $F$ evaluates the allocation with coefficient $F(p)-F(q)\in L^1(\tau)$. The least attainable integral for this test is $\int\min(F(p),F(q))\,d\tau\le\int F\,dR$. If finitely many nonnegative tests admitted no common allocation below their budgets, separation from the negative orthant would yield a nonnegative combination violating that inequality. Compactness gives an allocation for all tests. Its load equals $R$ since $\tau(E)=R(X)$. Conversely, any feasible allocation of all edges has total load $\theta\lambda$. Equality at $H$ forces it to assign every unequal-height edge to the lower endpoint, up to a $\nu$-null set. The companion note treats the finite-arm criterion and a five-arm example. [Measurable endpoint loads and a five-arm counterexample](05-free-group-boundary-one-third-five-arm-capacity.md)

## A cut across the three intervals of height 6

Write $s=2-6u$ and let $\Pi$ be the image of $\eta$ under this map. It has mass $P$ on $(0,1/2]$, and (2) gives $\int s\,d\Pi=2/53$. In coordinates $z=3x$, the small arm $u=(2-s)/6$ has starting interval $[1-s/2,5-s]$ and shift $4+s$. Its partner $v=(1+s)/3$ has starting interval $[1+s,5+2s]$ and shift $4-2s$. Lengths and capacities both acquire the same factor of three.

For an interval $J\subset(1/4,1/2)$ apply (3) to the union of $1+J$, $5+J$ and $7+J$ in these coordinates. Its capacity is $3\theta|J|$. For each $t\in J$, arm $0$ joins $1+t$ to $7+t$, and arm $\ell$ joins $1+t$ to $5+t$. These internal equal-height edges already use $(33/53+w)|J|$. Four families of unequal-height edges also put their entire load in the cut.

| Arm | Oriented edge | Condition | Endpoint receiving the load |
|---|---|---|---|
| $u$ | $1+t-s\ \to\ 5+t$ | $s>t$ | $5+t$ |
| $u$ | $3+t-s\ \to\ 7+t$ | $s>t$ | $7+t$ |
| $v$ | $1+t+2s\ \to\ 5+t$ | $2s>1-t$ | $5+t$ |
| $v$ | $5+t\ \to\ 9+t-2s$ | $2s>t$ | $5+t$ |

The other endpoints lie in unit bands numbered $0,2,2,8$ from the left, all of height 7. In the first row $t>1/4\ge s/2$ ensures that the starting point belongs to the arm's domain. In the last row $5+t<5+2s$ ensures the same. The four families count distinct edges, and each change of endpoint has Jacobian one. Retaining these contributions gives

$$
\frac{33}{53}+w+\frac1{|J|}\int_J\!\int
\left(2\mathbf1_{\{s>t\}}+\mathbf1_{\{2s>1-t\}}+\mathbf1_{\{2s>t\}}\right)d\Pi(s)\,dt
\le 3\theta.
$$

Take $J=(1/4,1/4+\varepsilon)$ and put $t=1/4+\varepsilon r$ with $0<r<1$. The integrand is bounded by 4. Dominated convergence for $dr\,d\Pi$ gives the limiting integrand

$$
g(s)=2\mathbf1_{\{s>1/4\}}+\mathbf1_{\{s\ge3/8\}}+\mathbf1_{\{s>1/8\}} .
$$

The approach from the right includes an atom at $3/8$ in the middle term and excludes atoms at $1/4$ and $1/8$ from the first and last terms. On $(0,1/8]$, $(1/8,1/4]$, $(1/4,3/8)$ and $[3/8,1/2]$ the values of $g$ are $0,1,3,4$. Hence $g(s)\ge12s-2$, with equality only at $1/4$ and $1/2$. Using $\int(12s-2)\,d\Pi=4/53+w$ gives the stronger, distribution-dependent condition

$$
2w+\int\bigl(g(s)-12s+2\bigr)\,d\Pi(s)\le\frac{23}{53}.
\tag{4}
$$

In particular $w\le23/106$. The earlier alternating cut of width $1/12$ gave $w\le608/2703$. Its upper endpoint exceeds the new one by $43/5406$.

## Why the upper endpoint is excluded

At $w=23/106$, (4) forces $\Pi$ to concentrate on $\{1/4,1/2\}$. Its total mass $17/212$ and first moment $2/53$ determine

$$
\Pi(\{1/4\})=\frac1{106},\qquad \Pi(\{1/2\})=\frac{15}{212}.
$$

The corresponding arm pairs are $(7/24,5/12)$ and $(1/4,1/2)$. Together with $0$ and $\ell$ these account for all of $\mu$.

Take $h(x)=(-1)^{\lfloor24x\rfloor}$. Its integral on $X$ is zero. Each of the six shifts is an even number of cells of width $1/24$, so both endpoints of every such edge have the same $h$ value almost everywhere. The interval $D_b$ covers $24+24b$ whole cells starting at index $24b$. Only $b=7/24$ starts at an odd index, and $\int_{D_b}h=-1/24$ there. The other five integrals vanish. Thus $F=3(H-h)/53$ is a positive probability density and

$$
L_\mu(F)-\theta
=-\frac3{53}\int\!\left(\int_{D_b}h(x)\,dx\right)d\mu(b)
=\frac3{53}\,\frac{1}{24\cdot106}
=\frac1{44944}>0 .
$$

This contradicts (1) for the unique arm distribution allowed by equality in (4).

## The lower endpoint and the variational question

For $0<t<\ell$ put $W_t=(\ell,\ell+t)$ and cut $A_t=W_t\cup(W_t+2)$ in the original $x$ coordinate. Both bands have height 6. Every edge of arm $0$ starting in $W_t$ has both endpoints in $A_t$. For a small arm $u\in I$ put $d=2(\ell-u)>0$. If $0<r<\min(t,d)$, the endpoint $\ell+r+2$ has predecessor $1+r-d\in(2/3,1)$ of height 7. The whole load of this edge is forced into $W_t+2$. Criterion (3) therefore gives

$$
\frac{33}{53}+\int_I\frac{\min(t,2(\ell-u))}{t}\,d\eta(u)\le2\theta.
$$

The integrand is bounded by one and tends to one at every $u\in I$. Dominated convergence gives $33/53+P\le2\theta$, hence $w\ge6/53$. If $\mu$ has finite support and $\eta$ has $n$ atoms, (2) implies $n\ge1$. The pairing gives $2n+2$ arm positions including $0$, of which $2n+1$ are positive.

For probability densities let $V=\sup_F\min_b J_F(b)$. Continuity in $b$ follows from continuity of translations in $L^1$ and absolute continuity of the integral on the moving interval $D_b$. Concavity and $L^1$ continuity in $F$, together with weak compactness of the Borel arm probabilities, give $V=\min_\mu\sup_F L_\mu(F)$ by minimax. Since $3H/53$ has least overlap $\theta$, existence of a fixed Borel dual at $\theta$ is equivalent to $V=\theta$. Existence at this threshold, attainability of $w=6/53$, and the exact unrestricted value of the limiting full defect $2(1-V)$ remain open.

Unrefereed work in progress. The arguments and exact fractions were independently checked on paper. Lean verification is outstanding. Priority is undetermined.
