# When two budget tests suffice and when every finite test misses a lost knot

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The results have not been verified in Lean. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

## 1. What the test has to prove

Fix the data, including the locations of the two extra knots. A **candidate** satisfies the structural constraints everywhere, including the two required changes of slope. For a set of times $T$, the candidate passes if its budget slack is nonnegative at every time in $T$. A **finite certificate** is a finite $T$ for which no candidate passes. Its size counts times only. The same candidate must pass all the tests. The time set may depend on the data but must work against every candidate. We count only evaluations of the slack itself, excluding derivative tests or limits of rescaled inequalities.

There are three distinct questions. Are there any structural candidates? Can one candidate meet the budget throughout the interval? If none can, can finitely many budget tests prove this? A failure of the budget for one path says little about the last question.

In [V] §7 two times suffice and one does not for a sequence of rational perturbations, with the times depending on the perturbation. Here we give a classification for the second six-cell family with both knot locations fixed but arbitrary and all three masses prescribed. An obstruction that survives removal of the slope requirements always has a certificate of size at most two. When a required change of slope is the sole obstruction, two specific contacts can both be indispensable. If one of them collapses to an endpoint carrying no information about the shared value, **every finite test passes for some genuine candidate, even for one fixed instance**.

Sections 2–5 prove the classification and give examples. Sections 6–7 separate the standard convex arguments from the features of the six-cell model.

## 2. Data, candidates and the classification

Use the family of [A] §§1, 5 and [R] §2. Fix rational $\sqrt2<\theta\le2$, put $p=\theta-1$, $\rho=\sqrt2-1$, and allow real $0<a,b<1$. Put $r=1-b$. Interpolate the entire decision vector affinely on each closed piece of the grid
\[
0,\ a,\ 1,\ 1+b,\ 2,\ 3,\ 4,\ 5,\ 6.
\]
Adjacent pieces share all coordinates. Integer knot values are free subject to the constraints. Require a change of vector slope at each of $a,1+b$. Prescribe
\[
q_{12}(a)=X,\qquad q_{12}(1+b)=Z=rw,\qquad q_{22}(1+b)=Q .
\]
The prescribed $X,Z,Q$ are real masses. The parameter $w$ is the fraction of group 1 assigned to its second option at $1+b$.

