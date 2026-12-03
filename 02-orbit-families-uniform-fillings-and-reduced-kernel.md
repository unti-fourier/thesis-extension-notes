# Orbit families in absolute Hochschild cohomology

**Work in progress, 2 December 2026.** The orbit-family results below have been independently checked in writing. They have not been checked in Lean or peer reviewed. Priority remains unconfirmed.

A single dual bimodule can recover the bounded cohomology of the stabilizers of a finite family of orbits, in every finite degree and with the maximum of the quotient seminorms. For a countable family, the obstruction is whether coordinatewise coboundaries admit uniformly bounded primitives. With trivial complex stabilizer coefficients, degree two always admits such primitives. In degree three, even a trivial action of the free group on two generators gives a reduced coordinate kernel containing an isometric copy of $\ell^\infty/c_0$ which is the range of a norm-one projection.

## The comparison theorem

Let a countable discrete group $\Gamma$ act continuously on a nonempty compact Hausdorff space $X$. Write $D=C(X)$ over $\mathbb C$ and $A=A_0(\Gamma,X)=C(X,\ell^1(\Gamma))$, with
$$
 (ab)_r(x)=\sum_{s\in\Gamma}a_s(x)b_{s^{-1}r}(s^{-1}x),
 \qquad \|a\|_A=\sup_{x\in X}\sum_s|a_s(x)|.
$$
Write $u_s=1_X\delta_s$. Rows with finite group support are dense because the image of $X$ in $\ell^1(\Gamma)$ under any $a\in A$ is compact.

Fix a nonempty finite or countable family of orbits $(O_i)_{i\in I}$, base points $o_i\in O_i$, and stabilizers $H_i=\Gamma_{o_i}$. The points of each $O_i$ index a discrete set for the coefficient construction. Each orbit may be infinite or nonopen in $X$. For $O=O_i$, put
$$
 (\rho_O(a)f)(x)=\sum_s a_s(x)f(s^{-1}x),\qquad
 N_O=\mathcal B(c_0(O),\ell^\infty(O)),\qquad
 a\cdot T\cdot b=\rho_O(a)^{\ast\ast}T\rho_O(b).
$$
Here $\rho_O(a)$ is contractive in $a$ on $c_0(O)$, first for finite rows and then by density. Its bidual on $\ell^\infty(O)$ has the same formula. Set
$$
 E_O=c_0(O)\widehat\otimes_\pi\ell^1(O)=\ell^1(O;c_0(O)),\qquad
 N=\prod_{i\in I}^{\infty}N_{O_i}
   =\left(\bigoplus_{i\in I}^{1}E_{O_i}\right)^\ast .
$$
The product carries the supremum norm and coordinatewise unital $A$-bimodule actions. The preadjoints are given by the tensor actions induced by $\rho_O$. In particular, for $v\in E_O$ and $d\in D$, $(v\cdot d)_x=d(x)v_x$. For every finite family $d_j\in D_+$ this gives the right type (M) estimate
$$
 \sum_j\|v\cdot d_j\|=\left\|v\cdot\sum_j d_j\right\|
 \le \left\|\sum_j d_j\right\|_\infty\|v\|.
$$
Summation in the $\ell^1$ predual gives the same estimate for the product coefficient.

Use all bounded complex multilinear Hochschild cochains and the bounded group cochains $C_i^\bullet=C_b^\bullet(H_i;\mathbb C)$ with trivial scalar action. In both cases $H^n=Z^n/B^n$ has its quotient seminorm and $\overline H^n=Z^n/\overline{B^n}$ has its quotient norm. For seminormed spaces, $\prod^\infty$ means all families with bounded supremum of the coordinate seminorms.

**Theorem.** In every finite degree $n\ge0$, projection to the orbit coefficients and restriction to the stabilizers give a contractive surjection
$$
 \mathcal E_n:HH^n_{\rm cont}(A,N)\longrightarrow
       \prod_{i\in I}^{\infty} H_b^n(H_i;\mathbb C).
$$
For a prescribed family of classes the infimum of the seminorms of all its lifts equals its supremum seminorm. The following statements concern the seminorm of an individual lift.

