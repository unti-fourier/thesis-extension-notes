# How right-hand sides and budgets affect the global enlargement in continuous LP corrections

**Research note (WIP).** The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

We ask how much the radii of a family of moving balls must increase before a linear programme admits a continuous solution within budget. The cost curve is fixed across problems. We perturb the right-hand sides or the allowance above the original LP value. In kernel dimension two the required enlargement is lower semicontinuous in the right-hand sides. In dimension three we construct a family in which every uniform neighbourhood of every member realizes the same nondegenerate closed interval of enlargements. Only the right-hand side of one equality varies. The Hausdorff distance between the initial linear budget sets is at most the change in that right-hand side.

The distinction is between restrictions visible at one refinement and restrictions that accumulate from other times. We also give two quantitative transfer results. One uses a continuous choice of target optimizers. The other uses finitely many limiting normals and applies to the successive refinements themselves. For changes of the allowance alone we compute the supremum of the enlargement in every open uniform neighbourhood.

## 1. Fixed data, admissibility and the value being perturbed

Let \(T\) be a nondegenerate compact real interval. Work in Euclidean spaces. Fix finite real matrices \(A,H\) of arbitrary rank, a continuous cost \(c:T\to\mathbb R^n\), and a nonempty compact Hausdorff space \(I\). The centres \(z:T\times I\to\mathbb R^n\) and nonnegative radii \(R:T\times I\to[0,\infty)\) are jointly continuous and fixed. The matrix \(H\) may have no rows. Write
\[
\begin{aligned}
 P_t&=\{x\in\mathbb R^n:x\ge0,\ Ax=b(t)\},&
 Q_t&=P_t\cap\{x:Hx\le f(t)\},\\
 V(t)&=\min_{x\in P_t} c(t)^\top x,&
 U(t)&=\min_{x\in Q_t} c(t)^\top x,\\
 \beta(t)&=V(t)+s(t),&
 F_0(t)&=Q_t\cap\{x:c(t)^\top x\le\beta(t)\},\\
 g(t,x)&=\max_{a\in I}\big(\|x-z(t,a)\|-R(t,a)\big),&
 K^\delta(t)&=\{x:g(t,x)\le\delta\},\qquad K(t)=K^0(t).
\end{aligned}
\]
Here \(\delta\ge0\) is the same additive increase for every radius and every time. Write \(r=(b,f)\), \(L_0=\ker A\), \(k=\dim L_0\) and \([v]_+=\max(0,v)\). We use the supremum of the pointwise Euclidean norm for curves, including the stacked curve \(r\).

Every problem under comparison satisfies the following assumptions.

1. The data \(b,f,s\) are continuous with \(s\ge0\). Each \(P_t\) is nonempty with finite objective infimum. We work in the bounded case, with all \(P_t\) for the problems being compared contained in one bounded set.
2. At every time, \(F_0(t)\cap K(t)\ne\varnothing\). A single point must meet all the balls at that time.
3. The linear budget field \(F_0\) has a continuous selection on all of \(T\).

Call such data admissible. Semicontinuity and neighbourhoods are relative to the indicated admissible class. A continuous selection of the linear field need not meet the balls. The **effective allowance** on \(Q_t\) is
\[
             \eta(t)=\beta(t)-U(t)=s(t)-(U(t)-V(t))\ge0 .
\]
With no extra rows, \(\eta=s\). With extra rows, even a fixed positive constant \(s\) can leave zero effective allowance. We always compute \(V\) before imposing the extra rows and balls, and keep \(\beta\) unchanged when the radii increase.

For \(i\ge0\) define
\[
 F_{i+1}(t)=\{x\in F_i(t):\operatorname{dist}(x,F_i(v))\to0
                        \text{ as }v\to t\text{ in }T\},\qquad S(t)=F_k(t).
\]
All neighbourhoods and limits are relative to \(T\). Every continuous selection of \(F_0\) survives every refinement. The fibres of each \(F_i\) are nonempty compact convex sets. For a nonempty compact set \(B\) put
\[
 e(t,B)=\left[\min_{x\in B}g(t,x)\right]_+,\qquad w(t)=e(t,S(t)).
\]
By [C, Corollary 2, (19)] in the notation of [L, (1)–(3)], \(S\) is stable, \(w\) is upper semicontinuous, and
\[
 \Delta=\min\{\delta\ge0:F_0\cap K^\delta
                 \text{ has a continuous selection on }T\}
       =\max_{t\in T}w(t).
\]
An intersection of fields here and below is taken at each time. The least enlargement is attained. We write \(\Delta(r,s)\) or suppress fixed arguments. The function \(g\) is continuous and 1-Lipschitz in \(x\), so the difference of two values of \(e(t,\cdot)\) is bounded by the Hausdorff distance \(d_H\) of their arguments.

We use two elementary consequences of the fixed rows. Hoffman's bound for a fixed finite system of inequalities estimates distance to any nonempty solution set by a constant times the norm of the positive violations. Equalities can be written in both signs. Applying the bound in both directions gives Hausdorff continuity of \(P_t,Q_t\) under changes of their right-hand sides. The same argument gives a uniform Lipschitz estimate for the minimum of any fixed unit linear form on \(P_t\). Thus \(V,U\) are continuous in time under our common bound. In §7 we also use continuity of the minimum after imposing the balls.

**Location of a positive excess.** If \(\beta(t)>U(t)\), the inequality remains strict on a neighbourhood. At any point of this neighbourhood, mix an arbitrary budget-feasible point by an arbitrarily small positive amount towards a minimizer on \(Q\). The resulting strict inequality persists when the point is moved into nearby \(Q\)-fibres by the fixed-row bound. This proves \(F_1=F_0\) throughout the neighbourhood. Refinements are local, so all later rounds agree there as well. Consequently \(w(t)>0\) requires \(\beta(t)=U(t)\). By pointwise feasibility \(\beta(t)\) then also equals the minimum on \(Q_t\cap K(t)\).

The conclusions for a fixed \(s\) can be summarized as follows.

| Kernel dimension | Behaviour under uniform changes of \(b,f\) |
|---|---|
| \(k\le1\) | The enlargement is always zero. |
| \(k=2\) | It is lower semicontinuous. Upper semicontinuity can fail. |
| \(k\ge3\) | Both semicontinuities can fail at the same problem. |

The examples for the last two rows have no extra rows, \(V\equiv0\) and one fixed ball. The assertions concern the least enlargement for continuous paths.

## 2. Lower semicontinuity through kernel dimension two

**Theorem 1.** Fix \(s\) in addition to the fixed data of §1. If \(k\le2\) and \(r_n\to r\) uniformly through admissible problems with admissible limit, then
\[
                  \Delta(r,s)\le\liminf_n\Delta(r_n,s).
\]
This includes perturbations of the extra rows' right-hand sides. For \(k\le1\), \(\Delta=0\).

### 2.1. Reduction to the first refinement

