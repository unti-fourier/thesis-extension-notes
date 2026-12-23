# Exact ball enlargement after later Glaeser refinements in continuous LP corrections

**Research note (WIP).** Written proof and local exact-arithmetic self-checks. The mathematical argument and the full English text have passed independent written checks. This draft has not been peer reviewed or verified in Lean. External primary sources and priority remain unchecked. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

Which limits can we discard from a linear feasibility test without changing the smallest increase in ball radii that repairs a failed correction? At a first-round failure, each limit that is ineffective at the original width contributes at most one extra row on the current fibre [P]. A later limit can impose a curved boundary. Even all its supporting normals at the restoring point can miss a tangential obstruction.

We give an exact test at any first empty round. It takes normals again after restricting each limit to the directions that survived the previous test. In current affine dimension $a$ the test needs at most $a$ successive restrictions. The fixed-normal method of [P] also works with finite blocks of rows if one finite bound suffices for the number of limits needed at each earlier step in a punctured neighbourhood of the failing time.

The bound of $a$ restrictions is attained for every $a\ge2$ and every first empty round $\ell\ge2$. Two LPs have identical fibres at the failing time in every round and at every enlargement. Each strict failure below the threshold can be certified using at most one originally ineffective limit in either LP. In one LP a single such limit preserves the exact threshold. In the other no finite list does. The difference is whether the supporting halfspaces are imposed together or separately at the preceding accumulation points.

## 1. What is fixed as the width changes

### 1.1. Linear and geometric data

Let $T$ be a nondegenerate compact real interval. Use the Euclidean norm on the physical variable $X\in\mathbb R^n$. For fixed finite matrices $A,H$ of arbitrary ranks and continuous $b,f,c,s$ with $s\ge0$, let
\[
\begin{aligned}
 P_t&=\{X\ge0:AX=b(t)\}, & Q_t&=P_t\cap\{HX\le f(t)\},\\
 V(t)&=\min_{X\in P_t}c(t)^\top X, &
 F_0(t)&=Q_t\cap\{X:c(t)^\top X\le V(t)+s(t)\}.
\end{aligned}                                                     \tag{1}
\]
Each $P_t$ is nonempty and its objective is bounded below. The rows of $H$ are optional. The value in the ceiling is always the original LP value, computed before the optional rows and the balls. Existence of the minimum and continuity of $V$ follow as in [C] §2.3.

Let $I$ be a nonempty compact Hausdorff space of ball labels, with centres $z_\alpha(t)$ and nonnegative radii $R_\alpha(t)$ jointly continuous in $(t,\alpha)$. Finite families are included. For $J\subseteq I$ and common additive width $\delta\ge0$, put
\[
 K_J^\delta(t)=\bigcap_{\alpha\in J}\overline B(z_\alpha(t),R_\alpha(t)+\delta),
 \qquad D_0^{J,\delta}(t)=F_0(t)\cap K_J^\delta(t).                  \tag{2}
\]
An empty family has intersection $\mathbb R^n$. Use $D_j$ for the full family at width zero. Require $D_0(t)\ne\varnothing$ at every time, with all the tests satisfied simultaneously. In every field the time-refinement index increases by applying
\[
 (\mathcal R B)(t)=\{X\in B(t):\operatorname{dist}(X,B(u))\to0
                         \text{ as }u\to t,\ u\in T\}.
\]
Distance to the empty set is infinite. A continuous selection survives every round. Write $F_j$ for the $j$-fold refinement of $F_0$ and similarly for the other fields. Individual closed convex values remain closed and convex by the distance test.

Let $\ell$ be the first round with an empty full value anywhere, and fix a time $\tau$ with
\[
 D_j(t)\ne\varnothing\quad(t\in T,\ 0\le j<\ell),\qquad
 D_\ell(\tau)=\varnothing,\qquad F_\ell(\tau)\ne\varnothing .       \tag{3}
\]
In particular $\ell\ge1$. If the linear value is empty too, no enlargement restores this fibre. At the chosen time write
\[
 g(X)=\max_{\alpha\in I}\big(\|X-z_\alpha(\tau)\|-R_\alpha(\tau)\big),
 \qquad \rho=\min_{X\in F_\ell(\tau)} g(X).                         \tag{4}
\]
By [C] Theorem 1, $\rho$ is positive, finite and attained at a unique $X_*$. It is the least width restoring the full value in round $\ell$ at $\tau$. The maximum is convex and 1-Lipschitz. One ball gives coercivity. Uniqueness follows from the uniform positive squared slack at the midpoint of two distinct restoring points and the bounded enlarged radii.

### 1.2. Limits before the ball cut

Set $i=\ell-1$. Fix a closed ball $B$ about zero large enough that its interior contains all individual balls at all times through width $\rho$. Let $C_0=F_0\cap B$ and refine it. By [C] (11)–(14), for $j\le\ell$,
\[
 C_j=F_j\cap B,\qquad D_j^{J,\delta}=F_j\cap K_J^\delta .
                                                                    \tag{5}
\]
In the second identity every $\delta\ge0$ and every $J\subseteq I$ are allowed. Earlier nonemptiness in (3) is essential for applying the cut identity through the failing round. When $J$ is nonempty and $\delta\le\rho$, we can replace $F_j$ by $C_j$ in that identity.

Let $\mathcal H$ consist of the Hausdorff limits of $C_i(t_n)$ for $t_n\to\tau$, including the constant sequence. Define
\[
 U=C_i(\tau),\quad D=D_i(\tau),\quad
 W=\operatorname{aff}U-X_*,\quad a=\dim W,\qquad
 C_\ell(\tau)=\bigcap_{L\in\mathcal H} L.                           \tag{6}
\]
Here the last equality follows from the distance test and subsequential compactness of nonempty compact subsets of $B$ in Hausdorff distance. The limits are convex and compact, $U$ itself occurs, and $X_*$ belongs to all of them. Each $L$ meets $K_I^0(\tau)$ by (3) and passage to a subsequence. For $i>0$ such a meeting point can lie outside $U$.

