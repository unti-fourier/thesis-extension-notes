# Finite precision in adaptive budget tests for a six-cell linear program

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

Suppose a test reports a budget slack with an unknown additive error. How many samples must we take to visit a violation? Can we name a violating sample afterwards? Can we certify the violation from its own reading? In the moving-knot family of [J], these questions have different answers. For a fixed nontrivial range separated from knot collision, the respective error scales for success in at most three queries are $\sqrt{\varepsilon}$, $\varepsilon$ and $\varepsilon^2$, where $\varepsilon$ is the required slope jump. Allowing an arbitrarily small right gap changes the first scale to $\varepsilon$. We determine the worst-case sample count up to absolute factors for the first task, and the exact error thresholds for the other two in the small-jump regime.

## 1. The experiment

A deterministic strategy knows the family and the bounds on jumps and observation errors. One structural candidate is fixed before the experiment. Its knot locations and allocations are hidden. At step $i$ the strategy chooses a real $t_i\in[0,6]$ using past observations and receives a real number $Y_i$ satisfying
\[
 |Y_i-S(t_i)|\le\eta,\qquad \eta\ge0 .
\]
Here $S$ is the candidate's true slack. Errors may depend on the history. We require success for every candidate and every permitted sequence of errors. Repetition need not improve precision. Time placement and arithmetic are exact. No derivatives or limits can be queried.

Write $H,I,D$ for the minimum worst-case query counts for the following tasks, with infinity denoting impossibility.

* **Hit ($H$).** At least one queried time must have $S(t_i)<0$. No index need be returned. This is the sampling requirement of [J] §5.
* **Identify ($I$).** Return one queried index that has $S(t_i)<0$ for every candidate consistent with the transcript. The proof may use the whole family.
* **Certify from the display ($D$).** Obtain a reading with $Y_i+\eta<0$. This uses the single error interval at that time.

A zero slack passes. In particular a negative reading alone need not certify a violation. Without a separate sign bit we have $H\le I\le D$. If an exact bit $\mathbf 1_{\{S(t_i)<0\}}$ accompanies each reading, both hitting and identifying cost $H$. Indeed, a strategy using the bit can be run with simulated passes until its first real hit. Prior to that hit the simulation is correct. Conversely the bit identifies a hit immediately. We can extend any strategy arbitrarily off its possible histories, up to its worst-case bound. With **only** the bit, following the all-pass history gives exactly the fixed-list count of [J].

## 2. Data and main bounds

