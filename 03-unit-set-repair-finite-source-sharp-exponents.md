# Unit set repair for finitely many sources and sharp exponents for supporting half-spaces

*Continuous linear program corrections · Extension 3 · English working paper · 24 December 2026*

**Review status.** The arguments for (G1)–(G6), (A1)–(A9), (B1)–(B8) and (C1) passed an independent written mathematical audit. A separate independent written mathematical audit of the complete English working paper on 24 December 2026 returned **PASS** for the main text, Appendix A and Appendix B. This edition incorporates clarifications from that audit. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.

**Abstract.** A point violates each of at most \(s\) supporting inequalities by at most \(r\). We ask how far it can be from satisfying them simultaneously. Suppose cancelling sections satisfy a linear estimate with constant \(K\), and the evaluation domain has diameter at most \(R\). If the distance to every pairwise source intersection equals the larger of the two individual distances, the sharp bound for the squared repair distance is \(C_sKRr\), with exactly the parity-dependent coefficient for one source. Sharpness persists for every prescribed number of distinct sources used in the measurement, even with a unique source for each supporting row. If we impose the distance identity only on the intersection of all \(q\) available sources, the sharp exponent becomes \(1/(\lfloor(q-1)/2\rfloor+2)\). A planar construction attains this exponent. The distinction comes from the number of sources that can supply supporting inequalities in two opposite families of directions. We also give a criterion for the distance identity, a reduction of section tests to two positions, and an intermediate estimate when all pairs have a common finite repair constant.

## 1. The problem and the results

### 1.1. Sources, positions and distances

We adopt the conventions of [F, Sections 1 and 3.1], [N, Sections 1–2] and [S, Sections 1–2]. Work at one index of a family. The finite-dimensional Euclidean space \(E\) may vary with the index. Let \(F\subseteq E\) be nonempty, compact and convex. There are \(q\ge1\) distinct nonempty compact convex sources \(D_1,\ldots,D_q\) and a specified common point \(p_0\). Translate all sets and points by \(-p_0\). Thus
\[
       0\in D_j\subseteq F,\qquad \operatorname{diam}F\le R,\qquad R\ge1.
\]
The domain itself may be a source. In the original coordinates, each orthogonality equation below uses the displacement from \(p_0\). Each translated support is the original support minus \(v\cdot p_0\). The translation terms cancel in a sum of supports of cancelling vectors.

Write \([q]=\{1,\ldots,q\}\). For a nonempty set of indices \(I\subseteq[q]\), put
\[
 \begin{aligned}
 P_I&=\bigcap_{j\in I}D_j, & P&=P_{[q]},\\
 \beta_j(X)&=\operatorname{dist}(X,D_j),&
 B_I(X)&=\max_{j\in I}\beta_j(X).
 \end{aligned}
\]
For a nonempty compact convex set \(C\), set \(h_C(v)=\max_{Z\in C}v\cdot Z\) and \(W_C(v)=h_C(v)+h_C(-v)\). Write \(h_j=h_{D_j}\). All supports of sets containing zero are nonnegative. Supports are positively homogeneous and subadditive. We use \([x]_+=\max(x,0)\) and \(x_+=[x]_+\). Projection onto a nonempty closed convex set \(C\) is denoted by \(\Pi_C\).

A measurement with an integer budget \(s\ge2\) uses \(1\le b\le s\) positions at this index. Write \(\iota:[b]\to[q]\) for the source assignment and
\[
       q_{\mathrm{used}}=|\iota([b])|\le\min(q,b).
\]
The count \(q\) includes sources absent from the measurement. The count \(q_{\mathrm{used}}\) records distinct sets actually assigned to positions, as in [N] and [S]. Repetitions count separately toward \(b\). Every nonempty sublist is allowed. One may form a new simultaneous list from the same source collection.

Choose \(X\in F\), including boundary points, and an arbitrary unit normal \(n_i\) at each position. Put
\[
 \begin{aligned}
 b_i&=h_{\iota(i)}(n_i), & H_i&=\{Z\in E:n_i\cdot Z\le b_i\},\\
 f_i(Z)&=n_i\cdot Z-b_i,& e&=\max_i[f_i(X)]_+,\\
 Y&=\Pi_{\cap_i H_i}X,& d&=\|X-Y\|.
 \end{aligned}
\]
The target is exactly the intersection of the measured half-spaces in \(E\). There is no further constraint \(Y\in F\). For an unnormalized row \(v\cdot Z\le h_D(v)\), \(v\ne0\), the violation is \([v\cdot X-h_D(v)]_+/\|v\|\). Throughout, \(r\ge0\) satisfies \(e\le r\). Containment gives
\[
             0\le e\le d\le\operatorname{dist}(X,P)\le\|X\|\le R.
\]
The supporting-row modulus \(\Omega_s(r)\) is the supremum of \(d\) over allowed measurements with \(e\le r\). The whole-set modulus \(\Lambda_s(r)\) uses the supremum of \(\operatorname{dist}(X,P_{\iota([b])})\) over lists of length at most \(s\) with \(B_{\iota([b])}(X)\le r\). All moduli take suprema over the permitted indices and experiments and include zero.

### 1.2. Whole-set and section hypotheses

For \(I\ne\varnothing\) the whole-set hypothesis with constant \(L\ge1\) is
\[
          \operatorname{dist}(X,P_I)\le L B_I(X)\qquad(X\in F).
\]
We call the case \(L=1\) **unit set repair** on \(I\). The reverse inequality always holds by containment. We distinguish three requirements.

1. Unit set repair for every pair of sources.
2. Unit set repair for every nonempty subfamily.
3. Unit set repair for the single subfamily \(I=[q]\).

The first two are equivalent by Section 2. The third is a condition on the entire available collection, even when \(q>s\). For \(q\ge3\), even under (S), this condition need not give a uniform linear whole-set repair bound on nonsingleton proper subfamilies. In particular, applying the third requirement afresh to every shortened list would change the problem.

