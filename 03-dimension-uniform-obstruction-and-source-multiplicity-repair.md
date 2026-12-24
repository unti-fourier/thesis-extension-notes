# Dimension, row count and source multiplicity in repair by supporting half-spaces

*Continuous linear program corrections · Extension 3 · English working paper · 24 December 2026*

**Status.** The mathematical proposals (N1)–(N12), including the extension to valid half-spaces used in (N12), passed an independent written mathematical audit. The independent written mathematical audit of the complete English working paper returned **PASS**. No mathematical corrections were required. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.

**Abstract.** Consider a point in a compact convex domain and a finite list of supporting inequalities of convex subsets with a specified common point. Two linear hypotheses control distances to intersections of the sources and distances on exact cancelling sections. Even with both linear constants and the diameter bound equal to one, the maximum row violation can tend to zero while the distance to the intersection of the measured half-spaces stays equal to one quarter. The construction works with distinct sources and with a single source repeated. We determine the worst order for one repeated source at every row budget \(s\ge2\) and radius \(r\). It is \(\min(1,s^{1/4}\sqrt r)\) under unit bounds. For at most \(q\) distinct sources we prove \(O_{q,K,R}(s^{1/6}r^{1/3})\). The power of \(s\) in this last estimate is necessary for a bound at all radii. The proof groups the active inequalities by source, preserves the projection exactly and uses a fixed-row theorem for half-spaces containing their sources. We give the proof of that extension, including the estimates that distinguish a measured offset from a support value.

## 1. The problem and the order of the quantifiers

### 1.1. Sources, rows and repair

At each index choose a finite-dimensional Euclidean space \(E\), a nonempty compact convex set \(F\subset E\), a nonempty collection of compact convex sources \(D\) and a specified point \(p_0\) common to them. The space may vary with the index. Translate by \(-p_0\) at that index. Our assumptions are
\[
             0\in D\subseteq F,\qquad \operatorname{diam} F\le R,\qquad R\ge1.
\]
In particular \(\|Z\|\le R\) on \(F\). Write \(h_D(v)=\max_{Z\in D}v\cdot Z\) and \(W_D(v)=h_D(v)+h_D(-v)\). The support is nonnegative, subadditive, positively homogeneous and \(R\)-Lipschitz. The width is the support of \(D-D\), so it too is \(R\)-Lipschitz. For a closed convex set \(C\ne\varnothing\) write \(\Pi_C\) for nearest-point projection. We use \(\pi_L\) for orthogonal projection onto a linear subspace \(L\).

An integer row budget \(s\ge1\) permits a list of \(1\le b\le s\) positions at the same index. Write \([b]=\{1,\ldots,b\}\) and use \(D_i\) for the source chosen at position \(i\). Positions may use the same source. Every nonempty sublist is admissible. New simultaneous lists may be formed within the same budget, including two copies of one source when \(s\ge2\). The domain may be among the sources. Let
\[
 h_i=h_{D_i},\qquad P_I=\bigcap_{i\in I}D_i,\qquad
 \beta_i(Z)=\operatorname{dist}(Z,D_i),\qquad
 B_I(Z)=\max_{i\in I}\beta_i(Z),\qquad B_Z=B_{[b]}(Z).
\]
For each position choose an arbitrary unit normal \(n_i\). A supporting row has offset \(b_i=h_i(n_i)\). We will also use **valid rows**, for which \(b_i\ge h_i(n_i)\). For either convention put
\[
 \begin{aligned}
 H_i&=\{Z:n_i\cdot Z\le b_i\},\qquad f_i(Z)=n_i\cdot Z-b_i,\\
 X&\in F,\qquad
 e=\max_i[f_i(X)]_+,\qquad d=\operatorname{dist}\left(X,\bigcap_{i=1}^b H_i\right).
 \end{aligned}
\]
Here \([a]_+=\max(a,0)\). The repair target is exactly the intersection of the measured half-spaces in \(E\). There is no extra requirement that the repaired point belong to \(F\). In particular
\[
       d\le\operatorname{dist}(X,P_{[b]})\le\|X\|\le R .
\]

### 1.2. Three moduli and the global constants

For a family \(\mathcal F\) take suprema over its indices, points and lists of length at most \(s\). Include zero in each supremum. The measured modulus uses supporting rows throughout its definition. For \(r\ge0\) set
\[
 \Omega_s^{\mathcal F}(r)=\sup_{e\le r}d,\qquad
 \Lambda_s^{\mathcal F}(r)=\sup_{B_X\le r}\operatorname{dist}(X,P_{[b]}).
\]
A section test at \(Z\in F\) consists of vectors \(v_i\) with
\[
 \sum_i v_i=0,\qquad v_i\cdot Z=0\ \text{for every }i,\qquad
 \min_i\|v_i\|=1 .
\]
Define
\[
          \eta=\sum_i h_i(v_i),\qquad
          \Xi_s^{\mathcal F}(r)=\sup_{\eta\le r}B_Z.
\]
Cancellation and orthogonality are exact. Lengths and length ratios have no upper bound. There is no one-position test, so \(\Xi_1^{\mathcal F}=0\). In untranslated coordinates one uses \(Z-p_0\) and \(h_i(v_i)-v_i\cdot p_0\). The translation terms sum to zero.

We use a common constant \(K\ge1\) **at all radii**. For the required budgets this means
\[
                 \Lambda_s^{\mathcal F}(r)\le Kr,\qquad
                 \Xi_s^{\mathcal F}(r)\le Kr\qquad(r\ge0).
\]
Equivalently, the following inequalities hold for every index, every allowed list, every nonempty sublist \(I\) and every \(Z\in F\).
\[
 \operatorname{dist}(Z,P_I)\le K B_I(Z).                                      \tag{L}
\]
For individually nonzero vectors with \(\sum_{i\in I}v_i=0\) and \(v_i\cdot Z=0\) for \(i\in I\),
\[
 B_I(Z)\le K\,\frac{\sum_{i\in I}h_i(v_i)}{\min_{i\in I}\|v_i\|}.                 \tag{S}
\]
The second form follows by dividing by the minimum length. Conversely, one obtains the two bounds on the moduli by using (L) and (S) on their defining experiments. If a zero position is deleted, (S) controls the surviving positions only. All uses of (S) involve the actual source supports, even in a proof about valid rows.

If the two linear estimates hold for \(0<r\le r_0\) with common constant \(K_0\), the distance bound \(R\) and monotonicity give (L) and (S) with \(K=\max(1,K_0,R/r_0)\), including cost zero. A conclusion uniform in several parameters requires a common extended \(K\) over those parameters. Section 4 gives an example showing why the distinction matters.

