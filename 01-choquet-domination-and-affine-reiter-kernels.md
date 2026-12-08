# Choquet domination and affine Reiter kernels

Compact tests on the extreme boundary of a Choquet simplex yield continuous affine Reiter kernels on the whole simplex under a measure hypothesis. The hypothesis asks how much mass a measure dominating a given Radon probability in the Choquet order can place on a compact set of extreme points. It applies to nonmetrizable simplices and makes no Borel assumption on the extreme boundary. In the trace example below, an explicit maximal probability gives zero mass to every such compact set.

*Unrefereed work in progress. The arguments have been independently checked in writing. Lean verification and priority remain open.*

## Two equivalent measure conditions

Let $K$ be a nonempty compact Hausdorff Choquet simplex, and give $E=\operatorname{ex}K$ its relative topology. Write $\mathcal P(K)$ for the Radon probabilities on $K$. The Choquet order $\rho\preceq\nu$ means $\rho(f)\le\nu(f)$ for every continuous real convex function $f$ on $K$. Applying the order to both signs of an affine function gives equality of its integrals. A measure is maximal if every measure dominating it in this order equals it.

Consider the following two conditions.

- **Domination.** For every $\rho\in\mathcal P(K)$ and every $\eta>0$, there exist $\nu\in\mathcal P(K)$ and a compact $C\subset E$ with $\rho\preceq\nu$ and $\nu(K\setminus C)<\eta$. Both $\nu$ and $C$ may depend on $\rho$ and $\eta$.
- **Full inner mass.** Every maximal $\lambda\in\mathcal P(K)$ satisfies $\sup\{\lambda(C)\mid C\subset E\text{ compact}\}=1$.

