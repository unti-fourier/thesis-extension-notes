# Second refinements and limiting pairs of budget rows in kernel dimension three

**Research note (WIP).** The main mathematical results passed an independent written audit. The originator of those results separately verified the additional results proposed by the auditor. In a subsequent review of the full English manuscript prepared by another contributor, the originator confirmed the statements, detailed proofs and references. Appendix B now specifies the coordinate conventions used to reproduce its arithmetic checks. It has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

**Abstract.** A continuous path must obey a linear programming budget and stay in a compact family of moving Euclidean balls. We seek the least common increase of their radii. When the equality matrix has a three-dimensional kernel, even a uniform strict ball margin in every fibre of the first refinement can miss the full cost of continuity. In an example with no extra inequalities, adding a constant to one equality right-hand side destroys both semicontinuities at the reference problem. We determine the entire range over each sufficiently small ball of admissible right-hand sides. The limiting upward variation over these balls is twice the jump obtained by constant shifts. More generally, under a separate margin condition for each limiting row at a junction, we recover the global enlargement by adding half-spaces to the true first refinement. Each half-space comes from a pair of rows at the same nearby time whose normals approach opposite directions. Two additional half-spaces suffice to certify a failure at a fixed enlargement, and two can be necessary. A three-direction example separates this global test from equality of the fibres. We also give a conditional vertex test for stability and explain how to account for changes in the extra inequalities.

Sections 2–4 give the construction and the exact range (24). Theorem 4 in §5 establishes the general formula (26). Section 6 gives the sharp count and a counterexample to a fibrewise version. Sections 7–9 identify when a test on the vertices of finitely many polytopes at each junction can be used. Appendix A proves the selection result needed in the argument, Appendix B specifies the arithmetic checks, and Appendix C identifies the five companion notes [L], [C], [R], [D] and [M]. The displays (16)–(26) retain their numbering from the underlying results.

## 1. The problem and the first refinement

### 1.1. Two feasibility requirements

Let \(T\) be a nondegenerate compact real interval. Neighbourhoods and limits in time are relative to \(T\). Fix real matrices \(A,H\) with \(N\) columns, a continuous cost \(c:T\to\mathbb R^N\), and a continuous allowance \(s:T\to[0,\infty)\). Write \(E=\ker A\), assume \(\dim E=3\), and let \(\pi_E\) denote orthogonal projection. The matrix \(H\) may have no rows. For an instantaneous right-hand side \(\widehat r=(\widehat b,\widehat f)\) set
\[
 P(\widehat b)=\{X\in\mathbb R^N:X\ge0,\ AX=\widehat b\},\qquad
 Q(\widehat r)=P(\widehat b)\cap\{X:HX\le\widehat f\}.
\]
All vector inequalities are componentwise. For continuous data \(r=(b,f)\), put \(P_t=P(b(t))\) and \(Q_t=Q(r(t))\). Assume \(P_t\) is nonempty with finite optimal value at each time. Define
\[
 V(t)=\min_{X\in P_t}c(t)^\top X,\qquad
 F_0(t)=Q_t\cap\{X:c(t)^\top X\le V(t)+s(t)\}.
\]
The minimum defining the budget precedes the imposition of \(H\). We require bounded geometric fibres \(Q_t\). For nonempty fibres this amounts to the fixed condition
\[
                 \{d\ge0:Ad=0,\ Hd\le0\}=\{0\}.
\]
It gives a common bound on the nonempty fibres at all bounded right-hand sides. Otherwise a sequence of points with norms tending to infinity would give a nonzero recession vector upon normalization. We allow unbounded \(P_t\).

Let \(I\) be a nonempty compact Hausdorff space. The centres \(z_i(t)\in\mathbb R^N\) and radii \(R_i(t)\ge0\) are jointly continuous in \((t,i)\). Use the Euclidean norm in decision space. Set
\[
 g(t,X)=\max_{i\in I}\big(\|X-z_i(t)\|-R_i(t)\big),\qquad
 K^\delta(t)=\{X:g(t,X)\le\delta\},\quad K(t)=K^0(t).
\]
The function \(g\) is convex and 1-Lipschitz in \(X\). The triangle inequality gives
\[
 \sup_X |g(u,X)-g(t,X)|
 \le\max_{i\in I}\big(\|z_i(u)-z_i(t)\|+|R_i(u)-R_i(t)|\big)
                     \longrightarrow0\quad(u\to t)
\]
by joint continuity and compactness of \(I\). In particular the ball intersections have closed graphs. No sequential compactness of the label space is needed.

An **admissible** problem satisfies the standing geometric and value assumptions and the following two conditions.

1. At every \(t\) there is a point of \(F_0(t)\cap K(t)\), with all balls imposed together.
2. There is a continuous map \(p_0:T\to\mathbb R^N\) with \(p_0(t)\in F_0(t)\) everywhere.

The witnesses in the first condition may vary discontinuously. The second condition imposes no ball test on \(p_0\). We call \(p_0\) a continuous selection of the linear budget field. Define \(\Delta(r)\) as the infimum of the numbers \(\delta\ge0\) for which \(F_0\cap K^\delta\) has a continuous selection. It is finite by the second condition. We prove attainment below.