There is a corresponding statement about the actual limiting sets after enlargement. If $C_i(t_n)\to L$, $J$ is fixed and $\delta_n\to\delta$ in $[0,\rho]$, then
\[
 C_i(t_n)\cap K_J^{\delta_n}(t_n)\ \longrightarrow\
 L\cap K_J^\delta(\tau) \qquad\text{in Hausdorff distance}.          \tag{7}
\]
For the outer inclusion use closedness of each ball constraint along the sequence. For the inner approximation choose $Y_n\in C_i(t_n)$ tending to any $Y$ in the right side. Let $e_n$ be the supremum of zero and all $\|Y_n-z_\alpha(t_n)\|^2-(R_\alpha(t_n)+\delta_n)^2$ with $\alpha\in J$. Joint continuity and compactness, including the change in width, give $e_n\to0$. Choose $Z_n\in D_i(t_n)$. If $e_n>0$, mixing towards $Z_n$ with weight $\min(1,e_n/\|Y_n-Z_n\|^2)$ corrects every violation and moves at most $\sqrt{e_n}$. This follows by expanding the squared norm. With zero violation keep $Y_n$. Compactness of the limiting set gives uniform approximation by a finite net. This is the repair in [C] (8)–(10) and [G] Lemma 3, with the varying scalar width included.

Consequently for fixed nonempty $J$ and $0\le\delta\le\rho$ the family of limits of the actual $D_i^{J,\delta}$ at $\tau$ is precisely $\{L\cap K_J^\delta(\tau):L\in\mathcal H\}$. The linear sets are held fixed. The cuts change, and distinct limits can have identical cuts. For the empty family we work with the capped field in (7) and use the uncapped linear field for (5).

### 1.3. Which exactness question is being asked

Keep the classification at the original width,
\[
 \mathcal E=\{L\in\mathcal H:D\not\subseteq L\},\qquad
 \mathcal N=\{L\in\mathcal H:D\subseteq L\},\qquad
 A_E=U\cap\bigcap_{L\in\mathcal E}L .                               \tag{8}
\]
These are the effective and ineffective limits **in the current round**. Reclassifying at enlargement $\delta$ would replace $D$ by $U\cap K_I^\delta(\tau)$ through width $\rho$. A previously ineffective limit can become effective. No classification from an earlier time-refinement round is transported to this one.

For $N\subseteq\mathcal N$, impose $A_E$, the limits in $N$ and all balls. Call $N$ exact if the least nonnegative width allowing a point is still $\rho$. Equivalently,
\[
 A_E\cap\bigcap_{L\in N}L\cap\{Y:g(Y)<\rho\}=\varnothing .           \tag{9}
\]
Indeed $X_*$ always passes at $\rho$ and a strict improvement passes at a smaller nonnegative width. The empty sublist is permitted. Every exact list has the same unique restoring point by the midpoint argument.

This is a local reduction of the final intersection in (6). Generally one cannot delete a limiting set by editing a single row or time of the original LP. Local restoration at one time need not give a continuous path on $T$. The constructions below compute both widths directly.

## 2. An exact test by taking normals on successive subspaces

For a candidate displacement from $X_*$ put
\[
 \mathcal P=\{Y-X_*:Y\in A_E,\ g(Y)<\rho\},\qquad
 B_L=(L\cap U)-X_* \quad(L\in\mathcal N).
\]
Each $B_L$ is convex, compact and contains zero. The convex set $\mathcal P$ excludes zero but contains $\lambda v$ whenever it contains $v$ and $0<\lambda\le1$. The latter property follows from convexity of $g$ and $g(X_*)=\rho$. For a linear subspace $S\subseteq W$ use the relative normal cone at zero
\[
 \mathcal M_S(L)=\{h\in S:\langle h,v\rangle\le0
                                  \text{ for every }v\in B_L\cap S\}.
                                                                    \tag{10}
\]
First intersect with $S$, then take the normal cone in $S$. In general this gives more normals than projecting $\mathcal M_W(L)$ onto $S$.

**Theorem (exact finite reduction at a later round).** Under (1)–(4), start with $S=W$ and use the following rules.

1. If $\mathcal P\cap S=\varnothing$, report success.
2. Otherwise seek distinct $L_1,\ldots,L_h\in\mathcal N$ and vectors $n_j\in\mathcal M_S(L_j)$, at least one nonzero, with
   \[
         \left\langle\sum_{j=1}^h n_j,v\right\rangle\ge0
                         \qquad(v\in\mathcal P\cap S).               \tag{11}
   \]
   It suffices to allow $h\le\dim S+1$. The sum may be zero.
3. If no such tuple exists, report failure. Otherwise retain its limits, replace
   \[
                         S\ \longleftarrow\
                         S\cap\bigcap_{j=1}^h n_j^\perp              \tag{12}
   \]
   and repeat.

Success is equivalent to the existence of a finite exact $N$. Any choices satisfying the rules give the same decision. On success the union of the retained lists is exact. There are at most $a$ strict subspace reductions. The bound is sharp within (1)–(3) for every $a\ge2$ and $\ell\ge2$, even for a single proper ineffective restriction that suffices on its own. Here a proper restriction means $U\not\subseteq L$.

The criterion assumes the full restoring point, the effective intersection and access to the limiting sets. Testing existence in (11) can itself involve infinite data. The dimension bound counts subspace reductions, without giving a time-sampling algorithm or a bound on work within each reduction.

### 2.1. Proof of the criterion

Suppose a displacement $v\in\mathcal P\cap S$ passes the retained tuple, so $v\in B_{L_j}$ for every $j$. Each pairing with $n_j$ is nonpositive. Their sum is nonnegative by (11), so **each** pairing is zero. Such a displacement survives (12). Induction therefore shows that success certifies (9) for the union of the retained lists. Each nonzero component lies in $S$ itself, so the dimension falls at least once per reduction. In dimension zero success is automatic.

Conversely let $L_1,\ldots,L_h$ be any finite exact list. At any stage with $\mathcal P\cap S\ne\varnothing$ this list is nonempty. In $S^h$ consider
\[
 \mathcal Y=\{(v,\ldots,v):v\in\mathcal P\cap S\},
 \qquad \mathcal Z=\prod_{j=1}^h (B_{L_j}\cap S).
\]
They are disjoint nonempty convex sets by (9). We have $0\in\mathcal Z$ and $0\in\overline{\mathcal Y}$. Weak separation gives a nonzero tuple $(n_1,\ldots,n_h)\in S^h$ whose pairing is nonnegative on $\mathcal Y$ and nonpositive on $\mathcal Z$. Indeed, $0$ lies in the closure of $\mathcal Y-\mathcal Z$ and outside that convex set. It is a boundary point of the closure, since an interior zero could be enclosed in a small full-dimensional simplex and its vertices approximated by points in the difference, forcing zero into the difference. A supporting normal at zero follows by projecting exterior points approaching zero onto the closure and passing to a limit of unit inward normals. The two zero conditions give the stated signs.