For \(k\le2\) we claim
\[
            \Delta=\Delta_1:=\sup_{t\in T} e(t,F_1(t)).              \tag{1}
\]
Every continuous correction survives the first linear refinement, so \(\Delta_1\le\Delta\). If \(\Delta>0\), apply [C, Theorem 1] to the family already enlarged by any \(0\le\delta<\Delta\). It is pointwise feasible and has no continuous correction. Write \(\ell\) for its first empty round and \(r_\delta\) for its maximum initial affine dimension at a first loss, as in [C, (5)]. This rank concerns the enlarged problem. A witness \(J\) of failure at that round cannot be empty, since a continuous selection of the linear budget field survives. Hence
\[
                   1\le |J|\le r_\delta-\ell\le k-\ell,
                   \qquad \ell\ge1 .
\]
For \(k\le1\) this is impossible. For \(k=2\) we have \(\ell=1\). At a failing time \(t\), [C, (12)] gives \(F_1(t)\cap K^\delta(t)=\varnothing\), so \(e(t,F_1(t))>\delta\) by compactness. Let \(\delta\) increase to \(\Delta\). This proves (1), including the zero case. We have used a supremum. Section 3 gives an example where no first-round value attains it.

### 2.2. Limiting cuts with common normals

Set \(d(v)=\pi_{L_0}c(v)\), with \(\pi\) denoting orthogonal projection. Let \(\mathcal D(t)\) consist of all finite limits
\[
 (a,\lambda)=\lim_j
       \left(\frac{d(v_j)}{\|d(v_j)\|},\frac{s(v_j)}{\|d(v_j)\|}\right),
 \qquad v_j\in T,\quad v_j\to t,\quad d(v_j)\ne0 .
\]
Constant sequences are allowed. For a unit vector \(a\) write \(V_t(a)=\min_{x\in P_t}a^\top x\). Define
\[
 G(t)=Q_t\cap
     \bigcap_{(a,\lambda)\in\mathcal D(t)}
              \{x:a^\top x\le V_t(a)+\lambda\}.                    \tag{2}
\]
The empty list of cuts leaves \(Q_t\). The pairs in \(\mathcal D(t)\) are common to all right-hand sides at the given cost and allowance. Only the offsets in (2) and the underlying \(Q_t\) change. The minimum in each offset is over the original \(P_t\), even with extra rows.

**Lemma 2.** If \(k\le2\), for every \(t\in T\) and \(\delta\ge0\),
\[
 F_1(t)\cap K^\delta(t)\ne\varnothing
       \quad\Longleftrightarrow\quad
 G(t)\cap K^\delta(t)\ne\varnothing .                               \tag{3}
\]

*Proof.* Fix \(t\) and a continuous linear-budget selection \(p\). Write \(p_*=p(t)\). Consider every Hausdorff limit \(B\) of \(F_0(v_j)\) along \(v_j\to t\). Every sequence of nonempty compact fibres has a Hausdorff convergent subsequence in the common compact ball. Each \(B\) contains \(p_*\) and meets \(K(t)\), by taking limits of simultaneous witnesses and using the closed graph of \(K\). The intersection of all \(B\) is \(F_1(t)\) by the distance test [C, (14)]. The constant sequence includes the condition at \(t\) itself.

On \(Ax=b(v)\) the component \(c(v)-d(v)\) adds the same constant to every objective value, including the minimum on \(P_v\). If \(d(v)\ne0\), the budget cut on \(Q_v\) therefore has unit normal \(d(v)/\|d(v)\|\) and offset \(V_v(d(v)/\|d(v)\|)+s(v)/\|d(v)\|\).

Pass to further subsequences while retaining \(B\).

* If \(d(v_j)=0\) **identically along the subsequence**, then \(F_0(v_j)=Q_{v_j}\) there and \(B=Q_t\). The equality \(d(t)=0\) alone does not suffice. The same full limit follows along a nonzero subsequence with \(s(v_j)/\|d(v_j)\|\to+\infty\), by uniform boundedness.
* Otherwise take a nonzero subsequence with a finite limiting pair \((a,\lambda)\). The minima in the offsets converge by Hausdorff convergence of \(P_{v_j}\) and boundedness. Consequently
  \[
          B\subseteq D:=Q_t\cap\{x:a^\top x\le V_t(a)+\lambda\}.
  \]
  If \(D\) contains a strict point of the inequality, approach any boundary point from that strict point by convex combinations. Each fixed strict combination can be approximated in \(Q_{v_j}\) with the strict inequality preserved eventually. Thus \(B=D\).
* In the remaining case \(D\) is a minimizing face of \(Q_t\) in a level hyperplane of \(a\). Since \(a\in L_0\) has norm one, that hyperplane cuts the affine solution space of \(Ax=b(t)\) in dimension \(k-1\). In particular \(\dim\operatorname{aff}D\le1\) whenever this case occurs.

For every pair in (2) take a defining sequence and then a Hausdorff convergent subsequence. The inclusion just proved gives \(F_1(t)\subseteq G(t)\).

Conversely take \(x\in G(t)\cap K^\delta(t)\). If \(p_*\in K^\delta(t)\), it already works. Otherwise let \(y\) be the first point of \([p_*,x]\) in the closed convex set \(K^\delta(t)\). For any full limit or any \(B=D\), the segment lies in \(B\). For a proper inclusion \(B\subsetneq D\), choose \(b_B\in B\cap K(t)\). The distinct points \(p_*,x\) and the point \(b_B\) lie on one line in \(D\). If \(b_B\) were on the opposite side of \(p_*\) from \(x\), convexity of \(K^\delta(t)\) would put \(p_*\) in it. Thus \(y\in[p_*,b_B]\subseteq B\). The same \(y\) belongs to every limit. This proves (3). \(\square\)

Combining (1) with (3) for all \(\delta\) gives
\[
                 \Delta=\sup_{t\in T}e(t,G(t)).                      \tag{4}
\]
The conclusion concerns the intersection tests for all radii. No equality of the two linear sets is required.

*Proof of Theorem 1.* At fixed \(t\), suppose \(x_n\in G_n(t)\) and \(x_n\to x\). The limiting equalities and inequalities put \(x\) in \(Q_t\). For each fixed pair in (2), the offset converges, so \(x\) satisfies every limiting cut. Choose minimizers along a subsequence realizing the lower limit of \(e(t,G_n(t))\), then a convergent subsequence in the common compact ball. This proves lower semicontinuity of each term in (4). The supremum of these lower semicontinuous functions is lower semicontinuous. \(\square\)

### 2.3. Finitely many normals and certificates with two cuts

We use the location theorem [L, Theorem 1, (4)–(6)]. Let
\[
 \mathcal L=\left\{L_0\cap\bigcap_{i\in B}\ker H_i
                         \cap\bigcap_{j\in N}\{v:v_j=0\}\right\}_{B,N},
\]
where \(B,N\) run over all subsets of row and coordinate indices. A time is exceptional if for some \(L\in\mathcal L\) the lines spanned by nonzero \(\pi_L c(v)\) have at least two distinct limits as \(v\to t\). Opposite unit vectors give the same line. Write \(\mathcal B\) for this set of times and \(E=\overline{\mathcal B}\). These sets depend only on \(A,H,c\). Outside \(E\), \(S=F_1\) and \(w=0\). Thus in (4) it suffices to take the supremum over \(E\) with zero included.

