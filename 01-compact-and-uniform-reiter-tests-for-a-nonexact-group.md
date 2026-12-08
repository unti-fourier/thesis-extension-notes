# Compact and uniform Reiter tests for a nonexact group

*Unrefereed work in progress. The nonseparable example, the metrizable-simplex proof and the separability obstruction have been independently checked in writing. The weak-star closure is computed by a separate written argument. Lean verification and priority remain open.*

Let $\Gamma$ be a finitely generated nonexact discrete group. We construct an action of $\Gamma$ on a nonseparable unital $C^*$-algebra $A$ whose extreme tracial states form a locally compact, nonclosed space $E$. On each compact subset of $E$, a probability kernel with common finite support can have Reiter defect zero. On all of $E$, the defect has a positive lower bound independent of the finite support. For a separable unital algebra with nonempty trace space, the three conditions below are equivalent for every discrete group. For a finitely generated nonexact group, some compact subset of the extreme boundary already detects a positive defect for any prescribed finite symmetric generating set.

## The two tests and the closure condition

Give $E=\operatorname{ex}T(A)$ its relative weak-star topology, and let $Y$ be its weak-star closure in the tracial state space $T(A)$. For a nonempty finite $S\subset\Gamma$, let $\Delta(S)$ be the probability vectors on $S$, extended by zero to $\Gamma$. For a nonempty finite $L\subset\Gamma$ put
$$
D_La(x)=\max_{g\in L}\|g_*a(x)-a(gx)\|_1,
\qquad (g_*p)(h)=p(g^{-1}h).
$$

1. The **compact-set condition** asks, for every $L$, $\varepsilon>0$ and compact $C\subset E$, for a finite $S$ and a continuous $a:E\to\Delta(S)$ with $\sup_C D_La<\varepsilon$.
2. The **whole-boundary condition** asks, for every $L$ and $\varepsilon>0$, for a finite $S$ and a continuous $a:E\to\Delta(S)$ with $\sup_E D_La<\varepsilon$.
3. The **closure condition** asks, for every $L$ and $\varepsilon>0$, for a finite $S$ and a continuous $b:Y\to\Delta(S)$ with $\sup_Y D_Lb<\varepsilon$.

In all three conditions $S$ contains the supports of all values of the chosen kernel. It may vary with $L$ and $\varepsilon$, and in condition 1 it may also vary with $C$. Condition 3 amounts to choosing a kernel in condition 2 that extends continuously to $Y$ with values in the same $\Delta(S)$, since the defect of the extension has the same supremum on the dense set $E$. Thus 3 implies 2, and 2 implies 1. In the nonseparable example, 1 holds and 2 and 3 both fail.

## The algebra and its extreme traces

Let $T=\beta\Gamma$ be the Stone–Čech compactification of the discrete group. Form the spatial tensor product $\mathcal U=\bigotimes_{t\in T}M_2$ as the unital inductive limit of the finite tensor products $\mathcal U_J$ for finite $J\subset T$. Write $p_t$ for $e_{11}$ in factor $t$. Define
$$
 A=\{a\in C(T,\mathcal U):[a(t),p_t]=0\ \text{for all }t\in T\}.
$$
The commutation condition at each point is the inverse image of a closed $C^*$-subalgebra under evaluation, so $A$ is a unital $C^*$-algebra. Its central copy of $C(T)\cong\ell^\infty(\Gamma)$ contains the uncountable $1$-separated family of characteristic functions of subsets of $\Gamma$. Hence $A$ is nonseparable. Let $\theta_g$ permute the tensor factors by $t\mapsto gt$. Then $(\alpha_g a)(t)=\theta_g(a(g^{-1}t))$ defines an action on $A$ since $\theta_g(p_t)=p_{gt}$ and the permutations respect multiplication in $\Gamma$.

