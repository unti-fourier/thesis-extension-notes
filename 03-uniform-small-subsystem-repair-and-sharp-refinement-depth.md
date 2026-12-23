# Uniform small-subsystem repair and sharp refinement depth for continuous LP corrections

**Research note (WIP).** The underlying mathematical proposal passed an independent written audit subject to the qualifications incorporated below. The supplementary proofs and counterexamples proposed by the auditor were checked again in preparing this manuscript. The complete draft, including the supplementary material, has now passed an independent written audit of the mathematics and the English text. This work has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

**Abstract.** How many rounds of local approximation are needed to find the least common enlargement of moving balls that permits a continuous selection from the budget sets of a linear programme? Let \(k\) be the dimension of the kernel of the equality matrix. Suppose the first refinement has a representation in which each constraint contains an actual Hausdorff limit of the initial fibres at that time and for which every subsystem of at most \(s\) constraints at one time admits a uniform distance estimate on the whole initial budget set. For \(k\ge2\) and \(1\le s\le k\) the sharp worst-case depth for the global price is \(\max(1,k-s)\). The sharp depth for stabilization of the linear field is \(k-s+1\). The key estimate bounds the joint affine dimension of the first refinement and each limit that removes one of its points by \(k-s\).

If a positive price first becomes exact at round \(\ell_*\ge2\), the minimum number \(q_*\) of ball labels needed to preserve that price satisfies \(q_*+\ell_*\le k-s+1\). A family of nonnegative linear programmes realizes every equality case with positive integers \(s,q_*\) and \(\ell_*\ge2\). Its last level uses \(s+1\) rows. Any \(s\) admit a common strict point, while all \(s+1\) recover a cut from the preceding level. One fixed geometric inequality shows why good estimates for the budget rows alone have a different consequence. We also describe the extra inequalities needed when uniform repair is unavailable, counting either individual half-spaces or whole convex sets.

## 1. Data, limits and the repair hypothesis

### 1.1. The linear field and the price

Let \(T\) be a nondegenerate compact real interval. All approaches to a time are relative to \(T\). Let \(A,H\) be fixed real matrices on \(\mathbb R^N\), with the list of rows of \(H\) possibly empty. Let \(b,f,c,a\) be continuous functions of time, with \(a(t)\ge0\). The symbol \(s\) will count constraints. Define
\[
\begin{aligned}
 E&=\ker A,\qquad k=\dim E,\qquad L_t=\{X:AX=b(t)\},\\
 P_t&=\{X\in L_t:X\ge0\},\qquad Q_t=P_t\cap\{X:HX\le f(t)\},\\
 V(t)&=\min_{X\in P_t} c(t)^\top X,\\
 F_0(t)&=Q_t\cap\{X:c(t)^\top X\le V(t)+a(t)\}.
\end{aligned}
\]
Compute the optimum on the original \(P_t\) before adding the geometric rows \(H\) or any ball. We assume feasibility and a finite infimum there at every time. Attainment follows in §1.3. We assume a common bound on the sets \(Q_t\). The \(P_t\) may be unbounded. All distances in the variable space are Euclidean, including distances computed within an affine subspace. Whenever we take a nearest point in a nonempty closed set, existence follows by restricting to a closed bounded ball large enough to contain a trial point. For convex sets the nearest point is unique by strict convexity of squared distance. Write \(o(t)\) for the unique solution of \(AX=b(t)\) in \(E^\perp\). It is continuous by the fixed linear inverse on the image of \(A\), and \(L_t=o(t)+E\).

Use a nonempty compact Hausdorff label space \(I\) and jointly continuous centres \(z_\lambda(t)\) and radii \(R_\lambda(t)\ge0\) on \(T\times I\). Set
\[
\begin{aligned}
 B_\lambda^\delta(t)&=\{X:\|X-z_\lambda(t)\|\le R_\lambda(t)+\delta\},
       \qquad \delta\ge0,\\
 K_J^\delta(t)&=\bigcap_{\lambda\in J}B_\lambda^\delta(t),\qquad
 K^\delta=K_I^\delta,\qquad K=K^0,\\
 g(t,X)&=\max_{\lambda\in I}(\|X-z_\lambda(t)\|-R_\lambda(t)).
\end{aligned}
\]
The intersection indexed by the empty set is the whole ambient space. Write \(g_J\) with a maximum over \(J\) for any nonempty compact subfamily. The functions \(g_J\) are continuous and 1-Lipschitz in \(X\). Indeed, at a fixed time the product neighbourhoods from joint continuity admit a finite cover of the label slice. Intersecting the corresponding time neighbourhoods gives continuity in the supremum norm over the labels. The same argument with \(T\) compact gives continuity of the map sending a label to its centre and radius functions in the uniform norm. We use both facts. Each \(K_J^\delta\) has closed graph and convex values.

We impose both
\[
 \forall t\in T,\quad F_0(t)\cap K(t)\ne\varnothing,\qquad
 \exists p_0\in C(T,\mathbb R^N)\quad\forall t\in T,\quad p_0(t)\in F_0(t).
\]
Thus the first witness at a given time meets all the balls there. The fixed continuous **linear selection** \(p_0\) need only satisfy the linear conditions. For \(J\subseteq I\) define the price
\[
 \Delta(J)=\inf\{\delta\ge0:\exists X\in C(T,\mathbb R^N)\
       \forall t\in T,\ X(t)\in F_0(t)\cap K_J^\delta(t)\},\qquad
 \Delta=\Delta(I).
\]
This is finite by the bounded data and \(p_0\), and \(\Delta(\varnothing)=0\). Our main range is \(k\ge4\). The proofs also cover smaller dimensions, with the endpoints specified in §5.

### 1.2. Refinements and effective limits

For a field \(U\) define
\[
 (\mathcal R U)(t)=\{X\in U(t):\operatorname{dist}(X,U(v))\longrightarrow0
                                          \text{ as }v\to t\}.
\]
Take distance \(+\infty\) to the empty set. Use \(F_{i+1}=\mathcal R F_i\) for the linear refinements and
\(D_i^{J,\delta}=\mathcal R^i(F_0\cap K_J^\delta)\) for the refinements with balls. Omit \(J\) for the full family. A field is stable if \(\mathcal R U=U\). Any continuous selection survives all refinements, by testing its own nearby values. In particular \(p_0(t)\in F_i(t)\) for all \(i\). The linear fibres are nested, nonempty, compact and convex. To see the last two properties inductively, use the common Lipschitz bound on distances to pass to a limit of points in the fibre, and convexity of distance to a convex set for mixtures.

Let \(\mathcal H_i(t)\) be the family of all actual Hausdorff limits of \(F_i(u_j)\) as \(u_j\to t\), including constant sequences. They are nonempty compact convex sets in \(L_t\). Indeed, on a common compact ball choose a subsequence of distance functions converging on a countable dense subset and use their common Lipschitz bound to get uniform convergence. Compactness of nearest points identifies the limit with distance to its nonempty zero set. Uniform convergence there and on the varying sets gives Hausdorff convergence. Convexity passes to the limit, and continuity of \(b\) gives the equality constraints. This argument applied to every sequence proves
\[
               F_{i+1}(t)=\bigcap_{B\in\mathcal H_i(t)} B .
\]
Every member \(B\) of this family contains \(p_0(t)\). Whenever \(F_i(u)\cap K_J^\delta(u)\) is nonempty for every \(u\), each \(B\) meets \(K_J^\delta(t)\). Take a convergent subsequence of witnesses along a defining sequence and use the closed graph.

Call \(B\in\mathcal H_i(t)\) **effective** if \(F_i(t)\not\subseteq B\). We test loss from the entire linear fibre. A limit may be effective in this sense even when it contains every point of the fibre allowed by the balls. All limits stay in the intersection above. At least one is effective exactly when \(F_{i+1}(t)\subsetneq F_i(t)\).

For \(J\) nonempty and compact write
\[
 e_J(t,U)=\left[\min_{X\in U}g_J(t,X)\right]_+,\qquad
 \Delta_i(J)=\sup_{t\in T}e_J(t,F_i(t)),\qquad [z]_+=\max(0,z)
\]
for nonempty compact \(U\). Use \(e,\Delta_i\) for \(I\), and assign zero excess and zero price to the empty family. Then \(\Delta_0=0\), and \(\Delta_i(J)\) increases weakly with \(i\) and is bounded by \(\Delta(J)\). These are tests over all times. They can succeed without any assumption that the supremum is attained in time.

### 1.3. Fixed matrices and the actual initial limits

We record explicitly how to obtain the constraint families used below. For a fixed matrix \(M\), take nonnegative \(y,y'\) with \(My=r,\ My'=r'\). Write \(y'-y=Dv\) with \(v\ge0\) and \(D\) a diagonal sign matrix. Minimize \(\|w\|_1\) on \(0\le w\le v,\ MDw=r'-r\). This is compact and contains \(v\). On the positive support of a minimizer, \(MD\) has no nonzero nonnegative null vector supported there, since a small multiple could be subtracted. Thus on the nonnegative unit simplex of that support the norm of \(MDw\) has positive minimum, unless the support is empty. There are finitely many supports and sign choices. This gives \(\|w\|_1\le C_M\|r'-r\|\), including the zero case. The vector \(y+Dw\) is nonnegative and has the target right-hand side. Apply this transfer in both directions to \(A\) and to the nonnegative lift \((X,h)\mapsto(AX,HX+h)\). It yields point transfer on the original feasible sets and Hausdorff continuity of the \(Q_t\).

The recession cone of \(P_t\) is \(\{d\in E:d\ge0\}\). For an objective nonnegative on that cone one can reduce any feasible point, without increasing the objective, to one whose positive support indexes independent columns of \(A\). Indeed, a dependence gives a kernel direction on the support. Orient it to have nonpositive cost. If it is nonnegative its cost is zero, so it may be reversed. Move until a positive coordinate reaches zero and repeat. Every independent support supplies at most one point, given by a fixed left inverse, with the empty support giving zero when feasible. This finite list proves attainment and supplies bounded choices of optimizers for bounded feasible right-hand sides. The actual costs are nonnegative on the cone by finiteness.

For a unit vector \(n\in E\) nonnegative on that cone, put
\(\mu_n(b)=\min\{n^\top X:AX=b,\ X\ge0\}\). Transfer of optimizers and comparison at fixed right-hand side give, on bounded feasible data,
\[
        |\mu_n(b)-\mu_{n'}(b')|\le C_A\|b-b'\|+C_0\|n-n'\|.
\]
The same argument with bounded costs gives continuity of \(V\). In particular the graph of \(F_0\) is closed. For \(\pi_E c(v)\ne0\) use the signed pair
\[
 n(v)=\pi_E c(v)/\|\pi_E c(v)\|,\qquad \tau(v)=a(v)/\|\pi_E c(v)\|.
\]
On \(L_v\), \(V(v)=c(v)^\top o(v)+\|\pi_E c(v)\|\mu_{n(v)}(b(v))\). Thus the normalized budget is \(n(v)^\top X\le\mu_{n(v)}(b(v))+\tau(v)\). If the projection vanishes the budget is automatic.

Let \(\mathcal N_u\) consist of all finite limits of these pairs as \(v\to u\) through nonzero projections. Include constant sequences. For \(i=(n_i,\tau_i)\in\mathcal N_u\) define
\[
 h_i(u)=\mu_{n_i}(b(u))+\tau_i,\qquad
 H_i(u)=\{X\in L_u:n_i^\top X\le h_i(u)\},\qquad C_i(u)=Q_u\cap H_i(u).
\]
All these directions are nonnegative on the recession cone by passage to the limit. We call \(C_i(u)\) the ordinary cut. Every pair admits at least one defining sequence with Hausdorff convergence of the initial fibres. Keep **every** actual limit \(D\) along such sequences. Then
\[
                       p_0(u)\in D\subseteq C_i(u).
\]
The inclusion follows from the estimates just proved. If \(Q_u\) contains a point strictly satisfying the limiting row, mix each point of the cut a little towards that point and transfer the mixture to the approaching geometric fibres. For every fixed positive weight the budgets hold eventually. Letting the weight tend to zero gives the reverse inclusion. Hence
\[
       D\subsetneq C_i(u)\quad\Longrightarrow\quad
       D\subseteq C_i(u)\subseteq\{X\in L_u:n_i^\top X=h_i(u)\}.
\]
In particular even the ordinary cut then lies in the supporting hyperplane. Different sequences for one normalized pair can give different proper limits.

Every initial limit is obtained in this way or equals \(Q_u\). Whether \(Q_u\) itself occurs depends on the data. Indeed, pass to subsequences of a convergent sequence of fibres. Along a sequence of zero projections the limit is \(Q_u\). If the projection vanishes at \(u\), the constant sequence gives \(Q_u\) as an actual limit. Other sequences approaching \(u\) may give smaller limits. Along nonzero projections with \(\tau\to\infty\) the budget eventually holds on the whole geometric fibre by boundedness. Otherwise take a subsequence giving a finite pair. These arguments retain the true limits even when a strict point is unavailable.

### 1.4. What counts as one constraint

Fix the representation throughout each test. At each \(u\) take a family \(\mathscr A(u)\) of nonempty relatively closed convex subsets of \(L_u\) such that
\[
       F_1(u)=\bigcap_{C\in\mathscr A(u)} C,\qquad
       \forall C\in\mathscr A(u)\ \exists D\in\mathcal H_0(u)
                                            \quad D\subseteq C .
\]
An empty list imposes only \(L_u\). Every constraint contains \(p_0(u)\). We will use two conventions.

