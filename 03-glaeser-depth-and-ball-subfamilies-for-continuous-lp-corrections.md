# Glaeser depth and the number of essential balls in continuous LP corrections

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed. Separate Lean checks include the finite-label ball criterion and first-empty-stage witnesses under the formal regularity and pointwise hypotheses, with the original budget held fixed. The complete manuscript has not been verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

For an objective budget measured from the original LP, a failure of continuous selection can first appear after several rounds of testing nearby values. How many Euclidean balls can be indispensable to such a failure? Let $\ell$ be the first round producing an empty fibre anywhere, and let $r$ be the largest affine dimension of an initial fibre at a time of first loss. At **each** time of that first emptiness, some subfamily of at most
\[
                                  r-\ell
\]
balls already gives an empty fibre there in the same round. The empty subfamily means that the linear problem alone fails the test. The number of rounds and the number of balls share a single dimension bound.

This bound is attained for every $\ell\ge1$ and every number $q\ge1$ of indispensable balls, with $r=\dim\ker A=q+\ell$. The examples have a fixed simplex, fixed rational balls and smooth LP data. Deleting any ball permits a constant selection. For $\ell=2$ all first tests pass, and two indispensable balls require kernel dimension at least four. For a failure in the first round the corresponding minimum is three.

A strictly positive allowance at every time prevents any first loss when the only extra restrictions are balls. With even one separate linear inequality outside the reference LP, the sharp bound on $q+\ell$ under this positivity hypothesis is $\dim\ker A-1$ (§6.5).

We show that intersecting with the balls commutes with refinement as long as pointwise feasibility persists. At later rounds the linear sets before the cut may have much greater dimension than their intersections with the balls. A dimension estimate for the linear limits that actually remove points resolves this issue.

## 1. Data, refinements and conclusions

Let $T$ be a compact real interval of positive length. Work in $\mathbb R^n$ with fixed finite matrices $A,H$ of arbitrary ranks, allowing $H$ to have no rows. Let $b,f,c,s$ and $z_j,R_j$ be continuous on $T$, with $s,R_j\ge0$. Write $[m]=\{1,\ldots,m\}$, $m\ge1$, and put
\[
 \begin{aligned}
 P_t&=\{x\ge0: Ax=b(t)\},&
 Q_t&=P_t\cap\{Hx\le f(t)\},\\
 B_j(t)&=\{x:\|x-z_j(t)\|_2\le R_j(t)\},&
 K_J(t)&=\bigcap_{j\in J} B_j(t),\qquad K=K_{[m]},\\
 V(t)&=\min_{P_t}c(t)^\top x,&
 U(t)&=\min_{Q_t}c(t)^\top x,\\
 W(t)&=\min_{Q_t\cap K(t)}c(t)^\top x,&
 \beta(t)&=V(t)+s(t).
 \end{aligned}                                                       \tag{1}
\]
Here $K_\varnothing(t)=\mathbb R^n$. Assume $P_t$ is feasible with finite infimum, $Q_t\cap K(t)$ is nonempty and $W(t)\le\beta(t)$ at every time. We justify attainment below. No compactness of the original LP or regularity of its bases is required. The ceiling $\beta$ is kept **fixed across subfamilies**. Using $W+s$ and recomputing $W$ on deletion is a different problem.

For any $J\subseteq[m]$ take the initial field
\[
 D^J_0(t)=Q_t\cap\{x:c(t)^\top x\le\beta(t)\}\cap K_J(t).
\]
Use $D_i$ without a superscript for the full family. A ball is indispensable in a failing family if deleting it permits a continuous selection. A correction is a continuous selection on all of $T$. For a field $F$ use the zeroth-order Glaeser refinement of [S],
\[
 (\mathcal R F)(t)=
 \{p\in F(t):\operatorname{dist}(p,F(u))\to0\text{ as }u\to t\},
 \qquad D^J_{i+1}=\mathcal R D^J_i .                                 \tag{2}
\]
Distances are Euclidean. Limits use all sequences in $T$, with a single value from both sides at an interior time. Distance to the empty set is infinite. A continuous selection survives every round. Refinement preserves inclusions of fields.

Define
\[
 \begin{aligned}
 E_i&=\{t:D_{i+1}(t)\ne D_i(t)\},\qquad k=\dim\ker A,\\
 r&=\max\big(\{0\}\cup\{\dim\operatorname{aff}D_0(t):t\in E_0\}\big),\\
 Z_L&=\{t:\beta(t)=U(t)\},\qquad Z_B=\{t:\beta(t)=W(t)\}.
 \end{aligned}                                                       \tag{3}
\]
A first loss means a loss in the first refinement, even if the resulting fibre stays nonempty. The first empty round, when it exists, is the least $\ell\ge1$ with $D_\ell(t)=\varnothing$ somewhere. We stop testing the full family at this round. A subfamily can be tested on its own.

**Theorem 1 (depth and simultaneous witnesses).**

1. $E_0\subseteq Z_L\subseteq Z_B$. At a first loss, $D_0(t)$ has at least two points and its affine hull is that of the whole minimizing face on $Q_t$. In particular $r\le k$. With no extra rows, $E_0\subseteq\{s=0\}$.
2. A continuous correction exists if and only if $D_r$ is nonempty everywhere. When this holds, $D_r$ is stable under (2), and a continuous prescription on a closed subset extends precisely when its values are in $D_r$ there. If the $a$-th derived set of $E_0$ is empty, $\min(r,a)$ suffices for these conclusions.
3. At every $t$ with $D_\ell(t)=\varnothing$ in the first empty round there is a subfamily $J$ satisfying
\[
                    |J|\le r-\ell,\qquad D_\ell^J(t)=\varnothing .   \tag{4}
\]
Every subfamily has nonempty fibres everywhere in all earlier rounds. In particular the smallest size of a subfamily without a continuous selection is at most $r-\ell$. The witness in (4) may depend on the time $t$.

The analogue of [S] (2) is the maximum of $\dim\operatorname{aff}D_0(t)$ over $Z_B$. Another bound uses the maximum dimension of the minimizing face of $Q_t$ over $Z_L$. Include zero in both maxima. By part 1 either upper bound can replace $r$ in parts 2 and 3.

Part 2 by itself is the compact convex dimension argument of [S]. The issue in part 3 is that a witness uses the same original balls throughout the interval. The proof below controls affine dimension *before* cutting by those balls using the first losses *after* cutting.

**Theorem 2 (sharpness).** For any integers $q,\ell\ge1$ there is an example with $q$ balls, $H$ absent and $k=r=q+\ell$ whose first empty round is $\ell$. Every proper subfamily admits a constant selection. The simplex and ball data are fixed and rational, the centres belong to the original simplex and the balls lie in the positive orthant. Both $c$ and $s$ are smooth. The set of zero allowances has derived length exactly $\ell$, meaning that the first empty derived set has index $\ell$. One can also make all the centres move smoothly while keeping the radii fixed (§6.6). The same construction with $q=0$ and one auxiliary ball gives first emptiness at round $r=k=\ell$ already without the ball. A variant has a constant selection but needs round $r$ to recover all restrictions on prescribed values.