First, suppose \(k\le2\) and only finitely many unit normals \(a\) occur among all the pairs in (2) at times in \(E\). For each normal present at a time, replace its offsets by their infimum. The contribution of the normalized allowances to this infimum is the same in the two problems. The change of each cost offset is bounded by a fixed constant times \(\|b'-b\|_\infty\). The set of rows used at that time is the same for both problems. A maximum of Hoffman constants over the finitely many possible row lists now bounds \(d_H(G(t),G'(t))\) uniformly on \(E\). Hence
\[
 |\Delta'-\Delta|\le C_2(\|b'-b\|_\infty+\|f'-f\|_\infty).
\]
This applies, in particular, to a cost on a finite partition whose pieces extend analytically to neighbourhoods of their respective closed intervals and match at the joins. By [L, Corollary 3] only finitely many joins can be exceptional, and each side contributes at most one limiting unit vector per projection there.

Second, for \(k\le2\) the term \(e(t,G(t))\) equals the supremum of the corresponding terms obtained by imposing at most two of the cuts in (2), including the option of no cuts. Indeed, if \(G(t)\) misses \(K^\delta(t)\), compactness of \(Q_t\cap K^\delta(t)\) reduces the failure to finitely many cuts. Apply Helly's theorem in the affine solution space of dimension \(k\), counting \(Q_t\cap K^\delta(t)\) as one convex set. The halfspaces alone contain the value \(p(t)\) of any continuous selection of \(F_0\), so this convex set must occur and at most two halfspaces remain. Test all \(\delta\) strictly below the positive excess. The reverse bound follows from inclusion. This counts limiting cost inequalities. The witnesses in [C] count ball labels.

## 3. An obstruction that moves with the right-hand side in kernel dimension two

### 3.1. The common construction

Use \(T=[0,1]\), \(t_j=2^{-j-2}\) and \(I_j=[3t_j/4,5t_j/4]\) for \(j=1,2,\ldots\). These closed intervals are disjoint. On each of the two halves of \(I_j\) take a piecewise affine tent, zero at both ends of the half and of height \(t_j/8\) at its midpoint. Denote the function obtained by these tents and zero elsewhere by \(\phi\). It is continuous, including at zero.

Write \(\Sigma_m=\{x\in\mathbb R^m:x\ge0,\ \sum_i x_i=1\}\), with vertices \(e_i\). For \(m=2\) or \(3\), take \(x\in\Sigma_m\) and \(y_+,y_-\ge0\) with
\[
 \sum_i x_i=1,\qquad y_++y_-=2-u(t),\qquad 0\le u(t)\le1/8.         \tag{5}
\]
Only the continuous function \(u\) varies. There are no extra rows. The two equalities have independent rows and \(k=m\). For indices \(i_j\) fixed in each example set \(s=\phi\) and
\[
 c(t)^\top(x,y)=
 \begin{cases}
 \phi(t)y_+ & 3t_j/4<t<t_j,\\
 \phi(t)(y_-+t_jx_{i_j}) & t_j<t<5t_j/4,\\
 0 & \text{elsewhere}.
 \end{cases}
\]
The cost curve is continuous. On the left choose \(y_+=0\) for minimization, and on the right choose \(y_-=0,\ x_{i_j}=0\). Thus \(V=U=0\) and \(\beta=s=\phi\) for the whole family. The inequalities inside the two open halves are respectively \(y_+\le1\) and \(y_-+t_jx_{i_j}\le1\).

At the join \(t_j\) the cost vanishes. The first refinement imposes both one-sided inequalities on (5) at \(u_j=u(t_j)\). Each side has fixed rows after division by \(\phi\), so every point satisfying the limiting side inequality can be approached from that side by fixed-row transfer. The limiting side systems are nonempty, for instance with \(x_{i_j}=0,\ y=(1,1-u_j)\). Adding the inequalities, and conversely using \(y=(1,1-u_j)\), gives the exact projection
\[
  x\in\operatorname{proj}_x F_1(t_j)
       \quad\Longleftrightarrow\quad x\in\Sigma_m,\quad
                 t_jx_{i_j}\le u_j .                               \tag{6}
\]
Only the adjacent side inequality survives at an outer endpoint of \(I_j\). At every other positive time the linear field is locally given by fixed rows with continuous right-hand sides. This also explains why the zero cost at a join cannot by itself remove the limiting restrictions in (3).

### 3.2. Failure of upper semicontinuity

Let \(m=2,\ i_j=1\) for all \(j\), and use the single ball with centre \(z=(1,0,1,1)\) and radius \(1/2\). For every \(u\), a pointwise witness has \(x=e_1\). On each open right half take
\[
           y_+=1+[t_j-u(t)]_+,\qquad
           y_-=1-\max(t_j,u(t)).
\]
Elsewhere take \(y=(1,1-u(t))\). The distance to \(z\) is at most \(\sqrt2/8\). A continuous selection of the linear field is \(x=e_2,\ y=(1,1-u(t))\).

For the baseline \(u(t)=\min(t,1/8)\), the inequality \(u(t)\ge t_j\) holds throughout each right half. Thus \(x=e_1,\ y=(1,1-u(t))\) gives \(\Delta(u)=0\).

Let \(\chi_n\) be the tent on all of \(I_n\), zero outside and at the outer endpoints, affine on each half and equal to one at \(t_n\). Set \(u^{(n)}=u(1-\chi_n)\). Then \(\|u^{(n)}-u\|_\infty\le5t_n/4\to0\). At \(t_n\), (6) forces \(x=e_2\), and both one-sided inequalities force \(y=(1,1)\). This gives a lower bound of \(\sqrt2-1/2\). For the upper bound use the continuous path
\[
             x=(1-\chi_n,\chi_n),\qquad y=(1,1-u^{(n)}).
\]
On the right half of \(I_n\) the required inequality is \(t_n(1-\chi_n)\le u^{(n)}\), and the other right halves are unchanged. The squared distance is
\[
           2\chi_n^2+u^2(1-\chi_n)^2\le2 .
\]
It follows that \(\Delta(u^{(n)})=\sqrt2-1/2\) for every \(n\). Each perturbation vanishes in a neighbourhood of zero that depends on \(n\). The time causing the obstruction moves with \(n\).

### 3.3. Why the first round uses a supremum

For all continuous \(u\) in (5) with \(m=2\) and the preceding choice of indices and ball,
\[
 \Delta(u)=\sup_{j\ge1}
       \left[\sqrt{2[1-u_j/t_j]_+^2+u_j^2}-\tfrac12\right]_+ .       \tag{7}
\]
At positive times other than the joins, the pointwise witnesses of §3.2, using the adjacent one-sided value at an outer endpoint, give a point of \(F_1\) in the ball. At zero those witnesses converge to \((e_1,1,1-u(0))\) along every approach. Thus this point also belongs to \(F_1(0)\).