In comparing problems, vary the continuous right-hand sides freely subject to admissibility, keeping \(A,H,c,s\) and all ball data fixed. Use the norm
\[
 \|r'-r\|_\infty=\max_{t\in T}
 \max\{\|b'(t)-b(t)\|_\infty,\|f'(t)-f(t)\|_\infty\},
\]
with componentwise maxima and value zero for an empty block, as in [M]. Write \([v]_+=\max(0,v)\), \(\sup_0 S=\sup(\{0\}\cup S)\), and
\[
 e(t,U)=\left[\min_{X\in U}g(t,X)\right]_+,\qquad
 \omega_<(\eta)=\sup_0\{[\Delta(r')-\Delta(r)]_+:
             r'\text{ admissible},\ \|r'-r\|_\infty<\eta\}.
\]
We use \(e(t,U)\) only for nonempty compact sets \(U\). The *price* of the fibre is this least nonnegative increase. The reference right-hand side for \(\omega_<\) will always be specified.

### 1.2. Linear refinements and actual limits

For a field of nonempty compact convex sets put
\[
 (\mathcal RF)(t)=\{X\in F(t):\operatorname{dist}(X,F(u))\longrightarrow0
                                      \text{ as }u\to t\},\qquad
 F_{i+1}=\mathcal R F_i .
\]
Every continuous selection survives every refinement. Thus all \(F_i(t)\) contain \(p_0(t)\). Let \(\mathcal H_i(t)\) consist of all Hausdorff limits of \(F_i(u_j)\) along \(u_j\to t\), including constant sequences. Then
\[
                    F_{i+1}(t)=\bigcap_{B\in\mathcal H_i(t)}B .
\]
Indeed, within a common compact ball every sequence of nonempty compact sets has a Hausdorff convergent subsequence. One can take a diagonal subsequence of distance functions on a countable dense set and use their common Lipschitz bound to get uniform convergence. Limits of nearest points show that the limiting function is distance to its nonempty zero set. The intersection formula follows from the distance test, and compactness and convexity persist. If \(F_i(u)\cap K^\delta(u)\) is everywhere nonempty, then each \(B\in\mathcal H_i(t)\) meets \(K^\delta(t)\) by passage to a subsequence of witnesses.

We will repeatedly use the following uniform consequence. For \(X\in F_{i+1}(t)\) and \(u_j\to t\),
\[
       \sup_{B\in\mathcal H_i(u_j)}\operatorname{dist}(X,B)\to0 .
\]
In fact the distance to \(F_i(w)\) is small on a whole neighbourhood of \(t\). For large \(j\), every sequence approaching \(u_j\) is eventually inside it. This proves the bound for all its Hausdorff limits at once.

The dimension-three consequence of [C, Theorem 1, (12) and Corollary 2] that we need is
\[
 F_0\cap K^\delta\ \text{has a continuous selection}
 \quad\Longleftrightarrow\quad
 F_2(t)\cap K^\delta(t)\ne\varnothing\quad\text{for every }t .
\]
Appendix A gives a proof in the present bounded setting. In particular
\(\Delta(r)=\sup_{t\in T}e(t,F_2(t))\), and equality in the enlargement test is allowed. The discussion below concerns how to read this global price from simpler constraints.

### 1.3. Fixed matrices and normalized budgets

For a direction \(n\) with finite minimum let
\[
                 \mu_n(\widehat b)=\min_{X\in P(\widehat b)} n^\top X.
\]
We record two elementary fixed-matrix arguments from [C, §2.3] and [L, §2.2]. They explain why both the original optimum and the right-hand sides matter.

First, a cost that is nonnegative on every nonnegative kernel vector of a standard-form matrix has a minimizer on an independent set of columns whenever the right-hand side is feasible. Indeed a dependence supported on the positive coordinates of a feasible vector can be signed to have nonpositive cost and a negative entry. If the signed dependence is nonnegative, its cost must be zero and we can reverse it. Move until some positive coordinate vanishes and repeat. Among the finitely many possible independent supports choose a least-cost feasible solution, including the empty support when applicable. The corresponding left inverses give a uniform bound on such choices for bounded feasible right-hand sides. A negative-cost recession direction would instead make the infimum unbounded below.

Second, between any two nonempty fibres of \(My=r,\ y\ge0\), every point of the first moves to a point of the second by at most \(L\|r'-r\|_\infty\), with \(L\) depending only on \(M\). Given one point \(y\) and a target point \(y'\), write \(y'-y=Dw\) with a diagonal sign matrix \(D\) and \(w\ge0\). Minimize \(\sum_i v_i\) subject to \(0\le v\le w\) and \(MDv=r'-r\). The feasible box contains \(w\). The positive support of a minimizer admits no nonzero nonnegative kernel vector of \(MD\), by subtraction. On the nonnegative unit simplex of each such nonempty support, \(\|MDv\|_\infty\) has a positive minimum. There are only finitely many signs and supports. Scaling gives the claimed bound on \(Dv\), including the case \(v=0\), and \(y+Dv\) is a target point.

Use this argument on \(A\) and on the lift \(AX=b,\ HX+w=f,\ X,w\ge0\), respectively, with constants \(L_P,L_Q\). In particular \(Q\) varies continuously in Hausdorff distance on feasible data, and the nearest point in \(Q\) to a fixed point varies continuously by compactness and uniqueness. For unit directions nonnegative on the recession cone of \(P\), on bounded feasible right-hand sides we have
\[
 |\mu_n(b)-\mu_{n'}(b')|
       \le L_P\|b-b'\|_\infty+R_P\|n-n'\| ,
\]
by transfer at a fixed objective and the bound \(R_P\) on optimizer choices at fixed data. The same reasoning for bounded costs gives continuity of \(V\) and closedness of the graph of \(F_0\).

At times \(u\) with \(\pi_Ec(u)\ne0\), write
\[
 n(u)=\frac{\pi_Ec(u)}{\|\pi_Ec(u)\|},\qquad
 \tau(u)=\frac{s(u)}{\|\pi_Ec(u)\|}.
\]
The orthogonal component of the cost is constant on each equality fibre. Thus the budget is \(n(u)^\top X\le\mu_{n(u)}(b(u))+\tau(u)\). At zero projection the budget is automatic. Keep the signs of the unit normals. For each \(t\), let \(\mathcal N_t\) be all finite limits of these pairs along \(u\to t\) from anywhere in \(T\) where the projection is nonzero. Constant sequences are allowed. The directions and allowances are independent of \(r\). Actual costs are nonnegative on the common recession cone of \(P\), hence so are the normalized directions and their limits. The preceding minimum and continuity statements apply to all these directions.

For \(i=(n_i,\tau_i)\in\mathcal N_t\) define the limiting row at data \(\widehat r\) by
\[
 H_i(\widehat b)=\{X:n_i^\top X\le h_i(\widehat b)\},\qquad
 h_i(\widehat b)=\mu_{n_i}(\widehat b)+\tau_i,\qquad
 G_t(\widehat r)=Q(\widehat r)\cap\bigcap_{i\in\mathcal N_t}H_i(\widehat b).
\]
Write \(G(t)=G_t(r(t))\) and suppress the argument of \(h_i\) at the current data. An empty list of rows imposes no restriction. We use the symbol \(H_i\) for a half-space and \(H\) for the fixed extra matrix.

### 1.4. When a limiting row gives the whole cut

Retain a convergent sequence defining a member \(B\) of \(\mathcal H_0(t)\) and pass to further subsequences. If the projection is identically zero **along a subsequence**, then \(B=Q_t\). The equality \(\pi_Ec(t)=0\) alone is insufficient. On a subsequence of nonzero projections with \(\tau(u)\to\infty\), we also obtain \(Q_t\) by the common bounds on \(Q\) and on optimizer choices. In the remaining case take a finite limiting pair \(i\). Then
\[
                 B\subseteq Q_t\cap H_i(b(t)).
\]
If some point of \(Q_t\) satisfies this limiting row strictly, equality holds. Mix any point on the boundary of the cut slightly towards the strict point and transfer the mixture to the approaching geometric fibres. Every fixed strict mixture satisfies the approaching budgets eventually. Closedness of \(B\) then gives the claim. If the inclusion is proper, the entire cut lies in the row's boundary plane, which contains \(p_0(t)\).

Conversely each row has a defining sequence with a Hausdorff convergent subsequence of fibres. It follows that
\[
      F_1(t)\subseteq G(t),\qquad
      Q_t\cap H_i(b(t))\cap K(t)\ne\varnothing
                  \quad(i\in\mathcal N_t).
\]
Every true limit contains \(p_0(t)\). In particular all rows have a common linear point. If every row at \(t\) admits a strict point in \(Q_t\), then \(F_1(t)=G(t)\).

Call \(t\) a **junction** if \(\mathcal N_t\) contains two nonparallel normals, and denote the set of junctions by \(\mathcal J\). At a junction \(\pi_Ec(t)=0\), since a nonzero projection gives just one limiting pair. We will use the following hypothesis, in the form of [M].
\[
 \boxed{\begin{aligned}
  &\exists\kappa>0\quad\forall t\in\mathcal J\quad
    \forall(n,\tau)\in\mathcal N_t\quad\exists Z\in Q_t,\\
  &\qquad g(t,Z)\le-\kappa,\qquad
           n^\top Z-\mu_n(b(t))\le\tau-\kappa .
 \end{aligned}}                                                     \tag{S}
\]
Each row can use its own point \(Z\). All balls must hold at that point. In particular \(\tau\ge\kappa\) at the junctions. Condition (S) gives \(F_1=G\) there. At other times we continue to use the true Hausdorff limits of \(F_0\).

### 1.5. Relation to earlier results

The depth bound in [C] already detects every failure by the second refinement under these assumptions. In [L, §6] positive joins accumulating at zero impose a restriction there only at the second refinement. In [R, §4] two lower limits give coordinate caps, a whole interval of prices occurs for arbitrarily small changes of a right-hand side function, and both semicontinuities fail with \(V\equiv0\). Separate strict margins are also available in that example. In its notation one may take the barycentre of the simplex and set the tested \(y\) coordinate to \(7/8\), the other to \(9/8-u\). The distance is at most \(\sqrt2/8\), and the raw tested slack is at least \(1/8-(1/8)/3\). The projected row norms after removal of the pulse are at most one. The constant shift in [R, §5] uses an additional inequality.

Here a constant shift in just one equality, with no extra row, produces the two jumps while a whole neighbourhood of admissible inputs retains a uniform first-refinement ball margin. The original optimum varies with the shift. We determine the range for each perturbation radius. The general result uses the pair geometry of [D] to supplement the first refinement in dimension three. The local realization argument of [M] remains useful, but a vertex test based on static prices requires a separate hypothesis on the whole neighbourhood.

## 2. A constant shift with a uniform ball margin after one refinement

### 2.1. A six-coordinate linear programme

On \(T=[0,1]\) put
\[
 a=\frac1{24},\qquad \rho=\frac1{64},\qquad
 t_j=\varepsilon_j=2^{-j},\qquad
 I_j=[3t_j/4,5t_j/4]\quad (j\ge4).
\]
Let \(i_j=1\) for odd \(j\) and \(i_j=2\) for even \(j\). The intervals \(I_j\) are disjoint. Use the six nonnegative coordinates \(X=(x_1,x_2,x_3,h,d,e)\) with
\[
         \sum_{i=1}^3 x_i=M(t),\qquad h+d=B(t),\qquad h+e=C(t).
\]
The three equality rows are independent. There are no extra inequalities apart from nonnegativity. We write \(x=(x_1,x_2,x_3)\), \(\bar x=(1/3,1/3,1/3)\), and use one fixed ball of centre \(z=(\bar x,1,1,1)\) and radius \(1/2\). We identify a choice of \(x,h\) with its lift \(d=B-h,\ e=C-h\) at the time in question.

Start with the family
\[
 \boxed{M(t)=1,\qquad B(t)=2,\qquad C(t)=2-at+\theta,\qquad
                              |\theta|\le\rho .}                    \tag{16}
\]
The reference right-hand side is \(r_0=(1,2,2-at)\). On each closed half of each \(I_j\) let \(\phi\) be the piecewise affine tent with endpoint values zero and midpoint value \(\varepsilon_j/8\). Put \(\phi=0\) elsewhere. Use
\[
 (c(t)^\top X,s(t))=
 \begin{cases}
 (\phi(t)h,\ \phi(t)) &3t_j/4<t<t_j,\\
 (\phi(t)(d+\varepsilon_j x_{i_j}),\ \phi(t)(1+a\varepsilon_j))
                                             &t_j<t<5t_j/4,\\
 (0,0)&\text{elsewhere}.
 \end{cases}
\]
The two functions are continuous, including at zero, and stay fixed as the right-hand sides vary.

Write \(m(t)=\min(B(t),C(t))\). The range of \(h\) is \([0,m(t)]\). On the left the original minimum is zero, attained at \(h=0\). On the right it is \(\phi(t)(B(t)-m(t))\), attained at \(h=m(t),\ x_{i_j}=0\). In particular the right-side value in (16) is \(\phi(t)[at-\theta]_+\). Subtracting the corresponding minimum and dividing by the positive pulse gives
\[
 \boxed{\begin{aligned}
 h&\le1 &&\text{on the open left half},\\
 h&\ge m(t)-1+\varepsilon_j(x_{i_j}-a)
                                     &&\text{on the open right half}.
 \end{aligned}}                                                     \tag{17}
\]
At a join \(t_j\) the instantaneous cost is zero. The two rows come from the two sides at the first refinement. At each outer endpoint only the adjacent row occurs. The open gaps have no rows. At zero the two limiting rows are \(h\le1\) and \(h\ge m(0)-1\). Their normals are opposite. Thus every time has at most two limiting directions.

### 2.2. The full neighbourhood and the separate margins

For the rest of this construction, unless (16) is specified, allow **any continuous** data \(r=(M,B,C)\) satisfying
\[
                \boxed{\|r-r_0\|_\infty\le \rho .}                   \tag{18}
\]
In particular \(63/64\le M\le65/64\), \(2-\rho\le B\le2+\rho\) and \(2-a-\rho\le C\le2+\rho\). All geometric fibres are nonempty and bounded, and the value calculation above still holds. Write \(\Sigma=\{u\in\mathbb R^3:u\ge0,\ \sum u_i=1\}\).

For the first row in (17), take \(x=M\bar x,\ h=1-1/8\). For the second take \(x=M\bar x,\ h=1+1/8\). These points lie in \(Q_t\). The raw slacks are \(1/8\) and at least
\[
         \frac18-\rho-\frac1{16}\left(\frac{65}{192}-a\right)
                            =\frac{93}{1024}.
\]
The projected cost norms, after removal of \(\phi\), are \(1/\sqrt3\) and \(\sqrt{(1+2\varepsilon_j^2)/3}\). Indeed the \(h,d,e\) direction is spanned by \((1,-1,-1)\), and the simplex projection of the \(i\)-th coordinate vector has squared norm \(2/3\). Both cost norms are at most one. The squared distance of either witness from \(z\) is bounded by
\[
 \frac{\rho^2}{3}+\frac1{64}
      +(1/8+\rho)^2+(1/8+\rho+a)^2
        =\frac{2533}{36864}<\frac{49}{256}
        =\left(\frac12-\frac1{16}\right)^2.
\]
The same estimates apply to every single row. At zero use \(\varepsilon=0\) for the two limiting rows. They give (S) with \(\kappa=1/16\). At times with no active cost either witness suffices for pointwise ball feasibility.

Consequently, along any sequence defining a single limiting row, the initial linear fibres converge in Hausdorff distance to the whole corresponding cut of \(Q_t\). Indeed §1.4 identifies every convergent subsequence by the same strict-mixture argument. In particular \(F_1=G\) at every time in this example. This conclusion uses only the individual strict witnesses and geometric transfer, so it also applies when testing for admissibility below.

### 2.3. Exactly which perturbations are admissible?

At \(t_j\) elimination of \(h\) gives
\[
 \boxed{\begin{aligned}
 A_j&=a+\frac{2-m(t_j)}{\varepsilon_j},\\
 \operatorname{proj}_x F_1(t_j)
       &=\{x\in M(t_j)\Sigma:x_{i_j}\le A_j\}.
 \end{aligned}}                                                     \tag{19}
\]
Indeed both rows imply the cap. Conversely \(h=1\) realizes any \(x\) satisfying it, since \(m(t_j)>1\).

**Proposition 1.** Among the continuous data in (18), admissibility is equivalent to \(A_j\ge0\) for every \(j\ge4\).

**Proof.** A continuous selection of \(F_0\) must survive the first refinement, giving necessity. Conversely \(A_j\ge0\) gives \(m(t_j)\le2+a\varepsilon_j\), hence \(m(0)\le2\). Denote the standard simplex vertices by \(e_i\). Use \(x(t)=M(t)e_3\) and \(h=1\) on each left half. On the closed right half use
\[
                     \boxed{h=1+[m(t)-2-a\varepsilon_j]_+.}         \tag{20}
\]
At \(t_j\) this is one. On the right halves (20) lies in \([1,1+\rho]\), satisfies the right budget and tends to one at zero. Interpolate \(h\) affinely on the gaps, use the last endpoint value on the outermost remaining interval, and take \(h(0)=1\). Always recompute \(d,e\) from the equalities. This is a continuous linear selection. Pointwise ball feasibility was proved in §2.2. \(\square\)

For instance, increasing both \(B\) and \(C\) of \(r_0\) by the same constant \(0<\nu\le\rho\) gives \(A_j=2a-\nu/\varepsilon_j\). These arbitrarily small changes violate admissibility.

### 2.4. The first refinement throughout the neighbourhood

Let \(p_i\in\Sigma\) have coordinate \(i\) zero and the two others \(1/2\). For admissible data, repeat the path construction on \(t>0\) using \(x(t)=M(t)p_{i_j}\) on \(I_j\). In each gap interpolate the normalized coordinates \(x/M\) and \(h\) between their endpoint values. Keep them constant beyond the outermost interval. Equations (17) and (20) again give a continuous linear path on the positive times. Denote it by \(P_+(t)\). It survives all refinements locally there. On this path \(\|x/M\|^2\le1/2\) by convexity. Hence
\[
 \begin{aligned}
 \|P_+(t)-z\|^2
 &\le \frac{M(t)^2}{2}-\frac{2M(t)}3+\frac13+
                \rho^2+(2\rho)^2+(2\rho+a)^2\\
 &\le\frac{13163}{73728}<\frac{49}{256}.
 \end{aligned}
\]
The second line uses the largest allowed \(M\). We made no assertion that \(P_+\) extends continuously to zero.

At zero the true first refinement is
\[
 F_1(0)=\{X\in Q_0:x\in M(0)\Sigma,\quad m(0)-1\le h\le1\}.
\]
The limiting rows prove necessity and §2.2 gives sufficiency. Directly, keep \(x/M\) fixed. On a right half raise a proposed \(h_0\) only to the extent required by (17), leaving it unchanged elsewhere. The increase tends to zero. Approximation for this first test need not be continuous between times. In particular \(x=M(0)\bar x,\ h=1\) is allowed and its squared distance is at most \(\rho^2/3+2\rho^2\).

Thus throughout the admissible part of (18),
\[
 \boxed{\sup_{t\in T} e(t,F_1(t))=0,\qquad
          \min_{X\in F_1(t)}g(t,X)\le-1/16\quad(t\in T).}            \tag{21}
\]
The margin is for a point in each fibre. A continuous choice of such points would force zero global enlargement.

### 2.5. How much slack can the two rows share?

For the constant shifts (16) we always have \(m(t)\le2\), hence \(A_j\ge a\). At each positive join both rows are strict at
\[
 x_{i_j}=a/2,\quad x_{3-i_j}=1/2,\quad x_3=1/2-a/2,\quad
                         h=1-\varepsilon_ja/4 .
\]
Each slack is at least \(\varepsilon_ja/4\). The point lies strictly inside the ball. For example, with \(v=1/16\) an upper bound for its squared distance is
\[
 (a/2-1/3)^2+1/36+(1/6-a/2)^2+
             2(va/4)^2+(\rho+av+av/4)^2
             =346955/2359296<49/256 .
\]
For the *raw* rows (17) the maximum over the geometric fibre of the smaller slack is exactly
\[
                       \frac{2-m(t_j)+a\varepsilon_j}{2}.
\]
The sum of the slacks is at most the numerator. Put \(x_{i_j}=0\) and take the midpoint of the two \(h\)-bounds to attain half that sum. This midpoint is in \([0,m(t_j)]\). The best common raw slack therefore tends to zero for \(\theta\ge0\).

For **fixed \(\theta<0\)** a positive common margin survives uniformly over the joins. Use \(x=p_{i_j},\ h=1+\theta/2\). The slacks are \(-\theta/2\) and \(-\theta/2+2a\varepsilon_j\), and
\[
 \|X-z\|^2=\frac16+\frac{\theta^2}{2}+(\theta/2-at_j)^2
 \le\frac16+\frac{\rho^2}{2}+(\rho/2+a)^2
 =\frac{24955}{147456}<\frac{49}{256}.
\]
At zero the same choice with either index has both slacks \(-\theta/2\). The positive lower bound for fixed negative shift tends to zero as \(\theta\uparrow0\). These common-slack statements are separate from the uniform individual margin in (S).

## 3. The restriction at zero and the two jumps

### 3.1. Every surviving point is attainable

For admissible data in (18), define the extended lower limits
\[
 L_i=\liminf_{\substack{j\to\infty\\i_j=i}}A_j
               \quad(i=1,2),\qquad 0\le L_i\le+\infty .
\]
An infinite upper bound is vacuous.

**Proposition 2.** The exact second refinement at zero is
\[
           \boxed{F_2(0)=F_1(0)\cap\{x_1\le L_1,\ x_2\le L_2\}.}     \tag{22}
\]
Every point on the right is the value at zero of a continuous selection of the linear budget field. Moreover \(\Delta(r)=e(0,F_2(0))\).

**Proof.** Approximation along the two subsequences of joins in (19) gives the two necessary upper bounds. Conversely take a prescribed \(X^*\) on the right and put \(w=x^*/M(0)\in\Sigma\).

If \(m(0)=2\), then \(h^*=1\). For each interval \(I_j\) set
\[
 b_j^*=\left[w_{i_j}-\frac{A_j}{M(t_j)}\right]_+,\qquad
              w^{(j)}=w+b_j^*(e_3-e_{i_j}).
\]
We have \(0\le b_j^*\le w_{i_j}\), and \(b_j^*\to0\) by each lower limit and \(M(t_j)\to M(0)>0\). On \(I_j\) take \(x(t)=M(t)w^{(j)}\). Take \(h=1\) on the left and
\[
             h=1+[m(t)-2+\varepsilon_j(x_{i_j}(t)-a)]_+
\]
on the right. By (19) the two values at the join agree. The correction tends to zero at the origin. When positive it gives \(h=m(t)-1+\varepsilon_j(x_{i_j}-a)\le m(t)\) since \(\varepsilon_j M(t)<1\). The other bounds are automatic. Interpolating \(x/M\) and \(h\) in the gaps as before gives a continuous path through \(X^*\). For clarity, all the \(h\)-values used on these intervals and gaps lie between \(1\) and \(1+\rho+(65/64)/16\), below the uniform lower bound on \(m\).

If \(m(0)<2\), both lower limits are infinite. On every sufficiently late interval use the fixed normalized vector \(w\) and
\[
                      h(t)=\max\{h^*,\,m(t)-1+2\varepsilon_j\}
\]
on both halves. The second entry is eventually below one, dominates the lower bound in (17), and tends to \(m(0)-1\le h^*\). This choice is feasible and tends to \(h^*\). On the finitely many earlier intervals use Proposition 1. Fill the gaps in the same normalized coordinates. The uniform geometric bounds allow the interpolation also at the transition to the earlier intervals. In both cases extend by \(X^*\) at zero. This proves (22) and the realization assertion.

Any continuous joint path requires an enlargement of at least \(e(0,F_2(0))\). For attainment take a minimizing \(X^*\), its continuous linear path \(P\), and set \(\delta=e(0,F_2(0))\). For \(t>0\) write
\[
 e_+(t)=[g(t,P(t))-\delta]_+,\qquad
 \gamma(t)=\frac{e_+(t)}{e_+(t)+\delta+1/16}.
\]
Use \((1-\gamma)P+\gamma P_+\). This lies in \(F_0(t)\), and its excess is at most
\((1-\gamma)(\delta+e_+)-\gamma/16=\delta\).
Since \(e_+(t)\to0\) and \(P_+\) is bounded, the path extends by \(X^*\) at zero. This proves the price assertion directly. \(\square\)

In particular \(m(0)<2\) gives \(\Delta=0\) by the barycentric point in §2.4. Within (18) this case is relatively open in the admissible data.

### 3.2. A constant change in one component

For (16) we have \(m(t_j)=2-[a\varepsilon_j-\theta]_+\) and
\[
 A_j=a+\frac{[a\varepsilon_j-\theta]_+}{\varepsilon_j},\qquad
 L_1=L_2=
 \begin{cases}
 +\infty&\theta<0,\\
 1/12&\theta=0,\\
 1/24&\theta>0 .
 \end{cases}
\]
If \(\theta\ge0\), the lift at zero is forced to have \((h,d,e)=(1,1,1+\theta)\). On the simplex of mass \(M\) with \(x_1,x_2\le\lambda\), \(0\le\lambda\le M/3\), the point nearest to \(\bar x\) is
\[
                         (\lambda,\lambda,M-2\lambda).
\]
Indeed any other feasible vector differs by \((-v_1,-v_2,v_1+v_2)\) with \(v_i\ge0\). The inner product of this increment with the indicated point minus \(\bar x\) is \((M-3\lambda)(v_1+v_2)\ge0\). The minimum squared distance is
\[
                6(M/3-\lambda)^2+(M-1)^2/3 .
\]
In (16) the mass is one. Proposition 2 gives
\[
 \boxed{\displaystyle
 \Delta(\theta)=
 \begin{cases}
  0 &\theta<0,\\[1mm]
  \sqrt{3/8}-1/2&\theta=0,\\[1mm]
  \sqrt{49/96+\theta^2}-1/2&\theta>0 .
 \end{cases}}                                                       \tag{23}
\]
The left limit is strictly below the reference value, and the right limit is strictly above it. Thus lower and upper semicontinuity both fail at \(r_0\). Each fixed negative shift has \(m(0)<2\). The price remains zero for all sufficiently close admissible data, even when the fixed shift is at the edge of (18).

To check this last assertion, keep \(m(0)<2\) and allow distance up to \(1/32\) from \(r_0\). The positive-time path from §2.4 still exists for admissible data, since the cap inequalities remain necessary. Substituting \(1/32\) for \(\rho\) in its squared-distance bound gives \(3563/18432<1/4\). At zero the barycentric point with \(h=1\) has squared distance at most \(7/3072\). The \(m(0)<2\) construction and the mixing proof still work with any common positive ball margin below \(1/2-\sqrt{3563/18432}\).

For \(\theta\ge0\) and \(0\le\delta<\Delta(\theta)\), the first refinement of the field cut by the enlarged ball is nonempty everywhere by (21) and the interchange in Appendix A. Its second refinement is empty at zero by (22) and nonempty at every positive time by \(P_+\). The delay in this example concerns the actual refined ball field.

## 4. The entire range on balls of right-hand sides

**Theorem 3.** For \(0<\eta\le\rho\) put
\[
           D(\eta)=\sqrt{\frac23+\frac43\eta+2\eta^2}-\frac12 .
\]
Allow all three components of \(r\) to vary continuously, with admissibility imposed. Then
\[
 \boxed{\begin{aligned}
 \{\Delta(r):\|r-r_0\|_\infty<\eta,\ r\text{ admissible}\}
                       &=[0,D(\eta)),\\
 \{\Delta(r):\|r-r_0\|_\infty\le\eta,\ r\text{ admissible}\}
                       &=[0,D(\eta)] .
 \end{aligned}}                                                     \tag{24}
\]

**Proof.** A positive price requires \(m(0)=2\). In that case \(h(0)=1\), both \(B(0),C(0)\) are at least two, and at least one equals two. The point \(M(0)e_3\) satisfies both coordinate caps. With its lift the squared distance to \(z\) is
\[
 M(0)^2-\frac23M(0)+\frac13+(B(0)-2)^2+(C(0)-2)^2
                   \le\frac23+\frac43\eta+2\eta^2 .
\]
The mass polynomial is strictly increasing on the allowed interval, so the upper estimate is strict in the open ball. Proposition 2 gives the required upper bounds.

Fix \(0<\xi\le\eta\) and \(0\le\lambda\le(1+\xi)/3\). Take \(M=1+\xi,\ C(t)=2-at+\xi\). Choose \(J\) such that \(\varepsilon_j\le\xi\) for \(j\ge J\). Set
\[
 B(0)=2,\qquad B(t_j)=
 \begin{cases}
  2&j<J,\\
  2+(a-\lambda)\varepsilon_j&j\ge J.
 \end{cases}
\]
Interpolate affinely between consecutive prescribed joins and extend constantly from \(t_4\) to one. This is continuous at zero and \(\|r-r_0\|_\infty=\xi\). On the tail,
\[
 C(t_j)-B(t_j)=\xi-(2a-\lambda)\varepsilon_j>0,
\]
so \(A_j=\lambda\). On earlier joins \(A_j\ge a\). Proposition 1 gives admissibility, including at \(\lambda=0\). Both lower limits equal \(\lambda\). The lift at zero contributes \(\xi^2\), and the simplex contributes \(6((1+\xi)/3-\lambda)^2+\xi^2/3\). Thus
\[
 \Delta(r)=
 \left[\sqrt{6((1+\xi)/3-\lambda)^2+\tfrac43\xi^2}-1/2\right]_+ .
\]
As \(\lambda\) runs through its interval this fills \([0,D(\xi)]\). Take \(\xi=\eta\) for the closed ball and the union over \(0<\xi<\eta\) for the open one. \(\square\)

In particular the upward variation at \(r_0\) is exactly
\[
 \boxed{\displaystyle \omega_<(\eta)=
     \sqrt{\frac23+\frac43\eta+2\eta^2}-\sqrt{\frac38}
                       \qquad(0<\eta\le1/64).}
\]
For every indicated \(\eta\) the supremum in the open ball is unattained by (24). Its limit as \(\eta\downarrow0\) is \(\sqrt6/12\). The jump on the positive constant shifts alone is
\(\sqrt{49/96}-\sqrt{3/8}=\sqrt6/24\), precisely half as large.

The discrepancy with a static calculation holds even for instantaneous candidates. At any one time take data within \(\rho\) of \(r_0(t)\) such that \(G_t(\widehat r)\ne\varnothing\), using the **same** data in all rows. At a join (19) forces the cap to be nonnegative and \(x=Mp_{i_j},h=1\) is in the ball and all rows. At zero the two rows imply \(m\le2\), so \(x=M\bar x,h=1\) works. At single rows and in gaps use §2.2. Every such static price is zero. Subdividing these static candidates into smaller regions still gives zero. The additional information behind (24) is the limiting restriction on *successive joins*.

## 5. Additional conditions from pairs at nearby times

Return to the general setting of §1 with a fixed admissible right-hand side. Impose (S) at its junctions. In this section the time varies within one problem. The limiting construction does not vary the right-hand side function.

### 5.1. Finite limiting heights

At a time \(u\) take an ordered pair of rows from \(\mathcal N_u\) with nonparallel normals and negative inner product. Evaluate both offsets at \(b(u)\). Define
\[
 \alpha=-n_1^\top n_2,\qquad \sigma=\sqrt{1-\alpha^2},\qquad
 v=\frac{n_2+\alpha n_1}{\sigma},\qquad
 Y_0=\frac{h_2+\alpha h_1}{\sigma}.
\]
Here \(0<\alpha<1\) and \(n_1,v\) are orthonormal in \(E\). In the coordinates \(s_1=n_1^\top X,\ s_2=v^\top X\), the rows are
\[
              s_1\le h_1,\qquad -\alpha s_1+\sigma s_2\le h_2 .
\]
In particular \(s_2\le Y_0\). In dimension three one further coordinate in the equality fibre is free.

For a fixed \(t\), take any sequence \(u_j\to t\). For each \(j\) choose both rows at the **same** \(u_j\), with the same instantaneous right-hand side. Require
\[
 \begin{gathered}
 i_{1j},i_{2j}\in\mathcal N_{u_j},\qquad
 0<\alpha_j=-n_{1j}^\top n_{2j}<1,\qquad
 \alpha_j\to1,\quad \sigma_j=\sqrt{1-\alpha_j^2}>0,\\
 v_j=(n_{2j}+\alpha_j n_{1j})/\sigma_j\longrightarrow v,\qquad
 Y_j=(h_{2j}+\alpha_j h_{1j})/\sigma_j\longrightarrow Y\in\mathbb R .
 \end{gathered}
\]
The two rows themselves can arise along different sequences approaching \(u_j\). Include in \(\mathcal A_2(t)\) every closed half-space so obtained,
\[
                            \boxed{v^\top X\le Y .}                 \tag{25}
\]
Allow both orderings and all subsequences. There is no requirement that \(u_j\ne t\). A single exactly opposite pair yields a strip and is excluded from this construction. Define
\[
               T_2(t)=F_1(t)\cap\bigcap_{D\in\mathcal A_2(t)}D ,
\]
with \(T_2(t)=F_1(t)\) for an empty list. We start with the genuine \(F_1(t)\), including all limits that may have lost part of a supporting face.

**Theorem 4.** Under the assumptions above, for every \(\delta\ge0\) the following three statements are equivalent.

1. There is a continuous selection of \(F_0\cap K^\delta\).
2. \(F_2(t)\cap K^\delta(t)\ne\varnothing\) for every \(t\).
3. \(T_2(t)\cap K^\delta(t)\ne\varnothing\) for every \(t\).

In particular,
\[
 \boxed{\displaystyle
       \Delta(r)=\sup_{t\in T}\left[\min_{X\in T_2(t)}g(t,X)\right]_+ .}  \tag{26}
\]
The quantifier over **all times** in the last two statements is essential.

**First inclusions.** The first two statements are equivalent by Appendix A. If \(X\in F_2(t)\), take \(X_j\in F_1(u_j)\) tending to \(X\). Each \(X_j\) satisfies the two chosen rows, hence \(v_j^\top X_j\le Y_j\). Passing to the limit gives (25). Thus
\[
              p_0(t)\in F_2(t)\subseteq T_2(t)\subseteq F_1(t).
\]
In particular \(T_2(t)\) is nonempty, compact and convex. We prove the remaining implication in three steps.

### 5.2. Approximation by two constraints

Fix \(X\in T_2(t)\) and \(u_j\to t\). Since \(X\in F_1(t)\), §1.2 gives
\[
 \epsilon_j=\sup_{D\in\mathcal H_0(u_j)}
                  \operatorname{dist}(X,D)\longrightarrow0.
\]
This controls distance to \(Q_{u_j}\) and to each \(Q_{u_j}\cap H_i(b(u_j))\), since each row has a true limit contained in this cut. In particular the positive parts of all unit-row violations tend uniformly to zero.

Work within \(L_j=\{Z:AZ=b(u_j)\}\), a translate of \(E\). The orthogonal projection of \(X\) onto \(L_j\) moves it by \(o(1)\) and leaves every \(E\)-coordinate unchanged. Indeed \(A\) restricted to \(E^\perp\) has a continuous linear inverse on its range, so the normal displacement tends to zero with \(b(u_j)-b(t)\). For any two rows at \(u_j\) we claim that the distance from \(X\) to their joint half-spaces within \(L_j\) tends to zero, uniformly in the pair. This particular test omits the geometric inequalities.

If the claim fails, choose a sequence of offending pairs. Pass to subsequences in the following cases.

* If \(1+n_1^\top n_2\ge c_*>0\) along the subsequence, moving by \(-\lambda(n_1+n_2)\) reduces both left sides by at least \(c_*\lambda\). Taking the larger positive violation divided by \(c_*\) as \(\lambda\) suffices.
* For exactly opposite normals the two rows describe a nonempty closed interval in one coordinate since \(p_0(u_j)\) satisfies both. Clipping to that interval moves the coordinate by at most the largest positive violation.
* Otherwise we can assume \(0<\alpha_j<1,\ \alpha_j\to1\). We have \(Y_j\ge v_j^\top p_0(u_j)\), so the heights are bounded below. If \([v_j^\top X-Y_j]_+\) stays positive by a fixed amount, the heights are also bounded above along that subsequence. Extracting a convergent subsequence of heights and unit vectors gives (25) violated by \(X\). Thus this positive part tends to zero.

In the last case, using the current pair at \(u_j\), lower \(s_2\) to \(s'_2=\min(s_2,Y_j)\). Now clip \(s_1\) to
\[
           [\,(\sigma_j s'_2-h_{2j})/\alpha_j,\ h_{1j}\,] .
\]
This interval is nonempty by definition of \(Y_j\). The move in \(s_1\) is bounded by the larger of the first positive violation and the second positive violation divided by \(\alpha_j\), since lowering \(s_2\) helps the second row. Keep the remaining coordinate fixed. The total movement tends to zero. This proves the claim.

At any \(u_j\) where all the true limits are ordinary cuts or \(Q_{u_j}\), represent \(F_1(u_j)\) by \(Q_{u_j}\) as **one** constraint and the limiting half-spaces as separate constraints in \(L_j\). This representation holds at every junction by (S). It also holds at a nonjunction if no true limit is a proper subset of its cut. The preceding argument shows that the distance of \(X\) to every intersection of two constraints in this representation tends to zero uniformly. For a pair containing \(Q_{u_j}\) use \(\epsilon_j\). A constraint may be repeated.

### 5.3. A loss outside a line is impossible

Let \(B=\lim_j F_1(u_j)\) be any Hausdorff limit. We show that
\[
           X\notin B \quad\Longrightarrow\quad
                    \dim\operatorname{aff}(B\cup\{X\})\le1 .
\]
Assume the contrary. Choose \(b_1,b_2\in B\) with \(X,b_1,b_2\) noncollinear. All lie in the same equality fibre at \(t\). The triangle they span has a relative interior point \(Z\) outside \(B\), since \(B\) is closed and does not contain \(X\). Let \(\Pi\subset E\) be the two-dimensional space of differences in the triangle. The set
\[
          \Lambda_j=\{W\in L_j:\pi_\Pi W=\pi_\Pi Z\}
\]
is a line since \(E\) has dimension three. Here \(\pi_\Pi\) is orthogonal projection onto \(\Pi\).

We use a simple fact about this projection. If three vertices in a convex subset of \(L_j\) approximate \(X,b_1,b_2\) with errors at most \(e_j\to0\), the subset contains a point of \(\Lambda_j\) approaching \(Z\), uniformly over all such triples. Indeed the projected triangle is nondegenerate for all large \(j\). The barycentric coordinates of \(\pi_\Pi Z\) in it converge uniformly to the three strictly positive coordinates of \(Z\) in the original triangle, by inversion of the two-dimensional edge matrix. Use those coefficients on the unprojected vertices. This proves the fact, including uniformity.

First take a subsequence on which the ordinary representation of §5.2 applies. Each intersection of two constraints contains approximations of the three vertices, uniformly over the constraints. For \(X\) use §5.2, and for \(b_1,b_2\) use convergence of \(F_1(u_j)\) to \(B\). By the projection fact, every pair has a common point on \(\Lambda_j\) within a distance \(r_j\to0\) of \(Z\), with the same \(r_j\) for all pairs. Intersect each constraint with the part of this line in \(\overline B(Z,r_j)\). These compact intervals meet pairwise. Their intersection is nonempty, even for infinitely many intervals, since every left endpoint is at most every right endpoint. We obtain points in \(F_1(u_j)\) tending to \(Z\). This contradicts \(Z\notin B\).

The other possibility, after passing to a subsequence, is that at each \(u_j\) some true limit is strictly smaller than its cut. These times are nonjunctions by (S). All normals at each such time lie on a single line. By §1.4 every proper limit lies in a plane in \(L_j\) perpendicular to that line and passing through \(p_0(u_j)\). Hence the plane, say \(P_j^*\), is the same for **all** these proper limits at that time. Every ordinary row holds throughout \(P_j^*\) because it holds at \(p_0(u_j)\) and its normal is parallel to the others.

Each proper limit separately contains approximations of the triangle vertices, uniformly by \(\epsilon_j\) and \(F_1(u_j)\to B\). The projected vertices are noncollinear for large \(j\), so projection from \(P_j^*\) onto \(\Pi\) has full rank two. Consequently \(P_j^*\cap\Lambda_j\) consists of a single point. The projection fact puts that very point in every proper limit, tending to \(Z\). It belongs to \(Q_{u_j}\) by any one proper limit, and satisfies all ordinary rows. It therefore belongs to \(F_1(u_j)\), again a contradiction. This proves the dimension assertion, with both types of nonjunction covered.

### 5.4. One entry point for all limits

Assume the third statement of Theorem 4 at every time. At a fixed \(t\) choose \(X\in T_2(t)\cap K^\delta(t)\). Every \(B\in\mathcal H_1(t)\) contains \(p_0(t)\) and meets \(K^\delta(t)\). The latter claim uses the assumption at the approaching times, since \(T_2(u)\subseteq F_1(u)\).

If \(p_0(t)\) lies in the enlarged balls it suffices. Otherwise take the first point \(Z_*\) of \([p_0(t),X]\) in \(K^\delta(t)\). Every \(B\) containing \(X\) contains this point. For a \(B\) missing \(X\), §5.3 puts \(p_0(t),X\) and a point \(b_B\in B\cap K^\delta(t)\) on one line. The latter two points must lie on the same side of \(p_0(t)\), since otherwise convexity would put \(p_0(t)\) in the balls. The first entry therefore lies in \([p_0(t),b_B]\subseteq B\). The same \(Z_*\) works for all \(B\). It lies in \(F_2(t)\cap K^\delta(t)\).

This gives the second statement at every time. Taking the least passing \(\delta\) proves (26). The right side passes all tests at equality by the existence of the fibre minima, without any assertion about attainment of its time supremum. \(\square\)

## 6. The number of conditions and the limits of the equivalence

### 6.1. Two additional half-spaces suffice at a fixed enlargement

**Proposition 5.** Under Theorem 4, fix \(\delta\ge0\). If \(F_1(t)\cap K^\delta(t)\) is nonempty and \(T_2(t)\cap K^\delta(t)\) is empty, at most two members of \(\mathcal A_2(t)\), together with \(F_1(t)\cap K^\delta(t)\), certify emptiness. Thus whenever a path fails, a time can be found at which either the first test already fails or at most two further conditions suffice.

**Proof.** If even one finite-height pair occurs, use a defining sequence for it. We have
\[
 h_{2j}+\alpha_j h_{1j}=\sigma_jY_j\to0.
\]
Both \(h_{1j}\) and \(h_{2j}\) are bounded below by evaluation at the continuous common point \(p_0(u_j)\). Hence both are bounded above as well. On a subsequence \(n_{1j}\to n,\ n_{2j}\to-n,\ h_{1j}\to h,\ h_{2j}\to-h\). For any \(X\in F_1(t)\), the bound in §5.2 makes both single-row violations tend to zero. It follows that \(n^\top X=h\) for every such \(X\). The unit vector \(n\) belongs to \(E\), so \(F_1(t)\) lies in an affine plane within the three-dimensional equality fibre.

In that plane count \(F_1(t)\cap K^\delta(t)\) as one compact convex set. A finite list of additional half-spaces already suffices by compactness. In a minimal finite family with empty intersection there are at most three convex sets. To see this, choose for each set a point in all the others. With four or more points an affine dependence splits into positive and negative parts giving two disjoint groups with intersecting convex hulls. For every set one of the two groups omits its exceptional point, so the common hull point belongs to every set, a contradiction. All additional half-spaces contain \(p_0(t)\), which lies in the plane. Thus the compact set must occur in a minimal certificate, leaving room for at most two additional conditions. \(\square\)

The count is for additional inequalities at a given enlargement. It does not count the original ball labels in [C]. We make no uniform choice of the same additional pair for every enlargement.

### 6.2. Sharpness with two alternating caps

In the example of §2 write \(u=\pi_E e_h\) for the projection of the \(h\)-coordinate vector and \(w_i=(e_i-\bar x,0,0,0)\) for the lifted simplex projection. Thus
\[
 u=(0,0,0,1,-1,-1)/3,\qquad
 u^\top X=h-(B+C)/3,\qquad w_i^\top X=x_i-M/3.
\]
At \(t_j\) put \(b_*=\|u\|,\ c_j=\|-u+\varepsilon_j w_{i_j}\|\) and use the left row first. Then
\[
 \begin{aligned}
 n_{1j}&=u/b_*,&
 n_{2j}&=(-u+\varepsilon_j w_{i_j})/c_j,\\
 \alpha_j&=b_*/c_j,&
 \sigma_j&=\varepsilon_j\|w_{i_j}\|/c_j .
 \end{aligned}
\]
The offsets, with all right-hand sides evaluated at \(t_j\), are
\[
 b_* h_{1j}=1-(B+C)/3,\qquad
 c_j h_{2j}=1-m+a\varepsilon_j+(B+C)/3-\varepsilon_j M/3 .
\]
Consequently
\[
 v_j=w_{i_j}/\|w_{i_j}\|,\qquad
 Y_j=(A_j-M(t_j)/3)/\|w_{i_j}\| .
\]
Reversing the order replaces these by \(\sigma_j n_{1j}+\alpha_jv_j\) and \(\sigma_j h_{1j}+\alpha_jY_j\). The finite limits are unchanged.

For \(\theta=0\), only joins tending to zero can give (25). At zero itself the two normals are exactly opposite. The two possible limiting directions of \(v_j\) are distinct. The resulting conditions on \(F_1(0)\) are exactly \(x_1\le1/12\) and \(x_2\le1/12\). Each alone allows the corresponding \(p_i\) with \(h=d=e=1\), at squared distance \(1/6\) from the centre. Together they require squared distance at least \(3/8>1/4\). Thus at \(\delta=0\) both conditions are needed, even though every first-refinement fibre meets the original ball strictly.

### 6.3. Three directions separate the fibres

We next give an example in which there are **no** additional conditions. At one time \(T_2\) still meets the original ball while \(F_2\) misses it. This explains the all-times quantifier in Theorem 4.

Use
\[
 X=(1+u,1-u,1+v,1-v,y,1-y),\qquad
 -1\le u,v\le1,\quad 0\le y\le1 .
\]
The three pair sums are \(2,2,1\), with no extra rows. The centre is \(X(0,0,1)\) and the radius is \(1/2\). Use the same \(t_j=\varepsilon_j=2^{-j}\), \(j\ge4\). For \(m\ge1\) let \(d_{jm}=t_j2^{-m-3}\). On
\[
               (t_j+d_{jm},\,t_j+3d_{jm}/2)
\]
put a tent of height \(d_{jm}\), zero at the endpoints and affine on each half. The closures are disjoint. Cycle through three types according to \(m\) modulo three. Per unit of tent amplitude the cost and allowance are respectively
\[
                 (X_1,1),\quad (X_3,1),\quad
                         (X_2+X_4+\varepsilon_j X_5,2).
\]
Use zero cost and allowance elsewhere. The heights ensure continuity at the joins and at zero. Each cost has original minimum zero. The only junctions are \(t_j\) and zero. The limiting rows at \(t_j\) read
\[
                      u\le0,\qquad v\le0,\qquad
                                u+v\ge\varepsilon_j y .
\]
At zero replace \(\varepsilon_j\) by zero. In \((u,v,y)\) coordinates the respective individual witnesses are
\[
            (-1/8,0,1),\qquad (0,-1/8,1),\qquad (1/8,0,1).
\]
Each has squared distance \(1/32\) from the centre. The first two projected cost norms are \(1/\sqrt2\). For the third the squared normalized slack is at least
\[
        \frac{(1/8-1/16)^2}{1+(1/16)^2/2}=\frac2{513}>\frac1{32^2}.
\]
Thus (S) holds with \(\kappa=1/32\), and the witnesses also give pointwise feasibility. The constant path \((u,v,y)=(0,0,0)\) is a continuous linear selection.

In the orthonormal basis of the kernel given by the three unit pair differences, the normals are
\[
 e_u,\qquad e_v,\qquad
              \frac{-e_u-e_v+\varepsilon_j e_y}{\sqrt{2+\varepsilon_j^2}} .
\]
The distinct pairwise inner products are zero or \(-1/\sqrt{2+\varepsilon_j^2}\), including the limiting case at zero. No pair approaches opposite directions. In particular \(T_2=F_1\).

At a positive junction the three rows force \(u=v=y=0\). At zero the limiting rows give \(u=v=0\) with \(y\) unrestricted in \([0,1]\). One can also approximate any such point directly in the initial fibres by setting \(u=\varepsilon_j y,\ v=0\) on the third pulses and \(u=v=0\) elsewhere. This is a distance test, with no continuity requirement on these approximants. The sequence of positive junctions then reduces the second refinement at zero to the constant path value. In reduced coordinates,
\[
  T_2(0)=F_1(0)=\{(0,0,y):0\le y\le1\},\qquad
                   F_2(0)=\{(0,0,0)\}.
\]
The former contains the ball centre. The latter is at distance \(\sqrt2\) from it. The positive junctions already require this distance and the constant path realizes it everywhere, so \(\Delta=\sqrt2-1/2\). Thus the fibres differ and the ball tests disagree at the specified time \(t=0\). The global tests agree.

## 7. When a static price is valid

### 7.1. Two distinct reductions

If there is no sequence with a finite limiting height in §5.1 at any time, (26) gives
\[
                            \Delta(r)=\sup_t e(t,F_1(t)).
\]
For example it suffices that \(1+n_1^\top n_2\) be bounded below by a strictly positive constant over all pairs at common times with \(-1<n_1^\top n_2<0\). An empty set of pairs satisfies this condition. The angle condition is independent of the right-hand sides. Exact opposites present no problem for it.

For the perturbation test in §8 fix an admissible reference \(r\) satisfying (S). Assume separately that there is a common radius \(\eta_*>0\) such that
\[
 \boxed{\begin{aligned}
 &\text{for every admissible }r'\text{ with }\|r'-r\|_\infty<\eta_*,\\
 &\qquad\Delta(r')=\sup_{t\in T}e(t,G_t(r'(t))).
 \end{aligned}}                                                     \tag{SPrice}
\]
This includes \(r\). A sufficient hypothesis is that throughout this neighbourhood every admissible problem has no finite-height degenerating pair and every individual limiting row has a strict point in its geometric fibre, **including outside the junctions**.

Under (S) at the reference, the same separate ball and row margins persist with a smaller common constant at the junctions for close admissible right-hand sides. Indeed project each witness to the changed fibre. The ball excess increases by at most \(L_Q\|r'-r\|_\infty\) and the normalized row excess by at most \((L_Q+L_P)\|r'-r\|_\infty\). Thus after shrinking the common radius, Theorem 4 applies to each problem, and §1.4 gives \(F_1=G\) at all times. This proves the sufficiency claim. We do not assert that this hypothesis is necessary for upper semicontinuity.

At a nonjunction the static price of an admissible problem is zero. If there are rows, they bound a single coordinate from one or both sides. Their half-lines have a common point by the continuous linear selection. The image of \(Q_t\cap K(t)\) in that coordinate is a compact interval and meets each half-line separately by §1.4. It must meet their common interval, including in the presence of infinitely many rows. With no rows the conclusion follows directly from pointwise feasibility. This argument is about \(G\).

### 7.2. A single direction can hide a smaller true limit

We give the \(\theta=0\) case of [R, §5] to isolate this issue. On \([-1,1]\) use \(x\in\Sigma\) and nonnegative coordinates \(a',d,e\) with
\[
              a'-d=|t|/12,\qquad a'+e=2,\qquad a'\ge1 .
\]
The last inequality is the extra row. Take cost \([-t]_+x_1+[t]_+x_2+a'\), allowance one and the ball of radius \(1/2\) at \((\bar x,1,1,1)\). The equality kernel has dimension three. The component along the auxiliary direction \((1,1,-1)\) is nonzero at every time. Hence the projected cost never vanishes, each time has just one limiting row, and \(G(t)=F_0(t)\). There are no junctions. Condition (S) holds vacuously.

The original minimum is \(|t|/12\). With the extra row, the least auxiliary cost is one. For \(t<0\) put \(i=1\) and for \(t>0\) put \(i=2\). Then
\[
                |t|x_i+(a'-1)\le |t|/12,\qquad a'-1\ge0 .
\]
At nonzero times \(p_i\) with lift \((1,1-|t|/12,1)\) meets the ball at squared distance at most \(1/6+1/144\), and the same lift works with either \(p_i\) at zero. Using \(e_3\) in the simplex supplies a continuous linear selection. Therefore every static price vanishes.

At zero the actual limiting fibres from the two sides impose respectively \(x_1\le1/12\) and \(x_2\le1/12\) with \(a'=1\). Each bound suffices for approximation from its side by the displayed lift. Their intersection has nearest simplex point \(x^*=(1/12,1/12,5/6)\). The path \(x(t)=(1-|t|)x^*+|t|p_i\), with the same lift, is feasible and affine on each closed half. Its largest distance is at zero by convexity and the endpoint bounds. Hence \(\Delta=\sqrt{3/8}-1/2>0\). The static row at zero touches the geometric fibre with no strict point. Absence of the pairs in (25) alone gives no replacement of the true first refinement by \(G\).

### 7.3. A reference-only check can miss jumps

Return to §§2–4 with \(M=1,\ C(t)=2-at\), and replace \(B(t)\) by \(2-\sqrt t/128\). These data lie in (18) and
\[
          A_j=a+\max\left(a,\frac1{128\sqrt{t_j}}\right)\longrightarrow\infty .
\]
The height computation in §6.2 excludes any finite-height addition. The price is zero by (22), and the static formula holds at this reference.

Let \(0<\delta<1\) and take a continuous cutoff \(0\le\chi_\delta\le1\) equal to one on \([0,\delta/2]\) and zero on \([\delta,1]\). Set
\[
                  B_\delta(t)=2-(1-\chi_\delta(t))\sqrt t/128 .
\]
The perturbation is at most \(\sqrt\delta/128\). The caps are at least \(2a\) and eventually equal \(2a\). Thus each problem is admissible and has \(\Delta=\sqrt{3/8}-1/2\), whereas the static prices remain zero. Validity of the static formula at a single reference cannot license its use on a neighbourhood.

### 7.4. Varying only the extra right-hand side

On \([-1,1]\) put
\[
 X=(x,1-x,y,1-y,w,1-w)\ge0,\qquad
            x+y+w\ge\ell,\qquad 11/16\le\ell\le13/16 .
\]
Use cost \([-t]_+x+[t]_+y\), allowance \(|t|/4\), and a single ball of radius \(1/2\) at the point with \((x,y,w)=(1/2,1/2,0)\). In the convention \(HX\le f\) the extra row has \(f=-\ell\). The original minimum is zero on both sides. The left and right rows at the join are respectively \(x\le1/4,\ y\le1/4\). Separate witnesses are \((3/16,10/16,0)\) and its exchange in the first two variables. They obey the extra row even at \(\ell=13/16\) and have squared physical distance
\[
                     2((5/16)^2+(2/16)^2)=29/128<1/4 .
\]
The raw budget slack is \(1/16\) in each tested direction and the projected norms are \(1/\sqrt2\) after removal of the pulse. Since \(29/128<(1/2-1/64)^2\), we can take \(\kappa=1/64\). These tests cover the single rows as well.

At the join a continuous path must have \(w\ge\ell-x-y\ge\ell-1/2>0\). The physical squared distance is
\[
                    2((x-1/2)^2+(y-1/2)^2+w^2).
\]
Under \(x,y\le1/4\), increasing either to its upper bound reduces its deviation and weakens the required lower bound on \(w\). The unique nearest point is \((1/4,1/4,\ell-1/2)\). Its constant path works at every time. We obtain
\[
               \boxed{\Delta(\ell)=
                  \sqrt{\tfrac14+2(\ell-1/2)^2}-\tfrac12 .}
\]
This is strictly increasing on the indicated interval. The equality right-hand sides, cost, allowance and ball are identical throughout. In dimension two [D, (2)] makes the price independent of an admissible change of \(f\) alone. Here the extra right-hand side affects the price even with a fixed angle and separate margins. In fact this example satisfies (SPrice) on a neighbourhood. The same individual witnesses cover the single rows and the junction uniformly in time, so the transfer estimate in §7.1 preserves strictness everywhere for small admissible changes. The two normals are orthogonal.

## 8. Local realization and elimination of the extra right-hand side

### 8.1. Using the same equality data for every direction

Fix an admissible reference \(r\) satisfying (S). For a nonnegative vector \(p\), an allowed direction \(n\) and an instantaneous displacement bound \(q\ge0\), define
\[
 \begin{aligned}
 \mathcal V(p)&=\{d\in E:d_i\le p_i\text{ for all }i\},\\
 D_n(p)&=\max_{d\in\mathcal V(p)} n^\top d
                   =n^\top p-\mu_n(Ap),\\
 e_t(p)&=\max\{\|Ap-b(t)\|_\infty,\ \|[Hp-f(t)]_+\|_\infty\}.
 \end{aligned}
\]
The identity for \(D_n\) follows from \(d=p-X\), a bijection from \(P(Ap)\) to \(\mathcal V(p)\). Thus \(D_n\ge0\) and \(D_n(\lambda p)=\lambda D_n(p)\) for \(\lambda>0\). The number \(e_t(p)\) is the minimum instantaneous displacement to allow \(p\) geometrically, achieved by \((Ap,f(t)\vee Hp)\). Here \(\vee\) is the componentwise maximum.

For \(t\in\mathcal J\) call \((p,q)\) a candidate if
\[
 \begin{aligned}
 &p\ge0,\qquad q\ge0,\qquad \|Ap-b(t)\|_\infty\le q,\qquad
                          Hp\le f(t)+q\mathbf1,\\
 &D_n(p)\le\tau \qquad\big((n,\tau)\in\mathcal N_t\big).
 \end{aligned}                                                       \tag{Cnd}
\]
In the last line every direction uses the same \(Ap\). We are free to choose any
\[
            Hp\le\widehat f,\qquad
            f(t)-q\mathbf1\le\widehat f\le f(t)+q\mathbf1 .
\]
Then \(p\in G_t(Ap,\widehat f)\). Its smallest possible extra right-hand side is
\[
                \boxed{\widehat f_{\min}(p,q)
                         = Hp\vee(f(t)-q\mathbf1).}                  \tag{Min}
\]
If \(H\) is empty all conditions on this block drop out. For any admissible choice in the displayed box, \(\widehat f_{\min}\le\widehat f\), and the offsets \(\mu_n(Ap)+\tau\) do not depend on \(\widehat f\). Hence
\[
 p\in G_t(Ap,\widehat f_{\min})\subseteq G_t(Ap,\widehat f),\qquad
 e(t,G_t(Ap,\widehat f_{\min}))\ge e(t,G_t(Ap,\widehat f)).
\]
This gives a maximizing choice in the extra coordinates for the **static** price at fixed \(p,q\).

It is important to keep \(q\). In §7.4 take \(\ell=11/16\) and let \(p\) have reduced coordinates \((1/4,1/4,5/16)\). Then \(Hp=-13/16\) and \(e_0(p)=0\). Yet every \(0<q\le1/8\) permits \(\widehat f_{\min}=-11/16-q\) with the same \(p\), and the price increases strictly. The loss from setting \(q=e_0(p)\) can be seen even if one optimizes over points while keeping the equality data fixed in this example. For a single extra row and \(Ap=b(0)\), that substitution always gives \(f_{\min}=f(0)\) when \(Hp\le f(0)\), and \(f_{\min}=Hp>f(0)\) otherwise. Neither can tighten the constraint. The constant changes of §7.4 do tighten it. Formula (Min) eliminates \(\widehat f\) as an independent variable while retaining the displacement bound.

### 8.2. Realizing a candidate by continuous data

**Lemma 6.** Under (S) there is an \(\eta_0>0\) common to the junctions. For any \(t\in\mathcal J\), any (Cnd) with \(q<\eta<\eta_0\), and any \(\widehat f\) in the box above, set \(\widehat r=(Ap,\widehat f)\). In any prescribed relative neighbourhood of \(t\) one can support a continuous change to an admissible \(r'\) with
\[
 \|r'-r\|_\infty<\eta,\qquad r'(t)=\widehat r,\qquad p'(t)=p,
\]
where \(p'\) is a continuous selection of the changed linear field. The hypothesis (SPrice) is unnecessary for this lemma.

**Proof.** There exists a single \(\delta_*>0\) such that for each junction \(t\) we can find a relative neighbourhood \(U_t\) with the following property. Its width in time may depend on \(t\). Whenever \(u\in U_t\), \(\|\widetilde r-r(t)\|_\infty<\delta_*\) and \(Q(\widetilde r)\ne\varnothing\), there is a point of \(Q(\widetilde r)\cap K(u)\) satisfying \(c(u)^\top X\le\mu_{c(u)}(\widetilde b)+s(u)\).

Indeed near \(t\) every nonzero projection has \(\tau(u)\ge\kappa/2\). Otherwise compactness of the unit sphere and a bounded subsequence of allowances contradict \(\tau_i\ge\kappa\) in (S). Also, for every sufficiently close such \(u\) there is \(Z\in Q_t\) with
\[
 g(t,Z)\le-3\kappa/4,\qquad
       n(u)^\top Z-\mu_{n(u)}(b(t))\le\tau(u)-3\kappa/4 .
\]
If this fails along a sequence, take a finite limiting pair and its witness in (S) when the allowances have a bounded subsequence. The estimate on \(\mu\) gives a contradiction. If the allowances have no bounded subsequence, they tend to infinity and a witness for any one row at \(t\) works because its normalized excess is bounded. At zero projection take such a witness without a budget test.

Choose \((1+L_Q+L_P)\delta_*<\kappa/8\). Shrink \(U_t\) so that the change in \(g\) is less than \(\kappa/8\) uniformly in space and \(\|r(u)-r(t)\|_\infty<\delta_*/4\). The nearest point of \(Q(\widetilde r)\) to \(Z\) moves by at most \(L_Q\delta_*\). The normalized budget slack decreases by at most \((L_Q+L_P)\delta_*\). This proves the asserted pointwise feasibility with room to spare.

We also need one fixed \(Z\) on a short transition interval. About any \(u_0\in U_t\) with nonzero projection, choose the witness just obtained in \(Q_t\) before transfer. By continuity of \(n,\tau\) there, shorten the interval to retain normalized slack at least \(\kappa/2\) for this fixed \(Z\) at \(b(t)\). Its projection onto every indicated nearby feasible fibre then meets the actual budget. On an interval of identically zero projection any fixed point of \(Q_t\) can be used.

**Realization of equality cases.** Take \(\eta_0=\delta_*/4\). Near \(t\) define
\[
 a_*(u)=
 \begin{cases}
 [D_{n(u)}(p)/\tau(u)-1]_+&\pi_E c(u)\ne0,\\
 0&\pi_E c(u)=0 .
 \end{cases}
\]
At the junction \(a_*(t)=0\), and \(a_*(u)\to0\). Indeed for bounded allowances pass to a finite limiting pair and use (Cnd), continuity of \(\mu\) at the **fixed** right-hand side \(Ap\), and the positive lower bound on \(\tau(u)\). For divergent allowances the numerator stays bounded. The function need not be continuous. Choose strictly decreasing radii \(d_j\downarrow0\) with \(a_*(u)\le2^{-j}\) when \(|u-t|\le d_j\), for \(j\ge1\). Interpolate the values \(2^{1-j}\) at \(d_j\) linearly as a function of \(|u-t|\), putting zero at the origin of this distance coordinate. The result is a continuous local majorant \(\varphi\), since on \([d_{j+1},d_j]\) it is at least \(2^{-j}\).

Use the inner right-hand side and path
\[
                r_*(u)=\frac{\widehat r}{1+\varphi(u)},\qquad
                p_*(u)=\frac{p}{1+\varphi(u)} .
\]
Scale the **entire** right-hand side, including its extra block. This preserves geometric feasibility. Positive homogeneity gives \(D_{n(u)}(p_*(u))\le\tau(u)\) at nonzero projection, so all actual budgets hold. At \(t\) the desired data and point are exact. By \(\|\widehat r-r(t)\|_\infty\le q<\eta\), we can choose a small closed relative interval about \(t\) inside \(U_t\) and the prescribed neighbourhood such that \(\|r_*(u)-r(u)\|_\infty\) is bounded by a number strictly less than \(\eta\) throughout. Both right-hand sides and all interpolants there are within \(\delta_*\) of \(r(t)\).

**Connecting to the reference selection.** On each available side, strictly away from \(t\) within this interval, choose a closed subinterval of positive length with a fixed \(Z\) as above. Nonzero projections either occur arbitrarily near \(t\) on that side or vanish throughout a one-sided neighbourhood. At an endpoint use only the available side. Write \(P_Z(r_1)\) for the nearest point in \(Q(r_1)\) to \(Z\). Divide the subinterval in three parts in order away from \(t\). On each, let \(s_*\) increase continuously from zero to one. With the time argument suppressed, use the following functions.

| Part | Right-hand side \(r'\) | Linear selection \(p'\) |
|---|---|---|
| Inner | \(r_*\) | \((1-s_*)p_*+s_*P_Z(r_*)\) |
| Middle | \((1-s_*)r_*+s_*r\) | \(P_Z(r')\) |
| Outer | \(r\) | \((1-s_*)P_Z(r)+s_*p_0\) |

On the inner and outer parts both endpoints of a mixture satisfy the same instantaneous constraints. In the middle, \((1-s_*)p_*+s_*p_0\) proves nonemptiness of the interpolated geometric fibre. Its budget would involve a new minimum. The projection of \(Z\) meets that budget by the fixed-witness estimate. Projection is continuous by §1.3, and all boundary values match. Use \(r_*,p_*\) nearer the junction and \(r,p_0\) farther out.

The common-radius argument supplies the pointwise ball witnesses wherever the right-hand side has changed. The constructed continuous linear selection can be different from those witnesses. Geometric boundedness and finiteness of the original value follow from the fixed recession cones. This proves admissibility within the open ball, with support as required. There is no assertion that a continuous perturbation realizes a candidate at exactly its minimum instantaneous distance. \(\square\)

## 9. A conditional vertex criterion

### 9.1. The exact local optimization

Assume (S) at the reference and (SPrice) on a common neighbourhood. Write \(\Delta_0=\Delta(r)\) and define for candidates at junctions
\[
 w_t(p,q)=\left[e\big(t,G_t(Ap,\widehat f_{\min}(p,q))\big)-\Delta_0\right]_+.
\]
The candidate point \(p\) lies in the displayed geometric and budget set, so the minimum is well defined. For every \(0<\eta<\min(\eta_0,\eta_*)\),
\[
 \boxed{\displaystyle
 \omega_<(\eta)=\sup_0\{w_t(p,q):
             t\in\mathcal J,\ (p,q)\text{ satisfies (Cnd)},\ q<\eta\}.} \tag{Loc}
\]
Indeed, take any admissible \(r'\) in the open ball and use its continuous linear selection at \(t\) as \(p\). With \(q=\|r'-r\|_\infty\) this is a candidate, since every limiting row of the changed problem holds at \(p\). Formula (Min) can only increase its static price. Nonjunction static prices vanish by §7.1. Taking the supremum in (SPrice) gives one inequality. Conversely Lemma 6 realizes each candidate with exactly the indicated extra block. The static price at that time is a lower bound for the perturbed global price by (SPrice). This proves (Loc), including the case of no junctions.

### 9.2. Finite directions and linear regions

Suppose now that at each junction there are finitely many distinct signed normals. The number may depend on the junction. For each normal retain the smallest allowance. It exists because the set of finite limiting pairs at fixed \(t\) is closed in the unit sphere times \([0,\infty)\), by choosing a diagonal sequence in the definition of the limits. The least allowance implies every weaker row in that direction.

For each retained \(n\) there is a finite list \(\Gamma(n)\) of nonnegative vectors such that
\[
       D_n(p)=\min_{\gamma\ge0,\ \pi_E\gamma=n}\gamma^\top p
                        =\min_{\gamma\in\Gamma(n)}\gamma^\top p .
\]
Each list member is supported on at most three coordinates whose projections onto \(E\) are linearly independent. For the proof, any feasible \(\gamma\) gives \(n^\top d=\gamma^\top d\le\gamma^\top p\) for \(d\in\mathcal V(p)\). Take a maximizer \(d_*\) using §8.1. The cone generated by \(\pi_E e_i\) at the active coordinates \((d_*)_i=p_i\) contains \(n\). Indeed, any conic combination reduces to independent generators by subtracting a suitably signed dependence until a positive coefficient vanishes. The cone is a finite union of closed cones on independent subsets, hence closed.

If \(n\) lay outside, its residual from projection to the cone would have nonpositive scalar product with all the generators and positive scalar product with \(n\). This follows from the minimizing inequality along rays of the cone. A short step in this residual direction would preserve feasibility and increase the objective. Thus the cone contains \(n\), and an independent active representation gives equality. Enumerating independent subsets of at most three projected coordinate vectors and solving for the unique nonnegative coefficients when possible gives the finite list.

Choose \(0<q_0<\min(\eta_0,\eta_*)\). At each junction form closed regions by choosing a minimizing \(\gamma_i\) for every retained direction, imposing
\[
           \gamma_i^\top p\le\gamma^\top p
                         \quad(\gamma\in\Gamma(n_i)).
\]
Also choose for each extra row one of the two affine entries realizing the componentwise maximum in (Min), imposing the corresponding weak inequality. Ties may belong to several regions. Intersect each region with (Cnd) and \(0\le q\le q_0\), using \(\gamma_i^\top p\le\tau_i\) in its last line. Discard empty regions. These are compact polytopes, uniformly bounded over all times. If \(\|p_j\|\to\infty\), normalization in (Cnd) would produce a nonzero \(d\ge0,\ Ad=0,\ Hd\le0\).

On each polytope the quantities \(\mu_{n_i}(Ap)=n_i^\top p-\gamma_i^\top p\) and \(\widehat f_{\min}(p,q)\) are affine. The constraints on \(X\) become
\[
 X\ge0,\quad AX=Ap,\quad HX\le\widehat f_{\min}(p,q),\quad
 n_i^\top X\le n_i^\top p-\gamma_i^\top p+\tau_i .
\]
They define a convex polyhedral graph in \((p,q,X)\). Mixing minimizers at two parameters gives a feasible point at their convex combination. Convexity of \(g(t,\cdot)\), followed by the positive parts, shows \(w_t\) is convex on this polytope. There is a uniform upper bound \(M_*\) on \(w_t\) by using \(X=p\) and the common bounds on \(p\) and the ball data.

### 9.3. Uniform tests on the vertices

Index each vertex \(v=(p_v,q_v)\) by its time and its polytope, and put \(d_v=w_t(p_v,q_v)\). Define \(S(\rho')=\sup(\{0\}\cup\{d_v:q_v\le\rho'\})\) over **all** the indexed vertices.

**Theorem 7.** Under (S), (SPrice) and the finite-direction hypothesis of §9.2,
\[
 \begin{aligned}
 &\Delta\text{ is upper semicontinuous at }r
       \text{ relative to admissible data}
         &&\Longleftrightarrow\quad \lim_{\rho'\downarrow0}S(\rho')=0,\\
 &\omega_<(\eta)=O(\eta^\theta)\quad(\eta\downarrow0)
         &&\Longleftrightarrow\quad d_v=O(q_v^\theta)
                 \quad(q_v\downarrow0),\qquad 0<\theta\le1 .
 \end{aligned}
\]
The vertex estimate uses one constant and one positive cutoff simultaneously for all times, regions and vertices. It concerns upward variation.

**Proof.** At \(q_v=0\) the data equal the reference data, so \(d_v=0\) by (SPrice). Every point of a compact polytope is a convex combination of its vertices. For instance a nonvertex lies inside a segment in its smallest face with endpoints on faces of lower dimension, giving the statement by induction. Write \((p,q)=\sum_v\lambda_v(p_v,q_v)\) within one polytope. Then
\[
       w_t(p,q)\le\sum_v\lambda_v d_v
                           \le S(\rho')+M_* q/\rho' \qquad(\rho'>0).
\]
The total weight on \(q_v>\rho'\) is at most \(q/\rho'\). Apply (Loc) for \(\eta<q_0\), let \(\eta\downarrow0\) and then \(\rho'\downarrow0\). This proves sufficiency for upper semicontinuity. For a power bound extend the vertex estimate from small \(q_v\) to all vertices using \(M_*\). Concavity gives
\[
        w_t(p,q)\le C\sum_v\lambda_v q_v^\theta\le Cq^\theta .
\]
For both converses, every sufficiently small positive \(q_v\) satisfies \(d_v\le\omega_<(2q_v)\) by (Loc). Together with the zero case this proves the claims. \(\square\)

The local realization of the linear data in Lemma 6 holds in the example of §§2–4. In that example (SPrice) fails, and the static price misses the second refinement. Finding an unconditional finite-dimensional vertex test for perturbations that also change the limiting heights in (25) remains open here.

## Appendix A. Why the second refinement suffices for the global ball test

We give a bounded-fibre proof to make the use of [C] explicit. It needs admissibility and kernel dimension three, with no margin assumption (S).

**A dimension estimate.** For \(0\le i\le3\), if \(B\in\mathcal H_i(t)\) and \(F_i(t)\not\subseteq B\), then
\[
                     \dim\operatorname{aff}(F_i(t)\cup B)\le3-i .
\]
For \(i=0\) use the closed graph of \(F_0\) and the equality fibre at \(t\). Suppose \(i\ge1\), write \(F_i(u_j)\to B\), and choose \(X\in F_i(t)\setminus B\). The distance from \(X\) to \(U_j=F_{i-1}(u_j)\) tends to zero, whereas its distance to \(F_i(u_j)\) stays positive. For all large \(j\) some \(B'\in\mathcal H_{i-1}(u_j)\) must therefore fail to contain \(U_j\). By induction each such \(B'\) satisfies
\[
                       \dim\operatorname{aff}(U_j\cup B')\le4-i .
\]
Set \(W=\operatorname{conv}(F_i(t)\cup B)\). For every fixed point of \(W\) the distances to all \(B'\in\mathcal H_{i-1}(u_j)\) tend uniformly to zero. On \(F_i(t)\) use §1.2, on \(B\) use convergence of \(F_i(u_j)\), and then use convexity. This includes \(U_j\) itself by the constant sequence.

Let \(d=\dim\operatorname{aff}W\). Choose \(Z\in\operatorname{relint}W\setminus B\), possible by the closedness of \(B\) and the choice of \(X\). Take a small \(d\)-simplex in \(W\) with barycentre \(Z\). Its vertices are approximated in \(U_j\) with vanishing errors. Affine independence persists, so \(d\le4-i\). In case of equality, \(\Pi_j=\operatorname{aff}U_j\) has dimension \(d\), and every \(B'\) failing to contain \(U_j\) lies in \(\Pi_j\). Project \(Z\) orthogonally to \(Z_j\in\Pi_j\). We have \(Z_j\to Z\) by the simplex approximations. In \(U_j\) and in each of these \(B'\), approximate the same simplex. The barycentric coordinates of \(Z_j\) in each approximating simplex converge uniformly to \(1/(d+1)\), since their edge Gram matrices converge uniformly to the same invertible matrix. These simplices span \(\Pi_j\). Hence \(Z_j\in U_j\) and \(Z_j\in B'\) for every such \(B'\) eventually. All other limits contain \(U_j\). We obtain \(Z_j\in F_i(u_j)\), contradicting \(Z\notin B\). This excludes equality and proves the estimate.

At \(i=3\) a loss would give two distinct points, since \(B\) contains \(p_0(t)\). Thus \(\mathcal R F_3=F_3\). At \(i=2\) every limit failing to contain \(F_2(t)\) is collinear with it. If \(F_2\) meets \(K^\delta\) everywhere, every such limit contains \(p_0(t)\) and a point of \(K^\delta(t)\). Choose \(X\in F_2(t)\cap K^\delta(t)\). The first point of \([p_0(t),X]\) in the enlarged balls belongs to all limits, since in the collinear case the two ball points must be on the same side of \(p_0(t)\) if it is outside. Hence \(F_3\cap K^\delta\) is everywhere nonempty.

**Interchange with the ball family.** For any uniformly bounded compact convex field \(F\) meeting \(K^\delta\) everywhere,
\[
             \mathcal R(F\cap K^\delta)=(\mathcal R F)\cap K^\delta .
\]
Only the reverse inclusion requires proof. Take \(X\) on the right at \(t\) and a sequence \(u_j\to t\). Choose \(X_j\in F(u_j)\) tending to \(X\) and witnesses \(Y_j\in F(u_j)\cap K^\delta(u_j)\). Pass to a subsequence with \(Y_j\to Y\in K^\delta(t)\). If \(Y=X\), use the witnesses. Otherwise for \(0<\lambda<1\) and every label \(i\),
\[
 (R_i(t)+\delta)^2-
      \|(1-\lambda)X+\lambda Y-z_i(t)\|^2
                   \ge\lambda(1-\lambda)\|X-Y\|^2 .
\]
The common strict margin follows by expanding the square. Compactness and joint continuity preserve it for the mixtures of \(X_j,Y_j\) at nearby times. These mixtures lie in \(F(u_j)\). Taking \(\lambda\) arbitrarily small rules out any sequence with distance to the intersection bounded away from zero. This argument uses all labels simultaneously. Applying the identity successively is justified for each step whose preceding cut is everywhere nonempty, including the step of first failure.

**Selecting a path.** The field \(F_3\cap K^\delta\) is now stable, nonempty, compact and convex valued. For such a field each point of a fibre gives a constant approximation on a small relative neighbourhood with any prescribed positive error. Take a finite cover of \(T\) and average these approximations with continuous weights subordinate to it. One can normalize the distances to the complements, using the constant one for a member equal to \(T\). Convexity yields a continuous approximation with error less than one.

Given one with error below \(2^{-j}\), choose field points at every time within \(2^{-j}\) of this approximation. On short neighbourhoods those constant points have error below \(2^{-j-1}\) and are within \(2^{1-j}\) of the preceding approximation. Average again. Summability of the changes gives a uniform limit, which is a selection by closedness. It is a continuous selection of the initial cut. The converse follows from survival of continuous selections. This completes the proof used in §1.2.

## Appendix B. Arithmetic checks and their scope

The independent written checks covered the main construction and the additional limiting inequalities. A second check covered the additions on admissibility, negative shifts, the exact upward variation, the three-direction example, the two qualifications on static prices and the treatment of the extra right-hand side. The following are fresh finite checks for this manuscript. They use rational arithmetic, raw inequalities and squared distances. The grids are specified here to distinguish them from earlier checks whose individual samples were not supplied. They provide tests of the computations. The proofs above handle arbitrary data and limits. The grids below give 70,086 comparisons in all, counting the stated repetitions. Subcounts and the 74 candidates discarded before the last comparison are excluded from this total.

**B.1. The six-coordinate construction.** Use \(j=4,\ldots,15\), \(\varepsilon=2^{-j}\). At each \(t=\varepsilon\) take the 27 triples \(M=1+d_M,\ B=2+d_B,\ C=2-at+d_C\) with each increment in \(\{-\rho,0,\rho\}\). For the first two tests in the table include also \(t=0,1\) with \(\varepsilon=0\) as endpoint bounds. Evaluate squared distances in the six physical coordinates with \(d=B-h,\ e=C-h\). For the test of (20), take \(x=M p_{i_j}\) as in §2.4 and use the squared-distance bound from that section. In the transfer test, list the normalized coordinates in the order \(i_j,3-i_j,3\), with \(w=l/12\) for integers \(0\le l\le12\).

| Test | Comparisons | Result |
|---|---:|---|
| Both individual witnesses at every triple, raw slacks and projected norms | 756 | Raw slack at least \(93/1024\), squared distance at most \(2533/36864\) |
| Interpolated coordinates \(x/M=(v/2,(1-v)/2,1/2)\), \(h=1+\rho w\), with \(v,w\in\{0,1/4,1/2,3/4,1\}\) independently | 9,450 | Nonnegative lifts, squared distance at most \(13163/73728\) |
| Minima over \(h=0,m\) and \(x_i=0,M\) | 324 | Left zero, right \(B-m\) per unit amplitude |
| Interval for \(h\) versus the cap (19), \(x_i=Ml/12,\ 0\le l\le12\) integral | 4,212 | Equivalent in all cases, with 2,283 feasible |
| Formula (20) with the tested coordinate zero | 324 | Right budget and distance bound hold, join matches exactly when the cap is nonnegative |
| Transfer from normalized coordinates \((w,(1-w)/2,(1-w)/2)\), \(w=l/12\), at every nonnegative cap | 3,744 | Mass preserved, tested coordinate becomes \(\min(Mw,A_j)\) |
| Pair offsets in §6.2, both orderings with denominators cleared | 324 | All identities hold |

There were 36 negative caps among the 324 triples at joins. For the last row use \(H_1=b_*h_{1j}\), \(H_2=c_jh_{2j}\) and check
\[
 H_1+H_2=\varepsilon(A_j-M/3),\qquad
 c_j^2H_1+b_*^2H_2=\varepsilon^2\|w_{i_j}\|^2H_1+b_*^2(H_1+H_2).
\]
For each of the twelve indices and \(\theta=i\rho/8\), \(-8\le i\le8\) integral, the 204 checks of the join cap, strict point and midpoint slack in §2.5 passed. The 96 fixed-negative cases also passed the common-slack and distance tests.

**B.2. The range.** Use \(\xi=i\rho/8\) for \(1\le i\le8\) and \(\lambda=(1+\xi)l/48\) for \(0\le l\le16\), with integer indices. Use the first \(J\ge4\) with \(2^{-J}\le\xi\). The 408 checks at \(J-1,J,J+4\) give the asserted bound on the perturbation, nonnegative caps and the exact tail value. All 136 predicted squared distances agree with the lifted nearest points, including the two parameter endpoints. On the \(9\)-by-\(9\) grid \(x_1=\lambda h/8,\ x_2=\lambda k/8\), \(0\le h,k\le8\) integral, take \(x_3=M-x_1-x_2\). All 11,016 squared differences agree with
\[
    2(M-3\lambda)(v_1+v_2)+v_1^2+v_2^2+(v_1+v_2)^2,\qquad
                                 v_i=\lambda-x_i .
\]
They are nonnegative. For the exact limiting jumps the three square roots have factors \(1/3,7/24,1/4\) after division by \(\sqrt6\). Their differences from the last factor are \(1/12\) and \(1/24\).

**B.3. The additional examples.** For §6.3 use the twelve \(\varepsilon\)'s and zero. With \(u,v\) in eighths from \(-1\) to one and \(y\) in eighths from zero to one, the three inequalities were equivalent to \(u=v=0,\ \varepsilon y=0\) in all 33,813 tests. All 39 individual-witness checks gave squared distance \(1/32\) and squared normalized slack at least \(2/513\).

For §7.4 take \(\ell=11/16+i/128\), \(0\le i\le16\) integral. The two separate witnesses passed 34 tests. Take \(x,y\) in steps of \(1/32\) from zero to \(1/4\) and \(w=\ell-x-y\) or \(1\). All 2,754 comparisons confirmed the lower bound and its equality case.

For (Min) put \(f=-11/16,\ q=i/128,\ x=y=1/4\) and \(w=k/32\) for \(0\le k\le32\) integral. Of the 561 candidates, 74 fail \(Hp\le f+q\). For each remaining candidate compare the minimum right-hand side with the five equally spaced values from that minimum to \(f+q\), including both endpoints. All 2,435 comparisons gave the required order of right-hand sides and of the squared nearest distances. The same distance calculation as in §7.4 applies here since the tested lower bounds on \(x+y+w\) lie between \(9/16\) and \(13/16\). All 17 fixed-\(p\) checks with \(w=5/16\) gave the claimed value of (Min), with strict price increase for \(q>0\). Counts include repeated points at degenerate grid endpoints.

## Appendix C. Companion notes and editions

Line numbers and SHA-256 digests refer to the linked editions. Counts include the final line feed.

| Key and file | Bytes | LF | SHA-256 |
|---|---:|---:|---|
| [L] [Sampling the global enlargement for compact families of moving balls](03-sampling-the-global-enlargement-for-compact-ball-families.md) | 49,929 | 478 | `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107` |
| [C] [Finite witnesses for compact families of moving balls in continuous LP corrections](03-finite-witnesses-for-compact-families-of-moving-balls.md) | 43,558 | 391 | `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d` |
| [R] [How right-hand sides and budgets affect the global enlargement in continuous LP corrections](03-right-hand-side-and-budget-perturbations-of-the-global-enlargement.md) | 51,832 | 542 | `0da81ba46a4a7bcbcdd14c1d05e9e1e6f80604a48fcbc339aba95d6d63d069c2` |
| [D] [Upper semicontinuity and stability rates for the global enlargement at two-direction junctions](03-upper-semicontinuity-and-stability-rates-at-two-direction-junctions.md) | 58,457 | 681 | `e48aaa6082533b42e06d71712b6a54533a8255d1e8a4a4c0650dba10b92bf174` |
| [M] [Local realization and stability of the global enlargement at multidirectional budget junctions](03-local-realization-and-stability-at-multidirectional-budget-junctions.md) | 68,169 | 708 | `9e521d0c39ece909524315982f96d4697306a5e19726c5cdcea60864c0a7813e` |

* [L], lines 13–48, 107–130 and 292–327, supplies the setting, fixed-matrix transfer and an earlier accumulation example.
* [C], lines 48–63, 99–123, 137–169 and 212–234, gives the depth and finite-label results, simultaneous repair, actual Hausdorff limits, dimension estimate and global enlargement formula.
* [R], lines 156–183, 231–317 and 319–355, gives the earlier right-hand side constructions, including the extra-row shift.
* [D], lines 91–187 and 193–276, treats the planar first refinement, nonparallel wedges and the geometry of nearly opposite normals. The limiting pairs in §5 of the present paper are taken within a single problem at nearby times.
* [M], lines 11–65, 157–273 and 275–362, gives the componentwise perturbation norm, individual margins, local realization and the planar vertex argument.

The scope of the written checks is stated at the beginning of this note.
