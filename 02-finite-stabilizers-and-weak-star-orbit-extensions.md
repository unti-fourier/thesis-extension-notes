# Finite stabilizers and weak-star orbit extensions

**Work in progress.** The criterion below has been checked in Lean 4.27.0. This note has not been peer reviewed. Priority is unconfirmed.

Let a countable discrete group $\Gamma$ act continuously on a compact Hausdorff space $X$. Fix $x\in X$, write $H=\Gamma_x$ and $O=\Gamma x$, and use $O$ as a discrete index set. Put
$$
W=\ell^\infty(O),\qquad Y_q=O^{q+1}\times O,\qquad K^q=\ell^\infty(Y_q)\quad(q\geq 0).
$$
Write $\rho(y)=s$ for the last coordinate of $y=(v_0,\ldots,v_q,s)$. The group acts diagonally on $Y_q$. Its action on $K^q$ is $(gb)(y)=b(g^{-1}y)$, and the left action of $C(X)=C(X,\mathbb C)$ is $(fb)(y)=f(s)b(y)$. For each index set $I$ we use the specified predual $\ell^1(I)$ and the complex bilinear pairing $\langle b,\xi\rangle=\sum_{i\in I}b(i)\xi(i)$.

**Theorem.** Fix any one degree $q\geq 0$. In the category with specified preduals and admissible injections defined below, $K^q$ is relatively injective if and only if $H$ is finite. Thus relative injectivity in one degree implies it in every degree. The equivalence also holds in the group-only category defined below.

## The extension property

A coefficient $U=U_\ast^\ast$ has a specified separable complex Banach predual. On $U_\ast$, $\Gamma$ acts by complex linear isometries $\pi_U(g)$ and $C(X)$ acts on the right by a unital contractive complex module action. The actions satisfy $\pi_U(g)(v\cdot f)=(\pi_U(g)v)\cdot(gf)$, where $(gf)(z)=f(g^{-1}z)$. The predual has right type (M) if, for every finite family of nonnegative real-valued $f_i\in C(X)$,
$$
\sum_i\|v\cdot f_i\|\ \leq\ \Big\|\sum_i f_i\Big\|_\infty\|v\|\qquad(v\in U_\ast).
$$
We require this condition of every coefficient. The dual group action is the transpose of $\pi_U(g^{-1})$, and the dual left action of $f$ is the transpose of right multiplication by $f$.

A morphism is bounded, complex linear, $\Gamma$-equivariant, $C(X)$-linear and weak-star continuous for the specified preduals. An admissible injection $j:U\to B$ is a morphism with a weak-star continuous, $C(X)$-linear left inverse $r:B\to U$ of norm at most one. The splitting $r$ may be nonequivariant. For every such $U,B,j,r$ and every morphism $L:U\to K^q$, relative injectivity asks for a morphism $\widetilde L:B\to K^q$ satisfying
$$
\widetilde L j=L,\qquad \|\widetilde L\|\leq\|L\|.
$$
If $j$ is contractive, the extension identity also gives the reverse norm inequality.

Weak-star continuity supplies the preadjoints used in both directions. If $F:E_\ast^\ast\to V_\ast^\ast$ is weak-star continuous, then $b\mapsto (Fb)(v)$ is a weak-star continuous scalar functional for each $v\in V_\ast$. Continuity at zero bounds it on a neighborhood defined by finitely many evaluations. It therefore vanishes on their common kernel and is a linear combination of those evaluations. It equals $b\mapsto b(F_\ast v)$ for a unique $F_\ast v\in E_\ast$. The pairing gives linearity of $F_\ast$ and $\|F_\ast\|=\|F\|$.

## How a finite stabilizer extends every morphism

Write $\delta_i$ for a unit point mass. For $s\in O$, the set of $t$ such that $tx=s$ is a coset of $H$. When $H$ is finite it carries the probability weights
$$
w_s(t)=|H|^{-1}\mathbf 1_{\{tx=s\}},\qquad w_{gs}(gt)=w_s(t).
$$
For $\xi\in\ell^1(Y_q)$ set $(S_q\xi)(t,y)=w_{\rho(y)}(t)\xi(y)$. Summing over $t$ defines $Q:\ell^1(\Gamma\times Y_q)\to\ell^1(Y_q)$. The weights give $QS_q=1$ and $\|S_q\xi\|_1=\|\xi\|_1$. The displayed covariance makes $S_q$ equivariant. It is right $C(X)$-linear because both multipliers evaluate $f$ at $\rho(y)$. This uses transitivity only on $O$.

Take the preadjoints of $j,r,L$ and define $A:\ell^1(\Gamma\times Y_q)\to B_\ast$ by its columns
$$
A\delta_{(t,y)}=\pi_B(t)\,r_\ast L_\ast\delta_{t^{-1}y}.
$$
Each column has norm at most $\|L\|$, so summation against an $\ell^1$ vector gives $\|A\|\leq\|L\|$. Simultaneous translation of $(t,y)$ by $g$ translates the column by $\pi_B(g)$. Multiplication of that column by $f$ pulls $f$ back along $z\mapsto tz$ before applying $\pi_B(t)$. Since $r_\ast$ and $L_\ast$ are right module maps, the resulting scalar is $f(t\rho(t^{-1}y))=f(\rho(y))$. Finally $j_\ast r_\ast=1$ and equivariance of $j_\ast,L_\ast$ give $j_\ast A\delta_{(t,y)}=L_\ast\delta_y$. Density of the finite sums gives $j_\ast A=L_\ast Q$.