### Consequences for the number of balls

- For $k\ge2$, a continuous correction exists exactly when every nonempty subfamily of size at most $k-1$ admits one. The paths may differ. If the witness in (4) uses zero balls, adding any one ball preserves failure. This extends the continuity conclusion of [M] Theorem 5 to continuous data, with no assertion of Lipschitz regularity.
- If the linear budget alone has a continuous selection, any failure needs $\ell\le r-1$. Under that assumption, testing nonemptiness through round $\max(0,r-1)$ decides existence. This improvement is sharp for every $r\ge2$ by Theorem 2 with $q=1$. The prescribed-value question can still require round $r$. For $k=1$ any failure is already linear. For $k=0$ pointwise feasibility suffices.
- More generally, if a minimal failing family consists of $q\ge1$ balls and its first empty round is $\ell$, its own first-loss dimension is at least $q+\ell$. This rules out a second-round failure requiring both balls in kernel dimension three, even with arbitrary accumulation of switches.

## 2. Binding times and compact linear sets

### 2.1. Fixed linear constraints

Write $\widehat x=(x,f(t)-Hx)$ for the nonnegative lift to the equations $M\widehat x=g(t)$ with
\[
                  M=\begin{pmatrix} A&0\\ H&I\end{pmatrix},
                 \qquad g(t)=(b(t),f(t)).
\]
The lifted objective is $(c(t),0)$. We recall two facts from [S] §3 and give the needed details.

First, in a nonempty standard-form problem with finite infimum, a nonnegative kernel direction has nonnegative cost. At a point with dependent positive support, take a nonzero kernel direction on that support with nonpositive cost. If it is nonnegative, its cost is zero and we reverse it. Move until the first positive coordinate vanishes. Iteration gives independent support without increasing cost. Each independent column set has a fixed linear left inverse on its range, giving a finite list of candidates including the empty support. This proves attainment and gives a bounded choice of optimizers on bounded feasible right-hand sides, uniformly over the objectives in question.

Every feasible point can be approximated from nearby feasible right-hand sides of the same matrix. To see this along a sequence, take bounded feasible candidates $u_j$ and pass to a subsequence with limit $u$. For the desired point $p$ transfer by
\[
   u_j+\lambda_j(p-u),\qquad
   \lambda_j=\min\big(\{1\}\cup\{u_{j,a}/u_a:u_a>0\}\big).
\]
The new point has the required right-hand side and is nonnegative. Since $\lambda_j\to1$, every sequence admits a subsequence on which the distance tends to zero, which proves the claim. The same proof applies after lifting $Q$. Bounded optimal candidates give the lower limit inequality for $V,U$, and transfer of any optimizer gives the upper one. Thus both values are continuous.

Second, we can cap the linear field without changing any nonempty ball cut or introducing an artificial failure for the empty subfamily. Here are details of the truncation in [S] (9)–(10). For each column subset supporting some nonzero nonnegative kernel vector of $M$, fix one such vector supported there and normalized to have coordinate sum one. Use a fixed order on this finite list. There is a constant $L_0$ bounding the mass of any nonnegative lift whose support carries no such direction. Indeed on the unit simplex of each nonempty such support the norm of $Mu$ has positive minimum, and $g(t)$ is bounded. The empty support has mass zero.

Take $L\ge L_0$ large enough to include the mass of every feasible lift of a point of any one ball. This is possible since the input functions are bounded and the family is finite. On nonnegative lifts compose, once per listed vector $v$, the continuous maps
\[
   y\longmapsto y-\min\left\{(\mathbf1^\top y-L)_+,
                         \ \min_{a:v_a>0}y_a/v_a\right\}v .        \tag{5}
\]
Each map preserves the equations, keeps nonnegativity, does not increase cost at any time and fixes points below or at the cap. If the final mass exceeded $L$, at the end of each step, some coordinate in the support of the corresponding direction would be zero. The final support would carry no such direction, contradicting the bound $L_0$. Projection back from the lift gives a continuous map on feasible pairs $(t,x)$ fixing all capped points.

Put $C_0(t)=D^\varnothing_0(t)\cap\{\mathbf1^\top\widehat x\le L\}$ and $C_{i+1}=\mathcal R C_i$. All values are in one compact box. At every round $C_i(t)$ is the capped part of $D_i^\varnothing(t)$, and the composition in (5) sends $D_i^\varnothing(t)$ into $C_i(t)$. Indeed apply the continuous map to approaching points in (2) inductively, use monotonicity for the reverse inclusion and use the fixed points for equality on the cap. In particular emptiness at a specified time in the linear test is independent of this truncation.

### 2.2. The effect of spherical curvature

For a nonempty family $J$, any convex set $C$ meeting $K_J(t)$, and $y\in C$, write
\[
        E=\max\big(\{0\}\cup
                    \{\|y-z_j(t)\|^2-R_j(t)^2:j\in J\}\big).
\]
Then
\[
                 \operatorname{dist}(y,C\cap K_J(t))\le\sqrt E .     \tag{6}
\]
If $E>0$, take $x\in C\cap K_J(t)$ and give it weight $\lambda=\min(1,E/\|x-y\|^2)$ on the segment from $y$. Every squared excess at the result is bounded above by $(1-\lambda)(E-\lambda\|x-y\|^2)$, and $\lambda\|x-y\|\le\sqrt E$. For $E=0$ keep $y$. This is the segment version of [M] §2. Neither a uniform interior radius nor independence of normals is needed.

Transfer in $Q$ followed by (6) shows that $Q_t\cap K(t)$ approximates each of its points from nearby times. Its graph is closed and all values lie in one compact set. Hence $W$ is continuous. At $\beta(t)>W(t)$ mix any point in $D_0(t)$ slightly towards an optimizer on $Q_t\cap K(t)$, transfer the resulting strictly budget-feasible point and let the mixture weight decrease to zero. This gives $D_1(t)=D_0(t)$. A singleton $D_0(t)$ also cannot lose its point, by compactness, the closed graph and nonemptiness everywhere.

Suppose now $\beta(t)=W(t)$ and $D_0(t)$ contains two distinct points. Their midpoint is strictly inside every ball, since the squared slack from each sphere is at least a quarter of the squared separation. If $U(t)<W(t)$, a short step from the midpoint towards an optimizer on $Q_t$ would improve $W(t)$. Thus $\beta(t)=U(t)$. Mixing the midpoint slightly towards any point of the minimizing face on $Q_t$ stays in the balls, so $D_0(t)$ spans the whole affine hull of that face. This proves Theorem 1(1).

