# Orbit extensions for uncountable discrete groups

**Work in progress.** The results for uncountable groups have been independently checked in writing only. This note has not been peer reviewed. Priority is unconfirmed.

Let $\Gamma$ be a discrete group of any cardinality. Fix a point $x$ of a nonempty transitive $\Gamma$-set $O$ and let $H=\Gamma_x$, so $O=\Gamma x\simeq\Gamma/H$. For each integer $q\geq0$, put
$$
Y_q=O^{q+1}\times O,\qquad K^q=\ell^\infty(Y_q),\qquad W=\ell^\infty(O).
$$
The group acts diagonally on the indices and by $(gb)(y)=b(g^{-1}y)$ on functions. Write $\rho(y)$ for the last coordinate. Every index set carries the discrete structure, even when $O$ is an orbit in a compact space.

## The criterion with arbitrary specified preduals

A coefficient $U=U_\ast^\ast$ comes with a specified complex Banach predual $U_\ast$ and a representation $\pi_U$ of $\Gamma$ on $U_\ast$ by surjective complex linear isometries. The action of $g$ on $U$ is the transpose of $\pi_U(g^{-1})$. A morphism is bounded, complex linear, equivariant and weak-star continuous for the specified preduals. An admissible injection $j:U\to B$ is a morphism with a weak-star continuous complex linear left inverse $r:B\to U$ of norm at most one. The splitting $r$ may be nonequivariant. Relative injectivity of $K^q$ means that for every such $j,r$ and every morphism $L:U\to K^q$ there is a morphism $\widetilde L:B\to K^q$ with $\widetilde L\circ j=L$ and $\|\widetilde L\|\leq\|L\|$.

**Theorem.** In this group-only category, allowing arbitrary specified Banach preduals, $K^q$ is relatively injective if and only if $H$ is finite. Both directions hold for each fixed degree. With separability required, the example below has an uncountable stabilizer and relatively injective terms in every degree on a countably infinite orbit.

For any set $I$ we use the isometric duality $\ell^\infty(I)=\ell^1(I)^\ast$ with the bilinear pairing $\langle b,\xi\rangle=\sum_i b(i)\xi(i)$. Indeed, each level set $\{i:|\xi(i)|\geq1/n\}$ of an $\ell^1$ vector is finite for $n\geq1$. Its support is at most countable and its finite truncations approximate it in norm. A bounded functional is thus determined by its values on the point masses. Pullback along any index map $a$ is weak-star continuous, with contractive preadjoint $a_\#$ sending $\delta_i$ to $\delta_{a(i)}$.

**Finite stabilizer.** For $b\in B$ and $y\in Y_q$, set
$$
(\widetilde L b)(y)=\frac1{|H|}\sum_{t x=\rho(y)}
                      [Lr(t^{-1}b)](t^{-1}y).
$$
The sum runs over one left coset of $H$. Reindexing by $t=gu$ gives $\widetilde L(gb)(y)=(\widetilde Lb)(g^{-1}y)$. Substitution of $b=jv$ makes each summand equal to $(Lv)(y)$. The isometric actions and contractivity of $r$ give $\|\widetilde L\|\leq\|L\|$. For fixed $y$, the sum is a weak-star continuous linear functional of $b$, hence evaluation at some $v_y\in B_\ast$ with $\|v_y\|\leq\|L\|$. For this representation by evaluation, continuity at zero gives a basic weak-star neighborhood defined by finitely many evaluations on which the functional is bounded. It therefore vanishes on their common kernel and is their linear combination. Now $T\xi=\sum_y\xi(y)v_y$ converges absolutely in $B_\ast$ and $\langle\widetilde L b,\xi\rangle=b(T\xi)$ for every $\xi\in\ell^1(Y_q)$. This proves weak-star continuity for the whole target.

