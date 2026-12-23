# Finite budget tests for moving knots with a minimum slope jump

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

A correction can lose a required change of slope in the limit. In the six-cell example of [F] §5 this makes every finite list of budget tests inconclusive, even with the data fixed. We put a positive lower bound $\varepsilon$ on both slope jumps and let the knots move. The resulting problem has an exact description by open intervals of violation times. It distinguishes three kinds of information. A known right knot needs two tests. A single list covering a fixed nontrivial range of right knots needs order $\varepsilon^{-1/2}$ tests. With the right knot hidden, exact slack feedback reduces the worst case to three tests for small $\varepsilon$.

## 1. What a finite test certifies

A candidate obeys the structural requirements everywhere. Those requirements include the permitted knot locations and values, the interpolation rule, the linear constraints, the distance bound and any jump conditions. The cost ceiling is tested separately. Write its slack as $S_y(t)$ for candidate $y$. A list $T$ certifies impossibility if
\[
\forall y\ \exists t\in T\quad S_y(t)<0.
\]
The times are chosen before seeing the candidate. Equality passes. An adaptive procedure instead queries one fixed unknown candidate and must actually sample a negative slack. Knowing a proof that every candidate fails somewhere does not count as a query. We count evaluations at real times and exclude derivatives and limiting tests.

**A sufficient grid bound for other moving-knot problems.** On $[0,L]$ allow a bounded number of affine pieces with vertex values in a fixed finite-dimensional normed space. Require the ordered knots, including the two endpoints, to have adjacent gaps at least $\sigma>0$. Bound the norms of all vertex values by $M$, impose closed structural conditions on these parameters, and require each designated slope jump to have norm at least $\varepsilon>0$. For each permitted number of pieces this is a compact parameter set. The jump maps are continuous because the gaps stay positive. Each interpolant $x_y$ has Lipschitz constant at most $2M/\sigma$, and evaluation is jointly continuous, including at a moving join where the two endpoint values agree. A finite union of such parameter spaces suffices.

Assume a nonempty candidate set and a slack jointly continuous in the candidate parameters and time. If every candidate fails, compactness gives
\[
\mu=\min_y\max_{t\in[0,L]}(-S_y(t))>0 .
\]
For $S_y(t)=B(t)-\langle C(t),x_y(t)\rangle$, suppose the ceiling and cost have Lipschitz constants $L_B,L_C$ and the dual norm of the cost is at most $M_C$. Each slack has Lipschitz constant at most
\[
K=L_B+M L_C+2M M_C/\sigma .
\]
Given a lower bound $0<\mu_0\le\mu$ and an integer $n\ge1$, the $n+1$ times $jL/n$ for $0\le j\le n$ suffice whenever $KL/(2n)<\mu_0$. Use the closest grid point to a maximizer of the violation. A common time modulus with value below $\mu_0$ at $L/(2n)$ works as well. This last argument only needs a uniform violation and a common modulus.

Compactness by itself supplies no numerical lower bound for $\mu$ across different problems. For instance the moving triangular peak in [F] §7 has knot spacing at least $1/3$ and scalar slope jump at least 4, while its peak can exceed the ceiling by an arbitrarily small positive amount. If jump size is only required to be nonzero, even compactness of the candidate set can fail. We next compute the violation margin and the testing problem separately in one family.

## 2. A family on the boundary of a lost knot