In particular, with $H$ absent, strictly positive $s$ throughout and pointwise feasibility give continuous selection. Positive $s$ at just one time excludes a first loss there. In [S] Theorem 2 a polyhedral ball exposes an entire positive-dimensional minimizing face at a cost strictly above $V$ even for a constant positive allowance. The strict midpoint calculation rules out that mechanism for the Euclidean balls alone. With optional linear rows, $U$ can exceed $V$ and the distinction matters.

## 3. Refinement with the balls held in common

For compact convex values in one compact box, write $\mathcal H(F,t)$ for the family of Hausdorff limits of $F(t_j)$ along sequences $t_j\to t$, allowing a constant sequence. When $F$ is everywhere nonempty,
\[
                  (\mathcal R F)(t)=\bigcap_{L\in\mathcal H(F,t)}L . \tag{7}
\]
Every sequence of such nonempty sets admits a Hausdorff convergent subsequence. For instance, take a diagonal subsequence of the 1-Lipschitz distance functions on a dense countable set and use uniform convergence on the box. Compactness of nearest points identifies the limit with distance to its nonempty zero set. Equation (7) follows by applying this to sequences of distances in (2). The cluster limits are convex. We use no closed-graph hypothesis after the initial round.

**Lemma 3 (commuting a cut with refinement).** If $F$ has nonempty compact convex values in the box and $F(u)\cap K_J(u)$ is nonempty everywhere, then
\[
             \mathcal R(F\cap K_J)(t)=(\mathcal R F)(t)\cap K_J(t).
                                                                         \tag{8}
\]
Moreover, if $F(t_j)$ converges in Hausdorff distance to $L$ and $t_j\to t$, the cut sets converge to $L\cap K_J(t)$, which is nonempty.

Indeed any cluster point of the cut sets lies in the asserted intersection. For a point there, choose approximants in $F(t_j)$. Their nonnegative excess $E$ in (6) tends to zero by continuity. Estimate (6) supplies approximants in the cut sets. This identifies every Hausdorff subsequential limit and proves the second assertion. Apply (7) or the same repair to prove (8). The empty family gives the identity.

It follows by induction, through and including the first empty round of the full family, that
\[
                  D_i^J(t)=C_i(t)\cap K_J(t)
                       \qquad (\varnothing\ne J\subseteq[m]).       \tag{9}
\]
The cap convention of §2.1 applies to $J=\varnothing$. The field before the cut is the **same** $C_i$ for all $J$. If the full test has no empty round, (9) holds at every finite stage. Pointwise nonemptiness at the preceding round is essential to the repair argument.

There is also a description via the linear problem alone. If that problem admits a continuous selection, its capped field stabilizes by round $k$ by [S] §2, since its initial graph is closed and its dimension is at most $k$. The full problem is then continuously solvable precisely when
\[
                         C_k(t)\cap K(t)\ne\varnothing
                         \quad\text{for every }t .                  \tag{10}
\]
Necessity follows since every full selection is capped and survives the linear refinements. For sufficiency, (8) gives stability of the intersections in (10), and a stable nonempty closed convex field has a continuous selection as recalled below. Thus a continuously solvable linear problem can be tested against the moving balls at a single common stage. To bound the number of balls needed at a *given first failure*, we use more information.

## 4. Counting dimensions before the cut

Call a limit $L\in\mathcal H(C_i,t)$ **effective at round $i$** if $D_i(t)\not\subseteq L$. This definition refers to the points still allowed by all the balls. A limit removing only points outside the balls is omitted. By (7) and (9), $t\in E_i$ exactly when such a limit exists.

**Lemma 4 (dimension before imposing the balls).** Suppose $D_0,\ldots,D_i$ are everywhere nonempty. For every effective $L$,
\[
              \dim\operatorname{aff}\big(C_i(t)\cup L\big)\le r-i . \tag{11}
\]
Also $E_i\subseteq E_{i-1}'$ for $i\ge1$, with the prime denoting accumulation points relative to $T$.

The affine hull here uses the linear sets. The dimension lemma of [S] applied directly to $D_i$ would only control the hull of $D_i(t)$ together with $L\cap K(t)$. For instance, a tangent cut can retain just one point of a large linear set. We need (11) in order to delete balls.

*Proof.* At $i=0$ the closed graph of $C_0$ gives $L\subset C_0(t)$. By Lemma 3, $L$ meets $K(t)$. Choose $p\in D_0(t)\setminus L$ and $q\in L\cap K(t)$. They are distinct, so their midpoint is strictly inside all balls. The affine hull of $D_0(t)$ is therefore that of $C_0(t)$, proving the base case.

For the induction step take $C_i(t_j)\to L$ in Hausdorff distance, $t_j\to t$, and choose
\[
                         p\in D_i(t)\setminus L,\qquad
                         q\in L\cap K(t).
\]
Such $q$ exists by Lemma 3. We have $\operatorname{dist}(p,D_{i-1}(t_j))\to0$ but $D_i(t_j)\subseteq C_i(t_j)$ stays away from $p$. Hence $t_j\ne t$ and $t_j\in E_{i-1}$ eventually. This proves the accumulation assertion. Put
\[
             U_j=C_{i-1}(t_j),\qquad d=r-i+1,\qquad
             X=\operatorname{conv}\big(C_i(t)\cup L\big).
\]
By induction, for every $B\in\mathcal H(C_{i-1},t_j)$ that is effective at $t_j$,
\[
                    \dim\operatorname{aff}(U_j\cup B)\le d .        \tag{12}
\]
In particular $\dim\operatorname{aff}U_j\le d$ eventually.

For each fixed $x\in X$,
\[
          \sup_{B\in\mathcal H(C_{i-1},t_j)}
                       \operatorname{dist}(x,B)\longrightarrow0.    \tag{13}
\]
For $x\in C_i(t)$ use (2) at $t$ for the linear field. The approximation by $C_{i-1}(u)$ holds for all $u$ sufficiently close to $t$ and passes to every cluster limit at all sufficiently close $t_j$. For $x\in L$ use $C_i(t_j)\to L$ and $C_i(t_j)\subseteq B$ for every such $B$. Convexity gives (13) on their convex hull. In particular it applies to $U_j$ itself.

Write $e=\dim\operatorname{aff}X$. Because $p\ne q$, $e\ge1$. A short step from $p$ towards $q$ stays outside $L$ and enters the strict interior of every ball at $t$. Even if $p$ and $q$ are the only surviving points of their respective sets, **the segment between them** has this property near $p$. In the relative interior of $X$ choose a nearby point with the same strict conditions, and a small $e$-simplex there with barycentre $z$. All its vertices and its whole convex hull may be taken outside $L$ and strictly inside every ball. Indeed, relative interior points are dense in $X$, and the indicated conditions are open. Denote the vertices by $v_0,\ldots,v_e$.