1. For a finite family, $\mathcal E_n$ is a seminorm-preserving isomorphism for every $n\ge0$.
2. For a countably infinite family and $n\ge1$, $\mathcal E_n$ is injective precisely when the filling constants in [Uniform fillings](#uniform-fillings) are bounded outside a finite set. In that case it is a seminorm-preserving isomorphism. Degree zero gives the bounded product of the scalar invariant spaces. In degree two the filling constants are at most $1$ for every family.
3. For $F_2$ acting trivially on $X=\{0\}\cup\{1/i:i\ge1\}$ and the family of the orbits $\{1/i\}$, the kernel of the reduced coordinate map in degree three contains a norm-one complemented isometric copy of $\ell^\infty/c_0$. The projection is defined on all of $\overline{HH}_{\rm cont}^3(A,N)$. Its construction and cocycle appear in [The degree-three example](#the-degree-three-example).

## Comparison on one orbit

We give the cochain argument because the bound on its homotopy must be independent of the orbit. Fix $O$, let $o$ be its base point, $H=\Gamma_o$, and put $W=\ell^\infty(O)$ with its permutation action. Assigning positive probability to each point of the countable set $O$ gives a quasi-invariant probability and a measurable equivariant map $O\to X$ by inclusion. Its $L^1$ predual is isometric to $\ell^1(O)$ by multiplication by the weights. Thus $M=\mathcal B(D,W)$ is an instance of the anchored coefficient in the earlier public split comparison. That note records a Lean check of the split injection and equality of seminorms for its anchored row completion. We give the surjectivity argument for the discrete orbit coefficient here. [The absolute Hochschild comparison in every finite degree, 2026](https://github.com/unti-fourier/thesis-extension-notes/blob/d3a9dc176cc41eede1c43e4d559b3f83f2ad5095/02-all-finite-degrees-absolute-comparison.md)

On $M$, the left action is composition with $\rho_O(a)^{\ast\ast}$, and the right action is precomposition with $(\tau(b)p)(x)=\sum_s b_s(x)p(s^{-1}x)$ on $D$. These actions have preadjoints on $D\widehat\otimes_\pi\ell^1(O)$. A row of $T\in N_O$ is an $\ell^1(O)$ sequence $(T_{xy})_y$. By the Riesz representation theorem, a row of $U\in M$ is a finite regular complex measure $\mu_x$ on $X$. The contractions
$$
 (QT)(p)(x)=\sum_{y\in O}T_{xy}p(y),\qquad
 (PU)_{xy}=\mu_x(\{y\})
$$
satisfy $PQ=1$. They intertwine both actions. For $d u_s$, the left action replaces $\mu_x$ by $d(x)\mu_{s^{-1}x}$ and the right action gives mass $d(sy)\mu_x(\{sy\})$ at $y$. These formulas also hold on the atomic rows. Finite-row density gives the assertion for $A$.

On bounded inhomogeneous group cochains with coefficients in $W$, write $q_j=g_1\cdots g_j$, $q_0=e$. For $x\in O$ and $p\in D$ the anchored comparison and its left inverse are
$$
 \begin{aligned}
 (\Phi z)(d_1u_{g_1},\ldots,d_nu_{g_n})(p)(x)
    &=z(g_1,\ldots,g_n)(x)\,p(q_n^{-1}x)
           \prod_{j=1}^n d_j(q_{j-1}^{-1}x),\\
 (L F)(g_1,\ldots,g_n)&=F(u_{g_1},\ldots,u_{g_n})(1_X).
 \end{aligned}
$$
In degree zero $\Phi w$ sends $p$ to $p|_O\,w$. Summing absolute values from the last group variable to the first bounds the first formula by $\|z\|_\infty\|p\|_\infty\prod_j\|a_j\|_A$ on finite rows. The formula extends by density. Multiplying adjacent inputs merges adjacent group increments. The left action on the output gives the first group face. At the last face of $\Phi$, the right action sends $p$ to $\tau(d u_g)p=d\,(p\circ g^{-1})$. For $L$ the last face uses $\tau(u_g)1_X=1_X$. Hence both maps commute with the alternating differentials and are contractive, with $L\Phi=1$. The endpoint point mass in the first formula gives $Q_\#P_\#\Phi=\Phi$, where a subscript $\#$ denotes postcomposition.

Here $D$ is a unital subalgebra of $A$. Call a cochain relative if it is $D$-linear at the ends and balanced over $D$ at adjacent inputs, with the $D$-central elements in degree zero. The image of $\Phi$ is exactly this subcomplex. Indeed, the displayed formula is relative. Conversely, moving $p$ across all group entries of a relative $F$ gives
$F(u_{g_1},\ldots,u_{g_n})(p)(x)=p(q_n^{-1}x)(L F)(g_1,\ldots,g_n)(x)$.
Moving the $d_j$ to the left then gives $F=\Phi L F$ on monomials and hence on $A$. In degree zero centrality gives $F(p)(x)=p(x)F(1_X)(x)$.

The qualitative comparison with relative cohomology for a closed amenable subalgebra and dual coefficients is Lykova’s Theorem 2.6 (1999). Here $D\subset A$ is such a subalgebra. The explicit homotopy below gives the bound needed across orbits. [Lykova, *Relative cohomology of Banach algebras*, Theorem 2.6](https://jot.theta.ro/jot/archive/1999-041-001/1999-041-001-002.pdf#page=10)

Take independent unitaries $v_j$ with a common finitely supported probability law $\mu$ on the discrete abelian group of unitaries of $D$. Put $b_j=v_{j-1}^{-1}a_j v_j$ and define
$$
 \begin{aligned}
 (P_\mu^n F)(a_1,\ldots,a_n)
   &=\mathbb E\,[v_0 F(b_1,\ldots,b_n)v_n^{-1}],\\
 (h_\mu^n F)(a_1,\ldots,a_{n-1})
   &=\sum_{j=0}^{n-1}(-1)^j\,
     \mathbb E\,[F(a_1,\ldots,a_j,v_j,b_{j+1},\ldots,b_{n-1})v_{n-1}^{-1}]
       \quad(n\ge1).
 \end{aligned}
$$
Set $h^0=0$. In $\delta h_\mu+h_\mu\delta$, faces before and after the insertion cancel against the corresponding adjacent-index terms. The two faces at the insertion telescope from $P_\mu$ to the identity, giving $\delta h_\mu+h_\mu\delta=P_\mu-1$. For instance, in degree zero the remaining expression is $\mathbb E[v_0 F v_0^{-1}]-F$. Unitary multiplications are isometries, so $\|P_\mu^n\|\le1$ and $\|h_\mu^n\|\le n$.

Take one pointwise weak-star ultralimit along a Følner net of these laws, common to all cochains and inputs. The endpoint actions have preadjoints, so the prism identity passes to the limit. Invariance under translating each vertex label separately gives the two endpoint identities and internal balancing for unitaries and then for their linear span $D$. Relative cochains are fixed for each tuple of labels. Thus the limiting $P_{\rm rel}$ projects onto $\operatorname{im}\Phi$. With $B=1-\Phi L$, we have $BP_{\rm rel}=0$ and $B^2=B$. Consequently $K=-B h B$ satisfies $\delta K+K\delta=1-\Phi L$ and $\|K^n\|\le4n$.

It follows that $\Phi_O=P_\#\Phi$ and $L_O=LQ_\#$ are contractions with $L_O\Phi_O=1$. The homotopy $P_\#KQ_\#$ gives $1-\Phi_O L_O$ with the same bound. The limiting operation took place in $M$ before the bounded coefficient map $P$ was applied.

For completeness, in the homogeneous group model evaluation at $o$ identifies $\Gamma$-equivariant $W$-valued cochains with bounded, left $H$-invariant scalar functions on $\Gamma^{n+1}$. Choose $t_xo=x$ and $t_o=e$. The inverse sends $f$ to the cochain with value $f(t_x^{-1}\mathbf v)$ at $x\in O$, independent of the choice of $t_x$ by $H$-invariance. The vertex retraction $r(v)=v t_{v^{-1}o}$ from $\Gamma$ to $H$ is left $H$-equivariant. Pullback by $r$ gives the Shapiro map $\mathrm{Sh}$ and restriction to $H^{n+1}$ gives $\mathrm{res}$, with $\mathrm{res}\,\mathrm{Sh}=1$. For the inclusion $\iota:H\hookrightarrow\Gamma$, the vertex prism from $\iota r$ to the identity has $n$ terms. Its $j$th term on $f$ is $(-1)^jf(\iota r x_0,\ldots,\iota r x_j,x_j,\ldots,x_{n-1})$. Alternating deletion gives a homotopy $J_H$ for $1-\mathrm{Sh}\,\mathrm{res}$ of norm at most $n$.

Combining the two comparisons gives $S_i=\Phi_{O_i}\mathrm{Sh}$ and $R_i=\mathrm{res}\,L_{O_i}$, using the isometric identification $z_{\rm hom}(v_0,\ldots,v_n)=v_0\cdot z(v_0^{-1}v_1,\ldots,v_{n-1}^{-1}v_n)$. Its inverse evaluates at $(e,q_1,\ldots,q_n)$. Explicitly, for $h_j\in H_i$, $R_iF(\mathbf h)=\sum_{y\in O_i}F(u_{h_1},\ldots,u_{h_n})_{o_i y}$. We have $R_i S_i=1$. Adding $\Phi_{O_i}J_{H_i}L_{O_i}$ to the preceding orbit homotopy gives a homotopy for $1-S_i R_i$ with norm at most $5n$ in degree $n$. Bounded multilinear maps to $N$ are isometrically the bounded product of maps to $N_{O_i}$, with coordinatewise differential. The uniform bound therefore gives
$$
 HH^n_{\rm cont}(A,N)\ \cong\
 H^n\!\left(\prod_i^\infty C_i^\bullet\right)
$$
on the unreduced quotients. Both directions are contractive, so the isomorphism preserves the quotient seminorms and also descends to the reduced quotients. Under this identification $\mathcal E_n$ takes coordinate classes. Coordinate projections commute with the comparison already on cochains.

## Uniform fillings

The following argument applies to a family of complex Banach cochain complexes with uniformly bounded differentials in each fixed degree. Write $C_\infty^\bullet=\prod_i^\infty C_i^\bullet$. Any family $(\alpha_i)$ with $\sup_i\|\alpha_i\|<\infty$ has cocycle representatives $z_i$ with $\|z_i\|\le\|\alpha_i\|+\varepsilon$ for a common $\varepsilon>0$. This proves surjectivity and the asserted infimum over all lifts, since coordinate projection is contractive.

Fix $n\ge1$, let $D_i=\delta_i^{n-1}$, and let $\mathbb B_i$ denote the closed unit ball of $C_i^{n-1}$. For a particular bounded family of cocycles $z=(z_i)$ one has
$$
 \|[z]\|=\inf_{0\le M<\infty}\sup_i
       \operatorname{dist}\bigl(z_i,D_i(M\mathbb B_i)\bigr).
 \tag{1}
$$
At fixed $M$ choose coordinate approximants to within a common $\varepsilon$ of those distances. The resulting primitive candidate is bounded by $M$, proving the equality. For an exact $v$ put
$$
 \operatorname{Fill}_i(v)=\inf_{D_i b=v}\|b\|,\qquad
 \lambda_i=\sup_{v\in\operatorname{im}D_i,\ \|v\|\le1}
                       \operatorname{Fill}_i(v).
$$
A family of coordinate boundaries is a global boundary precisely when $\sup_i\operatorname{Fill}_i(z_i)<\infty$. This holds automatically for a finite family. It also holds if all but finitely many $\lambda_i$ have a common finite bound. The exceptional coordinates then require only finitely many individual primitives. Injectivity together with the lift-infimum formula gives equality of seminorms. In degree zero there are no incoming boundaries and the invariants form their bounded product.

Conversely, if no cofinite set has a uniform bound, choose distinct $i_k$ with $\lambda_{i_k}>2k^2$ for $k\ge2$. There exist coordinate **boundaries** $z_{i_k}$ with
$$
 \|z_{i_k}\|\le1,\qquad
 \operatorname{dist}\bigl(z_{i_k},D_{i_k}(k\mathbb B_{i_k})\bigr)>1-1/k .
 \tag{2}
$$
Otherwise every boundary $v$ at that coordinate could be approximated by $D_{i_k}b$ with $\|b\|\le k\|v\|$ and error at most $(1-1/(2k))\|v\|$. The residual is again a boundary. Iteration gives a convergent sum of primitives of norm at most $2k^2\|v\|$, a contradiction. Put these $z_{i_k}$ at the chosen coordinates and zero elsewhere. Against any globally bounded primitive candidate, (2) applies for all sufficiently large $k$. Its class therefore has quotient seminorm $1$ although all its coordinate classes vanish. This proves necessity for the unreduced map, and the same family remains nonzero in the kernel of the reduced map.

For degree two with trivial scalars there is a single formula for all groups,
$$
 (\mathcal D z)(g)=\sum_{j=0}^{\infty}2^{-j-1}
                    z(g^{2^j},g^{2^j}).
$$
This operator has norm at most $1$. For $z=\delta b$, the identity $(\delta b)(g,g)=2b(g)-b(g^2)$ makes the first $m$ terms telescope to $b(g)-2^{-m}b(g^{2^m})$. Thus $\mathcal D\delta b=b$ for bounded $b$, and $\lambda_i\le1$. This proves the countable degree-two assertion. In degree one a bounded scalar cocycle is a bounded homomorphism to $(\mathbb C,+)$ and hence zero.

Li, Löh and Moraschini prove that the coordinate map for a bounded product is a continuous isomorphism with continuous inverse when the differential norms are bounded in each degree and one filling constant is valid for the entire family in the degree in question. The relevant statements are Definition A.9, Remark A.14 and Theorem A.15 of their 2022 preprint, published online in 2024. Their Propositions 5.12 and 5.14 use uniform bounded acyclicity for stabilizer families. Equation (2) treats failure of uniform filling on every cofinite subfamily. [Li–Löh–Moraschini, *Bounded acyclicity and relative simplicial volume*, Theorem A.15](https://arxiv.org/html/2202.05606v1#A1.Thmdefn15) · [Journal version](https://doi.org/10.1142/S1793525324500365)

## The degree-three example

Let $F_2$ act trivially on the compact convergent sequence $X$ in the theorem. At $x_i=1/i$ the orbit is a singleton with stabilizer $F_2$. The coefficient is $N=\ell^\infty(\mathbb N)$ with predual $\ell^1(\mathbb N)$, and $a\in A$ acts on either side at coordinate $i$ by the character $\chi_i(a)=\sum_g a_g(x_i)$.

Franceschini, Frigerio, Pozzetti and Sisto prove that their real zero-norm space $N_0^3(F_2)$ has dimension $2^{\aleph_0}$ (Theorem 2 of the 2017 preprint, published in 2019). Its inclusion in the kernel $N^3(F_2)$ of the ordinary quotient seminorm supplies a nonzero class of seminorm zero. In the isometrically equivalent inhomogeneous model, this means that $\delta C_b^2(F_2;\mathbb R)$ is nonclosed. A finite filling constant would make its norm equivalent to the Banach norm on $C_b^2/\ker\delta$, forcing closed range. Hence this filling constant is infinite. For a real boundary $z$ and a complex cochain $b$, both $\|\operatorname{Re}b\|\le\|b\|$ and $\|z-\delta\operatorname{Re}b\|\le\|z-\delta b\|$ hold. The distance in (2) is therefore the same over the real and complex scalars. We may use every index $k\ge2$ and choose real boundaries $z_k$ as in (2). [Franceschini–Frigerio–Pozzetti–Sisto, *The zero norm subspace of bounded cohomology of acylindrically hyperbolic groups*, Theorem 2](https://arxiv.org/html/1703.03752v1#Thmpropintro2) · [Journal version](https://doi.org/10.4171/CMH/456)

Given $c=(c_k)_{k\ge2}\in\ell^\infty$, set $w(c)_k=c_kz_k$ and set $w(c)_1=0$. Then
$$
 \|[w(c)]\|=\limsup_{k\to\infty}|c_k|=\|c+c_0\|_{\ell^\infty/c_0}.
 \tag{3}
$$
For the upper bound, remove any finite head using individual primitives and bound the remaining supremum by $\sup_{k>m}|c_k|$. For the lower bound let $L=\limsup|c_k|>0$ and take a subsequence with $|c_{k_j}|\to L$. For each candidate $b$ with $\|b\|_\infty=M$, eventually $M/|c_{k_j}|\le k_j$. Dividing $b_{k_j}$ by $c_{k_j}$ and applying (2) gives residual norm greater than $|c_{k_j}|(1-1/k_j)$. This proves (3), including $L=0$ by the upper bound. Thus $J(c+c_0)=[w(c)]$ is an isometry into the kernel of the **reduced** coordinate map. Reduction matters. With $c_k=k^{-1/2}$, the seminorm is zero, but any primitive at coordinate $k$ has norm greater than $\sqrt{k}$ by (2).

To obtain the projection, separate $z_k$ from $D_k(k\mathbb B_k)$ enlarged by the open ball of radius $r_k$, where $1-1/k<r_k<\operatorname{dist}(z_k,D_k(k\mathbb B_k))$. Real Hahn–Banach separation on $C_b^3(F_2;\mathbb C)$ gives a norm-one real functional $\ell_k$. Its complexification $\phi_k(v)=\ell_k(v)-\mathrm i\ell_k(\mathrm i v)$ has norm one. The supremum of its real part on the enlarged set is $k\|D_k^\ast\phi_k\|+r_k$, so
$$
 \operatorname{Re}\phi_k(z_k)-k\|D_k^\ast\phi_k\|
      \ge r_k>1-1/k .
$$
Since $|\phi_k(z_k)|\le1$, this gives $\|D_k^\ast\phi_k\|<k^{-2}$ and $|1-\phi_k(z_k)|^2<2/k$. The map
$$
 T([v])=(\phi_k(v_k))_{k\ge2}+c_0
$$
is a contraction on the whole reduced cohomology of the bounded product. Indeed $|\phi_k(D_k b_k)|\le k^{-2}\|b\|_\infty$ for a bounded primitive family, so evaluation kills the coboundaries in $\ell^\infty/c_0$ and also kills their closure. Now $TJ=1$ because $c_k(\phi_k(z_k)-1)\to0$ for every bounded $c$. Thus $JT$ projects onto $J(\ell^\infty/c_0)$ with norm exactly one.

In absolute Hochschild cochains the representative associated to $c$ is
$$
 F_c(a^1,a^2,a^3)_i
  =\sum_{g_1,g_2,g_3\in F_2} w(c)_i(g_1,g_2,g_3)
                    \prod_{j=1}^3 a^j_{g_j}(x_i).
$$
The sum converges absolutely and $\|F_c\|\le\|c\|_\infty$. Formula (3) gives the exact Hochschild quotient seminorm $\limsup_k|c_k|$, since extension and restriction are contractive and restriction recovers $w(c)$. Restriction evaluates an arbitrary cochain at $(u_{g_1},u_{g_2},u_{g_3})$ and takes its $i$th coordinate. Writing $S_\ast,R_\ast$ for the induced product comparison maps, the embedding is $S_\ast J$, its contractive left inverse is $T R_\ast$, and the projection is $S_\ast J T R_\ast$. Every coordinate of $F_c$ is an actual coboundary. Equations (2) and (3) and the separating functionals give the complemented subspace for any bounded product with these witnesses. In the present action the characters $\chi_i$ and the two comparison maps realize it in absolute Hochschild cohomology. The construction depends on choices of boundaries and separating functionals. It leaves the rest of the coordinate kernel undetermined.
