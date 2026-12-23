# Ineffective linear limits and exact ball enlargement in continuous LP corrections

**Research note (WIP).** Written proofs and local arithmetic self-checks. The mathematical argument and the full English text have passed independent written checks. It has not been peer reviewed or verified in Lean. External primary sources and priority remain unchecked. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

Consider a first-round failure of continuous LP correction that can be repaired at the failing time by enlarging the balls. A linear limit that contains the entire current allowed fibre can be discarded for the original emptiness test. The same deletion can lower the least additive increase in the ball radii that restores the fibre. We count the effective limits, ineffective limits and ball labels together. In affine dimension $d$ the sum of their three separate worst subcritical counts is at most $d+1$. The bound is sharp for every split $p+m+q=d+1$ with $p\ge2$, $m\ge1$ and $q\ge1$.

There is an endpoint obstruction even with one fixed ball in three free dimensions. At each strictly subcritical enlargement we need at most one ineffective limit to certify failure. Every fixed finite collection of them gives a smaller threshold. The family of ineffective limits is compact in Hausdorff distance and the varying halfspaces have uniform strict slack on the original ball. We give an exact criterion for reducing the ineffective class alone. Such a reduction is possible exactly when all potential improvements are eliminated within $d+1-p-q$ steps. That many steps can be necessary. A separate normal test characterizes simultaneous finite reduction of all three classes. Both the sharp counts and the failure of finite attainment occur in standard-form LPs with continuous cost and allowance. In the constructions the local threshold is also the threshold for a continuous path.

The three-coordinate example is in §3. Its two minimum squared radii are $33/8$ and $4$ in the six physical coordinates. Sections 4–5 give continuous LP realizations, including the infinite families. Section 6 distinguishes the least free dimension from the least number of nonnegative variables, and exhibits a change in the count at a second-round failure.

## 1. The test at a fixed time

### 1.1. Data and order of operations

Let $T$ be a nondegenerate compact real interval. Use Euclidean distance in the physical variable $X\in\mathbb R^n$. For fixed finite matrices $A,H$ of arbitrary ranks and continuous $b,f,c,s$ with $s\ge0$, put
\[
\begin{aligned}
 P_t&=\{X\ge0:AX=b(t)\},\qquad Q_t=P_t\cap\{HX\le f(t)\},\\
 V(t)&=\min_{P_t}c(t)^\top X,\qquad
 F_0(t)=Q_t\cap\{X:c(t)^\top X\le V(t)+s(t)\}.
\end{aligned}                                                     \tag{1}
\]
Assume $P_t$ is nonempty with finite infimum at every time. The extra rows may be absent. The original value $V$ is computed before those rows and the balls. It stays fixed when ball labels are dropped or radii increase. We use the LP facts of [C] §2.3, in particular continuity of $V$ and closedness of the graph of $F_0$.

Let $I$ be a nonempty compact Hausdorff space. The centres $z_a(t)$ and radii $R_a(t)\ge0$ are jointly continuous in time and label. For $J\subseteq I$ and $\delta\ge0$ define
\[
 K_J^\delta(t)=\bigcap_{a\in J}\overline B(z_a(t),R_a(t)+\delta),
 \qquad D_0^{J,\delta}(t)=F_0(t)\cap K_J^\delta(t).
\]
Use the whole space for an empty ball intersection. Put $K=K_I^0$ and $D_0=D_0^{I,0}$. Assume $D_0(t)\ne\varnothing$ at **every** time, with one point meeting all tests at that time.

Write $F_1=\mathcal R F_0$, $D_1^{J,\delta}=\mathcal R D_0^{J,\delta}$ and $D_1=D_1^{I,0}$, where
\[
 (\mathcal R C)(t)=\{X\in C(t):\operatorname{dist}(X,C(u))\to0
                         \text{ as }u\to t,\ u\in T\}.
\]
Distance to the empty set is infinite. A continuous selection survives refinement. For later stages iterate the same operator, so $F_{i+1}=\mathcal R F_i$ and $D_{i+1}=\mathcal R D_i$. Following [C], let $r$ be the maximum of zero and the affine dimensions of $D_0(t)$ over the times at which $D_1(t)\ne D_0(t)$. Fix $\tau$ such that
\[
                D_1(\tau)=\varnothing,\qquad F_1(\tau)\ne\varnothing . \tag{2}
\]
Thus $\ell=1$, where $\ell$ denotes the first round with an empty value somewhere in the full original field. If $F_1(\tau)$ were empty, enlarging the balls could never repair that fibre.

For all $J,\delta$ one has
\[
             D_1^{J,\delta}(\tau)=F_1(\tau)\cap K_J^\delta(\tau).   \tag{3}
\]
Here is a direct verification of the case of [C] (12) that we need. It uses the standing pointwise assumption and does not require (2). Inclusion from the left follows by forgetting constraints. For the converse, take $X$ on the right. If approximation fails along $u_j\to\tau$, pass to a sequence on which distances are bounded below by some $\eta>0$. Choose $Y_j\in F_0(u_j)$ tending to $X$ and $W_j\in D_0(u_j)$. One fixed label bounds all $W_j$, so pass to $W_j\to W\in K(\tau)$. If $W=X$ there is a contradiction already. Otherwise choose $0<\lambda<1$ with $\lambda\|W-X\|<\eta/2$. At $(1-\lambda)X+\lambda W$ the squared slack in each enlarged ball of $J$ is at least $\lambda(1-\lambda)\|X-W\|^2$. Joint continuity and compactness give uniform control of the change in squared slack on bounded sets. Thus $(1-\lambda)Y_j+\lambda W_j$ passes all the tests for large $j$, a contradiction by convexity of $F_0(u_j)$. The empty family is immediate.

Set
\[
 g(X)=\max_{a\in I}\big(\|X-z_a(\tau)\|-R_a(\tau)\big),\qquad
 \rho=\min_{X\in F_1(\tau)}g(X).                                  \tag{4}
\]
The distance test preserves closedness and convexity of individual values. One label gives coercivity. As a maximum of distances minus constants, $g$ is convex and 1-Lipschitz. Hence (2)–(3) give a positive attained minimum. Its minimizer $X_*$ is unique since the midpoint of two distinct minimizers has uniform positive squared slack at enlargement $\rho$, and the enlarged radii are bounded. The same argument applies to a nonempty finite list of balls at a positive minimum.

### 1.2. Which limits are counted

Choose once and for all a closed ball $B$ about zero whose interior contains every individual ball at every time through enlargement $\rho$. Write $C(t)=F_0(t)\cap B$, $U=C(\tau)$, $D=D_0(\tau)$, $\Pi=\operatorname{aff}U$ and $d=\dim\Pi$. All counts refer to this fixed cap. The cap is a device for representing limits. The width in (4) is measured in the original variables.

Let $\mathcal H$ be the distinct Hausdorff limits of $C(u_j)$ along sequences $u_j\to\tau$, including the constant sequence. These are nonempty compact convex sets. They form a compact family in the Hausdorff metric. Indeed the nonempty compact subsets of $B$ form a compact metric space, as in [C] §3, and the set of limits is closed by diagonalization. Each $L\in\mathcal H$ is contained in $U$ by closedness of the initial graph. Each meets $D$, as seen by passing to a convergent subsequence of points of $D_0(u_j)$. We have
\[
 F_1(\tau)\cap B=\bigcap_{L\in\mathcal H}L .
\]
To see this, apply the same approximation argument as in (3) to the fixed auxiliary ball, then test distances on all Hausdorff-convergent subsequences. This is [C] (13)–(14) at the initial stage. In particular $X_*$ lies in every limit. Since every limit meets $D$, a singleton $D$ would survive, contrary to (2). The midpoint of two distinct points of $D$ lies in the interior of $K(\tau)$. Moving from it a short way towards any point of $U$ proves $\operatorname{aff}D=\Pi$. In the notation of [C] (5), $d\le r\le k=\dim\ker A$.

