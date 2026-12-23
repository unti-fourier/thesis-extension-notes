# Cost approximation and stability of the global enlargement in continuous LP corrections

**Research note (WIP).** This note contains written and exact arithmetic self-checks. The mathematical argument and the full English text have passed independent written checks. The work has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

Fix the linear constraints, the budget allowance and all the balls. Change only the cost of the original linear program. We ask whether a positive enlargement needed for a continuous path survives small changes of cost. The minimum used to set the budget is recomputed for every cost.

Three phenomena occur.

* In every ordinary $C^m$ topology, including $C^\infty$, smooth admissible costs of enlargement zero are dense. They can be chosen to preserve every old budget-feasible point. Consequently lower semicontinuity holds exactly at costs of enlargement zero.
* Polynomial approximation preserving admissibility has a sharp universal criterion on the allowance. Even a smooth cost of enlargement zero can be separated from all admissible analytic costs when the criterion fails. For a fixed original polyhedron and zero allowance we give a separate, instance-specific closure test.
* At the accumulation of switches in [L, §6] there is an exact two-parameter bound for perturbations measured against the term surviving cancellation. We construct minimizers at the bound. In a compact family of smooth costs the enlargement is an affine function of the limit inferior of an arbitrary sequence in $[0,1]$. Every relative neighbourhood realizes the full interval of widths. This persists with constant strictly positive allowance, constant original optimal value and a common linear selection.

## 1. Fixed data and the two selection hypotheses

Use the setting of [L, §1]. Let $T$ be a nondegenerate compact real interval. Let $A,H$ be fixed finite real matrices on $\mathbb R^n$, with arbitrary ranks and possibly no rows in $H$. Fix continuous $b,f,s$ with $s\ge0$. Write
\[
 P_t=\{x\ge0:Ax=b(t)\},\qquad Q_t=P_t\cap\{Hx\le f(t)\}.
\]
For a continuous cost $c:T\to\mathbb R^n$ put
\[
 V_c(t)=\min_{x\in P_t}c(t)^\top x,\quad
 G_c(t,x)=c(t)^\top x-V_c(t),\quad
 F^c_0(t)=\{x\in Q_t:G_c(t,x)\le s(t)\}.                         \tag{1}
\]
We require each $P_t$ to be nonempty and the original minimum to be finite. In finite-dimensional standard form a finite infimum is attained. We use no uniform bound on $P_t$. The extra rows of $H$ and the balls are excluded from the minimization in (1).

The index space $I$ is nonempty compact Hausdorff. The centres $z$ and nonnegative radii $R$ are jointly continuous on $T\times I$. Use the Euclidean norm and put
\[
 K^\delta(t)=\bigcap_{a\in I}\overline B(z(t,a),R(t,a)+\delta),\qquad
 K(t)=K^0(t),\qquad \delta\ge0 .
\]
A cost is **admissible** if it satisfies the original LP requirements and both conditions
\[
 F^c_0(t)\cap K(t)\ne\varnothing\quad(t\in T),\qquad
 \exists p\in C(T,\mathbb R^n)\quad \forall t\in T,\quad p(t)\in F^c_0(t).
                                                                    \tag{2}
\]
The first condition uses all labels simultaneously at each time. The path $p$ in the second condition need not meet the balls. The number $\Delta(c)$ is the least $\delta\ge0$ for which $F^c_0\cap K^\delta$ admits a continuous selection on $T$.

For reference, refine the linear field by
\[
 F^c_{i+1}(t)=\{x\in F^c_i(t):\operatorname{dist}(x,F^c_i(v))\to0
                                   \text{ as }v\to t\text{ in }T\}.
\]
With $k=\dim\ker A$, [C, Corollary 2] and [L, (2)–(3)] give attainment and
\[
 \Delta(c)=\max_{t\in T}\left[\min_{x\in F^c_k(t)}
       \max_{a\in I}(\|x-z(t,a)\|-R(t,a))\right]_+ ,
 \qquad [u]_+=\max(0,u).                                            \tag{3}
\]
Upper semicontinuity in time of the expression inside the outer maximum is a statement for a single cost. Here the variable is the cost curve itself.

We use the following consequence of [L, Theorem 1 and Corollary 3]. Form the finite list
\[
 \mathcal L=\left\{\ker A\cap\bigcap_{i\in B}\ker H_i
                  \cap\bigcap_{j\in J}\{v:v_j=0\}\right\}_{B,J}
\]
over all subsets of extra rows and coordinates. Write $\pi_L$ for orthogonal projection. If for each $t,L$ there is **at most one** limiting unoriented line
\[
             \mathbb R\,\pi_L c(v_i),\qquad
             v_i\to t,\qquad \pi_L c(v_i)\ne0,                      \tag{4}
\]
then an admissible $c$ has $\Delta(c)=0$. An empty set of lines is allowed. In particular, a cost real analytic on an open neighbourhood of $T$ passes this test, by its first nonzero Taylor coefficient or local vanishing. We use “analytic” in this global sense. Separate analytic pieces can have incompatible lines at a join.

For $m=0,1,\ldots$, let $C^m$ refer to the cost alone and use the maximum of the uniform norms of derivatives through order $m$, with one-sided derivatives at the ends. The $C^\infty$ topology is convergence in every such norm. All continuity assertions about $\Delta$ are relative to the indicated admissible class with the other data fixed.

## 2. Smooth approximation preserving every old budget point

**Theorem 1.** Let $m\in\{0,1,\ldots,\infty\}$ and let $c$ be an admissible $C^m$ cost. In every $C^m$ neighbourhood there is a smooth cost $\widetilde c$ passing (4) and satisfying
\[
          0\le G_{\widetilde c}(t,x)\le G_c(t,x)
                     \qquad(t\in T,\ x\in P_t).                    \tag{5}
\]
In particular it is admissible and has enlargement zero. On the admissible $C^m$ class, $\Delta$ is lower semicontinuous at $c$ if and only if $\Delta(c)=0$. The same equivalence holds when a particular continuous linear selection $p$ is required to stay feasible throughout the class.

The proof contracts finitely many directional costs simultaneously. The need to handle zeros shared by several directions is the reason for the subspace construction below.

### 2.1. A finite list of directions

Intersect $\ker A$ with each closed coordinate orthant and with $\|v\|_1=1$. Within that orthant the last constraint is linear. Take all vertices of each nonempty compact polytope so obtained. Adjoin a basis of each nonzero member of $\mathcal L$ and denote the resulting finite set of nonzero vectors by $D$.

Suppose at each time and for every $d\in D$ the number $d^\top\widetilde c$ lies in the closed segment with endpoints $0$ and $d^\top c$. Let $y$ minimize $c^\top x$ on $P_t$. For $x\ne y$ in $P_t$, decompose $x-y$ as a nonnegative combination of the vertices in one orthant containing $x-y$, using its $\ell^1$ normalization. Discard zero coefficients. In a coordinate where $x-y$ vanishes all contributing vertices have zero coordinate, by sign compatibility. Every negative entry of a contributing $d$ is therefore at a positive coordinate of $y$. A small positive step from $y$ along $d$ is feasible, so $c^\top d\ge0$. Summing yields
\[
           0\le\widetilde c^\top(x-y)\le c^\top(x-y).
\]
Thus $y$ is still a minimizer and (5) follows, including the case $x=y$. This argument also controls any recession directions. If $D$ is empty, arbitrary smooth approximation suffices.

