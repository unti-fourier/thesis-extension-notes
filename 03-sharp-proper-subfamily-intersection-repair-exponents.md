# Sharp Hölder exponents for repairing proper subfamily intersections under a full-family distance identity

*Continuous linear program corrections · Extension 3 · English working paper · 24 December 2026*

**Review status.** The independent written mathematical audit of the complete English text returned **PASS** for (P1)–(P25) and (R1)–(R3) after the corrections incorporated in this edition. The earlier audit R04 covered the underlying mathematical proposals. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.

**Abstract.** Suppose that distance to the intersection of all the available compact convex sets equals the maximum of their individual distances, and that every two-position cancelling section satisfies a common linear estimate. We determine the uniform Hölder exponent for distance to the intersection of a prescribed proper subfamily. With at least two retained sources and at least two ambient dimensions available, the exponent is the reciprocal of \(2+\lfloor(h-1)/2\rfloor\), where \(h\) counts omitted sources. A fixed plane suffices for sharpness. We also determine the leading coefficient in the power inequality. For one or two omitted sources it depends on the smaller of the retained count and the dimension bound. For three or more it equals two. A finite-scale example shows why the latter answer must be stated as a limit. We give separate two-sided estimates when the counts vary.

## 1. What is held fixed

### 1.1. Domain, sources and section tests

Work in a finite-dimensional real Euclidean space \(E\). Write \(n_0=\dim E\) for the actual dimension. In a class with dimension bound \(n\) we allow \(n_0\le n\). Orthogonality, support functions and distances always use the actual space. In particular, embedding an example into a larger ambient space can introduce new tests. We use ambient dimensions, without requiring that the sources have nonempty interior.

The evaluation domain \(F\subseteq E\) is nonempty, compact and convex. There are exactly \(q\) distinct nonempty compact convex sources \(D_i\subseteq F\), indexed by \([q]=\{1,\ldots,q\}\). Fix a specified common point and translate it to zero. Thus \(0\in D_i\) for every \(i\). In original coordinates a section uses the displacement from that point. Translation changes a support by a linear functional, whose contributions cancel in a cancelling test. A source may equal the domain. Let \(\operatorname{diam} F\le R\), with \(K,R\ge1\) throughout.

For a nonempty \(J\subseteq[q]\) define
\[
 P_J=\bigcap_{i\in J}D_i,\quad P=P_{[q]},\quad
 \beta_i(X)=\operatorname{dist}(X,D_i),\quad
 B_J(X)=\max_{i\in J}\beta_i(X).
\]
Write \(h_C(v)=\max_{Z\in C}v\cdot Z\), \(h_i=h_{D_i}\), and \(W_C(v)=h_C(v)+h_C(-v)\). Write \(\Pi_C X\) for Euclidean projection and \(a_+=\max(a,0)\) for a real scalar. All the supports used below are nonnegative because the sets contain zero.

Our distance identity is imposed on the full family alone.
\[
             \operatorname{dist}(X,P)=B_{[q]}(X)
                         \qquad(X\in F).                           \tag{U}
\]
The two-position section assumption is
\[
  \max\{\beta_i(Z),\beta_j(Z)\}
     \le K\,[h_i(v)+h_j(-v)]
\quad
  (Z\in F,\ \|v\|=1,\ v\cdot Z=0,\ i,j\in[q]).                       \tag{S2}
\]
The indices may agree. The second source is free to range over the entire family, including sources omitted from a subfamily under study. Both orientations are tested.

For clarity, these conditions have two useful consequences from [Unit, Sections 2–3]. We give proofs. First,
\[
                         h_P(w)=\min_{i\in[q]}h_i(w)
                           \qquad(w\in E).                         \tag{U*}
\]
Indeed, choose \(Z_i\in D_i\) arbitrarily. If their convex hull misses \(P\), take a closest pair \(A\) in that hull and \(B\in P\). For \(v=A-B\ne0\) we have \(v\cdot(Z_i-B)\ge\|v\|^2\) for all \(i\) by projection on the hull. But \(A\in F\), so (U) gives an index \(j\) for which \(B=\Pi_{D_j}A\), contradicting \(v\cdot(Z_j-B)\le0\). Taking each \(Z_i\) to maximize \(w\cdot Z_i\) now proves (U*) by containment. Conversely, if \(X\notin P\), take \(w=(X-\Pi_P X)/\operatorname{dist}(X,P)\) and choose a minimizing \(i\) in (U*). Then
\(\beta_i(X)\ge w\cdot X-h_i(w)=\operatorname{dist}(X,P)\).
This proves (U) even in the ambient space. No assertion of (U*) for a smaller family is implicit here.

Second, by minimizing the **second** support in (S2) and scaling a nonzero vector, we obtain
\[
   \beta_i(Z)\|v\|\le K\,[h_i(v)+h_P(-v)]
           \qquad(i\in[q],\ Z\in F,\ v\cdot Z=0).                    \tag{S*}
\]
The zero vector gives a trivial inequality. Conversely, (S*) bounds each of the two distances in (S2). More generally, for any finite simultaneous list of at least two positions, with arbitrary repetitions, if the vectors \(v_j\ne0\) sum to zero and are individually orthogonal to \(Z\), subadditivity gives
\[
 \sum_j h_{\iota(j)}(v_j)
    \ge h_{\iota(i)}(v_i)+h_P(-v_i)
    \ge \beta_{\iota(i)}(Z)\|v_i\|/K
\]
at every position \(i\). This yields the usual section estimate (S) with the minimum length in the denominator. It includes every choice of a shorter test satisfying the same equations. No bound on the length ratios occurs. The global version of (S2) is used here. A common local section estimate up to cost \(r_0>0\) can be extended with \(K=\max(1,K_{\rm loc},R/r_0)\).

### 1.2. Quantity being repaired

Fix a nonempty \(I\subseteq[q]\). For \(X\in F\) put
\[
    \ell=|I|,\quad h=q-\ell,\quad
    r_I=B_I(X),\qquad d=\operatorname{dist}(X,P_I).
\]
Thus \(0\le r_I\le d\le\operatorname{dist}(X,P)\le\|X\|\le R\). The target is the intersection of the source sets themselves. Intermediate supporting inequalities in the proof do not replace that target. Repeating a retained source changes neither \(d\) nor \(r_I\). In particular \(\ell\) counts distinct retained sources. A conic representation below can use fewer than \(\ell\) of them. The count \(h\) never increases when that representation is shortened.

Let \(q,\ell,n\) be integers with \(1\le\ell\le q\), \(n\ge1\). Define \(\mathcal M_{q,\ell,n}(r;K,R)\) as the supremum of \(d\), with zero included, over all the above data with these fixed parameters, \(n_0\le n\), all choices of \(I\) of size \(\ell\), and all \(X\in F\) with \(r_I\le r\). The radius \(r\ge0\) is an independent upper bound. All statements about best exponents and leading coefficients refer to this class. One may realize a sequence of its examples as different indices of a single family. No fixed matrix, prescribed time realization or uniform bound on the number of facets is assumed.

### 1.3. Statements

In the nontrivial range
\[
  2\le\ell<q,\qquad n\ge2,\qquad
  m=\lfloor(h-1)/2\rfloor,\quad p=m+2,\quad k=\min(\ell,n),
\]
put
\[
 B_k^{\rm bal}=\lfloor k/2\rfloor\lceil k/2\rceil,\qquad
 C_k=\frac{k\sqrt{k-1}}{\sqrt{B_k^{\rm bal}}}
   =\begin{cases}
      2\sqrt{k-1}& k\ \text{even},\\
      2k/\sqrt{k+1}& k\ \text{odd}.
    \end{cases}
\]
At a single instance of actual dimension \(n_0\ge2\) the upper bound may use \(k_0=\min(\ell,n_0)\). The sequence \(C_j\) is strictly increasing for \(j\ge2\), as is seen by squaring successive entries.

**Theorem 1 (finite scale and exponent).** For every admissible instance,
\[
                  \boxed{d^p\le C_k(KR)^{p-1}r_I.}                  \tag{P1}
\]
The inequality is strict if \(d>0\). For fixed \(q,\ell,n,K,R\) in the indicated range the largest guaranteed Hölder exponent is
\[
                  \boxed{\frac1p=\frac{1}{2+\lfloor(q-\ell-1)/2\rfloor}.}  \tag{P2}
\]
A guarantee at exponent \(\alpha\) means \(\mathcal M(r)\le C r^\alpha\) for all sufficiently small \(r>0\), with \(C\) and the radius threshold uniform over the class.