At a join put \(a=u_j/t_j\), \(h=1-y_+\). The exact constraints are
\[
  0\le x_1\le\min(1,a),\qquad 0\le h\le t_j(a-x_1).
\]
In these coordinates the squared distance is \(D^2=2(1-x_1)^2+h^2+(u_j-h)^2\). If \(a<3/4\),
\[
\begin{aligned}
 D^2-2(1-a)^2-u_j^2
 &=2(a-x_1)(2-a-x_1)-2u_jh+2h^2\\
 &\ge2(a-x_1)(2-a-x_1-u_jt_j)\ge0 .
\end{aligned}
\]
Equality is possible at \(x_1=a,\ h=0\). For \(a\ge3/4\), the choice \(x_1=\min(1,a),\ h=0\) has squared distance at most \(1/8+1/64<1/4\). It gives the correct zero excess without any assertion that it minimizes the distance in that range. Formula (1) proves (7).

Take \(u(t)=\min(t^2,1/8)\). At each join the radicand in (7) is \(2(1-t_j)^2+t_j^4<2\), tending to \(2\). Hence the supremum is \(\sqrt2-1/2\), never attained there. It is also missed at every other time in the first round. The same nonattainment holds for (4) by (3). At the second round, \(x_1\le t_j\) along the joins by (6), forcing \(x=e_2\) at zero. The two families of half-intervals force \(y=(1,1)\) there. This explains attainment in the stabilized formula of §1.

## 4. A full interval of values in kernel dimension three

Use (5) with \(m=3\), \(i_j=1\) for odd \(j\) and \(i_j=2\) for even \(j\). Impose \(u(0)=0\). The centre and radius of the single ball are
\[
         z=(\bar x,1,1),\qquad \bar x=(1/3,1/3,1/3),\qquad R=1/2 .
\]
Let \(p_i\) have coordinate \(i\) equal to zero and the other two coordinates equal to \(1/2\). On \(I_j\), \(x=p_{i_j},\ y=(1,1-u(t))\) meets both side conditions and has squared distance at most \(1/6+1/64<1/4\). In the gaps and at zero one may use \(\bar x\) with the same \(y\). Pointwise simultaneous feasibility thus has a uniform strict ball margin. The linear field admits the continuous selection \(x=e_3,\ y=(1,1-u(t))\).

### 4.1. Exactly what survives at zero

Define
\[
 a_i=\min\left(1,\liminf_{\substack{j\to\infty\\ i_j=i}}
                      \frac{u(t_j)}{t_j}\right)\quad(i=1,2),
 \qquad C_u=\{x\in\Sigma_3:x_1\le a_1,\ x_2\le a_2\}.
\]
An infinite lower limit gives \(a_i=1\).

**Theorem 3.** In this family
\[
 \begin{aligned}
 F_1(0)&=\Sigma_3\times\{(1,1)\},\\
 F_2(0)&=S(0)=C_u\times\{(1,1)\},\\
 \Delta(u)&=\left[\operatorname{dist}(\bar x,C_u)-\tfrac12\right]_+ .
 \end{aligned}                                                      \tag{8}
\]
Every \(x^*\in C_u\) can be realized at zero by a continuous linear-budget selection. Such a selection can meet the ball with radius \(\max(1/2,\|x^*-\bar x\|)\) throughout \(T\).

*Proof.* Approaching zero through the two kinds of half-intervals forces \(y_+\le1,\ y_-\le1\) in the first round. Their sum is two. For any fixed \(x\in\Sigma_3\), use \(y_+=1\) except on the open right halves, where we use
\[
        y_+=1+[t_jx_{i_j}-u(t)]_+,\qquad y_-=2-u(t)-y_+ .
\]
Complete \(y_-\) by the same equality at all times. These points of \(F_0(t)\) tend to \((x,1,1)\). They need not agree across positive joins in this first test. For the second round, approach through the two subsequences of joins in (6). Approximation from \(F_1(t_j)\) requires \(x_i\le a_i\) for both indices. The same restrictions apply to the value at zero of any continuous correction.

For the converse fix \(x^*\in C_u\). On \(I_j\) take a constant \(x^{(j)}\) obtained from \(x^*\) by moving
\[
                    [x^*_{i_j}-u(t_j)/t_j]_+
\]
from coordinate \(i_j\) to coordinate 3. This quantity tends to zero on each parity by the definition of the lower limit. Keep \(y_+=1\) on the left, and on the right take
\[
       y_+=1+[t_jx^{(j)}_{i_j}-u(t)]_+,\qquad y_-=2-u(t)-y_+ .
\]
The formulas agree at \(t_j\) by construction and extend to the outer endpoints from within \(I_j\). In each intervening gap interpolate \(x\) and \(y_+-1\) affinely between the endpoint values. Always recover \(y_-\) from (5). To the right of \(I_1\) keep \(x\) and \(y_+-1\) constant at their adjacent values. This preserves nonnegativity since \(0\le y_+-1\le1/8\) and \(u\le1/8\). On the gaps the cost is zero. We obtain a continuous selection \(P\) of \(F_0\) extending to \(P(0)=(x^*,1,1)\). Such a selection survives every round, proving the two field equalities in (8).

To reach the claimed radius, construct a comparison path \(B\) on \(t>0\) using \(x=p_{i_j}\) on \(I_j\), affine interpolation of \(x\) in the gaps, constant continuation on the right, and \(y=(1,1-u(t))\) everywhere. It is continuous for \(t>0\) and satisfies
\[
       \|B(t)-z\|\le R_0:=\sqrt{1/6+1/64}<R .
\]
Indeed the squared distance of its simplex coordinate from \(\bar x\) is at most \(1/6\) by convexity. At any positive time this path is a local continuous selection, so its value survives every linear refinement there. Thus \(w(t)=0\) for \(t>0\), and the first round at zero also meets the original ball. Any positive enlargement in (8) is forced at zero starting in the second round.

To attain the required radius on the whole interval, set
\[
 D=\max(R,\|x^*-\bar x\|),\qquad
 e_t=[\|P(t)-z\|-D]_+,\qquad
 \gamma(t)=\frac{e_t}{e_t+D-R_0}.
\]
The convex combination \((1-\gamma)P+\gamma B\) remains in \(F_0\). Its distance to \(z\) is at most
\[
                (1-\gamma)(D+e_t)+\gamma R_0=D .
\]
As \(t\downarrow0\), \(\gamma(t)\to0\) and \(B\) is bounded. Use \(P(0)\) for the combined path at zero. Choosing a nearest point of the compact nonempty set \(C_u\) proves attainment of the lower bound forced by the value at zero. \(\square\)

### 4.2. Every neighbourhood realizes the whole range

