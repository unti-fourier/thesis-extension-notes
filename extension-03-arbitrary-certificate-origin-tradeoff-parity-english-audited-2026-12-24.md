# Extension 3. A tradeoff between certificate growth and the position of the origin for proper subfamilies

*Parity of the retained count · N5 · English working paper · 24 December 2026*

**Research status.** The restricted inequality and the counterexample below passed an independent written mathematical audit with the supplements incorporated here. The independent full-text audit of the English manuscript returned **PASS**. This audited English working paper updates only the review status and the references to [J] and [N]. A final independent comparison of these edits is pending. This working paper is not a candidate for publication at this stage. It has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.

## Abstract

We retain \(\ell\) members of a finite family of compact convex sets and omit \(h=2m+2\ge4\) members. Distance to the full intersection equals the largest individual distance on the evaluation domain. A second hypothesis controls sections through a specified common point. Along sequences approaching the sharp leading constant for repair of the retained intersection, we consider arbitrary finite normal certificates at the true projection. For odd \(\ell\), and also for \(\ell=2\), the normalized growth of a certificate and a signed contribution from the position of the common point have sum at most one in the limit superior. No bound on the rate of approach to the leading repair coefficient is needed.

The proof counts all sources at one point, then estimates the same covering intervals at a second point. Two retained sources require an additional exclusion argument. For every even \(\ell\ge4\) a planar family violates the inequality, including under a first-order bound on the normalized deficit. One extra interval on a specific side accounts for the difference.

## 1. Setting and statement

### 1.1. Data and distance hypotheses

Fix integers \(q,\ell,n,m\) and real numbers \(K,R\) with
\[
 2\le\ell<q,\qquad n\ge2,\qquad K,R\ge1,\qquad
 h=q-\ell=2m+2,\quad m\ge1 .
\]
Set
\[
 L=m+1,\qquad p=L+1,\qquad B=b_\ell=\left\lceil\frac{\ell}{2}\right\rceil .
\]
Work in a real Euclidean space \(E\) of actual dimension \(n_0\le n\). All section tests are made in that space. Let \(F\subset E\) be nonempty, compact and convex with \(\operatorname{diam}F\le R\). There are exactly \(q\) distinct nonempty compact convex sources \(D_i\subseteq F\), \(i\in[q]=\{1,\ldots,q\}\), with a specified common point \(O\). A source may equal \(F\). Translate by \(-O\) so that the common point is zero. In coordinates before translation, orthogonality at a point \(Z_{\rm raw}\) means \(v\cdot(Z_{\rm raw}-O)=0\).

For \(\varnothing\ne J\subseteq[q]\) put \(P_J=\bigcap_{i\in J}D_i\) and \(P=P_{[q]}\). Write \(\Pi_D\) for Euclidean projection on a nonempty closed convex set, \(h_D(v)=\max_{W\in D}v\cdot W\) for support of a nonempty compact set, \(h_i=h_{D_i}\), \(\beta_i(Z)=\operatorname{dist}(Z,D_i)\), and \(x_+=\max(x,0)\). Assume
\[
 \operatorname{dist}(Z,P)=\max_{i\in[q]}\beta_i(Z)
                 \qquad(Z\in F),                                           \tag{U}
\]
\[
 \max\{\beta_i(Z),\beta_j(Z)\}
   \le K\,[h_i(v)+h_j(-v)]
 \quad(Z\in F,\ \|v\|=1,\ v\perp Z,\ i,j\in[q]).                          \tag{S2}
\]
All ordered pairs, both orientations and repeated indices are allowed. The distance identity concerns the full family only.

We recall the equivalent support conditions from [PS, §1.1].
\[
 h_P(w)=\min_{i\in[q]}h_i(w)\qquad(w\in E),                                \tag{U*}
\]
\[
 \beta_i(Z)\|v\|\le K[h_i(v)+h_P(-v)]
                 \qquad(Z\in F,\ v\perp Z,\ i\in[q]).                     \tag{S*}
\]
Indeed, choose any \(Z_i\in D_i\). If their convex hull misses \(P\), let \(A_0,B_0\) be a closest pair in the hull and \(P\), respectively. Then
\((A_0-B_0)\cdot(Z_i-B_0)\ge\|A_0-B_0\|^2>0\) for every \(i\). Since \(A_0\in F\), (U) and \(B_0\in P\) give \(B_0=\Pi_{D_i}A_0\) for some \(i\), contradicting this inequality. Thus the hull meets \(P\). Choosing every \(Z_i\) to maximize the same linear functional gives (U*), using \(P\subseteq D_i\) for the reverse inequality. Conversely, for \(Z\notin P\) minimize the support in direction \(Z-\Pi_P Z\). The minimizing source has projection \(\Pi_P Z\), proving (U). For (S*) minimize the second support in (S2) over **all** \(q\) sources and scale. Conversely apply (S*) with both orientations and use \(P\subseteq D_i,D_j\).

### 1.2. Sequences and certificates

For each datum choose a retained set \(I\subsetneq[q]\) of size \(\ell\), calling the remaining indices external. At \(X\in F\) with \(X\notin P_I\) put
\[
 Y=\Pi_{P_I}X,\qquad d=\|X-Y\|,\qquad
 r_I=\max_{i\in I}\beta_i(X),\qquad u=(X-Y)/d,\qquad z=r_I/d .
\]
The error \(r_I\) is the actual maximum over all retained sources. A radius used to bound a class of errors would be a separate variable. Define
\[
 \begin{gathered}
 t=\frac{d}{K(R-d)},\qquad C=t^{-1},\qquad A=1+C,\qquad
 \rho=\frac{d^p}{(KR)^L r_I},\\
 \Gamma=1-\frac{\rho}{2(1-d/R)^L}=1-\frac{t^L}{2z}.
 \end{gathered}                                                           \tag{1}
\]
With the five parameters \(q,\ell,n,K,R\) fixed first and \(m\) determined by \(q-\ell\), consider any sequence with
\[
           0<r_I<d<R,\qquad d\longrightarrow0,\quad \rho\longrightarrow2 .
                                                                            \tag{2}
\]
The space within its dimension bound, the sets, the assigned point, the retained indices and \(X\) can vary. All asymptotics in the upper bound refer to (2), with any further subsequence specified. The symbol \(\lesssim\) allows a constant independent of the datum and the number of certificate terms, with dependence on the fixed parameters and any explicitly fixed subsequence bounds. We use \(\gtrsim\) for the reverse comparison, \(\asymp\) for both and \(\sim\) for a ratio tending to one. In particular
\[
 \frac dR=\frac{Kt}{1+Kt},\qquad
 z=\frac{t^L}{\rho(1+Kt)^L}\sim\frac{t^L}{2}.
                                                                            \tag{3}
\]
No quotient is taken at \(d=0\), \(z=0\), \(z=1\) or \(d=R\).

A certificate at the true projection is any finite representation
\[
 \begin{gathered}
 u=\sum_{j=1}^{J_*} w_j,\qquad w_j=\mu_j n_j,\qquad
 \mu_j>0,\quad\|n_j\|=1,\quad \iota(j)\in I,\quad
 n_j\in N_{D_{\iota(j)}}(Y),\\
 M=\sum_j\mu_j,\qquad\alpha_j=\mu_j/M,\qquad c=zM .
 \end{gathered}                                                           \tag{4}
\]
Here \(N_D(Y)=\{a:a\cdot(W-Y)\le0\ \text{for all }W\in D\}\). Existence follows by applying the normal cone identity \(N_{P_I}(Y)=\sum_{i\in I}N_{D_i}(Y)\) from [J, (J5)] to \(u\in N_{P_I}(Y)\). We use every such representation, allowing repeated or unused sources, arbitrarily many terms at each datum and arbitrary positive length ratios. There is no minimality requirement on \(M\). Deleting a zero term or shortening a representation leaves \(I,r_I,\ell,h\) unchanged. A finite-penalty approximation alone does not supply (4).

Testing at zero and at \(\Pi_{D_{\iota(j)}}X\) yields
\[
 0\le h_{\iota(j)}(n_j)=n_j\cdot Y,\qquad n_j\cdot u\le z,\qquad
 0\le u\cdot Y\le R-d,\qquad c\ge1 .                                      \tag{5}
\]
For the last two assertions use \(u\cdot X=u\cdot Y+d\le R\) and sum the signed axial components of the rows. Negative axial components are allowed.

