# Sampling the global enlargement for compact families of moving balls

**Research note (WIP).** The mathematical argument and the full English text have passed independent written checks. Section 8 records the written and arithmetic self-checks. This note has not been peer reviewed or verified in Lean. External original sources have not been checked. Priority is unassessed. Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

What is the smallest common increase of the radii that permits a continuous solution? A small set of labels at one time can certify the exact answer [C, §5]. Finding that time by sampling is a different problem. Even with the stabilized linear budget set supplied exactly at every query, arbitrarily fine time grids can return zero for a strictly positive answer.

We locate the possible positive values using only the cost curve and the fixed rows. At a time where each relevant projection of the cost has at most one limiting line, the first refinement satisfies an exact distance identity. Positive enlargement is supported on the closure of the exceptions. For a globally analytic cost the enlargement is zero under the standing hypotheses. For finitely many analytic pieces it suffices to test certain joins, even for continuous right-hand sides and a compact family of balls. A smooth example in kernel dimension three shows why the closure matters.

In kernel dimension two every nonempty closed nowhere dense set can occur as the set of exceptional times. On that set the problem can encode the maximum of an unknown function of both time and label. We compute the exact deterministic sampling error in this family, including samples taken outside the set, bounded observation errors and adaptive time and label choices.

## 1. Budget, enlargement and information

Let $T$ be a nondegenerate compact interval, $I$ a nonempty compact Hausdorff space, and $A,H$ fixed finite real matrices. There are no rank assumptions and $H$ may be empty. Use the Euclidean norm. With continuous $b,f,c,s$ and $s\ge0$, put
\[
\begin{aligned}
 P_t&=\{x\in\mathbb R^n:x\ge0,\ Ax=b(t)\},&
 Q_t&=P_t\cap\{Hx\le f(t)\},\\
 V(t)&=\min_{x\in P_t}c(t)^\top x,&
 \beta(t)&=V(t)+s(t),\\
 F_0(t)&=Q_t\cap\{x:c(t)^\top x\le\beta(t)\},&
 k&=\dim\ker A .
\end{aligned}                                                     \tag{1}
\]
Assume $P_t$ is feasible with finite objective infimum for every $t$. The centre $z(t,a)$ and radius $R(t,a)\ge0$ are jointly continuous. For $\varnothing\ne J\subseteq I$ and a common additive increase $\delta\ge0$ set
\[
 g_J(t,x)=\sup_{a\in J}\big(\|x-z(t,a)\|-R(t,a)\big),\qquad
 K_J^\delta(t)=\{x:g_J(t,x)\le\delta\},\qquad K(t)=K_I^0(t).
\]
Two hypotheses apply throughout.

1. $F_0(t)\cap K(t)\ne\varnothing$ at **every** $t$, with all the labels imposed simultaneously.
2. There is a continuous selection $p$ of $F_0$ on $T$.

The first hypothesis tests individual times. The second concerns the linear problem on the entire interval. The minima on $Q_t$ and $Q_t\cap K(t)$ may exceed $V(t)$. We keep (1) unchanged when removing balls or increasing their radii. If the second hypothesis fails, no enlargement can give a continuous selection.

Define
\[
 F_{i+1}(t)=\{x\in F_i(t):\operatorname{dist}(x,F_i(v))\longrightarrow0
                    \text{ as }v\to t\text{ in }T\},\qquad S(t)=F_k(t).
                                                                    \tag{2}
\]
All neighbourhoods are relative to $T$. Limits of sets along sequences below allow constant sequences. The sets $F_i(t)$ are closed and convex and contain $p(t)$. We use [C, Corollary 2 and its proof] in the following form. The field $S$ is stable under (2). For each nonempty $J$ the least $\delta\ge0$ admitting a continuous selection of $F_0\cap K_J^\delta$ is
\[
 \Delta_J=\max_{t\in T}w_J(t),\qquad
 w_J(t)=\left[\min_{x\in S(t)} g_J(t,x)\right]_+,\qquad
 \Delta=\Delta_I,\quad w=w_I .                                    \tag{3}
\]
Here $[u]_+=\max(0,u)$. The minimum exists by coercivity using one ball. The function $w_J$ is upper semicontinuous, which gives the maximum in (3). When $\Delta>0$, [C] gives a time and at most $k-1$ labels preserving $\Delta$ on the whole interval, with the bound $k-2$ if $s>0$ everywhere.

We separate three information models.

* A **sampled maximum** uses a finite nonempty set $Y$ of times and a finite nonempty set $J$ of labels. It returns $\max_{t\in Y}w_J(t)$. This grants access to the actual $S(t)$ computed with all approaches in the original interval. Refining on the finite time set itself would keep $F_0$ unchanged and always give zero under the pointwise hypothesis.
* In §5 the locations of the exceptions may be unknown. A time query can reveal even the local data and the true stabilized set there.
* In §7 the exceptional set and the linear problem are known. Each query observes data for one time and one label. The task is to estimate the real number $\Delta$. No oracle supplies the maximum over labels.

## 2. Locating the times that can contribute

For arbitrary subsets of the rows of $H$ and of the coordinates form the finite list of subspaces
\[
 \mathcal L=\left\{\ker A\cap\bigcap_{i\in B}\ker H_i
                 \cap\bigcap_{j\in N}\{v:v_j=0\}\right\}_{B,N}.
\]
For $L\in\mathcal L$ let $\pi_L$ be orthogonal projection. At $t$ consider all limits of lines
\[
 \mathbb R\,\pi_L c(v_j),\qquad v_j\to t,\qquad \pi_L c(v_j)\ne0.
                                                                    \tag{4}
\]
Equivalently, take cluster points of the unit projections and identify opposite vectors. The set of limiting lines for $L$ can be empty. Call $t$ exceptional if some $L$ gives at least two different lines. Write $\mathcal B$ for the exceptional set, $\mathcal B'$ for its set of accumulation points and $E=\overline{\mathcal B}$. A line in (4) ignores sign.

**Theorem 1 (location and distance).** Under (1)–(3),
\[
 \overline{\{t:w(t)>0\}}\ \subseteq\ E
 \subseteq\bigcup_{\substack{L\in\mathcal L\\ \dim L\ge2}}
          \partial_T\{t:\pi_Lc(t)=0\}.                              \tag{5}
\]
In particular $E$ is closed and nowhere dense. For every $t\notin\mathcal B$ and $y\in\mathbb R^n$,
\[
 \operatorname{dist}(y,F_1(t))
       =\lim_{h\downarrow0}\ \sup_{v\in T,\ |v-t|<h}
                             \operatorname{dist}(y,F_0(v)),
 \qquad F_1(t)\cap K(t)\ne\varnothing .                              \tag{6}
\]
For $t\notin\mathcal B'$ one has $S(t)=F_1(t)$, including isolated exceptional times. Consequently a finite $\mathcal B$ requires only its own times and only the first linear refinement there.