Put
\[
\rho=\sqrt2-1,\qquad A=1-\rho=2-\sqrt2,\qquad b_*=\frac4{4+A}.
\]
We use the fixed six-cell LP with $\theta=2$ from [F] §2 and [V] §2. For $j=0,\ldots,6$ use the nonnegative option masses $q_{jk}$ listed below and nonnegative auxiliaries $d_j,h$. The equations and the ball are
\[
\sum_k q_{jk}+d_j=\lambda_j(t)=\max(0,1-|t-j|),\qquad
h-\sum_jd_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
They force $h=1,d_j=0$, so any allocation of the totals works. The cost of option $jk$ is $4-g_{jk}(t)$, with zero auxiliary costs. The entries give $g_{jk}$ at $j-1,j,j+1$. Ignore out-of-range entries, set the other integer values to zero and interpolate affinely.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

In the underlying pointwise LP, before imposing the ball or the knot prescriptions, the minimum is zero, attained with $q=0,d_j=\lambda_j,h=2$. In the ball the mass is 1. The correction has ceiling 4 and slack $S=g\cdot q$.

**The permitted refinements.** Fix $0<a_{\min}\le A$ and $b_*\le\beta\le1$. Choose
\[
a_{\min}\le a\le A,\qquad b_*\le b\le\beta,\quad b<1,\qquad r=1-b.
\]
The full grid of interpolation knots is $0,a,1,1+b,2,3,4,5,6$. Interpolate the whole vector affinely between consecutive knots and share each endpoint. There are no further pieces. For $\beta<1$ the spacing is at least $\min(a_{\min},\rho,b_*,1-\beta)$. The case $\beta=1$ allows a vanishing gap without admitting a collision.

At the extra knots prescribe
\[
q_{12}(a)=a\rho,\qquad q_{12}(1+b)=r,\qquad
Q_*(b)\le Q=q_{22}(1+b)\le b,\qquad
Q_*(b)=b\rho+2\sqrt{Abr}. \tag{1}
\]
These restrictions apply at the indicated knots only. Both locations may vary, with the prescribed masses tied to their locations. The lower edge for $Q$ is the boundary in [B] §§4–5 at $X_*=\rho/2$. Here the left knot may move away from $1/2$. The results also hold if $Q=Q_*(b)$ is required. The linear program stays fixed. The restriction (1) on its interpolants depends on the knot parameters.

The possibly nonzero masses at $a$ are $(1-a,a-a\rho,a\rho)$ in groups 0 and 1. At $1+b$ they are $(0,r,b-Q,Q)$ in groups 1 and 2. At each integer only its own group is active. Write $\ell=q_{12}(1)$ and $u=q_{22}(2)$. Allocations at integer times are real and free within the stated constraints. Require the infinity norm of the change in vector slope at each extra knot to be at least $\varepsilon$, where
\[
0<\varepsilon\le1/4,\qquad d=\rho\varepsilon .
\]
The unindexed $d$ measures the smallest permitted displacement of $\ell$ from $\rho$ when $a=A$. Because the group totals are affine across the extra knots, the two jump norms are exactly
\[
J_a=\frac{|\ell-\rho|}{1-a},\qquad
J_{1+b}=\max\left\{\frac{1-\ell}{b},\frac{|bu-Q|}{br}\right\}. \tag{2}
\]
In particular the left jump separates candidates into the two cases $\ell\ge\rho+(1-a)\varepsilon$ and $\ell\le\rho-(1-a)\varepsilon$.

**Test counts.** Define
\[
c=c(b)=\sqrt{Ar/b},\quad c_+=A/2,\quad c_-=\sqrt{A(1-\beta)/\beta},
\]
\[
\gamma=\arctan\sqrt{d/A},\qquad
\Delta=\arcsin\big((1-2c_-/A)\cos\gamma\big).
\]
As $b$ increases, $c$ decreases through $[c_-,c_+]$ with zero excluded. The inverse is $b=1/(1+c^2/A)$. Angles are in radians and inverse sines are principal values.

**Theorem 1.** Structural candidates exist and every such candidate violates the budget. The minimum number of times in one list covering **all** the permitted choices is
\[
N_{\rm list}=2+\left\lfloor\frac{\Delta}{2\gamma}\right\rfloor . \tag{3}
\]
The same minimum holds with rational test times and with deterministic adaptive pass/fail feedback in the worst case. If $b$ is disclosed first, the minimum is two, even if $a$ is hidden. For each fixed $\beta>b_*$ the leading term in (3) as $\varepsilon\downarrow0$ is
\[
\frac12\sqrt{\frac A{\rho\varepsilon}}\ \arcsin(1-2c_-/A).
\]
With exact slack feedback and hidden locations the deterministic worst-case minimum is **three** for every fixed $\beta>b_*$ and all sufficiently small $\varepsilon$. Section 5 gives an explicit range. The uniform violation margin is
\[
\mu=\frac{\rho^2 d^2}{1+2\rho d}. \tag{4}
\]
Sections 3–5 prove the theorem. Section 6 gives sharp orders for uniform time grids.

## 3. An exact test by two kinds of open intervals

For $c$ in the permitted range let
\[
R(c)=\sqrt{dc(1-c/A)+d^2/4},\qquad x_\pm(c)=c+d/2\pm R(c).
\]
Define
\[
\begin{aligned}
L_\varepsilon&=\frac{2\rho^2d}{1+2\rho d},&
I&=(A,A+L_\varepsilon),\\
J(c)&=\left(1+\frac1{1+x_+(c)},\ 1+\frac1{1+x_-(c)}\right).
\end{aligned} \tag{5}
\]

**Lemma 2.** A set of times certifies impossibility exactly when it meets $I$ and every $J(c)$ in (5). Each of these open intervals is the entire violation set of some structural candidate.

*The left cell.* Reading the costs in groups 0 and 1 gives
\[
S(t)=2-6t+5t^2-2(1-t)q_{12}(t),\qquad 0\le t\le1 .
\]
Until $a$ we have $q_{12}(t)=\rho t$. From $a$ to 1 we add $(\ell-\rho)(t-a)/(1-a)$ to that line. Since $A/\rho=\sqrt2$, on $[a,1]$ the result is
\[
S(t)=\frac{(t-A)^2}{\rho^2}
        -2(1-t)(t-a)\frac{\ell-\rho}{1-a}. \tag{6}
\]
Before $a$ only the square remains. In the upper case of (2), put $z=t-A$ on $[A,1]$. As $a\le A$,
\[
S(A+z)\le (\rho^{-2}+2\varepsilon)z^2-2\rho\varepsilon z .
\]
This polynomial is negative precisely for $0<z<L_\varepsilon$ and reaches $-\mu$ at $L_\varepsilon/2$. Since $L_\varepsilon<\rho$, this whole window lies in $(A,1)$. Equality in the comparison holds throughout for $a=A,\ell=\rho+d$. In the lower case the entire left cell passes.

*The right cell.* Write $s=t-1$. The costs give
\[
S(1+s)=(1-s)^2+s q_{12}(1+s)-(1-s)q_{22}(1+s).
\]
For $0<s\le b$, substitute $q_{12}=\ell+(r-\ell)s/b$ and $q_{22}=Qs/b$. With $x=1/s-1$ we get a monic polynomial
\[
P(x)=\frac{S(1+s)}{s^2}
=x^2+(\ell-Q/b)x+\frac rb(1-\ell),\qquad x\ge r/b . \tag{7}
\]
We have $r/b=c^2/A$, $Q_*/b=\rho+2c\le1$, and $0<c\le A/2$. Hence $Q_*\le b$ and
\[
P(x)=(x-c)^2+(\ell-\rho)(x-c^2/A)-\frac{Q-Q_*}{b}x .
\]
In the lower case $\ell\le\rho-d$, so
\[
P(x)\le (x-c)^2-d(x-c^2/A). \tag{8}
\]
The right side has roots $x_-,x_+$. It is positive at $c^2/A$, negative at $c$, and positive at 1 since $c\le A/2<3/10$ and $d<1/8$. Thus $c^2/A<x_-<c<x_+<1$. This proves strict violation on $J(c)$, contained in $(1,1+b)$. Equality in (8) holds for $a=A,\ell=\rho-d,Q=Q_*$. With $\ell=\rho+d$ and $Q=Q_*$ the whole third piece passes.

*Completing the witnesses.* For each permitted $b$ take $a=A$, $Q=Q_*(b)$, $\ell=\rho\pm d$, $u=1$ and put all mass on option 1 at the integers 3 through 6. The time-zero mass is forced. Both values of $\ell$ lie in $[0,1]$, and the jump norms are $\varepsilon$ on the left and at least $(A-d)/b>\varepsilon$ on the right. The allocations satisfy the group equations and the ball throughout by interpolation. On $b\le s\le1$ the masses are $q_{12}=1-s$ and $q_{22}=Q+(1-Q)(s-b)/r$, giving
\[
S(1+s)=(1-Q)(1-s)^2/r\ge0.
\]
On the last four unit cells, with local time $v\in[0,1]$, the table gives in order
\[
2v^2,\qquad 2(1-v)^2,\qquad v^2,\qquad (1-2v)^2+v^2 .
\]
Thus the plus witness fails precisely on $I$, and the minus witness precisely on $J(c)$. This proves the necessity of hitting each interval. Equations (6) and (8) prove sufficiency for arbitrary allocations at integer times. They use no budget assumption at unsampled times. $\square$

**Widths and depths.** In the time variable the right side of (8), multiplied by $s^2$, is
\[
[1-(1+c)s]^2-ds(1-s/b).
\]
Its leading coefficient is $D(c)=(1+c)^2+d/b$. The two roots lie in $(0,b)$. Their separation and the depth below zero at the midpoint are respectively
\[
|J(c)|=\frac{2R(c)}{D(c)},\qquad M(c)=\frac{R(c)^2}{D(c)} . \tag{9}
\]
For every permitted $c$,
\[
D(c)\le(1+d)(1+c)^2<2,\qquad
\frac{4R(c)^2}{d^2}\ge1+\frac{2c}{d}>(1+c)^4 .
\]
Indeed $1/b=1+c^2/A\le(1+c)^2$ and the derivative of $(1+c)^4$ for $0\le c\le3/10$ is less than 9, whereas $2/d>16$. It follows that
\[
|J(c)|>\frac d{1+d}>L_\varepsilon,\qquad
M(c)>\frac{d^2}{4(1+d)}>\mu .
\]
The last comparison uses $\rho^2<2/9$ and $d<1/8$. The plus witness achieves exactly (4). The lower case has a deeper violation by (8)–(9), proving (4) even when the right gap can tend to zero.

The left probe must be strictly to the right of $A$, within a window of length asymptotic to $2\rho^3\varepsilon$. For a single left probe, its midpoint maximizes the permitted symmetric timing error, with the strict bound $L_\varepsilon/2$. For fixed $c>0$ the right window shrinks about $1+1/(1+c)$, with width asymptotic to $2\sqrt{dc(1-c/A)}/(1+c)^2$. At fixed $d$ as $c\downarrow0$, its width tends to $d/(1+d)$. These are time widths. Formula (4) measures the amount of overspending.

## 4. A common list when the right knot moves

The variables
\[
\phi(c)=\arcsin\big((2c/A-1)\cos\gamma\big),\qquad
\psi(x)=\arcsin\big(2x/(A+d)-1\big)
\]
give a common time scale for the right tests. The first angle runs from $-\Delta$ to zero, omitting only the left endpoint when $\beta=1$. Every right probe hitting a violation interval in (5) has $x\in(0,A+d)$. Expanding the two sines using $\cos^2\gamma=A/(A+d)$ gives
\[
\frac{2x_\pm(c)}{A+d}-1
=\frac{2c-A}{A+d}\pm\frac{2R(c)}{A+d}
=\sin(\phi(c)\pm\gamma).
\]
Here $-\pi/2+\gamma<\phi(c)\le0$. Both angles on the right are in the principal range. For $0<x<A+d$ a test at $1+1/(1+x)$ hits $J(c)$ exactly when
\[
|\psi(x)-\phi(c)|<\gamma . \tag{10}
\]
The full range of right knots has thus become a single angular interval of length $\Delta$, each test covering an open interval of fixed length $2\gamma$.

For $\Delta>0$ any finite cover has total length strictly greater than $\Delta$. The included endpoint zero requires positive overshoot even if $-\Delta$ is excluded. For $\Delta=0$ at least one right probe is necessary. In both cases
\[
k=1+\lfloor\Delta/(2\gamma)\rfloor
\]
right probes suffice. Use the midpoints $\psi_i=-\Delta+(i-1/2)\Delta/k$ for $1\le i\le k$, and the times
\[
t_i=1+\frac1{1+(A+d)(1+\sin\psi_i)/2}.
\]
Every point of the closed angular interval is within $\Delta/(2k)<\gamma$ of a midpoint. The strict room permits small perturbations to rational times. One further time in $I$ is necessary and sufficient, proving (3). If $b$ is disclosed, take one time in $I$ and one in the particular $J(c)$. No single time can hit both. The asymptotic in Theorem 1 follows from $\gamma\sim\sqrt{d/A}$.

**Arbitrarily many touching windows with a common positive spacing bound.** For any integer $m\ge1$, choose
\[
\sin\gamma=\frac1{4m},\qquad d=\frac A{16m^2-1},\qquad
\beta=\frac1{1+c_m^2/A},
\]
\[
c_j=\frac A2\left(1-\frac{\sin(2j\gamma)}{\cos\gamma}\right)
\quad(0\le j\le m).
\]
This gives $\varepsilon=\sqrt2/(16m^2-1)\le1/4$. We have $(2m+1)\gamma<\pi/2$ by $\arcsin v\le\pi v/2$ on $[0,1]$. Also $\sin(2m\gamma)\le m\sin(2\gamma)$ by the addition formula. Thus $c_m\ge A/4$, so $1-\beta\ge A/(16+A)$ for every $m$. Fix $a_{\min}=1/2$ for this construction. All spacings are then uniformly positive.

Now $\phi(c_j)=-2j\gamma$ and $\Delta=2m\gamma$. The $m+1$ minus witnesses at these parameters have pairwise disjoint open violation intervals. Consecutive ones share a boundary point at which both pass. The plus witness requires one more time. This gives the lower bound $m+2$ directly from actual candidates, with equality by (3).

The witness data and contact times belong to $\mathbb Q(\sqrt2)$. Indeed with $v=\sin\gamma$, the sequences $\sin(2j\gamma)/\cos\gamma$ and $\sin((2j+1)\gamma)$ each satisfy
\[
f_{j+1}=2(1-2v^2)f_j-f_{j-1}.
\]
Their starting pairs at indices $-1,0$ are $(-2v,0)$ and $(-v,v)$. They give the $c_j$ and, from (10) at equality, the boundary values of $x$. For $m=1$ we have $c_-=A/4$ and $d=A/15$. The upper root for $c=A/4$ and the lower root for $c=A/2$ both equal $2A/5$. That probe has zero slack in both minus witnesses, and the minimum list size is three including the left time.

## 5. What feedback buys

The query model is deterministic. The family and $\varepsilon$ are known. The candidate, including its knot locations and allocations, is hidden and remains unchanged. For a pass/fail strategy with worst-case bound $n$, follow the branch along which every test so far has passed. Its first $n$ queries, or an earlier prefix with no surviving candidate, must form a certificate. Otherwise one candidate would pass all $n$ queries. Conversely a fixed list is a valid strategy. The worst-case minimum is (3).

**Three queries with exact values.** Test the midpoint of $I$. If it passes, (6) forces the lower case. Next test $t=3/2$, which is on the third piece for every $b$. By (7) this reveals $P(1)=4S(3/2)$. The monic polynomial $P$ has two roots $l<z$ with
\[
c^2/A<l<c<z<1 .
\]
Indeed $P(c)<0$ by (8), while $P(c^2/A)=r(1-Q)/b^2>0$ and $P(1)=1-Q/b+\ell+(r/b)(1-\ell)>0$. Consequently
\[
x^\dagger=1-\sqrt{4S(3/2)}
         =1-\sqrt{(1-l)(1-z)}\in(l,z).
\]
The geometric mean lies strictly between $1-z$ and $1-l$. Thus the third time $1+1/(1+x^\dagger)$ lies inside the actual third piece and has negative slack. This uses only two earlier slack values. Neither the true knot locations nor the individual coordinates need to be disclosed.

For $\beta<1$ the final query also admits a uniform rounding tolerance in $x$. The roots bracket the interval from (8), so $z-l\ge2R(c)$. Since $l+z=Q/b-\ell\le1$, we have $1-z\ge l>r/b$. The nearer endpoint to $x^\dagger$ is $z$, at distance
\[
z-x^\dagger=\frac{\sqrt{1-z}\,(z-l)}{\sqrt{1-l}+\sqrt{1-z}}
>\sqrt{(1-\beta)/\beta}\,\sqrt{dc_-/2}.
\]
The bound concerns rounding after exact feedback. We impose no oracle noise model.

**Two queries cannot suffice for small jumps.** Let $\beta>b_*$ and put $D_0=(c_+-c_-)/2>0$. Restrict the witnesses of Lemma 2 to the closed range $c_+-D_0\le c\le c_+$. Assume
\[
0<d<D_0^2/8 . \tag{11}
\]
Consider any first time.

- At $t\le1$ the minus witnesses have identical nonnegative slack. Their right intervals have no common point. In (10) the angular separation of the extreme centers is $\arcsin(2D_0\cos\gamma/A)>2\gamma$, since $2\gamma<\pi/2$ and $D_0>A\sin\gamma$ by (11).
- At $t\ge1+b_*$ the plus and minus witnesses with $b=b_*$ give identical nonnegative slack. Their violation intervals are disjoint.
- For $1<t<1+b_*$ put $x=1/(t-1)-1>A/4$. On the chosen range the two possible families of rescaled observations are
\[
P_\pm(c)=(x-c)^2\pm d(x-c^2/A).
\]
Each image is an interval. Both functions are within $d\,x$ of $g(c)=(x-c)^2$. For $x\le1$ the oscillation of $g$ is at least $D_0^2/4$, by considering whether its vertex lies in the range. For $x\ge1$ the endpoint difference is $D_0(2x-2c_++D_0)\ge D_0x$. Both bounds exceed $2dx$ by (11). Thus the two images overlap, since each contains the interval from $\min g+dx$ to $\max g-dx$. The plus observations are positive. Equal rescaled values mean equal actual slack at the same first time. The corresponding plus and minus witnesses may have different $b$, but their failure sets are disjoint.

In each case one possible first observation leaves two candidates with no shared violation time. The next time, chosen from that observation alone, must miss at least one. This proves the lower bound. We make no claim that (11) is the largest range with optimal count three.

## 6. An anchored uniform grid

Write $G_n=\{j/n:0\le j\le6n,\ j\in\mathbb Z\}$ for positive integers $n$. We compare the smallest successful denominator $n_{\rm best}$ with the smallest $n_{\rm all}$ for which **every** $n\ge n_{\rm all}$ succeeds. Testing a whole grid uses $6n+1$ evaluations. Success need not be monotone in the denominator.

**Theorem 3.** As $\varepsilon\downarrow0$, for fixed ranges as in §2,
\[
\begin{aligned}
n_{\rm best}&=\Theta_\beta(\varepsilon^{-1/2}) &&(\beta<1),\\
d\,n_{\rm best}&\longrightarrow1 &&(\beta=1),\\
L_\varepsilon\,n_{\rm all}&\longrightarrow1 &&(b_*\le\beta\le1).
\end{aligned} \tag{12}
\]
In particular, with a fixed positive spacing the smallest successful uniform grid can have a different order from the threshold guaranteeing success of all finer meshes.

*Proof.* Since $A$ is irrational, the exact left test is
\[
\frac{1-\{nA\}}{n}<L_\varepsilon, \tag{13}
\]
where braces denote fractional part. Equality misses the open interval. By (9) every right interval has length strictly greater than $d/(1+d)>L_\varepsilon$. Thus every $n\ge\lceil1/L_\varepsilon\rceil$ works.

For any fixed $0<\delta<1/3$, every sufficiently long block of consecutive positive integers contains an $n$ with $\{nA\}\in(0,\delta)$, and likewise one with $\{nA\}\in(1-\delta,1)$. Indeed the pigeonhole principle gives a positive integer $q$ for which $\nu=\min_{k\in\mathbb Z}|qA-k|$ satisfies $0<\nu<\delta$. The multiples $jqA$ for $0\le j\le\lfloor1/\nu\rfloor$ have circular gaps at most $\nu$ modulo one. The same holds after any translation. Apply this to the block between $(1-2\delta)/L_\varepsilon$ and $(1-\delta)/L_\varepsilon$. Some $n$ there has $\{nA\}<\delta$ and fails (13). Letting $\delta$ decrease gives the last limit in (12).

For the lower bound on an individually chosen denominator, a fraction $k/n\in I\subset(A,1)$ has
\[
\frac{k}{n}-A
=\frac{2n^2-(2n-k)^2}{n^2(\sqrt2+2-k/n)}
>\frac1{2\sqrt2\,n^2}.
\]
The numerator is a positive integer. Thus even one rational left probe needs denominator of order at least $\varepsilon^{-1/2}$.

For $\beta<1$, (9) gives $|J(c)|>\sqrt{dc_-/2}$. Starting at $(p,q)=(1,1)$ iterate
\[
(p,q)\longmapsto(3p+4q,2p+3q).
\]
This preserves $p^2-2q^2=-1$ and increases $q$ by a factor less than 6. The grid point $2-p/q$ exceeds $A$ by $1/[q^2(\sqrt2+p/q)]$. Take the first $q$ exceeding
\[
\max\{L_\varepsilon^{-1/2},(dc_-/2)^{-1/2}\}.
\]
Then $G_q$ hits the left interval and every right interval. This proves the first estimate in (12), including sharp order for the smallest denominator of a rational probe in $I$.

For $\beta=1$ the right intervals converge at $c\downarrow0$ to the interval with endpoints $2-d/(1+d)$ and 2. None includes 2. If $1/n>d/(1+d)$ then for small enough positive $c$ the grid misses $J(c)$. Conversely $1/n\le d/(1+d)$ suffices by the strict width bound in §3. Thus the right test for this full range is exactly $n\ge(1+d)/d$. Put $K_0=(1+d)/d$. For each fixed $0<\delta<1/4$ the block $[K_0,(1+\delta)K_0]$ contains, for small $d$, some $n$ with $\{nA\}>1-\delta$. It meets (13) since
\[
n L_\varepsilon\ge 2\rho^2(1+d)/(1+2\rho d)>1/4 .
\]
This proves the second limit. $\square$

The unrestricted list (3) still has order $\varepsilon^{-1/2}$ for $\beta=1$. Its nonuniform placement accommodates the narrow windows near time 2. A uniform grid must pay for those windows throughout the interval.

## 7. Limits, checks and earlier results

The positive lower bound on the left slope jump is essential to this quantitative conclusion. Removing the lower bound on the right jump alone leaves the test counts unchanged. At $a=A$, $b=b_*$, $Q=b_*$ the all-time inequalities force $\ell=\rho$. With only a nonzero-jump requirement, any finite list can be passed by taking $\ell$ just above $\rho$ and using the plus completion of §3. Indeed the corresponding open left interval shrinks to the right of $A$ and never includes $A$. This is the fixed-instance obstruction of [F] §§4–5. For every allowed positive jump bound both witness intervals have positive width.

The moving mass threshold in [B] fixes the left time at $1/2$. We use its boundary as a prescription for a family of candidates. In [V] §7 the two test times depend on the perturbation and approach time 2. There the conflict persists even if both slope requirements are removed. Here the relaxed path at $a=A$, $Q=Q_*(b)$ and $\ell=\rho$ can meet the budget everywhere. Our count is for a single set of times that works simultaneously over moving locations, and our feedback result counts actual slack evaluations. The general moving peak in [F] §7 does not involve a lost slope jump. The exact counts here depend on (1), the given range of locations, the infinity norm in (2) and the stated observation model. We do not assert them for independent arbitrary masses or additional subdivisions. The rational times in (3) do not make the knot data rational.

**Checks.** We recomputed the eight pieces directly from the option table in $\mathbb Q(\sqrt2)$. The 432 indexed checks used $c=jA/16$ for $1\le j\le8$, $a\in\{A/2,1/2,A\}$, $\varepsilon\in\{1/4,1/16,1/256\}$, $Q$ at either endpoint or the midpoint of its range, and $\ell=\rho\pm(1-a)\varepsilon$. The three $Q$ choices coincide at $b_*$. For each choice we checked the allocations and vector slope jumps, formed the two endpoint dot products and the sum of the mixed dot products on each piece, and compared the results with the polynomial formulas. We checked the left midpoint depth and the right quadratic minimum at the extremal witnesses, and separately checked the common zero and opposite root orientations for $m=1$ in §4.

For $1\le m\le32$, the recurrence in §4 gave 560 indexed right windows. Direct evaluation with the option table gave zero at all 1,120 endpoints and negative slack at every midpoint. We checked all 528 consecutive contacts for exact equality.

For $c_-=A/4$ and $\varepsilon=4^{-j}$, $1\le j\le6$, the denominator construction in §6 gave $29,29,169,169,985,985$, respectively. We checked negative slack at $2-p/q$ for the plus witnesses at both ends of the right-knot range. These are sufficient grid denominators. We do not claim that they are the smallest successful denominators. The arithmetic checks supplement the proofs.

### Versions used

- [F] [*When two budget tests suffice and when every finite test misses a lost knot*](03-six-cell-finite-time-certificates-and-genuine-knots.md), §§1–5, 7. SHA-256 a3e16d14226ed02501088cf75c3d8ba4371dc667f4485b7cbbbf8bb3f720f7d2

- [B] [*When the supremum is unattained as the right extra knot moves in a six-cell LP*](03-unattained-supremum-as-the-right-knot-moves.md), §§1–5. SHA-256 14e150082561895d549e2ef1458cbb46527229250aa4f1efb2bd82f798f49812

- [V] [*Localizing budget violations near time 2 in a six-cell LP*](03-localizing-budget-violations-near-time-two.md), §§1–3, 7. SHA-256 262bf65378a75b15b85b21aad4003826f9a797e076596e93d7f79fb6de65b4d7
