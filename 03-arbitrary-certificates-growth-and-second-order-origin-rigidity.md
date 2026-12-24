# Extension 3. Growth of arbitrary repair certificates and second-order rigidity of the specified origin

**Audited English working paper, 24 December 2026. Research in progress. Publication on hold.**

The independent written mathematical audit of the complete English text of N1–N4 returned **PASS**. This edition clarifies how the two signs enter the positional bound and updates the references and audit record. The theorem statements, coefficients and proofs remain unchanged. A final independent comparison of these edits is pending.

## Abstract

Let \(I\) retain \(\ell\) of \(q\) distinct compact convex sources. Assume exact unit repair for the full intersection and a uniform section estimate for every ordered pair of sources. We study finite normal certificates at the actual projection on \(P_I\) in the regime of asymptotically sharp proper-subfamily repair. A certificate can repeat sources and its total multiplier mass need not be minimal. The number \(h=q-\ell\) of omitted sources controls two different phenomena. For odd \(h\ge3\) the normalized mass converges to one. For even \(h\ge4\) it can grow at the rate \(t^{-\lceil\ell/2\rceil}\), where \(t=d/[K(R-d)]\) and \(d\) is the repair distance. Matching the second term of the distance asymptotic forces \(\limsup tc\le1\) for the normalized mass \(c\).

At the same precision there is a separate cost for the axial position of the assigned common point. We prove an additive lower bound for the deficit. For each eligible sign, the positional loss adds to the multiplier loss. When both signs qualify, the larger of the two positional losses applies. Both signs are eligible for odd \(h\), forcing the axial displacement to be \(o(d)\) at second-order equality. With even \(h\) a fixed positive axial displacement can persist. Planar examples at \(K=4\) realize the growth rate, the multiplier loss, the positional loss and their joint contribution. The optimal coefficient over all finite scales remains open.

## 1. Class, radii and certificates

### 1.1. The common point is part of the data

Fix integers \(q,\ell,n\) and real constants \(K,R\) with
\[
 2\le\ell<q,\qquad h=q-\ell\ge3,\qquad n\ge2,\qquad K,R\ge1.
\]
The real Euclidean space \(E\) can vary, with actual dimension \(n_0\le n\). All unit vectors, projections and orthogonality tests use \(E\). Our examples have actual dimension two for every dimension bound \(n\ge2\).

Let \(F\subseteq E\) be nonempty, compact and convex, with \(\operatorname{diam}F\le R\). Let \(D_i\subseteq F\), \(i\in[q]=\{1,\ldots,q\}\), be \(q\) distinct nonempty compact convex sets with a specified common point. Translate that point to zero. In the original coordinates, if the common point is \(O\), a test at a point \(Z_{\rm raw}\) uses \(v\cdot(Z_{\rm raw}-O)=0\). Changing the specified point can change the tests.

Write
\[
 P_J=\bigcap_{i\in J}D_i\quad(\varnothing\ne J\subseteq[q]),\quad
 P=P_{[q]},\quad
 h_D(v)=\max_{W\in D}v\cdot W,\quad h_i=h_{D_i},\quad
 \beta_i(Z)=\operatorname{dist}(Z,D_i).
\]
Use \(\Pi_D\) for Euclidean projection, and \(x_+=\max(x,0)\) for a real number. Our assumptions are
\[
 \operatorname{dist}(Z,P)=\max_{i\in[q]}\beta_i(Z)
                         \qquad (Z\in F),                              \tag{U}
\]
\[
 \max\{\beta_i(Z),\beta_j(Z)\}\le K[h_i(v)+h_j(-v)]
 \quad (Z\in F,\ \|v\|=1,\ v\cdot Z=0,\ i,j\in[q]).                   \tag{S2}
\]
The indices may coincide. Only the full intersection is subject to (U).

We recall two equivalent support formulations from [P]. First,
\[
                       h_P(w)=\min_{i\in[q]}h_i(w).                    \tag{U*}
\]
For arbitrary \(Z_i\in D_i\), suppose their convex hull misses \(P\). A closest pair \(A\) in that hull and \(B\in P\) has \(v=A-B\ne0\). Projection gives \(v\cdot(Z_i-B)\ge\|v\|^2\) for every \(i\). Since \(A\in F\), (U) yields \(j\) with \(B=\Pi_{D_j}A\), which gives \(v\cdot(Z_j-B)\le0\). Thus the hull meets \(P\). Choosing each \(Z_i\) to maximize \(w\cdot Z_i\) proves (U*) by inclusion. Conversely, apply (U*) to the unit projection direction from \(P\) towards \(Z\notin P\). A minimizing source has distance at least \(\operatorname{dist}(Z,P)\), proving (U).

Minimize the second support in (S2) over **all \(q\) sources** and scale the vector. This gives
\[
 \|v\|\beta_i(Z)\le K[h_i(v)+h_P(-v)]
                     \quad (Z\in F,\ v\cdot Z=0,\ i\in[q]).           \tag{S*}
\]
Conversely, apply (S*) in both orientations and use inclusion. These arguments allow arbitrary choices among tied minimizers. In particular, excluding retained sources from a covering argument will never restrict the choice of the second source in (S2).

### 1.2. The scale of the second term

Choose \(I\subset[q]\) of cardinality \(\ell\) and \(X\in F\). Define
\[
 Y=\Pi_{P_I}X,\qquad d=\|X-Y\|,\qquad r_I=\max_{i\in I}\beta_i(X).
\]
The radius \(r\) in a class supremum is a separate upper bound \(r_I\le r\). Throughout the proofs \(r_I\) is the actual error of the whole retained family. Write
\[
 m=\left\lfloor\frac{h-1}{2}\right\rfloor,\quad L=m+1,\quad p=L+1,
 \qquad b_\ell=\left\lceil\frac{\ell}{2}\right\rceil .
\]
Thus \(m\ge1\) and \(h=2m+1\) or \(2m+2\). At \(0<r_I\le d<R\) put
\[
 \begin{gathered}
 u=(X-Y)/d,\qquad z=r_I/d,\qquad
 t=\frac{d}{K(R-d)},\quad C=t^{-1},\quad A=1+C,\\
 \rho=\frac{d^p}{(KR)^L r_I},\qquad
 \Gamma=1-\frac{\rho}{2(1-d/R)^L}
        =1-\frac{t^L}{2z}.                                           \tag{1}
 \end{gathered}
\]
We consider sequences with the five class parameters \(q,\ell,n,K,R\) fixed first and
\[
                         d\longrightarrow0,\qquad \rho\longrightarrow2. \tag{2}
\]
All subsequent asymptotic assertions are along such sequences. Sets, retained indices, test points and certificate choices may vary at every step. When \(r_I=0\), closedness gives \(d=0\). If \(d=r_I>0\) along a subsequence tending to zero, then \(\rho\to0\) there. Hence in (2) we can work with \(0<z<1\), \(z\sim t^L/2\), \(C\to\infty\) and \(\Gamma=o(1)\). In actual dimensions zero and one (2) is impossible, by the interval intersection formula in dimension one.

Write \(D(r)=[2(KR)^L r]^{1/p}\). We call \(\Gamma=O(t)\) the bounded second-order regime and \(\Gamma=o(t)\) second-order equality. Indeed,
\[
 \frac{d}{D(r_I)}=(1-d/R)^{L/p}(1-\Gamma)^{1/p}.
\]
For fixed parameters, second-order equality is equivalent to
\[
        d=D(r_I)-\frac{L}{pR}D(r_I)^2+o(D(r_I)^2/R).                   \tag{3}
\]
This convention keeps the diameter correction \(R-d\) in (1). The comparison here uses the actual radius even if a larger radius was allowed.

### 1.3. Arbitrary finite true certificates

Use the outward normal cone
\[
 N_D(Y)=\{v:v\cdot(W-Y)\le0\text{ for all }W\in D\},\qquad Y\in D.
\]
At the true projection \(Y\) take **any** finite representation
\[
 \begin{gathered}
 u=\sum_{j=1}^{b}w_j,\qquad w_j=\mu_j n_j,\qquad
 \mu_j>0,\quad\|n_j\|=1,\quad n_j\in N_{D_{\iota(j)}}(Y),\quad
 \iota(j)\in I,\\
       M=\sum_j\mu_j,\qquad \alpha_j=\mu_j/M,\qquad c=zM.              \tag{4}
 \end{gathered}
\]
Zero terms can be deleted. The number \(b\) is finite for each datum and may vary without a uniform bound. The map \(\iota\) can omit or repeat retained sources. The counts \(\ell,h\) and the maximum in \(r_I\) stay unchanged. We impose no minimum-total-mass convention, independence of the rows or bound on their length ratios. Existence in the setting used here is supplied by the true-certificate results of [J]. The arguments below apply to every representation (4) supplied at the projection. They make no assertion about arbitrary relaxed certificates at a finite penalty parameter.