### 2.2. Removing simultaneous flat zeros

Fix a finite $m$ and nonempty $D$. We construct a smooth approximation obeying the segment conditions of §2.1 and (4). A scalar function is called flat through order $m$ at $t$ if its value and derivatives through order $m$ vanish there. Put
\[
 E(t)=\operatorname{span}\{d\in D:d^\top c\text{ is flat through order }m\text{ at }t\}.
\]
Every vector in $E(t)$ annihilates all these jets. Let $\mathcal B$ be the finite list of distinct nonzero spans of subsets of $D$, and put $N=|\mathcal B|$. In this section $\mathcal B$ indexes subspaces. For $B\in\mathcal B$ the set $K_B=\{t:B\subseteq E(t)\}$ is closed, by testing a basis from $D\cap B$. Near each $t$ one has $E(v)\subseteq E(t)$, since the finitely many nonflat tests remain nonflat.

Choose $\eta>0$ with $(N+1)\eta<1$. In order of decreasing dimension, form smooth scalar cutoffs $0\le\chi_B\le1$ and linear maps depending on time,
\[
                M_B=1-\chi_B\pi_B .
\]
Here $1$ denotes the identity operator. Write $U_B=\operatorname{int}_T\{\chi_B=1\}$. The part to cover at the step for $B$ is the compact set
\[
              K'_B=K_B\setminus\bigcup_{C\supsetneq B} U_C .
\]
All larger spans have already been treated. On $K'_B$ one has $E(t)=B$, since a strictly larger $E(t)$ would already be covered by the interior for itself or a larger span. If $K'_B$ is empty use $\chi_B=0$. Otherwise choose $\chi_B=1$ on a relative neighbourhood of $K'_B$ and arrange
\[
\begin{split}
 &E(v)\subseteq B\quad(v\in\operatorname{supp}\chi_B),\\
 &\operatorname{supp}\chi_B\cap\operatorname{supp}\chi_C=\varnothing
      \quad\text{for every earlier }C\text{ with }B\not\subseteq C,\\
 &|d^\top\pi_B c(v)|\le\eta |d^\top c(v)|
      \quad(v\in\operatorname{supp}\chi_B,\ d\in D\setminus B).
\end{split}                                                         \tag{6}
\]
The boundaries in $T$ of the sets $\{\chi_B=1\}$ can be made finite and pairwise disjoint. We can also make the change produced by this step in the current $C^m$ curve arbitrarily small.

Here are the details of these choices.