Using one coordinate of the product at a time gives (10), and the diagonal gives (11). This argument requires no strict separation, no closedness of $\mathcal P$ and no interior intersection of the $B_L$.

For the bound on $h$, if the sum in (11) is nonzero, represent it by at most $\dim S$ of the components with nonnegative coefficients. In a longer conic representation subtract a multiple of a linear dependence until one coefficient vanishes, and iterate. If the sum is zero, keep a nonzero component and represent its negative by at most $\dim S$ of the others in the same way. Rescaling preserves the normal cones. This proves the bound in both cases. Existence of a finite exact list therefore precludes a failure at **any** reached subspace. The dimension drop proves termination and the equivalence.

The same proof applies with only $U$ as the background in place of $A_E$ and with $\mathcal H$ in place of $\mathcal N$ in (10)–(12). This variant asks whether the **entire** linear limit family can be reduced to a finite list. Containment of $D$ in the variable limits was never needed in the separation argument. The specific counts below refer to (8).

### 2.2. Number of limits and number of reductions

For $0\le\delta<\rho$ let $p_\delta,m_\delta,q_\delta$ be the least sizes of finite sublists from $\mathcal E,\mathcal N,I$, respectively, which certify emptiness at $\delta$ with the other two classes complete and $U$ retained. Let $p,m,q$ be their respective suprema. We recall the later-round estimate [P] (22),
\[
              p\ge1,\qquad q\ge1,\qquad p+m+q\le a+1 .             \tag{13}
\]
Indeed, inside compact $U$ a finite subintersection is empty. Helly's bound in its affine hull gives at most $a+1$ entries. Restoring the other classes gives the three lower bounds on the entries from each individual class. The counts are nondecreasing and attain their suprema simultaneously sufficiently close to $\rho$ from below. Without effective limits $D$ survives. Without balls $X_*$ survives. At a later round one effective limit can suffice because its meeting point with the original balls may lie outside $U$.

If any finite ineffective list is exact, there is one of size at most
\[
                            M=a+1-p-q.                              \tag{14}
\]
To see this, use just that finite list on the ineffective side and apply the same finite-intersection and Helly steps along $\delta_j\uparrow\rho$ from below. Near $\rho$ every such certificate needs at least $p$ effective entries and $q$ ball labels, since one can restore all omitted constraints of the other classes. Restore all effective limits. Some fixed subset of the finite ineffective list occurs on a subsequence, and already with all balls it witnesses every subcritical width by monotonicity. This proves (14). If finite ball labels are desired too, keep also the bounded lists of labels, pass to a fixed length and take limits of their tuples of centre and radius data at $\tau$. Compactness gives actual labels. Passing the limiting balls at any smaller width would pass the corresponding lists eventually, a contradiction. This is the freezing argument of [C] §4.2 and [P] §2.2.

In the variant with background $U$, a finite exact linear list also gives a jointly exact finite list of linear limits and ball labels, of **total** size at most $a+1$. The same subsequence argument now fixes the entire retained linear sublist, since all linear candidates come from a finite list. Conversely, given a jointly exact finite list, restoring all ball labels preserves exactness by feasibility of $X_*$ at $\rho$. Thus (10)–(12) with that change of background decides simultaneous finite reduction as well.

The upper bound (14) concerns the size of a possible exact list. It does not bound the number of reductions in (12). Even a single set can require all $a$ restrictions. Conversely the two models of §4 have identical counts in (13) near the threshold, with only one admitting finite reduction.

With $k=\dim\ker A$, let $r$ be the maximum of zero and the initial affine dimensions at times where $D_1(t)\ne D_0(t)$. The dimension lemma [C] (15) gives $a\le r-\ell+1\le k-\ell+1$ at this first failure. If dropping all ineffective constraints strictly lowers $\rho$, then $m\ge1$ and (13) gives $a\ge2$. Thus $k\ge\ell+1$ is necessary in this regime.

## 3. When the original fixed normals suffice

### 3.1. A condition on directions at the restoring point

Use the radial cone $\operatorname{rad}B=\{\lambda x:\lambda\ge0,\ x\in B\}$ for a convex set containing zero. It uses actual segments, without taking a closure. Suppose that for each $L\in\mathcal N$ there is a finite collection $H_L\subset W$ with
\[
 \operatorname{rad} B_L =
 \operatorname{rad}(U-X_*)\ \cap\
 \bigcap_{h\in H_L}\{v\in W:\langle h,v\rangle\le0\}.             \tag{15}
\]
An empty collection is allowed. In particular this holds if, locally at $X_*$, each $U\cap L$ is obtained from $U$ by finitely many affine inequalities. Use their tight rows projected onto $W$. A short segment suffices for the slack rows, and a tight row valid locally on a convex set supports the whole set.

Under (15) the fixed-normal rule of [P] (11c) works in this round. Form the cone $\mathcal C$ of finite nonnegative combinations of all $H_L$. Start with $\mathcal P_0=\mathcal P$ and set
\[
 \mathcal P_{j+1}=\{v\in\mathcal P_j:
     \langle h,v\rangle=0\ \text{for every }h\in\mathcal C
     \text{ with }\langle h,y\rangle\ge0\ \text{for all }y\in\mathcal P_j\}.
                                                                    \tag{16}
\]
There is a finite exact list if and only if $\mathcal P_a=\varnothing$. If every $H_L$ has at most $b_0$ rows, $a$ can be replaced by $\min(a,b_0 M)$ for $M$ in (14). In particular a single extra row per limit recovers the count bound on fixed-normal steps, with the later-round value of $p$.

For sufficiency, at each step choose a basis of the span of the testing vectors from those vectors. Retain the limits used in their finite conic representations. Every improvement passing these limits pairs nonpositively with their rows. As in §2.1, it survives each equality imposed in (16).

