# Dual repair constants, visible normals and sharp Hölder moduli for continuous LP corrections

**Research note (WIP).** The underlying mathematical proposal passed an independent written audit with the qualifications incorporated below. The supplementary direct repair argument and counterexamples were checked again during drafting. The full English manuscript has undergone an independent audit. This version incorporates the resulting correction and clarifications. This work has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

**Abstract.** For a subsystem of convex constraints, how far must a point move to satisfy them simultaneously if it nearly satisfies each of them? In a continuous linear programme the points to be tested already belong to the initial budget set. We give a dual formula for the best uniform error bound on that set. It accounts for the row offsets and the evaluation domain as well as the normals. One function of a coefficient bound gives the optimal linear and Hölder constants, detects uniform sequential repair and, after localization, recovers the exact distance obstruction at a candidate for the second refinement.

For all supporting half-spaces of a fixed finite family of compact convex sets inside a polytope, we characterize uniform repair by the sections cut out by positively dependent normals. In this setting sequential repair implies a linear bound. For a single source set the best ratio at an exterior point is the reciprocal of the least length of a convex combination of visible unit normals, with a bound on the number used. The largest subsystem distance is unchanged when sets are replaced by their supports, although the corresponding best constants in one linear programme are \(1,\sqrt2\) and \(+\infty\) for three different representations.

Finally, we keep the two budget normals at every junction fixed and move only the cuts. The resulting continuous programmes realize every positive Hölder exponent up to one, logarithmic repair and failure of uniform sequential repair. For whole sets and for the natural rows we compute an exact penalized residual. For the full list of supporting rows we prove estimates of the same order for the modulus and give explicit counterexamples to both the residual identity and the original numerical upper bound.

## 1. The evaluation domain and the choice of constraints

### 1.1. Linear programmes and actual limits

We use the setting of [U, §§1.1–1.4]. Time varies over a nondegenerate compact real interval \(T\), with relative neighbourhoods at its endpoints. The matrices \(A,H\) are fixed, and \(b,f,c,a\) are continuous in time, with \(a\ge0\). The list of rows of \(H\) may be empty. Write
\[
\begin{aligned}
 E&=\ker A,\quad k=\dim E\ge1,\quad L_u=\{X\in\mathbb R^N:AX=b(u)\}=o(u)+E,\\
 P_u&=\{X\in L_u:X\ge0\},\qquad Q_u=P_u\cap\{X:HX\le f(u)\},\\
 V(u)&=\min_{X\in P_u}c(u)^\top X,\qquad
 F_0(u)=Q_u\cap\{X:c(u)^\top X\le V(u)+a(u)\}.
\end{aligned}
\]
Here \(o(u)\) is the continuous solution in \(E^\perp\). The original problem on \(P_u\) is feasible with finite value, the \(Q_u\) are uniformly bounded, and there is a continuous selection \(p_0(u)\in F_0(u)\). In particular the optimum is computed before imposing the rows of \(H\). A ball family in [U] has jointly continuous centres and nonnegative radii over time and a compact Hausdorff label space. Its intersection meets \(F_0(u)\) at each time. The global price is the infimum of the common nonnegative increments of the radii that permit a continuous selection satisfying all linear and enlarged ball conditions. Our estimates concern the linear constraints. The examples below use a single redundant ball.

All norms and distances in the variable space are Euclidean. For a nonempty closed convex set \(C\), let \(\Pi_C X\) denote its nearest point to \(X\). Write \(d(X,C)=\|X-\Pi_C X\|\). Define the linear refinements by
\[
 F_{i+1}(t)=\{X\in F_i(t):d(X,F_i(u))\longrightarrow0
                                  \text{ as }u\to t\}.
\]
Let \(\mathcal H_0(t)\) consist of the actual Hausdorff limits of \(F_0(u_j)\) along sequences \(u_j\to t\), including constant sequences. Then
\[
 F_1(t)=\bigcap_{D\in\mathcal H_0(t)}D,\qquad
 p_0(t)\in D\subseteq F_0(t)\quad(D\in\mathcal H_0(t)).
\]
Here the last inclusion uses the closed graph of \(F_0\).

We recall why these facts apply even if \(P_u\) is unbounded. Point transfer for fixed linear equations with nonnegative variables gives a displacement bounded by a constant times the change of feasible right-hand side. To see this for a matrix \(M\), write the difference of two feasible nonnegative vectors as \(Dv\), with \(D\) a diagonal sign matrix and \(v\ge0\). Minimize \(\|w\|_1\) subject to \(0\le w\le v\) and \(MDw=MDv\). On the positive support of a minimizer there is no nonzero nonnegative null vector of \(MD\), since one could subtract a small multiple of it. On the unit simplex of each such nonempty support the norm of \(MDw\) has positive minimum. There are only finitely many signs and supports. This bounds \(\|w\|_1\) by a constant times \(\|MDv\|\). Moving by \(Dw\) preserves nonnegativity and gives the new right-hand side. The same argument with slack variables applies to \(Q_u\).

On \(P_u\), a dependence among the columns indexed by the positive support allows motion at nonincreasing cost until a coordinate vanishes. Indeed a nonnegative direction of nonpositive cost must have zero cost by boundedness below and can be reversed. Iteration leaves independent columns, with fixed left inverses on their images. The finite list of such supports gives attainment and uniformly bounded choices of optimizers for bounded data. Transfer of these optimizers in both directions gives continuity of \(V\), hence the closed graph. Each \(F_0(u)\) is a polytope with a common bound on its number of vertices, since the number of defining rows is bounded. Pad vertex lists by repetition to a common length. Every sequence has a subsequence with convergent lists, and the convex hulls converge in Hausdorff distance to the hull of the limit list. In particular each actual limit is a polytope. Subsequence extraction proves the formula for \(F_1\), and continuity of \(p_0\) gives the common point.

### 1.2. Three ways to count constraints

At every time \(u\) fix a family \(\mathscr A(u)\) of nonempty relatively closed convex subsets of \(L_u\) with
\[
 F_1(u)=\bigcap_{C\in\mathscr A(u)} C,\qquad
 \text{for every } C\in\mathscr A(u)\text{ there is a }D\in\mathcal H_0(u)
 \text{ with }D\subseteq C .
\]
Each constraint thus contains \(p_0(u)\). We use the following conventions.

* **Whole sets.** Each member of \(\mathcal H_0(u)\) counts once.
* **Natural rows.** Count the nontrivial geometric rows, including nonnegativity, and the limiting budget rows individually. If an actual limit is smaller than its ordinary cut, also include its supporting rows as in [U, §1.4].
* **All supporting rows.** Use every supporting half-space of every member of \(\mathcal H_0(u)\). Several rows can come from the same set. Each row counts once.

For fixed \(u\) we translate \(L_u\) by \(-o(u)\) and work in \(E\). A physical inequality \(l^\top X\le b_*\) with \(\pi_E l\ne0\) has unit normal \(\pi_E l/\|\pi_E l\|\) and offset \((b_*-l^\top o(u))/\|\pi_E l\|\). A zero projection gives an automatic inequality because of the common point. Write \(l=c(v)\) and \(b_*=V(v)+a(v)\) in this normalization at time \(v\). The limiting budget rows are obtained by taking finite limits of the signed unit normal and offset along nonzero projections as \(v\to u\), including constant sequences. This agrees with [U, §1.3] by the point transfer and bounded optimizer argument above. At a zero projection the constant sequence gives \(Q_u\), and other sequences can give smaller sets. Divergence of the normalized offset to \(+\infty\) leaves the entire geometric fibre in the limit. An ordinary cut intersects \(Q_u\) with the limiting half-space. Each actual limit along the corresponding sequence is contained in the cut. A strict point in \(Q_u\) gives equality by mixing towards it and transferring the mixture. In the absence of such a point, retaining the supports of every proper limit ensures the required intersection. Separation by the direction from a closest point proves exactness of the all-support representation.

### 1.3. The quantities to be estimated

Fix \(1\le s\le k\). At a single time \(u\) put \(F=F_0(u)\). For a subsystem \(J\) of at most \(s\) constraints \(C_i\) from that time, define
\[
 P_J=\bigcap_{i\in J}C_i,\qquad
 e_J(X)=\max_{i\in J}d(X,C_i),\qquad
 d_J(X)=d(X,P_J).
\]
All members use the same instantaneous data. The subscript \(J\) on \(P_J\) denotes an intersection, distinct from the original feasible set \(P_u\). For the empty family use \(P_\varnothing=L_u\) and \(e_\varnothing=0\). In ratios and dual formulae use nonempty \(J\). Suprema of nonnegative quantities include zero, infima over empty sets are \(+\infty\), and the extended reciprocals of \(0,+\infty\) are \(+\infty,0\), respectively.

The best uniform linear constant and the modulus of repair are
\[
 \mathfrak H_s=\sup_{\substack{u,J,\ X\in F_0(u)\\ e_J(X)>0}}
                 \frac{d_J(X)}{e_J(X)},\qquad
 \Omega_s(r)=\sup_{\substack{u,J,\ X\in F_0(u)\\e_J(X)\le r}}d_J(X)
 \quad(r\ge0).
\]
The evaluation domain includes **all of \(F_0(u)\)**, including its boundary. The intersection \(P_J\) itself need not lie in that domain. We always measure distance to \(P_J\) as defined, without adjoining \(F_0(u)\) to the selected constraints. In particular the distance to selected rows allows motion throughout the equality plane. The condition \((H_s)\) of [U] is \(\mathfrak H_s<\infty\). Uniform sequential repair means that \(e_{J_j}(X_j)\to0\) implies \(d_{J_j}(X_j)\to0\) for every sequence of times, subsystems and evaluation points. Equivalently \(\Omega_s(r)\to0\) as \(r\downarrow0\). A common bound \(M\) for all \(d_J(X)\) on the evaluation domains follows from \(p_0(u)\in F_0(u)\cap P_J\) and uniform boundedness.

In [U] sequential repair suffices for the bound \(k-s\) on the joint affine dimension of \(F_1(t)\) and a limit of \(F_1(u_j)\) that removes one of its points. We quantify the hypothesis used there. A violation of a repair estimate alone makes no assertion about a change in the ball price.

## 2. From the whole equality plane to a restricted dual formula