### 1.3. Maximizing signs and actual coverage

Choose any \(\xi\in\{-1,1\}^{J_*}\) maximizing \(N\) in
\[
 \begin{gathered}
 S=\sum_j\xi_j w_j,\qquad \mathcal L=S\cdot u,\qquad
 T_\xi=S-\mathcal L u,\qquad b_X=\frac{S\cdot X}{u\cdot X},\\
 V=S-b_Xu,\qquad N=\|V\|,\qquad w=N/M,\qquad v=V/N\quad(N>0).
 \end{gathered}                                                           \tag{6}
\]
This gives the maximum over the entire coefficient cube by convexity. We have \(V\perp X\), \(T_\xi\perp u\). The sum of the positive axial components of the rows is at most \(c\), and the signed sum is one. Moreover \(|S\cdot Y|\le u\cdot Y\). Consequently
\[
 |\mathcal L|\le2c-1,\qquad |b_X|\le\max(1,|\mathcal L|)\le2c-1 .
                                                                            \tag{7}
\]

For \(\sigma\in\{+1,-1\}\) define
\[
 \begin{aligned}
 a_{-\sigma}&=(1-\sigma b_X)_+,\qquad
 \kappa_\sigma=\max(1,\sigma b_X)-\sigma\mathcal L,\\
 s_\sigma&=\max\left\{1+\max(1,|b_X|),
            \kappa_\sigma+\frac{z\|T_\xi\|}{\sqrt{1-z^2}}\right\},\\
 H_\sigma(s)&=\sigma V+(s-a_{-\sigma})u
              =\sigma T_\xi+(s-\kappa_\sigma)u .
 \end{aligned}                                                            \tag{8}
\]
We call a source a covering source for a direction \(G\) if \(h_i(G)\le G\cdot Y\). The reference point in this definition remains \(Y\) throughout. For the original test (8), near means \(\beta_i(X)<d\) and far means \(\beta_i(X)\ge d\). Define \(r_\sigma^{\rm ext}\) as the number of distinct near external sources covering \(H_\sigma(s)\) for at least one \(s>s_\sigma\). Count all ties in this open range, including isolated contacts. A contact only at the starting value does not count.

A sign is **thin** if \(r_\sigma^{\rm ext}=m\). This definition uses the whole sign-specific extension in [J, §7.1]. Section 2 verifies that a thin sign exists eventually. Choose any such sign. Put
\[
 U=U_\sigma=\frac{u-\sigma S}{2}=\sum_{\xi_j=-\sigma}w_j,\qquad
 g=U\cdot u,\qquad W_0=U\cdot Y .
                                                                            \tag{9}
\]
The vectors \(U,u-U\) are nonnegative combinations of retained normals. In particular \(0\le W_0\le u\cdot Y\le R-d\). In raw coordinates \(W_0=U\cdot(Y_{\rm raw}-O)\).

### 1.4. Result and limits of the assertion

**Theorem N5.** Under (U), (S2) and (2), for every sequence of certificates (4), maximizing signs (6) and thin choices (8)–(9), if \(\ell\) is odd or \(\ell=2\), then
\[
 \boxed{\displaystyle
   \limsup\left(t^B c+\frac{U_\sigma\cdot Y}{K(R-d)}\right)\le1 .}
                                                                            \tag{N5}
\]
In particular no additional assumption \(\Gamma=O(t)\) is needed. For \(\ell=2\), if \(tc\to A_1>0\) and \(U_\sigma\cdot Y\to Rw_0\), then \(A_1+w_0/K\le1\).

For every even \(\ell\ge4\) and every \(m\ge1\), the extension of (N5) to all certificates is false. For \(K=4,\ R=1\), in actual dimension two, and any fixed \(0<w_0<1\), the construction below has a maximizing sign choice and a thin sign with
\[
 \rho\to2,\qquad \Gamma/t\to1,\qquad
 t^B c+\frac{U_\sigma\cdot Y}{K(R-d)}\longrightarrow 1+\frac{w_0}{K}>1 .
                                                                            \tag{10}
\]
Thus even the additional rate condition \(\Gamma=O(t)\) cannot restore the unrestricted statement. These are assertions about limits with fixed parameters. We make no claim of a best finite-scale constant.

## 2. Covering intervals and angular estimates

### 2.1. A length bound in logarithmic coordinates

