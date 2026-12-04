# The finite-radius critical gap for the full $I$-defect on free group boundaries

*Unrefereed work in progress, 3 December 2026. The proof has been independently checked in writing. The Lean verification of (1) and the first-order limits is recorded below (4 December 2026).*

Let $R$ be the support radius and $m$ the test radius. As $m/R$ approaches $1/2$ from below, the gap between the optimal defect and $2$ is asymptotic to $2\log(3/2)/\log(R/(R-2m))$. This holds even when $R=2m+1$, along every sequence of finite free group ranks at least two.

## The finite-radius estimate

Give $F_k$ its standard symmetric generating set, let $B_j=B(e,j)$ be the closed word ball, and write $X=\partial F_k$ for the boundary of infinite reduced words. A continuous field $p:X\to\operatorname{Prob}(B_R)$ has probability rows $p_x$, extended by zero to $F_k$. Its **unnormalized source column** at $y$ is $\phi_y(v)=p_{vy}(v)$. With $(\lambda_g u)(v)=u(g^{-1}v)$ and the full $\ell^1$ norm, set
$$
E_m(p)=\max_{g\in B_m}\max\left\{
   \sup_{x\in X}\|p_x-\lambda_gp_{g^{-1}x}\|_1,\,
   \sup_{y\in X}\|\phi_y-\lambda_g\phi_y\|_1
\right\},\qquad I_m^{(k)}(R)=\inf_p E_m(p).
$$

**Theorem.** Let $k\ge2$ be any finite rank and let $R,m$ be integers with $m\ge1$ and $d=R-2m\ge1$. Put $T=\log(R/d)$ and $\ell=\log(3/2)$, using natural logarithms. As $T\to\infty$,
$$
2-I_m^{(k)}(R)
=\frac{2\ell}{T}
 +O\!\left(\frac{1+\log\!\bigl(1+\log(T+2)/d\bigr)}{T^2}\right). \tag{1}
$$
Both the implicit constant and the threshold for $T$ are independent of $R,m,k$. In particular, for every integer sequence with $R_n\to\infty$, $1\le d_n=R_n-2m_n=o(R_n)$, and any sequence of finite ranks $k_n\ge2$,
$$
\log(R_n/d_n)\bigl(2-I_{m_n}^{(k_n)}(R_n)\bigr)\longrightarrow 2\log(3/2).
$$

- At $d=1$, the support radius is $R=2m+1$ and $T=\log R$. The leading coefficient is exact. Whether the remainder is $O(T^{-2})$ in this case remains open.
- If $d\ge c\log(T+2)$ eventually for a fixed $c>0$, the remainder is $O_c(T^{-2})$. This is a sufficient condition. The coefficient of a second-order term is undetermined.

**Lean verification of (1) and the first-order limits.** In the namespace `CriticalFullDefectJointLimit`, `critical_full_gap` gives the following explicit bounds for $T\ge64$, with the infimum taken over all continuous fields and with the unnormalized source column defined above.
$$
-\frac{7}{6T^2}
\;\le\; 2-I_m^{(k)}(R)-\frac{2\ell}{T}
\;\le\; \frac{37}{T^2}\left(1+\log\!\left(1+\frac{\log(T+2)}{d}\right)\right).
$$
`rank_uniform_critical_limit` proves the displayed sequence limit for arbitrary ranks $k_n\ge2$. `depth_one_first_order` proves its $d=1$ specialization. Lean 4.27.0 checked these declarations in a single file on one thread, with exit code 0. Their transitive axiom dependencies are `propext`, `Classical.choice`, and `Quot.sound`.

The fixed-ratio theorem at $\rho=1/2$ gives convergence of the finite-radius infima to $2$. The critical supplement computes the coefficient for the limiting function $\Gamma(\rho)$ as $\rho\uparrow1/2$. Passing to (1) requires estimates at the varying ratio $m/R$ before taking either limit. The argument below uses cell integrals for one bound and disjoint intervals of integer depths for the other. [Fixed-ratio theorem](05-free-group-boundary-full-i-defect-all-fixed-ratios.md) · [Critical coefficient of the limiting function](05-free-group-boundary-full-i-defect-ratio-continuity.md)