Approximating the vertices in $U_j$ by (13) gives $e\le d$. Suppose $e=d$. Then for all large $j$ the affine plane $\Pi_j=\operatorname{aff}U_j$ has dimension $d$. Every effective $B$ lies in this same plane by (12). Take $z_j$ to be the orthogonal projection of $z$ onto $\Pi_j$. It tends to $z$ by approximating the barycentre in $U_j$. For all sufficiently large $j$, $z_j$ belongs to $U_j$ and every effective $B$. In fact (13) gives approximating simplices inside these sets with errors tending to zero uniformly over the sets. They span $\Pi_j$. The barycentric coordinates of $z_j$ in them tend uniformly to $1/(d+1)$, as is seen by inverting the edge Gram matrices near a nonsingular matrix.

Since $z$ is strictly inside all the balls, $z_j\in K(t_j)$ eventually. Thus $z_j\in U_j\cap K(t_j)=D_{i-1}(t_j)$. Every limit $B$ that was omitted from (12) contains this last set by definition. Consequently $z_j$ belongs to **all** the limits in (13), and (7) gives $z_j\in C_i(t_j)$. This contradicts $z\notin L$. It follows that $e\le d-1$, as asserted. $\square$

We only require a strict interior point in the joint convex hull. It need not be in the current linear value or in its cutting limit. The convex hull and the uniform approximation in (13) supply exactly what is needed to control the otherwise omitted linear limits.

### 4.1. Stabilization and prescriptions

If $D_r$ is nonempty everywhere, a further loss would give an effective limit in (11) with a zero-dimensional joint affine hull. This is impossible because it contains distinct $p,q$ as in the proof. Thus $D_{r+1}=D_r$. Iterating the accumulation assertion also gives $E_i\subseteq E_0^{(i)}$, where $E_0^{(0)}=E_0$ and each next set is the derived set. This proves the alternative stopping bound.

Stability is lower semicontinuity in the sense of (2). For completeness, to extend a continuous prescription on a closed set with values in the stable field, restrict the field there to its prescribed singletons. Lower semicontinuity persists by continuity of the prescription at such times and openness of the complement. Each value is still nonempty, closed and convex. For this field first obtain a continuous approximation with error less than one by picking a value at each time, taking neighbourhoods on which its distance to the field is less than one, and averaging with a partition of unity on a finite subcover. One can normalize the distances to the complements, giving a set equal to $T$ weight one before normalization.

Given a continuous approximation whose pointwise error everywhere is less than $2^{-j}$, pick at each time a field value within $2^{-j}$ of that approximation. On a sufficiently small neighbourhood it is within $2^{1-j}$ of that approximation and within $2^{-j-1}$ of the field. The same averaging gives a new continuous approximation with both bounds by convexity. The successive changes are summable. The uniform limit is a selection by closedness of each value. Necessity follows from survival of continuous selections under (2). This proves Theorem 1(2). The argument is included to separate the convex selection step from the dimension estimate.

### 4.2. A witness at the first empty round

Fix $i=\ell-1$ and a time $t$ with $D_{i+1}(t)=\varnothing$. In the plane $\Pi=\operatorname{aff}C_i(t)$ of dimension $a$, intersect
\[
    C_i(t),\quad B_j(t)\cap\Pi\ (1\le j\le m),\quad
    L\cap\Pi\quad\big(L\in\mathcal H(C_i,t)\text{ effective}\big).    \tag{14}
\]
This intersection is empty by (7)–(9). Before imposing any limits the intersection is $D_i(t)=C_i(t)\cap K(t)$. Every ineffective limit contains this set. Some finite subintersection is empty by compactness of $C_i(t)$ and closedness of the constraints. In dimension $a$ an inclusion-minimal finite empty intersection has at most $a+1$ members. Indeed choose one point satisfying the other sets for each omitted member. If there are more than $a+1$ points, an affine dependence gives equal convex combinations with disjoint nonempty index sets. For each constraint at least one combination obeys it, a contradiction.

Put $d=r-i$. There is an effective limit, so (11) gives $a\le d$. We count the balls in a minimal empty subintersection.

- If $a<d$, the balls alone meet in $\Pi$ since $D_i(t)\ne\varnothing$. At least one linear set is needed, leaving at most $a\le d-1$ balls.
- If $a=d$, (11) puts every effective $L$ entirely in $\Pi$. Each such $L$ meets all the balls together by Lemma 3, as does $C_i(t)$. At least two linear sets are needed, leaving at most $a-1=d-1$ balls.

Here “linear set” means $C_i(t)$ or a limit before imposing the balls. At later rounds we assume only compactness and convexity of these sets. In both cases restore **all** the linear sets and retain just the selected balls $J$. Emptiness persists. By (7) and (9) this is an empty $D_{i+1}^J(t)$, using §2.1 when $J=\varnothing$. Earlier nonemptiness follows by inclusion. Since $d-1=r-\ell$, this proves (4) and Theorem 1. $\square$

**Local form.** At a specified first-empty time $t$ the bound (4) also holds with $r$ replaced by the least, over all relative neighbourhoods of $t$, of the largest initial dimension at first losses in that neighbourhood (including zero in the maximum). To prove this, restrict the problem to a compact subinterval containing a relative neighbourhood of $t$ and contained in a neighbourhood realizing the least integer. On restriction no earlier emptiness can appear by monotonicity with respect to the set of approach times. The initial loss set can only shrink. At $t$, and throughout the relative interior of the subinterval in $T$, each finite-stage test is unchanged by locality of (2), for every subfamily. Apply (4) on the subinterval.

### 4.3. Which data can produce a delay?

In the absence of extra linear rows, Theorem 1(1) confines all first losses to zero allowances. At those times a unique full LP optimizer also excludes a first loss, since $D_0(t)$ would be a singleton. If the first losses have no accumulation in $T$, one round suffices. At the other extreme, if $\beta=U$ for the entire interval, one round again suffices for existence and all continuous prescriptions, even with infinitely many changes of optimal basis.

To see the latter assertion, apply [S] §4, Corollary 4 to the linear problem on $Q$ with identically zero remaining allowance. Its first refinement, if everywhere nonempty, is stable. In lift coordinates the first test retains precisely the feasible points supported on indices that can be positive in some optimizer at every sufficiently nearby time, including the time in question. Necessity follows from positivity of a coordinate in the limit. For sufficiency use fixed-matrix transfer on the locally available supports, of which there are finitely many. The optimal face is the feasible set on the union of optimal supports, as follows by averaging optimizers and moving a short distance away from any point on that support. Persistence of each of the finitely many retained indices holds on a neighbourhood, so the same transfer on the retained supports gives stability. This argument can be applied to the uncapped linear field. The continuous truncation (5) transfers the stability to $C_1$. If $D_1$ is everywhere nonempty then so is $C_1$, and (8) now makes $D_1$ stable.

In particular, with $H$ absent a delayed failure requires both vanishing allowances and times with positive allowance. In the fixed-ball construction of §§5–6.2 the allowance is positive outside a closed countable set, while the original LP has multiple optimizers at the first losses. The first-loss times all have the same geometric set and the same full optimal face.