Classify the limits at the **original** width by
\[
 \mathcal E=\{L\in\mathcal H:D\not\subseteq L\},\qquad
 \mathcal N=\{L\in\mathcal H:D\subseteq L\}.                        \tag{5}
\]
Call these effective and ineffective, respectively. The family $\mathcal N$ is compact in the Hausdorff metric because containment of each fixed point is closed. It includes $U$. For $E\subseteq\mathcal E$, $N\subseteq\mathcal N$ and $J\subseteq I$ write
\[
 \mathcal X(E,N,J;\delta)=
 U\cap\bigcap_{L\in E}L\cap\bigcap_{L\in N}L\cap K_J^\delta(\tau). \tag{6}
\]
An empty list imposes no restrictions. Keeping all linear limits and a nonempty $J$ recovers (3) at $\tau$ through width $\rho$. At larger widths $X_*$ still works. An arbitrary deletion of linear limits is a **local test** on (6). In general it has no interpretation as deleting rows of the LP or as a statement about the full time interval. In §4 we arrange explicit LP realizations.

Put $A_E=U\cap\bigcap_{L\in\mathcal E}L$. Deleting all of $\mathcal N$ leaves the width-zero fibre unchanged. Thus $\rho_E=\min_{A_E}g$ is positive, with a unique minimizer $X_E$, and
\[
      \rho_E=\rho\quad\Longleftrightarrow\quad
             X_E\in\bigcap_{L\in\mathcal N}L .                      \tag{7}
\]
In fact $X_*\in A_E$ and equality makes it the unique minimizer there. Conversely membership makes $X_E$ feasible for the full linear test. This criterion compares the first width of restoration. It does not imply equality of all enlarged fibres.

## 2. A joint count and an endpoint test

For $0\le\delta<\rho$ count finite sublists in one class at a time, keeping both other classes complete. Define
\[
\begin{aligned}
 p_\delta&=\min\{|E|:\mathcal X(E,\mathcal N,I;\delta)=\varnothing\},\\
 m_\delta&=\min\{|N|:\mathcal X(\mathcal E,N,I;\delta)=\varnothing\},\\
 q_\delta&=\min\{|J|:\mathcal X(\mathcal E,\mathcal N,J;\delta)=\varnothing\}.
\end{aligned}                                                      \tag{8}
\]
Here $E,N,J$ range over finite subsets of their respective classes in (6). Write $p,m,q$ for the suprema of these three counts over $0\le\delta<\rho$. A list or tuple of lists is **exact** if, keeping the unspecified classes complete, the test is empty for all $0\le\delta<\rho$ and nonempty for all $\delta\ge\rho$. The second requirement always follows from $X_*$. Cardinalities count distinct sets or labels, with repetitions removed.

**Theorem (first-round count and exact reduction).** Under (1)–(2) and the standing assumptions of §1 the following statements hold.

1. The three counts in (8) are finite and nondecreasing. They are simultaneously constant near $\rho$ from below, with
   \[
    p\ge2,\qquad q\ge1,\qquad p+m+q\le d+1 .
                                                                    \tag{9}
   \]
   In particular $m\le d-2$, with $m=0$ if and only if $\rho_E=\rho$ in (7). The smallest number of ball labels in an exact list with all linear limits kept is $q$.
2. Keep all effective limits. If any finite list of ineffective limits is exact with all balls kept, there is a jointly exact pair $N,J$ with
   \[
      |N|+|J|\le d+1-p,\qquad |N|\le d+1-p-q.                     \tag{10}
   \]
   If both classes of linear limits are finite, one may also reduce the effective class, with at most $d+1$ entries in total. An exact test has the same unique restoring point at $\rho$.
3. An exact finite list of ineffective limits exists if $\mathcal N$ is finite or if there are $Y\in A_E$ and $\sigma>0$ such that
   \[
      \overline B_\Pi(Y,\sigma)\subseteq L
                        \quad\text{for every } L\in\mathcal N .      \tag{11}
   \]
   In either case the least number of such limits with all effective limits and all balls kept is $m$.
4. For all integers $p\ge2,m\ge1,q\ge1$ there are continuous LP data with $d=k=p+m+q-1$ attaining (9) and (10). There are also data with the same counts and dimension for which **no** finite list of ineffective limits is exact. The latter failure occurs even for $p=2,m=q=1$, with continuous variation of the nontrivial ineffective halfspaces over a compact interval.
5. To keep all effective limits and reduce only the ineffective ones, use the test (11c) in §2.5. A finite exact list exists if and only if the test eliminates all improvements within $d+1-p-q$ steps. For each positive integer there is an example with that bound requiring every step. The joint reduction criterion for all three classes is (11a).

The minima in (8) permit different lists. Inequality (9) does not require a single witness realizing all three individual minima simultaneously. The proof of (10) gives a joint upper bound. The examples of §§5.1–5.2 achieve all three counts simultaneously at every width sufficiently close to the threshold from below.

### 2.1. Strict tests and the three counts

Fix $\delta<\rho$, $\delta\ge0$. Inside $U$ intersect all limits and all the sets $U\cap\overline B(z_a(\tau),R_a(\tau)+\delta)$. These are closed subsets of a compact set with empty total intersection. A finite subintersection is empty. In the $d$-dimensional affine space $\Pi$, an inclusion-minimal such list has at most $d+1$ entries. Indeed, choose a point satisfying the remaining constraints for each omitted entry. More than $d+1$ points give an affine dependence, hence equal convex combinations on disjoint nonempty lists. Each constraint accepts the combination on at least one list, a contradiction.

After restoring the two other classes in turn, the retained count in each class is at least its minimum in (8). This proves the sum bound at $\delta$. Every finite certificate of emptiness must include at least one ball since all limits share $X_*$. With no effective limit the set $D$ survives. A single effective limit meets $D$, and every ineffective limit contains $D$. Thus $p_\delta\ge2$. These arguments use the classification before enlargement. Each count is nondecreasing by inclusion of the enlarged tests. Bounded integer-valued monotone functions equal their suprema on a common left neighbourhood of $\rho$, which proves (9). At width zero $m_0=0$. The equivalence between $m=0$ and (7) follows by testing all subcritical widths.

### 2.2. Freezing ball labels

Let $\delta_j\uparrow\rho$ strictly from below. Choose witnesses for $q_{\delta_j}=q$, omitting a finite initial segment. The image of $I$ under $a\mapsto(z_a(\tau),R_a(\tau))$ is compact in Euclidean space. Order each list arbitrarily and pass to a converging subsequence of the $q$-tuples of data. Choose labels for the limiting entries. A point of the complete linear intersection meeting the limiting tests at any $\delta'<\rho$ would meet the original tuples at $\delta_j$ for all large $j$, a contradiction. This gives an exact list of at most $q$ labels, and (8) bounds its size below by $q$. This is the fixed-time compactness argument of [C] §4.2. It does not require sequential compactness of $I$ itself.

Now suppose some finite $N_0$ is exact with both other classes complete. Repeat §2.1 at $\delta_j$ using only $N_0$ on the ineffective side. Each retained effective count is at least $p$ for large $j$, since restoring even the omitted ineffective constraints preserves emptiness. The ball count is at least $q$ by the same reasoning. Restore all effective limits. The retained ineffective sets form a subset of $N_0$ and the remaining ball count is bounded. Pass to a subsequence with this subset and the ball count constant, then freeze the ball data as above. This proves (10). If both linear classes are finite we can freeze both retained lists before taking the ball limit. At a positive exact threshold, uniqueness follows from the same midpoint argument as for (4).

### 2.3. A sufficient common interior condition

With $\mathcal N$ finite one can freeze a minimizing $m$-element list directly by subsequence. Under (11), take $m$-element lists $N_j$ excluding width $\delta_j$, keeping all effective limits and balls. The case $m=0$ is immediate. By Hausdorff compactness we may write the lists as $L_{j,1},\ldots,L_{j,m}$ with $L_{j,i}\to L_i\in\mathcal N$.

