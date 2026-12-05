# Relative injectivity of orbit resolutions with preadjoints

**Work in progress, 5 December 2026.** The proof has been independently checked in writing. It has not been peer reviewed. Priority is unconfirmed.

**Verification scope.** Suppose an infinite subgroup $H\leq\Gamma$ fixes a point of a $\Gamma$-set $O$. Lean 4.27.0 rules out an $H$-equivariant bounded complex-linear left inverse $P$ to the pullback $j:\ell^\infty(O)\to\ell^\infty(\Gamma\times O)$, $(jf)(t,s)=f(s)$, when $P$ has a specified bounded complex-linear preadjoint $T:\ell^1(O)\to\ell^1(\Gamma\times O)$. The preadjoint assumption is $\langle PF,\xi\rangle=\langle F,T\xi\rangle$ for every $F\in\ell^\infty(\Gamma\times O)$ and $\xi\in\ell^1(O)$ under the standard bilinear pairing $\langle b,v\rangle=\sum_y b(y)v(y)$. The construction of $T$ from weak-star continuity, the extraction of $P$ from relative injectivity of an individual resolution term, and the full relative injectivity criterion have been checked in writing only.

Let a countable discrete group $\Gamma$ act continuously on a nonempty compact Hausdorff space $X$. Fix $o\in X$, its stabilizer $H=\Gamma_o$, and its orbit $O=\Gamma o\simeq\Gamma/H$. Use $O$ as a discrete index set, including when it carries a different subspace topology in $X$. Fix the complex permutation coefficient $W=\ell^\infty(O)=\ell^1(O)^\ast$ with this specified predual. We ask whether every morphism into a term of the homogeneous resolution with vertices in $O$ admits an extension with a preadjoint and with no increase in norm.

**Theorem.** For each integer $q\geq0$, the term $K^q=\ell^\infty(O^{q+1}\times O)$ is relatively injective in the category of dual covariant $C(X)$-modules with right type (M) preduals specified below if and only if $H$ is finite. The same equivalence holds for each $q$ after forgetting $C(X)$ and retaining the specified preduals and weak-star continuous maps. The augmented complex is strong for every $H$.

## Coefficients and admissible injections

Put $D=C(X)$ over $\mathbb C$, with $(\alpha_g f)(x)=f(g^{-1}x)$. An object $U=U_\ast^\ast$ has a specified separable Banach predual. The group acts by weak-star continuous linear isometries. The $D$-action is unital and contractive, each multiplier has a preadjoint, and $g(fu)=(\alpha_g f)(gu)$. The resulting right $D$-action on $U_\ast$ is of type (M) if, for every finite family $f_j\in D_+$ and every $\xi\in U_\ast$,
$$
 \sum_j\|\xi\cdot f_j\|\ \leq\ \Big\|\sum_jf_j\Big\|_\infty\|\xi\|.
$$

A morphism is bounded, $\Gamma$-equivariant, $D$-linear and weak-star continuous. An injection $j:U\to B$ of this kind is admissible if it has a weak-star continuous, $D$-linear left inverse $r:B\to U$ of norm at most one. The splitting is taken after forgetting the group action. Relative injectivity of $K^q$ requires that **every** morphism $L:U\to K^q$ along **every** such $j$ extend to a morphism $\widetilde L:B\to K^q$ with $\|\widetilde L\|\leq\|L\|$. Thus $U$ and $B$ range over all objects of the stated category. In the group-only version we drop $D$, the type (M) condition and all $D$-linearity requirements. Weak-star continuity is still required of $j,r,L,\widetilde L$.

On $Y_q=O^{q+1}\times O$ the last coordinate $s$ is the output. The group acts diagonally on all coordinates and $(fF)(v_0,\ldots,v_q,s)=f(s)F(v_0,\ldots,v_q,s)$. On functions the group action is $(gF)(y)=F(g^{-1}y)$. For any countable $\Gamma$-set $Y$ used below with output map $\rho:Y\to X$, the predual of $\ell^\infty(Y)$ is $\ell^1(Y)$. Its right action satisfies
$$
 \sum_j\|\xi\cdot f_j\|_1
 =\sum_{y\in Y}|\xi(y)|\sum_j f_j(\rho(y))
 \leq\|\xi\|_1\Big\|\sum_j f_j\Big\|_\infty .
$$
This applies also to $O$ and $\Gamma\times O$, with output $s$.