### 2.1. A comparison with the whole plane

For individual rows \(n_i^\top X\le h_i\), \(\|n_i\|=1\), let \(\mathfrak H_s^{\mathrm{plane}}\) use every \(X\in L_u\) as a test point. For a nonempty sublist \(I\) of linearly independent normals at one time put
\[
 \alpha_I=\min_{\lambda_i\ge0,\ \sum_{i\in I}\lambda_i=1}
                      \left\|\sum_{i\in I}\lambda_i n_i\right\|.
\]
The familiar full-space Hoffman calculation gives
\[
 \boxed{\displaystyle
 \mathfrak H_s^{\mathrm{plane}}
   =\frac{1}{\inf_{u,I,\ 1\le |I|\le s}\alpha_I}.}                 \tag{1}
\]
Only independent sublists enter the infimum. The freedom to take subsystems on the left matters for the converse.

For a closed convex \(C\) and \(Y\in C\) write
\[
 N_C(Y)=\{v:v^\top(Z-Y)\le0\ \text{for every }Z\in C\},\qquad
 T_C(Y)=\overline{\{\lambda(Z-Y):\lambda\ge0,\ Z\in C\}}.
\]
All these cones are relative to \(E\). The nearest-point criterion is \(Y=\Pi_C X\) exactly when \(X-Y\in N_C(Y)\), by variation along segments and expansion of squared distance. For a finite intersection of half-spaces the normal cone is the cone of the active normals. Indeed a vector in the latter cone can be represented with independent generators. On the positive support of a dependent representation, orient a dependence so that it has a positive entry and subtract the largest multiple preserving nonnegative coefficients. Repeat until the remaining generators are independent. This also proves closedness, since only finitely many independent lists occur. Separation of a vector outside the cone gives a direction satisfying the active homogeneous inequalities and having positive pairing with that vector. A sufficiently short step respects the finitely many inactive inequalities, excluding the vector from the normal cone.

For \(X\notin P_J\), put \(Y=\Pi_{P_J}X\) and take independent active normals with \(X-Y=\sum_{i\in I}\mu_i n_i\), \(\mu_i>0\). Then
\[
 \|X-Y\|^2\le e_J(X)\sum_i\mu_i,\qquad
 \|X-Y\|\ge\alpha_I\sum_i\mu_i .
\]
This proves the upper estimate. Conversely the independent equations \(n_i^\top Y=h_i\) have a simultaneous solution. Let \(w\) minimize norm in the convex hull of their normals, with weights \(\lambda_i\). Then \(n_i^\top w\ge\|w\|^2\) by the projection criterion and equality holds for every positive weight. Retain just those rows, calling the resulting list \(I_+\). Independence gives \(\|w\|=\alpha_I>0\). At \(X=Y+t w/\|w\|\), \(t>0\), the projection on the retained system is \(Y\) and \(e_{I_+}(X)=t\alpha_I\). This proves (1). There is no guarantee that this test point belongs to \(F_0(u)\).

### 2.2. A bounded coefficient sum

For a nonempty closed convex set \(C\) write \(h_C(v)=\sup_{Y\in C}v^\top Y\), allowing \(+\infty\). Define, with zero included in the supremum,
\[
 \mathcal B_s(K)=\sup_{u,J,\ X\in F_0(u)}\{d_J(X)-K e_J(X)\},
 \qquad K\ge0.
\]
It takes values in \([0,M]\) and is nonincreasing. The common point already supplies zero for each subsystem.

**Theorem 1 (dual formula on the evaluation domain).** In the translated plane of each subsystem,
\[
\boxed{\begin{aligned}
 \mathcal B_s(K)
 &=\sup_{\substack{u,J,\ \|v\|\le1\\h_{P_J}(v)<\infty}}
       \min_{\sum_{i\in J}\|w_i\|\le K}
       \left\{ h_F\left(v-\sum_{i\in J}w_i\right)
                  +\sum_{i\in J} h_{C_i}(w_i)-h_{P_J}(v)\right\}.
\end{aligned}}                                                       \tag{2}
\]
The minimum is attained for each fixed \(u,J,v\) in the display. Consequently
\[
 \boxed{\displaystyle
 \mathfrak H_s=\inf\{K\ge0:\mathcal B_s(K)=0\}.}                    \tag{3}
\]
There is one vector per counted set. An optimal choice in (2) can use a supporting point for every nonzero \(w_i\). For an arbitrary trial direction of an unbounded closed convex set, finiteness of its support function alone need not give such a point.

**Proof.** For every nonempty closed convex \(C\),
\[
 d(X,C)=\sup_{\|v\|\le1,\ h_C(v)<\infty}\{v^\top X-h_C(v)\}.
\]
The upper bound follows by comparison with \(\Pi_C X\). For an exterior point use the unit vector from \(\Pi_C X\) to \(X\), and for a point of \(C\) use zero. The suprema over \(X\) and \(v\) commute. For each \(u,J\) we can therefore maximize over \(X\) with \(v\) fixed and then take the supremum over \(v\). Fix \(u,J,v\). For any tuple of total norm at most \(K\),
\[
 w_i^\top X-h_{C_i}(w_i)\le \|w_i\|e_J(X).
\]
After addition and maximization over \(F\) this gives
\[
 \max_{X\in F}\{v^\top X-Ke_J(X)\}
 \le h_F\left(v-\sum_i w_i\right)+\sum_i h_{C_i}(w_i).
\]

For equality take a maximizer \(X_*\) on the compact \(F\). At any \(X\) the subgradients of distance to \(C\) form the set
\[
 G_C(X)=\{n:\|n\|\le1,\ n^\top X-h_C(n)=d(X,C)\}.
\]
Outside \(C\) this is the singleton consisting of the projection direction. On \(C\) it is \(N_C(X)\) intersected with the closed unit ball. Here are details of the optimality argument, including the case of zero distance. Each displayed vector gives a supporting affine function for distance. In a direction \(D\) the right derivative of distance is \(\max_{n\in G_C(X)}n^\top D\). Outside \(C\) use the supporting affine function for a lower bound and the distance to the fixed projection for an upper bound. On \(C\) the difference quotient is \(d(D,(C-X)/t)\) for \(t>0\), tending as \(t\downarrow0\) to \(d(D,T_C(X))\) by the increasing union of the dilates. Applying the distance formula to this cone proves the assertion. Separation now excludes any further subgradient.

Let \(G\) be the convex hull of these compact sets for the indices realizing \(e_J(X_*)\). The directional derivative of the finite maximum is \(\max_{n\in G}n^\top D\), since indices with a strict gap stay below the maximum for small steps. Thus
\[
 v\in N_F(X_*)+K G .
\]
Indeed, this sum of a closed cone and a compact convex set is closed. A strict separator \(D\) of \(v\) from the sum would have nonpositive pairing with \(N_F(X_*)\), hence belong to \(T_F(X_*)\) by separation for closed convex cones. It would satisfy \(v^\top D>K\max_{n\in G}n^\top D\). Approximate \(D\) by a feasible ray direction preserving this strict inequality. A short step improves the objective, a contradiction.

Group the convex combination by index, using convexity of \(G_{C_i}(X_*)\). We obtain
\[
 v=z+\sum_i w_i,\quad z\in N_F(X_*),\quad
 w_i=K\lambda_i n_i,\quad \sum_i\|w_i\|\le K ,
\]
where the weights are nonnegative with sum one, and each positive weight uses a maximizing index and \(n_i\in G_{C_i}(X_*)\). Zero terms can be omitted. Then
\[
 \sum_i(w_i^\top X_*-h_{C_i}(w_i))=K e_J(X_*),\qquad
 z^\top X_*=h_F(z).
\]
The same equations hold at \(K=0\) with all \(w_i=0\). This proves attainment and equality in (2). A zero individual error for every set is equivalent to membership in their intersection. Thus the vanishing of the residual means exactly that \(K\) works for every ratio, proving (3). \(\square\)

### 2.3. A normalized form

For a fixed subsystem and a unit \(v\) with \(h_{P_J}(v)<\infty\), put
\[
 r_{F,J}(v)=\sup\left\{\rho\ge0:
 \begin{array}{l}
 \exists(w_i)_{i\in J},\quad\sum_i\|w_i\|\le1,\\
 h_F(\rho v-\sum_i w_i)+\sum_i h_{C_i}(w_i)\le\rho h_{P_J}(v)
 \end{array}\right\}.
\]
Then
\[
 \boxed{\displaystyle
 \mathfrak H_s^{-1}=
 \inf_{\substack{u,J,\ \|v\|=1\\ h_{P_J}(v)<\infty}} r_{F,J}(v).}  \tag{4}
\]
In fact let \(\kappa(v)\) be the infimum of \(\sum_i\|w_i\|\) under the support inequality with \(\rho=1\), without the bound one on the sum. Any finite infimum is attained by compactness of bounded tuples and lower semicontinuity of the support functions. These functions have a common affine lower bound from \(p_0(u)\). Positive homogeneity gives \(r_{F,J}(v)=1/\kappa(v)\), also at zero and infinity. By attainment in (2), vanishing of the residual is equivalent to \(K\) dominating all the unit-direction costs. Scaling down handles shorter vectors and \(v=0\) uses only zero terms. This proves (4). In particular, the row offsets enter with the same coefficients as the normals, and the domain contributes its own support function.

## 3. Active faces and attainable directions

**Theorem 2.** Suppose in this section that \(F\) and the \(C_i\) are polyhedral and that
\[
                 P_J\subseteq F
 \quad\text{for every nonempty subsystem being tested.}
\]
Then
\[
 \boxed{\displaystyle
 \mathfrak H_s=
 \sup_{\substack{u,J,\ Y\in P_J\\ v\in N_{P_J}(Y),\ \|v\|=1}}
 \ \min_{\substack{v=z+\sum_i w_i\\
 z\in N_F(Y),\ w_i\in N_{C_i}(Y)}}
                    \sum_i\|w_i\| .}                                \tag{5}
\]
Equivalently,
\[
 \boxed{\displaystyle
 \mathfrak H_s^{-1}=
 \inf_{\substack{u,J,\ Y\in P_J\\
 v\in N_{P_J}(Y)\cap T_F(Y),\ \|v\|=1}}
                  \max_{i\in J}d(v,T_{C_i}(Y)).}                    \tag{6}
\]
The hypotheses apply to whole actual initial limits by §1.1. In a general representation, the fact that each constraint contains some actual limit gives no such containment of \(P_J\) in \(F\). In particular it is necessary to check the inclusion separately before applying (5) or (6) to individual rows.