Suppose $X\in A_E\cap\bigcap_i L_i$ has $g(X)<\rho$. For some small fixed $0<\lambda<1$, the point $X'=(1-\lambda)X+\lambda Y$ is still in $A_E$ and satisfies $g(X')<\rho$. Choose $X_{j,i}\in L_{j,i}$ tending to $X$ for every $i$. All these points lie in $\Pi$. For large $j$ we have simultaneously
\[
 Y_{j,i}=Y+\frac{1-\lambda}{\lambda}(X-X_{j,i})
 \in\overline B_\Pi(Y,\sigma)\subseteq L_{j,i},\qquad
 X'=(1-\lambda)X_{j,i}+\lambda Y_{j,i}.
\]
Thus the **same** $X'$ belongs to every $L_{j,i}$ and eventually passes the balls at $\delta_j$, a contradiction. The limiting list is exact and has size $m$ after repetitions are removed, by (8). This proves part 3. The proof uses the centre in (11) as a point passing the effective tests. A common neighbourhood around some point of $D$ is insufficient, as §5.2 shows.

At later rounds a limit of a refined linear field need not lie in the current linear fibre. The proof of $p_\delta\ge2$ uses this inclusion at the first round, as does the relative-space argument for (11). Section 6.3 shows why the first inequality in (9) can fail at a later round. One consequence does extend. In the setting of [C], at any first empty round $\ell$ with $F_\ell(\tau)\ne\varnothing$, a change of finite positive threshold caused by dropping ineffective limits requires $k\ge3$. For $\ell=1$ this follows from (9). For $\ell\ge2$, [C] Theorem 1 gives a nonempty ball witness of size at most $r-\ell$, since the empty ball family would leave the linear test nonempty. Hence $k\ge r\ge\ell+1\ge3$.

### 2.4. A finite normal test for exactness

There is a direct way to decide what has to be represented at the threshold. This is a criterion at the full restoring point. It assumes that point is known.

Write $W=\Pi-\Pi$ for the direction space, $P_W$ for orthogonal projection onto it, and
\[
 \mathcal A=\{a:\|X_*-z_a(\tau)\|=R_a(\tau)+\rho\},\qquad
 u_a=P_W\frac{X_*-z_a(\tau)}{\|X_*-z_a(\tau)\|}\quad(a\in\mathcal A).
\]
For a linear limit $L$ let $\mathcal M(L)$ be the vectors $h\in W$ with $\langle h,Y-X_*\rangle\le0$ for every $Y\in L$. The same notation applies to $A_E$. Convex hulls and generated cones below use **finite** combinations, with no closure operation.

There is an exact finite triple $E,N,J$ if and only if
\[
  0\in\operatorname{conv}\{u_a:a\in\mathcal A\}
           +\operatorname{cone}\bigcup_{L\in\mathcal H}\mathcal M(L).
                                                                    \tag{11a}
\]
Here $U$ itself is available as a limit and is always imposed. If we keep all effective tests and $A_E$ is locally polyhedral at $X_*$, there is an exact finite ineffective list if and only if (11a) holds with $\mathcal H$ replaced by $\{A_E\}\cup\mathcal N$. This applies in particular to every finite effective family.

First, every *individual* linear limit in this first-round problem is locally polyhedral at $X_*$. Choose a small closed coordinate box $P$ about $X_*$ in the interior of the cap. If $C(t_j)\to L$, the sets $F_0(t_j)\cap P$ are eventually nonempty and converge to $L\cap P$. Outer inclusion follows from compactness. For inner approximation first move a given point of $L\cap P$ slightly towards $X_*\in L\cap\operatorname{int}P$, then approximate the resulting interior point. Compactness gives the uniform distance test by a finite net. The truncated polyhedra have a common bound on their numbers of defining rows, so also on their numbers of vertices. Indeed at a vertex some $n$ independent active rows determine the point, writing equalities as pairs. If the active rows fail to span, move in both directions in their common kernel until a further independent row binds. Iteration expresses the initial point as a convex combination of vertices. Pass to a subsequence of padded vertex lists in $P$. The limit is the convex hull of the finite limiting list, hence polyhedral, for example by eliminating the barycentric coefficients from its linear description. This argument also covers $U$.

To prove sufficiency of (11a), retain the labels and limits in a representing sum. If $Y$ passes the selected linear tests and meets all the selected balls at a strictly smaller width, then $\langle u_a,Y-X_*\rangle<0$ for every retained label, by the supporting inequality for distance at $X_*$. All retained linear normals have nonpositive pairing with the same displacement. This contradicts the representing sum. The same proof works with $A_E$ held fixed.

For necessity take an exact finite test, using §2.2 to make the balls finite when needed. In $\Pi$ list all active row normals of the retained local polyhedral descriptions, including the fixed background set $U$ or $A_E$. Every such normal supports its own entire set, by taking short segments from $X_*$. At least one retained ball is tight, or all would pass at a smaller width. Form the convex hull of the retained tight gradients plus the cone of the listed rows. This sum is closed, since the hull is compact and the cone is finitely generated. For the latter fact, remove dependencies from each nonnegative representation until its generators are independent, giving a finite union of closed cones.

If the sum misses zero, the negative of its nearest point to zero has strictly negative pairing with all the retained tight gradients and nonpositive pairing with all the listed rows. This follows by differentiating squared norm on segments from the nearest point and then along the generating rays. A sufficiently short step in that direction preserves every retained linear test and strictly improves the maximum retained excess. The gradients exist because $\rho>0$. This contradicts exactness and proves (11a). Equivalently one can compress a representation in $W\times\mathbb R$ by using $(u_a,1)$ and $(h,0)$ to generate $(0,1)$. Eliminating dependencies leaves at most $d+1$ terms. The criterion gives no algorithm for finding all limiting normals from general continuous data.

### 2.5. Keeping all effective limits, including a nonpolyhedral intersection

We now give the exact criterion for the ineffective class alone. It takes advantage of the single varying budget row in (1).

**One row per ineffective limit.** Every $L\in\mathcal N$ other than $U$ has a representation
\[
             L=U\cap\{X:\langle n_L,X\rangle\le b_L\},
             \qquad n_L\in W,\quad \|n_L\|=1 .                      \tag{11b}
\]
To see this, choose $C(t_j)\to L$. For $X\in L$ take $X_j\in C(t_j)$ tending to $X$. For any $Y$ in the relative interior of $U$ and strictly inside the cap, $X_j+Y-X$ eventually meets every fixed-normal linear constraint at $t_j$. Indeed, equalities are unchanged by the displacement $Y-X$. Any row of $HX\le f(\tau)$ or $-X\le0$ tight at $Y$ is constant on $U$ and is also unchanged by the displacement. The remaining fixed-normal inequalities and the cap pass by strictness at $Y$. Only the cost inequality remains.

If $P_W c(t_j)=0$ along a subsequence, all such $Y$ belong to $L$ and $L=U$ by density. Otherwise pass to a subsequence on which the normalized projections converge to a unit $n_L$. Whenever $\langle n_L,Y-X\rangle<0$, the displacement decreases the cost for large $j$. Thus $Y\in L$. Take $X$ maximizing $\langle n_L,X\rangle$ on $L$, with maximum $b_L$. Since $D\subseteq L$ spans $\Pi$, the minimum of the same functional on $U$ is strictly below $b_L$. Consequently the points $Y$ just considered are dense in the right side of (11b), by mixing with a relative interior point strictly inside the cap and strictly below $b_L$. This proves (11b).