**Lean verification with specified preadjoints.** Fix $q\geq0$. Give the maps $j,r,L$ above their bounded preadjoints $j_\ast,r_\ast,L_\ast$, with the adjoint identities for the specified pairings. Put $V_q=\ell^1(\Gamma\times Y_q)$ and let $Q:V_q\to\ell^1(Y_q)$ be the fiber sum $(Qv)(y)=\sum_{t\in\Gamma}v(t,y)$. On $V_q$ the actions are $(gv)(t,y)=v(g^{-1}t,g^{-1}y)$ and $(v\cdot f)(t,y)=f(\rho(y))v(t,y)$, where $\rho(y)$ is the output point. A single Lean 4.27.0 theorem gives one bounded complex-linear operator $A:V_q\to B_\ast$ satisfying, for every $g\in\Gamma$, $f\in C(X)$ and $v\in V_q$,
$$
\begin{aligned}
 \|A\| &\leq \|L_\ast\| \leq \|L\|, & j_\ast A &= L_\ast Q,\\
 A(gv) &= g(Av), & A(v\cdot f) &= (Av)\cdot f .
\end{aligned}
$$
The same theorem gives $\|A^\ast\|=\|A\|$ for the Banach transpose $A^\ast b=b\circ A\in V_q^\ast$ and proves
$$
\begin{aligned}
 (A^\ast(gb))(v) &= (A^\ast b)(g^{-1}v),\\
 (A^\ast(fb))(v) &= (A^\ast b)(v\cdot f),\\
 (A^\ast(ju))(v) &= \langle Lu,Qv\rangle .
\end{aligned}
$$
Constructing the specified preadjoints from weak-star continuity and using finite stabilizer averages to obtain the final extension $\widetilde L:B\to K^q$ remain steps in the written proof of the full criterion.

## The contraction and the stabilizer

Write $K^{-1}=W$ and $(d^{-1}u)(v,s)=u(s)$. For $q\geq0$ the differential is
$$
 (d^q F)(v_0,\ldots,v_{q+1},s)
 =\sum_{j=0}^{q+1}(-1)^j F(v_0,\ldots,\widehat v_j,\ldots,v_{q+1},s).
$$
Insertion of $o$ as the first vertex gives $k^q:K^q\to K^{q-1}$, with $(k^0 F)(s)=F(o,s)$. A pullback of bounded functions on countable sets has the fiber-sum map on $\ell^1$ as its preadjoint. Thus the differentials and insertions have preadjoints. Each $k^q$ is $D$-linear and contractive. In the alternating sum, deletion of the inserted vertex contributes the identity and the other terms cancel in pairs. Hence $k^0d^{-1}=1_W$ and $d^{q-1}k^q+k^{q+1}d^q=1_{K^q}$ for $q\geq0$. This is a contraction after forgetting equivariance. It proves that the resolution is strong for every stabilizer.

**Necessity in a single degree.** Fix $q\geq0$. Write $\pi_q(\mathbf v,s)=s$ and $\Delta_q(s)=(s,\ldots,s,s)\in Y_q$. Pullback gives equivariant $D$-linear contractions $i_q=\pi_q^\ast:W\to K^q$ and $R_q=\Delta_q^\ast:K^q\to W$, with $R_q i_q=1_W$. Their preadjoints sum over the vertex tuple and insert point masses on the diagonal, respectively.

Give $B=\ell^\infty(\Gamma\times O)$ its diagonal group action. The injection $(ju)(t,s)=u(s)$ is admissible via $(r_0 b)(s)=b(e,s)$. The preadjoints sum over $t$ and insert at $t=e$. Relative injectivity would extend $i_q$ along $j$, giving $P=R_q\widetilde i_q:B\to W$ with $Pj=1_W$. Then $P_\ast\delta_o\in\ell^1(\Gamma\times O)$ is $H$-invariant and pairs with the constant function $1=j1$ to give $1$. If $H$ is infinite, all its orbits in $\Gamma\times O$ are infinite because it acts freely on the first coordinate. An invariant absolutely summable vector vanishes on each such orbit. This contradicts the pairing with $1$.

**Sufficiency and the preadjoint.** Suppose $H$ is finite. Choose one representative $y_i$ per orbit in $Y_q$ and put $H_i=\Gamma_{y_i}$. Each $H_i$ lies in the stabilizer of $\rho(y_i)$, a conjugate of $H$. Given $j,r,L$ as above, define
$$
 \lambda_i(b)=\frac{1}{|H_i|}\sum_{h\in H_i}\big(Lr(h^{-1}b)\big)(y_i),
 \qquad
 (\widetilde L b)(g y_i)=\lambda_i(g^{-1}b).
$$
The finite average lies in $B_\ast$, has norm at most $\|L\|$, and is $H_i$-invariant. Therefore the second formula is well defined and equivariant. Since $h\rho(y_i)=\rho(y_i)$, covariance gives $\lambda_i(fb)=f(\rho(y_i))\lambda_i(b)$, and transport gives $D$-linearity at $g y_i$. For $b=ju$, the identity $rj=1$ and equivariance of $j,L$ give $(\widetilde L ju)(g y_i)=(Lu)(g y_i)$.

