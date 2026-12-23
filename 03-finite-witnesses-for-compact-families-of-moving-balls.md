# Finite witnesses for compact families of moving balls in continuous LP corrections

**Research note (WIP).** The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed. Separate Lean checks include Theorem 1 and Corollary 2 under their formal hypotheses. The whole-interval result assumes a continuous selection for the linear field, with failure of that assumption treated separately. The complete manuscript has not been verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

A continuous correction can fail to exist even when the original LP budget and every ball can be met simultaneously at each time. For a compact, jointly continuous family of balls, the first empty refinement at a specified time has a witness of at most $r-\ell$ original labels. Here $r$ is the maximum initial affine dimension at a first loss of the full intersection, and $\ell$ is its first empty round. If the linear test at that time and round is nonempty, the same labels can preserve the **least additive increase in the radii** that restores a point. The latter assertion concerns one fixed set of labels for all increases, including the critical value.

We keep the balls together during refinement. We select labels only after taking the limits in the linear problem. A connected continuum of distinct centres attains the count for every positive pair of witness size and depth, even when no finite subfamily defines the same initial fibre at the failing time. Two examples show how finite tests can fail when uniformity is lost.

## 1. The problem and the claims

Let $T$ be a nondegenerate compact real interval and $I$ a nonempty compact Hausdorff space. Work in $\mathbb R^n$ with the Euclidean norm. The matrices $A,H$ are fixed and finite, with arbitrary ranks. The matrix $H$ may have no rows. Let $b,f,c,s$ be continuous on $T$, with $s\ge0$. Put
\[
\begin{aligned}
 P_t&=\{x\ge0:Ax=b(t)\},& Q_t&=P_t\cap\{Hx\le f(t)\},\\
 V(t)&=\min_{P_t}c(t)^\top x,& \beta(t)&=V(t)+s(t),\\
 F_0(t)&=Q_t\cap\{x:c(t)^\top x\le\beta(t)\},&
 k&=\dim\ker A .
\end{aligned}                                                     \tag{1}
\]
Assume $P_t$ is nonempty with finite infimum at every time. The data $z:T\times I\to\mathbb R^n$ and $R:T\times I\to[0,\infty)$ are jointly continuous. Write $z_a(t)=z(t,a)$ and $R_a(t)=R(t,a)$. For $J\subseteq I$ and a common additive enlargement $\delta\ge0$, define
\[
 B_a^\delta(t)=\overline B(z_a(t),R_a(t)+\delta),\qquad
 K_J^\delta(t)=\bigcap_{a\in J} B_a^\delta(t),\qquad
 D^{J,\delta}_0(t)=F_0(t)\cap K_J^\delta(t).                      \tag{2}
\]
An empty intersection of balls is the whole space. Abbreviate $K=K_I^0$ and $D_0=D_0^{I,0}$. The standing pointwise assumption is
\[
                 D_0(t)\ne\varnothing\qquad(t\in T).              \tag{3}
\]
Thus one point at each time meets the budget and **all** the geometric tests. For comparison write $U(t)=\min_{Q_t}c(t)^\top x$ and $W(t)=\min_{Q_t\cap K(t)}c(t)^\top x$. Throughout, $V$ is computed before the extra rows and the balls. The ceiling in (1) stays fixed when constraints are deleted or radii grow. The problem with ceiling $W+s$ is outside the scope of this note.

For a field $C$ define the refinement
\[
 (\mathcal R C)(t)=\{x\in C(t):\operatorname{dist}(x,C(u))\to0
                                  \text{ as }u\to t,\ u\in T\}.
                                                                    \tag{4}
\]
Distance to the empty set is infinite. We use all approaches in $T$, including both sides at internal times. Subscripts $i$ denote $i$ refinements of $F_0,D_0^{J,\delta}$ or $D_0$. Each step is decreasing, preserves inclusion between fields and retains every continuous selection. It preserves closedness and convexity of individual values by the distance test. Graph closedness will be required only initially.

Use the full original field to set
\[
 E_i=\{t:D_{i+1}(t)\ne D_i(t)\},\qquad
 r=\max\big(\{0\}\cup\{\dim\operatorname{aff} D_0(t):t\in E_0\}\big).
                                                                    \tag{5}
\]
When a fibre first becomes empty somewhere, write $\ell$ for the least such round. A loss in $E_0$ can leave a nonempty fibre. A continuous correction is a continuous selection on all of $T$, with values in $D_0$ unless a different family or enlargement is specified.

**Theorem 1 (same time, same round, exact enlargement).**

1. At every first loss $\beta=U=W$ and $D_0$ spans the affine hull of the minimizing face on $Q_t$. In particular $r\le k$. A continuous selection exists exactly when $D_r$ is everywhere nonempty. In that case $D_r$ is stable, and continuous prescriptions on a closed subset extend exactly when their values lie in $D_r$ there.
2. In case of failure, $1\le\ell\le r$. For **each** $t$ with $D_\ell(t)=\varnothing$ there is a finite $J_t\subseteq I$ with $|J_t|\le r-\ell$ such that
\[
 D_\ell^{J_t,\delta}(t)=\varnothing
       \quad\Longleftrightarrow\quad D_\ell^{I,\delta}(t)=\varnothing
                 \qquad\text{for every }\delta\ge0 .               \tag{6}
\]
All subfamilies at all nonnegative enlargements are nonempty at every time in every earlier round. The labels in $J_t$ specify whole moving balls on $T$. They may depend on the failing time.
3. If $F_\ell(t)=\varnothing$, take $J_t=\varnothing$ and no enlargement helps. Otherwise the least enlargement restoring a point in (6) is the positive, attained number
\[
 \rho(t)=\min_{x\in F_\ell(t)}
                  \max_{a\in I}\big(\|x-z_a(t)\|-R_a(t)\big).     \tag{7}
\]
The restoring point is unique and is the same for the finite witness. The labels can all be chosen tight at that point. Restoring this one fibre does not certify a path on $T$.