**Eliminating improvements.** Fix one representation (11b) per proper ineffective limit. Only rows tight at the restoring point are used. Set
\[
\begin{aligned}
 \mathcal C_*&=\operatorname{cone}\{n_L:L\in\mathcal N\setminus\{U\},\ \langle n_L,X_*\rangle=b_L\},\\
 \mathcal P_0&=\{Y-X_*:Y\in A_E,\ g(Y)<\rho\},\\
 \mathcal B_j&=\{h\in\mathcal C_*:\langle h,v\rangle\ge0
                                      \text{ for all }v\in\mathcal P_j\},\\
 \mathcal P_{j+1}&=\{v\in\mathcal P_j:\langle h,v\rangle=0
                                      \text{ for all }h\in\mathcal B_j\}.
\end{aligned}                                                        \tag{11c}
\]
The empty generating set gives the cone $\{0\}$. We continue to use finite conic combinations. All these sets are convex. The sets $\mathcal P_j$ need not be closed and none contains zero. This iteration is in the direction space at **one fixed time**. It does not refine the time field again.

Put $M=d+1-p-q$. Keep all effective limits and all balls. Then
\[
 \boxed{\quad
 \big(\exists N\subseteq\mathcal N\text{ finite and exact}\big)
 \quad\Longleftrightarrow\quad \mathcal P_M=\varnothing .
 \quad}                                                            \tag{11d}
\]
One can use $d-2$ in place of $M$ without knowing the counts. More precisely, a finite exact list of $h$ ineffective limits forces extinction within $h$ steps. In §5.3 the full bound $M$ is needed for arbitrarily large $M$.

*From extinction to a finite list.* At each of the finitely many steps leading to extinction take a basis for the span of $\mathcal B_j$ from $\mathcal B_j$ itself, and retain the finitely many rows used in its conic representations. If a strict improvement passed all these rows, its displacement would belong to $\mathcal P_0$. Inductively, it would pair nonpositively with every chosen combination, by feasibility of the tight rows, and nonnegatively by the definition of $\mathcal B_j$. The pairings vanish, putting the displacement in $\mathcal P_{j+1}$. This contradicts extinction. The selected limits therefore preserve the exact threshold.

*From a finite list to extinction.* Given such a list, discard $U$ if listed. Take its $\nu\le h$ tight rows and let $T_*:W\to\mathbb R^\nu$ collect their pairings. For every $j$,
\[
            T_*(\mathcal P_j)\cap\mathbb R^\nu_{\le0}=\varnothing .
\]
Indeed, for a vector in $\mathcal P_j$ passing these homogeneous inequalities, a short positive step from $X_*$ stays in $A_E$, satisfies the remaining finitely many slack rows and strictly improves $g$ by convexity. This would violate exactness. With no tight rows, $\mathcal P_0$ must already be empty.

For a nonempty $\mathcal P_j$ put $Y=T_*(\mathcal P_j)$ and $S=\operatorname{span}Y$. There is a vector $\mu\ge0$ in $\mathbb R^\nu$ with $\mu^\top y\ge0$ on $Y$ and strict inequality somewhere. The following separation argument handles the possible open boundary. In $S$ separate $Y$ from the cone $K'=S\cap\mathbb R^\nu_{\le0}$. A nonzero linear functional $a\in S$ is nonnegative on $Y$ and nonpositive on $K'$. For instance, $0\notin Y-K'$, so zero is outside or on the boundary of its closure. An interior zero would lie in a simplex of points of $Y-K'$ by perturbing a small enclosing simplex, contradicting convexity. In the outside case take the vector from zero to the nearest point. In the boundary case take exterior points tending to zero, project them onto the closure, and pass to a limit of the unit vectors directed from the exterior points to their projections. In both cases splitting the resulting inequality on $Y-K'$ gives the stated signs. There is strict inequality somewhere on $Y$ because $Y$ spans $S$.

The functional $a$ belongs to the closed cone generated by the projections of the coordinate vectors onto $S$. Otherwise let $b$ be its projection onto that cone. Then $a-b$ is orthogonal to $b$ and pairs nonpositively with every generator. As $a-b\in S$, its coordinates are nonpositive, so it belongs to $K'$. But $\langle a,a-b\rangle=\|a-b\|^2>0$. Taking the nonnegative coefficients gives $\mu$ as claimed. Thus the combination of tight rows with weights $\mu$ belongs to $\mathcal B_j$. Its pairing vanishes throughout $\mathcal P_{j+1}$ and is positive somewhere on $\mathcal P_j$. The dimension of $\operatorname{span}T_*(\mathcal P_j)$ must drop at every nonempty step. This proves extinction within $\nu$ steps. Finally (10) supplies an exact ineffective list of size at most $M$ whenever any finite one exists, proving (11d).

This test uses the complete effective intersection, the actual limiting rows and the full threshold point. The bound counts eliminations once these objects are known. It does not bound the number of time samples required to recover them.

## 3. The three-coordinate calculation

Write $v=(x,y,z)$ and
\[
 \Phi(v)=(2+x,2-x,2+y,2-y,2+z,2-z).
\]
The nonnegative physical variables form three pairs, each summing to 4. This standard-form feasible set is the image of $[-2,2]^3$. Use the single ball with centre $\Phi(0)$ and physical radius $\sqrt2$. Since
\[
       \|\Phi(v)-\Phi(w)\|^2=2\|v-w\|^2,                             \tag{12}
\]
its restriction is the shift unit ball. A physical radius of 1 would already violate pointwise feasibility at times imposing $x\ge1$.

At the accumulation time $\tau=0$ the initial linear fibre is the whole box in shift coordinates. The only nontrivial limiting tests are
\[
      x\ge1,\qquad y\ge1,\qquad x+y+z\le7/4.                         \tag{13}
\]
Section 4 realizes them as actual limits. The first two tests meet the original ball separately at $(1,0,0)$ and $(0,1,0)$. The third contains the entire shift unit ball since $\sqrt3<7/4$. It is ineffective. The first two already exclude the unit ball in conjunction.

With the third test retained, the bounds $x,y\ge1$ force $z\le-1/4$, so the unique nearest shift is $(1,1,-1/4)$. Omitting it gives $(1,1,0)$. Write $\delta$ for the amount added to the **physical radius**, as in (4).

| Test | Minimum squared shift distance | Minimum squared physical radius | Least $\delta$ |
|---|---:|---:|---:|
| All three | $33/16$ | $33/8$ | $\sqrt{33/8}-\sqrt2$ |
| Effective only | $2$ | $4$ | $2-\sqrt2$ |

The decrease in additive width is $\sqrt{33/8}-2$. In the half-open interval $[2-\sqrt2,\sqrt{33/8}-\sqrt2)$ the two tests give opposite answers. At the upper endpoint both are feasible. This example uses the minimum possible free dimension and, by (9), the minimum numbers of effective limits, required ineffective limits and balls for a first-round change of this kind.

## 4. Realizing the limits in time

We give the construction explicitly since imposing all of (13) at one ordinary time would break the pointwise hypothesis.

Take $T=[0,1]$, $t_n=2^{-n}$ and $\varphi_n(t)=(t_n/4-|t-t_n|)_+$ for $n\ge1$. The closed supports are disjoint since $5t_{n+1}/4<3t_n/4$. On each open pulse impose one halfspace $a_n^\top v\le b_n$ on the box. In (13) repeat the three tests cyclically. For each pair of physical variables set
\[
 (c_{2j-1}(t),c_{2j}(t))=\varphi_n(t)(a_{n,j}/2,-a_{n,j}/2),
 \qquad s(t)=\varphi_n(t)(b_n+2\|a_n\|_1).                         \tag{14}
\]
Off all open pulses set $c=s=0$, including at zero. On a pulse the cost is $\varphi_n a_n^\top v$, its true minimum is $-2\varphi_n\|a_n\|_1$, and the ceiling is $\varphi_n b_n$. The allowance is nonnegative because each halfspace meets the box. The slopes of the tents have magnitude one. Uniform boundedness of the coefficient lists gives Lipschitz data, including at zero. For points on different supports, the two heights are bounded in sum by the distance between the times, using the intervening zero endpoints.