We have
\[
 0\le h_{\iota(j)}(n_j)=n_j\cdot Y,\qquad n_j\cdot u\le z,\qquad
 0\le u\cdot Y\le R-d,\qquad c\ge1.                                  \tag{5}
\]
For the signed inequality test the support at the projection of \(X\) on that source. The axial upper bound uses \(0,X\in F\) and \(u\cdot X=u\cdot Y+d\). Sum \(\mu_j n_j\cdot u\) to get \(1\le c\). Negative axial components are allowed.

## 2. Signed scales and the results

### 2.1. The sign convention

Choose \(\xi\in\{-1,1\}^b\) maximizing \(N\) in the following display, with any choice among maximizers.
\[
 \begin{gathered}
 S=\sum_j\xi_j w_j,\qquad \mathcal L=S\cdot u,\qquad T_0=S-\mathcal L u,
 \qquad b_X=\frac{S\cdot X}{u\cdot X},\\
 V=S-b_Xu,\qquad N=\|V\|,\qquad w=N/M,\qquad v=V/N\quad(N>0).
                                                                         \tag{6}
 \end{gathered}
\]
The function \(N\) is the norm of a linear map of the signs. Convexity therefore gives the same maximum over \([-1,1]^b\). Here \(T_0\perp u\), \(V\perp X\). Write, for \(\sigma\in\{+1,-1\}\),
\[
 \begin{gathered}
 a_{-\sigma}=(1-\sigma b_X)_+,\qquad
 \kappa_\sigma=\max(1,\sigma b_X)-\sigma\mathcal L,\qquad
 s_0=\frac{2c}{\sqrt{1-z^2}},\\
 s_\sigma=\max\left\{1+\max(1,|b_X|),\
            \kappa_\sigma+\frac{z\|T_0\|}{\sqrt{1-z^2}}\right\},\\
 G_\sigma(s)=\sigma V+(s-a_{-\sigma})u
            =\sigma T_0+(s-\kappa_\sigma)u .                           \tag{7}
 \end{gathered}
\]
An index is external if it belongs to \([q]\setminus I\). A source covers a scale of sign \(\sigma\) if \(h_i(G_\sigma(s))\le G_\sigma(s)\cdot Y\). It is near at \(X\) if \(\beta_i(X)<d\), and far otherwise. Call \(\sigma\) **thin** if exactly \(m\) distinct near external sources cover at least one scale each on the **whole open range** \(s>s_\sigma\). We count the union of the actual covering indices, including ties. The definition uses the sign-specific extension down from \(s_0\). A count on a shorter range alone is insufficient.

For either sign define the following quantities. The positional lower bound in N3 is asserted only for a thin sign.
\[
 U=U_\sigma=\frac{u-\sigma S}{2}
       =\sum_{\xi_j=-\sigma}w_j,\qquad
 g=U\cdot u,\qquad \Lambda_\sigma=\frac{2U\cdot Y}{cd}.                 \tag{8}
\]
In particular \(0\le U\cdot Y\le u\cdot Y\). The subscript on \(U_\sigma\) names the tested sign. The rows in the sum have the opposite sign.

### 2.2. Statements N1–N4

**N1. Growth of arbitrary certificates.** Under (2), for every choice in (4),
\[
 \boxed{\begin{array}{ll}
 h=2m+1 & c\longrightarrow1,\\
 h=2m+2 & \displaystyle\limsup t^{b_\ell}c\le1 .
 \end{array}}                                                         \tag{N1}
\]
For even \(h\) the power and limiting upper coefficient are attained in the plane at \(K=4\), for every \(\ell\ge2\). The exponent uses the full retained count even for a two-row witness. Since \(M=c/z\), the even-case bound corresponds to \(\limsup t^{L+b_\ell}M\le2\).

**N2. Cost of multiplier growth.** In the bounded second-order regime,
\[
 \boxed{\frac{\Gamma}{t}\ \ge\
             \left(1-\frac{1}{tc}\right)_+-o(1).}                       \tag{N2}
\]
In particular second-order equality implies \(\limsup tc\le1\), equivalently \(tc\le1+o(1)\). This is a limiting bound. The proof must allow the signed cutoff error \(z\|U\|-g\) to be negative.

**N3. Cost of the specified origin.** Under (2) there is eventually a thin sign, and for odd \(h\) both signs are thin. In the bounded second-order regime, for every thin sign,
\[
 \boxed{\frac{\Gamma}{t}\ \ge\
       \frac{\Lambda_\sigma}{2}+
       \left(1-\frac{1}{tc}\right)_+-o(1).}                              \tag{N3}
\]
The two losses add for the same certificate and sign. If both signs qualify, take the maximum of the two right sides. At second-order equality \(U_\sigma\cdot Y=o(cd)\) for each thin sign. In particular for odd \(h\),
\[
                              u\cdot Y=o(d).
\]
The last conclusion uses \(U_++U_-=u\) and \(c\to1\).

**N4. Planar equality families.** The following attainability statements use \(K=4\), any fixed \(R\ge1\) by dilation, and actual dimension two. They hold for every sufficiently small actual radius \(r_I=r>0\) with the construction parameters fixed.

* For even \(h\), every \(0<B\le1\) occurs as \(\lim tc=B\) with \(\Gamma/t\to0\) for \(\ell\ge2\). For \(\ell\ge3\), each fixed \(B\ge1\) occurs with \(\Gamma/t\to 1-1/B\) and zero positional cost. The power example in N1 attains the limiting loss \(1\) when \(b_\ell>1\).
* For odd \(h\), given \(W_0\ge0\) and \(-1\le\theta\le1\), one can have \(c=1\), \(u\cdot Y=W_0d\), \(\Lambda_\sigma=(1+\sigma\theta)W_0\) and \(\Gamma/t\to(1+|\theta|)W_0/2\).
* For even \(h\) and \(0<w_0<1\), one can have \(c=1\), \(u\cdot Y=w_0R\), \(\Lambda_+=0\) and \(\Gamma/t\to0\). The plus sign is thin.
* For even \(h\), \(\ell\ge3\), \(B\ge1\) fixed and \(0<w_0<1\), the mixed examples have a thin plus sign and satisfy
\[
 \boxed{\quad tc\to B,\qquad u\cdot Y=w_0R,\qquad
   \Lambda_+\to\frac{2w_0}{KB},\qquad
   \frac{\Gamma}{t}\to 1-\frac{1}{B}+\frac{w_0}{KB}.\quad}                \tag{N4}
\]
These statements concern the specified common point and a chosen certificate. They impose no one-dimensionality on the source sets.

## 3. Covering preliminaries and the precise dependency on [J]

### 3.1. Imported stability inputs

Here is the portion of the corrected companion argument [J] used in this paper. The J labels refer to the audited English edition identified in Section 10.2. Equation (10) below records the consequence of [J, J25] used in Section 6. We state the inputs explicitly to separate the dependency from the new proofs.

1. The true-projection analysis [J, J4–J7] provides finite true certificates in the nontrivial regime. The arguments about arbitrary certificates below start from (4).
2. The signed stability and concentration results [J, J12–J14, J20–J25] give, for a maximizing vertex in (6) under (2),
\[
 w\to1,\qquad
 \sum_{\xi_j=+1}\alpha_j=\tfrac{1}{2}+o(1),\qquad
 \sum_{\xi_j=-1}\alpha_j=\tfrac{1}{2}+o(1).                               \tag{9}
\]
In the bounded second-order regime the refined input we use is
\[
                              w=1+o(t).                                \tag{10}
\]
Estimates (9) and (10) apply to arbitrary finite true certificates, including varying multiplicities. In particular, we use the transverse-loss estimate at second-order precision in (10). Leading convergence in (9) alone would leave an uncontrolled error after division by \(t\).
3. The scale and sign facts needed from [P, P8–P14] and [J, J16–J21] are detailed below. We only use the low-end support estimate for the sign being counted, and use its width at leading precision. A two-sided unit width ratio in the corrected J19 requires \(m\) near sources on **each** extended sign range. Minimum total multiplier mass alone gives no such premise. No inference of that kind enters N1–N4.

The general upper bounds here depend on these corrected inputs from [J]. The examples in Sections 7–9 are checked directly. In particular, no unproved assertion about the optimal coefficient at all finite scales is used.

### 3.2. Strict exclusion and the two support bounds