We use precisely the family of [J] §2. The underlying pointwise linear program is the one in [F] §2 at $\theta=2$ and [V] §2. All variables are nonnegative. With $\lambda_j(t)=\max(0,1-|t-j|)$, the equations and the correction ball are
\[
 \sum_k q_{jk}+d_j=\lambda_j(t)\quad(0\le j\le6),\qquad
 h-\sum_j d_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
Thus $h=1$ and all $d_j=0$. The option costs are $4-g_{jk}(t)$, with zero auxiliary costs. The table gives $g_{jk}$ at $j-1,j,j+1$. Drop entries outside $[0,6]$, use zero at other integers and interpolate affinely.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

Before the ball and prescriptions, the pointwise minimum is zero, attained at $q=0,d_j=\lambda_j,h=2$. In the ball the total option mass is one. The correction ceiling is 4 and $S=g\cdot q$. The ceiling is tested separately from the structural conditions. In this family every structural candidate meets it at all interpolation knots, so strict violations occur only between knots.

Put $\rho=\sqrt2-1$, $A=1-\rho$, $b_*=4/(4+A)$. Fix $0<a_{\min}\le A$ and $b_*\le\beta\le1$. Interpolate the full decision vector affinely on the grid
\[
 0,\ a,\ 1,\ 1+b,\ 2,\ 3,\ 4,\ 5,\ 6,\qquad
 a_{\min}\le a\le A,\qquad b_*\le b\le\beta,\qquad b<1 .
\]
All pieces share their endpoint values. There are no other pieces. Set
\[
 r=1-b,\quad c=\sqrt{Ar/b},\quad
 m=\sqrt{A(1-\beta)/\beta},\quad C=A/2,\quad B=C-m .
\]
Then $b=b(c)=A/(A+c^2)$ and $m\le c\le C$ with $c=0$ excluded. For $\beta<1$ the spacing has a positive lower bound. At $\beta=1$ the right gap can tend to zero but the knots never coincide.

Prescribe only at the indicated extra knots
\[
 q_{12}(a)=a\rho,\qquad q_{12}(1+b)=r,\qquad
 Q_*=b(\rho+2c)\le Q=q_{22}(1+b)\le b.
\]
The edge $Q_*$ comes from [B] §§1, 4–5 at $X_*=\rho/2$ for the left knot $1/2$. Here $a$ can vary. Allocations at integer times are real and free subject to the structural constraints. Write $\ell=q_{12}(1)$ and $u=q_{22}(2)$. The two changes of vector slope in the infinity norm must satisfy
\[
 \frac{|\ell-\rho|}{1-a}\ge\varepsilon,\qquad
 \max\left\{\frac{1-\ell}{b},\frac{|bu-Q|}{br}\right\}\ge\varepsilon ,
 \qquad 0<\varepsilon\le1/4 .
\]
In what follows the scalar $d=\rho\varepsilon<1/9$ is distinct from the auxiliary variables $d_j$. Define
\[
 \mu=\frac{\rho^2d^2}{1+2\rho d},\qquad
 \delta=\min(2\eta,B),\qquad
 T=\frac{\sqrt{d+m+\delta}-\sqrt{d+m}}{\sqrt d}.
 \tag{1}
\]

**Theorem 1 (hitting).** Uniformly over the stated ranges,
\[
 H\ge 2,\qquad T<H\le 3+24T.
 \tag{2}
\]
Three queries suffice whenever
\[
 4\eta\le\max\left\{d(1-d),\ \frac{\sqrt{d(d+m)}}2\right\}.
 \tag{3}
\]
They cannot suffice if $\delta\ge6\sqrt{d(d+m)}+9d$. If $2\eta\ge B+d/2$, the minimum is exactly the fixed-list count. For any fixed $\beta>b_*$ the orders from (2) are

| Right range | Worst-case count $H$ | Order of the supremum error allowing three queries |
|---|---|---|
| $b_*<\beta<1$ | $\Theta_\beta(1+\min(\eta,1)/\sqrt d)$ | $\sqrt d$ |
| $\beta=1$ | $\Theta(1+\sqrt{\min(\eta,1)/d})$ | $d$ |

The last column concerns $d\downarrow0$ and gives orders, without claiming an optimal numerical coefficient. At $\beta=1$ the square-root dependence on $\eta$ in the count reflects the shrinking windows near time 2.

**Theorem 2 (identifying).** If $B\ge d$, identification is possible exactly when
\[
 \eta<\rho d/2 .
 \tag{4}
\]
Three queries then suffice. At equality even the entire displayed function can be shared by two candidates with disjoint violation sets.

**Theorem 3 (certifying from the display).** In every range, $D$ is finite exactly when
\[
 2\eta<\mu .
 \tag{5}
\]
In that case at most three queries suffice. The factor 2 accounts for both the possible upward reporting error and the uncertainty remaining above the reading.

For $B>0$ and $0<d<B^2/32$, [J] §5 rules out two queries even with exact feedback. Zero errors are allowed here, so every three-query upper bound in this regime is exact. At the other extreme, $B\le d$ gives $H=2$ and, under (5), $D=2$ by the common probe at the end of §6. This includes the known right knot at $B=0$. All the bounds above also hold if the class is restricted to $Q=Q_*$.

## 3. What one noisy reading on the right reveals

**The two cases.** By the left jump bound either $\ell\ge\rho+(1-a)\varepsilon$ (upper) or $\ell\le\rho-(1-a)\varepsilon$ (lower). Since $1-a\ge\rho$, the displacements have magnitude at least $d$. On $[0,1]$ the table gives
\[
 S(t)=\frac{(t-A)^2}{\rho^2}
       -2(1-t)(t-a)_+\frac{\ell-\rho}{1-a}.
 \tag{6}
\]
For upper candidates the probe
\[
 t_L=A+\frac{\rho^2d}{1+2\rho d}
\]
gives $S(t_L)\le-\mu$. Indeed for $t=A+v$ the quadratic upper bound is $(\rho^{-2}+2\varepsilon)v^2-2\rho\varepsilon v$, minimized there. Lower candidates pass throughout $[0,1]$.

For $t=1+s$, $0<s\le b$, write $x=1/s-1\ge c^2/A$. Interpolation gives $S=(1-s)^2+s q_{12}-(1-s)q_{22}$. Thus
\[
 \begin{aligned}
 P(x)&=(1+x)^2S(1+s)\\
 &=x^2+(\ell-Q/b)x+(1-\ell)c^2/A\\
 &=(x-c)^2-(\rho-\ell)(x-c^2/A)-(Q-Q_*)x/b .
 \end{aligned}
 \tag{7}
\]
These are [J] (6)–(8). In the lower case $P(c)<0$, $P(c^2/A)=r(1-Q)/b^2>0$ and $P(1)=1-Q/b+\ell+(1-\ell)c^2/A>0$. Its roots $l,z$ satisfy $c^2/A<l<c<z<1$. Every $x\in(l,z)$ therefore gives a true negative sample on the correct piece, even with $b$ hidden.

**Lemma 4 (a scalar observation and a safe probe).** In the lower case let
\[
 n=l+z,\quad w=z-l,\quad p=1-P(1)=1-4S(3/2),\quad
 k(x)=2x-x^2.
\]
Then
\[
 d+m<p<1,\quad n\le1,\quad w>d,\quad w^2\ge dn>dp .
 \tag{8}
\]
For any real $v$ define
\[
 f(v)=1-\sqrt{1-\min(3/4,\max(0,v))}.
\]
If $|v-p|\le\max\{d(1-d),\sqrt{dp}/2\}$, then $l<f(v)<z$.

*Proof.* Write $\lambda=\rho-\ell\ge d$, $\tau=(Q-Q_*)/b\ge0$ and $h_0=\lambda+\tau$. Then $n=2c+h_0=Q/b-\ell\le1$ and $lz=(1-\ell)c^2/A\le c/2$. This gives $p=n-lz>d+m$, with $p<1$ by $P(1)>0$. Also
\[
 w^2=h_0^2+4ch_0-4\lambda c^2/A
 \ \ge\ h_0^2+2ch_0=h_0 n .
\]
In particular $w>d$. The cap in $f$ places the probe in $[0,1/2]$, and $l<c<1/2$. The lower margin is $p-k(l)=w(1-l)>w/2$. When $z\le1/2$ the upper margin is $k(z)-p=w(1-z)\ge w/2$. For $z>1/2$ the upper constraint is automatic. Each required margin exceeds $\sqrt{dp}/2$.

They also exceed $d(1-d)$. This follows at once if $w\ge2d$. Otherwise put $v_0=w/d\in(1,2)$. From $z=(n+w)/2\le d(v_0^2+v_0)/2$,
\[
 \frac{w(1-z)}d\ge v_0\bigl(1-d(v_0^2+v_0)/2\bigr)>1-d .
\]
The cubic on the right is strictly concave on $[1,2]$ and has endpoint values $1-d,2-6d$. Since $k$ is increasing on $[0,1/2]$, clipping and inverting it gives the claim. $\square$

**An adaptive upper bound.** Query $t_L$ and $3/2$. Every upper candidate has negative slack at the first time. No knowledge of its sign is needed. For a lower candidate the second reading gives $\widehat p=1-4Y(3/2)$ with $|\widehat p-p|\le4\eta$. Under (3) query $1+1/(1+f(\widehat p))$. Lemma 4 proves the three-query bound.

For larger errors start with the interval
\[
 [d+m,1]\cap[\widehat p-4\eta,\widehat p+4\eta]
\]
and take its image under the square root. An empty intersection leaves no lower candidate. Otherwise cover the image by equal subintervals of length at most $\sqrt d/6$, using one for a singleton. For every midpoint $u_0$ query $1+1/(1+f(u_0^2))$. At least one midpoint satisfies $|u_0-\sqrt p|\le\sqrt d/12$, so
\[
 |u_0^2-p|\le\sqrt{dp}/6+d/144<\sqrt{dp}/2 .
\]
The image length is at most $\sqrt{d+m+8\eta}-\sqrt{d+m}$. When $\delta=2\eta$ this is at most $4T\sqrt d$ by concavity. Including the first two queries, the count is at most $3+24T$. For $\delta=B$ one can use the fixed list, as shown next.

## 4. Why small errors can force many queries

For any $c$ in the allowed range take the plus and minus witnesses of [J] Lemma 2. Use $a=A$, $Q=Q_*$, $\ell=\rho\pm d$, $u=1$ and option 1 at integers 3 through 6. Their jump norms are $\varepsilon$ and at least $(A-d)/b>\varepsilon$, respectively. All group totals and the ball hold on every closed piece. Write $S_{\pm,c}$ for the slacks. On $0\le s\le b(c)$,
\[
 S_{\pm,c}(1+s)=[1-(1+c)s]^2\ \pm d s(1-s/b(c)).
 \tag{9}
\]
On $b(c)\le s\le1$ both have slack $(A/c-1)^2(1-s)^2$. On the last four cells both have the nonnegative slacks $2v^2,2(1-v)^2,v^2,(1-2v)^2+v^2$ in local time $0\le v\le1$.

The entire violation set of the plus witness is the open left interval centered at $t_L$ with left endpoint $A$. For the minus witness the entire violation set is the right window
\[
 J(c)=\left\{1+\frac1{1+x}\,\bigg|\,
 \left|x-c-\frac d2\right|<\sqrt{dc(1-c/A)+d^2/4}\right\}.
\]
Both endpoints of each window pass for the witness defining it. The two kinds of windows are disjoint. They give $H\ge2$. By (6)–(7), meeting the left interval and every $J(c)$ suffices for all structural candidates.

**The angular calculation.** Set
\[
 \gamma=\arctan\sqrt{d/A},\qquad
 \phi(c)=\arcsin((2c/A-1)\cos\gamma),\qquad
 \psi(x)=\arcsin(2x/(A+d)-1).
\]
Use principal angles and extend $\phi$ to zero by continuity. As in [J] (10), every probe meeting a right window has $0<x<A+d$ and hits it exactly when $|\psi(x)-\phi(c)|<\gamma$. Indeed at the two boundary values of $x$ the argument of $\psi$ is $\sin(\phi(c)\pm\gamma)$, with both angles in the principal range. Thus an interval of centers of angular length $L$ containing its right endpoint requires exactly $1+\lfloor L/(2\gamma)\rfloor$ probes. A finite cover by open intervals has to overshoot the included endpoint, and equally spaced midpoints of that many subintervals suffice. This also handles one center and a missing left endpoint. The full fixed-list count is
\[
 N_{\rm list}=2+\left\lfloor\frac{\phi(C)-\phi(m)}{2\gamma}\right\rfloor .
 \tag{10}
\]
For $0\le c\le C$,
\[
 \phi'(c)=\frac1{\sqrt{A(d/4+c(1-c/A))}},\qquad
 \frac1{\sqrt{A(d+c)}}\le\phi'(c)\le\frac2{\sqrt{A(d+c)}} .
\]
Since $\tfrac12\sqrt{d/A}\le\gamma\le\sqrt{d/A}$, integration gives $N_{\rm list}\le2+4T$ when $\delta=B$.

**An indistinguishable interval of candidates.** For all permitted $c,c'$,
\[
 \|S_{-,c}-S_{-,c'}\|_\infty\le |c-c'|
 \tag{11}
\]
in the supremum norm over the entire time interval. On $0\le s\le b(c)$ the derivative with respect to $c$ is $-2s(1-s)+2(1+d/A)c s^2$, between $-1/2$ and $A+d<1$. On the other piece its absolute value is
\[
 \frac{2A(A-c)}{c^3}(1-s)^2
 \le\frac{2(A-c)c}A\le A/2,
\]
using $1-s\le1-b(c)\le c^2/A$. The formulas agree at the moving boundary, crossed at most once for fixed time. Outside $[1,2]$ the minus witness is independent of $c$. This proves (11) even without a positive lower bound on $c$.

Suppose $\delta>0$. Restrict the minus witnesses to $m\le c\le m+\delta$, omitting zero. At each time the midpoint of their infimum and supremum slacks is within $\eta$ of every such slack. This defines one common function of time for all reports, even on repeated queries. Follow the deterministic strategy with these reports and simulated passes. Every witness missed so far could have been fixed at the start. Therefore the query list on this history must hit every one of these windows. Even an exact sign bit cannot lower the bound
\[
 H\ \ge\ 1+\left\lfloor
 \frac{\phi(m+\delta)-\phi(m)}{2\gamma}
 \right\rfloor\ >\ T .
 \tag{12}
\]
The strict inequality follows by integrating the lower derivative bound. For $\delta=0$ use $H\ge2$. In particular $T\ge3$ rules out three queries, with $T=3$ at $\delta=6\sqrt{d(d+m)}+9d$.

Finally at fixed $c$ the maximum separation of the two witnesses on the left is $\rho d$ by (6), and on the right it is $bd/2$ by (9). By (11) the family of all minus witnesses together with any one plus witness has diameter at most $B+d/2$. If $2\eta$ reaches this bound, the same common report construction forces the full list (10), including its left test. This is a sufficient threshold for equality with the list count. The order statements in Theorem 1 follow from (1)–(3) by rationalizing the square-root difference for $m>0$ and using $T=\sqrt{1+\delta/d}-1$ for $m=0$. $\square$

## 5. Identifying a negative sample without a sign bit

*Proof of Theorem 2.* First sample $t_C=(1+A)/2$. Relative to the square in (6), every upper slack is at most $-\rho d/2$ and every lower slack is at least $\rho d/2$, since
\[
 2(1-t_C)(t_C-a)\varepsilon\ge\varepsilon\rho^2/2=\rho d/2.
\]
For $\eta<\rho d/2$ comparison of the reading with the square identifies the case. In the upper case query and return $t_L$. In the lower case query $3/2$ and return the final time from Lemma 4. This is valid because $4\eta<2\rho d<d(1-d)$. The chosen time must actually be queried. Its own display need not certify negativity.

For the converse suppose $B\ge d$. Compare the minus witness at $c=C-d$ and the plus witness at $c=C$. Both values are positive and allowed. We claim the exact separation
\[
 \|S_{+,C}-S_{-,C-d}\|_\infty=\rho d .
 \tag{13}
\]
Their left difference has this magnitude at $t_C$ by (6) and is nowhere larger on the left. The two right knots have been shifted to cancel the coefficient of $x$ in the difference of the monic quadratics (7).

To control the whole time interval, let $v$ run from $C-d$ to $C$, use $c=v$ and replace $\pm d$ in (9) by $\xi(v)=2(v-C)+d$. These intermediate formulas serve only to compare the endpoints. They need not meet the jump requirement. For fixed $s$ on the first right piece, the derivative of the slack along this comparison is
\[
 2s^2v\left(1-\frac vA-\frac{\xi(v)}A\right).
\]
Its absolute value is at most $A/2+d<\rho$ because $2v(1-v/A)\le A/2$, $2v/A\le1$ and $d\le\rho/4$. On the second right piece the derivative bound is $A/2$ as in (11). The slack is continuous through the change of formula since $s(1-s/b(v))=0$ at the join. This proves (13), including the time between the two right knots. In particular, the separation forced at $t_C$ is attained in the supremum norm over all times.

If $2\eta\ge\rho d$, the pointwise average of these two slack functions is a possible complete display for either fixed candidate. Their violation sets are disjoint. No single queried time can be returned correctly for both, even with this entire function available. This proves the strict threshold. $\square$

**Small or zero parameter range.** For $0<B<d$ the same sufficient condition (4) holds. At $2\eta\ge b_*d/2$ the two witnesses at $b=b_*$ already prevent identification, since $b_*/2>\rho$. We do not determine the threshold in between for these narrow ranges. At $B=0$, $b=b_*$ and $Q=b_*$ are known. On the first right piece the coefficient of $\ell$ in the slack is $s(1-s/b_*)$. At $s=b_*/2$ comparison with the value for $\ell=\rho$ separates the cases when $\eta<b_*d/4$. A second query in the corresponding witness window then identifies a violation. Thus $I=2$ below this threshold and $I=\infty$ at and above it.

## 6. Certifying negativity from one reading

*Proof of Theorem 3.* For the plus witness the entire slack is at least $-\mu$, with equality at $t_L$. If $2\eta\ge\mu$, the allowed display $Y=S+\eta$ gives $Y+\eta\ge0$ everywhere.

Conversely let $2\eta<\mu$. Query $t_L$. Every upper candidate gives $Y+\eta\le-\mu+2\eta<0$. If there is no such certificate we are in the lower case. Query $3/2$ and use the final probe from §3. We show that even the noisy choice gives a true slack strictly below $-\mu$ in this case.

Let $M=n/2$, $x_0=f(p)$ and $x=f(\widehat p)$. The clipped map $f$ is 1-Lipschitz. We have
\[
 0\le x_0-M\le w^2/4,\qquad
 |x-M|\le w^2/4+4\eta<w^2/4+2\mu .
 \tag{14}
\]
In fact $1-p=(1-M)^2-w^2/4$. If $1-p\ge1/4$, rationalize $1-M-\sqrt{1-p}$ and use $1-M+\sqrt{1-p}\ge1$. Otherwise $x_0=1/2$ and $(1/2-M)(3/2-M)<w^2/4$, with $M\le1/2$.

We use $\rho^2<7/40$, $d<1/9$ and $d<w<1$.

* If $w\ge8d/5$, then $|x-M|/w<1/4+7d/20<3/10$. Since $x\le1/2$,
\[
 \frac{w^2/4-(x-M)^2}{(1+x)^2}
 >\frac{(1/4-9/100)(8/5)^2}{(3/2)^2}d^2>\frac7{40}d^2 .
\]
* If $w<8d/5$, then $|x-M|/w<(2/5+7/20)d<1/12$. By (8), $M\le w^2/(2d)<32d/25$, so $x<(32/25+2/15)d<1/6$. Hence
\[
 \frac{w^2/4-(x-M)^2}{(1+x)^2}
 >\frac{1/4-1/144}{(7/6)^2}d^2>\frac7{40}d^2 .
\]

Both estimates put $x$ strictly between the roots. Thus (7) applies to the actual piece, and the expression bounded below is the negative of the true slack at the final time. It exceeds $\mu$, so $Y+\eta<0$. This proves the bound without assuming a positive right gap uniform over candidates.

**A short range including a known knot.** When $B\le d$, take the same right probe $x=C$ for every lower candidate. It lies strictly above $c^2/A$, and (7) gives
\[
 -S\left(1+\frac1{1+C}\right)
 \ge \frac{d(C/2-d)}{(1+C)^2}>\frac7{40}d^2>\mu .
\]
Indeed $(C-c)^2\le d^2$, $C-c^2/A\ge C/2$, $C/2>7/48$, $1+C<13/10$ and $d<1/9$. Together with $t_L$ this gives $H=2$, and $D=2$ under (5). The classifier at $t_C$ followed by the appropriate probe also gives $I=2$ under (4) throughout this short range. $\square$

## 7. Scope and arithmetic checks

For a fixed $b_*<\beta<1$, taking $\eta=d^{3/4}$ gives $H=3$ for all sufficiently small $d$, but a strategy without the sign bit cannot identify a negative sample even with arbitrarily many readings. Taking $\eta=d^{3/2}$ instead gives $I=3$ and $D=\infty$ for small $d$. The latter separation also holds at $\beta=1$. At that endpoint the first choice gives $H=\Theta(d^{-1/8})$.

The rounding tolerance in [J] §5 concerns placement of a probe computed from exact data. Here the error occurs before the choice of the probe. In (12) even infinitely precise time placement leaves a whole interval of hidden knots compatible with a common display. In (13) a shift of the right knot conceals which side fails. The tests approaching time 2 in [V] §7 concern a different prescription. We keep $q_{12}(1+b)=1-b$ and require a positive slope jump at both extra knots. These results concern absolute adversarial errors, deterministic strategies and this finite-dimensional family. They do not specify a stochastic noise law, a particular quantizer or the bit complexity of time placement.

**Arithmetic checks by a second route.** We reconstructed the masses and the interpolated cost table directly in $\mathbb Q(\sqrt2)$, taking dot products before extracting the polynomial coefficients. We used $c=jA/16$ for $1\le j\le8$, $\varepsilon\in\{1/4,1/16,1/256\}$, $a\in\{A/2,1/2,A\}$, both endpoints and the midpoint of the allowed $Q$ range, and $\ell\in\{0,\rho-(1-a)\varepsilon,\rho+(1-a)\varepsilon,1\}$. We set $u=1$ and took option 1 at integers 3 through 6. We counted indexed choices even when masses coincided. Of 864 choices, 90 failed the right jump condition. We checked the separating reading at $t_C$ on the 774 retained choices and the left depth bound on the 342 upper choices.

For each of the 432 lower choices we recovered $P$ from direct evaluations at $x=1,2,3$. We checked both extreme errors in $\widehat p$ for absolute bounds $d(1-d)$, $2\rho d$ and $2\mu$, giving 2,592 final probe checks. We verified the correct piece and strict negativity in all cases, and depth greater than $\mu$ for the last bound. Here $2\rho d$ bounds the error in $\widehat p$ for the right probe only. The classifier itself can be ambiguous at equality in (4). For $c=d(j^2-1)\le C$, integers $2\le j\le12$, the same three choices of $\varepsilon$, $a=A$, $\ell=\rho-d$ and the two $Q$ endpoints, we checked 52 more probes at errors $\pm jd/2$ in $\widehat p$, corresponding to $m=c$ in the square-root term of (3). After clipping, signs at $x=1-\sqrt z$ were decided by comparing elements of $\mathbb Q(\sqrt2)$, squaring only opposite-sign terms in expressions of the form $U+V\sqrt z$.

We computed the extrema on every closed piece for 48 signed witnesses on the first grid. To check (13) independently we also took 24 pairs with $c_+=d+(C-d)j/8$, $c_-=c_+-d$, $1\le j\le8$, for the three values of $\varepsilon$. Here the subscripts denote the plus and minus witnesses. We formed their slack difference on the union of the two grids and evaluated the endpoints and any interior quadratic vertices. The maximum absolute difference was $\rho d$ in each pair, including the pairs with $c_+=C$. For the short-range probe in §6 we also checked the depth bound directly on 54 indexed choices with $c=C-jd/8$ for $0\le j\le8$, the three jump bounds, both $Q$ endpoints, $a=A$ and $\ell=\rho-d$. These finite checks supplement the proofs.

### Versions used

- [J] [*Finite budget tests for moving knots with a minimum slope jump*](03-six-cell-slope-jump-bounds-and-finite-budget-tests.md), §§1–5, 7. Theorem 1, Lemma 2, (6)–(11) and the exact-feedback lower bound. SHA-256 db5b03ebd7c350b0a1ba155468f5e266a995750037138ea32cb57a192f93218e

- [F] [*When two budget tests suffice and when every finite test misses a lost knot*](03-six-cell-finite-time-certificates-and-genuine-knots.md), §2. Underlying LP and correction ceiling at $\theta=2$. SHA-256 a3e16d14226ed02501088cf75c3d8ba4371dc667f4485b7cbbbf8bb3f720f7d2

- [B] [*When the supremum is unattained as the right extra knot moves in a six-cell LP*](03-unattained-supremum-as-the-right-knot-moves.md), §§1, 4–5. Boundary mass at $X_*=\rho/2$. SHA-256 14e150082561895d549e2ef1458cbb46527229250aa4f1efb2bd82f798f49812

- [V] [*Localizing budget violations near time 2 in a six-cell LP*](03-localizing-budget-violations-near-time-two.md), §§2, 7. Option data and the distinct two-test example. SHA-256 262bf65378a75b15b85b21aad4003826f9a797e076596e93d7f79fb6de65b4d7