The evaluation image at $t$ is
$$
 (\mathbb Cp_t\oplus\mathbb C(1-p_t))\otimes\mathcal U_{T\setminus\{t\}}
 \ \cong\ \mathcal U_{T\setminus\{t\}}\oplus\mathcal U_{T\setminus\{t\}} .
$$
The right-hand algebra is the commutant of $p_t$ in $\mathcal U$. The constant sections $p_t$ and $1-p_t$ belong to $A$ because all the $p_s$ commute. For $s\ne t$ and $b\in M_2$ in factor $s$, choose $u\in C(T)$ with $u(s)=0$ and $u(t)=1$. The section $y\mapsto u(y)b$ belongs to $A$ and has value $b$ at $t$. These values generate the commutant, and the image of a $C^*$-homomorphism is closed. Each of the two summands has a unique tracial state, as the normalized matrix traces on its finite tensor products are compatible and their union is dense.

An extreme tracial state $\tau$ restricts to a point mass $\delta_t$ on $C(T)1$. Indeed, any other restriction admits a continuous $0\le f\le1$ with positive variance. With $c=\tau(f)$, the central cuts $\tau(f\,\cdot)/c$ and $\tau((1-f)\,\cdot)/(1-c)$ differ on $f$ and give a nontrivial convex decomposition of $\tau$. Every trace over $\delta_t$ factors through evaluation at $t$. If $a(t)=0$, take $0\le u\le1$ in $C(T)$ which vanishes at $t$ and equals $1$ outside a neighbourhood on which $\|a(\cdot)\|<\varepsilon$. Cauchy–Schwarz gives $\tau(ua)=0$ and $\|a-ua\|\le\varepsilon$. Conversely, a convex decomposition of a trace over $\delta_t$ stays over $\delta_t$, since $\delta_t$ is extreme. Thus the two summand traces at each $t$, denoted by $\tau_t^+$ and $\tau_t^-$, exhaust $E$.

On the constant section $p_t$, the traces $\tau_t^+,\tau_t^-$ take values $1,0$, respectively. Both traces over any $s\ne t$ take value $1/2$. This isolates every point of $E$ in its relative topology. The infinite discrete space $E$ is locally compact and cannot be closed in the compact space $T(A)$. The trace action $g\tau=\tau\circ\alpha_{g^{-1}}$ sends $\tau_t^\pm$ to $\tau_{gt}^\pm$. It is free. For each $g\ne e$, colour each cycle or bi-infinite path of $h\mapsto gh$ on $\Gamma$ with at most three colours so adjacent vertices differ. Each colour class $B$ is disjoint from $gB$. Their closures in $\beta\Gamma$ are disjoint clopen sets, and the finitely many colour classes cover $\beta\Gamma$ after taking closures. A fixed point of $g$ would belong to both $\overline B$ and $g\overline B$ for its colour.

## Zero local defect and a positive uniform lower bound

For compact $C\subset E$, the set $C\cup LC$ is finite. Choose a representative $r$ of each orbit meeting this set. At $hr\in C\cup LC$ put $a(hr)=\delta_h$, which is unambiguous by freeness. Put $a=\delta_e$ elsewhere. The resulting kernel is continuous, its values have common finite support, and $a(gx)=g_*a(x)$ for every $x\in C$, $g\in L$.