* **Individual rows.** Count one closed half-space as one constraint. On \(L_u\) replace an ambient row \(d^\top X\le b_*\) of nonzero projection by \(n^\top X\le h\), where
\[
 n=\frac{\pi_E d}{\|\pi_E d\|},\qquad
 h=\frac{b_*-d^\top o(u)}{\|\pi_E d\|}.
\]
A zero projection gives an automatic row since \(p_0(u)\) satisfies it. Use all nontrivial geometric rows, including nonnegativity, and all limiting budget rows. For **each pair** add the supports of **every** actual limit \(D\subsetneq C_i(u)\) for that pair. Use \(n\in E,\ \|n\|=1,\ h=\max_{Y\in D}n^\top Y\). A different valid list consists of all supports of all \(D\in\mathcal H_0(u)\). These representations are exact by §1.3 and separation. For a point of \(L_u\) outside a compact convex \(D\), the unit direction from its nearest point in \(D\) to it separates it by a supporting row. Each geometric row contains every initial limit, a budget row contains a corresponding limit, and a support contains its own set.
* **Whole sets.** For example take \(\mathscr A(u)=\mathcal H_0(u)\) and count each actual closed convex limit as one constraint. A single such constraint may already incorporate all geometric inequalities and a budget cut. The meaning of \(s\) depends on the chosen list.

The uniform repair hypothesis for an integer \(1\le s\le k\) is
\[
\boxed{\begin{aligned}
 &\exists C_s<\infty,\ C_s>0\quad\forall u\in T\quad
   \forall J\subseteq\mathscr A(u),\quad 1\le |J|\le s,\quad
   \forall X\in F_0(u),\\
 &\hspace{6mm}
 \operatorname{dist}\left(X,\bigcap_{C\in J}C\right)
          \le C_s \max_{C\in J}\operatorname{dist}(X,C).
\end{aligned}}                                                     \tag{$H_s$}
\]
All the constraints are taken at the same time with the same instantaneous data. Each intersection contains \(p_0(u)\). The evaluation domain is the **whole** \(F_0(u)\), including its boundary. A uniform estimate on a larger set, such as a common bounded ball intersected with \(L_u\) and containing \(F_0(u)\), suffices. Section 6 gives a counterexample to restricting the evaluation to a neighbourhood of \(p_0(u)\).

Condition \((H_1)\) always holds. For the upper bounds one may replace the linear estimate by its uniform sequential consequence. For any \(u_j,J_j,X_j\) as above with the maximum of the individual distances tending to zero, the distances to the intersections must tend to zero. Failure of uniform convergence over such subsystems would allow a countersequence. We take the supremum of nonnegative errors with zero included whenever the index set may be empty.

## 2. A joint dimension bound

### 2.1. Two geometric facts

We give the geometric details used both here and in §7.

**Projection of a simplex.** Let \(Z\) be in the relative interior of an \(e\)-simplex with vertices \(V_0,\ldots,V_e\) in \(L_t\). Its direction space \(\Pi\) lies in \(E\). If \(V'_h\in L_u\) and \(\max_h\|V'_h-V_h\|\le\epsilon\), then for sufficiently small \(\epsilon\) the projected convex hull contains \(\pi_\Pi Z\) in its interior in \(\Pi\). In an orthonormal basis of \(\Pi\) the original projected edge matrix is invertible. The perturbed matrices converge uniformly to it as the error bound decreases. Inversion is continuous there, so the barycentric coordinates of \(\pi_\Pi Z\) stay positive, uniformly in the choice of perturbed vertices. Their convex combination \(Z'\) of the \(V'_h\) satisfies
\[
                  \pi_\Pi Z'=\pi_\Pi Z,\qquad \|Z'-Z\|\le\epsilon .
\]
Indeed all the original vertices have the same \(\Pi^\perp\) component as \(Z\). In \(L_u\) the possible lifts form an affine space of dimension \(k-e\), since the projection from \(E\) onto \(\Pi\) is surjective. If the approximating vertices are in a common affine \(e\)-plane, the projection on that plane has rank \(e\) and the lift there is unique.

**Intersections in a fixed dimension.** For convex sets in an affine space of dimension \(d\), every finite empty intersection has an empty subintersection of at most \(d+1\) sets. Indeed, take a minimal empty subfamily. For each member choose a point satisfying all the other members. If there are at least \(d+2\) such points, an affine dependence with its positive and negative terms separated and normalized gives a common point of the convex hulls of two disjoint nonempty groups of indices. Each constraint admits one of the two groups in full and hence admits this point. This contradiction proves the finite Helly assertion, also for \(d=0\). For a family of closed sets inside a common compact set, the finite intersection property gives the corresponding infinite assertion. One compact constraint in a closed family also suffices to extract a finite empty subfamily.

### 2.2. The first loss estimate

**Theorem 1.** Under \((H_s)\), for every \(t\in T\),
\[
 \boxed{B\in\mathcal H_1(t),\quad F_1(t)\not\subseteq B
      \quad\Longrightarrow\quad
       \dim\operatorname{aff}(F_1(t)\cup B)\le k-s.}                  \tag{1}
\]

**Proof.** Take \(u_j\to t\) with \(F_1(u_j)\to B\) in Hausdorff distance. Write
\[
             W=\operatorname{conv}(F_1(t)\cup B),\qquad
             e=\dim\operatorname{aff}W .
\]
For every fixed \(X\in W\),
\[
      \sup_{D\in\mathcal H_0(u_j)}\operatorname{dist}(X,D)\to0 .
\]
For \(X\in F_1(t)\), given a positive error bound, the distances to \(F_0(v)\) satisfy it throughout a relative open neighbourhood of \(t\). For all large \(j\), any sequence approaching \(u_j\) is eventually in that neighbourhood. Passing to the Hausdorff limit preserves the weak bound, uniformly over all such limits. For \(X\in B\), use \(F_1(u_j)\subseteq D\) for every \(D\in\mathcal H_0(u_j)\) and convergence to \(B\). Convexity of distance gives the assertion on \(W\). This argument will also be used with all refinement indices shifted by the same amount.

In particular the constant sequence includes \(F_0(u_j)\) among those limits. For each \(X\) choose a nearest point \(X_j\in F_0(u_j)\), so \(X_j\to X\). This choice is important. A translation \(X+o(u_j)-o(t)\) belongs to \(L_{u_j}\) but can fall outside the domain of \((H_s)\). Every \(C\in\mathscr A(u_j)\) contains some initial limit, hence
\[
 \sup_{C\in\mathscr A(u_j)}\operatorname{dist}(X_j,C)
 \le\|X_j-X\|+\sup_{D\in\mathcal H_0(u_j)}\operatorname{dist}(X,D)\to0 .
\]
Applying the repair estimate at \(X_j\) gives
\[
 \boxed{\displaystyle
 \sup_{\substack{J\subseteq\mathscr A(u_j)\\1\le |J|\le s}}
       \operatorname{dist}\left(X_j,\bigcap_{C\in J} C\right)
                          \longrightarrow0 .}                       \tag{2}
\]
The same convergence holds for \(X\) in place of \(X_j\) by the triangle inequality. It also holds for the empty subsystem, whose intersection is \(L_{u_j}\).

Suppose \(B\) is effective and \(e\ge k-s+1\). There is a point \(Z\in\operatorname{relint}W\setminus B\). To see this, move a short way from a point of \(F_1(t)\setminus B\) towards any relative interior point of \(W\). A small relative ball about the latter point scales to one about the mixture, and closedness keeps a sufficiently short move outside \(B\). Choose a small \(e\)-simplex in \(W\) with barycentre \(Z\), for instance by scaling a centred simplex in the direction space \(\Pi\) of \(W\).

Apply (2) to its finitely many vertices. For each subsystem of at most \(s\) constraints the vertices can be approximated in its intersection with a common error \(\epsilon_j\to0\), independent of the subsystem. Use the maximum of the finitely many suprema of distances from the original vertices, including the empty subsystem, plus \(1/j\). With
\[
                 \Lambda_j=\{Y\in L_{u_j}:\pi_\Pi Y=\pi_\Pi Z\},
\]
the projected simplex argument gives for all sufficiently large \(j\)
\[
 \boxed{\displaystyle
     \Lambda_j\cap\overline B(Z,\epsilon_j)
                    \cap\bigcap_{C\in J}C\ne\varnothing
       \quad(J\subseteq\mathscr A(u_j),\ |J|\le s).}                \tag{3}
\]
The same affine space and the same small closed ball work for every subsystem. Since \(\dim\Lambda_j+1=k-e+1\le s\), restrict each constraint to \(\Lambda_j\cap\overline B(Z,\epsilon_j)\) and apply §2.1. All constraints meet there, including for an infinite family. Thus \(F_1(u_j)\) contains a point tending to \(Z\). Hausdorff convergence gives \(Z\in B\), a contradiction. This proves (1). \(\square\)

### 2.3. Propagation through the remaining rounds

**Theorem 2.** Under the same hypotheses, for \(i\ge1\),
\[
 \boxed{B\in\mathcal H_i(t),\quad F_i(t)\not\subseteq B
       \quad\Longrightarrow\quad
       \dim\operatorname{aff}(F_i(t)\cup B)\le k-s-i+1.}              \tag{4}
\]
In particular \(F_{k-s+1}\) is stable.

**Proof.** The base is (1). Suppose \(i\ge2\), take \(F_i(u_j)\to B\) with \(u_j\to t\), and choose \(X\in F_i(t)\setminus B\). Write
\[
              U_j=F_{i-1}(u_j),\qquad d'=k-s-i+2 .
\]
The distance of \(X\) to \(U_j\) tends to zero, whereas its distance to \(F_i(u_j)\) tends to the positive number \(\operatorname{dist}(X,B)\). Therefore \(F_i(u_j)\subsetneq U_j\) eventually. For these indices there is at least one effective member of \(\mathcal H_{i-1}(u_j)\). Every such member \(D\) satisfies \(\dim\operatorname{aff}(U_j\cup D)\le d'\) by induction. If \(d'\le0\) this is already impossible, since \(D\) contains \(p_0(u_j)\) and misses a distinct point of \(U_j\).