A section test of budget \(\ell\ge2\) has \(2\le b'\le\ell\) positions, with a new assignment \(\kappa:[b']\to[q]\), a point \(Z\in F\), and vectors \(v_i\in E\) satisfying
\[
 \sum_i v_i=0,\qquad v_i\cdot Z=0\quad\text{for every }i,\qquad
 \min_i\|v_i\|=1.
\]
The cost and the modulus are
\[
 \eta=\sum_i h_{\kappa(i)}(v_i),\qquad
 \Xi_\ell(r)=\sup_{\eta\le r}B_{\kappa([b'])}(Z).
\]
All equations are exact. There is no upper bound on lengths or length ratios. Section tests include every choice of two different sources and two copies of any one source. They may use an available source absent from the measurement or from a preceding test. There is no one-position section test.

We use a common constant \(K=K_\Xi\ge1\) with \(\Xi_\ell(r)\le Kr\) for all \(r\ge0\) at the required budgets. Equivalently, for individually nonzero cancelling vectors perpendicular to \(Z\),
\[
       B_{\kappa([b'])}(Z)\le K\,
       \frac{\sum_i h_{\kappa(i)}(v_i)}{\min_i\|v_i\|}.
       \tag{S}
\]
Divide all vectors by the minimum length to see this equivalence. Deleting zero vectors leaves only the surviving positions in the distance conclusion. The class bounds below allow all finite lists. The proofs of the upper estimates need only two-position tests. Section 3 explains why these tests suffice under the full-intersection identity.

If a local section bound holds with constant \(K_0\) up to a common radius \(r_0>0\), use monotonicity at zero and the distance bound \(R\) to take \(K=\max(1,K_0,R/r_0)\). We use this extended constant throughout. A shrinking radius for separate instances need not yield a uniform estimate, as shown in [N, Section 4.4].

### 1.3. The three results

Throughout Theorems A–C, we assume (S) with a common \(K\ge1\) for all two-position tests at every index. The two positions may use any two sources in the available collection, including two copies of the same source.

**Theorem A (all pairs).** Assume unit set repair on every pair. At any fixed budget \(s\ge2\),
\[
 \boxed{\quad d^2\le C_s KRr,\qquad
 C_s=\begin{cases}
       2\sqrt{s-1} & s\ \text{even},\\
       2s/\sqrt{s+1} & s\ \text{odd}.
      \end{cases}\quad}
 \tag{A1}
\]
The inequality is strict for \(d>0\). The coefficient is best possible for each \(1\le q_{\mathrm{used}}\le s\), even when the collection consists exactly of the sources used and each measured row has just one source with that support value. The maximizing point on a supporting face need not be unique. Section 5 gives the corresponding limit of the class modulus.

**Theorem B (full intersection only).** Assume unit set repair on \([q]\). With \(m=\lfloor(q-1)/2\rfloor\),
\[
 \boxed{\quad d^{m+2}\le
        10\cdot6^m(KR)^{m+1}\sqrt{s}\,r.\quad}
 \tag{B1}
\]
For fixed \(q,s,K,R\) with \(s\ge2\), the largest exponent guaranteed by a uniform estimate on this class is
\[
 \boxed{\quad b_q=\frac1{\lfloor(q-1)/2\rfloor+2}.\quad}
 \tag{B2}
\]
Here and below a guaranteed exponent \(\gamma\) means a bound \(d\le C r^\gamma\) for all sufficiently small \(r>0\), with constants uniform over the indicated class. This answer also holds when every available source must occur in the measurement, provided \(s\ge q\) and \(s\ge2\). The lower examples lie in a fixed Euclidean plane. The proof establishes sharpness of the exponent in (B1). The numerical prefactor in (B1) is an upper bound.

**Theorem C (finite pair constants).** Suppose the full intersection has unit set repair and all pairs have a common whole-set constant \(L\ge1\). Then
\[
                   \boxed{\quad d^2\le C_s K L Rr.\quad}              \tag{C1}
\]
This too is strict for \(d>0\). Thus deterioration beyond the square-root exponent in Theorem B requires loss of a uniform pair constant.

| Available sources \(q\) | Unit repair on all pairs | Unit repair on the full intersection only |
|---|---:|---:|
| 1 or 2 | \(1/2\) | \(1/2\) |
| 3 or 4 | \(1/2\) | \(1/3\) |
| 5 or 6 | \(1/2\) | \(1/4\) |
| 7 or 8 | \(1/2\) | \(1/5\) |
| 9 or 10 | \(1/2\) | \(1/6\) |

The entries are sharp exponents for classes at fixed budgets. For the all-pairs column one may enlarge a one-source example by a nested chain if there are more sources than positions, as explained at the end of Section 5. When measuring all sources we always take a budget large enough to do so. A single measured row has \(d=e\).

## 2. Geometry of unit set repair

### 2.1. Three equivalent conditions

**Lemma 1.** Fix any nonempty finite subfamily \(I\). The following conditions are equivalent.
\[
 \operatorname{dist}(X,P_I)=\max_{j\in I}\beta_j(X)
               \quad\text{for every } X\in F.                         \tag{G1}
\]
\[
 \operatorname{conv}\{Z_j:j\in I\}\cap P_I\ne\varnothing
               \quad\text{for every choice }Z_j\in D_j.              \tag{G2}
\]
\[
 \boxed{\quad h_{P_I}(v)=\min_{j\in I}h_j(v)
               \quad\text{for every } v\in E.\quad}                  \tag{G3}
\]
Whenever they hold, the distance identity in (G1) extends to every \(X\in E\).

**Proof.** Suppose (G1) holds and (G2) fails. Put \(C=\operatorname{conv}\{Z_j:j\in I\}\) for a choice witnessing the failure. The disjoint compact convex sets \(C,P_I\) have a nearest pair \(W\in C,\ Q\in P_I\) with \(u=W-Q\ne0\). In particular \(W=\Pi_C Q\) and \(Q=\Pi_{P_I}W\). The first projection inequality gives \(u\cdot(Z_j-W)\ge0\), hence
\[
             u\cdot(Z_j-Q)\ge\|u\|^2>0\qquad(j\in I).              \tag{G4}
\]
Convexity of \(F\) places \(W\) in \(F\). By (G1), some \(k\in I\) has \(\beta_k(W)=\|W-Q\|\). Since \(Q\in D_k\), this means \(Q=\Pi_{D_k}W\). Its projection inequality gives \(u\cdot(Z_k-Q)\le0\), contradicting (G4).

Assume (G2). Choose \(Z_j\) to maximize \(v\cdot Z\) on \(D_j\) for each \(j\). A convex combination belonging to \(P_I\) has value at least \(\min_j h_j(v)\). Containment gives the other inequality and proves (G3).

Assume (G3). For \(X\in E\setminus P_I\), write \(Q=\Pi_{P_I}X\), \(u=(X-Q)/\|X-Q\|\). The projection inequality gives \(h_{P_I}(u)=u\cdot Q\). Take a minimizing \(k\) in (G3). Then
\[
       \beta_k(X)\ge u\cdot X-h_k(u)=\|X-Q\|.
\]
All individual distances are at most \(\|X-Q\|\). For \(X\in P_I\) they all vanish. This proves the ambient identity and closes the cycle. \(\square\)

### 2.2. From pairs to every subfamily

For two sets \(A,B\), (G2) says that every segment joining a point of \(A\) to a point of \(B\) meets \(A\cap B\). Such an intersection point divides the segment into two pieces contained respectively in \(A\) and \(B\). This proves convexity of \(A\cup B\). Conversely, if the union is convex, the two closed subsets of the segment cut out by \(A\) and \(B\) cover the segment and contain its respective endpoints. Connectedness forces them to intersect.

Suppose now that every pair of sources has convex union. For \(j\notin I\),
\[
        D_j\cup P_I=\bigcap_{i\in I}(D_j\cup D_i)
\]
is convex. Apply the two-set result to \(D_j,P_I\), which still contain the specified common point. Lemma 1 gives \(h_{P_{I\cup\{j\}}}=\min(h_j,h_{P_I})\). Starting with singletons, induction gives (G3) on every nonempty subfamily. We have proved
\[
 \boxed{\begin{aligned}
 &\text{unit set repair on all pairs}\\
 &\quad\Longleftrightarrow\ \text{convexity of every pairwise union}\\
 &\quad\Longleftrightarrow\ \text{unit set repair on all nonempty subfamilies}.
 \end{aligned}}                                                       \tag{G5}
\]
There is no upper bound on the finite cardinality in this argument. A repetition changes neither the set intersection nor the largest individual distance.

### 2.3. A local distance identity extends without loss

Suppose for a fixed \(I\) that (G1) holds whenever \(B_I(X)\) is sufficiently small. For \(X\in F\) put \(Q=\Pi_{P_I}X\) and \(X_\theta=Q+\theta(X-Q)\), \(0<\theta\le1\). This point belongs to \(F\). The projection inequality at \(Q\) persists along this segment, and convexity of distance to \(D_j\) gives
\[
 \operatorname{dist}(X_\theta,P_I)=\theta\operatorname{dist}(X,P_I),
 \qquad \beta_j(X_\theta)\le\theta\beta_j(X).
\]
For sufficiently small \(\theta\), the assumed equality bounds the first expression by \(\theta B_I(X)\). Divide by \(\theta\) and use containment. Lemma 1 then extends the result to \(E\). A separate positive radius for each subfamily suffices here. The section constant in our estimates is still the global constant of Section 1.2.

## 3. Two positions suffice for sections

Assume (G3) only for \(P=P_{[q]}\). At a fixed index consider a section test at \(Z\) of arbitrary finite length. For any position \(j\), subadditivity and \(P\subseteq D_{\kappa(i)}\) give
\[
 h_P(-v_j)=h_P\Big(\sum_{i\ne j}v_i\Big)
           \le\sum_{i\ne j}h_{\kappa(i)}(v_i).
\]
Choose \(k\in[q]\) with \(h_k(-v_j)=h_P(-v_j)\). At the same point \(Z\) take sources \(D_{\kappa(j)},D_k\) and vectors \(v_j/\|v_j\|,-v_j/\|v_j\|\). This test has cost
\[
       \frac{h_{\kappa(j)}(v_j)+h_k(-v_j)}{\|v_j\|}
       \le\frac{\eta}{\|v_j\|}\le\eta .
\]
Its largest individual distance is at least \(\beta_{\kappa(j)}(Z)\). Choose \(j\) maximizing that distance in the original test. The reverse comparison follows because a two-position test belongs to every budget \(\ell\ge2\). Consequently
\[
           \boxed{\quad\Xi_\ell(r)=\Xi_2(r)
                      \qquad(\ell\ge2,\ r\ge0).\quad}                \tag{G6}
\]
Equivalently this common value is the supremum, including zero, of \(\beta_i(Z)\) over all indices, \(i\in[q]\), \(Z\in F\) and unit \(v\perp Z\) with \(h_i(v)+h_P(-v)\le r\). The minimizing source supplies a second position, and any two-position test dominates the cost using \(P\) at that position.

The budget is an upper length bound. The selected source \(D_k\) can equal \(D_{\kappa(j)}\), and it can also be absent from the original list. Under (G5) one may instead apply (G3) to the sources in that list. Under the full-intersection hypothesis alone, the selection above uses the entire collection. Appendix A discusses the stronger restriction to the original list.

## 4. The square-root estimate

We prove Theorem C. Theorem A then follows from (G5) with \(L=1\). Only (G3) for \(P\), the pair estimate with constant \(L\), and two-position section tests are needed in this proof.

### 4.1. Active normals and signed deviations

Assume \(d>0\). Let \(u=(X-Y)/d\). There are coefficients \(\mu_i\ge0\) such that
\[
 u=\sum_i\mu_i n_i,\qquad
 \mu_i>0\ \Longrightarrow\ n_i\cdot Y=b_i,\qquad
 \sum_i\mu_i b_i=u\cdot Y=u\cdot X-d.
\]
Here is the finite-dimensional projection argument. Any nonnegative combination of dependent generators with positive coefficients can be shortened by orienting a dependence to have a positive entry and subtracting the largest feasible multiple. The cone generated by the active normals is therefore a finite union of cones on independent sublists, including the zero cone. Each is closed by continuity of the inverse on its span. If \(u\) lay outside the active cone, separation would give a vector \(w\) with \(u\cdot w>0\) and \(n_i\cdot w\le0\) for all active \(i\). A short positive step from \(Y\) along \(w\) preserves the finitely many inactive inequalities too, contradicting projection. Evaluating the resulting representation at \(Y\) gives the scalar identity. Conversely, feasibility and this representation ensure the projection inequality by summing the active inequalities.

Write \(M=\sum_i\mu_i>0\). Since \(\sum_i\mu_i[f_i(X)]_+\le rM\), the signed sum and the sum of absolute values satisfy
\[
 \boxed{\quad \sum_i\mu_i f_i(X)=d,\qquad
          \sum_i\mu_i|f_i(X)|\le2rM-d.\quad}                          \tag{A2}
\]
In particular \(c=rM/d\ge1\). A row with a positive coefficient can have negative signed deviation at \(X\).

Choose any signs \(\epsilon_i\in\{-1,1\}\), and put
\[
 S=\sum_i\epsilon_i\mu_i n_i,\qquad
 k=\frac{S\cdot X}{u\cdot X},\qquad V=S-ku.
\]
The offsets are nonnegative, so \(u\cdot X\ge d>0\). By (A2),
\[
 |S\cdot X|\le\sum_i\mu_i b_i+\sum_i\mu_i|f_i(X)|
             \le u\cdot X+2(rM-d).
\]
Thus
\[
                V\cdot X=0,\qquad |k|\le2c-1.                       \tag{A3}
\]

### 4.2. Choosing two sources with a distance guarantee

Define
\[
 a_+=(1+k)_+,\qquad a_-=(1-k)_+,\qquad
 \boxed{\quad G_+=V+a_+u,\qquad G_-=-V+a_-u.\quad}                   \tag{A4}
\]
Indeed,
\[
       G_+=S+u+(-1-k)_+u,\qquad G_-=-S+u+(k-1)_+u.
\]
Each is a nonnegative combination of the active normals, since \(u\pm S=\sum_i(1\pm\epsilon_i)\mu_i n_i\). All points of \(P\) satisfy the measured inequalities. It follows that \(h_P(G_\pm)\le G_\pm\cdot Y\).

Apply (G3) in the two directions \(G_+,G_-\). Choose source indices \(i_+,i_-\) with \(h_{i_\pm}(G_\pm)=h_P(G_\pm)\). These indices can depend on the signs. For any \(Z\in D_{i_+}\cap D_{i_-}\) we have \(G_\pm\cdot(Z-Y)\le0\). Adding yields
\[
 (a_++a_-)u\cdot(Z-Y)\le0,\qquad a_++a_-=1+\max(1,|k|)>0.
\]
Thus \(u\cdot(X-Z)\ge d\), so the distance to this pair intersection is at least \(d\). The pair hypothesis gives
\[
             \boxed{\quad\max(\beta_{i_+}(X),\beta_{i_-}(X))
                       \ge d/L.\quad}                                \tag{A5}
\]
Coincident indices give the same conclusion by the singleton identity. A zero direction in (A4) imposes a vacuous inequality and the sum still has a positive coefficient. In particular, when \(L=1\) one of the chosen sources has individual distance at least \(d\).

### 4.3. The cost of the perpendicular test

For \(Z\in D_{i_+}\), the inequality for \(G_+\) gives
\[
 V\cdot(Z-Y)\le a_+u\cdot(Y-Z)
       =a_+\big(u\cdot(X-Z)-d\big)\le a_+(R-d).
\]
The diameter estimate uses only \(X,Z\in F\). The same computation for \(G_-\) gives
\[
 h_{i_+}(V)\le V\cdot Y+a_+(R-d),\qquad
 h_{i_-}(-V)\le -V\cdot Y+a_-(R-d).
\]
The terms involving \(Y\) cancel. Hence
\[
 \boxed{\quad h_{i_+}(V)+h_{i_-}(-V)
 \le(1+\max(1,|k|))(R-d)\le2c(R-d).\quad}                            \tag{A6}
\]
Set \(\delta=d/(KL)\). When \(V\ne0\), (S) at \(X\) for \(V,-V\), together with (A5)–(A6), gives \(\delta\|V\|\le2c(R-d)\). When \(V=0\) the inequality holds directly. By (A3),
\[
 \boxed{\quad\delta\|S\|
 \le2c(R-d)+(2c-1)\delta\le2cR-d.\quad}                              \tag{A7}
\]
The last step has slack \((2c-1)(d-\delta)\ge0\).

### 4.4. Averaging with a fixed number of positive signs

Pad the coefficient list to \(s\) positions with zero terms for this average only. No zero vector is placed in a section test. Choose uniformly among the sign vectors with \(h=\lfloor s/2\rfloor\) positive entries. Opposite signs at two different positions have probability \(2h(s-h)/(s(s-1))\). Therefore
\[
 \mathbb E(\epsilon_i\epsilon_j)=1-\frac{4h(s-h)}{s(s-1)}
 =-\gamma_s\quad(i\ne j),\qquad
 \gamma_s=\begin{cases}1/(s-1)&s\ \text{even},\\1/s&s\ \text{odd}.\end{cases}
\]
Since the unsigned vectors sum to the unit vector \(u\),
\[
         \mathbb E\|S\|^2=(1+\gamma_s)\sum_i\mu_i^2-\gamma_s .
\]
Use \(M^2\le s\sum_i\mu_i^2\) and (A7) to get
\[
 \delta^2 M^2\le \frac{s}{1+\gamma_s}
      \left((2cR-d)^2+\gamma_s\delta^2\right)
       <\frac{4s}{1+\gamma_s}c^2R^2 .
\]
For strictness, \(0<\delta\le d\le R,\ c\ge1\) and \(0<\gamma_s\le1\) give
\[
       4cRd-d^2-\gamma_s\delta^2\ge2d^2>0.
\]
Taking square roots, inserting \(\delta=d/(KL)\), \(c=rM/d\), and cancelling \(M\) yields
\[
       d^2<2\sqrt{\frac{s}{1+\gamma_s}}\,KLRr=C_s KLRr.
\]
The case \(d=0\) is immediate. This proves (C1) and the upper bound in (A1). \(\square\)

## 5. Sharpness with any prescribed number of measured sources

Fix \(s\ge2\), \(K\ge1\), and \(1\le q\le s\). We construct exactly \(q\) available sources and use all of them. The starting simplex is the one in [S, Section 4]. We give the details to track the effect of enlarging the sources.

### 5.1. A simplex with a uniform width bound

First set \(R=1\). Write
\[
 B_s=\lfloor s/2\rfloor\lceil s/2\rceil,\qquad
 0<t\le\frac1{4s},\qquad A=1-2t,\qquad
 a=\frac{t(1+2t)\sqrt{B_s}}{K s^{3/2}}.
\]
Here \(B_s\) is a scalar. Let \(L_0=\mathbf1^\perp\) in \(\mathbb R^s\), and let \(\pi\) be orthogonal projection onto \(L_0\). In \(\mathbb R\oplus L_0\), with \(e_j\) the coordinate vectors of \(\mathbb R^s\), put
\[
 Z_j=(-A,-sa\pi e_j),\quad X=(t,0),\quad
 D=\operatorname{conv}\{0,Z_1,\ldots,Z_s\},\quad
 F=\operatorname{conv}(D\cup\{X\}).
\]
The bottom vertices are affinely independent by their differences from \(Z_s\). Their mean is \((-A,0)\), so zero lies on the segment joining this mean to \(X\) and \(F=\operatorname{conv}\{X,Z_1,\ldots,Z_s\}\). For \(i\ne j\),
\[
 \|Z_i-Z_j\|^2=2s^2a^2,\qquad
 \|X-Z_j\|^2=(1-t)^2+s(s-1)a^2.
\]
Since \(B_s\le s^2/4,\ st\le1/4,\ t\le1/8\),
\[
  2s^2a^2\le 25t/128,\qquad
  (1-t)^2+s(s-1)a^2\le(1-t)^2+25t/256<1.
\]
These vertex bounds imply \(\operatorname{diam}F\le1\). Every point of \(D\) has nonpositive first coordinate and \(0\in D\). Thus \(\operatorname{dist}(X,D)=t\). Convexity of distance gives \(\operatorname{dist}(W,D)\le t\) throughout \(F\).

For \(z\in L_0\) one has
\[
             \max_j z_j-\min_j z_j\ge\sqrt{s/B_s}\,\|z\|.
\]
If the range is positive, subtract the minimum and divide by the range, obtaining a point of \([0,1]^s\) with projection equal to \(z\) divided by the range. The convex squared norm of the projection is bounded by its maximum on cube vertices. A vertex with \(k\) ones gives \(k(s-k)/s\le B_s/s\). Zero range gives \(z=0\).

The segment from zero to the bottom mean and the range on the bottom vertices give
\[
 W_D(\alpha,z)\ge
 \max\left\{A|\alpha|,\frac{t(1+2t)}{K}\|z\|\right\}
 \ge \frac tK\|(\alpha,z)\|.
\]
For the last step, square the coordinate bounds in terms of \(W_D\) and use
\[
         \frac{t^2}{K^2A^2}+\frac1{(1+2t)^2}\le1.
\]
Indeed \(A\ge3/4\) implies \(t^2/(K^2A^2)\le 2t/9\), and \(1-(1+2t)^{-2}=4t(1+t)/(1+2t)^2\ge64t/25\).

### 5.2. Adding points across individual faces

Use the unnormalized vectors
\[
       N_i=(a/A,\pi e_i).
\]
The identity \(\pi e_i\cdot\pi e_j=\mathbf1_{\{i=j\}}-1/s\) gives
\[
        N_i\cdot Z_j=-sa\,\mathbf1_{\{i=j\}},\qquad
        N_i\cdot X=ta/A.
\]
In fact \(D=F\cap\bigcap_i\{Z:N_i\cdot Z\le0\}\). To see this, write \(W=\lambda X+\sum_j\lambda_j Z_j\) in \(F\), with nonnegative coefficients summing to one. The inequalities imply \(\lambda_j\ge\lambda t/(sA)\) for each \(j\). Subtract \(\lambda t/(sA)\) from each bottom coefficient. The resulting sum of bottom vertices with these coefficients equals \(W\), since their mean is \((-A,0)\). The unused coefficient belongs to the origin. The reverse inclusion follows from the displayed inner products.

Put
\[
      Q_i=\frac1{s-1}\sum_{j\ne i} Z_j,\qquad T_i=\frac{X+Q_i}{2},
      \qquad C_i=\operatorname{conv}(D\cup\{T_i\}).
\]
Then
\[
 N_i\cdot T_i=\frac{ta}{2A}>0,\qquad
 N_l\cdot T_i=\frac a2\left(\frac tA-\frac{s}{s-1}\right)<0
               \quad(l\ne i).
\]
For \(i\ne j\),
\[
                    \boxed{\quad (T_i+T_j)/2\in D.\quad}           \tag{A8}
\]
Indeed the coefficient of \(Z_l\) in a representation of this midpoint is
\[
 c_l=\frac{\mathbf1_{\{l\ne i\}}+\mathbf1_{\{l\ne j\}}}{4(s-1)}
          -\frac{t}{2sA}.
\]
The sum is \(1/2-t/(2A)<1\). Every coefficient is positive because \(2t/A<s/(s-1)\). The remaining weight is at zero.

To see that \(C_i\cup C_j\) is convex, take a convex combination of points of \(D\) and the two added points. Remove the smaller of the two added coefficients from each, assigning twice the removed amount to their midpoint in \(D\). At most one added point remains. Thus the combination lies in \(C_i\) or \(C_j\). Any union of a nonempty subfamily of the \(C_i\) is convex, since any two of its points already lie in the union of at most two members.

### 5.3. Assigning the rows

Partition \([s]\) into \(q\) nonempty blocks \(I_1,\ldots,I_q\), and define
\[
       D_j=D\cup\bigcup_{i\notin I_j} C_i .
\]
These are compact convex subsets of \(F\), with the convention \(D_1=D\) when \(q=1\). Every pairwise union is convex. By (G5) all nonempty subfamilies have unit set repair. For \(i\in I_j\),
\[
      h_{D_j}(N_i)=0,\qquad h_{D_k}(N_i)\ge N_i\cdot T_i>0
                                         \quad(k\ne j).
\]
The first equality uses all the signs in Section 5.2 and \(0\in D_j\). The row with offset zero is a genuine support of precisely its assigned source. For \(q\ge2\), the sources are distinct and pairwise incomparable by inclusion, as witnessed by the added points from their respective blocks.

All sources contain \(D\). For any cancelling vectors on any finite simultaneous list, at each position \(l\),
\[
 \sum_i h_{\kappa(i)}(v_i)
 \ge h_D(v_l)+h_D\Big(\sum_{i\ne l}v_i\Big)
 =W_D(v_l)\ge(t/K)\|v_l\|.
\]
Every individual distance in \(F\) is at most \(t\). This proves (S) for every sublist and every repetition, even without using the orthogonality condition.

### 5.4. The sharp limit

Measure \(N_i\cdot Z\le0\) at the assigned source, normalizing each row. Their sum forces the first coordinate to be nonpositive. The origin is feasible, so it is the nearest point to \(X\). The distance and violation are
\[
               d=t,\qquad e=\frac{ta}{\sqrt{a^2+A^2(1-1/s)}}.
\]
Dilate all sets and points by \(R\) while keeping the normals. Both distances and supports scale by \(R\), and the constants in the hypotheses are unchanged. For the dilated measurement one obtains
\[
 \left(\frac{d^2}{KRe}\right)^2
 =\frac{t^2}{K^2}+\frac{s^2(s-1)}{B_s}
      \left(\frac{1-2t}{1+2t}\right)^2,\qquad
 \frac{s^2(s-1)}{B_s}=C_s^2.
\]
The last factor is \(4(s-1)\) for even \(s\) and \(4s^2/(s+1)\) for odd \(s\).

For this paragraph let \(\mathcal M^{(1)}_{s,j}(r;K,R)\) denote the supremum of \(d\) for \(e\le r\) under unit set repair on all pairs, with (S) for all finite section lists and exactly \(q_{\mathrm{used}}=j\) distinct sources used among at most \(s\) measured rows. The second subscript \(j\) counts the distinct sources used in the measurement. The total number \(q\) of available sources may exceed \(j\), and dimensions may vary. For the lower bound we take \(q=j\) and use all \(q\) sources. The dilated violation extends continuously to zero at \(t=0\) and is positive at every \(t>0\). The intermediate value theorem gives a parameter \(t_r\) with \(e(t_r)=r\) for every sufficiently small positive \(r\). Any such choice tends to zero because the violation has a positive minimum on every compact subinterval away from zero. The upper estimate and the example give
\[
       \boxed{\quad\lim_{r\downarrow0}
       \frac{\mathcal M^{(1)}_{s,j}(r;K,R)}{\sqrt r}
                   =\sqrt{C_s KR}\qquad(1\le j\le s).\quad}          \tag{A9}
\]
The same limit holds with at most \(q\) used sources, since the upper bound applies to all those measurements and the examples use the full allowance. The lower examples above have exactly the \(q\) available sources they use.

If more sources must be available than the budget permits one to use, one may also measure the original simplex \(D\) alone and add a finite chain \((1-\lambda)D+\lambda F\), \(0<\lambda\le1\), with distinct parameters. These sets increase by inclusion since \(D\subset F\), and their first-coordinate maxima are \(\lambda t\) before dilation. All contain \(D\), so the section proof persists. All intersections of the chain with or without \(D\) satisfy the distance identity. This gives the same sharp exponent at every fixed total count when unused sources are allowed. \(\square\)

## 6. Why the directions used to select sources matter

### 6.1. Direct minimization of the intersection width can lose the distance

For \(0<t\le1/4\), let \(h=t/4\) and
\[
 \begin{aligned}
 F&=\operatorname{conv}\{(-1,0),(-1/2,t),(-1/2,-t),(h,0)\},\\
 a&=\frac{th}{1/2+h},\qquad
 A=F\cap\{|z|\le a\},\qquad B=F\cap\{x\le0\}.
 \end{aligned}
\]
The part with \(x\ge0\) satisfies \(|z|\le t(h-x)/(1/2+h)\le a\). Thus \(A\cup B=F\), giving unit set repair. Write \(P=A\cap B\), and use common point zero. For \(X=(h,0)\),
\[
       \beta_A(X)=0,\quad\beta_B(X)=h,\qquad
       h_A(\pm e_z)=a<t=h_B(\pm e_z).
\]
Only \(A\) minimizes each vertical support. The two rows \(x\pm z\le a\) support \(B\) at \((0,\pm a)\). Indeed the vertex values on \(B\) at \((-1,0),(-1/2,\pm t)\) are nonpositive and the remaining vertices are \((0,\pm a)\). Their half-spaces have projection \(Y=(a,0)\), so \(d=h-a\). One may add the inactive supporting row \(-x\le1\) from \(A\).

The opposite signs on the first two normalized normals, with projection coefficients \(1/\sqrt2\) on each, give \(S=V=e_z\), \(k=0\). Yet
\[
                 \frac d{W_P(V)}=\frac{h-a}{2a}
                           =\frac1{4t}-\frac38\longrightarrow\infty .
\]

The original sources satisfy (S) with \(K=1\). For \(Z=(x,z)\in F\) and a unit \(v=(v_x,v_z)\perp Z\), every vertex of \(F\) has norm at most one, so \(\beta_A(Z)\le |z|=\|Z\||v_x|\le|v_x|\). The common horizontal segment \([-1,0]\times\{0\}\) gives \(h_A(v)+h_P(-v)\ge|v_x|\). For \(B\) the point \((0,z)\) is available whenever \(x>0\), so \(\beta_B(Z)\le h\). The points \((-1/2,\pm t)\in B\) and the same horizontal segment imply
\[
 h_B(v)+h_P(-v)\ge -v_x/2+t|v_z|+[v_x]_+
                  =|v_x|/2+t|v_z|\ge t .
\]
Subadditivity on the other positions yields (S) at any length. The example precludes transferring the original section bound directly to the intersection as a single source. It also shows that both direct width minimizers can have zero distance from \(X\).

### 6.2. Prescribing the farthest source can lose the cost bound

Let
\[
 \begin{aligned}
 T&=\{(x,z):-1\le x\le0,\ |z|\le-x\},\\
 A&=T\cap\{x\ge-1/10\},\qquad B=T\cap\{x\le-1/20\},\\
 F&=\operatorname{conv}(T\cup\{(2,0)\}).
 \end{aligned}
\]
Use the specified common point \(p_0=(-3/40,0)\). The union is \(T\). The intersection \(P\) contains the closed ball of radius \(1/40\) centered at \(p_0\), since the distances to the vertical boundaries are \(1/40\) and the distances to the two sloping lines are \(3/(40\sqrt2)\). The diameter is at most \(4\). After translation, a normalized cancelling list costs at least \(\sum_i\|v_i\|/40\ge1/20\), so \(R=4,\ K=80\) work.

In the displayed coordinates use \(X=(2,0)\) and the two supporting rows \(x\pm10z\le9/10\) of \(A\), with contacts at \((-1/10,\pm1/10)\). Their projection is \(Y=(9/10,0)\), and
\[
              d=11/10,\qquad\beta_A(X)=2,\qquad\beta_B(X)=41/20.
\]
For the unit normals the coefficients are both \(\sqrt{101}/2\). Opposite signs give \(V=(0,10)\), \(k=0\), also after translation because \(X-p_0\) is horizontal. At \(r=e\) one has \(c=1\). The unique farthest source is \(B\), but
\[
              h_B(V)+h_P(-V)=10+1=11>2(R-d)=29/5 .
\]
The opposite direction gives the same obstruction. Even the least possible complementary support is too large when \(B\) is prescribed. The choice in (A4)–(A6) guarantees that one selected source has distance at least \(d\) when \(L=1\). This example also rules out a general requirement of equality to \(d\).

## 7. A bound using only the full intersection

Retain (G3) for \(P\) and the section hypothesis. We impose no pair estimate. In particular the argument cannot use (A5). We prove (B1) by controlling the scales on which a given source close to \(X\) can supply a supporting inequality.

### 7.1. Separating the two signs

Assume \(d>0\). Use the same projection certificate and, for now, arbitrary signs as in (A2)–(A3). Set
\[
                  N=\|V\|,\qquad a=1+|k|\le2c.
\]
For \(\sigma\in\{1,-1\}\) and \(\tau\ge a\) define
\[
          G_\sigma(\tau)=\sigma V+\tau u
                        =\sigma S+(\tau-\sigma k)u .
\]
Since \(\tau-\sigma k\ge1\), this is a nonnegative combination of active normals. Thus \(h_P(G_\sigma(\tau))\le G_\sigma(\tau)\cdot Y\). By (G3), at least one source \(i\in[q]\) satisfies
\[
               h_i(G_\sigma(\tau))\le G_\sigma(\tau)\cdot Y.          \tag{B3}
\]
Say that \(i\) covers \((\sigma,\tau)\) if (B3) holds. Call \(i\) near if \(\beta_i(X)<d/2\), and far otherwise.

If the same source covers \((+1,\tau_+)\) and \((-1,\tau_-)\), adding the inequalities and using subadditivity gives
\[
      (\tau_++\tau_-)h_i(u)\le(\tau_++\tau_-)u\cdot Y.
\]
The two scales may differ. It follows that \(\beta_i(X)\ge u\cdot X-h_i(u)\ge d\). Thus the sets of near sources covering any scale of the two respective signs are disjoint. Also, (G1) for \(P\) gives
\[
              \max_{i\in[q]}\beta_i(X)=\operatorname{dist}(X,P)\ge d.
\]
At least one source is far. We can therefore fix one sign \(\sigma\) for which the entire range \(\tau\ge a\) involves at most \(m=\lfloor(q-1)/2\rfloor\) different near sources.

### 7.2. How long a near source can be used

Fix this sign and a source \(i\) covering \((\sigma,\tau)\). Choose \(j\) covering \((-\sigma,a)\). As in Section 4.3, for the two individual supports we have
\[
 \begin{aligned}
 h_i(\sigma V)&\le \sigma V\cdot Y+\tau(R-d),\\
 h_j(-\sigma V)&\le-\sigma V\cdot Y+a(R-d).
 \end{aligned}
\]
The sum and (S) at \(X\) imply
\[
                \boxed{\quad N\beta_i(X)\le K(\tau+a)(R-d).\quad}   \tag{B4}
\]
If \(V=0\), the left side is zero and no section normalization is used. Nonnegativity of the second support also gives \(\sigma V\cdot Y\le a(R-d)\).

Suppose \(i\) also covers \((\sigma,\tau')\), \(\tau'\ge\tau\). Put \(Z_i=\Pi_{D_i}X\). By (B3) and \(V\cdot X=0\),
\[
 \begin{aligned}
 \tau'd-\sigma V\cdot Y
  &=G_\sigma(\tau')\cdot(X-Y)\\
  &\le G_\sigma(\tau')\cdot(X-Z_i)
   \le(N+\tau')\beta_i(X).
 \end{aligned}
\]
Consequently
\[
 \tau'(d-\beta_i(X))
 \le N\beta_i(X)+\sigma V\cdot Y
 \le \big(K(\tau+a)+a\big)(R-d)\le3K\tau(R-d).
\]
For a near source the left side exceeds \(\tau'd/2\). In particular
\[
                  \boxed{\quad \tau'<\frac{6KR}{d}\,\tau.\quad}     \tag{B5}
\]
If \(R=d\), the preceding inequalities already exclude any near source at such a scale.

### 7.3. A finite geometric progression

Put \(f=6KR/d>1\). Consider the \(m+1\) scales
\[
                      a,\ fa,\ f^2a,\ \ldots,\ f^ma .
\]
Every scale has a covering source. If none had a far one, some near source would cover two of these scales, contradicting the strict inequality (B5). For \(m=0\) there are no near sources of the selected sign. In all cases a far source occurs at some \(\tau\le f^ma\). By (B4),
\[
      N\le \frac{4KR}{d} f^m a,\qquad
      \|S\|\le N+|k|\le5\cdot6^m(KR/d)^{m+1}a.
\]
The estimate holds for every initial sign vector, even though the sign \(\sigma\) and the covering sources can depend on it.

Independent symmetric signs give \(\mathbb E\|S\|^2=\sum_i\mu_i^2\ge M^2/s\). Choose signs with \(\|S\|\ge M/\sqrt{s}\). Substitution of \(a\le2rM/d\) and cancellation of \(M>0\) give
\[
                  d^{m+2}\le10\cdot6^m(KR)^{m+1}\sqrt{s}\,r .
\]
This proves (B1), including the immediate case \(d=0\). \(\square\)

## 8. Matching examples in a fixed plane

### 8.1. The sources

Let \(q\ge3\), \(m=\lfloor(q-1)/2\rfloor\), \(0<t\le1/4\) and \(\epsilon=t^{m+1}\). Work in \(\mathbb R^2\) with coordinates \((x,z)\). Use common point zero and
\[
 F=\operatorname{conv}\left(\{(-1,0)\}\cup
                ([-1/2,t/4]\times[-t,t])\right).
\]
The vertical sections are \(|z|\le2t(1+x)\) for \(-1\le x\le-1/2\), and \(|z|\le t\) for \(-1/2\le x\le t/4\). All vertices have norm at most one. For \(1\le j\le m\), put
\[
        a_j=t^{m+2-j},\qquad b_j=t^{m+1-j},\qquad a_j=t b_j .
\]
These symbols denote slopes in this section. Introduce the two sources for each level
\[
 \boxed{\quad D_{j,\sigma}
    =F\cap\{a_jx+\sigma z\le0,\ b_jx+\sigma z\le0\},
                           \qquad \sigma\in\{1,-1\}.\quad}             \tag{B6}
\]
Add \(D_*=F\cap\{|z|\le-tx\}\). For odd \(q\) there are now \(2m+1=q\) sources. For even \(q\) add \(D_{**}=F\cap\{|z|\le-2tx\}\) to obtain \(2m+2=q\).

All these sets are compact convex and contain zero. At \(x=-1/2\) the intervals for \(D_{j,+}\) and \(D_{j,-}\) are respectively \([-t,a_j/2]\) and \([-a_j/2,t]\). The other two intervals are \([-t/2,t/2]\) and \([-t,t]\). Since the slopes \(a_j\) are distinct and at most \(t^2<t\), this proves that all sources present are distinct. The two first-level inequalities with slope \(a_1=\epsilon\) force \(|z|\le-\epsilon x\), which already implies \(x\le0\). On this side every larger slope gives a weaker bound. Hence the full intersection is
\[
                         P=F\cap\{|z|\le-\epsilon x\}.
\]

### 8.2. The support minimum in every direction

For a direction \(w=(\alpha,\beta)\) with \(\beta\ne0\), set \(\sigma=\operatorname{sign}(\beta)\).

* If \(\alpha\le b_1|\beta|\), take \(D_{1,\sigma}\). At each \(x\le0\) its endpoint maximizing \(\sigma z\) is the same as for \(P\), by symmetry of the vertical interval of \(F\) and the cap \(\sigma z\le-\epsilon x\). At \(x\ge0\) its objective is bounded by \((\alpha-b_1|\beta|)x\le0\). Since \(0\in P\), the two supports agree.
* If \(a_j|\beta|\le\alpha\le b_j|\beta|\), take \(D_{j,\sigma}\). At \(x\le0\) the objective is at most \((\alpha-a_j|\beta|)x\le0\), and at \(x\ge0\) it is at most \((\alpha-b_j|\beta|)x\le0\). Both supports are zero.
* If \(\alpha\ge t|\beta|\), the constraint of \(D_*\) makes the objective at most \((\alpha-t|\beta|)x\le0\). Again the supports are zero.

These cases cover all slopes because \(a_{j+1}=b_j\) and \(b_m=t\). The endpoint inequalities include ties. For \(\beta=0,\ \alpha\le0\) all sources and \(P\) contain \((-1,0)\), which maximizes the functional. For \(\beta=0,\ \alpha>0\) use \(D_*\). This proves (G3) for the full collection, including the even case because \(D_{**}\supseteq P\). Lemma 1 gives unit set repair on \([q]\).

### 8.3. Sections of every length

Let \(v=(a,b)\) be a unit vector perpendicular to \(Z=(x,z)\in F\). All sources and their full intersection contain \([-1,0]\times\{0\}\), giving the lower bound \(|a|\) for \(h_i(v)+h_P(-v)\). Also \(D_{j,\sigma}\) contains both \((-1/2,\pm a_j/2)\). Thus
\[
 \begin{aligned}
 h_{D_{j,\sigma}}(v)+h_P(-v)
 &\ge -a/2+(a_j/2)|b|+[a]_+\\
 &=\tfrac12(|a|+a_j|b|)\ge a_j/2 .
 \end{aligned}
\]
The last inequality uses \(a_j\le1\) and \(|a|+|b|\ge1\). Combining the bounds gives
\[
 \boxed{\quad h_{D_{j,\sigma}}(v)+h_P(-v)
                   \ge\max\{|a|,a_j/2\}.\quad}                       \tag{B7}
\]
For \(D_*\) and \(D_{**}\), the same argument uses \(t\) in place of \(a_j\).

For \(x\le0\), the point \((x,0)\in P\) gives \(\beta_i(Z)\le |z|=\|Z\||a|\le|a|\). This includes \(Z=0\). If \(x>0\), then \(\|Z\|\le\sqrt{17}\,t/4<1/2\). The point \((x,-\sigma b_jx)\) lies in \(F\) because \(x\le t/4\) and \(b_j\le t\). It satisfies both defining inequalities of \(D_{j,\sigma}\). Therefore
\[
 \operatorname{dist}(Z,D_{j,\sigma})
 \le |z|+b_jx\le |a|/2+a_j/4\le\max\{|a|,a_j/2\}.
\]
For \(D_*,D_{**}\) use the origin, giving \(\beta_i(Z)\le|z|+x\le |a|/2+t/4\le\max\{|a|,t/2\}\). Hence every source satisfies
\[
                \beta_i(Z)\le h_i(v)+h_P(-v)
                 \quad(\|v\|=1,\ v\cdot Z=0).
\]
For any finite cancelling list of individually nonzero vectors perpendicular to \(Z\), subadditivity on the remaining positions now gives, for each position \(i\),
\[
      \sum_l h_{\kappa(l)}(v_l)
      \ge h_{\kappa(i)}(v_i)+h_P(-v_i)
      \ge\|v_i\|\beta_{\kappa(i)}(Z).
\]
This proves (S) with \(K=1\) on every sublist and with arbitrary repetitions and length ratios.

### 8.4. The measured intersection and the sharp exponent

Use the two supporting rows
\[
                     \epsilon x+z\le0,\qquad\epsilon x-z\le0
\]
from \(D_{1,+},D_{1,-}\). Both touch at the origin. To measure every source when \(s\ge q\), assign one further row \(-x\le1\) to each remaining source. This is a true support at \((-1,0)\) for all of them. These extra positions count toward the budget, even though their half-spaces coincide and are inactive at the projection. Appendix B discusses the additional requirement of a unique supporting source.

Take \(X=(t/4,0)\). The sum of the first two inequalities forces \(x\le0\), and zero satisfies every measured inequality. Thus the exact projection is zero and
\[
                   d=t/4,\qquad
                   e=\frac{t^{m+2}}{4\sqrt{1+t^{2m+2}}}.
\]
Every point of \(F\) has norm at most one, so dilation by \(1/2\) ensures \(\operatorname{diam}F\le1\). It preserves the set and section constants. The dilated values are
\[
             \boxed{\quad d=t/8,\qquad
                     e=\frac{t^{m+2}}{8\sqrt{1+t^{2m+2}}}.\quad}     \tag{B8}
\]
For fixed \(q\) these examples have \(e\asymp t^{m+2}\) and \(d\asymp t\). For example \(t=(8r)^{1/(m+2)}\) gives \(e\le r\) for every sufficiently small \(r>0\). No larger exponent can hold on this class. When \(q=1,2\), take the two-dimensional simplex of Section 5 with budget two and the indicated number of sources. It attains the square-root order. These examples work for all larger upper bounds \(K,R\ge1\). In combination with (B1) this proves (B2). \(\square\)

### 8.5. Where the quantifiers change the answer

Before dilation, the first two sources alone have
\[
 \operatorname{dist}(X,D_{1,+}\cap D_{1,-})=t/4,\qquad
 \max_{\sigma}\operatorname{dist}(X,D_{1,\sigma})\le t^{m+1}/4.
\]
For the upper estimate move vertically by \(b_1 t/4\). For the equality, the sum of the first two measured rows applies to this intersection, which contains zero. The ratio is at least \(t^{-m}\), unchanged by dilation. Theorem C thus has no common pair constant on this family as \(t\downarrow0\). The all-sublist hypotheses in [F] and [N] exclude this phenomenon.

For \(q=3\) the same construction has \(d=t/8\) and \(e\asymp t^3\). Allowing the total count \(q\) to grow at a fixed \(0<t\le1/4\) makes \(e\to0\) with \(d=t/8\) unchanged. Only two measured positions are needed if unused sources are allowed. In particular the two-source subcollection left after deleting the other sources generally fails the unit distance identity. Thus the total count in Theorem B cannot be replaced by \(q_{\mathrm{used}}\). There is no modulus tending to zero uniform over the total count under the full-intersection hypothesis alone, even on a fixed plane. If every source is measured, the same conclusion holds as the measurement budget grows to include them all.

## 9. Which two-position tests are necessary?

In both examples take \(0<\epsilon<1/2\), \(F=[-1,1]^2\), common point zero, and \(X=(1,0)\). We examine the sufficiency of each class of two-position tests separately, retaining the original measurement rules. No additional hypothesis on longer tests involving the omitted class is imposed. Both examples have a common diameter bound \(R=3\).

For any \(Z=(x,z)\in F\) and unit \(v=(a,b)\perp Z\), the determinant identity gives
\[
              \|Z\|=|xb-za|\le |a|+|b|.
\]
An axis-parallel unit square has width \(|a|+|b|\) in direction \(v\).

### 9.1. Keeping only tests on one repeated source

Let
\[
       D_\pm=F\cap\{x\le0,\ \epsilon x\pm z\le0\}.
\]
Their union is the left half of \(F\), hence convex. Unit set repair holds on every subfamily. Each source contains an axis-parallel unit square, namely \([-1,0]\times[-1,0]\) for \(D_+\) and \([-1,0]\times[0,1]\) for \(D_-\). Thus for either source \(D\),
\[
       \operatorname{dist}(Z,D)\le\|Z\|\le |a|+|b|\le W_D(v).
\]
This verifies \(K=1\) for the retained tests, even for arbitrary lengths using just one source by subadditivity.

Take the supporting rows \(\epsilon x\pm z\le0\), one from each source. They touch at zero and their sum forces \(x\le0\). Consequently
\[
                d=1,\qquad e=\epsilon/\sqrt{1+\epsilon^2}.
\]
The omitted test with \(e_z\) at \(D_+\) and \(-e_z\) at \(D_-\) has cost \(2\epsilon\), since each cap reaches height \(\epsilon\) in the corresponding direction at \(x=-1\). The largest distance at \(X\) is one. This mixed test violates the unit section bound.

### 9.2. Keeping only tests on distinct sources

Use \(D=F\cap\{|z|\le-\epsilon x\}\) and \(F\) itself. These sources are nested, so unit set repair holds on every subfamily. The support of \(F\) in either unit direction is \(|a|+|b|\), already at least \(\operatorname{dist}(Z,D)\). Every test on distinct sources satisfies the bound with \(K=1\).

Measure both rows \(\epsilon x\pm z\le0\) at \(D\). They are true supports and once again \(d=1,\ e=\epsilon/\sqrt{1+\epsilon^2}\). The omitted repeated-source test on \(D\) in the vertical directions has cost \(2\epsilon\) at \(X\) and distance one.

The distinction between restrictions on the available tests matters. If all three-position tests with repetitions are retained, a pair \(v,-v\), \(\|v\|=1\), on sources \(A,B\) can be replaced by \(2v,-v,-v\) on \(A,B,B\). This keeps the individual distances and doubles the cost. Such a hypothesis recovers a two-position estimate with a factor of two. The examples above concern the sufficiency of either class of pairs on its own.

## 10. Finite checks and scope of the audit

The proofs above cover all finite source counts, the continuum of directions, all allowed lists and all admissible scales. The following computations are supplementary. Counts refer to the indicated tests, and some rows count subsets of other rows. The original calculations and the independently designed audit calculations are recorded separately.

### 10.1. Checks reported with the original proposal

The original calculations used rational arithmetic and direct intersections of planar half-planes. The reported comparisons all passed.

| Check | Count |
|---|---:|
| Simplex constructions with distinct sources | 897 |
| Midpoints of added points | 6,900 |
| Support values realized by just the assigned source | 14,697 |
| Sign configurations | 24,312 |
| Planar constructions under the full-intersection hypothesis | 24 |
| Directions for the support minimum | 4,704 |
| Points for the intersection distance identity | 1,224 |
| Positionwise lower bounds on section cost | 16,392 |
| True supports in the planar construction | 156 |
| Constructions for coverage by near and far sources | 36 |
| Comparisons of directions and covering sources | 732 |
| Evaluation points in the width-minimizer example | 504 |
| Section-cost comparisons in that example | 2,016 |
| Comparisons with one class of section tests omitted | 3,888 |

The farthest-source example was also checked with rational values. The independent audit assessed the mathematical arguments and used separate finite tests.

### 10.2. Independent checks of the geometry and the projection argument

For the planar examples the independent checks enumerated intersections of defining lines, retaining precisely feasible vertices, and computed squared distances using projections onto the edges. The support comparison used the rays of the defining normals together with the coordinate axes. At consecutive rays the check required a common minimizing source and additivity of the intersection support on the sum of the two rays. The latter equality provides a common supporting point of the intersection in both directions. On their positive cone its value is linear, and subadditivity bounds the chosen source support from above by that same linear function. Containment supplies the lower bound.

The planar sample used \(q=3,4,5,6,7,8,9,10,13,14,17,18\) and \(t=1/4,2/13,1/31\). Separate tests of the ambient distance identity and the reduction to two positions used six source counts \(3,4,5,6,8,10\) at \(t=1/4,1/17\). The three-position tests used scalar multiples of a perpendicular vector with cancelling coefficients \((1,p,-1-p)\) and their negatives, \(p=1,13\), before normalization.

| Independent check | Count |
|---|---:|
| Planar configurations | 36 |
| Boundary rays for the support minimum | 612 |
| Cones between consecutive rays | 612 |
| Distance identities in the evaluation domain | 2,292 |
| Distance identities outside the evaluation domain | 732 |
| Individual section-cost bounds | 42,864 |
| Reductions from three positions to two | 46,656 |
| Projection certificates | 570 |
| Sign choices for those certificates | 2,280 |
| Pairs of minimizing sources, including ties | 3,528 |
| Direction coverage in (B3) | 1,008 |
| Checks of (B4) | 1,440 |
| Reuse bounds in (B5) | 288 |
| True supporting rows in the planar examples | 342 |
| Loss of a uniform pair constant | 36 |

For the signed tests, rational unit vectors were generated as \(((1-\xi^2)/(1+\xi^2),2\xi/(1+\xi^2))\) with rational parameter \(\xi\). Symmetric normals \((a,\pm b)\) with \(a,b>0\) were used on the two left-half-square sources cut by \(ax\pm bz\le0\). The test points were \(X=du\) for rational unit \(u\) in the cone of the two normals. The projection was zero. Solving the two coordinate equations for the coefficients and testing every sign choice included 450 certificates with a negative signed deviation at a positively weighted row, 900 sign choices with \(|k|>1\), and 1,176 with \(V=0\). Of the minimizing pairs checked, 1,212 used the same source twice. Among the three-position reductions, 31,104 choices of a minimizing partner used a source outside the original list, and 6,164 choices repeated the selected source. These last counts record the partners selected by the calculation. They leave open whether another minimizing partner would have been available.

### 10.3. Independent checks of the simplex and the negative examples

The simplex checks used \(2\le s\le32\) and the three pairs
\[
             (t,K)=(1/(4s),1),\quad (1/(9s),5/4),\quad
                       (1/(31s),11).
\]
They used \(a^2\) for the squared identities and divided the face evaluations by the common positive factor \(a\), so rational comparisons sufficed. All set partitions were tested for \(2\le s\le8\) at those parameters. The fixed-count sign checks tested the second-moment identity on lists with and without zero padding.

| Independent check | Count |
|---|---:|
| Simplex parameters, widths and coefficient identities | 93 |
| Added-point midpoints | 16,368 |
| Set partitions with parameter choices | 15,882 |
| Unique source for a supporting row | 122,448 |
| Fixed-count second-moment identities | 41 |
| Sign vectors enumerated in those identities | 40,477 |
| Intersection distance identities in the negative examples | 2,037 |
| Section estimates for the width-minimizer example | 2,688 |
| Section estimates for single-source repetitions | 2,688 |
| Section estimates for distinct sources | 2,688 |

All independent comparisons in these tables passed. No estimate for arbitrary \(q\) or unrestricted vector lengths relies on the finite samples.

## Appendix A. A proposed counterexample to restricting the partner to the original list

The independent written mathematical audit of Appendix A returned **PASS**. The main results do not use this appendix. It examines a stronger reading of (G6) when only the full collection satisfies the support minimum identity.

Work in \(\mathbb R\oplus\mathbb R^2\) with \(F=[-1,1]\times\overline B^2\), where \(\overline B^2\) is the closed unit disk. Let \(n_1,n_2,n_3\) be unit vectors at mutual angles of \(120^\circ\) in the disk plane. Then \(\sum_i n_i=0\). Fix \(0<\epsilon<1/6\) and put
\[
       D_i=[-1,0]\times
       \{z\in\overline B^2:n_i\cdot z\le\epsilon\}
       \quad(1\le i\le3),\qquad
       D_4=D_1\cap D_2\cap D_3.
\]
Use common point zero. The full intersection is a member of the collection, so it satisfies (G3). All four sources contain the ball of radius \(\epsilon\) centered at \((-1/2,0)\). Its center contributes zero to a sum of cancelling functionals, so the section constant is finite for each fixed \(\epsilon\). We make no claim of a common section constant as \(\epsilon\downarrow0\).

At \(X=(1,0)\), use \(v_i=(0,n_i)\) on the first three sources. This is a normalized cancelling section test with cost \(3\epsilon\) and largest individual distance one. We claim that every two-position test from these three sources alone has cost at least \(1/2\), even allowing repetitions.

Indeed let \((a,z)\) be a unit direction. The axial intervals contribute \(|a|\) to the cost of opposite directions. For \(z\ne0\), at least one of the angles between \(z\) and \(n_i\), or between \(-z\) and \(n_j\), is at least \(30^\circ\). This follows since \(n_i\) and \(-n_j\) are separated by at least \(60^\circ\), including the case \(i=j\). The corresponding planar half-disk defined by \(n_l\cdot y\le0\) is contained in the source's planar factor. For angles from \(30^\circ\) to \(90^\circ\), its boundary diameter gives a support at least \(\|z\|/2\) by perpendicular projection. For larger angles the unit direction itself belongs to the half-disk. Thus the two supports sum to at least
\[
                  |a|+\|z\|/2\ge1/2.
\]
The bound also holds when \(z=0\). Since \(3\epsilon<1/2\), no such pair can realize the required cost. With the fourth source available, the pair \((0,n_1),(0,-n_1)\) on \(D_1,D_4\) has cost \(3\epsilon\). Indeed \(-n_1=n_2+n_3\) bounds the second support by \(2\epsilon\), and the vector \(-2\epsilon n_1\) attains it in the disk. This gives the proposed failure of a restriction to the original list while retaining the conclusion of (G6) for the full collection.

## Appendix B. A proposed planar example with a unique source for every measured support

The independent written mathematical audit of Appendix B returned **PASS**. In Section 8 the two active rows already have unique supporting sources. The extra inactive rows used to measure all sources share their support values across several sources. Here we replace those inactive rows so that each specified support value identifies its assigned source uniquely. The two active rows, the projection and the largest violation remain unchanged.

Use the undilated configuration of Section 8 with \(q\ge3\) and \(s\ge q\). Maintain the active rows \(\epsilon x\pm z\le0\). For the direction \((\epsilon,\sigma)\), \(D_{1,\sigma}\) has zero support. Every other source has strictly positive support. In the opposite-sign sources use \((-1/2,\sigma t)\), in a higher level of the same sign use \((-1/2,\sigma a_j/2)\), and in the centered sources use \((-1/2,\sigma t/2)\).

For \(j\ge2\) use the row
\[
        \sigma z\le g(a_j),\qquad g(c)=\frac{2tc}{2t+c},
                          \qquad\text{at }D_{j,\sigma}.
\]
For \(0<c\le2t\), the maximum of the upper cap \(-cx\) restricted by the left edge \(2t(1+x)\) occurs at \(x=-2t/(2t+c)\le-1/2\), with value \(g(c)\). To the right of that intersection the cap decreases, and to its left the edge gives a smaller value. At \(x\ge0\) the same-sign source has \(\sigma z\le0\). Thus its indicated support is exactly \(g(a_j)\). The function \(g\) is strictly increasing, as \(g'(c)=4t^2/(2t+c)^2>0\). The same-sign levels have distinct support values, all less than \(g(t)=2t/3\), whereas the opposite-sign sources have support \(t\). Use
\[
                           z\le2t/3\qquad\text{at }D_* .
\]
This value is unique to \(D_*\), and \(D_{**}\), when present, has vertical support \(g(2t)=t\).

In the even case use
\[
                     (t/2)x+z\le3t/4\qquad\text{at }D_{**}.
\]
For \(x\le-1/2\) use \(z\le t\). For \(x\ge-1/2\) use \(z\le-2tx\). Both bounds give a maximum at \((-1/2,t)\). Each \(D_{j,-}\) contains \((t/4,t)\), giving a value strictly greater than \(3t/4\). In \(D_*\) the first coordinate is nonpositive and \(z\le2t/3\) throughout. In \(D_{j,+}\) the part with \(x\le0\) gives at most \(g(a_j)<2t/3\), and the part with \(x\ge0\) gives at most \(t^2/8\). This proves uniqueness for the last direction as well.

Every new row has positive offset and is strictly satisfied both at zero and at \(X=(t/4,0)\), since \(t^2/8<3t/4\). Normalization and dilation preserve the support assignments. The two original rows determine the projection and violation, so (B8) is unchanged. Uniqueness here concerns which source has exactly the specified support value. A different source with a smaller support can still satisfy the corresponding inequality. The extra rows remain inactive at the projection.

**Supplementary comparisons for this proposal.** Direct vertex evaluations on 70 configurations tested 705 support assignments, including 565 replacement rows. The sample used \(q=3,\ldots,14,19,20\) and \(t=1/4,1/5,1/16,1/64,1/289\). Every assigned support was unique and every replacement was strictly feasible at the two indicated points. As an extra check at the four reciprocal-square values of \(t\) in this sample, put \(z=t^{m+1/2}\), \(Z=(-1+\sqrt t,z)\), \(v=(z,1-\sqrt t)\). In 56 cases the calculation verified \(Z\in F\), \(v\cdot Z=0\), \(h_{D_{1,+}}(v)=0\), \(0<h_{D_{1,-}}(-v)\le z+(1-\sqrt t)\epsilon\), and the associated lower comparison of squared section ratios
\[
 \frac{\operatorname{dist}(Z,D_{1,+})^2\|v\|^2}{h_{D_{1,-}}(-v)^2}
 \ \ge\
 \frac{\big(z-(1-\sqrt t)\epsilon\big)^2\|v\|^2}
 {(1+\epsilon^2)\big(z+(1-\sqrt t)\epsilon\big)^2}.
\]
The independent audit checked all 705 support assignments in the 70 configurations, including strict feasibility of the 565 replacement rows at both points, and verified all 56 squared-ratio comparisons. The proof of uniqueness for the full parameter range is independent of these finite checks.

## Reference versions and review status

**[F]** *Sharp cube-root repair for every fixed number of supporting half-spaces*. Extension 3, independently audited English working paper, 24 December 2026. The reference version has 74,325 bytes and 1,031 LF characters. Its SHA-256 digest is `92e2d1dc041d1543a93a291b1371e1e2b8622f900205489b8aee323fba2c5e4a`.

**[N]** *Dimension, row count and source multiplicity in repair by supporting half-spaces*. Extension 3, independently audited English working paper, 24 December 2026. The reference version has 80,238 bytes and 1,130 LF characters. Its SHA-256 digest is `d29ec6d08daa2fc1ae682a71c7304e6019c0d340397044a1e02a4cde2846fbac`.

**[S]** *Sharp constants for one source and reduction to \(2q\) supporting half-spaces*. Extension 3, independently audited English working paper, 24 December 2026. The reference version has 50,486 bytes and 689 LF characters. Its SHA-256 digest is `e2a37cbc138f77eec885fd82c66a2736ff0c4b8b2726fe44c9dda6e6b1a9a293`.

**Status on 24 December 2026.** The independent written mathematical audit of the complete English working paper returned **PASS** for the main results (G1)–(G6), (A1)–(A9), (B1)–(B8) and (C1), the counterexample in Appendix A and the construction in Appendix B. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unassessed.
