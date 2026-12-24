# The second asymptotic term and the structure of near equality in proper-subfamily intersection repair

*Continuous linear program corrections · Extension 3 · English working paper · 24 December 2026*

**Status.** The corrected mathematical arguments underlying (J1)–(J35) have passed an independent written mathematical audit. The width statement (J19) includes the restriction established on rechecking the two signs. The independent full-text mathematical audit of the English WIP returned PASS subject to three local corrections. This research copy incorporates them and awaits a final independent comparison before consideration for release. It has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.

**Abstract.** Suppose that the distance to the intersection of a finite family of compact convex sets equals the largest individual distance throughout a convex evaluation domain. Impose a uniform bound on every two-position section through a specified common point. For a proper subfamily with at least three omitted sources, we determine the second term of the worst possible repair distance as the allowed individual error decreases to zero. We also prove a uniform improvement of the earlier dimension-dependent finite-scale bound. At near equality the normalized multipliers concentrate about a line, with a sharp first-moment order. A logarithmic covering argument locates the omitted sources on each side with the minimum number of covering sources. The distinction between one such side and two is essential for the width of the intersection. Planar and spatial examples separate several possible forms of stability.

## 1. Problem and results

### 1.1. The full family and the repair target

Let \(q\) and \(n\) be integers. Let \(E\) be a finite-dimensional real Euclidean space of actual dimension \(n_0\le n\). All perpendicularity tests take place in \(E\). A change of ambient dimension can introduce additional tests. Let \(F\subset E\) be nonempty, compact and convex, with \(\operatorname{diam}F\le R\). There are exactly \(q\) distinct nonempty compact convex sources \(D_i\subseteq F\), indexed by \([q]=\{1,\ldots,q\}\). Translate the specified common point to zero, so \(0\in D_i\) for all \(i\). A source may equal \(F\). We take \(K,R\ge1\).

For a nonempty index set \(J\), write \(P_J=\bigcap_{i\in J}D_i\) and \(P=P_{[q]}\). Use \(\Pi_C\) for Euclidean projection onto a closed convex set \(C\), \(h_C(v)=\max_{Z\in C}v\cdot Z\) for support of a compact set, and \(W_C(v)=h_C(v)+h_C(-v)\) for width. Set \(h_i=h_{D_i}\), \(\beta_i(X)=\operatorname{dist}(X,D_i)\) and \(x_+=\max(x,0)\).

Our two assumptions are
\[
 \operatorname{dist}(X,P)=\max_{i\in[q]}\beta_i(X)
                        \qquad(X\in F),                                     \tag{U}
\]
\[
 \max(\beta_i(Z),\beta_j(Z))\le K\,[h_i(v)+h_j(-v)]
 \quad(Z\in F,\ \|v\|=1,\ v\perp Z,\ i,j\in[q]).                          \tag{S2}
\]
The indices in (S2) may coincide. Both orientations are tested. The full-family identity (U) is the only distance identity assumed.

We use two equivalent formulations from [PS, §1.1]. They express the hypotheses in terms of supports.
\[
 h_P(w)=\min_{i\in[q]}h_i(w)\qquad(w\in E),                               \tag{U*}
\]
\[
 \beta_i(Z)\|v\|\le K\,[h_i(v)+h_P(-v)]
              \qquad(Z\in F,\ v\perp Z,\ i\in[q]).                        \tag{S*}
\]
For (U*), choose \(Z_i\in D_i\). If their convex hull misses \(P\), take a closest pair \(A,B\) in the hull and \(P\), respectively. The vector \(w=A-B\ne0\) satisfies \(w\cdot(Z_i-B)\ge\|w\|^2\) for all \(i\). Since \(A\in F\), (U) makes \(B\) the projector of \(A\) on at least one \(D_i\), a contradiction. Choosing support maximizers for the \(Z_i\) proves (U*). Conversely, apply (U*) to the normal from \(\Pi_P X\) to \(X\) when \(X\notin P\). A minimizing source then gives the required distance. Minimizing the second support in (S2) over **all** \(q\) sources and scaling proves (S*). Conversely, use (S*) twice with opposite orientations and \(P\subseteq D_i,D_j\). For any finite list of at least two nonzero vectors perpendicular to the same \(Z\) and summing to zero, subadditivity of \(h_P\) bounds the sum of the other supports below by the complementary support for each position. Thus arbitrary repetitions and arbitrary length ratios are allowed in the resulting simultaneous test.

Fix \(I\subsetneq[q]\) of size \(\ell\). Call the indices in \(I\) retained and the \(h=q-\ell\) others external. At \(X\in F\) let
\[
 d=\operatorname{dist}(X,P_I),\qquad
 r_I=\max_{i\in I}\beta_i(X).
\]
The target is the actual intersection \(P_I\). All sources remain available in (U*) and in (S*). In particular, removing a term from a conic representation never changes \(I\), \(r_I\) or \(h\).

Throughout the main results,
\[
 \ell\in\mathbb Z,\quad 2\le\ell<q,\quad h\ge3,\quad n\ge2,\quad
 m=\left\lfloor\frac{h-1}{2}\right\rfloor,\quad L=m+1,\quad
 p=L+1,\quad k=\min(\ell,n).
\]
Thus \(m\ge1\) and \(h\in\{2m+1,2m+2\}\). The symbol \(L_\xi\) below denotes a scalar depending on a coefficient vector. The integer \(L\) is always the chain exponent.

For \(r\ge0\), let \(\mathcal M_{q,\ell,n}(r;K,R)\) be the supremum of \(d\), including zero as a candidate, over all such data with the given parameters, all \(I\) of size \(\ell\), all \(n_0\le n\) and all \(X\in F\) with \(r_I\le r\). In particular the sets and the evaluation point may vary with \(r\).

### 1.2. Quantitative statements

The earlier paper [PS, (P1)–(P4)] gives the optimal exponent \(1/p\), a finite-scale upper bound with coefficient
\[
 C_k=\frac{k\sqrt{k-1}}{\sqrt{\lfloor k/2\rfloor\lceil k/2\rceil}},
\]
and the sharp limiting coefficient two for the ratio \(d^p/((KR)^L r_I)\) in the present range. We use its finite-scale bound and its fixed-parameter upper limit. The arguments below refine the error term and the geometry.

**Theorem 1 (the second term).** Fix \(q,\ell,n,K,R\) before taking the limit. Define
\[
 D_r=(2(KR)^Lr)^{1/p},\qquad
 \gamma=\begin{cases}1/2&h\text{ odd},\\1/6&h\text{ even},\end{cases}
 \qquad \eta=\min\{1,m-1+\gamma\}.
\]
Then, as \(r\downarrow0\),
\[
 \boxed{\displaystyle
 \mathcal M_{q,\ell,n}(r;K,R)
 =D_r-\frac{p-1}{pR}D_r^2+
 O_{q,\ell,n,K,R}\!\left(\frac{D_r^{2+\eta}}{R^{1+\eta}}\right).
 }                                                                        \tag{J1}
\]
In particular the remainder is \(o(D_r^2/R)\). One can take \(\eta=1/2\) for \(h=3\), \(1/6\) for \(h=4\) and \(1\) for \(h\ge5\). We make no optimality claim for these remainder exponents. Uniformly over the fixed class, for sufficiently small \(r_I>0\),
\[
                     \boxed{d^p<2(KR)^L r_I.}                            \tag{J2}
\]
No assertion of uniformity as the counts vary is intended. For example [PS, §5.3] gives a finite-scale squared ratio \(117509/20480>4\) at \(h=3,\ k=256,\ K=R=1\).

**Theorem 2 (a gap at every finite scale).** For \(k\ge3\), every admissible instance satisfies
\[
              \boxed{d^p\le(1-2^{-17})C_k(KR)^L r_I.}                    \tag{J3}
\]
The numerical improvement is uniform in the parameters. We do not claim that \(2^{-17}\) is the largest possible improvement. The optimal all-scale coefficient for this general range remains open.

**Structure at near equality.** Sections 2–5 construct exact certificates, control their rank at finite scales and prove (J3). Sections 6–8 analyze a sequence with fixed parameters, \(d\to0\) and \(d^p/((KR)^Lr_I)\to2\). They give concentration about a line, a chain of distances and directions on each side having exactly \(m\) near covering sources, and restrictions on multipliers. The width equivalence in (J19) requires a count on **both** signs. Section 9 strengthens the angular bound. Sections 10–12 prove (J1), (J2) and the one-sided refinement (J30). Sections 13–15 give sharpness examples and limitations.

We always have \(0\le r_I\le d\le R\). If \(r_I=0\), closedness gives \(d=0\). In actual dimension zero or one, intersection of the intervals containing zero gives \(d=r_I\). If \(d=r_I>0\), the ratio in (J3) is \((d/(KR))^L\le1\), and it tends to zero at small radii. For the certificate arguments assume
\[
                  n_0\ge2,\qquad 0<r_I<d .
\]

## 2. Exact normals at the projection point

### 2.1. A low-dimensional intersection

For \(Y\in C\) use the outward cone \(N_C(Y)=\{u:u\cdot(Z-Y)\le0\text{ for all }Z\in C\}\).

**Section lemma.** For every nonzero \(v\),
\[
                \boxed{P\subseteq v^\perp\ \Longrightarrow\
                       F\cap v^\perp=P.}                                 \tag{J4}
\]
Indeed, if \(Z\in F\cap v^\perp\) lies outside \(P\), put \(w=Z-\Pi_P Z\). Then \(w\cdot Z>h_P(w)\). For each \(\epsilon>0\), (U*) supplies an index \(i\) with
\[
 h_i(v+\epsilon w)=h_P(v+\epsilon w)=\epsilon h_P(w).
\]
Use one fixed index along a sequence \(\epsilon\downarrow0\), possible by finiteness. Continuity gives \(h_i(v)=0\). Since \(h_P(-v)=0\), (S*) at \(Z\) gives \(Z\in D_i\). But \(h_i(v+\epsilon w)\ge\epsilon w\cdot Z\), a contradiction. Consequently \(F\ne P\) implies \(\operatorname{codim}\operatorname{span}P\le1\). In codimension at least two, each \(Z\in F\) would share a nonzero perpendicular vector with \(\operatorname{span}P\).

### 2.2. Normal-cone addition

For every nonempty subfamily \(I\) and every \(Y\in P_I\),
\[
                \boxed{N_{P_I}(Y)=\sum_{i\in I}N_{D_i}(Y).}                \tag{J5}
\]
The inclusion from right to left is immediate. If \(F=P\), all sources are \(P\) and the equality follows.