## 5. Sharpness by combining a base obstruction and delayed tests

We construct every pair $(q,\ell)$ in Theorem 2. The geometry of the base obstruction comes from [M] §9.1. The sequence of shrinking, tilted cuts uses the recursion of [S] §5. The proof must keep the same balls throughout the recursion and must verify feasibility between the marked times.

### 5.1. The base simplex

Set $p=q+1$, $N=p+1$, $L=p(p+1)$, $M=3L$, $\Omega=NM$, and
\[
 \Delta_j=\{x\in\mathbb R^{j+1}:x\ge0,\ \mathbf1^\top x=1\}.
\]
In $\Delta_p$ write $x=(M\mathbf1+y)/\Omega$ with $\mathbf1^\top y=0$. The two base cuts are $y_1\ge1$ and $y_2\ge1$. For $q\ge1$ relabel the $q$ balls by $3\le j\le N$ with centres and common radius
\[
     z_j^0=\frac{M\mathbf1+L(e_j-\mathbf1/N)}{\Omega},\qquad
     R^0=\frac{R}{\Omega},\qquad R=p^2+p/2-1/4.                    \tag{15}
\]
The centre coordinates sum to one and their minimum is $(M-p)/\Omega>R^0>0$. On the simplex ball $j$ means
\[
                 2L y_j\ge\|y\|^2+L/4-1/16,                        \tag{16}
\]
since $L^2p/(p+1)-R^2=L/4-1/16$. In particular $y_j>0$. Both base cuts and all balls together are impossible by summing the coordinates of $y$.

For $1\le i\le N$ set
\[
           y^{(i)}=\tfrac32(\mathbf1-Ne_i),\qquad
           x^{(i)}=(M\mathbf1+y^{(i)})/\Omega.                     \tag{17}
\]
These simplex points are strictly positive. Their squared shift norms are $9L/4$. Every ball $j\ne i$ has squared slack in the scale of (16) equal to $L/2+1/16$. Thus $x^{(2)}$ meets the first cut and all balls strictly, and $x^{(1)}$ meets the second cut and all balls strictly. For each $j\ge3$, $x^{(j)}$ meets both cuts and every ball other than $j$ strictly. In particular both cuts can be met before imposing the balls.

For $q=0$ use $p=1$ and the same cuts. Their intersection is already empty. To retain a Euclidean constraint in the full problem, take a single auxiliary ball of centre $\mathbf1/2$ and radius $3/\Omega$. Both points from (17) lie strictly inside it since $9L/4=9/2<9$. This case has zero indispensable balls.

### 5.2. Time sets and linear cuts on them

Take $T=[0,1]$. For finite words of positive integers define
\[
 t_\varnothing=1/2,\qquad h_\varnothing=1/4,\qquad
 t_{wn}=t_w+h_w2^{-n},\qquad h_{wn}=h_w2^{-n-3},\qquad
 J_w=(t_w-h_w,t_w+h_w).                                            \tag{18}
\]
Child intervals have disjoint closures strictly inside the parent and approach its centre from the right. Let $X_j$ consist of all centres of words of length at most $j$. These sets are compact and $X_j'=X_{j-1}$ for $j\ge1$, while $X_0$ is a singleton. Indeed, at each successive letter we can pass to a constant subsequence or choose indices tending to infinity, giving convergence to the preceding parent. There are only finitely many levels. The isolated times in $X_j$ are exactly its length-$j$ leaves.

For $1\le j\le\ell$ define a field $A_j$ on $X_j$ with values in $\Delta_{p+j-1}$. At nonleaves its value is the whole simplex. At a leaf $t_w$ use the cut $L_w(x)=l_w^\top x\le0$. For $j=1$ put
\[
        L_{(n)}(x)=(M+1)/\Omega-x_i,\qquad
        i=1\ \text{for even }n,\quad i=2\ \text{for odd }n .         \tag{19}
\]
This is the corresponding base cut. A constant in a simplex formula is represented by that constant times $\mathbf1^\top x$. In the next simplex write $(x,y)$ with $y$ the last coordinate. For $|w|=j\ge1$ put
\[
 L_{wn}(x,y)=
 \begin{cases}
   1/2-y,&n\equiv0\pmod3,\\
   1/2-y+h_w l_w^\top x,&n\equiv1\pmod3,\\
   y-1/2,&n\equiv2\pmod3 .
 \end{cases}                                                       \tag{20}
\]
The linear form $l_w^\top x$ acts on mass $1-y$ without renormalization. Every coefficient lies in $[-1,1]$ and every list has negative minimum and positive maximum, by (19) and the bound $h_w\le1/4$ in (20).

Write $I(x)=(x/2,1/2)$ with the dimension determined by the input. At $I(x)$ the first and last rows of (20) vanish and the middle row is $h_w L_w(x)/2$. Thus **every** descendant cut admits $I^{j-1}(x)$ if $x$ meets its first-letter cut and the descendant has length $j$.

The following precise refinement identity will also track the round of first failure. For every $j<\ell$, $j\ge1$, and $u\in X_j$,
\[
                     (\mathcal R A_{j+1})(u)=I(A_j(u)).             \tag{21}
\]
Refinement on these sets uses the relative time topology. At an old leaf the three recurring rows of (20) require $y=1/2$ and $L_w(2x)\le0$, exactly the asserted set. At an older point the first and last rows occur arbitrarily close, forcing $y=1/2$. Conversely, every $I(v)$ can be approached through tilted cuts of children of distinct parents by using
\[
                    ((1/2-h_w)v,\ 1/2+h_w).
\]
The tilted value is at most $-h_w+h_w(1/2-h_w)<0$. The parent widths tend to zero since their intervals at that level are disjoint. No fixed such parent has children accumulating at the older point. The other cuts admit $I(v)$ itself. This proves (21) along every sequence.

The new leaves are isolated and stay unchanged. At an old point, having passed (21), no further test from those new leaves can remove a value. Restriction to the old times gives the next test on the embedded field since $I$ scales distances by $1/2$. Inductively
\[
 (\mathcal R^{a+1}A_{j+1})(u)=I\big((\mathcal R^a A_j)(u)\big),
                          \qquad u\in X_j,                         \tag{22}
\]
through the first empty round, if any. This includes the case of an empty intersection of the two base cuts. In particular the root in the last two rounds has values
\[
 \begin{aligned}
 (\mathcal R^{\ell-1}A_\ell)(t_\varnothing)&=I^{\ell-1}(\Delta_p),\\
 (\mathcal R^\ell A_\ell)(t_\varnothing)&=
       I^{\ell-1}\big(\Delta_p\cap\{y_1\ge1,\ y_2\ge1\}\big).
 \end{aligned}                                                       \tag{23}
\]
In (23) the $y_i$ are the base shifts from §5.1. More generally at a nonroot word of length $j$ the value stays full in its progressively embedded simplex until the length-$j$ cut is reached, after which it stays that embedded cap. Explicitly, for $0\le a\le\ell-1$ put $u=\min(a,\ell-j)$. The value there is $I^u(\Delta_{p+\ell-1-u})$ for $u<\ell-j$, and $I^{\ell-j}(A_j(t_w))$ for $u=\ell-j$. This follows by successively applying (22) up to an isolated leaf. The latter value also persists at round $\ell$.