The uniform obstruction comes from the known characterization of exactness by amenability of $\Gamma\curvearrowright\beta\Gamma$. Finitely generated groups without property A give choices of nonexact $\Gamma$. The role of the algebra above is to realize this obstruction on an extreme trace boundary where all the compact tests have zero defect. [Ozawa (2000), *Amenable actions and exactness for discrete groups*](https://arxiv.org/abs/math/0002185) · [Osajda (2020), *Small cancellation labellings of some infinite graphs and applications*](https://arxiv.org/abs/1406.5015)

Fix a finite symmetric generating set $Q$. On the discrete space $\Gamma$, every $m:\Gamma\to\Delta(S)$ extends continuously to $\beta\Gamma$ because $\Delta(S)$ is compact. For each $g$, the defect of the extension is continuous, so its supremum is the same on $\Gamma$ and $\beta\Gamma$. A word of length $k$ has defect at most $k\sup_\Gamma D_Qm$ by telescoping. If the latter supremum could be made arbitrarily small, with $S$ varying, these extensions would prove topological amenability of $\Gamma\curvearrowright\beta\Gamma$, contrary to nonexactness. Consequently
$$
 \eta_Q=\inf_{\substack{S\subset\Gamma\ \mathrm{finite,\ nonempty}\\ m:\Gamma\to\Delta(S)}}
              \sup_{h\in\Gamma}D_Qm(h)>0 .
$$
For $x_0\in E$ put $m(h)=a(hx_0)$. Then $\sup_E D_Qa\ge\sup_\Gamma D_Qm\ge\eta_Q$ for every $S$ and $a$. One orbit suffices for this bound.

## The weak-star closure

Let $\operatorname{tr}_{\mathcal U}$ be the normalized product trace. Put $q_s^+=p_s$, $q_s^-=1-p_s$, and define states on $\mathcal U$ by
$$
 \phi_s^\sigma(b)=2\operatorname{tr}_{\mathcal U}(q_s^\sigma bq_s^\sigma)
 \qquad(\sigma\in\{+,-\}).
$$
Their restrictions to the evaluation image give $\tau_s^\sigma(a)=\phi_s^\sigma(a(s))$. The product trace gives the midpoint
$$
 m_t(a)=\operatorname{tr}_{\mathcal U}(a(t))
       =\tfrac12\big(\tau_t^+(a)+\tau_t^-(a)\big).
$$
Suppose a net $s_i\to t$ stays off $t$, and allow either sign $\sigma_i$ at each index. Given $a\in A$ and $\varepsilon>0$, choose $b\in\mathcal U_J$ for finite $J$ with $\|a(t)-b\|<\varepsilon$. Eventually $s_i\notin J$, since $J\setminus\{t\}$ is closed and misses $t$. For these indices the product trace gives $\phi_{s_i}^{\sigma_i}(b)=\operatorname{tr}_{\mathcal U}(b)$. Hence
$$
 |\tau_{s_i}^{\sigma_i}(a)-m_t(a)|
 \le \|a(s_i)-a(t)\|+2\|a(t)-b\|.
$$
The first term tends to zero by norm continuity of the section. Letting $\varepsilon$ decrease gives weak-star convergence to $m_t$.

For exhaustiveness, let a net of extreme traces converge in $T(A)$. Restriction to $C(T)1$ gives a convergent net of point masses. The map $t\mapsto\delta_t$ is a homeomorphism onto a compact image, so the base points converge to some $t$. The values on $p_t$ lie in $\{0,1/2,1\}$ and are eventually constant. Eventual value $0$ or $1$ makes the net eventually the corresponding extreme trace over $t$. Eventual value $1/2$ places its base points off $t$ and gives the limit $m_t$ by the estimate above. Conversely, at every nonisolated $t$, choosing one point other than $t$ in each neighbourhood gives such a net. The isolated points of $\beta\Gamma$ are precisely the points of its dense discrete copy of $\Gamma$. It follows that
$$
 \overline E^{\,w^*}\setminus E=\{m_t:t\in\beta\Gamma\setminus\Gamma\}.
$$
Each added state is a proper midpoint of two distinct extreme traces. Its restriction to $C(T)1$ recovers its base point.

## From compact tests on the extreme boundary to the whole simplex

**Proposition.** Let any discrete group $\Gamma$ act by affine homeomorphisms on a nonempty compact metrizable Choquet simplex $K$. Put $E=\operatorname{ex}K$ and $Y=\overline E$ in $K$. Conditions 1, 2 and 3 are equivalent, and each is equivalent to the existence, for every $L,\varepsilon$, of a continuous $c:K\to\Delta(S)$ with $\sup_K D_Lc<\varepsilon$ for some finite $S$.

On a discrete group, coordinate convergence of probabilities to a probability implies $\ell^1$ convergence by taking a finite set carrying almost all the limiting mass. On a compact domain a continuous probability kernel therefore has uniformly small tails outside a finite set. Moving a tail of mass at most $r$ to the identity changes each value by at most $2r$ and each defect by at most $4r$. This gives the finite-support form of topological amenability on $K$ and $Y$.

For an action on a separable unital $C^*$-algebra with nonempty trace space, Gardella, Geffen, Kranz, Naryshkin and Vaccaro identify topological amenability on $K=T(A)$ with topological amenability on the closed space $Y$. Their condition (7) tests $Y$, including its nonextreme points. The argument here starts with compact subsets of $E$ itself. [Gardella et al. (2024), *Tracially amenable actions and purely infinite crossed products*, Theorem 2.5(6)–(7)](https://doi.org/10.1007/s00208-024-02833-9)

**Proof.** A kernel on $K$ restricts to $Y$, so it suffices to prove the implication from condition 1 to the assertion on $K$. In the metrizable simplex, $E$ is a $G_\delta$ and each $x\in K$ has a unique representing probability $\lambda_x$ carried by $E$. The integrals of continuous functions on $K$ against $\lambda_x$ are Borel in $x$. The monotone class theorem gives a Borel probability kernel on $E$, and uniqueness gives $\lambda_{gx}=g_*\lambda_x$. These are the representation and measurability inputs. [Choquet and Meyer (1963), Theorems 11–12 and Corollary 14](https://doi.org/10.5802/aif.135)

Fix a nonempty finite $L\subset\Gamma$, and write $d_g c(x)=\|g_*c(x)-c(gx)\|_1$. Let $c$ range over all continuous maps $K\to\Delta(S)$ with $S$ finite. If the assertion on $K$ fails for $L$, the set
$
 \mathcal V=\{v\in C(L\times K,\mathbb R):
       \text{some such }c\text{ satisfies }v(g,x)\ge d_gc(x)
       \text{ for every }(g,x)\}
$
has positive distance from zero in the supremum norm. It is convex by the triangle inequality and finite unions of supports. Strong Hahn–Banach separation from a ball about zero yields a functional bounded below on $\mathcal V$ by a positive constant. The functional is positive because $v+tw\in\mathcal V$ for $v\in\mathcal V$, $w\ge0$ and all $t\ge0$. Normalize it to take value one on the constant function one. By Riesz representation there are positive measures $\rho_g$ on $K$, with $\sum_{g\in L}\rho_g(K)=1$, and $b>0$ such that every such kernel $c$ satisfies
$$
 \sum_{g\in L}\int_K d_gc\,d\rho_g\ \ge b .
$$

Choose $0<\delta<\min(1,b/4)$. The measure $\mu(B)=\sum_{g\in L}\int_K\lambda_x(B)\,d\rho_g(x)$ is one probability on the Polish space $E$. Tightness of this single measure gives a compact $C\subset E$ with $\mu(E\setminus C)<\delta$. By condition 1 choose $a:E\to\Delta(S)$ with $\sup_C D_La<\delta$. Its coordinatewise average $k(x)=\int_E a(z)\,d\lambda_x(z)$ is a Borel probability vector in $\Delta(S)$. Equivariance of the representing measures gives $d_gk(x)\le\int_E d_ga(z)\,d\lambda_x(z)$. Since $d_ga\le2$ everywhere,
$$
 \sum_{g\in L}\int_K d_gk\,d\rho_g
 \ \le\ \delta+2\mu(E\setminus C)<3\delta .
$$

Put $\sigma=\sum_{g\in L}(\rho_g+g_*\rho_g)$. By Lusin's theorem $k$ is continuous on a compact set whose complement has $\sigma$-measure less than $\delta/2$. Extend its coordinates by Tietze's theorem and project onto the finite-dimensional simplex $\Delta(S)$. The resulting continuous $c:K\to\Delta(S)$ agrees with $k$ on that compact set. The $\ell^1$-diameter of $\Delta(S)$ is at most two, so $\int_K\|c-k\|_1\,d\sigma<\delta$. The terms $\rho_g$ and $g_*\rho_g$ account for the errors at $x$ and $gx$, respectively. Thus
$$
 \sum_{g\in L}\int_K d_gc\,d\rho_g
 \le \sum_{g\in L}\int_K d_gk\,d\rho_g+\int_K\|c-k\|_1\,d\sigma
 <4\delta<b .
$$
This contradicts separation and proves the proposition.

## A compact obstruction for prescribed generators

For a separable unital algebra $B$ with $T(B)\ne\varnothing$, the trace space $K=T(B)$ is a compact metrizable Choquet simplex and every automorphism induces an affine homeomorphism. The proposition therefore gives the equivalence of all three tests on its extreme trace boundary, including when $E$ is nonclosed.

Now let $\Gamma$ be finitely generated and nonexact and prescribe any finite symmetric generating set $Q$. For every action on such a $B$ there exist a compact $C_Q\subset\operatorname{ex}T(B)$ and a number $\delta_Q>0$ such that
$$
 \sup_{x\in C_Q}D_Qa(x)\ \ge\ \delta_Q
 \qquad\text{for every finite nonempty }S\subset\Gamma
 \text{ and every continuous }a:E\to\Delta(S).
$$
Indeed, if every compact set admitted arbitrarily small $Q$-defect, consider any $L$ and compact $C\subset E$. Put $k=\max(1,\max_{g\in L}|g|_Q)$ and $C'=\bigcup_{|h|_Q\le k}hC$, which is compact. Telescoping along words gives $\sup_C D_La\le k\sup_{C'}D_Qa$. Condition 1 would follow, hence also condition 2 by the proposition. Restriction to one orbit would then contradict the positive regular-orbit bound $\eta_Q$ proved above. The compact witness and its lower bound may depend on the action and on $Q$.

Two proposed separable models illustrate the obstruction. First, for a proper action on a locally compact Hausdorff space $E$, each compact test has defect zero. For $D=C\cup LC$, take $0\le\chi\le1$ continuous with compact support and equal to one on $D$. Properness makes $S=\{h:h\,\operatorname{supp}\chi\cap D\ne\varnothing\}\cup\{e\}$ finite. For $v_y=(\chi(h^{-1}y))_{h\in S}$ the continuous probability vector
$$
 a(y)=\frac{v_y+(1-\|v_y\|_1)_+\delta_e}{\max(1,\|v_y\|_1)}
$$
uses a common finite support. At both endpoints of every arrow in $L\times C$ the full family of weights is supported in $S$ and has mass at least one. Normalizing then commutes with translation, giving $a(gx)=g_*a(x)$. The compact obstruction rules out such a proper extreme-boundary action.

Second, the colour classes used in the freeness proof, all their translates and the singletons in $\Gamma$ generate a countable invariant Boolean algebra. Its Stone space $Z$ is a free compact metrizable factor of $\beta\Gamma$ with a dense open orbit $O=\Gamma$. The complement $W=Z\setminus O$ is nonempty, compact and invariant. In the construction of $A$, use only the tensor factors indexed by $O$ and impose the diagonal constraints only there. The resulting algebra is separable. At $z\in W$ its evaluation image is the entire tensor product over $O$, by the scalar cutoff argument above applied to every factor. Its unique product trace gives an extreme trace over $z$, since this trace is the only one with central restriction $\delta_z$. These traces form a compact invariant copy of $W$ in the extreme boundary, by norm continuity of sections and invariance of the product trace under permutations of the factors. This particular compact test already contains a whole orbit and has defect at least $\eta_Q$.