The construction of (4) can use redundant subspaces. It does not claim that a given exceptional time contributes. We prove the result using a statement about limiting cuts of a single polytope.

### 2.1. A fact about linear cuts

**Lemma 2.** Let $P$ be a nonempty compact polytope. Consider a nonempty collection of Hausdorff limits of nonempty cuts
\[
                P\cap\{x:a_j^\top x\le h_j\}.                      \tag{7}
\]
The sequence may depend on the limit. For each nonempty face $G$ of $P$, including $P$ itself, suppose that the union, over the defining sequences, of the sets of cluster lines of the nonzero projections of $a_j$ on $\operatorname{span}(G-G)$ has at most one element. Suppose the limits share a point. If a compact convex set $K_*$ meets each limit, it meets their intersection.

*Proof.* Induct on $\dim P$. There is nothing to prove for a point or if every limit is $P$. Work in $\operatorname{aff}P$ with an origin there. Along a sequence for a proper limit, pass to a subsequence with nonzero projection on $\operatorname{span}(P-P)$. Zero projections would give the entire polytope.

Normalize the projected covectors to length one, translating and rescaling the thresholds accordingly. Along a further subsequence the covectors converge to $a$ or $-a$ for a single unit vector $a$. The thresholds can be taken to converge to a number between the minimum and maximum of the limiting linear form. Terms above the maximum of the current form would give the full cut.

Write $d$ for the signed limit $a$ or $-a$. If the limiting threshold is above the minimum of $d^\top x$, the limit is exactly the closed cut for that threshold. Inclusion in the closed cut follows by passage to the limit. For the reverse inclusion, mix each boundary point slightly towards a strict point before passing to the limit. If the limiting threshold equals the minimum, the limit lies in the proper minimizing face $G$ of $d$.

In the latter case the same limit is obtained by cutting $G$ with the original inequalities. Indeed, choose one vertex in $G$. All vertices outside $G$ eventually cost strictly more than this vertex in the normalized form. Move their convex weights to this vertex. The new point belongs to the cut on $G$. The total weight moved tends to zero uniformly on the cuts, by the fixed positive gap of $d$ on the finitely many outside vertices and uniform convergence of the normalized forms. This proves the assertion even if the limit lies in a smaller face.

If one limit is of this latter type, fix its face $G$. A limit in the opposite extreme face is impossible because the limits share a point. Every other limit either comes from cuts on $G$ as just proved or contains all of $G$. Indeed a closed halfspace in the scalar $a^\top x$ meeting $G$ contains $G$. Keep the limits of the first kind and apply induction on $G$. All its faces are faces of $P$, and the restricted sequences use the same projected covectors there.

In the remaining case all proper limits are closed scalar cuts in $a^\top x$. Their scalar intervals on $P$ have a common point. The compact interval $a^\top(K_*\cap P)$ meets each of them. In a pairwise intersecting family of compact intervals the supremum of the left endpoints is at most every right endpoint. Choose a point of $K_*\cap P$ with scalar in the common intersection. $\square$

### 2.2. Fixing the right-hand side

Fix $t\in T$. For a covector $d$ with finite minimum write $U_v(d)=\min_{x\in Q_v}d^\top x$. In particular $U_v(c(v))\le\beta(v)$. With $d=c(v)$ this minimum is finite also on $Q_t$. The recession cone is fixed, and a negative-cost direction would contradict the finite original LP value at $v$.

We use fixed-matrix transfer [S, (8)] on the nonnegative lift $(x,f(v)-Hx)$ with right-hand side $g(v)=(b(v),f(v))$. At the **same** objective $d$, in either direction between $v$ and $t$, it moves a point by at most $C\|g(v)-g(t)\|$ and does not increase its excess over the minimum on the corresponding $Q$. The constant depends only on the fixed matrix.