Suppose first that \(P_I\) contains a ball of radius \(a>0\) centered at \(Y_0\). Each \(w_i\in N_{D_i}(Y)\) satisfies \(w_i\cdot(Y-Y_0)\ge a\|w_i\|\). For a convergent sequence of sums this bounds the sums of the norms. Subsequences give closedness of the cone sum. If \(u\in N_{P_I}(Y)\) lies outside this closed convex cone, separation gives \(w\) with \(u\cdot w>0\) and \(v\cdot w\le0\) for every normal of every retained source. For small \(\epsilon>0\), \(w'=w+\epsilon(Y_0-Y)\) still has \(u\cdot w'>0\), and every unit normal at \(Y\) satisfies \(v\cdot w'\le-\epsilon a\). Hence \(Y+s w'\in D_i\) for every \(i\in I\) and all sufficiently small \(s>0\). Otherwise separate a sequence of offending points from a fixed source by unit normals. A convergent subsequence gives a unit normal at \(Y\) having nonnegative product with \(w'\). This contradicts the strict bound. The feasible displacement contradicts \(u\in N_{P_I}(Y)\).

Suppose next that \(P_I\) has empty interior. Since \(0\in P\subseteq P_I\), (J4) and \(F\ne P\) give a unit vector \(v\) with
\[
 \dim P=n_0-1,\qquad P_I=P=F\cap v^\perp .
\]
If some retained source equals \(P\), the conclusion follows. Otherwise there are retained sources \(D_+\subseteq\{v\cdot Z\ge0\}\) and \(D_-\subseteq\{v\cdot Z\le0\}\). To see this, if every retained source has a point \(Z_i\) of strictly positive height, choose \(Y_0\in\operatorname{relint}P\). For small \(s>0\) write \(Y_0+s v\) as a mixture of \(Z_i\) with weight \(s/(v\cdot Z_i)\) and a point in \(v^\perp\) tending to \(Y_0\). The latter lies in \(P\), simultaneously for the finite list. This gives a common positive-height point. The negative side follows by reversing \(v\). The two one-sided sources are distinct since neither equals \(P\).

Choose \(Z_-\in D_-\) of strictly negative height. For \(Z\in D_+\) the segment from \(Z\) to \(Z_-\) meets \(v^\perp\) in \(P\) by (J4). Evaluating any \(u\in N_P(Y)\) there gives
\[
 u\cdot(Z-Y)\le\frac{\|u\|R}{-v\cdot Z_-}\,v\cdot Z .
\]
With the coefficient on the right denoted by \(c_*\), we have \(u-c_*v\in N_{D_+}(Y)\) and \(c_*v\in N_{D_-}(Y)\). This completes the proof.

### 2.3. Which decomposition a quadratic penalty selects

Set \(Y=\Pi_{P_I}X\). By (J5) write \(X-Y=\sum_{i\in I}p_i\) with \(p_i\in N_{D_i}(Y)\). For \(\lambda>0\), let \(Y_\lambda\) minimize
\[
 \tfrac12\|X-Z\|^2+\tfrac{\lambda}{2}\sum_{i\in I}\beta_i(Z)^2
 \qquad (Z\in E),
\]
and put \(Q_{i,\lambda}=\Pi_{D_i}Y_\lambda\), \(p_{i,\lambda}=\lambda(Y_\lambda-Q_{i,\lambda})\). Differentiation of squared distance gives \(\sum_i p_{i,\lambda}=X-Y_\lambda\), as in [PS, §2.1]. The normal inequalities at \(Y\) and \(Q_{i,\lambda}\) yield
\[
 \begin{aligned}
 0&\le\sum_i(p_{i,\lambda}-p_i)\cdot(Q_{i,\lambda}-Y)\\
  &=-\|Y_\lambda-Y\|^2-\lambda^{-1}
              \sum_i(p_{i,\lambda}-p_i)\cdot p_{i,\lambda}.
 \end{aligned}
\]
Thus
\[
 \sum_i\|p_{i,\lambda}\|^2+\lambda\|Y_\lambda-Y\|^2
 \le\sum_i p_i\cdot p_{i,\lambda}.
\]
Cauchy–Schwarz bounds the vector of multipliers by the norm of every exact decomposition. For fixed data, the same estimate gives \(Y_\lambda\to Y\) and \(Q_{i,\lambda}\to Y\) as \(\lambda\to\infty\). Every cluster point is an exact decomposition by the closed normal inequalities, and it minimizes \(\sum_i\|p_i\|^2\). Strict convexity on the closed convex feasible set makes this limit unique. Here each source has one vector variable. Minimizing the sum of the norms can give a different result, as Section 14 shows.

## 3. Positive certificates and the two signs

### 3.1. A minimum of the sum of norms

Write \(u=(X-Y)/d,\ z=r_I/d\). A certificate is a finite list with
\[
 u=\sum_{j=1}^{b} w_j,\qquad w_j=\mu_j n_j,\quad
 \mu_j>0,\quad \|n_j\|=1,\quad n_j\in N_{D_{\iota(j)}}(Y),\quad \iota(j)\in I .
\]
It exists by (J5). The same source may occur repeatedly. For every term
\[
 0\le h_{\iota(j)}(n_j)=n_j\cdot Y,\qquad n_j\cdot u\le z,
\]
by testing the support at the projection of \(X\) on that source. The second inequality is one-sided. Put \(M=\sum_j\mu_j\) and \(c=zM\ge1\), using \(u\cdot u=1\).

A certificate minimizing \(M\) exists. Combine all vectors assigned to a given source, drop zero vectors and use closedness of the cones on a bounded sublevel of the norm sum. This gives at most \(\ell\) terms. In a linear dependence one can subtract a multiple of the dependence, choosing its sign to make the sum of the coefficients nonincreasing, until a coefficient first vanishes. If the sum of the dependence is zero, choose a sign with a positive coordinate. Iteration leaves a minimizing certificate with \(b\le\min(\ell,n_0)\).

Minimization excludes every retained cone from the strictly positive combinations of all the terms.
\[
 \boxed{
  G=\sum_j d_j w_j,\quad d_j>0\ \text{for every }j
      \quad\Longrightarrow\quad G\notin N_{D_i}(Y)\quad(i\in I).
 }                                                                        \tag{J6}
\]
If \(G\) belonged to a retained cone, subtract a small multiple of each \(d_j w_j\) from its term and insert the same multiple of \(G\) as one term, omitting it if zero. The triangle inequality is strict because the unit normals cannot all coincide. Coincidence would imply \(n_j=u\), contrary to \(z<1\). The sum decreases, even if \(i\) was absent from the shortened list. This proves (J6).

### 3.2. Cube variables and starting scales

Define
\[
 C=\frac{K(R-d)}d,\qquad A=1+C,\qquad B=\frac{KR}{d}=K+C,
 \qquad D=B^L,\qquad
 \rho=\frac{d^p}{(KR)^L r_I}=\frac1{zD}.
\]
Here \(D\) without an index is a scalar. We shall have \(d<R\) by (J11) below, whose proof is independent of this section. Write \(t=C^{-1}\) when using the small-scale parameter. In particular \(d/R=Kt/(1+Kt)\).

Take \(\|\xi\|_\infty\le1\) in the coefficient space. Denote its dimension by \(b\), allowing zero padding when convenient. Padded coordinates have \(w_j=0\) and are excluded from the list of actual terms with \(\mu_j>0\). Define
\[
 S=\sum_j\xi_j w_j,\qquad L_\xi=S\cdot u,\qquad T_\xi=S-L_\xi u,\qquad
 b_X=\frac{S\cdot X}{u\cdot X},\qquad
 V=S-b_X u,\quad N=\|V\|.
\]
Then \(u\cdot X=d+u\cdot Y\ge d\), \(V\perp X\), \(T_\xi\perp u\) and \(N^2=\|T_\xi\|^2+(L_\xi-b_X)^2\). The positive parts of \(w_j\cdot u\) sum to at most \(c\), while the signed sum is one. Also \(\sum_j w_j\cdot Y=u\cdot Y\) with nonnegative summands. Thus
\[
 |L_\xi|\le2c-1,\qquad |b_X|\le\max(1,|L_\xi|)\le2c-1 .
\]
For \(\sigma=\pm1\) put
\[
 a_\sigma=(1+\sigma b_X)_+,\qquad
 \kappa_\sigma=\max(1,\sigma b_X)-\sigma L_\xi
               =a_{-\sigma}+\sigma(b_X-L_\xi).
\]
We have \(a_++a_-\le2c\) and
\[
                 (\kappa_\sigma)_++z\|T_\xi\|\le2c .
\]
Indeed, if \(\sigma b_X>1\), then \(\sigma L_\xi\ge\sigma b_X\) by the bound on \(S\cdot Y\). For positive \(\kappa_\sigma\) use
\[
 \kappa_\sigma=1-\sigma L_\xi
 \le z\sum_j(1-\sigma\xi_j)\mu_j,\qquad
 \|T_\xi\|\le\sum_j(1+\sigma\xi_j)\mu_j .
\]
The latter follows by orthogonal projection of \(u+\sigma S\) onto \(u^\perp\).

For a fixed \(\xi\), say that an index covers the sign \(\sigma\) at scale \(s\) when
\[
 h_i(G_\sigma(s))\le G_\sigma(s)\cdot Y,\qquad
 G_\sigma(s)=\sigma V+(s-a_{-\sigma})u
 =\sigma T_\xi+(s-\kappa_\sigma)u
 =\sum_j(s-\max(1,\sigma b_X)+\sigma\xi_j)w_j .
\]
The complementary direction \(-\sigma V+a_{-\sigma}u\) is a nonnegative combination of the same normals. A common starting scale for general certificates is \(s_0=2c/\sqrt{1-z^2}\). Write \(\omega=s_0/M\). For \(s>s_0\) the coefficients of \(G_\sigma(s)\) are positive and
\[
      s-\kappa_\sigma> z\|T_\xi\|/\sqrt{1-z^2},\qquad
      G_\sigma(s)\cdot(X-Y)>r_I\|G_\sigma(s)\|.
\]
Consequently no retained source can cover, by testing at its projector of \(X\). A source does cover by (U*) and \(h_P(G_\sigma(s))\le G_\sigma(s)\cdot Y\).

For a minimum-sum certificate we may instead use
\[
 \boxed{s_0=2c,\qquad \omega=2z,\qquad
   s'_0(\xi)=1+\max(1,|L_\xi|)\ \text{also suffices at fixed }\xi.}          \tag{J7}
\]
For \(s>s'_0(\xi)\) all coefficients are strictly positive. A covering retained source contains \(Y\), which would put \(G_\sigma(s)\) in its normal cone, contradicting (J6). In particular the improved start uses positivity of every coefficient. The inequalities \(s'_0\ge a_{-\sigma},\kappa_\sigma\) follow from the preceding bounds.

### 3.3. Two bounds for a covering source

Let \(Z_i=\Pi_{D_i}X\), \(y_i=\beta_i(X)/d\). At each allowed scale,
\[
       \boxed{s-\kappa_\sigma\le(N+s-a_{-\sigma})y_i,\qquad
                           Ny_i\le Cs.}                                  \tag{J8}
\]
For the first inequality use \(G_\sigma(s)\cdot(X-Y)=d(s-\kappa_\sigma)\) and test coverage at \(Z_i\). For the second, on \(D_i\) use
\[
 \sigma V\cdot(Z-Y)\le(s-a_{-\sigma})u\cdot(Y-Z)
                         \le(s-a_{-\sigma})(R-d).
\]
On \(P_I\), and hence on \(P\), use the complementary direction to obtain
\[
 -\sigma V\cdot(Z-Y)\le a_{-\sigma}(R-d).
\]
Both estimates use \(u\cdot(Y-Z)=u\cdot(X-Z)-d\). Thus
\[
 \frac{N\beta_i(X)}K
 \le h_i(\sigma V)+h_P(-\sigma V)\le s(R-d).
\]
The first inequality uses (S*) at \(X\) with the whole family available for the second support.

Call an external index near if \(y_i<1\), and far otherwise. There is a far index by (U), \(\operatorname{dist}(X,P)\ge d\) and \(r_I<d\). A near index cannot cover opposite signs at any two allowed scales for the same \(\xi\). Adding the two support inequalities on its set would give \(u\cdot(Z-Y)\le0\) throughout that set, forcing distance at least \(d\). This also works with different sign-specific starts provided \(s>a_{-\sigma}\) in each test.

### 3.4. The logarithmic interval calculation

For a fixed sign use any justified start \(s_b>0\) with \(s_b\ge a_{-\sigma},\kappa_\sigma\). Count only indices that actually cover at some \(s>s_b\). Then take closures of their intervals. An index covering only at the start does not enter the count. Actual coverage is an interval because \(h_i(G_\sigma(s))-G_\sigma(s)\cdot Y\) is convex in \(s\). A near interval lies in
\[
 \left[\max\{s_b,Ny_i/C\},\ \frac{Ny_i+s_b}{1-y_i}\right].
\]
For \(s\le s'\) in this enlarged interval, \(Ny_i\le Cs\) and \(s'-s\le s'-s_b\le(N+s')y_i\). Hence \(N/s-N/s'\le (Ny_i/s)(1+N/s')\), which gives
\[
 1+N/s\le A(1+N/s').
\]
Thus the coordinate \(x=\log(1+N/s)\) assigns the interval length at most \(J=\log A\). Far indices together lie in \(0\le x\le J\) since \(s\ge N/C\). If there are \(r_\sigma\) actual near covering sources, closedness of the finite union gives
\[
 \log(1+N/s_b)\le(r_\sigma+1)J,\qquad
 N\le s_b(A^{r_\sigma+1}-1).
\]
The case \(N=0\) is immediate. At a common start one sign has \(r_\sigma\le m\), since \(r_++r_-\le h-1\). In particular \(N\le s_0(A^L-1)\) across the entire cube. This is the interval argument of [PS, (P12)–(P14)] with the start specified explicitly.

**Scope for relaxed certificates.** For the general start, the proof through (J8), the interval argument and the finite-scale estimates of Section 4 also work with \(Y=Y_\lambda\) from §2.3, \(d\) replaced throughout these estimates by \(\delta=\|X-Y_\lambda\|>r_I\), and the relaxed list of [PS, (P7)]. Indeed \(Y_\lambda=(X+\lambda\sum_{i\in I}Q_{i,\lambda})/(1+\lambda\ell)\in F\), and \(\delta\le d\) by comparison of the penalty objective with its value at \(\Pi_{P_I}X\). The positive terms obtained by dividing the stationarity equation by \(\delta\) have \(0\le h_{\iota(j)}(n_j)\le n_j\cdot Y_\lambda\) and \(n_j\cdot u\le r_I/\delta\), where \(u=(X-Y_\lambda)/\delta\). These inequalities suffice for the two support directions on \(P_I\) and for the strict projector test. The relaxed point need not be in \(P_I\). We use (J6), the improved starts in (J7) and the minimum-sum arguments only at the true projection. In the rest of the paper \(d,Y\) retain their original meanings.

## 4. Finite-scale bounds on the image of the cube

Put \(W\xi=V(\xi)/M,\ w=\max_{\|\xi\|_\infty\le1}\|W\xi\|\), and define the distance to a line by
\[
 \Delta=\inf_{\dim\mathcal D=1}
           \max_{\|\xi\|_\infty\le1}\operatorname{dist}(W\xi,\mathcal D).
\]
Use \(0\le w\le\omega(A^L-1)\). For the estimates in this section \(b\) can be the actual number of terms, or a padded bound such as \(k\) for a shortened certificate. Write
\[
 \alpha_j=\mu_j/M,\qquad
 \lambda_j=\frac{n_j\cdot X}{u\cdot X},\qquad q_j=n_j-\lambda_j u.
\]
The \(j\)-th column of \(W\) is \(\alpha_jq_j\). Since \(\sum_j\mu_j|n_j\cdot u|\le2c-1\) and \(n_j\cdot Y\ge0\),
\[
 \sum_j\alpha_j|\lambda_j|\le
 \frac{u\cdot Y+d(2c-1)}{M(u\cdot Y+d)}\le2z.
\]
In particular \(1-2z\le\sum_j\|We_j\|\le1+2z\). Projecting onto any line, the sum of the absolute projected lengths is bounded by \(w\) by choosing signs. In the orthogonal complement the sum of squared column lengths is bounded by the squared maximum residual, by independent sign averaging. Compactness gives a minimizing line, so
\[
                 1\le w+2z+\sqrt b\,\Delta .
\]

### 4.1. A subspace bound at every rank

For every positive integer \(a\) put \(l_a=\lfloor(h-1)/(a+1)\rfloor+1\). Then
\[
 \boxed{
  \exists H_a\subseteq\mathbb R^b\ \text{linear},\quad
  \operatorname{codim}H_a\le a-1,\quad
  \sup_{\xi\in H_a,\ \|\xi\|_\infty\le1}\|W\xi\|
     \le\omega(A^{l_a}-1).
 }                                                                        \tag{J9}
\]

**Proof.** Fix \(e>\omega(A^{l_a}-1)\). Consider all cube vectors with \(\|W\xi\|>e\) simultaneously. Use \(\lambda=s/N>\lambda_0=\omega/e\), so \(s>s_0\). For any such vector and either sign, a near candidate must have
\[
 \max(\lambda_0,y_i/C)\le\lambda\le(y_i+\lambda_0)/(1-y_i).
\]
These intervals are common to all the vectors being tested. Their lengths in \(\log(1+1/\lambda)\) are at most \(J\), by §3.4 with \(N=1\). Far indices occur only up to \(J\). Since \(\log(1+1/\lambda_0)>l_a J\), select \(l_a\) points above \(J\) and below this last bound with pairwise spacing greater than \(J\). The near candidate sets are disjoint. At one point there are at most \(a\) candidates, because \(l_a(a+1)>h-1\).

Leave at most one candidate unblocked. For each of the others impose the linear equation \(V(\xi)\cdot(Z_i-Y)=0\). A blocked candidate cannot cover either sign on this kernel, since \(u\cdot(Z_i-Y)\ge d(1-y_i)>0\) and \(s>a_{-\sigma}\). One near source cannot cover both signs. If there were no candidates the same contradiction would hold with no equations. Hence the kernel has the desired codimension and maximum at most \(e\). Take a decreasing sequence of \(e\)'s to the threshold and a subsequence with the same finite set of equations. This proves (J9).

For \(a=2\) the kernel has codimension at most one. In codimension one write it as \(\ker f\) with \(\|f\|_1=1\). Take \(\xi_0\) in the cube with \(f(\xi_0)=1\). The vector \(\xi-f(\xi)\xi_0\) is in the kernel with infinity norm at most two. Use the line through \(W\xi_0\), taking an arbitrary line if that image vanishes. The codimension-zero case follows directly. Thus
\[
 \Delta\le2\omega(A^{l_2}-1).
\]
For \(h\ne4\), put \(g=m-\lfloor(h-1)/3\rfloor\). Then \(g\ge1,\ 5g\ge L\) and \(\Delta\le2\omega A^{L-g}\). For \(m=1,2,3\) check the two possible counts with \(h=4\) excluded. For \(m\ge4\) use \(g\ge(m-1)/3\).

### 4.2. The triangle when \(h=4\)

Here \(m=1\). Put \(e_0=\omega(A-1)\) and \(\nu=\omega A^2\). For each \(L_0>2\), either the image is close to a line or a planar triangle restricts the column lengths. Quantitatively,
\[
 \boxed{\begin{gathered}
 \Delta\le2L_0\omega A\quad\text{or}\\
 1-2z-3\sqrt b\,e_0
 \le \frac{\nu}{1-2/L_0}\left(\frac{11}{12}+\frac3{L_0}\right).
 \end{gathered}}                                                         \tag{J10}
\]

**Proof.** Suppose the first alternative fails. In the cube image choose two vectors maximizing their parallelogram area, and let \(\mathcal L\) be their plane. The area is at least \(w\Delta\), by starting with a vector of length \(w\). The convex hull of the selected pair and their negatives contains the disk in \(\mathcal L\) of radius \(\Delta/2\). Indeed every side of this quadrilateral is at distance at least the area divided by \(2w\) from zero. In particular the image contains a disk of radius \(L_0\omega A\).

By (J9) with \(a=3\), the maximum on a kernel of codimension at most two is at most \(e_0\). Take preimages of the chosen pair and any third image vector. Some linear combination of the three preimages lies in the kernel with the largest absolute coefficient equal to one. Its infinity norm is at most three, so its image has length at most \(3e_0\). Replace the column with a coefficient of modulus one by this combination in the three-dimensional volume. The volume is unchanged and the area of the other pair is at most the maximizing area. It follows that
\[
 \sup_{\|\xi\|_\infty\le1}\|\pi_{\mathcal L^\perp}W\xi\|\le3e_0,
 \qquad
 \sum_j\|\pi_{\mathcal L}We_j\|\ge1-2z-3\sqrt b\,e_0 .
\]
The second bound uses independent signs.

On the circle of radius \(L_0\omega A\) take \(s\downarrow s_0\). By (J8), the limiting covering sources have \(y_i\le C/(L_0A)<1/L_0\). If at most two near sources met the weak bound \(y_i\le1/L_0\), choose a direction on this circle perpendicular to \(Z_i-Y\) for one of them. This blocks it for both signs at every \(s>s_0\). The other cannot cover both signs, and all indices above the distance bound are excluded for \(s\) sufficiently close to \(s_0\). Thus exactly three near sources exist, all with \(y_i\le1/L_0\).

In the plane put
\[
 p_i=(A/d)\pi_{\mathcal L}(X-Z_i),\qquad d_0=1-2/L_0 .
\]
On the same circle use the higher scale \(s=N/A=L_0s_0\). By (J8) all covering sources are near. For any planar unit \(w_0\), choose the point in direction \(w_0\) and the positive sign. The coverage inequality at \(Z_i\) gives
\[
 w_0\cdot p_i\ge1-\kappa_+/s-(1-a_-/s)y_i\ge d_0 .
\]
Thus the triangle of the \(p_i\) contains the disk of radius \(d_0\) about zero.

Let \(v_0=\pi_{\mathcal L}W\xi\) be any planar projection of an image point. When \(\|v_0\|>e_0\), take \(s\downarrow s_0\) again. Far sources are excluded and the two signs have distinct near covering sources, by a fixed-pair subsequence from strict scales. They satisfy
\[
        \|v_0\|\|p_i\|\le\nu,\qquad
        \sigma v_0\cdot p_i\ge-3\nu/L_0 .
\]
For the first inequality use \(Ny_i\le Cs_0\) and \(\|p_i\|\le A y_i\). For the second, before projecting, (J8) and coverage give \(\sigma V\cdot(X-Z_i)/d\ge s_0-\kappa_\sigma-(s_0-a_{-\sigma})y_i\ge-s_0y_i\). Projection adds an error of at most \(3e_0 A y_i\) after multiplication by \(A/M\) of the unprojected scalar. The total loss is at most \(A(\omega+3e_0)/L_0\le3\nu/L_0\).

Relabel so that \(a_1\ge a_2\ge a_3\), where \(a_i=d_0/\|p_i\|\). On the edge joining vertices \(i,j\), their angles with the outward unit normal are at most \(\arccos a_i,\arccos a_j\). The three angular gaps about zero sum to \(2\pi\), hence
\[
 \sum_i\arcsin a_i\le\pi/2,\qquad a_3\le1-2a_2^2.
\]
Every projected radius is at most \(\nu a_2/d_0\) since two distinct covering sources are required. For \(\|v_0\|\le e_0\) the same bound follows from \(\|p_i\|\le A/L_0\).

Take the negative of the outward unit normal to the edge through \(p_1,p_2\). In that direction both scalar products are at most \(-d_0\). The radius there is at most \((\nu/d_0)(a_3+3/L_0)\). Indeed above the error threshold only the third vertex can supply the positive sign, and radii at most \(e_0\) already obey the bound. At that radial endpoint take a supporting line of the projected image. Its unit normal gives support at most the short radius. In the perpendicular direction use the global radius bound. The sum of these supports dominates the sum of the projected column lengths. Also the mean support over all planar unit directions equals \(2/\pi\) times that sum. Therefore
\[
 \sum_j\|\pi_{\mathcal L}We_j\|
 \le\frac{\nu}{d_0}\min\left\{\frac\pi2 a_2,\ a_2+a_3+3/L_0\right\}.
\]
For \(a_2\le7/12\) use \(\pi<22/7\). Otherwise use \(a_2+a_3\le a_2+1-2a_2^2\le65/72\). This proves (J10).

## 5. The uniform finite-scale gap

### 5.1. The diameter endpoint

Let \(d_*=\operatorname{dist}(X,P)>0,\ Q_*=\Pi_P X,\ u_*=(X-Q_*)/d_*\), and \(L_*=\sqrt{R^2-d_*^2}\). Projection gives \(\|Z-Q_*\|\le L_*\) for \(Z\in P\) upon expanding \(\|X-Z\|^2\). In particular \(\|Q_*\|\le L_*\). Choose a unit \(v\perp X\), possible in actual dimension at least two, and for \(\lambda>0\) select a minimizing source in (U*) at \(v+\lambda u_*\). Using
\[
 h_P(v+\lambda u_*)\le v\cdot Q_*+L_*+\lambda u_*\cdot Q_*,
\]
we obtain
\[
 (1+\lambda)\beta_i(X)\ge\lambda d_*-2L_*,\qquad
 h_i(v)+h_P(-v)\le2L_*+\lambda(R-d_*).
\]
For the second bound subtract the axial term on \(D_i\), using \(u_*\cdot(Q_*-Z)\le R-d_*\) for \(Z\in F\). Applying (S*) gives
\[
 \boxed{\lambda d_*\le2L_*+(1+\lambda)K[2L_*+\lambda(R-d_*)].}            \tag{J11}
\]
With \(\lambda=1\) we get \(d_*\le(2+6K)L_*\), using \(R-d_*\le L_*\). In particular \(d\le d_*<R\), and
\[
 D=B^L\ge(KR/d_*)^2\ge K^2+K^2/(2+6K)^2\ge65/64.
\]

As a separate endpoint assertion, along sequences with \(K\to\infty\) in actual dimension at least two,
\[
             \liminf K^2(1-d_*/R)\ge1/8 .
\]
Indeed, on any subsequence where \(K^2(1-d_*/R)\to b_*<\infty\), divide (J11) by \(\lambda R\) with \(\lambda=\sqrt K\). The limit gives \(1\le2\sqrt{2b_*}\). The case \(d_*=0\) cannot occur along such a subsequence for large \(K\).

For sharpness take the planar segment \(P=\{0\}\times[-s,s]\), the point \(X=(D_*,0)\) and \(F=\operatorname{conv}(P\cup\{X\})\), where \(s=D_*/(2K)\), \(D_*=R/\sqrt{1+1/(4K^2)}\). The diameter is \(R\). Use \(P\) itself as a source and fill additional places by distinct convex mixtures of \(P,F\). For \(Z=(x,y)\in F\) and a perpendicular unit \(v\),
\[
 \operatorname{dist}(Z,P)=|x|=\|Z\||v_y|\le D_*|v_y|=K W_P(v).
\]
This includes zero and gives (S*) by containment. Here \(K^2(1-D_*/R)\to1/8\).

To impose \(d>r_I\) as well, keep \(P\) external and retain the two convex hulls of \(P\) with \((\epsilon,s/2)\) and \((\epsilon,-s/2)\), respectively, for \(0<\epsilon<D_*/2\). Their vertical sections at \(x\in[0,\epsilon]\) have centers \(\pm sx/(2\epsilon)\) and half-length \(s(1-x/\epsilon)\). The intersection reaches \(x=2\epsilon/3\) at height zero. Each individual set has strictly smaller distance to \(X\), since a short displacement there along its sloping boundary toward larger \(x\) decreases squared distance to first order. Additional mixtures can be chosen to contain both hulls by taking their \(F\)-weights close enough to one. All sets still contain \(P\). Taking \(\epsilon=o(R/K^2)\) preserves the same endpoint limit also for \(d\).

### 5.2. Proof of Theorem 2

Use a shortened minimum-sum certificate, padded to \(k\) positions. For signs with exactly \(\lfloor k/2\rfloor\) plus signs chosen uniformly, the correlation of distinct positions is \(-\gamma_k\), where \(\gamma_k=1/(k-1)\) for even \(k\) and \(1/k\) for odd \(k\). This follows by counting pairs of unlike signs. Consequently
\[
 \frac{4M^2}{C_k^2}-\gamma_k
 \le(1+\gamma_k)\sum_j\mu_j^2-\gamma_k
 =\mathbb E\|S\|^2
 \le(2c-1)^2+4c^2(A^L-1)^2 .
\]
The last bound uses \(\|T_\xi\|\le N\) and (J7). Since \((2c-1)^2+\gamma_k<4c^2\), cancellation gives
\[
 \frac1{C_k^2z^2}<1+(A^L-1)^2,\qquad
 \left(\frac{\rho}{C_k}\right)^2
 <\frac{1+(D-1)^2}{D^2}=1-\frac{2(D-1)}{D^2}.
\]
For \(65/64\le D\le2^{16}\), the minimum of \((D-1)/D^2\) is at an endpoint and is at least \(2^{-17}\). Taking square roots proves (J3) there.

Now suppose \(D\ge2^{16}\) and \(\rho\ge0.99C_k\). From the formula for \(C_k\) and \(k\ge3\) we have \(\rho\ge2.97,\ \sqrt k/\rho<0.59\). Also \(w\le2/\rho\), since \(A\le B\), \(\omega=2z\) and \(zD=1/\rho\).

For \(h\ne4\), (J9) and \(5g\ge L\) give \(\Delta\le(4/\rho)D^{-1/5}\). The column estimate of §4 implies
\[
 1\le w+4z+\sqrt k\,\Delta
 \le\frac2{2.97}+\frac4{2.97\cdot2^{16}}+\frac{4(0.59)}9<1.
\]
For \(h=4\), \(B=\sqrt D\ge256\). Use \(L_0=16\) in (J10). We have \(\nu\le2/\rho,\ \sqrt k\,e_0\le2(0.59)/256\), so the second alternative would have left side above \(0.98\) and right side below \(0.86\). The first gives
\[
 \Delta\le32\omega A\le64/(256\rho).
\]
Then \(w+4z+\sqrt k\,\Delta<1\) again. Thus in this range \(\rho<0.99C_k\), completing (J3). \(\square\)

## 6. Concentration of normalized normals

### 6.1. The short external sources

From here through §9 fix \(q,\ell,n,K,R\) and consider a sequence with \(0<r_I<d,\ d\to0,\ \rho\to2\). In particular \(A,B\to\infty,\ A/B\to1,\ z\sim t^L/2\). We first work with a bounded coefficient array of size \(b\), taking \(b=k\) for a shortened certificate. Constants may depend on the fixed parameters. We indicate the array-size dependence where it matters for repetitions. Use either valid common \(s_0\) in §3, and choose maximizing signs \(\xi_j=\pm1\) for \(w\). Such a choice exists by convexity on the cube. Then \(N=Mw\). Eventually \(w>0\), and we put \(v=V/N\perp X\).

Here are quantitative preliminary bounds. If \(\rho\ge1.9\) and \(A\ge2^{15}\sqrt b\), then \(w\ge0.9\). Indeed \(\omega A^L\le2/(1.9\sqrt{1-z^2})<1.054\). For \(h\ne4\), \(\Delta\le2\omega A^{L-1}\). For \(h=4\) use \(L_0=512\) in (J10). Its second alternative has left side above \(0.999\) and right side below \(0.98\). Hence \(\Delta\le1024\omega A\). In either case \(1\le w+2z+\sqrt b\,\Delta\) suffices. In particular \(\Delta=O(A^{-1})\) initially, and \(w\to1\) by the same bound and \(w\le1+2z\).

For \(1\le l\le m\) set
\[
 x_0=\log(1+w/\omega),\qquad
 q_l^*=\frac{(A-1)A^{l-1}}{1+w/\omega-A^{l-1}}.
\]
When the denominator is positive and \(q_l^*<1\), each sign needs at least \(l\) distinct near covering sources with \(y_i\le q_l^*\). In fact \(q_l^*<1\) means \(x_0>lJ\). Take a terminal interval ending at \(x_0\) of length just greater than \((l-1)J\), still above \(J\). At least \(l\) near covering sources are needed by §3.4. At any point of it \(y_i\le C/(e^x-1)\) for a covering source by (J8). Decrease the excess length to zero, using finiteness to keep the indices on a subsequence. This gives the stated distance bound. The two signs require disjoint near sets.

Under the quantitative bounds above, \(w/\omega\ge0.85A^L\), so \(q_m^*\le5t/4\) and, if \(m\ge2\), \(q_{m-1}^*\le5t^2/4\). For example the general estimate is \(q_l^*\le A^{-(L-l)}/(0.85-A^{-2})\). There are therefore \(2m\) designated short indices, including \(2m-2\) at distance ratio at most \(5t^2/4\). Choose them nested, separately on each side. At most one further near index exists. When \(m=1\) the shorter list is empty.

### 6.2. A circle of higher-scale tests

We claim
\[
                 \boxed{\Delta\le32\omega A=O(A^{-m}).}                   \tag{J12}
\]
Otherwise the maximum-area argument in §4.2 gives a planar disk of radius \(16\omega A\) in the cube image. Test every unit direction \(w_0\) of that circle with the positive sign and \(s=N/A=16s_0\) for its own coefficient vector. Far covering sources are excluded and a covering index must satisfy
\[
 \frac A d w_0\cdot(X-Z_i)\ge1-\frac1{16}-y_i .
\]
For \(A\ge128\) a covering source with \(y_i\le5t^2/4\) cannot meet this inequality. Each of the two remaining designated short indices, with \(y_i\le5t/4\), covers an arc of length strictly less than \(\pi/2\) in angular measure. Indeed, even allowing the full displacement norm in place of its planar projection, the cosine must be at least
\[
 \frac{1-1/16-5/[4(A-1)]}{5A/[4(A-1)]}>1/\sqrt2.
\]
A possible extra near index has to satisfy \(w_0\cdot(Y-Z_i)>0\) by coverage, \(s>a_{-}\) and \(u\cdot(Z_i-Y)>0\). Its directions lie in an open semicircle, or the set is empty. These arcs cannot cover the full circle. This proves (J12).

### 6.3. Weighted angles, signs and different certificates

A line realizing \(\Delta\) makes an angle of sine at most \(\Delta/w\) with the maximizing line \(\mathbb Rv\). The norm of the difference of the two orthogonal projections equals that sine. Thus the maximum residual of the cube image about \(\mathbb Rv\) is at most \(2\Delta\). Independent signs, Cauchy–Schwarz and §4 give
\[
 \boxed{
 \sum_j\alpha_j\sin\angle(n_j,\mathbb Rv)
 \le2z+2\sqrt b\,\Delta=O_b(t^m),\qquad
 |u\cdot v|\le4z/w .
 }                                                                        \tag{J13}
\]
The last estimate uses \(V\cdot u=L_\xi-b_X\) and \(N=Mw\). A maximizing sign agrees with the sign of \(v\cdot q_j\) whenever the latter is nonzero, by maximizing the scalar product with \(v\). On a zero coordinate either choice can be used. The weighted sum of \(|\xi_j-v\cdot n_j|\) is \(O_b(t^m)\). Indeed \(1-|v\cdot n_j|\le\sin\angle(n_j,\mathbb Rv)\), and a sign discrepancy costs at most another \(2|\lambda_j|\) in that summand. Since \(\sum_j\alpha_jn_j=u/M\), this proves
\[
             \boxed{\sum_{\xi_j=\pm1}\alpha_j
                         =\tfrac12+O_b(t^m)\quad\text{for each sign}.}      \tag{J14}
\]
The estimate on individual angles requires a lower bound on the corresponding normalized mass.

To compare two exact certificates at the same \(Y\), mix their normalized probability distributions with equal weights. Their mean becomes \((M_1^{-1}+M_2^{-1})u/2\). Rescaling by the reciprocal of this positive coefficient gives another exact certificate. Apply (J13) to the mixture. For a fixed reference certificate, the average over its terms of the sum of the two line distances bounds the distance between its axis and the mixture's axis, by the triangle inequality for differences of rank-one orthogonal projections. The other distribution then has the same order of concentration about the reference axis.

For an arbitrary finite number of repetitions, fix a reference axis from a shortened certificate. Preserve the mean of \(n_j\) and the mean of \(\sin\angle(n_j,\mathbb Rv_{\rm ref})\) by a convex reduction to at most \(n_0+2\) of the given terms. This is the finite-dimensional convex-hull reduction in \(E\times\mathbb R\), obtained by successively removing affine dependences. The same \(M\) rescales the new distribution. The bounded-size comparison now controls the original first moment about the reference axis. Its own maximizing axis also works. Indeed the cube residual about the reference axis is at most this first moment plus \(2z\), and \(w\ge1-O_n(t^m)\) by aligning projections on the reference axis. The maximizing line therefore differs by \(O_n(t^m)\). This gives (J13)–(J14) with constants controlled by the dimension bound, uniformly in the number of finite repetitions. A second reduction for squared angles is given in §9.5.

## 7. Actual covering intervals and their geometry

### 7.1. The slack and the enlarged ranges for the two signs

Write
\[
 E_0=(2-\rho)_++t,\qquad
 \Omega=LJ-\log(1+N/s_0),\qquad J=\log A .
\]
By §3.4, \(\Omega\ge0\). We have
\[
 \boxed{
 e^{-\Omega}=A^{-L}+\frac{w}{\omega A^L},\qquad
 \Omega=O_{q,\ell,n,K,R}(E_0).
 }                                                                        \tag{J15}
\]
Indeed \(w=1+O_n(t^m)\), \(A/B=(1+t)/(1+Kt)\), and \(\omega/(2z)\) is either one or \(1+O(z^2)\). These identities give \(e^{-\Omega}\ge1-O(E_0)\).

We now enlarge the range separately for each sign. For **every** certificate define
\[
 s_\sigma=\max\left\{1+\max(1,|b_X|),\
         \kappa_\sigma+\frac{z\|T_\xi\|}{\sqrt{1-z^2}}\right\}.
\]
For \(s>s_\sigma\) the coefficients in §3.2 are positive and the strict projector test holds. Equations (J8) hold on these ranges, and the sets of near sources covering opposite signs are disjoint. Each threshold is at most the general common start \(2c/\sqrt{1-z^2}\). Let \(r_\sigma^{\rm ext}\) count the distinct near external indices covering that sign somewhere at a strict scale \(s>s_\sigma\), including all ties at such scales.

Each sign needs at least \(m\) near sources already on the general common range. Indeed \(\log(1+N/s_0)>mJ\) eventually by (J15) for the general start. There is at least one far external source, so
\[
 r_+^{\rm ext}+r_-^{\rm ext}\le h-1,\qquad r_\sigma^{\rm ext}\ge m .
\]
For odd \(h\) both counts equal \(m\) and there is exactly one far source. For even \(h\) at least one count equals \(m\) and the other equals \(m\) or \(m+1\). The count concerns actual coverage. It does not count a near external index merely because its distance is small.

The following interval statements work on a sign with exactly \(m\) near covering sources from the **specified** start \(s_b\). It may be the common start, the enlarged sign-specific start, or a justified improved start for a minimizing certificate, always with a fresh count. Write
\[
 x_b=\log(1+N/s_b),\qquad \Omega_b=LJ-x_b .
\]
For the stated starts \(0\le\Omega_b\le\Omega_{\rm gen}=O(E_0)\), using (J15) with the general common start. We use \(\Omega_b<J\), as holds eventually.

### 7.2. Intervals, supports and faces

Use \(x=\log(1+N/s)\) and order the closures \(I_j\) of the \(m\) actual near intervals from the far end, in increasing \(x\). Then
\[
 \boxed{
 [jJ,(j+1)J-\Omega_b]\subseteq I_j
      \subseteq[jJ-\Omega_b,(j+1)J],\quad 1\le j\le m .
 }                                                                        \tag{J16}
\]
In fact use the interval \([0,J]\) for all far coverage together. The resulting \(m+1\) intervals, each of length at most \(J\), must cover \([0,(m+1)J-\Omega_b]\). No interval can be redundant since \(\Omega_b<J\). Hence the left and right endpoints occur in the same order. The first \(j\) intervals cover a length at most \(jJ\), and the remaining \(m+1-j\) cover a length at most \((m+1-j)J\). Applying these bounds at both ends of \(I_j\) gives (J16).

On \(jJ<x<(j+1)J-\Omega_b\) exactly one index \(i_j\) covers. All other supports are strictly larger than \(G_\sigma(s)\cdot Y\), while \(h_{i_j}(G_\sigma(s))=h_P(G_\sigma(s))\) by (U*). The strict gap and finiteness imply that this equality holds on a neighborhood of the direction. The exposed faces of \(D_{i_j}\) and \(P\) there coincide at that direction. Indeed, if a maximizing point of \(D_{i_j}\) lay outside \(P\), a small perturbation toward a functional strictly separating that point from \(P\) would contradict equality of the two supports in the neighborhood.

### 7.3. Distances, supporting costs and projection directions

Set
\[
 \tau_j=\frac{A^j-1}{A^L e^{-\Omega_b}-1}
           \le e^{\Omega_b} A^{-(L-j)} .
\]
Here \(\tau_j\) is an endpoint ratio. The parameter \(\tau\) used later in examples is independent. For the covering source \(i_j\) one has
\[
 \boxed{
 1-\tau_j\le A^j y_{i_j}\le
 A^j\frac{K[h_{i_j}(\sigma v)+h_P(-\sigma v)]}{d}
 \le e^{\Omega_b}.
 }                                                                        \tag{J17}
\]
At \(x=jJ\) we have \(s=N/(A^j-1)\), \(s_b/s=\tau_j\). The first inequality of (J8) gives \(y_{i_j}\ge(1-\tau_j)A^{-j}\). At \(x=(j+1)J-\Omega_b\) use the support estimate in §3.3. The upper bound follows from \(A^j C/(A^{j+1}e^{-\Omega_b}-1)\le e^{\Omega_b}\), since \(A^j\ge e^{\Omega_b}\). The middle comparison is (S*). Endpoints at the start are interpreted by continuity of actual coverage from strict scales.

In particular \(\beta_{i_j}(X)\sim d A^{-j}\). Define \(e_j=(X-Z_{i_j})/\beta_{i_j}(X)\), well-defined by the lower bound. At \(s=N/(A^j-1)\), coverage gives
\[
 \sigma v\cdot e_j\ge
 \frac{s-\kappa_\sigma-(s-a_{-\sigma})y_{i_j}}{Ny_{i_j}} .
\]
Substituting (J17) yields
\[
 \boxed{\begin{aligned}
 1-\sigma v\cdot e_j&
 \le\frac{1-e^{-\Omega_b}+A^{-(L-j)}}{1-A^{-j}},\\
 \|e_j-\sigma v\|&=O\!\left(\sqrt{\Omega_b+A^{-(L-j)}}\right).
 \end{aligned}}                                                         \tag{J18}
\]
The indexing runs from the longer distances to the shorter ones.

If there is exactly one far source, it must cover for arbitrarily large \(s\), since all near intervals are bounded above in \(s\). It also covers up to the first near interval at the far end, by closedness. That interval begins at \(x\ge J-\Omega_b\) by (J16). Thus
\[
 1\le y_*\le\frac{A-1}{Ae^{-\Omega_b}-1},\qquad h_*(u)\le u\cdot Y .
\]
The second assertion follows by dividing the covering inequality by \(s\) along the unbounded range. The projector inequality then gives \(u\cdot(X-Z_*)\ge d\). Hence its normalized displacement tends to \(u\) and \(\operatorname{dist}(X,P)/d\to1\) by (U).

### 7.4. Where the diameter is used

At the low \(s\)-endpoint \(s_j^-=N/(A^{j+1}e^{-\Omega_b}-1)\) of the guaranteed subinterval in (J16), take support points \(W_i\) of \(D_{i_j}\) in direction \(\sigma v\) and \(W_P\) of \(P\) in direction \(-\sigma v\). Put
\[
 \lambda=a_{-\sigma}/s_j^-,\qquad
 g(Z)=\frac{R-u\cdot(X-Z)}{R-d}.
\]
Here \(0\le\lambda\le1\), and \(g\ge0\) on \(F\). In the proof of (J8) keep the two errors in the estimate \(u\cdot(Y-Z)\le R-d\). Set \(\mathcal H_j=h_{i_j}(\sigma V)+h_P(-\sigma V)=N[h_{i_j}(\sigma v)+h_P(-\sigma v)]\). Then
\[
 \frac{Nd(1-\tau_j)}{KA^j}\le\mathcal H_j\le s_j^-(R-d)\,[1-(1-\lambda)g(W_i)-\lambda g(W_P)].
\]
Multiplying (J17) by \(Nd/(KA^j)\) gives the lower bound. It follows that
\[
 (1-\lambda)g(W_i)+\lambda g(W_P)
                   \le1-(1-\tau_j)e^{-\Omega_b}.
\]
At least one of the points is therefore \(X-Ru+O(R\sqrt{\Omega_b+t})\), using \(\|Z-(X-Ru)\|^2\le2R[R-u\cdot(X-Z)]\). No assertion about the two points separately is needed when one weight tends to zero.

### 7.5. The width of the common intersections

With the maximizing \(v\) of §6, we have the following upper estimate and conditional equivalence.
\[
 \boxed{\begin{aligned}
 W_P(v)&\le W_{P_I}(v)\le
 \frac{(a_++a_-)(R-d)}{N}\le\frac{2z(R-d)}w,\\
 r_+^{\rm ext}=r_-^{\rm ext}=m
 &\quad\Longrightarrow\quad
 W_P(v)\sim W_{P_I}(v)\sim2z(R-d).
 \end{aligned}}                                                         \tag{J19}
\]
The first line follows by adding the two complementary support bounds on \(P_I\) in §3.3. In particular it holds without any condition on the number of near covering sources.

For the second line take the actual last near interval \(j=m\) on **each** enlarged range. It reaches \(s_b=s_\sigma\) in closure by (J16). By (J17), \(y_{i_m}\sim A^{-m}\). Since \(N=Mw\sim2cA^L\), we obtain
\[
 h_{i_m}(\sigma V)+h_P(-\sigma V)\ge Ndy_{i_m}/K
                         \ge (2c-o(c))(R-d).
\]
Here \(d/K=(R-d)/C\) and \(A/C\to1\). At this endpoint the first support is at most
\[
 \sigma V\cdot Y+(s_\sigma-a_{-\sigma})(R-d),\qquad
 s_\sigma\le2c/\sqrt{1-z^2}.
\]
Hence \(h_P(-\sigma V)+\sigma V\cdot Y\ge(a_{-\sigma}-o(c))(R-d)\). Adding both signs and using \(2\le a_++a_-\le2c\) proves the equivalence, since the two applications of (J21) below imply \(c\to1\). The proof of (J21) uses the counts, the interval bounds and the first angular moment, independently of (J19).

Odd \(h\) gives both counts automatically. For even \(h\), minimization of \(M\) alone does not give them. Section 14.3 exhibits a minimizing certificate with \(c=1\) for which both width ratios tend to \(1/2\), even with the second asymptotic term attained.

## 8. Multipliers at the true projection

### 8.1. Minimum total norm

At a maximizing sign vector,
\[
 1\pm L_\xi\le2c\sum_{\xi_j=\pm1}\alpha_j,\qquad
 |L_\xi|\le c(1+O_b(t^m))-1 .
\]
This follows by taking the scalar product of \(u\pm S\) with \(u\) and using (J14). For a minimizing certificate use (J7) with \(s'_0(\xi)=1+\max(1,|L_\xi|)\) and count on the new range. At least one sign has at most \(m\) near covering sources. By §3.4,
\[
 N\le s'_0(\xi)(A^L-1),\qquad
 \rho w(B/A)^L\le\max\{2/c,1+O_b(t^m)\}.
\]
The left side tends to two and is at least \(2-O(E_0)\). Since \(c\ge1\), this gives
\[
 \boxed{c=1+O(E_0),\qquad
 \sum_j\alpha_j\left(1-\frac{n_j\cdot u}{z}\right)
                   =1-\frac1c=O(E_0).}                                    \tag{J20}
\]
Each term in parentheses is nonnegative. Any coordinate with normalized mass bounded below by a fixed positive number therefore satisfies \(n_j\cdot u/z=1-O(E_0)\). These estimates use constants depending on the fixed parameters. The dimension-dependent form of §6.3 allows arbitrary finite repetitions.

### 8.2. An arbitrary certificate

Use the general \(s_0=2c/\sqrt{1-z^2}\) and \(\Omega=\Omega_{\rm gen}\). Fix a sign with \(r_\sigma^{\rm ext}=m\). An exact endpoint ratio follows from §3.4,
\[
 s_\sigma\ge\frac N{A^L-1}=\theta_0s_0,\qquad
 \theta_0=\frac{A^Le^{-\Omega}-1}{A^L-1}
          =e^{-\Omega}-\frac{1-e^{-\Omega}}{A^L-1}=1-O(\Omega).
\]
The subtracted term matters for the direction of the inequality at finite scales.

If the first branch of the maximum defining \(s_\sigma\) applies, then
\[
 1+\max(1,|b_X|)\le\max\{2,c(1+O_b(t^m))\}
\]
by §8.1 and the bound on \(b_X\). Comparison with \(\theta_0s_0\) gives \(c=1+O(E_0)\). The whole sum in (J20) is then \(O(E_0)\). In the other branch, \(\|T_\xi\|\le M\) gives
\[
 \kappa_\sigma\ge(2\theta_0-1)c/\sqrt{1-z^2}>0
\]
eventually. Thus \(\kappa_\sigma=1-\sigma L_\xi\), so the sum over \(\xi_j=-\sigma\) in (J20) equals the mass of this group minus \(\kappa_\sigma/(2c)\). Apply (J14) and (J15). In both branches the conclusion is
\[
 \boxed{r_\sigma^{\rm ext}=m\quad\Longrightarrow\quad
 \sum_{\xi_j=-\sigma}\alpha_j\left(1-\frac{n_j\cdot u}{z}\right)
                                    =O(E_0).}                             \tag{J21}
\]
The mass controlled is the one with the **opposite** sign. When both counts equal \(m\), addition yields (J20) for this arbitrary certificate. This applies in particular for odd \(h\). It also completes the proof of (J19). For even \(h\) one side may use an extra source, as the examples of Section 14 demonstrate.

## 9. The second angular moment

### 9.1. Hypotheses and two tilted directions

Continue along a fixed-parameter sequence with \(d\to0,\ \rho\to2\). Put
\[
 E_1=\max\{t,\omega A^L/w-1\}=O(E_0).
\]
The estimate follows from (J15) and \(A^{-L}=O(t^L)\). We work sufficiently far along the sequence that
\[
 t\le1/100,\qquad z\le t^2,\qquad w\ge0.9,\qquad E_1\le1.
\]
In particular the lower bound on \(w\) is a hypothesis in the numerical estimates below. We also use \(z=O(t^L)\) when summing over terms. These conditions follow from §6 and \(z=(\rho B^L)^{-1}\).

The terminal counts of §6.1 give \(2m\) designated short sources with \(y_i\le(1+E_1)t\), including \(2m-2\) with \(y_i\le2t^2\). In fact for \(1\le l\le m\),
\[
 q_l^*\le (1+E_1)A^{-(L-l)}
 \frac{1-1/A}{1-2/A^2}\le(1+E_1)t^{L-l}.
\]
Call the two designated indices outside the shorter list the two remaining short indices. There is at most one extra near index, possible only for even \(h\).

Choose one actual term \((\mu,n)\) with \(\mu>0\), excluding all padded coordinates. In this section \(\lambda=n\cdot X/(u\cdot X)\). Decompose
\[
 n-\lambda u=P_0v+r_0 f,\qquad r_0\ge0,\qquad f\perp X,v,\quad\|f\|=1
\]
when \(r_0>0\). If \(r_0=0\) the transverse term is zero and no \(f\) is needed. Suppose \(r_0>0\). Set
\[
 a_*=\frac{r_0}{128}\min(1,\mu t/c),\qquad 0<a\le a_*,\qquad g=a/r_0.
\]
The bounds in §§3–4 give \(|\lambda|,|n\cdot u|\le2c/\mu\). Consequently
\[
 \begin{gathered}
 g\le1/128,\qquad g/\mu\le t/128,\qquad
 g|\lambda|,\ g|n\cdot u|\le t/64,\qquad g(n\cdot u)\le gz,\\
 a,\ g|P_0|\le g+g|\lambda|<1/100,\qquad
 |af\cdot u|\le (a/a_*)t/20 .
 \end{gathered}
\]
For the last estimate expand \(af=g(n-\lambda u-P_0v)\) at \(a=a_*\), use \(|v\cdot u|\le40z/9\) by (J13), then scale linearly. In the representation \(v=\sum_j(\xi_j-b_X)w_j/N\), all coefficients have modulus at most \(2c/N\le20z/9\).

We use pairs \(G=D_0+b_Gu,\ H_c=-D_0+b_Hu\) with \(D_0\perp X\), where \(b_G,b_H\ge0\) and both vectors are nonnegative combinations of the \(w_j\). If \(G\cdot u>z\|G\|\), some external source covers \(G\), meaning \(h_i(G)\le G\cdot Y\), and no retained source covers. The argument of (J8) gives
\[
 \|D_0\|y_i\le \frac{b_G+b_H}{t},\qquad
 D_0\cdot(X-Z_i)/d\ge G\cdot u-b_Gy_i,\qquad
 K[h_i(D_0)+h_P(-D_0)]\le K(b_G+b_H)(R-d).
\]

For \(\sigma=\pm1\) and \(t/3\le b'\le2t\), take
\[
 \begin{aligned}
 G^-&=\sigma v-af+(b'+af\cdot u)u\\
    &=(\sigma+gP_0)v-gn+
       [b'+g(n\cdot u-P_0v\cdot u)]u,\\
 H^-&=-\sigma v+af+(4z+g\lambda_+)u .
 \end{aligned}
\]
Every coefficient of \(G^-\) in this expansion in the \(w_j\) is bounded below by
\[
 t/3-t/64-(1/100)(40z/9)-(101/100)(20z/9)-t/128>0 .
\]
In \(H^-\) the selected term has an addition \(gn\), the \(v\) coefficient is \(-\sigma-gP_0\), and the axial coefficient is \(4z+g(\lambda_+-\lambda)\), which suffices. Also \(n\cdot u-\lambda+\lambda_+\le z\). For \(\lambda<0\) use \(n\cdot Y\ge0\) and \(u\cdot Y\ge0\) to get \(n\cdot u\le\lambda\). For \(\lambda\ge0\) use the one-sided bound \(n\cdot u\le z\). Hence \(b_G+b_H\le b'+5z\), since \(g+(g|P_0|)40/9<1\). We have \(G^-\cdot u=b'+\sigma v\cdot u>2z\) and \(\|G^-\|\le2\). This proves
\[
 \boxed{\begin{aligned}
 y_i&\le\frac{b'+5z}{t\sqrt{1+a^2}},\\
 (\sigma v-af)\cdot(X-Z_i)/d
    &\ge b'-5z-(b'+t/20)y_i .
 \end{aligned}}                                                         \tag{J22}
\]

We will also use
\[
 G^+=\sigma v+af+(t/2-af\cdot u)u,\qquad
 H^+=-\sigma v-af+(t/12)u.
\]
The expansions now have \(+gn\) in \(G^+\) and \(-gn\) in \(H^+\). For the former the axial coefficient is \(t/2-g(n\cdot u-P_0v\cdot u)\). For the latter the lower margin \(t/12-t/64-t/128-4z>0\) suffices for every coefficient. Again \(G^+\cdot u>2z,\ \|G^+\|\le2\), and \(t/2+t/20+t/12<2t/3\) gives \(y_i\le2/3\) for any covering index.

### 9.2. Three angles

Assume for some \(0<a_0\le a_*\) that \(E_1\le2^{-22}a_0^2\). Use \(G^-\) at each of
\[
 a\in\{a_0,a_0/2,a_0/4\},\qquad
 b'=t(\sqrt{1+a^2}-a^2/512).
\]
We have \(t\le b'\le2t\) and \(z/t\le t\le E_1\le2^{-18}a^2\). Equation (J22) implies
\[
 y_i\le1-a^2/1024.
\]
Indeed \(1/512-5\cdot2^{-18}>(1001/1000)/1024\) and \(\sqrt{1+a^2}<1001/1000\). No index with \(y_i\le2t^2\) suffices, since \(b'-5z>4t^2\) whereas \((\sqrt{1+a^2}+b'+t/20)y_i<4t^2\) in that case.

If a designated short source covers, let \(\widehat d_i=(X-Z_i)/(dy_i)\). By (J22) and \(y_i\le(1+E_1)t\),
\[
 \frac{\sigma v-af}{\sqrt{1+a^2}}\cdot\widehat d_i
            >1-a^2/256 .
\]
For instance, first write the lower bound as
\((b'-5z)/(y_i\sqrt{1+a^2})-(b'+t/20)/\sqrt{1+a^2}\).
The total loss is at most \(a^2/512+(6+21/20)E_1<a^2/256\). Thus the two unit vectors are at distance less than \(a/10\). The \(f\)-components of the test vectors at two different angles are separated by more than the sum of their tolerances, regardless of the signs. For the larger angle \(a\) the separation is at least \(a(1000/1001-1/2)>3a/20\).

Each of the two remaining short indices can therefore serve at most one of the three angles, even allowing either sign. At some angle neither sign can be supplied by a designated index. For odd \(h\) there is no spare near index, and the contradiction with \(a_0=a_*\) proves
\[
                  \boxed{a_*\le2^{11}\sqrt{E_1}\quad(h\text{ odd}).}       \tag{J23}
\]

### 9.3. The extra source for even \(h\)

Assume \(E_1\le2^{-70}a_*^6\). Apply §9.2 to two triples, the first with \(a_0=a_*\), the second with \(a_0=a_1=2^{-24}a_*^3\). Indeed \(2^{-22}a_1^2=2^{-70}a_*^6\). There must be one extra index, denoted by \(\#\), covering both signs at one angle of each triple. Both tilted tests have the same \(f\)-component, so adding their inequalities leaves a transverse term. This is why the separation argument of §3.3 cannot yet exclude a common source.

The larger triple forces \(1-y_\#\ge2^{-14}a_*^2\). At the angle \(a\in[a_1/4,a_1]\) of the smaller triple write
\[
 P_*=v\cdot Z_\#,\qquad Q_*=f\cdot Z_\#.
\]
Using \(v,f\perp X\), test both signs in (J22), keeping \(|af\cdot u|\le(a/a_*)t/20\) instead of \(t/20\). The two bounds give
\[
 a Q_*\ge |P_*|+2^{-15}dt\,a_*^2.
\]
To see the margin, \(b'(1-y_\#)-5z-(a/a_*)t/20\) is at least \(t a_*^2(2^{-14}-5\cdot2^{-70}-2^{-24}/20)\). Hence
\[
 Q_*\ge512dt/a_*,\qquad |P_*|\le2^{-24}a_*^3Q_* .
\]

Next take the untilted tests \(\sigma v+10t^2u\) and complements \(-\sigma v+3zu\). The coefficient bounds of §9.1 ensure positivity, and \(10t^2-40z/9>2z\) excludes retained sources. The support estimate gives \(y_i\le13t\), excluding the extra source because \(d y_\#\ge Q_*\). The shorter list is excluded by \(10t^2-40z/9>2t^2(1+10t^2)\). As the transverse directions are now opposite, adding the two covering inequalities prevents a near source from serving both signs. Consequently both remaining short indices occur, one for each sign. For each of them (S*) and the same support bound give
\[
              \beta_i(Z)\le13dt\qquad(Z\in F\cap v^\perp).
\]
The support estimate is independent of the evaluation point on this section.

Use \(G^+\) with \(a=a_*\) for both signs. The extra index cannot cover. Indeed \(u\cdot(Z_\#-Y)\ge d(1-y_\#)>0\), and
\[
 G^+\cdot(Z_\#-Y)\ge
 a_*Q_*-|P_*|-d(40z/9+t/20)>0 .
\]
For a covering source we have \(G^+\cdot(X-Z_i)\ge d(t/2-40z/9)\), excluding the shorter list by \(\|G^+\|\le2\). Thus only the two remaining short indices can cover. They are distinct, since
\[
 \sigma v\cdot(X-Z_i)/d
 \ge t/2-40z/9-(11t/20+1/100)\,2t\ge t/3 .
\]

Choose one such \(Z_i\) with \(v\)-coordinate opposite in sign to \(P_*\). The segment from \(Z_\#\) to it contains \(Z\in F\cap v^\perp\), using \(Z_\#\) if \(P_*=0\). At each endpoint \(Z_e\), \(u\cdot(Z_e-Y)\ge d(1-y_e)>0\). Since \(|f\cdot Z_i|\le2dt\), interpolation gives
\[
 f\cdot Z\ge\frac{Q_*}{1+3|P_*|/(dt)}-2dt
 \ge\frac{dt}{a_*/512+3\cdot2^{-24}a_*^3}-2dt>400dt/a_* .
\]
Use either \(G^+\) at \(a_*\) and its supplying index. As \(u\cdot(Z-Y)\ge0\) and \(X-Y=du\), the left side of the next display is at least \(a_* f\cdot Z-d(40z/9+t/20)\). But coverage and the section estimate give
\[
 399dt<G^+\cdot(Z-Y)\le\|G^+\|\beta_i(Z)\le26dt .
\]
This contradiction proves
\[
                  \boxed{a_*\le2^{12}E_1^{1/6}\quad(h\text{ even}).}       \tag{J24}
\]
The argument includes \(h=4\), where the shorter list is empty and the one extra index is the only possible covering source outside the two designated near sources and the far source.

### 9.4. Summation of the losses

Let \(\gamma\) be as in Theorem 1. For an array with at most \(b\) terms the two conclusions are
\[
 \boxed{\begin{aligned}
 \sum_j\alpha_j\sin^2\angle(n_j,\mathbb Rv)&=O_b(t^m E_1^\gamma+z),\\
 w&=1+O_b(t^m E_1^\gamma+z).
 \end{aligned}}                                                          \tag{J25}
\]
Write \(s_j=\sin\angle(n_j,\mathbb Rv)\) in this paragraph. We have \(s_j\le r_{0,j}+|\lambda_j|\), including \(r_{0,j}=0\). For \(\alpha_j\le z/t\), use \(s_j^2\le s_j\) and
\[
 \alpha_j r_{0,j}=128(z/t)a_{*,j}.
\]
There are at most \(b\) terms and \(z/t=O(t^m)\) because \(z=O(t^L)\). For \(\alpha_j>z/t\), use \(r_{0,j}=128a_{*,j}\) and \(s_j^2\le r_{0,j}s_j+|\lambda_j|\). Apply (J13), (J23)–(J24), and \(\sum_j\alpha_j|\lambda_j|\le2z\). This proves the first estimate. For the second,
\[
 1-\sum_j\alpha_js_j^2-2z\le
 \sum_j\alpha_j|v\cdot q_j|=w\le1+2z,
\]
using \(1-\sqrt{1-s_j^2}\le s_j^2\). For a shortened certificate the size parameter can be \(k\).

### 9.5. Unrestricted finite repetition

For the original maximizing line preserve the barycenter of \((n_j,s_j,s_j^2)\in E\times\mathbb R^2\) by at most \(n_0+3\) terms. The reduced certificate has the same \(M\) and can use the general common start. If the original sum is minimal, so is the reduced one, and the same choice of common start can be made. Both maximizing lines are \(O_n(t^m)\) apart in projection norm by §6.3. In particular the two values of \(w\) differ by \(O_n(t^m)\) since both are \(1+O_n(t^m)\). As \(\omega A^L\) stays bounded and \(E_1\ge t\), the new \(E_1\) is \(O_n(E_1)\) relative to the original one. Apply §9.4 to the reduced certificate at its own axis and use the squared triangle inequality to pass to the original axis. The additional \(O_n(t^{2m})\) is absorbed by \(O_n(t^mE_1^\gamma)\). Preservation of the second moment and the last display of §9.4 prove (J25) for any finite number of repetitions, with dimension-dependent constants. The constants attached to \(b=k\) for a shortened array need not apply to an unshortened one.

## 10. A comparison at the opposite retained projection

### 10.1. A fresh count at two

Fix \(C_0>2LK\). First suppose that \(d\to0\) and \(\rho\ge2-C_0t\). The fixed-parameter upper limit of [PS, (P4)] implies \(\rho\to2\). Thus \(E_0=O(t)\), and for a shortened minimum-sum certificate (J20), §8.1 and (J25) give
\[
 c=1+O(t),\quad |L_\xi|=O(t),\quad
 w=1+O(t^{1+\eta}),\quad Nz=cw=1+O(t).
\]
Indeed \(\min\{m+\gamma,L\}\ge1+\eta\). Now \(|b_X|\le1\), and the improved common start \(s'_0(\xi)\) of (J7) is exactly two. Recount both signs on \(s>2\). Each needs at least \(m\) near covering sources by §7.1, and at least one has exactly \(m\). Fix such a sign \(\sigma\) **for this count**. For all its near covering sources \(y_i\le2t\) by (J17). No bilateral equality of counts or widths is used.

### 10.2. Moving the point of the section

In the group \(\xi_j=-\sigma\), choose a term of largest normalized mass. Its mass is at least \(1/(3k)\) eventually by (J14). Its normal \(n\) satisfies
\[
 n\cdot u\ge z(1-O(t)),\qquad
 \|n+\sigma v\|=O_k(t^m)
\]
by (J20) and (J13). For the sign in the second estimate, \(|\lambda_j|\le2z/\alpha_j\) and \(\xi_j\) agrees with the sign of \(v\cdot q_j\) at each nonzero projection. The projection \(Z'\) of \(X\) on the associated retained set satisfies
\[
 n\cdot(X-Z')\ge d\,n\cdot u,\qquad
 \|X-Z'\|\le r_I,\qquad
 \sigma v\cdot Z'\ge(1-O(t))r_I,
\]
since \(v\perp X\).

Set \(a=a_{-\sigma}=1-\sigma b_X\), so \(0\le a\le2\). From \(\sigma S\cdot Y\le u\cdot Y\) we have
\[
        a(u\cdot X)\ge d(1-\sigma L_\xi).
\]
On \([X,Z']\) choose a point \(Z\) whose \(\sigma v\)-coordinate is the smaller of \(\sigma v\cdot Z'\) and \(a(u\cdot X-r_I)/N\). The second quantity is at least \(d(1-O(t))/N=(1-O(t))r_I\) by \(Nz=1+O(t)\). Thus
\[
 \sigma v\cdot Z\ge(1-O(t))r_I,\qquad
 \|Z-X\|\le r_I,\qquad
 0\le \lambda=\frac{\sigma v\cdot Z}{u\cdot Z}\le a/N=O(z).
\]
The denominator is positive since \(u\cdot X\ge d>r_I\). This \(Z\in F\) works for the entire chosen chain.

### 10.3. The two endpoints of one interval

Let \([s_L,s_H]\) be the closure in the \(s\)-coordinate of an actual near interval of this sign. These endpoints are ordered in the reverse direction from \(x=\log(1+N/s)\). At its lower endpoint put \(v'=\sigma v-\lambda u\perp Z\). From \(G_\sigma(s_L)\) subtract \((s_L-a+N\lambda)u\) to obtain \(Nv'\). From the complementary direction subtract \((a-N\lambda)u\) to obtain \(-Nv'\). Both subtracted coefficients are nonnegative and add to \(s_L\). As in §3.3, the two supports sum to at most \(s_L(R-d)\). By (J13), \(\|v'\|^2=1+\lambda^2-2\sigma\lambda v\cdot u=1+O(z^2)\). Applying (S*) **at \(Z\)** gives
\[
           \frac{\beta_i(Z)}d\le\frac{Cs_L}{N}(1+O(z^2)).                 \tag{10.1}
\]

At the upper endpoint, write \(G=G_\sigma(s_H)\). Adding \(G\cdot(Z-X)\) to \(G\cdot(X-Y)\) yields
\[
 s_H-\kappa_\sigma+Nz(1-O(t))-s_Hz
       \le G\cdot(Z-Y)/d\le\|G\|\beta_i(Z)/d .
\]
The upper bound uses \(h_i(G)\le G\cdot Y\). From (J8), \(y_i\le2t\), \(\kappa_\sigma=1-\sigma L_\xi=1+O(t)\), and \(1/N=O(z)\), we get \(s_H/N=O(t)\), hence \(s_H z=O(t)\). Orthogonal decomposition gives
\[
 \|G\|^2=\|T_\xi\|^2+(s_H-\kappa_\sigma)^2
                    \le N^2(1+O(t^2)).
\]
The constant term in \(-\kappa_\sigma+Nz(1-O(t))\) cancels. Combining the estimates gives
\[
 \boxed{s_H\le C(1+O(t^2))s_L+O(t)
                \le C(1+O(t^2))s_L .}                                    \tag{J26}
\]
Here \(Cs_L\ge2/t\). A relative \(O(t)\) endpoint error would not resolve the next term.

### 10.4. The upper coefficient

The \(m\) actual near intervals must cover from two up to \(N/C\), the first scale at which a far covering source is possible. Repeated application of (J26), allowing overlap, gives
\[
 N\le2C^L(1+O(t^2)).
\]
Since \(N=wc\rho B^L,\ c\ge1\) and \(C/B=1-d/R\), we obtain
\[
 \boxed{\rho\le2(1-d/R)^L(1+O(t^{1+\eta})).}                             \tag{J27}
\]
For \(\rho<2-C_0t\), use \(2(1-d/R)^L\ge2-2Ld/R\ge2-2LKt\). This covers the complementary range. All estimates are uniform as \(d\to0\) with the parameters fixed. Otherwise a sequence violating uniformity in the first range would still have \(\rho\to2\) by [PS], and the preceding estimates with their fixed constants would apply. The cases \(d=r_I>0\) and actual dimension at most one are already in the complementary range for small \(d\).

## 11. A planar family attaining the second term

### 11.1. The sets and all support directions

Normalize to \(R=1\) for the construction and fix the prescribed \(K\ge1\). Take \(0<\tau\le1/64\) and put
\[
 H=1-\tau-12\tau^2,\quad H_0=1-\tau-9\tau^2,\quad
 T=\frac{\tau(1+16\tau^2)}{KH},\quad b=b_0=T^L/2,\quad
 b_j=T^{L-j}-b\quad(1\le j\le m).
\]
Here and in the examples \(b\) is a slope, independent of the array size in the proofs. The slopes strictly increase from \(b\) to \(T-b\), and
\[
 T(b_j+b)=b_{j-1}+b.
\]
Let
\[
 F=\operatorname{conv}\bigl(\{(-H_0,0)\}\cup
           ([-H,\tau]\times[-2\tau,2\tau])\bigr),\qquad X=(\tau,0).
\]
The squared diagonal of the rectangle is \((1-12\tau^2)^2+16\tau^2\le1\), and the largest squared distance from its added vertex is \((1-9\tau^2)^2+4\tau^2\le1\). Thus \(\operatorname{diam}F\le1\). Every point has norm at most \(H_0\), since \(H_0^2-H^2=3\tau^2(H_0+H)>4\tau^2\).

For \(l\le r'\) and sign \(\sigma\) define the one-sided set
\[
 D(l,r',\sigma)=F\cap\{lx+\sigma y\le0,\ r'x+\sigma y\le0\}.
\]
At negative \(x\) the first slope is binding, and at positive \(x\) the second is binding. Retain \(D(b,b,\sigma)\) for each sign, and take \(D(b_{j-1},b_j,\sigma)\) for \(1\le j\le m\) as external sources. The last external set is
\[
                D_*=F\cap\{|y|\le-b_m x\}.
\]
The distinct boundary lines on the two sides of \(x=0\) distinguish the one-sided sets. The last set has no point with \(x>0\). All sets contain the origin. Their common intersection and the retained intersection both equal
\[
                  P=P_I=F\cap\{|y|\le-bx\}.
\]
For \(\ell>2\) fill the remaining retained positions with distinct Minkowski combinations \((1-\lambda)D(b,b,+)+\lambda F\), \(0<\lambda<1\). Use one more such source externally when \(h=2m+2\). At \(x=\tau\) the upper endpoint varies strictly with \(\lambda\), and any finitely many coincidences with the original sets can be avoided. These sets contain the first positive retained source. They preserve both intersections and can only improve its distance and support comparisons in (S*). This gives exactly \(q\) distinct sources.

Consider a support direction with nonzero second component, scaled to \((\alpha,\sigma)\). For \(\alpha\le b\), the matching retained set has the same support as \(P\). At \(x\le0\) its largest \(\sigma y\) is feasible for \(P\) by symmetry of the vertical sections, and at \(x>0\) the objective is nonpositive. For \(b_{j-1}\le\alpha\le b_j\), the corresponding external set has support zero by its two inequalities. For \(\alpha\ge b_m\) use \(D_*\) with support zero. For horizontal directions the common leftmost point and the rightmost point of \(D_*\) suffice. This proves (U*).

### 11.2. Every section

For \(Z=(x,y)\in F\) with \(x\le0\), the point \((x,0)\in P\) gives \(\beta_i(Z)\le|y|\). For a perpendicular unit vector \(v\), \(|y|=\|Z\||v_x|\le H_0|v_x|\), including the case \(Z=0\). The common segment from \((-H_0,0)\) to zero gives that much width.

For \(x>0\) a perpendicular unit vector has the form
\[
 v=(-s,\varepsilon)/\sqrt{1+s^2},\qquad
 \varepsilon=\pm1,\qquad s=\varepsilon y/x .
\]
Write the support cost before division by \(\sqrt{1+s^2}\) as the raw cost. If \(|s|>4\tau\), the common horizontal segment already gives normalized cost at least \(4H_0\tau/\sqrt{1+16\tau^2}>\sqrt5\,\tau\ge\|Z\|\). Suppose \(|s|\le4\tau\).

For \(D(l,r',\sigma)\) with \(\varepsilon=\sigma\), use the point \((-H,\sigma Hl)\) and the opposite point \((-H,-\sigma Hb)\) of \(P\), allowing also the origin. They are feasible since \(HT\le2\tau\). The raw cost is at least \(H[(s+l)_++(b-s)_+]\). At \(x>0\) vertical correction gives \(\beta_i(Z)\le x(s+r')_+\) since the value \(-\sigma r'x\) is feasible. On every link, including the equal-slope retained one,
\[
 T(r'+b)\le l+b,\qquad
 T(s+r')_+\le(s+l)_++(b-s)_+ .
\]
For the second inequality, on \([-l,b]\) use the constant right side \(l+b\) and its endpoint at \(b\). On the left the right side increases as \(s\) decreases. On the right it increases at rate one, at least the rate \(T\) of the left side. Since \(\tau\sqrt{1+s^2}\le KH T\), (S*) follows. For \(\varepsilon=-\sigma\), the point \((-H,-\sigma2\tau)\) and the opposite support of \(P\) give raw cost at least \(2\tau\). This suffices since \(\beta_i(Z)\sqrt{1+s^2}\le x(1+s^2)\le\tau(1+16\tau^2)\).

For \(D_*\), the two left supports give raw cost at least \(H(b_m+b)=HT\). Again \(\beta_*(Z)\le\|Z\|\) and \(\|Z\|\sqrt{1+s^2}\le\tau(1+16\tau^2)\). This proves (S*) in all directions.

### 11.3. Exact distances and coverage of radii

The projection on \(P_I\) is the origin. For each of the two basic retained sets the foot of the perpendicular is
\[
       \left(\frac{\tau}{1+b^2},\frac{-\sigma\tau b}{1+b^2}\right).
\]
These points lie in the rectangle, and the extra retained sets cannot increase the maximum individual distance. Dilation of all sets and points by \(R\) preserves the section constant. We obtain
\[
 \boxed{d=R\tau,\qquad r_I=\frac{R\tau b}{\sqrt{1+b^2}},\qquad
 \rho=2\left(\frac{H}{1+16\tau^2}\right)^L\sqrt{1+b^2}.}                    \tag{J28}
\]
The functions \(T,b\) are strictly increasing with \(\tau\), as is \(b/\sqrt{1+b^2}\). The resulting \(r_I\) is continuous, strictly increasing and tends to zero. In particular
\[
 \boxed{\text{every sufficiently small }r>0\text{ occurs as }r_I=r,
 \qquad \rho=2(1-L\tau+O(\tau^2)).}                                      \tag{J29}
\]
The expansion uses \(L\ge2\). These examples have actual dimension two for every dimension bound \(n\ge2\).

## 12. Inversion and the individual chain lengths

### 12.1. Proof of Theorem 1

By [PS, (P1)] we have \(d=O(D_r)\) uniformly on \(r_I\le r\), including the zero case. Since \(t=d/(K(R-d))\), (J27) yields
\[
 d^p\le D_r^p\left(1-Ld/R+O((d/R)^{1+\eta})\right).
\]
Taking the \(p\)-th root, using \(0<\eta\le1\), and moving the term proportional to \(d\) to the left gives
\[
 d\left(1+\frac{LD_r}{pR}\right)
 \le D_r+O(D_r^{2+\eta}/R^{1+\eta}).
\]
Division and passage to the supremum give the upper estimate of (J1). For every small positive \(r\), choose \(\tau\) from (J29) with \(r_I=r\). The equality in (J28) gives the same inversion with an error \(O(D_r^3/R^2)\) for that example. This supplies the lower estimate and proves (J1). No maximizer of the class supremum was assumed. For (J2), use the strictly negative coefficient of \(d/R\) in (J27) and \(d\to0\) uniformly as \(r_I\to0\). This proves the asserted strict inequality for all sufficiently small positive \(r_I\). \(\square\)

### 12.2. When the second term is attained

Fix \(q,\ell,n,K,R\) and consider a sequence with \(0<r_I<d\) and \(d\to0\) satisfying
\[
                  \rho=2(1-d/R)^L+o(t).
\]
Use the shortened minimum-sum certificate of Section 10, with the count redone on \(s>2\). On **each sign having exactly \(m\) near covering indices on this range**, order them from the far end as in (J16). For their actual \(s\)-intervals the following conclusions hold.
\[
 \boxed{\begin{aligned}
 c&=1+o(t),\\
 s_{H,j}/N&=t^j(1+o(t)),\qquad
 s_{L,j}/N=t^{j+1}(1+o(t)),\\
 y_{i_j}&=t^j-\tfrac12t^L+o(t^{j+1}),\qquad 1\le j\le m .
 \end{aligned}}                                                          \tag{J30}
\]

Indeed \(N/(2C^L)=wc(1+o(t))\) with \(w=1+o(t)\). The chain estimate following (J26) and \(c\ge1\) imply \(c=1+o(t)\) and \(N/(2C^L)=1+o(t)\). In increasing \(s\) the intervals run from index \(m\) to index one. The first lower endpoint is two and the last upper endpoint is at least \(N/C\). In the product for \(N/(2C^L)\) the factors are
\[
  \frac{s_{H,j}}{Cs_{L,j}}\ (1\le j\le m),\qquad
  \frac{s_{L,j-1}}{s_{H,j}}\ (2\le j\le m),\qquad
  \frac{N}{Cs_{H,1}} .
\]
The first group is at most \(1+O(t^2)\) by (J26), and the others are at most one by coverage and the endpoint order in (J16). Since the number of factors is fixed, each is \(1+o(t)\). This proves the two endpoint formulas.

At the high endpoint, testing the actual support bound at \(X\) gives
\[
 y_{i_j}\ge\frac{s_{H,j}-\kappa_\sigma}{\|G_\sigma(s_{H,j})\|}
         \ge t^j-\tfrac12t^L+o(t^{j+1}),
\]
using \(\kappa_\sigma=1+O(t)\), \(1/N\sim z\sim t^L/2\) and §10.3. For the reverse comparison use the point \(Z\) of §10.2 and the supporting inequality for distance at \(X\),
\[
 \beta_{i_j}(Z)\ge\beta_{i_j}(X)+e_j\cdot(Z-X).
\]
Indeed, the distance at \(Z\) is at least \(e_j\cdot Z-h_{i_j}(e_j)\), with equality in the corresponding estimate at \(X\). By (J18), \(e_j=\sigma v+o(1)\), so \(e_j\cdot(Z-X)\ge(1-o(1))r_I\). Apply (10.1) and the low endpoint estimate to get the matching upper bound. For \(j=m\) the term \(-t^L/2\) is the actual second term. For \(j<m\) it is below the resolution of the stated error. A side with \(m+1\) covering sources is outside (J30).

## 13. A spatial example for the first angular moment

### 13.1. The sets, normals and projections

Use \(K=8,\ R=1,\ 0<\tau\le1/128\) and \(H,T,b,b_j\) from §11. This example needs \(n\ge3,\ \ell\ge3\). Let \(s=Hb/\tau\). Then \(T\le\tau/7\) and \(s\le\tau/98\). In the actual space \(\mathbb R^3\) take
\[
 \begin{aligned}
 P_0&=\operatorname{conv}\{0,(-H,\pm Hb,0),(-H,0,\pm\tau)\},\\
 D_*&=\operatorname{conv}\bigl(P_0\cup\{(-H,\pm H b_m,0)\}\bigr),\\
 F&=\operatorname{conv}\bigl(D_*\cup\{(\tau,\pm\tau T,0)\}\bigr),
                  \qquad X=(\tau,0,0).
 \end{aligned}
\]
Each pair of vertices includes both signs. At the left base each transverse norm is at most \(\tau\), and at the right end at most \(\tau T\). The left-to-right squared distances are bounded by \((1-12\tau^2)^2+\tau^2(1+T)^2<1\). Distances within either end and distances to zero are also below one. The origin is interior to \(F\), since the left base contains a relative neighborhood of its center and the right segment contains \((\tau,0,0)\).

Keep the three cuts of \(F\) by the nonpositive half-spaces with normals
\[
 N_+=(b,1,s),\qquad N_-=(b,1,-s),\qquad N_0=(b,-1,0).
\]
They contain \(P_0\) by \(s\tau=Hb\). Besides \(D_*\), use the following \(2m\) external sources,
\[
 D_{j,\sigma}=\operatorname{conv}\bigl(P_0\cup
   \{(-H,\sigma H b_{j-1},0),(\tau,-\sigma\tau b_j,0)\}\bigr).
\]
These sets are distinct by their single right endpoints. The retained cuts contain nondegenerate right segments and have different supporting normals at zero. The remaining positions, if any, can be filled by distinct mixtures of the first retained cut with \(F\) as in §11. These mixtures contain a neighborhood of zero, and their supports in direction \(N_+\) vary strictly with the mixing parameter. Avoid the finitely many other sets.

For a support direction \((\alpha,\sigma,\zeta)\) with second component scaled to a sign, if \(\alpha\le b\) the first external set of that sign has its added left point already in \(P_0\) and its added right point has nonpositive value. When \(b_{j-1}\le\alpha\le b_j\) both added points of \(D_{j,\sigma}\) have nonpositive value. For \(\alpha\ge b_m\) use \(D_*\). When the second component vanishes the two extra left points of \(D_*\) have the value of the center of the left base of \(P_0\). All comparisons hold for arbitrary third component. Thus the pointwise minimum of all supports is \(h_{P_0}\), so \(P=P_0\) and (U*) holds.

Since \(N_++N_-+2N_0=4b e_x\), the retained intersection lies in \(x\le0\) and \(Y=0\). The two planar feet in §11.3 with third coordinate zero belong to \(F\), by interpolation from zero to the right segment. They are feasible for the corresponding cuts. The \(N_0\) cut attains its full half-space distance. Consequently
\[
 \boxed{d=\tau,\qquad r_I=\frac{\tau b}{\sqrt{1+b^2}},\qquad
              \rho=2(1-L\tau+O(\tau^2)).}                               \tag{J31}
\]

### 13.2. Verification of all sections in three dimensions

Write \(Z=(x,y,z_3)\in F\) as
\[
 Z=\lambda(-H,y_b,z_b)+\mu(\tau,y_t,0),\qquad
 \lambda,\mu\ge0,\quad\lambda+\mu\le1,\qquad
 |y_b|\le H b_m,\quad |z_b|\le\tau,\quad |y_t|\le\tau T.
\]
For a unit \(v=(v_x,v_y,v_z)\perp Z\), let \(W_i=h_i(v)+h_{P_0}(-v)\) locally. The base center and the two vertical vertices give
\[
                W_i\ge\max(H|v_x|,2\tau|v_z|).
\]
For a one-sided source with sign \(\sigma\) and slopes \(l,r'\), use \(l=r'=b\) on the three retained cuts, with positive sign on \(N_\pm\) and negative sign on \(N_0\). The point \((x,-\sigma\mu\tau r',z_3)\) is feasible. To see this, use \((-H,0,z_b)\in P_0\) for the base, and \((\tau,-\sigma\tau r',0)\) for the right end. Hence \(\beta_i(Z)\le|y+\sigma\mu\tau r'|\). If \(|v_y|<1/2\), this is at most \(H b_m+2\tau T\le2\tau\). Either \(|v_x|\ge1/2\) or \(|v_z|>1/\sqrt2\), so the bound on \(W_i\) suffices with \(K=8\).

For \(|v_y|\ge1/2\), put \(s_1=-v_x/|v_y|,\ s_2=v_z/|v_y|\) and \(\varepsilon=\operatorname{sgn}(v_y)\). Orthogonality converts the distance bound to
\[
  \left|-\lambda Hs_1-z_3s_2+\mu\tau(s_1+\varepsilon\sigma r')\right|.
\]
The first two terms contribute at most \(3\lambda W_i\), since \(z_3=\lambda z_b\). When \(\varepsilon=\sigma\), the two left support points with third coordinate zero give
\[
 W_i/|v_y|\ge H[(s_1+l)_++(b-s_1)_+]\ge HT|s_1+r'|.
\]
For \(s_1+r'\ge0\) use §11.2. For \(s_1+r'<0\) use \(b-s_1\ge|s_1+r'|\) and \(T<1\). If \(W_i<2\tau r'\), then \(|v_x|\le2\tau T/H,\ |v_z|\le T\). These imply \(1/|v_y|\le1+16\tau^2\) by the unit norm and \(T\le\tau/7\). Therefore \(\tau|s_1+r'|\le K W_i\). If \(W_i\ge2\tau r'\), use \(\tau|s_1|+\tau r'\le(2\tau/H+1/2)W_i\).

For \(\varepsilon=-\sigma\) the feasible right endpoint gives \(\tau r'|v_y|\le(1+\tau/H)W_i\). Together with \(\tau|s_1|\le2\tau W_i/H\) this again bounds the right-end contribution by \(K\mu W_i\). Since \(\lambda+\mu\le1\), (S*) follows for the one-sided sets.

For the far set the left vertices and the origin give
\[
 W_*\ge\max\{H|v_x|,\ H(T-b)|v_y|+\max(Hb|v_y|,\tau|v_z|)\}.
\]
In particular \(y'=|v_y|\le W_* /(HT)\). The squared norm of \(v\) is at most
\[
 W_*^2/H^2+(y')^2+\bigl(W_*-H(T-b)y'\bigr)^2/\tau^2.
\]
This is convex in \(y'\), so its maximum on the stated interval occurs at an endpoint. At the right endpoint the bound is \(W_*^2(1+s^2+T^2)/(HT)^2\), and at zero it is no larger since \(HT\le\tau\). Thus
\[
 W_*\ge HT/\sqrt{1+s^2+T^2}.
\]
Dropping the right-end term of \(Z\) gives \(\beta_*(Z)\le\mu\tau\sqrt{1+T^2}\). With \(s\le\tau/98,\ T\le\tau/7\) we have \((1+16\tau^2)^2\ge(1+s^2+T^2)(1+T^2)\), proving (S*) also for this source. Containment handles the mixtures.

### 13.3. Sharpness of the order

The three retained normals are independent, zero is interior to the domain and the added retained mixtures are inactive. Thus the decomposition is unique after combining terms of the same source. For the three terms in the order \(+,-,0\) one finds
\[
 M=\frac{\sqrt{1+b^2+s^2}+\sqrt{1+b^2}}{2b},\qquad
 W\xi=\frac{(\xi_1+\xi_2-2\xi_3)e_y+s(\xi_1-\xi_2)e_z}{4bM}.
\]
The image lies within \(O(s)\) of the \(y\)-axis. It contains vectors on the \(y\)- and \(z\)-axes of lengths \(1/(bM)\) and \(s/(2bM)\), respectively. For any line, at least one of these unit directions has distance at least \(1/\sqrt2\) from the line. As \(bM\to1\), this proves
\[
                        \boxed{\Delta\asymp s\asymp t^m.}                  \tag{J32}
\]
Here \(T/t\to1\) and \(s=HT^L/(2\tau)\). The first angular moment also has order \(s\). Indeed the \(y\)-axis maximizes the cube norm in the displayed formula for small \(\tau\), as is seen at the sign vertices. The first two normals have transverse components of order \(s\) and masses bounded below. Their squared loss has order \(s^2\). This proves sharpness of the first-moment order and leaves open the best general squared-loss rate.

## 14. Even external counts and asymmetric examples

### 14.1. An asymmetric rectangle and two decompositions

Take \(h=2m+2,\ K=4,\ R=1\), and use \(H,T,b=T^L/2\) and \(X=(\tau,0)\) from §11. Here \(0<\tau\le1/64\), so \(T\le\tau/3\). Replace \(F\) by the rectangle \([-H,\tau]\times[-2\tau,2\tau]\). Its diameter is at most one. For the present example take \(\ell\ge3\) and either
\[
             a=b/2\qquad\text{or}\qquad a=(-1+\sqrt\tau)b .
\]
Retain \(D_a=D(a,a,+),\ D_b=D(a,b,+),\ D_-=D(b,b,-)\) in the notation of §11. Use as positive and negative lists of slopes
\[
 \begin{aligned}
 & b,\ T^m-b,\ T^{m-1}-b,\ldots,T-b,\\
 & b,\ b/\sqrt\tau,\ \tfrac54 T^m-a,\ \tfrac54 T^{m-1}-a,\ldots,\tfrac54 T-a .
 \end{aligned}
\]
Each string of powers here runs once from exponent \(m\) down to one. Use one external \(D(l,r',\sigma)\) per consecutive pair on its side, and one far source given by the two final inequalities \(r_+x+y\le0,\ r_-x-y\le0\) in \(F\), with \(r_\pm\) the final slopes. There are \(m+(m+1)+1=h\) external sources. All links have strictly increasing endpoints and all sets are distinct by their two vertical boundary profiles. Fill further retained places by distinct mixtures of \(D_b,F\) as in §11, avoiding finitely many coincidences. Then
\[
 P=P_I=F\cap\{x\le0,\ bx\le y\le-ax\}.
\]
Indeed \(D_b,D_-\) give these inequalities since \(a+b>0\), and the other sets contain this region.

Here are details of the support and section tests, including the case \(a<0\). They also apply in §14.3. Write \(l_+=a,\ l_-=b\), with \(-b<a\le b\). For a direction \((\alpha,\varepsilon)\), \(\varepsilon=\pm1\), the extreme value of \(\varepsilon y\) in \(P\) at a given \(x\le0\) is \(-l_\varepsilon x\). For \(\alpha\le l_\varepsilon\) the retained set on that side with left slope \(l_\varepsilon\) supplies the same support, as the objective at \(x>0\) is nonpositive. For \(\alpha\) between \(l_\varepsilon\) and the final slope use the interval containing \(\alpha\), including the retained positive interval \([a,b]\) when needed. Its two inequalities give support zero. For larger \(\alpha\) use the far set. The two extreme horizontal supports come from the common left section and the far set. Thus (U*) holds, also when the redundant cut \(D_a\) is omitted.

For (S*) the facts needed about the lists are
\[
 \begin{gathered}
 l_\sigma\le l\le r',\qquad |l|,|r'|\le2\tau/H,\qquad
 T(r'+l_{-\sigma})\le l+l_{-\sigma},\\
 r_\sigma+l_{-\sigma}\ge T\quad\text{for the two final slopes}.
 \end{gathered}                                                           \tag{14.1}
\]
For the positive retained interval this uses \(2T\le1+a/b\). On the first negative link use \(T(1/\sqrt\tau+a/b)\le1+a/b\), since \(1+a/b\ge\sqrt\tau\). On the next link use \(1/\sqrt\tau+a/b\ge5/2\). The remaining external links have equality in the link condition. The equal-slope cuts satisfy it because \(T<1\). The lists fit inside the rectangle by \(T\le\tau/3\) and \(b=T^L/2\).

For \(x=0\) use the horizontal direction when \(y\ne0\), with raw cost at least \(H\) and distance at most \(2\tau\). At zero all distances vanish. For \(x\ne0\) use \((-s,\varepsilon)\) with \(s=\varepsilon y/x\). The supports of \(P\) alone give raw cost
\[
 H[(s+l_\varepsilon)_++(l_{-\varepsilon}-s)_+]\ge H(|s|-b).
\]
When \(x<0\), the vertical distance to \(P\) equals
\[
 |x|\max\{(-s-l_\varepsilon)_+,(s-l_{-\varepsilon})_+\}.
\]
Because \(l_\varepsilon+l_{-\varepsilon}>0\), the maximum is at most \((s+l_\varepsilon)_++(l_{-\varepsilon}-s)_+\). Use \(|x|\sqrt{1+s^2}=\|Z\|\le4H\) to obtain (S*). In particular this argument does not require a common horizontal segment.

For \(x>0,\ |s|>4\tau\), \(H(|s|-b)/\sqrt{1+s^2}>\sqrt5\,\tau\) suffices, by monotonicity in \(|s|\) and \(b\le\tau^2/18\). For \(x>0,\ |s|\le4\tau\) the aligned one-sided set has raw cost at least \(H[(s+l)_++(l_{-\varepsilon}-s)_+]\) and distance at most \(x(s+r')_+\). The three ranges cut by \(-l\) and \(l_{-\varepsilon}\) give the comparison of §11.2 from (14.1). The vertical correction is feasible since \(|r'|x\le2\tau\). For the opposite orientation the left endpoint at height \(-\sigma2\tau\) and the opposite support of \(P\) give raw cost at least \(2\tau-Hb\). This is sufficient since \(\beta_i(Z)\sqrt{1+s^2}\le\tau(1+16\tau^2)\) and \(K=4\). The far source gives raw cost at least \(H(r_\varepsilon+l_{-\varepsilon})\ge HT\). This verifies (S*) for every source.

The strong feet of §11 are feasible for \(D_b,D_-\), and \(D_b\subset D_a\), so (J28) holds again. The two vectors \((b,\pm1)/(2b)\) decompose \(u=(1,0)\) with \(c=1\), the smallest possible value. Another decomposition uses \((a,1)/(a+b)\) and \((b,-1)/(a+b)\). It gives
\[
 \boxed{\begin{aligned}
 c_{\min}&=1,\qquad
 c_{\rm weak}=\frac b{a+b}\left(1+\sqrt{\frac{1+a^2}{1+b^2}}\right),\\
 c_{\rm weak}&\longrightarrow4/3\quad(a=b/2),\qquad
 c_{\rm weak}\sim2/\sqrt\tau\quad(a=(-1+\sqrt\tau)b).
 \end{aligned}}                                                         \tag{J33}
\]
Thus the joint conclusion in (J20) can fail for a nonminimizing certificate when \(h\) is even. The strict exclusion (J6) would also fail for arbitrary decompositions, because
\[
       (b,1)=\frac{2b}{a+b}(a,1)+\frac{b-a}{a+b}(b,-1)
\]
is a strictly positive combination and belongs to the normal cone of \(D_b\).

### 14.2. A quadratic penalty gives a third answer

For \(a>0\) consider the quadratic penalty in §2.3 on the three retained sets. Any additional mixtures contain a neighborhood of zero and are inactive for sufficiently large penalty at each fixed input. Set
\[
 S_{11}=\frac{a^2}{1+a^2}+\frac{2b^2}{1+b^2},\qquad
 S_{12}=\frac a{1+a^2},\qquad
 S_{22}=\frac1{1+a^2}+\frac2{1+b^2}.
\]
Let \(\mathsf S\) be the symmetric matrix with these entries. The solution of \((I+\lambda\mathsf S)Y_\lambda=X\) has positive first coordinate and
\[
 \frac{Y_\lambda^y}{Y_\lambda^x}
             =-\frac{\lambda S_{12}}{1+\lambda S_{22}}\in(-a,0).
\]
The three active lines have normals \((a,1),(b,1),(b,-1)\). All violations are positive. Each perpendicular foot has positive first coordinate, as is seen from the formulas \((x-ly)/(1+l^2)\) on a positive cut of slope \(l\), and \((x+by)/(1+b^2)\) on the negative cut. In particular the foot on the strong positive line satisfies the other inequality in \(D_b\). For large \(\lambda\) these feet are inside the rectangle since \(\mathsf S\) is positive definite and \(Y_\lambda\to0\). Thus the linear system really is the penalty stationarity equation.

Normalize the limiting multipliers of §2.3 by \(d\) to represent \(u\). For fixed input first let \(\lambda\to\infty\), so that the limiting slope is \(r'=-S_{12}/S_{22}\). The unnormalized coefficients of the three displayed normals are proportional to
\[
 \frac{a+r'}{1+a^2},\qquad \frac{b+r'}{1+b^2},\qquad
 \frac{b-r'}{1+b^2}.
\]
Set \(\theta=a/b\). As \(\tau\downarrow0\), division by \(b\) gives limits \(2\theta/3,\,1-\theta/3,\,1+\theta/3\). To compute \(c_{\rm penalty}\), divide the corresponding sum of norms by the axial component, then multiply by \(z=b/\sqrt{1+b^2}\). The limit is \((1+\theta/3)/(1+\theta^2/3)\). Hence for \(\theta=1/2\)
\[
      \boxed{c_{\min}=1,\qquad c_{\rm penalty}\longrightarrow14/13,\qquad
                    c_{\rm weak}\longrightarrow4/3.}                      \tag{J34}
\]
If \(a<0\), the symmetric solution on the positive horizontal axis from the two strong lines lies inside the weak half-space. Its two strong feet remain feasible, so the weak source is inactive. The divergence in (J33) concerns the chosen weak certificate.

### 14.3. Why minimization alone cannot give the width equivalence

Take exactly \(\ell=2\), still with \(h=2m+2,\ K=4,\ R=1\). Use the same rectangle and let
\[
       a=T^{L+1}-b=(2T-1)b,\qquad b=T^L/2.
\]
Keep only \(D(a,b,+)\) and \(D(b,b,-)\). For the external links take successive slopes from the lists
\[
 p_i=T^{L-i}-b\quad(0\le i\le m),\qquad
 q_i=T^{L+1-i}-a\quad(0\le i\le m+1).
\]
The starting values are \(p_0=q_0=b\). The two lists give \(m\) positive links and \(m+1\) negative links. Add the far set determined by \(p_m=T-b,\ q_{m+1}=T-a\). This gives exactly \(2m+4\) distinct sets. Each external link satisfies (14.1) with equality in its slope comparison. The retained positive interval satisfies \(a+b=2Tb\), and the negative equal-slope cut satisfies \(T(a+b)\le a+b\). The final sums with the opposite initial slopes are both \(T\). All slopes are bounded in absolute value by \(T+b\le2\tau/H\). The full verification of §14.1 therefore gives (U*) and (S*) for this family, including the directions at negative \(x\). We again have \(P=P_I\) with \(bx\le y\le-ax,\ x\le0\), and (J28) holds. In particular the example realizes the second asymptotic term.

Choose the minimizing decomposition with vectors \((b,\pm1)/(2b)\) and opposite signs \(\xi=(1,-1)\). Then
\[
 M=\sqrt{1+b^2}/b,\quad z=b/\sqrt{1+b^2},\quad c=1,\qquad
 S=V=(0,1/b),\quad v=e_y,\quad w=1/\sqrt{1+b^2}.
\]
This choice maximizes the cube norm, since the transverse coordinate is proportional to the difference of the two coefficients. Here \(b_X=L_\xi=0,\ a_\pm=\kappa_\pm=1\). The minimizing start and both enlarged thresholds equal two. Even the general common start \(2\sqrt{1+b^2}\) lies below \(4-2T\).

The scaled test direction is \(bG_\sigma(s)=(b(s-1),\sigma)\), and \(Y=0\). For \(s>2\) a matching one-sided external source covers exactly when \(b(s-1)\) belongs to its closed slope interval. Testing small positive and negative first coordinates proves necessity, and the two defining inequalities prove sufficiency. A source on the other side cannot cover, by testing its vertical section at zero. The far source begins at the final endpoint of each list. Thus the successive endpoints in \(s\) are
\[
        2T^{-i}\quad(0\le i\le m),\qquad
        2-2T+2T^{1-i}\quad(0\le i\le m+1),
\]
respectively. Every external link is near. Indeed its right slope \(r'>0\) gives a feasible perpendicular foot and \(y_i=r'/\sqrt{1+(r')^2}<1\). The far source has distance \(d=\tau\). The first negative link covers \((2,4-2T]\), so it survives every start just listed. The actual enlarged counts are \(m,m+1\). For the first links the two support sums \(h_i(\sigma V)+h_P(-\sigma V)\) are \(2H\) and \(H\), respectively.

Since \(a<0\), the exact supports are \(h_P(v)=0,\ h_P(-v)=Hb\). Therefore
\[
       \frac{W_P(v)}{2z(1-d)}
       =\frac{W_{P_I}(v)}{2z(1-d)}
       =\frac{H\sqrt{1+b^2}}{2(1-\tau)}\longrightarrow\frac12 .
\]
This disproves the version of (J19) with minimization as its sole additional hypothesis. On the negative side the count from two is \(m+1\), so that side is also outside the scope of (J30).

## 15. The evaluation domain and retained sets need not shrink to a line

Return to the planar construction of §11 with \(R=1\). Enlarge its domain by taking the convex hull with \((-1/2,\pm1/4)\). Impose all the same cuts on this enlarged domain and form the extra mixtures there. The two additional points are a distance \(1/2\) apart. Their squared distances to the old vertices are at most \((1/2+\tau)^2+(1/4+2\tau)^2<1\), and their norms are below \(H_0\). Thus the diameter and norm bounds persist. The vertical sections remain symmetric and contain the original strip where used. The proof of (U*) in §11.1 and the projected feet are unchanged.

For \(x\le0\) the same common horizontal segment and norm bound prove (S*). For \(x>0\),
\[
        |y|\le2\tau+(\tau-x)/2
\]
by checking the vertices of the enlarged hull against the two affine bounds. Hence \(\|Z\|\le\sqrt{1+25/4}\,\tau<3\tau\), still smaller than \(4H_0\tau/\sqrt{1+16\tau^2}\) for \(|s|>4\tau\). For smaller \(|s|\) the arguments of §11.2 use only \(x\le\tau\), the original feasible vertical correction and the original left support points. Thus all section tests and (J28)–(J29) persist.

Each original retained cut contains the triangle with vertices \((-H_0,0),(0,0),(-1/2,-\sigma/4)\). The mixtures contain the positive cut. We have proved
\[
 \boxed{\min_{i\in I}\operatorname{area}(D_i)\ge H_0/8,\qquad
        \operatorname{area}(F)\ge H_0/8,\qquad
        \rho=2(1-L\tau+O(\tau^2)).}                                      \tag{J35}
\]
The areas stay positive in the limit. Thus the concentration conclusion concerns the normalized certificate, and it does not force such a collapse of the domain or the retained sets.

## 16. Verification scope and reference

The independent full-text audit covered all 1,301 lines of the English WIP. The three required corrections specify the scale of the support sum in §7.4, use an inequality valid also at \(D_0=0\) in §9.1 and state the fixed-parameter small-distance limit in §12.2. The audit covered the arguments for (J1)–(J35), including the exact projection decomposition, both finite-scale alternatives, the sign-specific counts, the tilted tests, the inversion and the examples. In particular, (J19) uses both actual counts on the enlarged ranges. Section 14.3 records the separate check that rules out replacing this hypothesis by minimum total norm. The comparison at the opposite projection and (J30) instead use a count starting at two on a minimum-sum certificate and require just the chosen side to have \(m\) near covering sources.

As a supplementary finite check on §14.3, the cases \(m=1,2,4,8\) and \(\tau=1/64,1/128,1/512,1/4096\) were tested in all sixteen combinations. The checks included 368 source and sign pairs for actual covering intervals, 736 sectors for the support identity and 6,805 subdivided boundary segments for the section bound. The support calculation used linearity on sectors. On each accepted boundary segment the unnormalized cost was affine, the norm was bounded above by the larger endpoint norm, and distance was bounded by convex interpolation of endpoint distances. Scaling along rays toward the origin gives the interior comparison. These counts concern this finite test alone. The arguments for arbitrary parameters use the inequalities proved in the text.

Separate rational arithmetic checks during preparation of this text covered the exponent and gap arithmetic for \(3\le h\le400\) and \(3\le k\le2048\), respectively. The planar identities and bounds were tested at 100 combinations of \(m\in\{1,2,3,5,9\}\), \(\tau\in\{1/64,1/128,1/256,1/4096\}\) and \(K\in\{1,6/5,4,8,153\}\), including 3,200 link and direction tests. The scalar bounds for the spatial example were checked on the 15 combinations with \(K=8,\ \tau\le1/128\). The independent audit separately reproduced the 368 pairs and 6,805 boundary segments of §14.3. Its subdivision used 736 finite critical slopes and 1,504 oriented sectors. Whether its counting convention agrees with the original count of 736 sectors remains unconfirmed.

**[PS]** *Sharp Hölder exponents for repairing proper subfamily intersections under a full-family distance identity*. Extension 3, English working paper, audited version of 24 December 2026. The reference version has SHA-256 `af5790ad726f417abe58f18dc4fdafd339ad1e0b4ed5d5267dee1c1fe890600e`.

**Open questions and status.** The exact best coefficient across all finite scales in the general range remains open. The proof concerns the stated class of convex families. No realization by a prescribed physical linear program is asserted. The independent full-text mathematical audit passed subject to the corrections incorporated here. This research copy remains on hold for a final independent comparison before it can be considered for release. Peer review, Lean verification, comparison with external primary sources and a priority assessment remain outstanding.
