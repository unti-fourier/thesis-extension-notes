# Upper semicontinuity and stability rates for the global enlargement at two-direction junctions

**Research note (WIP).** The mathematical argument and the full English text have passed independent written checks. It has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

**Abstract.** Consider a continuous path through the budget sets of a standard-form linear programme, subject to a compact family of moving Euclidean balls. How much must we increase every radius to obtain such a path? Under the admissibility assumptions below, when the equality matrix has a two-dimensional kernel, the least increase is the supremum of the distances between individual original balls and intersections of two nonparallel limiting budget half-planes in the affine solution plane, with zero included. This formula yields a general test for upper semicontinuity under admissible changes of the right-hand sides. At transverse junctions with just two limiting directions, two numbers computed at an endpoint of the first cut decide both continuity and every upper Hölder estimate of order at most one. The proof constructs continuous local dilations and checks the linear path and the pointwise ball constraints separately. With the same linear data and the same radius, the position of one centre distinguishes a jump, every sharp power rate up to one, and a logarithmic modulus. A third direction can prevent the displacement that gives the converse estimate.

## 1. The enlargement and its representation by two rows

### 1.1. Admissible data

Let \(T\) be a nondegenerate compact real interval. All time neighbourhoods, supports and approaches to a time are relative to \(T\), including at its endpoints. Work in \(\mathbb R^m\) with its Euclidean inner product and norm. Fix finite real matrices \(A,H\) with \(m\) columns and
\[
 E=\ker A,\qquad \dim E=2 .
\]
The matrix \(H\) may have no rows. Fix continuous functions \(c:T\to\mathbb R^m\) and \(s:T\to[0,\infty)\). For continuous right-hand sides \(\mathbf r=(b,f)\) define
\[
\begin{aligned}
 P_t&=\{x\ge0:Ax=b(t)\},&
 Q_t&=P_t\cap\{x:Hx\le f(t)\},\\
 V(t)&=\min_{x\in P_t} c(t)^\top x,&
 \beta(t)&=V(t)+s(t),\\
 F_0(t)&=Q_t\cap\{x:c(t)^\top x\le\beta(t)\}.
\end{aligned}
\]
The budget uses the original value \(V\) throughout. The minimum over \(Q_t\), and the minimum after imposing balls, may be higher.

Let \(I\) be a nonempty compact Hausdorff space. The centres \(z_a(t)\in\mathbb R^m\) and radii \(R_a(t)\ge0\) are jointly continuous in \((t,a)\in T\times I\) and fixed across problems. Write
\[
 g(t,x)=\max_{a\in I}\bigl(\|x-z_a(t)\|-R_a(t)\bigr),\qquad
 K^\delta(t)=\{x:g(t,x)\le\delta\},\qquad K(t)=K^0(t).
\]
Here \(\delta\ge0\) is an additive increase in every radius at every time. We use \([w]_+=\max(0,w)\).

We impose the following assumptions on the reference problem and on each admissible perturbation.

1. At each \(t\), \(P_t\) is nonempty and the original objective has finite infimum. The sets \(Q_t\) lie in a common closed ball about zero of radius \(R_0>0\) throughout the neighbourhood under consideration. The sets \(P_t\) may be unbounded.
2. At every \(t\) there is a point in \(F_0(t)\cap K(t)\) meeting **all** ball constraints simultaneously.
3. There is a continuous map \(p:T\to\mathbb R^m\) with \(p(t)\in F_0(t)\) everywhere. This path need not lie in the balls.

The bound in item 1 can be taken with spare room. In fact, local boundedness of the right-hand sides and boundedness of one nonempty \(Q_t\) give a common bound for nearby nonempty fibres. Otherwise normalizing an unbounded sequence of feasible points would produce a unit vector \(v\ge0\) with \(Av=0,\ Hv\le0\), a recession direction for that bounded fibre.