**Proof.** The nonempty \(P_J\) is now compact. For \(Y\in P_J\) supporting \(v\) and any decomposition \(v=z+\sum_i w_i\), the expression inside (2) is
\[
 [h_F(z)-z^\top Y]+\sum_i [h_{C_i}(w_i)-w_i^\top Y].
\]
Every summand is nonnegative. Their sum vanishes precisely for the normal cones in (5). Thus the free vector \(z\) carries no coefficient cost. Every unit direction has a supporting point, and the same vanishing criterion holds for any such point. The finite active-row description of the intersection supplies at least one decomposition by grouping the rows according to their source. Bounded total cost bounds the tuple including \(z\), so the minimum exists. Formulae (2)–(4) give (5).

For \(X\in F\setminus P_J\) set \(Y=\Pi_{P_J}X\), \(t=d_J(X)>0\), \(v=(X-Y)/t\). We have \(v\in N_{P_J}(Y)\cap T_F(Y)\) since \(Y\) and \(X\) belong to \(F\). Each \(C_i\) lies in \(Y+T_{C_i}(Y)\), whence
\[
               \frac{e_J(X)}{t}\ge\max_i d(v,T_{C_i}(Y)).
\]
Conversely take any admissible \(Y,v\) in (6). For all sufficiently small \(t>0\), \(Y+tv\in F\) and \(Y\) is its projection on \(P_J\). Moreover
\[
           d(Y+tv,C_i)=t\,d(v,T_{C_i}(Y)).
\]
Indeed a polyhedron has tangent cone given by the homogeneous active inequalities. A sufficiently short step along the projection of \(v\) onto that cone also satisfies every inactive inequality. This supplies the reverse distance bound simultaneously for the finitely many \(i\). The two estimates prove (6), with an empty direction set contributing \(+\infty\) to the infimum. \(\square\)

## 4. Hölder bounds, sequential repair and a local residual

### 4.1. The best constants at every exponent

For \(0<\theta<1\) put
\[
 \mathfrak H_{s,\theta}=\sup_{\substack{u,J,\ X\in F_0(u)\\e_J(X)>0}}
                                    \frac{d_J(X)}{e_J(X)^\theta}.
\]

**Theorem 3.** In the general setting of §1,
\[
 \boxed{\displaystyle
 \mathfrak H_{s,\theta}=
 \frac{\sup_{K>0}K^\theta\,\mathcal B_s(K)^{1-\theta}}
      {\theta^\theta(1-\theta)^{1-\theta}}.}                          \tag{7}
\]
In particular,
\[
 \boxed{\displaystyle
 \mathfrak H_{s,\theta}<\infty
 \quad\Longleftrightarrow\quad
 \mathcal B_s(K)=O(K^{-\theta/(1-\theta)})\quad(K\to\infty).}         \tag{8}
\]
Also,
\[
 \boxed{\displaystyle
 \text{uniform sequential repair}
 \quad\Longleftrightarrow\quad
 \lim_{K\to\infty}\mathcal B_s(K)=0.}                                 \tag{9}
\]

**Proof.** Write \([b]_+=\max(b,0)\). For \(d,e>0\), differentiation on \(0<K<d/e\) gives the maximum at \(K=\theta d/e\), and
\[
 \sup_{K>0}K^\theta[d-Ke]_+^{1-\theta}
 =\theta^\theta(1-\theta)^{1-\theta}\frac{d}{e^\theta}.
\]
The pair \(d=e=0\) contributes zero. Interchanging the two suprema gives (7). Since \(\mathcal B_s(K)\le M\), bounded intervals of \(K\) cause no difficulty in (8).

If sequential repair holds, for every \(\epsilon>0\) there is \(\eta>0\) such that \(e_J(X)\le\eta\) implies \(d_J(X)\le\epsilon\) uniformly. For \(K\ge M/\eta\) all larger errors have \(d_J(X)-K e_J(X)\le0\). Hence \(\mathcal B_s(K)\le\epsilon\). Conversely \(d_J(X)\le K e_J(X)+\mathcal B_s(K)\). First fix \(K\) large and then send the individual errors to zero. This gives (9). \(\square\)

### 4.2. Localization at a candidate for the second refinement

For a physical point \(X\), possibly outside \(L_u\), use the ambient distance in
\[
 d_s(X,u)=\sup_{J,\ |J|\le s} d(X,P_J),\qquad
 T_2^{(s)}(t)=\{X\in F_1(t):d_s(X,u)\to0\text{ as }u\to t\}.
\]
Here the empty subsystem contributes \(d(X,L_u)\). Every intersection contains \(p_0(u)\). Thus \(d_s(\cdot,u)\) is finite and 1-Lipschitz. The inclusions
\(F_2(t)\subseteq T_2^{(s)}(t)\subseteq F_1(t)\) follow from \(F_1(u)\subseteq P_J\).

Fix \(X\in F_1(t)\) and set
\[
 \mathcal B_{s,t,X}(K)=
 \sup_{\substack{u,J,\ |J|\le s\\ Y\in F_0(u)}}
 [d_J(Y)-K(e_J(Y)+\|Y-X\|+|u-t|)]_+ .
\]
The term \(\|Y-X\|\) uses the common physical space. We have the exact identity
\[
 \boxed{\displaystyle
 \lim_{K\to\infty}\mathcal B_{s,t,X}(K)
             =\limsup_{u\to t} d_s(X,u).}                            \tag{10}
\]
In particular the zero set of the limit on \(F_1(t)\) is exactly \(T_2^{(s)}(t)\).

**Proof.** For any sequence \(u_j\to t\),
\[
 \sup_{D\in\mathcal H_0(u_j)}d(X,D)\longrightarrow0.
\]
For each positive tolerance, \(d(X,F_0(v))\) is below it in a relative open neighbourhood of \(t\). For all large \(j\), every sequence converging to \(u_j\) is eventually in this neighbourhood. Hausdorff limits preserve the weak bound. The constant sequence includes \(F_0(u_j)\) among those limits. Taking \(Y_j=\Pi_{F_0(u_j)}X\) gives \(Y_j\to X\) and, by the containment requirement of §1.2,
\[
 \sup_{C\in\mathscr A(u_j)}d(Y_j,C)\longrightarrow0.
\]
This is the approximation argument of [U, §2.2]. Choose \(u_j\to t\) along which \(d_s(X,u_j)\) tends to the limsup, and at each time take a subsystem within \(1/j\) of the supremum for \(X\). For fixed \(K\) all three penalty terms vanish along this sequence. Replacing \(X\) by \(Y_j\) changes the intersection distance by at most \(\|Y_j-X\|\). This proves the lower bound.

The residual is nonincreasing and nonnegative. If its limit is positive, take \(K_j\to\infty\) and near-maximizers with error tending to zero. The bound \(M\) forces \(e_{J_j}(Y_j)+\|Y_j-X\|+|u_j-t|\to0\). The distance at \(Y_j\) is at most \(d_s(X,u_j)+\|Y_j-X\|\), proving the upper bound. A zero limit already satisfies that bound. \(\square\)

We will identify the same number with the largest limiting violation of normalized combinations of rows in §7. This identifies how much of the distance survives the penalty at the given point. A uniform repair estimate is unnecessary for (10).

## 5. All supporting rows of a fixed finite family

### 5.1. Contact sections

In this section \(F\subset E\) is a fixed compact polytope and \(D_1,\ldots,D_m\subseteq F\) are fixed nonempty compact convex sets with a common point \(p\). The \(D_i\) may have curved boundaries or empty interior. Use as separate constraints all the rows
\[
              n^\top X\le h_{D_i}(n),\qquad \|n\|=1 .
\]
Each selected row has a source set. We allow several selected rows from one source and use \(D_i\) also to denote the source at position \(i\) in a chosen list. Throughout this section the test points are in \(F\) and the target is the intersection of the selected half-spaces in \(E\).

**Theorem 4 (contact criterion).** The following three properties are equivalent for this fixed family.

1. The linear constant \(\mathfrak H_s\) for the supporting rows is finite.
2. Uniform sequential repair holds for those rows.
3. For every list of \(1\le r\le s\) unit normals with sources as above satisfying
\[
 h_{D_i}(n_i)=n_i^\top p,\qquad
 \sum_{i=1}^r\lambda_i n_i=0,\qquad \lambda_i>0 ,
\]
one has
\[
 \boxed{\displaystyle
 F\cap\bigcap_{i=1}^r\{X:n_i^\top(X-p)=0\}
                     =\bigcap_{i=1}^r D_i .}                         \tag{11}
\]
The right side uses only the sources of the listed rows. Repetition of a row has no effect on the test, since its weights can be combined when its source is the same.

**Proof of necessity.** The linear estimate implies sequential repair. In (11) every point of the right side satisfies the contact equalities, because its nonpositive signed deviations have positive weighted sum equal to zero. Suppose there is \(X\) on the left outside one \(D_i\). Choose a unit \(v\) with \(v^\top X-h_{D_i}(v)=a_*>0\). Replace just the \(i\)-th support by the support in direction \(n_i+\epsilon v\), normalizing the row after forming its offset. For any simultaneous solution \(Y\), adding the unnormalized rows with their old weights and using subadditivity gives
\[
 \epsilon\lambda_i v^\top Y
 \le\lambda_i\bigl(h_{D_i}(n_i+\epsilon v)-h_{D_i}(n_i)\bigr)
 \le\epsilon\lambda_i h_{D_i}(v).
\]
Thus \(d_J(X)\ge a_*\). At \(X\) the new individual error is \(O(\epsilon)\), since the support function of a compact set is Lipschitz and the new normal has length at least \(1-\epsilon\). The other deviations are zero. This contradicts sequential repair.

### 5.2. Eliminating a group of rows