Put \(W=\operatorname{conv}(F_i(t)\cup B)\), \(e=\dim\operatorname{aff}W\). By the neighbourhood argument of §2.2 every fixed point of \(W\) approaches all \(D\in\mathcal H_{i-1}(u_j)\) uniformly in \(D\). This includes \(U_j\) itself. Approximate an \(e\)-simplex from \(W\) in \(U_j\). Its vertices remain affinely independent, so \(e\le\dim\operatorname{aff}U_j\le d'\) eventually.

In case of equality \(e=d'\), take the simplex with barycentre \(Z\) outside \(B\) as in §2.2. All effective \(D\) lie in the common \(e\)-plane \(\operatorname{aff}U_j\). Project to the original simplex direction space. The approximating simplex in \(U_j\) gives a unique lift \(Z_j\) in that plane of the projection of \(Z\), with \(Z_j\in U_j\) and \(Z_j\to Z\). By uniformity, the simplex argument applies simultaneously in every effective \(D\). Each contains the very same lift by uniqueness. Every other \(D\) contains \(U_j\). Consequently \(Z_j\in F_i(u_j)\), contradicting \(Z\notin B\). We have \(e\le d'-1\), proving (4).

An effective limit and its current fibre have at least two distinct points in their union, one of which is \(p_0(t)\). Once the bound is zero there is no effective limit at any time. The intersection formula then gives stability and all later rounds coincide. In particular for \(s=k\) there is no effective first-refinement limit. In that case a zero upper bound has no nontrivial equality example. \(\square\)

## 3. Global price and the number of balls

### 3.1. Intersecting with the balls and constructing a path

We first prove three facts used in passing from linear refinements to the global price.

**Interchange through the first failure.** If a convex-valued field \(U\) meets \(K_J^\delta\) everywhere, for a compact \(J\), then
\[
       \mathcal R(U\cap K_J^\delta)=(\mathcal R U)\cap K_J^\delta .
\]
One inclusion follows by monotonicity and membership at the current time. For the other, take \(X\) in the right side at \(t\). Along any sequence \(u\to t\) take \(Y\in U(u)\) tending to \(X\) and \(W\in U(u)\cap K_J^\delta(u)\). Set
\[
    \xi=\max\bigl(\{0\}\cup
       \{\|Y-z_\lambda(u)\|^2-(R_\lambda(u)+\delta)^2:\lambda\in J\}\bigr).
\]
By uniform continuity in time over the labels and boundedness of the ball data, \(\xi\to0\). Keep \(Y\) when \(\xi=0\). Otherwise \(d=\|Y-W\|>0\). With \(\alpha=\min(1,\xi/d^2)\) put \(Y'=(1-\alpha)Y+\alpha W\). For each centre \(z\),
\[
 \|Y'-z\|^2=(1-\alpha)\|Y-z\|^2+\alpha\|W-z\|^2
                                  -\alpha(1-\alpha)d^2 .
\]
Each squared excess is at most \((1-\alpha)(\xi-\alpha d^2)\le0\). The new point stays in \(U(u)\), and the displacement \(\alpha d\le\sqrt\xi\) tends to zero. This proves the identity. In particular,
\[
             D_h^{J,\delta}(t)=F_h(t)\cap K_J^\delta(t)
\]
if the preceding rounds with these balls are everywhere nonempty, by induction starting at \(h=0\). This includes the first empty round. If the earlier tests pass for all labels, they pass for any subfamily at the same or a larger enlargement, so the identity applies to those tests as well.

**Stable fields.** A stable field \(U\) of nonempty closed convex sets on \(T\) admits a continuous selection. At each \(t\), any constant vector \(Y\in U(t)\) approximates the nearby sets within any prescribed positive error on a sufficiently small relative open neighbourhood. For error 1 choose a finite cover and average the chosen vectors with a continuous partition of unity. For such a cover, normalize the distances to the complements, taking weight function 1 before normalization for any member equal to \(T\). Convexity of distance gives a continuous \(Y_0\) with pointwise error \(<1\).

If a continuous \(Y_h\) has error \(<2^{-h}\), choose \(v_t\in U(t)\) with \(\|v_t-Y_h(t)\|<2^{-h}\). Use stability and continuity to ensure
\[
        \operatorname{dist}(v_t,U(u))<2^{-h-1},\qquad
        \|v_t-Y_h(u)\|<2^{1-h}
\]
on a relative neighbourhood of \(t\). A finite subcover and averaging again give \(Y_{h+1}\) with error \(<2^{-h-1}\) and uniform change at most \(2^{1-h}\). Summability, uniform convergence and closed values give the required selection.

**A common first entry point.** Let \(p\) belong to all members of a family of closed convex sets \(B\), each meeting a fixed closed convex \(K_*\). Fix \(X\in K_*\). Suppose every member missing \(X\) is collinear with \(X\), in the sense that \(\dim\operatorname{aff}(B\cup\{X\})\le1\). The first point of \([p,X]\) in \(K_*\), starting at \(p\), lies in every member. This is immediate for \(p\in K_*\) and for a member containing \(X\). Otherwise take \(Y\in B\cap K_*\). It lies on the same ray from \(p\) as \(X\), since if it were on the opposite side convexity would put \(p\) in \(K_*\). The first entry point belongs to \([p,Y]\subseteq B\). It is independent of the member.

### 3.2. The depth for a uniform enlargement

**Theorem 3.** Put \(m=\max(1,k-s)\). Under \((H_s)\),
\[
 \boxed{\displaystyle
    \Delta=\Delta_m=\sup_{t\in T}
          \left[\min_{X\in F_m(t)}g(t,X)\right]_+.}                    \tag{5}
\]
More precisely, for every \(\delta\ge0\),
\[
 \boxed{\begin{aligned}
 &F_0\cap K^\delta\text{ admits a continuous selection}\\
 &\quad\Longleftrightarrow\quad
                F_m(t)\cap K^\delta(t)\ne\varnothing\quad\forall t\in T .
 \end{aligned}}                                                       \tag{6}
\]
Both results apply to every nonempty compact subfamily, with the same linear field and the same \(m\).

**Proof.** Necessity follows by survival. Assume the right side of (6). At \(t\) fix \(X\in F_m(t)\cap K^\delta(t)\). Every \(B\in\mathcal H_m(t)\) contains \(p_0(t)\) and meets \(K^\delta(t)\) by the all-times hypothesis. If \(X\notin B\), (4) bounds the joint dimension by \(k-s-m+1\le1\). The common first entry point of §3.1 then belongs to \(F_{m+1}(t)\cap K^\delta(t)\). This works at every \(t\). By Theorem 2 the linear field \(F_{m+1}\) is stable, since \(m+1\ge k-s+1\). Interchange shows that its intersection with the enlarged balls is stable, nonempty and closed convex valued. The selection construction gives a path in this intersection and hence in the original enlarged field.

Taking \(\delta=\Delta_m\) makes every test in (6) pass by attainment of the minimum on each fibre. Thus the least price is attained by a path. We have used a supremum over time and need no maximizing time for \(F_m\). The same proof applies to the indicated subfamilies. \(\square\)

For \(k\ge2\) the following depths are sharp, as proved in §§4–5.

| \(k\) | \(s=1\) | \(s=2\) | \(s=3\) | \(s=4\) |
|---:|---:|---:|---:|---:|
| 4 | 3 | 2 | 1 | 1 |
| 5 | 4 | 3 | 2 | 1 |
| 6 | 5 | 4 | 3 | 2 |
| 7 | 6 | 5 | 4 | 3 |

This table is for the global price. At a single time further losses from the linear fibre can still occur. The time quantifier is what supplies a ball-feasible point in every approaching limit.

### 3.3. A finite witness at a first failure

For the later-round bounds in §§3.3–3.4, fix an integer \(1\le s\le k\) and assume (1). This bound follows from \((H_s)\) or its uniform sequential version in §1.4.

**Theorem 4.** Fix an enlargement \(\delta\ge0\). Suppose the first round with an empty fibre of \(D_i^\delta\) is \(\ell\ge2\). For every \(t\) with \(D_\ell^\delta(t)=\varnothing\) there is a finite label set \(J\) with
\[
 \boxed{1\le |J|\le k-s-\ell+1,\qquad
                          D_\ell^{J,\delta}(t)=\varnothing .}           \tag{7}
\]
The earlier rounds stay everywhere nonempty. This statement concerns one time and the specified enlargement.

**Proof.** Put \(i=\ell-1\) and \(d=k-s-\ell+2\). By interchange through the first empty round,
\[
     F_i(t)\cap K^\delta(t)\ne\varnothing,\qquad
     F_{i+1}(t)\cap K^\delta(t)=\varnothing .
\]
Thus at least one \(B\in\mathcal H_i(t)\) is effective. By (4),
\(\Pi=\operatorname{aff}F_i(t)\) has dimension \(a_0\le d\), and every effective \(B\) has joint dimension at most \(d\) with the fibre. Inside \(\Pi\) consider all the sets
\[
   F_i(t),\quad B\cap\Pi\ (B\in\mathcal H_i(t)),\quad
                   B_\lambda^\delta(t)\cap\Pi\ (\lambda\in I).
\]
Their total intersection is empty. Keep all limits in this list. Compactness of \(F_i(t)\) gives a finite empty subfamily, and Helly gives one of at most \(a_0+1\) members.

If \(a_0<d\), all the ball sections contain \(F_i(t)\cap K^\delta(t)\). At least one selected set comes from the linear field, leaving at most \(a_0\le d-1\) labels. Call the sets from the fibre and its linear limits the nonball constraints. If \(a_0=d\), every effective \(B\) is contained in \(\Pi\) and meets \(K^\delta(t)\) by nonemptiness throughout the preceding round. Each ineffective \(B\) contains \(F_i(t)\), and the fibre itself meets \(K^\delta(t)\). Thus any single nonball constraint in the list meets all ball sections simultaneously. At least two nonball constraints are needed, leaving at most \(a_0-1=d-1\) labels. In both cases the common point \(p_0(t)\) of all nonball constraints rules out an empty witness made of these constraints alone.

Keep the selected labels and restore all nonball constraints. The intersection remains empty. Earlier rounds pass by inclusion, so interchange at round \(\ell\) proves (7). \(\square\)

At \(\ell=1\) the same counting argument with \(i=0,\ d=k\) gives at most \(k-1\) labels. Here \(F_0(t)\) and every initial limit lie in \(L_t\), so the joint bound by \(k\) needs no hypothesis on repair. The first-round count can be sharp even for \(s=k\).

### 3.4. Preserving the global price

Assume \(\Delta>0\) and put
\[
     \ell_*=\min\{i\ge0:\Delta_i=\Delta\}.
\]
It exists by Theorem 3 and is at least one. Let \(q_*\) be the minimum size of a finite set of labels preserving \(\Delta\), provisionally \(+\infty\) if there is none.

**Theorem 5.** If \(\ell_*\ge2\), then
\[
                         \boxed{q_*+\ell_*\le k-s+1.}                 \tag{8}
\]
A preserving finite family may also be chosen to have its first exact price at the same round. For \(\ell_*=1\) the general bound is \(q_*\le k-1\).

**Proof.** Choose \(\Delta_{\ell_*-1}<\delta_j<\Delta\) increasing to \(\Delta\). All rounds before \(\ell_*\) meet the enlarged balls at every time, by the definition of \(\Delta_i\) and interchange. For each \(j\) some time has round-\(\ell_*\) price greater than \(\delta_j\), since the supremum is \(\Delta>\delta_j\). Therefore the first empty round is exactly \(\ell_*\). Apply (7), or the first-round count, at one such time. Obtain labels \(J_j\) of size between one and \(b_*=k-s-\ell_*+1\) in the later-round case, or \(b_*=k-1\) in the first-round case. In particular \(b_*\ge1\). Their round-\(\ell_*\) price exceeds \(\delta_j\) by compactness of that fibre and interchange. A path must survive all linear refinements, so
\[
     \delta_j<\Delta_{\ell_*}(J_j)\le\Delta(J_j)\le\Delta.
\]

Repeat labels to make tuples of length \(b_*\). The image of the label space in the space of continuous centre and radius functions, with the uniform metric, is compact by §1.1. Finite products of this compact metric space are sequentially compact. Take a convergent subsequence of the tuples and choose actual labels for the limiting entries. Their set \(J_*\) has at most \(b_*\) members. No sequential compactness of \(I\) itself is used.

For two such tuples the change of every maximum excess, uniformly in \(t,X\), is bounded by
\[
  \max_h\sup_t\big(\|z_h(t)-z'_h(t)\|+|R_h(t)-R'_h(t)|\big).
\]
The same bound holds for the round prices by taking fibre minima, positive parts and suprema. It holds for the global price by applying the same path with this much extra enlargement, in both directions. Thus \(\Delta_{\ell_*}(J_*)=\Delta(J_*)=\Delta\). All earlier prices are bounded by \(\Delta_{\ell_*-1}<\Delta\). Thus the extracted family preserves both the price and its first exact round. Its cardinality gives the upper bound for \(q_*\). In an equality case of (8) this extracted family is necessarily of minimum cardinality. \(\square\)

## 4. Equality for every admissible triple of positive integers

**Theorem 6.** Let \(s,q\ge1\) and \(\ell\ge2\) be integers. There is a problem in kernel dimension \(k=q+\ell+s-1\) with a constant equality right-hand side, no rows of \(H\), \(q\) fixed balls and \(V\equiv0\) such that \((H_s)\) holds, \(q_*=q\), and \(\ell_*=\ell\). For the natural list of individual rows the estimate even holds throughout the equality plane. The estimate on the stated bounded domain also holds when counting whole actual limits, or when listing all their supports separately.

### 4.1. The geometry and two base cuts

Put \(n=q+2\). Use the physical variable
\[
      X=X(x,y,v)=
        \big(\mathbf1+x,\ (2+y_i,2-y_i)_{i=1}^{\ell-2},
                         (2+v_j,2-v_j)_{j=1}^{s}\big).
\]
All entries are nonnegative. The sum in the first block is \(n\), and each other pair sums to four. These independent equalities give
\[
 \mathbf1^\top x=0,\quad x_a\ge-1,\quad |y_i|,|v_j|\le2,\qquad
                k=(n-1)+(\ell-2)+s .
\]
The \(y\)-block is absent if \(\ell=2\). Let \(P=Q\) denote this fixed compact product. A displacement of one pair coordinate by \(d\) contributes \(2d^2\) to squared distance. We keep this physical metric throughout.

For \(j=3,\ldots,n\) choose centre \(Z_j\) with first block \(ne_j\) and all auxiliary pairs \((2,2)\). The common radius is \(R=\sqrt{n(n-1)-1}\). Expanding about \(\mathbf1\) in the first block gives
\[
 \boxed{\|X-Z_j\|^2=n(n-1)+\|x\|^2-2nx_j
                                      +2\|y\|^2+2\|v\|^2.}           \tag{9}
\]
The two base cuts are
\[
                      \boxed{x_1\ge1/n,\qquad x_2\ge1/n.}             \tag{10}
\]
Put \(w^{(i)}=\mathbf1/n-e_i\). This vector has zero sum, all entries greater than \(-1\), and squared norm \(1-1/n\). For \(i\ne j\), (9) gives
\[
              R^2-\|X(w^{(i)},0,0)-Z_j\|^2=1/n .
\]
In particular, for the cut on coordinate \(i=1,2\) the witness for **all** balls is \(w^{(3-i)}\) with zero auxiliary variables. Its \(i\)-th coordinate equals \(1/n\). The \(i\)-th coordinate of \(w^{(i)}\) equals \(1/n-1\) and violates that cut. If ball \(j\ge3\) is dropped, \(w^{(j)}\) meets both cuts and all remaining balls. On the other hand, each original ball requires \(2nx_j\ge1+\|x\|^2+2\|y\|^2+2\|v\|^2>0\). All balls together contradict the zero sum once both base cuts hold.

### 4.2. A finite number of levels of accumulation

On \(T=[0,1]\) use finite words in the positive integers and let \(|w|\) denote length. The root is the empty word. With \(wr\) denoting concatenation, put
\[
 t_\varnothing=1/2,\quad h_\varnothing=1/4,\qquad
 t_{wr}=t_w+h_w2^{-r},\quad h_{wr}=h_w2^{-r-3},\qquad
 J_w=(t_w-h_w,t_w+h_w).
\]
Write \(S_d=\{t_w:|w|\le d\}\). The endpoints of a child interval are at displacements \(7h_w2^{-r}/8\) and \(9h_w2^{-r}/8\) from \(t_w\). Thus the closed child intervals are disjoint, lie in the parent and approach its centre from the right. At each fixed positive level the closed intervals are pairwise disjoint. Each \(S_d\) is compact, with isolated points precisely the length-\(d\) centres for \(d\ge1\). Indeed, after fixing word length along a subsequence, at each successive letter pass either to a constant letter or to letters tending to infinity. In the latter case the whole descendant interval tends to the preceding centre. Only finitely many levels are involved. Each shorter word is approached by its children. In particular \(S_d'=S_{d-1}\) for \(d\ge1\), and the widths of distinct intervals at a fixed level tend to zero along any sequence without repetition.

Define affine forms \(L_w\) at the successive levels. The subscript \(w\) here denotes a word, distinct from the time index in the equality plane \(L_t\). At level one use \(L_{(r)}=1/n-x_i\), with \(i=1\) for even \(r\) and \(i=2\) for odd \(r\). Use
\[
                    \eta_w=\frac{h_w}{16sn^2}.
\]
At each intermediate step from length \(d\) to \(d+1\), \(1\le d\le\ell-2\), add a coordinate \(y_d\). The child cuts \(L_{wr}\le0\) for even and odd \(r\), respectively, are
\[
                  \boxed{y_d\le0,\qquad -y_d+\eta_w L_w\le0.}         \tag{11}
\]
At the final step from length \(\ell-1\) to \(\ell\), add all \(s\) coordinates of \(v\) at once. Cycle through the following \(s+1\) forms, using \(v_i\) for \(r\equiv i\pmod{s+1}\), \(1\le i\le s\), and the last form for residue zero.
\[
       \boxed{v_1\le0,\ \ldots,\ v_s\le0,\qquad
                       -\sum_{i=1}^s v_i+\eta_w L_w\le0.}             \tag{12}
\]
Every type recurs infinitely often at each parent. With all subsequent coordinates zero, a point satisfying a cut satisfies every descendant cut. Hence a point satisfying (10) with zero auxiliaries, for example the vector \(x^*\) in §4.6, gives a constant linear selection. Such a base point already exists by taking \(x_1=x_2=1/n\) and the other entries equal to \(-2/(nq)\).

For \(1\le |w|\le\ell-1\), \(|L_w|\le n\) on the appropriate old product. At the base this follows from \(-1\le x_i\le n-1\). At an intermediate step the upper bound on the absolute value is \(2+1/(64sn)\le n\). In particular
\[
                   \eta_w|L_w|\le1/(64sn).
\]
All forms take strictly negative values somewhere. This is clear at the base, and at a new step take the relevant positive-coordinate form at a negative coordinate, or give the sum of the new coordinates a positive value larger than the displayed error for the last form.

### 4.3. Realization by nonnegative costs

Let \(z=(y,v)\) for this calculation. Write each leaf form as \(L=A_0^\top x+d^\top z+b_0\), with \(A_0\) a vector of coefficients. Direct minimization gives
\[
     \min_P L=n\min_i(A_0)_i-\sum_i(A_0)_i-2\sum_j|d_j|+b_0 .
\]
Indeed the first block \(\mathbf1+x\) has mass \(n\), and each \(z_j\) ranges over \([-2,2]\). Set
\[
 \widehat c=\big( ((A_0)_i-\min_l(A_0)_l)_{i=1}^n,\
                          (d_j^+,d_j^-)_{j}\big),\qquad
 d_j^+=[d_j]_+,\quad d_j^-=[-d_j]_+ .
\]
Each pair contributes \(2|d_j|+d_jz_j\). The first block contributes \(A_0^\top x+\sum_i(A_0)_i-n\min_i(A_0)_i\). Thus \(\widehat c^\top X=L-\min_P L\). The cost is nonnegative and each block has a zero coefficient, so its minimum is zero on the original feasible set.

For \(|w|=\ell\) put \(\phi_w(t)=[h_w-|t-t_w|]_+\). On the open interval \(J_w\) take
\[
             c(t)=\phi_w(t)\widehat c_w,\qquad
             a(t)=-\phi_w(t)\min_P L_w .
\]
Elsewhere both data are zero. The allowance is nonnegative, \(V\equiv0\), and the budget on the open tent is exactly \(L_w\le0\). The coefficients before multiplication are uniformly bounded for fixed \(s,n,\ell\). This follows by the finite recursion with bounded \(\eta_w\), or by the displayed cost formula and bounded coefficients of the forms at each level. Continuity at a fixed tent boundary follows from the zero endpoint value. Along distinct leaf intervals the heights tend to zero. These two observations give continuity everywhere.

The first letter of a leaf specifies a base cut on \(i\). The point \(X(w^{(3-i)},0,0)\) meets all balls and that leaf's budget by the descendant rule. Off the open tents either of the two witnesses meets the initial requirements. This proves pointwise simultaneous feasibility. A constant linear selection was given in §4.2.

### 4.4. Verifying the uniform repair estimates

We first describe the individual rows that can occur. In an open leaf interval, only the specified cut occurs. At an endpoint there are the full product and that cut as initial limits. Near the centre of a word \(w\) of length \(\ell-1\), the limiting cuts are exactly the individual types (12) and the full product. At any older centre, a sequence of open leaf intervals approaching it has parent widths tending to zero. No fixed final parent can have descendants approaching that older centre. Thus the last form in (12) has limiting form \(-\sum v_i\), since the coefficients of the old forms are bounded. Each type can be approached there by selecting parents approaching the older centre and children of the required residue sufficiently close to each parent. The full product occurs by the constant sequence. Outside the old centres and the closed leaf intervals, the product is locally unrestricted. Indeed any accumulation point of distinct closed leaf intervals is a limit of their centres and belongs to \(S_{\ell-1}\).

To justify passage to entire cuts, put
\[
                         \alpha=1/(8sn).
\]
Choose any subset of at most \(s\) available types at one time. This includes the older limiting system with the perturbation term zero. For all of them fix \(x=w^{(1)},\ y=0\). This choice is for individual final cuts and need not meet the two base cuts. If the last type is absent, put \(v_i=-\alpha\) for all \(i\). If it is present, some coordinate row \(v_r\le0\) is missing. Put
\[
                 v_r=s\alpha,\qquad v_i=-\alpha\quad(i\ne r).
\]
Then \(\sum_i v_i=\alpha\) and \(\eta_w|L_w|\le\alpha/8\), so every selected row has raw slack at least \(7\alpha/8\). Moreover
\[
     2\|v\|^2\le 2(s^2+s-1)\alpha^2\le\frac{1}{16n^2}<\frac1n .
\]
The middle inequality uses \(s^2+s-1\le2s^2\). By (9) all \(q\) balls retain a uniform positive squared slack. The physical nonnegative coordinates are uniformly positive, with first-block minimum \(1/n\) and \(|v_i|\le1/(8n)\).

The projected row norms before unit normalization are uniformly bounded above since all coefficients are bounded. They are also bounded away from zero by the new coordinates. In physical coordinates the gradient of \(v_i\) on its equality pair has entries \((1/2,-1/2)\). Thus all selected cuts and the geometric product contain a common relative closed ball of radius \(\rho>0\) in the equality plane about the indicated witness, uniformly over times and subsystems. We can shrink \(\rho\) to keep it inside all the original balls by the squared slack estimate. In particular each individual limiting cut has a strict point, so the lists of initial limits above are exact by §1.3. This also verifies the individual margin used in [K3, K4], namely that at times with nonparallel limiting directions each limiting budget row admits a point of \(Q_t\) with normalized slack and simultaneous ball margin at least some fixed \(\kappa>0\). That separate margin is often called (S).

Here is the resulting estimate for any of the three representations in Theorem 6. With at most \(s\) geometric or budget rows, or at most \(s\) actual limit sets, collect just the budget types involved. With at most \(s\) supports, assign to each its underlying actual limit and collect its type if present. In each case there are at most \(s\) types and all selected constraints contain the same relative ball \(\overline B_{L_t}(Z,\rho)\). For a bounded evaluation point \(X\in L_t\) write \(e\) for the largest distance to these constraints. If \(e>0\), let \(\theta=e/(\rho+e)\). For each constraint \(C\), with nearest point \(Y_C\) to \(X\),
\[
 (1-\theta)X+\theta Z
  =(1-\theta)Y_C+\theta\left(Z+\frac{1-\theta}{\theta}(X-Y_C)\right).
\]
The point in parentheses belongs to the common ball, so the left side belongs to every \(C\). Its displacement from \(X\) is at most \(e\|Z-X\|/\rho\). For \(e=0\) use \(X\) itself. The witnesses and \(F_0\) have common bounds. This proves \((H_s)\) and also gives uniform constants on any prescribed common bounded region.

For the natural finite row list we justify the stronger whole-plane assertion. First, for a finite list of unit rows with nonempty intersection in an affine space, project \(X\) onto the intersection at \(Y\). If \(X\ne Y\), the vector \(X-Y\) is a positive combination of a linearly independent subset of active normals. Indeed, any dependent positive support in a conic combination can be shortened by subtracting a dependence oriented to have a positive coefficient, up to the first vanishing weight. The cone is therefore a finite union of closed cones on independent subsets and is closed. If \(X-Y\) were outside the active cone, subtract its projection on that cone. By the nearest-point inequality, the residual is orthogonal to the projected vector and has nonpositive product with every active normal. It has positive product with \(X-Y\). A short step from \(Y\) along it would preserve all constraints, including the finitely many inactive ones, and decrease the distance. This proves the representation. The nearest-point inequality \((X-Y)^\top(Z-Y)\le0\) for every feasible \(Z\) follows by differentiating the squared distance from \(X\) along the segment from \(Y\) to \(Z\).

Normalize the coefficients to sum to one and call the combined normal \(b\). Activity then gives
\[
              \|b\|\,\|X-Y\|\le
                \max_i[n_i^\top X-h_i]_+ .
\]
For the present natural lists, every such normalized combination of at most \(s\) independent normals has length bounded away from zero. All normals except potentially the last type in (12) belong to a fixed finite set of geometric and coordinate directions. At a given time there is at most one last type. If it appears, at most \(s-1\) other rows occur. Each involves at most one \(v\)-coordinate. In some \(v\)-pair only the last type contributes. Its unit projection on that pair has length bounded below by a positive constant, since the raw component has length \(1/\sqrt2\) and the full raw norm is bounded above. On any sequence with combined normals tending to zero, its coefficient must then tend to zero. After a subsequence the remaining independent fixed rows would carry coefficients with sum tending to one and combined normal tending to zero. Compactness of their coefficient simplex and independence exclude this. The same argument with only the fixed rows handles the case without the last type. This proves the claimed whole-plane estimate. Section 7.5 explains the difference for the list of all supporting rows.

### 4.5. Exact refinements on the centre sets and on the interval

First work on \(S_d\) in its relative topology. Let \(P_d\) be the product using the base block together with the auxiliary coordinates introduced by depth \(d\). Thus \(P_1\) is the base simplex, the steps \(1\to2,\ldots,\ell-2\to\ell-1\) add one pair each, and \(\ell-1\to\ell\) adds the \(s\) final pairs. Use the field \(U_d\) on \(S_d\) with value \(P_d\) at nonleaves and the single cut \(L_w\le0\) in \(P_d\) at a length-\(d\) leaf. In particular \(F_0|_{S_\ell}=U_\ell\).

Consider one step, writing \(U=U_d,\ U^+=U_{d+1}\). Write \(\pi\) for deletion of the newest pairs and \(\iota\) for setting their signed coordinates to zero, hence inserting \((2,2)\) in each physical pair. These maps are respectively nonexpansive and isometric on the relevant products, and \(\pi\iota\) is the identity. For every integer \(a\ge0\) and every old time \(u\in S_d\),
\[
 \boxed{\begin{aligned}
       \pi\big((\mathcal R^{a+1}U^+)(u)\big)&=(\mathcal R^a U)(u),\\
       \iota\big((\mathcal R^a U)(u)\big)&\subseteq(\mathcal R^{a+1}U^+)(u).
 \end{aligned}}                                                       \tag{13}
\]
Here \(a\) is a round index, separate from the allowance \(a(t)\).

For \(a=0\) at an old leaf \(t_w\), all child types occur arbitrarily close. Their individual cuts are fixed for this parent. Membership in the first refinement requires every one of them and conversely their intersection works throughout a neighbourhood in \(S_{d+1}\). Summing (11) or (12) forces \(\eta_w L_w\le0\). Conversely \(L_w\le0\) suffices with all new coordinates zero. This gives (13). Other values of the new coordinates can also survive at an old leaf, so the second assertion is an inclusion.

At an older time \(u\in S_{d-1}\), the first refinement is exactly \(\iota(P_d)\). Indeed, parents of length \(d\) approach \(u\), and one can approach via new children of each type. Parent widths tend to zero. In the limit each new signed coordinate is nonpositive and their sum is nonnegative, forcing all of them to vanish. For the converse fix any old point. At old times and on coordinate cuts use zero new coordinates. For a last-type child of a parent \(w\), put \(\eta_w[L_w]_+\) in the first new coordinate and zero in the rest, with \(L_w\) evaluated at the fixed old point. This lies in the new box, satisfies the tilted cut and tends to zero along any such approach. No fixed parent of length \(d\) has children accumulating at \(u\). This proves the assertion along all sequences, including those alternating between different types.

Suppose (13) holds at round index \(a\). For a point of \(\mathcal R^{a+2}U^+\) at an old time, restrict the test to nearby old times and project the approximants. The first equality at index \(a\) and nonexpansiveness give membership of its projection in \(\mathcal R^{a+1}U\). Conversely a point of \(\mathcal R^{a+1}U\) embeds into \(\mathcal R^{a+1}U^+\) by nesting and (13). Its approximants from \(\mathcal R^aU\) at nearby old times embed into \(\mathcal R^{a+1}U^+\) there. Along new leaves the test is already secured by membership in the first refinement of \(U^+\), since those leaves are isolated and their values never change. This proves the embedding assertion at the next index. Projecting the embedding gives the missing reverse inclusion for the first equality. This completes the induction.

At the root the new coordinates must be zero from the first round of each step onwards, by the older-time argument. Thus there we have equality with the embedded set at every positive round in (13). For \(U_1\) the root initially has the whole base simplex. Its first refinement imposes both recurring cuts (10), and those points persist by constant selections. It follows by successive applications of (13) that at the root of \(U_\ell\),

* through round \(\ell-1\) the projection onto the base is the full simplex,
* at round \(i\), \(1\le i\le\ell-1\), all \(v\) and the last \(i-1\) coordinates of \(y\) vanish, with the other coordinates free in their product,
* at round \(\ell\) all auxiliaries vanish and both cuts (10) hold.

We verify the passage to \(T\) explicitly. Inside a leaf tent the cut is fixed and persists. At **each endpoint** the initial fibre is all of \(P\), since the tent height is zero. The first refinement imposes the adjacent cut by approach from inside. The cut then persists, since one can use the same point on both sides. A small neighbourhood of a fixed closed leaf interval meets no other leaf interval, by separation at each of the finitely many levels of that word. In an open gap the product persists.

At any \(u\in S_{\ell-1}\), points approaching \(u\) in closed leaf intervals have the corresponding centres tending to \(u\). Indeed no fixed closed leaf interval contains \(u\), and the lengths of distinct disjoint intervals tend to zero. We claim
\[
                 F_a|_{S_\ell}=\mathcal R^a U_\ell\qquad(a\ge0).
\]
The initial identity was noted above. At the induction step restriction gives one inclusion. To prove the other, leaf centres are already settled. At an old time the restricted test handles approaching centres and all other times in \(S_\ell\). For an approach by closed leaf intervals use the approximants from their centres. They satisfy the corresponding cut and therefore work at the approaching times, including endpoints even in round zero. In open gaps the point itself works. Splitting any sequence into these types proves the full test. This establishes the claim and transfers the root calculation to \(T\).

Finally at any nonroot time there is a neighbourhood on which one constant point meets the linear constraints and all original balls. In the closure of a first-letter interval use \(X(w^{(3-i)},0,0)\) for its base cut \(i\). The descendant rule gives every budget in that interval and the neighbouring gaps are unrestricted. Distinct first-letter intervals can accumulate only at the root. At any other time off their closures, away from the root, a neighbourhood is unrestricted. A local constant selection survives every refinement locally by induction, using relative open neighbourhoods. This proves the claimed ball tests at every nonroot time.

### 4.6. The exact price, deletion of a label and the joint dimension

At the root through round \(\ell-1\), use either base witness and zero auxiliary coordinates. At round \(\ell\) the two cuts exclude simultaneous membership in all original balls by §4.1. Thus \(\ell\) is the first empty round with the original balls, using §3.1 through this round. The exact price is
\[
 \boxed{\displaystyle
  \Delta=\sqrt{n(n-1)+\frac{2}{nq}+\frac4q}
                       -\sqrt{n(n-1)-1}>0 .}                          \tag{14}
\]
Indeed (10) gives \(\sum_{j=3}^n x_j\le-2/n\) and hence \(\min_{j\ge3}x_j\le-2/(nq)\). By the sum of squares bound on the last \(q\) coordinates,
\[
              \|x\|^2\ge2/n^2+4/(n^2q)=2/(nq).
\]
Both inequalities become equalities at
\[
           x^*_1=x^*_2=1/n,\qquad x^*_j=-2/(nq)\quad(3\le j\le n).
\]
This is a feasible base vector. In (9) the largest distance uses the least \(x_j\) among the labels. The preceding bounds give (14) as a lower bound for every path at the root. The constant path \(X(x^*,0,0)\) attains it by the descendant rule. Hence \(\Delta_{\ell-1}=0\) and \(\Delta_\ell=\Delta\), so \(\ell_*=\ell\). Dropping any ball \(j\) gives the constant path \(X(w^{(j)},0,0)\) of price zero for the remaining labels. Consequently \(q_*=q\) and \(q_*+\ell_*=k-s+1\).

For \(1\le i\le\ell-1\) the root calculation gives
\[
        \dim\operatorname{aff}F_i(t_\varnothing)
               =(n-1)+(\ell-i-1)=k-s-i+1 .
\]
There is a loss at the next round, by removal of another free coordinate or by the base cuts. Hence some limit is effective. Its joint dimension with the fibre is at least the displayed value and at most that value by (4). Thus equality holds also for the joint dimension, including (1). This completes Theorem 6. \(\square\)

For instance \(s=2,\ q=1,\ \ell=2\) gives \(k=4,\ n=3\). Here \(R^2=5\), the one-cut witness has squared distance \(14/3\), and the final squared distance is \(32/3\). The second round first detects the price \(\sqrt{32/3}-\sqrt5\).

## 5. The two depth bounds and their endpoints

### 5.1. Positive price at the first round

For \(k\ge2\) and \(k-s\ge2\) take \(q=1\), \(\ell=k-s\) in Theorem 6. This proves necessity of all \(k-s\) rounds in (5). It includes \(k=3,\ s=1,\ q=1,\ \ell=2\). We give a separate family for first-round sharpness, valid also when \(k-s\le1\).

Put \(n=k+1,\ q=k-1\). Keep the simplex and balls of §4.1 and omit all auxiliary pairs. Use the root and the first-letter children of §4.2, placing tents directly on these child intervals. Use the two base forms in alternation and the cost rule of §4.3. The two original minima of the forms \(1/n-x_i\) are \(1/n-(n-1)<0\), so the allowances are nonnegative. The same zero-auxiliary formulas for \(w^{(3-i)}\) and \(x^*\) prove pointwise feasibility and give a linear selection. The endpoint argument of §4.5 applies. At the root the two cuts first occur together in round one. Formula (14), now with \(n=k+1\), follows by the same two bounds and the same constant attaining point. Before the first round the price is zero. Deleting a label again reduces the price to zero.

Every possible cut and the geometric simplex have a common relative interior point satisfying both rows strictly. For example take \(x_1=x_2=1/n+1/(12n)\) and distribute the negative of their sum equally among the \(q\) remaining coordinates. Even at \(n=3\) those entries exceed \(-1\). A small relative ball about this point lies in every geometric and budget cut, including every actual initial limit. The mixing estimate of §4.4 gives \((H_s)\) for all \(s\le k\) on \(F_0\), also for the support and whole-set conventions. The natural row list uses finitely many fixed normals, so the independent-active-normal proof there gives a whole-plane bound. In particular the first round can require \(k-1\) balls even under \((H_k)\). This explains the qualification \(\ell_*\ge2\) in (8).

Together these examples establish the sharp worst-case price depth
\[
           m(k,s)=\max\{1,k-s\}\qquad(k\ge2,\ 1\le s\le k).
\]

### 5.2. A single base cut for sharp linear stabilization

For \(k>s\), write \(b_{\rm lin}=k-s+1\ge2\). Use a two-coordinate base block \(n=2,\ x_1+x_2=0,\ x_1\in[-1,1]\). Give every first letter the same cut \(x_1\ge1/2\). Add \(b_{\rm lin}-2\) ordinary \(y\)-coordinates and the final \(s\) coordinates of \(v\), each in a physical pair as before. The kernel dimension is \(1+(b_{\rm lin}-2)+s=k\). Take one ball with centre \(X(0,0,0)\) and radius \(1+\sqrt{2+8(k-1)}\), containing the full product strictly. The constant point \(x=(1/2,-1/2)\) with auxiliaries zero gives a selection satisfying all budgets and the ball.

Use the same times and the forms (11)–(12), now with
\[
                    \eta_w=h_w/(144s),\qquad\alpha=1/(24s).
\]
The bound before the final level is \(|L_w|\le3\). It holds at the base by \(|1/2-x_1|\le3/2\), and is preserved since \(2+3/(576s)<3\). Thus \(\eta_w|L_w|\le1/(192s)=\alpha/8\). Each leaf form again has negative minimum, and the physical cost conversion and continuity proof apply. For the strict witnesses take \(x=0,\ y=0\) and use the two choices of \(v\) in §4.4. They stay uniformly in the geometric interior, with raw row slack at least \(7\alpha/8\). The common-ball argument proves \((H_s)\), and the same missing-coordinate proof gives the whole-plane estimate for the natural rows.

For clarity, the first-level field at the root has only one restriction after its first refinement because every child carries that cut. Both inclusions in (13) use only recurrence of the types in the new coordinates and the bound tending to zero at older centres, so they hold unchanged. The endpoint calculation is identical. Thus at the root in round \(b_{\rm lin}-1\) the entire base segment with zero auxiliaries remains, and in round \(b_{\rm lin}\) it is reduced to \(1/2\le x_1\le1\). The linear field cannot stabilize sooner. Theorem 2 shows it stabilizes exactly there. At every \(1\le i\le k-s\) the root has affine dimension \(k-s-i+1\) and loses points at the next round. The upper bounds (1) and (4) are therefore attained at every positive right-hand side, down to joint dimension one. Here the ball is redundant and the price is zero. This is a different sharpness assertion from that of Theorem 6.

### 5.3. The remaining dimensions

For \(s=k\) the stable round is at most one. To realize a strict first loss for any \(k\ge1\), take \(k\) nonnegative pairs \((1+z_i,1-z_i)\) of sum two, one strictly redundant ball containing the product and a single tent on an interior subinterval. Charge its height times the first coordinate \(1+z_1\) and take allowance equal to the height. The original minimum is zero. The open tent requires \(z_1\le0\) and elsewhere the budget is automatic. At either endpoint the first refinement removes \(z_1>0\). All rows and all actual limits have a common relative ball about \(z_1=-1/2,\ z_i=0\) for \(i>1\), giving every required bounded-domain repair estimate. The constant central point supplies a selection. This realizes the stabilization bound for \(s=k\), where (1) has no effective limit.

For \(k=1\) the linear fibres and their limits at a fixed \(t\) all lie on the same affine line \(L_t\). Each initial limit meets the original ball family by pointwise feasibility. Choose \(X\in F_0(t)\cap K(t)\) and apply the first entry argument of §3.1 to \([p_0(t),X]\) and the initial limits. Then \(F_1(t)\cap K(t)\ne\varnothing\) everywhere. Stability of \(F_1\) follows from (1) with \(s=1\), which is automatic. Interchange and the selection proof give \(\Delta=0\). Thus there is no positive-price example in dimension one. For \(k=0\) the equality fibre is a singleton and the standing assumptions already give a path in the balls. There is no positive \(s\le k\) in that case.

## 6. The evaluation domain and the role of geometric constraints

### 6.1. Repair near a chosen selection can miss the price

Use the natural individual row list in §4 with **one** final coordinate, \(q=2,\ \ell=2,\ n=4,\ k=4\). We ask what happens if a repair estimate for **three** rows is required only near one particular selection. Take the constant linear selection
\[
              x=(3/8,3/8,-3/8,-3/8),\qquad v=0 .
\]
It satisfies both base cuts and therefore every leaf budget. Throughout the relative closed ball of physical radius \(1/16\) about it, all geometric coordinates are strictly positive and
\[
                     1/4-x_i\le-1/16,\qquad i=1,2 .
\]
At a nontrivial cluster the possible budget rows are \(v\le0\) and \(v\ge\eta_w(1/4-x_i)\). At the root the limiting lower bound is zero. When both rows are selected, hold \(x\) fixed and clamp \(v\) to the interval between these bounds. With a single row clamp only to its side, and with no row leave \(v\) alone. The correction stays between the old \(v\) and zero and preserves all geometric inequalities. Its physical length is \(\sqrt2\) times the largest selected raw violation. The projected norms of the two raw normals are \(1/\sqrt2\) and \(\sqrt{1/2+3\eta_w^2/4}\), both at most one. Thus even arbitrary subsystems of the natural rows admit a uniform estimate on this neighbourhood. This includes points of \(F_0(u)\) in the neighbourhood at every time.

Nevertheless (14) gives
\[
           \Delta_1=0,\qquad \Delta_2=\sqrt{57/4}-\sqrt{11}>0 .
\]
The predicted price depth for \((k,s)=(4,3)\) would be one. The full-domain estimate fails already at \(x=0,\ v=0\) at first-letter centres \(t_w\to t_\varnothing\). These points lie in the unrestricted \(F_0(t_w)\). Their maximum normalized violation of the two rows tends to zero with \(\eta_w\), but the simultaneous cuts imply \(x_i\ge1/4\), requiring a displacement of at least \(1/4\). Thus boundedness alone does not supply repair, and a tube about a chosen path is too small for Theorem 1.

### 6.2. A single fixed geometric row

Consider a different hypothesis, **budget-only repair**. For each \(u\), select some of the ordinary limiting budget half-spaces \(H_i(u)\) of §1.3. Estimate distance to their intersection in \(L_u\) using only the maximum of the individual distances to those half-spaces. Geometric constraints do not enter that target intersection or the individual distances. The evaluation point may still be required to belong to \(F_0(u)\).

For every \(k\ge4\) use the family of §4 with \(q=1,\ \ell=k-2\) and a final block of size two. Use the same \(\eta_w,\alpha\) with block size two. Move \(v_1\le0\) to a fixed additional geometric row, for instance the row bounding the first entry of its physical pair by two. Cycle through just two kinds of leaf budgets,
\[
             \boxed{v_2\le0,\qquad
                         -v_1-v_2+\eta_w L_w\le0.}                   \tag{15}
\]
Keep all earlier levels. Both types recur infinitely at each last parent. Compute the original optimum before imposing \(v_1\le0\), so the cost rule of §4.3 gives the same zero optimum and the indicated budgets. The first-letter and constant selections with new coordinates zero still work.

The budget rows alone admit the simultaneous strict choice \((v_1,v_2)=(2\alpha,-\alpha)\) at any old point, since \(\eta_w|L_w|\le\alpha/8\). This choice violates the extra geometric row. In physical coordinates the inner product of the two unit normals is at least \(-1/\sqrt2\). Indeed the raw product is \(-1/2\), the first norm is \(1/\sqrt2\), and the second norm is at least one. This holds also for the limiting pair at older centres. For two nonopposite unit normals \(n_1,n_2\), if \(e\) is the larger positive violation, the correction
\[
                    -e(n_1+n_2)/(1+n_1^\top n_2)
\]
decreases both scalar products by \(e\) and has length \(e\sqrt{2/(1+n_1^\top n_2)}\). Single rows require only their own violation. The list has at most these two distinct budget rows at each time. Thus every budget-only subsystem, even the whole list, admits a common bound on the full equality plane.

With the geometric row imposed, individual strict witnesses use \(x=w^{(1)},\ y=0\) and respectively
\[
                        (-\alpha,-\alpha),\qquad(-\alpha,2\alpha).
\]
Both satisfy the fixed row strictly, meet the ball with uniform margin by the norm estimate in §4.4 and have uniform slack for their respective budgets. The ordinary cuts are therefore genuine whole limits, and the separate condition (S) holds. But all three inequalities together require \(L_w\le0\), with zero embedding providing the converse on the old coordinates. At older times the limiting rows give \(v_1\le0,\ v_2\le0,\ v_1+v_2\ge0\), forcing both coordinates to vanish. To approximate a point on a single tilted child, put \(v_1=0,\ v_2=\eta_w[L_w]_+\). This tends to zero as required and respects the fixed row. All other children allow zero. Thus the two initial assertions behind (13) hold with the modified geometry. The induction on old times uses the same projection and embedding, the new leaves stay isolated, and the interval endpoint argument is unchanged with the fixed row in every fibre. The root reaches the same pair of base cuts, and (9) and the constant path still give (14). This proves
\[
                              \boxed{\ell_*=k-2.}                    \tag{16}
\]
In particular for \(k=5\) the third round is necessary even with uniform repair of all the budget half-spaces.

There is a direct test of the missing estimate. Take last parents with \(h_w\to0\). For \(\ell=2\) use \(x=0\), so \(L_w=1/n>0\). For \(\ell>2\) choose parents carrying \(L_w=y_{\ell-2}\) and set that coordinate to 1 and the other old coordinates to zero. Such parents exist with widths tending to zero by the even-letter rule. In either case \(v=0\) belongs to \(F_0(t_w)\) together with this old point. The individual violations of the three normalized rows are \(O(\eta_w)\), whereas their intersection requires a fixed change of the old coordinate to meet \(L_w\le0\). Thus three-row repair including geometry fails. A test that always includes \(Q_{t_w}\) in the target for the two budget rows fails here as well. For the convention counting actual sets, the two cuts \(Q_{t_w}\cap H_i(t_w)\) are individually close because the first contains the point and the second admits the small \(v_2\)-correction above. Their intersection is far away. This also separates the two counting conventions.

### 6.3. What a budget-only estimate for pairs does imply

**Theorem 7.** Suppose \(k\ge2\). For any two ordinary limiting budget half-spaces at the same time, assume uniform repair on the whole \(F_0\) of that time, with only these half-spaces in the distance to the intersection. The uniform sequential version in §1.4 suffices. Then (1) holds with \(s=2\). The conclusions (4)–(8) with \(s=2\) follow. No individual strictness assumption on the limiting cuts is required here.

**Proof.** At a time \(u\) form a preliminary family consisting of \(Q_u\) as one convex constraint and all \(H_i(u)\) for \(i\in\mathcal N_u\). Its intersection contains \(F_1(u)\). The possibility of a strict inclusion is the reason to keep track of the true limits separately.

Let \(B=\lim_j F_1(u_j)\in\mathcal H_1(t)\) be effective. Use \(W,e\) from §2.2 and suppose \(e\ge k-1\). Take a simplex in \(W\) with barycentre \(Z\notin B\) and direction space \(\Pi\) as there. Each vertex approaches **every** \(D\in\mathcal H_0(u_j)\) uniformly in \(D\). For each vertex use a nearest approximant in \(F_0(u_j)\). Two budget half-spaces can be met with a further uniformly vanishing error by the hypothesis. For \(Q_{u_j}\) and one budget half-space the intersection already contains a corresponding actual limit, so the original approximation applies directly. It also suffices for single constraints. All these assertions use a common bound for the finitely many vertices.

Fix \(\Lambda_j=\{Y\in L_{u_j}:\pi_\Pi Y=\pi_\Pi Z\}\). Its dimension is at most one. As in (3), the pair intersections meet this space within one common closed ball of radius tending to zero about \(Z\). The Helly and compactness argument now gives \(Z_j\in\Lambda_j\) satisfying the entire preliminary family, with \(Z_j\to Z\).

Consider any actual limit \(D\subsetneq C_i(u_j)\) for any defining pair \(i\). By §1.3 the **whole** ordinary cut lies in the plane
\[
         M_{ij}=\{Y\in L_{u_j}: n_i^\top Y=h_i(u_j)\}.
\]
In particular \(Z_j\in M_{ij}\), since it satisfies both the geometric constraint and that budget. Approximate the simplex vertices in \(D\subseteq M_{ij}\). For large \(j\), uniformly over all such choices, their projection to \(\Pi\) has dimension \(e\) and contains \(\pi_\Pi Z\) in its interior. If \(e=k\) this is impossible in a \((k-1)\)-plane, so there are no such \(D\). If \(e=k-1\), the projection of \(M_{ij}\) has rank \(k-1\), hence \(M_{ij}\cap\Lambda_j\) consists of exactly one point. The simplex in \(D\) contains a point of this intersection. It must be \(Z_j\).

The argument applies separately to each \(D\), even for distinct supporting planes and for multiple actual limits of the same normalized pair. All remaining limits are ordinary cuts or \(Q_{u_j}\), already satisfied. Thus \(Z_j\in F_1(u_j)\), forcing \(Z\in B\). This proves the bound \(e\le k-2\). The proofs of Theorems 2–5 use only this first bound and the basic field assumptions from this point on. \(\square\)

For example, a common lower bound \(1+n_i^\top n_l\ge\gamma>0\) for nonparallel pairs suffices by the correction in §6.2. Rows in the same direction reduce to the stricter one. For opposite directions the band is nonempty because it contains \(p_0(u)\), and clamping the common scalar coordinate costs exactly the maximum positive violation. Section 6.2 shows that for \(k\ge4\) even testing all budget rows in this way cannot in general improve the depth \(k-2\).

## 7. Tests at a candidate point without a uniform estimate

### 7.1. Approximation by small subsystems

Keep the representation in §1.4, for now without \((H_s)\). For \(1\le s\le k\) define
\[
\begin{aligned}
 d_s(X,u)&=\sup_{\substack{J\subseteq\mathscr A(u)\\ |J|\le s}}
      \operatorname{dist}\left(X,\bigcap_{C\in J}C\right),\\
 T_2^{(s)}(t)&=\{X\in F_1(t):d_s(X,u)\longrightarrow0
                                          \text{ as }u\to t\}.
\end{aligned}
\]
The empty intersection is \(L_u\). All these distances are bounded by \(\|X-p_0(u)\|\). The functions \(d_s(\cdot,u)\) are convex and 1-Lipschitz, so the test defines a compact convex set. We have
\[
        p_0(t)\in F_2(t)\subseteq T_2^{(s)}(t)\subseteq F_1(t)
\]
since membership in \(F_2(t)\) gives approximation by points satisfying the full family. For \(s=1\) the last inclusion is equality by the individual approximation in §2.2. Under \((H_s)\) equality with \(F_1(t)\) holds for that \(s\) as well, by the argument for (2) applied along every sequence \(u_j\to t\).

We give two exact descriptions by extra half-spaces. In both descriptions start at \(X\in F_1(t)\). For any \(u_j\to t\) take \(X_j\in F_0(u_j)\) tending to \(X\), which is possible by the definition of \(F_1\). We have
\[
       e_j=\sup_{C\in\mathscr A(u_j)}\operatorname{dist}(X_j,C)\to0
\]
by §2.2, whether or not \(F_1(u_j)\) itself converges. The distinction between the two descriptions concerns how many constraints may be selected and where their supporting rows come from.

### 7.2. Individual half-spaces

For each \(j\) choose at most \(s\) rows from the list at the **same** \(u_j\). Use the offsets in the moving equality plane from §1.4, with that time's single right-hand side. Write these rows as \(n_{ij}^\top Y\le h_{ij}\), with unit normals in \(E\). Using positive weights \(\lambda_{ij}\) of sum one for each \(j\), form
\[
           w_j=\sum_i\lambda_{ij}n_{ij},\qquad
           b_j=\sum_i\lambda_{ij}h_{ij}.
\]
Use at least one row. For every such sequence with
\[
        0<\|w_j\|\to0,\qquad
        \frac{w_j}{\|w_j\|}\to w,\qquad
        \frac{b_j}{\|w_j\|}\to b\in\mathbb R
\]
impose the additional inequality \(w^\top X\le b\). Sequences of times may be constant. The coefficients, rows and even the number of rows may vary along the sequence. Normal and offset must use the same weights. A combined normal that is exactly zero at an index yields only a scalar inequality, valid at the common point \(p_0(u_j)\). Such an index cannot be used for division. If the family of additional inequalities is empty, the test simply retains \(F_1(t)\).

**Claim.** The intersection of \(F_1(t)\) with all these additional half-spaces is \(T_2^{(s)}(t)\) for the individual row convention.

**Proof.** If \(X\) passes the subsystem test, there are points tending to \(X\) satisfying all chosen rows at the respective times. Multiply the rows by their weights, sum, divide by the positive norm, and take the limit. This gives the claimed inequality.

Conversely, if the test fails, after a subsequence there are subsystems for which \(X_j\) has distance at least \(\epsilon>0\) from the intersection. The small displacement from \(X\) to \(X_j\) is absorbed by reducing the positive lower bound. The empty subsystem cannot witness failure. Let \(Y_j\) be the projection of \(X_j\) onto the intersection in \(L_{u_j}\). By the finite active cone argument of §4.4,
\[
          X_j-Y_j=\sum_i\mu_{ij}n_{ij},\qquad \mu_{ij}>0
\]
using only active rows, after omitting zero coefficients. Divide by the coefficient sum to obtain the weights above. Then \(w_j\) is nonzero, parallel to \(X_j-Y_j\) with positive proportionality, and
\[
      b_j=w_j^\top Y_j,\qquad
      w_j^\top X_j-b_j=\|w_j\|\,\|X_j-Y_j\|\le e_j.
\]
Here a positive violation is distance to its row because the point is in the correct equality plane and the normal has unit length. It follows that \(\|w_j\|\to0\). The \(Y_j\) stay bounded by comparison with \(p_0(u_j)\), so the normalized offsets are bounded. A convergent subsequence of normalized normals and offsets gives an additional inequality that \(X\) violates by at least \(\epsilon\). This proves the claim. \(\square\)

### 7.3. Whole closed convex sets

Now choose at each \(u_j\) a subsystem of \(r_j\le s\) distinct nonempty closed convex sets from the list in §1.4. Count each selected set once. From each one take **one** supporting half-space in \(L_{u_j}\), allowing all choices. Its unit normal lies in \(E\), and its offset is the maximum scalar product on the set, finite and attained for the support used. A set that supplies no nonzero support can be omitted. For the list of actual limits, keep all the different limits even if they correspond to the same normalized budget pair. Apply the combination and limit rule of §7.2 to these supports.

**Claim.** With this rule the additional inequalities cut \(F_1(t)\) down exactly to \(T_2^{(s)}(t)\) for the whole-set convention.

A projection onto an intersection of general closed convex sets need not have a residual in the sum of their normal cones at the projection. For example, two unit disks centred at \((-1,0)\) and \((1,0)\) meet only at the origin. Their normal cones there sum to a horizontal line, while the projection of \((0,1)\) onto the intersection has vertical residual. We give a proof using squared distances that works also in this situation.

**Proof.** A common approximant in the selected sets satisfies the selected supports, which proves necessity. For sufficiency suppose the subsystem test fails and retain a subsequence with distance at least \(\epsilon>0\) from \(X_j\) to the selected intersection, as in §7.2. Fix \(j\) for the moment, denote the selected sets by \(C_1,\ldots,C_r\), their intersection by \(C_*\), and the projection of \(X_j\) onto \(C_*\) by \(Y_*\). For each positive integer \(m\) minimize on \(L_{u_j}\)
\[
       \Psi_m(Y)=\tfrac12\|Y-X_j\|^2+
                       \tfrac m2\sum_{i=1}^r\operatorname{dist}(Y,C_i)^2 .
\]
The continuous objective tends to infinity with \(\|Y\|\) and is strictly convex, since distance is nonnegative convex and squaring preserves convexity on nonnegative arguments. There is a unique minimizer \(Y_m\). Comparison with \(Y_*\) gives
\[
  \|Y_m-X_j\|^2+m\sum_i\operatorname{dist}(Y_m,C_i)^2
                                  \le\|Y_*-X_j\|^2 .
\]
The sequence is bounded, every cluster point lies in \(C_*\), and every such point minimizes distance to \(X_j\) there. Thus \(Y_m\to Y_*\). For each \(j\) choose \(m=m_j\) large enough that \(\|X_j-Y_m\|\ge\epsilon/2\). This use of convergence is for a fixed subsystem at a fixed time. No uniform rate in \(j\) is needed.

For completeness, let \(P_C\) denote nearest-point projection on a nonempty closed convex set in the plane. The nearest-point inequalities at \(P_CY\) and \(P_CZ\) add to give
\[
        \|P_CY-P_CZ\|^2\le (P_CY-P_CZ)^\top(Y-Z).
\]
Thus \(P_C\) is nonexpansive. Write \(f_C(Y)=\operatorname{dist}(Y,C)^2/2\). Comparing at \(Y+V\) with the trial point \(P_CY\) gives an upper bound
\[
       f_C(Y+V)-f_C(Y)\le (Y-P_CY)^\top V+\tfrac12\|V\|^2 .
\]
Reversing the comparison gives a lower bound
\((Y+V-P_C(Y+V))^\top V-\|V\|^2/2\), which differs from the linear term by \(O(\|V\|^2)\) by nonexpansiveness. Consequently \(\nabla f_C(Y)=Y-P_CY\) in the equality plane. The stationary equation for \(Y=Y_{m_j}\) is
\[
                 X_j-Y=m_j\sum_i(Y-P_{C_i}Y).
\]

Omit terms with \(d_i=\|Y-P_{C_i}Y\|=0\). At least one remains. For each remaining term the nearest-point inequality supplies a supporting row
\[
           n_i=(Y-P_{C_i}Y)/d_i,\qquad h_i=n_i^\top P_{C_i}Y.
\]
Use \(\lambda_i=d_i/\sum_l d_l\) on these terms. With the combined \(w_j,b_j\) of §7.2, stationarity gives \(w_j=(X_j-Y)/(m_j\sum_l d_l)\ne0\). Since \(n_i^\top Y-h_i=d_i\), we have
\[
       w_j^\top X_j-b_j
       =\|w_j\|\,\|X_j-Y\|+\sum_i\lambda_i d_i\le e_j .
\]
The last inequality holds because each selected set lies inside its support. Thus \(\|w_j\|\to0\). For \(\widehat w_j=w_j/\|w_j\|\), the normalized offsets satisfy
\[
        \widehat w_j^\top p_0(u_j)\le b_j/\|w_j\|
                        \le\widehat w_j^\top X_j-\epsilon/2 .
\]
The first bound uses the common point of the selected sets. These finite bounds yield a subsequential limiting inequality violated by \(X\) by at least \(\epsilon/2\). We have used at most one support per counted set at every time. This proves sufficiency without any constraint qualification. \(\square\)

### 7.4. The remaining dimension and the price

**Theorem 8.** For either counting convention, with only the standing assumptions of §1 and the representation conditions, one has
\[
 \boxed{\begin{aligned}
 &B\in\mathcal H_1(t),\qquad X\in T_2^{(s)}(t)\setminus B\\
 &\qquad\Longrightarrow\quad
 \dim\operatorname{aff}(\{X\}\cup B)
 \le\dim\operatorname{aff}(T_2^{(s)}(t)\cup B)\le k-s .
 \end{aligned}}                                                       \tag{17}
\]
For \(k\ge3\), under \((H_{k-2})\), the test with one additional constraint per subsystem gives
\[
 \boxed{\displaystyle
      \Delta=\Delta_2
        =\sup_{t\in T}\left[\min_{X\in T_2^{(k-1)}(t)}g(t,X)\right]_+.} \tag{18}
\]
The same formula holds if the hypothesis \((H_{k-2})\) is replaced by the estimate (1) with right-hand side two. Each fibre minimum is attained, and there is a continuous path at the least enlargement.

**Proof.** Suppose \(F_1(u_j)\to B\). A point of \(T_2^{(s)}(t)\) approaches the intersections of all subsystems of size at most \(s\) at \(u_j\) uniformly, by definition. A point of \(B\) does as well, since \(F_1(u_j)\) lies in every such intersection. Convexity of distance therefore gives the same property for each point of
\(W=\operatorname{conv}(T_2^{(s)}(t)\cup B)\).

If the dimension \(e\) of \(W\) is at least \(k-s+1\), take a small \(e\)-simplex in \(\operatorname{relint}W\) with barycentre \(Z\) near \(X\) and outside \(B\). This is possible by relative interior approximation as in §2.2. For every subsystem take approximants of its vertices with a common error tending to zero. Their convex hull contains a point projecting onto the projection of \(Z\) in the direction space of \(W\), within the same error of \(Z\) by §2.1. The residual affine space has dimension \(k-e\). Intersect each constraint with that space and the common closed error ball. Every \(k-e+1\) or fewer constraints meet there. Finite Helly and compactness put a point of \(F_1(u_j)\) there as well. Its limit would give \(Z\in B\). This proves (17), including the joint estimate for the whole test set. In particular \(T_2^{(k)}(t)=F_2(t)\), since a missing point and \(p_0(t)\in B\) would force positive dimension.

For \(k\ge2\), take \(s=k-1\). At any fixed enlargement,
\[
 \left(\forall t,\ T_2^{(k-1)}(t)\cap K^\delta(t)\ne\varnothing\right)
 \quad\Longleftrightarrow\quad
 \left(\forall t,\ F_2(t)\cap K^\delta(t)\ne\varnothing\right).
\]
Indeed, the left side implies that \(F_1\) meets the balls at every time. Thus for fixed \(t\) each \(B\in\mathcal H_1(t)\) meets \(K^\delta(t)\) and contains \(p_0(t)\). For \(X\in T_2^{(k-1)}(t)\cap K^\delta(t)\), every member missing \(X\) is collinear with it by (17). The common first entry point lies in their full intersection \(F_2(t)\) and in the balls. The converse is inclusion. Both sides quantify over **all times**. This implication uses feasible points at approaching times and gives no separate equivalence at one prescribed time.

Under \((H_{k-2})\) the required depth in (6) is two. If only the bound by two in (1) is assumed, Theorem 2 propagates it and the proof of (6) still applies with \(m=2\). Thus either side of the last equivalence characterizes existence of a path at every \(\delta\ge0\). Compactness of the test sets gives minima. Taking the supremum of their nonnegative prices as the enlargement proves (18), with a continuous path at that value. \(\square\)

In dimension three \((H_1)\) holds automatically. In dimension four Theorem 7, in particular the angle condition at the end of §6.3, supplies the required dimension bound. The test here always uses the chosen exact representation of §1.4. Theorems about representations using only budget rows require the separate geometric analysis of the omitted constraints.

**Why the time quantifier matters.** As a check on the scope of (18), take §5.2 with \(k\ge3,\ s=k-1,\ b_{\rm lin}=2\). Change the redundant ball to a ball of radius \(1/4\) about \(X(0,0,0)\). Each single budget type still has a feasible point in the ball. The witnesses there have
\[
     2\|v\|^2\le 2(s^2+s-1)/(24s)^2\le1/144 .
\]
The linear data and their repair properties are unchanged. Thus \(T_2^{(k-1)}=F_1\), which includes the ball centre at the root. There \(F_2\) requires \(x_1\ge1/2\) and has distance \(1/\sqrt2\) from the centre. The constant point \(x=(1/2,-1/2),\,v=0\) realizes this distance everywhere, and every first-letter centre already requires it in \(F_1\) by the elimination in (13). The global price is \(1/\sqrt2-1/4\). At the root alone the two tests disagree at zero enlargement.

**How many extra inequalities can be needed?** Under the dimension bound by two, fix \(t,\delta\) such that \(F_1(t)\) meets the enlarged balls but \(T_2^{(k-1)}(t)\) fails to meet them. Then \(F_2(t)\subsetneq F_1(t)\), so some first-refinement limit is effective and \(\dim\operatorname{aff}F_1(t)\le2\). Treat \(F_1(t)\cap K^\delta(t)\) as one compact convex constraint in this affine hull. All the additional half-spaces from §7.2 or §7.3 contain \(p_0(t)\). A finite empty subfamily exists by compactness. It must use the compact constraint, so Helly leaves at most two additional inequalities. This count concerns failure of the augmented test at that time and enlargement. The small-ball example above shows why emptiness of \(F_2(t)\cap K^\delta(t)\) alone cannot justify this certificate.

To see sharpness for individual rows, use Theorem 6 with \(q=1,\ \ell=2,\ s=k-2\), \(k\ge3\). At each first-letter centre the \(s+1=k-1\) raw rows of (12) sum to \(\eta_w(1/n-x_i)\le0\). For normalized rows use weights proportional to the lengths of their projected raw normals, so that the sum of the normals and the sum of the offsets both recover the raw sums divided by the same total length. The total length stays bounded above and below, and the projection of the gradient of \(1/n-x_i\) is nonzero. As these centres approach the root, the combined norm is positive and tends to zero. The two subsequences yield exactly (10) on the root plane. Together they exclude the original ball, while \(F_1\) at the root admits the base witnesses.

For any **one** additional inequality, consider the sequence generating it. At each time in the sequence at least one of the two fixed points \(X(w^{(1)},0,0), X(w^{(2)},0,0)\) satisfies the entire first refinement. This holds by the subtree and gap arguments in §4.5 and by the root calculation. A subsequence fixes the same point, which therefore satisfies the limiting inequality and remains in the root fibre and ball. One inequality cannot certify this failure. The example also separates the number of additional inequalities from the number of summands in a single inequality. Subsystems of size \(k-2\) have uniform repair and supply no further restriction on \(F_1\) here.

### 7.5. Why all supports and unbounded test points require care

Fix one time \(u\), a nonempty compact convex set \(D\subset L_u\) and \(k\ge2\). Suppose every supporting half-space of \(D\) is listed as an individual row. Take orthonormal \(e,f\in E\), let \(0<\gamma<1\), and use
\[
       n_\pm=\gamma e\pm\sqrt{1-\gamma^2}\, f,\qquad
       h_\pm=\max_{Y\in D}n_\pm^\top Y.
\]
For \(X_R=o(u)+Re\in L_u\), the maximum of the two violations is \(\gamma R-\min(h_+,h_-)\) for large \(R\). Every common feasible point satisfies \(e^\top Y\le(h_++h_-)/(2\gamma)\). Thus the distance to the intersection is at least
\[
                         R-(h_++h_-)/(2\gamma).
\]
For each fixed \(\gamma\) the lower limit of the ratio of this distance to the maximum violation is at least \(1/\gamma\) as \(R\to\infty\). Letting \(\gamma\downarrow0\) precludes a uniform whole-plane bound for even two such supports. The offset \(o(u)\) places the ray in the moving equality plane. This observation concerns unbounded evaluation and separate counting of supporting rows. On a bounded region a common strict ball can give repair as in §4.4, while §6.1 shows that boundedness by itself is insufficient.

## 8. Comparison and scope

The following comparisons use the editions identified in Appendix B. The arguments above give the proofs for the hypotheses of this paper.

* **Dimension and witnesses.** [C] uses first loss with the balls and a dimension parameter that can be smaller than \(k\). With the ambient kernel bound, the later-round count there gives \(q+\ell\le k\) for the corresponding first-failure witness. Our \(s=1\) estimate recovers that count. Here effectiveness is defined on linear fibres. Repair eliminates \(s\) dimensions in the first joint bound, after which each further effective round removes at least one more dimension from the bound. The first-round witness still costs up to \(k-1\) labels.
* **Delayed cuts.** [G] supplies the simplex obstruction and a construction with successive accumulation levels. Its whole-interval realization includes a positive background away from the centre set. Here open leaf tents have zero allowance and cost at their endpoints. Those endpoint fibres acquire the adjacent cut in round one. The last step adds \(s\) coordinates together. Every \(s\) types retain a common strict point, and as the parent width tends to zero the limiting \(s+1\) directions are positively dependent. At a parent of positive width the sum of all \(s+1\) recovers the older restriction. Projection and zero embedding in (13) are both needed because new coordinates at an old leaf can have nonzero slack.
* **Cancellation and true limits.** [L] and [R] exhibit second-round coordinate restrictions from pairs of budgets. [K3] uses pairs at a common approaching time and the first point of entry into the balls. [K4] treats uniform separation from opposition, the price in round two, local loss in round three and combinations of up to three rows. In the natural representation, §7 uses the same normalization and the same rule of retaining the supports of every proper actual limit. When \(k=4\) the pair estimate in Theorem 7 yields the dimension bound by two, and (18) then uses at most three rows per combination. When \(k=3\), (18) uses at most two rows from an exact representation. The budget-only formulation in [K3] has its own cut hypotheses.
* **Scope of the tests.** The number \(s\) counts constraints in one fixed representation at one time. The common point of all linear tests and pointwise feasibility in the original balls play different roles. The former controls projections and permits comparisons of linear limits. The latter starts the ball tests at price zero. None of the depth formulas asserts equality of successive linear sets when only the global prices agree. Formula (18) is conditional on the stated dimension bound or a sufficient repair estimate. It supplies a description using all relevant sequences and support choices, without a finiteness assumption on their total number.

## Appendix A. Reproducible checks with rational data

These checks were made for this draft. They supplement the proofs, including the arguments added during the mathematical audit. The grids have their own counting convention. They are independent of the two earlier sets of arithmetic records. The table counts one entry per increment in the program, including repeated parameter values in different instances. It counts neither individual assertions nor distinct geometric configurations.

### A.1. Grid and interpretation

* Use physical distances in (9), with zero-based indices in the program. A mathematical base cut \(i=1,2\) has code index 0 or 1, so its witness has code index \(1-i_{\rm code}\). The first group checks \(3\le n\le10\), the deleted-label witnesses, the critical distances, and feasible perturbations of the minimizer with the two tested coordinates increased. Measurements of radius and norm use squares.
* The recursive group uses \(1\le s\le4,\ 2\le\ell\le5\). The values \(3\le n\le7\) give the price triples with \(q=n-2\). The value \(n=2\) uses the separate one-cut construction with \(\ell=b_{\rm lin}\). For parent forms, the first letter is 2 or 1 for the corresponding base cut, with only 2 in the one-cut case. Use all words in 1 and 2 for the intermediate letters. At the last step check all \(s+1\) leaf types at the attaining point, the subtree witness and a point with varying auxiliary coordinates. Sum the raw forms at the third point. The three tests of an isolated tilted repair per parent use its minimum, zero and its maximum. For the subset margins enumerate every proper subset, including the empty subset, at both extreme perturbation bounds and zero.
* In (15) test the three margin choices at both perturbation bounds and zero. For a separate check of the simultaneous system take the first letter \(1\le r\le12\) and all subsequent parent letters equal to 2. The raw parent values are \(0,\pm1/3\) at the base and \(0,\pm1\) on a last coordinate cut. Test 25 pairs of coordinates for each value. The squared norm of the old gradient is \(2/3\) for a base coordinate on the simplex and \(1/2\) for the signed coordinate of a physical pair. Dividing the squared positive parent violation by this norm squared gives a lower bound for squared displacement with all three rows. The last inequality of the loop also checks the budgets alone with \(v_1=2\eta L_0,\ v_2=-\eta L_0\).
* In the tube example displace the first three base coordinates and the pair variable in units of \(1/64\), balance the fourth coordinate, and keep the physical \(1/16\)-ball. Check both base indices, each at its first chosen parent width and in the zero-width limit, and all three nonempty budget subsets. In the projection calculation the original vertices in dimension \(d=k-1\) are \(-\mathbf1,e_1,\ldots,e_d\). Translate by \(\delta e_1\). The two hyperplanes have heights \(\delta(1\pm\sum p_i)\) at projected point \(p\). The indicated barycentric weights give projection zero and the same lift of height \(\delta\) on both planes.
* For the tangent disks in §7.3, take \(Y=(0,y)\) and choose \(X=(0,t)\) from the stationary equation. Each projected distance is \(d=\sqrt{1+y^2}-1\). The two weights are equal. The program checks the two feet, the support offsets and the identity with the extra distance term. Finally take the unit ball about \(o(u)\) in §7.5 and rational coordinates \((\gamma,\pm\beta)\) for unit normals. At \(R=2/\gamma\), the point \(o(u)+e/\gamma\) meets both rows at equality and realizes the lower bound on distance. The ratio is exactly \(1/\gamma\).

### A.2. Counts

| Program counter | Entries |
|---|---:|
| base margins | 240 |
| critical and first-round data | 8 |
| eliminations | 660 |
| large evaluation points | 40 |
| linear triples | 16 |
| mixed intersections | 144 |
| mixed margins | 36 |
| nearby base points | 576 |
| parent forms | 660 |
| penalty identities | 116 |
| physical cost evaluations | 6,930 |
| price triples | 80 |
| proper subsets | 4,032 |
| single tilted repairs | 1,980 |
| support lifts | 70 |
| tube clamps | 6,252 |
| **Total** | **21,840** |

### A.3. Complete check

Run the following Python 3 block with assertions enabled. It uses exact rational operations and requires only the standard library. It reads no files. Counter names and counts are printed in the order of the table.

```python
from fractions import Fraction as F
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions.")
counts = Counter()

def sq(v):
    return sum(t*t for t in v)

def dot(a, b):
    assert len(a) == len(b)
    return sum(x*y for x, y in zip(a, b))

def margin(n, j, x):
    # j is zero-based. Distances here use only the base block.
    dist2 = sq([1+x[i]-n*(i == j) for i in range(n)])
    assert dist2 == n*(n-1)+sq(x)-2*n*x[j]
    return n*(n-1)-1-dist2

def witness(n, i):
    return [F(1, n)-(h == i) for h in range(n)]

def minimizer(n):
    return [F(1, n)]*2 + [F(-2, n*(n-2))]*(n-2)

for n in range(3, 11):
    q = n-2
    for i in range(n):
        x = witness(n, i)
        assert sum(x) == 0 and min(x) > -1 and x[i] < F(1, n)
        if i < 2:
            assert x[1-i] == F(1, n)
        else:
            assert x[0] == x[1] == F(1, n)
        for j in range(2, n):
            if i != j:
                assert margin(n, j, x) == F(1, n)
                counts["base margins"] += 1
    x = minimizer(n)
    assert sum(x) == 0 and min(x) >= -1 and sq(x) == F(2, n*q)
    end = n*(n-1)+F(2, n*q)+F(4, q)
    assert all(margin(n, j, x) == n*(n-1)-1-end for j in range(2, n))
    if n in (3, 4):
        assert end == {3: F(32, 3), 4: F(57, 4)}[n]
    if n == 3:
        assert 5-margin(n, 2, witness(n, 1)) == F(14, 3)
    strict = [F(13, 12*n)]*2 + [F(-26, 12*n*q)]*q
    assert min(strict) > -1 and sum(strict) == 0 and strict[0] > F(1, n)
    counts["critical and first-round data"] += 1
    for a, b, c in product(range(4), range(4), range(-2, 3)):
        first = [F(12+a, 12*n), F(12+b, 12*n)]
        last = [-sum(first)/q]*q
        if q > 1:
            last[0] += F(c, 24*n)
            last[-1] -= F(c, 24*n)
        elif c:
            continue
        z = first+last
        if min(z) < -1:
            continue
        assert sum(z) == 0 and sq(z) >= F(2, n*q)
        assert n*(n-1)-1-min(margin(n, j, z) for j in range(2, n)) >= end
        counts["nearby base points"] += 1

def child(t, h, r):
    shift = h / 2**r
    u, w = t+shift, shift/8
    assert t < u-w < u+w < t+h
    assert t+9*shift/16 < u-w
    return u, w

def extrema(a, d, b):
    # Minimize and maximize on the simplex vertices and the pair endpoints.
    values = [len(a)*t-sum(a)+b for t in a]
    span = 2*sum(abs(t) for t in d)
    return min(values)-span, max(values)+span

def cost(a, d, b, x, z):
    n = len(a)
    assert len(x) == n and len(d) == len(z)
    assert min(x) >= -1 and sum(x) == 0 and all(abs(t) <= 2 for t in z)
    projected = [t-min(a) for t in a]
    pairs = [(max(t, 0), max(-t, 0)) for t in d]
    assert min(projected) == 0 and all(min(p) == 0 for p in pairs)
    lo = extrema(a, d, b)[0]
    assert lo < 0
    raw = dot(a, x)+dot(d, z)+b
    value = dot(projected, [1+t for t in x])
    value += sum(l*(2+t)+r*(2-t) for (l, r), t in zip(pairs, z))
    assert value == raw-lo and (value <= -lo) == (raw <= 0)
    counts["physical cost evaluations"] += 1
    return raw

for n, s, ell in product(range(2, 8), range(1, 5), range(2, 6)):
    linear = (n == 2)
    k = n-1+ell-2+s
    if linear:
        assert ell == k-s+1
        assert 2*F(s*s+s-1, (24*s)**2) <= F(1, 144)
        counts["linear triples"] += 1
    else:
        assert n-2+ell == k-s+1
        counts["price triples"] += 1
    cap = max(n, 3)
    alpha = F(1, 8*s*cap)
    scale = F(1, 16*s*cap*cap)
    # Largest absolute tilt, including the limiting zero tilt.
    for err in (-alpha/8, F(0), alpha/8):
        for mask in range((1 << (s+1))-1):
            v = [-alpha]*s
            if mask & (1 << s):
                r = next(i for i in range(s) if not mask & (1 << i))
                v[r] = s*alpha
            rows = v + [err-sum(v)]
            assert all(rows[i] <= -7*alpha/8 for i in range(s+1) if mask & (1 << i))
            assert 2*sq(v) <= F(1, 16*cap**2)
            if not linear:
                assert margin(n, 2, witness(n, 0)) > 2*sq(v)
            counts["proper subsets"] += 1
        if s == 2 and n == 3:
            a0 = alpha
            for p, h, mode in [(2*a0, -a0, 0), (-a0, -a0, 1), (-a0, 2*a0, 2)]:
                assert (p > 0) == (mode == 0)
                assert mode == 2 or h <= -a0
                assert mode == 1 or err-p-h <= -7*a0/8
                assert 2*sq([p, h]) < F(1, n)
                counts["mixed margins"] += 1
    for i in range(1 if linear else 2):
        for letters in product((1, 2), repeat=ell-2):
            t, h = child(F(1, 2), F(1, 4), 2-i)
            a = [-int(j == i) for j in range(n)]
            d, b = [], F(1, n)
            for r in letters:
                eta = h*scale
                t, h = child(t, h, r)
                old = eta if r == 1 else F(0)
                a = [old*u for u in a]
                d = [old*u for u in d]+[(-1 if r == 1 else 1)]
                b *= old
            lo, hi = extrema(a, d, b)
            eta = h*scale
            assert -cap <= lo < 0 < hi <= cap and eta*cap <= alpha/8
            counts["parent forms"] += 1
            x0 = [F(1, 2), F(-1, 2)] if linear else minimizer(n)
            x1 = x0 if linear else witness(n, 1-i)
            testx = [F(n-1)]+[F(-1)]*(n-1)
            z = [F((-1)**l*(l % 3)) for l in range(ell-2+s)]
            # All positive-coordinate leaves, then the tilted leaf.
            leaves = [([0]*n, [0]*len(d)+[int(l == r) for l in range(s)], 0)
                      for r in range(s)]
            leaves.append(([eta*u for u in a], [eta*u for u in d]+[-1]*s, eta*b))
            total = 0
            for aa, dd, bb in leaves:
                assert cost(aa, dd, bb, x0, [0]*len(z)) <= 0
                assert cost(aa, dd, bb, x1, [0]*len(z)) <= 0
                total += cost(aa, dd, bb, testx, z)
            parent = dot(a, testx)+dot(d, z[:len(d)])+b
            assert total == eta*parent
            counts["eliminations"] += 1
            for val in (lo, F(0), hi):
                correction = eta*max(F(0), val)
                assert correction <= alpha/8 and eta*val-correction <= 0
                assert (correction == 0) == (val <= 0)
                counts["single tilted repairs"] += 1

# All three mixed inequalities, keeping the geometry separate from the budgets.
for ell, r in product(range(2, 6), range(1, 13)):
    h = F(1, 2**(r+5))*F(1, 32)**(ell-2)
    eta = h/(16*2*3**2)
    # At the last parent use a base cut or a positive-coordinate y cut.
    slope2 = F(2, 3) if ell == 2 else F(1, 2)
    L0 = F(1, 3) if ell == 2 else F(1)
    tilt2 = 1+eta**2*slope2
    assert F(1, 4)/(F(1, 2)*tilt2) <= F(1, 2)
    bad2 = (eta*L0)**2/tilt2
    lower2 = L0**2/slope2
    assert 0 < bad2 < lower2 and 2*(eta*L0)**2 < lower2
    for L in (-L0, F(0), L0):
        meet = False
        for i, j in product(range(-2, 3), repeat=2):
            v1, v2 = i*eta*L0, j*eta*L0
            mixed = [v1, v2, eta*L-v1-v2]
            assert sum(mixed) == eta*L
            meet |= max(mixed) <= 0
        assert meet == (L <= 0)
        assert max(-eta*L0, eta*L-2*eta*L0+eta*L0) <= 0
        counts["mixed intersections"] += 1

# Tube in dimension four. Allow both lower and upper clamping, separately.
for a, b, c, d in product(range(-4, 5), repeat=4):
    if sq([a, b, c, a+b+c])+2*d*d > 16:
        continue
    x = [F(24+a, 64), F(24+b, 64), F(-24+c, 64), F(-24-a-b-c, 64)]
    assert min(x) > -1 and sum(x) == 0
    v = F(d, 64)
    for i in range(2):
        assert F(1, 4)-x[i] <= F(-1, 16)
        for eta in (F(0), F(1, 2**(15-i))):
            low = eta*(F(1, 4)-x[i])
            for mask in (1, 2, 3):
                w = min(v, 0) if mask & 1 else v
                if mask & 2:
                    w = max(w, low)
                assert min(v, 0) <= w <= max(v, 0)
                assert not mask & 1 or w <= 0
                assert not mask & 2 or w >= low
                pos = max(v, 0) if mask & 1 else 0
                neg = max(low-v, 0) if mask & 2 else 0
                normal2 = F(1, 2)+F(3, 4)*eta**2
                assert abs(w-v) == max(pos, neg)
                assert 2*(w-v)**2 <= 2*max(2*pos**2, neg**2/normal2)
                counts["tube clamps"] += 1

# A projected simplex must lift to the same point in each of two planes.
for k, level in product(range(2, 9), range(1, 6)):
    dim = k-1
    delta = F(1, k*2**(level+2))
    weights = [(1+delta)/k]*k
    weights[1] -= delta
    assert min(weights) > 0 and sum(weights) == 1
    vertices = [[-1]*dim]+[[int(i == j) for i in range(dim)] for j in range(dim)]
    for p in vertices:
        p[0] += delta
    for sign in (-1, 1):
        height = [delta*(1+sign*sum(p)) for p in vertices]
        assert all(dot(weights, c) == 0 for c in zip(*vertices))
        assert dot(weights, height) == delta
        counts["support lifts"] += 1

# Two unit disks tangent at the origin. Manufacture the stationary input.
for r, m in product(range(2, 31), (1, 3, 11, 97)):
    y = F(2*r, r*r-1)
    length = F(r*r+1, r*r-1)
    assert length**2 == 1+y*y
    d = length-1
    t = y+2*m*d*y/length
    w, offset = y/length, 1-1/length
    assert t-y > 0 and w*t-offset == w*(t-y)+d
    for side in (-1, 1):
        normal = [-side/length, y/length]
        foot = [side+normal[0], normal[1]]
        assert sq(normal) == 1 and dot(normal, foot) == offset
        assert [-foot[0], y-foot[1]] == [d*u for u in normal]
    counts["penalty identities"] += 1

# Supports of a unit ball centred at the affine origin.
for r in range(2, 42):
    gamma, beta = F(2*r, r*r+1), F(r*r-1, r*r+1)
    assert gamma**2+beta**2 == 1
    R = 2/gamma
    assert (R-1/gamma)/(gamma*R-1) == 1/gamma
    counts["large evaluation points"] += 1

for name, count in sorted(counts.items()):
    print(name, count)
print("total", sum(counts.values()))
```

## Appendix B. Companion editions and verification status

### B.1. Reference copies

Line numbers and SHA-256 digests refer to the linked editions. Counts include the final line feed.

| Key | File | Bytes | LF | SHA-256 |
|---|---|---:|---:|---|
| [C] | [Finite witnesses for compact families of moving balls in continuous LP corrections](03-finite-witnesses-for-compact-families-of-moving-balls.md) | 43,558 | 391 | `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d` |
| [G] | [Glaeser depth and the number of essential balls in continuous LP corrections](03-glaeser-depth-and-ball-subfamilies-for-continuous-lp-corrections.md) | 55,609 | 475 | `3f4e8630c7e4ce442be5def1bb304a3df1105b8e69b06dff760d7617255c98d4` |
| [L] | [Sampling the global enlargement for compact families of moving balls](03-sampling-the-global-enlargement-for-compact-ball-families.md) | 49,929 | 478 | `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107` |
| [R] | [How right-hand sides and budgets affect the global enlargement in continuous LP corrections](03-right-hand-side-and-budget-perturbations-of-the-global-enlargement.md) | 51,832 | 542 | `0da81ba46a4a7bcbcdd14c1d05e9e1e6f80604a48fcbc339aba95d6d63d069c2` |
| [K3] | [Second refinements and limiting pairs of budget rows in kernel dimension three](03-second-refinements-and-limiting-pairs-in-kernel-dimension-three.md) | 85,276 | 970 | `1e6a9a420e6dabb21c9014a985bae1354fb77f2b721ee213059992d81a6a6098` |
| [K4] | [Three-row cancellation and second-refinement prices in kernel dimension four](03-three-row-cancellation-and-second-refinement-prices-in-kernel-dimension-four.md) | 85,661 | 992 | `40df1d596a4302b1e51cf3bb157943923a822c29b673220bcdb34a39cac0dbb5` |

The comparisons in §8 use the following passages.

* [C], lines 48–56, 99–113, 137–169, 184–208 and 214–234, for the depth convention, interchange, label count and compactness of the family of data functions.
* [G], lines 268–363, for the time sets, the recursive cuts and the role of the background in passing to the interval.
* [L], lines 292–327, and [R], lines 156–182 and 231–254, for accumulation of coordinate restrictions, pairwise cancellation and limiting caps.
* [K3], lines 62–90, 125–150, 436–545, 593–638 and 882–914, for actual limits, strict cuts, pair tests, global versus local statements and the ball argument.
* [K4], lines 296–314, 332–377, 461–510, 561–575, 648–650 and 719–733, for the angle condition, dimension estimates, normalized rows, proper limits, the two counts and stability in round three.

The comparison with [K4] is supplementary. Neither the price proof nor the induction on dimension requires a result from that text.

### B.2. What has been checked

The main mathematical proposal received an independent written audit. This draft incorporates the full evaluation domain, the corrected witness index, the separate linear stabilization examples, the endpoint calculation, the supporting-plane argument for budget pairs and the squared-distance proof for whole sets. The supplementary arguments and counterexamples were checked during drafting. The candidate-point tests in §7 are derived here from their defining approximation property. The small-ball specialization in §7.4 makes the time quantifier explicit. The arithmetic in Appendix A verifies only the stated finite instances.

**The complete English WIP and the supplementary material have passed an independent written audit of the mathematics and the English text.** No peer review, Lean verification, comparison with external original sources or assessment of priority is claimed.