For necessity choose an exact list as in (14). Let $T_*$ collect the pairings of its $\nu$ rows. At every stage $T_*(\mathcal P_j)$ avoids the nonpositive orthant. Otherwise (15) gives a positive segment in every retained limit in the same improving direction. Finiteness lets us use the shortest of those segments, contradicting (9). For nonempty $Y=T_*(\mathcal P_j)$, in $S=\operatorname{span}Y$ separate $Y$ from $S\cap\mathbb R^\nu_{\le0}$ as in §2.1. The nonzero separating functional on $S$ is nonnegative on $Y$ and positive somewhere there. It is the restriction of a vector $\mu\ge0$. Indeed the projections onto $S$ of the coordinate vectors generate a closed cone, by eliminating dependencies to write it as a finite union of cones on independent generators. If the functional lay outside, the residual from its nearest point in this cone would be in $S\cap\mathbb R^\nu_{\le0}$ and pair positively with the functional, which is impossible. Thus $T_*^\top\mu$ occurs in (16) and the dimension of $\operatorname{span}T_*(\mathcal P_j)$ drops. The starting dimension is at most $\min(a,\nu)$. If $\nu=0$, (15) already excludes any improvement. This proves the claim.

### 3.2. A hypothesis on earlier time refinements which implies (15)

An explicit sufficient condition is the following. In some punctured relative neighbourhood of $\tau$, for each $0\le j<i$ suppose that $C_{j+1}(t)$ can be obtained by intersecting $C_j(t)$ with at most $b$ members of $\mathcal H_j(t)$, the family of limits of $C_j$ at $t$. Use one finite bound $b$ for these earlier tests. This condition holds, for example, when the numbers of distinct earlier limits are uniformly bounded there. It imposes no such bound at $\tau$, and no bound on the number of distinct limits of $C_i$ at $\tau$.

Choose a small closed coordinate box $P$ about $X_*$ inside the cap. Since $X_*\in C_{i+1}(\tau)$, for all sufficiently close times the sets $C_i(t)$ meet a fixed smaller closed box inside $\operatorname{int}P$. The same holds for $C_j(t)$ when $j<i$, and for their limits along such times. Consequently Hausdorff convergence passes through intersection with $P$. For inner approximation move any limit point a short way towards a point of the limit strictly inside $P$, then approximate. Outer inclusion is immediate and compactness makes the distance test uniform.

For $t\ne\tau$ sufficiently close to $\tau$, the polyhedra $C_0(t)\cap P$ have a common finite bound on their row counts by (1). Suppose this holds at level $j$. Sequences approaching any such $t$ eventually avoid $\tau$. The limits, cut by $P$, are polytopes with uniformly bounded numbers of vertices. In fact a vertex of a bounded polyhedron is determined by independent active rows, and a subsequence of padded vertex lists converges in the box. The resulting convex hull is the limit. Bounded vertex count also bounds the number of defining inequalities, by describing the affine hull with paired inequalities and observing that every relative facet is determined by a subset of the vertices. The hypothesis with $b$ therefore gives a uniform row bound for $C_{j+1}(t)\cap P$. This proves the induction on the punctured neighbourhood.

Apply the same limit argument once more along sequences approaching $\tau$ in that neighbourhood. Every $L\in\mathcal H$ other than $U$ is locally polyhedral at $X_*$ with a uniform row bound. Indeed one can use a subsequence avoiding $\tau$ for such a limit. Thus (15) holds, even if $U$ itself requires infinitely many earlier constraints at $\tau$. This gives the fixed-normal rule from the time data. The argument supplies finite rows also for the effective limits, so the variant with background $U$ can use (16) with all limits and at most $a$ steps. For $L=U$ use the empty row list. Section 4 shows the effect of allowing infinitely many earlier tests at each of a sequence of nearby times.

## 4. Two ways of imposing the same curved condition

### 4.1. The common data at the root

Fix integers $\ell\ge2$, $a\ge2$ and $63/64\le\eta\le1$. The auxiliary coordinates in §5 will give first emptiness in round $\ell$. For now write the current section in $a$ shift coordinates
\[
 \xi=(u,v_1,\ldots,v_{a-1})=(u,v)\in[-2,2]^a,\qquad
 U=\{u\ge\eta\},\qquad D=U\cap\{\|\xi\|\le1\}.                     \tag{17}
\]
Throughout this section the box is understood. On this section physical distances equal $\sqrt2$ times shift distances. There is one ball about the shift origin, of physical radius $\sqrt2$. Put
\[
 u_*=3/2,\qquad v_*=(1/2,0,\ldots,0),\qquad \xi_*=(u_*,v_*).
\]
There is a single effective restriction
\[
                         E=\{v_j\ge v_{*,j}\ (1\le j<a)\}.          \tag{18}
\]
It meets the unit ball at $(0,v_*)$ outside $U$. Before any other limits, $U\cap E$ already misses the unit ball. All restrictions here describe limits **before** intersection with $U$.

Use the following convex, continuously differentiable functions on $\mathbb R^a$, with $r_+=\max(r,0)$ for a scalar $r$,
\[
 \phi_{a-1}=(u-u_*)^2,\qquad
 \phi_j=(v_{j+1}+\phi_{j+1})_+^2\quad(j=a-2,\ldots,1),\qquad
 H(\xi)=v_1-1/2+\phi_1 .                                           \tag{19}
\]
The convexity follows by composition with a convex nondecreasing function. Here $H(\xi)$ denotes a scalar function local to the example. The optional matrix in (1) is absent. For $\theta\in[-2,2]^a$ let
\[
 h_\theta(\xi)=H(\theta)+\nabla H(\theta)^\top(\xi-\theta),\qquad
 N=\{H\le0\},\qquad N_\theta=\{h_\theta\le0\}.                      \tag{20}
\]
The tangent inequality and equality at the point of tangency give $N=\bigcap_\theta N_\theta$. A dense sequence of rational $\theta$ gives the same intersection by continuity.

In **model A** the only proper ineffective restriction is $N$. In **model B** the ineffective restrictions come from all $N_\theta$, with repetitions immaterial. Other limits may contain all of $U$. They impose no restriction in (9).