For every continuous \(u:T\to[0,1/8]\) with \(u(0)=0\) and every \(\varepsilon>0\),
\[
 \left\{\Delta(\widetilde u):
   \widetilde u\in C(T,[0,1/8]),\ \widetilde u(0)=0,\
   \|\widetilde u-u\|_\infty<\varepsilon\right\}
       =[0,\sqrt{2/3}-1/2].                                        \tag{9}
\]
Indeed \(e_3\in C_u\) gives the universal upper endpoint. For \(0\le\lambda\le1/3\), replace \(u(t)\) by \(\lambda t\) near zero. More precisely take a continuous cutoff equal to one on \([0,h]\) and zero on \([2h,1]\) and interpolate the two functions with this weight on \(\lambda t\). Choose \(h>0\) so small that both functions lie in \([0,1/8]\) and differ by less than \(\varepsilon\) on \([0,2h]\). Then \(a_1=a_2=\lambda\). The nearest point of the resulting capped simplex to \(\bar x\) is \((\lambda,\lambda,1-2\lambda)\). To see this, write any other feasible point as this point plus \((-v_1,-v_2,v_1+v_2)\) with \(v_i\ge0\). The inner product of this increment with the original displacement from \(\bar x\) is \(3(1/3-\lambda)(v_1+v_2)\ge0\). The enlargement is therefore
\[
                   [\sqrt6(1/3-\lambda)-1/2]_+ ,
\]
which takes all values in (9). At \(u(t)=t/12\) the value is \(\sqrt{3/8}-1/2\), strictly inside the interval. Both semicontinuities fail there.

The initial linear sets nevertheless satisfy
\[
        \sup_{t\in T}d_H(F_{0,u}(t),F_{0,\widetilde u}(t))
                 \le\|u-\widetilde u\|_\infty .
\]
On an open left half adjust \(y_-\) alone by \(u(t)-\widetilde u(t)\). On an open right half adjust \(y_+\) alone. The adjustable coordinate is at least \(7/8\) in either case. **At zero-cost times**, including the joins, outer endpoints, gaps and zero, adjust the larger of the two coordinates. It is at least \(15/16\), and the required change has magnitude at most \(1/8\). This works in both directions. These are pointwise transfers with no continuity assertion about the chosen coordinate.

For \(k>3\), append \(k-3\) independent pairs of nonnegative variables, each with sum one and zero cost, and extend the centre by \((1/2,1/2)\) in each pair. Each pair increases the kernel dimension by one. Projection cannot increase the distance to the old centre, and a path lifts with each new pair fixed at its centre. Thus the least enlargement is unchanged, as is the estimate on the initial sets.

The delayed restriction is related to [L, §6, (20)–(22)]. Here the curve \(c\), the allowance \(s\), the original value \(V=0\) and the ball are fixed throughout (9). Also, zero itself is exceptional in the present three-coordinate simplex example. On the simplex direction plane obtained by fixing both \(y\) coordinates, the right halves give the two distinct lines of \(x_1\) and \(x_2\) restricted to that plane. In [L, §6] every projected line test passes at zero.

## 5. A constant shift of one right-hand side in the presence of an extra row

A single join suffices if the extra row changes the effective allowance. On \(T=[-1,1]\) use \(x\in\Sigma_3\) and three nonnegative variables \(a,d,e\). Impose the equalities
\[
          a-d=q_\theta(t)=|t|/12+\theta,\qquad a+e=2,
          \qquad -1/12\le\theta\le1/12 .
\]
The only extra row is \(a\ge1\). Use cost \([-t]_+x_1+[t]_+x_2+a\), allowance \(s\equiv1\) and the ball of radius \(1/2\) centred at \((\bar x,1,1,1)\). Again \(k=3\). For \(t<0\) let \(i=1\), and for \(t>0\) let \(i=2\).

Before imposing the extra row, \(a\) can be as small as \([q_\theta(t)]_+\). After the row is imposed its least value is one. We can set \(x_i=0\) on either side. Thus
\[
 V_\theta=[q_\theta]_+,\qquad U_\theta=1,\qquad
 \eta_\theta=V_\theta+s-U_\theta=[q_\theta]_+ .
\]
The projected budget is exactly \(|t|x_i\le[q_\theta(t)]_+\) away from zero, since \(a=1\) realizes the least auxiliary cost. Throughout we may lift by \((a,d,e)=(1,1-q_\theta(t),1)\). With \(x=p_i\) this gives a simultaneous witness at squared distance at most \(1/6+1/36=7/36<1/4\), using either index at zero. With \(x=e_3\) it gives a continuous linear-budget selection.

**Proposition 4.** For this constant right-hand side shift,
\[
 \Delta_\theta=
 \begin{cases}
    \sqrt{2/3+\theta^2}-1/2 & \theta<0,\\
    \sqrt{3/8}-1/2          & \theta=0,\\
    0                        & \theta>0 .
 \end{cases}                                                       \tag{10}
\]

*Proof.* If \(\theta<0\), the effective allowance vanishes near zero. Continuity from the two sides forces \(x(0)=e_3\). If \(\theta=0\), the side conditions force \(x_1(0),x_2(0)\le1/12\), with nearest simplex point \((1/12,1/12,5/6)\) as in §4.2. In both cases \(\theta\le0\) the budget at zero forces \(a=1\), so the squared auxiliary displacement there is \(\theta^2\). These give the two positive lower bounds.

Let \(x^*\) be the indicated point at zero. With the lift above take
\[
              x(t)=(1-|t|)x^*+|t|p_i
\]
on each side. When \(\theta<0\) the tested coordinate is zero. When \(\theta=0\) it is at most \(1/12\). The full lifted path is affine on each closed half, and the outer endpoints have squared distance at most \(7/36\). Convexity of the enlarged ball gives the matching upper bounds.

If \(\theta>0\), put \(\tau=\min(1,|t|/(4\theta))\) and \(x=(1-\tau)\bar x+\tau p_i\), using \(\bar x\) at zero. For \(|t|\le4\theta\), \(|t|x_i=|t|(1-|t|/(4\theta))/3\le\theta/3\), and beyond this range it is zero. The lifted path stays within squared distance \(7/36\). This proves (10), including the outer parameter endpoints. \(\square\)

Here the fixed positive allowance is measured from \(V_\theta\). Replacing the ceiling by \(U_\theta+1\) would remove the vanishing effective allowance driving this example.

## 6. Two stability estimates

### 6.1. Exchange using a continuous optimizer at the destination