For clarity, consider nonnegative lifts $y$ at the source and $y'$ optimal at the target, with lifted matrix $M$. Write $y'-y=Dv_0$ with diagonal signs $D$ and $v_0\ge0$. Minimize $\|u\|_1$ over $0\le u\le v_0$ with $MDu=M(y'-y)$. The positive support of a minimizer carries no nonzero nonnegative kernel vector of $MD$, by subtraction. On every nonempty such support the norm of $MD$ applied to the nonnegative unit simplex has positive minimum. There are finitely many signs and supports. This gives the uniform bound, including the case $u=0$.

The lifts $y+Du,y'-Du$ exchange right-hand sides and remain nonnegative. Comparing the latter with the source minimum gives the excess inequality for the former. Attainment on nonempty lower-bounded fibres follows by the independent-support reduction of [C, §2.3].

Choose a large cube and define
\[
\begin{aligned}
 P&=Q_t\cap[0,M_0]^n,\\
 B_v&=P\cap\{x:c(v)^\top x\le U_t(c(v))+\beta(v)-U_v(c(v))\}.
\end{aligned}                                                       \tag{8}
\]
For $v$ near $t$, transfer from $F_0(v)$ into $Q_t$ lands in the inequality in (8). Choose $M_0$ large enough to include all such transfers of $p(v)$, of points in $F_0(v)\cap K(v)$ and, for (6), of nearest points to the given $y$ in $F_0(v)$. These inputs are uniformly bounded by continuity of $p$, one bounded ball and the comparison with $p(v)$ for nearest points. Only one $y$ at a time is needed. In particular $B_v$ is nonempty near $t$. In reverse, every point of $B_v$ transfers to $F_0(v)$ with the same displacement bound.

Let $\mathcal H$ consist of the Hausdorff limits of $B_{v_j}$ as $v_j\to t$. Every sequence admits a convergent subsequence of sets by compactness in the cube, as in [C, (14)]. The following assertions are useful.

* All limits contain $p(t)$. Each meets $K(t)$, by taking a convergent subsequence of the transferred simultaneous witnesses and using joint continuity.
* With $r_y$ the right side of the distance formula in (6), each limit meets the closed ball $\overline B(y,r_y)$. Use the transferred nearest points. The number $r_y$ is finite.
* The intersection of all the limits lies in $F_1(t)$. The constant sequence imposes membership in $F_0(t)$. Any failure of approximation at nearby times would persist on a subsequence with a Hausdorff limit, contrary to reverse transfer.

### 2.3. Proof of Theorem 1

The direction space of every nonempty face of $P$ belongs to $\mathcal L$. Indeed the universally tight inequalities on that face together with $Ax=b(t)$ describe its affine hull, as seen by moving a small distance in both directions at a relative interior point. The cube adds only coordinate normals. At $t\notin\mathcal B$, Lemma 2 applies to (8), first with $K(t)$ and then with $\overline B(y,r_y)$. Hence $F_1(t)$ meets both sets individually. Every $x\in F_1(t)$ satisfies $r_y\le\|y-x\|$ by (2). This proves (6).

If $t\notin\mathcal B'$, take a relative neighbourhood on which every point except possibly $t$ is nonexceptional. For $x\in F_1(t)$ and $\epsilon>0$, all $F_0(v)$ sufficiently near $t$ have distance less than $\epsilon$ from $x$. For each sufficiently close $u\ne t$, (6) gives $\operatorname{dist}(x,F_1(u))\le\epsilon$ by taking $v$ near $u$. Thus $F_2(t)=F_1(t)$. The same argument works throughout the open set $T\setminus\mathcal B'$. Locality of (2) now gives equality in all later rounds there. For $k=0$ the continuous selection already fills the singleton linear fibres.

In particular $w=0$ outside $E$. A projection with two cluster lines vanishes at the time, is nonzero somewhere in every neighbourhood and has target dimension at least two. The boundaries in (5) are closed nowhere dense sets, and there are finitely many. This proves the theorem. $\square$

**Corollary 3 (analytic costs).** Suppose each piece of the cost in a finite partition extends real analytically to a neighbourhood of its closed interval, with the cost values matching at the joins. In the interior of a piece, each projection is identically zero near a zero or has a first nonzero Taylor coefficient. Its two possible unit limits in the second case give the same line. At an outer endpoint there is only one side. Hence the only times to test are interior joins where, for some $L$, the two nonzero projected germs give different leading lines.

The test is (3) with $S=F_1$ at these times, with value zero for an empty list. In particular a single analytic cost on a neighbourhood of $T$ gives $\Delta=0$. This permits arbitrary continuous $b,f,s$ and the compact ball family of §1. The linear selection assumption cannot be dropped. On $[-1,1]$ take $x_1+x_2=1$, $x\ge0$, cost $t x_1$, $s=0$ and a ball containing the full segment. The two one-sided limits at zero force different vertices. So no enlargement helps.

For a polynomial supplied on each closed piece, the test for different lines uses only finitely many coefficients. This locates the times. Evaluating $F_1$ there can still require limits of the other data. A zero of a projected cost inside one analytic piece cannot by itself contribute a positive value, even when the sign changes.

## 3. What a finite net measures

### 3.1. Label error and the direction of time transfer

For labels use the continuous pseudometric
\[
 d_I(a,a')=\max_{t\in T}
     \big(\|z(t,a)-z(t,a')\|+|R(t,a)-R(t,a')|\big).
\]
Finite nets of any positive radius exist by compactness of the image in the uniform norm. Let $\rho=\sup_{a\in I}\min_{a'\in J}d_I(a,a')$ for finite nonempty $J$. Then
\[
        0\le w(t)-w_J(t)\le\rho,\qquad 0\le\Delta-\Delta_J\le\rho.
                                                                    \tag{9}
\]
Indeed $g_J\le g_I\le g_J+\rho$ at every point, with no perturbation of $S(t)$. This is a uniform version of the fixed-time label replacement in [C, §4.2].

Write $\omega(h)$ for the supremum of $\|z(t,a)-z(u,a)\|+|R(t,a)-R(u,a)|$ over $a\in I$ and $|t-u|\le h$. It tends to zero. For $t$ with $w(t)>0$ choose $u\notin E$ near $t$ and $x_u\in S(u)\cap K(u)$, possible by (3) and (5). Then
\[
 \operatorname{dist}(x_u,S(t))\ \ge\ w(t)-\omega(|u-t|).             \tag{10}
\]
In fact $g_I(t,x_u)\le\omega(|u-t|)$ and every point of $S(t)$ has excess at least $w(t)$. The witnesses $x_u$ are uniformly bounded. The direction from nearby sets back to the fibre at $t$ can therefore fail by at least $w(t)$, even on a bounded part of the field. Stability gives approximation in the other direction.

For comparison let $L_0$ be a known nonempty compact subset of $T$ containing all $t$ with $w(t)>0$. Suppose that for $t,u\in L_0$,
\[
 \sup_{\substack{x\in S(u)\\\|x\|\le M_1}}\operatorname{dist}(x,S(t))
               \le \xi(|t-u|)                                     \tag{11}
\]
with a nondecreasing modulus $\xi$ tending to zero. It suffices that $M_1$ bound minimizers in (3) uniformly over times and nonempty label subsets. For example $M_1=\|p\|_\infty+2\|z\|_\infty+\|R\|_\infty$ works by comparison with $p(u)$ and any one of the selected labels. The uniform norms here use Euclidean lengths for vectors. If $Y\cap L_0$ has fill distance at most $h$ in $L_0$, then
\[
 0\le\Delta-\max_{u\in Y}w_J(u)\le\rho+\omega(h)+\xi(h).           \tag{12}
\]
Transfer a minimizer at a sample $u$ to a nearest point in $S(t)$ at a maximizing time $t$, then use (9). If $\Delta=0$ the bound is immediate. Condition (11) is needed only on the chosen set for this argument. Requiring it on all of $T$ would already exclude positive enlargement by (10).

### 3.2. An exact criterion without a modulus

For any $h>0$ call a finite nonempty $Y\subseteq L_0$ a strict $h$-net if every point is at distance strictly less than $h$ from $Y$. For any bounded nonnegative function $v$ on $L_0$, define
\[
 H_h(v)=\sup_{t\in L_0}\ \inf_{\substack{u\in L_0\\ |u-t|<h}}v(u).
\]
Then
\[
       \inf_{Y\ {\rm strict}\ h{\rm -net}}\max_{u\in Y}v(u)
                 =H_h(v).                                         \tag{13}
\]
One inequality follows from coverage. For the other, at each $t$ choose a point in the indicated open neighbourhood with value at most $H_h(v)+\epsilon$. The open $h$-balls about these points cover $L_0$. Take a finite subcover and let $\epsilon$ decrease to zero.

It follows that **every** sequence of vanishing-mesh time nets in $L_0$ and vanishing-error label nets recovers $\Delta$ by sampled maxima if and only if, for each $0\le\lambda<\Delta$, the set $\{t\in L_0:w(t)>\lambda\}$ has nonempty relative interior. Indeed an open patch forces a hit for every sufficiently fine net. If there is no patch the complementary sublevel set is dense, so even nested finite nets can stay in it. Formula (9) transfers the positive assertion to sampled labels.

For a fixed $J$ the exact worst error is $\Delta-H_h(w_J)$, between $\Delta-H_h(w)$ and $\Delta-H_h(w)+\rho$.

On $L_0=T$ universal convergence is therefore equivalent to $\Delta=0$ by (5). Even arbitrarily fine nets can be taken in $T\setminus E$. Prescribed outer endpoints can force extra observations, an issue avoided by the interior constructions below or by including the compulsory values separately.

## 4. Exact realization on a prescribed closed set

**Theorem 4.** Let $Z$ be any nonempty closed nowhere dense subset of $[0,1]$, possibly containing endpoints. Set
\[
 T=[0,1],\qquad I=[-1/8,1/8],\qquad \Gamma=1/16 .
\]
There is one linear problem with $k=2$, no extra rows, constant right-hand side, smooth cost and smooth allowance, independent of the continuous function $u:T\times I\to[0,\Gamma]$ below. It has $\mathcal B=E=Z$. With a connected compact family of unit balls, having distinct centres at each time, it satisfies both hypotheses of §1 and realizes
\[
 w_J(t)=\mathbf 1_{Z}(t)\sup_{a\in J}u(t,a),\qquad
 \Delta=\max_{(t,a)\in Z\times I}u(t,a) .                         \tag{14}
\]
Every nonempty $J\subseteq I$ is allowed. The cost and allowance can have bounds on every fixed derivative order uniform in $Z$. For constant $u>0$ the balls are fixed in time.

### 4.1. The linear field

Use the probability simplex in three variables $x=(x_1,x_2,x_3)$, and let $e=(0,0,1)$. On each component $(l,r)$ of $(-1,2)\setminus Z$ put
\[
 d=\frac{(t-l)(r-t)}4,\quad
 \lambda=\exp(-1/d),\quad
 \alpha=\frac{1+(1-d)\sin(1/d)}2,\quad \gamma=1-\alpha,
 \qquad c=\lambda(\alpha,\gamma,0),\quad s=\lambda\alpha\gamma .
                                                                    \tag{15}
\]
On $Z$ set $c=0,s=0$. On the gaps $0<d\le9/16$, so $0<\alpha,\gamma<1$. Every fixed derivative of $c$ or $s$ on the gaps is bounded by a constant times $\exp(-1/d)(1+d^{-N})$ for some $N$ depending only on its order. Indeed the first two derivatives of $d$ are uniformly bounded and higher ones vanish. Also $d\le(3/4)\operatorname{dist}(t,Z)$ near $Z$, using the nearer endpoint belonging to $Z$. Extending successive derivatives by zero is valid by difference quotients, since the bounds decay faster than every power of distance to $Z$. This proves the stated uniform smoothness of the linear data.

We have $V=0$, and $e$ is a constant linear selection. At times in $Z$ the initial linear set is the simplex. On a gap it is the triangle
\[
 \alpha x_1+\gamma x_2\le\alpha\gamma,\qquad
 F_0(t)=\operatorname{conv}\{e,(\gamma,0,\alpha),(0,\alpha,\gamma)\}.
                                                                    \tag{16}
\]
This triangle varies continuously inside the gap. At every point of $Z$ there are approaches with $\alpha\to0$ and with $\alpha\to1$. Indeed, take gap points in $T$ tending to the given point, possible by empty interior. On the segment from each gap point back to the given point, take the first endpoint of that gap. These endpoints tend to the given point. Arbitrarily close to each such endpoint within the gap and within $T$, the sine in (15) takes both values $1$ and $-1$ with $d$ arbitrarily small. A diagonal choice gives both approaches, including at endpoints of $T$.

The projected coordinate costs along these two approaches give different lines on $\mathbf1^\perp$. Away from $Z$ the projection there never vanishes, and no smaller subspace has dimension two. Thus $\mathcal B=Z$. The two limiting triangles in (16) force $x_1=x_2=0$ at the first refinement. The point $e$ survives everywhere. It follows that
\[
 S(t)=F_1(t)=
 \begin{cases}
 \{e\},&t\in Z,\\
 F_0(t),&t\notin Z .
 \end{cases}                                                       \tag{17}
\]
For $t\in Z$ and $v\notin Z$ the Hausdorff distance between the stable fibres is exactly $\sqrt2\max(\alpha(v),\gamma(v))\ge1/\sqrt2$. This holds independently of the size of the smooth coefficients in (15).

### 4.2. Simultaneous pointwise feasibility and the exact width

Choose unit radii and centres
\[
 z(t,a)=e+(1+u(t,a))\nu(a),\qquad
           \nu(a)=\frac{(1+a,1-a,-2)}{\sqrt{6+2a^2}}.               \tag{18}
\]
These centres are in the relative interior of the simplex since $2(17/16)<\sqrt6$. The unit directions are distinct, so at a fixed time the balls are distinct and no one contains another. For
\[
           p_1=(0,1/2,1/2),\qquad p_2=(1/2,0,1/2)
\]
both squared distances to any centre in (18) are at most
\[
 \frac12+\left(\frac{17}{16}\right)^2
              -\frac{3-1/8}{5/2}=\frac{613}{1280}<\frac12 .        \tag{19}
\]
Indeed the cross term subtracted is $(1+u)(3\pm a)/\sqrt{6+2a^2}$. Thus either $p_i$ works on $Z$ for initial feasibility. Off $Z$ use
\[
 p_*(t)=\alpha p_1+\gamma p_2=(\gamma/2,\alpha/2,1/2).
\]
It satisfies (16) at equality and has the same strict distance bound by convexity. Equations (17)–(19) give (14), including zeros of $u$.

Here is a direct path check independent of (3). A continuous linear selection must equal $e$ on $Z$ by the two approaches in (16). This gives the necessary bound in (14). For $\delta\ge\max_{Z\times I}u$, put
\[
 h(t)=[\max_{a\in I}u(t,a)-\delta]_+,\qquad
 \theta(t)=\frac{h(t)}{h(t)+1/4}.
\]
Use $e$ on $Z$ and $(1-\theta)e+\theta p_*$ elsewhere. At $e$ the excess over the enlarged radii is at most $h$ and at $p_*$ it is at most $-1/4$ by (19). Convexity gives feasibility. Since $\theta$ tends to zero at $Z$, the path is continuous, also at the critical enlargement. For a nonclosed $J$ the same proof uses $\sup_{a\in J}u$, continuous by uniformity. This proves Theorem 4. $\square$

### 4.3. Constant positive allowance and the role of an extra row

The dimension $k=2$ is the least possible for a positive width by [C, (20)]. To realize (14) with constant allowance one, add a nonnegative pair $y,y'$ with $y+y'=2$. Use the objective $c(t)^\top x+(1-s(t))y$, where $s$ is from (15), and the extra inequality $y\ge1$ only in $Q_t$. The original minimum is zero at $(e,0,2)$, since $1-s>0$. On $Q_t$ the minimum is $1-s(t)$. Under the new ceiling one, projection to $x$ implies the old budget, and the section $(x,1,1)$ preserves it.

Append $(1,1)$ to each centre and keep the radii. Projection cannot increase distances and the section preserves them. The same maps transport continuous paths in both directions at every enlargement. Inductively in (2), projection sends each new refined fibre into the old one, and the section sends the old one into the new one. Indeed the same maps take approximating points to approximating points. This gives equality of the two minima of the distance excess at any common round. Take round three, using (17) for stability of the original fibres. Thus (14) persists with $k=3$, minimal for positive allowance by [C]. Replacing the reference minimum by the minimum after $y\ge1$ would change this calculation.

## 5. Two distinctions about the time information

**Known joins.** Choose any nonempty finite set of interior times in $[0,1]$. On the consecutive complementary intervals $(l,r)$, alternate the objectives $(t-l)(r-t)x_1$ and $(t-l)(r-t)x_2$. Take $s=0$ and put $c=0$ at the partition points. Keep the simplex and (18). On each open interval one face $x_i=0$ is required, and $p_i$ meets all balls. At an interior join the stable linear set is $\{e\}$. At the two outer endpoints it is the adjacent face.

Each interior join has two different projected lines. Hence (14) holds with precisely those joins, using only continuous piecewise quadratic costs. If $\max_{a\in I}u(t,a)$ has a positive unique maximum among the joins, that time cannot be dropped from a time test using all labels. The finite list of Corollary 3 can therefore be needed in full when the unknown profile varies.

**Unknown locations, even with local access.** The following comparison uses a stronger time query than a value or a finite jet. Fix $u=\Gamma$, the balls (18), the simplex and $s=0$. An oracle at a chosen time may return the germs of all the data, of $S$ and of $w$ there. A germ means equality on some relative neighbourhood, with no promised size. Even $V$, the minimum on $Q_t$ and the minimum on $Q_t\cap K(t)$ as functions on all of $T$ can be supplied in this comparison.

Run a deterministic procedure terminating on $c=0$, for which $\Delta=0$. In an interior open gap avoiding all its queried times choose $l<\tau<r$ with $[l,r]$ in the gap. Use the objective $x_1$ multiplied by a positive smooth bump on $(l,\tau)$, and $x_2$ multiplied by such a bump on $(\tau,r)$. Set the cost to zero elsewhere. A bump on $(a,b)$ can be $\exp[-4/((t-a)(b-t))]$ there and zero outside.

At all queried times the germs agree. The three scalar minima are identically zero in both problems by (19) and feasibility on the appropriate face. At $\tau$ the two faces force $e$, and everywhere else the stable set contains a $p_i$. Thus the new $\Delta$ equals $\Gamma$, attained by the constant path $e$ at that enlargement.

Every such procedure has worst absolute error at least $\Gamma/2$ on this class. The bump amplitude can even be decreased by an arbitrary positive factor, making the two costs arbitrarily close in any prescribed finite list of smooth norms without changing the width.

The argument concerns local information. It places no restriction on an algorithm supplied with symbolic descriptions or with the set of exceptional times. The earlier indistinguishability argument [S, Corollary 5] concerned derivatives of LP data and continuous solvability. Here the stabilized linear germs are also available, and both inputs admit a constant linear selection.

## 6. An accumulation point that cannot be omitted

We now give smooth data with $\mathcal B=\{2^{-j}:j\ge1\}$ and
\[
                   w(0)=\Gamma,\qquad w(t)=0\quad(t>0).            \tag{20}
\]
In particular even testing every exceptional time misses the entire positive width. The relative-interior condition following (13) fails on $L_0=E$ itself. The result concerns the projected directions of the **initial cost**, including all the lower-dimensional directions in (4).

Use the simplex of §4 and a nonnegative pair $y_+,y_-$ with sum two. Write $h=(y_+-y_-)/2$, so $(y_+,y_-)=(1+h,1-h)$ and $|h|\le1$. This gives $k=3$. There are no extra rows. Use a single fixed ball of radius one at
\[
                  (e+(1+\Gamma)\nu(0),1,1).
\]
Write $t_j=2^{-j}$, $d_j=t_j/4$, $\epsilon_j=2^{-j}$, and $i_j=1$ for odd $j$, $i_j=2$ for even $j$. On $(t_j-d_j,t_j)$ and $(t_j,t_j+d_j)$ use the bump from §5 times the respective linear form
\[
 L_j^+=h+\epsilon_j x_1,\qquad
 L_j^-=-h-\epsilon_j x_1+\epsilon_j^2 x_{i_j}.                     \tag{21}
\]
The closures of the paired intervals for distinct $j$ are disjoint. Use zero cost elsewhere. The unscaled minima are $-1$ and $-1-\epsilon_j+\mathbf1_{\{i_j=1\}}\epsilon_j^2$, respectively. Set $s=-V$ so that the actual ceiling is zero. Both $c$ and $s$ are smooth, including at zero by the uniform flatness estimate used for (15). The point $(e,1,1)$ is a constant linear selection.

At $t_j$ the first linear refinement requires both inequalities in (21) in the form $L_j^+\le0$, $L_j^-\le0$. Adding them and using nonnegativity gives exactly
\[
                  x_{i_j}=0,\qquad h=-\epsilon_jx_1.               \tag{22}
\]
Each such point persists on both neighbouring half-intervals. Use $x=p_{i_j}$ and $h=-\epsilon_j x_1$ for a simultaneous witness there and at the join. The squared distance is less than $1/2+2(\epsilon_j/2)^2\le5/8$ by (19). At an exterior edge of a bump only the adjacent inequality persists, and in the open gaps the full linear set persists. These descriptions are stable locally at every positive time. Thus both initial and stabilized linear fibres meet the ball at every positive time.

At zero the first linear refinement is exactly the full simplex with $h=0$. Necessity follows from the two signs in (21) as $j\to\infty$. For any fixed simplex point keep $x$ unchanged, taking $h=-\epsilon_j x_1$ on the left and $h=-\epsilon_j x_1+\epsilon_j^2 x_{i_j}$ on the right. These choices are in $[-1,1]$ and tend to zero. Use $h=0$ at the joins and elsewhere for this first approximation. Thus the first linear refinement at zero still meets the ball, for instance at $(p_1,1,1)$.

At the second refinement (22) along the two parities forces $x_1=x_2=0$. The constant linear selection remains, giving precisely the singleton $(e,1,1)$, at distance $1+\Gamma$ from the centre. This proves (20).

For the cut field $D_0=F_0\cap K$, [C, (12)] gives $D_1=F_1\cap K$ everywhere. This is nonempty at every time, so $D_2=F_2\cap K$ and the only empty fibre in that round occurs at time zero. The width is exactly $\Gamma$ also by the constant enlarged path. This is the least possible kernel dimension for a second-round failure with a linear selection, by the nonempty label witness and $|J|+2\le r\le k$ in [C, Theorem 1]. Here $r$ is the maximum initial affine dimension at a first loss, and an empty label list cannot witness failure because of the linear selection.

To check (4), identify linear forms with their restrictions to the equality direction space. At $t_j$ the two nonproportional forms give two lines already on $\ker A$. Other positive times see at most one line on each subspace.

At zero a subspace on which $h$ does not vanish has limiting line given by $h$, since the two signs agree projectively. A subspace of dimension at least two on which $h$ vanishes must equal the two-dimensional simplex direction plane. There the unscaled forms, after division by $\epsilon_j$, are $x_1$ and $-x_1+\epsilon_j x_{i_j}$ on directions. Both tend projectively to the line of $x_1$. Smaller subspaces cannot have two lines. Thus $0\notin\mathcal B$, as asserted. It is the second-order term in (21) that survives cancellation at the joins, despite convergence of the first projected lines.

The construction in [G, §§5–6] and its use in [C, §6] already produce delayed failures. The additional feature here is that every projected line test passes at the unique time with $w>0$, whereas all the times failing a line test have zero enlargement. The endpoints of $T$ are inessential for this example. Translating and rescaling the whole pattern into a proper subinterval and setting the cost and allowance to zero on the adjoining unused intervals puts the accumulation at an interior time. The added zero side does not restrict either refinement.

## 7. The exact number of time and label observations

Return to (14). Now $Z$ is known, as are the entire linear problem, the directions (18) and the radii. Only $u$ is unknown. For fixed $0<\alpha_T,\alpha_I\le1$ put
\[
 \Omega=T\times I,\qquad X=Z\times I,\qquad
 d(x,y)=\max\{|t-v|^{\alpha_T},|a-b|^{\alpha_I}\},
 \quad x=(t,a),\quad y=(v,b).
\]
This is a metric by subadditivity of the two powers. Require $0\le u\le\Gamma$ and $|u(x)-u(y)|\le d(x,y)$. The target is $\Delta=\max_X u$. With both exponents one, the centres are jointly Lipschitz with a common bound since $\nu$ is smooth on $I$.

A query at any $y\in\Omega$ returns a scalar within $\eta\ge0$ of $u(y)$, the signed radial displacement from unit distance to $e$. At zero error one can read it directly from the centre. The same $u$ is fixed throughout. Errors are adversarial, may vary between queries and need not decrease under repetition. All times, labels and arithmetic are exact. No other information on $u$ is supplied.

The model also applies to a centre vector reported within Euclidean error $\eta$ with the direction known. Project the reported centre minus $e$ onto $\nu(a)$ and subtract one for the upper bound. Give purely radial errors for the lower bound.

### 7.1. Arbitrary samples and adaptive choice

For a nonempty finite list $Y$ of pairs in $\Omega$ define
\[
 D_X(Y)=\max_{x\in X}\min_{y\in Y}\big(d(x,y)+d(y,X)\big),\qquad
 r_n(X)=\min_{y_1,\ldots,y_n\in X}\max_{x\in X}\min_i d(x,y_i).    \tag{23}
\]
Repeated samples are allowed. Centres in the definition of $r_n$ must belong to the target. The minimum exists by compactness.

**Theorem 5 (sampling error).** For a prescribed nonempty list $Y$, the smallest worst absolute error of an estimate of $\Delta$ is exactly
\[
             \frac12\min\{\Gamma,\,2\eta+D_X(Y)\}.                  \tag{24}
\]
The infimum of the worst absolute error over deterministic adaptive strategies using at most $n\ge1$ queries is attained and equals
\[
             \frac12\min\{\Gamma,\,2\eta+r_n(X)\}.                  \tag{25}
\]
With no queries it is $\Gamma/2$. If the reported estimate is required always to be a lower bound on $\Delta$, the optimal worst error in all three formulas is doubled.

*Proof.* For any two functions $u_1,u_0$ consistent with a transcript and any $x\in X$, $y\in Y$,
\[
 u_1(x)\le u_1(y)+d(x,y)
       \le u_0(y)+2\eta+d(x,y)
       \le \max_X u_0+2\eta+d(y,X)+d(x,y).
\]
Thus the diameter of possible answers is at most the quantity inside the factor $1/2$ in (24). For readings $v_y$ the pointwise least and greatest consistent functions are
\[
 \max\{0,\max_{y\in Y}(v_y-\eta-d(\cdot,y))\},\qquad
 \min\{\Gamma,\min_{y\in Y}(v_y+\eta+d(\cdot,y))\}.
\]
Indeed each has the required Lipschitz bound, and existence of a consistent input ensures that both satisfy all observation intervals and the range restriction. Use every occurrence if a point is repeated. Take the midpoint of their maxima on $X$, or the smaller maximum for a guaranteed lower bound. This counts queries only. Optimization over the known compact set can require separate work.

For the lower bound answer every query using the fixed function
\[
 u_0(z)=\min(\Gamma,d(z,X)),\qquad v_y=u_0(y)+\eta .
\]
After the list has been produced, define a second function
\[
 u_1(z)=\min\{\Gamma,\min_{y\in Y}(d(y,X)+2\eta+d(z,y))\}.
\]
By the triangle inequality $u_1(y)=\min(\Gamma,d(y,X)+2\eta)$ for every sampled $y$. The same transcript is admissible for both inputs. Their maxima on $X$ are zero and $\min\{\Gamma,2\eta+D_X(Y)\}$. The second function, taken fixed from the outset with these answers, reproduces every step of the deterministic strategy. This proves (24) and gives the same lower bound on the realized list for an adaptive procedure.

Replacing a query $y$ by a nearest point $y'\in X$ gives $d(x,y')\le d(x,y)+d(y,X)$ simultaneously for every $x\in X$. Thus $D_X(Y)\ge r_n(X)$ for lists of length at most $n$, by padding if necessary. A minimizing list on $X$ gives equality. If a strategy stops without making a query, the two constant inputs zero and $\Gamma$ give the full diameter. This proves (25) and the one-sided assertion. $\square$

The term $d(y,X)$ accounts for the uncertainty in a value observed away from the target. For example take $\eta=0$, both exponents one, $Z=\{1/2-1/64,1/2+1/64\}$ and nine equally spaced label samples including the endpoints, all at time $1/2$. The ordinary covering radius of this list on $X$ is $1/64$, yet $D_X(Y)=1/32$. With all readings zero the range of possible maxima has length $1/64$, using the zero function and the capped distance to the list. Readings all equal to $1/64$ allow both zero and $1/32$ as target maxima, by the two functions in the proof. The all-zero observations alone would miss half the worst uncertainty.

### 7.2. The least number of pairs for a target accuracy

For a compact nonempty subset $D$ of the real line let $N_D(r)$ denote the smallest number of closed intervals of radius $r$ **centred in $D$** covering $D$. Let $\varepsilon$ be a required absolute error, with equality allowed. If $\varepsilon\ge\Gamma/2$, zero queries suffice. For $0\le\varepsilon<\Gamma/2$ and $\varepsilon\le\eta$, no finite number suffices, since $I$ has positive length and $r_n(X)>0$. In the remaining range put
\[
 r=2(\varepsilon-\eta)>0,\qquad
 r_T=r^{1/\alpha_T},\qquad r_I=r^{1/\alpha_I}.
\]
The minimum worst number of queries, including adaptive strategies, is exactly
\[
             N_{Z}(r_T)\left\lceil\frac{1}{8r_I}\right\rceil .   \tag{26}
\]
For a guaranteed lower estimate with tolerance $0\le\varepsilon<\Gamma$, use $r=\varepsilon-2\eta$ when positive. If $\varepsilon\le2\eta$ in this range, no finite number suffices. With tolerance at least $\Gamma$ the lower estimate zero needs no queries.

To prove (26), a product of internal covers gives the upper bound. The label interval has length $1/4$, hence its internal covering number is $m=\lceil1/(8r_I)\rceil$. It contains $m$ levels with pairwise separation strictly greater than $2r_I$. For $m>1$ take the endpoints and equally spaced intermediate levels, using $m-1<(1/4)/(2r_I)$. For $m=1$ take any level.

On each such horizontal slice of $X$, at least $N_{Z}(r_T)$ centres from an internal cover are required by projection onto time. No centre can serve two slices. Apply (25). In particular the product is a lower bound even for a list of pairs that need not be a Cartesian product.

For the middle-thirds Cantor set $Z$, $N_{Z}(r_T)=2^j$ where $j$ is the least nonnegative integer with $(2/3)3^{-j}\le r_T$. A point one third of the way along each level-$j$ interval covers its Cantor subset. For $j\ge1$, the level-$(j-1)$ intervals have length $l=3^{1-j}$ and gaps at least $l$ between distinct intervals. Since $r_T<2l/3$, no external centre in $Z$ can help inside one. No internal centre in that interval can cover both its endpoints, by the missing middle third. Thus two centres per parent are necessary. The cost in (26) has order
\[
           r^{-\log 2/(\alpha_T\log 3)-1/\alpha_I}
           \quad\text{as }r\downarrow0 .
\]
This occurs with a fixed smooth linear problem and a single label sufficient to certify the optimum once a maximizer is known. It also gives the exact behaviour at the transition radii because the covering balls are closed.

### 7.3. Sampling only the nonnegative profile

Equations (24)–(26) use observations of the ball data, so values away from $Z$ can be used for inference. Suppose instead that an exact observation is just $w_{\{a\}}(t)$. By (14) queries outside $X$ always give zero. For a fixed nonempty list $Y$ the worst shortfall of the largest observed value is exactly
\[
      \min\left(\Gamma,\sup_{x\in X}\operatorname{dist}_d(x,Y\cap X)\right)
                                                                    \tag{27}
\]
with distance to the empty set infinite. For a nonempty intersection use the Lipschitz bound for sufficiency and the function $\min(\Gamma,\operatorname{dist}_d(\cdot,Y\cap X))$ for equality. If the intersection is empty use $u=\Gamma$. For a product list the largest observed value is precisely the sampled maximum in §1 for the realization (14).

In particular the optimized noiseless absolute error of estimating $\Delta$ from these profiles is still $r_n(X)/2$ capped at $\Gamma/2$, since the more informative model already gives that lower bound and the internal samples realize it.

## 8. Checks and comparisons

**Checks of the geometry.** In addition to the direct path proof of (14), we used rational arithmetic with the cross term in (18) isolated before squaring. For $b_a=(1+a,1-a,-2)$, $D=x-e$ and desired distance bound $R_*$, compare
\[
  \big(\|D\|^2+(1+u)^2-R_*^2\big)\sqrt{b_a^\top b_a}
                     \quad\text{with}\quad 2(1+u)D^\top b_a .
\]
The right side was nonnegative in every test. A negative left factor passes directly. For a nonnegative factor the squared comparison is equivalent. For $\alpha=j/32$ ($0\le j\le32$), $a=i/64$ ($-8\le i\le8$), $u=l/128$ ($0\le l\le8$), the 5,049 combinations passed the squared distance test with bound $1/2$. The two limiting mixing coefficients are included here only as algebraic endpoint checks.

For each such case we used nine enlargements $\delta=m/128$, $0\le m\le8$, using the tested $u$ as the maximum in the mixture. This gave 20,196 strict interior mixture checks and 25,245 checks at $e$, including equality. The linear budget was tested separately.

For §4.3 we checked $\alpha=j/15$ ($1\le j\le14$), $\lambda=l/6$ ($1\le l\le6$), the 91 simplex grid points with a common denominator of 12 and $y=0,1,5/4,2$. The 30,576 combinations checked the projection implication when the extra row and the ceiling hold, and equivalence on the section.

For §6 we separately enumerated vertices by intersecting triples of independent boundary planes in coordinates $(x_1,x_2,h)$ and retaining feasible intersections. For $1\le j\le24$ the 48 side minima agreed with (21). The two vertices at each join were the origin and $(0,1,0)$ for odd $j$ or $(1,0,-\epsilon_j)$ for even $j$. The half-vertex witnesses passed the ball test. The two limiting segments intersect only at the origin in these coordinates.

**Checks of the information bounds.** In a finite analogue we used the max metric on $\{0,1,2,3\}\times\{0,1\}$, with target time coordinates $0,3$ and both label levels. In grid units the cap was 3. Of the $4^8$ integer arrays with entries from 0 to 3, exactly 1,108 satisfied all unit-neighbour inequalities. We also tested every pairwise Lipschitz inequality. For each of the 255 nonempty observation subsets we grouped arrays by identical exact data, giving 28,770 groups across these subsets. The largest diameter of target maxima for each subset agreed with twice (24).

A second calculation compared all 613,278 unordered pairs of distinct arrays. Two arrays can give the same reports on a subset precisely when their differences there are at most $2\eta$. We maximized the difference of target maxima over these pairs, allowing identical arrays for diameter zero. The counts of subsets, now including the empty subset, were

| $\eta$ in grid units | diameter 0 | diameter 1 | diameter 2 | diameter 3 |
|---|---:|---:|---:|---:|
| $0$ | 16 | 128 | 81 | 31 |
| $1/2$ | 0 | 16 | 128 | 112 |

For a direct adaptive check use the current set of possible arrays. At depth zero take the range of their maxima. At positive depth minimize over unused queries the largest successor range computed recursively over compatible replies. Repeated queries can always receive the previous reply. For integer entries and half-unit noise the reply intervals have endpoints on the half-unit grid. Any intermediate reply is compatible with a subset of the arrays compatible at an adjacent endpoint. Thus checking this grid suffices. With query budgets $0,1,2,3,4$ the optimized diameters were $(3,3,1,1,0)$ and $(3,3,2,2,1)$ respectively.

For a separate product-cover check we used every nonempty time subset of $\{0,\ldots,4\}$, consecutive label grids of lengths 1 through 7 and radii $0,1,2$ in the max metric. In each of the 651 cases, branching over all internal balls covering the first uncovered point gave the product of the two one-dimensional covering numbers. These small finite checks test the formulas and the error convention. The arguments in §§2–7 establish the continuum assertions.

**Scope relative to the earlier notes.** [C, §§4–6] gives exact finite witnesses and the formula (3), including sharp label counts. We keep the true stable field throughout. [G, §§5–6] supplies earlier delayed failures. Here the tests involve directions on every possible fixed-row face and distinguish their accumulation points.

[S, §§3–4 and §7] supplies the fixed-cost transfer, a test at binding times via persistent supports and normalized excess, and an earlier obstruction to finite observations of smooth input data. The location test (4) uses only the projected costs and applies even if the binding times fill the interval.

[H, §5, (14)] distinguishes one-sided approximation from Hausdorff continuity. The estimate (10) ties the reverse discrepancy to the actual enlargement. [M, Theorem 1 and §§3–4] uses finite marks and anchors for piecewise polynomial data with finitely many balls. Corollary 3 restricts only the objective in time, assumes a continuous linear selection and addresses the enlargement for a compact family. It gives no regularity bound for the resulting path.

The six-cell tests in [J, §1], [F, §1] and [A, §§1–2] concern detection or identification of a negative slack for an unknown interpolated path. Our unknown in §7 is a function in the ball data, and the output is an estimate of a global minimum enlargement for existence of a path. Equality is allowed in the accuracy requirement. We give no sampling rate for arbitrary compact parameter spaces without a stated metric bound, and no query count for discovering an unknown exceptional set from symbolic input.

## References and versions

The identifiers below record the versions used for comparison. The transfer from [S] and the stable-field and cut results of [C] are the mathematical inputs. The other entries identify prior scope.

[C] [*Finite witnesses for compact families of moving balls in continuous LP corrections*](03-finite-witnesses-for-compact-families-of-moving-balls.md). SHA-256 `c7f9af31ffa30fa4dd9ed93fedaa02e7c83f7a7232c28d54f734f4776053e94d`.

[S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md). SHA-256 `2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84`.

[G] [*Glaeser depth and the number of essential balls in continuous LP corrections*](03-glaeser-depth-and-ball-subfamilies-for-continuous-lp-corrections.md). SHA-256 `3f4e8630c7e4ce442be5def1bb304a3df1105b8e69b06dff760d7617255c98d4`.

[M] [*Lipschitz corrections in intersections of Euclidean balls*](03-lipschitz-corrections-in-intersections-of-euclidean-balls.md). SHA-256 `8394673e7bf3681f9e1802c758086f1d3e74abfc639886171a58d02839b44091`.

[H] [*Sharp Hölder exponents for continuous LP corrections*](03-sharp-holder-exponents-for-continuous-lp-corrections.md). SHA-256 `ffb27832badae566b0b8ab0a01758cef0fd9131c677a08889c294a8f7b53acf5`.

[J] [*Finite budget tests for moving knots with a minimum slope jump*](03-six-cell-slope-jump-bounds-and-finite-budget-tests.md). SHA-256 `db5b03ebd7c350b0a1ba155468f5e266a995750037138ea32cb57a192f93218e`.

[F] [*Finite precision in adaptive budget tests for a six-cell linear program*](03-six-cell-finite-precision-slack-feedback.md). SHA-256 `0f87623bf5cf9f0f01a0a1259626d556a304d161e0e059f16bffe528d1842e10`.

[A] [*Two or three adaptive queries to identify a negative sample over a wide knot range*](03-six-cell-wide-range-two-or-three-adaptive-queries.md). SHA-256 `53509a6eb8f373edb5e29f54771d006da299e0fb645734a5a7840cda05550cdd`.