## 6. Realization on the whole interval

### 6.1. Original LP and the fixed balls

Use $P=Q=\Delta_k$ with $k=p+\ell-1=q+\ell$. This is one fixed equality with $k+1$ nonnegative variables. For each base ball take centre $I^{\ell-1}(z_j^0)$ and radius $2^{1-\ell}R^0$, including the auxiliary version for $q=0$. These are rational. The new centre coordinates are at least $2^{1-\ell}$ when present, and $R^0<1$. Together with the old coordinates this puts the entire balls in the positive orthant. Each centre belongs to the original simplex. On the embedded base simplex the intersections are **exactly** the base intersections by distance scaling. For $\ell>1$ the balls also allow motion transverse to this simplex inside the equality flat. In particular the strict witnesses from (17) have neighbourhoods in the full equality flat inside the simplex and all required balls.

For an interval $J=(a,b)$ let $\phi_J(t)=\exp(-1/((t-a)(b-t)))$ in $J$ and zero elsewhere. Define $\psi$ by using this bump on each complementary interval of $X_\ell$ in $(-1,2)$, and setting $\psi=0$ on $X_\ell$. Write $\phi_w=\phi_{J_w}$ and $\gamma_w=-\min_i l_{w,i}>0$ for $|w|=\ell$. Put
\[
      c(t)=\sum_{|w|=\ell}\phi_w(t)(l_w+\gamma_w\mathbf1),
      \qquad
      s(t)=\psi(t)+\sum_{|w|=\ell}\gamma_w\phi_w(t).                \tag{24}
\]
There is at most one nonzero term in either leaf sum. These functions are smooth even at accumulation points. Indeed with $v=(t-a)(b-t)$ on intervals of length at most three, each derivative of order $j$ on $0<v\le1$ is bounded by $C_j v^{-2j}\exp(-1/v)$. For $z$ outside the interval, $v\le3|t-z|$. These derivatives decay faster than every power of $|t-z|$ at the boundary of the union of any such disjoint family. Extension by zero is smooth there by induction on derivatives. Apply this separately to the complementary intervals and the leaf intervals, whose coefficients are uniformly bounded.

At every time $c(t)\ge0$ with a zero component. Thus $V=0$. At times in $J_w$ the original LP budget is precisely
\[
                              \phi_w(t)L_w(x)\le\psi(t).            \tag{25}
\]
Elsewhere the entire simplex is allowed by the linear problem. At $t_w$ equation (25) is the leaf cut exactly. Hence $C_0|_{X_\ell}=A_\ell$, with the cap taken large enough for the full simplex.

At any time in a leaf interval use the embedded $x^{(2)}$ for a first-letter cut on coordinate 1, and the embedded $x^{(1)}$ for a cut on coordinate 2. The descendant rule after (20) gives the required budget and both points are strictly inside all the balls. Outside the leaf intervals either point works. Pointwise feasibility follows. At a leaf centre, if its chosen point gives equality in the cut, mix it a sufficiently small amount towards a vertex minimizing $L_w$. The minimum is negative and the ball margins are strict. This gives a point with strict budget there too. At every time outside $X_\ell$ the background $\psi$ is positive, so these witnesses already have strict budget. Finally on $X_{\ell-1}$ both cost and allowance vanish. We have proved
\[
             Z_B=Z_L=\{s=0\}=X_{\ell-1},\qquad
             D_0(t)=\Delta_k\cap K\quad(t\in X_{\ell-1}).           \tag{26}
\]
Here the constant $K$ is the full intersection of the lifted balls. In particular $\dim\operatorname{aff} D_0(t)=k$ on the binding set. Its $(\ell-1)$-st derived set is the root and the next one is empty.

### 6.2. No additional losses in the gaps

The linear field is lower semicontinuous on the open complement of $X_{\ell-1}$. In fact the allowance is strictly positive there and one can mix with a simplex optimizer to obtain strict budget before transferring. Its values on that open set persist in every round. On $X_\ell$ we claim
\[
                    C_a|_{X_\ell}=\mathcal R^a A_\ell
                               \qquad(0\le a\le\ell).              \tag{27}
\]
For the induction step, restricting approach to $X_\ell$ proves one inclusion. For the reverse, a value passing the restricted test at an old point already meets the test on $X_\ell$. At a nearby time outside $X_\ell$ not in a leaf interval the whole simplex is available. Along times tending to the old point in leaf intervals, the corresponding centres must tend to that point. No single closed leaf interval meets $X_{\ell-1}$, and the lengths of distinct disjoint intervals tend to zero. The approximants from the test on the leaf centres work throughout their intervals by (25). They stay available at every round off $X_\ell$. At leaf centres persistence is already known. This proves (27).

Up to round $\ell-1$ every linear value on $X_\ell$ in (27) contains an embedded witness for all balls. At the root use (23). At a nonroot point use the first-letter choice in §6.1, since the value is either a full embedded simplex or an embedded cap admitting that choice. Off $X_\ell$ use the preceding persistence. Starting at $a=0$ this justifies the use of (9) at each successive step. All $D_a$ for $a<\ell$ are everywhere nonempty.

At round $\ell$ the root must meet both base cuts and all balls on the embedded base simplex, impossible by (16) and the zero sum of $y$. For $q=0$ the two base cuts suffice. Every nonroot time still has one of the witnesses. There is a first loss at each time of $X_{\ell-1}$. For $\ell=1$ it is the empty intersection at the root. For $\ell>1$ the first refinement on the old times forces the last coordinate to equal $1/2$ by (21), whereas (26) has full dimension. Thus $E_0=X_{\ell-1}$ and $r=k$.

When $q\ge1$, deleting any ball $j$ leaves the constant path $I^{\ell-1}(x^{(j)})$. It satisfies both base cuts, hence every descendant cut and (25), as well as all remaining balls. This verifies minimality for the *global* continuous selection problem. It also proves minimality at the specified root and round. The proof of Theorem 2 for the failing examples is complete.

As a direct check of nonexistence, restrict any proposed path to $X_\ell$. At any level above the base, continuity at each old point forces the last coordinate to be $1/2$ by (20)–(21). Doubling the remaining coordinates then gives a choice in the preceding field on the old times. On that slice the balls are exactly the preceding scaled balls. Repeat until the base level is reached. The resulting base path would have to meet both inequalities in (19) at the root together with every base ball, the same contradiction. This check does not use (4).

### 6.3. The last round can be needed for prescribed values