**Theorem 5.** Compare two admissible problems with right-hand sides \(r,r'\), the same \(A,H,c,z,R\), and possibly different allowances. Suppose \(\eta'\ge\eta\) pointwise and there is a continuous selection of the minimizers of \(c(t)^\top x\) on \(Q'_t\). Then
\[
                    \Delta'\le\Delta+C_M\|r'-r\|_\infty ,            \tag{11}
\]
where \(C_M\) depends only on the fixed lifted matrix. If each problem has such a continuous optimizer and \(\eta'=\eta\), the corresponding absolute difference bound holds.

*Proof.* Introduce a nonnegative slack for each extra row. The lifted matrix, cost and right-hand side are
\[
 M=\begin{pmatrix}A&0\\H&\mathrm{Id}\end{pmatrix},
          \qquad \widehat c=(c,0),\qquad r=(b,f).
\]
Let \(X\) be the continuous lift of a path attaining \(\Delta\) and \(Y\) the continuous lift of a destination optimizer. With \(v=Y-X\), choose the minimum Euclidean norm solution \(D\) of
\[
        MD=r'-r,\qquad
        \min(0,v_i)\le D_i\le\max(0,v_i)\quad\text{for every }i .
\]
The set is nonempty because it contains \(v\). At zero the box inequalities are satisfied. The fixed-row Hoffman bound applied to this system therefore gives \(\|D\|\le C_M\|r'-r\|\) at each time. The box endpoints and equality data are continuous. Applying the same bound in both directions yields Hausdorff continuity of the solution sets. The minimum-norm point is unique by strict convexity of the squared norm and continuous by compactness and approximation of each competing point.

Both \(X+D\) and \(Y-D\) lie coordinatewise between the original lifts. They are nonnegative and have exchanged right-hand sides. The latter has cost at least \(U\) and \(Y\) has cost \(U'\), so conservation of the cost sum gives
\[
 \widehat c^\top(X+D)-U'
        \le \widehat c^\top X-U\le\eta\le\eta'.
\]
Project \(X+D\) to its original coordinates. This gives a continuous path at the target budget, with ball excess increased by at most \(\|D\|\) at each time. The ceiling calculation always uses the same cost at that time on both problems. This proves (11). \(\square\)

Only the destination needs a continuous \(Q'\)-optimizer for this direction. A continuous selection of \(F'_0\) alone need not be optimal on \(Q'\). For two admissible problems with \(s=s'=0\), we have \(V=U\) and \(V'=U'\). Their linear-budget selections are already optimal, so the two-sided estimate holds in every kernel dimension. With extra rows, equality of arbitrary positive allowances alone does not imply equality of effective allowances.

**Pointwise version.** At a fixed time the same exchange only needs one target optimizer at that time. For any common objective it transports a source point into the target with no increase in excess above the corresponding \(Q\)-minimum. In particular, if the effective allowances agree, then
\[
 d_0:=\sup_{t\in T}d_H(F_0(t),F'_0(t))
                \le C_M\|r'-r\|_\infty
\]
without a continuous choice of optimizers. This is the fixed-cost transfer in [L, §2.2]. The distinction between the two uses of exchange is essential in (9).

### 6.2. Finite limiting normals in every face direction

Use \(\mathcal L,E\) from §2.3. Consider the following set of limiting unit normals.
\[
 \mathcal N_*=
 \bigcup_{\substack{L\in\mathcal L\\t\in E}}
 \left\{
 \lim_{j\to\infty}\frac{\pi_L c(v_j)}{\|\pi_L c(v_j)\|}:
     v_j\in T,\ v_j\to t,\ \pi_L c(v_j)\ne0\text{ for every }j
 \right\}.
\]
Only converging normalized sequences contribute. Here the signs matter. **Approaches are from all of \(T\)**, even though their limit points are in \(E\). The condition covers every face direction space on the fixed list.

**Theorem 6.** If \(\mathcal N_*\) is finite, there is a constant \(C\ge1\) depending only on the resulting finite row directions such that, for any two admissible problems with the fixed matrices, cost and ball data,
\[
                         |\Delta'-\Delta|\le C^k d_0 .               \tag{12}
\]
With a common effective allowance this yields \(C^k C_M\|r'-r\|_\infty\) as a bound, without assuming continuous optimizers. The two problems may have different allowances in (12).

*Proof.* If \(k=0\) or \(E\) is empty, both enlargements vanish. Otherwise let \(\mathcal N\) consist of \(\mathcal N_*\), both signs of the equality normals, the inequality normals of \(H\), and the nonnegativity normals \(-e_i\). Discard zero rows and normalize each remaining vector to unit length. We will represent nonempty compact sets. For such a set \(B\) write \(h_B(n)=\max_{x\in B}n^\top x\), and write
\[
                 D(q)=\{x:n^\top x\le q(n)\ \ (n\in\mathcal N)\}.
\]
If a nonempty compact set \(B\) is defined by any sublist of these inequalities, then \(B=D(h_B|_{\mathcal N})\). Each new inequality contains \(B\), and replacing a listed offset by its support value can only tighten that inequality. For nonempty compact sets represented this way, a single Hoffman constant \(C\ge1\), using the maximum norm for row violations, controls the Hausdorff distance by \(C\|q-q'\|_\infty\) for their defining offsets. Also \(|h_B(n)-h_{B'}(n)|\le d_H(B,B')\).

**Initial limits.** Fix \(t\in E\). We show that every Hausdorff limit of \(F_0(v_j)\), \(v_j\to t\) in \(T\), has a representation on \(\mathcal N\). For a covector \(d\) let \(U_t(d)=\min_{Q_t}d^\top x\). Use pointwise exchange in both directions with the same objective \(c(v_j)\) and the same excess allowance \(\eta(v_j)\). The Hausdorff distance of \(F_0(v_j)\) from
\[
       Q_t\cap\{x:c(v_j)^\top x\le U_t(c(v_j))+\eta(v_j)\}
\]
is at most \(C_M\|r(v_j)-r(t)\|\), which tends to zero. This fixes the polytope while preserving the limit. The cost at \(v_j\) is used on both sides of this comparison.

Here are the details of the face reduction from [L, proof of Lemma 2]. Start with the nonempty polytope \(P=Q_t\). At every subsequent step \(P\) is a face of \(Q_t\). Its direction space belongs to \(\mathcal L\), since the rows universally tight on the face, together with \(A\), describe its affine hull. For the reverse inclusion in this description, take small steps of both signs from a relative interior point of the face in any direction annihilating those rows. All other inequalities remain satisfied. Both new points lie in \(Q_t\) and their midpoint belongs to the face, so both points belong to the face.

If \(P\) is a point or the cuts are full along a subsequence, the limit is \(P\). Otherwise pass to proper nonempty cuts, project the objective onto the direction space of \(P\), subtract the constant component on its affine hull and divide the inequality by the positive projected norm. Pass to a subsequence with a limiting unit normal \(a\in\mathcal N_*\) and a limiting threshold \(h\). The thresholds are bounded between the extrema on \(P\) of the current normalized forms. If \(h>\min_P a^\top x\), approximation via a strict point gives the closed cut with normal \(a\), as in §2.2.

If \(h=\min_P a^\top x\), let \(G\) be the proper minimizing face. The same limit is obtained by restricting the original cuts to \(G\). Indeed the finitely many vertices outside \(G\) have a fixed positive gap for the limiting form. In any convex vertex representation of a point in the current cut their total weight tends uniformly to zero, since the forms converge uniformly and the thresholds tend to the minimum. Move those weights to one fixed vertex of \(G\). Eventually every outside vertex costs more than that vertex for the current normalized form. Hence the moved point lies in the cut on \(G\) and its displacement tends uniformly to zero. Recurse on the smaller face with the original sequence of inequalities restricted to it. Each new face can be imposed by one more limiting inequality at its minimum. Dimension decreases at each such step, giving the claimed common finite list. No uniqueness of a limiting line is used in this reduction.

**First intersection.** Intersect all initial Hausdorff limits at \(t\), including the constant sequence. Taking the infimum of the offsets in each row gives
\[
 F_1(t)=D(q_1(t)),\qquad
 q_1(t,n)=\lim_{h\downarrow0}\inf_{\substack{v\in T\\ |v-t|<h}}
                                      h_{F_0(v)}(n).
\]
Indeed support values converge with Hausdorff convergence. For each row a sequence realizing its lower limit has a subsequence converging in Hausdorff distance, and conversely every subsequential offset is at least the lower limit. The resulting offsets need not all be tight after intersection. For the primed problem the difference of offsets is at most \(d_0\). This proves the bound \(C d_0\) for \(d_H(F_1(t),F'_1(t))\) uniformly on \(E\).

**Later intersections.** For \(i\ge1\), \(t\in E\), \(x\in F_i(t)\), only approaches through \(E\) remain to be tested for \(F_{i+1}(t)\). To prove this, let \(\epsilon>0\). Since \(x\in F_1(t)\), every \(F_0(v)\) sufficiently near \(t\) has distance less than \(\epsilon\) from \(x\). For \(u\notin E\) sufficiently near \(t\), [L, Theorem 1, (6)] gives
\[
 \operatorname{dist}(x,F_i(u))=\operatorname{dist}(x,F_1(u))
 =\lim_{h\downarrow0}\sup_{\substack{v\in T\\|v-u|<h}}
                       \operatorname{dist}(x,F_0(v))\le\epsilon .
\]
Here we used stability off \(E\). The constant sequence in \(E\) still imposes membership in \(F_i(t)\).

The class of nonempty compact sets represented on \(\mathcal N\) is closed under Hausdorff limits within the common bound. Indeed the support offsets converge, the proposed limiting system contains the set limit, and the same Hoffman bound gives the reverse inclusion by approximation. Nonempty intersections in this argument use the infimum of the defining offsets. Thus for \(i\ge1\) on \(E\) we may use the first-intersection formula with \(F_i\) in place of \(F_0\) and \(v\in E\) in place of \(v\in T\). Recompute the actual supports of \(F_i\) before taking lower limits. Each step multiplies the uniform bound on \(E\) by at most \(C\). After \(k\) steps use the Lipschitz estimate for \(e\) and the vanishing of both excesses off \(E\). This proves (12). \(\square\)

The finite-direction condition fails in §4. On \(L_0\) the right-hand forms on the open right halves, after removing their common positive factor, restrict to \(y_-+t_j x_{i_j}\) on directions. They give infinitely many unit normals at the respective joins, each of which is exceptional because the left-hand form restricts to \(y_+\). All other positive times have at most one limiting line per subspace. Thus \(c|_E=0\) in that example. Restricting the initial approaches to \(E\) would incorrectly give an empty list of unit normals and would contradict (9) together with the initial Hausdorff estimate.

## 7. Perturbing the allowance

In this section keep \(b,f,c\) and the balls fixed unless explicitly stated. Write \(F_{i,s}\), \(w_s\) and \(\Delta(s)\) to indicate the allowance. Put
\[
   W(t)=\min_{x\in Q_t\cap K(t)}c(t)^\top x,\qquad m(t)=W(t)-V(t).
\]
The minimum exists and \(W\) is continuous by [C, §2.3]. In detail, a point in \(Q_t\cap K(t)\) can first be approximated in nearby \(Q\)-fibres by fixed-row transfer. By [C, (10)] the moving-ball violations tending to zero can then be repaired inside these fibres with displacement tending to zero, since the simultaneous cuts are nonempty. The reverse limit assertion follows from the closed graph and the compact bound. This gives continuity of the minimum. Thus \(m\) is continuous, nonnegative and exactly the smallest pointwise allowance for simultaneous feasibility.

For every admissible \(s\), \(s\ge m\). If \(w_s(t)>0\), the location observation of §1 gives
\[
                 V(t)+s(t)=U(t)=W(t),\qquad s(t)=m(t).
\]
Also \(s_1\le s_2\) implies \(F_{i,s_1}\subseteq F_{i,s_2}\) at every round, hence \(w_{s_2}\le w_{s_1}\) for admissible data. Equality of two allowances on a relative neighbourhood gives equality of all their refinements there, by induction.

### 7.1. Lower semicontinuity

For every \(\varepsilon>0\), the allowance \(s+\varepsilon\) is admissible and \(V+s+\varepsilon>U\) everywhere. It follows that \(\Delta(s+\varepsilon)=0\). Nonnegativity now gives
\[
 \Delta\text{ is lower semicontinuous at }s
              \quad\Longleftrightarrow\quad \Delta(s)=0.             \tag{13}
\]
The same equivalence holds at \((r,s)\) if both right-hand sides and allowances may vary, since these constant increases are still permitted.

### 7.2. The upper envelope when the minimum allowance admits a path

Suppose \(F_{0,m}\) admits a continuous selection. With the upper limit taken over admissible allowances in uniform neighbourhoods,
\[
 \limsup_{\widetilde s\to s}\Delta(\widetilde s)
        =\max\big(\{0\}\cup\{w_m(t):s(t)=m(t)\}\big).               \tag{14}
\]
Here the upper limit means the limit of suprema over open balls including the centre. In particular upper semicontinuity at \(s\) is equivalent to equality of this right-hand side with \(\Delta(s)\).

To prove the upper bound, take allowances converging to \(s\) with enlargements approaching the upper limit. If that limit is positive, pass to positive values and maximizing times \(t_j\to t\). At those times \(\widetilde s_j(t_j)=m(t_j)\), so \(s(t)=m(t)\). By monotonicity \(w_{\widetilde s_j}(t_j)\le w_m(t_j)\). Upper semicontinuity of \(w_m\) proves the bound. The zero case is immediate.

Conversely \(s^-_\varepsilon=\max(m,s-\varepsilon)\) is admissible using the selection for \(m\). At each contact time \(s(t)=m(t)\) this allowance agrees with \(m\) on a neighbourhood of \(t\), so \(w_{s^-_\varepsilon}(t)=w_m(t)\). Let \(\varepsilon\) decrease to zero. If punctured neighbourhoods are used, the same argument works when \(s\ne m\) as functions. If \(s=m\) everywhere, choose a maximizing time and add a small nonnegative continuous bump supported away from it. Such a bump exists on the nondegenerate interval. Locality gives the same lower bound.

### 7.3. An exact formula for open neighbourhoods with no selection assumption at \(m\)

Let \(\mathcal P\) be the set of continuous selections \(p(t)\in Q_t\) on \(T\). It is nonempty by admissibility of \(s\). For each such \(p\) form
\[
 s_p(t)=\max\{m(t),c(t)^\top p(t)-V(t)\},\qquad
 \Phi(t)=\sup_{p\in\mathcal P}w_{s_p}(t).
\]
Every \(s_p\) is continuous and admissible. The inequality \(s_p\ge m\) gives pointwise simultaneous witnesses, and \(p\) itself is a linear-budget selection. They need not be the same witnesses. The common compact bound makes \(\Phi\) finite.

**Theorem 7.** For each \(\varepsilon>0\),
\[
 \boxed{\displaystyle
 \sup_{\substack{\|\widetilde s-s\|_\infty<\varepsilon\\
                  \widetilde s\ \mathrm{admissible}}}
              \Delta(\widetilde s)
 =
 \sup\bigl(\{0\}\cup
       \{\Phi(t):t\in T,\ s(t)-m(t)<\varepsilon\}\bigr).}             \tag{15}
\]
The strict inequality on the right matches the open ball on the left. The formula makes no attainment assumption on \(\Phi\).

*Proof.* Take any admissible \(\widetilde s\) in the ball and a linear-budget selection \(p\) for it. Then \(s_p\le\widetilde s\). If \(\Delta(\widetilde s)>0\), choose a maximizing time \(t\). Then \(\widetilde s(t)=m(t)\), whence \(s(t)-m(t)<\varepsilon\) and
\[
       \Delta(\widetilde s)=w_{\widetilde s}(t)
                         \le w_{s_p}(t)\le\Phi(t).
\]
Zero is covered explicitly.

In the other direction fix \(t\) with \(s(t)-m(t)<\varepsilon\) and any \(p\in\mathcal P\) with \(w_{s_p}(t)>0\). Then \(s_p(t)=m(t)\). Choose a continuous \(0\le\chi\le1\) equal to one near \(t\), with support inside the relative open set \(\{|s_p-s|<\varepsilon\}\). For a linear-budget selection \(p_0\) of the starting problem set
\[
       \widetilde s=(1-\chi)s+\chi s_p,\qquad
       \widetilde p=(1-\chi)p_0+\chi p .
\]
The compact support lies inside the strict inequality, so \(\|\widetilde s-s\|_\infty<\varepsilon\). Convexity of each \(Q_v\) and linearity of the cost give a linear-budget selection \(\widetilde p\), and \(\widetilde s\ge m\) gives pointwise simultaneous feasibility. Near \(t\) the new allowance agrees with \(s_p\). Thus \(\Delta(\widetilde s)\ge w_{s_p}(t)\). Taking the two suprema proves (15), also when all contributions vanish. \(\square\)

**Why zero is included.** On \([-1,1]\) take \(x\in\Sigma_2\), cost \(t x_1\), no extra rows, and a ball of radius two about the origin. Put \(s=1,\ \varepsilon=1/2\). The whole simplex lies in the ball and \(m=0\). At \(m\) the unique left and right optimizers are different vertices, so there is no continuous linear-budget selection. The allowance \(s=1\) admits a constant selection and every admissible comparison has enlargement zero. Yet the set of times with \(s-m<\varepsilon\) is empty. The explicit singleton in (15) gives the correct value.

## 8. Checks, scope and companion notes

The independent mathematical check of the underlying argument identified the empty-index case in (15). The corrected formula and its example are in §7.3. We have also made explicit the subsequence in (3), the zero-cost transfers and added dimensions after (9), and the difference between the first and later approach sets in (12). The independent check preceded this English draft.

The following finite checks for this draft used exact rational arithmetic. Distances were checked by their squares. The counts below are numbers of test cases. Different cases may use the same LP.

* For \(1\le j\le8\) take \(u\) from the union of \(i/64\) for \(0\le i\le8\) and \(\min(1/8,t_j i/16)\) for \(0\le i\le17\). Take the tested simplex coordinate \(x\) from the grid of step \(1/16\) in \([0,1]\) together with \(\min(1,u/t_j)\). This gives 3,264 cases for the right-half witness and the projected join criterion. For the 2,176 feasible cases let \(h_{\max}=u-t_jx\). Check the nine equally spaced points of \([0,h_{\max}]\) and the constrained minimizer \(\min(h_{\max},u/2)\), removing repetitions within each case. All 19,672 checks of the squared distance and the applicable comparisons in §3.3 passed. On the same eight intervals the triangular perturbation bound held at 33 equally spaced parameters on each closed half, including the join from each side.
* For each \(\lambda=i/36\), \(0\le i\le12\), test the 703 points of \(\Sigma_3\) with coordinates in multiples of \(1/36\). Of the 9,139 pairs, 819 obey the two caps. In every feasible comparison the inner product in §4.2 was nonnegative and equality of squared distances occurred only at the stated nearest point. The mixing identity in §4.1 also held for 14,256 triples obtained by using \(D=i/12\), \(R_0=jD/13\), \(e_t=l/32\) for \(1\le i\le36,\ 1\le j\le12,\ 0\le l\le32\). These triples test the algebra under \(0<R_0<D\).
* For the two directions of change of the right-hand side after (9), take each ordered pair of values in \(\{0,1/64,\ldots,1/8\}\). At zero cost split the two-coordinate mass in proportions \(i/16,1-i/16\) for \(0\le i\le16\), giving 1,377 tests. On each open half use the same eight \(t_j\), tested simplex coordinate \(i/8\) for \(0\le i\le8\), and tested auxiliary coordinate zero, half its cap or its cap. All 34,992 positive-cost transfers satisfied nonnegativity, the new equality and the displacement bound.
* In (10) take \(\theta=i/144\) for \(-12\le i\le12\) and \(t=j/48\) for \(-48\le j\le48\). All 2,425 cases met the original ceiling with the stated lift and satisfied the squared radius bounds. The forced values at zero gave equality for \(\theta\le0\).
* For an algebraic check of (11), use one row \((1,1,1)\), cost \((-1,2,4)\), source coordinates independently in \(\{0,1/5,\ldots,1\}\) and target optimizer \((i/5,0,0)\) for \(0\le i\le15\). Distribute the absolute mass change equally in its direction, fixing each coordinate that hits its box bound and redistributing the remainder. The 3,456 cases all preserved nonnegativity and total cost across the exchange, had the required two sums, and satisfied the excess inequality. This last check concerns a single matrix. Continuity is proved in §6.1.

The finite checks do not verify the limits, the quantifiers over all admissible perturbations, or the general Hoffman estimates. The proofs use bounded original fibres, common cost and ball data, and continuous selections of the linear budget fields throughout. No free variation of the cost or ball family is included.

**Companion notes.** The references below identify the definitions and earlier results used here.

* [L] [*Sampling the global enlargement for compact families of moving balls*](03-sampling-the-global-enlargement-for-compact-ball-families.md). §1, (1)–(3) for the model and the stable field. §2, Theorem 1, (4)–(6), Lemma 2, §2.2 and Corollary 3 for the location theorem, finite face reduction, fixed-cost transfer and analytic pieces. §6, (20)–(22) for the earlier accumulation example. SHA-256 `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107`.
* [C] [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md). §1, Theorem 1, (5)–(7) for first losses and the witness count. §2, (10)–(12) and §2.3 for repair, common refinement and continuity of the value functions. §3, (14) for Hausdorff limits. §5, Corollary 2, (19)–(20) for stabilization, attainment and the global enlargement. SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.
