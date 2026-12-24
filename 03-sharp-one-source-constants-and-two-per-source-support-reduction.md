# Sharp constants for one source and reduction to \(2q\) supporting half-spaces

*Continuous linear program corrections · Extension 3 · English working paper · 24 December 2026*

**Status.** The mathematical arguments for (S1)–(S6) passed an independent written mathematical audit. The independent written mathematical audit of the complete English working paper returned **PASS**. No mathematical corrections were required. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.

**Abstract.** Let \(d\) be the distance from a point \(X\) to the intersection of at most \(s\) supporting half-spaces, and let \(e\) be the largest positive violation of their unit-normal inequalities. Under a linear estimate for cancelling sections with constant \(K\) and a diameter bound \(R\), we determine the least coefficient in \(d^2\le C_s K R e\) for one source. For \(s\ge2\) it is \(2\sqrt{s-1}\) for even \(s\) and \(2s/\sqrt{s+1}\) for odd \(s\). A signed correction along the projection direction gives a width estimate. Averaging over signs with prescribed counts produces the parity dependence. A family of simplices gives the matching limit. For measurements from at most \(q\) distinct sources we also construct at most \(2q\) genuine supporting rows in total. They preserve the projection point and have maximum violation at most \(3\sqrt{s}\,e\). The construction yields a direct application of the fixed-row cube-root theorem. An example forces a loss of order \(\sqrt{s}\) in the violation even for one source.

## 1. Measurements, hypotheses and constants

### 1.1. Simultaneous sources

We use the conventions of [N, Section 1] and [F, Sections 1 and 3.1]. At one index of a family, let \(E\) be a finite-dimensional Euclidean space of dimension \(p\). Let \(F\subset E\) be a nonempty compact convex evaluation domain and let the sources be a nonempty collection of compact convex sets \(D\) with a specified common point \(p_0\). Translate the entire configuration by \(-p_0\), so that
\[
                 0\in D\subseteq F,\qquad \operatorname{diam}F\le R,\qquad R\ge1 .
\]
As in [N], the dimension may vary between indices. The formulation in [F] fixes the ambient space, and its uniformity argument is recalled in Section 8. We write
\[
 h_D(v)=\max_{Z\in D}v\cdot Z,\qquad
 W_D(v)=h_D(v)+h_D(-v)=h_{D-D}(v).
\]
The support is nonnegative, subadditive and positively homogeneous. It is \(R\)-Lipschitz, since \(\|Z\|\le R\) on \(F\). The width is the range of the linear functional on \(D\). It too is \(R\)-Lipschitz, by the diameter bound on \(D\). The domain \(F\) itself may be a source.

An integer budget \(s\ge1\) allows a list of \(1\le b\le s\) positions at the same index. Sources may repeat. We allow every nonempty sublist and new simultaneous lists within the relevant test budget. In particular a two-position test may use the same source twice. Write \([b]=\{1,\ldots,b\}\), use \(D_i\) for the set at position \(i\) and put
\[
 h_i=h_{D_i},\qquad P_I=\bigcap_{i\in I}D_i,\qquad
 \beta_i(Z)=\operatorname{dist}(Z,D_i),\qquad B_I(Z)=\max_{i\in I}\beta_i(Z)
 \quad(\varnothing\ne I\subseteq[b]).
\]
We write \(P_{\rm all}=P_{[b]}\) and \(B_Z=B_{[b]}(Z)\) for the full list. The point \(X\) may lie on the boundary of \(F\). A **supporting row** with arbitrary unit normal \(n_i\) has offset \(b_i=h_i(n_i)\). A **valid row** for \(D_i\) has \(b_i\ge h_i(n_i)\). We use
\[
 \begin{aligned}
 H_i&=\{Z\in E:n_i\cdot Z\le b_i\},& f_i(Z)&=n_i\cdot Z-b_i,\\
 X&\in F,& e&=\max_i[f_i(X)]_+,\\
 Y&=\Pi_{\cap_i H_i} X,& d&=\|X-Y\|,
 \end{aligned}
\]
where \([x]_+=\max(x,0)\) and \(\Pi\) denotes nearest-point projection. We use \(\pi_L\) for orthogonal projection onto a linear subspace \(L\). For an unnormalized normal \(v\ne0\) and offset \(\alpha\), the violation is \([v\cdot X-\alpha]_+/\|v\|\). The repair target is exactly the intersection of the measured half-spaces. We impose no requirement that the repaired point belong to \(F\). In particular
\[
               0\le e\le d\le\operatorname{dist}(X,P_{[b]})\le\|X\|\le R .
\]
The first distance comparison follows by considering each half-space separately. The other comparisons use containment and the common point. Throughout, \(r\ge0\) denotes a tolerance with \(e\le r\).

### 1.2. Whole sets and exact sections

For a family \(\mathcal F\), take suprema over indices and allowed experiments, including zero in each supremum. The three moduli in [N] are
\[
 \begin{aligned}
 \Omega_s^{\mathcal F}(r)&=\sup_{e\le r} d,\\
 \Lambda_s^{\mathcal F}(r)&=\sup_{B_{[b]}(X)\le r}\operatorname{dist}(X,P_{[b]}),\\
 \Xi_s^{\mathcal F}(r)&=\sup_{\eta\le r} B_{[b]}(Z).
 \end{aligned}
\]
The first uses genuine supporting rows. In the third, \(Z\in F\) and
\[
 \sum_i v_i=0,\qquad v_i\cdot Z=0\ \ (1\le i\le b),\qquad
 \min_i\|v_i\|=1,\qquad \eta=\sum_i h_i(v_i).
\]
These equations are exact. There is no bound on the largest length or on length ratios. In the original coordinates use \(Z-p_0\) in the orthogonality equations and subtract \(v_i\cdot p_0\) from the original supports. The translation terms cancel. There is no one-position section test, so \(\Xi_1^{\mathcal F}=0\).

The two linear hypotheses, with a common \(K\ge1\), are the following pointwise bounds for every permitted nonempty simultaneous list or sublist and every \(Z\in F\).
\[
                         \operatorname{dist}(Z,P_I)\le K B_I(Z).              \tag{L}
\]
For individually nonzero vectors cancelling on \(I\) and individually perpendicular to \(Z\), we require
\[
                   B_I(Z)\le K\,\frac{\sum_{i\in I} h_i(v_i)}
                                               {\min_{i\in I}\|v_i\|}.       \tag{S}
\]
Only the surviving positions enter (S) if zeros are deleted. This bound uses true source supports throughout. Dividing by the minimum length proves the equivalence with \(\Xi_s^{\mathcal F}(r)\le Kr\) at every radius, and (L) is equivalent to \(\Lambda_s^{\mathcal F}(r)\le Kr\). If both estimates hold with constant \(K_0\) for \(0<r\le r_0\), monotonicity at zero and the bound \(R\) on distances give the extended constant
\[
                            K=\max(1,K_0,R/r_0).
\]
All uniform conclusions below use a common **extended** \(K\). Section 4.4 of [N] gives a counterexample when only the local constant is held fixed and the radius of validity may shrink.