**Infinite stabilizer.** Pullback along $\rho$ embeds $W$ in $K^q$. Pullback along $\Delta(s)=((s,\ldots,s),s)$ gives an equivariant contractive retraction since $\rho\Delta=1$. Test the extension property with $D=\ell^\infty(\Gamma\times O)$, $(ju)(t,s)=u(s)$ and $(r_0 b)(s)=b(e,s)$. These are weak-star continuous pullbacks, $j$ is equivariant for the diagonal action, and $r_0j=1$. Extending $\rho^\ast$ along $j$ and composing with $\Delta^\ast$ gives an equivariant weak-star continuous $P:D\to W$ with $Pj=1$. Its preadjoint exists by the evaluation argument above. Then $c=P_\ast\delta_x\in\ell^1(\Gamma\times O)$ is $H$-invariant. Pairing $Pj\mathbf 1_{\{x\}}=\mathbf 1_{\{x\}}$ with $\delta_x$ gives $\sum_t c(t,x)=1$. If $H$ is infinite, $c(t,x)$ is constant on each infinite orbit of $H$ acting by left translation on the first coordinate, so it vanishes for every $t$. This contradiction proves necessity.

## Separable preduals and a countable fibre test

Now require every specified predual to be separable, including the target predual. Distinct unit point masses in $\ell^1(I)$ have distance two, so $\ell^1(I)$ is separable exactly when $I$ is at most countable. Thus $K^q$ belongs to this category exactly when $O$ is at most countable. The test object $\ell^\infty(\Gamma\times O)$ used above belongs exactly when $\Gamma$ is at most countable. If $\Gamma$ is uncountable and $O$ is countable, then $H$ itself is uncountable because $[\Gamma:H]=|O|$.

**A sufficient obstruction.** Suppose $O$ is countable and some subgroup $J\leq H$ has countably infinite index in $H$. Then $K^q$ fails to be relatively injective for every $q$, even with the separability requirement. Indeed, $\Gamma/J$ is countable. Pullback along $p:\Gamma/J\to\Gamma/H$ gives a $\Gamma$-equivariant admissible injection from $W$ to $\ell^\infty(\Gamma/J)$. Pullback along a set-theoretic section is a weak-star continuous contractive splitting. As before, an extension would give a left inverse $P$ and an $H$-invariant $c=P_\ast\delta_x$. The equation $p_\#c=\delta_x$ forces mass one on $p^{-1}(x)=H/J$. This fibre is a single infinite $H$-orbit, on which the $\ell^1$ vector $c$ must vanish. The test uses the full $\Gamma$-action. Selecting a countably infinite subgroup $L\leq H$ alone does not produce this test. For uncountable $\Gamma$ and countable $L$, the index $[\Gamma:L]$ is uncountable.

**The covariant $C(X)$ version of the test.** Suppose $O=\Gamma x$ in a compact Hausdorff $\Gamma$-space $X$ with continuous action, and write $C(X)=C(X,\mathbb C)$. In this category each predual has a unital contractive right $C(X)$-module action satisfying $\pi(g)(v\cdot f)=(\pi(g)v)\cdot(gf)$, where $(gf)(z)=f(g^{-1}z)$. Its transpose acts on the left on the dual. Right type (M) requires
$$
\sum_i\|v\cdot f_i\|\leq\Big\|\sum_i f_i\Big\|_\infty\|v\|
$$
for every finite family of nonnegative real-valued $f_i\in C(X)$. Morphisms and the admissible splitting $r$ must also be $C(X)$-linear. For an index set with output $\sigma:I\to X$, let $(\xi\cdot f)(u)=\xi(u)f(\sigma(u))$. Then $\sum_i\|\xi\cdot f_i\|_1=\sum_u|\xi(u)|\sum_i f_i(\sigma(u))$, which proves the required bound. Use the output $p$ followed by $O\hookrightarrow X$ on $\Gamma/J$. The projection, its section and the degree retraction preserve outputs, so their pullbacks are $C(X)$-linear. This proves the same obstruction in the right type (M) category.

## An infinite stabilizer with extensions in every degree

For an uncountable set $S$, write $\operatorname{Alt}_{\mathrm{fin}}(S)$ for its group of even permutations of finite support. We use $S=\omega_1\times\{1,\ldots,5\}$, where $\omega_1$ is the first uncountable ordinal.

