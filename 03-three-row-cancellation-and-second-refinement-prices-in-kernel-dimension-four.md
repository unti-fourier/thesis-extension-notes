# Three-row cancellation and second-refinement prices in kernel dimension four

**Research note (WIP).** The mathematical proposal for (27)–(37) and its examples passed an independent written audit. The full English manuscript, including Appendices B and C, has also passed an independent written audit. This work has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

**Abstract.** We seek the smallest common increase of the radii of a compact family of moving balls that permits a continuous path through the budget sets of a linear programme. The equality matrix has a four-dimensional kernel. Two probability simplices give a counterexample to the limiting-pair test from kernel dimension three. Every pair of limiting budget rows at the same time admits a common strict point in the ball, with a uniform margin. The inner products of the unit normals are at least \(-1/2\). Nevertheless a positive combination of three rows can have a nonzero normal tending to zero and leave a nontrivial inequality after rescaling. Two such inequalities at one accumulation time give a strictly positive price.

Under a separate uniform margin for each row at junctions and a uniform separation of nonparallel budget normals from opposite directions, we prove that the second linear refinement determines the global price. The third refinement can still remove points and raise the local price. We also recover the global price from the first refinement by taking limits of positive combinations of at most three rows at a time. The rows include geometric constraints and, where necessary, supports of every proper Hausdorff limit of the initial budget sets. At a fixed time and enlargement, if the first refinement meets the enlarged balls but the augmented test \(T_{\le3}\) fails, at most two additional limiting inequalities certify that failure. Both bounds on the number of inequalities are sharp.

## 1. The selection problem

### 1.1. Data, prices and refinements

Let \(T\) be a nondegenerate compact real interval. The label space \(I\) is nonempty, compact and Hausdorff. All vector spaces in the linear programme are finite dimensional and real. Norms and orthogonal projections in the variable space are Euclidean. The matrices \(A,H\) are fixed, and \(H\) may have no rows. Let \(b,f,c,s\) be continuous on \(T\), with \(s\ge0\). Put
\[
 \begin{aligned}
 E&=\ker A,\qquad \dim E=4,\qquad L_t=\{X:AX=b(t)\},\\
 P_t&=\{X\in L_t:X\ge0\},\qquad Q_t=P_t\cap\{X:HX\le f(t)\},\\
 V(t)&=\min_{X\in P_t}c(t)^\top X,\\
 F_0(t)&=\{X\in Q_t:c(t)^\top X\le V(t)+s(t)\}.
 \end{aligned}
\]
The original optimum \(V\) is computed before imposing the rows of \(H\) or testing the balls. We assume \(P_t\) is nonempty with finite infimum at each time. Section 1.3 gives attainment. We assume a common bound on all \(Q_t\). The original polyhedra \(P_t\) may be unbounded.

Let \(z_a(t)\) and \(R_a(t)\ge0\) be jointly continuous in \((t,a)\in T\times I\). For \(\delta\ge0\) write
\[
 g(t,X)=\max_{a\in I}\bigl(\|X-z_a(t)\|-R_a(t)\bigr),\qquad
 K^\delta(t)=\{X:g(t,X)\le\delta\},\qquad K(t)=K^0(t).
\]
These are closed balls intersected at a common time, with the same amount \(\delta\) added to every radius. At each fixed time finitely many product neighbourhoods of joint continuity cover the label slice and give time continuity of the centres and radii in the supremum norm over the labels. Compactness of \(T\) makes this uniform in time. Thus \(g\) is continuous and is 1-Lipschitz in \(X\). The sets \(K^\delta(t)\) are convex and have closed graph.

Our two standing feasibility assumptions are
\[
 \forall t\in T\quad F_0(t)\cap K(t)\ne\varnothing,\qquad
 \exists P\in C(T,\mathbb R^N)\quad\forall t\in T\quad P(t)\in F_0(t).
\]
Here \(N\) is the number of variables. The first assumption uses a single point for all labels at a given time. The second supplies a continuous **linear selection** \(P\), which may miss the balls. We fix one such selection. The global price is
\[
 \Delta=\inf\{\delta\ge0:\ \exists X\in C(T,\mathbb R^N)\
                   \forall t\in T,\ X(t)\in F_0(t)\cap K^\delta(t)\}.
\]
It is finite by compactness and the selection \(P\). For nonempty compact \(D\) put
\[
 e(t,D)=\left[\min_{X\in D}g(t,X)\right]_+,\qquad [r]_+=\max(0,r).
\]
In particular \(e(t,D)\le\delta\) exactly when \(D\cap K^\delta(t)\ne\varnothing\).

For a field \(F\) define its refinement by
\[
  (\mathcal R F)(t)=\{X\in F(t):\operatorname{dist}(X,F(u))\to0
                                      \text{ as } u\to t,\ u\in T\}.
\]
Use distance \(+\infty\) to the empty set. All approaches are relative to \(T\), from both sides where possible. Write \(F_{i+1}=\mathcal R F_i\) and \(D_i^\delta=\mathcal R^i(F_0\cap K^\delta)\). The former fields have only the linear constraints. Every continuous selection survives each successive refinement by using its own nearby values. In particular \(P(t)\in F_i(t)\) for all \(t,i\). The fields decrease, with nonempty compact convex values for all \(F_i\). Each refinement is closed in its fibre by the common Lipschitz bound for distances to the nearby sets. Convexity follows by taking convex combinations of nearby approximants. At later stages the graph need not be closed.

### 1.2. Limits, common points and the depth bound

Let \(\mathcal H_i(t)\) consist of **all** Hausdorff limits of \(F_i(u_j)\) along \(u_j\to t\), including constant sequences. These are nonempty compact convex sets in \(L_t\). Every sequence of fibres has a subsequence converging in Hausdorff distance. Indeed, on a common compact ball, extract convergence of the distance functions on a countable dense subset and use their uniform Lipschitz bound. The convergence is uniform. Limits of nearest points identify the limiting function with distance to its nonempty zero set. Evaluating on the sets themselves then gives Hausdorff convergence. The refinement test is therefore equivalent to
\[
                  F_{i+1}(t)=\bigcap_{B\in\mathcal H_i(t)} B.
\]
Every \(B\) contains \(P(t)\). If \(F_i(u)\) meets \(K^\delta(u)\) for every \(u\), then every \(B\in\mathcal H_i(t)\) meets \(K^\delta(t)\). Take a convergent subsequence of witnessing points and use the closed graph. No sequential compactness of the label space is required.

We shall use the following elementary observation several times. Suppose \(U\) is convex, \(p\in U\) belongs to every member of a family of closed convex sets \(B\), and each \(B\) meets a closed convex set \(K_*\). Take \(x\in U\cap K_*\). Assume that for each \(B\) missing \(x\),
\(\dim\operatorname{aff}(B\cup\{x\})\le1\). Then the **first point** \(y\) of the segment \([p,x]\) in \(K_*\) belongs to every \(B\). If \(p\in K_*\) take \(y=p\). Otherwise a set containing \(x\) contains the segment. In a set missing \(x\), choose \(b\in B\cap K_*\). The points \(p,b,x\) are collinear. The last two lie on the same side of \(p\), since otherwise convexity would give \(p\in K_*\). Thus \(y\in[p,b]\subseteq B\). The point \(y\) is the same for all sets.

We recall two facts of [C] in the bounded setting, with proofs in Appendix A.

* If \(D_i^\delta\) is nonempty everywhere in all rounds preceding \(h\), then \(D_h^\delta(t)=F_h(t)\cap K^\delta(t)\). This includes the first empty round.
* In kernel dimension four, a continuous selection of \(F_0\cap K^\delta\) exists if \(F_3(t)\cap K^\delta(t)\) is nonempty for every \(t\). Necessity follows from survival of continuous selections.

For comparison, the second fact follows from [C, Theorem 1 and (11)–(12)] by applying that theorem to the radii \(R_a+\delta\). In case of failure the first empty round \(\ell\) has a witness \(J\) of ball labels with
\[
               1\le |J|\le r_\delta-\ell\le4-\ell ,
\]
where \(r_\delta\) is the largest initial affine dimension at first losses for this enlarged problem, with zero included. More precisely, the maximum is over the dimensions of \(D_0^\delta(t)\) for which \(D_1^\delta(t)\ne D_0^\delta(t)\), together with zero. An empty family cannot witness failure because \(P\) survives. Thus \(\ell\le3\). The depth bound requires neither of the additional hypotheses used in §3.

### 1.3. Linear transfer and the moving affine space

Write \(o(t)\) for the solution of \(AX=b(t)\) in \(E^\perp\). The inverse of \(A|_{E^\perp}\) on \(\operatorname{im} A\) is a fixed continuous linear map. Hence \(o\) is continuous and \(L_t=o(t)+E\). We translate a comparison point \(X\in L_t\) to
\[
                    X_u^0=X+o(u)-o(t)\in L_u .
\]
This translation tends to zero as a displacement. It leaves scalar products with all vectors in \(E\) unchanged.

For clarity we give the fixed-matrix estimates used in [C, L, M]. If \(M_0 y=r,\ M_0 y'=r'\) with \(y,y'\ge0\), write \(y'-y=Dv\) where the diagonal entries of \(D\) are signs, all off-diagonal entries vanish and \(v\ge0\). Minimize \(\|w\|_1\) subject to \(0\le w\le v,\ M_0Dw=r'-r\). The compact feasible set contains \(v\). On the positive support of a minimizer there is no nonzero nonnegative kernel vector of \(M_0D\), since a small multiple could be subtracted. For each nonempty support with this property the norm of \(M_0D\) applied to the nonnegative unit simplex on that support has a strictly positive minimum. There are finitely many supports and signs. Thus \(\|w\|_1\le C_{M_0}\|r'-r\|\), also for \(w=0\). The vector \(y+Dw\) is nonnegative, has the target right-hand side and is within the stated bound of \(y\). Using both directions, first for \(A\) and then for the nonnegative lift \((X,h)\mapsto(AX,HX+h)\), gives point transfer between the \(P_t\) and Hausdorff continuity of the \(Q_t\).

The common recession cone of the \(P_t\) is \(\{v\in E:v\ge0\}\). For a cost nonnegative on this cone, any feasible point can be reduced to one with linearly independent positive support columns of \(A\), without raising the cost. A dependence gives a kernel vector on the support, oriented to have nonpositive cost. If it is nonnegative its cost is zero, so reverse it. Move until a positive coordinate vanishes, and repeat. Each independent support gives at most one point by a fixed left inverse. The empty support gives the zero vector when feasible. This finite list proves attainment and permits uniformly bounded choices of optimizers for bounded feasible right-hand sides.