For $j=0,\ldots,6$ the nonnegative masses $q_{jk}$ and nonnegative auxiliaries $d_j,h$ satisfy
\[
\sum_kq_{jk}+d_j=\lambda_j(t)=\max(0,1-|t-j|),\qquad
h-\sum_jd_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
These conditions force $h=1,d_j=0$. Conversely, any nonnegative allocation of each $\lambda_j$ works with these auxiliary values. The totals are affine on every piece, so knot allocations suffice. Unit costs are $4-g_{jk}$ on the masses and zero on the auxiliaries. Each triple below gives the values of $g_{jk}$ at $j-1,j,j+1$. Ignore entries outside the interval, set the other integer values to zero and interpolate affinely between integers.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-\theta,2,-1)$ | $(-\theta,3,-2)$ | $(-\theta-3,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

All unit costs are nonnegative. In the underlying pointwise LP, before imposing the ball constraint or the knot prescriptions, the minimum is zero, attained with $q=0,d=\lambda,h=2$. In the ball the total mass is 1. Thus the ceiling of 4 gives the single budget test $S(t)=g(t)\cdot q(t)\ge0$ at time $t$.

Assume
\[
0\le X\le a,\qquad 0\le w\le1,\qquad 0\le Q\le b. \tag{1}
\]
Outside (1) the structural constraints already fail, and no budget test is needed. At the two extra knots the possibly nonzero masses, in order of group and option, are $(1-a,a-X,X)$ and $(r-Z,Z,b-Q,Q)$. At times 1, 2 and 3 the active group has distribution $(1-\ell,\ell)$, $(1-u,u)$ and $(1-v-f,v,f)$, respectively. Write $\eta,\kappa$ for the second option masses at 4 and 5. Each endpoint has only one option. All shares lie in $[0,1]$ and $v+f\le1$. The jumps in the slope of $q_{12}$ at the two extra knots and that of $q_{22}$ at the second are
\[
\frac{\ell-X/a}{1-a},\qquad \frac{\ell-w}{b},\qquad \frac{bu-Q}{br}.
\]
The group totals determine the other slopes once these are known. The two forbidden conditions are exactly
\[
\ell=X/a\qquad\text{or}\qquad(\ell,u)=(w,Q/b). \tag{2}
\]
Under (1) structural candidates always exist, since we can choose $\ell$ different from both $X/a$ and $w$.

Define
\[
H=1-a,\quad D=2-6a+5a^2-2HX,\quad C=r^2+bZ-rQ .
\]
Here $D$ is the slack at $a$, as in [R]. The radius functional of [V] is not used. When $D,C\ge0$ set
\[
E=\frac{2a-1+\sqrt D}{H},\qquad
m=\max\left\{0,\frac{Q-2r-2\sqrt C}{b}\right\}.
\]
We leave $E$ uncapped. The bound $\ell\le1$ remains in force. Write $x_+=\max(x,0)$.

**Theorem 1.** Under (1), use the first applicable row. A row with square roots is used only after their radicands have been checked. Test times and knot values are real unless specified otherwise.

| Condition | Budget on the entire interval | Minimum certificate size |
|---|---|---|
| $2D<(3a+X-2)_+^2$ or $C<0$ | Impossible | 1 |
| $E<0$ | Impossible | 1 |
| $w<p$ or $m>E$ | Impossible even if slope changes are waived | 2 |
| $m=E=X/a$ and $DC>0$ | Impossible with genuine knots | 2, with both times forced |
| $m=E=X/a$ and $DC=0$ | Impossible with genuine knots | No finite certificate |
| All remaining cases | A single genuine candidate passes at every time | No certificate |

In either row with $m=E=X/a$ we necessarily have $X/a=\rho$. In the row with $DC>0$, every finite certificate contains both
\[
t_L=2-\sqrt2,\qquad t_R=1+\frac b{1+\sqrt C}. \tag{3}
\]
Those two times suffice with the structural constraints, including genuineness. Consequently no finite set of rational times certifies that row. In the first three rows rational test times suffice, even for real data. For rational $\theta,a,b,X,Z,Q$ neither exceptional row can occur, and the same classification and minimum sizes hold with both the knot values and the test times restricted to rationals.

## 3. The two scalar comparisons

The following computations combine the left side of [R] §3 with the right side of [T] §4 and [V] §2. In [R] the mass $Q$ is free. In [T] there is only one extra knot. We keep the prescribed $Q$ and allow the extra knot on the left.

**First and second pieces.** For $0\le t\le1$ write $x=q_{12}(t)$. Direct substitution gives
\[
S(t)=2-6t+5t^2-2(1-t)x.
\]
On the first piece $x=Xt/a$. For $0<t\le a$, put $z=a/t-1$. Then
\[
(1+z)^2 S(t)=D+2(2-3a-X)z+2z^2 .
\]
Its minimum as a polynomial in $z\ge0$ is $D-(3a+X-2)_+^2/2$, and $S(0)=2$. A negative minimum gives a time at which every candidate fails.

On the second piece interpolate $x$ from $X$ to $\ell$. For $a\le t<1$ put $z=H/(1-t)-1$. Now
\[
(1+z)^2 S(t)=D-2((2+\ell)H-1)z+z^2 .
\]
We have $S(1)=1$. For $z>0$ the test is
\[
\ell\le U(z)=\frac{2a-1+(z+D/z)/2}{H}. \tag{4}
\]
The infimum of $U$ is $E$. If $D>0$, the unique minimizing argument is $\sqrt D$. If $D=0$, the infimum is approached only as $z\downarrow0$, and the test at $t=a$ itself is independent of $\ell$. If $E<0$, some positive $z$ has $U(z)<0$, excluding every candidate at one time.

**Third piece.** Write $s=t-1$, $x=q_{12}(t)$ and $y=q_{22}(t)$. Throughout the second original cell,
\[
S(1+s)=(1-s)^2+sx-(1-s)y .
\]
On $0\le s\le b$ put $\xi=s/b$. Interpolating gives
\[
S=(1-\xi)^2+(2r+b\ell-Q)\xi(1-\xi)+C\xi^2 .
\]
If $C<0$, the prescribed right knot fails the budget by itself. Otherwise for $z=(1-\xi)/\xi>0$ the test becomes
\[
\ell\ge L(z)=\frac{Q-2r-z-C/z}{b}. \tag{5}
\]
The supremum of $L$, clipped below at zero, is $m$. For $C>0$ the unique maximizer is $\sqrt C$. For $C=0$ the supremum occurs only as a limit at the knot, where the actual test is independent of $\ell$. Whenever $w>0$ and $C\ge0$, we have $Q\le r+bw$ and hence $m<w$.

**The shared value at time 2.** On the fourth and fifth pieces the slacks are
\[
\begin{aligned}
S(2-y)&=y\left[(w-u)(1-y/r)+Cy/r^2\right] &&(0\le y\le r),\\
S(2+y)&=y\left[(u-p-3f)(1-y)+(2+v+f)y\right] &&(0\le y\le1).
\end{aligned} \tag{6}
\]
These formulas follow by taking the two endpoint dot products and the sum of the two mixed dot products on each piece. In the first formula the cross coefficient is $r(w-u)$ in normalized time. The limits of $S(2\pm y)/y$ as $y\downarrow0$ require $w\ge u\ge p+3f$. Conversely, when $C\ge0$ and $w\ge p$, take
\[
u=p,\qquad v=f=\eta=\kappa=0. \tag{7}
\]
Both pieces pass. On the remaining three cells, writing $s\in[0,1]$ for time from the left endpoint of each, the slacks are $2(1-s)^2$, $s^2$ and $(1-2s)^2+s^2$, respectively.

**Two strict conflicts.** Suppose first that $w<p$. Choose a rational $0<y<r$ so small that
\[
\frac{Cy}{r(r-y)}+\frac{3y}{1-y}<p-w .
\]
Passing both tests at $2-y,2+y$ would require
\[
p-\frac{3y}{1-y}\le u\le w+\frac{Cy}{r(r-y)}
\]
by (6), $v+f\le1$ and $f\ge0$. This proves impossibility without assuming the budget on the tail.

For $m>E\ge0$, take any $e$ strictly between $E$ and $m$. Since $m<1$ by $Q\le b$ and $r>0$, we have $0<e<1$. Some interior test on the second piece has $U<e$, and some interior test on the third has $L>e$. They exclude all $\ell$. By strictness and continuity both times can be rational. The same continuity argument gives rational times in the one-test cases. In particular a negative $C$ gives negative slack just inside the third piece even at $\ell=1$, the best value there.

**Why a single time cannot work in the remaining impossible cases.** Suppose neither of the first two rows applies. Each individual piece can then be covered by some structural candidate, which may depend on the piece.

- The first piece is automatic. On the second take $\ell=0$ if $X>0$. If $X=0$, then $D-(1-2a)^2=H^2>0$, so $E>0$ and a sufficiently small positive $\ell$ works. In either case $u$ can be chosen to avoid the second exclusion in (2).
- On the third choose $\ell$ sufficiently close to 1 to make $2r+b\ell-Q>0$, avoiding $X/a$ and $w$.
- On the fourth choose $u=w$. For the fifth and the tail use (7). In each construction choose $\ell$ outside $\{X/a,w\}$.

All unused allocations may be completed structurally. For rational data the choices can all be rational. Thus any single time, even a shared endpoint, can be passed by a genuine candidate.

**Combining the comparisons.** If none of the first three rows applies, the exact interval available to $\ell$ before testing the changes of slope is
\[
[m,\min(1,E)] . \tag{8}
\]
Indeed (4) and (5) are necessary, and (7) supplies the rest of the path for every value in (8). If (8) has positive length, avoid both $X/a$ and $w$. If it is a singleton, $m< w\le1$ gives $m=E$ and rules out the second exclusion in (2). The only possible loss is therefore $m=E=X/a$.

## 4. When a zero jump is the only obstruction

Suppose $m=E=X/a$ in (8). Taking $\ell=E$ makes $q_{12}(t)=\ell t$ throughout $[0,1]$. Its slack is
\[
2(1-t)^2-2(1+\ell)t(1-t)+t^2 .
\]
This slack is nonnegative everywhere on that cell and vanishes somewhere on $[a,1)$, since the scaled polynomial on the second piece is $(z-\sqrt D)^2$. Dividing by $(1-t)^2$ gives a quadratic in $t/(1-t)$ with an interior zero and no negative values on the positive half-line. Thus $(1+\ell)^2=2$ and
\[
\ell=\rho,\qquad t=t_L=2-\sqrt2\ge a.
\]
If $D>0$, this is the unique time on the second piece giving the bound $\ell\le\rho$ with equality. If $D=0$, the zero occurs at $a$ itself and gives no bound on $\ell$. Every interior upper bound is then strictly larger than $\rho$. On the third piece $m=\rho>0$, so the clipping at zero is inactive. By (5) a test giving $\ell\ge\rho$ with equality exists only if $C>0$, and is then uniquely at $t_R$ in (3).

Start with $\ell=\rho$ and (7). This path satisfies every budget test and loses only the left change of slope, since $\rho<w$. If a finite list contains no binding upper test from (4), increase $\ell$ slightly, keeping it below $w$. All the sampled interior upper bounds have positive room, and the third piece can only improve. The endpoints of the second piece give no restriction on this change. The other pieces are unaffected. This produces a genuine candidate passing the list. If there is no binding lower test from (5), a sufficiently small decrease of $\ell$ works by the same argument, keeping $\ell>0$. This proves the necessity of **both actual contacts** for any finite certificate. When both exist they force $\ell=\rho$, the first forbidden equality in (2). When a contact is missing, the one-sided limit of the divided inequalities is stronger than the test at the limiting time.

**Arithmetic.** For rational data $X/a$ is rational, so neither lost-knot case can occur. An interval (8) of positive length admits a rational choice avoiding both exclusions. For a singleton the value zero poses no problem. If $m=E>0$, then
\[
(b/H)\sqrt D+2\sqrt C=J,\qquad J=Q-2r-b(2a-1)/H\in\mathbb Q .
\]
If $J=0$ both roots vanish. Otherwise squaring $2\sqrt C=J-(b/H)\sqrt D$ determines $\sqrt D$ rationally, so $E$ is rational. Formula (7) now gives rational values at every knot. Together with the rational choices above this proves Theorem 1.

## 5. A transition inside the six-cell family

Fix $\theta=2$, $w=1$ and
\[
b=Q=b_0=\frac4{5-\rho},\qquad X=a\rho,\qquad 0<a<1 .
\]
Then $C=r^2>0$ and $m=(b_0-4r)/b_0=\rho$. The straight choice $\ell=\rho$ gives slack $(\sqrt2(1-t)-t)^2$ throughout $[0,1]$. In particular the first piece passes and
\[
D=((1+\sqrt2)(1-a)-1)^2 .
\]
Substitution into $E$ gives $E=\rho$ for $a\le t_L$ and $E>\rho$ for $a>t_L$.

| Left extra knot | Consequence |
|---|---|
| $0<a<t_L$ | Every finite certificate must include $t_L$ and $1+b_0/(1+r)=(11+\sqrt2)/7$. Those two tests suffice. |
| $a=t_L$ | No genuine candidate satisfies the budget everywhere. Every finite list of real tests admits a genuine candidate. |
| $t_L<a<1$ | A genuine candidate satisfies the budget everywhere. |

Thus loss of a finite certificate and restoration of feasibility occur at different stages of the same variation. At equality the grid is fixed for the whole assertion. There is no need to vary the instance after seeing the times.

The right contact can disappear on its own. Take $\theta=3/2$, $a=1/2$, $X=\rho/2$, $b=4/5$, $w=\rho+r/b$, $Z=rw$, $Q=r+bw$. Then $1/2<w<1$, $0<Q<b$, $D>0$, $E=\rho$, $C=0$ and $m=\rho$. Here the lower bound at the third piece is limiting only. Again there is no finite certificate.

## 6. Fixed grids beyond this example

**Compactness and the usual Helly bound.** Let $K_0$ be a nonempty convex set of real parameters of affine dimension $d$, encoding all structural requirements for a fixed refinement except genuineness. For example, the variables can be shared vectors at the grid points, with fixed knot prescriptions, a fixed matrix and interpolation linear in those vectors. Let $H_t$ be the budget set at time $t$. A cost vector depending on time but independent of the parameters gives a halfspace when evaluated on an affine parametrization, possibly an empty or vacuous constraint. More generally suppose $K_0\cap H_t$ is relatively closed in $K_0$ and convex for every $t$.

Write $F_T=K_0\cap\bigcap_{t\in T}H_t$ and let $F$ denote the intersection for all times. If $K_0$ is compact, or if some finite $F_{T_0}$ is compact, then $F=\varnothing$ implies $F_T=\varnothing$ for some $|T|\le d+1$. Compactness gives a finite obstruction by the finite intersection property inside the compact set. For the size bound, take a minimal finite obstruction. For each of its times choose a point passing all the other tests in it. If there are more than $d+1$ points, an affine dependence splits into two nonempty disjoint lists with equal convex combinations after normalization. For each test at least one list omits its index, so the common point passes all tests in the obstruction, a contradiction. This is the standard finite Helly argument. It counts times, including any needed from $T_0$.

For compact $K_0$ and slack continuous jointly in time and parameter, a finite obstruction to the relaxed problem persists under sufficiently small changes of the test times. The maximum over $K_0$ of the minimum of the sampled slacks is strictly negative. Hence one can use times from a dense subset of the time interval. This reasoning does not apply to a contact that merely forces a forbidden zero jump.

For a finite system of **linear** inequalities, including the structural rows and both signs of any equations, write the system as $Mx\le h$. Infeasibility is equivalent to a Farkas certificate
\[
\lambda\ge0,\qquad M^\top\lambda=0,\qquad h^\top\lambda<0 .
\]
Indeed the system is feasible exactly when $h$ belongs to $\operatorname{im}M+\mathbb R_+^n$, where $n$ is the number of rows. This is a closed cone generated by the signed columns and the coordinate vectors. A finitely generated cone is closed since any conic expression can be reduced to independent generators by eliminating a dependence until a coefficient vanishes, and there are finitely many independent subsets, each generating a closed cone. If $h$ is outside, let $z$ be its nearest point in the cone. Then $\lambda=z-h$ has nonnegative pairing with the cone and zero pairing with $z$, giving the displayed certificate. The converse follows by multiplication. For rational rows one can normalize $h^\top\lambda=-1$ and take rational multipliers by the same independent-generator reduction for the columns of the augmented equality system.

**Actual tests when some slope changes are mandatory.** The following criterion explains why the preceding empty-intersection argument can miss precisely the question of interest. Let $K_0$ be polyhedral and each time contribute finitely many closed linear inequalities. Fix the grid. The vanishing of a vector slope jump is an affine system in the knot values. The set of genuine candidates is exactly
\[
K_0\setminus\bigcup_{j=1}^k L_j ,
\]
where each $L_j$ is an affine flat in $\operatorname{aff} K_0$ and empty flats are discarded. Treat $F=\varnothing$ as above when compactness is available. Suppose instead that $F\ne\varnothing$ and fix any $x^\circ\in F$. Work in the direction space of $\operatorname{aff}K_0$ and restrict all row normals to that space, with inequalities written as upper bounds. Let $G$ consist of all normals of structural and time rows tight at $x^\circ$. Put
\[
\mathcal C=\operatorname{cone}G,\qquad W=\mathcal C\cap(-\mathcal C),
\]
using only finite nonnegative combinations, with **no closure**.

**Proposition 2.** A finite certificate against genuine candidates exists exactly when some $L_j$ contains $x^\circ$ and its entire normal space is contained in $W$. In that case at most $2\dim W\le 2d$ times suffice. No compactness assumption is needed in this nonempty-relaxation case.

*Proof.* A finite certificate means the nonempty convex polyhedron $F_T$ is covered by the finitely many forbidden flats. It must lie in one of them. Otherwise their intersections with its affine hull are proper flats, which cannot cover a relative open ball in $F_T$. Every direction satisfying the homogeneous active inequalities of that finite system at $x^\circ$ allows a short positive step, since the other rows are finitely many and strict. Each such direction is therefore parallel to the containing flat. Both signs of every normal to the flat belong to the cone of these active rows. Indeed a normal outside that closed finite cone could be separated by a direction pairing nonpositively with every generator and positively with the normal. This proves necessity.

Conversely, for each member of a basis of the normal space take finite active-row representations of both signs. At every point passing those tests the difference from $x^\circ$ pairs to zero with every basis member. Hence the selected rows force the point into $L_j$. Structural rows are always available at no time cost.

For the size bound, a conic sum in $W$ uses only generators in $W$ when their coefficients are positive. The negative of each summand is the negative of the sum plus the other summands. Thus $G\cap W$ positively spans $W$. In dimension $m>0$, choose a nonzero generator $g$ and express $-g$ by $k'\ge1$ independent generators. They and $g$ positively span their $k'$-dimensional linear span, since the dependence has all coefficients positive. Project the generators onto the quotient by this span and proceed by induction from dimension zero. Lift the selected generators and supply any remainder in the first span. This uses at most $k'+1+2(m-k')\le2m$ generators. Applying this with $m=\dim W$ gives the claimed time bound. This is the elementary positive-spanning bound. $\square$