## A boundary field giving the lower bound on the gap

Set $r=d/R$, so $1-r=2m/R$. Use the probability density
$$
F_r(y)=\frac1Z\left(\frac{2}{r+y}+\frac1{\max\{1-y,\,2r/3\}}\right)
\quad(0\le y\le1),\qquad
Z=3T+1+\ell+2\log(1+r),
$$
extended by zero. For all $a,b\ge0$ with $a+b\le1-r$, its overlap
$O_{F_r}(a,b)=\int_0^\infty\min\{F_r(a+x),F_r(b+x)\}\,dx$ is at least $3\ell/Z$. Indeed, increasing both arms by the same amount only drops an initial part of the integral. It suffices to take $a+b=1-r$ and $a\ge b$. Put $L=b+r$, so $a=1-L$ and $L\ge r$. On $0\le x\le L$, keep the first summand at $b+x$ and the second at $a+x$. After multiplication by $Z$, the smaller of these two terms integrates to
$$
\int_0^{L/3}\frac{dx}{L-x}+\int_{L/3}^L\frac{2\,dx}{L+x}=3\ell.
$$
The cutoff $2r/3\le2L/3$ preserves the split at $L/3$, including the shortest arm interval $L=r$.

Take $K=\lfloor R/2\rfloor$ and $\delta=1/(K+1)$. Put $w_i=\int_{i\delta}^{(i+1)\delta}F_r$ at prefix $i$ of each boundary word for $0\le i\le K$, with $w_i=0$ otherwise. Call this field $p^0$. For a test word $g$, the rays from $e$ and $g$ to the same boundary point merge after initial arms of lengths $A,B$ with $A+B=|g|\le m$. Their common ray, including the junction, contributes overlap
$$
\sum_{j\ge0}\min(w_{A+j},w_{B+j})\ \ge\ O_{F_r}(\delta A,\delta B)
\ \ge\ 3\ell/Z .
$$
The first inequality holds cell by cell. The second uses $\delta m\le2m/R=1-r$. This controls all tests for the varying density $F_r$ without requiring a common translation modulus.

Write $q=2k-1$. For each end $x$, split the mass at every vertex equally among its $q$ children pointing away from $x$, and call this operation $C$. The child sets are disjoint and left translation carries the parent map for $x$ to that for $gx$. Thus $C$ preserves the $\ell^1$ norm of each range difference. The field $p=C^Kp^0$ is continuous, since the finitely many parent choices and prefix weights depend on finite prefixes, and its rows are supported in $B_{2K}\subseteq B_R$.

For $y=y_1y_2\cdots$, let $y^{(K)}$ be the tail after $K$ letters. The $K$th ancestor of $v$ toward $vy$ is $vy_1\cdots y_K$. Therefore
$$
\phi_y^{p}(v)=q^{-K}\phi_{y^{(K)}}^{p^0}(vy_1\cdots y_K),\qquad
\|\phi_y^p\|_1=q^{-K}\sum_{i=0}^K q^i w_i.
$$
Right translation is a bijection, and there are $q^i$ words of length $i$ that precede a prescribed tail without cancellation. Every source translation difference is bounded by twice the displayed column mass, hence by $3\max_i w_i$ since $q\ge3$. Using $\|F_r\|_\infty\le 7/(2rZ)$ and $\delta\le2/R$ gives
$$
I_m^{(k)}(R)\le \max\left\{2-\frac{6\ell}{Z},\,\frac{21}{dZ}\right\}.
$$
The first entry is larger for $T\ge4$, uniformly for $d\ge1$. Consequently $2-I_m^{(k)}(R)\ge6\ell/Z\ge 2\ell/T-C/T^2$ for an absolute constant $C$.

## A depth bound for an arbitrary field

Fix an admissible $p$ and write $E=E_m(p)$. To upper-bound $2-E$, it suffices to consider $E\le2$. Choose $x$ from the uniform nonbacktracking boundary law $\nu$, then $v$ from $p_x$. Let $P$ be the law of $\kappa=|x\wedge v|$, the length of their common prefix.