More generally, the same pulse construction works on any fixed $Q\subseteq P$ with fixed balls whenever a test $l_n^\top X\le\beta_n$ has finite true lower value $v_n=\min_{P}l_n^\top X$, meets $Q$ and all original balls simultaneously, and $l_n,\beta_n,v_n$ are uniformly bounded. Use $c=\varphi_n l_n$, $s=\varphi_n(\beta_n-v_n)$ on that pulse. At gaps and endpoints there is no cost restriction. These are ordinary continuous data in (1). The test itself is recovered only where $\varphi_n>0$.

Here is the full calculation of the refinement. Denote by $H_n$ the halfspace on pulse $n$. We use a recurrent list in which each listed halfspace appears infinitely often. Let $K'$ be any fixed intersection of some of the enlarged balls, or the whole space for the linear problem. At a time inside pulse $n$, the initial fibre is $Q\cap H_n\cap K'$. Outside all open pulses it is $Q\cap K'$. For the first refinement the result is
\[
 \begin{cases}
 Q\cap K'\cap\bigcap_{n\ge1} H_n,&t=0,\\
 Q\cap K'\cap H_n,&t\in[3t_n/4,5t_n/4],\\
 Q\cap K',&\text{otherwise}.
 \end{cases}                                                       \tag{15}
\]
At a pulse endpoint, approach from its interior imposes the closed cut and the gap adds nothing. A point at zero must pass each listed cut by approaching along its repeated peaks. Conversely each point passing all the cuts gives a constant selection on the whole interval. This proves (15), including the possibility of an empty value at zero. Further refinements make no changes, by the same local tests away from zero and the constant selections at zero. The boundary points of a pulse can lose values in the first refinement but retain a nonempty fibre whenever each individual test is feasible under the original balls.

For (13), the first two pulse types have their stated witnesses and the third admits the shift origin. The cap can contain the entire box. The Hausdorff limits at zero are exactly the box and its three halfspace cuts, since this is a finite list, each occurring arbitrarily close to zero. First emptiness occurs only at zero, in round one, at the original width. Equation (15) proves that the two local widths of §3 are also the exact path widths for two actual LPs. To realize the deletion in the second LP set both $c$ and $s$ to zero on the third type of pulse. No change to the other pulses or to the underlying feasible set is needed.

## 5. Sharpness for every split of the count

Fix integers $p\ge2$, $m\ge1$, $q\ge1$. Put $\gamma=1/4$. Take shift coordinates
\[
 v=(x,z,w)\in[-2,2]^{p+m+q},\qquad \sum_{j=1}^q w_j=0 .
\]
Use the pair embedding (12) coordinate by coordinate, with $x\in\mathbb R^p$, $z\in\mathbb R^m$ and $w\in\mathbb R^q$. Choose the cap large enough to contain the whole feasible box. Impose the zero sum of $w$ by one extra **equality in $A$**, using pair differences. There are no rows of $H$. When $q=1$ the single $w$ coordinate is zero and its pair may be omitted. The kernel dimension is $k=p+m+q-1$. The cuts use only $x,z$, so (14) still uses the true minimum on the equality fibre.

In the $w$ coordinates put $u_j=e_j-\mathbf1/q$ and $\alpha=(q-1)/q$. Use $q$ balls with physical centres $\Phi(0,0,u_j)$, all of physical radius
\[
                            R=\sqrt{2(1+\alpha)} .
\]
In shift units the squared distances to the centres are
\[
        \|x\|^2+\|z\|^2+\|w\|^2+\alpha-2w_j .                      \tag{16}
\]
Their average is $\|v\|^2+\alpha$. Thus passing all original ball tests implies $\|v\|\le1$. Conversely any $w=0$ vector with $\|v\|\le1$ passes all of them. The shift origin is interior to the ball intersection relative to the equality space, so $d=r=k$ once the first failure is proved.

### 5.1. Finite linear lists

Cycle the pulses of §4 through
\[
 E_i:\ x_i\ge1\quad(1\le i\le p),\qquad
 N_j:\ \sum_{i=1}^p x_i+z_j\le p-\gamma\quad(1\le j\le m).          \tag{17}
\]
Here and below a named halfspace stands for its section of the feasible box when viewed as a linear limit. Each $E_i$ meets all balls at the corresponding unit vector and excludes zero. Each $N_j$ contains the original ball intersection strictly, since $\sqrt{p+1}<p-\gamma$ for $p\ge2$. This proves both pointwise feasibility and the claimed effectiveness classification. Two different $E_i$ already preclude intersection with the balls in the first refinement at zero. Nonzero times remain feasible after one refinement by (15).

The complete linear test forces $x_i\ge1$ and $z_j\le-\gamma$. Equation (16) and averaging give the unique minimizing point and exact width
\[
 v_*=(\mathbf1_p,-\gamma\mathbf1_m,0),\qquad
 S_*=2(p+m\gamma^2+\alpha),\qquad
 \rho=\sqrt{S_*}-R .                                                \tag{18}
\]
Here $S_*$ is the minimum squared physical radius. The constant $v_*$ reaches the width on the whole interval. In particular $F_1(0)$ is nonempty. Dropping all $N_j$ replaces $m\gamma^2$ by zero.

Each of the following single deletions lowers the critical width strictly.

- Without $E_i$, set $x_i=0$, every other $x$ coordinate to 1, and $z=w=0$. The remaining linear tests hold and the maximum squared physical distance is $2(p-1+\alpha)<S_*$.
- Without $N_j$, change just $z_j$ in $v_*$ to zero. The maximum falls by $2\gamma^2$.
- Without ball $j$, take $w=-u_j/q$ in $v_*$. For $q>1$ the change in each remaining squared **shift** distance is $(\alpha-2)/q^2<0$, using $\langle u_j,u_l\rangle=-1/q$ for $l\ne j$. For $q=1$ there is no remaining ball test.

All displayed points obey the box and the zero sum. There are only finitely many deletions, so for all $\delta$ sufficiently close to $\rho$ from below, omitting even one of the named tests admits a point at that width. These points also work as constant paths in the deletion models. The redundant limit $U$ costs no entry. Consequently the counts of (8) near $\rho$ are precisely $p,m,q$, and (9)–(10) are sharp. For $p>2$ the original effective count $p_0$ is only two. The near-threshold count can therefore be larger.

### 5.2. A compact family with no exact finite list of ineffective limits

Keep the same $E_i$ and balls. Replace the $m$ additional cuts in (17) by
\[
 N_{j,\lambda}:\quad
       \sum_{i=1}^p x_i+\lambda(z_j+\gamma)\le p+\lambda^2,
       \qquad 0\le\lambda\le 1/8,\quad 1\le j\le m.                \tag{19}
\]
The $\lambda=0$ cut is common to the $m$ families. Use only rational parameters in the actual pulse list, including zero. Enumerate them together with the $E_i$ and concatenate the first one, first two, first three, and so on. Each listed test recurs infinitely often.

All cuts (19) have uniform strict slack on the original ball intersection and are ineffective, since
\[
  \sqrt{p+\lambda^2}\le\sqrt{p+1/64}<p-1/32
                  \le p+\lambda^2-\lambda\gamma .
\]
The origin works on every pulse of this type. The linear sections depend Hausdorff continuously on $\lambda$. For the outer inclusion take converging points and use the closed inequalities. For the inner approximation, move any section point slightly towards the origin. The origin has uniform strict slack, so these mixtures satisfy all nearby cuts, uniformly over section points by boundedness of the box. Letting the mixing weight tend to zero proves the assertion. Thus the complete list of linear limits at zero consists exactly of $U$, the $E_i$ and (19) for all real parameters in the interval. Every such parameter is approached along peaks, and any sequence has a subsequence of a single type with convergent parameter if needed. The nontrivial ineffective family is compact and connected, as the parameter intervals share the cut at zero.

Passing all $E_i$ and the zero-parameter cut forces $x_i=1$. Dividing the remaining inequalities by $\lambda>0$ now gives $z_j\le-\gamma+\lambda$ for all such $\lambda$, hence $z_j\le-\gamma$. Conversely these conditions suffice. The root linear test therefore imposes $x_i=1$ and $z_j\le-\gamma$ within the original equality fibre. Its critical point, minimum and path width are again given by (18), though the feasible linear sets in the two versions can differ.