In (4) when $D=0$, the limiting inequality can constrain $\ell$ even though the row at the endpoint has zero coefficient in that direction. The flat $\ell=\rho$ may contain the entire relaxed solution set without being forced by any finite list. The two comparisons in Theorem 1 determine exactly when this occurs. The general bounds alone do not give that classification. In Theorem 1 the structural relaxation has six free scalar parameters $\ell,u,v,f,\eta,\kappa$. The improvement to two tests comes from two separate scalar comparisons, each with a compatible completion on the tail. In the contact case the proof certifies a forced equality on a nonempty polyhedron. A Farkas contradiction for that relaxed polyhedron would be false.

## 7. Limits of the argument

**Missing compactness or closedness.** On $0\le t\le1$ take $K_0=[0,\infty)$ and slack $t^2 x-t$. Each positive time requires $x\ge1/t$, while time zero imposes nothing. Every finite list passes for some $x$, but no finite $x$ works throughout. With $K=(0,1]$ and slack $t(t-x)$ the same phenomenon occurs in a bounded parameter set because the endpoint zero is excluded. Even with compact $[0,1]$, allowing a nonclosed test $x>0$ at time zero together with $x\le t$ at positive times has this effect. In the six-cell example it is genuineness that removes the limiting path. Imposing a fixed positive lower bound on each jump norm instead restores compactness on a compact fixed-grid relaxation. Convexity still needs a separate argument. For scalar jumps, for example, one may fix their signs and apply Helly separately to the resulting finitely many closed convex cases.