Now $T=A S_q$ satisfies $j_\ast T=L_\ast$. The formula $\langle\widetilde L b,\xi\rangle=b(T\xi)$ defines the required weak-star continuous extension, with both intertwining properties and $\|\widetilde L\|=\|T\|\leq\|L\|$. The finite averaging argument itself requires no countability assumption on $\Gamma$.

## How one degree detects an infinite stabilizer

Test the extension property with $D=\ell^\infty(\Gamma\times O)$, with diagonal action and output $s$. Take $j:W\to D$, $(ju)(t,s)=u(s)$, and $r_0:D\to W$, $(r_0 b)(s)=b(e,s)$. The three index sets $O,\Gamma\times O,Y_q$ are countable, so their $\ell^1$ preduals are separable. In each case
$$
\sum_i\|\xi\cdot f_i\|_1
=\sum_z|\xi(z)|\sum_i f_i(\rho(z))
\leq \|\xi\|_1\Big\|\sum_i f_i\Big\|_\infty .
$$
Here $\rho$ denotes the output on the relevant index set. This verifies right type (M) for the actual test objects and target.

Let $\Delta_q(s)=((s,\ldots,s),s)$. Pullback along $\rho$ and $\Delta_q$ gives morphisms $i_q:W\to K^q$ and $R_q:K^q\to W$ with $R_qi_q=1$. Each of $j,r_0,i_q,R_q$ is a contraction with a specified preadjoint. For a pullback along an index map $a$ the preadjoint sends $\delta_i$ to $\delta_{a(i)}$. All four maps preserve the output, $j,i_q,R_q$ are equivariant, and $r_0j=1$. Hence this injection satisfies the same admissibility conditions as in the finite direction.

An extension $V:D\to K^q$ of $i_q$ would give an equivariant weak-star continuous $P=R_qV$ with $Pj=1$. Thus $c=P_\ast\delta_x\in\ell^1(\Gamma\times O)$ is $H$-invariant. Pairing $Pj\mathbf 1_{\{x\}}=\mathbf 1_{\{x\}}$ with $\delta_x$ gives $\sum_{t\in\Gamma}c(t,x)=1$. If $H$ is infinite, every $H$-orbit in $\Gamma\times O$ is infinite by freeness on the first coordinate. An invariant $\ell^1$ vector is constant on each such orbit and must vanish. This contradiction uses only the chosen degree. Countability supplies separability of the test preduals. The vanishing of the invariant vector itself holds for an arbitrary infinite $H$.

## The group-only and ordinary extension problems

In the group-only version the objects retain their specified separable preduals and isometric group actions. The conditions on $j,r,L,\widetilde L$ retain weak-star continuity, the same equivariance requirements, the contractive splitting, the extension identity and its norm bound. All $C(X)$ actions, module-linearity requirements and the type (M) condition are removed. To identify this version with the proved criterion, use the constant output $O\to\{\ast\}$ while keeping the same $\Gamma$-set $O$. Every unital complex-linear action of $C(\{\ast\})=\mathbb C$ is scalar multiplication. It automatically satisfies type (M), and every complex-linear map commutes with it.

In Monod's ordinary relative injectivity, an admissible injection splits contractively on the underlying Banach spaces and the extension may be any bounded equivariant map. For the same countable orbit and $W$, amenability of $H$ suffices for ordinary relative injectivity of every $K^q$. Apply Corollary 7.5.9 with $G'=G=\Gamma$ and $E=W$, giving $O$ a probability measure positive at every point. Conversely, ordinary relative injectivity of a single $K^q$ passes to its equivariant contractive retract $W$. Theorem 5.7.1(i)–(ii) and Examples 5.4.1(i) then give amenability of $H$. For the one-point action of $\mathbb Z$, an invariant mean splits the constants in $\ell^\infty(\mathbb Z)$ in the ordinary sense. A weak-star continuous invariant mean would require a translation-invariant $\ell^1(\mathbb Z)$ vector of total mass one. [N. Monod, *Continuous Bounded Cohomology of Locally Compact Groups* (2001), Definitions 4.1.1–4.1.2, Examples 5.4.1(i), Theorem 5.7.1 and Corollary 7.5.9](https://doi.org/10.1007/b80626)

## Verification scope

Lean 4.27.0 checked the test coefficients and maps, both implications in each degree, the all-degrees statement, the specialization to an actual point orbit, and the group-only criterion. The point-orbit declaration assumes compactness and continuity of each group translation, which hold in the compact Hausdorff setting stated above. The three modules passed individual checks. A fresh Lean process imported the compiled modules and displayed the types and transitive axioms of the main declarations, including `point_orbit_iff` and `group_relative_iff_finite`. The checks and independent import exited successfully. The reported axioms were `propext`, `Classical.choice` and `Quot.sound`. This verification concerns the extension property of the individual terms of the orbit resolution. The comparison with ordinary relative injectivity above follows from the cited literature. [Earlier WIP on orbit resolutions with preadjoints](02-orbit-resolutions-with-preadjoints.md)