**Proof of sufficiency.** Assume (11) and suppose the linear bound fails. Pass to a sequence with \(d_j>0\) and \(e_j/d_j\to0\). By finiteness, pass to a subsequence with the same number of rows and fixed source sets in each position. The rows may still vary. We eliminate positions in groups. We keep a fixed polyhedron \(S\) containing \(p\), a set \(I\) of eliminated positions and a list \(A_*\) of the remaining positions. The invariants are
\[
 S\subseteq D_i\ (i\in I),\qquad
 N_S(p)=\sum_{i\in I} N_{D_i}(p).
\]
Initially \(S=E\), \(I=\varnothing\), with empty sum \(\{0\}\). After the first elimination \(S\) is a section of \(F\). At each stage use the current sequence \(X_j\in F\cap S\), the remaining rows \(H_{ij}=\{X:n_{ij}^\top X\le h_{D_i}(n_{ij})\}\), and
\[
 \begin{aligned}
 Y_j&=\Pi_{\,S\cap\bigcap_{i\in A_*}H_{ij}}X_j,\qquad
 d_j=\|X_j-Y_j\|>0,\\
 e_j&=\max_{i\in A_*}d(X_j,H_{ij})=o(d_j),\qquad
 v_j=(X_j-Y_j)/d_j .
 \end{aligned}
\]
In particular the projection target includes \(S\) after every elimination. We will show how to preserve these conditions with fewer remaining rows.

The polyhedral normal formula from §2.1 gives
\[
 v_j=Z_j+\sum_{i\in A_*}\mu_{ij}n_{ij},\qquad
 Z_j\in N_S(Y_j),\quad \mu_{ij}\ge0,
\]
with positive coefficients only on active rows. Since \(X_j\in S\), \(Z_j^\top v_j\le0\). For each active row \(n_{ij}^\top v_j\le e_j/d_j\). Consequently
\[
            1\le m_j e_j/d_j,\qquad m_j=\sum_i\mu_{ij}\to\infty .
\]
The vectors \(Z_j/m_j\) are bounded by \(1+1/m_j\). The common point bounds \(d_j\) and hence \(Y_j\). Take a subsequence with
\[
 Y_j\to Y,\quad v_j\to v,\quad Z_j/m_j\to Z,\quad
 n_{ij}\to n_i,\quad \mu_{ij}/m_j\to\lambda_i .
\]
Let \(B=\{i\in A_*:\lambda_i>0\}\). This set is nonempty, its weights sum to one, and
\[
                        Z+\sum_{i\in B}\lambda_i n_i=0 .
\]
Every position in \(B\) is eventually active. Keep a further subsequence on which the minimal face of \(S\) containing \(Y_j\) is fixed. Its normal cone is constant and closed, so \(Z\in N_S(Y_j)\) for every retained \(j\), and \(Z\in N_S(Y)\) by passage to the limit. The contact equations follow from
\[
 0=Z^\top(Y-p)+\sum_{i\in B}\lambda_i
                          \bigl(h_{D_i}(n_i)-n_i^\top p\bigr).
\]
Every term is nonnegative, using activity, continuity of the fixed support functions and the common point. Thus \(Z\in N_S(p)\), \(Z^\top(Y_j-p)=0\) for all retained \(j\), and \(h_{D_i}(n_i)=n_i^\top p\) for \(i\in B\). Moreover \(Z^\top v\le0\) and \(n_i^\top v\le0\) for \(i\in B\). Taking the scalar product of the cancellation relation with \(v\) shows that all these pairings vanish.

### 5.3. The new polyhedron and the distance estimate

Define
\[
 S'=F\cap S\cap\bigcap_{i\in B}\{X:n_i^\top(X-p)=0\}.
\]
By the invariant write \(Z=\sum_{i\in I}z_i\) with \(z_i\in N_{D_i}(p)\). At \(X\in S'\) every \(z_i^\top(X-p)\le0\), and their sum vanishes by cancellation. Thus each nonzero old \(z_i\) supplies a unit contact normal after division by its length, with that length as weight. Together with the normals in \(B\) these give a positive dependence with at most \(|I|+|B|\le s\) rows. At the initial step \(Z=0\) and no old row is used. Applying (11) gives \(S'\subseteq D_i\) for all \(i\in B\), and the old inclusions persist.