**A moving knot.** Consider the fixed LP $x+d=1$, $x,d\ge0$, with cost $x$ and minimum zero. Prescribe $x(0)=x(1)=0$ and $x(\tau)=1$, interpolating affinely on both sides of a free genuine knot $\tau$. First let $1/3\le\tau\le2/3$ and take the constant ceiling $1-\epsilon$, $0<\epsilon<1$. Every candidate fails at its peak. Using $x(t)=t/\tau$ for $t\le\tau$ and $x(t)=(1-t)/(1-\tau)$ for $t\ge\tau$, we see that for $\tau$ in the permitted interval, the test at $t$ fails exactly when
\[
\frac{t-\epsilon}{1-\epsilon}<\tau<\frac{t}{1-\epsilon}.
\]
The passing sets need not be convex in $\tau$. The minimum number of times is
\[
\left\lfloor\frac{1-\epsilon}{3\epsilon}\right\rfloor+1 .
\]
Indeed the forbidden open intervals have length $\epsilon/(1-\epsilon)$, and their lengths must sum to strictly more than $1/3$ to cover the closed parameter interval. Conversely, divide that interval into the displayed number of equal parts. For each midpoint $c$ use $t=(1-\epsilon)c+\epsilon/2$. Each forbidden interval then contains its whole part. Thus compactness still yields finite detection, but no bound depending only on parameter dimension survives. With $0<\tau<1$ and the ceiling $1-t/2$, every peak again fails. As $\tau\downarrow0$ the value at each fixed $t>0$ tends to $1-t<1-t/2$, and $x(0)=0$ throughout. Now every finite list can be passed. A compact range of separated knots with bounded closed value constraints and closed tests would rule out this last escape.

