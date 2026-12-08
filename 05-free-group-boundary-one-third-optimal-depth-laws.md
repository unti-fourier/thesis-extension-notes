# Optimal depth laws at the one-third ratio

At test-to-support radius ratio $1/3$, the weak limits of observed depths for asymptotically optimal free group boundary fields are exactly the laws given by optimal densities of the interval problem. There is a continuum of distinct optimal laws with the same masses on all 72 equal subintervals of $[0,3]$. Every optimal density satisfies $\|F\|_\infty\le144/7$.

*Unrefereed work in progress. Lean 4.27.0 verifies the numerical group limit $66/53$ in `OneThirdFullProfileLimit.fullProfile_tendsto_one_third`. The structure of the limiting laws, including recovery, nonuniqueness and the uniform density bound, has been checked independently in writing only. The best uniform bound and the general classification of exact finite-radius minimizers remain open. Priority is unconfirmed.*

## The limiting laws

Fix any sequence of free groups of finite ranks $k_n\ge2$ with their standard symmetric generators, and integer radii $R_n\to\infty$ and $m_n/R_n\to1/3$. At a single index write $B_j=B(e,j)$ for the closed word ball. A continuous boundary field has probability rows $p_\xi$ supported in $B_R$ and extended by zero. Write $\phi_y(h)=p_{hy}(h)$ for its unnormalized source column and $\lambda_g v(h)=v(g^{-1}h)$ for left translation. Its full defect is $D_m(p)=\max\{d_m(p),s_m(p)\}$, where

$$
 d_m(p)=\sup_{g\in B_m,\,\xi}\|p_\xi-\lambda_g p_{g^{-1}\xi}\|_1,\qquad
 s_m(p)=\sup_{g\in B_m,\,y}\|\phi_y-\lambda_g\phi_y\|_1 .
$$

Let $I_n=\inf_pD_{m_n}(p)$ at rank $k_n$ and support radius $R_n$. A sequence is asymptotically optimal if $D_{m_n}(p_n)-I_n\to0$. Draw $\xi$ from the standard uniform boundary law and $z$ from the row $p_{n,\xi}$. Let $P_n$ be the law of $2|\xi\wedge z|/m_n$, where $|\xi\wedge z|$ is the common prefix length. These depths are defined on the tail with $m_n>0$.

For a nonnegative $L^1$ function $F$ on $[0,3]$, extended by zero, put $O_F(a,b)=\int_0^\infty\min\{F(a+t),F(b+t)\}\,dt$. The least overlap over the triangle $a,b\ge0$, $a+b\le2$ can be written using its boundary arms as

$$
 Q(F)=\min_{0\le b\le1}J_F(b),\qquad
 J_F(b)=O_F(2-b,b)=\int_b^{1+2b}\min\{F(x),F(x+2-2b)\}\,dx .
$$

**Theorem.** For the fixed rank and radius sequences, the set of subsequential weak limits of $P_n$, as the asymptotically optimal fields vary, is

$$
 \left\{F\,dx:\ F\in L^1_+([0,3]),\ \int_0^3F=1,\ Q(F)=\theta\right\},
 \qquad \theta=20/53 .
$$

For each such $F$, fields can be chosen on the **entire prescribed sequence** so that $P_n\to F\,dx$ in first Wasserstein distance $W_1$. In particular the same set is obtained by requiring full-sequence weak convergence.

## Equality in the eight-cell certificate