In particular the enlarged sum of source normal cones is contained in \(N_{S'}(p)\). For the reverse inclusion the defining polyhedra \(F,S\) and the new equalities give the normal formula
\[
 N_{S'}(p)=N_F(p)+N_S(p)+\operatorname{span}\{n_i:i\in B\}.
\]
Since \(D_i\subseteq F\), the cone \(N_F(p)\) is included in each \(N_{D_i}(p)\). For \(i\in B\), \(n_i\in N_{D_i}(p)\) and
\[
        -n_i=\frac{Z+\sum_{l\in B\setminus\{i\}}\lambda_l n_l}{\lambda_i}.
\]
Both signs are therefore in the enlarged sum, proving the invariant for \(S'\). This step used the normal formula only for polyhedra. The source bodies themselves were allowed to be arbitrary compact convex sets.

It remains to move the test points with negligible relative cost. Let \(U_j=\Pi_{S'}Y_j\) and \(R_j=\|Y_j-U_j\|\). For \(i\in B\), activity at \(Y_j\) and \(U_j\in D_i\) imply
\[
 n_i^\top(Y_j-p)=n_i^\top(Y_j-U_j)
       \ge-\|n_i-n_{ij}\|R_j .
\]
The fixed positive weighted sum of the left sides is \(-Z^\top(Y_j-p)=0\). Each absolute value is thus at most \(\epsilon_j R_j\) for some common \(\epsilon_j\to0\). This also covers \(R_j=0\). Since \(n_i^\top v_j\to0\), the errors of the fixed new equalities at \(X_j\) are bounded by \(\epsilon_j R_j+\epsilon'_j d_j\) with \(\epsilon'_j\to0\).

Apply the fixed finite-row bound of §2.1 to \(F\cap S\) with those equalities, using both signs of each equality. All original defining inequalities of \(F\cap S\) hold at \(X_j\). For a constant \(C\) independent of \(j\),
\[
 a_j:=d(X_j,S')\le C(\epsilon_j R_j+\epsilon'_j d_j),\qquad
 R_j\le d_j+a_j .
\]
Absorption gives \(a_j=o(d_j)\). Replace \(X_j\) by its projection on \(S'\) and remove the positions \(B\). The new intersection is contained in the old target, since \(S'\subseteq D_i\subseteq H_{ij}\) for those positions. Its distance from the new test point is at least \(d_j-a_j\), whereas the remaining individual errors are at most \(e_j+a_j=o(d_j)\). We may therefore continue after discarding finitely many indices. At least one position disappears each time. With none left the target is \(S'\) itself and the test point belongs to it, contradicting positive distance. This proves sufficiency and the theorem. \(\square\)

The fixed source sets are essential to the relative error estimate with \(U_j\). Section 10 gives a compact infinite family for which all exact contact tests pass and sequential repair fails.

## 6. Visible normals of a single set

### 6.1. The sharp ratio at an exterior point

Fix a nonempty compact convex \(D\subset E\) and \(X\notin D\). Write
\[
 f(n)=n^\top X-h_D(n),\qquad
 V_D(X)=\{n:\|n\|=1,\ f(n)\ge0\}.
\]
We call these normals visible from \(X\). Equality permits a supporting hyperplane through \(X\). Define
\[
 \alpha_s(D,X)=
 \min_{\substack{1\le r\le s,\ n_i\in V_D(X)\\
                   \lambda_i\ge0,\ \sum_{i=1}^r\lambda_i=1}}
                         \left\|\sum_{i=1}^r\lambda_i n_i\right\|.
\]
The minimum exists by compactness and the presence of a strictly separating direction.

**Theorem 5 (visible normals).** For the list of all supporting rows of \(D\),
\[
 \boxed{\displaystyle
 \sup_{\substack{J,\ 1\le |J|\le s\\e_J(X)>0}}
                   \frac{d_J(X)}{e_J(X)}=\frac1{\alpha_s(D,X)}.}     \tag{12}
\]
No restriction on the location of the projection of \(X\) is needed.

**Upper bound.** For a selected subsystem with \(e=e_J(X)>0\) put \(Y=\Pi_{P_J}X\) and \(d=d_J(X)\). Represent \(X-Y\) by active row normals and normalize the positive coefficients to have sum one. With \(f_i=f(n_i)\), this gives
\[
       w=\sum_i\lambda_i n_i,\qquad
       A_*=\sum_i\lambda_i f_i=w^\top(X-Y)=\|w\|d>0 .
\]
An active constraint at \(Y\) can have \(f_i<0\) at \(X\). To retain its contribution, assign supplies \(\lambda_i f_i\) to positive indices and demands \(-\lambda_j f_j\) to negative indices. Add one destination, indexed by \(0\), for the surplus \(A_*\). The totals now agree. Successively allocating the smaller of a remaining supply and demand exhausts at least one index at each step and two at the last. With \(p_+\) positive and \(p_-\) negative indices there are at most \(p_++p_-\) nonzero allocations.

For an allocation \(a_{ij}>0\) to a negative index use the vector
\[
       a_{ij}\left(\frac{n_i}{f_i}+\frac{n_j}{-f_j}\right).
\]
For an allocation \(a_{i0}>0\) to the surplus destination use \(a_{i0}n_i/f_i\). Keep every term \(\lambda_i n_i\) with \(f_i=0\). These vectors sum to \(w\) by the allocation identities. The function \(f\) is positively homogeneous and superadditive, so every vector has nonnegative \(f\). Drop zero vectors and normalize the others, using their lengths as coefficients. We have expressed \(w\) as a nonnegative combination of at most \(s\) visible normals. Its total coefficient sum \(\sigma\) satisfies
\[
        \sigma\ge\sum_{i:f_i>0}\frac{a_{i0}}{f_i}
                     \ge\frac{A_*}{e}.
\]
The last inequality uses the entire surplus and the bounds \(0<f_i\le e\) on its sources. Thus
\[
           \|w\|\ge\alpha_s(D,X)\sigma
                       \ge\alpha_s(D,X)\|w\|d/e ,
\]
which proves the desired upper estimate, including the extended interpretation at zero.

**Lower bound.** Write \(\alpha=\alpha_s(D,X)\) and use a minimizing combination \(w=\sum_i\lambda_i n_i\) after removing zero weights. At \(0<\alpha<1\) variation of the positive weights gives \(n_i^\top w=\|w\|^2\) for all \(i\). If \(f(n_i)>0\), small variations of \(n_i\) on the unit sphere preserve visibility. Stationarity gives \(w\parallel n_i\). The preceding identity then forces \(\|w\|=1\), a contradiction. Thus \(f(n_i)=0\) for every retained index. If \(\alpha=0\), the same conclusion follows for any \(Y\in D\) from
\[
        0=\sum_i\lambda_i n_i^\top(X-Y)
                         \ge\sum_i\lambda_i f(n_i)\ge0 .
\]

For both cases choose a unit \(v\) with \(a_*=f(v)>0\). For \(0\le t<1\) put
\[
       n_i(t)=\frac{n_i+tv}{\|n_i+tv\|},\qquad
       f(n_i(t))\ge\frac{t a_*}{1+t}.
\]
For \(0<\epsilon<a_*/2\), at \(t=2\epsilon/a_*\) the right side exceeds \(\epsilon\). By continuity there are individual \(t_i\in[0,2\epsilon/a_*]\) with **the same** \(f(n_i(t_i))=\epsilon\) for every index. Take the corresponding supporting rows with their actual offsets. Then \(e_J(X)=\epsilon\) and \(w_\epsilon=\sum_i\lambda_i n_i(t_i)\to w\). Every solution \(Y\) of these rows satisfies
\[
                    w_\epsilon^\top(X-Y)\ge\epsilon .
\]
The system contains \(D\), so \(w_\epsilon\ne0\), and \(d_J(X)/e_J(X)\ge1/\|w_\epsilon\|\). Passing to the limit gives the lower bound, diverging if \(\alpha=0\). When \(\alpha=1\), a single strictly violated support realizes ratio one. \(\square\)

### 6.2. Dimension and the role of the evaluation polytope

For \(s\ge2\) and \(X\notin D\),
\[
 \boxed{\displaystyle
 \alpha_s(D,X)=0
 \quad\Longleftrightarrow\quad
 \dim\operatorname{aff}(D\cup\{X\})<k.}                             \tag{13}
\]
Indeed in a zero combination with positive weights, for each \(Y\in D\) the numbers \(n_i^\top(X-Y)\) are nonnegative with zero weighted sum. Thus every retained normal is orthogonal to all the differences \(X-Y\). Conversely, a proper affine span gives a unit normal and its negative, both visible with zero deviation.

For a fixed compact polytope \(F\supseteq D\) and \(s\ge2\), linear and sequential repair for all supporting rows of \(D\) hold exactly when at least one of the following conditions holds.

* \(D\) is full dimensional in \(E\).
* \(D\) has codimension one in \(E\) and \(F\cap\operatorname{aff}D=D\).
* \(F=D\).

For necessity, any \(X\in F\setminus D\) in a proper joint affine span gives unbounded ratios by (12)–(13), and Theorem 4 applies. For sufficiency, if (11) failed, an exterior point in its left side would belong to the same proper supporting hyperplane as all of \(D\). Each listed case excludes this. Apply Theorem 4 again. The passage from pointwise directions to a uniform estimate here uses the fixed polyhedral evaluation domain.

### 6.3. A row with negative signed deviation

Let \(D=[-1,0]\times[-1,1]\), \(X=(2,0)\) and take
\[
 n_1=(3/5,4/5),\quad n_2=(5/13,-12/13),\qquad
 h_D(n_1)=4/5,\quad h_D(n_2)=12/13.
\]
The signed deviations are \(2/5,-2/13\). Both rows are active at \(Y=(12/7,-2/7)\), and
\[
       X-Y=\frac{85}{196}n_1+\frac{13}{196}n_2 .
\]
Consequently \(Y\) is the projection, \(d_J(X)^2=8/49\) and \(d_J(X)^2/e_J(X)^2=50/49>1\). Dropping the row strictly satisfied at \(X\) would produce ratio one. This is why the proof of (12) keeps the negative contributions.

## 7. Distances for whole sets and for their supports

### 7.1. One supporting row per set

Start with a representation by closed convex sets and replace each set by all its supporting half-spaces, counted separately. Here a supporting row has a point of contact, and repeated use of a source is allowed. Then for every physical \(X\) and every \(u\),
\[
 \boxed{\displaystyle d_s^{\mathrm{sets}}(X,u)
                        =d_s^{\mathrm{supports}}(X,u).}              \tag{14}
\]
In fact, for any fixed subsystem of sets, the distance to its intersection is the supremum of the distances obtained by taking at most one supporting row from each selected set. The empty choice is allowed. We make no general assertion of attainment.

**Proof.** First project \(X\) onto \(L_u\). Squared distances to all nonempty targets there acquire the same squared perpendicular term on returning to the physical space. It therefore suffices to use \(X\in L_u\). The intersection of the sources is contained in the intersection of their chosen supports. Even with repeated sources the number of distinct sets is at most the number of rows. This gives one inequality in (14).

For the reverse, fix \(C_1,\ldots,C_r\) with \(1\le r\le s\) and nonempty intersection \(P_J\). For integers \(m\ge1\) let \(Y_m\) minimize on \(L_u\)
\[
       \frac12\|Y-X\|^2+\frac m2\sum_{i=1}^r d(Y,C_i)^2 .
\]
Existence and uniqueness follow from coercivity and strict convexity. Comparison with \(\Pi_{P_J}X\) bounds \(\|Y_m-X\|\) by \(d_J(X)\) and sends all the individual distances at \(Y_m\) to zero. Every cluster point is therefore the unique projection on \(P_J\), giving convergence of the sequence.

Projection is nonexpansive by adding the two nearest-point inequalities for a pair of arguments. Comparing the squared distances at \(Y\) and \(Y+V\) using first one projection and then the other gives
\[
 \nabla_Y\,\tfrac12 d(Y,C)^2=Y-\Pi_CY
\]
in the equality plane, since the two linear approximations differ by \(O(\|V\|^2)\) after pairing with \(V\). Stationarity gives
\[
            X-Y_m=m\sum_i (Y_m-\Pi_{C_i}Y_m).
\]
The case \(X\in P_J\) is immediate. Otherwise at least one term is nonzero. For \(d_i=d(Y_m,C_i)>0\) choose the actual support
\[
        n_i=(Y_m-\Pi_{C_i}Y_m)/d_i,\qquad h_i=n_i^\top\Pi_{C_i}Y_m .
\]
With \(\lambda_i=d_i/\sum_l d_l\), \(w=\sum_i\lambda_i n_i\) and \(b=\sum_i\lambda_i h_i\), stationarity yields \(w=(X-Y_m)/(m\sum_i d_i)\ne0\). Hence
\[
 w^\top X-b=\|w\|\,\|X-Y_m\|+\sum_i\lambda_i d_i .
\]
The distance from \(X\) to the selected supporting rows taken together is at least \(\|X-Y_m\|\). Let \(m\to\infty\) and then take the supremum over the original subsystems. This proves both assertions. \(\square\)

This argument extends the squared-distance construction in [U, §7.3] to equality of the distance suprema. It avoids a constraint qualification on the intersection of the source sets. For example, two externally tangent closed unit discs with centres \((\pm1,0)\) have intersection \(\{0\}\). At zero the sum of their normal cones is a line while the normal cone of their intersection is the plane.

### 7.2. The exact limiting violation

Here is a second expression for the right side of (10). Choose \(u_j\to t\) and, at each \(u_j\), at least one and at most \(s\) unit rows
\[
                  n_{ij}^\top Y\le h_{ij},\qquad n_{ij}\in E.
\]
For an individual-row representation choose rows from that list. For a whole-set representation choose at most one actual support from each of at most \(s\) source sets. At each \(j\) use the same time and data for every row and positive weights of sum one for both normal and offset. Form
\[
 w_j=\sum_i\lambda_{ij}n_{ij},\qquad b_j=\sum_i\lambda_{ij}h_{ij}.
\]
Keep the limits with
\[
 0<\|w_j\|\to0,\qquad w_j/\|w_j\|\to n,\qquad b_j/\|w_j\|\to h\in\mathbb R.
\]
Write \(\mathcal L_s(t)\) for the resulting pairs in the chosen convention. Normals in \(E\) annihilate \(o(u)\), so the same unit rows can be evaluated on physical points. For \(X\in F_1(t)\),
\[
       \limsup_{u\to t}d_s(X,u)
          =\sup\bigl(\{0\}\cup\{n^\top X-h:(n,h)\in\mathcal L_s(t)\}\bigr).
\]
In particular whole sets and their full supporting lists give the same candidate test. This quantitative statement uses a supremum on each side.

Indeed a weighted row is valid for the intersection under consideration. After division by the length of its normal its positive violation is bounded by the distance to that intersection, giving the upper bound on all limiting violations. For the converse suppose the limsup is \(l>0\). Along a sequence realizing \(l\) use \(X_j\in F_0(u_j)\) as in §4.2. The individual errors there vanish uniformly, and \(d_s(X_j,u_j)\to l\). Choose near-maximizing subsystems. For whole sets replace them by supporting rows as in §7.1 with additional distance loss at most \(1/j\). Individual row violations at \(X_j\) are bounded by the individual set distances. Thus the distances \(d'_j\) to the chosen row intersections tend to \(l\), and the maximum individual row violations \(e'_j\) tend to zero.

Use the active normal representation at the projection of \(X_j\) on the row intersection, omitting zero coefficients and normalizing the rest to sum one. For all large \(j\) this gives
\[
       0<\|w_j\|d'_j=w_j^\top X_j-b_j\le e'_j .
\]
Therefore \(\|w_j\|\to0\). Take a convergent subsequence of \(w_j/\|w_j\|\). The offsets \(b_j/\|w_j\|=(w_j/\|w_j\|)^\top X_j-d'_j\) then converge to a finite number, and the resulting violation is exactly \(l\). This proves the identity, with (10) giving its alternative expression by bounded penalties.

### 7.3. Three constants for the same programme

Take the isometric affine parametrization
\[
        X(x,y)=\frac1{\sqrt2}(x,1-x,y,1-y),\qquad 0\le x,y\le1 .
\]
The two equalities fix the sums of the coordinate pairs at \(1/\sqrt2\). Use \(X\ge0\), no further geometric rows, \(T=[0,1]\), cost \(\sqrt2\,t(X_1+X_3)=t(x+y)\), and allowance zero. The optimum is zero. The ball of radius two centred at \(X(0,0)\) contains the whole square. The constant \(X(0,0)\) is a continuous linear selection. In plane coordinates \(F_0(0)=[0,1]^2\), whereas \(F_0(t)=\{(0,0)\}\) for \(t>0\). At zero the actual limits are the square and the singleton. At positive times no test point violates any row. We obtain
\[
   \mathfrak H_2^{\mathrm{sets}}=1,\qquad
   \mathfrak H_2^{\mathrm{natural}}=\sqrt2,\qquad
   \mathfrak H_2^{\mathrm{supports}}=+\infty .
\]

For whole sets any positive error equals the intersection distance. For natural rows the only possible positive error on the square is the budget error \((x+y)/\sqrt2\), and the origin is always feasible. Thus the distance is at most \(\sqrt{x^2+y^2}\le x+y\). With the two rows \(x+y\le0\) and \(-y\le0\), the point \((1,0)\) gives equality in the ratio bound. For all supports use the two rows of the singleton
\[
                 \gamma x\pm\sqrt{1-\gamma^2}\,y\le0,\qquad 0<\gamma<1 .
\]
At \((1,0)\) their individual error is \(\gamma\) and the intersection distance is one, since the intersection forces \(x\le0\) and contains the origin. Even sequential repair fails in this representation. Nevertheless \(F_1=F_2\) is the singleton field and the price is zero. Equation (14) compares the largest distances, whereas a repair ratio also depends on the individual errors of the particular subsystem chosen.

## 8. Moving the cuts with the budget normals fixed

### 8.1. The geometry of one junction

In isometric plane coordinates let
\[
 F=[-1,1]^2,\qquad 0<\gamma\le\tfrac14,\quad
 c=\sqrt{1-\gamma^2},\quad 0\le L\le\tfrac12,\quad a=1-L .
\]
Here \(c\) is a scalar. Define
\[
 H_\pm=\{(x,y):\gamma x\pm cy\le\gamma a\},\qquad
 D_\pm=F\cap H_\pm .
\]
The minimum length of a convex combination of the **two designated budget normals** \((\gamma,c),(\gamma,-c)\) is \(\gamma\), attained at equal weights. It is independent of \(L\). This calculation concerns exactly those two rows. The system of all supports offers other choices of normals.

Write \(e=\max_\pm d(X,D_\pm)\), \(d=d(X,D_+\cap D_-)\) for \(X=(x,y)\in F\). If \(x\le a\), then \(d=e\). For example take \(y\ge0\). The projection onto \(D_+\) has nonnegative vertical coordinate, since a negative one would be farther away than the feasible \((x,0)\). At nonnegative height the upper inequality implies the lower one, so this projection suffices. Reflection proves the other sign.

If \(x>a\), put \(u=x-a\). Comparison with \((a,0)\) and the budget half-spaces gives
\[
 d\le\sqrt{u^2+y^2},\qquad e\ge\gamma u+c|y|,\qquad d\le e/\gamma .
\]
For points on the axis the values are exact,
\[
 \boxed{\displaystyle
 X=(a+u,0),\quad 0\le u\le L
       \quad\Longrightarrow\quad d=u,\qquad e=\gamma u.}             \tag{15}
\]
The intersection forces the first coordinate to be at most \(a\), and the individual projections \((a+(1-\gamma^2)u,\mp c\gamma u)\) belong to the square. Thus the best constant for the fixed family \(F,D_+,D_-\), with evaluation on \(F\) and at most two whole sets, is
\[
 \boxed{\displaystyle
 \mathfrak H_2^{\mathrm{sets}}(\gamma,L)=
   \begin{cases}
     1/\gamma & L>0,\\
     1 & L=0 .
   \end{cases}}                                                      \tag{16}
\]
For \(L=0\) one can still violate a single cut, and each single-set ratio is one. In both cases the two budget rows are simultaneously active at \((a,0)\). The reach of the evaluation domain past that point changes the answer.

### 8.2. A continuous nonnegative linear programme

Use the affine isometry
\[
 X(x,y)=\frac1{\sqrt2}(1+x,1-x,1+y,1-y).
\]
The physical constraints are \(X\ge0\), \(X_1+X_2=X_3+X_4=\sqrt2\), with both sums fixed and no extra geometric rows. The plane has dimension two and the original feasible region is the square \(F\). Use \(T=[0,1]\), the constant selection \(X(0,0)\) and the single ball of radius two centred there. The largest distance in the square from this centre is \(\sqrt2\).

For \(j\ge3\) let
\[
 t_j=2^{-j},\quad h_j=t_j/8,\quad
 0<\gamma_j\le1/4,\quad \gamma_j\to0,\quad
 c_j=\sqrt{1-\gamma_j^2},\qquad a_j=1-L_j,\quad 0\le L_j\le1/2.
\]
The intervals \([t_j-h_j,t_j+h_j]\) are pairwise disjoint. Take the open left half for sign \(+\) and the open right half for sign \(-\). On either open half \((l,r)\) use the positive tent
\[
               \phi(t)=t_j\left(1-\frac{|2t-l-r|}{r-l}\right).
\]
Let \(i(+)=3,\ i(-)=4\). For sign \(\sigma\) on this half the cost and allowance are
\[
 c(t)^\top X=\sqrt2\,\phi(t)(\gamma_j X_1+c_j X_{i(\sigma)}),\qquad
 a(t)=\phi(t)\bigl(\gamma_j(1+a_j)+c_j\bigr).
\]
Off the open halves both data are zero. They are continuous at every endpoint, each junction \(t_j\) and the accumulation point zero, since the tent heights tend to zero and all coefficients multiplying them are bounded. The optimum is zero on each half, by taking \(X_1=X_{i(\sigma)}=0\), and elsewhere. Cancelling the positive height gives exactly
\[
                       \gamma_j x\pm c_j y\le\gamma_j a_j .
\]
Thus we may vary \(L_j\) while keeping the equalities, geometric region, costs, balls and budget normals unchanged. The only changing data are the allowances. The origin is in every budget set. Each individual limiting row also has uniform strict slack with the ball, using \((0,-1/2)\) for sign \(+\) and \((0,1/2)\) for sign \(-\). The unit row slack is at least \(c_j/2\) and the ball slack is \(3/2\). At zero the limiting inequalities are \(y\le0\) and \(y\ge0\), with the same witnesses. A common slack of \(1/4\) works for these individual tests.

### 8.3. All times and the second refinement

Put \(D_{j,\pm}=F\cap H_{j,\pm}\) with the parameters above and \(D_{\infty,\pm}=F\cap\{\pm y\le0\}\). The complete list of actual initial limits is as follows.

| Time | Members of \(\mathcal H_0\) |
|---|---|
| Interior of a tent of sign \(\sigma\) | \(D_{j,\sigma}\) |
| Outer endpoint of that tent | \(F,D_{j,\sigma}\) |
| Positive junction \(t_j\) | \(F,D_{j,+},D_{j,-}\) |
| Interior of a gap, including the relative endpoint \(1\) | \(F\) |
| Accumulation point \(0\) | \(F,D_{\infty,+},D_{\infty,-}\) |

The table follows from the constant cuts on the open halves and the full square at their endpoints. At zero the cuts of sign \(\sigma\) converge to the indicated half-square. Indeed the boundary height has absolute value at most \(2\gamma_j/c_j\) across the square, and clipping vertically between the two boundaries gives the same bound on the Hausdorff error. Every sequence has a subsequence of one of the three types at zero.

Intersecting each list gives \(F_1\). At every positive time \(F_2=F_1\) pointwise, since the full cut at an outer endpoint persists from its adjacent tent, and both cuts at a junction are satisfied on their respective sides by any point of the joint intersection. Let \(L^*=\limsup_j L_j\). At zero,
\[
 \boxed{\begin{aligned}
 F_1(0)&=[-1,1]\times\{0\},\\
 \limsup_{u\to0}d_2((x,0),u)&=[x-1+L^*]_+
                                      &&(-1\le x\le1),\\
 F_2(0)&=T_2^{(2)}(0)=[-1,1-L^*]\times\{0\}.
 \end{aligned}}                                                      \tag{17}
\]
In fact at \(t_j\) the distance on the axis to \(F_1(t_j)\) is \([x-a_j]_+\). The pair of budget rows alone already has that distance, as does the pair of whole cuts. No subsystem can give more by containment of \(F_1(t_j)\). At a single tent or its outer endpoint the distance to the cut is at most \(\gamma_j L_j/c_j\), by vertical adjustment, and in the gaps it is zero. This proves the limsup formula for both lists and hence for the all-support list by (14). It also proves the same formula for the distance to the entire \(F_1(u)\), giving the asserted second refinement. The field is stable at \(F_2\), because all positive fibres have already stabilized and the same test at zero preserves precisely the displayed segment. The price remains zero throughout by the constant selection.

The additional limiting row in this example can be read directly from the equal-weight sum of the two budget rows at \(t_j\). The sum with those weights has normal \((\gamma_j,0)\) and offset \(\gamma_j a_j\). Among these equal-weight sums, the smallest subsequential limit of the normalized offsets is \(1-L^*\), which gives exactly the loss in (17).

## 9. Exact residuals and sharp moduli in the continuous example

### 9.1. Whole sets and natural rows

**Theorem 6.** For each of the whole-set and natural-row representations in §8,
\[
 \boxed{\displaystyle
 \mathcal B_2(K)=\sup_{j\ge3} L_j(1-K\gamma_j)_+
                         \qquad(K\ge2).}                             \tag{18}
\]
With \(W(r)=\sup_{j\ge3}\min\{L_j,r/\gamma_j\}\), the modulus satisfies
\[
 \boxed{\displaystyle W(r)\le\Omega_2(r)\le 2r+W(r)\qquad(r\ge0).}   \tag{19}
\]
For **each of the three representations**, including all supporting rows, and each \(0<\theta\le1\),
\[
 \boxed{\displaystyle
 \Omega_2(r)=O(r^\theta)\quad(r\downarrow0)
  \quad\Longleftrightarrow\quad
 \sup_{j:L_j>0} L_j^{\,1-\theta}\gamma_j^{-\theta}<\infty .}          \tag{20}
\]
The supremum on the right is zero if every \(L_j=0\). For all three representations uniform sequential repair holds exactly when \(L_j\to0\).

**Proof for whole sets and natural rows.** The two designated rows support their corresponding cuts. At a positive junction, (15) gives \(d=u,\ e=\gamma_j u\) for the two cuts, and also for the two rows without the box inequalities. Thus at each **fixed** \(j\) with positive term in (18), \(X=(1,0)\) attains \(L_j(1-K\gamma_j)\) for this subsystem. If the term is zero use the common point. Taking \(u=\min\{L_j,r/\gamma_j\}\) yields the lower bound in (19), also for all supports. At zero, a single limiting half-square or its boundary row tested at \((0,r)\) gives \(\Omega_2(r)\ge r\) for \(0\le r\le1\) in all three representations.

For the upper bounds, every test point is in the square. With a single cut and possibly the whole square, the intersection distance equals the individual error. For natural rows, geometric rows alone give zero, and one budget row with any selected geometric row can be repaired by moving vertically within the square by at most \(e/c_j\). Indeed the boundary height is \(\pm\gamma_j(a_j-x)/c_j\), always in \([-1,1]\). At zero, a single limiting sign can be repaired by clipping the height to its permitted half-line. For both limiting signs together the point \((x,0)\) works and the largest individual error equals \(|y|\), for either representation. These arguments cover the outer endpoints, and within tents the evaluation points already satisfy all constraints. In gaps there is no budget restriction.

For the remaining pair at \(t_j\), temporarily omit subscripts. If \(x\le a\), whole sets give \(d=e\), and for the budget rows alone one can clip \(y\) into the interval
\([-\gamma(a-x)/c,\gamma(a-x)/c]\) at cost at most \(e/c\). If \(x>a\), put \(u=x-a\). For both representations
\[
        d\le u+|y|,\qquad e\ge\gamma u+c|y|.
\]
Hence for \(K\ge2\)
\[
        d-Ke\le(1-K\gamma)u+(1-Kc)|y|
                        \le L(1-K\gamma)_+ .
\]
Also \(u\le\min(L,e/\gamma)\) and \(|y|\le e/c\le2e\). This gives (18)–(19) after taking the supremum. In particular, for \(L_j=1/2,\ \gamma_j=2^{-j}\), the residual in (18) is \(1/2\) for every finite \(K\ge2\). Each fixed junction contributes strictly less, and no other time gives a positive contribution. There is no general attainment assertion over time.

### 9.2. Direct repair for all supporting rows

For this list we prove
\[
 W(r)\le\Omega_2^{\mathrm{supports}}(r)\le5r+6W(r).
\]
The proof also supplies a bound on the penalized residual for \(K\ge5\),
\[
 \sup_j L_j(1-K\gamma_j)_+
 \ \le\ \mathcal B_2^{\mathrm{supports}}(K)
 \ \le\ 6\sup_j L_j\left(1-\frac{K-5}{6}\gamma_j\right)_+ .
\]

First consider any finite family of unit rows in the plane containing the entire segment
\[
                   S=[-1,a]\times\{0\},\qquad 1/2\le a\le1.
\]
For \(-1\le x\le a,\ |y|\le1\), let \(e\) be the largest positive violation, including zero, and \(d\) the distance to their intersection. We claim \(d\le\sqrt{10}\,e\). Reflect vertically if necessary to make \(y\ge0\). Reflect horizontally about the midpoint of the segment if needed so that \(x+1\ge3/4\). These isometries preserve all distances and the segment. If \(y\le3e\), use \((x,0)\). Otherwise \(e<1/3\), and
\[
                       Y=(x-e,y-3e)
\]
has first coordinate in \([-1,a]\). Suppose a row with unit normal \((b,q)\) and offset \(h\) fails at \(Y\). Since \((x-e,0)\) satisfies it, \(q>0\). For \(b\ge0\) we have \(b+3q\ge1\). For \(b<0\), using \((-1,0)\) gives
\[
 q(y-3e)>|b|(x+1-e)\ge\tfrac34|b|(y-3e).
\]
The last inequality uses \(x+1\ge3/4,\ y\le1\) and \(e\ge0\). Thus \(q>3/5\), \(|b|<4/5\), so again \(b+3q>1\). In either case the signed violation at \(Y\) is at most \(e-e(b+3q)\le0\), a contradiction. The displacement has length \(\sqrt{10}\,e\). This proof allows any number of rows containing the segment.

At a positive junction or an adjacent endpoint, all supporting rows contain \(S\) with \(a=a_j\). The same holds inside a tent. If \(x>a_j\), first move horizontally to \((a_j,y)\), a displacement at most \(L_j\). Each individual violation increases by at most that displacement. The preceding estimate yields
\[
             d\le\sqrt{10}\,e+(1+\sqrt{10})L_j .
\]
A second estimate follows from the common disc of radius \(\gamma_j/2\) centred at the origin. Indeed both cut offsets are \(\gamma_j a_j\ge\gamma_j/2\), and the disc is inside the square. Every supporting row of each relevant source thus has offset at least \(\gamma_j/2\). The point
\[
                    \frac{\gamma_j/2}{\gamma_j/2+e}\,X
\]
satisfies every selected row. Its distance from \(X\) is at most \(2\sqrt2\,e/\gamma_j\). Use the horizontal estimate if \(L_j\le e/\gamma_j\) and the disc estimate otherwise. Together with the segment case they give
\[
                       d\le5e+6\min(L_j,e/\gamma_j).
\]
At zero the full axis segment is available and the first estimate alone suffices. The remaining gap points satisfy all selected rows. Taking \(e\le r\) proves the modulus bound. To obtain the residual bound maximize
\(6\min(L_j,e/\gamma_j)-(K-5)e\) over \(e\ge0\), using its two affine pieces. The lower bounds use the designated budget supports as before.

### 9.3. Two strict failures of the numerical extensions

Let \(\gamma_j=2^{-j}\), \(L_3=1/2\), and \(L_j=0\) for \(j>3\). At the junction \(t_3=1/8\), multiplication of the budget rows by eight gives
\[
                      x\pm\sqrt{63}\,y\le1/2 .
\]
For each sign take fourteen times that inequality and three times \(-x\le1\). The resulting rows are
\[
                       11x\pm14\sqrt{63}\,y\le10 .
\]
They are genuine supports of the respective cuts, with contact at
\((-1,\pm3/(2\sqrt{63}))\). Their squared normal length is
\(11^2+14^2\cdot63=12469\). At \(X=(1,0)\) the two-row intersection forces \(x\le10/11\) and contains \((10/11,0)\), so
\[
          d=1/11,\qquad e=1/\sqrt{12469},\qquad
          \mathcal B_2^{\mathrm{supports}}(8)
                \ge 1/11-8/\sqrt{12469}>0.
\]
The right side of (18) is zero. Moreover for \(0<r\le1/\sqrt{12469}\) the point
\[
                  X_r=\left(\frac{10}{11}
                          +\frac{\sqrt{12469}}{11}r,0\right)
\]
is in \(F_0(t_3)\) and gives \(e=r,\ d=(\sqrt{12469}/11)r>10r\). Here \(W(r)=8r\), so the upper bound in (19) would be \(10r\). Both proposed extensions fail in this single programme. In particular the minimum composite length \(\gamma_j\) for the two designated budget rows cannot be substituted for an optimization over the whole support list.

### 9.4. Exponents and sequential repair

It remains to prove (20). For \(L_j>0\) put \(r_j=\gamma_j L_j\). Then \(\Omega_2(r_j)\ge L_j\), and \(r_j\to0\) along any infinite sequence of such indices tending to infinity. A Hölder bound near zero gives
\[
              L_j^{1-\theta}\gamma_j^{-\theta}\le C
\]
for all those sufficiently late indices. The finitely many earlier ones cause no problem. Conversely
\[
 \min(L_j,r/\gamma_j)
 \le L_j^{1-\theta}\gamma_j^{-\theta}r^\theta\qquad(L_j>0)
\]
by comparison with the weighted geometric mean, including \(\theta=1\). A zero \(L_j\) contributes zero. Equations (19) and the all-support bound in §9.2 now prove (20). For sequential repair, if \(L_j\to0\), a finite initial segment of \(W(r)\) tends to zero and its tail is uniformly small. If \(L_j\ge\eta>0\) along an infinite subsequence, then \(r_j=\gamma_jL_j\to0\) along that subsequence while \(\Omega_2(r_j)\ge L_j\ge\eta\). Hence uniform sequential repair fails. This finishes Theorem 6. \(\square\)

For \(0<r\le1\), all three moduli are comparable to \(r+W(r)\) with absolute constants, using the lower bound \(r\) at zero. The distinction between exact formulae and order estimates therefore persists even though the three choices have the same Hölder exponents in this family.

## 10. Sharp examples and the limit of the finite-family criterion

### 10.1. A fixed sequence of pairs of normals

Keep \(\gamma_j=2^{-j}\) for \(j\ge3\). In particular the rate of cancellation of the two budget normals is the same in every example. The following orders hold for each of the three representations, with \(r\downarrow0\).

| Choice of \(L_j\) | Order of \(\Omega_2(r)\) | Consequence |
|---|---|---|
| \(0\) | \(r\) | Uniform linear repair |
| \(\tfrac12\gamma_j^p,\ p>0\) | \(r^{p/(p+1)}\) | The largest Hölder exponent is \(p/(p+1)\) |
| \(1/j\) | \(1/\log(1/r)\) | Sequential repair with no positive Hölder exponent |
| \(1/2\) | \(1\) | Failure of sequential repair |

For the first row use \(W=0\) and the single-row lower bound at zero. For the second take \(\theta=p/(p+1)\) in (20) for the upper estimate. For sufficiently small \(r\) choose a dyadic \(\gamma_j\) between \(r^{1/(p+1)}/2\) and \(r^{1/(p+1)}\). Both terms in \(\min(L_j,r/\gamma_j)\) are then at least \(2^{-p-1}r^{p/(p+1)}\). Thus every prescribed \(0<\theta<1\) occurs by taking \(p=\theta/(1-\theta)\).

For the logarithmic row put \(m=\log_2(1/r)\). For large \(m\), \(j=\lceil m\rceil\) gives \(W(r)\ge1/\lceil m\rceil\). If \(j<m/2\), then \(r/\gamma_j<2^{-m/2}\). If \(j\ge m/2\), then \(L_j\le2/m\). These bounds give the stated order. For the last row \(W(r)=1/2\) for every \(r>0\). All upper estimates follow from §9. The varying offsets control which points of the tested square lie beyond the intersection vertex. Each fixed pair keeps its own two unit normals throughout these changes.

### 10.2. A compact infinite family with all contact tests valid

We can also work in one fixed square, dispensing with time. Let \(F=[-1,1]^2\), \(p=(0,0)\), \(\gamma_j=2^{-j}\) and \(L_j=1/2\). Use as source bodies the two sequences \(D_{j,\pm}\) from §8 and the two limiting half-squares \(D_{\infty,\pm}\). This is a compact family in Hausdorff distance, with a common bound on the number of facets. Every finite-index body contains \(p\) in its interior. Only the two limiting half-squares admit supports through \(p\), and the only possible unit normals there are \((0,1)\) and \((0,-1)\), respectively. A positive cancellation at \(p\) must involve both. The section on the left of (11) and the intersection on the right are both the entire axis segment. Hence every such contact test passes, even allowing repeated sources.

Yet at \(X=(1,0)\) the two designated supports of index \(j\) have \(e=\gamma_j/2\to0\) and \(d=1/2\). Thus even the two-row sequential estimate fails. The same distances hold for the corresponding two whole sets by (15). Compactness of the source family does not supply the fixed inclusion \(U_j\in D_i\) used in §5.3 at the scale of the vanishing distances. This also explains why checking (11) separately at each time gives no uniform constant across a varying family.

## 11. Scope

The dual formula works for any selected finite subsystem of closed convex constraints with a common feasible point in a compact evaluation domain, with the domain convex as in §1. The uniform sequential and localization arguments use a common distance bound. Localization also uses the approximation property in §4.2. Equations (5)–(6) require the additional polyhedral and containment hypotheses in §3. The finite-family theorem uses the full list of supporting rows of each fixed source set. The visible-normal formula is pointwise and concerns one source set. In the time-dependent example the exact residual and the numerical modulus estimate apply to the first two representations, with a separate comparison for the third.

The global repair constants, the local candidate loss and the price with balls answer different questions. In particular the price can vanish in the presence of a positive second-round loss as in (17). These results quantify the hypotheses and tests used in [U]. They leave its dimension and depth bounds unchanged.

## Appendix A. Finite checks of the computations

The following checks used rational arithmetic during preparation of this draft. They serve to check signs, coefficients and boundary conventions. The proofs above establish the assertions for the full parameter ranges. Counts refer to test instances, including repetitions in the stated lists. Subcounts are identified explicitly.

### A.1. Distances and penalties in the square

For \(j=3,\ldots,9\) set \(t=2^{-j-1}\) and take the rational unit pair
\[
               \gamma=\frac{2t}{1+t^2},\qquad c=\frac{1-t^2}{1+t^2}.
\]
These pairs are for the finite checks only. For each pair let \(L\) run through the list \(0,1/2,\gamma,\gamma^2,1/j\) and set \(a=1-L\). Start both coordinate lists with the thirteen numbers \(i/6\), \(-6\le i\le6\). Append \(a,a+L/2\) to the first list and \(\gamma L/2,-\gamma L/2\) to the second. Use their Cartesian product.

Squared distances were computed by projection onto line segments. For a violated upper cut the segment runs from \((-1,\gamma(1+a)/c)\) to \((1,\gamma(a-1)/c)\). Reflect to treat the lower cut. For a point outside the joint cut reflect its height to \(|y|\) and project onto the segment from the same left endpoint to \((a,0)\). Indeed reflection towards the upper half can only improve the distance for a point of nonnegative height, and at each feasible abscissa the closest height is obtained by clipping. On the portion where the original height is feasible the closest abscissa, if needed, is the endpoint of that portion on the sloping boundary. For a segment \([A,B]\) use the parameter
\[
 \max\{0,\min\{1,(X-A)^\top(B-A)/\|B-A\|^2\}\}.
\]
Feasible points have zero distance to the corresponding cut.

The grid gave 7,875 pairs of squared individual and intersection distances. The checks included \(d=e\) for \(x\le a\), the bounds in (16), and 173 instances of (15) with \(x\ge a,\ y=0\). For each point the five penalties \(2,3,5,1/\gamma,5/(4\gamma)\) gave 39,375 tests of the upper estimate in (18), including 364 equalities at \(x=1,y=0,K\gamma\le1\). To compare \(\sqrt{u}\le\sqrt{v}+b\) for nonnegative rational \(u,v,b\), first accept \(u\le v+b^2\), otherwise compare \((u-v-b^2)^2\le4vb^2\).

### A.2. Visible directions and the sign of each contribution

Form the set \(\mathcal N\) of 40 distinct rational unit vectors from
\[
 \left(\pm\frac{1-t^2}{1+t^2},\ \pm\frac{2t}{1+t^2}\right),
       \qquad t=i/10,\quad 0\le i\le10 ,
\]
with independent signs. For the rectangle of §6.3 the support value of \((b,q)\) is \(\max(-b,0)+|q|\). Take \(X=(z,0)\) with \(z=1/8,1/3,1/2,1,3/2,5/3,8\). Use every unordered pair of distinct directions with positive maximum violation. For each pair compute the squared distance from the feasible individual projections and, for independent rows, their intersection point, taking the smallest feasible squared distance. These are precisely the possible active faces for an exterior projection.

There were 1,928 pairs with \(e>0\), all satisfying \(d^2\le(1+z^2)e^2\). Indeed visibility here means \(b>0,\ |q|\le bz\). For the full continuum of supporting directions, the two extreme visible directions give minimum combination length \(1/\sqrt{1+z^2}\). The finite grid is used only to test the resulting upper bound. In 64 of the tested pairs one signed deviation was negative while \(d^2>e^2\). The separate pair of §6.3 gave \(d^2=8/49\) and \(d^2/e^2=50/49\).

For each of the seven values of \(z\), use unnormalized directions \((1,\pm b)\) with \(b=z(1-\epsilon)\) and \(\epsilon=1/2,1/3,1/16,1/256\). The 28 equal-violation checks gave \(e^2=(z-b)^2/(1+b^2)\), \(d^2=(z-b)^2\), so the squared ratio approaches \(1+z^2\) from below as \(\epsilon\downarrow0\).

### A.3. Direct repair and the strict counterexamples

The direct construction of §9.2 was tested before and after reflection. In the original coordinates, first replace \(x\) by \(x'=\min(x,a)\) and recompute the maximum error \(e'\) there. If \(|y|\le3e'\) take \((x',0)\). Otherwise decrease \(|y|\) by \(3e'\), keeping its sign, and move \(x'\) left by \(e'\) if \(x'+1\ge3/4\), right by \(e'\) otherwise.

* For \(a=1/2,3/4,1\), each \((b,q)\in\mathcal N\) and each slack \(0,1/16,1/4\), use the offset \(\max(-b,ab)\) plus that slack. Evaluate at \(x=-1+(1+a)i/12\), \(0\le i\le12\), and \(y=l/6\), \(-6\le l\le6\). All 60,840 individual trials passed feasibility and the squared displacement bound \(10e^2\). In 3,550 of these trials \(0<3e<|y|\).
* Use the rational unit pairs of A.1 for \(j=3,4,6\), \(L=0,1/2,\gamma\), and either sign. For each \(n\in\mathcal N\) take the support of the cut of that sign in direction \(n\), evaluating its offset at the four vertices, and add the budget row of the opposite sign. Use \(x=-1,-3/4,0,a,1-L/2,1\) and \(y=-1,-\gamma,0,\gamma,1\). All 21,600 pair trials passed feasibility of the constructed point, the independent projection check \(d^2\le\|X-Y\|^2\) for that point \(Y\), the disc estimate \(\gamma^2d^2\le8e^2\) and the bound \(d\le5e+6\min(L,e/\gamma)\). The squared displacement bound \(10e^2\) was also checked for \(x\le a\), including 488 instances with \(0<3e<|y|\).

For §9.3, use \(z=\sqrt{63}\,y\) to check contact at \((-1,\pm3/2)\) in the \((x,z)\) coordinates, keeping the physical Euclidean norm in the original \((x,y)\) coordinates. The squared normal length \(12469\) exceeds both \(8^2\cdot11^2\) and \(10^2\cdot11^2\). For \(b=i/1024,\ 1\le i\le1024\), take \(x=(10+b)/11,\ y=0\). All 1,024 trials gave \(e^2=b^2/12469\), \(d^2=b^2/121>100e^2\), and \(8e<1/2\). These checks use squared rational comparisons despite the irrational row normalization.

## Appendix B. Companion note and verification status

[U] *Uniform small-subsystem repair and sharp refinement depth for continuous LP corrections*.

* File — [Uniform small-subsystem repair and sharp refinement depth for continuous LP corrections](03-uniform-small-subsystem-repair-and-sharp-refinement-depth.md)
* Size — 109,732 bytes, 1,145 LF characters
* SHA-256 — `05818a12a833d68b50766890abade8bb67beb96168c31e9cc6b8c85ee6f76d89`

The relevant passages of [U] are lines 13–65 for the linear field, balls and refinements, 74–140 for the fixed matrices, actual initial limits, choice of representation and repair condition, 156–176 for approximation by individual limits, 442–476 and 573–620 for the role of the evaluation domain and finite-row estimates, and 642–806 for the candidate tests, supporting rows and limits of normalized combinations. The quantitative identities and examples here have been derived with their own hypotheses stated above.

The mathematical proposal received an independent written audit. The containment condition for (5)–(6), the projection onto the retained polyhedron in §5, the surplus allocation and equal deviations in §6, the fixed-index attainment in §9 and the scope of the two designated normals and of the all-support estimates have been made explicit. The direct repair and strict counterexamples were rechecked during drafting. **The complete English WIP has been independently audited.** The correction in §9.4 and the clarifications in §8.3 and Appendix A.2 reflect that audit. Peer review, Lean verification, comparison with external original sources and assessment of priority remain outstanding.