**Theorem 2 (sharp leading coefficient).** With \(q,\ell,n,K,R\) fixed first,
\[
 \boxed{
 \lim_{r\downarrow0}
  \frac{\mathcal M_{q,\ell,n}(r;K,R)^p}{(KR)^{p-1}r}
     =L_{h,k},\qquad
 L_{h,k}=\begin{cases}
             C_k&h=1,2,\\
             2&h\ge3 .
         \end{cases}}                                               \tag{P3}
\]
Equivalently the coefficient of \(r^{1/p}\) in the modulus is
\((L_{h,k}(KR)^{p-1})^{1/p}\). The pointwise-ratio version is
\[
 \boxed{\lim_{\varepsilon\downarrow0}
  \ \sup_{0<r_I\le\varepsilon}
  \frac{d^p}{(KR)^{p-1}r_I}=L_{h,k}.}                                 \tag{P4}
\]
The supremum in (P4) uses the same fixed class. To transfer from a supremum of ratios to the full limit in (P3), we will realize every sufficiently small radius in the lower constructions. In particular the upper bound in (P3) alone would not give its lower bound.

**Theorem 3 (estimates with varying counts).** For each finite choice in the same range, and every \(r\ge0\), write
\[
   H_p=((KR)^{p-1}r)^{1/p},\qquad
   H_k'=k^{1/4}\sqrt{KRr},\qquad
   H=\min\{R,\max(H_p,H_k')\}.
\]
Then the numerical constants in
\[
                    \boxed{\frac{H}{64}\le
                    \mathcal M_{q,\ell,n}(r;K,R)\le4H}                \tag{P5}
\]
are uniform. This comparison concerns the supremum over the class with a dimension **bound**. The two examples for the lower bound may use different actual dimensions within that bound. It gives no uniform convergence in (P3) as the counts change. No optimality claim is made for the two numbers in (P5).

If \(r_I=0\), closedness gives \(X\in P_I\), and \(\mathcal M(0)=0\). For \(I=[q]\) or \(\ell=1\) the answer is the identity \(d=r_I\). In an actual line, intersections are intervals with common point zero and distance to an intersection is the maximum of the individual distances. In dimension zero every distance vanishes. We never substitute \(k=1\) into \(C_k\). For \(q=2\) every nonempty subfamily has the distance identity. For the following proper-subfamily exponents assume \(n\ge2\). For \(q=3\) the nonsingleton proper case has \(\ell=2\) and exponent \(1/2\). For \(q=4\) the cases \(\ell=2,3\) both have exponent \(1/2\), with the respective dimension-dependent entries of \(C_k\). The first cubic power occurs at \(q=5,\ell=2\). The distinction from [Unit, Theorem B] is between the source intersection and an intersection of supporting half-spaces.

For comparison, put \(m_{\rm all}=\lfloor(q-1)/2\rfloor\). Multiplying (P1) by \(d^{m_{\rm all}-m}\) and using \(d\le KR\), \(C_k\le2\sqrt{\ell}\), gives
\[
 d^{m_{\rm all}+2}\le C_k(KR)^{m_{\rm all}+1}r_I
       \le 10\cdot6^{m_{\rm all}}(KR)^{m_{\rm all}+1}\sqrt{\ell}\,r_I .
\]
This recovers the preliminary estimate obtained by treating all \(q\) sources as possible suppliers. In the degenerate cases \(d=r_I\) the preliminary estimate follows directly.

## 2. A finite certificate with an exact direction

### 2.1. Penalty and limit

We prove (P1) first. If \(d=0\) there is nothing to show. If \(d=r_I>0\), then \(d^p\le(KR)^{p-1}r_I<C_k(KR)^{p-1}r_I\). These observations also dispose of the actual dimensions zero and one. Henceforth assume \(0<r_I<d\) and \(n_0\ge2\).

For \(\lambda>0\) minimize in **all of \(E\)** the strongly convex coercive function
\[
       \frac12\|Y-X\|^2+\frac{\lambda}{2}\sum_{i\in I}\beta_i(Y)^2 .
\]
Let \(Y=Y_\lambda\) be its unique minimizer and \(\delta=\|X-Y\|\). For \(Q_i=\Pi_{D_i}Y\), stationarity and comparison with \(\Pi_{P_I}X\) give
\[
 \boxed{
 X-Y=\lambda\sum_{i\in I}(Y-Q_i),\qquad
 \delta^2+\lambda\sum_{i\in I}\beta_i(Y)^2\le d^2,\qquad
 Y_\lambda\longrightarrow\Pi_{P_I}X,\quad \delta\longrightarrow d .}    \tag{P6}
\]
For the derivative, the two projection inequalities at nearby points imply that projection is nonexpansive by addition and Cauchy–Schwarz. Evaluating each half squared distance at the other point's projector bounds its increment above and below by \((Y-Q_i)\cdot w+O(\|w\|^2)\) for an increment \(w\). This proves the gradient formula. For convergence, the comparison bounds \(Y_\lambda\) and forces \(\beta_i(Y_\lambda)\to0\) for every \(i\in I\). Every cluster point as \(\lambda\to\infty\) lies in \(P_I\) within distance \(d\) of \(X\), so uniqueness gives the stated limit.

Take \(\lambda\) large enough that \(\delta>r_I\). Write
\[
       u=(X-Y)/\delta,\qquad z=r_I/\delta\in(0,1).
\]
For each \(i\in I\) with \(Y\ne Q_i\), let \(n_i=(Y-Q_i)/\beta_i(Y)\). The actual support is \(h_i(n_i)=n_i\cdot Q_i\). Hence
\[
 h_i(n_i)<n_i\cdot Y,\qquad
 \delta\,n_i\cdot u
      = n_i\cdot X-h_i(n_i)-\beta_i(Y)\le r_I .
\]
In particular, no absolute value can be inserted on the left. It is the signed deviation at the relaxed plane through \(Y\) that will be used. The minimization takes place in the entire ambient space. Nevertheless, (P6) gives \(Y=(X+\lambda\sum_{i\in I}Q_i)/(1+\lambda\ell)\in F\) because \(X\) and all the \(Q_i\) lie in the convex set \(F\). When \(d>0\), the finite-penalty minimizer lies outside \(P_I\), since membership in \(P_I\) would imply \(X=Y\) by stationarity and hence \(d=0\).

### 2.2. Shortening and signed sums

Start with the positive coefficients \(\lambda\beta_i(Y)/\delta\) in (P6). While the corresponding normals are linearly dependent, orient a dependence to have a positive entry and subtract the largest multiple that leaves every coefficient nonnegative. This deletes at least one term and preserves the vector sum. The scalar inequalities for each remaining term are unchanged. Thus this step preserves the common relaxed contact point even if the sum of the true support values changes. Relabel the retained indices only for this representation, keeping their original source assignments \(\iota(j)\in I\). We obtain
\[
 \boxed{\begin{aligned}
 u&=\sum_{j=1}^{b} w_j,\qquad w_j=\mu_j n_j,\quad
       \mu_j>0,\quad \|n_j\|=1,\qquad b\le k_0=\min(\ell,n_0),\\
 0&\le h_{\iota(j)}(n_j)\le n_j\cdot Y,\qquad
                n_j\cdot u\le z .
 \end{aligned}}                                                     \tag{P7}
\]
Here \(n_j\) denotes the normal of the retained term. We may pad the coefficient array to length \(k\) using \(w_j=0,\ \mu_j=0\) for the extra terms in estimates. The actual conic representation has no zero terms. A single nonzero term would give \(n_j=u\) and \(1\le z\), which is impossible. We retain the **original** \(I\), \(h=q-\ell\), and \(r_I=\max_{i\in I}\beta_i(X)\) throughout.

Set \(M=\sum_j\mu_j\), \(c=zM\), and for every coefficient vector \(\xi\in[-1,1]^k\) put
\[
  S=\sum_j\xi_j w_j,\qquad L=S\cdot u,\qquad T=S-Lu,\qquad
  b_X=\frac{S\cdot X}{u\cdot X},\qquad V=S-b_Xu,\qquad N=\|V\|.
\]
The denominator is at least \(\delta\), since each \(w_j\cdot Y\ge0\). Here \(T\perp u\) and \(V\perp X\). In particular \(N^2=\|T\|^2+(L-b_X)^2\). We have
\[
 \boxed{c\ge1,\qquad |L|\le2c-1,\qquad
              |b_X|\le\max(1,|L|)\le2c-1.}                          \tag{P8}
\]
In fact \(\sum_j w_j\cdot u=1\) and the sum of the positive parts is at most \(c\). Thus the absolute sum is at most \(2c-1\). Moreover
\[
 |S\cdot X|\le u\cdot Y+\delta |L|,\qquad
 u\cdot X=u\cdot Y+\delta.
\]
This proves the bounds even when some actual inequalities have negative deviation at \(X\).

### 2.3. Two signs and exclusion of every retained source

For \(\sigma\in\{+1,-1\}\) define
\[
 a_\sigma=(1+\sigma b_X)_+,\qquad
 \kappa_\sigma=a_{-\sigma}+\sigma(b_X-L)
             =\max(1,\sigma b_X)-\sigma L,\qquad
 s_0=\frac{2c}{\sqrt{1-z^2}} .
\]
The following joint bound controls the angle and the axial offset.
\[
 \boxed{a_\sigma+a_{-\sigma}\le2c,\qquad
                 (\kappa_\sigma)_+ +z\|T\|\le2c .}                   \tag{P9}
\]
The first inequality is (P8). For the second, \(z\|T\|\le zM=c\) suffices when \(\kappa_\sigma\le0\). If \(\sigma b_X>1\), the formula for \(b_X\) and \(\sigma S\cdot Y\le u\cdot Y\) give \(\sigma L\ge\sigma b_X\), so this case is already included. In the remaining positive case,
\[
 \kappa_\sigma=1-\sigma L
    =\sum_j(1-\sigma\xi_j)w_j\cdot u
    \le z\sum_j(1-\sigma\xi_j)\mu_j .
\]
Since \(T\) is the projection onto \(u^\perp\) of \(S+\sigma u\), its norm is at most \(\sum_j(1+\sigma\xi_j)\mu_j\). Addition proves (P9).

For a scale \(s>s_0\) put
\[
 \boxed{\begin{aligned}
 G_\sigma(s)&=\sigma V+(s-a_{-\sigma})u\\
   &=\sigma T+(s-\kappa_\sigma)u\\
   &=\sum_j\big(s-\max(1,\sigma b_X)+\sigma\xi_j\big) w_j,\\
 h_P(G_\sigma(s))&\le G_\sigma(s)\cdot Y,\qquad
 G_\sigma(s)\cdot(X-Y)=\delta(s-\kappa_\sigma)>r_I\|G_\sigma(s)\| .
 \end{aligned}}                                                     \tag{P10}
\]
All coefficients are nonnegative since \(s>s_0\ge1+\max(1,|b_X|)\). Use (P7) on \(P\). For strictness, (P9) implies
\[
 s-\kappa_\sigma>\frac{z\|T\|}{\sqrt{1-z^2}}\ge0 .
\]
Squaring and using \(T\perp u\) yields (P10), including \(T=0\).

For this certificate a source \(i\) **covers** \((\sigma,s)\) for the given \(\xi\) if
\[
                         h_i(G_\sigma(s))\le G_\sigma(s)\cdot Y.
\]
By (U*) at least one source covers it. For \(i\in I\), the point \(Z_i=\Pi_{D_i}X\) satisfies \(\|X-Z_i\|\le r_I\), so (P10) gives \(G_\sigma(s)\cdot Z_i>G_\sigma(s)\cdot Y\). This excludes all of \(I\), including every term removed during shortening. Only the \(h\) external sources remain.

### 2.4. Distance bounds at a covered scale

Let \(A=1+K(R-\delta)/\delta\), and write \(C=A-1\). Thus \(1\le A\le KR/\delta\). Call an external source near if \(y_i=\beta_i(X)/\delta<1\), and far otherwise. For every covering source,
\[
 \boxed{
            s-\kappa_\sigma\le(N+s-a_{-\sigma})y_i,\qquad
            Ny_i\le Cs .}                                          \tag{P11}
\]
The first inequality follows from testing \(G_\sigma(s)\) at \(Z_i\) and \(\|G_\sigma(s)\|\le N+s-a_{-\sigma}\). For the second, if \(Z\in D_i\), then
\[
 \sigma V\cdot(Z-Y)\le(s-a_{-\sigma})u\cdot(Y-Z)
                   \le(s-a_{-\sigma})(R-\delta).
\]
Here \(u\cdot(Y-Z)=u\cdot(X-Z)-\delta\), and both \(X,Z\) lie in \(F\). On \(P\) use the complementary vector
\[
 -\sigma V+a_{-\sigma}u
       =-\sigma S+\max(1,\sigma b_X)u .
\]
It is a nonnegative combination of the same \(w_j\). Consequently
\[
 h_i(\sigma V)+h_P(-\sigma V)
 \le \sigma V\cdot Y+(s-a_{-\sigma})(R-\delta)
     -\sigma V\cdot Y+a_{-\sigma}(R-\delta)
 =s(R-\delta).
\]
Use (S*) at \(X\). Equivalently, one chooses a support minimizer for \(-\sigma V\) from **all** \(q\) sources before applying (S2). When \(N=0\) the second inequality in (P11) holds directly.

There is a far external source because \(\operatorname{dist}(X,P)\ge d\ge\delta\), (U) holds, and \(r_I<\delta\). A near source cannot cover both signs for the same \(\xi\), even at different scales. Adding the two inequalities on that source would give \(u\cdot Z\le u\cdot Y\) for every one of its points, since the two coefficients of \(u\) in the first line of (P10) have positive sum. This would force \(\beta_i(X)\ge\delta\). Thus one of the two signs involves at most \(m=\lfloor(h-1)/2\rfloor\) different near external sources over the whole scale range. This sign may depend on \(\xi\).

## 3. A logarithmic cover and the penalty limit

### 3.1. Closed intervals, including ties

Fix \(\xi\) and the sign just selected. When \(N=0\) the desired bound on \(V\) is immediate. If \(A=1\) and \(N>0\), the second part of (P11) forces every covering source to have \(y_i=0\), while its first part gives \(s-\kappa_\sigma\le0\), impossible for \(s>s_0\). Thus \(A=1\) forces \(N=0\). In what follows \(C>0\) and \(N>0\).

Every covered scale for a near source lies in the interval
\[
     \boxed{J_i=\left[\max\{s_0,Ny_i/C\},
                    \frac{Ny_i+s_0}{1-y_i}\right].}                 \tag{P12}
\]
Indeed (P11) gives \(s(1-y_i)\le Ny_i+\kappa_\sigma-a_{-\sigma}y_i\le Ny_i+s_0\). Omit empty intervals. A zero-distance source gives at most the endpoint \(s_0\) in this enlarged description. All far sources together use only the ray \(J_*=[\max\{s_0,N/C\},\infty)\). Use only the near indices that actually cover the selected sign somewhere, so there are at most \(m\) such intervals. Together with \(J_*\) they cover \(s>s_0\). We may include \(s_0\) by closedness of their finite union, without applying the strict exclusion argument there.

Set \(f(s)=\log(1+N/s)\). For \(s\le t\) in the same \(J_i\) we have \(Ny_i\le Cs\) and \(t-s_0\le(N+t)y_i\). Hence
\[
 \frac Ns\le C\left(1+\frac Nt\right)+\frac{s_0}s\frac Nt,\qquad
 \boxed{1+\frac Ns\le A\left(1+\frac Nt\right).}                      \tag{P13}
\]
This bounds the length of \(f(J_i)\) by \(\log A\), even for a singleton. On \(J_*\) the function is at most \(\log A\) and tends to zero. Taking the closure of the last image covers zero as well. The union of at most \(m+1\) intervals covers \([0,f(s_0)]\), so by subadditivity of interval length
\[
 \boxed{\log(1+N/s_0)\le(m+1)\log A,\qquad
         N\le\frac{2c}{\sqrt{1-z^2}}\big(A^{p-1}-1\big).}             \tag{P14}
\]
The argument works for \(m=0\). It needs neither strict separation between consecutive intervals nor uniqueness of covering sources. The conclusion holds for every coefficient vector in the cube, including the two degenerate cases handled above.

### 3.2. Balanced signs and elimination of the multipliers

Since \(\|T\|\le N\) and \(T\perp u\), we obtain the cube estimate
\[
 \boxed{\left\|\sum_j\xi_j w_j\right\|^2\le
         (2c-1)^2+\frac{4c^2(A^{p-1}-1)^2}{1-z^2}
                       \qquad(\|\xi\|_\infty\le1).}                 \tag{P15}
\]
Pad by zero terms to \(k\) positions. Take uniform signs with exactly \(\lfloor k/2\rfloor\) plus signs. Their pair correlations for unequal indices are \(-\gamma_k\), where \(\gamma_k=1/(k-1)\) for even \(k\) and \(1/k\) for odd \(k\). Indeed the probability of unlike signs is \(2 B_k^{\rm bal}/(k(k-1))\). Thus
\[
 \mathbb E\|S\|^2=(1+\gamma_k)\sum_j\mu_j^2-\gamma_k
            \ge\frac{1+\gamma_k}{k}M^2-\gamma_k ,
 \qquad C_k^2=\frac{4k}{1+\gamma_k}.
\]
In the expectation we used \(\sum_jw_j=u\) and \(\|u\|=1\). As \(c\ge1\),
\((2c-1)^2+\gamma_k<4c^2\). Inserting (P15) and dividing by \(4c^2\) eliminates \(M\), since \(c=zM\). This gives
\[
      \frac{1}{C_k^2z^2}<1+\frac{(A^{p-1}-1)^2}{1-z^2}.
\]
Only **after** this elimination let \(\lambda\to\infty\). With \(z_d=r_I/d\in(0,1)\) and \(A_d=1+K(R-d)/d\) we get
\[
 \boxed{\frac{1}{C_k^2 z_d^2}
       \le1+\frac{(A_d^{p-1}-1)^2}{1-z_d^2}.}                        \tag{R1}
\]
The inequality here is weak. The conic coefficients can depend on \(\lambda\) and need not be bounded. The proof requires no limiting decomposition of the normal cone of a nonpolyhedral intersection.

### 3.3. The diameter endpoint and strictness

A useful endpoint observation is
\[
 \boxed{n_0\ge2,\ X\in F,\ X\ne0
                \quad\Longrightarrow\quad
                \operatorname{dist}(X,P)<R.}                       \tag{R2}
\]
Suppose instead that the distance equals \(R\). Every point of \(P\) is then at distance \(R\) from \(X\). Two distinct points would have a midpoint at smaller distance by the squared norm identity, so \(P=\{0\}\). Choose a unit \(v\perp X\), possible in the actual dimension, and put \(e=X/\|X\|\). By (U*) the support in \(v+\varepsilon e\) is zero for at least one source for every \(\varepsilon>0\). Along a sequence \(\varepsilon\downarrow0\) we may fix that index \(i\) by finiteness. Continuity gives \(h_i(v)=0\). By (S*) at \(X\) we have \(\beta_i(X)=0\), so \(X\in D_i\). This contradicts \((v+\varepsilon e)\cdot X>0\) at the selected positive parameters. This argument uses an actual perpendicular unit vector. The dimension-one case was treated separately.

Set \(D=(KR/d)^{p-1}\). We have \(D>1\) by (R2) in the remaining case, and \(A_d^{p-1}\le D\). If \(z_d\le1/(C_kD)\), then \(z_d^2\le1/(4D^2)<2/(D+1)\), whence
\[
      1+\frac{(A_d^{p-1}-1)^2}{1-z_d^2}
         \le1+\frac{(D-1)^2}{1-z_d^2}<D^2
         \le\frac{1}{C_k^2z_d^2}.
\]
This contradicts (R1). Thus \(z_d>1/(C_kD)\), which proves strict (P1). One can pad to \(k_0\) in place of \(k\) for the pointwise version. The treatment of \(d=r_I\) avoids any division by \(1-z_d^2\). \(\square\)

## 4. A sharp construction in the plane

### 4.1. Slopes indexed by the omitted count

Initially take \(R=1\), with the given \(K\ge1\). Choose \(0<t\le1/64\) and put
\[
  H_0=1-3t,\quad H=1-4t,\quad
  T_*=\frac{t}{K H(1-8t)},\quad
  b_0=\tfrac12 T_*^{m+1},\quad
  b_j=T_*^{m+1-j}\ (1\le j\le m),\quad a_j=b_{\max(j-1,0)} .
\]
In this section \(a_j,b_j\) are positive slopes. In particular \(a_0=b_0\), \(T_*<1\), and for \(m=0\) the last slope is \(b_m=T_*/2\).

In coordinates \((x,y)\) take \(X=(t,0)\), common point zero, and
\[
 F=\operatorname{conv}\big(\{(-H_0,0)\}\cup([-H,t]\times[-2t,2t])\big).
\]
For \(-H_0\le x\le-H\) the vertical interval is \(|y|\le2(H_0+x)\). To its right up to \(x=t\) the interval is \(|y|\le2t\). The squared diameter is at most \((1-2t)^2+16t^2\le1\). Every point has norm at most \(H_0\), by checking the vertices using \(H^2+4t^2\le H_0^2\) and \(5t^2\le H_0^2\).

For \(0\le j\le m\) and \(\sigma=\pm1\) set
\[
 D_{j,\sigma}=F\cap\{a_jx+\sigma y\le0,\ b_jx+\sigma y\le0\},\qquad
 D_*=F\cap\{|y|\le-b_m x\}.
\]
The retained pair is \(D_{0,+},D_{0,-}\). The other \(2m+1\) sources are external, meaning that they lie outside the index set \(I\). The pair intersection and the full intersection of these sets both equal
\[
                        P=F\cap\{|y|\le-b_0x\}.
\]
Indeed this wedge forces \(x\le0\), where every larger slope relaxes the corresponding cap. Each one-sided set contains points with \(x=t\). On this vertical line its interval for \(\sigma y\) is \([-2t,-b_j t]\). The slopes are distinct and \(D_*\) has no point with positive \(x\), so these \(2m+3\) sets are distinct.

For the prescribed counts add \(\ell-2\) retained sources and, if \(h\) is even, one external source. Use distinct parameters \(0<\lambda<1\) and the sets
\[
                       (1-\lambda)D_{0,+}+\lambda F .
\]
Each contains \(D_{0,+}\) and is contained in \(F\). On \(x=t\) the upper endpoint for \(y\) equals \(-(1-\lambda)b_0t+2\lambda t\), strictly between \(-b_0t\) and \(2t\). These markers distinguish the additional sets from one another and from the original ones. The count is now \(q=\ell+h\), since \(h\) is either \(2m+1\) or \(2m+2\). Both the retained intersection and the full intersection remain \(P\).

### 4.2. All support directions

We check (U*) for the entire family. If the second component of a functional is nonzero, scale the functional to \(\alpha x+\sigma y\). When \(\alpha\le b_0\), use \(D_{0,\sigma}\). On \(x\le0\) its endpoint in the maximizing vertical direction agrees with that of \(P\). On \(x\ge0\) the objective is at most \((\alpha-b_0)x\le0\), and \(0\in P\). On \(a_j\le\alpha\le b_j\), \(1\le j\le m\), use \(D_{j,\sigma}\). The two bounds for \(x\le0\) and \(x\ge0\) are respectively \((\alpha-a_j)x\le0\) and \((\alpha-b_j)x\le0\). The common support value is zero. For \(\alpha\ge b_m\), use \(D_*\) and \((\alpha-b_m)x\le0\). These closed ranges cover the line, including \(m=0\). For a horizontal functional use the common left endpoint for a negative coefficient and \(D_*\) for a positive one. The zero functional costs zero. Containment of \(P\) preserves each supporting minimum after the extra sources have been added. This proves (U).

### 4.3. Every section, with its prescribed constant

Write \(v=(a,b)\) for a unit vector perpendicular to \(Z=(x,y)\in F\), and \(W_i=h_i(v)+h_P(-v)\). The segment \([-H_0,0]\times\{0\}\) is common. At \(x=-H\) the two points of height \(\pm H a_j\) belong to \(D_{j,\sigma}\), and the two of height \(\pm H b_0\) belong to \(P\). For \(D_*\) use \(b_m\) instead of \(a_j\). They lie in \(F\) since \(H T_*=t/(K(1-8t))\le2t\). Denote by \(l_i\) the slope \(a_j\) or \(b_m\), respectively. Then
\[
               W_i\ge\max\{H_0|a|,H(l_i+b_0)|b|\}.
\]
The second bound follows by evaluating the two supports at the same first coordinate, so the axial terms cancel.

For \(x\le0\), the point \((x,0)\in P\) gives \(\beta_i(Z)\le |y|=\|Z\||a|\le H_0|a|\), also valid at \(Z=0\). For \(x>0\), use \((x,-\sigma b_jx)\) in the one-sided source and the origin for \(D_*\). Thus
\[
 \beta_i(Z)\le |y|+t\,b_j
   \quad\text{or}\quad \beta_i(Z)\le |y|+t,\qquad |y|\le\sqrt5\,t |a|.
\]
In both cases the second term is at most
\(D_i'=KH(1-8t)(l_i+b_0)\).
For \(j=0\) use \(T_*\le2\). For \(j=1\) use \(T_* b_1=2b_0\), and for \(j\ge2\) use \(T_* b_j=b_{j-1}\). For \(D_*\) use \(b_m+b_0\ge T_*\), including equality for \(m=0\). Also \(D_i'\le 2t\). The remaining coefficient satisfies the **lower bound**
\[
 \boxed{8t K H_0-D_i'\ \ge\ (6-24t)t\ \ge\sqrt5\,t,\qquad
                 \beta_i(Z)\le K W_i .}                            \tag{P16}
\]
Indeed, since \(1\le|a|+|b|\),
\[
 |y|+D_i'\le(\sqrt5\,t+D_i')|a|+D_i'|b|
 \le K\big(8tH_0|a|+(1-8t)H(l_i+b_0)|b|\big)\le KW_i .
\]
The added sources contain \(D_{0,+}\), which can only decrease the distance and can only increase the first support. Hence (S*) holds for every source, proving all repeated and distinct tests, including arbitrary simultaneous lists as in Section 1.1.

### 4.4. Exact distances and asymptotics

The retained intersection lies in \(x\le0\) and contains zero, so zero is the nearest point to \(X\). For each retained one-sided set the perpendicular foot
\[
              \left(\frac{t}{1+b_0^2},
                       \frac{-\sigma t b_0}{1+b_0^2}\right)
\]
on its bounding line lies in \(F\). Each added retained source is at least as close as \(D_{0,+}\). On dilating the entire example by \(R\), both distances and all supports scale by \(R\), and the constants in (U) and (S2) are preserved. We obtain
\[
 \boxed{\begin{aligned}
   d&=Rt,\qquad r_I=\frac{Rt b_0}{\sqrt{1+b_0^2}},\\
   \frac{d^p}{(KR)^{p-1}r_I}
      &=2\big[(1-4t)(1-8t)\big]^{p-1}\sqrt{1+b_0^2}
                         \longrightarrow 2 .
 \end{aligned}}                                                     \tag{P17}
\]
The limit holds for fixed parameters as \(t\downarrow0\). The continuous function \(r_I(t)\) extends by zero at zero and is positive for \(t>0\). It realizes each sufficiently small positive \(r\) by the intermediate value theorem. Every such choice of \(t\) tends to zero with \(r\), by positivity on compact intervals away from zero. Thus (P17) gives the lower side of both limiting statements with coefficient two. It also excludes every exponent greater than \(1/p\), completing (P2) by (P1). Two dimensions suffice no matter how many unused or additional retained sources are required.

## 5. A bounded simplex section in dimension \(k\)

This construction works for every \(h\ge1\) with \(2\le\ell<q,\ n\ge2\). It gives the leading coefficient for \(h=1,2\), supplies the second scale in (P5), and distinguishes finite-scale and limiting constants. We use a truncation to keep the diameter under control also for large \(k\) at a fixed \(t\).

### 5.1. The common body

Work in \(\mathbb R\oplus L_0\) where \(L_0=\mathbf1^\perp\subseteq\mathbb R^k\), with orthogonal projector \(\pi\) onto \(L_0\). The actual dimension is \(k\). Write \(e_j\) for coordinate vectors and take
\[
 0<t\le1/8,\quad H=1-2t,\quad w=\frac{t(1+2t)}{K},\quad
 a=\frac{w\sqrt{B_k^{\rm bal}}}{k^{3/2}},\qquad
 Q=\{y\in L_0:\|y\|\le w,\ y_j\le a\ \text{for every }j\}.
\]
Put \(D=\operatorname{conv}(\{0\}\cup(\{-H\}\times Q))\), \(X=(t,0)\).

For any unit \(y\in L_0\) write \(y=y^+-y^-\) with nonnegative disjoint parts and \(s=\sum_j y_j^+=\sum_j y_j^-\). If there are \(j\) strictly positive coordinates, Cauchy–Schwarz gives \(1\ge s^2(1/j+1/(k-j))\), hence \(s^2\le B_k^{\rm bal}/k\). The two vectors
\[
                          -w\pi y^+,\qquad -w\pi y^-
\]
have norm at most \(w\) and every coordinate is at most \(ws/k\le a\). They belong to \(Q\) and their difference in the appropriate order is \(w y\). In particular \(Q-Q\) contains the radius-\(w\) ball in \(L_0\). By this fact and the axial segment in \(D\), for every \((\alpha,y)\)
\[
 W_D(\alpha,y)\ge\max(H|\alpha|,w\|y\|)
             \ge (t/K)\|(\alpha,y)\|.
\]
For the last inequality use \(t^2/(K^2 H^2)+(1+2t)^{-2}\le1\), which follows from \(H\ge3/4\), \(t\le1/8\) and \(1-(1+2t)^{-2}=4t(1+t)/(1+2t)^2\).

### 5.2. Projection points and the two counts

Set \(g=1-1/k\), \(\alpha=a/H\), \(b^2=\alpha^2+g\), and
\[
    N_j=(\alpha,\pi e_j),\qquad
    X_j=X-\frac{t\alpha}{b^2}N_j
       =\left(\frac{tg}{b^2},-\frac{t\alpha}{b^2}\pi e_j\right)
                       \qquad(1\le j\le k).
\]
We have \(N_j\cdot X_j=0\), \(N_j\cdot X_i=t\alpha(1+1/(kb^2)-\alpha^2/b^2)=t\alpha/b^2>0\) for \(i\ne j\), and \(\|X_j\|^2=t^2g/b^2<t^2\). For a base point of \(D\), \(N_j\cdot(-H,y)=-a+y_j\le0\). Take
\[
 F=\operatorname{conv}(D\cup\{X,X_1,\ldots,X_k\}),\qquad
 D_j=\operatorname{conv}(D\cup\{X_j\})\quad(1\le j\le k).
\]
Each \(D_j\) has the genuine support \(N_j\cdot Z\le0\), and \(X_j\) is the exact projector of \(X\) on \(D_j\). The \(D_j\) are distinct. The inequalities at a point \((x,y)\) common to these \(k\) sets sum to \(k\alpha x\le0\), so the distance to their intersection equals \(t\), attained at zero.

Use these \(k\) sources in \(I\), and include \(D\) itself as one external source. Fill the other \(\ell-k\) retained and \(h-1\) external places in the family by distinct sets \((1-\lambda)D_1+\lambda F\), \(0<\lambda<1\). The maximum first coordinates of these sets are \((1-\lambda)tg/b^2+\lambda t\), strictly between \(tg/b^2\) and \(t\). This verifies distinctness and the counts. Each added set contains \(D_1\) and all sources contain \(D\). The full intersection is \(D\), a source in its own right, so (U) holds. Neither retained distance changes on padding.

For the diameter, \(H^2+w^2\le(1-t)^2\) follows from \(2t-3t^2\ge t^2(1+2t)^2\). The base diameter is at most \(2w\le1\). All the points \(0,X,X_j\) have norm at most \(t\). These bounds and convexity give \(\operatorname{diam}F\le1\). Convexity of distance to \(D\) also gives \(\beta_i(Z)\le\operatorname{dist}(Z,D)\le t\) on \(F\). Every two-position cost is at least \(W_D(v)\ge t/K\) for a unit \(v\), which proves (S2) even without the perpendicularity restriction. The full list version follows as before.

### 5.3. The exact ratio

After dilation by \(R\),
\[
 \boxed{\begin{aligned}
 d&=Rt,\qquad r_I=\frac{Rt\alpha}{\sqrt{\alpha^2+g}},\\
 \left(\frac{d^2}{KRr_I}\right)^2
     &=\frac{t^2}{K^2}
         + C_k^2\left(\frac{1-2t}{1+2t}\right)^2 .
 \end{aligned}}                                                     \tag{P18}
\]
Indeed \(g k^3/B_k^{\rm bal}=C_k^2\). The same radius-continuity argument as for (P17) applies. For \(h=1,2\) we have \(p=2\), so (P1) and (P18) prove (P3) and (P4) in these cases. The finite-scale coefficient \(C_k\) is then optimal as a supremum, though never attained at positive distance. When \(k=2\), (P1) and (P17) already give the optimal coefficient two for every \(h\).

For a finite-scale check take \(q=259,\ \ell=n=k=256,\ h=3,\ K=R=1,\ t=1/8\). The use of \(Q\) with its norm bound is essential for the diameter verification at these parameters. Since \(p=3\) and \(C_k^2=1020\),
\[
  \boxed{\left(\frac{d^3}{B_I(X)}\right)^2
       =\frac{1}{64}\left(\frac1{64}+1020\frac9{25}\right)
       =\frac{117509}{20480}>4 .}
\]
Thus a universal finite-scale substitution of two for \(C_k\) fails. The leading coefficient in (P3) is a small-radius assertion with the counts fixed.

## 6. The limiting rank when at least three sources are omitted

### 6.1. A sequence of certificates

Fix \(q,\ell,n,K,R\) with \(h\ge3\), so \(m\ge1\). Consider any sequence with \(r_I>0\) tending to zero. By (P1), \(d\to0\) and the ratios \(d^p/((KR)^{p-1}r_I)\) are bounded. It suffices to bound a positive subsequential limit \(\rho\) of these ratios. If \(d=r_I\) along a further subsequence then the limit is zero. In fact \(r_I/d\to0\) whenever \(\rho>0\).

For each instance choose a penalty parameter large enough that \(\delta>r_I\) and \(\delta/d\to1\) along the sequence, for example with relative error at most the reciprocal of its index from the second term on. Keep all the instance-dependent notation of Sections 2–3. Then
\[
 A\longrightarrow\infty,\qquad
 z\longrightarrow0,\qquad zA^{m+1}\longrightarrow 1/\rho,\qquad
 M\ge1/z\longrightarrow\infty .
\]
Indeed \(A/(KR/\delta)\to1\). By passing to a subsequence we may keep the actual dimension fixed, identify its Euclidean spaces by isometries, label the retained and omitted sets consistently, and take \(u\) and each \(w_j/M\) to limits \(u_\infty\) and \(b_j\). This is a compactness argument in finitely many coordinates. All section tests have already taken place in the original spaces.

Use the limiting linear map \(T_\infty:\mathbb R^k\to E\) with columns \(b_j\). The signed bound (P8) and \(c/M=z\) imply uniform convergence on the coefficient cube of \(S/M,T/M,V/M\) to \(T_\infty\xi\). We have
\[
 \boxed{\begin{gathered}
     \sum_j b_j=0,\qquad \sum_j\|b_j\|=1,\qquad
     \operatorname{im}T_\infty\subseteq u_\infty^\perp ,\\
     \|T_\infty\xi\|\le2/\rho\qquad(\|\xi\|_\infty\le1).
 \end{gathered}}                                                    \tag{P19}
\]
The last line follows from (P14) after division by \(M\). In particular the rank \(a=\operatorname{rank}T_\infty\) is positive. In rank one, choose signs to align all nonzero columns. The resulting norm is one, so already \(\rho\le2\).

### 6.2. How many external sources are needed at each scale

Choose a fixed \(a\)-dimensional subspace \(U_0\subseteq\mathbb R^k\) complementary to \(\ker T_\infty\). On the **entire** sphere
\(\mathcal S_{U_0}=\{\xi\in U_0:\|\xi\|_\infty=1\}\)
we have \(\eta M\le N\le2M\) for some \(\eta>0\) and all sufficiently late instances. This follows by compactness and the uniform convergence in Section 6.1. The sphere can contain coefficients with absolute values strictly between zero and one. This is why (P7)–(P15) used the whole cube.

At an instance take the \(m\) scales
\[
 s_j=c A^{j-1+j/(m+1)},\qquad 1\le j\le m .
\]
Each exceeds \(s_0\) eventually. For each \(j\) form \(\mathcal C_j\) as the **union** of all external indices covering \((\sigma,s_j)\) for at least one \(\xi\in\mathcal S_{U_0}\) and at least one of the two signs. The union is taken anew at this instance. Whenever \(i\in\mathcal C_j\), (P9) and (P11) imply
\[
 \boxed{\frac{s_j-2c}{2M+s_j}\le y_i
       \le\frac{(A-1)s_j}{\eta M},\qquad |\mathcal C_j|\ge a+1.}       \tag{P20}
\]
We prove the count next. First, the bands are eventually disjoint and consist entirely of near values. Indeed \(s_1/c\to\infty\),
\(s_{j+1}/s_j=A^{1+1/(m+1)}\), and
\(A s_m/M=z A^{m+m/(m+1)}\to0\). The upper endpoint for \(j\) divided by the lower endpoint for \(j+1\) tends to zero. These estimates are uniform on the chosen sphere and for both signs.

For the cardinality, suppose that \(|\mathcal C_j|\le a\). For every candidate except possibly one impose on \(\xi\in U_0\) the linear equation
\[
                         V(\xi)\cdot(X-Z_i)=0,\qquad
                         Z_i=\Pi_{D_i}X .
\]
The map \(V\) is linear at this instance. There are at most \(a-1\) equations. A nonzero solution can be normalized in the infinity norm to lie on \(\mathcal S_{U_0}\). For each blocked candidate the projection test for coverage would give
\[
    s_j-2c\le s_j-\kappa_\sigma
       \le(s_j-a_{-\sigma})y_i\le s_j y_i .
\]
This is impossible uniformly, since \(2c/s_j\to0\) and all the bands have upper endpoint tending to zero. The last candidate, if present, cannot cover both signs because it is near. The two signs nevertheless each need a covering source. An empty union is already impossible. This proves (P20). Selecting candidates for only one fixed coefficient vector before taking a kernel would not justify this argument.

There are at most \(h-1\) near external indices, because a far external index is always present. The disjoint bands give
\[
 \boxed{m(a+1)\le h-1,\qquad
        a=1\ \text{or}\ (h,m,a)=(4,1,2).}                            \tag{P21}
\]
To verify the alternatives, \(h=2m+1\) or \(2m+2\), and \(m\ge1\). Rank at least two requires \(3m\le 2m+1\), which leaves only \(m=1,h=4\). Rank at least three is then excluded.

## 7. The exceptional triangle

Assume \(h=4,\ m=1,\ a=2\) along the sequence of Section 6. Let \(\mathcal L=\operatorname{im}T_\infty\), a Euclidean plane. The set \(Z=T_\infty([-1,1]^k)\subseteq\mathcal L\) is a centrally symmetric compact convex polygon containing zero in its relative interior. The following argument uses support and radial functions of \(Z\) in this plane.

### 7.1. Three near external sources and two tests at different scales

By (P20) there are **three near external sources** and one far external source. Pass to a subsequence and label the three near ones \(1,2,3\) locally. The retained sources are separate from these three. We have \(y_i=o(1)\) for all three. We use two additional scales
\[
                s_{\rm lo}=s_0+c/A,\qquad s_{\rm hi}=N/A .
\]
The high scale depends on the coefficient vector. For every fixed \(\xi\) in the cube with \(T_\infty\xi\ne0\), \(s_{\rm hi}/c\to\infty\), since \(zA^2\to1/\rho\) and \(N/M\to\|T_\infty\xi\|>0\). This also holds uniformly on \(\mathcal S_{U_0}\). Both scales lie strictly above \(s_0\) eventually.

At the low scale, for \(\xi\in\mathcal S_{U_0}\) a covering source has
\(y_i\le (A-1)s_{\rm lo}/(\eta M)=O(1/A)\).
All three near sources occur in the union over this sphere and both signs. For a direct proof, if there were at most two candidates, exclude one of them by imposing the single linear equation
\[
                       S(\xi)\cdot(Z_i-Y)=0
                       \quad\text{on } U_0 .
\]
Normalize a nonzero solution to \(\|\xi\|_\infty=1\). Since \(u\cdot(Z_i-Y)\ge\delta(1-y_i)>0\) and \(s_{\rm lo}>\max(1,\sigma b_X)\), the last representation in (P10) gives \(G_\sigma(s_{\rm lo})\cdot(Z_i-Y)>0\) for either sign. The surviving near candidate cannot cover both. If there is only one candidate this last observation already suffices. This argument works even though \(s_{\rm lo}/c\) tends to two. Consequently all three vectors
\[
                    p_i^{(\lambda)}=A(X-Z_i)/\delta
\]
are bounded in the actual spaces identified above. Along a common subsequence take limits \(\widetilde p_i\) and write \(p_i\) for their orthogonal projections on \(\mathcal L\). The superscript labels the chosen certificates along the sequence. The projection can only decrease the lengths and preserves products with vectors in \(\mathcal L\).

For any fixed \(\xi\) in the cube with \(v=T_\infty\xi\ne0\), at the high scale a covering external source satisfies \(y_i\le(A-1)/A<1\) by (P11). Thus it is one of the same three. At either scale \(s\) coverage implies
\[
  \sigma\frac{V}{N}\cdot p_i^{(\lambda)}
       \ge\frac A N\big(s-\kappa_\sigma-(s-a_{-\sigma})y_i\big).
\]
At \(s=N/A\) the right side is \(1-o(1)\), since \(Ac/N\to0\) and \(y_i=o(1)\). At \(s=s_0+c/A\) it is at least \(-o(1)\). For this low scale (P11) also gives
\[
         \frac NM\|p_i^{(\lambda)}\|\le
         \frac{A(A-1)}{M}(s_0+c/A)
       = zA(A-1)\left(\frac{2}{\sqrt{1-z^2}}+\frac1A\right)
          \longrightarrow 2/\rho .
\]
In particular the low-scale covering sources are near for this fixed \(\xi\), even outside \(\mathcal S_{U_0}\), and the two signs must use distinct indices.

For each such fixed \(\xi\) we can take a further subsequence keeping the finitely many covering indices constant. The limits \(T_\infty,\widetilde p_i\) have already been fixed and do not change. Thus for **every** \(v=T_\infty\xi\ne0\) in \(Z\), with \(w=v/\|v\|\), we have
\[
 \boxed{\begin{aligned}
      &\max_i p_i\cdot w\ge1,\qquad
                 \overline B_{\mathcal L}(0,1)\subseteq
                               \operatorname{conv}\{p_1,p_2,p_3\},\\
      &\exists\, i_+\ne i_-\ \text{among }1,2,3\ \text{such that}\\
      &\qquad \sigma p_{i_\sigma}\cdot w\ge0,\qquad
              \|v\|\|p_{i_\sigma}\|\le 2/\rho
                                  \quad(\sigma=\pm1).
 \end{aligned}}                                                     \tag{P22}
\]
Indeed every unit \(w\) occurs because \(Z\) contains a neighborhood of zero in \(\mathcal L\). The support comparison in all these directions is equivalent to disk containment by finite-dimensional separation. The indices in the second line come from the low scale and need not equal any of the high-scale indices.

### 7.2. From a short radius to a support bound

The triangle in (P22) contains the unit disk. Order its reciprocal vertex lengths as
\[
                 a_1=1/\|p_1\|\ge a_2=1/\|p_2\|\ge a_3=1/\|p_3\| .
\]
The three vertices are genuine and \(0<a_i<1\). In fact, the two edges incident to a vertex of norm at most one would both have to be supporting tangents of the disk at that vertex, impossible for distinct incident lines. The origin lies in the interior. The cyclic angular gap between adjacent vertex rays is at most
\(\arccos a_i+\arccos a_j\), by taking the outward normal of their side, whose support is at least one. Summing the three gaps gives
\[
                       \sum_i\arcsin a_i\le\pi/2.
\]
In particular \(a_3\le1-2a_2^2\) because \(2\arcsin a_2+\arcsin a_3\le\pi/2\). If \(a_2\le1/2\) then \(a_2+a_3\le1\). Otherwise \(a_2+a_3\le a_2+1-2a_2^2<1\).

The two distinct indices in (P22) imply \(\|v\|\le2a_2/\rho\) throughout \(Z\). Take a unit \(w_0\) having strictly negative products with \(p_1,p_2\). These rays are linearly independent because zero is interior to the triangle, so we may first prescribe both products to be \(-1\) and then normalize. At the positive radial endpoint \(v_0=r_Z(w_0)w_0\) of \(Z\), only \(p_3\) can supply the low-scale positive sign. Hence \(r_Z(w_0)\le2a_3/\rho\).

Take a supporting line of \(Z\) **at that endpoint**, with outward unit normal \(\nu\) in \(\mathcal L\). The support in direction \(\nu\) is \(\nu\cdot v_0\le r_Z(w_0)\), and the width in this direction is twice that support by symmetry. A short radius alone does not bound the support in the radial direction. For an orthogonal unit \(\nu'\in\mathcal L\) use the global radius bound. Since \(h_Z(y)=\sum_j|y\cdot b_j|\), we conclude
\[
 \boxed{1=\sum_j\|b_j\|\le h_Z(\nu)+h_Z(\nu')
                \le \frac{2(a_2+a_3)}{\rho}\le\frac2\rho .}           \tag{P23}
\]
This proves the required limiting upper bound in the exceptional case as well.

### 7.3. A quantitative gap in the exceptional rank

For the rank-two alternative alone one can improve this to
\[
                    \boxed{\rho\le11/6.}                           \tag{R3}
\]
The average of \(h_Z\) over the unit circle is \(2\sum_j\|b_j\|/\pi=2/\pi\), by integration of \(|\cos|\). Thus \(\rho\le\pi a_2\). When \(a_2\le7/12\) this gives \(\rho<11/6\) using \(\pi<22/7\), which also follows by integrating \(x^4(1-x)^4/(1+x^2)\) from zero to one to obtain \(22/7-\pi>0\). When \(a_2>7/12\), (P23) and the decreasing function \(x+1-2x^2\) on this range give
\[
           \rho\le2(a_2+1-2a_2^2)\le65/36<11/6 .
\]
This gap concerns a rank-two limit of the normalized coefficients at \(h=4\). The rank-one alternative attains the larger leading value two.

Every positive subsequential limit for \(h\ge3\) is therefore at most two. This proves the upper bound in (P4) by the sequential characterization of a limsup, including nonattained suprema by approximation. The pointwise bound for all sufficiently small positive \(r_I\le r\) gives the corresponding upper bound for (P3). Zero errors give zero distance. The lower construction (P17) realizes all sufficiently small radii. Together with Section 5 for \(h=1,2\), this completes Theorem 2. \(\square\)

## 8. A bound that allows the counts to vary

The compactness argument of Section 6 uses a fixed finite coefficient array. For (P5) we use a different estimate that controls the effect of the codimension of a subspace of coefficients.

### 8.1. A linear algebra lemma

Let \(W:\mathbb R^k\to E\) be linear, with the infinity norm on \(\mathbb R^k\). Define
\[
 L=\sup_{\|\xi\|_\infty\le1}\|W\xi\|,\qquad
 L_0=\sup_{\xi\in H,\ \|\xi\|_\infty\le1}\|W\xi\|,
\]
where \(H\subseteq\mathbb R^k\) is a linear subspace of codimension \(b\). Then
\[
 \boxed{\sum_{j=1}^k\|We_j\|
          \le 2\sqrt k\, L_0+(b+b^{3/2})L .}                        \tag{P24}
\]

**Proof.** If \(b=0\), uniform independent signs give \(\sum_j\|We_j\|^2\le L_0^2\), which suffices. For \(b\ge1\) take a basis of the quotient \(\mathbb R^k/H\) in its closed unit ball maximizing the absolute determinant in any fixed coordinates. Compactness and full dimension give a positive maximum. Its coordinate functionals have norm at most one by replacement of one basis vector in the determinant. Lift the basis to \(x_1,\ldots,x_b\) in the original cube, possible by compactness, and pull the coordinate functionals back to \(f_1,\ldots,f_b\). They vanish on \(H\) and \(\sum_j|f_i(e_j)|\le1\). The linear map
\[
                      P_0\xi=\sum_{i=1}^b f_i(\xi)x_i
\]
has \((1-P_0)\xi\in H\). Let \(J\) consist of coordinates \(j\) for which some \(|f_i(e_j)|>b^{-2}\). Then \(|J|\le b^3\). By independent signs and Cauchy–Schwarz,
\[
                  \sum_{j\in J}\|We_j\|\le b^{3/2}L.
\]
Put independent symmetric signs on the coordinates outside \(J\), and zeros on \(J\), to obtain a random vector \(\xi\). We have
\[
 \mathbb E\|P_0\xi\|_\infty^2
    \le b\sum_{i=1}^b\sum_{j\notin J}|f_i(e_j)|^2\le1.
\]
Thus \(\mathbb E\|(1-P_0)\xi\|_\infty^2\le4\). Expanding the squared Euclidean norm and averaging gives
\[
   \sum_{j\notin J}\|W(1-P_0)e_j\|^2
       =\mathbb E\|W(1-P_0)\xi\|^2\le4L_0^2.
\]
Finally \(\sum_j\|WP_0e_j\|\le\sum_i\|Wx_i\|\sum_j|f_i(e_j)|\le bL\). Sum the three bounds, using Cauchy–Schwarz for the \(1-P_0\) terms. \(\square\)

### 8.2. Excluding near external sources on a subspace

Return to a fixed certificate and set \(W\xi=S(\xi)=\sum_j\xi_jw_j\). The subspace for (P24) is now
\[
 H=\{\xi:S(\xi)\cdot(Z_i-Y)=0
       \text{ for every near external }i\},\qquad Z_i=\Pi_{D_i}X .
\]
Its codimension \(b\) is at most \(h-1\). For \(\xi\in H\cap[-1,1]^k\), the positivity argument in Section 7.1 excludes every near external index at all \(s>s_0\), since \(u\cdot(Z_i-Y)\ge\delta(1-y_i)>0\). Retained indices are already excluded by (P10). A far source must cover, and (P11) gives \(N\le (A-1)s_0\) by decreasing \(s\) to \(s_0\). This reasoning is finite-dimensional at a single instance and needs no limiting rank assertion.

If \(0<z\le1/2\), (P15) and this subspace bound imply
\[
  L\le\frac4{\sqrt3}c A^{p-1},\qquad
  L_0\le\frac4{\sqrt3}c A .
\]
Indeed for \(D\ge1\), \(1+(D-1)^2/(1-z^2)\le(4/3)D^2\). Apply (P24), use \(M=\sum_j\|w_j\|\) and \(c=zM\), and cancel \(M>0\). This yields
\[
 \boxed{1\le\frac4{\sqrt3}\,z
       \big[2\sqrt{k}\, A+(b+b^{3/2})A^{p-1}\big],\qquad
              0\le b\le h-1\le 2p-3.}                              \tag{P25}
\]
Here \(b\) is a codimension, independent of the use of \(b\) for the number of terms in (P7).

### 8.3. Uniform upper estimate

We give the details of the numerical constants. For integers \(p\ge2\) and \(0\le b\le2p-3\),
\[
     (b+b^{3/2})^2\le2b^2+2b^3\le3\cdot16^p/64 .
\]
It suffices to take \(b=2p-3\). At \(p=2,3\) the respective comparisons are \(4\le12\) and \(72\le192\). For \(b\ge3\) the ratio on increasing \(b\) to \(b+2\) is at most \((5/3)^3<16\). This proves the integer bound.

If \(r_I\ge d/2\), then \(d^2\le2Rr_I\) directly. Otherwise choose large penalties so \(0<z\le1/2\). In (P25) one may bound \(b\) by \(h-1\) independently of the penalty and use \(A\le KR/\delta\). If both
\[
             \delta>4 k^{1/4}\sqrt{KRr_I},\qquad
             \delta>4((KR)^{p-1}r_I)^{1/p}
\]
held, then \(zA<1/(16\sqrt{k})\) and \(zA^{p-1}<4^{-p}\). The right side of (P25) would be at most
\[
               \frac4{\sqrt3}\left(\frac18+\frac{\sqrt3}{8}\right)<1 .
\]
Therefore \(\delta\) is at most the larger of the two thresholds. Let \(\delta\to d\), use \(d\le R\) and \(r_I\le r\), and take the class supremum. This proves the upper bound in (P5).

### 8.4. Uniform lower estimate

For \(r>0\) in the plane take \(t=\min(1,H_p/R)/64\). Then \((1-4t)(1-8t)\ge1/2\), and (P17) gives
\[
        r_I\le\frac{R\,2^{p-1}t^p}{2K^{p-1}}\le r,\qquad
        d=\min(R,H_p)/64.
\]
In Section 5 take \(t=\min(1,H_k'/R)/64\). The exact formula (P18), \(C_k^2\ge2k\), and \((1-2t)/(1+2t)\ge3/5\) give
\[
        r_I^2\le\frac{2R^2t^4}{K^2 k}\le r^2,\qquad
        d=\min(R,H_k')/64.
\]
Both examples have the specified numbers of retained and omitted sources, and their actual dimensions are permitted. Taking the larger lower bound proves (P5), also valid at \(r=0\) by closedness. \(\square\)

The restriction on the counts matters. With \(K=R=1,\ell=n=2\), taking \(p\to\infty\) and \(r=2^{-p}\) keeps \(H_p=1/2\). With \(h=1,\ell=n=k\to\infty\) and \(r=k^{-1/2}\), one has \(H_k'=1\). Neither regime has a modulus tending to zero uniformly over the indicated choices. By contrast, increasing \(\ell\) with \(h,n\) bounded leaves both \(p\) and \(k\) bounded. The comparison concerns finite families at each index. It asserts no result for an infinite collection with unattained support infima.

## 9. Checks, limits of the conclusions and review record

### 9.1. Finite checks

The following are arithmetic and geometric checks, separate from the proofs. The nine calculation blocks retained from the original proposal and its subsequent self-check were run again in memory during preparation of this text. They use integer and rational arithmetic, including a strict rational upper enclosure of a square root in the projection tests. Counts describe the particular computations and may overlap.

| Check | Cases or comparisons |
|---|---:|
| Signed combinations in the initial two-normal model | 20,700 |
| Among them, a negative axial deviation | 7,200 |
| Initial limiting and interval-recursion checks | 450 and 450 |
| Planar instances and padding counts | 60 and 180 |
| Planar supporting cones and sampled perpendicular tests | 792 and 10,824 |
| Original simplex and preliminary truncated-base parameter checks | 702 and 702 |
| Original rational triangles with reciprocal-length tests | 3,248 |
| Quadratic penalty models, of which \(r_I<\delta\) | 480, of which 448 |
| Cube combinations and signed exclusions in those models | 11,200 and 22,400 |
| Near intervals, including singleton intervals and far-endpoint ties | 612, including 61 and 28 |
| Interval lists, of which the enlarged intervals covered the range | 36,541, of which 23,271 |
| Centered vectors for the bounded base, of which the cap was tight | 19,500, of which 540 |
| Bounded-base parameter combinations | 1,300 |
| Separated bands and exact kernel vectors | 252 and 864 |
| Blocked sign and scale checks | 6,048 |
| Integer triples examined, of which triangles contained the unit disk | 82,160, of which 3,284 |
| Among the latter, a tangent edge | 660 |
| Rational checks of the split in (R3) | 8,128 |

Further checks during the English reconstruction covered 160 bounded-base ratios, 1,152 planar slope inequalities, 132 planar ratios, and the integer estimate of Section 8.3 for \(2\le p\le1000\). For eight quotient maps given by disjoint coordinate averages, 1,454 sign arrays checked the projection moments and Euclidean second-moment identity in (P24). The finite-scale example of Section 5.3 gave the exact squared ratio \(117509/20480\). These computations agreed with the displayed estimates. These checks are separate from R04. The proofs above use no inference from a finite sample to arbitrary dimensions, directions, radii or source counts.

### 9.2. Scope

The sharp exponent concerns a proper subfamily under the single full-family identity (U) and all two-position section tests. Imposing the identity separately on every pair would give \(d=r_I\) by [Unit, Section 2.2]. The linear section argument here may draw a complementary source from outside the retained subfamily. The support-selection argument therefore cannot be repeated on a restricted universe without a separate hypothesis.

For fixed \(q,\ell,n,K,R\), (P3) gives a sharp limit. The exact all-scale optimal constant for the general case \(h\ge3,\ k\ge3\) is left open. In that range (P1) is an upper estimate, and the example in Section 5.3 excludes the proposed universal coefficient two at finite scales. The uniform comparison (P5) has a different quantifier order and does not assign optimal numerical constants to the two estimates. No conclusion about the optimal support-row exponents under additional structural assumptions on continuous linear programs is needed here.

### 9.3. Reference version and status

**[Unit]** *Unit set repair for finitely many sources and sharp exponents for supporting half-spaces*. Extension 3, independently audited English working paper, 24 December 2026. The reference file is **extension-03-unit-set-repair-finite-source-sharp-exponents-english-audited-2026-12-24.md**, 60,315 bytes, 871 LF characters. Its SHA-256 digest is **b95b2ed71df4bb83335b7c59dc81b47d801b6e1919f2ad5778d9de9d16a54d0f**.

**Status on 24 December 2026.** The corrected mathematical proposals (P1)–(P25) and (R1)–(R3) passed the independent written audit R04. A separate independent mathematical audit of the full English text returned **PASS** for this corrected edition. The corrections specify the sources in the penalty argument, establish the location of the minimizer and restrict the coefficients in Section 8.2 to the unit cube. The historical computations in Section 9.1 were not independently reproduced in full. There has been no Lean verification, peer review or external primary-source comparison. Novelty and priority remain unassessed.