For a unit vector \(n'\in E\) nonnegative on the recession cone put
\[
                 \mu_{n'}(b)=\min_{AX=b,\ X\ge0}(n')^\top X.
\]
Transfer in each direction and the bounded optimizer choices give, on bounded feasible data,
\[
 |\mu_{n'}(b)-\mu_{n''}(b')|
              \le C_A\|b-b'\|+C_0\|n'-n''\|.
\]
The same argument for bounded costs gives continuity of \(V\), and hence closedness of the graph of \(F_0\).

### 1.4. Signed limiting budget rows and actual limits

When \(\pi_E c(v)\ne0\), put
\[
 n(v)=\frac{\pi_E c(v)}{\|\pi_E c(v)\|},\qquad
 \tau(v)=\frac{s(v)}{\|\pi_E c(v)\|}.
\]
The orthogonal component of the cost is constant on \(L_v\). In fact
\[
        V(v)=c(v)^\top o(v)+\|\pi_E c(v)\|\,\mu_{n(v)}(b(v)).
\]
The budget there is exactly
\[
       n(v)^\top X\le \mu_{n(v)}(b(v))+\tau(v).
\]
If the projection vanishes, the budget holds throughout \(Q_v\). All normalized directions and their limits are nonnegative on the recession cone by finiteness of the original values.

At time \(t\), let \(\mathcal N_t\) consist of all finite limits \((n_i,\tau_i)\) of these pairs along \(v\to t\) with nonzero projection. Include constant sequences and keep the signs. Write
\[
 h_i(t)=\mu_{n_i}(b(t))+\tau_i,\qquad
 H_i(t)=\{X\in L_t:n_i^\top X\le h_i(t)\},\qquad
 C_i(t)=Q_t\cap H_i(t).
\]
Here \(i\) indexes a limiting pair, independently of the round index on \(F_i\). We call \(C_i(t)\) the ordinary limiting cut. Each pair has at least one defining sequence along which the initial fibres converge in Hausdorff distance. **Retain all such limits for that pair.** They may differ.

Indeed, pass to subsequences in any convergent sequence of initial fibres. If the projection is identically zero along a subsequence, the limit is \(Q_t\). The condition \(\pi_E c(t)=0\) at the limit time alone gives no such conclusion. If \(\tau(v)\to+\infty\) along nonzero projections, the common bound on \(Q\) and the bounded minima give the same result. In the remaining case pass to a finite limiting pair. Every corresponding actual limit \(D\) satisfies
\[
                         P(t)\in D\subseteq C_i(t).
\]
This follows from transfer, continuity of \(\mu\) and the continuous selection. If \(Q_t\) has a point strict for this row, then \(D=C_i(t)\). Mix each point of the cut a little towards the strict point, transfer to the approaching \(Q_v\) and use strictness for every fixed positive mixing weight. Let the weight tend to zero. Consequently if \(D\subsetneq C_i(t)\), every point of \(C_i(t)\) lies on the boundary hyperplane of the row. Every actual limit also meets \(K(t)\) by simultaneous feasibility. In particular \(F_1(t)\subseteq Q_t\cap\bigcap_{i\in\mathcal N_t}H_i(t)\). Equality holds if each finite pair gives its whole cut along every defining sequence with a Hausdorff limit. An empty list of limiting rows leaves \(Q_t\) unchanged.

A **junction** is a time in
\[
        \mathcal J=\{t:\exists i,l\in\mathcal N_t,\ |n_i^\top n_l|<1\}.
\]
The separate margin condition of [M] is
\[
 \boxed{\begin{aligned}
 &\exists\kappa>0\ \ \forall t\in\mathcal J\ \ \forall i\in\mathcal N_t\
           \ \exists X_i\in Q_t,\\
 &\qquad g(t,X_i)\le-\kappa,\qquad n_i^\top X_i\le h_i(t)-\kappa .
 \end{aligned}}                                                     \tag{S}
\]
Each witness meets every ball. It can depend on the row. Away from junctions this condition imposes no strictness. At a junction every limiting cut is ordinary in the sense just proved.

### 1.5. The preceding test and the question in dimension four

The numbering continues [K3]. In kernel dimension three, under the corresponding assumptions including (S), [K3, (25)–(26)] uses the true first refinement together with limits from pairs of nearly opposite rows. For precision, in a sequence \(u_j\to t\) each pair comes from one \(\mathcal N_{u_j}\), with both offsets evaluated at the same \(b(u_j)\). Put
\[
 \alpha_j=-n_{1j}^\top n_{2j}\to1,\quad 0<\alpha_j<1,\quad
 \sigma_j=\sqrt{1-\alpha_j^2},\quad
 v_j=\frac{n_{2j}+\alpha_j n_{1j}}{\sigma_j},\quad
 Y_j=\frac{h_{2j}+\alpha_j h_{1j}}{\sigma_j}.
\]
For all limits \(v_j\to v,\ Y_j\to Y\in\mathbb R\), impose \(v^\top X\le Y\) on \(F_1(t)\). Both orders are allowed. Denote the resulting field by \(T_2\), with the empty list imposing no condition. The dimension-three result identifies \(\Delta\) with \(\sup_t e(t,T_2(t))\). Its own three-direction example distinguishes fibres at a single time while preserving that global equality. We show next that in dimension four the global equality can fail.

## 2. Three limiting rows can change the global price

### 2.1. Two simplices and one fixed ball

Let
\[
 \Sigma_3=\{x\in\mathbb R^3:x\ge0,\ \mathbf1^\top x=1\},\qquad
 \bar x=(1/3,1/3,1/3),
\]
and let \(e_i\) be the standard basis vectors. Use \(X=(p,x)\in\Sigma_3\times\Sigma_3\). There are no extra rows and
\[
 A=\begin{pmatrix}1&1&1&0&0&0\\0&0&0&1&1&1\end{pmatrix},
 \qquad b=(1,1)^\top,\qquad P_t=Q_t=Q=\Sigma_3\times\Sigma_3 .
\]
The two independent equalities leave four kernel dimensions. Use a single ball with centre \(z=(\bar x,\bar x)\) and radius \(1/2\).

Take \(T=[0,1]\), \(t_j=\varepsilon_j=2^{-j}\) for integers \(j\ge4\), and put \(i_j=1\) for odd \(j\), \(i_j=2\) for even \(j\). Fix \(0\le a\le1/3\). For integers \(m\ge1\), set
\[
 d_{jm}=t_j2^{-m-3},\qquad
 I_{jm}=(t_j+d_{jm},t_j+3d_{jm}/2).
\]
The closures are disjoint. For fixed \(j\), the right endpoint of \(I_{j,m+1}\) is at distance \(3d_{jm}/4\) from \(t_j\), less than \(d_{jm}\). Each cluster lies between \(t_j\) and \(35t_j/32\), so distinct clusters are separated. Put a piecewise affine tent \(\phi\) on each interval, zero at its endpoints and of height \(d_{jm}\) at its midpoint. Give the tent type \(1,2,3\) as \(m\) is \(1,2,0\) modulo three. On its interior use the following data.

| Type | Cost divided by \(\phi\) | Allowance divided by \(\phi\) |
|---|---|---|
| 1 | \(p_2+p_3\) | \(2/3\) |
| 2 | \(p_1+p_3\) | \(2/3\) |
| 3 | \(p_1+p_2+\varepsilon_j x_{i_j}\) | \(2/3+\varepsilon_j a\) |

Set both data to zero elsewhere. The coefficients after division are bounded, and the heights tend to zero at every cluster point, including zero. Thus \(c,s\) are continuous. The first two costs have minimum zero at \(p=e_1,e_2\), respectively. The third has minimum zero at \(p=e_3,\ x_{i_j}=0\). In particular \(V\equiv0\). In the same order the budget rows are
\[
 \boxed{\begin{aligned}
 p_1&\ge1/3,\\
 p_2&\ge1/3,\\
 p_3&\ge1/3+\varepsilon_j(x_{i_j}-a).
 \end{aligned}}                                                     \tag{27}
\]
Only the corresponding single row is imposed on each open tent. At \(t_j\) the instantaneous budget is void, but every type occurs arbitrarily close. The constant \(P_*=(\bar x,e_3)\) is a continuous linear selection.

### 2.2. Angles and strict points

Write \(q_i=e_i-\bar x\) and \(s_0=\sqrt{2/3}\). Then \(\|q_i\|^2=2/3\) and \(q_i^\top q_l=-1/3\) for \(i\ne l\). Write the rows with the sign \(\le\) and remove the tent amplitude. Before unit normalization the projected normals are
\[
  A_1=(-q_1,0),\qquad A_2=(-q_2,0),\qquad
  A_{3j}=(-q_3,\varepsilon_j q_{i_j}).
\]
Their offsets in the equality plane are \(0,0,\varepsilon_j(a-1/3)\), since \(q_i^\top p=p_i-1/3\), and likewise for \(x\). At zero the third direction and offset have the limits obtained by setting \(\varepsilon_j=0\). No other directions occur there. For the unit normals,
\[
 n_1^\top n_2=-1/2,\qquad
 n_l^\top n_{3j}=-\frac{1}{2\sqrt{1+\varepsilon_j^2}}\quad(l=1,2).
\]
Thus every dot product of two budget normals at the same time is at least \(-1/2\). Even after adjoining the projected nonnegativity rows this bound holds. Those normals are \((-q_l,0)/s_0\) and \((0,-q_l)/s_0\). In the second block the smallest product with the third budget normal is \(-\varepsilon_j/\sqrt{1+\varepsilon_j^2}\), which is greater than \(-1/2\).

For any two types, set the two corresponding coordinates of \(p\) to \(5/12\) and the remaining coordinate to \(1/6\). Take \(x=\bar x\). The squared distance to \(z\) is \(2(1/12)^2+(1/6)^2=1/24\). The smaller raw slack of the two chosen rows is at least
\[
                    1/12-(1/16)(1/3)=1/16 .
\]
The norms used in row normalization are \(s_0,s_0,s_0\sqrt{1+\varepsilon_j^2}\), all less than one. This proves (S) with \(\kappa=1/16\), even for each pair simultaneously. The same points cover single rows and give pointwise feasibility. All these assertions include the rows at zero.

### 2.3. Computing the first two refinements

**Proposition 1.** For these data the first refinement at each \(t_j\) consists of the points of \(Q\) satisfying all of (27), and
\[
 \boxed{\operatorname{proj}_x F_1(t_j)=\{x\in\Sigma_3:x_{i_j}\le a\}.}
                                                                        \tag{28}
\]
At zero we have
\[
                  \boxed{F_1(0)=\{\bar x\}\times\Sigma_3.}          \tag{29}
\]
The second and third refinements satisfy
\[
 \boxed{\begin{aligned}
 F_2(t)&=F_1(t) &&(t>0),\\
 F_2(0)&=\{\bar x\}\times\{x\in\Sigma_3:x_1,x_2\le a\},\\
 F_3&=F_2 .
 \end{aligned}}                                                     \tag{30}
\]
The global price is
\[
                \boxed{\Delta(a)=[\sqrt6(1/3-a)-1/2]_+.}           \tag{31}
\]

**Proof.** At \(t_j\), sequences inside each type see its fixed cut. A point satisfying all three cuts is in every nearby initial fibre. This proves the first assertion. Summing (27) gives \(1\ge1+\varepsilon_j(x_{i_j}-a)\). Conversely \(p=\bar x\) works for every \(x\) with \(x_{i_j}\le a\). At a tent endpoint only the adjacent cut survives, as in the open tent. Inside a gap the whole of \(Q\) remains.

At zero, approach inside the three types to obtain \(p_l\ge1/3\) for every \(l\), hence \(p=\bar x\). Given any \(x\in\Sigma_3\), keep it fixed. On a third tent use
\[
    h=\varepsilon_j[x_{i_j}-a]_+,\qquad p=(1/3-h,1/3,1/3+h).
\]
Here \(0\le h\le\varepsilon_j\le1/16\). Elsewhere use \(\bar x\). These are feasible approximations from \(F_0\) tending to \((\bar x,x)\). Refinement requires a distance limit, so the approximating choices need no continuity. This proves (29).

For each \(t>0\), every point of \(F_1(t)\) belongs to \(F_1(u)\) throughout some relative neighbourhood of \(t\). At a junction it satisfies all three rows, at a tent endpoint it satisfies the adjacent row, and in the remaining cases the field is locally constant. Hence no positive time loses a point at any later stage. The two parity subsequences in (28) force both caps in (30). Conversely each point on the stated right-hand side at zero is a constant linear selection on the entire interval. This also proves \(F_3=F_2\).

Let \(w_i\) denote the simplex point with coordinate \(i\) zero and the other two coordinates \(1/2\). In the \(j\)-th cluster, \((\bar x,w_{i_j})\) meets all three rows. Its squared distance to the centre is \(1/6<(7/16)^2\). At zero and in the gaps the centre itself is available. Therefore at every time there is a point of \(F_1(t)\) with \(g(t,X)\le-1/16\).

For the second refinement at zero put \(x^*=(a,a,1-2a)\). Any \(x\) obeying the two caps satisfies
\[
 \|x-\bar x\|^2-\|x^*-\bar x\|^2
   =\|x-x^*\|^2+2(1-3a)(2a-x_1-x_2)\ge0 .
\]
Thus the least distance is \(\sqrt6(1/3-a)\). Every continuous path must survive these caps. The constant path \((\bar x,x^*)\) proves attainment at the stated price, including \(a=0,1/3\). \(\square\)

The price is positive exactly for \(a<1/3-1/(2\sqrt6)\). In that range, for every \(0\le\delta<\Delta(a)\), the first empty round of the ball-constrained field is round two, at zero only. This follows from the interchange in §1.2, the first-round margin and (30).

### 2.4. The lost condition and the failure of the pair test

No pair in this construction can approach opposite directions. Thus the rule in §1.5 yields \(T_2=F_1\). At \(a=1/12\) it gives
\[
             \sup_t e(t,T_2(t))=0,\qquad
             \Delta=\sqrt{3/8}-1/2>0 .
\]
This disproves the global price formula obtained by directly extending [K3, (25)–(26)] to four kernel dimensions.

The missing condition can be read from \(A_1+A_2+A_{3j}=(0,\varepsilon_jq_{i_j})\). For unit normals use the positive coefficients
\[
 (\lambda_1,\lambda_2,\lambda_3)=
 \frac{(1,1,\sqrt{1+\varepsilon_j^2})}{D_j},\qquad
 D_j=2+\sqrt{1+\varepsilon_j^2}.
\]
Taking the same combination of the **unit-row offsets** gives the combined normal and offset
\[
  A_j^{\rm c}=\frac{\varepsilon_j}{s_0D_j}(0,q_{i_j}),\qquad
  H_j^{\rm c}=\frac{\varepsilon_j}{s_0D_j}(a-1/3),\qquad
  \|A_j^{\rm c}\|=\varepsilon_j/D_j .
\]
Dividing both sides by this norm gives \(x_{i_j}\le a\) on the equality plane. The two parities give the two different caps. For \(b_j=1/(2\sqrt{1+\varepsilon_j^2})\) the Gram matrix of the unit normals is
\[
 G_j=\begin{pmatrix}
 1&-1/2&-b_j\\ -1/2&1&-b_j\\ -b_j&-b_j&1
 \end{pmatrix},\qquad
 \det G_j=\frac34-3b_j^2=\frac{3\varepsilon_j^2}{4(1+\varepsilon_j^2)} .
\]
All principal determinants of order two are at least \(3/4\).

Even a strict point for all three rows exists at every positive junction when \(a=1/12\). Take
\[
 x_{i_j}=a/2,\qquad x_l=(1-a/2)/2\quad(l\ne i_j),\qquad
 p=\bar x+\varepsilon_ja(1/8,1/8,-1/4).
\]
The slacks are \(\varepsilon_j a/8,\varepsilon_j a/8,\varepsilon_j a/4\). The squared distance is \(49/384+3\varepsilon_j^2 a^2/32<1/4\). The sum of the three raw slacks at any feasible point is \(\varepsilon_j(a-x_{i_j})\le\varepsilon_j a\). Consequently no choice yields a uniform positive three-row margin. At zero the sum of those slacks vanishes.

## 3. The global price stops increasing after round two

### 3.1. Statement and method

In addition to the standing assumptions of §1 and (S), impose the following separation condition on the **budget** rows. There is a single \(\gamma>0\) such that
\[
 \boxed{\quad 1+n_i^\top n_l\ge\gamma
   \quad\text{for every }u\in T,\ i,l\in\mathcal N_u
                   \text{ with }|n_i^\top n_l|<1 .\quad}           \tag{32}
\]
The comparison is within one time. The same \(\gamma\) works at all times. Exact parallelism, including exact opposition, is allowed. The condition is vacuous if there are no nonparallel pairs. We can take \(\gamma\le1\) by reducing it. Geometric rows and support rows introduced later are outside this angle hypothesis.

**Theorem 2.** Under these assumptions, fix any \(\delta\ge0\). A continuous selection of \(F_0\cap K^\delta\) exists if and only if \(F_2(t)\cap K^\delta(t)\ne\varnothing\) for every \(t\). In particular,
\[
 \boxed{\displaystyle
        \Delta=\sup_{t\in T}\left[\min_{X\in F_2(t)} g(t,X)\right]_+.}
                                                                        \tag{33}
\]
There is a path at equality. This is an all-times test. Section 4 gives strict shrinkage and a price increase at an individual time in round three.

The proof has two dimension estimates. A limit \(B\in\mathcal H_i(t)\) is called effective here if \(F_i(t)\not\subseteq B\). This terminology always refers to the linear field. The first estimate gains one dimension over the general bound in Appendix A. The second passes the gain to the next round.

We record two finite-dimensional facts for the proof.

**Projected simplices.** Suppose \(v_0,\ldots,v_d\) are affinely independent in \(L_t\) and \(z\) lies in the relative interior of their simplex. Set \(\Pi=\operatorname{span}\{v_i-v_0:1\le i\le d\}\subseteq E\). If the vertices are replaced by \(v'_i\in L_u\) within \(\eta\) of \(v_i\), then for all sufficiently small \(\eta\), the projected simplex in \(\Pi\) contains \(\pi_\Pi z\) in its interior. Indeed, projection is an affine isometry up to translation on the original affine hull. The projected edge matrix in a fixed orthonormal basis is invertible and its inverse varies continuously. The positive barycentric coordinates of \(\pi_\Pi z\) therefore stay positive, uniformly for all these perturbations. The corresponding convex combination \(z'\) of the \(v'_i\) satisfies
\[
             \pi_\Pi z'=\pi_\Pi z,\qquad \|z'-z\|\le\eta.
\]
For the second assertion all original vertices have the same \(\Pi^\perp\) component as \(z\). The affine set of possible lifts,
\[
          \Lambda(u,z,\Pi)=\{Y\in L_u:\pi_\Pi Y=\pi_\Pi z\},
\]
has dimension \(4-d\), since \(L_u=o(u)+E\) and \(E\) contains \(\Pi\). If all approximating vertices are in a common affine \(d\)-plane, projection from that plane to \(\Pi\) is bijective. The lift in that plane is unique.

**Finite and infinite intersections.** We use Helly's theorem in dimensions at most two, including singleton and pair tests for families with fewer than three members. To recall the proof in dimension \(d\), a finite minimal empty family with at least \(d+2\) members would give a point in all but the indicated member for each index. An affine dependence among these points, with coefficients of both signs, gives intersecting convex hulls of two disjoint groups after normalization. For every constraint one group omits its index, so the common point would meet every constraint. For an infinite family inside a fixed compact set, the finite intersection property gives the same conclusion for closed sets. In our projection arguments we first restrict all constraints to the same closed ball on the affine space of lifts.

### 3.2. Effective limits of the first refinement

**Lemma 3.** Under the hypotheses of Theorem 2,
\[
 \boxed{B\in\mathcal H_1(t),\ F_1(t)\not\subseteq B
      \quad\Longrightarrow\quad
      \dim\operatorname{aff}(F_1(t)\cup B)\le2.}                    \tag{34}
\]

**Proof.** Take \(u_j\to t\) with \(F_1(u_j)\to B\) in Hausdorff distance. For each fixed \(X\in F_1(t)\cup B\),
\[
 \boxed{\displaystyle
        \sup_{D\in\mathcal H_0(u_j)}\operatorname{dist}(X,D)\to0 .} \tag{35}
\]
For \(X\in F_1(t)\), each positive error bound holds for distances to \(F_0(v)\) throughout a sufficiently small relative neighbourhood of \(t\). For all large \(j\), every sequence approaching \(u_j\) is eventually in that neighbourhood. Passing to limits gives the same bound uniformly in \(D\). For \(X\in B\), use \(F_1(u_j)\subseteq D\) for every such \(D\) and Hausdorff convergence. The argument for \(X\in F_1(t)\) works even without assuming convergence of \(F_1(u_j)\). The argument works one or more rounds higher with every index shifted equally. It also works for fixed convex combinations by convexity of the sets. For a finite list of vertices a single error tending to zero suffices.

Assume that the joint affine hull in (34) has dimension at least three. Choose \(X\in F_1(t)\setminus B\) and complete it to four affinely independent points of \(F_1(t)\cup B\). In the resulting tetrahedron take a relative interior point \(z\notin B\) near \(X\), possible because \(B\) is closed. Use its three-dimensional direction space \(\Pi\) as in §3.1. The goal is to find points of \(F_1(u_j)\) tending to \(z\). We consider two cases, passing to an infinite subsequence of either kind.

**Ordinary limits.** Suppose that at \(u_j\) every actual initial limit is \(Q_{u_j}\) or the whole ordinary cut for its defining pair. On \(L_{u_j}\) write \(F_1(u_j)\) as the intersection of \(Q_{u_j}\), counted as **one** convex constraint, and all the limiting budget half-spaces. Each row has a defining sequence and hence its full cut occurs among the limits in this case.

For each of the four vertices \(X'\) the distance to the intersection of \(Q_{u_j}\) with any one budget row tends to zero uniformly by (35). The distance to \(Q_{u_j}\) alone also tends to zero, since every initial limit lies there. To handle a pair of budget rows, first translate \(X'\) to \(X_j^0=X'+o(u_j)-o(t)\). Every individual positive violation there tends uniformly to zero by (35), the unit normalization and \(\|X_j^0-X'\|\to0\). For a chosen pair write \(e_j\) for the maximum of its two positive violations. For nonparallel normals add the vector
\[
                -\frac{e_j}{1+n_1^\top n_2}(n_1+n_2)\in E .
\]
It decreases each scalar product by \(e_j\) and has norm \(e_j\sqrt{2/(1+n_1^\top n_2)}\le e_j\sqrt{2/\gamma}\). Coincident normals require only the stricter row. Opposite normals define a nonempty strip, possibly a hyperplane, containing \(P(u_j)\). Clamping the normal coordinate to that strip costs at most \(e_j\). For this pair test there is no need for the corrected point also to satisfy \(Q_{u_j}\).

We have uniform approximations to the four vertices in each subsystem of one or two constraints. Intersections are convex. By the projected simplex argument, for all large \(j\) each subsystem meets the **same** line \(\Lambda(u_j,z,\Pi)\) within a distance \(\eta_j\to0\) of \(z\). One can take \(\eta_j\) to be the maximum over the four vertices of the supremum of the subsystem distances, plus \(1/j\). On the line intersect each constraint with the closed ball of radius \(\eta_j\) about \(z\). The resulting compact intervals have pairwise intersections. They have a common point by §3.1. Thus \(F_1(u_j)\) comes within \(\eta_j\) of \(z\), contradicting \(z\notin B\).

**A proper initial limit.** Suppose at least one actual initial limit at each \(u_j\) is a proper subset of its ordinary cut. There can be no strict point for that row in \(Q_{u_j}\), by §1.4. Condition (S) excludes a junction at \(u_j\). All limiting budget normals there are therefore parallel up to sign. Every proper limit lies in its boundary plane, which contains \(P(u_j)\). All these planes coincide within \(L_{u_j}\). Call the common affine three-plane \(W_j\). Each ordinary cut contains \(Q_{u_j}\cap W_j\), since its normal is parallel and it contains \(P(u_j)\).

By (35) each proper limit approximates the four vertices with a common vanishing error. For all large \(j\) even one of those tetrahedra shows that projection of \(W_j\) onto \(\Pi\) has rank three. Hence the lift of \(\pi_\Pi z\) in \(W_j\) is unique. Each proper limit contains this lift by its own approximating tetrahedron. It is within the common error of \(z\). Being in at least one proper limit it belongs to \(Q_{u_j}\), so it is in all remaining initial limits as well. Again it belongs to \(F_1(u_j)\), a contradiction. This proves (34). \(\square\)

### 3.3. Effective limits of the second refinement

**Lemma 4.** Under the hypotheses of Theorem 2,
\[
 \boxed{B'\in\mathcal H_2(t),\ F_2(t)\not\subseteq B'
        \quad\Longrightarrow\quad
        \dim\operatorname{aff}(F_2(t)\cup B')\le1.}                 \tag{36}
\]

**Proof.** Write \(F_2(v_j)\to B'\) with \(v_j\to t\), and choose \(X\in F_2(t)\setminus B'\). Its distance to \(U_j=F_1(v_j)\) tends to zero. Its distance to \(F_2(v_j)\) tends to the positive number \(\operatorname{dist}(X,B')\). Hence for all large \(j\), \(F_2(v_j)\subsetneq U_j\). There is an effective \(B_j\in\mathcal H_1(v_j)\). By (34), \(\dim\operatorname{aff}U_j\le2\), and for **every** such effective limit the joint dimension with \(U_j\) is at most two.

If the joint dimension in (36) were at least two, complete \(X\) to a noncollinear triple from \(F_2(t)\cup B'\). Choose a relative interior point \(z\) of its triangle outside \(B'\) and let \(\Pi\) be its direction plane. The shifted version of (35) supplies uniform vertex approximations in all members of \(\mathcal H_1(v_j)\), including \(U_j\) by the constant sequence. Therefore \(W_j=\operatorname{aff}U_j\) has dimension two eventually. Every effective member lies in that same \(W_j\) by (34). The approximation in \(U_j\) gives a unique lift of \(\pi_\Pi z\) in \(W_j\), lying in \(U_j\) and tending to \(z\). The triangles approximating the vertices in each effective member put this very lift in all of them. The remaining members contain \(U_j\). Thus the lift belongs to \(F_2(v_j)\), contradicting \(z\notin B'\). \(\square\)

### 3.4. Passing from fibres to one path

**Proof of Theorem 2.** Suppose \(F_2(u)\cap K^\delta(u)\ne\varnothing\) for every \(u\). Fix \(t\), and take \(X\in F_2(t)\cap K^\delta(t)\). Every member of \(\mathcal H_2(t)\) contains \(P(t)\) and meets \(K^\delta(t)\), the latter by the hypothesis at the approaching times. For each member missing \(X\), (36) applies. The first point of \([P(t),X]\) entering \(K^\delta(t)\) thus lies in every member of \(\mathcal H_2(t)\), by §1.2. It belongs to \(F_3(t)\cap K^\delta(t)\). This works at every time. The depth bound of §1.2 gives a continuous selection. Conversely every such selection survives the second linear refinement and meets the balls there.

The proposed supremum is finite because \(P\) is continuous. Taking \(\delta\) equal to that supremum meets every second-refinement test by compactness of the individual fibres. The equivalence gives a path at this very enlargement. This proves (33), without requiring a time of attainment for the supremum on its right. \(\square\)

## 4. The third refinement can increase a local price

**Proposition 5.** There are data with a single ball satisfying the hypotheses of Theorem 2 for which \(F_2(0)\) is a segment meeting the ball and \(F_3(0)\) is a singleton missing it. The local price increases from zero to \(1/\sqrt2-1/2\). The global price already has this value in round two.

**Construction.** Use the two simplices and the numbers \(t_j,\varepsilon_j,d_{jm}\) from §2. Replace the tents of §2 by the following nested family. Set
\[
 u_{jm}=t_j+d_{jm},\qquad r_{jml}=d_{jm}2^{-l-3},\qquad l\ge1 .
\]
Inside the former interval \(I_{jm}\), use a tent of height \(r_{jml}\) on
\[
                 (u_{jm}+r_{jml},\,u_{jm}+3r_{jml}/2).
\]
The tent again vanishes at its endpoints and is affine on each half. Its type cycles with \(l\) as in §2.1. The new closed intervals are disjoint and stay strictly inside the former intervals, since \(3r_{jm1}/2=3d_{jm}/32<d_{jm}/2\). The heights vanish at all three levels of accumulation. Use the centre and radius
\[
          z=(\bar x,x^c),\qquad x^c=(1/2,1/2,0),\qquad R=1/2 .
\]
The first and second costs and allowances per unit amplitude are unchanged. Put
\[
 L_{jm}(x)=
 \begin{cases}
 x_1 & m\ \text{odd},\\
 1-x_1+\varepsilon_j x_2=x_3+(1+\varepsilon_j)x_2 & m\ \text{even}.
 \end{cases}
\]
For the third type use \(p_1+p_2+d_{jm}L_{jm}(x)\) and \(2/3+d_{jm}/2\) per unit amplitude. The second expression for the even case gives a linear cost in the physical coordinates. Set \(c=s=0\) off the open tents. All data are continuous. The third cost has minimum zero at \(p=e_3\) with \(x_1=0\) in the odd case and \(x=e_1\) in the even case. The first two minima are unchanged. Thus the new third row is
\[
                   p_3\ge1/3+d_{jm}(L_{jm}(x)-1/2).
\]
A common continuous linear selection is the constant point
\[
                    P_*=(\bar x,x^b),\qquad x^b=(1/2,0,1/2).
\]

**Checking the assumptions.** The third projected normal before unit normalization is \((-q_3,d_{jm}b_{jm})\), where \(b_{jm}=q_1\) for odd \(m\) and \(b_{jm}=-q_1+\varepsilon_jq_2\) for even \(m\). Its squared norm is \(s_0^2+d_{jm}^2\|b_{jm}\|^2\), with
\[
 \|b_{jm}\|^2=s_0^2\quad\text{or}\quad
                s_0^2(1+\varepsilon_j+\varepsilon_j^2).
\]
Since \(d_{jm}\le1/256\) and \(\varepsilon_j\le1/16\), the norm is less than one. Its dot product after normalization with either of the first two unit normals is at least \(-1/2\). At \(t_j\) and zero the perturbing component has vanished. Thus (32) holds with \(\gamma=1/2\).

For any two types use the \(p\) of §2.2 **with \(x=x^c=(1/2,1/2,0)\)**. The squared distance is \(1/24\). We have \(L_{jm}(x^c)-1/2=0\) or \(\varepsilon_j/2\). Every chosen raw slack is at least \(1/12-d_{jm}\varepsilon_j/2>1/16\). The unit-row and ball margins in (S) are therefore at least \(1/16\), also at the limiting junctions. As before, single rows are covered and pointwise ball feasibility holds.

**Refinements.** Each \(u_{jm}\) sees the three fixed rows for that cluster. Their sum forces \(L_{jm}(x)\le1/2\), and \(p=\bar x\) realizes every such \(x\). The projected first-refinement conditions there are therefore
\[
             x_1\le1/2\quad(m\ \text{odd}),\qquad
             x_1\ge1/2+\varepsilon_j x_2\quad(m\ \text{even}).
\]
At \(t_j\) and at zero the three limiting rows simply give \(p_l\ge1/3\) for \(l=1,2,3\). These are all the rows at either level, since \(d_{jm}\) tends to zero at each. Each has a strict point, so §1.4 gives
\[
               F_1(t_j)=F_1(0)=\{\bar x\}\times\Sigma_3 .
\]
For a direct approximation one may keep \(x\) fixed and, on third tents only, move \(d_{jm}[L_{jm}(x)-1/2]_+\) from \(p_1\) to \(p_3\) starting at \(\bar x\). This vanishes in either limit. Away from \(0,t_j\), the same local constant-point argument as in §2.3 shows that the first refinement persists, including at each \(u_{jm}\).

At fixed \(j\), any point of \(F_2(t_j)\) must be approximable from \(F_1(u_{jm})\). Letting \(m\) tend to infinity through both parities forces \(x_1=1/2\) and \(x_2=0\) in \(F_2(t_j)\). The constant selection attains that point. Thus
\[
                         F_2(t_j)=\{P_*\}.
\]
At zero, take \(j\to\infty\) with one odd and one even value of \(m\) in turn. The conditions at \(u_{jm}\) require \(x_1=1/2\). To prove sufficiency write \(x=(1/2,y,1/2-y)\), \(0\le y\le1/2\). In odd clusters keep \(x\). In even clusters replace it by
\[
 x'_j=\left(1/2+\frac{\varepsilon_j y}{1+\varepsilon_j},
                 \frac{y}{1+\varepsilon_j},\,1/2-y\right).
\]
The new first coordinate equals \(1/2+\varepsilon_j(x'_j)_2\). Mass and nonnegativity are preserved, and
\[
          \|x'_j-x\|^2=2\left(\frac{\varepsilon_j y}{1+\varepsilon_j}\right)^2
                    \le\varepsilon_j^2/2 .
\]
With \(p=\bar x\), the choices meet all three rows throughout their respective clusters, including their inner accumulation times and tent endpoints. Use the unmodified point at the outer junctions and in the remaining gaps. These choices approximate the prescribed point from \(F_1\) along **every** approach to zero. Consequently
\[
 \begin{aligned}
 F_2(0)&=\{\bar x\}\times\{(1/2,y,1/2-y):0\le y\le1/2\},\\
 F_3(0)&=\{P_*\}.
 \end{aligned}
\]
The second equality follows by approaching along \(t_j\) and using the constant selection for the reverse inclusion. The segment contains \(z\), whereas \(\|P_*-z\|=1/\sqrt2\). The singleton already appears at each \(t_j\) in round two and \(P_*\) is an everywhere feasible linear path. This proves the claimed local and global prices. In particular (33) implies neither \(F_2=F_3\) nor pointwise equality of their ball tests. \(\square\)

## 5. A price formula from combinations of at most three rows

### 5.1. Rows on a moving equality plane

Retain all the hypotheses of Theorem 2. We describe an intersection of half-spaces giving \(F_1(u)\) on \(L_u\). Normalize an ambient inequality \(d^\top X\le b_*\) on this plane by
\[
             a=\frac{\pi_E d}{\|\pi_E d\|},\qquad
             h=\frac{b_*-d^\top o(u)}{\|\pi_E d\|}.
\]
Then \(a^\top X\le h\) is the equivalent row on \(L_u\), because \(a\in E\) and \(a^\top o(u)=0\). The offset uses the moving origin, even for a fixed ambient normal. When \(\pi_E d=0\) the inequality is constant on \(L_u\). Every row used here holds at \(P(u)\), so a zero-projection row can be discarded. For an instantaneous cost \(d=c(u)\) of nonzero projection and \(b_*=V(u)+s(u)\), the identity for \(V\) in §1.4 makes this offset exactly \(\mu_{n(u)}(b(u))+\tau(u)\).

Let \(\mathcal L(u)\) consist of the following rows \((a,h)\), with \(a\in E\) and \(\|a\|=1\).

1. Include every nontrivial projected nonnegativity row and each nontrivial row of \(H X\le f(u)\), normalized as above.
2. Include every limiting budget row \((n_i,h_i(u))\) of §1.4 with \(i\in\mathcal N_u\).
3. For **each** finite limiting normalized pair \(i\), take **every** \(D\in\mathcal H_0(u)\) obtained along a defining sequence for \(i\) with \(D\subsetneq C_i(u)\). For each such \(D\) and **every** unit \(a\in E\), include the supporting row \(a^\top X\le h\) with \(h=\max_{Y\in D} a^\top Y\). Different defining sequences for the same pair can produce different limits. Compute the offsets separately for each actual set.

The intersection on \(L_u\) of this list is \(F_1(u)\). All rows hold on \(F_1(u)\) by §1.4. Conversely they give membership in \(Q_u\), in each full ordinary cut, and in every proper actual limit by convex separation in \(L_u\). Indeed, for a point outside a compact convex \(D\subset L_u\), the unit vector from its nearest point in \(D\) to it gives a separating support in \(E\). The limits from zero projections and infinite allowances are already covered by \(Q_u\). This proves the representation. If every limiting row has a strict point in its geometric fibre, including at nonjunction times, item 3 is empty.

### 5.2. The additional inequalities

Fix \(t\). Along any sequence \(u_j\to t\), choose for each \(j\) a list
\[
     (a_{jl},h_{jl})\in\mathcal L(u_j),\quad 1\le l\le m_j,\qquad
     1\le m_j\le3,\qquad
     \lambda_{jl}>0,\quad\sum_{l=1}^{m_j}\lambda_{jl}=1 .
\]
All rows in that list belong to **one time** \(u_j\) in **one fixed problem**, with the same equality fibre. Their defining sequences at \(u_j\) can differ. Set
\[
       A_j=\sum_{l=1}^{m_j}\lambda_{jl}a_{jl},\qquad
       H_j=\sum_{l=1}^{m_j}\lambda_{jl}h_{jl}.
\]
Here \(A_j\) is the combined normal and \(H_j\) is the combined scalar offset. These indices refer to the sequence of times. Include \(a^\top X\le h\) whenever
\[
  0<\|A_j\|\to0,\qquad
  A_j/\|A_j\|\to a,\qquad H_j/\|A_j\|\to h\in\mathbb R .
\]
Allow all choices, orders and subsequences, including constant time sequences. A zero combined normal at a given index cannot be used for division. It gives a valid scalar inequality since the system contains \(P(u_j)\).

Let \(\mathcal A_{\le3}(t)\) be this family of additional half-spaces and set
\[
               T_{\le3}(t)=F_1(t)\cap\bigcap_{D\in\mathcal A_{\le3}(t)} D .
\]
An empty family imposes no extra restriction. The number three counts the original rows per combination. The entire list of additional inequalities may be infinite.

**Theorem 6.** For each \(\delta\ge0\), a continuous selection of \(F_0\cap K^\delta\) exists if and only if \(T_{\le3}(t)\cap K^\delta(t)\ne\varnothing\) for every \(t\). Thus
\[
  \boxed{\displaystyle
     \Delta=\sup_{t\in T}\left[\min_{X\in T_{\le3}(t)}g(t,X)\right]_+.}
                                                                        \tag{37}
\]
No assertion of equality between the individual sets \(T_{\le3}(t)\) and \(F_2(t)\) is needed.

### 5.3. Uniform approximation for small subsystems

**Proof of Theorem 6.** First,
\[
                  F_2(t)\subseteq T_{\le3}(t)\subseteq F_1(t).
\]
Indeed for \(X\in F_2(t)\) choose \(X_j\in F_1(u_j)\) tending to \(X\). These points satisfy every selected row and hence their combined inequality. Divide by the same positive norm on both sides and take the limit. In particular all additional half-spaces contain \(P(t)\). The sets \(T_{\le3}(t)\) are nonempty, compact and convex.

Fix \(X\in T_{\le3}(t)\) and \(u_j\to t\). We claim that
\[
 \sup_{\substack{J\subseteq\mathcal L(u_j)\\ |J|\le3}}
 \operatorname{dist}\left(X,\
 L_{u_j}\cap\bigcap_{(a,h)\in J}\{Y:a^\top Y\le h\}\right)
 \longrightarrow0 .
\]
The empty subsystem means \(L_{u_j}\). Write \(X_j^0=X+o(u_j)-o(t)\). For each individual row, its positive violation at \(X_j^0\) is bounded by the distance to a set in \(\mathcal H_0(u_j)\), up to the translation error. For a geometric row any initial limit suffices. For a budget row choose an actual limit corresponding to that row, and for a support row use its own \(D\). These estimates are uniform by the neighbourhood argument of (35) for \(X\in F_1(t)\), which does not require convergence of \(F_1(u_j)\). Thus the supremum of individual positive violations, with zero included, tends to zero.

If the claim fails, pass to a subsequence and select nonempty subsystems with projection points \(q_j\) of \(X_j^0\) onto their intersections in \(L_{u_j}\) satisfying
\(\|X_j^0-q_j\|\ge\eta>0\). The intersections are closed convex and contain \(P(u_j)\). In particular
\[
                \|X_j^0-q_j\|\le\|X_j^0-P(u_j)\|,
\]
so \(q_j\) is bounded.

In \(E\) the vector \(X_j^0-q_j\) lies in the nonnegative cone of the active normals. To see this, the cone of finitely many normals is closed. A representation with dependent positive support can be shortened by subtracting a multiple of a dependence, oriented to have a positive coefficient, until one coefficient vanishes. Thus the cone is a finite union of closed cones on linearly independent subsets. If the vector were outside the cone, subtract its projection on the cone. The residual lies in \(E\), is orthogonal to that projection and has nonpositive scalar products with the cone, by varying the projection along its ray and towards arbitrary cone points. It has positive scalar product with the original vector. A sufficiently small positive step from \(q_j\) along this residual would preserve all active and inactive inequalities and decrease the squared distance to \(X_j^0\). This contradicts projection.

Drop zero coefficients and divide by their positive sum. The resulting \(A_j\) is a positive multiple of \(X_j^0-q_j\). Activity gives
\[
 \begin{aligned}
 H_j&=A_j^\top q_j,\\
 0<\|A_j\|\,\|X_j^0-q_j\|
      &= A_j^\top X_j^0-H_j
       \le \max_{l}[a_{jl}^\top X_j^0-h_{jl}]_+\longrightarrow0 .
 \end{aligned}
\]
Hence \(0<\|A_j\|\to0\). The unit directions have a convergent subsequence and the quotients \(H_j/\|A_j\|\) are bounded by \(\|q_j\|\). Extract a joint limit \((a,h)\). Dividing the last display by \(\|A_j\|\) gives \(a^\top X-h\ge\eta\), contradicting membership in \(T_{\le3}(t)\). This proves the claim, with uniformity over the subsystems.

### 5.4. A two-dimensional space of lifts

Take \(B\in\mathcal H_1(t)\) with \(F_1(u_j)\to B\). Suppose \(X\notin B\). We show
\[
                      \dim\operatorname{aff}(B\cup\{X\})\le1 .
\]
Otherwise there are \(b_1,b_2\in B\) such that \(X,b_1,b_2\) are noncollinear. Choose a relative interior point \(z\) of the triangle close enough to \(X\) to lie outside \(B\). Let \(\Pi\) be the direction plane of this triangle. For every subsystem of up to three rows at \(u_j\), §5.3 approximates \(X\) in its intersection. For \(b_1,b_2\) take approximants in \(F_1(u_j)\), which satisfy every row. The three errors go to zero uniformly over all subsystems.

Section 3.1 now puts a point of every such subsystem within a common distance \(\eta_j\to0\) of \(z\), in the same affine plane \(\Lambda(u_j,z,\Pi)\) of dimension \(4-2=2\). Intersect each row with this plane and with the closed ball \(\overline B(z,\eta_j)\). Every subsystem of at most three truncated sets has a common point. Planar Helly and compactness give a point satisfying **all** rows in the truncated plane. For an empty row list the lift furnished by the empty subsystem works. By §5.1 that point belongs to \(F_1(u_j)\), contradicting \(z\notin B\). This proves the dimension claim.

Assume now that \(T_{\le3}(u)\) meets \(K^\delta(u)\) for every \(u\). Then so does \(F_1(u)\), hence every \(B\in\mathcal H_1(t)\) meets \(K^\delta(t)\). Choose \(X\in T_{\le3}(t)\cap K^\delta(t)\). The dimension claim and §1.2 give a single first entry point on \([P(t),X]\) that belongs to every \(B\). Thus \(F_2(t)\cap K^\delta(t)\) is nonempty for every \(t\). Apply Theorem 2. The reverse implication follows from survival and \(F_2\subseteq T_{\le3}\). As in (33) the supremum gives an attained enlargement. This proves (37). \(\square\)

### 5.5. Two different sharp counts

**Corollary 7.** Fix \(t\) and \(\delta\ge0\). Suppose
\[
 F_1(t)\cap K^\delta(t)\ne\varnothing,\qquad
 T_{\le3}(t)\cap K^\delta(t)=\varnothing.
\]
At most two members of \(\mathcal A_{\le3}(t)\), together with \(F_1(t)\cap K^\delta(t)\), certify this emptiness. Two may be necessary. Producing an additional condition can itself require three rows at each approaching time.

**Proof.** The inclusions in §5.3 force \(F_2(t)\subsetneq F_1(t)\). Some \(B\in\mathcal H_1(t)\) is effective, so (34) gives \(\dim\operatorname{aff} F_1(t)\le2\). Work in that affine hull. Treat the nonempty compact convex set \(F_1(t)\cap K^\delta(t)\) as one constraint. Compactness first gives a finite empty subsystem. Helly gives at most three constraints. All additional half-spaces contain \(P(t)\) in this affine hull, so the compact constraint must be among those selected. This leaves at most two additional half-spaces.

For sharpness, take §2 at \(a=1/12,\ t=0,\ \delta=0\). Section 2.4 constructs the two caps \(x_1\le a,\ x_2\le a\) by normalized three-row combinations. Together they exclude the ball by (31). To rule out a certificate using **any one** additional inequality, take an arbitrary sequence defining it. Pass to a subsequence of times in clusters of one parity, or to times in the remaining gaps or at zero. In the former case the same point \((\bar x,w_i)\), with \(i\) fixed by that parity, lies in \(F_1\) at every time of the subsequence. In the latter case either point works. The chosen point therefore satisfies the combined row, the divided row and its limit. It also lies in \(F_1(0)\cap K(0)\). This argument covers defining sequences that never use an exact junction. It rules out every one-row certificate.

Finally there are no proper initial limits in §2, and the dot product bound \(-1/2\) holds even with the geometric normals included. For two unit normals with this bound any convex combination has squared norm at least \(1-3\lambda(1-\lambda)\ge1/4\), \(0\le\lambda\le1\). A single normal has norm one. Neither choice can generate a vanishing normal. Thus permitting only two rows per combination would miss the global obstruction. \(\square\)

The certificate is for a specified time and enlargement after the first test has passed there. The proof makes no uniform choice of the two conditions across different tests. The count concerns additional inequalities. It is distinct from the number of moving ball labels in [C].

## 6. Two ways to lose a necessary row

### 6.1. A nonnegativity row can complete the triple

Keep \(Q=\Sigma_3\times\Sigma_3\), the intervals of §2.1 and the parity convention on \(j\). Alternate just two tent types according to the parity of \(m\). Use the costs \(p_2+p_3\) and \(p_1+p_3+\varepsilon_j x_{i_j}\) per unit amplitude, and allowance \(1/2\) per unit for both. Put both data equal to zero off the tents. The minima are zero by choosing \(p=e_1\) or \(p=e_2,\ x_{i_j}=0\), respectively. The rows read
\[
                  p_1\ge1/2,\qquad p_2\ge1/2+\varepsilon_j x_{i_j}.
\]
Write \(p^c=(1/2,1/2,0)\). The ball has centre \((p^c,\bar x)\) and radius \(1/2\). A constant linear selection is \((p^c,e_3)\). Use \(x=\bar x\) with \(p=(5/8,3/8,0)\) for the first row and its exchange for the second. Both have squared distance \(1/32\), and their raw slacks are at least \(1/8-1/48>1/16\). The projected norms are below one. Thus the pointwise assumption and (S) hold with \(\kappa=1/16\). The two unit normals have inner product \(-1/(2\sqrt{1+\varepsilon_j^2})\), including the limiting value at zero. Condition (32) holds.

At \(t_j\) the two rows and \(p_3\ge0\) force \(p=p^c,\ x_{i_j}=0\), and these conditions suffice. At zero the ordinary limits impose \(p=p^c\) with all \(x\in\Sigma_3\) allowed. Each single row has a strict point as just seen, so these calculations give the actual first refinements. In every cluster \((p^c,w_{i_j})\) gives squared distance \(1/6\). In the gaps and at zero the centre works. Thus the first global price is zero. The two parity limits force \(F_2(0)=\{(p^c,e_3)\}\). The constant selection gives
\[
                           \Delta=\sqrt{2/3}-1/2 .
\]
In the equality plane the three rows, before unit normalization, have normals and offsets
\[
 ((-q_1,0),-1/6),\qquad
 ((-q_2,\varepsilon_j q_{i_j}),-1/6-\varepsilon_j/3),\qquad
 ((-q_3,0),1/3).
\]
Their sum gives \(\varepsilon_j q_{i_j}^\top x\le-\varepsilon_j/3\), or \(x_{i_j}\le0\). To form the same combination of **unit** rows, use weights proportional to their respective pre-normalization norms, also on the offsets. Their sum of norms stays bounded above and away from zero, so the combined normal tends to zero and its divided inequality gives the stated cap. With the two budget types alone even repeated rows cannot cancel, by the two-normal bound in §5.5. This example still uses the true \(F_1\) in the initial test. Omitting the nonnegativity rows only from the combinations already loses the required price.

### 6.2. Several actual limits can belong to one normalized pair

Use seven physical coordinates
\[
           X=(x,1+v,1-v,w,1-w),\qquad
           x\in\Sigma_3,\quad -1\le v\le1,\quad 0\le w\le1 .
\]
The first three entries sum to one and the last two pairs sum to two and one, respectively. There are no additional rows and the kernel dimension is four. Use a single fixed ball of radius \(1/2\) centred at \(x=\bar x,\ v=w=0\). Squared distances to the centre are
\[
                      \|x-\bar x\|^2+2v^2+2w^2 .
\]
Keep \(t_j,\varepsilon_j,i_j\) from §2. On each of the two open halves of \([3t_j/4,5t_j/4]\) put a triangular tent \(\phi\) of height \(\varepsilon_j/8\), zero at its endpoints. These closed intervals for different \(j\) are disjoint. On the left and right halves, respectively, the costs are
\[
         w+\phi(1+v),\qquad w+\phi(1-v+\varepsilon_j x_{i_j}).
\]
Use allowance \(\phi\). Elsewhere use cost \(w\) and allowance zero. These are continuous linear cost data in the physical coordinates. The optimum is always zero. With \(w=0\) one can take \(v=-1\) on the left, or \(v=1,\ x_{i_j}=0\) on the right. A constant linear selection has \(x=e_3,\ v=w=0\).

The projected cost always has a component of norm \(1/\sqrt2\) on the last pair. Thus there is exactly one normalized pair at each time, the actual pair there. Conditions (S) and (32) hold vacuously. At \(t_j\) the ordinary cut is \(w=0\). In particular, even a nonzero cost projection throughout the time interval allows the ordinary and actual limits to differ. The linear inequalities on the two open halves are, respectively,
\[
              0\le w\le-\phi v,\qquad
              0\le w\le\phi(v-\varepsilon_jx_{i_j}).
\]
Consequently the two actual one-sided limits, relative to the geometric fibre, are
\[
       D_j^-=\{w=0,\ v\le0\},\qquad
       D_j^+=\{w=0,\ v\ge\varepsilon_jx_{i_j}\}.
\]
Each upper bound on \(w\) tends uniformly to zero in absolute value. The indicated sign restrictions hold on the whole approaching side, and every point of the indicated limit with \(w=0\) is feasible all along that side. These observations give both Hausdorff inclusions. Both limits are strictly smaller than the ordinary cut. The constant sequence gives the cut itself. All three correspond to the same pair, the normalized projection of the cost \(w\) and zero allowance.

At \(t_j\) it follows that \(F_1(t_j)\) is given by \(w=v=0,\ x_{i_j}=0\). At zero the left and right halves force \(w=v=0\) in the limit. Conversely, for arbitrary \(x\in\Sigma_3\) keep \(w=0\) and take \(v=\varepsilon_jx_{i_j}\) on the right halves and \(v=0\) elsewhere. These approximants give
\[
 \begin{aligned}
 F_1(0)&=\{X:w=v=0,\ x\in\Sigma_3\},\\
 F_2(0)&=\{X:w=v=0,\ x=e_3\}.
 \end{aligned}
\]
Indeed, both parity subsequences of the \(t_j\) are required for the second line, and the constant selection supplies the converse. At every positive time in the \(j\)-th interval, including its endpoints, \(x=w_{i_j},\ v=w=0\) gives a constant selection on a neighbourhood. Here \(w_i\) is the simplex point from §2.3. The squared distance is \(1/6\). In the open gaps the centre works locally. These points give simultaneous feasibility at all positive times and zero local price there at every round. At zero the centre belongs to \(F_1(0)\). Again
\[
             \sup_t e(t,F_1(t))=0,\qquad \Delta=\sqrt{2/3}-1/2,
\]
with the upper bound attained by the constant linear selection.

The supports \(v\le0\) of \(D_j^-\) and \(-v+\varepsilon_jx_{i_j}\le0\) of \(D_j^+\) are tight. Let \(r_v\) denote the vector with entries \(1/2,-1/2\) in the \(v\)-pair and zero elsewhere. Regard \(q_i\) as a vector in the first block. The projected rows before division by their lengths are
\[
               (r_v,0),\qquad (-r_v+\varepsilon_j q_{i_j},-\varepsilon_j/3).
\]
On the unit rows use weights proportional to the respective lengths of the two projected normals before division, for both normals and offsets. The sum before normalization yields \(\varepsilon_j q_{i_j}^\top x\le-\varepsilon_j/3\). Its normal tends to zero, and division by its length recovers \(x_{i_j}\le0\). The two parities therefore recover both caps. Condition (32) applies only to limiting budget rows. It places no angular restriction on these supports.

Suppose we omit all proper-limit supports from the combinations, keeping the true \(F_1\) as the starting field. At every \(u\) the ordinary row system cuts out exactly \(F_0(u)\). Given \(X\in F_1(t)\) and \(u_j\to t\), there are \(X_j\in F_0(u_j)\) tending to \(X\). Each \(X_j\) satisfies every positive combination at that time, also after division by any positive length. Every limiting inequality therefore holds at \(X\), even if the number of combined rows is unrestricted. The resulting price test gives zero.

Even retaining one proper limit per normalized pair can fail. For example, retain only \(D_j^-\) at the joins, with all its supports. For \(X\in F_1(0)\), the same approximants used above, now with the right halves **including their outer endpoints** and with \(v=0\) at the joins, satisfy the retained rows at every approaching time. At an outer endpoint they satisfy the adjacent one-sided cut, and at zero \(X\) itself belongs to every actual limit. No additional cap at zero can be obtained this way. The local selections at positive times already satisfy all the tests there. Thus this choice again misses the price. The quantifier over all actual limits in §5.1 is essential to the stated construction.

## 7. Relation to the preceding results and scope

The general failure bound in [C, Theorem 1] already allows a second or third empty round in kernel dimension four. Its sharpness construction in [C, §6.1] uses opposite cuts on the newest coordinate at subsequent levels. The role of the bound here is to pass from a finite number of nonempty rounds to a continuous selection. Appendix A proves the required implication directly.

The accumulation example of [L, §6] uses two forms whose sum leaves \(\varepsilon_j^2 x_{i_j}\). In [R, §§3.1, 4] the two principal directions also approach opposition, and a lower limit of ratios bounds a simplex coordinate. Section 5 of [R] gives a separate mechanism in which an extra row changes the effective allowance. Our examples in §§2, 4 and 6 use no extra row of \(H\). Section 2 keeps every pair of budget rows jointly strict in the original ball with a uniform margin. Three projected normals cancel to leading order and the remaining two alternating caps change the global price. The distinction persists with a single fixed ball and constant equality data.

The margin in (S) is the separate condition of [M, §2.1]. The construction of [K3, §6.3] already gives three directions with a strict difference between the fibres at one time. In that construction positive junctions have the full price at the first refinement. In §2 the supremum of all first-refinement prices is zero while the second refinement at zero requires a positive enlargement for the indicated range of \(a\). In §4 the analogous distinction between local and global tests occurs one round later.

The hypotheses of Theorems 2 and 6 include (S) and (32). They concern the least uniform enlargement and, equivalently, feasibility at **all** times for each fixed enlargement. They do not identify the individual fields in successive rounds. We leave open here how to replace the argument when nonparallel normals can approach opposition without a uniform lower bound in (32), and how far these conclusions extend in higher kernel dimensions. The two sharp counts refer to the row construction of §5. They do not settle the best possible description with other choices of generators.

## Appendix A. The depth and selection facts in the bounded setting

For completeness we give the part of the refinement argument used in §1.2. This appendix uses the standing hypotheses of §1.1 alone. The additional margin and angular assumptions are unnecessary here.

### A.1. Effective limits for a bounded linear field

We claim that, for \(0\le i\le4\),
\[
 B\in\mathcal H_i(t),\quad F_i(t)\not\subseteq B
       \quad\Longrightarrow\quad
          \dim\operatorname{aff}(F_i(t)\cup B)\le4-i .
\]
For \(i=0\) both sets belong to \(L_t\), and in fact \(B\subseteq F_0(t)\) by closedness of the graph. For the step from \(i-1\) to \(i\), set \(d=5-i\) and suppose \(F_i(u_j)\to B\), \(u_j\to t\). Choose \(X\in F_i(t)\setminus B\). Put \(U_j=F_{i-1}(u_j)\). The point \(X\) has distance tending to zero from \(U_j\) and distance bounded away from zero from \(F_i(u_j)\). Thus eventually some member of \(\mathcal H_{i-1}(u_j)\) fails to contain \(U_j\). The induction hypothesis shows that \(\dim\operatorname{aff}U_j\le d\), with
\[
       \dim\operatorname{aff}(U_j\cup D)\le d
       \quad\text{for each }D\in\mathcal H_{i-1}(u_j)
                                  \text{ missing a point of }U_j .
\]

If \(\dim\operatorname{aff}(F_i(t)\cup B)\ge d\), complete \(X\) to \(d+1\) affinely independent points in that union. Take a relative interior point \(z\) of their simplex outside \(B\) and let \(\Pi\) be its direction space. Every vertex in \(F_i(t)\) has vanishing distance to \(F_{i-1}(v)\) throughout shrinking neighbourhoods of \(t\), hence uniformly to all limits in \(\mathcal H_{i-1}(u_j)\). Every vertex in \(B\) has vanishing distance to \(F_i(u_j)\), which is contained in every such limit. This is the neighbourhood argument in (35) at the indicated indices.

The constant sequence includes \(U_j\) among these limits. Its approximating vertices force \(\dim\operatorname{aff}U_j=d\) for large \(j\). By the displayed bound all effective limits lie in this same affine hull. Projection to \(\Pi\) is bijective on the hull, by the projected simplex argument of §3.1. The unique lift of \(\pi_\Pi z\) lies in \(U_j\), tends to \(z\) and belongs to every effective limit by its own simplex of approximants. The other limits contain \(U_j\). Thus points of \(F_i(u_j)\) tend to \(z\), a contradiction. This proves the claim.

At \(i=4\) the sets share \(P(t)\), so a limit missing a point would have joint dimension at least one. Hence \(F_5=F_4\). We call a field \(F\) **stable** if \(\mathcal R F=F\). At \(i=3\) the bound is one. If \(F_3(u)\cap K^\delta(u)\ne\varnothing\) everywhere, the closed graph argument of §1.2 shows that every member of \(\mathcal H_3(t)\) meets \(K^\delta(t)\). The first entry observation there gives
\[
               F_4(t)\cap K^\delta(t)\ne\varnothing\quad(t\in T).
\]

### A.2. Intersection with all enlarged balls

Let \(F\) have nonempty compact convex values, and assume that \(F(u)\cap K^\delta(u)\) is nonempty at every \(u\). Then
\[
             \mathcal R(F\cap K^\delta)=(\mathcal R F)\cap K^\delta .
\]
One inclusion follows by monotonicity and membership at the time in question. For the other let \(X\in(\mathcal R F)(t)\cap K^\delta(t)\). On any sequence \(u\to t\) choose \(Y\in F(u)\) tending to \(X\) and \(W\in F(u)\cap K^\delta(u)\). Write
\[
 E_u=\max\bigl(\{0\}\cup
  \{\|Y-z_a(u)\|^2-(R_a(u)+\delta)^2:a\in I\}\bigr).
\]
The uniform time continuity of the ball data gives \(E_u\to0\). If \(E_u=0\) keep \(Y\). Otherwise \(d=\|Y-W\|>0\). Take \(\alpha=\min(1,E_u/d^2)\) and \(Y'=(1-\alpha)Y+\alpha W\). For any centre \(z\),
\[
 \|Y'-z\|^2=(1-\alpha)\|Y-z\|^2+\alpha\|W-z\|^2
                         -\alpha(1-\alpha)d^2 .
\]
Each squared excess is therefore at most \((1-\alpha)(E_u-\alpha d^2)\le0\). Convexity retains \(Y'\) in \(F(u)\), and \(\|Y'-Y\|=\alpha d\le\sqrt{E_u}\). This proves the reverse inclusion. Induction gives the formula for \(D_h^\delta\) through the first empty round. If the third linear round meets the balls everywhere, A.1 shows that \(F_4\cap K^\delta\) is everywhere nonempty, and the identity just proved makes it stable.

### A.3. A selection from a stable field

Let \(G\) be any stable field of nonempty compact convex sets on \(T\). For every fixed \(x\in G(t)\) and every \(\epsilon>0\), stability makes \(\operatorname{dist}(x,G(u))<\epsilon\) throughout some relative neighbourhood of \(t\). Cover \(T\) by finitely many such neighbourhoods with \(\epsilon=1\), and mix their chosen constant vectors with a continuous partition of unity. For a finite relative open cover the weights may be formed by normalizing the distances to the complements, using the constant 1 for a member equal to \(T\). A positive weight implies membership in the corresponding open set. Convexity of distance to a convex set gives a continuous \(Y_0\) of pointwise error \(<1\).

Given a continuous \(Y_m\) of pointwise error \(<2^{-m}\), choose at each \(t\) a vector \(x_t\in G(t)\) with \(\|x_t-Y_m(t)\|<2^{-m}\). Shrink the relative neighbourhood of \(t\) so that throughout it
\[
          \operatorname{dist}(x_t,G(u))<2^{-m-1},\qquad
          \|x_t-Y_m(u)\|<2^{1-m}.
\]
Take a finite subcover and mix again. The resulting \(Y_{m+1}\) has pointwise error \(<2^{-m-1}\) and \(\|Y_{m+1}-Y_m\|_\infty\le2^{1-m}\). Uniform convergence and closed values give a continuous selection in the limit. Apply this to \(G=F_4\cap K^\delta\). This completes the depth argument without any appeal to Appendix B.

## Appendix B. A separate argument for stability in round three

**Audited supplementary argument.** The independent auditor suggested the following strengthening. Its proof passed the subsequent full written audit. Theorems 2 and 6 and Appendix A do not use it.

Under the hypotheses of Theorem 2, (36) implies that the linear field \(F_3\) is stable. Suppose instead that there exist \(X\in F_3(t)\), \(u_j\to t\) and \(\epsilon>0\) with
\[
                    \operatorname{dist}(X,F_3(u_j))\ge\epsilon .
\]
Choose \(X_j\in F_2(u_j)\) tending to \(X\). Then \(\operatorname{dist}(X_j,F_3(u_j))>3\epsilon/4\) eventually. Since \(P(u_j)\in F_3(u_j)\), we may choose the point \(Y_j\) of \([X_j,P(u_j)]\) at distance \(\epsilon/2\) from \(X_j\). It lies in \(F_2(u_j)\) and outside \(F_3(u_j)\). Some \(B_j\in\mathcal H_2(u_j)\) misses \(Y_j\). By (36) this set lies on the line through \(X_j\) and \(P(u_j)\). It contains \(P(u_j)\) and is convex, hence it lies entirely on the side of the missing point \(Y_j\) containing \(P(u_j)\). In particular \(\operatorname{dist}(X_j,B_j)\ge\epsilon/2\).

On the other hand, \(X\in F_3(t)\) implies that \(\operatorname{dist}(X,F_2(v))\) is small throughout a sufficiently small relative neighbourhood of \(t\). As in (35) this gives
\[
           \sup_{B\in\mathcal H_2(u_j)}\operatorname{dist}(X,B)\to0.
\]
Together with \(X_j\to X\) this contradicts the preceding lower bound. The conclusion is \(F_4=F_3\). It is consistent with \(F_3(0)\subsetneq F_2(0)\) in §4.

## Appendix C. Reproducible finite arithmetic

### C.1. Grid and counting convention

The proof above is independent of finite tests. For this manuscript we used a fresh rational grid, defined completely below. The counts and hash refer only to these tests. We make no claim of reconstructing the earlier exploratory or audit transcripts.

Use Python 3 with assertions enabled and standard-library exact fractions. Mathematical indices start at one, while tuple coordinates in the listing start at zero. Thus index `i` is 0 for odd \(j\) and 1 for even \(j\). Ranges in this description include both endpoints. A count increments once per indicated tuple of parameters after its checks, regardless of the number of scalar comparisons. Repeated points from different indices are counted separately. In particular, the limiting case \(\varepsilon=0\) is repeated for every \(j\) in the first three tests. The angle test uses indexed pairs of rows, even if two rows coincide. It checks the sign before squaring. Determinants and slack checks avoid irrational normalization by using squared lengths or raw slacks and the norm bounds.

Write \(\mathcal G=\{(h,l,8-h-l)/8:h,l\in\mathbb Z_{\ge0},\ h+l\le8\}\), a set of 45 points. Unless a different range is specified, use \(4\le j\le15\), \(\varepsilon=2^{-j}\). The slack parameters in §2 are \(a=r/24\) for \(0\le r\le8\) unless specified otherwise.

| Counter | Test and parameters | Count |
|---|---|---:|
| `gram` | Three projected budget rows for \(e=\varepsilon,0\), all order-two principal minors and the normal sum | 24 |
| `angle` | Each of the 36 pairs among these three and the six geometric rows | 864 |
| `pair` | For each \(j,e,a\), all three choices of two types with \(x=\bar x\) | 648 |
| `triple` | Positive junctions at \(a=1/12\), all three slacks and squared distance | 12 |
| `cap` | For every \(j\), every \(a\) and each \(x\in\mathcal G\), the third-tent correction and the signed residual of the combined row | 4,860 |
| `threeLP` | All three budget rows, \(4\le j\le9,\ a=0,1/12,1/3\) | 18 |
| `twoLP` | Each two-row subsystem of these systems | 54 |
| `geomLP` | The two budget rows in §6.1 with the geometric inequalities, \(4\le j\le9\) | 6 |
| `geometry` | The two individual strict points of §6.1 at every \(j\) | 24 |
| `nestedPair` | At every \(j\) and \(1\le m\le8\), all three pairs with \(x=x^c\) | 288 |
| `nestedLift` | At these \(j,m\), odd and even prescriptions according to parity, \(y=r/32,\ 0\le r\le16\) | 1,632 |
| `proper` | Both sides in §6.2, \(x\in\mathcal G,\ \phi=\varepsilon/8,\varepsilon/16,\varepsilon/32,\ w=0\) | 3,240 |
| `nearest` | For each \(a\), \(x_1=ah/8,\ x_2=ak/8,\ 0\le h,k\le8\), with the third coordinate completing the sum | 729 |
| `origin` | Moving sums \(M=1+r/16,\ B=1-r/32,\ -4\le r\le4\), each grid point and three ambient rows | 1,215 |
| **Total** | **Parameter tuples, including 78 linear systems** | **13,614** |

The last test checks the moving offset of §5.1 before division by the common projected length. It uses \(X=(Mx,B(x_3,x_2,x_1))\), \(o=(M\bar x,B\bar x)\), ambient normals \((e_k,2e_1)\), \(1\le k\le3\), and right side \(1/2\). The code also checks the first-round witness \(w_i\) and the nested normal and constant-path identities inside the indicated loops. These checks have no separate counts.

### C.2. Independent description of the vertex record

Eliminate \(p_3,x_3\) by the two sums and store each inequality as its four coefficients in the order \(p_1,p_2,x_1,x_2\), followed by its upper bound. The listing solves every four-row equality subsystem, drops singular cases, checks all inequalities and deduplicates feasible vertices within each system. Every vertex occurs because its active normals must span four dimensions. Otherwise a small segment in an annihilating direction stays feasible on both sides. Conversely four independent active rows determine an extreme point. The recorded extremes of \(x_{i_j}\) are \(0,a\) in the three-row systems, \(0,1\) in the two-row subsystems and \(0,0\) in §6.1.

We also generated the same vertex record directly. For each \(x\), put the required lower bounds on the three \(p\)-coordinates, with zero on unrestricted coordinates. Allocate the remaining mass to one of the three coordinates in turn. In §2 the third lower bound, when used, is strictly positive throughout the simplex. In a two-row subsystem the remaining mass is strictly positive and the projected domain is the full simplex. For the triple it is \(\varepsilon(a-x_{i_j})\) on \(x_{i_j}\le a\). At vertices of the projected domain, \(x_{i_j}\) is zero or its allowed maximum and all other mass lies on one coordinate. For each allocation the lifted point is affine in \(x\), so the projected vertices suffice by convexity. Each lift of a projected vertex to a vertex of its fibre is extreme. In §6.1 the projection is the face \(x_{i_j}=0\) and \(p=p^c\). This gives 108, 486 and 12 vertices in the respective groups, **606** in total. They are subsidiary results of the 78 systems, excluded from the count of parameter tuples.

For each \(j=4,\ldots,9\) in increasing order, use \(a=0,1/12,1/3\) in that order. For each \(a\) take the triple, then pairs \(12,13,23\). Append the §6.1 system once at the end of each \(j\). Within each system sort distinct vertices lexicographically by rational value. Write the four reduced fractions as ASCII, using the signed numerator alone for integers and a positive denominator after a slash otherwise. Separate by commas without spaces, append one LF to each vertex and one further LF after every system, including the last. Both constructions give the following SHA-256 of the concatenation.

`d3f1d23172eff1c4a47a1dc24c198324f9a24161509663dbb13e93f272fc2db9`

### C.3. Standalone check

The listing performs the enumeration by independent active rows. It reads no files and prints the counts and vertex digest.

```python
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from hashlib import sha256

assert __debug__
counts = Counter()
vertex_log = sha256()

def dot(x, y):
    assert len(x) == len(y)
    return sum(a*b for a, b in zip(x, y))

def add(x, y):
    assert len(x) == len(y)
    return tuple(a+b for a, b in zip(x, y))

def mul(t, x):
    return tuple(t*a for a in x)

def sq(x):
    return dot(x, x)

def dist2(x, y):
    return sq(add(x, mul(-1, y)))

def simplex(x):
    return min(x) >= 0 and sum(x) == 1

def angle(x, y):
    d = dot(x, y)
    return sq(x)*sq(y) > 0 and (d >= 0 or 4*d*d <= sq(x)*sq(y))

def det3(rows):
    (a,b,c), (d,e,f), (g,h,i) = rows
    return a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def vertices(rows):
    result = set()
    for subset in combinations(rows, 4):
        M = [list(map(F, row)) for row in subset]
        for k in range(4):
            pivot = next((i for i in range(k, 4) if M[i][k]), None)
            if pivot is None:
                break
            M[k], M[pivot] = M[pivot], M[k]
            M[k] = list(mul(1/M[k][k], M[k]))
            for i in range(4):
                if i != k:
                    M[i] = list(add(M[i], mul(-M[i][k], M[k])))
        else:
            y = tuple(row[4] for row in M)
            if all(dot(row[:4], y) <= row[4] for row in rows):
                result.add(y)
    assert result
    for y in sorted(result):
        vertex_log.update((','.join(map(str, y)) + '\n').encode('ascii'))
    vertex_log.update(b'\n')
    counts['vertices'] += len(result)
    return result

geom = [(-1,0,0,0,0), (0,-1,0,0,0), (1,1,0,0,1),
        (0,0,-1,0,0), (0,0,0,-1,0), (0,0,1,1,1)]
C = F(1,3)
H = F(1,2)
bar = (C,)*3
zero = (0,)*3
idx = range(3)
pairs = list(combinations(idx, 2))
q = [tuple(int(k == i) - C for k in idx) for i in idx]
neg = [mul(-1, v) + zero for v in q] + [zero + mul(-1, v) for v in q]
grid = [(F(h,8), F(l,8), F(8-h-l,8)) for h in range(9)
        for l in range(9-h)]

def pairpoint(J):
    return tuple(F(5,12) if k in J else F(1,6) for k in idx)

for j in range(4, 16):
    eps = F(1, 2**j)
    i = 0 if j % 2 else 1
    w = tuple(0 if k == i else H for k in idx)
    ei = tuple(eps*int(i == k) for k in range(2))
    assert simplex(w) and dist2(w, bar) == F(1,6) < F(7,16)**2
    for e in (eps, F(0)):
        N = neg[:2] + [mul(-1, q[2]) + mul(e, q[i])]
        G = [[dot(u, v) for v in N] for u in N]
        assert all(0 < sq(u) < 1 for u in N)
        assert det3(G)/(G[0][0]*G[1][1]*G[2][2]) == 3*e*e/(4*(1+e*e))
        assert add(add(*N[:2]), N[2]) == zero + mul(e, q[i])
        for k, l in pairs:
            assert 4*G[k][l]**2 <= G[k][k]*G[l][l]
        counts['gram'] += 1
        for u, v in combinations(N + neg, 2):
            assert angle(u, v)
            counts['angle'] += 1
        for r in range(9):
            a = F(r,24)
            for J in pairs:
                p = pairpoint(J)
                s = (p[0]-C, p[1]-C, p[2]-C-e*(C-a))
                assert simplex(p) and dist2(p, bar) == F(1,24) < F(7,16)**2
                assert min(s[k] for k in J) >= F(1,16)
                counts['pair'] += 1
    a = F(1,12)
    p = add(bar, mul(eps*a, (F(1,8), F(1,8), F(-1,4))))
    x = tuple(a/2 if k == i else (1-a/2)/2 for k in idx)
    s = (p[0]-C, p[1]-C, p[2]-C-eps*(x[i]-a))
    assert simplex(p) and simplex(x) and s == mul(eps*a, (F(1,8),F(1,8),F(1,4)))
    assert dist2(p+x, bar+bar) == F(49,384)+F(3,32)*eps**2*a**2 < H**2
    counts['triple'] += 1
    for r in range(9):
        a = F(r,24)
        for x in grid:
            h = eps*max(x[i]-a, 0)
            p = (C-h, C, C+h)
            assert simplex(p) and p[2] >= C+eps*(x[i]-a)
            assert dist2(p, bar) <= 2*eps**2
            assert dot(mul(eps,q[i]), x)-eps*(a-C) == eps*(x[i]-a)
            counts['cap'] += 1
    if j <= 9:
        for a in (F(0), F(1,12), C):
            rows = [(-1,0,0,0,-C), (0,-1,0,0,-C), (1,1,*ei,2*C+eps*a)]
            for J in [(0,1,2)] + pairs:
                V = vertices(geom + [rows[k] for k in J])
                values = [v[2+i] for v in V]
                assert min(values) == 0 and max(values) == (a if len(J)==3 else 1)
                counts['threeLP' if len(J)==3 else 'twoLP'] += 1
        V = vertices(geom + [(-1,0,0,0,-H), (0,-1,*ei,-H)])
        assert all(v[:2] == (H,H) and v[2+i] == 0 for v in V)
        counts['geomLP'] += 1
    for k, p in enumerate(((F(5,8),F(3,8),0), (F(3,8),F(5,8),0))):
        assert dist2(p, (H,H,0)) == F(1,32)
        assert simplex(p) and p[k]-H-k*eps*C > F(1,16)
        counts['geometry'] += 1
    for m in range(1, 9):
        d = eps/2**(m+3)
        b = q[0] if m%2 else add(mul(-1,q[0]), mul(eps,q[1]))
        n = mul(-1,q[2]) + mul(d,b)
        assert sq(b) == 2*C*(1 if m%2 else 1+eps+eps**2)
        assert sq(n) < 1 and all(angle(n, u) for u in neg[:2])
        def L(x, m=m, e=eps):
            return x[0] if m%2 else 1-x[0]+e*x[1]
        assert L((H,0,H)) == H
        for J in pairs:
            p = pairpoint(J)
            s = (p[0]-C, p[1]-C, p[2]-C-d*(L((H,H,0))-H))
            assert min(s[k] for k in J) > F(1,16)
            assert dist2(p+(H,H,0), bar+(H,H,0)) == F(1,24)
            counts['nestedPair'] += 1
        for r in range(17):
            y = F(r,32)
            x = (H,y,H-y)
            xp = x if m%2 else (H+eps*y/(1+eps), y/(1+eps), H-y)
            assert simplex(xp) and L(xp) == H and dist2(xp,x) <= eps**2/2
            counts['nestedLift'] += 1
    for x in grid:
        for scale in (8,16,32):
            phi = eps/scale
            for side in (0,1):
                v = 0 if side == 0 else eps*x[i]
                cost = phi*(1+v if side == 0 else 1-v+eps*x[i])
                assert cost == phi and 2*v*v <= 2*eps**2
                assert (-v+eps*x[i] if side else v) == 0
                assert dot(mul(eps,q[i]), x)+eps*C == eps*x[i]
                counts['proper'] += 1

for r in range(9):
    a = F(r,24)
    star = (a,a,1-2*a)
    assert simplex(star) and dist2(star,bar) == 6*(C-a)**2
    for h in range(9):
        for k in range(9):
            x = (a*h/8, a*k/8, 1-a*(h+k)/8)
            diff = dist2(x,bar)-dist2(star,bar)
            assert simplex(x) and diff == dist2(x,star)+2*(1-3*a)*(2*a-x[0]-x[1]) >= 0
            counts['nearest'] += 1

for r in range(-4,5):
    M = 1+F(r,16)
    B = 1-F(r,32)
    o = mul(M,bar) + mul(B,bar)
    for x in grid:
        X = mul(M,x) + mul(B,tuple(reversed(x)))
        for k in idx:
            d = tuple(int(l == k) for l in idx) + (2,0,0)
            proj = q[k] + mul(2,q[0])
            assert dot(d,X)-H == dot(proj,X)-(H-dot(d,o))
            counts['origin'] += 1

print('Tests', sorted(counts.items()))
print('Total excluding vertices', sum(counts.values())-counts['vertices'])
print('Vertex SHA-256', vertex_log.hexdigest())
```

## Appendix D. Companion notes and verification status

Line numbers and SHA-256 digests refer to the linked editions. Counts include the final line feed.

| Key | Note | Bytes | LF | SHA-256 |
|---|---|---:|---:|---|
| [C] | [Finite witnesses for compact families of moving balls in continuous LP corrections](03-finite-witnesses-for-compact-families-of-moving-balls.md) | 43,558 | 391 | `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d` |
| [L] | [Sampling the global enlargement for compact families of moving balls](03-sampling-the-global-enlargement-for-compact-ball-families.md) | 49,929 | 478 | `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107` |
| [R] | [How right-hand sides and budgets affect the global enlargement in continuous LP corrections](03-right-hand-side-and-budget-perturbations-of-the-global-enlargement.md) | 51,832 | 542 | `0da81ba46a4a7bcbcdd14c1d05e9e1e6f80604a48fcbc339aba95d6d63d069c2` |
| [M] | [Local realization and stability of the global enlargement at multidirectional budget junctions](03-local-realization-and-stability-at-multidirectional-budget-junctions.md) | 68,169 | 708 | `9e521d0c39ece909524315982f96d4697306a5e19726c5cdcea60864c0a7813e` |
| [K3] | [Second refinements and limiting pairs of budget rows in kernel dimension three](03-second-refinements-and-limiting-pairs-in-kernel-dimension-three.md) | 85,276 | 970 | `1e6a9a420e6dabb21c9014a985bae1354fb77f2b721ee213059992d81a6a6098` |

* **[C]** Lines 11–63 give the framework and the witness bound. Lines 71–125, 137–169 and 212–234 cover repair, refinement, dimension and attainment. Lines 236–259 describe the linear input to the sharpness construction.
* **[L]** Lines 13–48 and 107–130 concern the linear setting and transfer. Lines 292–327 contain the accumulation example with cancelling pairs.
* **[R]** Lines 156–182 and 231–279 give the paired construction and the resulting caps. Lines 319–355 treat a shift with an additional row.
* **[M]** Lines 44–52, 67–118 and 137–170 specify admissibility, the limiting rows and the separate margin. The present proof uses that margin in a different kernel dimension.
* **[K3]** Lines 103–150 distinguish ordinary cuts from actual limits. Lines 436–545 contain the earlier limiting-pair test. Lines 593–638 give its three-direction example. Lines 882–914 record the bounded refinement argument in that setting.

The independent mathematical audit covered the proposal for (27)–(37) and the examples. The full English manuscript passed a subsequent independent written audit, including the proofs, the supplementary argument in Appendix B and the reproducibility material in Appendix C. Independent recalculation confirmed all 13,614 cases in Appendix C. The finite computations check examples and identities. Peer review, Lean verification, comparison with external original sources and assessment of priority remain outstanding.
