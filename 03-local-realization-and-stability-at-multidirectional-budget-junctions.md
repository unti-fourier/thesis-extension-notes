# Local realization and stability of the global enlargement at multidirectional budget junctions

**Research note (WIP).** The underlying mathematical results passed an independent written check. This draft incorporates the qualifications from that check. In a separate review, the originator of the mathematical proposal checked the full English text and detailed proofs against those results and verified the additional large-dilation example in §4.1. This work has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

**Abstract.** A continuous correction of a linear programme must meet a moving objective budget and a compact family of moving Euclidean balls. We study the least common increase of the radii when only the right-hand sides of the linear constraints vary. In kernel dimension two, a failure at a given enlargement can be detected with two limiting budget rows and one ball. Realizing a change of those rows can depend on every other row at the same time. Under a uniform margin for each row separately, we characterize the full upward variation over an open neighbourhood by a finite-dimensional problem at each junction. All offsets use a single equality right-hand side. Finitely many directions per junction give a vertex criterion for continuity and for every upper Hölder estimate of order at most one. A common local dilation has a different test, for which three directions suffice and can be necessary. A four-variable example realizes a jump, sharp power rates and a logarithmic modulus by varying only the allowance of the third direction. A tangent ball shows why the static test alone can fail in the absence of the margin.

## 1. Linear budgets and the planar distance formula

### 1.1. Data and conventions