By (5), the positive parts of the axial components \(w_j\cdot u\) sum to at most \(c\). Their signed sum is one, so
\[
 |\mathcal L|\le2c-1,\qquad
 |S\cdot Y|\le u\cdot Y,\qquad
 |b_X|\le\max(1,|\mathcal L|)\le2c-1.
\]
In fact \(S\cdot X=S\cdot Y+d\mathcal L\). If \(\sigma b_X>1\) then \(\sigma\mathcal L\ge\sigma b_X\), giving \(\kappa_\sigma\le0\). If \(\kappa_\sigma>0\), then
\[
 \kappa_\sigma=1-\sigma\mathcal L
 \le z\sum_j(1-\sigma\xi_j)\mu_j,\qquad
 \|T_0\|\le\sum_j(1+\sigma\xi_j)\mu_j .
\]
For the second inequality project \(S+\sigma u\) onto \(u^\perp\). For nonpositive \(\kappa_\sigma\) use \(\|T_0\|\le M\). Thus
\[
       (\kappa_\sigma)_+ + z\|T_0\|\le2c,\qquad s_\sigma\le s_0.        \tag{11}
\]
For \(s>s_\sigma\), the two vectors
\[
 \begin{aligned}
 G_\sigma(s)&=\sum_j(s-\max(1,\sigma b_X)+\sigma\xi_j)w_j,\\
 -\sigma V+a_{-\sigma}u&=\max(1,\sigma b_X)u-\sigma S
 \end{aligned}
\]
are nonnegative combinations of the rows in (4). Both support \(P_I\) at \(Y\) and have support on \(P\) bounded by their value at \(Y\). Also \(s-a_{-\sigma}>0\) and
\[
 G_\sigma(s)\cdot(X-Y)=d(s-\kappa_\sigma)>r_I\|G_\sigma(s)\|.           \tag{12}
\]
Indeed \(s-\kappa_\sigma>z\|T_0\|/\sqrt{1-z^2}\), so the strict inequality follows by squaring in the orthogonal decomposition (7). By (U*) at least one source covers. For **every** \(i\in I\), evaluating at \(\Pi_{D_i}X\) gives a value strictly above \(G_\sigma(s)\cdot Y\). This excludes all retained sources, including any that supply no row of (4).

For a covering source put \(y_i=\beta_i(X)/d\) and abbreviate \(a=a_{-\sigma}\), \(\kappa=\kappa_\sigma\). We have
\[
       s-\kappa\le(N+s-a)y_i,\qquad Ny_i\le Cs .                       \tag{13}
\]
The first bound follows from projection and \(\|G_\sigma(s)\|\le N+s-a\). On \(D_i\) the covering inequality gives
\(\sigma V\cdot(W-Y)\le(s-a)u\cdot(Y-W)\).
For every \(W\in F\),
\[
               u\cdot(Y-W)=u\cdot(X-W)-d\le R-d .
\]
Applying this to the first inequality and to the complementary vector on \(P\) gives
\[
 \begin{aligned}
 h_i(\sigma V)&\le \sigma V\cdot Y+(s-a)(R-d),\\
 h_P(-\sigma V)&\le-\sigma V\cdot Y+a(R-d).
 \end{aligned}                                                        \tag{14}
\]
Now (S*) at \(X\) proves the second bound in (13).

There is at least one far source by (U) and \(\operatorname{dist}(X,P)\ge d\). It is external since \(r_I<d\). A near source cannot cover both signs at any two scales in their respective open ranges. Adding the two covering inequalities would yield \(u\cdot(W-Y)\le0\) throughout that source, since both axial coefficients \(s-a_{-\sigma}\) are positive. This would force distance at least \(d\).

### 3.3. A logarithmic interval estimate

We record the count in a form also applicable at a moved point. Let \(D_0>0\), \(C_0>0\), \(s_*>0\). Suppose every \(s>s_*\) has a covering index with
\[
                 s-s_*\le(D_0+s)y_i,\qquad D_0y_i\le C_0s
\]
where \(y_i\ge0\) is fixed for that index. If \(j\) distinct indices with \(y_i<1\) actually cover somewhere in the range, then
\[
                D_0\le s_*[(1+C_0)^{j+1}-1].                          \tag{15}
\]
Indeed a near index uses only the interval
\[
  \left[\max\{s_*,D_0y_i/C_0\},\ (D_0y_i+s_*)/(1-y_i)\right].
\]
For \(l\le r\) in that interval,
\[
 \frac{D_0}{l}\le C_0\left(1+\frac{D_0}{r}\right)
                      +\frac{s_*}{l}\frac{D_0}{r}.
\]
Thus the interval has image length at most \(\log(1+C_0)\) under \(s\mapsto\log(1+D_0/s)\). All far indices together use only \(s\ge D_0/C_0\), of image length at most the same amount. A finite union of the closed enlarged images covers the endpoints by closure. This proves (15) without applying strict exclusion at the lower endpoint.

### 3.4. The thin signs and the opposite rows

By (1), (2) and (9),
\[
              N=\frac{cw}{z}\sim 2c C^L .
\]
Each sign needs at least \(m\) near external sources, by (13), (15) and \(s_\sigma\le s_0\sim2c\). The two sets of indices are disjoint and a far source is required. Thus for \(h=2m+1\) both signs are thin. For \(h=2m+2\) at least one is thin. For any thin sign, (15) gives
\[
             s_\sigma\ge \frac{N}{A^L-1}\sim2c,
             \qquad s_\sigma\sim2c.                                   \tag{16}
\]

We give the sign calculation, as it matters when \(c\) diverges. For either sign, (5) and (9) give
\[
 1\pm\mathcal L\le 2c\sum_{\xi_j=\pm1}\alpha_j
                       =c(1+o(1)).
\]
Hence \(|\mathcal L|\le c(1+o(1))-1\). Also
\[
          N^2=\|T_0\|^2+(\mathcal L-b_X)^2,\qquad
          \|T_0\|/M=w+O(z^2).                                        \tag{17}
\]
If \(c\to1\), then \(\mathcal L=o(1)\) and \(\sigma b_X<1\) eventually, since \(\sigma b_X\ge1\) would imply \(\sigma\mathcal L\ge1\). On any subsequence bounded away from \(c=1\), the first term in the maximum defining \(s_\sigma\) is at most \(\max(2,c(1+o(1)))\). This is separated from \(2c\) by a fixed fraction of \(c\). Therefore the second term gives (16), forcing \(\kappa_\sigma/c\to1\) and \(\sigma b_X<1\). The same limit holds in the first case. Thus along any choice of thin signs, eventually
\[
 \begin{gathered}
 a=1-\sigma b_X,\qquad \kappa=1-\sigma\mathcal L,\qquad
 \kappa/c\to1,\qquad
 U=(a u-\sigma V)/2,\qquad g=\kappa/2,\\
 \|U\|\sim M/2,\qquad a\,u\cdot X=d\kappa+2U\cdot Y.                 \tag{18}
 \end{gathered}
\]
The last identity is exact, since \(V\perp X\). If both signs are thin then the sum of their two \(\kappa\)'s is two. This proves \(c\to1\) for odd \(h\).

For the opposite rows we will use just the leading saturation
\[
 \sum_{\xi_j=-\sigma}\alpha_j\left(1-\frac{n_j\cdot u}{z}\right)
    =\sum_{\xi_j=-\sigma}\alpha_j-\frac{\kappa}{2c}=o(1).              \tag{19}
\]
All summands are nonnegative. The possible negative observations \(n_j\cdot u\) are included in this identity.

### 3.5. Actual scales on a thin sign

We will need an actual covering source at both ends of each step. For a fixed index, the set of covered scales is a closed interval before restricting to the open range, because the condition is a family of affine inequalities in \(s\). Use just the actual near indices on \(s>s_\sigma\). Their intervals, closed at the lower endpoint if necessary, cover \([s_\sigma,N/C]\) by (13) and finiteness. For large enough terms this interval is nonempty with different endpoints. The endpoint \(N/C\) is covered by a limit from below.

Starting at \(s_\sigma\), take a covering interval extending farthest to the right, stopping at \(N/C\) if it reaches that point. Continue from each new right endpoint. Finiteness and coverage allow strict advance until the endpoint is reached, using at most \(m\) different indices. Write the consecutive endpoints as \(s^{(0)}=s_\sigma,\ldots,s^{(j_*)}=N/C\). For step \(j\), with \(l=s^{(j-1)}\), \(r=s^{(j)}\), the same source satisfies
\[
             y_i\le Cl/N,\qquad
             r(1-y_i)\le Ny_i+\kappa-a y_i\le Cl+O(c).                 \tag{20}
\]
By induction \(l=O(cC^{j-1})\), \(y_i=O(C^{j-L})=o(1)\), \(r=O(cC^j)\) for \(j\le m\). The endpoint is \(N/C\sim2cC^m\). It follows that \(j_*=m\) and
\[
                        s^{(j)}\sim2cC^j\quad(0\le j\le m).           \tag{21}
\]
Indeed after dividing each step by \(2cC^j\) its normalized upper bound is the preceding normalized endpoint plus \(o(1)\). The first and last both tend to one. This argument permits ties between sources at a joining scale.

## 4. A displaced test and the proof of N1

The odd case is settled by (18). For the even case it suffices to treat subsequences on which \(c\to\infty\). Bounded subsequences give \(t^{b_\ell}c\to0\). Fix a thin sign and the notation \(a,\kappa,U,g\) of (18). All estimates below retain the factors of \(c\).

### 4.1. A point on the correct hyperplane