The depth and binding statements apply the machinery of [S] and [G]. The issues here are the uniform cut for an infinite family, the finite count at the original rank, and exact preservation of (7). We also give a separate global enlargement result in §5. No Lipschitz hypothesis or conclusion is involved.

## 2. Uniform repair and order of the operations

### 2.1. What joint continuity supplies

There is a finite $\bar R=\sup_{t,a}R_a(t)$, and
\[
 \omega(h)=\sup_{|t-u|\le h,\ a\in I}
      \big(\|z_a(t)-z_a(u)\|+|R_a(t)-R_a(u)|\big)\longrightarrow0
                                    \quad(h\downarrow0).           \tag{8}
\]
Indeed, around a fixed time, joint continuity gives product neighbourhoods around each label. A finite cover of $I$ and intersection of the time neighbourhoods give continuity into the supremum norm. Compactness of $T$ gives (8). Likewise the map $a\mapsto(z_a,R_a)$ has compact image in the uniform norm on $T$, by covering $T$ for each fixed label. These arguments do not require a countable base on $I$.

Every $K_J^\delta$ has closed graph and convex values. The full initial field has a common compact bound from just one ball. For $x,y\in K_J^\delta(t)$, $x\ne y$, $0<\lambda<1$, put $v=(1-\lambda)x+\lambda y$. For every $a\in J$,
\[
 (R_a(t)+\delta)^2-\|v-z_a(t)\|^2
                \ \ge\ \lambda(1-\lambda)\|x-y\|^2 .             \tag{9}
\]
For $J\ne\varnothing$, division by the sum of radius and distance gives a distance margin at least the right side divided by $2(\bar R+\delta)$. Thus $(t,v)$ is interior to the graph relative to $T\times\mathbb R^n$ by (8). This is the spacetime interior needed in the dimension argument. If \(a\in J\) and \(R_a(t)+\delta=0\), such a pair cannot exist at \(t\). No lower bound on radii or interior radius of the intersection is assumed.

For a convex $C$ meeting $K_J^\delta(u)$ and $y\in C$ set
\[
 e=\sup\big(\{0\}\cup
       \{\|y-z_a(u)\|^2-(R_a(u)+\delta)^2:a\in J\}\big).
\]
Take $w\in C\cap K_J^\delta(u)$. When $e>0$, move from $y$ towards $w$ with weight $\alpha=\min(1,e/\|y-w\|^2)$. The squared excess for each label at the new point is bounded by
$(1-\alpha)(e-\alpha\|y-w\|^2)\le0$. The move has length at most $\sqrt e$. Keep $y$ if $e=0$. Furthermore, for $x\in K_J^\delta(t)$,
\[
 \operatorname{dist}(y,C\cap K_J^\delta(u))\le\sqrt e,\qquad
 e\le2(\bar R+\delta)h+h^2,\quad h=\|y-x\|+\omega(|u-t|).           \tag{10}
\]
The second estimate follows by the triangle inequality before squaring. Both estimates work for every subset $J$, including a nonclosed one. The supremum need not be achieved.

### 2.2. A common linear refinement

If a convex-valued field $C$ meets $K_J^\delta$ everywhere, then
\[
       \mathcal R(C\cap K_J^\delta)=(\mathcal R C)\cap K_J^\delta.
                                                                    \tag{11}
\]
For the reverse inclusion take $x$ on the right, choose $y\in C(u)$ tending to $x$ and apply (10) in $C(u)$. The other inclusion follows from (4). This proof also works for unbounded $C$.

Consequently, whenever $D_j$ is everywhere nonempty for $0\le j<i$, one has simultaneously
\[
       D_i^{J,\delta}(u)=F_i(u)\cap K_J^\delta(u)
       \qquad(u\in T,\ J\subseteq I,\ \delta\ge0).                 \tag{12}
\]
Induct using (11). The preceding cut is everywhere nonempty by inclusion of the original full field at that round. This includes the first empty round itself. Only now does it follow at these rounds that $D_i$ is the intersection of the $D_i^{J,0}$ over finite $J$. We have used a common repair for the whole family. Pointwise convergence of finite intersections alone would not justify this exchange.

### 2.3. Binding and extra rows

For clarity, the LP facts used here are those in [G] §2.1. Lift the rows of $H$ by nonnegative slacks for the problem on $Q$. In either standard form every nonnegative kernel direction has nonnegative cost, by finite lower boundedness. A dependence on the positive support gives a direction of nonpositive cost. If this direction is nonnegative its cost is zero and we can reverse it. Move until a positive coordinate vanishes and iterate. This gives independent support without increasing cost. A finite list of left inverses on independent supports, with the empty support allowed, gives attainment and uniformly bounded optimizer choices for bounded feasible right-hand sides.

For a prescribed feasible lift $p$ at $t$, take along a sequence $u_j\to t$ bounded feasible lifts $w_j$, passing to a subsequence with $w_j\to w$. The lifts
\[
 w_j+\min\big(\{1\}\cup\{w_{j,m}/w_m:w_m>0\}\big)(p-w)
\]
are feasible at $u_j$ and tend to $p$. Applying this subsequence argument to any sequence proves the distance test. Transfer and bounded optimizer choices give continuity of $V,U$ and closedness of the graph of $F_0$. Transfer on $Q$ followed by (10) gives the same approximation for $Q\cap K$. Compactness and the closed graph then give attainment and continuity of $W$.