In the auxiliary-ball case $q=0$, replace $1$ by $0$ in the two base thresholds $y_i\ge1$, using $M/\Omega$ in (19). The rest of (18)–(25) is unchanged with the resulting coefficients. The embedded centre of the base segment is a constant selection. All binding times have full-dimensional initial fibres and a first loss as before. The two base cuts now meet precisely at that centre. At the root, round $\ell-1$ still allows a nontrivial subsegment of the embedded base segment inside the auxiliary ball, but round $\ell$ retains only the centre. This follows from (23), (27) and (9), now valid with no failure. Thus $r=\ell$ can be necessary to determine the extendible values even when both the linear and full problems admit a constant selection. This establishes the last assertion of Theorem 2. $\square$

### 6.4. Two indispensable balls with a second-round failure

For $q=2$, $\ell=2$, we have $k=4$, $p=3$, $L=12$, $M=36$ and $\Omega=144$. On the unit simplex in five coordinates multiply all positions and radii by $288$ for display. The two centres become
\[
                   (33,33,45,33,144),\qquad (33,33,33,45,144)
\]
and each radius becomes $41/4$. On the root slice the last displayed coordinate equals $144$. The first two displayed coordinates must each be at least $37$ after the second refinement. By (16) the third and fourth must exceed $36$ each. The sum would then exceed $288$. The root after one refinement still contains both embedded base witnesses for the individual cuts. At each first-generation time only the corresponding one of the two coordinate bounds is required at that round.

For comparison, on that slice the base geometry is exactly the dimension-three geometry in [M] §9.1 after rescaling. There the two bounds must already hold at the first test. Here they become simultaneous only at the second test through the extra coordinate and the vanishing tilts. Formula (4) shows why the extra dimension is required.

### 6.5. A strictly positive allowance with a separate linear cut

There is an exact boundary to the improvement from positive allowance. Suppose $s(t)>0$ throughout and allow $H$ outside the computation of $V$. At a first loss $U(t)=V(t)+s(t)>V(t)$. The cost cannot be constant on $Ax=b(t)$ since points of $P_t$ have two different costs there. The objective equality therefore takes away at least one affine dimension. For $k\ge1$ this gives $r\le k-1$, and for $k=0$ no first loss is possible. Thus any failure with $q$ indispensable balls must have $q+\ell\le k-1$ in this class. When $H$ is absent, §2.2 excludes every failure under this positivity hypothesis.

Here is sharpness with just **one** extra fixed inequality. Start from the failing family of §§5–6.2 and retain its notation $k,c,s$ for the moment. In particular $V=0$ and $P=\Delta_k$. Set $g=c-s\mathbf1$. The old linear test is $g^\top p\le0$ for $p\in\Delta_k$, with $\min_i g_i=-s$. Use the larger simplex and new objective
\[
 \begin{aligned}
 \widetilde P&=\{(u,x)\ge0:u+\mathbf1^\top x=1\},&
 \widetilde Q&=\widetilde P\cap\{u\le1/2\},\\
 \widetilde c&=(0,2\mathbf1+g/2),&
 \widetilde s&=1 .
 \end{aligned}                                                       \tag{28}
\]
The one extra row is imposed only after computing $\widetilde V$. The new kernel dimension is $\widetilde k=k+1$. All nonbasic costs are at least one since $g_i\ge-2$ by (24). The full LP has $\widetilde V=0$ at the same nondegenerate optimal basis throughout, with strictly positive nonbasic reduced costs. The restricted linear value is $\widetilde U=1-s/4$.

Put $\Phi(p)=(1/2,p/2)$ and $\pi(u,x)=x/(1-u)$ on $\widetilde Q$. Replace every centre $z$ by $\Phi(z)$ and every radius by half its old value. The balls remain rational and in the positive orthant, and the ball tests agree exactly on the section. The cost at $(u,x)$ is
\[
              (1-u)\big(2+g^\top\pi(u,x)/2\big).
\]
Since $1-u\ge1/2$, any point meeting the ceiling one projects into the old **linear** budget. Conversely the cost of $\Phi(p)$ is $1+g^\top p/4$, so the section preserves linear budget feasibility. It follows by continuity of both maps and (2) that
\[
                 \Phi(C_i(t))\subseteq\widetilde C_i(t),
                 \qquad \pi(\widetilde C_i(t))\subseteq C_i(t)      \tag{29}
\]
for the two uncut linear tests. The simplices are already compact and the caps can be chosen inactive. We need no ball preservation by $\pi$ away from the section.

On $X_{\ell-1}$ equation (24) gives $g=0$. The new linear budget forces $u=1/2$ there, so (29) gives exact equality $\widetilde C_i(t)=\Phi(C_i(t))$ on this entire time set. Off it $\widetilde U<1$. The section provides pointwise feasibility everywhere, and Theorem 1(1) excludes first losses on the open complement. Values there remain unchanged at subsequent rounds by locality of (2). Applying (9) successively on the binding set now gives the same first empty round $\ell$ at the root. Indeed at every earlier round the ball cuts on the section equal the embedded old cuts and are nonempty. The first-loss dimension is $\widetilde r=k=\widetilde k-1$. The constant deletion witnesses lift by $\Phi$. For $q=0$ the auxiliary ball can still be omitted from the failure. Thus $\widetilde k-1$ is attained with smooth cost, constant positive allowance and one extra row. Counting this row inside the original LP value would change the budget.

### 6.6. Nonconstant centres, fixed radii

The equality cases of Theorem 2 persist with every centre moving. To verify this in the original simplex, let $\delta$ be the minimum of one, all centre coordinate margins $z_{j,a}-R_j$, and the **positive** squared slacks of the required embedded witnesses (17) in their respective balls. These comprise the two all-ball witnesses and each deletion witness in every remaining ball. This is a finite list of positive rational numbers. Take $\epsilon=\delta/16$ and replace each centre by
\[
                   z_j(t)=z_j+\epsilon\psi(t)(e_1-e_2) .           \tag{30}
\]
The radii stay fixed. The entries still sum to one and exceed the radius. For points and original centres in the unit simplex the squared-distance change has magnitude at most $4\epsilon+2\epsilon^2<\delta$, by its diameter $\sqrt2$. Every required strict witness survives. The centres are smooth and nonconstant, and exactly the old centres on $X_\ell$.

All linear refinements are unchanged. The witness argument off the marked set and equality of the cuts on $X_\ell$ give exactly the same first failure by (9). The deletion paths remain constant. The construction of §6.5 can use these moving centres by applying $\Phi$ at each time. The fixed versions have rational constant geometry. In (30) the perturbation coefficient is rational, with no assertion that centre coordinates at arbitrary times are rational.

### 6.7. A singleton that disappears in the next round