For any finite list $N$ from the ineffective class let $\lambda_j$ be the smallest **positive** retained parameter in family $j$, and put $b_j=\gamma-\lambda_j$ if one exists, $b_j=0$ otherwise. With all $E_i$ and all balls retained, the exact minimum squared physical radius is
\[
                       S(N)=2\left(p+\alpha+\sum_j b_j^2\right).     \tag{20}
\]
Indeed $\sum x_i\ge p$ forces $z_j\le-b_j$ whenever a positive parameter is retained. Without such a parameter there is no requirement on $z_j$ beyond the box. Averaging (16) gives the lower bound, and $x_i=1$, $z_j=-b_j$, $w=0$ achieves it even if the zero-parameter cut is present. Hence $S(N)<S_*$ for **every** finite list. This includes lists chosen from all actual Hausdorff limits, even ones absent from the countable pulse schedule.

On the other hand, one sufficiently small positive rational parameter per family makes $S(N)$ as close to $S_*$ as desired. Therefore $m_\delta\le m$ for each $\delta<\rho$. Near $\rho$ every family needs a positive parameter, since omitting one entire positive-parameter family saves at least $2\gamma^2$ in squared radius. The same $E_i$ and ball deletion witnesses as in §5.1 work here. For the former, $p-1+\lambda\gamma\le p+\lambda^2$. Thus the three counts again equal $p,m,q$ near $\rho$, and the corresponding subcritical lists can be chosen jointly. This proves part 4 of the theorem.

In particular, for $p=2,m=q=1$ this construction has exactly the two extreme radii of §3. At a width
\[
             2-\sqrt2\le\delta<\sqrt{33/8}-\sqrt2
\]
a finite ineffective list certifies failure, with the other classes complete, exactly when it contains a parameter satisfying
\[
        0<\lambda<\gamma-\sqrt{(\sqrt2+\delta)^2/2-2}.              \tag{21}
\]
Equality at the right makes that single test feasible. The right endpoint of (21) divided by $\rho-\delta$ tends to $\sqrt{33/2}$, by rationalizing the difference. The required positive parameters approach zero. Their limiting cut only enforces $\sum x_i\le2$, and loses the bound on $z_1$. This explains why taking a limit of finite linear witnesses fails. In particular (11) fails because $A_E$ forces $\sum x_i\ge p$ and the zero-parameter limit bounds the sum by $p$. A neighbourhood of the origin lies in every ineffective section, but its centre fails the effective tests.

In (11c) the only tight proper ineffective row in this three-dimensional example is $x_1+x_2\le2$. The displacement from the restoring shift $(1,1,-\gamma)$ to $(1,1,0)$ pairs to zero with it and survives every elimination. This is the obstruction in (11d) expressed directly at the restoring point.

For finitely many rational choices in (19), including zero if selected, keeping just those pulses and the effective pulses realizes the indicated reduction on the original time interval. A finite list involving irrational parameters can be realized by cycling through that list and the effective tests in a new schedule. With all ineffective pulses suppressed, (15) still excludes a continuous path at width zero. The change concerns how far the balls must be enlarged to admit one.

### 5.3. Sharpness of the elimination count with all effective limits kept

Fix $m\ge1$. We construct a case where (11c) takes precisely $m=d+1-p-q$ steps, while the first empty time-refinement round is still one. For $m\ge2$ this also separates exact reduction of the ineffective class from exact reduction of all three classes. The scalar $s$ used below for a perturbation or as an argument of $\psi$ is local to this calculation.

Use the pair embedding (12) on the box in $d=m+3$ shifts $(x,y,z_1,\ldots,z_m,w)$ with one fixed shift unit ball. Take a cap containing the whole box. Use the same $\gamma=1/4$ and define
\[
 \psi(s)=\max_{0\le\lambda\le1/8}(2\lambda s-\lambda^2),\qquad
 f_m=w+\gamma,\qquad f_i=\psi(f_{i+1}-z_{i+1})\quad(i=m-1,\ldots,1).
                                                                    \tag{21a}
\]
Here $\psi$ is zero exactly for $s\le0$, is $s^2$ for $0\le s\le1/8$, and is $s/4-1/64$ thereafter. Impose the following tests as individual recurrent cuts, expanding the last effective test as explained below.
\[
\begin{aligned}
 \text{Effective}\quad & x\ge1,\qquad y\ge1,\qquad z_1\ge f_1,\\
 \text{Ineffective}\quad & x+y+z_i\le2\qquad(1\le i\le m).
\end{aligned}                                                        \tag{21b}
\]
To expand $f_1$, fix $\lambda=(\lambda_1,\ldots,\lambda_{m-1})\in[0,1/8]^{m-1}$. Write
\[
 L_m^\lambda=w+\gamma,\qquad
 L_i^\lambda=2\lambda_i(L_{i+1}^\lambda-z_{i+1})-\lambda_i^2
       \quad(i=m-1,\ldots,1).
\]
The actual linear cuts are $z_1\ge L_1^\lambda$. Maximizing over all tuples recovers $f_1$ because every multiplier $2\lambda_i$ is nonnegative. A countable dense list of rational tuples suffices on the pulses. For $m=1$ there is one empty tuple and one affine row.

At $z=w=0$ every expanded affine expression lies in $[-1/4,1/4]$, by induction using $2\lambda_i\le1/4$ and $\lambda_i^2\le1/64$. Each such test passes strictly at $e_{z_1}$ and fails at $-e_{z_1}$. Its box sections vary continuously in the Hausdorff metric by the mixture argument of §5.2 with $e_{z_1}$ as the strict point. Compactness of the tuple cube and recurrence give exactly these limiting cuts, the other listed cuts and the box. The ineffective rows have strict slack throughout the original ball because $\sqrt3<2$. All coefficients are bounded for fixed $m$. Thus §4 realizes the construction with pointwise feasibility and the claimed split.

For a point passing all linear tests, the bounds $x,y\ge1$ imply $z_i\le0$ for every $i$. Since $f_i\ge0$ for $i<m$, the inequalities $z_1\ge f_1$ and $z_1\le0$ first give $z_1=0$ and $z_2\ge f_2$ when $m>1$. Iteration yields $z_i=0$ for $i<m$ and $0\ge z_m\ge w+\gamma$. This also gives the last inequality directly when $m=1$. The nearest shift is uniquely
\[
     v_*=(1,1,0,\ldots,0,-\gamma),\qquad
     \rho=\sqrt{2(2+\gamma^2)}-\sqrt2 .
\]
The displayed shift passes all linear tests and has the least possible squared norm, since $w\le-\gamma$. The first two cuts jointly exclude the unit ball. For (11c) we identify each displacement with the difference from $v_*$ in shift coordinates. Positive scaling of a row has no effect on the cones. The $m$ tight ineffective pairings are $x+y-2+z_i$.

Near $\rho$ all $m$ ineffective rows are necessary. Omitting row $i$, take $x=y=1$, $w=-\gamma+s$ with small $s>0$, $z_j=0$ for $j\ne i$ and $z_i=f_i$. All other ineffective rows hold with equality. The recursion gives $f_j=0$ for $j<i$, so the point satisfies the effective tests. For small $s$, $f_i=s^{2^{m-i}}\le s$. The change in squared shift norm from $v_*$ is at most $-2\gamma s+2s^2<0$. For the effective count both $x\ge1$ and $y\ge1$ are needed. If one is removed, set its coordinate to zero, the other to 1, $z=0$ and $w=-\gamma$. At least one expanded row is also needed, since with none, $x=y=1$, $z=w=0$ improves the radius. Thus $p\ge3$, and $q=1$. By (9) we have $p=3$ and $M=m$.