1. The first two requirements follow by taking a sufficiently small neighbourhood of $K'_B$. The earlier closed supports that must be avoided miss $K'_B$ by their own first requirement.
2. Uniform Taylor remainders at the compact set $K'_B$ give
\[
      \|(\pi_B c)^{(j)}(v)\|=o(\sigma^{m-j})\quad(0\le j\le m)
        \qquad\text{for }\operatorname{dist}(v,K'_B)\le 3\sigma,
                                                                    \tag{7}
\]
as $\sigma\downarrow0$. For $d\notin B$ from the list, $d^\top c$ has only finitely many zeros on $K'_B$. Each has a first nonzero derivative of order at most $m$ and is isolated even in $T$. Away from their small neighbourhoods the absolute value is bounded below near the remaining compact set. Consequently, off $K'_B$ and close to it, $|d^\top c(v)|$ is bounded below by a positive constant times $\operatorname{dist}(v,K'_B)^m$. For $m=0$ use a positive constant. Applying (7) with the distance itself as scale gives the last condition of (6). On $K'_B$ the numerator vanishes.
3. At scale $\sigma$, take a maximal $\sigma$-separated subset of $K'_B$. About each centre use a smooth cutoff equal to one precisely on the closed interval of radius $r$ about it, strictly between zero and one for distances in $(r,2r)$ and zero at distances at least $2r$. Use a fixed rescaled profile and choose $\sigma<r<3\sigma/2$ separately at each centre. Avoid all earlier level-one boundary points and the ends of $T$ as interval endpoints. Combine the cutoffs $\psi$ as $1-\prod(1-\psi)$. The level-one set is the union of the inner intervals intersected with $T$. The overlap is uniformly bounded by separation on the real line. Hence its cutoff derivatives of order $j$ are $O(\sigma^{-j})$.
4. On the support of $\chi_B$, every earlier nonidentity factor comes from a space containing $B$. The projection onto $B$ of the current curve is therefore $\pi_B c$ multiplied by the product of the earlier scalar factors $1-\chi_C$ there. More precisely the change on all of $T$ is $-\chi_B(\prod_{\rm earlier}(1-\chi_C))\pi_B c$, since it vanishes off that support. Earlier cutoffs are fixed. The derivative bounds and (7), by the product rule, make the change $o(1)$ in $C^m$.

At each time the active subspaces form an inclusion chain, so their projections commute. Denote the resulting product by $M$ in order of application. Every nonzero $E(t)$ is contained in a span $B$ with $t\in U_B$. In particular every flat direction from $D$ is killed on a neighbourhood of its flat point.

### 2.3. Preserving signs through smoothing

For $d\in D$ put
\[
             p_d=\prod_{B\ni d}(1-\chi_B).
\]
We have
\[
             |d^\top Mc-p_d d^\top c|\le N\eta p_d |d^\top c|.       \tag{8}
\]
Indeed use the partial products. A step with $d\in B$ multiplies both terms being compared by $1-\chi_B$. A step with $d\notin B$ leaves the partial $p_d$ unchanged. By (6) and step 4 above its increment in the scalar cost is at most $\eta|d^\top c|$ times the product of all earlier $1-\chi_C$, which is at most the partial $p_d$. This proves (8) by induction.

The compact set $J_d=\overline{\{p_d>0\}}$ avoids flat zeros of $d^\top c$. Hence $d^\top c$ has only finitely many zeros there. Choose a vector polynomial $h$ arbitrarily close to $c$ in $C^m$, matching all jets through order $m$ at the union of these finite zero sets. For completeness, approximate the highest derivative uniformly by polynomials and integrate with matching initial values. Uniform polynomial approximation on an interval follows, for instance, from the Bernstein averages and the variance bound in §3.3 below. Correct the resulting jet errors by a fixed finite Hermite interpolation operator. This operator exists since a polynomial of degree below the sum of the multiplicities with all prescribed jets zero must vanish. The correction tends to zero in $C^m$.

Taylor's formula at each zero of order $j\le m$ bounds $\|h-c\|$ there and nearby by a constant times $\|h-c\|_{C^m}$ times distance to that zero to the power $j$. Using compactness away from the zeros we can ensure
\[
               \|d\|\,\|h-c\|\le\eta |d^\top c|\quad\text{on }J_d
                      \qquad(d\in D).
\]
All factors are contractions and commute pointwise. The ones containing $d$ scale $d$ by the corresponding factors in $p_d$. It follows that $|d^\top M(h-c)|\le\eta p_d |d^\top c|$ everywhere, including where $p_d=0$. Thus
\[
 \widetilde c=\frac{Mh}{1+(N+1)\eta},\qquad
 \frac{1-(N+1)\eta}{1+(N+1)\eta}p_d |d^\top c|
     \le |d^\top\widetilde c|\le p_d |d^\top c| .                   \tag{9}
\]
The signs agree whenever the new value is nonzero, by (8) and the error bound. This is the segment condition. First make $\eta$ small, then the successive changes in §2.2 small, then the polynomial error small for the fixed smooth $M$. This gives any requested $C^m$ accuracy.

### 2.4. Checking the projected lines at the cutoff boundaries

Fix $t$ and a nonzero $L\in\mathcal L$, with the basis from $D$. If some basis vector $d$ has $p_d(t)>0$, the old $d^\top c$ is nonflat at $t$. The lower bound in (9) implies that $\pi_L\widetilde c$ has a nonzero jet of order at most $m$. Its first such coefficient gives a single line in (4).

Suppose now that every basis vector is killed at $t$. Among the subspaces with $\chi_B(t)=1$ the largest contains $L$, by nesting. If an interior plateau at $t$ contains $L$ in its subspace, $\pi_L\widetilde c$ is locally zero. Otherwise the largest such $B$ is at its level-one boundary, the only such boundary at $t$. The smaller level-one subspaces at $t$ are interior plateaus and their union cannot contain the whole basis. Choose a basis vector $d$ outside all of them. It is nonflat for $d^\top c$ at $t$, since flat directions are covered by interior plateaus.

Because $L\subseteq B$, the projected new cost is $1-\chi_B$ times the smooth projected expression obtained by omitting $M_B$ in (9). Along points approaching $t$ with $1-\chi_B>0$, cancel this factor in the lower bound in (9). The remaining factors in $p_d$ are bounded below by a positive constant near $t$. Such points exist arbitrarily close to $t$. Taylor's formula for the nonflat $d^\top c$ now excludes vanishing of all jets through order $m$ of the projected expression with $M_B$ omitted. Its leading coefficient gives the unique possible limiting line for the original product. This also covers one-sided approaches and $m=0$.

We have proved (4). By §2.1 and (5), both hypotheses (2) persist, and the result quoted after (4) gives $\Delta(\widetilde c)=0$. For $C^\infty$ use successive finite orders tending to infinity. The lower semicontinuity assertion follows by density at positive values and nonnegativity at zero. This proves Theorem 1. $\square$

**A relative open set of continuity.** For finite $m$, suppose that for each $L$ of dimension at least two and every $t$, some derivative through order $m$ of $\pi_L c$ is nonzero there. When there is at least one such $L$, the maximum of the jet norms at $(t,L)$ has a strictly positive minimum over times and these subspaces. This condition is open in $C^m$ and forces (4) by Taylor's formula. On this relative open set the width is identically zero. It is a sufficient test only.

## 3. When can the cost be polynomial?

### 3.1. A criterion depending only on the allowance

**Theorem 2.** Fix $T$, a continuous $s\ge0$ and any one $m\in\{0,1,\ldots,\infty\}$. The following are equivalent.

1. There exists a nonzero real polynomial $h$ with $0\le h\le s$ on $T$.
2. For every choice of the remaining fixed data in §1 and every admissible $C^m$ cost, admissible polynomial costs approximate it in $C^m$.
3. For every such choice, each smooth admissible cost of enlargement zero is a uniform limit of admissible analytic costs.

In condition 2 one can retain a chosen $p$ in (2) and every old budget-feasible point in any preassigned bounded region, uniformly in time. All these polynomial approximants have enlargement zero. Condition 1 is equivalent to having only finitely many zeros of $s$ with a positive power lower bound near each zero, including the relative endpoints. Strictly positive $s$ satisfies it. Indeed a nonzero polynomial supplies those lower bounds. Conversely multiply sufficiently high even powers of the distances to the finitely many zeros and scale down, using compactness elsewhere. The empty product is one.

*Proof of sufficiency.* It suffices by Theorem 1 to start from a smooth cost $q$ satisfying (5) in place of $\widetilde c$. Fix $M\ge1$ bounding the $\ell^1$ norms on the prescribed region, the range of $p$ and all $K(t)$. A single label and compactness give the last bound. Use Hermite interpolation at the zeros in $T$ of a polynomial $h$ from condition 1, with its actual multiplicities, to write
\[
                          q=J+h v
\]
where $J$ is a vector polynomial and $v$ is smooth. At each zero this follows by the integral Taylor remainder, also from one side. If there are no zeros take $J=0$.

For $0<\lambda<1$ approximate $(1-\lambda)v$ by a vector polynomial $w$ in the requested finite derivative norms with uniform error at most $\lambda/(2M)$ in each coordinate. Put
\[
              d=(1-\lambda)J+h\left(w+\frac{\lambda}{2M}\mathbf1\right).
\]
Componentwise,
\[
            0\le d-(1-\lambda)q\le \frac{\lambda h}{M}\mathbf1.
\]
Since every original variable is nonnegative, $V_d\ge(1-\lambda)V_q$ and is finite even for unbounded original fibres. For $x\in P_t$ with $\|x\|_1\le M$,
\[
       G_d(t,x)\le (1-\lambda)G_q(t,x)+\lambda h(t)
                \le (1-\lambda)G_c(t,x)+\lambda s(t).              \tag{10}
\]
This preserves both tests in (2). Taking $\lambda$ and the polynomial error sufficiently small gives the required approximation. For the smooth topology take a diagonal sequence. This proves $1\Rightarrow2$, and $2\Rightarrow3$ follows by applying the construction to smooth inputs.

### 3.2. A separation from analytic costs at width zero

Suppose condition 1 fails. Use $P=Q$ equal to the probability simplex in three coordinates and one constant ball of radius $1/2$ centred at its barycentre. All edge midpoints are inside, all vertices outside. Choose two nonnegative smooth bumps $u,v$ of height one supported in disjoint ordered subintervals separated by an open gap. Take
\[
                         c=(u,0,v).
\]
The original minimum is zero, with constant linear selection $e_2$. Use the midpoint of the edge $x_1=0$ on the left, the midpoint of $x_3=0$ on the right and a linear transition in the gap. This gives width zero for the prescribed $s$.

Let $d$ be analytic and satisfy even just the simultaneous pointwise test. At each time any point in the ball has all coordinates at most $5/6$. At least $1/6$ of its simplex mass is outside any chosen cheapest coordinate. Hence the difference between the second cheapest and cheapest coefficients, counted with multiplicity, is at most $6s(t)$. By boundedness of the remaining differences,
\[
             \left|\prod_{i<j}(d_i(t)-d_j(t))\right|\le C s(t) .      \tag{11}
\]
If the analytic product were nonzero as a function, it would have finitely many zeros on $T$, each of finite order. As in Theorem 2 this would imply condition 1. Thus some pair is identically equal on the whole interval, since finitely many discrete zero sets cannot cover it. Every pair of entries of $c$ differs by one at one of the two peaks. The Euclidean uniform distance from $c$ to $d$ is at least $1/\sqrt2$. This contradicts 3 and proves Theorem 2. $\square$

The quantifier over the remaining data matters. A zero allowance can cause this obstruction, yet constant costs for the same allowance may already be admissible polynomials.

### 3.3. Exact closure for a fixed original polyhedron and $s=0$

**Proposition 3.** Suppose $P_t=P$ is constant, possibly unbounded, and $s=0$. Keep the other data of §1, including possibly moving extra right-hand sides and balls. For an admissible $C^m$ cost, the following conditions are equivalent.

* It belongs to the uniform closure of admissible analytic costs.
* It belongs to the $C^m$ closure of admissible polynomial costs.
* With $G=\bigcap_{u\in T}\arg\min_{x\in P} c(u)^\top x$, one has
\[
                        G\cap Q_t\cap K(t)\ne\varnothing
                            \qquad(t\in T).                         \tag{12}
\]

If a particular linear path $p$ has to remain feasible for the approximants, add $p(t)\in G$ for every $t$ to (12).

*Necessity.* For an analytic admissible cost $d$, split the interval at the finitely many zeros of the nonidentically zero scalar products with the orthant vertices in §2.1. On each open cell the minimizing face of $P$ is constant. In fact feasible small steps from a minimizer along the contributing directions in §2.1 still have nonnegative costs throughout that cell, and the reverse comparison follows by interchanging the times.

A continuous linear selection at a join belongs to the two adjacent closed faces. Take a shared point $x$. For any $y$ in the face on one side, $d(t)^\top(y-x)=0$ on an open cell and hence on all of $T$. Thus the two faces coincide. The resulting face minimizes also at all the partition points by continuity, even if the face there is larger. It meets $Q_t\cap K(t)$ at the partition points by limits of bounded pointwise witnesses from an adjacent cell. Any retained path $p$ lies in the common face everywhere by continuity.

For a uniform limit, fix $t$ and take a convergent subsequence of such witnesses in $Q_t\cap K(t)$. They minimize at **every** $u$ on the same $P$. Their simultaneous inequalities against every fixed competitor on $P$ pass to the limit, so the limit belongs to $G$. This subsequence may depend on $t$. The condition on a retained $p$ passes directly.

*Sufficiency.* The common face $G$ has a finite description. Choose finitely many times whose costs span the linear span of the cost range. Requiring minimality at those times suffices, by comparing with one point of $G$ and using linearity. For the zero span use $G=P$.

There is a continuous selection of $G\cap Q_t$. To see this, take the unique minimum-norm point there. Along times tending to $t$ these minimizers are bounded by (12). Any point of the limiting fibre can be recovered along a subsequence by the following argument from [C, §2.3]. Add nonnegative slacks to the extra rows and use the fixed equations defining $G$ as well. Take bounded feasible lifts $w_j$ from (12) and pass to $w_j\to w$. For any feasible lift $y$ at $t$ set
\[
           \lambda_j=\min\big(\{1\}\cup\{w_{j,i}/w_i:w_i>0\}\big).
\]
Then $w_j+\lambda_j(y-w)$ is feasible at the approaching time and tends to $y$. Indeed the difference is in the fixed kernel and nonnegativity follows coordinatewise. Applying this to the minimum-norm point at $t$ along any convergent subsequence of nearby minimizers proves continuity by uniqueness. A retained $p$ already supplies the linear selection when specified.

After affine rescaling to $[0,1]$, the Bernstein polynomials of $c$ are convex combinations of sampled costs. Every point of $G$ minimizes each combination. Hence (12) and the linear selection ensure admissibility. For clarity, the Bernstein average of a continuous function at $t$ uses the law of a binomial count divided by its sample size $n$, with mean $t$ and variance at most $1/(4n)$. Uniform continuity and the variance bound give uniform convergence. The derivative of order $j\le n$ is the degree $n-j$ average of the $j$th forward differences at mesh $1/n$ multiplied by $n(n-1)\cdots(n-j+1)$. This follows by differentiating the binomial weights. Each difference multiplied by $n^j$ is an average of the $j$th derivative over shifts between $0$ and $j/n$, by successive integration. The change of sample positions from $i/(n-j)$ to $i/n$ is at most $j/n$, and the factorial ratio divided by $n^j$ tends to one. This gives the claimed $C^m$ convergence, for each fixed derivative order in the smooth case. The remaining implication is immediate. $\square$

## 4. The fixed accumulation example and its constant-allowance version

We now seek a perturbation scale that does retain a positive lower bound. Use the data of [L, §6, (20)–(22)] exactly as the first base problem. We give all details needed for the perturbations. The enlargement $\Gamma$ of the unperturbed example and the mechanism of its second-round failure are already in [L].

### 4.1. Five variables

Let $T=[0,1]$, $\Gamma=1/16$, $\gamma=\Gamma/\sqrt6$, $e=(0,0,1)$ and $\nu=(1,1,-2)/\sqrt6$. The original polytope $P$ consists of $x$ in the three-coordinate probability simplex and a nonnegative pair $(y_+,y_-)=(1+h,1-h)$, $-1\le h\le1$. The kernel has dimension three. There are no extra rows. Use the unit ball centred at
\[
                           (e+(1+\Gamma)\nu,1,1).
\]
All distances are in the original coordinates. In particular the pair contributes $2h^2$ to squared distance.

For $j\ge1$ write $\tau_j=\epsilon_j=2^{-j}$ and take the two intervals
\[
 J_j^+=(\tau_j-\tau_j/4,\tau_j),\qquad
 J_j^-=(\tau_j,\tau_j+\tau_j/4).
\]
The plus sign labels the left interval. Call the union of the two closures a block. Distinct blocks are disjoint. Use $i_j=1$ for odd $j$, $i_j=2$ for even $j$. On an interval $(l,r)$ of this list put $\lambda(t)=\exp(-4/((t-l)(r-t)))$, and set $\lambda=0$ on the complement of the union of all these open intervals. For the current pair abbreviate $\epsilon=\epsilon_j$ and $i=i_j$. Define
\[
 \begin{aligned}
    L^+&=h+\epsilon x_1,          & m^+&=1,\\
    L^-&=-h-\epsilon x_1+\epsilon^2 x_i,
                                  & m^-&=1+\epsilon-\mathbf1_{\{i=1\}}\epsilon^2 .
 \end{aligned}                                                       \tag{13}
\]
We denote a linear objective by its value at a point $X$. Write $c_0(t)[X]=\lambda(t)L^\pm(X)$ on $J_j^\pm$, and zero off the intervals. Fix the allowance $s(t)=\lambda(t)m^\pm$ on the intervals and zero elsewhere. The minimum of each $L^\pm$ is $-m^\pm$, so $V_{c_0}=-s$. This choice of $s$ is made **once**. Subsequent cost changes keep $s$ fixed, even if they change the minimum.

These data are smooth. Indeed with $D=(t-l)(r-t)$, any derivative of a fixed order of the bump is bounded by $C\exp(-4/D)(1+D^{-N})$ for constants depending only on that order, by repeated differentiation and the uniform bounds on derivatives of $D$. The maximum of $D$ is $\epsilon^2/64$. At each edge every derivative tends to zero. At the accumulation point the bounds decay faster than any power of $t$, since $t$ and $\epsilon$ are comparable on a block. Extension by zero therefore works at every order by difference quotients. The same estimates hold up to a common factor when the multiplier on each half-interval is constant and all the multipliers have a common bound.

The constant path $p_0$ with $x=e,h=0$ satisfies the linear budget. For each pair put
\[
 p_1=(0,1/2,1/2),\qquad p_2=(1/2,0,1/2),\qquad
 Y_j:\ x=p_i,\quad h=-\epsilon x_1 .
\]
Both forms vanish at $Y_j$. By [L, (19)] or direct expansion its squared distance to the centre is bounded by
\[
       \tfrac12+(1+\Gamma)^2-\tfrac{3(1+\Gamma)}{\sqrt6}
                   +2(\epsilon/2)^2
         \ \le\ \frac{613}{1280}+\frac18\ <\ \frac58 .            \tag{14}
\]
Use $Y_j$ also at the edges of its block. In the gaps any point of $P$ is allowed by the linear budget. At zero use, for example, $x=p_1,h=0$. This proves (2).

### 4.2. Seven variables and a fixed positive allowance

For a second problem add a nonnegative pair $(v,v')=(v,2-v)$, append $(1,1)$ to the centre and keep the unit radius. Impose $v\ge1$ only in $Q$. The original polytope for minimization allows $0\le v\le2$, and the kernel now has dimension four. Set
\[
 \widehat c_0(t)[X]=c_0(t)[X]+s(t)\textstyle\sum_{i=1}^3 x_i+(1-s(t))v,
                  \qquad \widehat s=1 .                            \tag{15}
\]
Here and below $c_0$ ignores the added pair. We have $0\le s<1$ from the bump bound and $m^\pm\le3/2$, so the original minimum is zero and the minimum on $Q$ is $1-s$. On $Q$ the new budget reads
\[
                      c_0(t)[X]+(1-s(t))(v-1)\le0 .
\]
Projection into the five variables takes feasible points to feasible points and the section $v=1$ restores them at no distance cost. These maps work for paths and any common enlargement. This is the section argument of [L, §4.3] with a shift by $s\sum x_i$ to compensate for the nonzero original minimum in §4.1. Include $v=1$ in $p_0,Y_j$ in this version.

Throughout §§5–6 write $c_*$ for the chosen base cost, $s_*$ for its fixed allowance and $P$ for its original product polytope. In formulas for linear forms, a constant on the simplex is represented by that constant times $\sum x_i$ and $h=(y_+-y_-)/2$. This fixes actual coefficient curves for claims about smooth approximation and jets.

## 5. Sharp bounds at the scale left by cancellation

For a linear form $u$ write $\operatorname{osc}_P u=\max_P u-\min_P u$. This disregards arbitrary changes constant on $P$, which have no effect on the gap. Let $d$ be an admissible replacement cost. Define extended nonnegative numbers
\[
 \alpha_j^\pm(d)=\liminf_{\substack{t\to\tau_j\\t\in J_j^\pm}}
       \frac{\operatorname{osc}_P(d(t)-c_*(t))}
            {\lambda(t)\epsilon_j^2}.                              \tag{16}
\]
Only one sequence on each side of each sufficiently late join needs to realize a small ratio. These are conditions on the input cost. They impose no regularity on the variation of the selected points beyond continuity of the path sought.

**Theorem 4 (two one-sided perturbation bounds).** For arbitrary finite $A_+,A_-\ge0$ impose
\[
                \limsup_{j\to\infty}\alpha_j^\pm(d)\le A_\pm .
                                                                    \tag{17}
\]
For either fixed problem of §4 the minimum of $\Delta(d)$ under (17) is
\[
    \boxed{\displaystyle
       \left[\Gamma-\sqrt6\,r\right]_+,\qquad
       r=\frac{A_+/2+A_-}{1+A_-}.}                                  \tag{18}
\]
The same minimum is attained by smooth costs preserving the original value function, all old linear budget points at each time, and all cost jets at every join, every outer block edge and zero. In the subclass retaining $p_0$, the exact set of widths is the closed interval from (18) to $\Gamma$. Each width in that interval can be achieved arbitrarily close to $c_*$ in $C^\infty$.

In particular (17) guarantees a strictly positive bound exactly when
\[
                    A_+/2+(1-\gamma)A_-<\gamma .                    \tag{19}
\]
At equality a perturbation satisfying (17) can already make the enlargement zero. If both bounds vanish, retaining $p_0$ fixes the width at $\Gamma$. A scale comparable to $\lambda\epsilon^2$ suffices to destroy the width, even with the same jets at every switch.

### 5.1. Necessary inequalities at all late joins

Take a continuous path $X(t)$ for the replacement cost at any admissible enlargement $\delta$. At each time let $Y$ minimize the base cost on $P$. Comparison with $Y$ in the definition of $V_d$ gives
\[
 G_{c_*}(t,X(t))-s_*(t)
             \le (d(t)-c_*(t))[Y-X(t)].                            \tag{20}
\]
The left side is $\lambda L^\pm(X)$ in the five-variable model. The lift adds the nonnegative term $(1-s)(v-1)$ on $Q$.

We need the following more precise version of the oscillation bound. On the plus side choose a base minimizer with $h_Y=-1$ and $(x_Y)_1=0$ by redistributing just the mass $x_1$ over the two other coordinates. On the minus side take $h_Y=1$, $x_Y=(1,0,0)$. In the lift use $v_Y=0$ on both sides. For any linear form $u$ and $X$ in the corresponding fibre these choices give
\[
 \begin{aligned}
  u[Y-X]&\le\operatorname{osc}_P u\ \max\{x_1,(1+h)/2,v/2\}
                                                   &&\text{on the plus side},\\
  u[Y-X]&\le\operatorname{osc}_P u\ \max\{1-x_1,(1-h)/2,v/2\}
                                                   &&\text{on the minus side}.
 \end{aligned}                                                       \tag{21}
\]
Omit $v/2$ in five variables. In fact the oscillation on the product is the sum of oscillations on the factors. The moved simplex mass is respectively $x_1$ or $1-x_1$, and displacement on each interval factor is measured as a fraction of its full length. Multiplying each factor oscillation by its fraction proves (21).

By (17) all sufficiently late $\alpha_j^\pm$ are finite. At each such join take sequences realizing the two lower limits separately. In the lift, (20) before division forces $v(\tau_j)=1$, because $\lambda\to0$, $s\to0$ and the forms $L^\pm$ stay bounded. Drop the nonnegative extra term, divide by $\lambda$, and pass to the two limits. Write $x_{l,j}=x_l(\tau_j)$, $h_j=h(\tau_j)$. We obtain
\[
 \begin{aligned}
 h_j+\epsilon x_{1,j}
     &\le \epsilon^2\alpha_j^+\,M_j^+,\\
 -h_j-\epsilon x_{1,j}+\epsilon^2 x_{i,j}
     &\le \epsilon^2\alpha_j^-\,M_j^- ,
 \end{aligned}                                                       \tag{22}
\]
where $M_j^\pm$ are the maxima from (21) at the join. Since $M_j^\pm\le1$, we have $h_j=-\epsilon x_{1,j}+O(\epsilon^2)$. Thus $h(0)=0$ and in the lift $v(0)=1$.

Add (22), divide by $\epsilon^2$, and take the two parity subsequences. Writing $x_l=x_l(0)$ gives
\[
     x_i\le A_+\max\{x_1,1/2\}+A_-\max\{1-x_1,1/2\},
                                     \qquad i=1,2.                 \tag{23}
\]
Suppose $r<\gamma$, since otherwise the desired lower bound is zero. Then $A_++A_-<2\gamma<1$. If $x_1>1/2$, the right side for $i=1$ is at most $(A_++A_-)x_1<x_1$, impossible. So
\[
            x_1\le r,\qquad x_2\le(1+A_-)r-A_- x_1 .
\]
As $A_-<1$ this gives $x_1+x_2\le2r$. The projection of the displacement $x-e$ onto $\nu$ is $\sqrt6(x_1+x_2)/2$. Distance from the centre at zero is at least $1+\Gamma-\sqrt6\,r$. This proves the lower bound.

### 5.2. A sharp construction on the whole interval

Use a common scaling factor $\theta\in[0,1]$ to choose $a=\theta A_+$, $b=\theta A_-$ with
\[
          r'=\frac{a/2+b}{1+b}=\min(r,\gamma).
\]
Take $\theta=1$ when $r\le\gamma$ and $\theta=\gamma/(A_+/2+(1-\gamma)A_-)$ otherwise. Here $a,b$ denote scalar perturbation sizes. In particular $a+b\le2\gamma<1/16$. Modify the two normalized forms in (13) to
\[
           \widetilde L^+=L^+-\epsilon^2(a/2)(1+h),\qquad
           \widetilde L^-=L^--\epsilon^2 b(1-x_1).                  \tag{24}
\]
Use these forms times $\lambda$, with the same additional terms in (15) for the lift. Leave all gaps and edges unchanged.

The new minima of the forms are still $-m^\pm$. On the left the coefficient of $h$ stays positive, and the subtraction vanishes at $h=-1$. On the right the minimizing choice $h=1,\ x_1=1$ remains optimal. Indeed the coefficient of $x_1$ after pulling out the constant is at most $-\epsilon+\epsilon^2(1+b)<0$, and other simplex coefficients are nonnegative. The subtraction vanishes at that vertex. Hence the original $V$ is preserved, including in (15). Both changes only decrease costs of points of $P$. This proves inclusion of all the old linear budget sets and (2). The oscillations of the changes are exactly $\lambda\epsilon^2a$ and $\lambda\epsilon^2b$. The uniform derivative estimate in §4.1 proves the assertion about smoothness and jets.

For a block use $x_1=x_2=q$, $x_3=1-2q$ and $v=1$ if needed. Setting the first modified form equal to zero gives
\[
 D_j=\epsilon^2 a/2,\qquad H_j(q)=\frac{D_j-\epsilon q}{1-D_j},
                          \qquad h=H_j(q).
\]
Then $h+\epsilon q=D_j(1-\epsilon q)/(1-D_j)$. Substitution into the second form gives precisely
\[
             q\le r_j=\frac{b(1-D_j)+a/2}
                              {(1+b)(1-D_j)+a\epsilon/2}.          \tag{25}
\]
The denominator is positive. We have $D_j\le1/128$ and
$r_j\le b+a/(2(1-D_j))<1/8$, so $|H_j(q)|<1$ for $0\le q\le r_j$. Also $r_j\to r'$. These constant block points satisfy both inequalities, including the join and the two outer edges.

Use $q=r_j$ and denote the resulting point by $Z_j$. The limit point has $q=r'$ and $h=0$. Its displacement in the simplex from $e$ is $\sqrt6\,r'\nu$, so its distance to the centre is $1+\delta_*$ with $\delta_*=\Gamma-\sqrt6\,r'$. At a finite block the distance can exceed that value. Write $\rho_j$ for the distance of $Z_j$, $e_j=[\rho_j-(1+\delta_*)]_+$ and $\kappa=1-\sqrt{5/8}>0$. Replace $Z_j$ by
\[
            (1-\mu_j)Z_j+\mu_j Y_j,\qquad
            \mu_j=\frac{e_j}{e_j+\kappa}.                           \tag{26}
\]
Both points satisfy both modified forms. The distance of $Y_j$ is at most $1-\kappa$ by (14). Convexity gives distance at most $1+\delta_*$, and $\mu_j\to0$. Use the corrected constant on each closed block, since both the centre and radius are constant. Interpolate affinely across each gap, where the section $v=1$ is allowed for every original five-coordinate point. Continue constantly to the right of the first block. The block limits give continuity at zero, including along the gaps. This proves actual attainment of (18).

Varying $\theta$ from zero to the chosen value realizes the whole interval by (22)–(26), using the actual smaller caps in the lower bound. The retained $p_0$ gives the upper endpoint bound. To approximate $c_*$ with any of these widths, leave an arbitrary initial finite list of blocks unchanged. On those blocks use $Y_j$ and join them across the same free gaps. Only the tail enters (16)–(23) asymptotically, and its change tends to zero in every smooth norm as the starting index increases. This proves Theorem 4. $\square$

### 5.3. A sharp uniform error radius

For a bound throughout all open half-intervals write
\[
  \mathcal E(d,c_*)=\sup_{j,\pm}\ \sup_{t\in J_j^\pm}
      \frac{\operatorname{osc}_P(d(t)-c_*(t))}{\lambda(t)\epsilon_j^2}.
\]
There is no division at a zero of $\lambda$. We allow the value $+\infty$. This quantity ignores constants on $P$ and imposes no test on the gaps. For any $\rho\ge0$ the smallest width among admissible costs with $\mathcal E\le\rho$ is
\[
           \left[\Gamma-\sqrt6\,\frac{3\rho}{2(1+\rho)}\right]_+ .
\]
Indeed take $A_+=A_-=\rho$ in Theorem 4. The constructions meet the uniform bound. Consequently the exact radius at which zero width first becomes possible is $2\gamma/(3-2\gamma)$. With $p_0$ retained, the drop in width near the base cost is bounded by $(3\sqrt6/2)\mathcal E$, with sharp leading constant. This is a centred bound at $c_*$.

## 6. Arbitrary tails, exact second refinement and semicontinuity

The lower estimate in §5 used upper bounds on the errors. The next family is governed by a lower limit. The pairing of the odd and even blocks ensures that the tightest two coordinate bounds occur along the same subsequence of pairs.

**Theorem 5.** For either fixed problem in §4 there is a compact family of admissible smooth costs $d_u$, parametrized homeomorphically by the product cube $[0,1]^{\mathbb N}$ with coordinates $u_n$ indexed by $n=1,2,\ldots$, such that
\[
              \boxed{\displaystyle
              \Delta(d_u)=\Gamma(1-U),\qquad U=\liminf_{n\to\infty}u_n .}
                                                                    \tag{27}
\]
All preserve the base value function, all old linear budget points and all the jets specified in Theorem 4. They have a common constant linear selection. When $U<1$, the first empty fibre of the ball-cut field appears in round two at zero alone. For each $u$, every relative neighbourhood of $d_u$ contains costs of every width in $[0,\Gamma]$. On this compact family the width is of Baire class exactly two.

*Construction.* In (24) use
\[
                 a_j=2\gamma u_{\lceil j/2\rceil},\qquad b_j=0
\]
on the $j$th pair of half-intervals. All the admissibility and jet assertions follow from §5.2. The cost determines each parameter by inspection of a plus interval. The map is continuous from the product topology into $C^\infty$ by the uniform derivative bounds on the tails in §4.1 and continuous dependence on each finite initial segment. It is a homeomorphism onto its image by compactness and the Hausdorff property.

### 6.1. The exact linear fibre at the accumulation point

Suppress the superscript $d_u$. At a join $\tau_j$, $F_1$ requires both forms in (24) to be nonpositive. Indeed this follows by dropping any nonnegative extra term and taking limits on both halves. In the lift $v=1$ already holds at the join. Conversely each point satisfying both forms there persists on both adjacent intervals, so these conditions are exact. With $D_j=\epsilon_j^2 a_j/2$, they read
\[
           -\epsilon_j x_1+\epsilon_j^2 x_{i_j}
             \ \le h\le\ H_j(x_1)=\frac{D_j-\epsilon_j x_1}{1-D_j}.
                                                                    \tag{28}
\]
At zero $F_1$ consists of the whole simplex with $h=0$ and, in the lift, $v=1$. Necessity follows by approaching along both kinds of halves in (24). For sufficiency keep $x$ fixed. Use $h=-\epsilon_j x_1$ on a plus half, $h=-\epsilon_j x_1+\epsilon_j^2 x_{i_j}$ on a minus half and $h=0$ in the gaps and at the edges and joins. These values lie in $[-1,1]$ and tend to zero. Use the section in the lift. This is only a distance test at zero, so no matching of these approximants at other times is required.

At the next round we claim
\[
             F_2(0)=F_k(0)=
         \{x\text{ in the simplex}:x_1,x_2\le\gamma U\},
               \qquad h=0,\quad v=1\text{ if present}.             \tag{29}
\]
The pair coordinates on the right are understood as in §4. To prove necessity take points of $F_1(\tau_j)$ tending to a given point of $F_2(0)$. From (28),
\[
            x_{i_j}\le
          \frac{a_j}{2}\,\frac{1-\epsilon_j x_1}{1-D_j}.
\]
Take a subsequence $u_{n_l}\to U$ and apply the bound at both $j=2n_l-1$ and $j=2n_l$. This gives both coordinate restrictions.

For sufficiency take any $x$ from the right side of (29). With $r_j$ given by (25) using $a_j,b_j$, replace $x_1,x_2$ by $x_{l,j}=\min(x_l,r_j)$ for $l=1,2$, putting the remaining mass in coordinate three. These vectors tend to $x$ since $\liminf r_j=\gamma U$. Take $h=H_j(x_{1,j})$. This satisfies (28), because the upper bound for $x_{i_j}$ decreases with $x_{1,j}$ and is exactly $r_j$ when $x_{1,j}=r_j$. Use this point throughout the block and interpolate across the free gaps. This gives a continuous linear path with the proposed value at zero. Every such path survives every refinement by induction. Thus (29) holds, with $k=3$ or $4$.

### 6.2. Width and the first empty round

For $t>0$ the field has locally a continuous linear selection meeting the original ball. On a block and just beyond its edges use $Y_j$. At a point strictly inside a gap use a constant feasible section there. These local paths show that all the positive-time linear refinements meet the ball. At zero $F_1$ meets the ball, for example at $p_1$ with $h=0$. For the cut field, [C, (11)–(12)] therefore identifies its first and second refinements with the corresponding linear refinements intersected with the ball. The projection estimate of §5.1 applied to (29) gives distance at least $1+\Gamma-\sqrt6\gamma U$ from the centre. Equality holds at $x_1=x_2=\gamma U$. This proves the first-empty-round assertion and (27) by (3).

There is also a direct attainment check. Use $q_j=\min(\gamma U,r_j)$, $x_1=x_2=q_j$, $h=H_j(q_j)$ and the section in the lift. The points converge to the equality point just found. Apply (26) with $\delta_*=\Gamma(1-U)$ and interpolate across gaps. The weights still tend to zero, even if $u_n$ has no limit. This gives a continuous path at the critical width, including at $U=1$.

### 6.3. Exact oscillation on the compact parameter family

Keep any finite prefix and set the remaining entries to a common number in $[0,1]$. Formula (27) realizes all widths with that prefix. In particular, within this family the width is lower semicontinuous exactly at value zero, upper semicontinuous exactly at value $\Gamma$, and nowhere continuous. Both failures at every intermediate value persist in the ambient admissible class, even if one requires the same $V$, the same $p_0$ and the specified jets.

For the Baire assertion, the function $u\mapsto\inf_{n\ge N}u_n$ is a pointwise limit of continuous finite minima. Its limit as $N\to\infty$ is $U$, giving class at most two. To exclude class one, suppose that continuous functions $f_i$ converge pointwise to the width on the product cube. For $\sigma=\Gamma/8$, the closed sets
\[
          \bigcap_{i,j\ge N}\{|f_i-f_j|\le\sigma\}\qquad(N\ge1)
\]
cover the cube. Some member has nonempty interior. Indeed, if all had empty interior, successive nonempty closed balls in a compatible complete metric, each inside the previous interior and avoiding the next closed set, with diameters tending to zero, would give a point outside the cover. On the resulting open set $f_N$ is within $\sigma$ of the width. Shrink to a nonempty open subset where its oscillation is at most $\sigma$. This contradicts the full oscillation $\Gamma$ there. The same argument applies through the homeomorphism. $\square$

This exact class statement concerns the compact family. It gives a lower bound on the complexity of the width on any larger admissible class containing it. We do not infer a matching upper bound on the entire class.

A different topology gives a quantitative continuity statement on this same family. The normalized oscillation of $d_u-d_w$ on a plus half is $2\gamma|u_{\lceil j/2\rceil}-w_{\lceil j/2\rceil}|$, and on a minus half it is zero. Thus
\[
   |\Delta(d_u)-\Delta(d_w)|\le \Gamma\limsup_n|u_n-w_n|
       =\frac{\sqrt6}{2}\limsup_{j\to\infty}
           \sup_{t\in J_j^+\cup J_j^-}
           \frac{\operatorname{osc}_P(d_u(t)-d_w(t))}{\lambda(t)\epsilon_j^2}.
\]
The inequality follows by bounding the two tails term by term and taking lower limits. Distinct constant sequences give equality. This is a two-cost bound on the displayed family.

## 7. Analytic approximation versus keeping the optimal value fixed

The two problems in §4 have the same tail formula, but different answers to polynomial approximation. The following statements illustrate why it matters which quantities are held fixed.

**Five variables.** On an open gap of positive length the allowance $s$ vanishes. An admissible analytic cost must have identically zero coefficient of $h$ on the original product. In fact at any gap time a nonzero coefficient forces every minimizer to have $|h|=1$. The pair alone then contributes two to squared distance from the centre, which violates the unit ball. Analyticity propagates the zero from the gap. At the midpoint of the first minus interval of length $1/8$ every $d_u$ has coefficient $-\exp(-1024)$ on $h$. As this coefficient is the difference of the $y_+,y_-$ costs, uniform Euclidean cost distance to any admissible analytic input is at least $\exp(-1024)/\sqrt2$. In particular this holds even for members with $U=1$.

**Seven variables.** The allowance is one. By Theorem 2, admissible polynomials of width zero approximate every $d_u$ in $C^\infty$ while retaining $p_0$ and every old linear budget point, since $P$ is compact. If we additionally insist on $V\equiv0$, no such analytic approximation is possible. To see this, an analytic cost with that minimum must vanish at one fixed vertex of the original product at every time. The product over the finitely many vertex values vanishes identically, so some factor does. Each vertex has norm three and $h=1$ or $-1$. At the midpoint of the first plus half, if $h=1$ then $\widetilde L^++m^+=2+\epsilon x_1-\epsilon^2 a_1\ge1$. At the midpoint of the first minus half, if $h=-1$ then $\widetilde L^-+m^-\ge1$. The added term $(1-s)v$ is nonnegative. At one of these two times the value of $d_u$ at that fixed vertex is therefore at least $\exp(-1024)$. The cost separation is at least $\exp(-1024)/3$. This comparison uses all vertices of the original product, including those excluded by $v\ge1$.

**Upper semicontinuity at an analytic input can fail.** Still in seven variables, take the analytic objective $d_{\rm an}[X]=v$. It has $V=0$ and width zero, since the entire section $v=1$ passes the linear budget and contains the centre. For $0<\theta\le1$ take
\[
                    d_{\theta,u}=(1-\theta)d_{\rm an}+\theta d_u .
\]
The minimum is still zero, by a minimizing point of $d_u$ with $v=0$ at each time. Denote the modified five-variable cost by $c_u$. The lifted inequality on $Q$ becomes
\[
                  \theta c_u(t)[X]+(1-\theta s(t))(v-1)\le0 .
\]
Projection and the section give $\Delta(d_{\theta,u})=\Gamma(1-U)$ for every $\theta>0$. All these costs retain $p_0$, and for fixed $u$ converge in $C^\infty$ to $d_{\rm an}$ as $\theta\downarrow0$. Thus even at this analytic cost with positive allowance and the same prescribed original value function, arbitrarily close admissible smooth costs realize every width in $[0,\Gamma]$.

## 8. Checks, scope and dependence on earlier work

### 8.1. Boundary and arithmetic checks

* In Theorem 1 the empty direction list, the zero-order topology, a level-one boundary at a relative endpoint, and a projection vanishing on a neighbourhood all obey the same line test. No positive lower bound on $s$ or bound on all feasible points was used. In Theorem 2 the approximation error in (10) vanishes at every zero of $h$. This is needed even when a single budget inequality is tight.
* With no perturbation in (24), (28) forces $x_{i_j}=0$ and $h=-\epsilon_j x_1$. Formula (29) for the zero sequence recovers the singleton in [L, §6]. At $A_+=2\gamma,A_-=0$ or $A_+=0,A_-=\gamma/(1-\gamma)$ formula (18) first reaches zero on the respective axis. The path (26) works at equality. The sequence alternating between zero and one has $U=0$, even though one subsequence allows the largest displacement. The sequence $u_n=1-1/n$ has $U=1$, even though every entry is strictly below one.
* A finite check used pairs of rationals for elements of $\mathbb Q(\sqrt6)$. Opposite-sign terms were compared by squaring their magnitudes. We used the 49 pairs $(i/100,j/100)$ with $0\le i,j\le6$ integers, the three exact boundary pairs $(2\gamma t,\gamma(1-t)/(1-\gamma))$ for $t=0,1/2,1$, and $(0,2),(4,0),(1,1)$. The numbers below, on and above the threshold in (19) were $12,3,40$, respectively.
* As a second calculation of the lower estimate, split the simplex in (23) at $x_1=1/2$. In each half use the three simplex inequalities, the splitting inequality and the two affine bounds in (23). For each pair of boundary lines with nonzero determinant solve the two equations and retain the feasible intersections. Over the 55 inputs this tested 1,650 line pairs including parallel pairs, with 231 feasible intersections counted with repetitions. In every case the maximum of $x_1+x_2$ clipped above at $2\gamma$ was $2\min(r,\gamma)$.
* For each of the 55 pairs apply the scaling of §5.2 and take $j=1,\ldots,12$. Over 660 blocks, evaluating both halves on the six vertices of the five-coordinate polytope gave 7,920 vertex evaluations of the old and new forms in pairs. The minima, ranges of the changes and the witnesses (14) agreed with the formulas. Independently, on $x_1=x_2$ solve the two zero equations for $(q,h)$ by a determinant, using the values at $(0,0),(1,0),(0,1)$ to recover the affine coefficients. This gave (25) and $H_j(r_j)$ every time. In 648 blocks this uncorrected point lay strictly outside the ball of radius $1+\delta_*$. This check explains the explicit repair in (26).
* For (29) we checked the four corners $0\le x_1,x_2\le r_j$ at each of the same twelve indices for $a_j/(2\gamma)=0,1/4,1/2,3/4,1$ and $b_j=0$. All 240 choices with $h=H_j(x_1)$ satisfied (28) and the product constraints.

The finite arithmetic checks concern scalar identities and inequalities. The approximation, limit, extension and topological assertions rely on the written arguments. No computational decision procedure for arbitrary continuous data is asserted.

### 8.2. Scope of the results

The universal criterion of Theorem 2 concerns density across **all** choices of fixed geometry for the given allowance. Proposition 3 treats one fixed geometry with a constant original polyhedron and zero allowance. General instance-specific analytic closure with moving original right-hand sides is left open here. Requiring a prescribed original value function throughout an approximation is a stronger problem, as §7 shows.

The time-localized smooth example of [L, §5] already rules out upper semicontinuity at a zero cost by shrinking a bump. The sampling argument in [S, Corollary 5] concerns indistinguishable jets at a finite list of queries. Here the perturbation bounds and the entire sequence family use the same infinite set of switches. The costs constructed in §§5–6 preserve the original optimal value function and the cost jets at every marked time. We make no such claim for arbitrary perturbations. The exact radius, the full range of nearby widths, and (29) use the second-order cancellation at the joins. No optimality of this perturbation scale for arbitrary LP data is claimed.

### 8.3. Versions used

These references identify the companion notes used for comparison.

* [L] [*Sampling the global enlargement for compact families of moving balls*](03-sampling-the-global-enlargement-for-compact-ball-families.md). §§1–2, (1)–(6), Theorem 1 and Corollary 3 supply the setting and line criterion. §§4.2–4.3, (19), §5 and §6, (20)–(22) supply the distance estimate, the earlier lift, the sampling comparison and the unperturbed accumulation example. 49,929 bytes, 478 LF. SHA-256 `50fac0f1c6260a38350a449005315ba482e6478a67905ecdaf26b94cbb3d3107`.
* [C] [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md). §§2.2–2.3, (11)–(12) and the fixed-row recovery argument, and §5, Corollary 2, (19)–(20). 43,558 bytes, 391 LF. SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.
* [S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md). §7, Corollary 5, for comparison of the information being held fixed. 39,043 bytes, 337 LF. SHA-256 `2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84`.