We use the calculation of [PS, (P12)–(P14)] with a variable start. Suppose scales \(s>s_b>0\) are covered by finitely many sources, with each actual covering set an interval. Suppose the parameters \(D>0,\ C_*>0\) and numbers \(y_i\ge0\) satisfy, whenever source \(i\) covers,
\[
     D y_i\le C_*s,\qquad s-s_b\le(D+s)y_i .                              \tag{11}
\]
If \(j\) distinct indices with \(y_i<1\) actually cover on this range, then
\[
                   D\le s_b\big[(1+C_*)^{j+1}-1\big].                    \tag{12}
\]
Indeed, for two scales \(s\le s'\) in one near interval,
\[
 \frac D s-\frac D{s'}\le\frac{D y_i}{s}\left(1+\frac D{s'}\right)
                  \le C_*\left(1+\frac D{s'}\right).
\]
Hence its image in \(\log(1+D/s)\) has length at most \(\log(1+C_*)\). All far indices combined lie in \(s\ge D/C_*\), costing at most one more such length. Closures taken after the actual count cover the endpoints as well. This proves (12). In all applications the covering sets are intervals because the support of an affine vector function minus its value at \(Y\) is convex in \(s\).

### 2.2. The original covering test

For \(s>s_\sigma\) we have
\[
 H_\sigma(s)=\sum_j(s-\max(1,\sigma b_X)+\sigma\xi_j)w_j .
\]
All coefficients are positive. The complementary vector \(-\sigma V+a_{-\sigma}u\) has nonnegative coefficients \(\max(1,\sigma b_X)-\sigma\xi_j\). Thus each direction supports \(P_I\) at \(Y\), and (U*) gives a covering source for \(H_\sigma(s)\). Since
\[
 H_\sigma(s)\cdot(X-Y)=d(s-\kappa_\sigma)>r_I\|H_\sigma(s)\|,
\]
testing at \(\Pi_{D_i}X\) excludes every retained source, even one unused in (4). The strict inequality follows by squaring the second threshold in (8) after moving \(\kappa_\sigma\) to the left.

Let \(y_i=\beta_i(X)/d\). For any covering source,
\[
   s-\kappa_\sigma\le (N+s-a_{-\sigma})y_i,\qquad Ny_i\le Cs.              \tag{13}
\]
For the first bound apply coverage at the same projection and the triangle inequality. For the second, \(u\cdot(Y-W)\le R-d\) for every \(W\in F\), since \(u\cdot(X-W)\le R\). Hence on \(D_i\),
\(\sigma V\cdot(W-Y)\le(s-a_{-\sigma})(R-d)\).
On \(P\) the complementary direction gives
\(-\sigma V\cdot(W-Y)\le a_{-\sigma}(R-d)\).
Add the two support bounds and apply (S*) at \(X\) with test vector \(\sigma V\). This recovers [J, (J8)] and implies (11) with \(D=N,\ C_*=C,\ s_b=s_\sigma\).

There is a far external source by (U) and \(P\subseteq P_I\). A source covering opposite signs at two allowed scales must satisfy \(u\cdot(W-Y)\le0\) throughout that source, by adding the covering inequalities and using \(s>a_{-\sigma}\) on each side. Such a source is far. In particular the near counts for the two signs are disjoint.

### 2.3. Precise inputs from [J]

The concentration estimates used here are [J, (J13)–(J14), (J25), §§6.3 and 9.5]. For clarity, with
\[
 \omega=\frac{2z}{\sqrt{1-z^2}},\qquad
 E_1=\max\{t,\omega A^L/w-1\},\qquad s_j^{\rm ang}=\sin\angle(n_j,\mathbb Rv)
\]
they give, eventually along (2),
\[
 \begin{gathered}
 w\to1,\qquad
 \sum_j\alpha_j s_j^{\rm ang}=O(t^m),\qquad
 \sum_j\alpha_j(s_j^{\rm ang})^2=O(t^m E_1^{1/6}+z)=o(t),\\
 \sum_{\xi_j=+1}\alpha_j=\tfrac12+O(t^m),\qquad
 \sum_{\xi_j=-1}\alpha_j=\tfrac12+O(t^m).
 \end{gathered}                                                           \tag{14}
\]
Here \(h\) is even and \(E_1\to0\) by (3) and \(w\to1\), so the second moment is \(o(t)\) even for \(m=1\). The estimates apply eventually with \(w\ge0.9\), \(z\le t^2\). They use the general starting scale \(2c/\sqrt{1-z^2}\). We use the dimension-dependent version for arbitrary finite repetitions. The reductions in [J] preserve the barycenter and an angular moment in at most \(n_0+2\) terms, then the barycenter and both moments in at most \(n_0+3\) terms, with the maximizing lines compared before transferring the estimates. This makes the constants uniform in \(J_*\) for the fixed dimension bound. We never identify the actual list with a minimizing or shortened one.

By (3), (6) and (14),
\[
                 N\sim 2c C^L,\qquad s_\sigma=O(c).                     \tag{15}
\]
The second estimate also uses (7) and \(\|T_\xi\|\le M\). If one side had at most \(m-1\) near covering sources, (12) would give \(N=O(c C^m)\), contradicting (15). Thus both sides have at least \(m\). Their sum is at most \(h-1=2m+1\), giving a thin sign as claimed. Either choice works when both are thin. No equality of the two counts is presumed.

### 2.4. The opposite sign group

For the chosen thin \(\sigma\) put \(R_*=\sum_{\xi_j=-\sigma}\alpha_j\). The opposite sign estimate [J, (J21)] gives
\[
 D_\sigma=\sum_{\xi_j=-\sigma}\alpha_j
                \left(1-\frac{n_j\cdot u}{z}\right)
             =R_*-\frac gc=o(1),\qquad \frac gc\longrightarrow\frac12 .
                                                                            \tag{16}
\]
Here is a direct check of the part of that estimate we need. By (12), (15) and thinness, \(s_\sigma\ge(2-o(1))c\). For either sign \(\eta\),
\(1+\eta\mathcal L=2\sum_{\xi_j=\eta}w_j\cdot u
       \le2c\sum_{\xi_j=\eta}\alpha_j\).
If the first entry of the maximum in (8) gives \(s_\sigma\), then
\(s_\sigma\le\max\{2,c(1+O(t^m))\}\), so \(c\to1\) along this branch. The whole nonnegative defect is \(1-1/c\), forcing (16). On the second branch \(z\|T_\xi\|\le c\) gives \(\kappa_\sigma\ge(1-o(1))c>0\). If \(\sigma b_X>1\), then \(\sigma\mathcal L\ge\sigma b_X\) by \(|S\cdot Y|\le u\cdot Y\), which contradicts that positivity. Hence \(\kappa_\sigma=1-\sigma\mathcal L=2g\). Since \(g/c\le R_*\to1/2\), (16) follows in this case too.

Write \(N'=\|U\|\), \(p_U=U/N'\). From (7), (9) and
\[
 2U=(1-\sigma b_X)u-\sigma V
\]
we obtain
\[
 N'\sim M/2\sim c C^L,\qquad \|p_U+\sigma v\|=O(z).                       \tag{17}
\]
The following two estimates will be used together.
\[
 \boxed{\begin{aligned}
 \sum_{\xi_j=-\sigma}\alpha_j\|n_j-p_U\|&=O(t),\\
 \sum_{\xi_j=-\sigma}\alpha_j\|n_j-p_U\|^2&=o(t).
 \end{aligned}}                                                          \tag{18}
\]
To see the orientation explicitly let
\(\lambda_j=(n_j\cdot X)/(u\cdot X)\). By (5) and the absolute axial sum,
\[
 \sum_j\alpha_j|\lambda_j|
 \le\frac{u\cdot Y+d(2c-1)}{M(u\cdot Y+d)}\le2z .
\]
Maximization of the scalar product with \(v\) makes \(\xi_j\) agree with the sign of \(v\cdot(n_j-\lambda_j u)\) whenever that product is nonzero. If its chosen sign disagrees with \(v\cdot n_j\), then \(|v\cdot n_j|\le|\lambda_j|\), including a zero adjusted product. Thus
\[
 1-\xi_j v\cdot n_j\le(s_j^{\rm ang})^2+2|\lambda_j|,\qquad
 \|n_j-\xi_jv\|\le s_j^{\rm ang}+1-\xi_jv\cdot n_j .
\]
Also \(\|n_j-\xi_jv\|^2=2(1-\xi_jv\cdot n_j)\). Sum and use (14), (17) and \(z=O(t^L)\). This proves (18) without any first-order deficit assumption.

## 3. Two points for two different estimates

On a subsequence with \(t^B c\to0\), (N5) follows from \(0\le W_0\le R-d\) and \(K\ge1\). It suffices to work on arbitrary subsequences with
\[
                         t^B c\ge a_0>0 .                                \tag{19}
\]
Indeed, a fixed positive violation of the proposed limit superior implies such a lower bound. Then \(c\to\infty\), \(W_0=O(cd)\) since \(B\ge1\) and \(d\sim KRt\), and \(U\cdot X=gd+W_0\asymp cd>0\).

### 3.1. Constructing the two points

Choose \(1<\nu<L\) and apply the **opposite original sign** in (8) at \(s=Nt^\nu\). This satisfies \(s/c\to\infty\), so it is an allowed scale. For a covering source take \(Q=\Pi_{D_i}X\). By (13),
\[
 \|Q-X\|\le d\,t^{\nu-1},\qquad
 N\sigma v\cdot Q\ge d[s-\kappa_{-\sigma}-(s-a_\sigma)y_i]
                       \ge (1-o(1))ds .                                  \tag{20}
\]
For the second inequality expand
\(H_{-\sigma}(s)\cdot(X-Q)\ge H_{-\sigma}(s)\cdot(X-Y)\)
and use \(v\cdot X=0\). Now
\[
 2U\cdot Q=2U\cdot X+(1-\sigma b_X)u\cdot(Q-X)-\sigma Nv\cdot Q .
\]
The last term is at most \(-(1-o(1))ds\), whereas the first two are \(O(cd)\). Thus \(U\cdot Q<0\). On \([X,Q]\) take \(Z\) with \(U\cdot Z=0\). The fractional displacement from \(X\) is \(O(c/s)\), giving
\[
           \|Z-X\|=O(dc/(Nt))=O(dz/t)=o(d).
\]
Since \(U\cdot X=W_0+gd>W_0\ge0\), there is also \(Z_0\in[X,Z]\) with \(U\cdot Z_0=W_0\). These points belong to \(F\). They coincide when \(W_0=0\). In summary,
\[
 \begin{array}{ll}
 U\cdot(Z_0-Y)=0,& \delta_0=u\cdot(Z_0-Y)\sim d,\\
 U\cdot Z=0,& \delta=u\cdot(Z-Y)\sim d .
 \end{array}                                                             \tag{21}
\]
In particular \(\delta,\delta_0>0\) eventually. The first point permits a common starting value for both signs. The second keeps the position term in a one-sided estimate.

### 3.2. Counting all sources at \(Z_0\)

Put
\[
 \eta_0=\frac{W_0}{u\cdot Z_0},\qquad V_0=U-\eta_0u,\qquad
 N_0=\|V_0\|,\quad C_0=\frac{K(R-d)}{\delta_0},\quad
 y_i^0=\frac{\beta_i(Z_0)}{\delta_0}.
\]
Here \(u\cdot Z_0=u\cdot Y+\delta_0>0\), so \(0\le\eta_0\le1\). We have \(V_0\perp Z_0\), \(N_0\sim N'\sim c C^L\), and \(C_0\sim C\). Use the following two new directions for \(s>1\).
\[
 \begin{aligned}
 G_+(s)&=U+(s-1)u= V_0+(s-1+\eta_0)u,\\
 G_-(s)&=su-U= -V_0+(s-\eta_0)u .
 \end{aligned}                                                           \tag{22}
\]
The labels \(+,-\) in (22) refer to the new pair after the original thin sign has been fixed. Both are nonnegative combinations of retained normals, since \(G_-(s)=(u-U)+(s-1)u\). Each has a covering source by (U*). At this stage **all \(q\) sources** are eligible.

For the first direction use the complement \(u-U=-V_0+(1-\eta_0)u\), and for the second use \(U=V_0+\eta_0u\). The two axial coefficients of a direction and its complement are nonnegative and add to \(s\). The argument of (13), now applying (S*) at \(Z_0\) to \(\pm V_0\), gives
\[
                N_0y_i^0\le C_0s,\qquad s-1\le(N_0+s)y_i^0 .             \tag{23}
\]
For the latter bound evaluate coverage at \(\Pi_{D_i}Z_0\) and use
\[
 G_+(s)\cdot(Z_0-Y)=(s-1)\delta_0,\qquad
 G_-(s)\cdot(Z_0-Y)=s\delta_0 .
\]
At the other point \(G_+(s)\cdot(Z-Y)=(s-1)\delta-W_0\). Dropping \(W_0\) there would invalidate a common count starting at one.

Now near means \(y_i^0<1\). All retained sources are near, because
\(\beta_i(Z_0)\le r_I+\|Z_0-X\|=o(d)\) for \(i\in I\). There is a far source by (U), since \(u\cdot(Z_0-W)\ge\delta_0\) on \(P\). It is external. A near source cannot cover both new signs at any two scales \(s,s'>1\). Adding the inequalities on that source gives
\((s+s'-1)u\cdot(W-Y)\le0\), forcing its distance from \(Z_0\) to be at least \(\delta_0\).

Write \(r=m+B\) for a **count** in the rest of the proof. Let \(j_+,j_-\) count the distinct near indices covering somewhere on each full open range of (22). By (19),
\[
 N_0\gtrsim C^{L+B}=C^{r+1},\qquad
 j_++j_-\le q-1=
 \begin{cases}
  2r&\ell\ \text{odd},\\
  2r+1&\ell\ \text{even}.
 \end{cases}
\]
Applying (12) to (23) with start one shows that each count is at least \(r\) eventually. Otherwise \(N_0=O(C^r)\). At least one count is therefore \(r\), and
\[
        N_0\le(1+C_0)^{r+1}-1,\qquad c=O(t^{-B}).                        \tag{24}
\]
This deduction precedes every retained-source exclusion below. In particular, for \(\ell=2\) it gives \(1/c\gtrsim t\), and (19) then yields \(c\asymp1/t\).

## 4. The positional loss when \(j_-\le r\)

For odd \(\ell\) both counts are exactly \(r\). We prove the desired bound whenever \(j_-\le r\), leaving the verification for \(\ell=2\) to Section 5.

Set \(F_0=N_0/C_0\), which tends to infinity. By (23) a far source at \(Z_0\) can cover only at \(s\ge F_0\). Thus \((1,F_0)\) is covered on the minus side by at most \(r\) actual near intervals. Intersect them with \((1,F_0)\), drop empty intersections and take closures. Finiteness and continuity give a cover of \([1,F_0]\) by intervals on which the corresponding support inequalities hold also at the endpoints.

Keep these same directions, intervals, indices and reference point \(Y\). Evaluate distances and sections at \(Z\), writing
\[
 C'=\frac{K(R-d)}{\delta},\qquad
 \chi=\frac{W_0}{\delta},\qquad y_i'=\frac{\beta_i(Z)}{\delta}.
\]
Since \(U\perp Z\), (S*) with \(-U\) and the complement \(U\) gives \(N'y_i'\le C's\). In detail, coverage yields \(-U\cdot(W-Y)\le s(R-d)\) on \(D_i\), and \(U\cdot(W-Y)\le0\) on \(P\). Further,
\(G_-(s)\cdot(Z-Y)=s\delta+W_0\).
Projection on the same source therefore gives
\[
                    N'y_i'\le C's,\qquad
                    s+\chi\le(N'+s)y_i'.                                \tag{25}
\]
We do not require equality of the near index sets at the two points.

On any closed interval \([l_i,h_i']\) of this cover, use the lower endpoint for the first inequality and the upper endpoint for the second. It follows that
\[
 h_i'+\chi\le\overline C\,l_i,\qquad
 \overline C=C'\left(1+\frac{F_0}{N'}\right)\sim C .
\]
Take a chain beginning at one by choosing at each step an interval starting at or before the current endpoint and extending farthest to the right. Unless the current endpoint is \(F_0\), such an extension exists by finiteness and coverage. At most \(r\) intervals are used. The first reaches at most \(\overline C-\chi\). Each further step multiplies the preceding upper bound by at most \(\overline C\) after omission of a nonpositive term. As \(\overline C>1\) eventually,
\[
                   F_0\le\overline C^{\,r-1}(\overline C-\chi).            \tag{26}
\]
Here \(r\) is fixed. The relative estimates \(N_0\sim c C^L,\ C_0\sim C\) and (24) give
\[
 \frac{F_0}{C^r}=t^B c+o(1),\qquad
 \frac{\chi}{\overline C}
   =\frac{W_0}{K(R-d)}\frac{1}{1+F_0/N'}
   =\frac{W_0}{K(R-d)}+o(1).
\]
Boundedness of \(t^B c\) is what permits an additive \(o(1)\) in the first formula. Divide (26) by \(C^r\) and use \(\overline C/C\to1\). This proves (N5) for odd \(\ell\).

## 5. Two retained sources

Here \(\ell=2,\ B=1,\ r=m+1\). The count \(j_-=r+1\) is still possible by counting alone. We first exclude one retained source on the minus side. We then force at least \(m+1\) near external indices on the plus side.

### 5.1. Excluding a retained source from the entire minus range

For each \(i\in I\) let
\[
 \begin{gathered}
 Q_i=\Pi_{D_i}X,\qquad e_i=(X-Q_i)/r_I,\qquad \|e_i\|\le1,\\
 \mathcal J_i=\{j:\xi_j=-\sigma,\ \iota(j)=i\},\quad
 R_i=\sum_{j\in\mathcal J_i}\alpha_j,\qquad
 \mathbf E_i=\sum_{j\in\mathcal J_i}\alpha_j(n_j-p_U).
 \end{gathered}
\]
These \(Q_i\) are projections of the original \(X\). Set \(\delta_i=1-p_U\cdot e_i\ge0\) for all \(i\in I\). By (18) and Cauchy–Schwarz,
\[
 \sum_{i\in I}\|\mathbf E_i\|=O(t),\qquad
 \|\mathbf E_i\|^2\le R_i\sum_{j\in\mathcal J_i}\alpha_j\|n_j-p_U\|^2
             =R_i\,o(t).                                                 \tag{27}
\]
This holds also when \(R_i\) tends to zero, and \(\mathbf E_i=0\) if \(R_i=0\). Write \(A_*=N'/M\). Since \(\sum_{\xi_j=-\sigma}\alpha_j n_j=A_*p_U\),
\[
 \begin{aligned}
 R_*-A_*&=\tfrac12\sum_{\xi_j=-\sigma}\alpha_j\|n_j-p_U\|^2=o(t),\\
 \bar\delta&=1-\frac{g}{zN'}=o(1),\\
 D_\sigma&=R_*-\frac gc=R_*\bar\delta+o(t).
 \end{aligned}                                                           \tag{28}
\]
In the last two lines use \(zN'=c A_*\), \(A_*\to1/2\) and (16). The difference in the last line is \((R_*-A_*)(1-\bar\delta)\). We allow either sign for \(\bar\delta\).

Suppose every \(i\in I\) with \(R_i>0\) covers \(G_-(s_i)\) at some \(s_i>1\). At \(Q_i\), coverage gives
\[
 0\ge d^{-1}G_-(s_i)\cdot(Q_i-Y)
    =s_i(1-z\,u\cdot e_i)-g+zN'p_U\cdot e_i .
\]
Consequently for each such \(i\),
\[
 \boxed{\displaystyle
   \delta_i\ge
          \bar\delta+\frac{1-z}{zN'} .}                                  \tag{29}
\]
On the other hand \(n_j\cdot(Q_i-Y)\le0\) for \(j\in\mathcal J_i\), so \(n_j\cdot e_i\ge n_j\cdot u/z\). On summing over the groups,
\[
 \boxed{\begin{aligned}
 \sum_i R_i\delta_i
 &\le D_\sigma+\sum_i \mathbf E_i\cdot e_i\\
 &\le D_\sigma+\sum_i\|\mathbf E_i\|\|e_i-p_U\| .
 \end{aligned}}                                                          \tag{30}
\]
The last inequality uses \(\sum_i \mathbf E_i\cdot p_U=A_*-R_*\le0\).

Initially \(\|e_i-p_U\|\le2\), so (27)–(30) bound the sum of \(R_i(\delta_i-\bar\delta)\) above by \(O(t)\). All nonzero terms are positive by (29). Hence individually \(R_i(\delta_i-\bar\delta)=O(t)\). For every \(R_i>0\),
\[
 \|e_i-p_U\|\le\sqrt{2\delta_i}
       \le \sqrt{2|\bar\delta|}+O\!\left(\sqrt{t/R_i}\right).
\]
The first part contributes \(o(t)\) in (30) by (27)–(28). The second contributes at most a sum over two indices of \(O(\sqrt{t/R_i})\,o(\sqrt{R_i t})=o(t)\). By (28) and (30) the sum of \(R_i(\delta_i-\bar\delta)\) is now at most \(o(t)\). Yet (29) bounds it below by
\[
             R_*\frac{1-z}{zN'}\sim\frac1c\gtrsim t
\]
using (24). This contradiction excludes at least one retained source from every minus scale \(s>1\). The assertion is about a single index excluded throughout the range. It holds even if only one retained source is represented in the opposite group.

### 5.2. A strict plus threshold and the external count

Put
\[
     B_0=\frac{z\|U-gu\|}{\sqrt{1-z^2}},\qquad
     s_b^+=1+(B_0-g)_+ .
\]
Since \(U-gu\perp u\),
\[
     G_+(s)=(U-gu)+(s-1+g)u .
\]
For \(s>s_b^+\), the axial component is strictly greater than \(B_0\). Equivalently,
\(G_+(s)\cdot(X-Y)>r_I\|G_+(s)\|\). Every retained source is therefore excluded by its projection of \(X\). The threshold uses the orthogonal component \(U-gu\) exactly. The cut at \(s_b^+\) is open, so equality at that endpoint causes no problem.

By (16)–(17), \(g/N'=O(z)\), \(B_0/c\to1/2\) and \(g/c\to1/2\). Thus \(s_b^+=1+o(c)=o(c)\) on (19). If at most \(m\) near external sources covered on this range, use (23) at \(Z_0\) and \(s-s_b^+\le s-1\) in (12). Then
\[
 N_0\le s_b^+\big[(1+C_0)^{m+1}-1\big]=o(c C^L),
\]
contrary to (17) and (21). At least \(m+1\) near external sources cover the plus sign. Of the \(2m+2\) external indices, at least one is far and none of these near plus indices can cover the minus sign at any scale \(s>1\). The minus count is at most \(m\) external indices and one retained index. Hence \(j_-\le m+1=r\). Section 4 completes the proof for \(\ell=2\), and the subsequence argument in Section 3 gives the stated limit superior.

This proof does not infer width equivalence from minimum total mass. The two-sided width conclusion in [J, (J19)] is stated under the hypothesis that both extended counts equal \(m\). Only the chosen sign has been required to be thin here.

## 6. A finite-scale test for a merged link

We isolate a necessary section inequality for a proposed merger of two constraints into a single retained source. This calculation explains the limitation of a finite-scale interpretation of the \(\ell=2\) bound. It is independent of the proof of (N5).

### 6.1. A point on a translated section

Use \(K=4,\ R=1\), fix \(m\ge1,\ 0<w_0<1,\ A_1>0\), and take \(\tau>0\) sufficiently small. Set
\[
 \begin{gathered}
 H=1-\tau-12\tau^2,\qquad T=\frac{\tau(1+64\tau^2)}{KH},\qquad
 D_j(T)=\sum_{i=1}^j T^i,\qquad D_0(T)=0,\\
 F_{\rm raw}=\operatorname{conv}\{(-H,\pm2\tau),(\tau,\pm2\tau^2)\}.
 \end{gathered}                                                           \tag{31}
\]
The functions \(D_j(T)\) in the construction are scalar power sums. The sets in the construction will be denoted by their signs and endpoints. Choose
\[
 \varepsilon=\frac{T^{L+1}}{A_1},\qquad
 2b=T^L+\frac{w_0\varepsilon}{\tau}D_m(T),\qquad a_{\rm M}=\varepsilon-b .
\]
Then \(2b/T^L\to1\), \(-b<a_{\rm M}<0\) eventually. In raw coordinates take
\[
 \begin{aligned}
 O&=(-w_0,a_{\rm M}w_0),\\
 D&=F_{\rm raw}\cap\{y+a_{\rm M}x\le0,\ y+bx\le0\},\\
 P&=F_{\rm raw}\cap\{x\le0,\ bx\le y\le-a_{\rm M}x\}.
 \end{aligned}
\]
Consider any proposal with this full intersection and this source. The point \(O\) belongs to \(P\), and \(P\subset D\). Merging consecutive plus links keeps the two outer constraints, with boundary slopes \(a_{\rm M}\) on \(x<0\) and \(b\) on \(x>0\). Only the resulting source and the full intersection enter the test. Put
\[
              Z_{\rm raw}=(\tau,b\tau+w_0\varepsilon),
              \qquad v_0=(-b,1).
\]
The height is \(O(\tau^{L+1})\), hence strictly less than \(2\tau^2\) eventually. We have \(v_0\cdot(Z_{\rm raw}-O)=0\) exactly. The sum of opposite supports is unaffected by translation. In raw coordinates \(h_D(v_0)=H\varepsilon\), attained at \((-H,Ha_{\rm M})\), and \(h_P(-v_0)=0\).

The perpendicular foot on \(y+bx=0\) has abscissa
\[
     x_*=\tau-\frac{b(2b\tau+w_0\varepsilon)}{1+b^2}\in(0,\tau).
\]
Its height \(-bx_*\) has magnitude \(o(\tau^2)\), so the foot lies inside the trapezoid and satisfies \(y+a_{\rm M}x\le0\). The distance to \(D\) is exactly \((2b\tau+w_0\varepsilon)/\sqrt{1+b^2}\). Thus (S*) requires
\[
   2b\tau+w_0\varepsilon\le KH\varepsilon,\qquad
   \frac{2b\tau+w_0\varepsilon}{KH\varepsilon}
       =\frac{A_1}{1+64\tau^2}+\frac{w_0(1+D_m(T))}{KH}\le1 .             \tag{32}
\]
For any sequence of such mergers satisfying (S*) with \(\tau\downarrow0\), this yields \(A_1+w_0/K\le1\). A strict excess above one in the limit forces a section violation for all sufficiently small \(\tau\).

### 6.2. Equality in the limiting comparison

A limit of one does not decide (32) at a prescribed positive scale. For \(m=1,\ K=4,\ w_0=3/4,\ A_1=13/16\), the exact ratios are
\[
 \begin{array}{c|c}
 \tau& (2b\tau+w_0\varepsilon)/(KH\varepsilon)\\ \hline
 1/128&4233407080/4238372297<1\\
 1/512&17530921608544/17526204060425>1 .
 \end{array}
\]
Passing this one test only checks the indicated direction and point. A complete construction must handle all sections through the assigned common point.

## 7. A counterexample for every even retained count at least four

### 7.1. Parameters and two lists of widths

Fix \(m\ge1,\ \ell=2B\ge4,\ K=4,\ R=1,\ 0<w_0<1\). Use the domain and the functions in (31) in actual dimension two. From now on replace the opening and slopes of Section 6 by
\[
 \begin{aligned}
 \varepsilon&=T^{L+B},\qquad B_+=w_0\varepsilon/\tau,\qquad B_-=0,\\
 P_+&=T^L+B_+D_m(T),\qquad P_-=T^{L+1},\\
 b&=(P_++P_--\varepsilon)/2,\qquad
 a=P_--b,\qquad f=P_+-b .
 \end{aligned}                                                           \tag{33}
\]
The symbols \(P_+,P_-\) here are scalar widths. We have \(a+f=\varepsilon\), \(b\sim T^L/2\), and
\[
 -b<a<0<f<b<T/2
\]
for small \(\tau\). Indeed \(a+b=P_->0\), \(b-f=P_--\varepsilon>0\) since \(B\ge2\), and \(P_-=o(b)\). The domain has diameter at most one because
\((H+\tau)^2+16\tau^2\le1\) eventually. Take
\[
 O=(-w_0,aw_0),\qquad X_{\rm raw}=(\tau,0),\qquad Y_{\rm raw}=(0,0).
                                                                            \tag{34}
\]
We shall verify the projection and all hypotheses before evaluating (10).

For a sign \(\sigma\) set \(\lambda_+=a,\ \lambda_-=f,\ e=\lambda_{-\sigma}\). A **link** from width \(G\) to \(G'\) denotes the single source
\[
 D_\sigma[l,r']=F_{\rm raw}\cap\{\sigma y+lx\le0,\ \sigma y+r'x\le0\},
             \qquad l=G-e,\quad r'=G'-e .                               \tag{35}
\]
Each consecutive pair in the following lists gives one link of its sign.
\[
 \begin{aligned}
 p_0&=\varepsilon,\qquad
 p_i=T^{L+B+1-i}+B_+D_{L+B-i}(T)
                           &&(1\le i\le L+B),\\
 q_i&=T^{L+B-i}            &&(0\le i\le L+B-1).
 \end{aligned}                                                           \tag{36}
\]
The plus list is \(p_i\), the minus list \(q_i\). Both begin at \(\varepsilon\) and end at \(T\). The first actual slopes are \(a\) and \(f\). We have
\[
        p_{B+1}=P_+,\qquad q_{B-1}=P_- .
\]
Retain the first \(B+1\) plus links and the first \(B-1\) minus links. The last retained slope on each side is \(b\). The remaining links number \(m\) on plus and \(m+1\) on minus. Include one further external source
\[
       D_*=F_{\rm raw}\cap\{y+(T-f)x\le0,\ -y+(T-a)x\le0\}.               \tag{37}
\]
This gives \(2B\) retained and \(2m+2\) external sources without padding.

### 7.2. The extra first step is strict

The first two plus widths have the same pure power term. Their actual difference is
\[
                  p_1-p_0=B_+D_{L+B-1}(T)>0 ,                           \tag{38}
\]
since \(w_0>0\). For \(1\le i<L+B\),
\[
                 p_{i+1}-p_i=T^{L+B-i}(1-T-B_+)>0
\]
eventually. The minus list is strictly increasing as \(0<T<1\). Every link obeys
\[
                      G\ge T(G'+B_\sigma).                              \tag{39}
\]
Equation (36) gives \(p_i=T(p_{i+1}+B_+)\) for \(1\le i<L+B\) and \(q_i=Tq_{i+1}\) for \(0\le i<L+B-1\). For the first plus transition,
\[
 \frac{T(p_1+B_+)}{\varepsilon}
   =\frac{T^{B+1}P_++B_+D_{B+1}(T)}{\varepsilon}
   =T+\frac{w_0D_{L+B}(T)}{\tau}
   \longrightarrow\frac{w_0}{K}<1 .
\]
Thus the extra first link exists and its inequality (39) is strict. Both facts are needed.

### 7.3. Geometry, distinct sources and exact distances

We use raw coordinates until the sign calculation in Section 9. Each link has \(\lambda_\sigma\le l<r'\le T-e\). On \(x\le0\) its active line is \(\sigma y+lx=0\), and on \(x\ge0\) it is \(\sigma y+r'x=0\). The endpoints at \(x=-H,\tau\) have heights \(\sigma Hl,-\sigma\tau r'\). They lie in the vertical sections since every slope has absolute value at most \(T+b<2\tau\) eventually and \(H<1\). The segments to the raw origin lie inside the domain by convexity. The endpoint sections thus recover the ordered pair of slopes for a given sign. Distinct pairs give distinct sources. At \(x=0\) the two signs have opposite half sections and \(D_*\) has only the origin. This proves distinctness across all \(q\) indices.

The two initial constraints, one from each sign, force \(\varepsilon x\le0\). At \(x\le0\) those constraints imply every later one, including (37). Hence
\[
        P=P_I=F_{\rm raw}\cap\{x\le0,\ fx\le y\le-ax\}.                 \tag{40}
\]
The wedge edges fit in the domain as just shown. In particular \(O\in P\) for \(w_0<H\). The projection of \(X_{\rm raw}\) is \(Y_{\rm raw}\), and the same holds for \(D_*\) since it contains the origin and lies in \(x\le0\). Thus \(d=\tau\).

For \(r'\le0\) the link contains \(X_{\rm raw}\). For \(r'>0\) the foot
\[
           \left(\frac{\tau}{1+(r')^2},
                   -\frac{\sigma\tau r'}{1+(r')^2}\right)
\]
is on the positive-\(x\) part of the active segment and satisfies the other cut. The link distance is therefore \(\tau(r')_+/\sqrt{1+(r')^2}\). It is strictly below \(d\) for every link. The largest retained distance is achieved at \(r'=b\), giving
\[
                   r_I=\frac{\tau b}{\sqrt{1+b^2}},\qquad
                   z=\frac b{\sqrt{1+b^2}} .                             \tag{41}
\]

### 7.4. The full support identity in every direction

By homogeneity take a direction \((\lambda,\sigma)\) with \(\sigma=\pm1\), or a horizontal direction. For \(\lambda\le\lambda_\sigma\) the first link and \(P\) both have support \(H(\lambda_\sigma-\lambda)\). Use the initial inequality and the common point \((-H,\sigma H\lambda_\sigma)\). For \(l\le\lambda\le r'\), the tested vector is a convex combination of the bounding normals of that link. The support is zero on the link and on \(P\). These intervals cover up to \(\lambda=T-e\). For \(\lambda\ge T-e\) the terminal source has support zero, by (37) and \(x\le0\). In the horizontal directions \(D_*\) and \(P\) both reach \(x=0\) and \(x=-H\). The zero vector is immediate. This proves (U*) and hence (U), including all interval endpoints.

## 8. Every section through the prescribed common point

Let \((x,y)\in F_{\rm raw}\) be arbitrary. For a nonhorizontal vector use positive scaling to write \(v_0=(-s,\nu)\) with \(\nu\in\{+1,-1\}\). The translated orthogonality condition is exactly
\[
                          \nu(y-aw_0)=s(x+w_0).                          \tag{42}
\]
For each raw source \(D\) write \(\beta=\operatorname{dist}((x,y),D)\) and
\(W=h_D(v_0)+h_P(-v_0)\). Translation cancels between the two supports. We must show
\[
                       \sqrt{1+s^2}\,\beta\le K W .                     \tag{43}
\]
At \(O\) the distance is zero. The arguments below also allow \(x=-w_0\), since no division by \(x+w_0\) is used.

### 8.1. Horizontal directions, large slopes and opposite orientations

Since \(P\subseteq D\), its two points at the raw origin and at \(x=-H\) with height of magnitude at most \(Hb\) give
\[
                              W\ge H(|s|-b).
\]
Also \(\beta\le\operatorname{dist}((x,y),P)\le3\tau\). At \(x\le0\) compare with a wedge edge at the same abscissa and use \(2\tau+Hb\le3\tau\). At \(x\ge0\) compare with the raw origin. For either unit horizontal vector the support sum is at least \(H\), which suffices. For \(|s|\ge4\tau\) the function \((x'-b)/\sqrt{1+(x')^2}\) is increasing for \(x'\ge4\tau\), and
\[
        KH(4\tau-b)/\sqrt{1+16\tau^2}>3\tau
\]
eventually, since \(K=4\), \(H\to1\) and \(b=o(\tau)\). This proves (43) for these slopes.

For the remaining slopes \(|s|\le4\tau\) use \(\sqrt{1+s^2}\le1+8\tau^2\). If \(D=D_\sigma[l,r']\) and \(\nu=-\sigma\), take \((-H,-\sigma2\tau)\) in the link and \((-H,-\sigma eH)\) in \(P\), where \(e=\lambda_{-\sigma}\). Thus \(W\ge2\tau-Hb\), and \(K(2\tau-Hb)\ge3\tau(1+8\tau^2)\) for small \(\tau\).

### 8.2. Matching orientations for every link

Let \(\nu=\sigma\). Evaluate the first support at the origin and \((-H,\sigma lH)\), and the second at the origin and \((-H,-\sigma eH)\). Then
\[
 W\ge H[(s+l)_++(e-s)_+]
       =H[G+(-s-l)_++(s-e)_+],\qquad G=l+e .                            \tag{44}
\]
Use \(x_+=x+(-x)_+\) in both summands. The corresponding offset in (33) satisfies
\[
                 \tau B_\sigma=w_0(e+\sigma a).
\]
A vertical correction to the active edge stays in the trapezoid by Section 7.3. In the positive half of the domain (42) gives
\[
 \sigma y+r'x=(s-e)(x+w_0)+(r'+e)x+\tau B_\sigma .
\]
In the negative half,
\[
 \sigma y+lx=(s+l)x+w_0(s-e)+\tau B_\sigma .
\]
Taking positive parts and writing \(G'=r'+e\) gives
\[
 \begin{array}{ll}
 x\ge0:&\displaystyle
    \beta\le \tau(G'+B_\sigma)+(\tau+w_0)(s-e)_+,\\
 x<0:&\displaystyle
    \beta\le H(-s-l)_++w_0(s-e)_++\tau B_\sigma .
 \end{array}                                                            \tag{45}
\]
The constant term in either bound, multiplied by \(1+8\tau^2\), is at most \(KH G\), since
\[
       \tau(1+64\tau^2)(G'+B_\sigma)=KH T(G'+B_\sigma)\le KH G
\]
by (39). The other coefficients suffice because
\((1+8\tau^2)\max\{H,\tau+w_0\}\le KH\) eventually. Equations (44)–(45) prove (43) for every matching link, including \(s=-l,e\) and \(x=0\).

### 8.3. The terminal source

For \(\nu=\pm1\) use \(e=\lambda_{-\nu}\). The points \((-H,\nu H(T-e))\) and the origin belong to \(D_*\), and \((-H,-\nu eH)\) and the origin belong to \(P\). Hence
\[
 W\ge H[(s+T-e)_++(e-s)_+]\ge HT,\qquad
 W\ge H\max\{T,|s|-b\}.                                                  \tag{46}
\]
At \(x\ge0\) the half-height is at most its value at zero,
\(2\tau^2(1+H)/(H+\tau)\le5\tau^2\). Comparison with the raw origin gives
\[
 \sqrt{1+s^2}\,\beta\le
 \tau\sqrt{(1+25\tau^2)(1+16\tau^2)}
 \le\tau(1+64\tau^2)=KHT.
\]
At \(x<0\), \((x,0)\in D_*\), so by (42) and \(|x+w_0|\le H\),
\[
        \beta\le |y|\le H(|s|+b)\le 2H\max\{T,|s|-b\}.
\]
For the last inequality, \(|s|+b=(|s|-b)+2b\) and \(2b\le T\). As \(2(1+8\tau^2)\le K\) eventually, (46) proves (43). The zero vector also satisfies (S*). This completes the all-direction verification of (S*) and therefore of (S2) for the whole family.

## 9. The certificate, the two counts and the limiting violation

### 9.1. A genuine two-term certificate

Translate by \(-O\) as in Section 1. Thus \(X=(\tau+w_0,-aw_0)\), \(Y=(w_0,-aw_0)\), \(u=(1,0)\). Use
\[
                w_1=(a,1)/\varepsilon,\qquad
                w_2=(f,-1)/\varepsilon .
\]
These are positive multiples of true normals at \(Y\) of the two initial retained links. Their sum is \(u\), since \(a+f=\varepsilon\). Taking \(\mu_j=\|w_j\|,\ n_j=w_j/\mu_j\) yields (4) and
\[
          M=\frac{\sqrt{1+a^2}+\sqrt{1+f^2}}{\varepsilon},\qquad
          c=\frac{b(\sqrt{1+a^2}+\sqrt{1+f^2})}
                   {\varepsilon\sqrt{1+b^2}}.                           \tag{47}
\]
Take \(\xi=(+1,-1)\). Equal signs give \(V=0\), and opposite choices of the two mixed signs reverse \(V\). Hence this choice maximizes its norm. We have
\[
 \begin{aligned}
 S&=((a-f)/\varepsilon,2/\varepsilon),\qquad
 \mathcal L=1-2f/\varepsilon,\qquad
 b_X=(\mathcal L\tau-w_0)/(\tau+w_0),\\
 U_+&=(f,-1)/\varepsilon,\qquad U_+\cdot Y=w_0 .
 \end{aligned}                                                           \tag{48}
\]
In particular \(\mathcal L<b_X<-1\) for small \(\tau\), since \(\mathcal L<-1\) and \(b_X\) is a strict weighted average of \(\mathcal L\) and \(-1\).

### 9.2. Which original sign is thin

By (41) and \(T_\xi=(0,2/\varepsilon)\),
\[
 \frac{z\|T_\xi\|}{\sqrt{1-z^2}}=\frac{2b}{\varepsilon},\qquad
 \kappa_+=2f/\varepsilon,\qquad \kappa_-=-b_X+\mathcal L .
\]
The first term in the maximum defining \(s_\sigma\) is \(1-b_X\). For plus the second term exceeds it by \(b_X-\mathcal L+2b/\varepsilon>0\). For minus the excess is \(2(b-f)/\varepsilon>0\). Thus for each sign
\[
      \frac{\varepsilon}{2}H_\sigma(s)
        =\left(\frac{\varepsilon}{2}(s-\kappa_\sigma),\sigma\right),
 \qquad s>s_\sigma\ \Longleftrightarrow
               \frac{\varepsilon}{2}(s-\kappa_\sigma)>b .                \tag{49}
\]
In raw coordinates the coverage reference value is zero, because \(Y_{\rm raw}=0\). A link of sign \(\sigma\) covers \((\lambda,\sigma)\) exactly for \(l\le\lambda\le r'\). For \(\lambda<l\) the left endpoint of its active boundary gives a strictly positive value, and for \(\lambda>r'\) the right endpoint does. Opposite links give positive values at \(x=0\). Translation subtracts the same quantity on both sides of the support comparison.

All links are near at \(X\), and the terminal source is far. By (49) precisely the \(m\) external plus links and \(m+1\) external minus links count on their respective sides. The endpoints at \(\lambda=b\) alone do not count. Thus plus is thin and (48) gives the required positional contribution for that very sign.

### 9.3. Locating the extra interval after moving the test

One can take the two points in (21) in the following raw coordinates for this example.
\[
        Z_{0,\rm raw}=(\tau,f\tau),\qquad
        Z_{\rm raw}=(\tau,f\tau+w_0\varepsilon).
\]
Both lie in the narrow section for small \(\tau\), are \(o(\tau)\) from \(X_{\rm raw}\), and satisfy \(\delta_0=\delta=\tau\). Indeed \(U_+\cdot(Z_0-Y)=0\) and \(U_+\cdot Z=0\) after translation. All links are near at \(Z_0\) by their \(O(\tau(T+b))\) distances at \(X\) and the displacement \(f\tau\). The terminal source is far because \(x\le0\) there.

The moved minus direction \(G_-(s)\) in (22) becomes \((\varepsilon s-f,1)\) after positive scaling. It tests the physical plus list over all slopes greater than \(a\). Every one of its \(L+B=m+B+1\) links now counts, including the strict first increment in (38). The moved plus direction becomes \((\varepsilon s-a,-1)\), testing the minus list above \(f\), so \(L+B-1=m+B\) links count. Accordingly \(j_-=r+1,\ j_+=r\). This exhibits the extra interval on precisely the side where Section 4 needs \(j_-\le r\).

### 9.4. The limit

Here \(d=\tau,\ t=\tau/[K(1-\tau)]\) and \(T=t(1+O(t^2))\). From (33),
\[
 \frac{2b}{T^L}=1+T-T^B+\frac{w_0 T^B}{\tau}D_m(T)=1+T+O(T^2).
\]
The final step uses \(B\ge2\), \(D_m(T)=O(T)\) and \(T/\tau=O(1)\). Equations (41), (47) and \(\varepsilon=T^{L+B}\) give
\[
    t^B c=\left(\frac tT\right)^B
              \frac{2b}{T^L}(1+O(b^2))\longrightarrow1 .
\]
Furthermore
\[
 \frac{\rho}{2(1-d/R)^L}
    =\frac{t^L}{2z}
    =\left(\frac tT\right)^L\frac{\sqrt{1+b^2}}{2b/T^L}
    =1-t+O(t^2) .
\]
Thus \(\rho\to2\) and \(\Gamma/t\to1\). Since \(U_+\cdot Y=w_0\),
\[
      \lim_{\tau\downarrow0}\left(t^B c+\frac{U_+\cdot Y}{K(R-d)}\right)
                =1+\frac{w_0}{K}>1 .
\]
This proves (10) for each prescribed even \(\ell\ge4\) and \(h=2m+2\ge4\). Every example uses the actual plane, which is admissible for any dimension bound \(n\ge2\).

## 10. Finite checks and scope of the evidence

The preceding proofs apply to arbitrary sequences in their stated ranges. The following finite calculations test the formulas and conventions separately. They supply no step of the general argument.

### 10.1. The single-section test

For (32) the rational grid consisted of
\[
 m\in\{1,2,4\},\quad \tau^{-1}\in\{128,256,512\},\quad
 w_0=3/4,\quad A_1\in\{1/2,1,5/4,13/16\}.
\]
All 18 cases with limiting ratio above one violated the indicated section inequality. All nine with limit below one passed that test. Of the nine with limit one, six violated it and three passed. The two fractions in Section 6.2 come from this grid. The point, its section and the position and feasibility of its perpendicular foot were checked before the ratios were compared.

### 10.2. The even counterexamples

The finite family for (33)–(49) used
\[
 m\in\{1,2,4\},\quad B\in\{2,3,5\},\quad
 \tau^{-1}\in\{64,128,1024,4096\},\quad w_0\in\{1/4,3/4\}.
\]
Clipping the trapezoid by the defining half-planes gave the polygons directly. Projections were obtained from the polygon edges and checked by the normal inequality at every vertex. The checks used rational arithmetic and, for comparisons involving square roots in (47), enclosing dyadic bounds of width at most \(2^{-256}\) per square root. The comparisons of the expression in (N5) with one were strict throughout this grid.

| Quantity checked | Count |
|---|---:|
| Families | 72 |
| Distinct sources counted within their families | 960 |
| Links with increasing endpoints and the required transition inequality | 888 |
| Original sign counts | 144 |
| Links checked at both endpoints of the moved tests | 888 |
| Angular sectors for (U*) | 2,496 |
| Oriented boundary intervals for (S*) | 29,856 |

For (U*) the direction circle was divided at edge normals, with the two horizontal directions included. On each sector a single source agreed with \(P\) at both bounding rays, and the support of \(P\) was linear there. Subadditivity and inclusion then give equality throughout that sector.

For (S*) the boundary of the domain was split where a perpendicular test direction changes a supporting face of \(D\) or \(P\). For endpoints \(Z_1,Z_2\) of a piece put \(a_i=Z_i-O\), \(b_i=Z_i-\Pi_D Z_i\). Let \(J\) be either rotation by a right angle, and \(W_i=K[h_D(Ja_i)+h_P(-Ja_i)]\). The support sum is linear on the corresponding cone, which can be checked by additivity on its two generating vectors. For \(x,y\ge0\) with \(x+y>0\), consider the homogeneous quartic
\[
  (x+y)^2(xW_1+yW_2)^2-
      \|xa_1+ya_2\|^2\,\|xb_1+yb_2\|^2 .
\]
Its coefficients were nonnegative on every tested piece. The point with normalized weights \(x/(x+y),y/(x+y)\) can use the same convex combination of the two projected points for a distance upper bound. Specifically, its distance is at most \(\|xb_1+yb_2\|/(x+y)\), and (S*) for the vector \(J(xa_1+ya_2)\) follows by squaring. The quartic is zero at \(x=y=0\). Both orientations were checked. Each ray from \(O\) inside the domain extends to the boundary, and convexity of distance with zero value at \(O\) transfers the test inward. The point \(O\) itself is automatic.

There were no discrepancies in the geometric tests. In 69 families the left side inside the limit in (N5) exceeded one. The other three had \(B=5,\ \tau=1/64,\ w_0=1/4\), one for each \(m\). For \(m=1,\ \ell=4,\ w_0=3/4\) the values were approximately
\[
 \begin{array}{c|rrrr}
  \tau^{-1}&64&128&1024&4096\\ \hline
  t^B c+W_0/[K(R-d)]&1.1580644774&1.1817013044&1.1877826307&1.1875977741 .
 \end{array}
\]
The limit is \(19/16=1.1875\). Neither monotonicity nor a violation at every finite scale is needed.

### 10.3. Checks of the counting conventions

A separate check used the rectangular lists of [N, §8.1] at \(m\in\{1,2\}\), \(\ell\in\{2,3,5,7\}\), \(\tau^{-1}\in\{128,512\}\). These 16 families include four with \(\ell=2\). They use \(O=Y_{\rm raw}=0\), so the two evaluation points in (21) can coincide. The checks covered 148 sources, 264 endpoints of 132 links, 384 support sectors and 4,512 oriented boundary intervals. The near counts in (22) were both \(m+B\). For two retained sources the degenerate initial minus link meeting the moved plus start only at \(s=1\) contributed no interval on the strict range. The stated comparisons held in all these cases.

An independent mathematical review also reported a separate set of 28 checks of the two points and moved intervals, comprising four cases with two retained sources, twelve with odd retained count and twelve with even retained count at least four. Those data are separate from the grids above. No aggregate number of independent families is inferred from the different tests.

## 11. Dependencies and review boundary

The class and the logarithmic calculation follow [PS]. The general sequence argument uses the true-projection and angular estimates of the corrected [J], expressly including its uniform treatment of finite repetitions. The signed scales and the convention for the assigned common point agree with [N]. The two evaluation points, the counting order, the two-source exclusion and both planar section calculations have been derived here. The proof of (N5) does not take a growth bound from [N] as an extra hypothesis. In particular (24) is obtained before (29)–(30) are used. No auxiliary argument outside the specified texts is assumed.

The following English research versions are identified by SHA-256 to fix the precise dependencies.

- **[PS]** *Sharp Hölder exponents for repairing proper subfamily intersections under a full-family distance identity*. Audited English working paper, 24 December 2026. The complete English text passed independent written mathematical review after corrections. SHA-256 `af5790ad726f417abe58f18dc4fdafd339ad1e0b4ed5d5267dee1c1fe890600e`.
- **[J]** *The second asymptotic term and the structure of near equality in proper-subfamily intersection repair*. Audited English working paper, 24 December 2026, (J1)–(J35). The corrected edition incorporates the three local corrections required by the full-text mathematical review. Its final independent comparison passed, as recorded in [N, §10.2]. SHA-256 `1a13076d0400777c31ad3f00519dd849f6491d2b6821e38dd404bff3ce30fc24`.
- **[N]** *Extension 3. Growth of arbitrary repair certificates and second-order rigidity of the specified origin*. Audited English working paper, 24 December 2026, N1–N4. The complete English text passed independent written mathematical review. SHA-256 `90ad73ca713f2ed1cd59aca27cfdca2300ca26ce65fe5dac151035a09a9cd506`.

The findings of this paper are limited to (N5) for odd retained counts and for two retained sources, the finite-scale limitation of the merged-link test and the failure of the unrestricted extension in (10). Further sharpness questions and the optimal coefficient at all finite scales remain open here. Independent full-text review of the English manuscript passed. Publication remains on hold pending a final independent comparison of this copy with the reviewed text. The work remains unrefereed and unverified in Lean. External primary sources, novelty and priority have not been assessed.