To check this classification, on $D$ we have $|v_j|\le\sqrt{127}/64<3/16$ and $\phi_{a-1}\le(33/64)^2<9/32$. The recursion gives $\phi_j<9/32$, since $(3/16+9/32)^2<9/32$. Hence $H<-1/32$ throughout $D$, and the same strict slack holds for every tangent. At $\eta=1$ the original $D$ is a singleton. For $\eta<1$ it has nonempty interior in the current affine space. The construction works in both cases.

Intersecting $E$ with $N$ forces $v_1=1/2$ and $\phi_1=0$. Going through the nonnegative terms in (19) forces every other $v_j=0$ and $u=u_*$. Thus the complete linear intersection in either model is $\{\xi_*\}$. Without the ineffective restrictions the nearest point is $(\eta,v_*)$. The two least additive widths are
\[
       \rho=\sqrt5-\sqrt2,\qquad
       \rho_E=\sqrt{2(\eta^2+1/4)}-\sqrt2,\qquad
       0<\rho_E<\rho .                                              \tag{21}
\]
By (7), effectiveness at a new width must be tested on the enlarged current fibre. In model A, by width $\rho_E$ the point $(\eta,v_*)$ already violates $N$. In model B any tangent excluding that point has also become effective.

### 4.2. What the fixed normals miss

Use shift displacements from $\xi_*$. The uniform distance scaling does not change the signs of normal pairings. The set $\mathcal P$ consists of displacements from $\xi_*$ to points of $U\cap E$ with squared shift norm less than $5/2$. In particular the displacement to $(\eta,v_*)$ belongs to it. The restoring shift is interior to $U$ relative to the box coordinates.

In model A the ordinary normal cone at $\xi_*$ of $U\cap N$ is just the ray generated by $e_{v_1}$. Indeed the local boundary is the graph $v_1=1/2-\phi_1$ with zero derivative in the remaining variables at $\xi_*$. Tangents from both signs force every normal to annihilate the other coordinate directions, and the downward segment fixes the sign. A fixed-normal test (16), even using the entire normal cone, retains the displacement to $(\eta,v_*)$ forever. Yet retaining $N$ alone is exact. This disproves the unrestricted fixed-normal extension. In fact $-e_u$ is in the closure of the radial cone but is absent from the radial cone itself. For small $s>0$ the boundary point $\xi_*-s e_u-s^{2^{a-1}}e_{v_1}$ belongs to $U\cap N$. The displacements divided by $s$ tend to $-e_u$, while $\xi_*-s e_u$ violates (19). Thus replacing actual directions by their closure in (15) would lose precisely this test.

Now impose (10)–(12). Once the first $j-1$ coordinates of $v$ have been fixed to their restoring values, the section of $N$ near $\xi_*$ is given by
\[
        v_j-v_{*,j}+\phi_j\le0 \qquad (1\le j\le a-1).              \tag{22}
\]
For $j=1$ this is (19). Each subsequent formula follows because the square of a positive part vanishes exactly when its argument is nonpositive. In that subspace the same graph argument gives just the ray $\mathbb R_+e_{v_j}$. The effective restriction gives the opposite inequality on improvements, so the next step fixes exactly this one coordinate. Limits containing $U$ contribute only zero normals in these subspaces. The displacement to $(\eta,v_*)$ survives all $a-1$ steps. On the remaining line (19) requires $(u-u_*)^2\le0$, leaving one point. The normal $-e_u$ is now available and pairs positively with every remaining improvement, since $\eta\le u<u_*$. The last reduction gives success. Exactly $a$ reductions are necessary under this rule.

### 4.3. Same intersection, different finite attainment

In model B a tangent row tight at $\xi_*$ has gradient $e_{v_1}$. Indeed $H-h_\theta$ has a minimum of zero at $\xi_*$ in that case, so the gradients agree. Every other row is strictly slack there. For **any finite list** the points $(u_*-s,v_*)$ pass the tight rows with equality and the slack rows strictly for all sufficiently small $s>0$. They are in $U\cap E$ and strictly improve the radius. Hence no finite list is exact.

After the first normal restriction, the tight tangent rows contain the entire remaining local section, and each slack row contains a relative neighbourhood of $\xi_*$ in the remaining subspace. All their relative normals then vanish. The procedure correctly reports failure. In both models the original normals of the proper ineffective restrictions, taken together, generate exactly the same ray. The difference lies in their sections after the first equality.

One row still suffices for each strictly subcritical width. For $0<h<u_*-\eta$ set $\theta_h=(u_*-h,v_*)$ and $d_*=2^{a-1}$. Along $v=v_*$ the function in (19) is $(u-u_*)^{d_*}$. At $\theta_h$ its $u$ derivative is $-d_*h^{d_*-1}$ and its $v$ derivatives are nonnegative. On $E$ the tangent constraint implies
\[
 0\ \ge\ h_{\theta_h}(\xi)
 \ \ge\ h^{d_*}-d_*h^{d_*-1}(u-u_*+h),
 \qquad u\ge u_*-(1-1/d_*)h .
\]
Equality is possible with $v=v_*$ and the least allowed $u$. Consequently the single-row critical width is
\[
         \rho_h=\sqrt{2\big((u_*-(1-1/d_*)h)^2+1/4\big)}-\sqrt2 .
                                                                    \tag{23}
\]
It approaches $\rho$ strictly from below as $h\downarrow0$. At width $\rho_h$ that row permits a point. To certify failure with it one needs $\delta<\rho_h$. In particular $p=m=q=1$ near the threshold in both models. The counts cannot distinguish finite attainment. For rational $h$ the tangent parameter, row and minimizing shift in (23) are rational. At $h=0$ the tangent is just $v_1\le1/2$ and the width drops back to $\rho_E$.

### 4.4. The smallest case and the precise change of status

For $a=2$ the curved test is $v_1\le f(u)=1/2-(u-3/2)^2$. Its originally ineffective limit in model A remains ineffective exactly up to and including
\[
             \delta_{\rm sw}=\sqrt{2(\eta^2+f(\eta)^2)}-\sqrt2 .     \tag{24}
\]
Indeed on $[\eta,3/2]$ the function $f$ is positive and increasing. A violation needs $v_1>f(u)$ and hence squared shift norm strictly greater than $\eta^2+f(\eta)^2$. For $u\ge3/2$ the $u$ coordinate alone exceeds that bound in squared norm. Values just above $f(\eta)$ at $u=\eta$ give violations for every strictly larger width. The point $(\eta,\sqrt{1-\eta^2})$ in $D$ has strict slack by §4.1, so $0<\delta_{\rm sw}<\rho_E$.