**Rational candidates.** The rational conclusion of Theorem 1 depends on the particular comparison in (8). Rational piecewise polynomial data alone do not give a general rational-candidate version of compactness. For example take the real rectangle $1\le x\le2$, $0\le u\le1$. Define the slack on three closed pieces of $[0,5]$ by
\[
\begin{array}{c|l}
{[0,1]} & t(t-u)\\
{[2,3]} & 1-2xs+2s^2+u,\quad s=t-2\\
{[4,5]} & x(1+2s^2)-4s+u,\quad s=t-4 .
\end{array}
\]
Interpolate the endpoint slacks affinely on the two intervening intervals. Passing everywhere forces $u=0$. Evaluating the last two displayed pieces at local time $1/\sqrt2$ forces $x=\sqrt2$. Conversely their slacks there and throughout those pieces are given at this parameter by $(1-\sqrt2s)^2$ and $\sqrt2(1-\sqrt2s)^2$, respectively. The bridges also pass. Every finite list, even of real times, admits a rational candidate. Take rational $0<u<1$ smaller than every positive time sampled in $[0,1]$, then rational $x$ with $|x-\sqrt2|<u/4$ in the rectangle. The last two slacks are positive everywhere since the coefficients of $x$ have magnitude at most 3. The first piece passes the list and has nonnegative slack at its endpoints.