To see the exact number of eliminations, call a shift an improvement when it passes all effective tests and has squared shift norm less than $2+\gamma^2$. At the start of step $i$, $1\le i\le m$, the set $\mathcal P_{i-1}$ consists precisely of displacements of improvements with the first $i-1$ pairings zero. For $i>1$ this means $x=y=1$ and $z_j=0$ for $j<i$. In all cases $z_i\ge f_i$. This is the induction assertion, starting with the definition of $\mathcal P_0$.

For $i<m$ the $i$-th pairing is nonnegative throughout the surviving set. A nonnegative combination involving a positive coefficient at a later index $j>i$ fails to be nonnegative there. Indeed take $x=y=1$, $w=-\gamma+s$, $z_j=-s$, $z_i=f_i$ and every other $z$ coordinate zero. For $0<s\le1/16$, the backwards recursion gives $0\le f_i\le4s^2$, since $f_m=s$, each subsequent argument of $\psi$ is at most $2s$, and $4s^2\le s$. Earlier rows in the recursion are satisfied with equality. The change in squared norm is at most $-2\gamma s+2s^2+16s^4<0$ for sufficiently small $s$. With fixed coefficients $\beta_k\ge0$ and $\beta_j>0$ the pairing is at most $4\beta_i s^2-\beta_j s$, strictly negative for small $s$. All remaining pairings vanish. Hence (11c) sets exactly the $i$-th additional pairing to zero. This forces $z_i=0$ and $z_{i+1}\ge f_{i+1}$, proving the next induction assertion. At the last step $w>-\gamma$ for every improvement by the norm bound, so $z_m\ge w+\gamma>0$ eliminates them all. Nonemptiness before each step follows from the corresponding omission point above. This proves sharpness.

For $m\ge2$, even retaining all ineffective rows, no finite effective list is exact. Set $x=y=1$, $z=0$, $w=-\gamma+s$. Each retained expanded row with $\lambda_1>0$ is strictly slack at $s=0$ because its right side is at most $-\lambda_1^2$. Rows with $\lambda_1=0$ simply require $z_1\ge0$. A small positive $s$ therefore works for any finite list and strictly improves the radius. This explains the need to specify which class is held complete in (11d).

## 6. Dimension and the role of the round

### 6.1. One ball with no extra inequalities

For a strict decrease in a finite positive threshold, the free dimension $k$ must be at least three by §2.3. In the class with one ball and no $H$, the minimum **physical variable count** is four. Here the class allows any fixed equality matrix, including a matrix of rank zero.

Indeed, with three variables one must have rank zero. Feasibility makes $P_t$ the whole nonnegative orthant. Finite lower values force $c(t)\ge0$ coordinatewise and $V(t)=0$. Every $F_0(t)$ is downward closed within the orthant. Its first refinement is already stable. If $X\in F_1(t)$, then for each $\epsilon>0$, $(X-\epsilon\mathbf1)_+$ belongs to every nearby $F_0(u)$ by approximation and downward closure. It therefore belongs to $F_1(u)$ throughout an open neighbourhood of $t$ in $T$. Letting $\epsilon$ decrease to zero proves stability. If $D_1$ is everywhere nonempty, the argument of (3) applied to $F_1$ now yields $D_2=D_1$. Thus a first empty round can only be round one.

At such a failure with a threshold change, (9) forces $d=3$ since $m\ge1$. We must have $s(\tau)=0$, since at positive allowance one could first scale any point of $F_0(\tau)$ slightly towards zero and then pass the same cost test at nearby times, obtaining $F_1(\tau)=F_0(\tau)$. Thus $c(\tau)=0$ by full dimension. In particular $F_0(\tau)$ is the entire orthant.

Every $L\in\mathcal H$ is downward closed there. The cap about zero preserves this property, and for a limit point $X$ approached by $X_j$ one can approximate any $0\le Y\le X$ by the coordinatewise minima $Y\wedge X_j$. Write $Z$ for the positive part of the ball centre at $\tau$. Projection onto the orthant gives $Z\in D$, since $D$ is nonempty. For $X\in A_E$, the point $X\wedge Z$ still passes the effective limits and belongs to all ineffective ones by downward closure from $Z$. It is at least as close to the centre as $X$, coordinate by coordinate. This contradicts a strict decrease in (7).

For four physical variables take the simplex $\sum X_i=8$, $X\ge0$, and write $X=2\mathbf1+Jv$ with
\[
 J=\tfrac12
 \begin{pmatrix}
  1& 1& 1\\
  1&-1&-1\\
 -1& 1&-1\\
 -1&-1& 1
 \end{pmatrix}.
\]
The columns are orthonormal and perpendicular to $\mathbf1$. The simplex contains the image of the unit ball and both minimizing shifts of §3, since the row norms are $\sqrt3/2$ and even the larger shift norm is $\sqrt{33/16}$. Use centre $2\mathbf1$, physical radius 1 and (13). Each test $a^\top v\le b$ has physical normal $Ja$ and minimum $8\min_i(Ja)_i$ before the cut, so §4 applies. The two minimum squared physical radii are now $33/16$ and $2$. This proves the four-variable assertion with a bounded LP.

### 6.2. Three variables when a fixed row or a second ball is allowed

Both relaxations separately allow the lower bound of three physical variables to be reached. Take $A$ with no rows. In the orthant $X\ge0$ put $X=2\mathbf1-v$, $v=(x,y,z)$. Use the unit ball about $2\mathbf1$, and take either

- the one extra row $\sum_i X_i\le22/5$ and no further ball, or
- no extra row and a second ball about zero of radius $\sqrt{33/5}$.

The three recurrent cuts are $x\ge4/5$, $y\ge4/5$, $z\ge1/10$. In physical variables these are individual coordinate upper bounds with true lower value zero in their respective LPs. Put $u=\|v\|\le1$ on the original ball. The row requires $\sum v_i\ge8/5$. The second ball instead requires $\sum v_i\ge27/20+u^2/4$. In either model
\[
             z\ge 8/5-\sqrt2>1/10 ,
\]
since $x+y\le\sqrt2 u$ and $27/20+u^2/4-\sqrt2 u$ decreases on $[0,1]$. Thus the third cut is ineffective. The first two have witnesses $(4/5,1/2,3/10)$ and its swap. The first witness has $\|v\|^2=49/50$, $\|X\|^2=329/50$, and sum of shift coordinates $8/5$. The point $v=(11/20)\mathbf1$ passes both geometric variants strictly and fails both of the first two cuts. The pulse construction therefore satisfies the pointwise and effectiveness requirements. Use a fixed cap as in §1 for the unbounded orthant.

With the first two cuts the nearest shift to zero is $(4/5,4/5,0)$, and with the third it is $(4/5,4/5,1/10)$. The first-ball squared distances are $32/25$ and $129/100$. Both shifts satisfy the extra row. Their squared distances to the second centre are respectively $172/25$ and $649/100$. The first of these is $33/5+(32/25-1)$ and the second is below $33/5$. At any common enlargement $\delta\ge0$, the larger initial radius gains at least as much squared radius as the smaller one. Hence the exact two widths in either variant are
\[
                   \sqrt{32/25}-1,\qquad \sqrt{129/100}-1 .
\]
This concerns the original effectiveness classification. If the second ball is removed before classifying the cuts in the second variant, the third cut becomes effective.

### 6.3. Why two effective limits cannot be required at every round

For comparison take any first empty round $\ell$ in [C] with $F_\ell(\tau)\ne\varnothing$. Put $i=\ell-1$, take the cap of [C] §4, and let $C_i$ be the $i$-th refinement of the capped linear field. Use $U=C_i(\tau)$, $D=D_i(\tau)$ and the limits of $C_i$ at $\tau$ in (5)–(8), retaining $U$ in every test. The full width is (4) with $F_\ell$ in place of $F_1$ by [C] (7), (12)–(14). Put $a=\dim\operatorname{aff}U$. Intersect each limit with $U$ before using §2.1. The complete linear intersection is nonempty, and $D$ survives without effective cuts. Hence
\[
       p\ge1,\qquad q\ge1,\qquad p+m+q\le a+1,\qquad
       m\le a-1\le r-\ell .                                         \tag{22}
\]
The last inequality uses [C] (15). A limit can now meet the original balls outside $U$. Here is a case with $p=m=q=1$, $a=2$, $r=k=3$ and $\ell=2$. It modifies the nested intervals of [G] §6.7 to compare two different positive widths.