For each $y$ choose $g_y$ and $i(y)$ with $y=g_y y_{i(y)}$. The whole extension has preadjoint
$$
 \xi\longmapsto\sum_{y\in Y_q}\xi(y)\big(\lambda_{i(y)}\circ g_y^{-1}\big)\ \in B_\ast .
$$
The series converges absolutely in $B_\ast$ with norm at most $\|L\|\|\xi\|_1$. Pairing it with $b$ gives $\langle\widetilde L b,\xi\rangle$. This proves weak-star continuity and the extension bound. Omitting the $D$-linearity step proves sufficiency in the group-only category, and the same diagonal test proves necessity there.

## Monod's bounded equivariant extensions

Monod (2001) specifies the predual of a coefficient module and defines adjoint morphisms in Definition 1.2.1 (p. 13). His Definitions 4.1.1–4.1.2 (p. 32) use a different extension problem for relative injectivity. They allow an admissible injection of continuous Banach group modules split contractively on the underlying Banach spaces, and ask for a bounded equivariant extension. The extension is allowed to be any bounded equivariant map. In the resolution for an amenable regular group space, the differentials themselves do have preadjoints (Theorem 7.5.3 and Remark 7.5.4, p. 83). [N. Monod, *Continuous Bounded Cohomology of Locally Compact Groups*, LNM 1758](https://doi.org/10.1007/b80626)

For a locally compact second countable group $G$, closed subgroups $G',H$, amenable $H$, and a coefficient $G'$-module $E$ with specified separable continuous predual, Corollary 7.5.9 (pp. 87–88) gives a strong resolution by relatively injective modules on the powers of $G/H$ in its natural quasi-invariant measure class. Its invariant cochains compute $H^\bullet_{\rm cb}(G',E)$ canonically isometrically. Here $G'=G=\Gamma$ and $E=W$. Every point of $O$ can be given positive probability, so the measure class is the counting class and the terms are exactly $K^q$. Conversely, ordinary relative injectivity of any one $K^q$ passes to its contractive equivariant retract $W$. Theorem 5.7.1(i)–(ii) (p. 58) then gives amenability of the action on $\Gamma/H$, equivalent to amenability of $H$ by Examples 5.4.1(i) (p. 52). Thus the ordinary criterion for this coefficient in each degree is amenability of $H$. [Monod (2001), Chapters 5 and 7](https://doi.org/10.1007/b80626)

For example, take $\Gamma=H=\mathbb Z$ and $X=O=\{o\}$. Every $K^q=\mathbb C$ is ordinarily relatively injective. A weak-star continuous equivariant left inverse to the constants in $\ell^\infty(\mathbb Z)$ would give a translation-invariant vector of sum one in $\ell^1(\mathbb Z)$. Its coordinates would all be equal, which is impossible.

## Relation to the orbit-family comparison and search scope

The orbit-family comparison uses group vertices. Its explicit restriction, section and homotopies compare absolute Hochschild cochains for orbit bimodules with stabilizer cochains. They work for arbitrary stabilizers. In $\Gamma^{q+1}\times O$ the first group coordinate already has trivial stabilizer, so the finite average above would have just one term. The present criterion concerns the change of vertices to $O^{q+1}\times O$. Neither result requires the other. [Orbit families in absolute Hochschild cohomology, “Comparison on one orbit”](https://github.com/unti-fourier/thesis-extension-notes/blob/2adcd004d1a55122599d5c51cf087dc99a7066da/02-orbit-families-uniform-fillings-and-reduced-kernel.md#comparison-on-one-orbit)

The public README and all eight higher-cohomology notes at the linked revision were read back. None states this finite-stabilizer criterion with the two specified choices of morphisms. On 5 December 2026, GitHub public repository/README searches paired “relative injectivity” with “finite stabilizers” and “bounded cohomology” with “preadjoint”. Hexagon's catalogue was queried for “relative injectivity” and “finite stabilizers” separately. Zenodo records were queried for “relative injectivity” with either “preadjoint” or “finite stabilizers”, and for “permutation modules” with either “relative projectivity” or “finite stabilizers”. Each query returned zero matches in its stated scope. These checks cover the named public indices and search terms. Earlier formulations, including ones indexed under Banach-module projectivity, remain possible. [Public notes at the checked revision](https://github.com/unti-fourier/thesis-extension-notes/tree/2adcd004d1a55122599d5c51cf087dc99a7066da) · [GitHub repository search](https://github.com/search?q=is%3Apublic+in%3Areadme+%22bounded+cohomology%22+%22preadjoint%22&type=repositories) · [Hexagon catalogue search](https://hexagonmath.org/search?q=relative%20injectivity) · [Zenodo records search](https://zenodo.org/api/records?q=%28%22relative%20injectivity%22%20AND%20%28preadjoint%20OR%20%22finite%20stabilizers%22%29%29&size=5)