Here is a separate low-dimensional check on the need for (11). In the coordinates
\[
             x=(2+u,2-u,2+v,2-v,2+w,2-w)\ge0
\]
fix each of the three pair sums at four, take the cap inactive on the cube and impose a single ball centred at $2\mathbf1$ with radius $\sqrt2$. In shifts this means $u^2+v^2+w^2\le1$. Use the root $\tau=t_\varnothing$, the parents $t_{(n)}$ and their child intervals $J_{(n,j)}$ from (18), and put $a_n=h_{(n)}$.

On $t<\tau$ impose $u\ge1$. On the open child intervals impose, according to $j\bmod3$ in order $0,1,2$,
\[
                        w\le0,\qquad w\ge0,\qquad
                        w\ge a_n(1/2-v).                           \tag{31}
\]
Elsewhere take the whole cube before cutting by the ball. These are original LP budgets with $V=0$. In the following table $e_i$ is a physical coordinate vector. Multiply both entries of each row by the positive bump on its indicated open interval, using $(-1,\tau)$ for the left row, and extend each product by zero. Sum the products on $T$. The same derivative estimate as in §6.1 applies.

| Region | Cost before multiplication | Allowance before multiplication |
|---|---|---|
| Left | $e_2$ | $1$ |
| Child type 0 | $e_5$ | $2$ |
| Child type 1 | $e_6$ | $2$ |
| Child type 2 | $a_n e_4+e_6$ | $2+3a_n/2$ |

Each pair has a zero-cost coordinate. In particular the tilted row gives $a_n(2-v)+2-w\le2+3a_n/2$, with the sign shown in (31).

The left side forces $p=(1,0,0)$ in shifts. The entire open right side admits the constant $(0,1,0)$. Both sides are pointwise feasible, and every nonroot time has a local selection. The first test at the root retains **exactly** $p$. To check approach from the right, use $p$ outside the tilted intervals, and in a tilted interval take
\[
                         (1-a_n,0,a_n/2).
\]
This satisfies the tilted row with equality, has squared norm $1-2a_n+5a_n^2/4<1$ and tends to $p$ as the parents approach $\tau$. Before the ball cut, $C_1(\tau)$ is the two-dimensional part of the cube with $u\ge1,w=0$. Indeed (31) forces $w=0$ in the limit, and any such point can be approximated on tilted intervals by taking $w=a_n(1/2-v)_+$.

At each parent, all three types recur. Thus $D_1(t_{(n)})$ requires $w=0$ and $v\ge1/2$ because $a_n>0$ is fixed while the children of that parent approach it. These conditions within the unit ball also suffice there, by using the same point for all three types. The first refined sets at the parents therefore stay away from $p$, and $D_2(\tau)=\varnothing$. Without the ball the constant $(1,1/2,0)$ works everywhere. Here $r=k=3$, $\ell=2$ and the ball is indispensable. The initial graph is closed but a first refined singleton at the root is lost in the next test. Its own dimension zero would be the wrong input for the witness argument.

## 7. Checks, comparison and limits

### Exact finite checks

I checked the following identities using rational arithmetic on the physical simplex, independently of the geometric inequalities in the proof. For $q=0,\ldots,4$ and $\ell=1,\ldots,4$ there were 20 models. I enumerated all leaf words with letters $1,2,3$ at the specified length. These letters include all three last-letter types and both first-letter parities. They do not exhaust the possible widths.

- The 208 comparisons of squared distances from the embedded points (17) to the centres agreed with the rescaled slack formula in (16) or its auxiliary-ball version. In §6.4 the squared slacks in display units are $97/16$ for each matching feasible test and $-2207/16$ for the point violating its own indexed ball.
- On all 600 leaf words, evaluating the full coefficient vector in the final simplex gave the recursive value obtained from (19) by successive zeros or factors $h_w/2$. For each chosen all-ball witness I tested a strict point by moving towards a minimizing vertex with weight the smaller of $1/2$ and one quarter of the least positive squared slack. All 600 tests had strict budget for unit leaf amplitude and zero background, with strict ball inequalities.
- There were 1,200 tests of the constant witnesses after deleting one indexed ball. For the tilted rows there were 1,095 checks at vertices of the preceding simplex of the perturbation in §5.2. These checks gave nonpositive values for the deletion witnesses and strictly negative values for the perturbed points.
- I checked strict containment in the parent and pairwise disjointness of the closed intervals at each depth for 1,364 words of lengths one through five with letters $1,2,3,4$. For the coincident-threshold variant of §6.3, 363 words of lengths one through five with letters $1,2,3$ gave exact equality at the constant centre.
- For (28) I used the five pairs of leaf and background amplitudes $(0,0),(1,0),(0,1),(1,1),(2/3,1/5)$ on each of the 600 words. These are test inputs for the identities. The 3,000 objective checks gave the claimed restricted minimum, and 12,000 section evaluations gave both the stated cost and exactly one quarter of each original squared slack. I also checked 36,000 projections with $u=0,1/4,1/2$ and 6,000 constant-path tests after deletion.
- I tested (30) at amplitudes $0,1/3,1$ with 504 squared slack checks on the required witnesses. For (31) I checked the first 20 parent widths. In physical coordinates the tilted approximant has squared distance $2-4a_n+5a_n^2/2$ from the centre and $5a_n^2/2$ from the physical point for $p$. The tilted allowance minus cost, before multiplication, is $-a_n/2$ at $p$, zero at the approximant and $a_n/2$ at the right constant.

The induction and the continuous-time proof cover the infinitely many indices and all gap times. The finite checks do not decide the limit tests by time sampling.

### What is used from the earlier notes

[S] §§2–4 give the compact convex depth argument, the cap for unbounded standard-form systems and the optimal-support test. Its §§5–6 give the accumulating times, three types of cuts, smooth bumps and normalization used in the sharp examples. The extra row in §6.5 follows the simplex construction there. [M] §2 gives the simultaneous repair, and §9 gives the two-side ball count and the base simplex obstruction for piecewise polynomial data. The extension here concerns the depth-sensitive count (4) with only continuous data, the dimension estimate (11) for limits before the cut, and simultaneous equality in the two counts. It uses no input degrees or prescribed subdivision.

The first-loss dimension is that of the actual full correction field. A singleton initial fibre cannot be a first loss under the hypotheses. A singleton at a later stage need not have this protection. The proof of (11) uses a strict segment in a convex hull precisely to avoid assuming that later graphs are closed. The comparison in (4) permits each subfamily its own path and has no requirement that their values agree with one another. A prescription for the full problem is governed by the stable full field.

These are statements about existence of continuous paths. No Hölder bound, effective finite sampling rule or guarantee for a ceiling that changes with the deleted balls is asserted. The proof is a written argument. It makes no claim of priority or of an improvement over external results.

### Companion editions used

- [S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md). SHA-256 2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84.
- [M] [*Lipschitz corrections in intersections of Euclidean balls*](03-lipschitz-corrections-in-intersections-of-euclidean-balls.md). SHA-256 8394673e7bf3681f9e1802c758086f1d3e74abfc639886171a58d02839b44091.