A finite set $S$ in the left Cayley tree has $(q-1)|S|+2c(S)$ boundary edges, where $c(S)$ counts its components. Integrating this bound over the level sets of a column and summing its generator differences counts each boundary edge twice. Since $m\ge1$,
$$
\sup_y\|\phi_y\|_1\le\frac{q+1}{2(q-1)}E\le2 .
$$
The cylinder probabilities give $d(v_\#\nu)/d\nu(x)=q^{2\kappa-|v|}$. Integrating first against the coefficient $p_x(v)$ and summing over $v$ yields $\mathbb E q^{2\kappa-|v|}=\int\|\phi_y\|_1\,d\nu(y)\le2$. For every integer $h\ge1$, Markov's inequality and $|v|\le R$ now give
$$
H=\lceil R/2\rceil+h,\qquad D=H-m,\qquad P((H,\infty))\le2q^{-2h}. \tag{2}
$$

## Comparing two finite arms

For an integer $D+1\le L\le H/4$, choose lengths $A=H-L$, $B=L-D$. Then $A\ge B\ge1$ and $A+B=m$. Draw $y\sim\nu$ and prepend words $U,V$ of lengths $A,B$. Choose their final letters uniformly without replacement from the $q$ allowed before $y$, then extend each word backwards by independent uniform reduced steps. The stationary nonbacktracking letter chain has the same backwards transitions, so $Uy$ and $Vy$ both have law $\nu$. Their rays from $U^{-1}$ and $V^{-1}$ toward $y$ in the right Cayley tree meet at $e$. Since $|UV^{-1}|=m$, the probability rows
$$
\mu_A=\lambda_{U^{-1}}p_{Uy},\qquad \mu_B=\lambda_{V^{-1}}p_{Vy}
$$
have $\ell^1$ distance at most $E$ and common mass at least $1-E/2$.

For a vertex $z$, put $j_y=|z\wedge y|$, $j_U=|z\wedge U^{-1}|$, $j_V=|z\wedge V^{-1}|$. At most one is positive because the three directions at $e$ start with different letters. The depths of the projections onto the two rays, measured from their respective starting vertices, are
$$
d_A(z)=|Uy\wedge Uz|=A+j_y-j_U,\qquad
d_B(z)=|Vy\wedge Vz|=B+j_y-j_V.
$$
If $j_U>0$, reducing $Uz$ cancels $j_U$ letters of $U$ and the common prefix with $Uy$ has length $A-j_U$. If $j_U=0$, that prefix has length $A+j_y$. Under $z\sim\mu_A$ the first depth has marginal law $P$ after averaging over the words. Under $z\sim\mu_B$ the second has that same law.

Set $J=\lfloor L/3\rfloor$. Bound the summand $\min\{\mu_A(z),\mu_B(z)\}$ by the designated row in each case.

| Condition | Row and depth used |
| --- | --- |
| $j_y\le J$ and $j_U\le h$ | Use $\mu_A$. Its depth belongs to $[A-h,A+J]$, including the junction and the short incoming arm. |
| $J<j_y\le L$ | Use $\mu_B$. Its depth belongs to $[B+J+1,B+L]$. |
| $j_y>L$ | Use $\mu_A$. Its depth exceeds $A+L=H$, so (2) applies. |
| $j_U>h$ | Use $\mu_B$. The path from $e$ to $z$ must follow at least $h+1$ edges of the long incoming arm. |

For the last case, condition on $y,V$ and draw $z$ from the short row before exposing $U$. The first edge of $U^{-1}$ has $q-1$ choices, excluding the two directions already specified. Each of the next $h$ letters has $q$ choices. The conditional probability of matching the prescribed path is at most $q^{-h}/(q-1)$, and is zero if either path is too short. Thus for the closed integer intervals
$$
\mathcal H_L=[H-L-h,H-L+J]_{\mathbb Z},\qquad
\mathcal L_L=[L-D+J+1,2L-D]_{\mathbb Z}
$$
the four cases give
$$
1-E/2\ \le\ P(\mathcal H_L)+P(\mathcal L_L)+2q^{-2h}+\frac{q^{-h}}{q-1}. \tag{3}
$$
The coupling varies with $L$, but all these intervals are measured using one fixed law $P$.

## Counting disjoint intervals and choosing the buffer

Start with $L_0=D+1$ and use successive integers $L'=\lceil3(L+h+1)/2\rceil$ while $L\le H/4$. The next high interval ends at or below $H-2L'/3\le H-L-h-1$. The next low interval begins strictly above $4L'/3-D>2L-D$. Across the two families, every low interval ends at or below $H/2-D$ and every high interval starts at or above $3H/4-h$, with $D\ge h$. The intervals are disjoint even at integer endpoints, so atoms of $P$ count only once.

With $C_0=3h+5$, rounding gives $L'+C_0\le(3/2)(L+C_0)$. Since $L_0+C_0=D+3h+6$, at least $N=1+\lfloor\log\Xi/\ell\rfloor$ tests fit whenever $\Xi=H/[4(D+3h+6)]\ge1$. Summing (3) over those tests bounds their total interval mass by $1$. Dividing by $N$ and taking the supremum of $2-E$ over fields gives
$$
2-I_m^{(k)}(R)\le\frac2N+4\,3^{-2h}+3^{-h}. \tag{4}
$$

Choose $h=\lceil2\log(T+2)/\log3\rceil$. Then $3^{-h}\le(T+2)^{-2}$. Both parities of $R$ satisfy $D=\lceil d/2\rceil+h\le d/2+h+1/2$ and $H\ge R/2$, so
$$
\Xi\ge\frac{R}{4(d+8h+13)},\qquad
\log\Xi\ge T-b_h,\qquad b_h=\log4+\log\!\left(1+\frac{8h+13}{d}\right).
$$
Uniformly for $d\ge1$, $b_h=O(1+\log(1+\log(T+2)/d))=o(T)$. For all sufficiently large $T$ we therefore have $\Xi>1$ and $N\ge(T-b_h)/\ell$. The identity $1/(T-b_h)-1/T=b_h/[T(T-b_h)]$ and the constructed field's lower bound prove (1). If $d\ge c\log(T+2)$ then $b_h=O_c(1)$. At $d=1$ the bound for $b_h$ still grows with $T$, which is where this proof loses the stronger remainder. The theorem concerns approach from $2m<R$. The integer equality $2m=R$ and approach from above remain outside its scope.

## Scope of the literature comparison

Anantharaman-Delaroche (2000 preprint), Example 2.7(4), uses prefix probabilities to prove amenability of the $F_2$ boundary. Bell and Nagórko (2021 preprint), Proposition 2.5, express supported probability-row variation on a finite graph as a linear program. Bardadyn, Kwaśniewski and McKee (2025 version), equations (4.5)–(4.6), give the two counting-fibre norms and their maximum in the groupoid $I$-norm. Here the source bound provides (2) for the same field used in the range tests. [Boundary prefix construction](https://arxiv.org/html/math/0005014#S2) · [Finite-graph row variation](https://arxiv.org/html/2109.04891#S2) · [Groupoid fibre norms](https://arxiv.org/html/2303.09997v4#S4.SS1)

The GitHub comparison covered the earlier public test-ball note, in particular its equation (8) and the following critical-ratio discussion. At the first critical ratio, that argument obtains saturation under the excess condition $m-R/2\to+\infty$. Formula (1) quantifies the gap on the side $R-2m\ge1$. [Earlier GitHub estimates for test balls](https://github.com/unti-fourier/thesis-extension-notes/blob/main/05-free-group-boundary-full-i-defect-test-balls.md)

The Hexagon comparison covered the abstract contributed by K. Slutsky (2026) on Borel amenability and hyperfiniteness on conull restrictions. Zenodo coverage was limited to public index results and the previously checked abstract of M. Lupini (2026) on groupoid exactness and strong amenability at infinity. The full text of that record was unavailable for this comparison. We found no estimate for this finite-radius joint limit in the cited passages and records. Priority remains undetermined. [Hexagon record](https://hexagonmath.org/2612.00062v1) · [Zenodo record](https://zenodo.org/records/23362599)