At $\eta=1$ the three successive squared physical radii are $17/8$, $5/2$ and $5$. At the first the limit still contains the full current cut. At the second, dropping it would restore a point. At the third, retaining it restores the unique point. The last two agree with [P] §6.3. There the row $v_1\le u-1$ already has a nonzero $u$ component in its normal. Replacing it by (19) leaves those two radii unchanged and hides the $u$ restriction until the normal is taken on the smaller space.

## 5. Realization by continuous standard-form LPs at any prescribed round

We now construct the two fields from (1). The idea is to impose only **one** budget row at each actual time. At a neighbouring accumulation point, the preceding rounds can combine as many rows as needed. We give the time calculation because an arbitrary assignment of limits at the final time need not arise from an LP.

### 5.1. Coordinates and the time set

Set $i=\ell-1$ and $k=a+i$. Write
\[
 y=(\xi,w_1,\ldots,w_i)\in[-2,2]^k,\qquad
 \Phi(y)=(2+y_1,2-y_1,\ldots,2+y_k,2-y_k).                        \tag{25}
\]
The standard-form equalities fix the sum of each consecutive pair at 4. There are $k$ independent equations in $2k$ nonnegative variables and no optional rows. The ball has centre $\Phi(0)$ and radius $\sqrt2$. A physical enlargement $\delta$ gives shift radius $1+\delta/\sqrt2$, since $\|\Phi(y)-\Phi(y')\|^2=2\|y-y'\|^2$. Take the cap large enough to contain the whole physical box as well as the balls of §1.2. We describe the linear refinements in shift coordinates.

Use $T=[-1,1]$, $\tau=0$. At $t<0$ impose $u\ge\eta$. For the positive times take words $\sigma$ of positive integers of length at most $\ell$. For $n\ge1$ use
\[
 t_\varnothing=0,\quad d_\varnothing=1,\qquad
 t_{\sigma n}=t_\sigma+d_\sigma 2^{-n},\qquad
 d_{\sigma n}=d_\sigma 2^{-n-3}.                                  \tag{26}
\]
The closed child windows $[t_{\sigma n}-d_{\sigma n},t_{\sigma n}+d_{\sigma n}]$ are pairwise disjoint, lie strictly inside the parent window and accumulate at the parent centre from the right. Indeed the offsets of the two ends are $7/8$ and $9/8$ times the centre offset, and $9/16<7/8$. All nonroot windows lie in $(0,1)$. The set $Z_j$ of centres of length at most $j$ is compact with isolated points exactly the length-$j$ centres. Along a sequence of bounded word length one can pass to a fixed length and then successively to fixed letters, or to a letter tending to infinity. In the latter case all descendants converge to the preceding centre. This is the geometry of [G] (18).

### 5.2. Grouping the rows one level before the root test

Assign each nonroot word $\sigma$ of length $j$ a finite or countable list $\Gamma_\sigma$ of affine functions on $(\xi,w_1,\ldots,w_{j-1})$, each required to be nonpositive. Whenever assigning a row $g(y)=b^\top y-\beta$, divide it by $\max(1,|\beta|+2\|b\|_1)$, using zero coefficients for missing variables. We use the normalized rows in the next construction. They have absolute value at most 1 on the box.

For a first letter $n$ make the following assignments.

- For odd $n$ in both models use the $a-1$ rows $v_{*,j}-v_j$ of $E$.
- For even $n$ in model A use **all** the tangent rows $h_\theta$ for rational $\theta$ in the box.
- For even $n$ in model B use **one** row $h_{\theta_n}$. On the even indices take a sequence in which each rational parameter in the box occurs infinitely often.

For each $\sigma$ of length $1\le j<\ell$, give its children one row each from the list
\[
             w_j,\qquad -w_j,\qquad -w_j+d_\sigma g
                                 \quad(g\in\Gamma_\sigma).           \tag{27}
\]
Every entry must recur infinitely often. For a countable list one can concatenate successively longer initial segments. Normalize the child row after forming it. Only the single rows at length $\ell$ will act as actual positive-time costs. In particular the grouping in model A does not add simultaneous cost rows to (1).

Following [P] §4 (14), for a word $\sigma$ of length $\ell$ use its row $b^\top y-\beta$ on its open window with multiplier $\lambda(t)=d_\sigma-|t-t_\sigma|$. For $t<0$ use the normalized left row $\eta-u$ with multiplier $-t$. In both cases put
\[
 c(t)=\lambda(t)(b_1/2,-b_1/2,\ldots,b_k/2,-b_k/2),\qquad
 V(t)=-2\lambda(t)\|b\|_1,\qquad
 s(t)=\lambda(t)(\beta+2\|b\|_1).                                \tag{28}
\]
In this formula $b$ is a row coefficient, distinct from the equality right-hand side of (1). At all other times take $c=s=0$. The minimum in (28) follows by minimizing $b^\top y$ on the box. Thus, wherever $\lambda>0$, the ceiling cuts out precisely the required halfspace. The rows are uniformly bounded after normalization. Each multiplier vanishes at its interior boundary points in $T$ and has slopes of magnitude 1. For points in different pieces, the sum of their distances to the intervening ends of their pieces is at most the distance between the points. This proves global Lipschitz continuity of $c,s$, including at accumulation points.

The shift $(0,v_*,0)$ works throughout each odd first-letter window, and $(1,0,\ldots,0)$ works throughout each even one and on the left. The last entries here include all auxiliary coordinates. Indeed these points meet their first-letter tests and appending zeros respects every descendant inequality in (27). They meet the original ball, so (28) has $s\ge0$. Every nonroot time admits a locally constant selection at the original width, including window endpoints and gaps. At zero the initial fibre is the entire shift unit ball. Also $(\xi_*,0)$ satisfies every linear test on $T$ and yields a constant selection at width $\rho$.

### 5.3. Computing the rounds

For $1\le j\le\ell$, on $Z_j$ define a field $B^{[j]}$ in the box of the first $a+j-1$ shift coordinates. At words of length $j$ impose the entire list $\Gamma_\sigma$, and at shorter words allow the entire box. Let $I_j$ append a zero coordinate $w_j$. For $1\le j<\ell$ the relative-time refinements satisfy
\[
   \left.(\mathcal R^{b+1} B^{[j+1]})\right|_{Z_j}
        =I_j\big(\mathcal R^b B^{[j]}\big)
                            \qquad(b=0,1,2,\ldots).                \tag{29}
\]
This version of [G] (21)–(22) permits a countable list at one parent.

For $b=0$ take a centre of length $j$. Recurrence of both signs in (27) forces $w_j=0$. Each individual tilted row recurs with the same positive $d_\sigma$, forcing the corresponding $g\le0$. Conversely these conditions pass every child test. At a shorter word, both signs still occur arbitrarily close, forcing $w_j=0$. For the converse consider an approach by length-$(j+1)$ words. The lengths of their parent windows tend to zero. Only finitely many length-$j$ windows have size above any given positive bound, and the closure of each such window avoids the shorter centre. On a tilted child of $\sigma$ replace the zero $w_j$ by
\[
                             d_\sigma(g)_+ .
\]
This changes the point by at most $d_\sigma$, stays in the box and meets the row. The two untilted types allow zero. Shorter words in $Z_{j+1}$ put no restriction in this test. This proves the first step along all approaches.

For higher rounds the length-$(j+1)$ centres are isolated in $Z_{j+1}$ and their values stay fixed. Any point at an older centre which survived the first step has already passed every approach through those isolated points. Subsequent tests there reduce to the older centres, where $I_j$ preserves distance. Induction gives (29).

To pass to $[0,1]$, first ignore the negative side. At each length-$\ell$ centre the actual cost cuts out its single row. On the corresponding open window the section is constant, and at each end it becomes that same section in round one and then stays there. Away from the windows, their ends and the older centres the box is locally unrestricted. At an older centre, an approach in different leaf windows or their ends can be replaced by their centres for testing distance. The window sizes go to zero and the centre sections are fixed. The ends at round zero only give weaker tests. Conversely, the centres themselves are actual times. Thus induction on the round shows that restriction to $Z_\ell$ gives exactly the iterates of $B^{[\ell]}$. Reintroducing the negative side changes the test at zero only, by intersecting every positive-round value there with $\{u\ge\eta\}$. For this last assertion the fields at nonzero times are unaffected by the other side, and the left section is constant.

In particular, at the root, in rounds $1\le b\le i$ the linear conditions besides the box are precisely
\[
           u\ge\eta,\qquad w_{i-b+1}=\cdots=w_i=0 .                 \tag{30}
\]
At a nonroot centre of length $j$, if $0\le b<\ell-j$ only the last $b$ auxiliary coordinates are fixed to zero. At and after $b=\ell-j$ the section imposes exactly $\Gamma_\sigma$ with $w_j,\ldots,w_i$ zero, with the latter list empty at a leaf. These formulas follow by applying (29) successively, stopping at an isolated centre for the nonroot calculation. At the next root step the first-letter constraints all enter by recurrence.

This computes the first empty round without assuming one. The local selections at nonzero times survive all rounds. At zero (30) meets the original ball at $(1,0,\ldots,0)$ through round $i$. Starting with the pointwise feasibility already proved, use the one-step identity in [C] (11) successively to conclude that these linear cuts intersected with the ball are the actual full values through round $\ell$. In the last round the linear value at zero is the singleton $(\xi_*,0)$, which misses the original ball. Thus (3) holds. The initial unit ball at zero loses points in the first round, giving $r=k=a+\ell-1$.

### 5.4. Identifying the limits and the actual widths

At round $i$ the first-letter centres have all auxiliary coordinates zero. Odd centres impose exactly $E$. Even centres impose $N$ in model A and individual tangent sections in model B. The tangent sections vary continuously in Hausdorff distance on the parameter box. For outer convergence use continuity of the coefficients. For inner approximation mix towards the common strictly feasible point $(1,0,\ldots,0)$ in the shift box as in §4.1. Thus the even-centre limits in model B are exactly the sections in (20), including those at irrational parameters.

Every remaining limit along a sequence avoiding first-letter centres contains $U$ as in (17) with all auxiliaries zero. To see this at deeper centres, the only row acting before appending the final zero coordinates is from (27). For a tilted row at a word of length $j\ge2$, one may raise $w_{j-1}$ by at most the parent scale, leaving all later zeros unchanged. The scale tends to zero on approaching the root. This also handles open leaf windows and ends. The other rows, the left side, the gaps and the root itself admit $U$ directly. Passing to subsequences among these types exhausts the possible limits. This proves the precise classification used in §4.

One can see the change of classification across time refinements explicitly. At an even first-letter centre $t_{(n)}$ use the tangent $h_{\xi_*}=v_1-1/2$, present in model A and on a recurrent subsequence in model B. In round $i-1$ the current section at $t_{(n)}$ still allows $w_1$ to vary and has all later auxiliaries zero. The shift $u=0$, $v_1=1$ with the other coordinates zero belongs to its original ball cut. The child limit with $w_1\ge d_{(n)}g$ for this normalized tangent $g$ excludes the shift, and so is effective there. After the signs and tilted rows have been intersected at the parent, the even-parent limit at the root in round $i$ contains **all** of $D$. In model A it is now ineffective, yet it is needed for the exact width. In model B the limit from that subsequence is also ineffective. This is a change of context from a child test to a parent section at a different time and round. It is distinct from reclassifying a fixed limit when the radius grows as in (24).

In model B, for every nonroot time $t$ and every $0\le p<i$, intersecting $C_p(t)$ with at most $a+1$ members of $\mathcal H_p(t)$ suffices to obtain $C_{p+1}(t)$. At a length-$j$ centre, to force the next zero strictly before reaching the list $\Gamma_\sigma$, take the two sign limits from deeper centres. More explicitly, from round $p$ to $p+1<\ell-j$ use centres of length $\ell-p$ approaching that centre with final row of each sign on $w_{i-p}$. In the step $p+1=\ell-j$ use the direct children, with at most $2+|\Gamma_\sigma|\le a+1$ types. There is no further change there. Window ends need at most one test, and the remaining nonroot times are stable. In model A the first-letter even section cannot be obtained this way with a uniform finite bound. Near the restoring point its slice with $v_2=\cdots=v_{a-1}=0$ has boundary $v_1=1/2-(u-u_*)^{2^{a-1}}$, which contains no open straight segment. This contradicts the local polyhedral conclusion of §3.2 if its hypothesis is imposed.

Both models therefore give identical root fibres at every width and every round. Equations (30), (5) and the common singleton prove this through round $\ell$. At subsequent rounds an empty value stays empty, and any surviving singleton persists by the constant path. This holds also without the ball, using the uncapped linear field. In these examples the local width equals the least width for a continuous selection on $T$.

The local reductions also admit realizations here. Make all even first-letter lists empty, keeping the two signs in (27), or give every even list the same single selected tangent. More generally one can repeat any nonempty finite sublist of the individual tangents over the even centres. The proof of (29)–(30) still applies. A minimizer of the resulting root intersection with respect to the distance from the shift origin, extended by zeros, satisfies every actual linear test at every time. It gives a constant selection at the computed width. Survival of any continuous selection through round $\ell$ gives the converse lower bound. Thus (21) and (23) compare actual path thresholds as well as local tests for the stated changes to the time data. In the smallest case $a=2$ we attain the lower bound $k=\ell+1$ from §2.2. This minimality concerns kernel dimension when removing the ineffective limits lowers the positive width.

## 6. Checks, limits of the conclusion and companion notes

### 6.1. Alternative calculations and self-checks

For a second calculation of the tangent rows, replace the innermost square at argument $s$ by the affine minorant $2rs-r^2$ with $r$ equal to its argument at $\theta$. At each outer square of a positive part, use
\[
                (s_+)^2\ge 2rs-r^2,\qquad r\ge0,
\]
with $r$ equal to the positive part of its argument at $\theta$. Since the outer slopes $2r$ are nonnegative, substituting the preceding affine minorant preserves the inequalities. The resulting row agrees with $H$ at $\theta$, so differentiability identifies it with (20). Along $v=v_*$ the innermost slope at $u_*-h$ is $-2h$. Each outer step multiplies by twice the preceding value. This gives $-2^{a-1}h^{2^{a-1}-1}$ and yields (23) by the intercept of the supporting line. At $a=2$ the restoring condition on $E$ for this tangent reduces to $u\ge3/2-h/2$ at $v_1=1/2$. The lower bound tends to $3/2$ as $h$ tends to zero. The limiting halfspace alone imposes no bound on $u$.

Here are reproducible finite checks with exact rational arithmetic. Counts include repeats. They supplement the preceding arguments and do not test the infinite refinement by truncating it.

- For $a=2,\ldots,7$ take the nine parameters $(u_*-j/16,v_*)$ for $0\le j\le8$, followed by the 17 vectors with entries $(((l+2)(m+1)+m^2)\bmod17-8)/4$ for $0\le l\le16$ and coordinate $0\le m<a$. The affine minorants and direct derivatives agreed in 156 cases. Evaluating each row against every parameter in its own dimension gave 4,056 valid tangent inequalities. Every row tight at $\xi_*$ had the asserted gradient.
- For $\eta\in\{63/64,127/128,1\}$ and $h\in\{1/64,1/16,1/8,1/4,3/8\}$ the 90 tangent intercepts gave the squared physical radii of (23), strictly between the squares for the two radii in (21). For the first $1,3,9,18,26$ rows in the lists above, take half the minimum of $u_*-\eta$ and the ratios of slack at $\xi_*$ to the absolute $u$ coefficient for rows with negative $u$ coefficient. With this positive displacement to the left, all 90 finite lists admitted a strict improvement which (19) excluded. The three squared radii of §4.4 were also checked directly at $\eta=1$.
- For the geometry of (26), four children per node to depth five gave 1,024 leaf windows with the stated nesting and separations. Separately, for $2\le a,\ell\le5$, start with each of the $a-1$ rows of (18) and the five tangent rows at $(u_*-j/8,v_*)$, $0\le j\le4$. Test all strings of $\ell-1$ choices of the two signs and the tilted row, with parent scales $16^{-j}$ at depth $j$. Minimizing each unit-multiplier physical cost independently by putting mass 4 on a cheaper member of each pair agreed with (28) for 3,600 rows. The local unit-ball witness and the restoring point passed each corresponding row. In 4,260 occurrences of a tilted step, applying the repair in §5.3 at a box maximizer of the parent row stayed within the stated displacement bound and satisfied the child row.

### 6.2. Precise scope

The earlier count controls the number of limits in an exact list **if one exists**. The criterion here decides existence by a finite sequence of geometric conditions with potentially infinite input. It permits nonpolyhedral limits, separates the number of sets from the number of subspace restrictions, and explains why a test using only the original supporting normals can fail. The two LPs have equal full root histories even when the width is allowed to vary. The way in which their nearby sections encode the same constraint determines finite attainment.

The depth bound for (12) is specific to that rule. No lower bound for arbitrary algorithms is asserted. We do not infer equality of all enlarged fibres from preservation of a threshold. The general criterion is local to a chosen failing time and uses all effective limits unless explicitly specified otherwise. Neither a finite list of observation times nor a global deletion rule follows. The LP examples use Lipschitz data with vanishing allowance at the accumulation points. We make no assertion of minimal physical variable count, or of the same examples for positive allowance everywhere without extra rows.

### 6.3. Companion editions compared

The links and digests below identify the companion notes.

- [P] [*Ineffective linear limits and exact ball enlargement in continuous LP corrections*](03-ineffective-linear-limits-and-exact-ball-enlargement.md), §§1–2, especially (11b)–(11d), §4 (14), and §6.3 (22)–(23). The first-round elimination and the later-round count are used for comparison. SHA-256 `ce7caa3f9b0ff38f52081e04cee005cc5c33300e6592127f2198b81071918226`.
- [C] [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md), Theorem 1 and §§2–4, especially (8)–(15) and §4.2. These supply the cut, dimension and compactness arguments. SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.
- [G] [*Glaeser depth and the number of essential balls in continuous LP corrections*](03-glaeser-depth-and-ball-subfamilies-for-continuous-lp-corrections.md), §3 Lemma 3, §5.2 (18), (21)–(22), and §6.7 (31). The nested windows and the delayed test on a box are adapted here to recurrent lists of rows. SHA-256 `3f4e8630c7e4ce442be5def1bb304a3df1105b8e69b06dff760d7617255c98d4`.