For the class estimates define
\[
 \mathcal M_{s,q}(r;K,R)
   =\sup\{d:e\le r,\ b\le s,\ \#\{D_i:1\le i\le b\}\le q\}.
\]
This supremum runs over all finite dimensions and all data with the given diameter bound satisfying (L) and (S) for every finite list. The measured rows are supports. The bound on \(q\) concerns the distinct sets actually used in the measurement. One may restrict the source collection to these sets. Repetitions in auxiliary section tests remain available. We write \(\mathcal M_{s,1}\) for the modulus of the one-source class. Each upper bound below specifies which tests suffice.

### 1.3. Results

The fixed-row result of [F] bounds \(d^3/r\) for \(0<r\) and a fixed budget with constants depending on that budget, \(K\) and \(R\). In a fixed ambient dimension one can keep a bounded number of rows by reducing the projection certificate. Section 2 proves this reduction. What happens when both parameters grow?

**Theorem 1.** There is a single family \(\mathcal A\) over finite dimensions with \(K=R=1\) for every finite list such that, for every \(r\ge0\),
\[
 \boxed{\begin{aligned}
 \Xi_s^{\mathcal A}(r)&=\min(r,1/4) &&(s\ge2),\\
 \Lambda_s^{\mathcal A}(r)&=\min(r,1/4) &&(s\ge1),\\
 \Omega_s^{\mathcal A}(r)&\asymp\min(1,\sqrt{s}\,r) &&(s\ge1).
 \end{aligned}}                                                              \tag{N1}
\]
The comparison constants are absolute. In fact
\[
        \boxed{\sup_{s\ge1}\Omega_s^{\mathcal A}(r)=1/4\qquad(r>0).}             \tag{N2}
\]
The lower bounds for measured repair work using pairwise distinct sources and using repetitions of one source. For every \(s\) the value at zero is zero. Thus even a common modulus tending to zero fails over unbounded dimensions and row budgets.

**Theorem 2.** For one repeated source, \(d^2\le4KR\sqrt{s}\,r\) if \(e\le r\). At unit bounds the sharp joint order of \(\mathcal M_{s,1}(r;1,1)\) is \(\min(1,s^{1/4}\sqrt r)\) for every \(s\ge2\). The family in Theorem 1 gives a different, family-specific rate.

**Theorem 3.** For each fixed integer \(q\ge1\) the class modulus \(\mathcal M_{s,q}(r;K,R)\) is at most \(C(q,K,R)s^{1/6}r^{1/3}\) for every \(s\ge1\) and \(r\ge0\). The power \(1/6\) is optimal for a cube-root bound at all radii, already for \(q=1\).

Theorems 1 and 2 are proved in Sections 3 and 4. Section 5 reduces Theorem 3 to a fixed number of valid rows. Sections 6–10 give a self-contained proof of the fixed-budget estimate in that form. Section 11 completes the argument and separates the two orders of limits.

## 2. A projection certificate and its signs

Let \(Y=\Pi_{\cap_i H_i}X\) and \(d>0\). The finite system is feasible because it contains zero. There are coefficients \(\mu_i\ge0\) supported on rows active at \(Y\) such that
\[
 \begin{aligned}
 u&=(X-Y)/d=\sum_i\mu_i n_i,\qquad \|u\|=1,\\
 \sum_i\mu_i b_i&=u\cdot Y=u\cdot X-d,\qquad
 \sum_i\mu_i f_i(X)=d .
 \end{aligned}                                                               \tag{P}
\]
Here and below a positive coefficient implies equality at the projection. A row with coefficient zero can be active. The identity for the distance uses the measured offsets even if the corresponding source supports are strictly smaller.

To prove the representation, a nonnegative combination with dependent positive generators can be shortened. Orient a dependence to have at least one positive coefficient, then subtract a multiple until the first coefficient vanishes. After finitely many reductions the remaining generators are independent. The cone of active normals is therefore a finite union of closed cones on independent sublists. Each such cone is closed by the continuous inverse of the column map on its span. If \(u\) were outside the active cone, separation would give a direction \(w\) with \(u\cdot w>0\) and \(n_i\cdot w\le0\) on the active rows. A sufficiently short step from \(Y\) along \(w\) would satisfy the remaining finitely many rows as well. That would contradict the projection inequality. The scalar identities follow by evaluating the combination at \(Y\) and \(X-Y\).

Conversely, feasibility of \(Y\) and this representation on active rows give \(u\cdot(Z-Y)\le0\) for every feasible \(Z\). Expanding \(\|X-Z\|^2\) proves that \(Y\) is the projection. Hence the reduction to independent generators preserves \(Y\) and \(d\) when we keep just the selected rows. The new maximum violation is at most the old one. In dimension \(p\) at most \(p\) rows suffice. This argument applies to both valid and supporting rows.

For later use put \(M=\sum_i\mu_i\) and \(a_i=\mu_i f_i(X)\). When \(e\le r\), (P) gives
\[
 d\le rM,\qquad \sum_i[a_i]_+\le rM,\qquad
 \sum_i[-a_i]_+\le rM-d.
 \tag{P1}
\]
In particular \(|\sum_{i\in I}a_i|\le rM\) for every sublist \(I\). Individual signed contributions can be negative.

## 3. Nested sources and the failure of a joint modulus

### 3.1. The family and the whole-set modulus

For every integer \(n\ge2\), let \(B\) be the closed unit ball of \(\mathbb R^n\) and \(B_-=\{z\in B:z_j\le0\text{ for all }j\}\). For \(0<t\le1/4\) set
\[
 \boxed{
 F_{n,t}=\operatorname{conv}(tB\cup 2tB_-),\qquad
 D_j=\rho_j t B_-,\qquad \rho_j=1+\frac{j-1}{n}\quad(1\le j\le n).
 }                                                                           \tag{N3}
\]
The family \(\mathcal A\) ranges over these \(n,t\). In Section 3 the subscript on \(D_j\) in (N3) labels a set in the nested family. In a measurement or test, \(h_i\) denotes the support of the set chosen at position \(i\), with arbitrary repetitions. Use the origin as the common point. We include \(F_{n,t}\) itself as a source. The same conclusions hold if it is omitted. All sets are compact and convex, and
\[
 D_1\subsetneq D_2\subsetneq\cdots\subsetneq D_n\subsetneq F_{n,t}
       \subseteq 2tB .
\]
The strict inclusions follow from the distinct radii and the positive coordinate directions in \(tB\). The diameter is at most \(4t\le1\).

Write \(Z=\lambda U+(1-\lambda)V\) with \(U\in tB\), \(V\in2tB_-\) and \(0\le\lambda\le1\). Then \((1-\lambda)V/2\in D_1\), and the distance from \(Z\) to this point is at most \(\lambda t+(1-\lambda)t=t\). Thus the distance to every source is at most \(t\). Every nonempty selection has a smallest member \(D_*\) by inclusion. Its intersection equals \(D_*\), so the distance to the intersection is the largest individual distance. This proves (L) with \(K=1\) and the upper bound \(\min(r,1/4)\) for \(\Lambda_s^{\mathcal A}\). For \(r>0\) use \(t=\min(r,1/4)\), \(Z=te_1\) and \(D_1\) to attain that bound. At zero the equality is immediate.

### 3.2. All cancelling vectors

Write \(v=v_+-v_-\) for the coordinatewise positive and negative parts, both nonnegative. Maximization over \(B_-\) gives \(h_{D_1}(v)=t\|v_-\|\), with a maximizer in the direction \(-v_-\) when \(v_-\ne0\). At every position the source contains \(D_1\). For any cancelling family, at any one position \(j\),
\[
 \begin{aligned}
 \eta&\ge h_{D_1}(v_j)+h_{D_1}\left(\sum_{i\ne j}v_i\right)\\
     &=t\bigl(\|(v_j)_-\|+\|(v_j)_+\|\bigr)\ge t\|v_j\|.
 \end{aligned}
\]
Thus for normalized tests
\[
                    \boxed{B_Z\le t\le t\max_j\|v_j\|\le\eta.}               \tag{N4}
\]
This argument uses cancellation alone and works for all list lengths. Two copies of \(D_1\), with \(Z=te_2\) and \(v_1=e_1,\ v_2=-e_1\), give exact orthogonality and \(B_Z=\eta=t\). Using \(D_2\) for \(e_1\) and \(D_1\) for \(-e_1\) gives the same values with distinct sources. The preceding choice of \(t\) proves the asserted equality for \(\Xi_s^{\mathcal A}\) when \(r>0,\ s\ge2\). At zero use (N4).

### 3.3. Supporting rows with prescribed distance

For \(s\ge2\) take \(n=s\) and
\[
                  X=\frac{t}{\sqrt{s}}\sum_{j=1}^s e_j\in tB .
\]
Use direction \(e_j\) at \(D_j\). Every support value is zero and is attained at the origin. The intersection is the negative orthant. Its nearest point to \(X\) is zero, so
\[
                       \boxed{e=t/\sqrt{s},\qquad d=t.}                      \tag{N5}
\]
The same rows are supports of \(D_1\) alone. For \(s=1\) take \(n=2\), \(X=te_1\) and the single direction \(e_1\) at \(D_1\). This gives (N5) within the stated range \(n\ge2\).

For \(r>0\) choose \(t=\min(1/4,\sqrt{s}\,r)\). Hence
\[
                 \boxed{\Omega_s^{\mathcal A}(r)\ge\min(1/4,\sqrt{s}\,r).}   \tag{N6}
\]
At \(r=0\) feasibility gives zero. For \(t=1/4\) we have \(d^3/e=\sqrt{s}/16\). Given any \(r>0\), every integer \(s\ge\max(1,1/(16r^2))\) admits a measurement of distance \(1/4\) at tolerance \(r\).

### 3.4. Upper bound for arbitrary supports

Take any list with \(d>0\) and a certificate (P). Its offsets satisfy
\[
       t\sum_i\mu_i\|(n_i)_-\|\le \sum_i\mu_i b_i=u\cdot X-d\le2t .
\]
Let \(A=\sum_i\mu_i(n_i)_-\) and \(C=\sum_i\mu_i(n_i)_+\). Then \(\|A\|\le2\) and \(\|C\|=\|u+A\|\le3\). Within each of the two sums all pairwise inner products are nonnegative. Consequently
\[
 \sum_i\mu_i^2
 =\sum_i\mu_i^2\bigl(\|(n_i)_-\|^2+\|(n_i)_+\|^2\bigr)
 \le\|A\|^2+\|C\|^2\le13 .
\]
Cauchy–Schwarz and (P1) give \(d\le\sqrt{13s}\,r\). The smallest selected source is feasible for all the measured rows and is within \(t\) of \(X\). Combining the bounds yields
\[
 \boxed{\min(1/4,\sqrt{s}\,r)
      \le\Omega_s^{\mathcal A}(r)
      \le\min(1/4,\sqrt{13s}\,r).}                                            \tag{N7}
\]
By (N6) and (N7) this proves (N1) and (N2). If the family is restricted to a single dimension \(n\ge2\), the same bounds hold with \(s\) replaced by \(\min(s,n)\). For the upper bound use the reduction in Section 2. For the lower bound use the first \(\min(s,n)\) coordinates in (N5). Thus one can see exactly where the increase of dimension enters this example. \(\square\)

## 4. The sharp order for a single repeated source

### 4.1. A partial sum of the active normals

Let \(s\ge1\). Suppose all the measured half-spaces contain the same source \(D\) and (S) holds for two copies of \(D\). In particular the hypothesis applies when all the rows come from \(D\), or when the selected sources have a smallest member by inclusion. We prove
\[
                          \boxed{d^2\le4KR\sqrt{s}\,r.}                         \tag{N8}
\]
We need no whole-set estimate in this proof. The case \(d=0\) is immediate. Use (P) with \(d>0\) and let \(M=\sum_i\mu_i\). For any subset \(I\) of the active positions put \(V=\sum_{i\in I}\mu_i n_i\). If \(Z\in D\), each active summand in \(u\cdot(Y-Z)\) is nonnegative. Thus
\[
 0\le V\cdot(Y-Z)\le u\cdot(Y-Z)=u\cdot(X-Z)-d\le R-d.
\]
The last inequality uses \(X,Z\in F\). The projection \(Y\) need not lie in \(F\) or in \(D\). As \(Z\) varies, the values of \(V\cdot Z\) lie in an interval of length \(R-d\), so \(W_D(V)\le R-d\).

At \(Z=0\) we also have \(0\le V\cdot Y\le u\cdot Y\le\|X\|-d\). The signed partial sum in (P1) gives
\[
 |V\cdot X|\le\|X\|-d+rM\le c\|X\|,\qquad c=rM/d\ge1 .
\]
Indeed \(c\|X\|-(\|X\|-d+rM)=(c-1)(\|X\|-d)\ge0\). Let \(V_0=\pi_{X^\perp}V\). Since \(X\ne0\), the projection changes \(V\) by at most \(c\).

If \(V_0\ne0\), the test \(V_0,-V_0\) at \(X\) gives \(d\|V_0\|\le K W_D(V_0)\), because \(d\le\operatorname{dist}(X,D)\). This inequality is also true when \(V_0=0\). The width bound and the Lipschitz estimate in Section 1 give
\[
 \boxed{\begin{aligned}
 d\|V\|&\le K(R-d)+(KR+d)c\\
       &\le2KRc=2KR\,rM/d .
 \end{aligned}}                                                               \tag{N9}
\]
The difference in the last inequality is \((KR-d)(c-1)+(K-1)d\ge0\).

For independent symmetric signs \(\epsilon_i\),
\[
 \mathbb E\left\|\sum_i\epsilon_i\mu_i n_i\right\|^2
      =\sum_i\mu_i^2\ge M^2/s .
\]
Choose signs giving length at least \(M/\sqrt{s}\). The signed sum is the difference of two partial sums, one of which has length at least \(M/(2\sqrt{s})\). Apply (N9) to that partial sum and cancel \(M>0\) to obtain (N8). For a single row the sharper identity \(d=e\) holds directly.

### 4.2. A family using the projected coordinate vectors

Fix \(s\ge2\). In \(\mathbb R^s\) let \(\mathbf1\) denote the all-ones vector, set \(L=\mathbf1^\perp\) and put \(P=\pi_L\). Work in the \(s\)-dimensional space \(\mathbb R\times L\). For \(0<t\le1/4\) define
\[
 \begin{aligned}
 D_t&=\operatorname{conv}\left(\{0\}\cup
      \{(-1/2,-2tPw):w\in\mathbb R^s,\ w\ge0,\ \|w\|\le1\}\right),\\
 X_t&=(t,0),\qquad F_t=\operatorname{conv}(D_t\cup\{X_t\}).
 \end{aligned}
\]
The inequality \(w\ge0\) is coordinatewise. Use the origin as the common point. The bottom face is the image of a compact convex set under an affine map. Two nonnegative vectors of norm at most one have distance at most \(\sqrt2\). Thus the bottom face has diameter at most \(2\sqrt2\,t\). Its points lie within \(\sqrt{1/4+4t^2}\) of zero and within
\[
                 \sqrt{(1/2+t)^2+4t^2}\le\sqrt{13}/4
\]
of \(X_t\). The diameter of a convex hull is bounded by the diameter of the generating set, by taking convex combinations of point differences. Hence \(R=1\) works. The source lies in the half-space \(x\le0\) and contains zero, so \(\operatorname{dist}(X_t,D_t)=t\). Convexity of distance gives \(\operatorname{dist}(Z,D_t)\le t\) throughout \(F_t\).

For \((a,z)\in\mathbb R\times L\), the formula \(Pz=z\) gives
\[
      h_{D_t}(a,z)=\max\{0,-a/2+2t\|z_-\|\}.
\]
The segment from zero to \((-1/2,0)\) and the width of the bottom face give
\[
 W_{D_t}(a,z)\ge\max\{|a|/2,\,2t(\|z_+\|+\|z_-\|)\}
              \ge\max\{|a|/2,\,2t\|z\|\}.
\]
For a unit vector this is at least \(t\). If \(|a|<2t\), then \(\|z\|\ge\sqrt{1-4t^2}\ge\sqrt3/2\), and otherwise the first entry suffices. By cancellation, the support sum of any normalized test on copies of \(D_t\) is at least the width in each test direction, hence at least \(t\). This proves (S) with \(K=1\) for every finite list, with arbitrary length ratios. Condition (L) holds with equality. Both estimates continue to hold if \(F_t\) is also available.

### 4.3. The measured rows and every radius

Before normalization use
\[
               N_j=(4t/\sqrt{s},Pe_j),\qquad 1\le j\le s .
\]
For every bottom point,
\[
 N_j\cdot(-1/2,-2tPw)
   =-2t/\sqrt{s}-2t w_j+\frac{2t}{s}\sum_l w_l\le0 ,
\]
because \(\sum_l w_l\le\sqrt{s}\). Equality of the supporting inequality holds at zero. Summing the \(s\) rows forces \(x\le0\) since \(\sum_j Pe_j=0\). Zero is feasible and realizes the distance from \(X_t\). As \(\|Pe_j\|^2=1-1/s\), the normalized violation gives
\[
                \boxed{d=t,\qquad e=\frac{4t^2}{\sqrt{s-1+16t^2}}.}           \tag{N10}
\]
In particular
\[
         \frac{s}{32}\le\frac{d^4}{e^2}
                       =\frac{s-1+16t^2}{16}\le\frac{s}{16}.
\]
At \(s=2\) the projected coordinate vectors are opposite in a line, and (N10) reads \(e=4t^2/\sqrt{1+16t^2}\). Both measured normals are nonzero. This endpoint needs no limiting argument in the dimension.

For any \(r>0\) take
\[
            t=\min\{1/4,\ (s-1)^{1/4}\sqrt r/2\}.
\]
Then \(e\le r\) and \(t\ge\frac14\min(1,s^{1/4}\sqrt r)\), since \(s-1\ge s/2\). The upper bound follows from (N8) and \(d\le1\). Including \(r=0\), we have proved
\[
 \boxed{\frac14\min(1,s^{1/4}\sqrt r)
    \le\mathcal M_{s,1}(r;1,1)
    \le\min(1,2s^{1/4}\sqrt r)\qquad(s\ge2).}                                 \tag{N11}
\]
For \(s=1\) the unit-bound class has modulus \(\min(1,r)\) by the one-row identity, attained using \(D=\{0\}\) in \(F=[0,1]\) with the positive normal. This example satisfies (S) since a nonzero evaluation point in one dimension admits no nonzero perpendicular vector.

For each fixed \(s\ge2\) the example satisfies \(d/\sqrt e\to(s-1)^{1/4}/2\) as \(t\downarrow0\). Also \(e(t)\) is continuous and strictly increasing for \(t>0\), as is seen by differentiation of (N10). The factor of order \(s^{1/4}\) is already needed when one takes the small-radius limit first. This proves Theorem 2. \(\square\)

### 4.4. Why a common radius of validity matters

The constant in (N8) is the extended constant of Section 1. For \(0<\epsilon\le1/2\) consider a separate one-source problem
\[
 D_\epsilon=\operatorname{conv}\{(0,0),(-1/4,\epsilon/4),(-1/4,-\epsilon/4)\},
 \quad X=(1/8,0),\quad F_\epsilon=\operatorname{conv}(D_\epsilon\cup\{X\}).
\]
All vertex distances are less than one. For every unit \((a,b)\),
\[
 W_{D_\epsilon}(a,b)\ge\max(|a|/4,\epsilon|b|/2)
       \ge \frac{\epsilon}{2\sqrt{1+4\epsilon^2}}>\epsilon/4 .
\]
The first bound uses the horizontal and vertical segments in the triangle. The second follows by bounding \(a^2+b^2\) in terms of that maximum. Every normalized cancelling test has cost at least the width in any one test direction. Thus for each individual problem the section modulus vanishes on \([0,\epsilon/4]\), and the whole-set estimate has constant one everywhere. The two unit normals obtained by normalizing \((\epsilon,\pm1)\) give true supports through zero. Their sum forces the first coordinate to be nonpositive, whence
\[
                  e=\epsilon/(8\sqrt{1+\epsilon^2}),\qquad d=1/8.
\]
Even \(e<\epsilon/4\) here. Allowing the radius in the section hypothesis to shrink with the problem while retaining only its local constant would give a false uniform conclusion. The families in Sections 3 and 4.2 satisfy the global inequalities with \(K=1\).

## 5. Grouping the rows by source

For every fixed integer \(q\ge1\) our claim is
\[
      \boxed{\mathcal M_{s,q}(r;K,R)
          \le C(q,K,R)s^{1/6}r^{1/3}
          \qquad(s\ge1,\ r\ge0).}                                             \tag{N12}
\]
The constant is independent of the ambient dimension, the number of repetitions and the index. First we give a reduction that does not use (L) or (S).

### 5.1. At most two groups per source

Take a supporting measurement with \(d>0,\ e\le r\) and a certificate (P). Retain the positive multipliers and collect the positions with the same source. For one nonempty collection write
\[
 v_i=\mu_i n_i,\qquad A=\sum_i v_i,\qquad L_2=\left(\sum_i\|v_i\|^2\right)^{1/2}>0 .
\]
If \(\|A\|\ge L_2/3\), keep the collection as a single group. Otherwise a sign choice has \(\|\sum_i\epsilon_i v_i\|\ge L_2\) by the same second moment as in Section 4.1. Let \(A_+,A_-\) be the two unsigned partial sums on the positive and negative positions. Then
\[
        A_++A_-=A,\qquad\|A_+-A_-\|\ge L_2,\qquad
        2\|A_\pm\|\ge L_2-\|A\|>2L_2/3.
\]
Both groups are nonempty, even when \(A=0\). Thus every group \(G\) from this source has
\[
 V_G=\sum_{i\in G}\mu_i n_i,\qquad
 b_G=\sum_{i\in G}\mu_i h_D(n_i),\qquad
 \|V_G\|\ge L_2/3 ,
\]
where \(L_2\) refers to the whole collection for \(D\).

### 5.2. What the grouping preserves

Replace the rows of \(G\) by \(V_G\cdot Z\le b_G\). This is a valid half-space for \(D\), since
\[
                    0\le h_D(V_G)\le b_G .
\]
Every original row used here is tight at \(Y\), so \(V_G\cdot Y=b_G\) and \(\sum_G V_G=u\). For any \(Z\) satisfying the grouped rows,
\[
                  u\cdot(Z-Y)=\sum_G V_G\cdot(Z-Y)\le0 .
\]
Thus the new projection is exactly \(Y\), with the same distance \(d\). The new intersection can be larger than the old one.

The normalization cost is bounded using the original signed violations,
\[
 \frac{[V_G\cdot X-b_G]_+}{\|V_G\|}
 \le\frac{r\sum_{i\in G}\mu_i}{\|V_G\|}
 \le\frac{r\sqrt{|G|}\,L_2}{L_2/3}
 \le3\sqrt{s}\,r .
 \tag{G}
\]
There are at most \(2q\) nonzero grouped rows. Throughout the argument a source is counted once for each distinct set and a row is counted once for each position.

### 5.3. A strict gap between the offset and the support

Consider \(D=tB_-\) in the two-dimensional domain (N3) and let
\[
  X=(-t-\delta,-t-\delta),\qquad 0<\delta<(\sqrt2-1)t .
\]
Then \(X\in2tB_-\). Use the two support normals \(-e_1,-e_2\) with offsets \(t\). We have
\[
 Y=(-t,-t),\qquad e=\delta,\qquad d=\sqrt2\,\delta,\qquad
 \mu_1=\mu_2=1/\sqrt2 .
\]
The collection satisfies the one-group criterion. Its row has
\[
       V=(-1,-1)/\sqrt2,\qquad b_G=\sqrt2\,t,\qquad h_D(V)=t .
\]
The grouped violation equals \(\sqrt2\,\delta\). Replacing the offset by the true support changes the violation to \((\sqrt2-1)t+\sqrt2\,\delta\). The ratio of this last violation to \(e\) diverges for fixed \(t\) as \(\delta\downarrow0\). This occurs under global \(K=R=1\). The extension proved next keeps the measured offsets in all signed identities.

## 6. The fixed-budget theorem for valid half-spaces

**Theorem 4.** Fix an integer \(s_0\ge3\) and \(K,R\ge1\). Suppose (L) and (S) hold through length \(s_0\), with all the sublists and repetitions of Section 1. For any \(1\le b\le s_0\) valid rows with unit normals and \(e\le r\),
\[
                        d^3\le C_0(s_0,K,R)\,r.                              \tag{V}
\]
The bound holds simultaneously over finite dimensions. The offsets can vary freely subject to \(b_i\ge h_i(n_i)\).

The supporting case is [F, Theorem 1]. We give the argument here, following the section lemmas of [F] and making every use of the measured offsets explicit. The extension applies to an arbitrary list of valid rows, including the normalized rows of Section 5. The hypotheses on sections and whole sets stay unchanged.

### 6.1. Estimates along a sequence

In Sections 6–10, for nonnegative quantities, \(A\lesssim B\) denotes \(A\le C B\) with a finite constant independent of the term of the sequence under consideration. When positive conditioning bounds are fixed on a subsequence, intermediate constants may depend on them. We will check how this gives the uniform conclusion (V). We use \(A\asymp B\) for both inequalities. The expression \(U\gg\tau\) in a contradiction argument means \(U>0\) and \(\tau/U\to0\).

Suppose (V) fails. Since \(d=0\) for \(e=0\), and \(d=e\) for one row, choose a sequence with a fixed \(2\le b\le s_0\), \(0<e\le r,\ d>0\) and
\[
 \begin{gathered}
 d\le\operatorname{dist}(X,P_{[b]})\le K B_X,\qquad d\le\|X\|\le R,\\
 r=o(d^3),\qquad \zeta=r/d=o(d^2),\qquad
 \zeta/d^2=o(1),\qquad \zeta^2/d=o(r).
 \end{gathered}                                                               \tag{C}
\]
The distance comparison uses containment of every source in its own measured half-space. We have \(\zeta=o(d)\) and \(\zeta/d=o(1)\) by boundedness of \(d\). There is no need to assume \(d\to0\).

### 6.2. Two elementary facts

**Separation on a linear section.** Let \(F_0=F\cap L^\perp\). If \(v\cdot Z\ge-H\) there, with \(H\ge0\), then for every \(\epsilon>0\) some \(\ell\in L\) satisfies \(h_F(-v+\ell)\le H+\epsilon\). Indeed the compact convex image
\[
               \{(\pi_L Z,v\cdot Z):Z\in F\}
\]
is disjoint from the closed ray \(\{(0,y):y\le-H-\epsilon\}\). Strictly separate the image on the higher side. The coefficient of the last coordinate is nonnegative by unboundedness of the ray and positive since the image contains zero. Normalize that coefficient to one and use the coefficient on \(L\) with the indicated sign. The upper version follows by changing \(v\) to \(-v\). If \(\pi_L F\) contains the centered closed ball of radius \(\rho>0\), then
\[
                  \rho\|\ell\|\le h_F(\ell)\le h_F(v)+H+\epsilon.
\]
Passing to a limit at the given index allows \(\epsilon=0\), including \(H=0\).

**Stable columns.** Suppose \(t_1,\ldots,t_m\) span \(L\), sum to zero and their column map \((c_i)\mapsto\sum_i c_i t_i\) has a linear right inverse on \(L\) of Euclidean operator norm at most \(B\). A basis of columns with least singular value \(\sigma>0\) gives such an inverse with bound \(1/\sigma\), using zero off the basis. For \(a\in L\) first use the inverse, then add the same number \(1+(B+1)\|a\|\) to every coefficient. We obtain
\[
            a=\sum_i c_i t_i,\qquad 1+\|a\|\le c_i\le1+(2B+1)\|a\|.
 \tag{A}
\]
Adding just \(B\|a\|\) instead yields nonnegative coefficients of sum at most \(2mB\|a\|\). Apply this last representation to \(y/\|y\|\) for \(0\ne y\in L\) and take inner products with \(y\). Thus
\[
                    \max_i t_i\cdot y\ge(2mB)^{-1}\|y\|\quad(y\in L).
 \tag{A1}
\]

### 6.3. Finite-dimensional compactness used in the proof

For a bounded list of at most \(s_0\) vectors in varying spaces, embed the span of the list isometrically into \(\mathbb R^{s_0}\) term by term and take a subsequence of convergent columns. Equivalently one can take limits of their Gram matrices. Column lengths, ranks of limiting independent sublists and lower singular value bounds have their usual Euclidean meanings in these coordinates. A current basis consists of the **current** columns at indices independent in the limit. All estimates involving the original sets, projections and section points continue to be made in their original spaces. Each later change of coordinates preserves the Gram matrices of the current columns. The only compactness of sets across indices that we use is in a leading span of bounded dimension, as proved in Section 8.

## 7. Reversing a one-sided bound on a section

**Lemma 1.** Let \(A_1,\ldots,A_m,C_1,\ldots,C_n\) be simultaneous sources, with \(m\ge2,\ n\ge1,\ m+n\le s_0\). Let the leading vectors \(t_i\) satisfy the assumptions of (A), with \(\dim L\ge1\) and \(0<c_*\le\|t_i\|\le C_*\). Let \(\|u_j\|\le1\), \(v=\sum_j u_j\), \(F_0=F\cap L^\perp\). Suppose \(\tau\ge0\) and
\[
 h_{A_i}(t_i)\le\tau,\qquad h_{C_j}(u_j)\le\tau,\qquad
 v\cdot Z\ge-\tau\quad(Z\in F_0).
\]
Then
\[
                 \sup_{Z\in F_0}|v\cdot Z|\le C_{\rm rev}\tau.                \tag{R}
\]
The constant may depend on \(s_0,K,R,c_*,C_*,B\). It is independent of all positive residual length ratios and of the smallest positive residual length.

**Proof.** Prove the result first for positive \(\tau\), then decrease the tolerance to zero when needed. Drop zero residual vectors. If none remain the sum is zero. We use induction on their number \(n\), keeping the stated conditioning parameters fixed. The negative side is already bounded. A contradiction sequence for the positive side has
\[
               U=\max_{Z\in F_0} v\cdot Z\gg\tau .
\]

### 7.1. One residual direction

Write \(C=C_1\). It suffices to prove the unit case. For \(0<\|v\|\le1\) apply it to \(v/\|v\|\) with tolerance \(\tau/\|v\|\) and multiply back by \(\|v\|\). Now let \(\|v\|=1\), and take \(Y\in F_0\) with \(v\cdot Y=U\). Every unit \(w\in L\) has a representation \(w=\sum_i c_i t_i\) by (A) with \(1\le c_i\le2B+2\). At \(Y\) the vectors \(c_i t_i,-w\) give an exact test. The distance to \(C\) is at least \(U-\tau\). By (S),
\[
       U-\tau\le K\,\frac{m(2B+2)\tau+h_C(-w)}{\min(c_*,1)} .
\]
It follows uniformly in \(w\), for all sufficiently late terms, that
\[
   \overline B_L(0,\kappa U)\subseteq K_C=\pi_L C,\qquad
   \kappa=\min(c_*,1)/(2K).
 \tag{R1}
\]
Indeed every unit support of the projection is at least \(\kappa U\), which implies the inclusion by separation.

Use Section 6.2 to take \(\ell\in L\) with \(h_F(-v-\ell)\le2\tau\). Since \(h_C(v)\le\tau\),
\[
        h_{K_C}(-\ell)\le3\tau,\qquad \|\ell\|\le3\tau/(\kappa U).
\]
We will need a nonnegative representation with control over every coordinate of the basis it selects.

### 7.2. Avoiding zero coordinates in every basis

Define the compact convex set
\[
        \mathcal Q=\{g\in L:h_{K_C}(-g)\le1\}.
\]
It contains the centered ball of radius \(1/R\) and is contained in the one of radius \(1/(\kappa U)\) by (R1). Put \(k=\dim L\). For every index set \(J\) selecting a basis of \(k\) leading columns and every \(i\in J\), denote the corresponding coordinate functional by \(\lambda_{Ji}\) and set
\[
                  D_{Ji}=\max_{g\in\mathcal Q}|\lambda_{Ji}(g)|>0.
\]
There are \(N\le m2^m\) functionals counted with their basis labels. Choose \(g\in1000N^2\mathcal Q\) such that
\[
          |\lambda_{Ji}(\ell+\tau g)|\ge100\tau D_{Ji}\quad\text{for all }J,i.
 \tag{R2}
\]
For existence, take \(g_a\in\mathcal Q\) attaining the absolute maximum of each labeled functional \(a\). Form \(g=\sum_a r_a g_a\) with independent uniform \(r_a\in[0,1000N]\). The dilation follows from convexity and \(0\in\mathcal Q\). With the other coefficients fixed, the absolute slope in the \(a\)-th test is \(\tau D_a\). The forbidden interval has length at most 200. Summing the failure probabilities gives at most \(1/5\). This choice requires no simultaneous bound on the condition numbers of all the bases.

Put \(H=-\tau g,\ \xi=\ell-H,\ q=v+H\). Then
\[
 \|H\|+\|\xi\|\lesssim\tau/U=o(1),\qquad
 h_C(H)\le1000N^2\tau,\qquad q+\xi=v+\ell.
\]
Among representations \(\xi=\sum_i c_i t_i,\ c_i\ge0\), first minimize the coefficient sum and then the number of positive coefficients. The nonnegative representation from Section 6.2 bounds the minimum sum by \(2mB\|\xi\|\). Restriction to this sum or less gives compactness. The positive columns are independent. Otherwise orient a dependence on them to have nonnegative coefficient sum and at least one positive entry. Subtract a positive multiple until a coefficient first vanishes. Either the sum falls, or it stays fixed while the number of positive entries falls. Both contradict the choice.

Extend the independent columns to a basis \(J\) of the leading family. Any added column would have zero coordinate for \(\xi=\ell+\tau g\), contradicting (R2). Thus exactly \(k\) positive columns occur, and
\[
       \xi=\sum_{i\in J}c_i t_i,\qquad
       \sum_{i\in J} c_i\lesssim\tau/U,\qquad c_i\ge100\tau D_{Ji}.
\]

### 7.3. An exact test in the selected basis

Solve \(t_i\cdot P_0=10\tau/(k c_i)\) for \(P_0\in L\), \(i\in J\). For every \(g'\in\mathcal Q\),
\[
                |g'\cdot P_0|\le\sum_{i\in J}D_{Ji}\frac{10\tau}{k c_i}
                              \le1/10 .
\]
This implies \(P_0\in K_C\). If it lay outside, (R1) would allow a strict separating direction to be normalized to have support one and value greater than one at \(P_0\). Its negative would belong to \(\mathcal Q\), a contradiction.

Lift \(P_0\) to \(P_C\in C\). The equations for \(P_0\) and \(\ell/(3\tau)\in\mathcal Q\) give
\[
    \xi\cdot P_C=10\tau,\qquad |\ell\cdot P_C|\le3\tau/10,\qquad
    -12\tau\le q\cdot P_C\le-8\tau .
\]
For the last inequality use \(q=v+\ell-\xi\), \(v\cdot P_C\le\tau\) and \((v+\ell)\cdot P_C\ge-2\tau\). Since \(q\cdot Y=U\), set
\[
           \rho=U/(U-q\cdot P_C)=1-o(1),\qquad
           Z=(1-\rho)Y+\rho P_C\in F .
\]
We have \(q\cdot Z=0,\ (v+\ell)\cdot Z=\xi\cdot Z=10\rho\tau\) and \(c_i t_i\cdot Z=10\rho\tau/k\) for \(i\in J\). The vectors
\[
                 q\ \text{at }C,\qquad
                 c_i t_i-(v+\ell)/k\ \text{at }A_i\quad(i\in J)
\]
cancel and are individually orthogonal to \(Z\). Their lengths are \(1+o(1)\) and \(1/k+o(1)\), respectively. The support sum is bounded by
\[
      \tau+h_C(H)+\tau\sum_{i\in J}c_i+h_F(-v-\ell)=O(\tau).
\]
By (S) and then (L), \(Z\) is within \(O(\tau)\) of \(P_J^A=\bigcap_{i\in J} A_i\). However,
\[
   10\rho\tau=\xi\cdot Z
       \le h_{P_J^A}(\xi)+\|\xi\|\operatorname{dist}(Z,P_J^A)
       \le \tau\sum_{i\in J}c_i+o(\tau)=o(\tau).
\]
This is impossible since \(\rho\to1\). It proves the one-residual case.

### 7.4. Several residual directions

Let \(n\ge2\) and assume the result for fewer residual positions. With every \(u_j\ne0\) define
\[
   G=\{(u_j\cdot Z)_{j=1}^n:Z\in F_0\},\qquad
   h_G(\mathbf1)=U\gg\tau,\qquad h_G(-\mathbf1)\le\tau.
\]
This compact convex set contains zero. Take any \(\lambda\in[0,1]^n\) with \(\min\lambda_j=0,\ \max\lambda_j=1\). Apply induction to the nonzero \(\lambda_j u_j\) with tolerance \(\tau+h_G(-\lambda)\). The sum on \(F_0\) is bounded below by \(-h_G(-\lambda)\), and all the support bounds hold. Repeat with the nonzero \((1-\lambda_j)u_j\) using \(\tau+h_G(\lambda-\mathbf1)\). Both sublists are proper and nonempty. Taking the maximum of the finitely many smaller-list constants gives, uniformly in \(\lambda\),
\[
 \begin{aligned}
 h_G(\lambda)&\lesssim\tau+h_G(-\lambda),\\
 h_G(\mathbf1-\lambda)&\lesssim\tau+h_G(\lambda-\mathbf1)
                           \lesssim\tau+h_G(\lambda).
 \end{aligned}
\]
Now \(U\le h_G(\lambda)+h_G(\mathbf1-\lambda)\), so first \(h_G(\lambda)\gtrsim U\) and then \(h_G(-\lambda)\gtrsim U\) along the sequence. Absorb the additive \(\tau\) **before rescaling** to get \(h_G(\lambda)\lesssim h_G(-\lambda)\).

For any \(w\in\mathbb R^n\) with \(\max_j w_j=1\), set \(\nu=\mathbf1-w\). If nonzero, divide by its maximum coordinate, apply the preceding homogeneous comparison and undo the division. This proves
\[
       h_G(\nu)\lesssim h_G(-\nu)\le h_G(w)+\tau
\]
even for unbounded \(\max_j\nu_j\). The zero case is immediate. Since \(U\le h_G(w)+h_G(\nu)\), it follows that \(h_G(w)\gtrsim U\). By homogeneity and \(0\in G\), for some \(c>0\) we have \(h_G(w)\ge cU\max(0,\max_j w_j)\) for all \(w\). Separation now yields
\[
              cU\operatorname{conv}\{0,e_1,\ldots,e_n\}\subseteq G .
\]
For each probability vector \(\theta\) we may therefore choose \(Y_\theta\in F_0\) such that \(u_j\cdot Y_\theta=cU\theta_j\) for all \(j\).

### 7.5. Keeping all test vectors nonzero

Choose \(\ell\in L\) with \(h_F(-v-\ell)\le2\tau\) by Section 6.2. Represent \(\ell=\sum_i c_i t_i\) using (A), so \(1+\|\ell\|\le c_i\lesssim1+\|\ell\|\). Put \(V=v+\ell\). At \(Y_\theta\) take
\[
                   c_i t_i,\qquad u_j-\theta_j V.
\]
The vectors sum to zero, and each is orthogonal to \(Y_\theta\) since \(V\cdot Y_\theta=cU\). Their total support is at most
\[
       \tau\sum_i c_i+n\tau+h_F(-V)\lesssim\tau(1+\|\ell\|).
\]
To obtain lower bounds on their lengths put \(\epsilon_n=1/(2n^3)\), \(a=(1,\ldots,1,1-n)\in\mathbb R^n\) and use the \(n+1\) choices
\[
                    \theta^{(l)}=\mathbf1/n+l\epsilon_n a,\qquad 0\le l\le n.
\]
Each coordinate is at least \(1/(2n)\), and any two choices differ by at least \(\epsilon_n\) in each fixed coordinate. If \(\|u_j\|\ge2\|V\|\), its corrected length is at least \(\|u_j\|/2\). Otherwise two choices both giving length below \((\epsilon_n/8)\max(\|u_j\|,\|V\|)\) would, by subtraction, give a difference smaller than \(\epsilon_n\|V\|\). Thus at most one choice per position is excluded, and there is a common \(\theta\) for which
\[
        \|u_j-\theta_j V\|\ge(\epsilon_n/8)\max(\|u_j\|,\|V\|)\quad(1\le j\le n).
\]
At this point \(\operatorname{dist}(Y_\theta,C_j)\ge(cU\theta_j-\tau)/\|u_j\|\gtrsim U/\|u_j\|\).

Let \(\delta_0=\min_j\|u_j\|>0\). If \(\|\ell\|\le2n\), the shortest vector has length at least a fixed multiple of \(\delta_0\), and the largest distance is at least a fixed multiple of \(U/\delta_0\). If \(\|\ell\|>2n\), then \(\|V\|\ge\|\ell\|/2\) because \(\|v\|\le n\). The shortest vector has length bounded below by a fixed multiple of \(1+\|\ell\|\) and the largest distance by a fixed multiple of \(U\). In either case their product is at least a fixed multiple of \(U(1+\|\ell\|)\), contradicting (S) and the support sum bound. This completes the induction. \(\square\)

## 8. Width in the leading subspace

### 8.1. A ball centered at the specified point

**Lemma 2.** Let \(2\le m\le s_0\) leading columns satisfy the length, cancellation and right inverse bounds of Lemma 1 along a sequence, with corresponding sources \(D_i\) and current span \(L\) of dimension \(k\ge2\). Suppose that
\[
             M=\max_{Z\in F}\|\pi_L Z\|>0,\qquad
             \max_i h_i(t_i)=o(M).
\]
Then for some \(c>0\) and all sufficiently late terms,
\[
                         \overline B_L(0,cM)\subseteq\pi_L F.                \tag{W}
\]

**Proof.** Suppose along a subsequence the ratio of the largest centered radius to \(M\) tends to zero. Fix \(m,k\) by further extraction and identify the current \(L_\nu\) isometrically with \(\mathbb R^k\). Set
\[
    G_\nu=M_\nu^{-1}\pi_{L_\nu}F_\nu,\qquad
    E_{i,\nu}=M_\nu^{-1}\pi_{L_\nu}D_{i,\nu}.
\]
They are compact convex subsets of the unit ball containing zero. Take simultaneous Hausdorff limits \(G,E_i\) and limits \(t_{i,\nu}\to\bar t_i\) in these coordinates. For compactness, use successively finer finite nets of the unit ball and stabilize which net balls meet each of the finitely many sets. A diagonal subsequence is Hausdorff Cauchy. The limit points of selections give the compact limits, with convexity and inclusions preserved. We have
\[
       \max_{y\in G}\|y\|=1,\qquad E_i\subseteq G,\qquad h_{E_i}(\bar t_i)=0,
       \qquad g(y)=\max_i\bar t_i\cdot y\ge\kappa\|y\|
\]
for some \(\kappa>0\) by (A1).

For any permitted list from the \(E_i\), including repetitions, and any nonzero vectors \(q_i\) cancelling and individually orthogonal to \(y\in G\), the limit satisfies
\[
            \max_i\operatorname{dist}(y,E_i)
              \le K\frac{\sum_i h_{E_i}(q_i)}{\min_i\|q_i\|}.                 \tag{D+}
\]
At \(y=0\) this follows from containment. Otherwise take \(y_\nu\to y\) in \(G_\nu\), lift to \(Y_\nu\in F_\nu\) with projection \(M_\nu y_\nu\) and use the same orthogonal projection on every test vector,
\[
                   q_{i,\nu}=q_i-\frac{q_i\cdot y_\nu}{\|y_\nu\|^2}y_\nu.
\]
The vectors cancel exactly, are orthogonal to the lifts, and converge to the prescribed nonzero vectors. In the original spaces
\[
        \operatorname{dist}(y_\nu,E_{i,\nu})\le\beta_{i,\nu}(Y_\nu)/M_\nu,
        \qquad h_{D_{i,\nu}}(q_{i,\nu})=M_\nu h_{E_{i,\nu}}(q_{i,\nu}).
\]
Apply (S), divide by \(M_\nu\) and pass to the limit. The unit ball bound and Hausdorff convergence give continuity of the supports at varying directions and convergence of distances. Only the individual distances enter this transport. No assertion about intersections of projected sources is required.

If \(G\) has lower dimension, choose a unit vector perpendicular to its span, a nonzero \(y\in G\) and a position \(i\) with \(\bar t_i\cdot y>0\). The two opposite perpendicular vectors at two copies of \(E_i\) have zero total support. By (D+) this forces \(y\in E_i\), a contradiction.

### 8.2. A fixed active set at the boundary

Suppose now that \(0\in\partial G\). Let \(n\) be an inward unit normal, so \(n\cdot y\ge0\) on \(G\). By full dimension,
\[
 G_\rho=G\cap\{y:n\cdot y\ge\rho\},\qquad m_\rho=\min_{y\in G_\rho}g(y)
\]
are well defined for small positive \(\rho\), with \(G_\rho\) nonempty compact convex and \(m_\rho\ge\kappa\rho\). Take a minimizer \(y_\rho\). There is \(w_\rho\in\operatorname{conv}\{\bar t_i\}\) such that
\[
            w_\rho\cdot y_\rho=g(y_\rho)=m_\rho,\qquad
            w_\rho\cdot z\ge m_\rho\quad(z\in G_\rho).
\]
Indeed the compact convex image \(\{(\bar t_i\cdot z)_i:z\in G_\rho\}\) misses the open orthant with all coordinates below \(m_\rho\). A separating functional, oriented to be larger on the image, has nonnegative entries by unboundedness of the orthant below. Normalize its entries to sum to one. They give the desired combination, with equality at \(y_\rho\) since the maximum entry there is \(m_\rho\). Positive coefficients can occur only among the active indices \(A_\rho=\{i:\bar t_i\cdot y_\rho=m_\rho\}\).

Along \(\rho\downarrow0\), pass to a subsequence with \(A_\rho=A\) fixed and \(w_\rho\to w\). Then \(w\) belongs to the convex hull of the active directions. Every \(z\) of positive height \(n\cdot z>0\) lies in all sufficiently late \(G_\rho\), and these points are dense in \(G\) by mixing with one positive-height point. Hence \(w\cdot z\ge0\) on \(G\). Fix **one** point \(y_*=y_\rho\) of this subsequence. The fixed active set gives
\[
                     w\cdot y_*=\bar t_i\cdot y_*=g(y_*)>0\quad(i\in A).
\]
The values \(m_\rho\) themselves may tend to zero.

If \(w\) differs from every active direction, write \(w=\sum_{i\in J}\lambda_i\bar t_i\) with \(J\subseteq A,\ \lambda_i>0,\ \sum\lambda_i=1\). The vectors \(\lambda_i(\bar t_i-w)\) are nonzero, cancel and are orthogonal to \(y_*\). Their individual supports on \(E_i\) are at most \(\lambda_i(h_{E_i}(\bar t_i)+h_G(-w))=0\). Equation (D+) would give \(y_*\in E_i\) at those positions, contradicting the positive inner product.

If \(w=\bar t_j\) for an active position, first suppose \(0\ne y\in G\cap w^\perp\). Choose \(i\) with \(\bar t_i\cdot y>0\) and use \(w,-w\) at \(E_j,E_i\). Both supports vanish, contradicting (D+) at \(i\). Hence \(G\cap w^\perp=\{0\}\). Now \(w\cdot G\ge0\) and \(h_{E_j}(w)=0\) force \(E_j=\{0\}\). Since \(k\ge2\), a unit direction in \(\mathbb R^k\) perpendicular to \(y_*\) exists. Its two signs at two copies of \(E_j\) contradict (D+) once more.

Thus zero is interior to \(G\). Uniform convergence of support functions on the unit sphere gives a positive centered radius for all sufficiently late \(G_\nu\), contradicting the choice of subsequence. This proves (W). \(\square\)

### 8.3. A transverse estimate with a signed support bound

**Lemma 3.** Suppose the leading directions satisfy the length, cancellation and right inverse bounds of Lemma 1 in \(L\) of dimension at least one. Along a sequence with \(d>0\), assume for a fixed \(c>0\) and \(H\ge0\) that
\[
   \overline B_L(0,cd)\subseteq\pi_L F,\qquad
   \max_i h_i(t_i)=o(d),\qquad
   |q\cdot Z|\le H\quad(Z\in F\cap L^\perp).
\]
Then for all sufficiently late terms the same vector \(\ell\in L\) satisfies both bounds
\[
                  \|q-\ell\|\lesssim H/d,\qquad h_F(-q+\ell)\le H.           \tag{T}
\]

**Proof.** Write \(\rho=cd\), \(M=\max_F\|\pi_L Z\|\ge\rho\). Section 6.2 supplies \(\ell_-,\ell_+\in L\) with
\[
          h_F(-q+\ell_-)\le H,\qquad h_F(q-\ell_+)\le H.
\]
Then \(\rho\|\ell_--\ell_+\|\le2H\). Put \(v=q-\ell_-\). We have
\[
             h_F(-v)\le H,\qquad h_F(v)\le H+2HM/\rho\le3HM/\rho.
\]
Choose \(Y\in F\) with \(\|\pi_LY\|=M\), and set
\[
                     z=v-\frac{v\cdot Y}{M^2}\pi_LY .
\]
Then \(z\cdot Y=0\) and \(\|z-v\|\le3H/\rho\). The change lies in \(L\), so its support in either sign is at most \(M\|z-v\|\). Consequently \(W_F(z)\le12HM/\rho\).

By (A1) some \(t_i\) has \(t_i\cdot Y\ge\kappa M\) for fixed \(\kappa>0\). Since \(h_i(t_i)=o(d)\), for sufficiently late terms \(\beta_i(Y)\ge\kappa M/(2C_*)\). If \(z\ne0\), (S) for \(z,-z\) at two copies of this source gives
\[
                \frac{\kappa M}{2C_*}\le \frac{12KHM}{\rho\|z\|}.
\]
Thus \(\|z\|\le24KC_* H/(\kappa\rho)\), also true when \(z=0\). In particular \(H=0\) forces \(z=0\). Take \(\ell=\ell_-\) and add the bound for \(\|z-v\|\) to conclude. \(\square\)

## 9. Recovering a set of leading positions

**Lemma 4.** On the sequence (C), let \(W_i\) be vectors at the original positions, possibly zero, satisfying
\[
   \sum_i W_i=0,\qquad W_i\cdot X=0,\qquad
   \max_i\|W_i\|\asymp1,\qquad \sum_i h_i(W_i)=O(\zeta).                       \tag{E}
\]
Pass to a subsequence of convergent columns as in Section 6.3. Let \(I\) be the positions with nonzero limit \(\bar W_i\), \(J=[b]\setminus I\). At least two limits are nonzero. Choose indices \(B_0\subseteq I\) forming a basis of the limiting span. Set \(L=\operatorname{span}\{W_i:i\in B_0\}\subseteq X^\perp\) at the current term. Its dimension \(k\) equals the limiting rank for all sufficiently late terms. Then
\[
 \boxed{\begin{gathered}
       \operatorname{dist}(X,P_I)=O(\zeta),\qquad
       \max_{i\in I}\operatorname{dist}(W_i,L)=O(\zeta/d),\\
       \overline B_L(0,cd)\subseteq\pi_L F
 \end{gathered}}                                                               \tag{E1}
\]
for some \(c>0\) on the subsequence. Moreover there are \(t_i^*\in L,\ i\in I\), such that
\[
     \sum_{i\in I} t_i^*=0,\qquad t_i^*-W_i=o(1),\qquad
     \max_{i\in I} h_i(t_i^*)=O(\zeta).                                       \tag{E2}
\]
Their columns at \(B_0\) form a uniformly stable basis of the current \(L\).

**Proof.** Write \(Q=\sum_{j\in J}W_j=-\sum_{i\in I}W_i\) and \(a=\max_{j\in J}\|W_j\|\), setting the empty maximum to zero. Then \(a=o(1)\) and \(\|Q\|\le s_0 a\). All support costs in (E) and (E2) use the actual sources.

### 9.1. Preliminary width in rank at least two

Suppose \(k\ge2\). Let \(M=\max_{Y\in F}\|\pi_LY\|\) and \(B_*=\max_{Y\in F,i\in[b]}\beta_i(Y)\). For every \(Y\) choose a unit vector in \(L\cap Y^\perp\). Its two signs at two copies of each source cost at most \(2M\). By (S) and (C),
\[
                         B_*\le2KM,\qquad M\ge d/(2K^2).
\]
Set
\[
 s_i=\pi_LW_i-|I|^{-1}\sum_{l\in I}\pi_LW_l,\qquad
 p_i=s_i-W_i,\qquad \delta=a+\max_{i\in I}\|p_i\|.
\]
A representation of \(\bar W_i\) by the limiting basis, transferred to the current columns, shows \(\operatorname{dist}(W_i,L)=o(1)\). The subtracted mean has norm \(O(a)\), so \(\delta=o(1)\). The \(s_i\) sum to zero and have the prescribed limits.

Each \(p_i\) is a bounded signed combination of the leading \(W_l\) since the current basis has a bounded inverse on its span. Extend the coefficients by zero on \(J\). By (E), adding a sufficiently large common constant to the coefficients for either sign gives bounded nonnegative representations of \(p_i,-p_i\) by the full list. Therefore \(h_{P_{[b]}}(\pm p_i)\lesssim\zeta\). Every point of \(F\) is within \(K B_*\) of \(P_{[b]}\) by (L). Consequently
\[
                      h_F(\pm p_i)\lesssim\zeta+\delta M.                     \tag{E3}
\]
We have \(h_i(s_i)\le h_i(W_i)+h_F(p_i)=o(M)\) by (C). The \(s_i\) at \(B_0\) are a stable basis of \(L\) for sufficiently late terms. Lemma 2 gives \(\overline B_L(0,c'M)\subseteq\pi_L F\) for some fixed \(c'>0\). This establishes the ball in (E1) before we improve the support estimates.

### 9.2. Minimization and a signed combination estimate

Define \(c_*=\min_{i\in I}\|\bar W_i\|>0\) and let \(\sigma_*>0\) be the least singular value of the limiting basis at \(B_0\). Choose a fixed
\[
                  0<\eta_0\le\min(c_*/4,\sigma_*/(4\sqrt k)).
\]
Minimize \(\max_{i\in I}h_i(t_i)\) over
\[
             t_i\in L,\qquad\sum_{i\in I}t_i=0,\qquad
             \max_{i\in I}\|t_i-s_i\|\le\eta_0.
\]
The feasible set is compact and contains the \(s_i\), so its minimum \(H\) is \(o(M)\). For sufficiently late terms all these families have lengths at least \(c_*/2\) and a common upper bound. At \(B_0\) the perturbation of the limiting column map has norm at most \(\sqrt k\max_{i\in B_0}\|t_i-\bar W_i\|\le\sigma_*/2\). The right inverse bound \(2/\sigma_*\) works throughout this neighborhood.

At a minimizer the test on \(F_0=F\cap L^\perp\), followed by (S) and (L), gives \(\operatorname{dist}(Z,P_I)\lesssim H\) there. For \(Y\in P_I\),
\[
                     Q\cdot Y=-\sum_{i\in I}W_i\cdot Y\ge-O(\zeta).
\]
Thus \(Q\cdot Z\ge-O(\zeta+aH)\) on \(F_0\). If \(a>0\), apply Lemma 1 to the minimizing leading family and the nonzero \(W_j/a\) from \(J\). Their supports are \(O(\zeta/a)\). A sufficiently large fixed multiple of \(H+\zeta/a\) covers all hypotheses of that lemma. Multiplying back by \(a\) gives
\[
                        |Q\cdot Z|\lesssim\zeta+aH\quad(Z\in F_0).           \tag{E4}
\]
For \(a=0\), use \(Q=0\).

The following observation will also apply on moving sections in rank one. On any section where \(\operatorname{dist}(Z,P_I)\lesssim H\) and (E4) hold, let \(p=\sum_{i\in I}c_iW_i\) with \(|c_i|\le C\). For a fixed \(C'\ge C\),
\[
                   \pm p-C'Q=\sum_{i\in I}(\pm c_i+C')W_i
\]
is a nonnegative combination in either sign. Its support on \(P_I\) is \(O(\zeta)\), and its norm is \(O(\|p\|+a)\). Evaluate at a nearest point in \(P_I\), pay the displacement cost and restore \(C'Q\) by (E4). We obtain
\[
                         |p\cdot Z|\lesssim\zeta+(\|p\|+a)H.                 \tag{E5}
\]

### 9.3. Rebalancing in the current span

Apply (E5) to \(p_i\) on \(F_0\). By the upper version of section separation, choose \(\ell_i\in L\) with \(h_F(p_i-\ell_i)\lesssim\zeta+\delta H\). The ball of Section 9.1 and (E3) give
\[
        c'M\|\ell_i\|\le h_F(-\ell_i)
             \le h_F(p_i-\ell_i)+h_F(-p_i)\lesssim\zeta+\delta M .
\]
Thus \(\ell_i=o(1)\). Put \(U_i=s_i-\ell_i\in L\). We have
\[
       h_i(U_i)\le h_i(W_i)+h_F(p_i-\ell_i)\lesssim\zeta+\delta H,\qquad
       \sum_{i\in I}U_i=-\sum_{i\in I}\ell_i.
\]
The \(U_i\) at \(B_0\) still converge to the same independent limits. Using only those basis columns solve \(\sum_{i\in I}u_iU_i=\sum_{i\in I}\ell_i\), with coefficients \(u_i=o(1)\), zero off \(B_0\). Now \(t_i^*=(1+u_i)U_i\) give exact cancellation, positive factors and \(\max_i\|t_i^*-s_i\|=o(1)\). They belong to the minimization region. Minimality yields
\[
                        H\lesssim\zeta+\delta H .
\]
Absorb the term with \(\delta=o(1)\). Both \(H\) and every \(h_i(t_i^*)\) are \(O(\zeta)\). The rebalanced vectors satisfy (E2) and retain the specified limits. Membership of a minimizer in a fixed neighborhood alone would not give those limits.

Equation (E5) now bounds \(|p_i\cdot Z|\) by \(O(\zeta)\) on \(F_0\). Use Lemma 3 with the rebalanced family of support \(O(\zeta)=o(d)\). It gives
\[
                \operatorname{dist}(W_i,L)=\operatorname{dist}(p_i,L)
                   \lesssim\zeta/d .
\]
Since \(X\in F_0\), the distance estimate to \(P_I\) proves the remaining conclusion of (E1) in this rank.

### 9.4. Rank one and moving sections

Let \(e_0\) be the unit vector in the direction of the current chosen basis column, with \(L=\mathbb R e_0\). In this case write
\[
       p_i=W_i\cdot e_0,\qquad g_i=W_i/p_i,\qquad
       \sigma_i=\operatorname{sgn}(p_i)\quad(i\in I).
\]
The nonzero collinear limits imply \(|p_i|\asymp1\) and \(\delta=\max_i\|g_i-e_0\|=o(1)\). Each \(g_i\cdot e_0=1\), one \(g_i=e_0\) exactly and both signs occur since \(\sum_{i\in I}p_i=-Q\cdot e_0=o(1)\). Let
\[
                     H=\max_{i,j\in I}h_i(\sigma_i g_j).
\]
For any \(t\in\operatorname{conv}\{g_i:i\in I\}\), \(1\le\|t\|\le1+\delta\). Choose a positive and a negative position and test \(t,-t\) there. Both supports are at most \(H\) by convexity. Each position has an opposite-sign partner. Applying (S) to these pairs and then (L) to the full leading list gives \(\operatorname{dist}(Z,P_I)\lesssim H\) for every \(Z\in F\cap t^\perp\).

To prove (E4) on this moving section, use one opposite pair as leading columns in Lemma 1. The column map \((b_1,b_2)\mapsto(b_1-b_2)t\) has the right inverse \(y\mapsto(t\cdot y,-t\cdot y)/(2\|t\|^2)\) on \(\mathbb Rt\), of norm \(1/(\sqrt2\|t\|)\). The bounds on the leading lengths and the right inverse are uniform in \(t\). Use the lower bound for \(Q\cdot Y\) on the full \(P_I\) and the distance estimate just proved to obtain the one-sided hypothesis on the section. For \(a>0\) use the nonzero \(W_j/a\) with tolerance a fixed multiple of \(H+\zeta/a\), and for \(a=0\) use \(Q=0\). This gives (E4) uniformly in \(t\). Apply (E5) to \(g_i-g_j=W_i/p_i-W_j/p_j\), a bounded signed combination of norm at most \(2\delta\). We conclude for every pair of leading positions that
\[
 \begin{aligned}
       |(g_i-g_j)\cdot Z|&\lesssim\zeta+(\delta+a)H\\
       &\hspace{4mm}(Z\in F\cap t^\perp,\ t\in\operatorname{conv}\{g_l:l\in I\}).
 \end{aligned}                                                               \tag{E6}
\]

### 9.5. Finding both sides of the interval

Choose \(f\in[b]\) with \(\beta_f(X)\ge d/K\), possible by (C). For each \(i\in I\), \(g_i\perp X\) and \(h_i(\sigma_i g_i)=h_i(W_i)/|p_i|=O(\zeta)\). Apply (S) at \(X\) to \(\sigma_i g_i,-\sigma_i g_i\) at \(i,f\), allowing repetition. This gives
\[
         h_F(-\sigma_i g_i)\ge h_f(-\sigma_i g_i)
             \ge \|g_i\|d/K^2-O(\zeta)\gtrsim d .
\]
Take \(Y\in D_i\) and \(j\in I\) attaining \(H=\sigma_i g_j\cdot Y\). If \(\sigma_i g_i\cdot Y\le0\), some convex combination \(t\) of \(g_i,g_j\) is orthogonal to \(Y\), and \(H\le|(g_j-g_i)\cdot Y|\) is bounded by (E6). Otherwise \(0<\sigma_i g_i\cdot Y=O(\zeta)\). Mix \(Y\) with a point of \(F\) where \(\sigma_i g_i\) has value at most \(-c d\). A fraction \(O(\zeta/d)\) reaches \(Z\in F\cap g_i^\perp\). The error in the directional difference is at most \(2\delta\|Y-Z\|=O(\delta\zeta/d)\). Using (E6) at \(Z\) and adding the original \(O(\zeta)\) value, the two cases yield
\[
                 H\lesssim\zeta+(\delta+a)H+\delta\zeta/d,\qquad
                 H\lesssim\zeta(1+\delta/d)=o(d).                              \tag{E7}
\]
Here (C) gives the last estimate, and no division by \(H\) is used.

Since one \(g_j\) equals \(e_0\), at a positive and a negative leading position the respective supports of \(e_0,-e_0\) are at most \(H\). Pair each with \(f\) at \(X\) as above. It follows that \(h_F(e_0),h_F(-e_0)\gtrsim d\), which gives the centered interval required in (E1).

Take \(t=e_0\) in (E6) and apply Lemma 3 to \(g_i-e_0\), with leading directions \(e_0,-e_0\) of support \(o(d)\). The vector \(g_i-e_0\) is perpendicular to the line, so its distance to \(L\) is its norm. By (E7),
\[
          \delta\lesssim(\zeta+H)/d
                \lesssim\zeta/d+\delta\zeta/d^2.
\]
Absorb the last term by (C). This proves \(\delta=O(\zeta/d)\), and (E7) gives \(H=O(\zeta)\) since \(\zeta^2/d^2=o(\zeta)\).

Finally set
\[
       \bar p=|I|^{-1}\sum_{l\in I}p_l=O(a),\qquad t_i^*=(p_i-\bar p)e_0.
\]
These vectors cancel, preserve the original signs for late terms, differ from \(W_i\) by \(o(1)\) and have support \(O(\zeta)\). Their exact test at \(X\) followed by (L) gives \(\operatorname{dist}(X,P_I)=O(\zeta)\). Also \(\operatorname{dist}(W_i,L)\le|p_i|\delta\). This completes Lemma 4. \(\square\)

## 10. Adding positions while preserving the displacement estimate

We prove (V) on the contradiction sequence (C). The original evaluation point \(X\), the measured offsets \(b_i\), the tolerance \(r\) and the distance \(d\) stay fixed at each index throughout the iteration. Once we have (E), Lemma 4 gives leading positions \(I\), a current space \(L\) and rebalanced columns \(t_i^*\). We will maintain
\[
 \boxed{\|\pi_L(Y-X)\|\lesssim r+(\zeta/d)\|Y-X\|\qquad(Y\in P_I).}            \tag{I}
\]
The estimate is uniform in **every** displayed feasible point. In particular \(\|Y-X\|\le C\zeta\) for fixed \(C\) implies \(\|\pi_L(Y-X)\|=O_C(r)\), by \(\zeta^2/d=o(r)\). This form can be used at different feasible points later in the iteration.

### 10.1. The first projection with measured offsets

Use (P) at the original projection \(Y_H\), and set
\[
       T=(\max_i\mu_i)^{-1},\qquad V_i=T\mu_i n_i,\qquad B_i=T\mu_i b_i.
\]
The rescaled measured offsets and source supports satisfy
\[
 \begin{aligned}
 \max_i\|V_i\|&=1,\qquad \sum_i V_i=Tu,\qquad T\le s_0 r/d=s_0\zeta,\\
 0&\le h_i(V_i)\le B_i,\qquad
        \sum_i B_i=T(u\cdot X-d)\le T\|X\|,\\
 |V_i\cdot X-B_i|&\le s_0 r .
 \end{aligned}                                                               \tag{I1}
\]
The last line follows because the signed quantities sum to \(Td>0\) and each is at most \(r\). In particular their negative parts sum to at most \(s_0r\). The signed estimate concerns \(B_i\). A lower bound on \(V_i\cdot X-h_i(V_i)\) alone would not control its absolute value.

Project each \(V_i\) onto \(X^\perp\) and subtract the sum of the projected vectors at one fixed position. Each individual projection changes the vector by at most \(T+s_0r/\|X\|=O(\zeta)\). The sum correction has norm at most \(T\). Hence the resulting \(W_i\) satisfy (E) by (I1) and Lipschitz continuity of the true supports, and \(\|V_i-W_i\|=O(\zeta)\). All original positions, including those with zero multiplier, may be kept in (E).

### 10.2. Starting the invariant

Apply Lemma 4. For \(X+\Delta\in P_I\) and \(i\in I\), validity gives
\[
        V_i\cdot\Delta\le h_i(V_i)-V_i\cdot X
                         \le B_i-V_i\cdot X\le s_0r .
\]
Let \(V_I=\sum_{i\in I}V_i\). Since \(\sum_I W_i=-\sum_J W_j=o(1)\), we have \(\|V_I\|=o(1)\). Also \(\operatorname{dist}(V_I,L)=O(\zeta/d)\) by (E1), the \(O(\zeta)\) changes and \(d\le R\). Thus
\[
         |V_I\cdot\Delta|\le o(1)\|\pi_L\Delta\|+O((\zeta/d)\|\Delta\|).
\]
Use the lower bound on the sum and subtract the individual upper bounds for the other positions. For every \(i\in I\) this gives
\[
              |V_i\cdot\Delta|
              \le C(r+(\zeta/d)\|\Delta\|)+o(1)\|\pi_L\Delta\|.
\]
Changing \(V_i\) to \(W_i\) costs \(O(\zeta\|\Delta\|)\). For the stable basis \(B_0\), a unit vector in the direction of \(\pi_L\Delta\), if nonzero, is a bounded linear combination of the basis columns. Hence \(\|\pi_L\Delta\|\lesssim\max_{i\in B_0}|W_i\cdot\Delta|\). Absorb the small multiple of \(\|\pi_L\Delta\|\) to prove (I).

If \(J\) is empty, proceed to Section 10.7. Otherwise, now and at every later step with residual positions, put \(X'=\Pi_{P_I}X\) and \(\Delta=X'-X\). By (E1), (I) and (C),
\[
                   \|\Delta\|=O(\zeta),\qquad\|\pi_L\Delta\|=O(r).             \tag{I2}
\]

### 10.3. A mixed projection and finite outer approximation

Consider
\[
     P_{\rm mix}=P_I\cap\bigcap_{j\in J}H_j,\qquad
     d'=\operatorname{dist}(X',P_{\rm mix}).
\]
The target contains zero and is contained in the original measured intersection by validity. Hence \(d'\ge d-\|\Delta\|=d-o(d)\). The compact set
\[
                   \overline B(X',d'/2)\cap\bigcap_{j\in J}H_j
\]
misses \(P_I\). At each of its points \(Z\) choose \(i\in I\) with \(Z\notin D_i\). The supporting half-space of \(D_i\) through \(\Pi_{D_i}Z\) with normal \(Z-\Pi_{D_i}Z\) excludes \(Z\) strictly, by the projection inequality. Its open complement is a neighborhood of \(Z\). Take a finite subcover by compactness, using zero extra rows if the compact set is empty. Normalize the extra normals. Intersect these auxiliary half-spaces with the original residual rows. This polyhedron contains \(P_{\rm mix}\) and misses the closed ball, so its projection \(\widehat Y\) of \(X'\) satisfies
\[
            d'/2<\widehat d=\|X'-\widehat Y\|\le d',\qquad \widehat d\gtrsim d .
\]

Use (P) for \(\widehat u=(X'-\widehat Y)/\widehat d\). Some original residual multiplier is positive. Otherwise all contributions at \(X'\in P_I\) would be nonpositive and could not sum to \(\widehat d>0\). Write \(T'\) for the reciprocal of the largest multiplier among the residual rows. Multiply all coefficients by \(T'\) and group the auxiliary weighted normals and offsets by position \(i\in I\) as \(v_i,b'_i\), taking zero for empty groups. For \(j\in J\) retain the scaled **measured** offsets,
\[
           q_j=\gamma_j n_j,\qquad b'_j=\gamma_j b_j,\qquad
           0\le\gamma_j\le1,\qquad\max_{j\in J}\gamma_j=1,\qquad
           Q=\sum_{j\in J}q_j .
\]
Containment, the active equalities and (P) give
\[
 \begin{aligned}
 \sum_{i\in I}v_i+Q&=T'\widehat u,\\
 0\le h_i(v_i)&\le b'_i=v_i\cdot\widehat Y &&(i\in I),\\
 0\le h_j(q_j)&\le b'_j=q_j\cdot\widehat Y &&(j\in J),\\
 \sum_{i=1}^b b'_i&=T'(\widehat u\cdot X'-\widehat d)\le T'\|X'\|.
 \end{aligned}                                                               \tag{I3}
\]
The two support inequalities may both be strict. Each auxiliary contribution \(v_i\cdot X'-b'_i\) is nonpositive. The signed sum of **all** contributions is \(T'\widehat d\). Thus
\[
 \boxed{T'\widehat d
     \le\sum_{j\in J}\gamma_j f_j(X')
     =\sum_{j\in J}\gamma_j f_j(X)+Q\cdot\Delta
     \le s_0r+Q\cdot\Delta.}                                                   \tag{I4}
\]
Also for \(Z\in P_I\),
\[
 Q\cdot Z=T'\widehat u\cdot Z-\sum_{i\in I}v_i\cdot Z
          \ge-RT'-\sum_{i\in I}b'_i\ge-2RT' .
\]
Here \(X'\in P_I\subseteq F\). The auxiliary rows enter only the finite projection certificate. Their number does not enter (L) or (S). This proof requires no normal cone identity for an arbitrary convex intersection.

### 10.4. Returning to the original support scale

First \(\|Q\|\le s_0\), (I2) and (I4) give
\[
                     T'=O((r+\zeta)/d)=O(\zeta/d)=o(d).
\]
On \(F_0=F\cap L^\perp\), the rebalanced \(t_i^*\) of (E2) give a test of cost \(O(\zeta)\) with lengths bounded below. Thus (S) and (L) give \(\operatorname{dist}(Z,P_I)=O(\zeta)\) for every \(Z\in F_0\). The preceding one-sided bound implies \(Q\cdot Z\ge-O(T'+\zeta)\) there. By (I3), \(h_j(q_j)\le b'_j\le RT'\).

Apply Lemma 1 to \(t_i^*\) and the nonzero \(q_j\) at a sufficiently large fixed multiple of \(T'+\zeta\). One residual length equals one and each is at most one. Equation (R) gives \(|Q\cdot Z|\lesssim T'+\zeta\) on \(F_0\). By (T) in Lemma 3 and the ball in (E1) we can choose a single \(\ell\in L\) with
\[
             \|Q-\ell\|\lesssim(T'+\zeta)/d,\qquad
             h_F(-Q+\ell)\lesssim T'+\zeta.                                   \tag{I5}
\]
In particular \(\|\ell\|\le s_0+o(1)\). At the displacement from (I2),
\[
   |Q\cdot\Delta|\le\|\ell\|\|\pi_L\Delta\|+\|Q-\ell\|\|\Delta\|
              \lesssim r+(T'+\zeta)\zeta/d .
\]
Substitute in (I4) to obtain \(c dT'\le C r+C T'\zeta/d+C\zeta^2/d\) for fixed positive constants on this subsequence. By (C) the coefficient of \(T'\) on the right is \(o(d)\) and the last term is \(o(r)\). After absorption we have
\[
                     T'=O(\zeta),\qquad |Q\cdot\Delta|=O(r).                  \tag{I6}
\]

### 10.5. Correcting every residual row at the original point

From the full signed inequality (I4),
\[
                 \sum_{j\in J}\gamma_j f_j(X)
                         \ge T'\widehat d-Q\cdot\Delta\ge-O(r).
\]
Each summand is at most \(r\), so
\[
               |\gamma_j f_j(X)|\lesssim r\quad(j\in J).                     \tag{I7}
\]
This argument does not divide by an individual multiplier. Keep the factor \(\|X'\|\) from (I3). Since \(q_j\cdot X=b'_j+\gamma_j f_j(X)\),
\[
              |q_j\cdot X|\le T'\|X'\|+O(r)=O(\zeta\|X\|).
\]
Indeed \(\|X'\|\le\|X\|+O(\zeta)\), \(r=d\zeta,\ d\le\|X\|\) and \(\zeta=o(d)\). Replacing the measured offset by an \(O(\zeta)\) bound without the factor \(\|X'\|\) could lose a power of \(\|X\|\) in the projection.

Put \(\widetilde q_j=\pi_{X^\perp}q_j\). The individual changes are \(O(\zeta)\). Choose \(j_0\in J\) with \(\gamma_{j_0}=1\), fixing its index on a further subsequence. Define
\[
    W'_j=\widetilde q_j\quad(j\in J\setminus\{j_0\}),\qquad
    W'_{j_0}=\widetilde q_{j_0}-\sum_{j\in J}\widetilde q_j+\ell .
\]
The residual sum is now \(\ell\), and all vectors are orthogonal to \(X\) because \(L\subseteq X^\perp\). The sign of the correction matters. In fact
\[
          W'_{j_0}=q_{j_0}+(\ell-Q)
                  -\sum_{j\in J\setminus\{j_0\}}(\widetilde q_j-q_j).
\]
By subadditivity, (I3), (I5) and (I6),
\[
          h_{j_0}(W'_{j_0})\le h_{j_0}(q_{j_0})+h_F(\ell-Q)
                  +R\sum_{j\in J\setminus\{j_0\}}\|\widetilde q_j-q_j\|
                 =O(\zeta).
\]
The norm bound on \(\ell-Q\) alone would give only \(O(\zeta/d)\). At the other residual positions use (I3) and the individual projection changes.

Use (A) with the rebalanced \(t_i^*\) to represent \(-\ell=\sum_{i\in I}c_i t_i^*\) with \(1\le c_i\lesssim1\). Set \(W'_i=c_i t_i^*\) for \(i\in I\). We have constructed
\[
 \boxed{\begin{gathered}
       \sum_i W'_i=0,\qquad W'_i\cdot X=0,\qquad\sum_i h_i(W'_i)=O(\zeta),\\
       \|W'_j-q_j\|=O(\zeta/d)\quad(j\in J),\qquad
       \max_i\|W'_i\|\asymp1 .
 \end{gathered}}                                                               \tag{I8}
\]
The correction at \(j_0\) tends to zero, so its new length tends to one. The estimate \(O(\zeta)\) for the smaller changes implies \(O(\zeta/d)\) because \(d\le R\). This is a new instance of (E).

### 10.6. Increasing the leading set and transferring the invariant

Take a subsequence on which the columns \(W'_i\), the leading scalars \(c_i\) and the residual \(\gamma_j\) converge, using Section 6.3. Set
\[
               P=\{j\in J:\lim\gamma_j>0\},\qquad I'=I\cup P.
\]
We have \(j_0\in P\). The new positions with nonzero limiting length are exactly \(I'\). At the old basis indices \(B_0\), the columns \(W'_i=c_i t_i^*\) lie in the current \(L\) and still span it, because positive diagonal scaling with entries at least one preserves the lower singular value bound. Their limits are independent. Extend these indices to a basis of the new limiting span. Let \(L'\) be the span of the corresponding current columns. For all sufficiently late terms
\[
                                L\subseteq L'.                               \tag{I9}
\]
The dimensions may coincide. The set of leading positions increases strictly. Apply Lemma 4 to (I8) with this choice of basis, in particular obtaining \(\operatorname{dist}(W'_j,L')=O(\zeta/d)\) for \(j\in P\).

The exact inclusion avoids a possible loss. A one-sided gap \(\sup_{\|v\|=1,v\in L}\operatorname{dist}(v,L')=o(1)\) alone would cost \(o(\zeta)\) on displacements of size \(O(\zeta)\), which need not be \(O(r)\). A gap of order \(O(\zeta/d)\) would suffice. The basis extension in (I9) makes the gap zero.

Take any \(Y\in P_{I'}\), put \(\Delta'=Y-X\) and \(E(\Delta')=r+(\zeta/d)\|\Delta'\|\). Since \(Y\in P_I\), the previous (I) and the direction estimate in (I5) with (I6) give
\[
 \begin{aligned}
 \|\pi_L\Delta'\|&\lesssim E(\Delta'),\\
 |Q\cdot\Delta'|&\le\|\ell\|\|\pi_L\Delta'\|+\|Q-\ell\|\|\Delta'\|
                         \lesssim E(\Delta').
 \end{aligned}
\]
The scalar bound in (I6) concerns only the earlier \(\Delta\). Here we have applied the vector bound anew.

For \(j\in P\) validity and (I7) give the individual upper bounds
\[
        q_j\cdot\Delta'\le h_j(q_j)-q_j\cdot X
             \le b'_j-q_j\cdot X=-\gamma_j f_j(X)\le |\gamma_j f_j(X)|\lesssim r .
\]
The sum \(Q_{\rm rem}=\sum_{j\in J\setminus P}q_j\) has norm \(o(1)\), and
\[
 \begin{aligned}
 \operatorname{dist}(Q_{\rm rem},L')
 &\le\operatorname{dist}(Q,L')
       +\sum_{j\in P}\bigl(\|q_j-W'_j\|+\operatorname{dist}(W'_j,L')\bigr)\\
 &\lesssim \zeta/d .
 \end{aligned}
\]
The first term uses (I9) and (I5)–(I6). The other terms use (I8) and the new (E1). We only need this transverse estimate for the sum of the remaining small positions. Thus
\[
     |Q_{\rm rem}\cdot\Delta'|\le
            o(1)\|\pi_{L'}\Delta'\|+O((\zeta/d)\|\Delta'\|).
\]
Use \(\sum_P q_j=Q-Q_{\rm rem}\) to bound the sum from below. Subtract the individual upper bounds for all but one position. For each \(j\in P\),
\[
             |q_j\cdot\Delta'|\le C E(\Delta')+o(1)\|\pi_{L'}\Delta'\|.
\]
Replacing \(q_j\) by \(W'_j\) costs \(O((\zeta/d)\|\Delta'\|)\). Each old leading \(W'_i\) is bounded and lies in \(L\), so the earlier invariant controls its inner product. Use the new stable basis and absorb the small multiple of \(\|\pi_{L'}\Delta'\|\). We get
\[
           \|\pi_{L'}(Y-X)\|\lesssim r+(\zeta/d)\|Y-X\|\quad(Y\in P_{I'}).
\]
This proves (I) for the enlarged set. All bounds are uniform over the indicated feasible points. For the next step the projection onto the new source intersection is computed from the same original \(X\).

### 10.7. Subsequence constants and termination

The three uses of Lemma 1 outside its own proof have the following uniform bounds on a chosen stage. Here \(c_*,\sigma_*\) denote the positive minimum limiting length and the least singular value of the chosen limiting basis at that stage.

| Application | Leading family | Bound on right inverse | Residual vectors and tolerance up to a fixed factor |
|---|---|---|---|
| Section 9.2 | Minimizer with lengths at least \(c_*/2\) | \(2/\sigma_*\) throughout the neighborhood | Nonzero \(W_j/a\), \(H+\zeta/a\) |
| Section 9.4 | One pair \(t,-t\), lengths in \([1,2]\) | \(1/\sqrt2\) for all mixtures | Nonzero \(W_j/a\), \(H+\zeta/a\) |
| Section 10.4 | Rebalanced \(t_i^*\), lengths at least \(c_*/2\) eventually | \(2/\sigma_*\) eventually | Nonzero \(q_j\), \(T'+\zeta\) |

In the first two entries \(a=0\) is handled directly. In the third entry one residual has length one. Every application has at least two leading positions, at least one residual position, positive leading rank and at most \(b\) positions in total. The one-residual basis test has \(k+1\le m+1\) positions. All two-position tests, repeated sources and proper sublists used in the reversal induction are allowed. No section test involves an auxiliary outer-approximation list.

Each mixed step increases the number of leading positions by at least one. Starting with at least two, there are at most \(b-2\le s_0-2\) steps. Passing to a subsequence preserves the earlier estimates. The positive limiting residual multipliers at the new leading positions have a positive minimum on that finite set, used only after (I8). Each new stable basis may introduce a new positive lower singular value. At the end, the minimum of the finitely many positive lower bounds is positive and the maximum of the finitely many upper bounds is finite. Every absorption is therefore justified on the final subsequence. No angle bound across all inputs was assumed.

When every position is leading, (E) has minimum length bounded below and support sum \(O(\zeta)\). At \(X\), (S) and (L) give
\[
                 d\le\operatorname{dist}(X,P_{[b]})\lesssim\zeta=o(d),
\]
a contradiction. Since failure of a uniform bound for the prescribed \(s_0,K,R\) would have supplied the sequence (C), a contradiction on a subsequence proves the uniform bound. Section 6.3 and the use of compactness in the bounded-dimensional projected spaces in Section 8 account for changing ambient dimensions. The finite subcover in Section 10.3 is taken separately at each index and its cardinality never enters an estimate. The case \(r=0\) follows from feasibility. This proves Theorem 4. \(\square\)

## 11. Completing the source-count estimate

### 11.1. Proof of Theorem 3

Take a supporting measurement of at most \(s\) rows from at most \(q\) distinct sets. If \(d=0\) there is nothing to prove. Otherwise Section 5 gives at most \(2q\) valid rows with the same projection and distance. By (G) their maximum normalized violation is at most \(3\sqrt{s}\,r\). Apply Theorem 4 at \(s_0=\max(3,2q)\). We obtain
\[
     d^3\le 3C_0(\max(3,2q),K,R)\sqrt{s}\,r .
\]
Taking cube roots and the supremum proves (N12), with \(C(q,K,R)=(3C_0(\max(3,2q),K,R))^{1/3}\). Only (L) and (S) through \(\max(3,2q)\) are needed for this proof, regardless of the original list length. The class in Section 1 imposes them for all finite lengths so that one can vary \(q\) within a single convention. \(\square\)

### 11.2. Sharpness at all radii and the small-radius limit

In (N5) take \(t=1/4\) and measure all rows at \(D_1\). This lies in the class for every \(q\ge1\) and \(K,R\ge1\). With \(r_s=1/(4\sqrt{s})\),
\[
        \frac{d}{r_s^{1/3}}=4^{-2/3}s^{1/6}.
\]
In particular, for every fixed \(q,K,R\),
\[
 4^{-2/3}s^{1/6}
   \le\sup_{r>0}\frac{\mathcal M_{s,q}(r;K,R)}{r^{1/3}}
   \le C(q,K,R)s^{1/6}.
\]
This identifies the optimal growth of the coefficient for a bound valid at every radius. The lower bound uses a radius depending on \(s\). In the one-source class (N8) gives, for every fixed \(s\),
\[
       \lim_{r\downarrow0}\frac{\mathcal M_{s,1}(r;K,R)}{r^{1/3}}=0 .
\]
At unit bounds the small-radius square-root coefficient for that class has order \(s^{1/4}\) by (N10)–(N11). For the orthant family alone (N7) is linear in the radius at each fixed budget. These results concern different suprema.

### 11.3. Relation to the fixed-row theorem

In dimension \(p\), the reduction in Section 2 followed by Theorem 4 at \(\max(3,p)\) gives a cube-root guarantee for arbitrarily long finite measurements under the corresponding linear hypotheses. Keeping \(s\) fixed while varying \(p\) is covered directly by Theorem 4. Theorem 1 rules out taking both parameters unbounded with a common vanishing bound. All these assertions allow arbitrary measuring normals and use the specified common point for the section tests.

For comparison with [F], the changes for valid half-spaces can be located as follows.

| Argument in [F] | Form used here |
|---|---|
| Sections 3–6, source geometry and section tests | Sections 6–8 use the true support functions of the original sets. |
| Section 7, recovery of leading positions | Section 9 uses (C) and (E). Validity gives the distance comparison in (C). |
| Section 8.1, first projection | (I1) keeps the scaled offsets in the signed terms and bounds true supports by those offsets. |
| Section 8.2, initial displacement | Section 10.2 uses \(h_i(V_i)\le B_i\) at every feasible point. |
| Section 8.3, mixed projection | (I3)–(I4) use \(b'_j=\gamma_j b_j\) for the residual rows. Auxiliary supporting half-spaces still come from the leading sources. |
| Sections 8.4–8.5, return to the support scale | (I5)–(I8) use \(h_j(q_j)\le b'_j\), the factor \(\lVert X'\rVert\) and the signed support of \(\ell-Q\). |
| Sections 8.6–8.7, basis and invariant | Section 10.6 keeps the actual old span and uses \(q_j\cdot(Y-X)\le-\gamma_j f_j(X)\) on the enlarged intersection. |
| Section 9, uniformity and termination | Section 10.7 takes subsequences at fixed budget and uses no ambient dimension parameter. |

### 11.4. Scope and reference

We do not determine the best growth of a cube-root coefficient with \(s\) when the number of distinct sources is unrestricted. For general fixed \(q\ge2\), the estimate at all radii also leaves open the optimal dependence on \(s\) if one first takes the small-radius limit superior of the cube-root quotient. We make no optimality claim for the numerical constant in (N8). The arguments concern compact convex families in Euclidean spaces and do not impose a representation by a fixed linear program.

**[F]** *Sharp cube-root repair for every fixed number of supporting half-spaces*. Continuous linear program corrections, Extension 3, independently audited English working paper, 24 December 2026. The reference version has 74,325 bytes and 1,031 LF characters. Its SHA-256 digest is `92e2d1dc041d1543a93a291b1371e1e2b8622f900205489b8aee323fba2c5e4a`.

The fixed-budget proof in Sections 6–10 adapts the section lemmas and iteration of [F] to valid measured half-spaces. The arguments in this paper are analytic and do not depend on numerical tests. Independent written review of the mathematical proposals has been completed. The independent written mathematical audit of the complete English working paper returned **PASS**. No mathematical corrections were required. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.