At $\beta(t)>W(t)$, mix any allowed point slightly towards a minimizer on $Q_t\cap K(t)$. The resulting strict budget inequality persists under transfer and repair. Taking arbitrarily small mixtures proves there is no first loss. A singleton initial fibre also persists by (3), the closed graph and the common compact bound. At a first loss two distinct points therefore exist and $\beta=W$. Their midpoint has a uniform margin by (9). If $U<W$, a short step towards a minimizer on $Q_t$ contradicts optimality on the cut. Short steps towards any minimizer on $Q_t$ now prove the affine-hull assertion.

With $H$ absent, first losses require $s=0$. With $s>0$ everywhere and extra rows, a first loss requires $U=V+s>V$. Hence the objective takes two values in $Ax=b(t)$ and its level set there loses a dimension. For $k\ge1$ this gives $r\le k-1$. For $k=0$ there is no first loss. These conclusions depend on the order of the tests in (1).

## 3. A dimension estimate before imposing the balls

We give the details needed from [G] §§3–4 to make the dependence on the full family explicit. Choose a closed Euclidean ball $B$ about zero containing $K(u)$ for every $u$. We may make $B$ as large as needed. Put $C_0=F_0\cap B$ and refine $C_0$. At every round covered by (12),
\[
                 C_i=F_i\cap B,\qquad D_i=C_i\cap K.              \tag{13}
\]
Apply (11) to this one auxiliary ball in place of the family. At each preceding round the nonempty $D_j$ is contained in the cap, giving the induction. The original $r$ is unchanged because the full cut and its refinements are unchanged. For an empty subfamily we always use the actual uncapped $F_i$. We will explicitly keep a point of $F_\ell(t)$ in the cap when that set is nonempty.

For a field $C_i$ nonempty everywhere, let $\mathcal H_i(t)$ be all Hausdorff limits of $C_i(t_j)$ with $t_j\to t$, allowing constant sequences. The values are compact convex subsets of $B$. Subsequences exist by uniform subsequential convergence of the distance functions on $B$, obtained first on a countable dense subset and then by the common Lipschitz bound. Compactness of nearest points identifies the limit as distance to its zero set. Thus
\[
                   C_{i+1}(t)=\bigcap_{L\in\mathcal H_i(t)}L.       \tag{14}
\]
This follows by testing distances along all convergent subsequences of sets. This argument takes subsequences of sets in a compact Euclidean ball and places no sequential compactness condition on $I$.

Suppose $D_i$ is everywhere nonempty. Every $L\in\mathcal H_i(t)$ meets $K(t)$, by taking a convergent subsequence of points of $D_i(t_j)$ and using the closed graph of $K$. Call $L$ effective if $D_i(t)\not\subseteq L$. By (13)–(14) such a limit exists exactly at $t\in E_i$.

**Dimension lemma.** For each effective $L$,
\[
                 \dim\operatorname{aff}(C_i(t)\cup L)\le r-i.     \tag{15}
\]
Both the rank and effectiveness refer to the original full family, even if we later test larger balls.

*Proof.* Choose $p\in D_i(t)\setminus L$ and $q\in L\cap K(t)$. At $i=0$, closedness of the graph gives $L\subseteq C_0(t)$. The midpoint of $p,q$ has the margin (9), so $D_0(t)$ spans $C_0(t)$. This proves the base case.