Define
\[
 \Delta(\mathbf r)=\inf\{\delta\ge0:\exists\,x\in C(T,\mathbb R^m)\
       \forall t\in T,\ x(t)\in F_0(t)\cap K^\delta(t)\}.
\]
This quantity is finite by item 3 and compactness. We will prove attainment. Use \(\Delta_0=\Delta(\mathbf r)\) at the reference data and primes for the quantities at a perturbed input \(\mathbf r'\). Our distance is
\[
 \|\mathbf r'-\mathbf r\|_\infty
  =\max_{t\in T}\|(b'(t)-b(t),f'(t)-f(t))\|_2 .
\]
All continuity assertions are relative to admissible right-hand sides. Unless a restriction is stated, we allow all nearby admissible continuous right-hand sides. We impose no common bound on the slopes of their perturbations.

### 1.2. Moving the affine plane and normalizing the budget

Let \(\pi\) be orthogonal projection onto \(E\), and \(o(t)\in E^\perp\) the unique solution of \(Ax=b(t)\) in \(E^\perp\). The affine plane is \(o(t)+E\). At a time \(u\) with \(\pi c(u)\ne0\) put
\[
 n(u)=\frac{\pi c(u)}{\|\pi c(u)\|},\qquad
 \tau(u)=\frac{s(u)}{\|\pi c(u)\|},\qquad
 m_u(n)=\min_{x\in P_u}n^\top x .
\]
We use \(m_u(n)\) for directions with finite minimum. On the affine plane the component of \(c(u)\) in \(E^\perp\) contributes the same constant to the objective and to its minimum. Thus the budget is exactly
\[
 n(u)^\top x\le m_u(n(u))+\tau(u).
\]
When \(\pi c(u)=0\) every point of \(Q_u\) meets the budget.

At \(t\), take all finite limits of \((n(u_j),\tau(u_j))\) with \(u_j\in T,\ u_j\to t,\ \pi c(u_j)\ne0\). Constant sequences are allowed. For each unit direction keep the smallest limiting allowance. It exists if there is any finite one, by a diagonal choice of defining times and nonnegativity of the allowances. Denote the resulting set of rows by \(\mathcal N(t)\). Whenever we use an unmerged limit, its allowance is at least the retained one for that direction. For \(i=(n_i,\tau_i)\in\mathcal N(t)\) set
\[
 h_i=m_t(n_i)+\tau_i,\qquad H_i=\{x:n_i^\top x\le h_i\},\qquad
 G(t)=Q_t\cap\bigcap_{i\in\mathcal N(t)}H_i .
\]
The symbols \(H_i\) denote budget half-spaces, independently of the extra matrix \(H\). An empty list leaves \(Q_t\). Neither the directions nor the retained allowances depend on the right-hand sides.

We record the uniform estimates used below. For \(\|\mathbf r'-\mathbf r\|_\infty\le\eta\) there is a fixed \(C_0\) such that
\[
 \|o'(t)-o(t)\|\le C_0\eta,\qquad
 |h'_i-h_i|\le C_0\eta,\qquad d_H(Q'_t,Q_t)\le C_0\eta
 \quad(t\in T,\ i\in\mathcal N(t)).                                  \tag{1}
\]
Here \(d_H\) denotes Hausdorff distance. The first estimate uses the inverse of \(A|_{E^\perp}\) on its image.

**Proof of the remaining estimates.** We give the fixed-matrix argument from [L, §2.2] and [C, §2.3] to specify its scope. For any fixed matrix \(M\), let \(y,y'\ge0\) have right-hand sides \(My,My'\). Write \(y'-y=Dv\) with \(D\) diagonal with entries in \(\{-1,1\}\) and \(v\ge0\). Minimize \(\|u\|_1\) subject to \(0\le u\le v,\ MDu=M(y'-y)\). The box is compact and \(v\) is feasible. The positive support of a minimizer carries no nonzero nonnegative kernel vector of \(MD\), since we could subtract a small positive multiple. On each such nonempty support the norm of \(MDu\) on the nonnegative unit simplex has a positive minimum. Finitely many signs and supports give
\[
 \|u\|_1\le C_M\|My'-My\|.
\]
The zero minimizer satisfies this too. Now \(y+Du\) is nonnegative with right-hand side \(My'\). Use this in both directions for \(A\) and for the matrix sending a lift \((x,w)\ge0\) to \((Ax,Hx+w)\). It proves the bound for \(Q\) and transfers any feasible point of \(P\), including one on an unbounded fibre.

The fixed recession cone of \(P\) consists of vectors \(v\in E\) with \(v\ge0\). Every \(n(u)\) is nonnegative on that cone by finiteness of the original value. Every limiting direction shares this property. For any such objective, a feasible point with dependent positive support admits a nonzero kernel direction on that support of nonpositive cost. If it is nonnegative, its cost is zero and we reverse it. Move until a positive coordinate vanishes. Iteration reduces to independent support without increasing the cost. Each independent support gives at most one solution by a fixed left inverse, with the empty support included. This finite list proves attainment and a uniform bound on a choice of optimizers for bounded right-hand sides. Transfer of optimizers in both directions gives (1) for the unit normals. Comparing bounded optimizers also gives continuity of the minima when the allowed unit directions vary. In particular all limiting offsets below are well defined. The same arguments give continuity of \(V\), and \(Q_u\to Q_t\) in Hausdorff distance as \(u\to t\). \(\square\)

### 1.3. Why the first linear refinement suffices

For a field of sets \(F\) write
\[
 (\mathcal RF)(t)=
 \{x\in F(t):\operatorname{dist}(x,F(u))\longrightarrow0
                                      \text{ as }u\to t\},\qquad
 F_{j+1}=\mathcal RF_j .
\]
Every continuous selection of \(F_0\) survives every refinement, so \(p(t)\in F_j(t)\) for all \(j\). Each field has nonempty compact convex values in a common compact ball.

**Planar selection lemma.** For every \(\delta\ge0\), a continuous selection of \(F_0\cap K^\delta\) exists if and only if \(F_1(t)\cap K^\delta(t)\ne\varnothing\) at every \(t\).

This is the planar case used in [R, §2.1]. In [C, Theorem 1] applied at the enlarged radii, failure gives a first empty round \(\ell\ge1\) and a witnessing family \(J\) of size at most \(r_\delta-\ell\), where \(r_\delta\le2\) bounds the initial affine dimension at first losses for that enlarged problem. The empty family cannot witness failure because \(p\) survives. Hence \(1\le |J|\le2-\ell\) forces \(\ell=1\), and [C, (12)] identifies the first round. We give a direct planar proof for completeness.

**Compact limits.** Let \(\mathcal H_j(t)\) be all Hausdorff limits of \(F_j(u_i)\) along \(u_i\to t\), including constant sequences. Every sequence admits a convergent subsequence of sets. Indeed, on the common compact ball, extract convergence of the distance functions first on a countable dense subset and then uniformly by their common Lipschitz bound. Limits of nearest points show that the limiting function is distance to its nonempty zero set. Convexity passes to the limit. The distance test gives
\[
 F_{j+1}(t)=\bigcap_{B\in\mathcal H_j(t)}B .
\]
In particular each such \(B\) contains \(p(t)\) and lies in \(o(t)+E\). This also proves the compactness and convexity assertions by induction.

**A planar fact.** If \(B\in\mathcal H_1(t)\) misses any point of \(F_1(t)\), the union \(B\cup F_1(t)\) is contained in a line. To see this, write \(F_1(u_i)\to B\). For every fixed \(x\in F_1(t)\),
\[
 \sup_{D\in\mathcal H_0(u_i)}\operatorname{dist}(x,D)\longrightarrow0 .
\]
Indeed, the distances to \(F_0(v)\) are small for all \(v\) sufficiently close to \(t\), and we may then pass to any limit at a nearby \(u_i\). The same estimate holds for \(x\in B\) because \(F_1(u_i)\subseteq D\) for all these \(D\).

If the union spans the plane, choose three noncollinear points in it and adjoin any \(x\in F_1(t)\). For any interior point \(w\) of their convex hull in the plane, \(\pi w\) remains in the convex hull of the four projected points after sufficiently small displacements. Indeed the projected hull contains a disk about \(\pi w\), and the maximum of each unit linear functional changes by at most the largest displacement. Separation by a line then gives the assertion. For large \(i\) the four points can be approximated in every \(D\in\mathcal H_0(u_i)\) with uniformly small errors. Each \(D\) lies in the same plane \(o(u_i)+E\), so \(o(u_i)+\pi w\) lies in every \(D\), hence in \(F_1(u_i)\). Thus \(w\in B\). Taking such interior points tending to \(x\) gives \(x\in B\), proving the planar fact.

**The second refinement.** Assume \(F_1(u)\cap K^\delta(u)\ne\varnothing\) everywhere. Joint continuity and compactness of \(I\) give uniform continuity in time of the centre and radius functions in the supremum norm over labels. This follows by covering \(I\) by finitely many product neighbourhoods at a fixed time and then using compactness of \(T\). Thus \(g\) is continuous, convex and 1-Lipschitz in its spatial variable, and \(K^\delta\) has closed graph. Every \(B\in\mathcal H_1(t)\) meets \(K^\delta(t)\), by taking a convergent subsequence of points.

Fix \(x\in F_1(t)\cap K^\delta(t)\). If \(p(t)\in K^\delta(t)\), it already lies in \(F_2(t)\cap K^\delta(t)\). Otherwise take the first point \(y\) of \([p(t),x]\) in \(K^\delta(t)\). Every \(B\) containing \(F_1(t)\) contains \(y\). For any other \(B\), the planar fact puts \(p(t),x\) and some \(b_B\in B\cap K^\delta(t)\) on one line. The points \(b_B,x\) lie on the same side of \(p(t)\), since otherwise convexity would put \(p(t)\) in \(K^\delta(t)\). Thus \(y\in[p(t),b_B]\subseteq B\). The same \(y\) works for all \(B\), so \(F_2\cap K^\delta\) is everywhere nonempty.

We next verify \(\mathcal RF_2=F_2\). Suppose \(x\in F_2(t)\) has distance at least \(\epsilon>0\) from \(F_2(u_i)\) along \(u_i\to t\). Choose \(x_i\in F_1(u_i)\) tending to \(x\). Eventually \(x_i\) is at distance greater than \(3\epsilon/4\) from \(F_2(u_i)\). The point of \([x_i,p(u_i)]\) at distance \(\epsilon/2\) from \(x_i\) is excluded by some \(B_i\in\mathcal H_1(u_i)\). By the planar fact \(B_i\) lies on the line through \(x_i,p(u_i)\), and it contains \(p(u_i)\). Convexity gives \(\operatorname{dist}(x_i,B_i)\ge\epsilon/2\). But \(x\in F_2(t)\) gives \(\operatorname{dist}(x,B_i)\to0\) by the same uniform neighbourhood argument used for \(\mathcal H_0\). This contradiction proves stability.

**Preserving the balls and selecting a path.** If \(a,b\) are distinct points of \(K^\delta(t)\) and \(0<\lambda<1\), then for each label \(i\in I\),
\[
 (R_i(t)+\delta)^2-\|(1-\lambda)a+\lambda b-z_i(t)\|^2
       \ge \lambda(1-\lambda)\|a-b\|^2 .
\]
This follows by expanding the square. Division by twice the maximum enlarged radius gives a common positive distance margin. A zero enlarged radius precludes such a pair. The margin persists for nearby times and nearby points.

For any compact convex field \(F\) meeting \(K^\delta\) everywhere, this proves
\[
 \mathcal R(F\cap K^\delta)=(\mathcal RF)\cap K^\delta .
\]
Indeed, for \(x\) on the right and a sequence of nearby times, approximate \(x\) by points of \(F\). Along a subsequence, simultaneous witnesses in \(F\cap K^\delta\) have a limit \(b\in K^\delta(t)\) by the ball bound. If \(b=x\) they suffice. Otherwise mix the approximants with those witnesses in any fixed small positive proportion. The displayed margin gives membership in the balls eventually. Let the proportion decrease to zero. Any sequence contradicting the distance test is ruled out this way. The forward inclusion follows from the definition.

Apply this identity to \(F_2\). The resulting nonempty compact convex field \(F_2\cap K^\delta\) is stable. A continuous selection can be obtained as follows. Choose constant local approximations of error less than one from points of the field, and average them with a finite partition of unity. Such weights can be formed by normalizing distances to the complements of a finite open cover, with constant weight one before normalization for a set equal to \(T\). Given a continuous approximation of error less than \(2^{-j}\), choose at each time a field point within \(2^{-j}\) of its value. On a small neighbourhood the constant point has error less than \(2^{-j-1}\) and is within \(2^{1-j}\) of the old approximation. Average again. Convexity preserves the bounds. The uniform limit is continuous and belongs to the closed fibres. This proves sufficiency, and necessity follows by survival of continuous selections. \(\square\)

### 1.4. Limiting half-planes and an exact distance formula

**Lemma.** For every \(t\) and \(\delta\ge0\),
\[
 F_1(t)\cap K^\delta(t)\ne\varnothing
 \quad\Longleftrightarrow\quad G(t)\cap K^\delta(t)\ne\varnothing .
\]

**Proof.** Take \(B=\lim_j F_0(u_j)\in\mathcal H_0(t)\). Each \(B\) contains \(p(t)\) and meets \(K(t)\) by the pointwise hypothesis. Retaining \(B\), pass to further subsequences. If \(\pi c(u_j)=0\) identically on the subsequence, then \(B=Q_t\). The single equality \(\pi c(t)=0\) does not imply this. On a nonzero subsequence with \(\tau(u_j)\to+\infty\) we also get \(B=Q_t\) by the boundedness of \(Q\) and the uniform bound on a choice of optimizers on \(P\). In every other case we may extract a finite limiting pair \((n,\tau)\). By §1.2,
\[
 B\subseteq D=Q_t\cap\{x:n^\top x\le m_t(n)+\tau\}.
\]
If \(D\) has a strict point of this inequality, mix any boundary point slightly towards it. Each fixed strict mixture transfers into the approaching cuts for all large \(j\). Closedness then gives \(B=D\). In the remaining case \(D\) lies in a level line in \(o(t)+E\), since \(n\in E\) is a unit vector.

For each retained row take one defining sequence and a convergent subsequence of its fibres. We obtain \(F_1(t)\subseteq G(t)\) and
\[
                 Q_t\cap H_i\cap K(t)\ne\varnothing
                     \quad(i\in\mathcal N(t)).
\]
In particular \(p(t)\) satisfies every row. Conversely let \(x\in G(t)\cap K^\delta(t)\). If \(p(t)\) is already in the balls, it suffices. Otherwise take the first point of \([p(t),x]\) in \(K^\delta(t)\). The full limits \(Q_t\) and the limits \(B=D\) contain the whole segment, including for any weaker row before merging. For a proper subset \(B\subsetneq D\), the segment and a point of \(B\cap K(t)\) lie on the same line. The first-entry argument of §1.3 puts that same first point in \(B\). Thus it lies in \(F_1(t)\). This proves the equivalence without an equality assumption on the two linear sets. \(\square\)

For distinct nonparallel directions at the same time write
\[
 W_{ij}(t)=(o(t)+E)\cap H_i\cap H_j .
\]
In particular \(W_{ij}\) imposes neither nonnegativity nor the extra rows. The distance below is measured in the full ambient space.

**Theorem 1.** Let
\[
 \mathcal A=\{(t,i,j,a):t\in T,\ i,j\in\mathcal N(t),\
                     |n_i^\top n_j|<1,\ a\in I\}.
\]
The infimum defining \(\Delta\) is attained and
\[
 \boxed{\displaystyle
 \Delta=\sup\Bigl(\{0\}\cup
   \bigl\{\operatorname{dist}(z_a(t),W_{ij}(t))-R_a(t):
       (t,i,j,a)\in\mathcal A\bigr\}\Bigr).}                         \tag{2}
\]

**Proof.** Fix \(t,\delta\). If \(G(t)\cap K^\delta(t)\) is empty, compactness of \(Q_t\) reduces this to a finite empty intersection. In the affine plane count \(Q_t\) as one set, each half-plane as one, and each enlarged ball section as one. A minimal empty subfamily has at most three sets. Indeed, for each set choose a point in all the others. With four or more points an affine dependence, split into its positive and negative parts and normalized, gives a common point of two convex hulls of disjoint groups. For each set at least one group omits its exceptional point, a contradiction.

A subfamily without a ball contains \(p(t)\). One with at most one budget row meets even \(Q_t\) and all the original balls by the lemma's proof and pointwise feasibility. Thus precisely two budget rows and one ball remain. Equal directions reduce to the stronger row. For opposite directions the rows give compatible upper and lower bounds on one coordinate because of \(p(t)\). The interval of that coordinate on \(Q_t\cap K(t)\) meets both half-lines separately, hence their strip. Only nonparallel rows can witness failure.

Conversely, failure for any such pair and one ball implies failure of the full test. Each wedge is nonempty and closed. The enlarged ball meets the wedge exactly when the distance from its centre to the wedge is at most \(R_a(t)+\delta\), including equality. Apply the lemma and §1.3 at every time. The right side of (2) is finite since each wedge contains \(p(t)\). It passes all tests at equality, proving attainment. The individual terms need not be assumed to attain their supremum. \(\square\)

**Consequences.** For fixed \(t,i,j\) the two rows translate their vertex continuously by (1). The wedge translates with it. Thus (2) is a supremum of continuous functions of the admissible right-hand sides and gives lower semicontinuity. In addition, changing \(f\) alone leaves the width unchanged whenever admissibility is preserved. The extra rows affect which perturbations are admissible. The offsets in (2) still use \(P_t\).

## 2. Reachable limits of nearly opposite rows

### 2.1. A necessary contact

Use the indices \(1,2\) for an ordered pair at a common time. For the pairs with negative inner product and nonparallel normals put
\[
 \alpha=-n_1^\top n_2>0,\qquad
 \sigma=\sqrt{1-\alpha^2}>0,\qquad v=\frac{n_2+\alpha n_1}{\sigma}.
\]
Then \(n_1,v\) form an orthonormal basis of \(E\). In the coordinates \(X=n_1^\top x,\ Y=v^\top x\), the rows read
\[
 X\le h_1,\qquad -\alpha X+\sigma Y\le h_2 .
\]
The vertex has coordinates
\[
             X_0=h_1,\qquad Y_0=\frac{h_2+\alpha h_1}{\sigma}.        \tag{3}
\]
In particular every point of the wedge satisfies
\[
 Y\le Y_0-\frac{\alpha}{\sigma}(h_1-X).
\]
For each fixed time and pair the perturbation changes \(X_0\) by \(O(\eta)\) and \(Y_0\) by \(O(\eta/\sigma)\), where \(\eta\) bounds the uniform change of the right-hand sides. All estimates below are uniform over the indicated times, labels, pairs and sufficiently small admissible perturbations unless a dependence is specified.

If \(n_1^\top n_2\ge0\), translating a point of the reference wedge by
\[
             o'-o-C_0\eta(n_1+n_2)
\]
puts it in the perturbed wedge by (1). For negative inner products and \(\sigma\) bounded below, the translation of the vertex in (3) is \(O(\eta)\), including the displacement of \(o\). Thus in either range all terms of (2) are bounded above by \(\Delta_0+O(\eta)\).

Suppose upper semicontinuity fails. Take admissible perturbations tending to the reference data and, by (2), choose times \(t_j\), pairs and labels with perturbed distance excess greater than \(\Delta_0+e\) for one fixed \(e>0\). We may pass to a subsequence with
\[
       \sigma_j\longrightarrow0,\qquad \alpha_j\longrightarrow1,
       \qquad h_{2j}+\alpha_j h_{1j}\longrightarrow0.                \tag{4}
\]
Here and below a second subscript \(j\) indexes the sequence. The first two assertions follow from the two uniform estimates just proved. To see the third, write \(Y'_j\) for the height in (3) computed with the two primed offsets at \(t_j\). A continuous selection of the perturbed linear field supplies a common point of norm at most \(R_0\), hence \(Y'_j\ge-R_0\). On the other hand \(Y'_j>R_0\) is impossible. Each single row has a witness in \(Q'_{t_j}\cap K(t_j)\). If neither witness satisfies both rows, the first has \(X\le h'_{1j}\) and the second has \(X>h'_{1j}\). Interpolating to \(X=h'_{1j}\) gives \(Y\le R_0<Y'_j\), a simultaneous witness. This contradicts positive excess. Now
\[
 h_{2j}+\alpha_j h_{1j}=\sigma_j Y'_j+O(\eta_j),\qquad
 \eta_j=\|\mathbf r'_j-\mathbf r\|_\infty ,
\]
as required.

Both offsets are bounded below by \(-R_0\) using the common points, and are bounded above by (4) and \(\alpha_j\to1\). The allowances are bounded by §1.2. Extract limits of times, directions and allowances. Write \(t,n,-n,\tau_1^*,\tau_2^*\) for these limits. The signed directions are limits of actual normalized costs at times tending to \(t\), by diagonal approximation. They need not carry the strongest retained allowances at \(t\). Both directions are nonnegative on the recession cone of \(P_t\), so the extrema in
\[
 \tau_1^*+\tau_2^*
   =\max_{x\in P_t}n^\top x-\min_{x\in P_t}n^\top x
\]
are finite. The identity follows from (4) and continuity of the minima in §1.2. It explains the role of contact in addition to angular degeneration.

### 2.2. The exact test with perturbations quantified

Call a tuple \((t,n,v,h,Y)\) **reachable** if there is a sequence with all the following properties.

* For each \(j\), \(\mathbf r'_j=(b'_j,f'_j)\) is admissible and \(\|\mathbf r'_j-\mathbf r\|_\infty\to0\). Both primed offsets at index \(j\) come from this **same** perturbation.
* The two rows belong to \(\mathcal N(t_j)\) at the **same** time \(t_j\in T\). They are nonparallel with \(\alpha_j>0,\ 0<\sigma_j\to0,\ \alpha_j\to1\).
* In the reference coordinates,
\[
 t_j\to t,\qquad n_{1j}\to n,\qquad v_j\to v,\qquad h_{1j}\to h,\qquad
 Y'_j=\frac{h'_{2j}+\alpha_j h'_{1j}}{\sigma_j}\to Y\in\mathbb R .
\]

There is no excess condition in this definition. We allow the reference right-hand sides themselves. Define the closed ray
\[
             \mathcal R_Y=\{o(t)+hn+yv:y\le Y\}.
\]

**Theorem 2.** For any admissible perturbation class containing the reference problem,
\[
 \boxed{\begin{aligned}
 &\Delta\text{ is upper semicontinuous at }\mathbf r\\
 &\quad\Longleftrightarrow\quad
 \mathcal R_Y\cap K^{\Delta_0}(t)\ne\varnothing
 \ \text{for every reachable tuple}.
 \end{aligned}}                                                     \tag{5}
\]
The quantifier is relative to that class. With no reachable tuple the test is vacuous.

**Proof.** Every convergent bounded sequence of points of the perturbed wedges limits to the ray. Indeed \(Y_j^{\rm pt}\le Y'_j\), and
\[
 0\le h'_{1j}-X_j^{\rm pt}
       \le\frac{\sigma_j}{\alpha_j}(Y'_j-Y_j^{\rm pt})\longrightarrow0 .
\]
Conversely each point of the ray with coordinate \(y\le Y\) is approached by the wedge points
\[
 o'_j(t_j)+h'_{1j}n_{1j}+\min(y,Y'_j)v_j .
\]
These two assertions concern the wedges alone.

Under upper semicontinuity take points of \(G'_j(t_j)\cap K^{\Delta(\mathbf r'_j)}(t_j)\) using §1. They lie in the wedges and have norm at most \(R_0\). A subsequential limit lies on the ray and belongs to \(K^{\Delta_0}(t)\) by continuity of \(g\). Conversely an upward jump yields the witnesses of §2.1. The bounds there and compactness of the time interval and the unit circle give a reachable tuple. If its ray meets the indicated balls, the explicit inward approximation above has \(g(t_j,\cdot)\le\Delta_0+o(1)\). This contradicts the chosen excess, even if the witnessing labels vary with \(j\). \(\square\)

### 2.3. Why a fixed angle must be excluded

Take \(T=[-1,1]\), the box parametrized by \((x,1-x,y,1-y)\ge0\) with the two pair sums fixed at one, and no extra rows. On the left of zero use cost \(\lambda x\) and allowance \(3\lambda/4\), and on the right use cost \(\lambda(-x+y/8)\) and allowance \(5\lambda/16\), with \(\lambda=|t|\). Set cost and allowance equal to zero at the join. The original minima on the two sides are \(0,-\lambda\). The limiting rows are
\[
              x\le3/4,\qquad x\ge3/4+(y-1/2)/8 .
\]
Centre one ball at the point with \(x=47/64,\ y=1/4\) and use radius \(1/128\). Both displayed inequalities have slack \(1/64\). For small changes of both pair sums \(B_x,B_y\), keep these same \(x,y\) and use complementary coordinates \(B_x-x,B_y-y\). The lower bound on \(x\) changes by \(B_x-1\), the first bound stays fixed, and the displacement of the point is the Euclidean norm of the change of the sums. This gives a continuous correction inside the ball for every sufficiently small perturbation.

Yet the squared distance of the centre to the first cutting line in the plane is \(2(1/64)^2=1/2048\), larger than the squared radius \(1/16384\). A ray on that line misses the ball. If a constant pair at this fixed angle were admitted in (5), the test would give the wrong answer.

## 3. A criterion computed at the reference right-hand sides

### 3.1. The pairs and the two endpoint quantities

At every time merge equal directions as in §1.2. Suppose there are constants \(\gamma>0\) and \(\bar\sigma>0\) such that **every** unordered pair at any one time with \(\alpha>0,\ 0<\sigma<\bar\sigma\) can be ordered so that there are two points satisfying
\[
 \boxed{\displaystyle x_-,x_+\in Q_t\cap K(t),\qquad
    n_1^\top x_-\le h_1-\gamma,\qquad n_1^\top x_+\ge h_1+\gamma .}    \tag{6}
\]
Choose one such ordering for each pair and keep it fixed. The points may depend on the pair. This transversality concerns the first cut through the geometrically feasible set. It requires no simultaneous strict slack for the two budget rows.

Put \(L=2R_0/\gamma\) and choose \(B_0>3L+1\). Fix \(0<\sigma_0\le\bar\sigma\) so small that for \(0<\sigma<\sigma_0,\ \alpha=\sqrt{1-\sigma^2}\),
\[
 \alpha\ge\tfrac12,\qquad \alpha/\sigma>L,\qquad
 B_0\sigma<\tfrac12,\qquad 2R_0\sigma<\gamma/8 .
\]
Write \(\mathcal P\) for **all** the chosen ordered pairs with their times in this reduced range. Pairs outside this range, in either orientation, are covered by the uniform translation bounds of §2.1. In expressions indexed by \(12\), membership in \(\mathcal P\) includes the time. Every supremum of nonnegative contributions below includes zero.

By (6) and compactness the first cut of \(Q_t\) has a lower endpoint in the \(v\) coordinate. Write
\[
 M_{12}=\min\{v^\top x:x\in Q_t,\ n_1^\top x=h_1\},\qquad
 x_{12}=o(t)+h_1 n_1+M_{12}v .
\]
At this endpoint we measure the slack of the second row and the positive part of the ball excess beyond the reference enlargement. Define
\[
 \boxed{\displaystyle D_{12}=h_2-n_2^\top x_{12},\qquad
             d_{12}=[g(t,x_{12})-\Delta_0]_+.}                       \tag{7}
\]
For the admissible class being tested, define the upper modulus by
\[
 \omega(\eta)=\sup\Bigl(\{0\}\cup
 \bigl\{[\Delta(\mathbf r')-\Delta_0]_+:
    \mathbf r'\text{ admissible},\
    \|\mathbf r'-\mathbf r\|_\infty\le\eta\bigr\}\Bigr).
\]

### 3.2. Upper bound with any number of limiting directions

**Proposition 3.** Under (6), all \(12\in\mathcal P\) satisfy
\[
 \boxed{\displaystyle D_{12}=\sigma(Y_0-M_{12})\ge0,\qquad
                      d_{12}\le D_{12}/\sigma .}                    \tag{8}
\]
There exist \(C\ge1,\eta_0>0\) such that for \(0\le\eta\le\eta_0\),
\[
 \boxed{\displaystyle
 \omega(\eta)\le C\eta+
 \sup\Bigl(\{0\}\cup
 \bigl\{d_{12}\min(1,C\eta/D_{12}):12\in\mathcal P,\ D_{12}>0\bigr\}
        \Bigr).}                                                    \tag{9}
\]
A pair with \(D_{12}=0\) contributes zero. The estimate applies also to a restricted class of admissible perturbations.

**Proof.** Fix a pair and abbreviate \(M=M_{12},\ D=D_{12},\ d=d_{12}\). For \(x\in Q_t\),
\[
                 v^\top x\ge M-L|n_1^\top x-h_1| .                  \tag{10}
\]
Indeed, if \(X\ne h_1\), mix with the witness of (6) on the other side of the line. The proportion needed to reach it is at most \(|X-h_1|/\gamma\). The change in height is at most \(2R_0\) times that proportion. If \(X=h_1\) the inequality is the definition of \(M\).

Take a point of \(G(t)\cap K^{\Delta_0}(t)\), which exists by §1. Its coordinates satisfy \(X\le h_1\) and \(Y\le Y_0-(\alpha/\sigma)(h_1-X)\). Mixing towards \(x_+\) until \(X=h_1\) keeps the point in \(Q_t\cap K^{\Delta_0}(t)\) and increases its height by at most \(L(h_1-X)\). Thus there is a point
\[
            x_* = o(t)+h_1n_1+Y_*v,\qquad M\le Y_*\le Y_0
\]
in that set, since \(\alpha/\sigma>L\). Now \(D=\sigma(Y_0-M)\), and the 1-Lipschitz property of \(g\) gives \(d\le Y_*-M\le D/\sigma\).

Take the value of a perturbed continuous linear-budget selection at this time, with coordinates \(X',Y'\). It is in \(Q'_t\) and satisfies both perturbed limiting rows. Transfer to \(Q_t\) by (1), and apply (10). Since \(X'\le h'_1\),
\[
 \begin{aligned}
 Y'&\ge M-L(h'_1-X')-C_1\eta,\\
 Y'_0&\ge Y'+(\alpha/\sigma)(h'_1-X')\\
     &\ge M+(\alpha/\sigma-L)(h'_1-X')-C_1\eta
       \ge M-C_1\eta .
 \end{aligned}
\]
Independently, (1) and (3) give \(Y'_0\ge Y_0-C_2\eta/\sigma\). The constants \(C_1,C_2\) are uniform.

For \(D>0\) let \(\mu=\min(1,C_2\eta/D)\), and set \(\mu=1\) for \(D=0\). Mix \(x_*\) towards \(x_{12}\) in proportion \(\mu\). Its height \(Y_m=(1-\mu)Y_*+\mu M\) satisfies
\[
 Y_m\le Y_0-\mu D/\sigma .
\]
When \(\mu<1\), this is at most \(Y'_0\). When \(\mu=1\), the height is \(M\), at most \(C_1\eta\) above \(Y'_0\). This includes \(D=0\), when \(d=0\). The point
\[
             o'(t)+h'_1 n_1+\min(Y_m,Y'_0)v
\]
belongs to the perturbed wedge and differs from the mixture by at most \(C_3\eta\). Only wedge membership is needed here. By convexity and the Lipschitz bound its ball excess is at most \(\Delta_0+\mu d+C_3\eta\). Using the translations of §2.1 for all other pairs and increasing a common constant gives (9) from (2). \(\square\)

### 3.3. Realizing an adverse displacement by a local dilation

For the converse add two hypotheses.

* **Two directions.** At the time of each pair in \(\mathcal P\), the full list \(\mathcal N(t)\) consists of exactly these two rows after merging equal directions. No uniform isolation in time is assumed.
* **Permitted perturbations.** The class includes the admissible local changes \((b(u),f(u))\mapsto\nu(u)(b(u),f(u))\) for continuous \(\nu\ge1\) sufficiently close to one in the uniform norm, with support of \(\nu-1\) in an arbitrarily small relative neighbourhood of the chosen time. More precisely, one may use any such bump with a common upper bound \(1+\kappa\), for some fixed \(\kappa>0\), provided the changed problem is admissible. When \(H\) is absent only \(b\) is scaled. With extra rows this is a simultaneous dilation, which may be unavailable if \(f\) must stay fixed.

The full class of admissible perturbations has the second property. Admissibility of the particular changes used in the proof must still be shown.

**Proposition 4.** Under these hypotheses and (6), there are constants \(C\ge1,\ D_*>0\) independent of the pair such that
\[
 \boxed{\displaystyle
       d_{12}\le\omega(CD_{12})+CD_{12}
           \qquad(12\in\mathcal P,\ 0<D_{12}<D_*).}                 \tag{11}
\]

**Proof.** Retain the abbreviations of §3.2. All smallness conditions on \(D\) below are uniform. The time neighbourhoods may depend on the chosen pair and on \(D\).

**Step 1. Position of the vertex.** Since \(x_-\in P_t\), we have \(\tau_1=h_1-m_t(n_1)\ge\gamma\). Put
\[
 T_*=\tau_2+\alpha\tau_1\ge\alpha\gamma,\qquad
 \xi=\frac{(1-B_0\sigma)D}{T_*},\qquad \lambda=(1-\xi)^{-1}.
\]
Then \(0<\xi\le2D/\gamma,\ \xi\tau_1\le2D,\ \xi\tau_2\le D\). Choose \(D_*\) so that \(\xi<1/2\) and \(\lambda-1\le4D/\gamma<\kappa\).

At time \(u\), scaling the right-hand sides by \(\nu(u)>0\) scales \(P_u,Q_u\) and \(V(u)\) by that factor. In the original coordinates, a point \(w\in Q_u\) yields the physical point \(\nu(u)w\). Its pulled-back budget is \(c(u)^\top w\le V(u)+s(u)/\nu(u)\). If \(\nu\) is continuous and \(\nu(t)=\lambda\), the two limiting offsets in the pulled-back coordinates at \(t\) become \(h_i-\xi\tau_i\). This also follows directly by dividing the new offsets \(\lambda m_t(n_i)+\tau_i\) by \(\lambda\).

Consequently the pulled-back vertex has first coordinate \(h_1-\xi\tau_1\) and height
\[
 \frac{h_2+\alpha h_1-\xi T_*}{\sigma}
    = M+B_0D .
\]
In physical coordinates the vertex is
\[
 w'=\lambda\bigl(o(t)+(h_1-\xi\tau_1)n_1+(M+B_0D)v\bigr).
\]
Since \(\|x_{12}\|\le R_0\), we obtain \(\|w'-x_{12}\|\le C_4D\) with a uniform constant.

**Step 2. A strict point for both pulled-back rows.** Mix \(x_{12}\) towards \(x_-\) to obtain \(q\in Q_t\) with
\[
       n_1^\top q=h_1-\xi\tau_1-\sigma D .
\]
The displacement in this coordinate is at most \(3D\), so it is achievable for \(3D<\gamma\). Its height is at most \(M+3LD\). The slacks at the maximum dilation, in the two pulled-back rows, are respectively
\[
        \sigma D,\qquad
        \text{at least }\ \sigma(B_0-3L-\alpha)D>0 .
\]
For the second bound, subtract the first-coordinate decrement \(\alpha\sigma D\) from the available height slack \(\sigma(B_0D-3LD)\).

Let \(\bar q(u)\) be the point of \(Q_u\) nearest to \(q\). It is continuous, since \(Q_u\) varies continuously in Hausdorff distance and the nearest point of a nonempty closed convex set is unique. In detail, every subsequential limit of these nearest points minimizes the limiting distance by transfer, so all limits agree. Also \(\bar q(t)=q\).

On a relative neighbourhood of \(t\), \(\bar q(u)\) satisfies the pulled-back budget for the constant factor \(\lambda\). Otherwise take violating times tending to \(t\). A vanishing projection at any such time makes violation impossible. A subsequence with normalized allowances tending to infinity is impossible by boundedness and §1.2. In the remaining case extract a finite limiting row. Its normal is one of the two prescribed directions, and after division by \(\lambda\) its allowance is at least the corresponding retained allowance divided by \(\lambda\). Strict slack at \(q\) contradicts the violations. The conclusion holds also for every factor between \(1\) and \(\lambda\) because \(s\ge0\).

**Step 3. Pointwise feasibility in the original balls.** On \([x_-,x_+]\) take \(w_-,w_+\) with first coordinates \(h_1-\gamma/2,\ h_1+\gamma/2\). For either point the squared margin in each original ball is at least \(\gamma^2/4\). Indeed the square identity of §1.3 gives at least the product of the distances in the first coordinate to the two endpoints, each at least \(\gamma/2\). With \(\bar R=\max_{u,a}R_a(u)\) this gives a uniform distance margin \(\gamma^2/(8\bar R)>0\). If a target pair exists, the two distinct witnesses ensure \(\bar R>0\).

At factor \(\lambda\), \(w_-\) has first-row slack at least \(\gamma/2-2D>0\) for small \(D\). The second-row slack at \(w_+\) is
\[
 \begin{aligned}
 h_2-\xi\tau_2-n_2^\top w_+
   &=D+\alpha\gamma/2-\sigma(v^\top w_+-M)-\xi\tau_2\\
   &\ge\alpha\gamma/2-2R_0\sigma>\gamma/8 .
 \end{aligned}
\]
Let \(\bar w_\pm(u)\) be the nearest points of \(Q_u\) to these two points. By the preceding subsequence argument, at each sufficiently close \(u\) at least one of them satisfies the actual pulled-back budget for \(\lambda\). Otherwise a single sequence where both fail would give a limiting direction for which its designated point has strict slack. The same alternative works for smaller factors down to one.

Both physical points \(\nu\bar w_\pm(u)\) belong to \(K(u)\) for every \(1\le\nu\le\lambda\) on a possibly smaller neighbourhood. In fact their changes from scaling are at most \(4R_0D/\gamma\). Make this less than half the uniform distance margin, then use continuity of \(\bar w_\pm\) and \(g\) to absorb the remaining variation in time. These two witnesses serve a pointwise test only. No continuous choice between them is required.

**Step 4. Gluing a linear path.** Choose a common relative open neighbourhood \(U\) for Steps 2 and 3. Take continuous functions \(1\le\nu\le\lambda\) and \(0\le\chi\le1\) with
\[
 \nu(t)=\lambda,\qquad
 \operatorname{supp}(\nu-1)\subseteq\{\chi=1\},\qquad
 \operatorname{supp}\chi\subset U .
\]
For example, choose a small relative closed interval about \(t\) inside \(U\), use a tent for \(\nu-1\) on its inner third, and taper \(\chi\) from one on that third to zero at the outer boundary. Restricting distance-based tents to \(T\) covers endpoints as well. Put
\[
 \mathbf r'(u)=\nu(u)\mathbf r(u),\qquad
 p'(u)=\nu(u)\bigl(\chi(u)\bar q(u)+(1-\chi(u))p(u)\bigr).
\]
Where the dilation is active, \(\chi=1\). Wherever mixing occurs \(\nu=1\), and both terms meet the original budget and the linear constraints. Thus \(p'\) is a continuous selection of the new linear budget field. Step 3 gives simultaneous feasibility with all the original balls where the data change, and the original pointwise witnesses suffice elsewhere. The original optimum stays finite by scaling. The input is therefore admissible and
\[
       \|\mathbf r'-\mathbf r\|_\infty
                \le (4/\gamma)\|\mathbf r\|_\infty D .
\]
The two supports allow the neighbourhoods to shrink without any loss in this norm.

**Step 5. The lower bound on distance.** If \(d=0\), (11) holds. For \(d>0\) choose a label attaining \(g(t,x_{12})\), write \(z=z_a(t)\), and put
\[
 p_X=n_1^\top(z-x_{12}),\qquad p_Y=v^\top(z-x_{12}).
\]
The point \(x_{12}\) is outside the ball of radius \(R_a(t)+\Delta_0\). The point \(x_*\) of §3.2 is inside that closed ball, on the first line at height strictly greater than \(M\). Comparing squared distances gives \(p_Y>0\). The point \(x_+\) is also in that ball. Write \(x_+-x_{12}=h_xn_1+h_yv\) with \(h_x\ge\gamma,\ |h_y|\le2R_0\). Then
\[
             2(p_Xh_x+p_Yh_y)>h_x^2+h_y^2,\qquad p_X\ge-Lp_Y .
\]
It follows that
\[
 \pi(z-x_{12})
     =\left(p_X+\frac{\alpha}{\sigma}p_Y\right)n_1
         +\frac{p_Y}{\sigma}n_2
\]
has nonnegative coefficients. In the wedge with these normals and vertex \(x_{12}\), every displacement from the vertex has nonpositive scalar product with \(z-x_{12}\). Expanding the square proves that the nearest point to \(z\) is \(x_{12}\). The actual perturbed wedge is a translate by \(w'-x_{12}\), including the motion of the affine plane. Its distance from \(z\) is at least \(\|z-x_{12}\|-C_4D\). By (2),
\[
               \Delta'\ge\Delta_0+d-C_4D .
\]
Combining this inequality with the perturbation bound gives (11). All restrictions on \(D_*\) used fixed constants. No uniform lower bound on the length of \(U\) was needed. \(\square\)

### 3.4. Continuity and the upper Hölder rate

**Theorem 5.** Under (6), the two-direction hypothesis and the permitted local dilations of §3.3,
\[
 \boxed{\begin{aligned}
 &\Delta\text{ is upper semicontinuous at }\mathbf r\\
 &\quad\Longleftrightarrow\quad
 \lim_{\rho\downarrow0}\sup\Bigl(\{0\}\cup
        \{d_{12}:12\in\mathcal P,\ D_{12}\le\rho\}\Bigr)=0 .
 \end{aligned}}                                                     \tag{12}
\]
By Theorem 1, upper semicontinuity here is equivalent to continuity. For every real \(0<\theta\le1\),
\[
 \boxed{\displaystyle
 \omega(\eta)=O(\eta^\theta)\quad(\eta\downarrow0)
 \quad\Longleftrightarrow\quad
 d_{12}=O(D_{12}^{\,\theta})\quad(D_{12}\downarrow0).}               \tag{13}
\]
The right side means that a single constant bounds the ratio for all pairs with \(0<D_{12}\le\rho_0\) for some \(\rho_0>0\). Pairs with zero slack have zero excess. The rate controls upward changes alone. Lower semicontinuity supplies no matching power bound on downward changes.

**Proof.** The numbers \(d_{12}\) are uniformly bounded by compactness and the bound on \(Q\). In (9) the contribution with \(D_{12}\ge\rho>0\) is \(O(\eta/\rho)\), while the remainder is bounded by the supremum in (12). Let \(\eta\downarrow0\) first. Conversely, upper semicontinuity means \(\omega(\eta)\to0\), and (11) bounds the small-slack supremum by \(\omega(C\rho)+C\rho\). For (13) use
\[
             D^\theta\min(1,C\eta/D)\le(C\eta)^\theta\qquad(D>0)
\]
for the small-slack terms, and \(O(\eta)\) for the rest. The converse follows from (11) since \(D=O(D^\theta)\) near zero. This covers empty collections and \(\theta=1\). \(\square\)

No positive lower bound on the angle is required. Even with nearly opposite normals the upper modulus is Lipschitz at the reference data if the endpoint excess is uniformly of order at most the second-row slack.

## 4. One linear problem and four stability behaviours

### 4.1. The same reference path and radius

Let \(T=[0,1]\), \(H\) be empty and \(A\) take the sums of the first and last pairs of coordinates. Write a feasible point as
\[
       P(x,y;B_x,B_y)=(x,B_x-x,y,B_y-y)\ge0 .
\]
Here the notation \(P(x,y;B_x,B_y)\) denotes a vector, and \(P_t\) the corresponding feasible set. The kernel dimension is two. Take
\[
 r=1/8,\qquad t_j=\varepsilon_j=2^{-j},\qquad
 J_j=[3t_j/4,5t_j/4],\qquad B_j=1-\varepsilon_j r,\qquad j\ge4 .
\]
These closed intervals are disjoint. The reference pair sums are \(B_x=B(t),\ B_y=1\). Set \(B=B_j\) on \(J_j\), interpolate affinely across the gaps, use \(B(0)=1\) and extend constantly to the right of \(J_4\).

On each of the two halves of \(J_j\) take a tent \(\lambda(t)\) vanishing at the endpoints of that half and reaching \(\varepsilon_j\) at its midpoint. On the open halves set
\[
 c(t)=
 \begin{cases}
 \lambda(t)(1,0,0,0) & \text{on the left},\\
 \lambda(t)(-1,0,\varepsilon_j,0) & \text{on the right},
 \end{cases}
 \qquad s(t)=\lambda(t)/2.
\]
Set \(c=s=0\) elsewhere. The decreasing amplitudes ensure continuity at zero. The left and right original minima are \(0\) and \(-\lambda B_j\). At \(t_j\) the two limiting inequalities are exactly
\[
             x\le\tfrac12,\qquad
             x\ge B_j-\tfrac12+\varepsilon_j y .                    \tag{14}
\]
At zero the two limits are opposite parallel rows \(x\le1/2,\ x\ge1/2\). At every other time outside the junctions there is at most one direction. The limiting rows use nearby nonzero projections even though the instantaneous cost vanishes at the joins.

Choose a convergent sequence \(0\le a_j\le r/2\). Define \(a(t)=a_j\) on \(J_j\) with the same interpolation and extension convention as for \(B\) and \(a(0)=\lim_j a_j\). Use one ball of fixed radius \(R=\sqrt2\,r\) with centre
\[
                  z(t)=P(1/2,r+a(t);B(t),1).
\]
The continuous path \(p_0(t)=P(1/2,r;B(t),1)\) meets the budget everywhere, with equality in both rows of (14) at each join. Its distance to the centre is \(\sqrt2\,a(t)\le R/2\). Thus \(\Delta_0=0\) with a common positive ball margin, for every choice of this sequence.

At \(t_j\) write \(\varepsilon=\varepsilon_j\). Projecting the costs and normalizing gives
\[
 n_1=(1,-1,0,0)/\sqrt2,\qquad
 v=(0,0,1,-1)/\sqrt2,\qquad
 n_2=\frac{-n_1+\varepsilon v}{\sqrt{1+\varepsilon^2}} .
\]
The two choices \(x=1/2\pm r/2,\ y=r+a_j\) in the reference plane are in the ball and in \(Q_{t_j}\). They give (6) with \(\gamma=\sqrt2\,r/2\). The lower endpoint of the first cut is \(P(1/2,0;B_j,1)\), and the vertex has \(y=r\). A change in \(y\) at fixed sums changes the height by \(\sqrt2\) times that amount. The centre is at distance \(\sqrt2(r+a_j)\) from the endpoint. Therefore
\[
 \sigma_j=\frac{\varepsilon_j}{\sqrt{1+\varepsilon_j^2}},\qquad
 D_j=\frac{\sqrt2\,\varepsilon_j r}{\sqrt{1+\varepsilon_j^2}},
 \qquad d_j=\sqrt2\,a_j .
\]
Every sufficiently late junction is included in \(\mathcal P\) with this ordering. All right-hand side changes below leave the centre functions fixed at their reference values.

### 4.2. An admissible perturbation with an exact answer

Choose a continuous tent \(0\le u\le1\) supported in \(J_j\), zero at its endpoints and one at \(t_j\). Change only the first sum to
\[
       B'_x=B+u\varepsilon_j r,\qquad B'_y=1,\qquad
       \eta_j=\|\mathbf r'-\mathbf r\|_\infty=\varepsilon_j r.
\]
At the join \(B'_x=1\), and (14) with the changed sum forces \(x=1/2,\ y=0\) for every continuous budget path. Indeed each side must hold in the limit and \(y\ge0\).

For a continuous selection of the perturbed linear budget field take \(x=1/2,\ y=(1-u)r\) with the new complementary coordinates. This satisfies both prospective inequalities throughout \(J_j\) and returns to \(p_0\) outside it. For pointwise feasibility in the original ball take \(y=r+a_j\), with \(x=1/2\) on the left and \(x=1/2+\varepsilon_j(r+a_j)\) on the right. The latter is at least \(B'_x-1/2+\varepsilon_j y\) since \(B'_x\le1\). All coordinates are nonnegative. The displacement in the first pair has squared norm at most \(2\varepsilon_j^2(r+a_j)^2<2r^2\) for either choice. At the join and endpoints the actual cost is zero, and the left choice suffices there. This proves admissibility.

Along the continuous linear path in \(J_j\) the squared distance to the fixed centre is
\[
                 u^2\varepsilon_j^2r^2+2(a_j+ur)^2 .
\]
It is largest at \(u=1\), where the path has the forced value. The initial selection is inside the original ball elsewhere. Consequently
\[
 \boxed{\displaystyle
      \Delta'_j=\sqrt{\eta_j^2+2(r+a_j)^2}-\sqrt2\,r .}               \tag{15}
\]
In particular \(\Delta'_j\ge\sqrt2\,a_j\). The complementary coordinate in the changed equality contributes the term \(\eta_j^2\).

### 4.3. An independent estimate for arbitrary admissible changes of both sums

For all sufficiently small \(\eta>0\) we have
\[
 \sqrt2\,\sup\bigl(\{0\}\cup\{a_j:\varepsilon_j r\le\eta\}\bigr)
 \ \le\ \omega(\eta)\ \le\
 \eta+\sqrt2\,\sup\bigl(\{0\}\cup\{a_j:\varepsilon_j r\le2\eta\}\bigr).
\]
The lower bound follows from (15). For the upper bound, consider any admissible change of both pair sums of norm at most \(\eta\). At \(t_j\) the common linear point must satisfy the two rows (14) with \(B'_x\) in place of \(B_j\), so \(B'_x\le1\). With the new complementary coordinates, a point of \(G'(t_j)\) is given by
\[
               x=1/2,\qquad
               y=\min\{r,(1-B'_x)/\varepsilon_j\}.
\]
The sums are close to their positive reference values, so the point is nonnegative. With \(x,y\) held fixed, restoring the old sums changes the point by at most \(\eta\). In the old plane its distance to the centre is \(\sqrt2(r+a_j-y)\). If \(\varepsilon_j r>2\eta\), then \(y\ge r/2\), and this distance is at most \(R\). Otherwise it is at most \(R+\sqrt2\,a_j\).

At zero the limiting rows are \(x\le1/2\) and \(x\ge B'_x(0)-1/2\). Again \(B'_x(0)\le1\), and \(x=1/2,\ y=r\) works with excess at most \(\eta\). At every other time there is at most one row, which has a simultaneous witness in the original ball by §1.4. The intersection test in §1 now proves the upper bound. This verification uses no choice of a common continuous interpolation between the displayed test points.

### 4.4. Sharp distinctions

The quantities \(D_j\) are comparable to \(\varepsilon_j\), while \(d_j=\sqrt2\,a_j\). Thus (12)–(13) apply, and the direct two-sided estimate of §4.3 gives the following more explicit moduli as \(\eta\downarrow0\). Here \(\asymp\) means upper and lower bounds by fixed positive multiples for all sufficiently small positive arguments.

| Choice of \(a_j\) | Upper modulus at the reference input |
|---|---|
| \(r/2\) | \(\omega(\eta)\to r/\sqrt2\), a jump |
| \((r/2)\varepsilon_j\) | \(\omega(\eta)\asymp\eta\), a sharp Lipschitz bound |
| \((r/2)\varepsilon_j^\theta,\ 0<\theta<1\) | \(\omega(\eta)\asymp\eta^\theta\), best exponent \(\theta\) |
| \(r/(2j)\) | \(\omega(\eta)\asymp1/\log(1/\eta)\), continuous with no positive Hölder exponent |

Indeed, for small \(h>0\) the first index with \(2^{-j}r\le h\) is \(\lceil\log_2(r/h)\rceil\), with \(h/2<2^{-j}r\le h\). Each sequence in the table is nonincreasing. Taking \(h=\eta,2\eta\) proves all four claims, including the lower bounds between consecutive scales. Since the reference width is zero, downward changes cannot occur in these examples.

The matrix, both reference right-hand sides, the entire cost and allowance functions, the radius and the reference selection are identical across the four cases. Only the ball centre changes between cases. For perturbations within each case that centre stays fixed. In particular a uniform ball margin along a continuous reference path does not ensure upper semicontinuity.

## 5. How a third direction defeats the converse

Keep the reference sums and the centre and radius of §4 with \(a_j=r/2\). Change the time pattern of the costs and allowances to produce the two rows of (14) and a third row \(y\ge r\) at every \(t_j\).

Here is one explicit construction. Write \(w_j=t_j/4\). On the right of each \(t_j\), for \(k=1,2,\ldots\), let \(d_{jk}=2^{-k}w_j\) and take the open interval
\[
                 (t_j+d_{jk},\ t_j+3d_{jk}/2).
\]
Its closure is in \(J_j\). These intervals have separated closures and accumulate at \(t_j\) for fixed \(j\). On each use a tent of height \(\varepsilon_j2^{-k}\) vanishing at the two endpoints. Writing \(\lambda\) for the tent value, cycle through three choices according to \(k\) modulo three,
\[
 (\text{cost},s)=
 \begin{cases}
 \bigl(\lambda x,\lambda/2\bigr) & k\equiv1\pmod 3,\\
 \bigl(\lambda(-x+\varepsilon_j y),\lambda/2\bigr) & k\equiv2\pmod 3,\\
 \bigl(-\lambda y,\lambda(1-r)\bigr) & k\equiv0\pmod 3.
 \end{cases}
\]
Off those open intervals take \(c=s=0\). The amplitudes give continuity at each \(t_j\) and at zero. Every type occurs infinitely often near every \(t_j\). All three types also occur in the limit at zero, with \(\varepsilon=0\) in the second row. At every other time there is at most one limiting direction. The old path \(p_0\) still works in the reference problem, including the third budget with equality where active.

For small admissible changes of both sums, the third cost has original minimum \(-\lambda B'_y\), so the three rows at \(t_j\) become
\[
        x\le1/2,\qquad x\ge B'_x-1/2+\varepsilon_j y,\qquad
        y\ge B'_y-1+r .
\]
A common linear point requires
\[
                     B'_x+\varepsilon_j(B'_y-1+r)\le1 .
\]
Consequently \(x=1/2,\ y=B'_y-1+r\) satisfies all three rows, with nonnegative complementary coordinates. The squared distance to the centre is exactly
\[
                   (B'_x-B_j)^2+(B'_y-1-a_j)^2+a_j^2 .
\]
At the reference input this equals \(2a_j^2=r^2/2\). For instance, for \(\|\mathbf r'-\mathbf r\|_\infty\le r/8\) it is at most \((r/8)^2+(5r/8)^2+(r/2)^2<2r^2\). At zero the same argument uses \(B=1,\ \varepsilon=0,\ a=r/2\), including the third row. At times with at most one row use the single-row witness. Thus §1 gives \(\Delta'=0\) throughout this admissible neighbourhood.

For the first two rows, (6) still holds and the same endpoint gives \(D_j\to0,\ d_j=r/\sqrt2\). Pairs involving the third normal have angles uniformly away from opposition. Hence the small-angle test still includes the original pairs. The extra row prevents the requisite downward movement of their vertex under admissible changes. This disproves the necessity of the endpoint decay condition, and the general reverse bound (11), if one simply drops the two-direction hypothesis. The upper estimate (9) and the reachable-ray criterion (5) retain their stated scope. A reference-only characterization for unrestricted multidirectional junctions is left open.

## 6. Checks, scope and versions

### 6.1. Written and arithmetic checks

The direct estimate of §4.3 checks the power and logarithmic rates independently of the local dilation proof. The fixed-angle example in §2.3 checks the degeneration requirement in (5). The third direction in §5 tests the role of admissibility in (11). The two different tasks in the dilation proof are a continuous selection of the linear budget field and simultaneous feasibility with all original balls at each time. Neither task by itself gives the desired perturbation.

The following finite checks used exact rational arithmetic and squared distances. They supplement the proofs. In the first two checks \(j=4,\ldots,10\) and \(a_j=rm/16\) for \(m=0,\ldots,8\).

| Check | Grid and conditions | Cases checked |
|---|---|---:|
| Local bump in §4.2 | \(u=l/32,\ 0\le l\le32\). Both linear inequalities on the path, the separate ball witnesses, the squared distance and its maximum | 2,079 |
| Arbitrary changes in §4.3 | \(B'_x=B_j+i/512,\ B'_y=1+h/512\), integers \(-8\le i,h\le8\), retaining \(B'_x\le1\). Both budget rows, nonnegativity, the displacement and the reference-plane distance bound | 10,710 |
| Three directions in §5 | Same shifts, \(a_j=r/2\), adjoining the limit \((B,\varepsilon)=(1,0)\), retaining \(B'_x+\varepsilon(B'_y-1+r)\le1\). All three rows and the strict squared radius bound | 1,168 |

In the second check put \(e=\max(|i|,|h|)/512\), a bound for either change separately. There were 135 cases with \(\varepsilon_jr>2e\) and 10,575 with \(\varepsilon_jr\le2e\). The displacement squared was checked separately as \((i^2+h^2)/512^2\). Of the third check's cases, 153 were at the accumulation point. No finite grid substitutes for the neighbourhood quantifiers in (5) or (11).

A separate check of the algebra in Steps 1–2 of §3.3 used \(R_0=2,\ \gamma=1/4,\ L=16,\ B_0=50\). For \(p=2^{-k}\), \(k=10,11,12,13\), take \((\alpha,\sigma)=(1-p^2,2p)/(1+p^2)\). We used \(D=\sigma i/16\) for \(1\le i\le8\), \(\tau_1\in\{1/4,1/2,1\}\) and \(\tau_2\in\{0,1/4,1,2\}\). In coordinates relative to the endpoint, take the displacement to \(x_-\) to be \((-\gamma,h)\) for \(h\in\{-1,0,1\}\). All 1,152 combinations gave the predicted vertex height increment \(B_0D\), first slack \(\sigma D\) and second slack at least \(\sigma(B_0-3L-\alpha)D>0\). This checks the inequalities as scalar identities and bounds. It makes no claim that each tuple comes from a separate LP.

As an exact endpoint check, at \(\varepsilon_j=a_j=1/16\) we have \(\eta_j=1/128\) and
\[
          D_j^2=1/8224,\qquad d_j^2=1/128,\qquad
          \eta_j^2+2(r+a_j)^2=1153/16384,\qquad
          \Delta'_j=\sqrt{1153}/128-\sqrt2/8>0 .
\]

### 6.2. Relationship to the earlier results

[C] supplies the general refinement and finite-witness framework. [L] gives the fixed-matrix transfer argument for the moving budget field. [R] treats lower semicontinuity in kernel dimension at most two with a common bound on the original polyhedra and tests involving up to two limiting cuts together with the geometric constraints. Here \(Q_t\) has a common bound and \(P_t\) may be unbounded. Formula (2) removes \(Q_t\) from the distance computation and tests just one ball at a time. The upward estimates use the possible displacement of the two-row vertex. Neither a finite list of limiting normals nor a uniform angle condition is imposed. The converse for the endpoint test needs the hypotheses of §3.3.

The arguments needed here are given in the text. The references below specify the related results.

* **[L]** [*Sampling the global enlargement for compact families of moving balls*](03-sampling-the-global-enlargement-for-compact-ball-families.md), §§1 and 2.2, especially the budget convention and the transfer argument. SHA-256 `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107`.
* **[C]** [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md), Theorem 1, §§2.1–2.3, §3 and §5, Corollary 2. See in particular (8)–(12) and (14) there for the common ball margin, the refinement identity and compact limits. SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.
* **[R]** [*How right-hand sides and budgets affect the global enlargement in continuous LP corrections*](03-right-hand-side-and-budget-perturbations-of-the-global-enlargement.md), §§1–2, especially (1)–(4) and §2.3, for comparison with the earlier first-round and two-cut tests. SHA-256 `0da81ba46a4a7bcbcdd14c1d05e9e1e6f80604a48fcbc339aba95d6d63d069c2`.