This example uses a prescribed family of paths, with rational affine ties among knot values. To realize it with a fixed matrix, write the slack as $A_0(t)+A_1(t)x+A_2(t)u$. Each continuous piecewise quadratic $A_i$ equals $a_i(t)+t b_i(t)$ with continuous piecewise affine rational data. Take $b_i(0)=0$ and on each unit interval give $b_i$ the slope equal to the quadratic coefficient of $A_i$. Then $a_i=A_i-tb_i$ is affine there. Use the six nonnegative coordinates $(1,t,x,tx,u,tu)$, impose the displayed dependence by rational linear conditions at integer knots and interpolate. An LP equality can fix the first coordinate to 1. The row of costs $-(a_0,b_0,a_1,b_1,a_2,b_2)$ gives exactly the required test at ceiling zero. If a bounded LP is desired, impose the fixed upper bound 10 on each coordinate using nonnegative slacks. This construction concerns an absolute cost ceiling with prescribed knot ties. It is separate from the six-cell mass model.

## 8. Scope and checks

The case $w<p$ includes the perturbations in [V] §7. Their two opposing tests near time 2 concern a strict conflict. The exceptional rows here concern an attainable relaxed budget and a lost change of slope at the left knot. In [P] the two additional times and $Z$ are fixed. For a check against [P] §4, take $\theta=2$, $a=1/2$, $b=9/10$, $w=1$, $X=1/4$, $Q=18/25$. Its violation at $7/4$ was evaluated after imposing the entire left budget. A finite pair is $6/11,7/4$. Direct substitution gives
\[
S(6/11)=\frac{1-10\ell}{121},\qquad S(7/4)=\frac{-1+5\ell}{40}.
\]
The bounds $\ell\le1/10$ and $\ell\ge1/5$ are incompatible.