**Lemma.** Every group homomorphism from $\operatorname{Alt}_{\mathrm{fin}}(S)$ into a second-countable Hausdorff topological group is trivial.

Take uncountably many disjoint five-element blocks in $S$. On each block, label its letters $a,b,c,d,e$ and take $\alpha=(a\,b\,c)$ and $\beta=(a\,d\,e)$. With permutations composed from right to left, $\alpha\beta\alpha^{-1}\beta^{-1}=(a\,b\,d)$. All three-cycles are conjugate by finite even permutations, since two spare letters can correct the parity of a conjugating permutation. Three-cycles generate the group. To see this, pair the transpositions in any even factorization. A pair with a repeated letter is a three-cycle or the identity, and for distinct letters $(a\,b)(c\,d)=(a\,c\,b)(a\,c\,d)$.

Consequently a nontrivial homomorphism would send each block's pair to a noncommuting pair, while the image of $\alpha$ from one block commutes with the image of $\beta$ from every other block. In a second-countable Hausdorff topological group $M$, the noncommuting pairs form an open subset of $M^2$ and hence a union of countably many basic open rectangles contained in that subset. A rectangle containing two blocks' pairs would also contain their commuting cross-pair. Each rectangle therefore covers at most one block. This proves the lemma.

For a separable Banach space $E$, its group of surjective complex linear isometries is a second-countable Hausdorff group in the topology of pointwise norm convergence. Evaluation on a countable dense sequence embeds it topologically in $E^{\mathbb N}$ because all the operators are isometries. Multiplication is continuous by the triangle inequality and isometry. If $T_i\to T$ pointwise, then $\|T_i^{-1}v-T^{-1}v\|=\|v-T_iT^{-1}v\|\to0$, proving continuity of inversion. Thus every isometric representation of $H_0=\operatorname{Alt}_{\mathrm{fin}}(S)$ on a separable predual is trivial, as is its induced dual representation.

Take the discrete group $\Gamma=H_0\times\mathbb Z$. Let it act through the second factor by translations on the one-point compactification $X=\mathbb Z\cup\{\infty\}$, fixing $\infty$. At $x=0$ the orbit is $\mathbb Z$ and the stabilizer is $H_0\times\{0\}$. In every extension problem with separable preduals the group representations factor through $\mathbb Z$. This quotient acts freely on the orbit, so the finite-stabilizer formula for $\mathbb Z$ has exactly one summand at each output. It gives a weak-star continuous extension of norm at most $\|L\|$ that is equivariant for all of $\Gamma$.

In the right type (M) category the same extension also preserves the $C(X)$ action. Indeed, write $t\in\mathbb Z$ for the unique translation taking $0$ to $\rho(y)$. Applying the formula to $fb$ introduces the factor $(t^{-1}f)(\rho(t^{-1}y))=f(\rho(y))$ by covariance and the $C(X)$-linearity of $L,r$. Hence the countably infinite orbit has relatively injective terms in every degree in both separable-predual categories, although its stabilizer is uncountable. The even permutations supported on a fixed countably infinite subset of $S$ form a countably infinite subgroup of this stabilizer.

## Verification and references

The countable-discrete-group criterion for specified separable preduals was checked in Lean 4.27.0. The arbitrary-predual theorem for discrete groups, the countable fibre obstruction for uncountable groups and the alternating-group counterexample in this note were verified in writing only. [Earlier WIP on orbit resolutions with preadjoints](02-orbit-resolutions-with-preadjoints.md)

Monod's ordinary relative injectivity uses admissible injections that split contractively on the underlying Banach spaces and asks for bounded equivariant extensions. Weak-star continuity of the splitting and extension is an additional requirement in the extension problems studied here. [N. Monod, *Continuous Bounded Cohomology of Locally Compact Groups* (2001), Definitions 4.1.1–4.1.2, p. 32](https://doi.org/10.1007/b80626)