Use (12) with shifts $(u,v,w)$, the shift unit ball and $T=[-1,1]$. For $t<0$ impose $u\ge1$ with multiplier $-t$ in (14). For $t>0$ set $t_n=2^{-n}$, $a_n=t_n/4$ for $n\ge1$. The children of $t_n$ are centred at $t_n+d_{nj}$ with $d_{nj}=2^{-j-3}t_n$, $j\ge1$, and have tent half-width $d_{nj}/4$. They lie in disjoint parent windows $[3t_n/4,5t_n/4]$ and are disjoint within each window. Cycle the children of every parent through
\[
 w\le0,\qquad w\ge0,\qquad w\ge a_n h_n(u,v),\qquad
 h_n(u,v)=
 \begin{cases}
   1/2-v,&n\text{ odd},\\
   v-u+1,&n\text{ even}.
 \end{cases}                                                       \tag{23}
\]
Use the tent heights as in (14) and zero data in the gaps. All coefficients before multiplication are bounded and the data are Lipschitz. Odd windows admit the constant shift $(0,1/2,0)$. Even windows and the left interval admit $(1,0,0)$. Thus every nonroot time admits a local selection and the root is initially feasible.

At the root $0$, $F_1$ is the box section $U=\{u\ge1,w=0\}$ in shift coordinates. The left side and the first two cuts in (23) force these conditions. For sufficiency change $w$ on tilted pulses to $a_n(h_n(u,v))_+$, tending uniformly to zero and remaining in the box. Equation (3) gives $D_1(0)=\{(1,0,0)\}$. At each $t_n$ the first refinement gives $w=0$, $h_n\le0$ by recurrence. Elsewhere off the root and parents the only changes are the endpoint cuts in (15).

Consequently among the limits of $F_1$ at zero only the two parent types can restrict $U$. The tilted child sections tend to $w\ge0$, as the required upward displacement is uniformly $O(a_n)$, and all other nonparent limits contain $U$. The odd parent limit requires $v\ge1/2$ in the plane $w=0$ and is effective. The even one requires $v\le u-1$ there and is ineffective. At zero the second full linear test therefore requires
\[
                 w=0,\qquad v\ge1/2,\qquad u\ge1+v .
\]
The minimum squared physical radius is 5, attained at $(3/2,1/2,0)$. If we drop the even parent limit it is $5/2$, attained at $(1,1/2,0)$. To realize this deletion replace the even tilted child cuts by $w\ge0$. The first refined root is unchanged. Both widths are obtained by taking the square root and subtracting $\sqrt2$. The minimizers give constant paths at those widths. The second-round test is necessary by survival under refinement, and at the original radius the second round is the first empty round. The initial full ball at the root loses values in round one, so $r=3$. The odd limit is needed to exclude $(1,0,0)$, the even limit is needed near the full threshold, and there is just one ball. This proves the claimed counts and shows that the extra effective limit in (9) is a first-round feature.

## 7. Checks, scope and sources

### 7.1. Alternative calculations and arithmetic checks

One can check (18) without comparing individual coordinates. Minimize the average squared shift distance in (16). At $v_*$ give the rows $1-x_i\le0$ multipliers $2+2m\gamma$ and the rows $\sum x_i+z_j-p+\gamma\le0$ multipliers $2\gamma$. Their weighted normals cancel $2v_*$. The point minimizes the average by convexity, and all distances there are equal. It therefore minimizes the maximum. For (19), each positive-parameter row has slack $\lambda^2$ at $v_*$. All active linear normals have zero $z$ components. The tight ball gradients have identical, nonzero $z$ components in the shift description. This also proves the obstruction by (11a). The condition $z_j\le-\gamma$ survives in the whole intersection even though no individual active row contributes its normal in that direction.

As finite arithmetic checks, we used exact fractions and the following procedures.

- For the 100 triples $2\le p\le6$, $1\le m\le4$, $1\le q\le5$ we checked the pair embeddings, the average-distance identity and the cancelling multipliers. Direct physical distances checked 300 full contacts, 1,200 original effective-pulse contacts and 1,200, 750 and 800 retained-ball comparisons after the three respective types of deletion. For 5,000 tilted-row checks the slack at $x_i=1$, $z_j=-\gamma+\mu$ was $\lambda(\lambda-\mu)$.
- In three shifts, for rows $Av\le b$ written locally for this check, we enumerated up to three independent active rows $M$ with right-hand side $h$. We solved $MM^\top\lambda=-h$, tested $\lambda\ge0$, and verified $v=-M^\top\lambda$ against every row. This recovers the two points of §3. The same calculation gives squared shift minima $1$, $5/4$, $5/2$ for the root section alone, with the odd condition, and with both parent conditions in §6.3. The checks also covered the four-coordinate isometry, the two geometric variants of §6.2 and the disjoint child supports for $1\le n,j\le16$.
- For (21) we ran the active-row check on all 32 subsets of $\{0,1/256,1/64,1/16,1/8\}$. For each list we tested the squared physical radii $4+j/512$ for integers $0\le j<64$ and the exact squared radius of the list, removing duplicates within a list. All 2,072 list–radius comparisons agreed with the strict test, including 32 equalities at which the retained list passes.
- For §5.3 we took $1\le m\le7$ and $\lambda_i\in\{0,1/32,1/16,1/8\}$. We evaluated 5,461 parameter tuples, counting repeated affine inequalities separately. At $s=1/16,1/32,1/128$ we checked 84 omission points and 168 ordered pairs of indices with their perturbations. In both checks we evaluated the recursion and the affine expansion at the maximizing tuple and compared the squared norms.

These are self-checks. The proofs above cover the infinite families, the limiting behaviour and the quantifiers over times.

### 7.2. What the comparison establishes

The numerical starting example in §3 came from a prior written audit. The warning to retain every linear limit was already explicit in [C] §4.1, following (17). The ball-label argument in §2.2 also comes from [C]. The present question concerns reducing the **linear limits** while retaining the critical enlargement. In particular the failure in §5.2 occurs with all ball labels present, even with a single ball, and with the limiting linear section at parameter zero included. In [C] §6.2 a different failure of finite attainment arose on *removing* terminal ball labels.

Two attempted reductions fail here. The original effectiveness classification alone guarantees preservation at zero width. It need not preserve the critical enlargement. Passing directly to a Hausdorff limit of a minimizing tuple of ineffective tests can lose the constraint on the effective section. The relative neighbourhood in (11) prevents that loss. The normal test (11a) handles finite effective families even without such a neighbourhood.

The counts concern one failing time with a finite positive restoring width. The equality with the global path width has been proved for the displayed constructions. The general path threshold in [C] §5 involves the stabilized linear field. The first-round argument for (11b) depends on a single moving cost inequality and fixed normals in all other linear rows. We leave the corresponding exact reduction test for later rounds open. The elimination count in §5.3 concerns (11c), and gives no lower bound on the number of operations in other methods. The results here make no claim about priority.

### 7.3. Versions compared

- [C] [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md), §§1–4, §5 and §6.2. The first-round convention and the later-round dimension estimate use (4)–(7), (12)–(15) and Theorem 1. SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.
- [G] [*Glaeser depth and the number of essential balls in continuous LP corrections*](03-glaeser-depth-and-ball-subfamilies-for-continuous-lp-corrections.md), §§2–4 and §6.7. The parent construction in §6.3 above uses two distinct types of tilted cuts. SHA-256 `3f4e8630c7e4ce442be5def1bb304a3df1105b8e69b06dff760d7617255c98d4`.
- [S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md), §§1–2, in particular the refinement in (3). We use the loss-based rank convention of [C]. SHA-256 `2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84`.