In [B] the right time varies with $w=1$, and loss of a change of slope can remove the upper endpoint for $Q$. Sections 3–5 above ask which **actual time tests** can force the loss when both times and all three masses have been specified. The theorem concerns only the indicated family and grid. It makes no assertion about freely refining a failed grid.

As supplementary checks we formed the eight triples of quadratic coefficients from the option table at 1,200 rational allocations covering $\theta=3/2,7/4,2$. We checked the group totals, slope jumps and whole-piece slack tests. For a triple $(A,B,C')$ in the basis $((1-s)^2,s(1-s),s^2)$, nonnegativity on $[0,1]$ means $A,C'\ge0$ and either $B\ge0$ or $B^2\le4AC'$, by minimization in the ratio $s/(1-s)$. We also checked the contacts and degeneracies in §5 in $\mathbb Q(\sqrt2)$. These checks supplement the proofs. The Helly, Farkas and positive-spanning arguments are standard ingredients. We make no priority claim.

### Reference versions

- [V] [*Localizing budget violations near time 2 in a six-cell LP*](03-localizing-budget-violations-near-time-two.md), §§2–3, 7. SHA-256 262bf65378a75b15b85b21aad4003826f9a797e076596e93d7f79fb6de65b4d7
- [B] [*When the supremum is unattained as the right extra knot moves in a six-cell LP*](03-unattained-supremum-as-the-right-knot-moves.md), §§3–5. SHA-256 14e150082561895d549e2ef1458cbb46527229250aa4f1efb2bd82f798f49812
- [P] [*Prescribing q₂₂ at the second extra knot can prevent a common extension in a six-cell LP*](03-prescribing-q22-at-the-second-extra-knot.md), §§1–5. SHA-256 bb18a73ee6de64b211bd87f9a53028c7318393af40a07ff491ea22d562466e85
- [A] [*Pointwise feasibility and shared knot values in a six-cell LP family*](03-pointwise-feasibility-and-shared-knot-values.md), §§1–2, 5. SHA-256 402dcf375e1b947898ded7210a35fdb2f3f6732b435ba2a13feabce69dab0837
- [R] [*Prescribing only q₁₂ at two interior knots in the second six-cell LP family*](03-prescribing-q12-at-two-interior-knots.md), §§1–4. SHA-256 95405a79199e0bf31936bb206a81ca83bc3df4a48d40056c786529ebd0ccfeb3
- [T] [*Prescribing the value at one extra knot in a six-cell LP correction*](03-prescribing-one-extra-knot-value.md), §4. SHA-256 d687f2452bc2e821f9d06bf1376767e4ce16b29b2537b50f245bf511c1e24c58