Let \(T\) be a nondegenerate compact interval of the real line. All neighbourhoods, supports and limits in time are relative to \(T\). Fix finite real matrices \(A,H\) with \(m\) columns. The matrix \(H\) may be empty. Assume
\[
                 E=\ker A,\qquad \dim E=2 .
\]
Use the Euclidean norm and inner product on the decision space and write \(\pi_E\) for orthogonal projection. Right-hand sides use the componentwise maximum norm, with the maximum over no components equal to zero. For continuous data \(r=(b,f)\) and \(r'=(b',f')\) the perturbation distance is
\[
 \|r'-r\|_\infty=\max_{u\in T}
       \max\{\|b'(u)-b(u)\|_\infty,\|f'(u)-f(u)\|_\infty\}.
\]
We fix continuous \(c:T\to\mathbb R^m\) and \(s:T\to[0,\infty)\). For a single right-hand side \(\widehat r=(\widehat b,\widehat f)\) and an objective \(n\) with finite minimum, set
\[
 \begin{aligned}
 P(\widehat b)&=\{x\in\mathbb R^m:x\ge0,\ Ax=\widehat b\},\\
 Q(\widehat r)&=P(\widehat b)\cap\{x:Hx\le\widehat f\},\\
 \mu_n(\widehat b)&=\min_{x\in P(\widehat b)}n^\top x .
 \end{aligned}
\]
Write \(P_t=P(b(t))\), \(Q_t=Q(r(t))\). Our linear budget field is
\[
 V(t)=\mu_{c(t)}(b(t)),\qquad
 F_0(t)=\{x\in Q_t:c(t)^\top x\le V(t)+s(t)\}.
\]
The original LP determines \(V\) before the extra rows or the balls are imposed. In particular, the allowance relative to the minimum over \(Q_t\) is \(V(t)+s(t)-\min_{Q_t}c(t)^\top x\), which can be smaller than \(s(t)\).

Let \(I\) be a nonempty compact Hausdorff space with jointly continuous centres \(z_a(u)\in\mathbb R^m\) and radii \(R_a(u)\ge0\) on \(T\times I\). They are fixed under the perturbations. Define
\[
 \begin{aligned}
 g(u,x)&=\max_{a\in I}\bigl(\|x-z_a(u)\|-R_a(u)\bigr),\\
 K^\delta(u)&=\{x:g(u,x)\le\delta\}\quad(\delta\ge0),\qquad K(u)=K^0(u).
 \end{aligned}
\]
The function \(g\) is convex and 1-Lipschitz in \(x\). At a fixed time, joint continuity and a finite cover of \(I\) give continuity in time of the ball data uniformly over the labels. Consequently \(g(u,x)-g(t,x)\to0\) uniformly in \(x\) as \(u\to t\). In particular the graphs of the ball intersections are closed.

A right-hand side \(r\) is **admissible** if it is continuous and the following hold.

1. Every \(P_t\) is nonempty and the original objective has finite infimum. The \(Q_t\) are bounded, with a common bound in the neighbourhood considered.
2. At each time there is a point in \(F_0(t)\cap K(t)\) satisfying all the original balls simultaneously.
3. There is a continuous selection \(p_0:T\to\mathbb R^m\) of \(F_0\). It need not satisfy the balls.

The bound in item 1 is structural. An unbounded sequence of feasible points for bounded right-hand sides, divided by their norms and restricted to a subsequence, would give a unit vector \(v\ge0,\ Av=0,\ Hv\le0\). This would contradict boundedness of any nonempty reference \(Q_t\). Thus all nearby nonempty \(Q(\widehat r)\) have a common bound. We allow unbounded original polyhedra \(P_t\).

We allow all continuous right-hand sides satisfying these conditions. There is no additional fixed cap on their sizes or rates of change. Extra restrictions would have to be included in the realization problem. Condition (S) below concerns the reference input only.

Define the **global enlargement**
\[
 \Delta(r)=\inf\{\delta\ge0:\exists X\in C(T,\mathbb R^m)\
              \forall u\in T,\ X(u)\in F_0(u)\cap K^\delta(u)\}.
\]
This is finite by item 3 and compactness. Let \(\Delta_0=\Delta(r)\) at the reference problem. Use \([v]_+=\max(0,v)\), componentwise for vectors. For a set \(B\) of numbers put \(\sup_0 B=\sup(\{0\}\cup B)\). In particular \(\sup_0\varnothing=0\). We use the **open** upper modulus throughout,
\[
 \omega_<(\eta)=\sup_0\bigl\{[\Delta(r')-\Delta_0]_+:
          r'\ \text{admissible},\ \|r'-r\|_\infty<\eta\bigr\},
                  \qquad \eta>0 .
\]
Only upward deviations are measured. The norm on right-hand sides differs from the Euclidean decision-space distance used in every ball.

### 1.2. Fixed-matrix estimates

We give the transfer and bounded-optimizer arguments used in [L, §2.2] and [C, §2.3]. For a fixed matrix \(M\), take nonnegative vectors \(y,y'\) with the two prescribed right-hand sides. Write \(y'-y=Dv\) with diagonal signs \(D\) and \(v\ge0\). Minimize \(\|w\|_1\) over the nonempty compact set
\[
               0\le w\le v,\qquad MDw=M(y'-y).
\]
The positive support of a minimizer carries no nonzero nonnegative vector in the kernel of \(MD\), since subtraction of a small multiple would improve the minimum. For each nonempty support with that property, \(\|MDw\|_\infty\) has a positive minimum on its nonnegative unit simplex \(\|w\|_1=1\). There are only finitely many signs and supports. Hence \(\|w\|_1\le L_M\|M(y'-y)\|_\infty\), also when \(w=0\). The point \(y+Dw\) is nonnegative and has the target right-hand side. Use this in both directions, for \(A\) and for the fixed map \((x,h)\mapsto(Ax,Hx+h)\) on nonnegative lifts. In particular
\[
 d_H(Q(\widehat r),Q(\widetilde r))
             \le L_Q\|\widehat r-\widetilde r\|_\infty
\]
for nonempty fibres, with Euclidean Hausdorff distance. Nearest-point projection of a fixed point onto these fibres depends continuously on the right-hand side. Every cluster point of the minimizers minimizes the limiting distance by transfer, and the minimizer is unique by convexity and the squared Euclidean norm.

The recession cone of every nonempty \(P\) consists of \(v\in E,\ v\ge0\). For an objective nonnegative on this cone, reduce any feasible point to independent positive support without raising the cost. A dependence gives a nonzero kernel direction on the support, oriented to have nonpositive cost. If this direction is nonnegative, its cost vanishes and we reverse it. Move until a positive coordinate vanishes, then iterate. Each independent support gives at most one point by a fixed left inverse, including the zero solution on the empty support. The finite list proves attainment and gives a uniformly bounded choice of optimizers for bounded feasible right-hand sides. In particular, for unit objectives nonnegative on the cone, transfer and comparison of bounded optimizers give
\[
 |\mu_n(\widehat b)-\mu_{n'}(\widetilde b)|
    \le L_P\|\widehat b-\widetilde b\|_\infty+R_P\|n-n'\|.
\]
Here \(L_P\) depends only on \(A\), and \(R_P\) also uses the right-hand side bound. The argument for bounded objectives likewise gives continuity of \(V\). All the projected unit objectives used below and their limits are nonnegative on the cone because the original costs have finite infima.

### 1.3. Signed limiting rows

At times \(u\) with \(\pi_E c(u)\ne0\), put
\[
 n(u)=\frac{\pi_Ec(u)}{\|\pi_Ec(u)\|},\qquad
 \tau(u)=\frac{s(u)}{\|\pi_Ec(u)\|}.
\]
The component of \(c(u)\) in \(E^\perp\) is constant as a functional on each affine solution plane. It cancels against the same contribution to the minimum. Hence at any feasible equality right-hand side \(\widehat b\) the budget on that plane is
\[
                 n(u)^\top x-\mu_{n(u)}(\widehat b)\le\tau(u).
\]
When the projection vanishes the budget holds everywhere on the affine solution plane. We retain the signs of the normals, so opposite directions are distinct. When the projection is nonzero, the instantaneous allowance \(\tau(u)\) is always normalized with respect to the actual cost, even where a different right-hand side is being tested.

Let \(\mathcal N_t\) be the set of all finite limits of \((n(u_j),\tau(u_j))\) for \(u_j\in T,\ u_j\to t,\ \pi_E c(u_j)\ne0\). Constant sequences are allowed. The set is closed among finite pairs, by choosing one sufficiently close defining time for each member of a convergent sequence. Thus for any direction present there is a smallest limiting allowance. We may merge equal directions by keeping that allowance when imposing inequalities. For the compactness argument in §4 we keep the full unmerged set. Write
\[
 \mathcal J=\{t\in T:\exists i,j\in\mathcal N_t,\ |n_i^\top n_j|<1\},
 \qquad i=(n_i,\tau_i).
\]
These are the junctions. If the projected cost is nonzero at \(t\), continuity gives just one limiting pair there, so \(t\notin\mathcal J\).

At a fixed time \(t\) define
\[
 \begin{aligned}
 H_i(\widehat b)&=\{x:n_i^\top x\le\mu_{n_i}(\widehat b)+\tau_i\},\\
 G(t)&=Q_t\cap\bigcap_{i\in\mathcal N_t}H_i(b(t)),\\
 W_{ij}(\widehat b)&=\{x:Ax=\widehat b\}\cap H_i(\widehat b)\cap H_j(\widehat b)
                   \quad (|n_i^\top n_j|<1),\\
 \Psi_t(\widehat b)&=\sup_0\bigl\{\operatorname{dist}(z_a(t),W_{ij}(\widehat b))-R_a(t):
                  i,j\in\mathcal N_t,\ |n_i^\top n_j|<1,\ a\in I\bigr\}.
 \end{aligned}
\]
The notation \(H_i\) for a budget half-space is separate from the extra matrix \(H\). A wedge \(W_{ij}\) includes only the affine plane and its two indicated rows. It may extend outside the nonnegative orthant. The distance is measured in the ambient Euclidean space. A missing list of rows leaves \(G(t)=Q_t\), and \(\Psi_t=0\) outside \(\mathcal J\).

### 1.4. The distance formula

**Proposition 1.** For every admissible \(r\), the infimum defining \(\Delta(r)\) is attained and
\[
                     \boxed{\Delta(r)=\sup_{t\in T}\Psi_t(b(t)).}     \tag{A}
\]
The function \(\Delta\) is lower semicontinuous on the admissible class. Changes of \(f\) alone preserve it whenever both problems are admissible.

**Proof.** Define the linear refinements by
\[
 F_{j+1}(t)=\{x\in F_j(t):\operatorname{dist}(x,F_j(u))\to0
                                      \text{ as }u\to t\}.
\]
Every continuous selection of \(F_0\) survives all rounds. In dimension two a continuous correction at enlargement \(\delta\) exists exactly when \(F_1(t)\cap K^\delta(t)\) is nonempty at every \(t\). Indeed, [C, Theorem 1] at the enlarged radii bounds the number of witnessing labels at the first empty round \(l\) by \(r_\delta-l\), where \(r_\delta\le2\) is the maximum initial affine dimension at first losses of that enlarged field. The empty family cannot witness failure because \(p_0\) survives. Hence \(1\le |J|\le2-l\) forces \(l=1\), and [C, (12)] identifies that round. Appendix A gives a direct proof of this planar criterion and of the stable-field assertion used below.

For clarity, the first refinement and the stable field \(F_2\) serve different purposes. The stable formula of [C, Corollary 2] and [L, (3)] gives a maximum over time of \([\min_{F_2(t)} g(t,\cdot)]_+\). We will use a supremum for the first-round test. We need no pointwise identification of \(F_1\) with \(F_2\).

Every Hausdorff limit \(B\) of \(F_0(u_j)\) at \(t\) contains \(p_0(t)\) and meets \(K(t)\), by continuity of \(p_0\), the common bound, and simultaneous pointwise feasibility. Their intersection is \(F_1(t)\), including the constant sequence. For compactness and the intersection identity see Appendix A. Pass to further subsequences while retaining \(B\).

* If the projected cost vanishes identically on a subsequence, \(B=Q_t\) by transfer. Vanishing at the limiting time alone is insufficient. The same full limit holds on a nonzero subsequence with \(\tau(u_j)\to\infty\), by §1.2 and the bound on \(Q\).
* Otherwise extract a finite pair \(i\). Then \(B\subseteq D_i=Q_t\cap H_i(b(t))\). If \(D_i\) contains a point strict for that row, mix any boundary point slightly towards it. Transfer of each fixed strict mixture to \(Q_{u_j}\) preserves the strict budget eventually. Thus \(B=D_i\).
* If there is no strict point, \(D_i\) is in a level line of the affine plane, since \(n_i\in E\) has unit norm.

For each pair \(i\) use a defining sequence and a Hausdorff convergent subsequence. This proves \(F_1(t)\subseteq G(t)\) and gives a simultaneous witness in \(Q_t\cap H_i(b(t))\cap K(t)\) for each individual row.

Conversely take \(x\in G(t)\cap K^\delta(t)\). If \(p_0(t)\in K^\delta(t)\), it suffices. Otherwise consider the first point \(y\) of \([p_0(t),x]\) in \(K^\delta(t)\). The full limits and all \(B=D_i\) contain the segment. For any \(B\subsetneq D_i\), a point \(b_B\in B\cap K(t)\) is collinear with \(p_0(t),x\). The points \(b_B,x\) lie on the same side of \(p_0(t)\) by convexity of \(K^\delta(t)\). Thus \(y\in[p_0(t),b_B]\subseteq B\). The same \(y\) belongs to every limit. Hence
\[
 F_1(t)\cap K^\delta(t)\ne\varnothing
       \quad\Longleftrightarrow\quad G(t)\cap K^\delta(t)\ne\varnothing .
\]

Suppose the right side fails. Compactness of \(Q_t\) reduces this to a finite empty intersection. In the plane count \(Q_t\) as one convex set, each budget half-plane as one, and each enlarged ball section as one. A minimal empty family has at most three members. To recall the planar Helly argument, choose for each member a point in all the others. With four or more points an affine dependence gives, after separating and normalizing positive and negative coefficients, a point common to the convex hulls of two disjoint groups. For each set at least one group omits its exceptional point, a contradiction.

Any family without a ball contains \(p_0(t)\). Any family with at most one budget row meets even \(Q_t\) and the full original ball family. Thus two budget rows and one ball must suffice. Equal directions reduce to one row. For opposites the two bounds on one coordinate are compatible by \(p_0(t)\). The interval of that coordinate on \(Q_t\cap K(t)\) meets both half-lines separately and hence meets their strip. Only nonparallel pairs remain.

Each wedge is nonempty and closed. It meets an enlarged ball exactly when the distance from that ball's centre to the wedge is at most the enlarged radius, including equality. Conversely failure for any wedge and one ball forces failure of the full test. This proves (A) and attainment at its finite right side, since all wedges contain \(p_0(t)\) at the reference right-hand side. For each fixed time and nonparallel pair the wedge translates continuously with \(\widehat b\). Its vertex is the solution in the affine plane of the two independent equalities with continuous offsets, and its cone is fixed. Formula (A) is therefore a supremum of continuous functions of the admissible input. This proves lower semicontinuity. The inequality right-hand side \(f\) affects admissibility and is absent from the value formula. \(\square\)

## 2. Realizing all rows at one right-hand side

### 2.1. A uniform margin for each row separately

Our additional hypothesis on the reference problem is
\[
 \boxed{\begin{aligned}
 &\exists\kappa>0\quad\forall t\in\mathcal J\quad
       \forall (n,\tau)\in\mathcal N_t\quad\exists q\in Q_t,\\
 &\hspace{20mm} g(t,q)\le-\kappa,\qquad
                  n^\top q-\mu_n(b(t))\le\tau-\kappa .
 \end{aligned}}                                                     \tag{S}
\]
The same \(q\) meets all balls and the specified row strictly. Different rows may use different points. No single point is required to be strict for all budget rows. In particular the common linear point can be forced onto several boundaries. Since \(Q_t\subseteq P_t\), (S) implies \(\tau\ge\kappa\) for every row at a junction.

For \(p\in\mathbb R^m,\ p\ge0\), define
\[
       \mathcal V(p)=\{d\in E:d_i\le p_i\ (1\le i\le m)\},\qquad
       D_n(p)=\max_{d\in\mathcal V(p)}n^\top d .
\]
The set may be unbounded. For each direction under consideration the change of variables \(d=p-x\) is a bijection from \(P(Ap)\) to \(\mathcal V(p)\). Thus
\[
                 \boxed{D_n(p)=n^\top p-\mu_n(Ap).}                 \tag{B}
\]
In particular this maximum is finite, attained and nonnegative, and \(D_n(\alpha p)=\alpha D_n(p)\) for \(\alpha>0\). Put
\[
             \mathcal B_t=\bigcap_{(n,\tau)\in\mathcal N_t}
                       \{d\in E:n^\top d\le\tau\}.
\]
Then
\[
 \boxed{\quad D_n(p)\le\tau\quad\forall(n,\tau)\in\mathcal N_t
         \quad\Longleftrightarrow\quad\mathcal V(p)\subseteq\mathcal B_t.\quad}
                                                                      \tag{C}
\]
Every offset on the left uses the **same** equality right-hand side \(Ap\). Choosing each offset separately would change the problem.

The least change of the instantaneous right-hand side that places \(p\) in the geometric fibre is
\[
       e_t(p)=\max\{\|Ap-b(t)\|_\infty,\ \|(Hp-f(t))_+\|_\infty\}.
\]
The positive part and \(\vee\) are componentwise, and the second norm is zero when \(H\) has no rows. Equality forces \(\bar b=Ap\), and each new inequality bound must be at least the corresponding entry of \(Hp\). Thus the minimum is achieved by
\[
                     \bar r=(Ap,f(t)\vee Hp).
\]
This is a minimum for the data at time \(t\) only. At a junction under (S), a point satisfying (C) can be realized by a continuous perturbation in any sufficiently small open ball whose radius exceeds \(e_t(p)\), as we now prove.

### 2.2. The local realization formula

**Theorem 2.** Suppose (S) holds. There exists \(\eta_0>0\), independent of \(t\), such that for every \(0<\eta<\eta_0\),
\[
 \boxed{\begin{aligned}
 \omega_<(\eta)=\sup_0\bigl\{&[\Psi_t(Ap)-\Delta_0]_+:
                t\in\mathcal J,\ p\ge0,\\
        & e_t(p)<\eta,\quad\mathcal V(p)\subseteq\mathcal B_t\bigr\}.
 \end{aligned}}                                                      \tag{D}
\]
More precisely, for each candidate on the right and every relative neighbourhood of \(t\), there is an admissible continuous \(r'\) equal to \(r\) outside that neighbourhood, with \(\|r'-r\|_\infty<\eta\), \(r'(t)=\bar r\), and a continuous selection of the perturbed linear budget field taking the value \(p\) at \(t\).

At each fixed junction the variable is the finite-dimensional vector \(p\). The list of rows, the set of labels and the set of junctions may all be infinite.

**First inequality.** Take a perturbed problem from the open ball and a continuous selection of its linear budget field. At each junction its value \(p\) belongs to the perturbed \(G(t)\) by the limiting-row argument in §1.4. Therefore \(Ap=b'(t)\), \(Hp\le f'(t)\), \(e_t(p)\le\|r'-r\|_\infty\), and (C) holds. Formula (A) gives the upper bound on \(\omega_<\) by the right side of (D). This direction uses no margin.

**Uniform perturbation radius.** There is a number \(\delta_*>0\) common to all junctions such that for every \(t\in\mathcal J\) there is a relative open neighbourhood \(U_t\) with the following property. For every \(u\in U_t\) and every single right-hand side \(\widehat r\) with
\[
             \|\widehat r-r(t)\|_\infty<\delta_*,
                 \qquad Q(\widehat r)\ne\varnothing ,
\]
some point in \(Q(\widehat r)\cap K(u)\) satisfies the actual budget at time \(u\), using \(\mu_{c(u)}(\widehat b)+s(u)\). We also have \(\tau(u)\ge\kappa/2\) whenever \(\pi_E c(u)\ne0\) there.

To prove this, first fix \(t\). If normalized allowances below \(\kappa/2\) occurred arbitrarily close to \(t\), a subsequence would yield a finite limiting pair with allowance at most \(\kappa/2\), contrary to (S). For all sufficiently close \(u\) with nonzero projection there exists \(q\in Q_t\) with
\[
        g(t,q)\le-3\kappa/4,\qquad
        n(u)^\top q-\mu_{n(u)}(b(t))\le\tau(u)-3\kappa/4 .
\]
Otherwise take an offending sequence. For bounded allowances extract a limiting pair and use its witness in (S) and §1.2. If the allowances tend to infinity along a subsequence, the normalized excess of any fixed point of \(Q_t\) is bounded by §1.2. Use the point supplied by (S) for any one row at \(t\). These alternatives rule out the sequence. For zero projection use such a witness with no budget test.

Take \((1+L_Q+L_P)\delta_*<\kappa/8\) and shrink \(U_t\) so that the change in \(g\) from \(t\) to \(u\) is less than \(\kappa/8\) uniformly in space and \(\|r(u)-r(t)\|_\infty<\delta_*/4\). Project \(q\) onto \(Q(\widehat r)\). Its movement is at most \(L_Q\delta_*\), and the normalized budget slack decreases by at most \((L_Q+L_P)\delta_*\). Thus there is room in both tests. The constants are independent of the junction. The temporal size of \(U_t\) need not have a positive uniform lower bound.

We will also use a fixed witness on a short transition interval. At a point \(u_0\in U_t\) with nonzero projection choose \(q\in Q_t\) as above and shorten the interval about \(u_0\) so that the projection stays nonzero and the normalized row at \(q\) has slack at least \(\kappa/2\) throughout, measured with \(b(t)\). This follows from continuity of \(n,\tau\) there. For any of the indicated nonempty fibres, the projection of this **one** \(q\) onto the fibre satisfies the varying budget by the same estimates. On an interval of identically zero projection the projection of any fixed \(q\in Q_t\) suffices.

**Realization at the junction, including equality.** Set \(\eta_0=\delta_*/4\). Fix \(t,p\) on the right of (D) and a prescribed relative neighbourhood. All constructions can be restricted to a smaller interval inside it and \(U_t\). Put
\[
 a(u)=
 \begin{cases}
 [D_{n(u)}(p)/\tau(u)-1]_+ &\pi_E c(u)\ne0,\\
 0 &\pi_E c(u)=0 .
 \end{cases}
\]
Recall that \(\pi_E c(t)=0\) at a junction. Then \(a(t)=0\) and \(a(u)\to0\) as \(u\to t\). For a finite limiting pair use (C), continuity in the direction at \(Ap\), and the positive lower bound on \(\tau\). When the allowances tend to infinity the numerator stays bounded. Every sequence can be tested by these alternatives.

We use a continuous majorant even when \(a\) is discontinuous. For any locally nonnegative function tending to zero with value zero at \(t\), choose strictly decreasing radii \(d_i\downarrow0\), \(i\ge1\), with the function at most \(2^{-i}\) for \(|u-t|\le d_i\). Interpolate linearly in \(|u-t|\) between the values \(2^{1-i}\) at \(d_i\), with value zero at \(t\). On the annulus from \(d_{i+1}\) to \(d_i\) the interpolant is at least \(2^{-i}\). This gives a continuous local majorant \(\varphi\ge a\) with \(\varphi(t)=0\).

Define the inner data and point by
\[
             r_*(u)=\frac{\bar r}{1+\varphi(u)},\qquad
             p_*(u)=\frac{p}{1+\varphi(u)} .
\]
Then \(p_*(u)\in Q(r_*(u))\), with equality right-hand side \(Ap_*(u)\). By (B) and positive homogeneity, \(D_{n(u)}(p_*(u))\le\tau(u)\) whenever the projection is nonzero. At zero projection the budget is automatic. Thus \(p_*\) is a continuous linear-budget path for \(r_*\), and the central values are exactly \((\bar r,p)\). This contraction also handles equalities in (C).

Since \(\|\bar r-r(t)\|_\infty=e_t(p)<\eta\), take a closed relative interval about \(t\) small enough that \(\|r_*(u)-r(u)\|_\infty\) is bounded above by a number strictly below \(\eta\) throughout it. Both right-hand sides and every convex interpolation between them are then within \(\delta_*\) of \(r(t)\).

**Three steps on each available side.** On either side of \(t\) that is present, choose a closed interval of positive length strictly on that side inside the last neighbourhood. It can be chosen with a fixed witness \(q\) as at the end of the uniform-radius argument. Indeed either nonzero projections occur arbitrarily close on that side, giving a short such interval by continuity, or the projection vanishes identically on a one-sided neighbourhood. At an endpoint of \(T\) only the available side needs a transition.

Parametrize the chosen interval outwards from \(t\). For a feasible right-hand side \(r_1\) write \(P_q(r_1)\) for the Euclidean projection of \(q\) onto \(Q(r_1)\). Divide the interval into three consecutive subintervals. On each use a continuous parameter \(h\) increasing from zero to one.

| Part | Right-hand side \(r'(u)\) | Linear path at \(u\) |
|---|---|---|
| Inner | \(r_*(u)\) | \((1-h)p_*(u)+hP_q(r_*(u))\) |
| Middle | \((1-h)r_*(u)+hr(u)\) | \(P_q(r'(u))\) |
| Outer | \(r(u)\) | \((1-h)P_q(r(u))+hp_0(u)\) |

The middle fibre is nonempty because \((1-h)p_*(u)+hp_0(u)\) satisfies the interpolated geometric constraints. A budget at the interpolated right-hand side involves a new LP minimum, so this feasibility calculation alone gives no budget estimate. The projected point satisfies it by the fixed-witness estimate. On the inner and outer parts both points being mixed have the same right-hand side at that time, so convexity preserves the budget. Projection is continuous by §1.2. The values match at the two joins and at the ends. Use \(r_*,p_*\) nearer \(t\) and \(r,p_0\) beyond the transition. This gives the required continuous functions on \(T\).

The perturbed geometric fibres are nonempty and have the structural bound of §1.1. The recession cone still gives finite original values. The uniform-radius argument supplies simultaneous pointwise feasibility in the original balls everywhere the data changed. The continuous linear path constructed in the table need not itself be such a witness. Hence the perturbation is admissible, lies strictly inside the open ball and realizes \(Ap\) at \(t\). Applying (A) yields \(\Delta(r')\ge\Psi_t(Ap)\). Taking the supremum proves the reverse inequality in (D). \(\square\)

The conclusion realizes a candidate for every sufficiently small radius **strictly larger** than \(e_t(p)\). It makes no attainment assertion at that exact distance for a continuous perturbation. If \(\mathcal J\) is empty, (A) gives zero for all admissible inputs and (D) has value zero by convention.

## 3. A vertex criterion for finitely many directions at each junction

### 3.1. Linear pieces of the displacement maximum

For this section assume (S) and that at each \(t\in\mathcal J\) only finitely many distinct unit normals occur. There is no uniform bound on their number. Keep the smallest \(\tau\) in each direction. This preserves (C) and \(\Psi_t\), since the strongest pair of offsets gives a wedge contained in each of the weaker ones with the same two normals.

For a direction \(n\) under consideration,
\[
 \boxed{\displaystyle
 D_n(p)=\min_{\gamma\ge0,\ \pi_E\gamma=n}\gamma^\top p .}              \tag{E}
\]
More precisely there is a finite, nonempty list \(\Gamma(n)\) giving this minimum for every \(p\ge0\). Each member is supported on at most two coordinates with linearly independent projections of their coordinate vectors.

**Proof.** Write \(a_i=\pi_E e_i\) for the coordinate normals in \(E\). Every feasible \(\gamma\) gives an upper bound since \(n^\top d=\gamma^\top d\le\gamma^\top p\) for \(d\in\mathcal V(p)\). Take a maximizing \(d_*\) using (B). The cone of the active \(a_i\), those with \((d_*)_i=p_i\), contains \(n\). Indeed a conic combination can be reduced to linearly independent generators by subtracting a suitable multiple of a dependence until a positive coefficient vanishes, after choosing its sign. The cone is thus a finite union of closed cones on independent subsets and is closed. If \(n\) were outside it, the difference between \(n\) and its nearest point in the cone would have nonpositive inner product with every active generator and positive inner product with \(n\). This follows by varying the nearest point along the cone and along its own ray. A small step of \(d_*\) in the difference direction would preserve the active inequalities and the finitely many strict ones while increasing the objective.

Represent \(n\) by independent active generators. There are at most two in the plane. The resulting nonnegative coefficients, extended by zero, give \(\gamma^\top p=n^\top d_*\), proving equality. To form \(\Gamma(n)\), enumerate the independent subsets of one or two coordinate normals and solve for the unique coefficients representing \(n\) on each, retaining the nonnegative solutions. Dependent pairs need no enumeration of their possible coefficients. \(\square\)

### 3.2. Compact polytopes and convexity of the excess

Fix a common \(0<q_0<\eta_0\). At \(t\in\mathcal J\), choose one \(\gamma_i\in\Gamma(n_i)\) for each retained row. Work on the closed region
\[
         \gamma_i^\top p\le\gamma^\top p
                 \quad(\gamma\in\Gamma(n_i),\ \text{every }i).
\]
Ties can belong to several regions. On this region \(D_{n_i}(p)=\gamma_i^\top p\) for \(p\ge0\). Intersect it with the constraints
\[
 \boxed{\begin{aligned}
  &0\le q\le q_0,\qquad p\ge0,\\
  &-q\mathbf1\le Ap-b(t)\le q\mathbf1,\qquad Hp\le f(t)+q\mathbf1,\\
  &\gamma_i^\top p\le\tau_i\qquad\text{for every retained row }i .
 \end{aligned}}                                                       \tag{F}
\]
The variable \(q\) here is a scalar bound on \(e_t(p)\). The union over the finite choices at this time is exactly the set defined by \(0\le q\le q_0,\ p\ge0,\ e_t(p)\le q\) and (C).

These closed polyhedra are uniformly bounded over all times and choices. If \(\|p_j\|\to\infty\) in (F), normalization and a subsequence produce \(v\ge0,\ \|v\|=1,\ Av=0,\ Hv\le0\) since \(b,f\) are bounded and \(q\le q_0\). This contradicts §1.1. Discard empty regions. Every remaining region cut out by (F) is a compact polytope, possibly of lower dimension.

Define
\[
                     w_t(p)=[\Psi_t(Ap)-\Delta_0]_+ .
\]
On any one of these polytopes this function is convex. In fact for a nonparallel pair,
\[
 W_{ij}(Ap)=p+\{d\in E:
     n_i^\top d\le\tau_i-D_{n_i}(p),\
     n_j^\top d\le\tau_j-D_{n_j}(p)\}.
\]
In \(E\) the two equalities have a unique solution affine in \(p\) on this region. The wedge is the translate by \(p\) plus that solution of the fixed cone given by the two homogeneous inequalities. For a fixed centre the distance to the translated cone is convex in \(p\), by mixing two approximating cone points and applying the triangle inequality. Suprema, subtraction of a constant and taking the positive part preserve convexity. Moreover \(p\) itself lies in each wedge by (C). The bound on \(p\) and joint compactness of the centre data give a common finite upper bound \(M\) on all these \(w_t(p)\).

### 3.3. The uniform test

Index a vertex \(v=(p_v,q_v)\) by its time \(t\) and its polytope, keeping both in the index even in the presence of ties. Put \(d_v=w_t(p_v)\). All vertex conditions below range over all these indices at all junctions.

**Theorem 3.** With the assumptions of this section,
\[
 \boxed{\begin{aligned}
 &\Delta\text{ is upper semicontinuous at }r\\
 &\quad\Longleftrightarrow\quad
       \lim_{\rho\downarrow0}\sup\bigl(\{0\}\cup
                      \{d_v:q_v\le\rho\}\bigr)=0 .
 \end{aligned}}                                                       \tag{G}
\]
By (A) this also characterizes continuity. For every real \(0<\theta\le1\),
\[
 \boxed{\displaystyle
 \omega_<(\eta)=O(\eta^\theta)\quad(\eta\downarrow0)
        \quad\Longleftrightarrow\quad d_v=O(q_v^\theta)
                    \quad(q_v\downarrow0).}                          \tag{H}
\]
The vertex estimate uses one constant and one positive cutoff for every time and polytope. Equivalently the bound can be required on all vertices after increasing the constant. The rate in (H) concerns upward variation only.

**Proof.** When \(q_v=0\), \(Ap_v=b(t)\), so (A) implies \(d_v=0\). Every point of a compact polytope is a convex combination of its vertices. Indeed a nonvertex lies in the relative interior of its smallest face. A line through the point in the affine hull of that face cuts it in a segment with endpoints in lower-dimensional faces. Induct on the dimension. Write \((p,q)=\sum_v\lambda_v(p_v,q_v)\) in one polytope. Convexity and the uniform bound give, for \(\rho>0\),
\[
 \begin{aligned}
 w_t(p)&\le\sum_v\lambda_v d_v\\
 &\le\sup\bigl(\{0\}\cup\{d_v:q_v\le\rho\}\bigr)+M q/\rho .
 \end{aligned}
\]
Indeed the total weight with \(q_v>\rho\) is at most \(q/\rho\). For a candidate of (D) at \(0<\eta<q_0\), set \(q=e_t(p)<\eta\). Take the supremum, then let \(\eta\) decrease to zero and finally let \(\rho\) decrease to zero. This proves sufficiency in (G).

If the vertex power bound holds near zero, the bound \(M\) extends it to \(d_v\le Cq_v^\theta\) for every vertex. Concavity gives
\[
             w_t(p)\le C\sum_v\lambda_v q_v^\theta
                         \le C\Big(\sum_v\lambda_v q_v\Big)^\theta
                         =Cq^\theta .
\]
Use (D) again. Conversely, for \(0<q_v<\eta_0/2\) we have \(e_t(p_v)\le q_v<2q_v\) and (C), hence \(d_v\le\omega_<(2q_v)\). This proves necessity in both statements, with the zero case already settled. \(\square\)

Pointwise finiteness of the lists supplies no uniform stability on its own. There may be infinitely many junctions. With infinitely many directions at a junction, (D) still holds under (S), while the finite polyhedral subdivision just constructed is not asserted.

## 4. Common local dilations and the number of directions

We now allow infinitely many directions and assume (S). Fix \(t\in\mathcal J\). For \(x\in Q_t\) put
\[
 L_i(x)=\frac{n_i^\top x-\mu_{n_i}(b(t))}{\tau_i},\qquad
 \rho_t=\min_{x\in Q_t}\sup_{i\in\mathcal N_t}L_i(x).
\]
The denominators are at least \(\kappa\). The ratios are nonnegative and uniformly bounded on \(Q_t\) by §1.2. Their supremum is \(1/\kappa\)-Lipschitz in \(x\), so the minimum is attained. The value \(p_0(t)\) satisfies all limiting rows, whence \(0\le\rho_t\le1\).

### 4.1. The attainable peak

For \(\lambda\ge1\), a **local dilation with peak \(\lambda\) at \(t\)** means the following. For every prescribed relative neighbourhood \(O\) of \(t\) there exists a continuous \(\nu:T\to[1,\lambda]\) with \(\nu(t)=\lambda\), \(\operatorname{supp}(\nu-1)\subset O\), such that \(u\mapsto\nu(u)r(u)\) is admissible. This scales both \(b\) and \(f\). The balls, costs and allowances stay fixed.

**Proposition 4.** At each junction under (S), for \(\lambda\ge1\) sufficiently close to one,
\[
 \boxed{\text{a local dilation with peak }\lambda\text{ at }t
                         \text{ exists}\quad\Longleftrightarrow\quad
                         \lambda\rho_t\le1 .}                        \tag{I}
\]
The multiplier need only have the prescribed value at \(t\). No plateau is required. Necessity holds at every size. Sufficiency here is local in the size of the dilation, even when \(\rho_t=0\).

**Proof.** Scaling the right-hand side by \(\lambda\) scales \(Q_t,P_t\) and each original minimum by \(\lambda\). At \(t\) a continuous perturbed selection must satisfy every limiting row. Divide its value by \(\lambda\) to obtain \(x\in Q_t\) with \(\lambda L_i(x)\le1\) for each row. This proves necessity.

For \(\lambda=1\) the reference problem works. Suppose \(\lambda>1,\ \lambda\rho_t\le1\). Choose \(\lambda\) close enough to one that
\[
            (\lambda-1)(1+\|r\|_\infty)<\delta_*/4
\]
with the common radius of §2.2. Thus throughout \(U_t\) any multiple \(\nu(u)r(u)\), \(1\le\nu(u)\le\lambda\), lies within \(\delta_*\) of \(r(t)\). Its geometric fibre is nonempty by scaling. All such changes on \(U_t\) preserve pointwise feasibility in the original balls.

Take a minimizer \(x\) for \(\rho_t\) and let \(x(u)\) be its nearest point in \(Q_u\). Then \(x(u)\) is continuous and \(x(t)=x\). Near \(t\) set
\[
 R(u)=
 \begin{cases}
 \big(n(u)^\top x(u)-\mu_{n(u)}(b(u))\big)/\tau(u)
                                  &\pi_E c(u)\ne0,\\
 0 &\pi_E c(u)=0 .
 \end{cases}
\]
The normalized excess is nonnegative and \(\limsup_{u\to t}R(u)\le\rho_t\). For bounded allowances pass to a finite limiting row and use §1.2. For allowances tending to infinity the numerator is bounded. At zero projection there is no restriction.

The function \([\lambda R(u)-1]_+\) tends to zero, including when \(\lambda\rho_t=1\), and vanishes at \(t\). Choose a continuous majorant \(\varphi\) vanishing there as in §2.2. On a smaller neighbourhood inside \(O\cap U_t\) we have \(\varphi\le\lambda-1\), so
\[
       \lambda_*(u)=\frac{\lambda}{1+\varphi(u)}\in[1,\lambda],
                  \qquad \lambda_*(u) R(u)\le1 .
\]
Take a continuous cutoff \(\chi\) with values in \([0,1]\), equal to one near \(t\) and supported inside this smaller neighbourhood. Set \(\nu=1+\chi(\lambda_*-1)\) there, extending by one elsewhere. Then \(\nu(t)=\lambda\) and \(\nu R\le1\) on the smaller neighbourhood. It follows by scaling that \(\nu x(u)\) meets the actual linear budget for the new right-hand side there.

Take a second continuous cutoff \(\zeta\in[0,1]\) equal to one on \(\operatorname{supp}\chi\) and supported inside the same smaller neighbourhood. Two nested relative intervals and linear tapers in \(|u-t|\) give these cutoffs also at endpoints. Use
\[
               \nu(u)\big(\zeta(u)x(u)+(1-\zeta(u))p_0(u)\big).
\]
Wherever mixing occurs the multiplier is already one. Both points then satisfy the same budget. Outside the support of \(\zeta\) the path is \(p_0\). This proves admissibility and (I). \(\square\)

**Why the size restriction matters.** Even \(\rho_t=0\) may coexist with loss of pointwise ball feasibility for a large multiplier. On \([-1,1]\) take two pair sums equal to one, with variables \((x,1-x,y,1-y)\ge0\) and no extra rows. Use the objective \(|u|x\) for \(u<0\), \(uy\) for \(u>0\) and zero at zero. Take \(s(u)=|u|/2\) and the unit ball centred at \((0,1,0,1)\). The centre is a continuous feasible optimizer. At zero the two limits are \(x\le1/2,\ y\le1/2\) on the reference plane. Each row has normalized allowance \(1/\sqrt2\), and the centre realizes (S), for instance with \(\kappa=1/2\), and both ratios zero. With both sums changed to \(\lambda\), the distance of the centre to the new plane is \(\lambda-1\) for \(\lambda\ge1\). Each pair contributes \((\lambda-1)^2/2\) to the squared distance. Thus a peak \(\lambda>2\) is impossible even at the single time zero.

### 4.2. Three directions suffice, including for an infinite list

For a finite \(J\subseteq\mathcal N_t\) define
\[
       \rho_t(J)=\min_{x\in Q_t}
             \max\bigl(\{0\}\cup\{L_i(x):i\in J\}\bigr).
\]
This gives \(\rho_t(\varnothing)=0\).

**Proposition 5.** At every junction satisfying (S),
\[
        \boxed{\displaystyle \rho_t=
          \max_{\substack{J\subseteq\mathcal N_t\\ |J|\le3}}\rho_t(J).}
                                                                      \tag{J}
\]
The maximum can use distinct directions.

**Proof.** Every subfamily gives a lower bound. For \(0\le h<\rho_t\), the system on \(Q_t\) of all half-planes
\[
                 n_i^\top x\le\mu_{n_i}(b(t))+h\tau_i
\]
is infeasible. Compactness gives a finite subsystem. The planar Helly argument of §1.4, counting \(Q_t\) as one set when it is present in the minimal obstruction, uses at most three rows. The finite maximum on \(Q_t\) has an attained minimum strictly above \(h\) for those rows. This proves the supremum assertion. If \(\rho_t=0\), a common minimizing point gives value zero for every subfamily.

For attainment with infinitely many rows, use the unmerged limiting pairs and form
\[
 \mathcal C_t=\{(n/\tau,\mu_n(b(t))/\tau):(n,\tau)\in\mathcal N_t\}
                                              \cup\{(0,0)\}.
\]
This is compact. With bounded \(\tau\) extract a finite pair using closedness and \(\tau\ge\kappa\). With \(\tau\to\infty\) use the uniform bound on the minima. Three slots in \(\mathcal C_t\), padded with zeros as necessary, represent the maximum of zero and up to three affine functions. Its minimum over \(Q_t\) varies continuously with the three slots by uniform convergence on that compact set. Therefore a maximizing tuple exists. For positive value remove zero slots. If two entries share a direction, the smaller allowance dominates because all numerators are nonnegative on \(Q_t\). Removing the weaker one finishes the proof. \(\square\)

In (A) a ball already occupies one place in the planar infeasibility test. In (J) we are testing the linear ratios on \(Q_t\) before enforcing any ball in that minimization. The next example shows that the third row can be necessary.

## 5. Three directions in a four-variable programme

### 5.1. The moving pulses and the individual margins

In §§5–6 write the right-hand side as the pair of sums \((B,C)\) and reserve \(r=1/8\) for a geometric constant. Put \(a=r/2\) and
\[
 P(x,y;B,C)=(x,B-x,y,C-y)\ge0 .
\]
Here \(P(x,y;B,C)\) denotes a point. The matrix \(A\) sums the first pair and the last pair separately. There are no extra rows, and \(\dim E=2\). Let \(T=[0,1]\),
\[
 t_j=\varepsilon_j=2^{-j},\qquad B_j=1-\varepsilon_j r,\qquad
 J_j=[7t_j/8,9t_j/8],\qquad j\ge4 .
\]
Take \(C(t)=1\) and \(B(t)=B_j\) on the disjoint closed intervals \(J_j\). Interpolate \(B\) linearly across the gaps, put \(B(0)=1\), and extend constantly to the right of \(J_4\). Use the one fixed ball function
\[
          z(t)=P(1/2,r+a;B(t),1),\qquad R=\sqrt2\,r .
\]
The centre is always computed with the reference \(B(t)\), including under perturbation.

For the stability examples take any sequence \(0\le\ell_j\le a\). We separately allow the choice \(\ell_j=r\) for the sharpness test in §5.2. Neither the pulse construction nor the margin proof requires convergence of the sequence. For each \(j\) and \(m=1,2,\ldots\), put \(d_{jm}=(t_j/8)2^{-m}\). In the open interval
\[
                    (t_j+d_{jm},\ t_j+3d_{jm}/2)
\]
use a triangular pulse \(w\) of height \(d_{jm}\), zero at both ends and linear on either side of its midpoint. The closed supports are separated by gaps and lie inside \(J_j\). Cycle through three choices,
\[
 (c(t)^\top P(x,y;B,C),s(t))=
 \begin{cases}
   (wx,w/2) &m\equiv1\pmod 3,\\
   (w(-x+\varepsilon_j y),w/2) &m\equiv2\pmod 3,\\
   (-wy,w(1-\ell_j)) &m\equiv0\pmod 3 .
 \end{cases}
\]
The costs are the displayed linear functionals on the first and third coordinates, with zero coefficients on their complements. Set \(c=s=0\) elsewhere. The heights go to zero both at each \(t_j\) and at zero. Thus both data functions are continuous. For fixed \(j\) each type occurs arbitrarily close to \(t_j\) on its right. At any other positive time outside these junctions at most one type with fixed \(j\) occurs arbitrarily close. The only other junction is zero.

For a positive pulse the original minima for general nonnegative sums are \(0,-wB,-wC\) in order. Thus at \(t_j\) the reference limiting budgets are
\[
 \boxed{\displaystyle
       x\le1/2,\qquad x\ge B_j-1/2+\varepsilon_j y,\qquad y\ge\ell_j .}
                                                                      \tag{K}
\]
For changed sums \(B',C'\) at \(t_j\), replace \(B_j\) by \(B'\) and the third lower bound by \(\ell_j+C'-1\). At zero the first two rows have \(\varepsilon=0\) and become opposite. The third direction is present there as well. Its raw lower bounds use all subsequential limits of \(\ell_j\) with the same shift \(C'(0)-1\), so the strongest uses \(\limsup_j\ell_j\). It is nonparallel to the first. This proves \(\mathcal J=\{0\}\cup\{t_j:j\ge4\}\).

The reference path \(P(1/2,r;B(t),1)\) meets every budget, including the separate sharpness choice. Its distance from the centre is \(\sqrt2\,a<R\), so \(\Delta_0=0\). Condition (S) holds with \(\kappa=r/8\). For the three rows use \(y=r+a\) and respectively \(x=1/2-r/4,\ 1/2+r/4,\ 1/2\). The distances from the centre are at most \(\sqrt2\,r/4\). The raw slacks after division by the pulse height are
\[
                r/4,\qquad r/4-\varepsilon_j a,\qquad r+a-\ell_j .
\]
They are at least \(r/8\), since \(\varepsilon_j\le1/16,\ \ell_j\le r\). To normalize, divide them by \(1/\sqrt2,\ \sqrt{(1+\varepsilon_j^2)/2},\ 1/\sqrt2\), respectively. These are the projected norms of the unit-height costs and are all at most one. The same estimates apply at zero for every finite limiting pair. The ball and normalized row margins are therefore uniform.

### 5.2. Exact dilation limit and sharpness of three directions

Fix \(j\) and abbreviate \(\varepsilon=\varepsilon_j,\ B=B_j,\ \ell=\ell_j\). The condition that the maximum ratio in §4 be at most \(h\ge0\) is
\[
              x\le h/2,\qquad B-x+\varepsilon y\le h/2,\qquad
                     1-y\le h(1-\ell)
\]
inside the reference box. The projected normalizing factors cancel in the ratios. Addition and substitution give
\[
                     B+\varepsilon\le h\{1+\varepsilon(1-\ell)\}.
\]
Equality holds at \(x=h/2,\ y=1-h(1-\ell)\) for
\[
 \rho_{t_j}=\frac{1+\varepsilon(1-r)}{1+\varepsilon(1-\ell)},\qquad
 \lambda_j^*=\frac{1}{\rho_{t_j}}
             =\frac{1+\varepsilon(1-\ell)}{1+\varepsilon(1-r)} .
\]
Indeed \(0<h=\rho_{t_j}\le1,\ B>1/2,\ 0\le y\le1\). This proves the exact ratio and an upper bound on any admissible peak.

For this family we can check every \(1\le\lambda\le\lambda_j^*\) directly, without having to compare the endpoint with the unspecified neighbourhood in (I). Use a continuous bump \(1\le\nu\le\lambda\) supported in the sense that \(\nu-1\) vanishes outside a small interval inside \(J_j\), with \(\nu(t_j)=\lambda\). The physical sums in this interval are \(\nu B,\nu\). Set
\[
             x=1/2,\qquad y=r-\frac{B}{\varepsilon}(\nu-1).
\]
Then \(\nu B-1/2+\varepsilon y=1/2\). Also
\[
       y-(\nu-1+\ell)=r-\ell-\frac{B+\varepsilon}{\varepsilon}(\nu-1)
                     \ge0
\]
by the formula for \(\lambda_j^*\). Thus \(0\le y\le r\le\nu\), and the first complementary coordinate is positive. This is a continuous linear path matching the reference path as soon as \(\nu=1\).

For pointwise feasibility use \(y=r+a\) and \(x=1/2\) for the first and third types, or \(x=1/2+\varepsilon(r+a)\) for the second. We have \(0\le\nu-1\le\varepsilon r\), \(\nu B\le1\) by the first two equalities and \(y\ge0\) on the linear path, and \(\nu-1+\ell\le r+a\). These facts verify the individual budgets and nonnegativity. Where the pulse is zero, either witness suffices. Relative to \(z(t)\) the displacement of these points is
\[
           (h_x,\,(\nu-1)B-h_x,\,0,\,\nu-1),\qquad
                    h_x\in\{0,\varepsilon(r+a)\}.
\]
Its squared norm is at most \(3\varepsilon^2(r+a)^2<2r^2\). This gives simultaneous pointwise feasibility and realizes the endpoint itself.

For the sharpness example take \(\ell_j=r\). Then \(\rho_{t_j}=\lambda_j^*=1\). For the first two rows take \(y=r/2,\ x=1/2-\varepsilon_j r/4\), the midpoint between the two bounds. Both slacks are \(\varepsilon_j r/4>0\). For rows one and three take \(x=1/2-r/4,\ y=r+a\). For rows two and three take \(x=1/2+r/4,\ y=r+a\). The preceding slack calculation gives strict inequalities for the respective rows. Every pair therefore has ratio strictly below one, whereas all three have ratio one. This proves sharpness in (J).

**The choice \(\ell_j=r\) is used only to prove sharpness of the three-direction bound. For the remainder of this example we return to \(0\le\ell_j\le a\).**

### 5.3. Changing the first sum and attaining the exact width

Put
\[
        b_j=a-\ell_j\ge0,\qquad
        \eta_j=\varepsilon_j(r-\ell_j),\qquad
        \varepsilon_jr/2\le\eta_j\le\varepsilon_j r .
\]
Here \(b_j\) denotes the gap from \(a\) to the third cut. Let \(u:T\to[0,1]\) be a continuous bump supported inside \(J_j\) with \(u(t_j)=1\). Change only \(B\), setting \(B'=B+u\eta_j,\ C'=1\). The perturbation norm is exactly \(\eta_j\).

Inside \(J_j\) a continuous linear selection with the new sums is given by
\[
                 x=1/2,\qquad y=r-u(r-\ell_j).
\]
The first two rows are equalities and \(y\ge\ell_j\). This choice matches the reference selection outside the bump. At \(t_j\) a continuous selection of the perturbed linear field must obey all three limiting rows. The first two give \(y\le(1-B')/\varepsilon_j=\ell_j\) and the third gives \(y\ge\ell_j\). Thus \(y=\ell_j,\ x=1/2\) are forced, despite zero instantaneous cost at that time.

For a pointwise witness use \(y=r+a\), and \(x=1/2\) for types one and three or at zero cost. For type two use \(x=1/2+\varepsilon_j(r+a)\). Since \(B'\le1,\ C'=1\), these meet their respective budgets and have nonnegative complements. The squared distance to the original centre is at most \(2\varepsilon_j^2(r+a)^2<2r^2\). This proves admissibility.

Along the linear path the squared distance in the four physical coordinates is
\[
                 u^2\eta_j^2+2\bigl(a+u(r-\ell_j)\bigr)^2 .
\]
It increases with \(u\) and is largest at a point where the forced value occurs. Outside the support of \(u\), the path agrees with the reference path and lies inside the original ball. The forced lower bound and this upper bound coincide, giving
\[
 \boxed{\displaystyle
       \Delta'_j=\sqrt{\eta_j^2+2(r+b_j)^2}-\sqrt2\,r .}              \tag{L}
\]
The first complementary coordinate contributes \(\eta_j^2\) at the peak. The expression is positive in the stated range, including \(\ell_j=a\). At the excluded sharpness choice \(\ell_j=r\) the change of data would be zero while the expression on the right of (L) would equal \(-\sqrt2\,a<0\).

### 5.4. A uniform bound for changes of both sums

For \(0<\eta<r/4\) we claim
\[
 \boxed{\begin{aligned}
 \sqrt2\,\sup_0\{b_j:\varepsilon_jr<\eta\}
   &\le\omega_<(\eta)\\
   &\le2\sqrt2\,\eta+
       \sqrt2\,\sup_0\{b_j:\varepsilon_jr\le2\eta\}.
 \end{aligned}}                                                       \tag{M}
\]
The lower bound uses (L) at indices with \(\eta_j\le\varepsilon_jr<\eta\), hence \(\Delta'_j\ge\sqrt2 b_j\). The strict inequality in the index set keeps the perturbations inside the open ball.

For the upper bound take any admissible perturbation of norm less than \(\eta\). At \(t_j\) write \(B'=B_j+\delta B,\ C'=1+\delta C\). Existence of a continuous linear path implies a common point of the limiting rows, so
\[
        \max(0,\ell_j+\delta C)\le(1-B')/\varepsilon_j .
\]
The lower bound on the left is at most \(r\) since \(\ell_j\le a\) and \(\eta<r/4\). Thus a point of \(G'(t_j)\) is given by
\[
             x=1/2,\qquad y=\min\{r,(1-B')/\varepsilon_j\}.
\]
Indeed \(B'>1/2,\ C'>r\), and both bounds on \(y\) hold. Its squared distance to the reference centre is
\[
               (\delta B)^2+(r+a-y)^2+(r+a-y+\delta C)^2 .
\]
Restoring the old sums without changing \(x,y\) displaces it by at most \(\sqrt2\,\eta\), after which the distance is \(\sqrt2(r+a-y)\). If \(\varepsilon_jr>2\eta\), then \(y\ge r-\eta/\varepsilon_j>r/2=a\). In the remaining cases \(a-y\le b_j+\eta\) by the third row. The positive excess is therefore at most \(\sqrt2\,\eta\) in the first case and \(2\sqrt2\,\eta+\sqrt2 b_j\) in the second.

At zero the common first and second rows imply \(B'(0)\le1\). The third direction, including every limiting allowance, permits \(y=r\) since \(\limsup_j\ell_j\le a\). Taking \(x=1/2\) gives excess at most \(\sqrt2\,\eta\). At every other time outside the junctions at most one direction occurs, so a simultaneous witness of §1.4 suffices after merging. The all-time intersection criterion of §1.4 proves (M). These points of the limiting cuts need no prescribed continuous interpolation.

### 5.5. The four rates

In the table \(F\asymp G\) means two positive constant bounds for \(F/G\) at all sufficiently small positive arguments.

| Third lower bound | Behaviour at the reference right-hand side |
|---|---|
| \(\ell_j=a-a/2\) | \(\omega_<(\eta)\to \sqrt2\,a/2>0\), a discontinuity |
| \(\ell_j=a-(a/2)\varepsilon_j^\theta,\ 0<\theta<1\) | \(\omega_<(\eta)\asymp\eta^\theta\), best upper Hölder exponent \(\theta\) |
| \(\ell_j=a-(a/2)\varepsilon_j\) | \(\omega_<(\eta)\asymp\eta\), a sharp Lipschitz estimate at the reference input |
| \(\ell_j=a-a/(2j)\) | \(\omega_<(\eta)\asymp1/\log(1/\eta)\), continuous with no positive Hölder exponent |

Indeed \(b_j\) is nonincreasing in each case. For small \(h>0\) the first index with \(2^{-j}r<h\) is \(\lfloor\log_2(r/h)\rfloor+1\), giving a value between \(h/2\) and \(h\), inclusive at the lower end. With \(2^{-j}r\le h\) the first index is \(\lceil\log_2(r/h)\rceil\) and the value is in \((h/2,h]\). These two conventions at \(h=\eta,2\eta\) give all four conclusions from (M), including the dyadic endpoints. At these reference data \(\Delta_0=0\), so there is no downward variation.

Only the third pulse allowance changes between the four cases. The cost curve, both reference sums, the matrix, the reference selection, the centre and the radius are identical. Within any one case the entire allowance is fixed under perturbation. Even the two quantities computed from the first two rows alone are unchanged. On the line \(x=1/2\) the lower endpoint in the reference box is \(y=0\). There the normalized slack of row two is \(\sqrt2\,\varepsilon_j r/\sqrt{1+\varepsilon_j^2}\) and the positive ball excess is \(\sqrt2\,a\). These numbers do not specify the allowable common changes of the right-hand side in the presence of the third row. Furthermore
\[
          \lambda_j^*-1=
             \frac{\varepsilon_j(r-\ell_j)}{1+\varepsilon_j(1-r)}
                        \asymp\varepsilon_j
\]
in every case. The order of the available dilation alone does not determine the stability rate.

## 6. Loss of the individual ball margin

Keep the pair sums, the first two pulse types, the times and \(r=1/8,\ a=r/2\) of §5. Replace the third pulse by cost \(wy\) and allowance \(wa\). Its minimum is zero for every feasible pair of sums, and its budget is \(y\le a\). Use
\[
              z(t)=(1/2,B(t)-1/2,r+a,1-a),\qquad R=r .
\]
The centre need not satisfy the two equalities. The reference path \(P(1/2,a;B(t),1)\) satisfies the budgets because \(a\le r\), and has distance exactly \(r\) to the centre. Hence \(\Delta_0=0\). There are still points of the reference box strictly inside the ball on both sides of the first cutting line. Taking \(x=1/2\pm r/4,\ y=a+r/2\) gives squared distance
\[
                     2(r/4)^2+2(r/2)^2=5r^2/8 .
\]

On the interior of every third pulse, the actual budget \(y\le a\) makes the absolute difference of the third coordinate from the centre at least \(r\). Membership in the ball forces equality and every other difference to vanish. Thus any pointwise simultaneous witness must satisfy
\[
                 y=a,\qquad x=1/2,\qquad B'=B(t),\qquad C'=1 .
\]
In particular (S) fails for that direction. The third pulses accumulate at every \(t_j\) and at zero. Continuity pins the perturbed sums to their reference values at all these times. These are the only junctions. Formula (A) therefore yields \(\Delta'=0\) for every admissible perturbation.

Now consider just the static test at \(t_j\). The vector \(p=(1/2,1/2,0,1)\) gives the sums \((1,1)\), has \(e_{t_j}(p)=\varepsilon_j r\), and satisfies all three limiting linear rows at those sums. Thus (C) holds. For these same sums the first two half-planes imply \(y\le0\) even without the nonnegativity constraints. The distance from the centre to that wedge is at least \(r+a\), so \(\Psi_{t_j}(Ap)\ge a\). For every \(\eta>0\) one can choose \(j\) with \(\varepsilon_j r<\eta\). The right side of (D) is then at least \(a>0\), while its left side is zero.

This example disproves unrestricted equality in (D) after deleting (S). The upper bound on the dynamic modulus by the static supremum still holds by the first inequality of §2.2. The example does not show that (S) is necessary for equality in each individual problem. A complete replacement for (S) at general multidirectional junctions remains open.

## Appendix A. The planar refinement argument

This appendix proves the two selection facts used in §1.4 within the present bounded setting. It also explains why the first-round test may be used globally without replacing the stable fibre by the first fibre at each time.

**Compact limits.** Write \(\mathcal R\) for the refinement in §1.4 and \(\mathcal H_j(t)\) for all Hausdorff limits of \(F_j(u_i)\) along \(u_i\to t\), including constant sequences. Every sequence of nonempty compact sets inside a common compact ball has a Hausdorff convergent subsequence. Extract convergence of their distance functions on a countable dense subset of the ball and use the common Lipschitz bound for uniform convergence. Limits of nearest points identify the uniform limit with distance to its nonempty zero set. The distance test gives
\[
                   F_{j+1}(t)=\bigcap_{B\in\mathcal H_j(t)}B .
\]
Indeed a failure of approximation would persist on a subsequence with a Hausdorff limit. The constant sequence enforces membership at \(t\). Induction gives compact convex values containing \(p_0(t)\). Every \(B\in\mathcal H_j(t)\) lies in the plane \(Ax=b(t)\) and contains \(p_0(t)\). These subsequences concern sets in Euclidean space. They impose no sequential compactness requirement on \(I\).

**The dimension step.** Suppose \(B=\lim_i F_1(u_i)\in\mathcal H_1(t)\) misses some point of \(F_1(t)\). Then \(B\cup F_1(t)\) lies on a line. To prove this, first observe that for each fixed \(y\) in this union,
\[
        \sup_{D\in\mathcal H_0(u_i)}
                       \operatorname{dist}(y,D)\longrightarrow0 .
\]
For \(y\in F_1(t)\), its distance to \(F_0(v)\) is small for all \(v\) near \(t\), hence also to all limits at every sufficiently close \(u_i\). For \(y\in B\), use \(F_1(u_i)\to B\) and \(F_1(u_i)\subseteq D\).

If the union spans the plane, choose three noncollinear points in it and adjoin any \(x\in F_1(t)\). Take \(w\) interior to their convex hull relative to the plane. Its projection \(\pi_Ew\) remains in the projected hull under all sufficiently small movements of the four vertices. In fact the projected hull contains a disk about \(\pi_Ew\). In each unit direction the maximum linear functional changes by at most the largest displacement. A separating line would contradict the disk bound. For all large \(i\), all four points admit such approximations in each \(D\in\mathcal H_0(u_i)\) by the uniform estimate above. The lift of \(\pi_Ew\) to \(Ax=b(u_i)\) is unique and lies in every such \(D\), hence in \(F_1(u_i)\). The lift tends to \(w\), since the inverse of \(A|_{E^\perp}\) on its image is continuous. Thus \(w\in B\). Taking interior points tending to \(x\) gives \(x\in B\) for every \(x\in F_1(t)\), a contradiction.

**Reaching the second refinement.** Suppose \(F_1(u)\cap K^\delta(u)\ne\varnothing\) at every \(u\). Each \(B\in\mathcal H_1(t)\) then meets \(K^\delta(t)\) by passage to a subsequence of simultaneous witnesses. Choose \(x\in F_1(t)\cap K^\delta(t)\). If \(p_0(t)\) is already in the balls, it lies in \(F_2(t)\cap K^\delta(t)\). Otherwise the first point of \([p_0(t),x]\) in \(K^\delta(t)\) belongs to every \(B\). Indeed either \(F_1(t)\subseteq B\), or the dimension step puts \(B\) and the segment on the same line. In the latter case \(B\) contains \(p_0(t)\) and some point of the ball intersection on the side towards \(x\), so it contains the first entry point. Hence \(F_2\cap K^\delta\) is everywhere nonempty.

**Stability of \(F_2\).** Suppose \(x\in F_2(t)\) stays at distance at least \(\epsilon>0\) from \(F_2(u_i)\) for some \(u_i\to t\). There exist \(x_i\in F_1(u_i)\) tending to \(x\). Eventually \(\operatorname{dist}(x_i,F_2(u_i))>3\epsilon/4\). The point at distance \(\epsilon/2\) from \(x_i\) on \([x_i,p_0(u_i)]\) exists and lies in \(F_1(u_i)\) but outside \(F_2(u_i)\). Some \(B_i\in\mathcal H_1(u_i)\) misses it. By the dimension step, \(B_i\) lies on this line and contains \(p_0(u_i)\), so \(\operatorname{dist}(x_i,B_i)\ge\epsilon/2\). On the other hand \(x\in F_2(t)\) implies \(\operatorname{dist}(x,B_i)\to0\) by the uniform neighbourhood argument above with \(F_1\) in place of \(F_0\). This contradiction proves \(\mathcal RF_2=F_2\).

**The balls and continuous selection.** For a nonempty compact convex field \(F\) meeting \(K^\delta\) everywhere,
\[
             \mathcal R(F\cap K^\delta)=(\mathcal RF)\cap K^\delta .
\]
One inclusion follows by taking distances to \(F\). For the reverse, let \(x\) be in the right side at \(t\) and consider a sequence of nearby times. Choose points of \(F\) tending to \(x\) and simultaneous witnesses of \(F\cap K^\delta\) along the sequence. The witnesses have a subsequence converging to some \(y\in K^\delta(t)\) by the bound from one ball. If \(y=x\) they suffice. Otherwise for \(0<h<1\) and every label \(a\),
\[
 (R_a(t)+\delta)^2-\|(1-h)x+hy-z_a(t)\|^2
                         \ge h(1-h)\|x-y\|^2 .
\]
Expansion of the squared norm gives the inequality. The right side is strictly positive, independent of \(a\). Bounded radii give a positive distance margin by division by twice the maximum enlarged radius. A zero enlarged radius would preclude distinct \(x,y\). Joint continuity therefore puts the same mixtures of the approximants and witnesses inside all balls for large indices. They lie in \(F\) by convexity. Taking \(h\) arbitrarily small excludes every sequence violating the distance test. This proves the identity.

Thus whenever \(F_2\cap K^\delta\) is nonempty everywhere it is stable. To obtain a continuous selection of a stable field with nonempty closed convex values, first choose point values as local constant approximations with error less than one. Stability supplies the neighbourhoods. Use a finite cover and average with a continuous partition of unity. One may normalize distances to the complements of the covering sets, using weight one before normalization for a set equal to \(T\). If the current continuous approximation has error less than \(2^{-j}\), choose at each time a field point within \(2^{-j}\) of it. On a small neighbourhood that constant point has error less than \(2^{-j-1}\) and differs from the current approximation by less than \(2^{1-j}\). Average again. Convexity preserves both estimates, and the successive differences are summable. The uniform limit is continuous and belongs to the closed fibres.

Every continuous correction survives the linear refinements. Conversely, the first-round hypothesis above has produced a continuous selection of \(F_2\cap K^\delta\), hence of \(F_0\cap K^\delta\). Finally, \(u\mapsto\min_{x\in F_2(u)}g(u,x)\) is upper semicontinuous by approximating a minimizer at any fixed time using stability. Its positive part attains its maximum on \(T\), and this maximum is the least admissible enlargement by the same selection argument. This proves both assertions used in §1.4.

## Appendix B. Verification and source versions

### B.1. Exact arithmetic checks

The following checks used rational arithmetic, with squared distances for the Euclidean tests. They were made for this draft and supplement the proofs. For \(j=4,\ldots,12\) take \(\varepsilon=2^{-j}\). Use \(\ell=am/8\) for \(m=0,\ldots,8\) in the stability tests. Adjoin the separate sharpness value \(r\) only in the margin and dilation checks.

| Test | Grid or method | Cases |
|---|---|---:|
| Individual margins | All three types, also at \(\varepsilon=0\), using the projected norms squared | 300 |
| Three-row minimum ratio | Intersections of independent triples of boundary planes in \((x,y,h)\), followed by all feasibility tests | 90 |
| Dilation to the limiting factor | \(\nu=1+(\lambda_j^*-1)i/16,\ 0\le i\le16\), including the endpoints | 1,530 |
| Two-row subsystems for sharpness | All three pairs at \(\ell=r\), using explicit strict witnesses and vertex enumeration | 27 |
| Equation (L) | \(u=i/32,\ 0\le i\le32\), physical distance, forced peak and individual witnesses | 2,673 |
| Equation (M), common linear point possible | Both sum shifts on the grid below, checking the stated point and its distance | 12,952 |
| Equation (M), common linear point impossible | Complementary cases on the same grid | 10,457 |
| Tangency in §6 | Third-row points on the grid below, testing the four-coordinate equality case | 3,375 |

For the vertex enumeration impose \(0\le x\le B_j,\ 0\le y\le1,\ h\ge0\) and the indicated ratio inequalities of §5.2. Solve every nonsingular triple by determinants, retain feasible solutions and compare the smallest \(h\) with the displayed formula for the three-row problem. For each sharpness pair verify that the smallest \(h\) is strictly below one. For all 90 full tests the necessary inequality for the multiplier also failed at \(\lambda_j^*+2^{-24}\). The analytic inequality in §5.2 excludes every strictly larger multiplier.

For (M) take \((\delta B,\delta C)=(i,k)/512\) for integers \(-8\le i,k\le8\). Feasibility was split by \(\max(0,\ell+\delta C)\le(1-B')/\varepsilon\). With \(e=\max(|i|,|k|)/512\), 153 feasible cases had \(\varepsilon r>2e\), and 12,799 had \(\varepsilon r\le2e\). The squared distances were checked against \(2(r+e)^2\) and \(2(r+a-\ell+2e)^2\), respectively. This is a check of the point estimates. The strict open-neighbourhood quantifier in (M) is handled in the proof.

For §6 use \(x=1/2+l/512,\ y=a-k/512,\ B'=B_j+i/512,\ C'=1+h/512\) with \(l,i,h\in\{-2,-1,0,1,2\}\) and \(k\in\{0,1,2\}\). Membership in the ball was equivalent on this grid to all four indices being zero. The argument with the third coordinate proves the unrestricted conclusion.

### B.2. Scope and dependencies

The two-row distance reduction in §1 is the starting point. The new questions addressed here concern the joint realizability of all row offsets, the uniform vertex tests (G)–(H), and the three-direction test (J). The example in §5 fixes the ball centre across all four rates and varies the third allowance. The static obstruction in §6 concerns the failure of the reverse realization inequality without individual margins. No general criterion without those margins, uniform finite count of junctions, or two-sided Hölder estimate at positive reference enlargement is asserted.

The fixed-matrix and planar arguments have been included so the statements and proofs can be read independently.

* **[L]** [*Sampling the global enlargement for compact families of moving balls*](03-sampling-the-global-enlargement-for-compact-ball-families.md), §§1 and 2.2, especially (1)–(3) and the fixed-matrix transfer argument. The relevant passages are lines 13–48 and 107–130 of the 49,929-byte version with 478 LF. SHA-256 `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107`.
* **[C]** [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md), Theorem 1, §§2.1–2.3, §3 and §5, Corollary 2. The common margin, refinement identity, independent-support reduction, Hausdorff limits and stable formula are used in §1 and Appendix A. See lines 48–63, 79–84, 99–123, 137–143 and 212–234 of the 43,558-byte version with 391 LF. SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.