The sharp value over probability densities is $\max_F Q(F)=\theta$. The arm probability $\mu$ in the eight-cell certificate has support $\{0\}\cup[1/4,1/2]$ and satisfies $\int J_f\,d\mu\le\theta\int f$ for every nonnegative integrable $f$ on $[0,3]$. Hence $Q(F)=\theta$ forces $J_F=\theta$ throughout the support of $\mu$, by continuity in $b$ under $L^1$ translation. [Eight-cell certificate and nine-interval optimizer](05-free-group-boundary-one-third-eight-cell-bernstein.md#why-the-two-transports-determine-the-sharp-overlap)

The atom at $b=0$ pairs $x$ with $x+2$ for $0<x<1$. In the certificate's units its endpoint shares on the three successive thirds of $(0,1)$ are $(20,13)$, $(13+A,20-A)$, and $(13,20)$, where $0\le A\le16/3$. Both shares are strictly positive in every pair. At equality the integrated excess of the weighted endpoint averages over their minima is zero. Each excess is nonnegative, so on this atom the endpoints must have equal density almost everywhere. Thus $F(x)=F(x+2)$ for almost every $0<x<1$. Since $J_F(0)=\theta$, the masses of $[0,1]$, $[1,2]$, and $[2,3]$ are $20/53$, $13/53$, and $20/53$, respectively.

## A uniform bound for every optimal density

Every optimal probability density on $[0,3]$ satisfies $\|F\|_\infty\le144/7$. Its essential maximum is attained on a set of Lebesgue measure at least $7/144$.

Multiply the arm probability by $53$, so the allocated endpoint measure is $20\,dx$. Equality forces every endpoint receiving a positive share to attain the smaller of the two density values on almost every edge. If both shares are positive, the values coincide. The same ordering holds for the indicator of every superlevel set $E=\{F>\lambda\}$. Thus the total weight of edges with both endpoints in $E$ equals $20e$, where $e=|E|$.

The atomic arms $b=0,1/3$ have respective weights $33,c=28/3$ and shifts $2,4/3$. In each fiber $x_j=(j+t)/3$, $0<t<1$, their edges form the two paths $(0,6,2,8,4)$ and $(5,1,7,3)$, with successive weights $(33,c,33,c)$ and $(c,33,c)$. For consecutive blocks of one through five vertices the largest internal weights are $0,33,33+c,66+c,66+2c$. The largest weight per vertex is $(66+c)/4=113/6$. Summing over the components selected by $E$ and integrating in $dt/3$ bounds the atomic contribution by $(113/6)e$.

Each moving arm carries $128s^2\,ds$ for $0<s\le1/2$. The shifts $4/3+s/3$ and $4/3-2s/3$ have respective densities $384s^2\le96$ and $192s^2\le48$ on disjoint interiors. The change of variables $y=x+\mathrm{shift}$ therefore bounds the moving edge density in $dx\,dy$ by $96\,\mathbf1_{\{1\le y-x\le3/2\}}$.

On $E$ join $x,y$ when $1\le|x-y|\le3/2$. This graph has no triangle, since two consecutive gaps of at least $1$ give an outer gap of at least $2$. Let $d(x)$ be the measure of the neighbors of $x$ in $E$ and $D=\int_E d(x)\,dx$. Adjacent points have disjoint neighborhoods, so $d(x)+d(y)\le e$ on every edge. Integrating over ordered adjacent pairs gives $2\int_E d(x)^2\,dx\le eD$. Cauchy–Schwarz gives $D^2\le e\int_E d(x)^2\,dx$, hence $D\le e^2/2$. The pairs with $x<y$ have area $D/2\le e^2/4$ and carry at most $24e^2$ in moving edge weight. Consequently

$$
 20e\le(113/6)e+24e^2,\qquad e>0\ \Longrightarrow\ e\ge7/144 .
$$

Since $\int F=1$, every $\lambda\ge0$ with $|E|>0$ satisfies $\lambda e\le1$. This proves the essential bound. Taking superlevel sets with $\lambda$ increasing to $\|F\|_\infty$ gives the stated measure of the maximum set by continuity from above.

## Moving mass inside the fourth band

On the successive intervals of length $1/3$, the reference density $F_*$ has heights $(3/53)(7,6,7,5,2,6,7,6,7)$. It satisfies $Q(F_*)=J_{F_*}(0)=\theta$. Let $C=[1,4/3)$, $\ell=1/48$, and choose $[u-\ell,u+\ell]\subset C$. For $0\le\varepsilon\le1/53$ put

$$
 \psi_u=\mathbf1_{[u-\ell,u)}-\mathbf1_{[u,u+\ell)},\qquad
 F_{\varepsilon,u}=F_*+\varepsilon\psi_u .
$$

This moves mass $\varepsilon/48$ from right to left and keeps the density on $C$ between $14/53$ and $16/53$.

* For $0\le b\le2/3$, the second coordinate ranges over $[2-b,3]$, outside $C$ up to endpoints. Whenever the first coordinate belongs to $C$, its partner is in $[5/3,3]$ and has density at least $18/53$ almost everywhere. The minimum therefore uses the first coordinate wherever the perturbation acts. The change in $J$ is $\varepsilon\int_1^{\min(4/3,1+2b)}\psi_u(x)\,dx\ge0$, since every initial integral of $\psi_u$ is nonnegative. At $b=0$ the change is zero.
* For $2/3\le b\le1$, the nine-interval overlap is at least $44/106$. The change in either direction is at most $2\|\varepsilon\psi_u\|_1=\varepsilon/12\le1/636$. The remaining overlap is at least $263/636>20/53$.

It follows that $Q(F_{\varepsilon,u})=\theta$. With $u=17/16$ the perturbation occupies $[25/24,13/12)$, exactly one eighth of $C$ and also contained in a single eighth of $[0,3]$. All 72 within-band masses and all eight masses on the equal partition of $[0,3]$ agree with those of $F_*$. Yet the mass of $[25/24,17/16)$ increases by $\varepsilon/48$. The eight depth-bin masses can also vary among optimizers. Taking $u=9/8$ moves $\varepsilon/48$ from $[9/8,3/2)$ into $[3/4,9/8)$. The row and column masses of the eight-cell certificate describe its dual transports.

## Necessity on a fixed weakly convergent subsequence

For any asymptotically optimal fields, $D_{m_n}(p_n)\to66/53$. Fix a weakly convergent subsequence of the depth laws and write its limit as $P=f\,dx+\sigma$, with $\sigma$ singular. The group comparison puts $P$ on $[0,3]$ and gives $J_f(b)\ge1-(66/53)/2=\theta$ using its absolutely continuous part alone. The subsequence is fixed before choosing the arms. For almost every arm difference the translated singular parts have zero overlap, and $L^1$ translation continuity extends the density inequality to all arms. [Depth comparison and finite-weight recovery](05-free-group-boundary-full-i-defect-one-third-refined.md#proof-of-the-limit-formula)

Homogeneity of the dual bound gives $\theta\le\int J_f\,d\mu\le\theta\int f\le\theta$. Since $\theta>0$, we get $\int f=1$, $\sigma=0$, and $Q(f)=\theta$. This excludes both atoms and singular continuous mass.

## Recovery of every optimal density

Fix a nonnegative $F\in L^1([0,3])$ of mass one. Set $T=\lfloor R/2\rfloor$, $\delta=3/(T+1)$, and $q=2k-1$. For $0\le i\le T$ take the actual cell masses $w_i=\int_{i\delta}^{(i+1)\delta}F(x)\,dx$ and set $w_i=0$ for $i>T$. They sum to one. For any $H>0$,

$$
 M_T=\max_iw_i\ \le\ H\delta+\int_{\{F>H\}} F(x)\,dx .
$$

First let $\delta\to0$ at fixed $H$, then let $H\to\infty$. Thus $M_T\to0$ for each fixed probability density in $L^1$. For an optimal density, the uniform bound also gives $M_T\le(144/7)\delta$.

Let $v_i(\xi)$ be the length-$i$ prefix and $\pi_\xi z$ the neighbor of $z$ toward the end $\xi$. Give $v_i(\xi)$ mass $w_i$ and split it equally among its $q^T$ descendants away from $\xi$. The resulting row is

$$
 p_\xi(z)=q^{-T}\sum_{i=0}^T w_i\,\mathbf1_{\{\pi_\xi^T z=v_i(\xi)\}} .
$$

It has mass one, is supported in $B_{2T}\subseteq B_R$, and depends only on the first $T+1$ letters of $\xi$. Both defect bounds below apply to this field.

**Range.** For $g\in B_m$ the rays from $e$ and $g$ toward $\xi$ meet after $A,B$ steps with $A+B=|g|$. Before splitting, their overlap is $\sum_{j\ge0}\min(w_{A+j},w_{B+j})\ge O_F(\delta A,\delta B)$ by integration on each cell. Splitting is equivariant and contracts the row difference. Write $\eta=(\delta m-2)_+$ and $\omega_F(h)=\sup_{|s|\le h}\|F(\cdot+s)-F\|_1$. We have $\delta m\to2$. Order the scaled arms as $a\ge b$. If $a+b>2$, shorten $a$ to $a'=2-b$, which is nonnegative once $\delta m\le4$. The excess $a-a'$ is at most $\eta$. The difference $O_F(a',b)-O_F(a,b)$ is at most $\int_0^\infty(F(a'+t)-F(a+t))_+\,dt\le\omega_F(\eta)/2$, since the two translates have equal integral on the line. For $a+b\le2$ the overlap is already at least $Q(F)$. Thus $d_m(p)\le2(1-Q(F))+\omega_F(\eta)$, with $\omega_F(\eta)\to0$ by $L^1$ translation continuity.

**Raw source.** For $c=v_T(y)$, the vertex reached from $h$ after $T$ steps toward $hy$ is $hc$. In the column sum change variables to $u=hc$ and put $y'=c^{-1}y$. A word $u$ of length $i$ contributes $q^{-T}w_i$ precisely when it is a prefix of $uy'$. There is one such word at $i=0$. For $i>0$, avoiding cancellation at the join gives $q$ choices of the last letter and $q$ choices at each preceding step, hence $q^i$ words. Consequently

$$
 \|\phi_y\|_1=q^{-T}\sum_{i=0}^Tq^i w_i,\qquad
 s_m(p)\le2q^{-T}\sum_{i=0}^Tq^i w_i
       \le\frac{2q}{q-1}M_T\le3M_T .
$$

The factor two bounds the difference of a column and its left translate. For $Q(F)=\theta$, these two estimates and $I_n\to2(1-\theta)=66/53$ imply $D_{m_n}(p_n)-I_n\to0$.

**Observed depth.** Draw $X\sim F\,dx$ independently of $\xi$ and let $i$ index its cell. From $v_i(\xi)$ take $T$ steps away from $\xi$, choosing uniformly among the $q$ children at each step. Conditional on $\xi$, the endpoint $z$ has the row $p_\xi$ above. Write $\kappa=|\xi\wedge z|\le i$. For $1\le j\le\min(i,T)$, the event $i-\kappa\ge j$ occurs if and only if the first $j$ steps follow the unique path toward the root. The remaining steps are unrestricted. Its conditional probability given $i,\xi$ is $q^{-j}$, and it is zero for larger $j$. Once the walk leaves the ray it cannot rejoin it. Therefore $\mathbb E(i-\kappa)\le1/(q-1)$. Since $|X-i\delta|\le\delta$, this coupling gives

$$
 W_1(P_n,F\,dx)\le\mathbb E|2\kappa/m-X|
 \le\frac{2}{m(q-1)}+T|2/m-\delta|+\delta\longrightarrow0 .
$$

Here $q\ge3$, $T/m\to3/2$, and $\delta m\to2$. The depth error bound is independent of $F$ and uniform over ranks. The defect estimates use $M_T\to0$ and $\omega_F(\eta)\to0$ for the prescribed density. This realizes each optimal law along the full sequence.