We first find \(Z_0\in F\) satisfying
\[
        U\cdot(Z_0-Y)=0,\qquad \|Z_0-X\|=o(d),\qquad
        \delta=u\cdot(Z_0-Y)\sim d.                                    \tag{22}
\]
To do this, observe that the weighted sum of \(\|\xi_j n_j-v\|^2\) with weights \(\alpha_j\) is \(2-2S\cdot v/M=o(1)\) by (6), (9) and \(|b_X|/M=O(z)\). Together with (19) and the positive limiting opposite mass this gives one opposite row \(n_j\) with
\[
             \|n_j+\sigma v\|=o(1),\qquad n_j\cdot u/z\to1 .
\]
Indeed minimize the sum of the two nonnegative errors over those rows. This choice works when individual weights are arbitrarily small.

Put \(Z'=\Pi_{D_{\iota(j)}}X\). Then
\[
 n_j\cdot(X-Z')\ge d\,n_j\cdot u=(1-o(1))r_I,\qquad
 \|X-Z'\|\le r_I .
\]
Consequently \(X-Z'=r_I(n_j+o(1))\). By (18), \(U/\|U\|=-\sigma v+o(1)\), so
\[
        U\cdot(Z'-Y)=dg-U\cdot(X-Z')=o(cd).                            \tag{23}
\]
If this number is nonpositive, interpolate between \(Z'\) and \(X\), since \(U\cdot(X-Y)=dg>0\). If it is positive we require a point on the other side, with quantitative slack.

Take the first near source in (21) and let \(l=s_\sigma\), \(r=s^{(1)}\). By (13), (20) and (21),
\[
              (1-o(1))Cl\le Ny_i\le Cl .
\]
In fact \(Ny_i\ge r-\kappa-(r-a)y_i\), \(r\sim Cl\), and \(y_i=o(1)\). From (S*) the sum in (14) is at least \((1-o(1))l(R-d)\). Each of the two summands is bounded above by its own term in (14). For a maximizer \(W\in D_i\) of \(\sigma V\) this implies
\[
       \sigma V\cdot(W-Y)\ge(l-a-o(c))(R-d).
\]
Here \(a\le1+|b_X|\le(1+o(1))c\) on the divergent subsequence and \(l\sim2c\). The actual covering inequality at \(l\) yields \(u\cdot(Y-W)\ge(1-o(1))(R-d)\). Therefore
\[
          U\cdot(W-Y)\le-(1-o(1))c(R-d).                              \tag{24}
\]
Mix \(Z'\) with \(W\) to make the left side of (22) zero. By (23)–(24) the weight on \(W\) is \(o(d/(R-d))\). Convexity, the diameter bound and \(\|X-Z'\|\le r_I=o(d)\) give (22). This step uses a support maximizer at the low endpoint of the chosen sign. It does not compare the widths of the two signs.

### 4.2. Using all the sources

With \(Z_0,\delta\) from (22) put
\[
 \eta=\frac{U\cdot Z_0}{u\cdot Z_0}
     =\frac{U\cdot Y}{u\cdot Y+\delta}\in[0,1],\qquad
 V'=U-\eta u,\quad N'=\|V'\|,\quad
 C_Z=\frac{K(R-\delta)}{\delta},\quad A_Z=1+C_Z .
\]
Here \(V'\perp Z_0\), \(N'\sim M/2\sim c\,t^{-L}\), and \(A_Z\sim t^{-1}\). In particular \(V'\ne0\) eventually. For \(s>1\) use the two vectors
\[
 \begin{aligned}
 G_+^Z(s)&=U+(s-1)u=V'+(s-1+\eta)u,\\
 G_-^Z(s)&=su-U=-V'+(s-\eta)u .                                      \tag{25}
 \end{aligned}
\]
Both are nonnegative combinations of retained rows, since \(u-U\) is the sum of the other sign group. Their complementary vectors are \(u-U=-V'+(1-\eta)u\) and \(U=V'+\eta u\), respectively. Their values on the displacement \(Z_0-Y\) are \((s-1)\delta\) and \(s\delta\).

Use (U*) to cover each scale, initially allowing all \(q\) sources. Here coverage again means support bounded by the value at \(Y\). Put \(y_i^Z=\beta_i(Z_0)/\delta\). The analogues of (13) are
\[
              s-1\le(N'+s)y_i^Z,\qquad N'y_i^Z\le C_Zs .             \tag{26}
\]
For the first, evaluate the covering inequality at \(\Pi_{D_i}Z_0\). For the second, add the support bounds for the covering vector and its complement, using \(u\cdot(Y-W)\le R-\delta\) for \(W\in F\), then apply (S*) at \(Z_0\). For \(G_+^Z\) the two axial coefficients in the support comparison add to \((s-1+\eta)+(1-\eta)=s\). For \(G_-^Z\) they add to \((s-\eta)+\eta=s\).

No index with \(y_i^Z<1\) covers both signs, because adding any two opposite covering inequalities gives \(u\cdot(W-Y)\le0\) on that source. Also \(u\) supports \(P_I\) at \(Y\), so \(\operatorname{dist}(Z_0,P)\ge\delta\). By (U) at least one source is far in this new test. One sign has at most \(\lfloor(q-1)/2\rfloor\) near indices. Applying (15) to (26) with lower endpoint one gives
\[
 N'\le A_Z^{\,\lfloor(q-1)/2\rfloor+1}-1 .
\]
For \(h=2m+2\) the exponent is \(L+b_\ell\). Since \(N'\sim c t^{-L}\), this proves N1. The distinction between the two coverings is essential. At \(X\), (12) removed all of \(I\). At \(Z_0\) the count just used includes them.

## 5. Excluding all retained sources in the displaced test

Continue on a subsequence with \(c\to\infty\), necessarily of even \(h\). The purpose of this section is a cutoff estimate used in both N2 and N3. Set
\[
 \boxed{\displaystyle
 \delta_1=z\|U\|-g,\qquad
 s_+^Z=1+\frac{(\delta_1)_+}{1-z},\qquad
 s_-^Z=\max\left\{1,\frac{z\|U\|+g}{1-z}\right\}.}                   \tag{27}
\]
In (25) the signs refer to \(U\) at the displaced test. The choice of the original thin sign \(\sigma\) is already built into \(U\).

For \(s>s_+^Z\), comparison at the **original** point \(X\) gives
\[
 \frac{G_+^Z(s)\cdot(X-Y)}{d}-z\|G_+^Z(s)\|
 \ \ge\ (1-z)(s-1)-\delta_1>0 .
\]
For \(s>s_-^Z\) the corresponding lower bound is \((1-z)s-g-z\|U\|>0\). Thus the projection argument of (12) excludes all of \(I\) on these two open ranges. The threshold \(s>1\) used to derive (25)–(26) still applies when \(\delta_1<0\). This explains the positive part in (27).

Every retained index is near at \(Z_0\), since \(\beta_i(Z_0)\le r_I+\|Z_0-X\|=o(d)\). Hence a far external source is necessary, and the two sets of covering near external indices are disjoint. Since \(s_-^Z=O(c)\) and \(N'\sim c t^{-L}\), (15) applied to the minus range of (26) requires at least \(m\) near external sources. In fact \(m-1\) would yield \(N'=O(c t^{-m})\). There are at most \(m+1\) left on the plus range. Applying (15) again gives
\[
 \begin{aligned}
 N'&\le s_+^Z(A_Z^{L+1}-1),\\
                 (1-o(1))ct&\le1+\frac{(\delta_1)_+}{1-z}.             \tag{28}
 \end{aligned}
\]
The error in the last line is relative to \(ct\). This follows by dividing the first line by \(A_Z^{L+1}-1\) and using the equivalents in Section 4.2. No upper bound on \(c\) was used in this division. We will combine (28) with an estimate at the original point, where \(C=K(R-d)/d\) keeps its exact value.

## 6. Positional loss and addition of the two costs

Assume (2) and \(\Gamma=O(t)\). Fix any choice of thin signs. We use (10) from [J] in this section. We work at the original point \(X\) and its actual scale chain (21). In particular \(c\) may stay bounded or tend to infinity.

### 6.1. Moving a section by a controlled amount

Fix a finite constant \(B_0>0\) and set \(b_*=\min\{\Lambda_\sigma,B_0\}\). We first keep this cap fixed as \(d\to0\). Our aim is to choose \(Z\in F\) with
\[
 \|Z-X\|=o(dt),\qquad
 \frac{\sigma v\cdot Z}{r_I}=1+b_*+o(1),\qquad
 0\le\lambda:=\frac{\sigma v\cdot Z}{u\cdot Z}\le a/N .               \tag{29}
\]
In this argument \(Z\) is chosen for a prescribed small displacement. The earlier point \(Z_0\) in (22) served the exact hyperplane condition for a divergent subsequence. We do not need that condition here.

Use the opposite sign \(-\sigma\) at the \(h\) scales
\[
        \gamma=\frac{m}{h+1},\qquad s_j=Nt^{1+j\gamma},
                                      \quad 1\le j\le h .
\]
Even the smallest is asymptotic to \(2c\,t^{-\gamma}\), so all exceed \(s_0\). At each scale choose a covering source. By (13) it has \(y_i\le t^{j\gamma}<1\). Since a far external source is necessary, these \(h\) choices use at most \(h-1\) distinct indices. Take one source occurring at \(s_j,s_k\) with \(j<k\). Write \(Q_i=\Pi_{D_i}X\). Then
\[
 \begin{aligned}
 \|Q_i-X\|&\le dt^{k\gamma},\\
 N\sigma v\cdot(Q_i-X)
   &\ge d\,[s_j-\kappa_{-\sigma}-(s_j-a_\sigma)y_i]
     \ge(1-o(1))d s_j .                                               \tag{30}
 \end{aligned}
\]
The first line uses the smaller scale \(s_k\). The second uses the actual covering inequality at \(s_j\), \(|\kappa_{-\sigma}|=O(c)\), \(s_j/c\to\infty\), and \(y_i=o(1)\). Thus \(\sigma v\cdot(Q_i-X)\gg r_I\) in the sense that the ratio tends to infinity, since \(1+j\gamma<L\). The ratio of the displacement length to its positive component is \(O(t^{-1+\gamma})\).

By (18) we have the exact identity
\[
               \frac{a\,u\cdot X}{N r_I}
                      =\frac{\kappa/c+\Lambda_\sigma}{w}.
\]
On \([X,Q_i]\), where \(v\cdot X=0\), choose the point with
\[
 \frac{\sigma v\cdot Z}{r_I}
    =\min\left\{1+b_*,\frac{\kappa/c+\Lambda_\sigma}{w}\right\}-t .
\]
The right side is positive eventually, bounded for the fixed cap and equal to \(1+b_*+o(1)\) by (9), (18). This selection is possible by (30). It gives
\[
              \|Z-X\|=O(r_I t^{-1+\gamma})
                       =O(dt^{m+\gamma})=o(dt).
\]
This last estimate holds also at \(m=1\). Since \(a/N=O(z)\), the change of \(a\,u\cdot Z/N\) from its value at \(X\) is \(o(t r_I)\). The subtracted \(t\) leaves enough margin for that change. We have \(u\cdot Z\ge d-o(dt)>0\), and (29) follows.

### 6.2. Comparing the two endpoints of each link

Let \(v'=\sigma v-\lambda u\). It is orthogonal to \(Z\). Since \(\lambda=O(z)\) and \(v\cdot u=(\mathcal L-b_X)/N=O(z)\), we have \(\|v'\|=1+O(z^2)\). For step \(j\) of (21), denote its two endpoints by \(l,r\) and its covering source by \(i\). Here \(r\) is a scale variable local to this computation. At the low endpoint,
\[
  G_\sigma(l)=Nv'+(l-a+N\lambda)u,\qquad
  -Nv'+(a-N\lambda)u=2U .
\]
Both axial coefficients are nonnegative by (29) and \(l\ge a\). The same support calculation as (14) gives
\[
               N\|v'\|\beta_i(Z)\le K(R-d)l=Cd\,l .                   \tag{31}
\]
In particular the diameter estimate is still \(u\cdot(Y-W)\le R-d\), calculated with \(X\). Only the orthogonal test and the distance on the left use \(Z\).

At the high endpoint use the same source to obtain
\[
 \begin{aligned}
 \|G_\sigma(r)\|\frac{\beta_i(Z)}{d}
 &\ge \frac{G_\sigma(r)\cdot(Z-Y)}d\\
 &=r-\kappa+Nz(1+b_*+o(1))+(r-a)\frac{u\cdot(Z-X)}d\\
 &\ge r+c b_*+o(c)-r\,o(t).
 \end{aligned}                                                        \tag{32}
\]
Here \(Nz=cw\), \(\kappa/c\to1\), and \(b_*\) is bounded. At all \(m\) high endpoints \(r/N=O(t)\), by (21). Since \(v\cdot u=O(z)\), this implies \(\|G_\sigma(r)\|/N=1+O(t^2)\). Combining (31)–(32) gives
\[
                  r\le(1+o(t))Cl-c b_*+o(c).                          \tag{33}
\]
The estimates are uniform over the fixed finite chain. In particular, the angular error \(O(t^2)\) remains a relative error at the high scales, while the error in the displacement gain is \(o(c)\). Treating both as merely \(o(r)\) would lose the required coefficient.

Divide step \(j\) by \(C^j\) and add. By (21) the accumulated relative errors contribute \(o(ct)\). The sum of the gain factors is \(\sum_{j=1}^m C^{-j}=t+O(t^2)\), also for \(m=1\). As \(s^{(m)}=N/C\), we get
\[
       2c(1-\Gamma)w=\frac{N}{C^L}
                   \le s_\sigma-ct\, b_*+o(ct).                        \tag{34}
\]
By (11), \(s_\sigma\le2c/\sqrt{1-z^2}=2c+o(ct)\). Now (10) gives
\[
                         \frac{\Gamma}{t}\ge b_*/2-o(1).
\]
Since \(\Gamma/t\) is bounded, take a fixed cap strictly larger than twice a bound for \(|\Gamma/t|\) plus two. That cap eventually exceeds \(\Lambda_\sigma\), or the last inequality fails on a subsequence. Thus \(\Lambda_\sigma=O(1)\), and (34) holds with \(b_*=\Lambda_\sigma\). This establishes the positional term with its own lower bound.

### 6.3. The positive part and the simultaneous loss

On subsequences with \(c\to\infty\), (16)–(18) show that the second entry in the maximum in (7) gives \(s_\sigma\). Hence, using (10), (17) and (18),
\[
 \begin{aligned}
       s_\sigma&=\kappa+c+o(ct),\\
       z\|U\|&=\tfrac{1}{2} z\sqrt{\|T_0\|^2+\kappa^2}
                  =c/2+o(ct).
 \end{aligned}
\]
For the second line, \(\kappa/M=O(z)\) and \(z^2=o(t)\). From (34) we get
\[
       \delta_1=z\|U\|-g
            \le c\left(\Gamma-\frac{t\Lambda_\sigma}{2}+o(t)\right).
                                                                         \tag{35}
\]
The estimate uses \(w=1+o(t)\) on the left of (34) as well as on the right. All errors displayed as \(o(ct)\) have that size along the arbitrary sequence, even if \(ct\) is unbounded or tends to zero.

Let \(H_0=\Gamma/t-\Lambda_\sigma/2\). We already know \(H_0\ge-o(1)\), and \(H_0=O(1)\). Divide (28) by the positive \(ct\) **before** taking limits. Since \((\delta_1)_+/(ct)\le(H_0+o(1))_+\) by (35), we conclude that
\[
 \left(1-\frac{1}{tc}\right)_+
       \le\frac{(\delta_1)_+}{(1-z)ct}+o(1)
       \le H_0+o(1).
\]
When \(\delta_1\le0\) the first upper bound is \(o(1)\), and the positional estimate supplies the requisite lower bound for \(H_0\). On a bounded subsequence of \(c\), \(tc\to0\), so the same conclusion follows immediately from the positional estimate. Passing to these two types of subsequences exhausts a possible violation. This proves N3 and hence N2.

If \(\Gamma=o(t)\), the nonnegative terms in N3 both tend to zero. The multiplier term rules out any subsequence with \(tc\ge1+\epsilon\) for fixed \(\epsilon>0\). In the odd case (18) applies to both signs and gives \(c\to1\). Adding \(U_+\cdot Y=o(cd)\) and \(U_-\cdot Y=o(cd)\) proves \(u\cdot Y=o(d)\). The argument for one thin sign alone controls only its opposite group.

## 7. A planar construction and verification for every direction

We now verify attainability independently of the imported stability inputs. Normalize \(R=1\), fix \(K=4\), and let \(\tau>0\) be sufficiently small. Dilation of all points and sets by \(R\) at the end multiplies \(d,r_I,u\cdot Y\) by \(R\) and preserves \(t,z,c,\rho,\Gamma,\Lambda_\sigma\) and \(K\).

### 7.1. Domain, slopes and links

In raw coordinates let \(X_{\rm raw}=(\tau,0)\), \(Y_{\rm raw}=(0,0)\), and set
\[
 H=1-\tau-12\tau^2,\qquad
 t=\frac{\tau}{K(1-\tau)},\qquad T=\frac{\tau(1+\chi\tau^2)}{KH}.
\]
Use one of the two domains
\[
 \begin{array}{c|c|c}
 & F_{\rm raw} & \chi\\ \hline
 \text{rectangle}&[-H,\tau]\times[-2\tau,2\tau]&16\\
 \text{trapezoid}&
 \operatorname{conv}\{(-H,\pm2\tau),(\tau,\pm2\tau^2)\}&64 .
 \end{array}                                                         \tag{36}
\]
Both have diameter at most one, since \((H+\tau)^2+16\tau^2\le1\) for small \(\tau\). In either case \(T/t=1+O(\tau^2)\). The choice of \(\chi\) will be used at the narrow end of the domain.

In Sections 7–9, \(a,f\) denote slopes, \(b\) a positive slope bound and \(\varepsilon\) the opening. These are local construction parameters.
\[
 \lambda_+=a,\quad\lambda_-=f,\qquad
 |a|,|f|\le b=O(T^L),\qquad \varepsilon=a+f>0 .
\]
Take a common point
\[
      O=(-w_0,y_0),\qquad 0\le w_0<H,\qquad -f w_0\le y_0\le a w_0 .
                                                                         \tag{37}
\]
For the rectangle always take \(O=(0,0)\). We translate by \(-O\) for the tests and for (1)–(8). Thus \(X=(\tau+w_0,-y_0)\), \(Y=(w_0,-y_0)\), \(u=(1,0)\) once the projection is verified. Calculations of the sum of two opposite supports can be made in raw coordinates, since the translations cancel.

For sign \(\sigma\) write \(e=\lambda_{-\sigma}\). A link with endpoints \(l,r\), \(\lambda_\sigma\le l\le r\le T-e\), is the source
\[
 D_\sigma[l,r]=F_{\rm raw}\cap
      \{(x,y):\sigma y+lx\le0,\ \sigma y+rx\le0\}.
\]
We describe such a link by its **width coordinates**
\[
       G=l+e,\qquad G'=r+e,\qquad
       B_\sigma=(w_0 e+\sigma y_0)/\tau\ge0.
\]
A list of widths produces one link for every consecutive pair. In each sign the list runs from \(\varepsilon\) to \(T\). It is nondecreasing. A repeated adjacent width produces one source with a single bounding line. The condition used below is
\[
                     G\ge T(G'+B_\sigma).                             \tag{38}
\]
Include one further, external source
\[
 D_* = F_{\rm raw}\cap
      \{y+(T-f)x\le0,\ -y+(T-a)x\le0\}.
\]
The initial link of each sign is retained. In each construction all retained right endpoints have slope at most \(b\), and at least one equals \(b\).

### 7.2. Projection, unit repair and distinctness

The initial two slopes imply \(\varepsilon x\le0\). On \(x\le0\) all subsequent constraints of each sign hold whenever the initial constraint holds. Hence in raw coordinates
\[
      P_I=P=F_{\rm raw}\cap\{y+ax\le0,\ -y+fx\le0\}.
\]
It contains \(O\), since each supporting boundary segment from \((0,0)\) to \(x=-H\) is in \(F_{\rm raw}\) and (37) lies between them. Projection of \((\tau,0)\) is exactly \((0,0)\), giving \(d=\tau\).

For (U*) it suffices by homogeneity to check directions \((\lambda,\sigma)\) and the horizontal directions. If \(\lambda\le\lambda_\sigma\), the first link attains the same support as \(P\), namely \(H(\lambda_\sigma-\lambda)\). Use \((-H,\sigma H\lambda_\sigma)\) and the initial constraint. If \(l\le\lambda\le r\), that link has support zero, as does \(P\), by convex combination of the two bounding normals. If \(\lambda\ge T-e\), the terminal source \(D_*\) has support zero, since \(D_*\subseteq\{x\le0\}\). The two horizontal supports follow from the presence of points at \(x=-H\) and the upper bound \(x\le0\) in \(D_*\). The argument includes equal endpoints. It proves (U*) and hence (U).

At \(x=-H\) the active link line has height \(\sigma H l\), and at \(x=\tau\) it has height \(-\sigma\tau r\). Both fit in the vertical sections of (36), because the slopes have absolute value at most \(T+b<2\tau\). The whole intervening segments to the raw origin fit by convexity. The two endpoint sections recover \(l,r\) for a given sign. At \(x=0\) opposite links allow different half sections, while \(D_*\) allows only the raw origin. Thus distinct endpoint pairs on one sign give distinct sources and different signs and \(D_*\) cannot coincide. Each list below uses each degenerate pair at most once per sign.

When fewer than \(\ell\) retained links are needed, pad the retained family with distinct sets
\[
                          (1-\lambda)D+\lambda F_{\rm raw},
                              \qquad 0<\lambda<1,
\]
where \(D\) is a retained proper link. These sets contain \(D\), lie in \(F_{\rm raw}\) and have strictly increasing support in a direction where \(h_D<h_{F_{\rm raw}}\). Avoid the finitely many collisions with existing sets. They preserve both intersections and (U*). In (S*) their distance is at most that of \(D\) and their first support is at least that of \(D\), so they preserve that condition as well. No padding is counted as an omitted source.

For a link the distance at \(X_{\rm raw}\) is zero for \(r\le0\), and \(\tau r/\sqrt{1+r^2}\) for \(r>0\). In the latter case the perpendicular foot
\[
                  \left(\frac{\tau}{1+r^2},
                         \frac{-\sigma r\tau}{1+r^2}\right)
\]
lies in \(F_{\rm raw}\) on the positive-\(x\) part of the active line and satisfies the other constraint. The maximum retained distance, including padding, is therefore
\[
        r_I=\frac{\tau b}{\sqrt{1+b^2}},\quad
        z=\frac{b}{\sqrt{1+b^2}},\quad
        \Gamma=1-\frac{t^L\sqrt{1+b^2}}{2b}.                            \tag{39}
\]
Every link is near at \(X\). The terminal source is far with distance \(\tau\).

### 7.3. Verification of (S*) after translation

Fix any raw point \((x,y)\) of the domain. A nonhorizontal test vector can be scaled to \(v_0=(-s,\nu)\), \(\nu=\pm1\). The exact orthogonality requirement is
\[
                         \nu(y-y_0)=s(x+w_0).                          \tag{40}
\]
For a raw source \(D\) write \(W=h_D(v_0)+h_P(-v_0)\). We must prove
\[
             \sqrt{1+s^2}\operatorname{dist}((x,y),D)\le K W .
\]
Here supports and distances in \(W\) are calculated before translation. Since \(P\subseteq D\), two points in \(P\), at \(x=0\) and \(x=-H\) with vertical coordinates of magnitude at most \(Hb\), give \(W\ge H(|s|-b)\). Distance to \(P\) is at most \(3\tau\). At \(x\le0\) use the point on a wedge edge at that \(x\), and at \(x\ge0\) use the raw origin. Thus the claim holds for \(|s|\ge4\tau\) for small \(\tau\), since \((x'-b)/\sqrt{1+(x')^2}\) increases for \(x'\ge4\tau\). Unit horizontal directions have width at least \(H\) and satisfy the same bound directly.

It remains to take \(|s|\le4\tau\), so \(\sqrt{1+s^2}\le1+8\tau^2\). For a link of sign \(\sigma\) and \(\nu=-\sigma\), compare \((-H,-\sigma2\tau)\) in the link with \((-H,-\sigma eH)\) in \(P\). Then \(W\ge2\tau-Hb\), sufficient by the \(3\tau\) distance bound.

For \(\nu=\sigma\) use the raw origin and the respective points \((-H,\sigma lH)\), \((-H,-\sigma eH)\) to obtain
\[
 W\ge H[(s+l)_++(e-s)_+]
    = H[G+(-s-l)_++(s-e)_+].                                         \tag{41}
\]
Vertical correction to the active link line stays inside the domain by Section 7.2. Thus writing \(\beta=\operatorname{dist}((x,y),D_\sigma[l,r])\), equation (40) gives
\[
 \begin{array}{ll}
 x\ge0:&
 \beta\le(\sigma y+rx)_+
       \le \tau(G'+B_\sigma)+(\tau+w_0)(s-e)_+,\\
 x<0:&
 \beta\le(\sigma y+lx)_+
       \le H(-s-l)_++w_0(s-e)_++\tau B_\sigma .
 \end{array}                                                         \tag{42}
\]
For example the first expression before taking its positive part is
\((s-e)(x+w_0)+G'x+\tau B_\sigma\). For \(x<0\) it is
\((s+l)x+w_0(s-e)+\tau B_\sigma\).
By (38),
\(\tau(G'+B_\sigma)(1+\chi\tau^2)\le KH G\).
Furthermore \(\max(H,\tau+w_0)(1+8\tau^2)\le KH\) for small \(\tau\). Comparing (41)–(42) term by term proves the required estimate, including \(l=r\).

For \(D_*\), both terminal slopes \(T-e\) are positive. The same endpoint calculation as (41) gives
\[
                          W\ge H\max(T,|s|-b).
\]
At \(x\ge0\) use the distance to the raw origin. In the rectangle (40) gives \(|y|\le4\tau^2\) since \(O=(0,0)\). The distance times \(\sqrt{1+s^2}\) is at most \(\tau(1+16\tau^2)=KHT\). In the trapezoid the half-height for \(x\ge0\) is at most
\[
                \frac{2\tau^2+2\tau^2 H}{H+\tau}\le5\tau^2 .
\]
Thus the product is at most
\(\tau\sqrt{(1+25\tau^2)(1+16\tau^2)}\le\tau(1+64\tau^2)=KHT\).
At \(x<0\), \((x,0)\in D_*\), and (40) gives \(|y|\le H(|s|+b)\) since \(|x+w_0|\le H\). For \(|s|\le T/2\) this is at most \(HT\) eventually. For \(|s|>T/2\) it is at most \(2H(|s|-b)\), because \(b=o(T)\). Either estimate suffices at \(K=4\). This completes the proof of (S*) for every source and every direction, including at the translated origin.

### 7.4. The displayed certificate and the thin sign

Use the two true rows
\[
        w_1=(a,1)/\varepsilon,\qquad w_2=(f,-1)/\varepsilon.
\]
Each corresponds to the initial constraint of its retained sign and supports that link at the raw origin. They sum to \(u=(1,0)\). Normalizing them as in (4) gives
\[
 c=\frac{b(\sqrt{1+a^2}+\sqrt{1+f^2})}
             {\varepsilon\sqrt{1+b^2}},\qquad
 S=((a-f)/\varepsilon,2/\varepsilon)                                  \tag{43}
\]
for \(\xi=(+1,-1)\). This vertex maximizes \(N\), since the two equal signs give \(V=0\) and the other mixed signs reverse \(V\). Also
\[
    U_+\cdot Y=(f w_0+y_0)/\varepsilon,\qquad
    U_-\cdot Y=(a w_0-y_0)/\varepsilon.                               \tag{44}
\]

The examples have either \(a=f=b\), or \(a<0<f\le b\) with \(O=(0,0)\) or \(y_0=a w_0\). In the symmetric case \(|b_X|=|y_0|/[b(\tau+w_0)]<1\). In the other cases \(b_X\le0\) and \(|b_X|\le(f-a)/\varepsilon\), by direct substitution. In all cases (7) gives
\[
       s_+=2(b+f)/\varepsilon,\qquad
       G_+(s)=\frac{2}{\varepsilon}
                          \left(\frac{\varepsilon s}{2}-f,1\right).
                                                                         \tag{45}
\]
Indeed \(z\|T_0\|/\sqrt{1-z^2}=2b/\varepsilon\) and \(\kappa_+=2f/\varepsilon\). The second entry of the maximum in (7) is at least the first. Thus the open scale range for plus corresponds exactly to slopes greater than \(b\). In the symmetric case this holds for minus as well, with the vertical sign reversed.

For slopes greater than \(b\), a plus link covers precisely its closed slope interval. Outside that interval a value strictly above zero is witnessed on the appropriate endpoint section \(x=-H\) or \(x=\tau\). A minus link has strictly positive support in the tested direction at \(x=0\). This reasoning is in raw coordinates, where the reference value at the contact point is zero. Translation subtracts the same linear value on both sides of the covering test. Together with Section 7.2 it proves that exactly the indicated external plus links count as near covering sources whenever those links have nonempty interiors above \(b\). The terminal source is far, and padding belongs to \(I\). This checks the extended range, including the effect of the assigned origin.

## 8. Rectangles for the power law and multiplier loss

Use even \(h=2m+2\), the rectangle of (36), and \(O=(0,0)\). Thus \(B_\sigma=0\) in (38) and \(\Lambda_\sigma=0\). In the following lists a retained chain ends at width \(P_\sigma=b+\lambda_{-\sigma}\). Its last slope is \(b\). The external chain starts at that same width. This joining width is written in both lists and creates no extra link. A chain described as going from \(T^j\) to \(T\) in powers uses \(T^j,T^{j-1},\ldots,T\) and has \(j-1\) links.

### 8.1. Sharp growth for every retained count

Set \(k=b_\ell\) and choose
\[
 \varepsilon=T^{L+k},\quad P_+=T^L,\quad P_-=T^{L+1},\quad
 b=\frac{P_++P_--\varepsilon}{2},\qquad a=P_--b,\quad f=P_+-b .       \tag{46}
\]
Then \(a+f=\varepsilon\), \(a<0<f\le b\), \(|a|\le b\) for small \(\tau\). On both signs use consecutive powers from \(T^{L+k}\) to \(T\). Retain the first \(k\) plus links and the first \(k-1\) minus links. When \(k=1\), retain the degenerate minus link \([\varepsilon,\varepsilon]\) in width coordinates before the minus powers begin. Every power step has equality in (38), and the degenerate step satisfies (38) as \(T<1\).

If \(\ell=2\) this gives two retained sources. For odd \(\ell\ge3\) it gives \(2k-1=\ell\), and for even \(\ell\ge4\) it gives \(2k-1=\ell-1\) before one padding source. There are \(m\) external plus links, \(m+1\) external minus links and \(D_*\). All external links have strictly positive width increment. The plus sign is thin by (45).

From (39) and (43) we have
\[
 \begin{aligned}
 2b&=T^L(1+T-T^k),\\
 c&=T^{-k}(1+T-T^k)(1+O(b^2)),\\
 \Gamma&=1-\frac{(t/T)^L\sqrt{1+b^2}}{1+T-T^k}.
 \end{aligned}                                                        \tag{47}
\]
Thus \(\rho\to2\), \(t^k c\to1\), and \(\Gamma/t\to0\) for \(k=1\) or \(\Gamma/t\to1\) for \(k>1\). In particular \(\ell=2\) already realizes \(tc\to1\) at second-order equality, and \(\ell\ge3\) realizes the limiting multiplier penalty with \(tc\to\infty\).

### 8.2. A prescribed finite limit of \(tc\)

First let \(0<B\le1\) and \(\ell\ge2\). Set
\[
    \varepsilon=T^{L+1}/B,\qquad b=f=T^L/2,\qquad a=\varepsilon-b .
\]
Here \(P_+=T^L\), \(P_-=\varepsilon\). Retain the plus link \([\varepsilon,P_+]\) and the degenerate minus link \([\varepsilon,\varepsilon]\), in width coordinates. Pad as necessary. The external plus list is \(T^L,\ldots,T\), and the external minus list is \(\varepsilon,T^L,\ldots,T\). The first transition from \(\varepsilon\) to \(T^L\) is strictly increasing for small \(\tau\) and satisfies \(\varepsilon\ge T^{L+1}\). All other transitions satisfy (38). We again have \(m,m+1\) external links and the terminal source. Equations (39), (43) give \(tc\to B\), \(\Gamma=O(t^2)\).

For \(B\ge1\) and \(\ell\ge3\) set
\[
 \varepsilon=T^{L+1}/B,\qquad P_+=T^L,\qquad P_-=T^{L+1},\qquad
 b=(P_++P_--\varepsilon)/2,\quad a=P_--b,\quad f=P_+-b .
\]
Retain the plus list \(\varepsilon,TP_+,P_+\) and the minus list \(\varepsilon,P_-\). Use the external powers from \(P_+\) and \(P_-\) respectively to \(T\), and include \(D_*\). The two initial transitions to \(T^{L+1}\) are allowed by \(\varepsilon\ge T^{L+2}\) for sufficiently small \(\tau\). When \(B=1\) each initial pair is degenerate, once on each sign. The subsequent transitions are strict. The three retained links can be padded to any prescribed \(\ell\ge3\). Now
\[
 2b=T^L[1+T(1-1/B)],\qquad tc\longrightarrow B,\qquad
                  \Gamma/t\longrightarrow1-1/B .
\]
In both parts \(\rho\to2\), the plus sign is thin, and the multiplier contribution in N3 is attained.

## 9. Trapezoids for the position of the common point

Take the trapezoid of (36). For a given sign, a convenient way to prescribe \(j\) external links is to start at the terminal width \(T\) and prepend a width \(T(G'+B')\) to the current first width \(G'\), doing this \(j\) times. The new initial width is
\[
            T^{j+1}+B'\sum_{i=1}^j T^i .                              \tag{48}
\]
This enforces (38) whenever \(B'\ge B_\sigma\) and the resulting widths are nondecreasing in forward order. For \(B'=O(T^L)\) and \(j=m\), each of the \(m\) forward steps is strict for small \(\tau\). Indeed the smallest width used as \(G'\) in this recursion is at least \(T^m\), so \(T(G'+B')/G'\le T+O(T^2)<1\). With \(B'=0\) the same strictness holds for \(j=m+1\). Write \(\Sigma_m=\sum_{i=1}^m T^i=T+O(T^2)\).

### 9.1. Odd \(h\). Both positional tests are available

Fix \(W_0\ge0\), \(-1\le\theta\le1\), and take
\[
 \begin{gathered}
 w_0=W_0\tau,\qquad D=(1+|\theta|)W_0,\qquad
 a=f=b=\frac{T^L}{2-D\Sigma_m},\qquad y_0=\theta b w_0 .
 \end{gathered}
\]
The denominator is positive eventually, (37) holds and \(B_\sigma=(1+\sigma\theta)W_0 b\le Db\). On each sign retain the degenerate link at width \(2b=\varepsilon\). Use \(m\) external links from (48) with \(B'=Db\), since their initial width is \(T^L+Db\Sigma_m=2b\). For the retained links (38) follows from \(T(2+D)\le2\). Counting \(D_*\) gives \(2m+1\) external sources. Pad the two retained links to \(\ell\). Both signs are thin.

Equations (39), (43)–(44) yield
\[
 c=1,\qquad u\cdot Y=W_0\tau,\qquad \Lambda_\sigma=(1+\sigma\theta)W_0,
 \qquad
 \Gamma=1-(t/T)^L\sqrt{1+b^2}\,(1-D\Sigma_m/2).
\]
Consequently \(\rho\to2\) and \(\Gamma/t\to D/2\), the larger of the two positional terms. The cases \(\theta=\pm1\) put the common point on a wedge boundary and are included in the same test.

### 9.2. Even \(h\). A displacement of fixed size

Fix \(0<w_0<1\), take \(a=f=b=T^L/2\), and set \(y_0=-bw_0\). Now \(B_+=0\), \(B_-=2bw_0/\tau\), and \(w_0<H\) eventually. Use a degenerate retained link at \(2b\) on each sign and pad to \(\ell\). The external plus links are the \(m\) power steps from \(2b=T^L\) to \(T\).

For minus, first form \(m\) external links by (48) with \(B'=B_-\) and denote their first width by \(G_0=T^L+B_-\Sigma_m\). Prepend \(2b\), giving one additional external minus link. Here \(B_-=O(T^{L-1})\), so the \(m\) recursive steps are strict since \(G'\ge T^m\) and \(T(G'+B_-)/G'=O(T)\). The prepended step is strict since \(G_0>2b\). For its constraint and that of the degenerate minus link we have
\[
        \frac{T(G_0+B_-)}{2b}
             =T+\frac{T w_0}{\tau}(1+\Sigma_m)\longrightarrow w_0/K<1,
             \qquad
        \frac{T(2b+B_-)}{2b}\le\frac{T(G_0+B_-)}{2b}.
\]
Thus (38) holds everywhere. The external counts are \(m,m+1,1\) for plus, minus and the terminal source. Formula (45) gives a thin plus sign, while the minus range uses \(m+1\) near sources.

We obtain \(c=1\), \(u\cdot Y=w_0\), \(\Lambda_+=0\), \(2U_-\cdot Y/(cd)=2w_0/\tau\), and \(\Gamma=O(t^2)\). Hence even at second-order equality the axial displacement can stay positive for even \(h\). The unbounded ratio on the minus side is outside the thin-sign hypothesis.

### 9.3. Even \(h\). Simultaneous equality in the two losses

Fix \(\ell\ge3\), \(B\ge1\) and \(0<w_0<1\). Take
\[
 \begin{gathered}
 \varepsilon=T^{L+1}/B,\qquad B_+=w_0\varepsilon/\tau,\qquad B_-=0,\\
 P_+=T^L+B_+\Sigma_m,\qquad P_-=T^{L+1},\\
 b=(P_++P_--\varepsilon)/2,\quad a=P_--b,\quad f=P_+-b,\quad y_0=a w_0 .
                                                                         \tag{49}
 \end{gathered}
\]
These choices satisfy (37) and give exactly the two \(B_\sigma\)'s stated above, since \(a+f=\varepsilon\). For small \(\tau\), \(a<0<f\le b\), \(|a|\le b\), \(b\sim T^L/2\) and \(B_+=O(T^L)\).

Use \(m\) external plus steps with \(B'=B_+\) and \(m+1\) external minus steps with \(B'=0\) in (48). They begin at \(P_+\) and \(P_-\). Retain the two plus steps and one minus step with lists
\[
                \varepsilon,\ T(P_++B_+),\ P_+,
            \qquad\quad \varepsilon,\ P_- .
\]
For plus put \(G_1=T(P_++B_+)\). We have \(G_1\ge T^{L+1}\ge\varepsilon\), \(G_1<P_+\) eventually and
\[
                 \frac{T(G_1+B_+)}{\varepsilon}
                     =\frac{T w_0}{\tau}+\frac{T G_1}{\varepsilon}
                       \longrightarrow w_0/K<1 .
\]
Thus the first retained plus step satisfies (38), and the second has equality. For minus use \(\varepsilon\ge TP_-\) eventually, with a degenerate link when \(B=1\). These three retained sources are distinct and can be padded. The terminal source completes the count \(2m+2\), and the plus sign is thin.

The axial component is \(u\cdot Y=w_0\). Equation (44) gives \(U_+\cdot Y=w_0\), \(U_-\cdot Y=0\). Moreover
\[
 \frac{2b}{T^L}
   =1+T(1-1/B)+\frac{w_0T}{B\tau}\Sigma_m
   =1+T\left(1-\frac{1}{B}+\frac{w_0}{KB}\right)+o(T).
\]
By (39), (43) and \(T/t=1+O(\tau^2)\), we therefore have
\[
 tc\to B,\qquad
 \Lambda_+=\frac{2w_0}{c\tau}\to\frac{2w_0}{KB},\qquad
 \frac{\Gamma}{t}\to 1-\frac{1}{B}+\frac{w_0}{KB}.
\]
This is the simultaneous equality in N4, with both contributions strictly positive when \(B>1\).

### 9.4. Actual radii and the order of the quantifiers

Fix \(q,\ell,n\) in the relevant case, fix \(R\) and \(K=4\), and fix the example parameters \(B,W_0,\theta,w_0\) that occur in that case. Choose \(\tau\) sufficiently small depending on those data. All lists then obey (38), and every nondegenerate step and every required distinctness condition holds. Each family has exactly \(q\) distinct sources, with exactly \(\ell\) retained. The finite padding choices can be made separately at each scale.

In every construction \(b\) extends analytically to \(\tau=0\) with leading term \(\tau^L/(2K^L)\). The quotients involving \(1/\tau\) in the width formulas have removable singularities there. After dilation the actual error is
\[
       r_I(\tau)=\frac{R\tau b}{\sqrt{1+b^2}}
                =\frac{R}{2K^L}\tau^{L+1}(1+O(\tau)).
\]
Analyticity gives positive derivative for all sufficiently small positive \(\tau\). Thus for every sufficiently small prescribed radius \(r>0\) one may choose \(\tau\) with \(r_I(\tau)=r\). The limits above hold through these radii. This proves the claimed sharpness at \(K=4\) and the stated quantifiers in N4.

## 10. Scope of the checks and dependencies

### 10.1. What was checked

The independent written mathematical review of N1–N4 passed with corrections. The corrections include fixed parameters before passage to the limit, the positive part in (27), counting each sign over its own extended range, and the full link, degeneracy, distinctness and translated-section checks for the examples. The sharpness guarantee recorded here uses \(K=4\). The proof of the multiplier bound uses all \(q\) sources in Section 4 and removes every retained index in Section 5. The simultaneous loss uses the actual endpoints of the same source in Section 6.

The table below reports the earlier exploratory checks using rational polygon data and interval bounds for square roots. A separate independent audit tested 228 samples across the same five families. All 86,908 oriented boundary checks passed. Exact reproduction of the earlier samples, boundary subdivisions, 3,900 parameter choices and 5,184 endpoint comparisons remains on hold because the original paper did not include the complete parameter lists or code.

| Earlier family | Instances | Source-edge pieces checked in the two orientations |
|---|---:|---:|
| Rectangular power examples | 72 | 25,440 |
| Rectangular multiplier tradeoffs | 60 | 13,680 |
| Trapezoids, including 24 odd, 18 even and 54 mixed instances | 96 | 25,616 |

The polygon checks compared support fans and projections and subdivided boundary edges at changes of supporting vertex. Separate arithmetic checks covered 3,900 displaced-test parameter choices and 5,184 translated endpoint comparisons, including repeated parameter values. These units of counting differ. The samples do not establish any uniform limit or the validity of (S2) in a continuum of examples. The general proofs use the scale inequalities and the all-direction estimates above. In particular, the scope of the numerical work does not enlarge the range of sharpness claimed in N4.

### 10.2. Internal references and outstanding work

**[P]** *Sharp Hölder exponents for repairing proper subfamily intersections under a full-family distance identity*. Extension 3, audited English working paper of 24 December 2026, cited as [PS] in [J]. The reference version is **extension-03-sharp-proper-subfamily-intersection-repair-exponents-english-audited-2026-12-24.md**, 57,784 bytes and 780 LF characters, SHA-256 **af5790ad726f417abe58f18dc4fdafd339ad1e0b4ed5d5267dee1c1fe890600e**. Sections 1–3 of [P] give the class, the signed support comparison and the logarithmic count. The proof here uses true normals at \(Y\) throughout.

**[J]** *The second asymptotic term and the structure of near equality in proper-subfamily intersection repair*. Extension 3, audited English working paper of 24 December 2026, J1–J35. The reference version is **extension-03-proper-subfamily-second-asymptotic-term-and-near-equality-structure-english-audited-2026-12-24.md**, 97,618 bytes and 1,301 LF characters, SHA-256 **1a13076d0400777c31ad3f00519dd849f6491d2b6821e38dd404bff3ce30fc24**. The corrected edition subsequently passed the final independent comparison. Section 3.1 identifies the results used here.

**Status.** This edition of N1–N4 can be considered for publication only after a final independent comparison with the reviewed English text confirms the edits. The exact best coefficient at all finite scales in the general unresolved range \(h\ge3,\ \min(\ell,n)\ge3\) remains **HOLD**. There has been no peer review, Lean verification or external primary-source comparison. Novelty and priority remain unassessed.