For \(s,q\ge1\) integers define
\[
 \mathcal M_{s,q}(r;K,R)=
 \sup\{d:e\le r,\ b\le s,\ \#\{D_i:i\in[b]\}\le q\}.
\]
This is the class supremum from [N] over all finite dimensions, all genuine supporting measurements and all configurations satisfying (L) and (S) for every finite list. Distinct sources are counted as sets. Repetitions count as separate positions in the measurement. We specify the weaker test requirements of individual arguments below.

## 2. The sharp estimate and the projection certificate

### 2.1. Main result for one source

**Theorem 1.** Let \(s\ge2\). Suppose the measured half-spaces all contain one common source \(D\) and (S) holds for two copies of \(D\). Then
\[
 \boxed{\quad d^2\le C_s KRr,\qquad
 C_s=\begin{cases}
       2\sqrt{s-1} & s\ \text{even},\\[2pt]
       2s/\sqrt{s+1} & s\ \text{odd}.
      \end{cases}\quad}                                                       \tag{S1}
\]
The inequality is strict for \(d>0\). For every fixed \(K,R\ge1\) the least possible coefficient in (S1) is \(C_s\), even for genuine supports of a single source under the full class hypotheses. More precisely,
\[
 \sup_{e>0}\frac{d^2}{KR e}=C_s,\qquad
 \lim_{r\downarrow0}\frac{\mathcal M_{s,1}(r;K,R)}{\sqrt r}=\sqrt{C_s KR},        \tag{1}
\]
where the supremum is over that one-source class at budget \(s\). For all budgets the estimate
\[
                          \boxed{d^2\le2KR\sqrt{s}\,r}                         \tag{S2}
\]
has best common numerical coefficient \(2\).

The upper argument applies in particular to rows measured at one repeated source, to rows at nested sources with a smallest selected member by inclusion, and to valid rows containing the same \(D\). It needs no whole-set estimate. For a single row \(d=e\), hence \(d^2\le Rr\). In fact \(\mathcal M_{1,1}(r;K,R)=\min(r,R)\), by taking \(D=\{0\}\), \(F=[0,R]\) and the positive unit normal. At any nonzero evaluation point in this one-dimensional example there is no nonzero perpendicular vector. At zero every source distance vanishes.

### 2.2. Active rows and signed contributions

For \(d>0\) put \(u=(X-Y)/d\). There are \(\mu_i\ge0\) supported on rows active at \(Y\) such that
\[
 \begin{aligned}
 u&=\sum_i\mu_i n_i,\qquad \|u\|=1,\\
 \sum_i\mu_i b_i&=u\cdot Y=u\cdot X-d,\qquad
 \sum_i\mu_i f_i(X)=d .
 \end{aligned}                                                               \tag{P}
\]
For completeness, a nonnegative combination of dependent positive generators can be shortened. Orient a nontrivial dependence to have a positive coefficient and subtract the largest feasible multiple, eliminating a generator. Thus the cone of active normals is a finite union of closed cones on independent sublists. Each such cone is closed by the continuous inverse on its span. If \(u\) were outside the cone, separation would give a direction \(w\) with \(u\cdot w>0\) and \(n_i\cdot w\le0\) on the active rows. A sufficiently short step from \(Y\) along \(w\) satisfies every inactive inequality as well, contradicting the projection inequality. Evaluation at \(Y\) and at \(X-Y\) proves (P).

Conversely, if \(Y\) is feasible and the representation of \(u\) uses active normals with nonnegative coefficients, then \(u\cdot(Z-Y)\le0\) for every feasible \(Z\). This proves the projection assertion by expanding \(\|X-Z\|^2\). In dimension \(p\), retaining only an independent generating sublist of at most \(p\) active rows preserves \(Y,d\) and can only decrease the maximum violation.

Write \(M=\sum_i\mu_i>0\). The positive parts of the signed numbers \(\mu_i f_i(X)\) sum to at most \(rM\), and their signed sum is \(d\). Thus
\[
               d\le rM,\qquad \sum_i\mu_i |f_i(X)|\le2rM-d .                  \tag{2}
\]
A positively weighted row can have a negative signed violation at \(X\). We will use (2) before choosing any signs.

## 3. A signed width estimate and the parity of the budget

### 3.1. Correction along the projection direction

Suppose all measured half-spaces contain \(D\). If \(r=0\) or \(X=0\), then \(d=0\). We may assume \(d>0\). We have \(b_i\ge h_D(n_i)\ge0\), so (P) gives \(u\cdot X\ge d>0\). Set
\[
               \delta=d/K,\qquad c=rM/d\ge1,\qquad
               L_2^2=\sum_i\mu_i^2 .
\]
For any \(P\in X^\perp\), the test on two copies of \(D\) gives
\[
                   \delta\|P\|\le W_D(P).                                     \tag{3}
\]
Indeed \(d\le\operatorname{dist}(X,D)\), and (S) applies to \(P,-P\) when \(P\ne0\). The zero vector satisfies (3) directly. This also covers \(X^\perp=\{0\}\).

For a sign vector \(\epsilon_i\in\{-1,1\}\) write
\[
             S=\sum_i\epsilon_i\mu_i n_i,\qquad
             k=\frac{S\cdot X}{u\cdot X},\qquad P=S-ku.
\]
Then \(P\cdot X=0\) exactly. Nonnegativity of the offsets and (2) imply
\[
 \begin{aligned}
 |S\cdot X|&\le\sum_i\mu_i b_i+\sum_i\mu_i|f_i(X)|\\
            &\le u\cdot X+2(rM-d),\\
 |k|&\le1+\frac{2(rM-d)}{u\cdot X}\le 2c-1 .
 \end{aligned}                                                               \tag{4}
\]
This step allows negative signed violations, including those at positively weighted positions.

For \(Z\in D\) put \(g_i(Z)=\mu_i n_i\cdot(Y-Z)\). By activity and validity,
\[
         g_i(Z)=\mu_i(b_i-n_i\cdot Z)\ge0,\qquad
         \sum_i g_i(Z)=u\cdot(X-Z)-d\le R-d .
\]
The diameter bound is used on \(X,Z\in F\). The argument needs no membership of \(Y\) in \(F\) or in \(D\). Now
\[
 P\cdot(Y-Z)=\sum_i(\epsilon_i-k)g_i(Z)
       \ \in\ \big[-(1+k)_+(R-d),\, (1-k)_+(R-d)\big].
\]
Here \(x_+=[x]_+\). The exact identity for the length factor is
\[
        (1+k)_++(1-k)_+=1+\max(1,|k|).
\]
It is \(2\) on \([-1,1]\) and \(1+|k|\) outside that interval. Taking the range over \(D\) cancels the constant \(P\cdot Y\), giving the width identity and its bound
\[
 \begin{aligned}
 W_D(P)
 &=\max_{Z\in D}\sum_i(\epsilon_i-k)g_i(Z)
   -\min_{Z\in D}\sum_i(\epsilon_i-k)g_i(Z)\\
 &\le (1+\max(1,|k|))(R-d)\le 2c(R-d).
 \end{aligned}
\]
Only containment in the displayed interval is needed. The range need not fill it. Combining this bound with (3) and (4) gives the estimate for every choice of signs,
\[
 \boxed{\quad
 \delta\|S\|\le\delta\|P\|+\delta|k|
 \le 2c(R-d)+(2c-1)\delta\le 2cR-d .
 \quad}                                                                       \tag{S3}
\]
The slack in the last step is \((2c-1)(d-\delta)\ge0\).

Independent symmetric signs give \(\mathbb E\|S\|^2=L_2^2\ge M^2/s\). With (S3) this already yields \(\delta M/\sqrt{s}\le2cR-d\), proving (S2) upon substituting \(\delta,c\) and cancelling \(M\).

### 3.2. Comparison with the coefficients four and three

Theorem 2 of [N], in particular (N8), gives the common coefficient \(4\). An intermediate estimate gives \(3\) by correcting the axial component through a lift. We include the argument to isolate where the further saving in (S3) enters.

Write \(\widehat X=X/\|X\|\), \(S_0=\pi_{X^\perp}S\), \(a_0=|S\cdot\widehat X|\). We have \(a_0\le2c-1\) by (4) and \(u\cdot X\le\|X\|\). The bound on the \(g_i\) gives \(W_D(S)\le2(R-d)\). By (3) and separation of compact convex sets, the projection of \(D-D\) onto \(X^\perp\) contains the closed ball of radius \(\delta\) in that space. Indeed its support there dominates the support of the ball in every direction. For \(S_0\ne0\), lift \(\delta S_0/\|S_0\|\) to \(D-D\). The lift has norm at most \(R\), hence axial component of absolute value at most \(\sqrt{R^2-\delta^2}\). Taking its inner product with \(S\) gives
\[
                  \delta\|S_0\|\le W_D(S)+a_0\sqrt{R^2-\delta^2}.
\]
The Euclidean triangle inequality in two coordinates now gives
\[
 \begin{aligned}
 \delta\|S\|&\le
 \big\|(W_D(S),0)+a_0(\sqrt{R^2-\delta^2},\delta)\big\|_2\\
 &\le W_D(S)+Ra_0\le2(R-d)+R(2c-1)\le3cR .
 \end{aligned}
\]
For \(S_0=0\) the inequality follows from \(\delta\le R\). Independent signs give \(d^2\le3KR\sqrt{s}\,r\). In (S3) the same scalar \(k\) controls both the range of the corrected functional and the cost of restoring the projection direction.

### 3.3. Signs with prescribed counts

Pad the certificate to \(s\) positions with zero vectors. This is a device for averaging and adds no positions to a section test. Choose a uniformly random sign vector with exactly \(h=\lfloor s/2\rfloor\) positive entries. For distinct indices,
\[
 \mathbb E(\epsilon_i\epsilon_j)
    =1-\frac{4h(s-h)}{s(s-1)}
    =-\gamma_s,\qquad
 \gamma_s=\begin{cases}
            1/(s-1)&s\ \text{even},\\
            1/s&s\ \text{odd}.
           \end{cases}
\]
Indeed the two possible orders of opposite signs have combined probability \(2h(s-h)/(s(s-1))\). The sum of the padded vectors is \(u\), a unit vector. Expanding the second moment yields
\[
            \mathbb E\|S\|^2=(1+\gamma_s)L_2^2-\gamma_s .
\]
By (S3) and \(M^2\le s L_2^2\),
\[
 \delta^2 M^2
 \le\frac{s}{1+\gamma_s}\left((2cR-d)^2+\gamma_s\delta^2\right)
 <\frac{4s}{1+\gamma_s}c^2R^2 .                                                \tag{5}
\]
The strict inequality follows from
\[
  4c^2R^2-(2cR-d)^2-\gamma_s\delta^2
  =4cRd-d^2-\gamma_s\delta^2\ge 2d^2>0 ,
\]
since \(0<\delta\le d\le R\), \(c\ge1\) and \(0<\gamma_s\le1\). Taking square roots, substituting \(\delta=d/K\) and \(c=rM/d\), and cancelling \(M>0\) gives
\[
                   d^2<2\sqrt{\frac{s}{1+\gamma_s}}KRr=C_s KRr .
\]
For \(s=2\) the two signs are opposite and \(\gamma_2=1\), so the same proof gives \(C_2=2\). This proves the upper bound and strictness in (S1).

## 4. A sharp family of simplices

### 4.1. The domain and its diameter

Fix \(K\ge1\) and \(s\ge2\). We first use \(R=1\). Set
\[
 B_s=\lfloor s/2\rfloor\lceil s/2\rceil,\qquad
 0<t\le\frac1{4s},\qquad A=1-2t,\qquad
 a=\frac{t(1+2t)\sqrt{B_s}}{K s^{3/2}} .
\]
Here \(B_s\) is a scalar depending on the row budget, distinct from the source-distance function \(B_I\). Let \(\mathbf1\) be the all-ones vector of \(\mathbb R^s\), let \(L=\mathbf1^\perp\) and write \(\Pi_L=\pi_L\). With the standard basis \(e_j\) of \(\mathbb R^s\), work in \(\mathbb R\oplus L\) and put
\[
 \begin{aligned}
 Z_j&=(-A,-sa\Pi_L e_j)\quad (1\le j\le s),&
 D&=\operatorname{conv}\{0,Z_1,\ldots,Z_s\},\\
 X&=(t,0),& F&=\operatorname{conv}(D\cup\{X\}).
 \end{aligned}                                                               \tag{6}
\]
Take the specified common point to be zero. The \(s\) bottom vertices are affinely independent since their differences from \(Z_s\) are multiples of \(e_j-e_s\) in the second coordinate. Their mean is \((-A,0)\), so zero lies on the segment from that mean to \(X\). Consequently \(F\) is the convex hull of just \(X,Z_1,\ldots,Z_s\). For \(i\ne j\),
\[
 \|Z_i-Z_j\|^2=2s^2a^2,\qquad
 \|X-Z_j\|^2=(1-t)^2+s(s-1)a^2 .
\]
Since \(B_s\le s^2/4\), \(st\le1/4\) and \(t\le1/8\), we have
\[
 2s^2a^2\le \tfrac12 st^2(1+2t)^2\le\frac{25}{128}t,\qquad
 (1-t)^2+s(s-1)a^2\le(1-t)^2+\frac{25}{256}t<1 .
\]
Taking convex combinations in both arguments proves \(\operatorname{diam}F\le1\). The first coordinate on \(D\) is nonpositive, and \(0\in D\), so \(\operatorname{dist}(X,D)=t\). Convexity of distance to \(D\) gives \(\operatorname{dist}(Z,D)\le t\) throughout \(F\).

### 4.2. Width in every direction and arbitrary repetitions

For \(z\in L\) we have the sharp range inequality
\[
          \max_j z_j-\min_j z_j\ge \sqrt{s/B_s}\,\|z\| .                      \tag{7}
\]
If the range is zero, then \(z=0\). Otherwise subtract the minimum coordinate from every coordinate and divide by the range. The resulting point belongs to \([0,1]^s\) and its projection onto \(L\) is \(z\) divided by the range. The convex function \(w\mapsto\|\Pi_L w\|^2\) on the cube is bounded above by its largest vertex value. At a vertex with \(k\) ones the value is \(k(s-k)/s\), maximized at \(k=\lfloor s/2\rfloor\) or \(\lceil s/2\rceil\). Projecting one of these vertices also realizes equality in (7).

For an arbitrary normal \((\alpha,z)\in\mathbb R\oplus L\), the segment from zero to the bottom mean and the range on the bottom vertices give
\[
 W_D(\alpha,z)\ge\max\left\{A|\alpha|,\ sa(\max_j z_j-\min_j z_j)\right\}
 \ge\max\left\{A|\alpha|,\frac{t(1+2t)}{K}\|z\|\right\}.
\]
Write \(W=W_D(\alpha,z)\). Then
\[
 \frac{t^2}{K^2}\big(\alpha^2+\|z\|^2\big)
 \le W^2\left(\frac{t^2}{K^2 A^2}+\frac{1}{(1+2t)^2}\right)\le W^2.             \tag{8}
\]
Indeed \(A\ge3/4\) and \(t\le1/8\) imply \(t^2/(K^2 A^2)\le2t/9\), whereas \(1-(1+2t)^{-2}=4t(1+t)/(1+2t)^2\ge64t/25\). All bounds include the endpoint \(t=1/(4s)\).

For any finite list of copies of \(D\), or even of \(D\) and \(F\), any cancelling vectors on any sublist satisfy, for each surviving \(j\),
\[
       \sum_i h_i(v_i)\ge h_D(v_j)+h_D\Big(\sum_{i\ne j}v_i\Big)
          = W_D(v_j)\ge(t/K)\|v_j\| .
\]
Thus (S) follows from the distance bound \(t\), with no use of orthogonality or of an upper length bound. The distance to the intersection is exactly the largest individual distance for these nested sets. This proves (L) with constant one. The same data therefore pass the two global hypotheses for all finite test budgets.

### 4.3. Supporting rows and the limiting ratio

Use the following \(s\) vectors before normalizing,
\[
                     N_i=(a/A,\Pi_L e_i).
\]
Since \(\Pi_L e_i\cdot\Pi_L e_j=\mathbf1_{\{i=j\}}-1/s\), direct evaluation gives
\[
                   N_i\cdot Z_j=-sa\,\mathbf1_{\{i=j\}} .
\]
Each row has support zero at \(D\), attained at the origin. Their sum has positive first coordinate and zero second coordinate. Thus the intersection forces the first coordinate to be nonpositive, and its nearest point to \(X\) is zero. We obtain
\[
                  d=t,\qquad e=\frac{ta}{\sqrt{a^2+A^2(1-1/s)}}>0 .
\]
For \(s=2\), \(L\) is a line, the two bottom vertices are distinct and \(\|\Pi_L e_i\|^2=1/2\). No extra coordinate or limiting convention is needed.

For general \(R\ge1\) dilate all points and sets by \(R\) while keeping the normals. Both \(d\) and \(e\) are multiplied by \(R\), as are support values and distances in (L) and (S), so \(K\) is unchanged. For the dilated experiment we have the exact identity
\[
 \left(\frac{d^2}{KR e}\right)^2
       =\frac{t^2}{K^2}+\frac{s^2(s-1)}{B_s}
          \left(\frac{1-2t}{1+2t}\right)^2,\qquad
 \frac{s^2(s-1)}{B_s}=C_s^2 .                                                 \tag{9}
\]
For even \(s\) the last expression is \(4(s-1)\), and for odd \(s\) it is \(4s^2/(s+1)\). Hence \(d^2/(KR e)\to C_s\) as \(t\downarrow0\). By (5) there is no equality for any positive distance.

For fixed \(s,K,R\), the dilated violation \(e(t)\) extends continuously to \(e(0)=0\) and is positive on \((0,1/(4s)]\). For every sufficiently small positive \(r\), the intermediate value theorem gives \(t_r\) with \(e(t_r)=r\). Every such choice tends to zero, since the continuous violation has a positive minimum on each compact subinterval bounded away from zero. Using (9) at \(t_r\) gives the lower limit in (1), and (S1) supplies the upper limit. This proves both assertions of (1) at every fixed \(K,R\). Finally \(C_s/\sqrt{s}\to2\), so no smaller numerical coefficient works in (S2). This completes the proof of Theorem 1. \(\square\)

## 5. From aggregated offsets to genuine supports

### 5.1. Statement and preservation criterion

**Theorem 2.** Let \(s,q\ge1\). Take at most \(s\) supporting rows from at most \(q\) distinct sources. Suppose (S) holds at every \(Z\in F\) for two copies of each measured source. There is a nonempty list of genuine supporting rows using only those sources, with possibly new normals, such that
\[
 \boxed{\quad b_{\rm new}\le 2q,\qquad e_{\rm new}\le3\sqrt{s}\,e
               \le3\sqrt{s}\,r,\qquad Y_{\rm new}=Y,\qquad d_{\rm new}=d .\quad} \tag{S4}
\]
The count in (S4) is a total count. The grouped construction in dimensions at least five uses at most two rows from each source. One low-dimensional branch uses a bound on the total size of an independent sublist. The theorem does not require (L). It asserts preservation of the projection for the given \(X\), with no assertion that the two feasible sets agree.

If \(d=0\), keep any one original row. If \(b\le2q\), the original list already suffices for (S4), although one may still use the construction below. In particular the one-row case needs no section test. We prove the violation bound for tolerance \(r\ge e\) and can take \(r=e\) throughout. Suppose \(d>0\), so \(r\ge e>0\). Write \(U=X-Y=du\). In (P) keep the positive positions and collect those with a given source \(D\) in a nonempty index set \(I\). For this collection put
\[
 \begin{gathered}
 v_i=\mu_i n_i,\qquad A=\sum_{i\in I}v_i,\qquad
 L_2^2=\sum_{i\in I}\|v_i\|^2>0,\qquad \mathcal E=r\sqrt{s}\,L_2,\\
 g(v)=h_{D-Y}(v)=h_D(v)-v\cdot Y .
 \end{gathered}                                                              \tag{10}
\]
The notation \(A,L_2\) is local to this source. The continuous sublinear function \(g\) may be negative. Original support and activity give \(g(v_i)=0\), and hence
\[
 g(A)\le0,\qquad
 U\cdot A=\sum_{i\in I}\mu_i f_i(X)
 \le r\sum_{i\in I}\mu_i\le\mathcal E .                                      \tag{11}
\]
The same upper bound holds for every partial sum by the individual positive-part bound and Cauchy–Schwarz. We discard groups with \(A=0\). At least one nonzero sum remains, because the sum over sources is \(u\).

A nonzero \(W\) with \(g(W)=0\) gives a genuine support through \(Y\). Its unit-normal violation is \([U\cdot W]_+/\|W\|\). If
\[
              A=\sum_j\lambda_j W_j,\qquad \lambda_j>0,\qquad g(W_j)=0,
\]
then
\[
 \sum_j\lambda_j h_D(W_j)=A\cdot Y=\sum_{i\in I}\mu_i b_i,\qquad
 \sum_j\lambda_j U\cdot W_j=U\cdot A.                                         \tag{12}
\]
Thus the weighted offsets and signed contributions are preserved. On normalization, use the coefficient \(\lambda_j\|W_j\|\) with normal \(W_j/\|W_j\|\). After summing over sources the certificate is again (P), so \(Y\) is the new projection. The new maximum of positive violations requires its own estimate.

### 5.2. Why the offset matters

For any nonnegative combination \(V\) of active vectors at \(D\), subadditivity only gives \(h_D(V)\le V\cdot Y\). The half-space with offset \(V\cdot Y\) is valid. An example from [N, Section 5.3] illustrates the loss from silently replacing this offset.

Write \(B\) for the Euclidean unit ball in \(\mathbb R^2\) and \(B_-=B\cap(-\mathbb R_+^2)\). For \(0<t\le1/4\) take \(D=tB_-\), \(F=\operatorname{conv}(tB\cup2tB_-)\) and
\[
             X=(-t-\rho,-t-\rho),\qquad 0<\rho<(\sqrt2-1)t.
\]
The bound on \(\rho\) gives \(X\in2tB_-\). These data satisfy the global hypotheses with \(K=R=1\), as verified in Section 7.2 below. Use normals \(-e_1,-e_2\) with offsets \(t\). Then \(Y=(-t,-t)\), \(e=\rho\), \(d=\sqrt2\,\rho\), and
\[
 V=u=(-1,-1)/\sqrt2,\qquad V\cdot Y=\sqrt2\,t,\qquad h_D(V)=t .
\]
The aggregated violation is \(\sqrt2\,\rho\). The violation at the true support in the same direction is \((\sqrt2-1)t+\sqrt2\,\rho\), whose ratio to \(\rho\) is unbounded for fixed \(t\) as \(\rho\downarrow0\). A single supporting row preserving this projection would have to use normal \(u\) and offset \(u\cdot Y\). Thus in general one row cannot replace the two, even with unrestricted violation.

### 5.3. Source dimension and a first splitting construction

We record how the section hypothesis is used. For \(d>0\), every measured source satisfies
\[
                             \dim\operatorname{span}D\ge p-1.                 \tag{13}
\]
Indeed, if its dimension were at most \(p-2\), for every \(Z\in F\) there would be a nonzero \(w\) perpendicular to \(\operatorname{span}(D\cup\{Z\})\). The zero-cost test \(w,-w\) on two copies of \(D\) forces \(Z\in D\). Thus \(D=F\). All other measured sources are then in the same low-dimensional subspace, so the same tests give equality with \(F\) for every one of them. All original rows would hold at \(X\), a contradiction.

Suppose \(p\ge5\). For \(V\ne0\) with \(g(V)=0\) keep \(V\). If \(g(V)<0\), take \(Z_0\in\operatorname{relint}D\). As \(0\in D\), its affine hull equals its linear span. By (13) this space has dimension at least four, so choose
\[
               0\ne w\in\operatorname{span}D\cap\{U,V,Z_0-Y\}^{\perp}.
\]
There is \(\varepsilon>0\) with \(Z_0\pm\varepsilon w\in D\). Consequently
\[
 g(V+t w)\ge V\cdot(Z_0-Y)+\varepsilon|t|\|w\|^2 .
\]
This follows by using the sign of \(t\) in the test point and the two orthogonalities to \(V,Z_0-Y\). The continuous function is negative at zero and tends to positive infinity at both ends. Choose roots \(t_-<0<t_+\). The two vectors \(W_\pm=V+t_\pm w\) have lengths at least \(\|V\|\) and satisfy \(U\cdot W_\pm=U\cdot V\). They obey
\[
                 V=\frac{t_+}{t_+-t_-} W_-+
                   \frac{-t_-}{t_+-t_-} W_+ .                               \tag{14}
\]
Both coefficients are positive and no normalized positive violation increases relative to the valid row through \(Y\) with normal \(V\).

### 5.4. The intermediate count \(4q\) and the easy cases for \(2q\)

For comparison, the grouping in [N, Section 5] uses one valid group when \(\|A\|\ge L_2/3\). Otherwise independent signs yield a choice with \(S=\sum_{i\in I}\epsilon_i v_i\) of norm at least \(L_2\). The two unsigned partial sums \((A\pm S)/2\) each have length greater than \(L_2/3\). For any of these groups the normalized positive violation with offset \(V\cdot Y\) is at most \(\mathcal E/(L_2/3)=3\sqrt{s}\,r\) by (11). This gives at most \(2q\) **valid** rows. Applying (14) separately to every strict group yields the intermediate count \(4q\) for **supporting** rows when \(p\ge5\). When \(p\le4\) the independent-sublist argument gives at most four original rows. Thus the intermediate construction works in every dimension.

For the improved count we apply Section 5.3 directly to \(A\) if \(\|A\|\ge L_2/3\) or \(U\cdot A\le0\) in dimension \(p\ge5\). In the first case the violation is at most \(3\sqrt{s}\,r\), and in the second its positive part is zero. Each case costs at most two supporting rows. The only remaining case in these dimensions is
\[
                 0<\|A\|<L_2/3,\qquad U\cdot A>0.                             \tag{15}
\]

## 6. Two supporting rows for a small resultant

### 6.1. The case of exact contact

Assume (15). This part of the construction only requires \(\dim\operatorname{span}(D-Y)\ge2\) when the aggregate is strict. Choose signs with
\[
          S=\sum_{i\in I}\epsilon_i v_i,\qquad \|S\|\ge L_2 .
\]
Each \(A\pm S\) is twice a nonnegative partial sum, whence
\[
      g(A\pm S)\le0,\qquad U\cdot(A\pm S)\le2\mathcal E,\qquad
      \|A\pm S\|\ge\|S\|-\|A\|>2L_2/3 .                                      \tag{16}
\]
If \(g(A)=0\), subadditivity implies
\[
                    0=2g(A)\le g(A+S)+g(A-S)\le0.
\]
Each of the two terms vanishes. The unnormalized vectors \(A+S\) and \(A-S\) average to \(A\). They give genuine supports through \(Y\) and have normalized positive violations at most \(3\sqrt{s}\,r\).

### 6.2. Strict aggregate and an admissible perturbation

Let \(g(A)<0\). We seek \(S'\) with
\[
 \boxed{\begin{gathered}
       \|S'\|>\|A\|+2L_2/3,\\
       g(A\pm S')<0,\qquad U\cdot(A\pm S')<2\mathcal E
       \quad\text{for both signs}.
       \end{gathered}}                                                       \tag{S5}
\]
For \(S_\lambda=(1-\lambda)S\), \(0<\lambda<1\), use
\(A\pm S_\lambda=(1-\lambda)(A\pm S)+\lambda A\). Then
\[
 g(A\pm S_\lambda)\le\lambda g(A)<0,\qquad
 U\cdot(A\pm S_\lambda)\le(2-\lambda)\mathcal E<2\mathcal E .
\]
The norm bound holds for sufficiently small \(\lambda>0\) by the strict threshold in (15). Since all inequalities in (S5) are strict, they persist on a neighborhood of this choice.

Put \(B=\operatorname{span}(D-Y)\). The vector \(-Y\) belongs to \(D-Y\) and \(Z=(Z-Y)-(-Y)\) belongs to \(B\) for every \(Z\in D\), so \(\operatorname{span}D\subseteq B\). Whenever \(\dim B\ge2\), the subspace \(\mathbb R A+B^\perp\) is proper. It has dimension at most \(1+p-\dim B\le p-1\). The open neighborhood just found therefore contains an \(S'\) for which
\[
                         \boxed{S'\notin\mathbb R A+B^\perp.}                 \tag{S6}
\]
This second step is essential for the root construction below. It is allowed to move away from the original signed sums. The final normals are tested for true contact using \(g\).

### 6.3. Direct formulas for the two roots

For \(Z\in D-Y\) put
\[
      a(Z)=-A\cdot Z\ge -g(A)>0,\qquad
      \varphi(Z)=\frac{S'\cdot Z}{a(Z)} .
\]
By (S5), \(-1<\varphi(Z)<1\). The function is continuous on the compact nonempty set \(D-Y\). Define
\[
          k_+=\max_{Z\in D-Y}\varphi(Z),\qquad
          k_-=-\min_{Z\in D-Y}\varphi(Z),\qquad
          W_\pm=\pm S'+k_\pm A .                                              \tag{17}
\]
Each \(k_\pm\) lies in \((-1,1)\). The signs on the subscripts designate the two functions and impose no sign restriction on the roots themselves. Indeed
\[
     g(\pm S'+kA)=\max_{Z\in D-Y} a(Z)\big(\pm\varphi(Z)-k\big).
\]
This expression is positive below the indicated root, zero there and strictly negative above it, using the positive lower bound for \(a(Z)\). Thus the roots are unique and \(g(W_\pm)=0\).

Their sum is the range of \(\varphi\). If this range vanished, say \(\varphi\equiv k_0\), then \(S'+k_0 A\) would be perpendicular to \(B\), contrary to (S6). Conversely membership in the excluded subspace would make the ratio constant. It follows that
\[
       k_++k_->0,\qquad W_++W_-=(k_++k_-)A,\qquad
                     A=\frac{W_++W_-}{k_++k_-}.                                \tag{18}
\]
This is a positive combination. There is no need for a uniform positive lower bound on the denominator. Furthermore,
\[
 \|W_\pm\|\ge\|S'\|-|k_\pm|\|A\|>2L_2/3,\qquad
 U\cdot W_\pm\le U\cdot(\pm S'+A)<2\mathcal E .
\]
The second comparison uses \(U\cdot A>0\). Thus both unit-normal violations are at most \(3\sqrt{s}\,r\). Equations (12) and (18) give the required preservation even if one of the roots is negative.

### 6.4. Completing the dimension cases

In dimension \(p\ge5\), (13) ensures the dimension needed in (S6). Sections 5.4 and 6.1–6.3 then give at most two supporting rows from every nonzero source sum. For \(p\le2\) the independent active sublist of Section 2.2 suffices, and for \(q\ge2,\ p\le4\) it has at most \(4\le2q\) rows. In these sublist cases the new violation is at most \(e\). In dimension zero there is no unit normal, so a nonempty measurement is impossible.

It remains to consider \(q=1\) in dimensions three and four. Here the only sum is \(A=u\), so \(\|A\|=1\), \(U\cdot A=d>0\), and \(\dim B\ge p-1\ge2\). The small case is covered by Sections 6.1–6.3. If \(\|A\|\ge L_2/3\), then (11) gives
\[
                          d\le r\sqrt{s}L_2\le 3\sqrt{s}\,r .
\]
For \(g(A)=0\) use \(A\) itself. For \(g(A)<0\) choose \(Z_0\in\operatorname{relint}D\) and a nonzero \(w\in\operatorname{span}D\) perpendicular to \(Z_0-Y\). This is possible by (13). Since \(A\cdot(Z_0-Y)<0\), \(w\) cannot be parallel to \(A\). With \(Z_0\pm\varepsilon w\in D\),
\[
 g(A+t w)\ge A\cdot(Z_0-Y)-\varepsilon|A\cdot w|
                         +\varepsilon|t|\|w\|^2 .
\]
Hence two roots again give (14) with \(V=A\). Both directions are nonzero. No norm comparison is needed here, since every supporting row through \(Y\) has normalized positive violation at most \(\|U\|=d\).

In every remaining case with \(d>0\), we have either retained an independent active sublist with nonnegative multipliers representing the same unit projection direction \(u\), or obtained a positive representation of \(u\) by new supporting rows. Applying Section 2.2 proves \(Y_{\rm new}=Y\) and \(d_{\rm new}=d\). Taking \(r=e\) proves (S4). \(\square\)

## 7. Two obstructions to simpler reductions

### 7.1. A four-dimensional example with coincident zero roots

The following configuration shows that shrinking a long signed sum until (S5) holds can still give \(k_++k_-=0\). It tests the specific root construction. Other choices of directions may succeed on the same configuration.

In \(\mathbb R^4\) take
\[
 \begin{gathered}
 D=[-1/2,1/2]^3\times\{0\},\qquad
 Y=(1,0,0,0),\qquad U=(1,0,0,1),\\
 X=Y+U=(2,0,0,1),\qquad F=\operatorname{conv}(D\cup\{X\}),\qquad p_0=0 .
 \end{gathered}
\]
The diameter bound \(R=4\) follows from \(\operatorname{diam}D=\sqrt3\) and \(\|X\|+\max_{z\in D}\|z\|=\sqrt5+\sqrt3/2<4\). The whole-set estimate is automatic. To verify (S) at every point, write \(Z=(Z',\theta)=(1-\theta)z+\theta X\) with \(z\in D\), \(0\le\theta\le1\). We have \(\|Z'\|\le2\) and \(\operatorname{dist}(Z,D)\le\sqrt5\,\theta\) by comparison with \((1-\theta)z\). For \(w=(w',w_4)\perp Z\),
\[
 \theta^2\|w\|^2=\theta^2\|w'\|^2+|w'\cdot Z'|^2\le5\|w'\|^2,\qquad
 \operatorname{dist}(Z,D)\|w\|\le5\|w'\|_1=5 W_D(w).
\]
Cancellation makes the support sum at least \(W_D(w)\) for every constituent \(w\), so \(K=5\) works for all list lengths, including the boundary \(\theta=0\).

Use the four vectors
\[
 v_1=(1,1,0,10),\quad v_2=(1,-1,0,10),\quad
 v_3=(1,0,1,-8),\quad v_4=(1,0,-1,-8).
\]
Their sum is \(4U\), and
\[
        g(w)=\tfrac12(|w_1|+|w_2|+|w_3|)-w_1
             \qquad(w=(w_1,w_2,w_3,w_4)).
\]
Each displayed vector has \(g(v_i)=0\). The unit normals \(v_i/\|v_i\|\) with multipliers \(\|v_i\|/(4\sqrt2)\) give (P), so \(Y\) really is the projection and \(d=\sqrt2\). The vectors are independent. Their second and third coordinates force equal coefficients within the respective pairs in a dependence, and their first and fourth coordinates then force both coefficients to vanish.

We use the common unscaled vectors in the remaining calculation. Dividing all \(v_i,A,S,S'\) and \(L_2,\mathcal E\) by \(4\sqrt2\) gives the certificate normalization and leaves the roots and normalized violations unchanged. With \(s=4,\ r=e\),
\[
 \begin{gathered}
   A=4U,\quad \|A\|^2=32,\quad L_2^2=336,\quad
   g(A)=-2,\quad U\cdot A=8,\quad e=11/\sqrt{102},\\
   S=v_1+v_2-v_3-v_4=36 e_4,\qquad T=\tfrac34 S=27e_4 .
 \end{gathered}
\]
In particular \(9\|A\|^2<L_2^2\) and \(\|S\|\ge L_2\). The choice \(S'=T\) satisfies (S5), since \(27>\sqrt{32}+2\sqrt{336}/3\), \(g(A\pm T)=-2\) and
\[
                   U\cdot(A\pm T)=8\pm27<4e\sqrt{336}=2\mathcal E .
\]
However \(B=\mathbb R^3\times\{0\}\) and \(T\in B^\perp\). Both functions are
\[
                        g(\pm T+kA)=2|k|-4k .
\]
Their only roots are zero. The two resulting vectors are opposite and their positive cone cannot contain \(A\).

For \(0<\varepsilon\le1/2\), take \(S'=(2\varepsilon,\varepsilon,0,27)\). Its norm is at least \(27\), \(g(A\pm S')\le-2+3\varepsilon/2<0\), and both signed inner products are at most \(36<2\mathcal E\). Its second coordinate ensures (S6). At a root the first coordinate of \(\pm S'+kA\) must equal \(\varepsilon\), since \((|x|+\varepsilon)/2=x\) has exactly that solution. Thus
\[
              k_+=-\varepsilon/4,\qquad k_-=3\varepsilon/4,\qquad
              k_++k_-=\varepsilon/2>0 .                                       \tag{19}
\]
One root is negative. The sum can be arbitrarily small even with these fixed inputs. Formula (18) uses only its strict positivity.

### 7.2. A necessary increase in violation

In dimension \(s\ge2\), let \(B\) be the Euclidean unit ball, \(B_-=B\cap(-\mathbb R_+^s)\), \(0<t\le1/4\), and set
\[
        D=tB_-,\qquad F=\operatorname{conv}(tB\cup2tB_-),\qquad
        X=t u,\qquad u=s^{-1/2}\mathbf1 .
\]
This is the single-source choice of [N, Sections 3.1–3.3], with common point zero. The domain lies in \(2tB\) and has diameter at most \(4t\le1\). For \(Z=\lambda Z_1+(1-\lambda)Z_2\) with \(Z_1\in tB,\ Z_2\in2tB_-\) and \(0\le\lambda\le1\), comparison with \((1-\lambda)Z_2/2\in D\) gives \(\operatorname{dist}(Z,D)\le t\). Also
\[
            W_D(v)=t(\|v_+\|+\|v_-\|)\ge t\|v\| ,
\]
where \(v_+,v_-\) are the coordinatewise positive and negative parts. Again every cancelling support sum dominates the width of each constituent. Thus (L) and (S) hold with \(K=R=1\) for all finite lists.

Use the coordinate normals \(e_1,\ldots,e_s\), all with support zero. Their intersection is the negative orthant, so \(Y=0,\ d=t,\ e=t/\sqrt{s}\). Suppose a new supporting list for \(D\) preserves \(d\). It contains zero in its feasible set, so uniqueness of projection forces \(Y_{\rm new}=0\) as well. Every active unit normal \(n_j\) then has \(h_D(n_j)=0\), equivalently \(n_j\ge0\) coordinatewise. By (P), \(u=\sum_{j=1}^k\lambda_j n_j\) for some positive multipliers and \(k\le b_{\rm new}\). Pairwise inner products are nonnegative, whence
\[
 \sum_{j=1}^k\lambda_j^2\le1,\qquad
 1=\sum_{j=1}^k\lambda_j (u\cdot n_j)
          \le \sqrt{k}\max_j(u\cdot n_j).
\]
These active rows have violations \(t(u\cdot n_j)\). In particular
\[
       e_{\rm new}\ge t/\sqrt{k}\ge t/\sqrt{b_{\rm new}},\qquad
       b_{\rm new}\le2\ \Longrightarrow\
       \frac{e_{\rm new}}{e}\ge\sqrt{s/2}.                                   \tag{20}
\]
Thus \(e_{\rm new}\le e\) fails in general for the count \(2q\), already for \(q=1,\ s>2\). Even keeping the distance alone requires loss of order \(\sqrt{s}\) in this reduction. For \(s=2\) the original pair works unchanged. We make no claim that the factor \(3\) in (S4) is best.

## 8. Consequences for the fixed-row cube-root theorem

### 8.1. A direct use of genuine supporting rows

We use the following result from [F, Theorem 1, Sections 1.3, 3.1 and 9.1–9.2]. For an integer \(s_0\ge3\), impose (L) and (S) on every simultaneous list through length \(s_0\), including every nonempty sublist and repetitions. Then for supporting measurements of length at most \(s_0\) there is a constant \(C_0(s_0,K,R)\) such that
\[
                       d^3\le C_0(s_0,K,R)\,r\qquad(e\le r).                  \tag{21}
\]
This is the uniform form of (7) of [F], with its hypotheses (13)–(14) and conclusion (15). The global extension of \(K\) is part of this form. Section 9 of [F] obtains uniformity by using Gram matrices of a bounded number of columns at a fixed budget. For example, the span of at most \(s_0\) indexed columns can be embedded isometrically into \(\mathbb R^{s_0}\) at each step of a sequence. The lower singular value bounds for the retained columns depend on their Gram matrices. All comparisons with the original sets stay in their own spaces. This gives a constant independent of the ambient finite dimension. We apply (21) separately to each configuration with the common \(s_0,K,R\).

**Corollary.** For each fixed \(q\ge1\) let \(s_*=\max(3,2q)\). It suffices to impose (L) and (S) through length \(s_*\) on the sources available to the measurement. For every \(s\ge1\), any supporting measurement of at most \(s\) rows and at most \(q\) distinct sources then satisfies
\[
 \begin{aligned}
 d^3&\le 3 C_0(s_*,K,R)\sqrt{s}\,r,\\
 \mathcal M_{s,q}(r;K,R)&\le
             \big(3 C_0(s_*,K,R)\big)^{1/3}s^{1/6}r^{1/3}.
 \end{aligned}                                                               \tag{22}
\]
The second line concerns the class of Section 1.2, which imposes the hypotheses for every finite length.

**Proof.** The two-copy tests in Theorem 2 are permitted since \(s_*\ge3\). Keep \(F,X,p_0\) fixed and use (S4). All new rows are supports of the original selected sources, so every test used by (21) is available, even with new normals and repeated positions. Apply (21) to these rows with tolerance \(3\sqrt{s}\,r\), use \(d_{\rm new}=d\), and then take cube roots and the class supremum. Feasibility handles \(r=0\). \(\square\)

This proves (N12) of [N] by a different route. In [N] the construction stops at the valid rows of Section 5.4 above, and Theorem 4 of [N] gives a fixed-budget theorem for valid rows. That proof keeps measured offsets in the projection identities and true supports in section tests. Here the final rows have exact contact, so [F] applies directly at the same budget \(s_*\). The intermediate supporting-row count \(4q\) would instead require the larger test budget \(\max(3,4q)\) in this application of (21).

### 8.2. Which growth in \(s\) is forced

For any fixed \(q,K,R\ge1\), the example of Section 7.2 with \(t=1/4\) belongs to the class. Put \(r_s=1/(4\sqrt{s})\). For \(s\ge2\) we obtain
\[
  4^{-2/3}s^{1/6}
      =\frac{1/4}{r_s^{1/3}}
      \le\sup_{r>0}\frac{\mathcal M_{s,q}(r;K,R)}{r^{1/3}}
      \le\big(3 C_0(s_*,K,R)\big)^{1/3}s^{1/6}.                               \tag{23}
\]
The exponent \(1/6\) is therefore optimal for a cube-root estimate at all radii. Equation (20) is a separate necessity result for the cost of reducing the number of rows.

For every fixed \(s\), Theorem 1 and the one-row identity give
\[
             \lim_{r\downarrow0}
             \frac{\mathcal M_{s,1}(r;K,R)}{r^{1/3}}=0 .
\]
For \(s\ge2\), the limit with denominator \(\sqrt r\) in (1) has order \(s^{1/4}\) at fixed \(K,R\), with the exact coefficient supplied by (S1). The radius in the lower bound (23) depends on \(s\). For general fixed \(q\ge2\) we leave open the best dependence on \(s\) of the limit superior of the cube-root quotient taken first as \(r\downarrow0\). We also leave open the unrestricted-source growth of the cube-root coefficient. These results concern compact convex data in Euclidean spaces. They require no fixed linear programming representation.

## 9. Supplementary finite checks

The preceding proofs are analytic. The following checks used integers and rational numbers, comparing squared lengths after checking the signs needed for squaring. They sample specific identities and inequalities. They do not establish the universal quantifiers or the limiting claims.

| Check | Number examined | Detail |
|---|---:|---|
| Fixed-count sign and parity identities | 511 | Every budget from 2 through 512 |
| Terms in explicit fixed-count second moments | 43,144 | 39,518 with zero padding |
| Coordinate range inequality | 97,650 | All vectors with entries from \(-2\) through \(2\) in lengths 2 through 7 |
| Simplex diameter, width factors and ratio (9) | 8,400 | 120 cases at \(s=2\) |
| Planar projection certificates | 912 | 336 with a negative weighted contribution |
| Sign choices for those certificates | 8,512 | 872 with \(\lvert k\rvert>1\) and 3,040 with \(P=0\) |
| Small resultant with \(g(A)=0\) | 256 | Dimensions 3, 4, 5 and 8 |
| Strict four-dimensional cases before perturbation | 64 | Both roots zero |
| Four-dimensional perturbations | 6,400 | 2,560 with a negative root and 2,560 with one zero root |
| One source and a large resultant in dimensions 3 and 4 | 330 | Two roots from a relative interior direction |
| Five-dimensional large resultants | 225 | 45 at \(9\lVert A\rVert^2=L_2^2\) |
| Five-dimensional small resultants | 675 | 405 negative, 135 zero and 135 positive values of \(U\cdot A\) |

All listed comparisons agreed with the formulas. We give details of the inputs so that the counts and the scope of the checks can be distinguished from the proofs.

### 9.1. Signed sums and simplices

For \(2\le s\le13\) and \(1\le m\le s\), the explicit second-moment sums used the first \(m\) vectors
\[
           ((11i+s)\bmod9-3,\ (17i+2m)\bmod11-4),\qquad 0\le i<m ,
\]
followed by zeros. The comparison used \((1+\gamma_s)\sum_i\|v_i\|^2-\gamma_s\|\sum_i v_i\|^2\) to allow nonunit totals. The grid check of (7) used the projected form
\(s\sum_i z_i^2-(\sum_i z_i)^2\le B_s(\max z_i-\min z_i)^2\).
The simplex checks used \(2\le s\le64\) and \(s\in\{65,127,128,255,256,511,512\}\), with all combinations of
\[
 \begin{gathered}
  t=1/(4s\ell),\qquad \ell\in\{1,2,3,7,16,32,127,1024\},\\
  K\in\{1,7/6,2,11,10^6\},\qquad R\in\{1,3/2,11\}.
 \end{gathered}
\]

For the planar systems put \(P(a)=((1-a^2)/(1+a^2),\,2a/(1+a^2))\). Use the two normals \(P(a)\) and the reflection of \(P(b)\) across the first axis, where
\[
        a,b\in\{1/7,1/3,1/2,3/4,1,4/3,2,3,5\},\qquad ab<1 .
\]
The two inner products form invertible coordinates, and the first unit vector is a positive combination of the two normals. In these coordinates take \(Y=(h,k)\) for \((h,k)\in\{(0,0),(1,0),(0,1),(1,2)\}\), and let \(D\) be the convex hull of zero and the three points \((h-1,k),(h,k-1),(h-1,k-1)\). The inner-product coordinates specify the rows and the vertices. The displacement \(X-Y=d e_1\) uses the original Euclidean coordinates, with \(d\in\{1/3,2\}\). Set \(F=\operatorname{conv}(D\cup\{X\})\), \(R=\max(1,\lceil\operatorname{diam}F\rceil)\), \(K=2R\). The triangle of the three specified points contains the Euclidean ball of radius \(1/4\) about the point with inner-product coordinates \((h-3/4,k-3/4)\), since each coordinate changes by at most \(1/4\) there. Thus the width in any unit direction is at least \(1/2\). Each certificate was tested with multiplicities \((1,1),(2,1),(2,2)\), dividing each original multiplier equally among its copies.

### 9.2. Contact and root calculations

The remaining checks concern the local algebra of (10)–(19). For a centered box with half-lengths \(r_j\) the support used was \(\sum_j r_j|v_j|\). The vectors below represent weighted normals up to common positive scaling. The tolerance was the largest normalized positive violation of the listed original vectors. These tests check the indicated projection and cost calculations locally.

* For exact aggregate contact use \(D=[-1/2,1/2]^{p-1}\times\{0\}\), \(Y=e_1/2,\ U=e_1+e_p\), and \(e_1+(1\pm H)e_p\) for integers \(6\le H\le69\).
* In Section 7.1 replace the last entries \(10,-8\) by \(1+H,1-H\) for \(9\le H\le72\). The shrunken sum is \(3H e_4\). Add \((a,h,0,0)\) for \(h=2^{-j},\ 1\le j\le20\) and \(a\in\{-2h,-h,0,h,2h\}\). The two root formulas are \((h-a)/4,(h+a)/4\).
* For \(p=3,4\) use the same flat box as in the first check, \(Y=e_1\), \(U=e_1+c e_2+e_p\), and \(v_\sigma=(1+\sigma c)(e_1+\sigma e_2+(1+H(\sigma-c))e_p)\) for \(\sigma=\pm1\). Here \(c=a/b\) with integer \(-5\le a\le5,\ b\in\{7,10,100\}\) and \(H\in\{0,\ldots,4\}\). Keep the cases \(9\|A\|^2\ge L_2^2\) and split along \(e_2\).
* In dimension five take the first box with half-lengths \((1/2,1/2,1/2,1/2,\varepsilon)\) and its dilation by \(\lambda\) as the second source. Put \(\varepsilon=1/(2(H+1))\), \(y=1+\varepsilon H\), \(Y=y e_1+(yh+\lambda(h+\nu)/2)e_3/\nu\). Use \(v_\pm=e_1\pm(e_2+H e_5)\) at the first box and \(v_3=-h e_1+\nu e_3\) at the second, with \(A=v_++v_-\) and \(U=A+v_3\). Use all integer \(0\le H\le19\), \(h\in\{1,2,3,6,13\}\), \(\nu\in\{1,2,5\}\) and \(\lambda\in\{1/4,1/2,3/4\}\). For a large resultant or \(U\cdot A\le0\), the splitting direction is \(e_4\). In the small positive case the chosen vector is \(3(v_+-v_-)/4\), with both roots \(3/4\).

Repeated parameter values arising from different inputs are counted with their multiplicities. No sample size enters the constants in the theorems.

## 10. Reference versions and review status

**[F]** *Sharp cube-root repair for every fixed number of supporting half-spaces*. Continuous linear program corrections, Extension 3, independently audited English working paper, 24 December 2026. The reference version has 74,325 bytes and 1,031 LF characters. Its SHA-256 digest is `92e2d1dc041d1543a93a291b1371e1e2b8622f900205489b8aee323fba2c5e4a`.

**[N]** *Dimension, row count and source multiplicity in repair by supporting half-spaces*. Continuous linear program corrections, Extension 3, independently audited English working paper, 24 December 2026. The reference version has 80,238 bytes and 1,130 LF characters. Its SHA-256 digest is `d29ec6d08daa2fc1ae682a71c7304e6019c0d340397044a1e02a4cde2846fbac`.

The mathematical proposals (S1)–(S6) passed an independent written mathematical audit. The independent written mathematical audit of the complete English text returned **PASS** with no required mathematical corrections. This edition incorporates the two optional clarifications in Sections 6.1 and 6.4. The paper has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.