For $i\ge1$ take $C_i(t_j)\to L$. The distance of $p$ to $D_{i-1}(t_j)$ tends to zero whereas its distance to $C_i(t_j)$ stays positive. Thus eventually $t_j\ne t$ and $t_j\in E_{i-1}$. Write
\[
 U_j=C_{i-1}(t_j),\qquad d'=r-i+1,\qquad
 X=\operatorname{conv}(C_i(t)\cup L).
\]
By induction $\dim\operatorname{aff}(U_j\cup L')\le d'$ for every effective $L'\in\mathcal H_{i-1}(t_j)$, and there is at least one. For each fixed $x\in X$,
\[
            \sup_{L'\in\mathcal H_{i-1}(t_j)}
                         \operatorname{dist}(x,L')\longrightarrow0. \tag{16}
\]
For $x\in C_i(t)$, (4) bounds distances to $C_{i-1}(u)$ for all $u$ near $t$, hence to every limit at each sufficiently close $t_j$. For $x\in L$ use $C_i(t_j)\to L$ and (14) at $t_j$. Convexity gives the rest. This includes $U_j$ itself.

Let $e=\dim\operatorname{aff}X$. A point a short way from $p$ towards $q$ is outside $L$ and interior to the ball graph by (9). Density of the relative interior of $X$ gives a small $e$-simplex in $X$ with barycentre $v$ still outside $L$ and with $(t,v)$ interior to that graph. Approximate its vertices in $U_j$ using (16). Affine independence persists, so $e\le d'$.

In the equality case $\Pi_j=\operatorname{aff}U_j$ has dimension $e$ for large $j$, and all effective $L'$ lie in $\Pi_j$. Project $v$ orthogonally onto $\Pi_j$ to obtain $v_j\to v$. By (16) the approximating simplices in $U_j$ and in every effective $L'$ have vertex errors tending to zero uniformly over these sets. Their affine hulls equal $\Pi_j$. Inverting their edge Gram matrices shows the barycentric coordinates of $v_j$ tend uniformly to $1/(e+1)$. Thus $v_j$ belongs to $U_j$ and every effective $L'$. Spacetime interior gives $v_j\in K(t_j)$ eventually, so $v_j\in D_{i-1}(t_j)$. Every ineffective $L'$ contains this set. Equation (14) gives $v_j\in C_i(t_j)$, contradicting $v\notin L$. Hence $e\le d'-1$. This proves (15). $\square$

Every loss with $D_i$ everywhere nonempty has two distinct points $p,q$ in the joint hull. Thus if $D_r$ is everywhere nonempty, no further loss is possible. A stable nonempty closed convex field admits a continuous selection. To recall the proof, on a closed prescription set replace the values by the prescribed singletons. Lower semicontinuity persists there by continuity of the prescription and (4), and elsewhere by openness of the complement. Choose local constant approximations of error less than one and average with a finite partition of unity. Given a continuous approximation of error less than $2^{-j}$, choose nearby field points at each time. On small neighbourhoods their errors are below $2^{-j-1}$ and their distances from the old approximation are below $2^{1-j}$. Average again. Convexity preserves these bounds and uniform convergence gives a selection by closedness. Conversely, every selection survives all rounds. This gives the depth and prescription assertions of Theorem 1.

## 4. Counting labels and preserving the exact threshold

Fix a first-empty time $t$ in round $\ell$. If $F_\ell(t)$ is empty the empty family proves (6). Suppose henceforth that $F_\ell(t)$ is nonempty. The function maximized over labels in (7) is continuous in the label, and the maximum is 1-Lipschitz in $x$. One fixed ball gives coercivity. Since $F_\ell(t)$ is closed, the minimum is attained at some $x_*$. It is strictly positive by (12). Write $\rho=\rho(t)$.

Choose $B$ in (13) large enough to include all individual balls of radius $R_a(u)+\rho$ for every $a,u$, and $x_*$. This is possible by compactness. In particular $C_\ell(t)$ is nonempty. Set
\[
 i=\ell-1,\qquad \Pi=\operatorname{aff} C_i(t),\qquad
 a_0=\dim\Pi,\qquad d=r-i .
\]
There is an effective limit at $t$, so $a_0\le d$ by (15).

### 4.1. Every subcritical enlargement has a small witness

Fix $0\le\delta<\rho$. In $\Pi$ consider the sets
\[
 C_i(t),\qquad L\cap\Pi\quad(L\in\mathcal H_i(t)),\qquad
 B_a^\delta(t)\cap\Pi\quad(a\in I).                                \tag{17}
\]
Together these have empty intersection by (12)–(14) and the choice of $\rho$. **All** limits are retained. A limit ineffective for the original balls could cut off newly admitted points after enlargement.

The closed constraints in (17) have a finite empty subintersection because $C_i(t)$ is compact. A minimal finite empty subintersection has at most $a_0+1$ members. Indeed, choose for each omitted member a point satisfying the others. If there were more than $a_0+1$ points, an affine dependence would give equal convex combinations on disjoint nonempty lists. Each constraint accepts at least one combination and hence their common point. This proves the finite Helly step after the compactness step.

- If $a_0<d$, all ball sections contain the nonempty $D_i(t)$. At least one member must come from the first two groups of (17), leaving at most $a_0\le d-1$ labels.
- If $a_0=d$, every effective $L$ lies wholly in $\Pi$ by (15) and meets the original $K(t)$. Each ineffective $L$ contains $D_i(t)$, as does $C_i(t)$. Thus any one member from the first two groups meets all enlarged ball sections simultaneously in $\Pi$. At least two such members are required, leaving at most $a_0-1=d-1$ labels.

Restore all the first two groups. Since $C_\ell(t)$ contains $x_*$, at least one label was retained. Any point satisfying a retained ball lies inside the chosen cap. Equations (12)–(14) therefore give
\[
 \varnothing\ne J_\delta\subseteq I,\quad
 |J_\delta|\le r-\ell,\qquad D_\ell^{J_\delta,\delta}(t)=\varnothing.
                                                                    \tag{18}
\]
The calculation uses the original $D_i$, including its original ineffective limits in the second case. Recomputing a loss rank on a finite approximation would give no such control of the count.

### 4.2. One tuple for the whole range

Let $\delta_j\uparrow\rho$ from below and pad the witnesses in (18) by repetitions to length $r-\ell$. The image of $I$ under $a\mapsto(z_a(t),R_a(t))$ is compact in a Euclidean space. Pass to a converging subsequence of the tuples of data. Each limiting entry has an actual label. Choose representatives and discard repetitions to obtain $J_t$.

If some $x\in F_\ell(t)$ had maximum excess strictly below $\rho$ on $J_t$, it would satisfy every ball of the corresponding tuples at $\delta_j$ for large $j$, contradicting (18). The original $x_*$ works at $\rho$. This proves (6)–(7), including the endpoint. Two different minimizers for either family would give a uniform strictly positive distance margin at their midpoint by (9), allowing a smaller enlargement. This proves uniqueness. Finally discard all labels slack at $x_*$. At least one is tight, and if the tight ones admitted an improvement then a small step from $x_*$ towards the improving point would improve the finite maximum, by strict slack in the other finitely many constraints. This proves the theorem. $\square$

For strict failure at a given subcritical $\delta$, any replacement of the exact witness labels with combined centre and radius error less than $\rho-\delta$ per label at $t$ still certifies failure. A point meeting the replacements would have maximum original witness excess strictly below $\rho$ by the triangle inequality. Here the perturbations mean choosing other labels from $I$, so (12) still applies. A dense set of labels therefore suffices to detect strict failure. Exact preservation of the endpoint requires more, as §6 shows.

## 5. The enlargement needed for a continuous path

**Corollary 2.** Suppose the linear budget field $F_0$ admits a continuous selection. For each nonempty $J\subseteq I$ put
\[
 m_J(t)=\min_{x\in F_k(t)}\sup_{a\in J}(\|x-z_a(t)\|-R_a(t)),
 \qquad \Delta_J=\max\{0,\max_{t\in T}m_J(t)\}.                   \tag{19}
\]
Then $\delta\ge\Delta_J$ is necessary and sufficient for a continuous selection of $D_0^{J,\delta}$. If $\Delta_I>0$, one can choose a time $t_*$ and a finite $J_*\subseteq I$ such that
\[
           1\le |J_*|\le k-1,\qquad
 m_{J_*}(t_*)=m_I(t_*)=\Delta_{J_*}=\Delta_I.                      \tag{20}
\]
If $s>0$ everywhere, the upper bound in (20) improves to $k-2$ whenever the positive-threshold case occurs. With no extra rows that case cannot occur under (3).

*Proof.* The linear selection survives every stage. For any $t$ and $x\in F_k(t)$, cap $F_0$ by a constant ball containing this selection and $x$. The cap meets the linear field at every preceding stage by the selection and (11), so its $k$-th refinement contains $x$. The capped linear field has compact initial values, closed graph and initial dimension at most $k$. By the compact dimension argument of [S] §2 it is stable by round $k$. Equivalently one can use §3 above, with a redundant ball. Thus $x$ is approximable from $F_k(u)$ and $F_k$ is stable.

The supremum in (19) is continuous in $(t,x)$ by (8) and 1-Lipschitz in $x$. Its minimum exists by closedness and coercivity using a single label. Approximating a minimizer from nearby $F_k(u)$ proves upper semicontinuity of $m_J$, hence attainment of its maximum. A path must survive the linear tests. Conversely if $F_k\cap K_J^\delta$ is everywhere nonempty, (11) gives its stability. The selection argument of §3 applies. This proves the first assertion.

Take $0\le\delta_j\uparrow\Delta_I$ strictly below it. The full family enlarged by $\delta_j$ is pointwise feasible and fails to admit a path. Apply Theorem 1 at a first-empty time $t_j$ for that enlarged problem. Obtain labels $J_j$ numbering at most $k-1$, or $k-2$ in the positive-allowance case by §2.3. The first-empty round $\ell_j$ is at most $k$. By (12), $F_k(t_j)\subseteq F_{\ell_j}(t_j)$ has no point meeting the selected balls at $\delta_j$. Thus $J_j$ is nonempty.

Pass to a subsequence with $t_j\to t_*$ and with the padded tuples of centre and radius functions converging uniformly, using §2.1. Choose actual limiting labels $J_*$. If a point in $F_k(t_*)$ had maximum excess strictly below $\Delta_I$ for those labels, the stability of $F_k$ would give points of $F_k(t_j)$ meeting the selected tests at $\delta_j$ for large $j$. This is impossible. The reverse bound follows by inclusion and (19), proving (20). $\square$

The rank used in §4 is the maximum in (5) over all first losses of the original full field. In (20) the ranks and depths of the enlarged problems can vary with $j$, which is why the general bound there uses $k$. If the linear problem itself fails, the empty family already witnesses failure at every enlargement. At zero enlargement, Theorem 1 implies that testing all subfamilies of size at most $\max(0,k-1)$, including the empty one, decides continuous solvability. Each subfamily may have its own path.

## 6. Sharpness with a connected continuum of labels

Here is a realization in which $r-\ell$ cannot be reduced even when the centres are distinct, the index space is connected with no isolated points, and removing any finite set of labels has no effect on the full field. We also compute the exact enlargement and identify which labels a finite certificate for it must use.

### 6.1. The linear input inherited from [G]

Fix integers $q,\ell\ge1$. Set
\[
 p=q+1,\quad N=p+1,\quad L=pN,\quad M=3L,\quad \Omega=NM,\quad
 k=q+\ell,\quad R=p^2+p/2-1/4,\quad \sigma=2^{1-\ell}/\Omega .
\]
Write $\Delta_j^{\rm s}$ for the unit probability simplex in $\mathbb R^{j+1}$, and
\[
 x(y)=(M\mathbf1+y)/\Omega,\qquad
 \mathbf1^\top y=0,\quad y_i\ge-M,\qquad
 E(v)=(v/2,1/2),\quad P(y)=E^{\ell-1}x(y).
\]
Use $P_t=Q_t=\Delta_k^{\rm s}$, $T=[0,1]$ and the smooth cost and allowance in [G] (18)–(25), for which $V=0$. We use only the **linear** computation in [G] (19)–(27). In the present notation, with $\tau=1/2$ and $y^{(m)}=\tfrac32(\mathbf1-Ne_m)$, it gives the following.

- $F_\ell(\tau)=\{P(y):y_1,y_2\ge1\}$ within the base domain above.
- At every time and every round $i<\ell$, the set $F_i(t)$ contains at least one of $P(y^{(1)}),P(y^{(2)})$. The same holds in round $\ell$ away from $\tau$.
- Every point of $F_\ell(\tau)$ gives a constant path in $F_0$.

For the correspondence, [G] uses alternating base cuts $y_1\ge1$ and $y_2\ge1$ at first-level times. At subsequent levels the two opposite cuts on the newest coordinate force it to $1/2$ in the next refinement and the tilted cut reproduces the parent test on that section. Equations (21)–(23) of [G] iterate this identity at the root. At a nonroot point the first-letter cut suffices for the embedded witness, since on $E(v)$ the tilted form is a positive multiple of its parent and the other two forms vanish. In the gaps the condition is $\phi_w L_w\le\psi$ with $\psi\ge0$ and at most one leaf form present. Equation (27) of [G] gives persistence on the whole time interval. In particular satisfying both base cuts suffices for the constant paths. This uses the original linear construction without assuming an infinite-family witness theorem.

### 6.2. A continuum and its critical labels

For $3\le j\le N$ write $w_j=L(e_j-\mathbf1/N)$. Use the compact star
\[
          I=\bigcup_{j=3}^N[0,w_j],\qquad
          z_w(t)=P(w),\qquad R_w(t)=\sigma R .                     \tag{21}
\]
Each centre is in the simplex, the map on labels is injective, and the balls are in the positive orthant by the coordinate margin $(M-p)/\Omega>R/\Omega$ before embedding. The new coordinates, if present, are at least $2^{1-\ell}$ and $R/\Omega<1$. Distances on the embedded base scale by $\sigma$ in shift coordinates.

For a terminal label $w_j$ the original test on $P(y)$ reads
\[
 2L y_j\ \ge\ \|y\|^2+L/4-1/16,\qquad
              L^2p/N-R^2=L/4-1/16 .                                \tag{22}
\]
For $m\ne j$ the squared slack in shift units at $y^{(m)}$ equals $L/2+1/16$, since $\|y^{(m)}\|^2=9L/4$ and $y_j^{(m)}=3/2$. At the hub it is $R^2-9L/4>0$ for $p\ge2$. Convexity of squared distance in the centre bounds slack on the entire arm below by the smaller endpoint slack.

The two witnesses with $m=1,2$ therefore meet every ball strictly. By §6.1 and successive applications of (12), (3) holds and all rounds before $\ell$ are everywhere nonempty. At the root in round $\ell$ both base cuts and (22) would make every $y_j$ positive, impossible for zero sum. Other times still have a witness. A family with fewer than $q$ labels misses some arm with the hub removed. For its index $j$, $P(y^{(j)})$ meets both base cuts and every retained ball at all times. It gives a constant selection. The $q$ terminals alone certify failure, since the obstruction at the root uses just (22) and the two base cuts. Thus the minimum size is $q$ and Theorem 1 forces $r=q+\ell=k$. Deleting any finite set of labels leaves a dense subset, giving exactly the same full intersection by continuity in the label. Thus no single label is indispensable in the infinite family, in the deletion sense of [G].

To compute (7), put $Y=y_1+y_2\ge2$. At least one remaining coordinate is negative. The largest squared distance in shift units occurs at a terminal, since the hub gives $\|y\|^2$ and distance squared is convex along the arms. Its value is
\[
 \|y\|^2+L^2p/N-2L\min_{j\ge3}y_j
   \ \ge\ L^2p/N+Y^2/2+Y^2/q+2LY/q .                               \tag{23}
\]
The last expression increases for $Y\ge2$. Equality at the minimum holds precisely at
\[
 y_*=(1,1,-2/q,\ldots,-2/q),\qquad
 \rho(\tau)=\Delta_I=\sigma\big(\sqrt{L^2p/N+2+4/q+4L/q}-R\big)>0.   \tag{24}
\]
The vector lies in the base domain, and its constant path proves the global upper bound. The root test proves the reverse inequality.

Only the terminals are tight at $P(y_*)$. Any finite subfamily preserving (24) at the root must contain **all** terminals. Indeed discard slack labels as in §4.2. If a terminal is missing, its deletion witness satisfies every remaining tight test strictly even at zero enlargement. The same necessity holds for a finite family preserving (24) globally, since the small mixtures of $P(y_*)$ and the deletion witness are themselves constant linear selections.

Remove all the terminals from the parameter space. The dense remainder still has bounded radii, continuous data and the same exact full threshold. No finite subset of the remainder preserves that threshold. Strict failure at zero still has a finite witness by perturbing the terminals in §4.2. This separates exact attainment of a finite certificate from detection of a strict obstruction.

### 6.3. A genuinely infinite initial fibre description

The straight star alone is equivalent, as a cut, to its hub and terminals. We can keep the exact count and enlargement while making **every finite subfamily strictly enlarge the initial fibre at the failing time**.

Attach a short arc to the end of arm 3. Work in the shift space $\mathbf1^\perp$, of dimension $p\ge2$. The segment from $y^{(1)}$ to $y^{(3)}$ starts strictly inside the ball about $w_3$ and ends outside it by (22). Choose its crossing $b_0$ with the sphere of radius $R$. Both endpoints are strictly inside the hub ball and all other terminal balls. Thus $b_0$ has these same strict inequalities, is interior to the base simplex in shift coordinates and has unequal first two coordinates.

Put $n_0=(w_3-b_0)/R$. The vector $w_3-y_*$ has equal first two entries and is nonzero, so it is not parallel to $n_0$. Choose a unit $v\in\mathbf1^\perp$ perpendicular to $n_0$ with $(w_3-y_*)^\top v<0$. For $0<h<R$ use
\[
 o=w_3-hn_0,\qquad n(u)=n_0\cos u+v\sin u,\qquad
 w(u)=o+h n(u),\qquad b(u)=o-(R-h)n(u),\qquad 0\le u\le u_0 .       \tag{25}
\]
Use $P(w(u))$ as additional centres with the same radius $\sigma R$. At zero these formulas give $w_3,b_0$. The derivative of $\|w(u)-y_*\|^2$ at zero is $2h(w_3-y_*)^\top v<0$. For small positive $u_0$ every new label except the old tip is strictly slack at the enlargement in (24). Shrink $u_0$ so that all centre coordinate margins and the strict tests of all $P(y^{(m)})$ with $m\ne3$ at $w_3$ persist, and every $b(u)$ remains interior to the simplex and strictly inside the hub and the other terminal balls. There are only finitely many such strict conditions. The new arc can be taken disjoint from the straight star except at its initial point, since its circle meets each straight line in at most two points. Assign the arc to arm 3. The missing-arm argument, root failure, exact threshold and terminal necessity of §6.2 all persist.

For $u,u'\in[0,u_0]$ one has
\[
       \|b(u)-w(u')\|^2
           = R^2-h(R-h)\|n(u)-n(u')\|^2 .                          \tag{26}
\]
Take $u_0<\pi$. For $u>0$, $b(u)$ is tight for exactly the label $w(u)$, by (26) and the strict endpoint tests for the straight arms. At $\tau$ the original linear budget admits the whole simplex, since $c=s=0$ there. Given any finite subfamily, choose $u>0$ whose label is absent. Moving $b(u)$ a sufficiently small positive distance along $-n(u)$ stays in the simplex and satisfies every retained ball strictly, but violates the missing ball. Applying $P$ proves strict enlargement of $D_0(\tau)$. In particular a finite certificate for the loss need not be a finite description of the input to the first refinement.

As a check independent of the segment construction, take $q=2$, $h=1$, $w_3=(-3,-3,9,-3)$ and
\[
 n_0=(1,-1,7,-7)/10,\qquad v=(7,-7,-1,1)/10 .
\]
These are orthonormal in the shift space. At $b_0=w_3-Rn_0=(-161,-79,73,167)/40$ the squared slacks at the hub and at $w_4$ are $321/5$ and $282/5$. The change in squared distance of the new centre from $y_*$ is $2[(37/5)(\cos u-1)-(6/5)\sin u]$. It is strictly negative for $0<u\le1/64$. The centre moves by at most $1/64$ and the contact point by at most $(R-1)/64$. For either displacement bound $d$, the possible increase in squared distance from a point initially within radius $R$ is at most $2Rd+d^2$. These increases are below $97/16$ for the centre and $282/5$ for the contact point. Positivity in the base simplex follows from $M=36$ and the displayed coordinates. This gives explicit margins for the arc argument.

### 6.4. Motion and the extra-row convention

Both the star and the star with its arc can have every centre move. As in [G] (30), add $h(t)=\epsilon\psi(t)(e_1-e_2)$ in the final simplex coordinates to every centre. Here $0\le\psi\le1$ is the smooth background in [G] (24), zero on the marked time set and positive in its gaps. Choose $\epsilon>0$ small enough to preserve the uniform coordinate margins and such that
\[
  4\epsilon+2\epsilon^2
     <\sigma^2\min\{L/2+1/16,\ R^2-9L/4\},\qquad 2\epsilon\le1 .
\]
In the arc version also reduce $\epsilon$ so that $4\epsilon+2\epsilon^2$ is smaller than the minimum positive squared slack of the required witnesses with $m\ne3$ on the compact arc. The diameter $\sqrt2$ of the simplex bounds the change in squared distance at each required fixed witness by the left side. The earlier-round and deletion witnesses still work, and the root geometry is unchanged. For the global upper bound translate $P(y_*)$ by $h(t)$ too, reducing $\epsilon$ if needed for positivity. On a leaf interval the linear form $L_w$ increases by at most $2\epsilon\psi(t)$ because its coefficients have magnitude at most one. Since $0\le\phi_w\le1$, the translated point obeys $\phi_w L_w\le\psi$. Elsewhere the linear test is automatic. This proves (24) also for the moving version.

The strictly positive allowance variant of [G] §6.5 applies to either version. Put $g=c-s\mathbf1$ for the old simplex, use $(u,x)\ge0$, $u+\mathbf1^\top x=1$, impose the single extra row $u\le1/2$ after computing the LP value, and use cost $(0,2\mathbf1+g/2)$ with allowance one. As in [G] (28), $g_i\ge-2$ gives original value zero at the first vertex. Send centres by $\Phi(v)=(1/2,v/2)$ and halve all radii. The section sends old linear budget points into the new linear budget, with new cost $1+g^\top v/4$. Conversely $x/(1-u)$ is in the old linear budget for every new feasible point because its cost test is
\[
                  (1-u)(2+g^\top(x/(1-u))/2)\le1,\qquad 1-u\ge1/2 .
\]
Both continuous maps preserve membership through successive linear refinements by (4). At $\tau$ one has $g=0$, hence necessarily $u=1/2$ and the linear refined sets there are exactly the old ones mapped by $\Phi$. On the section all distances are halved. The section gives all preceding witnesses, and the root forces the same obstruction with half the enlargement. The path in (24) lifts to a path attaining that halved enlargement. A family of fewer than $q$ labels still has a constant path by lifting its missing-arm witness. The minimum cardinality of a finite failure witness is still $q$ and now $\widetilde k=q+\ell+1$, so $\widetilde r=\widetilde k-1$ by §2.3 and Theorem 1. Recomputing the baseline after the row would change this example.

## 7. Which uniformity can be lost?

For the same-time **strict failure** assertion at $\delta=0$, it suffices that each label is continuous in time, the radii have a common finite upper bound and (8) holds. No topology on the nonempty label set is needed in that assertion. Indeed the centres are uniformly bounded by (3), one fixed continuous ball and the radius bound. The graph is closed by intersection. Sections 2–4.1 work with any one fixed positive subcritical enlargement or directly at zero, replacing maxima over labels by suprema. A nonempty $F_\ell(t)$ still gives a positive minimum of the supremum by its Lipschitz continuity in $x$, coercivity and closedness of $F_\ell(t)$. The compact image of label data in §4.2 serves a different purpose. It realizes the limiting labels.

Here are two failures of a finite test. Both use $T=[0,1]$, $P_t=Q_t=\{x(p)=(p,1-p):0\le p\le1\}$, $c=0$, $V=0$, $s=1$ and no extra rows. The linear budget is satisfied everywhere on the simplex. Put
\[
       t_n=2^{-n},\qquad \chi_n(t)=(1-4|t-t_n|/t_n)_+,\quad n\ge1 .
\]
The supports $[3t_n/4,5t_n/4]$ are pairwise disjoint.

### 7.1. Compact index, separately continuous data, constant radius

Let $I=\{0\}\cup\{1/n:n\ge1\}$. The centre for label zero is $x(1/2)$. At label $1/n$ take $x(1/2+(-1)^n\chi_n(t)/4)$. Give every ball radius $\sqrt2/8$. These data are continuous in each variable separately. At a fixed time all but at most one centre equal the centre at label zero. Along $(t_n,1/n)\to(0,0)$ joint continuity fails.

For any subset $J$ the formula
\[
                  p_J(t)=1/2+\sum_{1/n\in J}(-1)^n\chi_n(t)/8
\]
gives pointwise feasible points, since $\|x(p)-x(p')\|=\sqrt2|p-p'|$. For finite $J$ it is a continuous path taking $p_J(0)=1/2$. At every $t_n$ the full intersection forces $p=1/2+(-1)^n/8$ by tangency of the stationary and displaced balls. Hence
\[
 D_1(0)=\varnothing,\qquad
 x(1/2)\in\bigcap_{\substack{J\subseteq I\\J\ {\rm finite}}}D^{J,0}_1(0).
                                                                    \tag{27}
\]
Every finite subfamily admits a path on the whole interval. Here $r=k=1$. At zero the full allowed set contains a segment. Even its midpoint fails the spacetime interior test for the ball intersection. Removing the zero label gives the same obstruction on the discrete noncompact space $\{1/n:n\ge1\}$ with jointly continuous data and bounded radii, still without (8).

### 7.2. Uniformly Lipschitz time dependence, unbounded radii

Let $I$ be the positive integers with the discrete topology. Put $p_n=0$ for even $n$ and $1$ for odd $n$, $L_n=1/t_n$, and set
\[
 z_n=x(p_n)+L_n(1,1),\qquad
 R_n(t)=\sqrt2\big(L_n+t_n(1-\chi_n(t))/2\big).
\]
Here the centres are constant in time, outside the simplex, and the radius functions have a common Lipschitz bound $2\sqrt2$. Joint continuity and (8) hold, while the radii are unbounded and the parameter space is noncompact. The ball test on the simplex is exactly
\[
        (p-p_n)^2\le 1-\chi_n(t)+(t_n^2/4)(1-\chi_n(t))^2 .        \tag{28}
\]
Indeed $(1,-1)$ is orthogonal to $(1,1)$, so subtracting $2L_n^2$ from both squared norms gives (28) after division by two. An inactive test allows the whole simplex. At a peak the one active test forces $p=p_n$. Every subfamily is pointwise feasible via
\[
                 p_J(t)=1/2+\sum_{n\in J}\chi_n(t)(p_n-1/2).
\]
At an active index in $J$ the squared deviation is $(1-\chi_n)^2/4\le1-\chi_n$. For finite $J$ this formula is continuous, whereas the full field again satisfies (27) with the new labels. A fixed positive squared midpoint slack no longer gives a uniform distance margin when the denominators in §2.1 diverge.

These examples drop different hypotheses. Neither contradicts the compact jointly continuous theorem, in which bounded radii follow automatically. They exclude an unrestricted exchange of refinement with intersection even in dimension one on the equality flat.

## 8. Checks, scope and companion notes

The proofs above are written arguments. As a separate arithmetic check, we evaluated the coordinates in (21) directly with rational numbers for $1\le q\le8$ and $1\le\ell\le4$, using repeated embedding as an independent check of the scale formula. We checked 960 terminal comparisons with $m\ne j$ and 4,800 comparisons along the arms at fractions $0,1/5,1/2,7/8,1$, including the factor $1/4$ in squared distance on the extra-row section. For 576 trial choices, with repetitions, we also compared direct maximum squared distances against (23) and its equality case. For $\ell=2$, the pairs $(\sigma,\max_w\|P(y_*)-P(w)\|^2/\sigma^2)$ for $q=1,2$ were $(1/108,54)$ and $(1/288,136)$. For the arc with $q=2$ we also checked (26) directly on all 1,024 ordered pairs of angles $u_j=2\arctan(j/4096)$, $0\le j\le31$, by rational half-angle formulas. The two pulse examples were checked at the nine heights $j/8$ for $0\le j\le8$ and the first eight indices, using squared distances. The symbolic arguments establish all parameter ranges.

The finite-dimensional selection principle, the effective-limit dimension induction, the finite Helly count and the linear time recursion are inherited tools. This note establishes the uniform infinite cut, the fixed tuple for the exact enlargement, the distinction between strict detection and exact attainment, and the connected and nonuniform examples. We make no assertion of novelty relative to outside work.

- **[S]** [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md), §§2–3. Compact refinement, selection and the earlier treatment of unbounded linear fibres. SHA-256 `2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84`.
- **[G]** [*Glaeser depth and the number of essential balls in continuous LP corrections*](03-glaeser-depth-and-ball-subfamilies-for-continuous-lp-corrections.md), Theorem 1, §§2–4 and Theorem 2, §§5–6. The linear field in §6 uses [G] (18)–(27), and the moving and extra-row variants use [G] (28)–(30). SHA-256 `3f4e8630c7e4ce442be5def1bb304a3df1105b8e69b06dff760d7617255c98d4`.
- **[M]** [*Lipschitz corrections in intersections of Euclidean balls*](03-lipschitz-corrections-in-intersections-of-euclidean-balls.md), §§2 and 9.1 and the scope discussion. Finite-family geometric background. SHA-256 `8394673e7bf3681f9e1802c758086f1d3e74abfc639886171a58d02839b44091`.

The finite-label witness criterion of [G] and the compact-family witness criterion here have different hypotheses. In this note (8)–(10) give the compact-family geometry and (17) performs compact extraction on both groups of constraints. The scope of the separate Lean checks is stated above.