These conditions are equivalent. Taking a maximal $\lambda$ as input in the first condition forces the output measure to be $\lambda$ at every tolerance. Conversely, each $\rho$ admits a maximal dominator. Under the second condition that one dominator works at every tolerance, with $C$ varying. Only compact subsets of $E$, hence closed subsets of $K$, occur in the mass estimates. [Phelps (2001), *Lectures on Choquet’s Theorem*, second edition, Lemma 4.1](https://doi.org/10.1007/b76887)

This necessary-and-sufficient statement concerns the two measure hypotheses. Domination is sufficient for the dynamical implication below. Its necessity for an individual action already fails for the trivial group on the simplex in the last section, where a constant probability kernel is exactly equivariant.

## Extending a kernel with the same finite support

Let $L\subset E$ be nonempty and compact. The barycentre map identifies $\mathcal P(L)$ affinely and homeomorphically with a closed face $H$ of $K$. To see injectivity, push a probability on $L$ into $K$. It is maximal because it vanishes on every compact subset of $K\setminus E$. A point of a Choquet simplex has a unique maximal representing probability. The barycentre map is continuous, so compactness gives the homeomorphism onto its closed image. To see that the image is a face, suppose $z=ux+(1-u)y\in H$ with $0<u<1$. Take the maximal representing probabilities of $x$ and $y$. Their convex combination is maximal and represents $z$, so it equals the representing probability from $L$. Both measures therefore have full mass on $L$, giving $x,y\in H$. This uses uniqueness and closure of the cone of maximal measures under addition and positive scaling. [Choquet and Meyer (1963), Theorem 11](https://doi.org/10.5802/aif.135) · [Phelps (2001), Proposition 10.5 and Corollary 10.8](https://doi.org/10.1007/b76887)

For a nonempty finite set $S$, let $\Delta(S)$ be its probability simplex. Given a continuous $a:L\to\Delta(S)$, integrating its coordinates against probabilities on $L$ gives a continuous affine map on $H$ agreeing with $a$ on $L$. To extend it to $K$, let $r\ge0$ be continuous affine on $K$ and $0\le v\le r|_H$ continuous affine on $H$. Extend $v$ and $r|_H-v$ by zero off $H$ to get $\ell$ and $w$. Both are upper semicontinuous and convex. Their positive superlevel sets are closed, and any segment with an interior point in the face $H$ has both endpoints in $H$. The lower bound $\ell$ and upper bound $r-w$ agree on $H$. Edwards’ separation theorem gives a continuous affine $h$ with $\ell\le h\le r-w$. Thus $h|_H=v$ and $0\le h\le r$. Start with $r=1$. Extend all but the last coordinate in turn, replacing $r$ by $r-h$ after each extension. Set the last coordinate equal to the remainder. This extends $a$ to a continuous affine map $K\to\Delta(S)$. The non-strict inequalities in Edwards’ theorem permit exact agreement on the face, also for a nonmetrizable simplex. [Edwards (1965), *C. R. Acad. Sci. Paris* 261, 2798–2800, as stated in Phelps (2001), Theorem 16.7, p. 111](https://doi.org/10.1007/b76887) · [Edwards and Vincent-Smith (1968), p. 271, on restriction to closed faces](https://doi.org/10.5802/aif.283)

## One separating measure gives a uniform affine kernel

Let a discrete group $\Gamma$ act on $K$ by affine homeomorphisms. For finite nonempty $S,F\subset\Gamma$, extend probabilities in $\Delta(S)$ by zero to $\Gamma$ and write
$$
 D_Fa(x)=\max_{g\in F}\|g_*a(x)-a(gx)\|_1,
 \qquad (g_*p)(h)=p(g^{-1}h).
$$

**Proposition.** Assume domination. Suppose that for every $F$, compact $C\subset E$ and $\delta>0$, there are a finite $S$ and a continuous $a:E\to\Delta(S)$ with $\sup_C D_Fa<\delta$. Then for every $F$ and $\varepsilon>0$, there are a finite $S$ and a continuous affine $c:K\to\Delta(S)$ with $\sup_K D_Fc<\varepsilon$. A finite support is common to all values of each kernel and may vary between tests.

**Proof.** Fix $F$. For an affine $c$ each difference $x\mapsto g_*c(x)-c(gx)$ is continuous affine. Its norm is continuous convex, as is their finite maximum $D_Fc$. In $C(K,\mathbb R)$ take all functions $v$ with $v\ge D_Fc$ for some continuous affine probability kernel $c$ of finite support. This set is upward closed and convex by the triangle inequality and finite unions of supports. If the asserted uniform kernels fail to exist for this $F$, the set has positive distance from zero. Strong separation from a ball about zero gives a continuous linear functional bounded below by a positive constant on the set. The functional is positive because $v+tw$ remains in the set for every $w\ge0$ and $t\ge0$. Normalization and Riesz representation give one $\rho\in\mathcal P(K)$ and $b>0$ such that $\rho(D_Fc)\ge b$ for every $c$.

Choose $0<\eta<\min(1,b/3)$ and apply domination to this $\rho$ to obtain $\nu$ and $C$. Choose a local kernel $a$ with $\sup_C D_Fa<\eta$. The set $L=C\cup\bigcup_{g\in F}gC$ is compact and lies in $E$. Extend $a|_L$ by the closed-face argument. The resulting affine $c$ agrees with $a$ at both $x$ and $gx$ for $x\in C$, $g\in F$. Convex domination and the $\ell^1$-diameter bound of two for probability vectors give
$$
 b\le\rho(D_Fc)\le\nu(D_Fc)
   \le\eta\,\nu(C)+2\nu(K\setminus C)<3\eta<b .
$$
This proves the proposition. Restriction of a global kernel always gives the compact tests. The use of domination in the proof consists of a choice for one separating probability at one tolerance.

## A maximal measure carried by nonextreme midpoints

The companion example separates compact and uniform tests for a finitely generated nonexact group $\Gamma$. Let $T=\beta\Gamma$ be its Stone–Čech compactification. In the unital spatial tensor product $\mathcal U=\bigotimes_{t\in T}M_2$, let $p_t$ denote the matrix unit $e_{11}$ in factor $t$. Take $K=T(A)$, the tracial state space of
$$
 A=\{a\in C(T,\mathcal U)\mid [a(t),p_t]=0\ \text{for every }t\in T\}.
$$
Let $P:K\to\mathcal P(T)$ be restriction to the central $C(T)1$, and set $d(t)=\delta_t$. The fibre $V_t=P^{-1}(\{\delta_t\})$ is a line segment with endpoints $\tau_t^+,\tau_t^-$. Indeed, traces over $\delta_t$ factor through evaluation at $t$. The evaluation image is the commutant of $p_t$, with two summands, each having a unique normalized trace. Extreme traces restrict to point masses on $C(T)1$, so these endpoints exhaust $E$. The constant section $p_t$ takes trace values $1,0$ on the two endpoints and $1/2$ throughout every other fibre $V_s$. In particular $E$ is discrete. The midpoint map
$$
 m(t)=\tfrac12(\tau_t^++\tau_t^-),\qquad
 m(t)(a)=\operatorname{tr}_{\mathcal U}(a(t))
$$
is continuous by norm continuity of sections and satisfies $P\circ m=d$. The weak-star closure of $E$ adds precisely $m(T\setminus\Gamma)$. [Companion note, the evaluation fibres and their weak-star closure](01-compact-and-uniform-reiter-tests-for-a-nonexact-group.md)

The measure construction uses only countable infinitude of the group. Enumerate $\Gamma=\{\gamma_1,\gamma_2,\ldots\}$ without repetitions and fix a free ultrafilter $\mathscr U$ on the positive integers. The positive unital functional
$$
 f\longmapsto\lim_{n\to\mathscr U}\frac1n\sum_{j=1}^n f(\gamma_j)
 \qquad(f\in C(T))
$$
defines a Radon probability $\lambda$ on $T$. The $k$ residue classes of the indices have clopen closures partitioning $T$, each of mass $1/k$. For any measurable set of positive mass choose $k$ with $1/k$ smaller than that mass. At least two cells then meet the set in positive mass. Thus $\lambda$ is atomless and $\lambda(\Gamma)=0$. The Radon probability $\rho=m_*\lambda$ gives mass one to $m(T\setminus\Gamma)$.

We show that $\rho$ itself is maximal. If $\sigma\succeq\rho$, composition of convex tests with the continuous affine map $P$ gives $P_*\sigma\succeq d_*\lambda$. The latter measure is carried by the compact set of extreme points $d(T)$ in $\mathcal P(T)$, hence is maximal. Therefore $P_*\sigma=d_*\lambda$. The closed set $V=P^{-1}(d(T))$ has full $\sigma$-mass, while each fibre satisfies $\sigma(V_t)=\lambda(\{t\})=0$. In particular every compact subset of the discrete extreme boundary is finite and has $\sigma$-mass zero.

To identify $\sigma$, observe that $O_t=\{\tau\in V\mid\tau(p_t)\ne1/2\}$ is relatively open and equals $V_t\setminus\{m(t)\}$. Every compact subset of $V\setminus m(T)$ is covered by finitely many of the null sets $O_t$. Inner regularity of $\sigma|_V$ on the relatively open set $V\setminus m(T)$ gives $\sigma(V\setminus m(T))=0$. On $m(T)$ the map $P$ is a homeomorphism onto $d(T)$, so its prescribed pushforward forces $\sigma=m_*\lambda=\rho$. This maximal probability has inner mass zero on $E$.

Even a point mass can witness failure of domination. Let $z$ be the barycentre of $\rho$. Jensen’s inequality gives $\delta_z\preceq\rho$. For any $\sigma\succeq\delta_z$, testing both signs of the continuous affine function $\tau\mapsto\tau(f1)$ gives $\int_K\tau(f1)\,d\sigma=\lambda(f)$ for real $f\in C(T)$. An atom of mass $a>0$ at either $\tau_t^\pm$ would give $\lambda(f)\ge a f(t)$ for all $f\ge0$, contrary to atomlessness. Thus every dominator of $\delta_z$ gives mass zero to every compact subset of $E$.
