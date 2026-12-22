# Localizing budget violations near time 2 in a six-cell LP

*Work in progress. The mathematical argument has passed an independent written check. This translation incorporates the corrections to the Japanese draft. The English text has been independently checked, and the requested correction to the overview has been incorporated. The note has not been peer reviewed. The results have not been verified in Lean. Priority is unconfirmed.*

## 1. Feasibility at all times and the quantity studied here

In the second six-cell family of [A], fix $\theta=2,\ a=1/2$. Allow $b$ to vary as in [B] and prescribe the following masses.
\[
0<b<1,\quad r=1-b,\quad q_{12}(1/2)=X,\quad
q_{12}(1+b)=Z=rw,\quad q_{22}(1+b)=Q,\quad 0<w<1.
\]
Here $Z,Q$ are masses and $w$ is the fraction of group 1 assigned to its second option. Put $\delta=1-w$. We prescribe $Z$ only at the right extra knot. Interpolate affinely between consecutive times in $0,1/2,1,1+b,2,3,4,5,6$, with adjacent pieces sharing every coordinate at their common knot. We may choose the values at all integer knots. Both extra knots must be genuine, meaning that the decision vector has different left and right slopes at each of them.

**Feasibility at all times.** For every pair $X,Q$, the set of shared values $\ell=q_{12}(1)$ that allow the budget to hold on every closed piece is empty. Even when $Q$ is free, [R] §4 requires $w\ge\theta-1$. This known necessary condition rules out every interior prescription $0<Z<1-b$ before we impose the two changes of slope. In [B], where $w=1$, a nonempty set can instead have an unattained supremum.

**Location of the violations.** With the budget unchanged, how small a neighborhood of time 2 can contain all violations? Call a path a *candidate* if it satisfies nonnegativity, the equations, the ball constraint and the prescribed values, shares the knot values, interpolates affinely on each piece and has both genuine extra knots. For a candidate with budget slack $S$, define its violation radius by
\[
D(q)=\sup\bigl(\{\,|t-2|:t\in[0,6],\ S(t)<0\,\}\cup\{0\}\bigr)
\]
This is the supremum of the distances of violation times from time 2, with value zero if there are no violations. It measures time and disregards the amount of the cost overrun. Section 3 gives the exact range of two shared values under $D(q)\le s<r$. Section 4 finds the minimum over real knot values under its stated hypotheses, including cases where the minimum equals $r$, and determines when rational knot values attain it. Section 5 treats the remaining prescriptions compatible with the group totals. Section 6 studies small changes from the endpoint prescription. The rational example in §7 shows the limits of any fixed finite set of test times and how two times chosen for each perturbation detect infeasibility.

## 2. Computing the slack on all eight pieces

For each group $j=0,\ldots,6$, write $q_{jk}$ for the mass assigned to option $k$. The auxiliary variables are $d_j,h$. All variables are nonnegative and satisfy
\[
\sum_kq_{jk}+d_j=\lambda_j(t)=\max(0,1-|t-j|),\qquad
h-\sum_jd_j=1,\qquad \|(q,d,h)\|_\infty\le1.
\]
These constraints force $h=1,d_j=0$. Conversely, any nonnegative allocation of $\lambda_j$ within each group works with these auxiliary values. The group totals are affine on each piece, so it suffices to check the allocations at the knots. The table from [B] §2 gives the values of $g_{jk}$ at times $j-1,j,j+1$, in that order. Ignore entries outside the interval, assign zero at all other integer knots and interpolate affinely between successive integers.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

The unit cost of $q_{jk}$ is $4-g_{jk}$ and the auxiliary variables have zero cost. Before we impose the ball constraint, all unit costs are nonnegative and $q=0,d=\lambda,h=2$ attains the minimum of zero. Inside the ball the total mass is 1, so the cost ceiling of 4 gives slack $S=g\cdot q$.

At each interior knot the following list gives the masses that can be nonzero, in order of group and option. At each endpoint of the full interval the sole available option receives mass 1.
\[
\begin{array}{c|l}
1/2 &(1/2,\ 1/2-X,\ X)\quad(\text{groups }0,1)\\
1 &(1-\ell,\ell)\\
1+b &(r-Z,Z,b-Q,Q)\quad(\text{groups }1,2)\\
2 &(1-u,u)\\
3 &(1-v-f,v,f)\\
4 &(1-\eta,\eta)\\
5 &(1-\kappa,\kappa)
\end{array}
\]
We assume $0\le X\le1/2,\ 0\le Q\le b$ throughout. Outside these bounds the prescribed masses alone prevent an allocation. The free parameters lie in $[0,1]$ and satisfy $v+f\le1$. At the left extra knot the jump in the slope of $q_{12}$, measured as the right derivative minus the left derivative, is $2(\ell-2X)$. At the right extra knot the jumps for $q_{12},q_{22}$ are $(\ell-w)/b,\ (bu-Q)/(br)$, respectively. On the adjacent pieces the group totals and these coordinates determine the remaining masses. For the two knots to be genuine, we therefore exclude exactly the cases $\ell=2X$ and $(\ell,u)=(w,Q/b)$.

On each piece let normalized time $\xi$ run from 0 on the left to 1 on the right. Write $S=A_0(1-\xi)^2+H\xi(1-\xi)+A_1\xi^2$ and put $C=r^2+bZ-rQ$. The two endpoint dot products and the cross term $g_L\cdot q_R+g_R\cdot q_L$ give the following coefficients.

| Closed piece | $A_0$ | $H$ | $A_1$ |
|---|---|---|---|
| $[0,1/2]$ | $2$ | $1-2X$ | $1/4-X$ |
| $[1/2,1]$ | $1/4-X$ | $-\ell$ | $1$ |
| $[1,1+b]$ | $1$ | $2r+b\ell-Q$ | $C$ |
| $[1+b,2]$ | $C$ | $r(w-u)$ | $0$ |
| $[2,3]$ | $0$ | $u-1-3f$ | $2+v+f$ |
| $[3,4]$ | $2+v+f$ | $\eta-v$ | $0$ |
| $[4,5]$ | $0$ | $\kappa-\eta$ | $1$ |
| $[5,6]$ | $1$ | $-2(1+\kappa)$ | $2$ |

The condition $S\ge0$ on a whole closed piece is equivalent to $A_0,A_1\ge0,\ H+2\sqrt{A_0 A_1}\ge0$. For sufficiency, subtract the square $(\sqrt{A_0}(1-\xi)-\sqrt{A_1}\xi)^2$ from the slack. For necessity, if both endpoint values are positive, evaluate at the zero of this square. If an endpoint value is zero, use the inward linear coefficient there.

In particular, requiring $S\ge0$ on both sides of time 2 gives $w\ge u\ge1+3f\ge1$. This contradicts the interior condition $w<1$. Looking only at $S(2)=0$ misses the contradiction.

## 3. The location of violations and two shared values

Fix $0\le s<r$. Then $D(q)\le s$ is equivalent to $S(t)\ge0$ at every time satisfying $|t-2|\ge s$. Indeed, negative slack at a boundary point would persist at times even farther from 2 by continuity. The first three and last three pieces must therefore meet the budget throughout. This rules out $X>1/4$ and $C<0$. In the remaining cases put
\[
E=\sqrt{1-4X},\quad m=\max\{0,(Q-2r-2\sqrt C)/b\},\quad
I=[m,E]\setminus\{2X\},\quad \rho=\sqrt2-1
\]
We allow empty intervals. By the table, the first three pieces meet the budget and the left extra knot is genuine exactly when $\ell\in I$. The last three pieces meet the budget exactly when $v\le\eta\le\kappa\le\rho$.

**Proposition.** The set of pairs $(\ell,u)$ realized by candidates satisfying $D(q)\le s$ is exactly
\[
\left(I\times
 \left[\max\{0,1-R(s)\},\ \min\{1,w+L(s)\}\right]\right)
 \setminus\{(w,Q/b)\}, \tag{1}
\]
\[
L(s)=\frac{Cs}{r(r-s)},\qquad R(s)=\frac{(2+\rho)s}{1-s}.
\]

**Proof.** Let $y$ be the distance from time 2. Reading the two middle rows of the table to the left and right of that time gives
\[
\begin{aligned}
S(2-y)&=y\big[(w-u)(1-y/r)+Cy/r^2\big] &&(0\le y\le r),\\
S(2+y)&=y\big[(u-1-3f)(1-y)+(2+v+f)y\big] &&(0\le y\le1).
\end{aligned} \tag{2}
\]
For $0<s<r$, evaluating the left expression at $y=s$ gives $u\le w+L(s)$. On the right, take $y=s$ and divide by $s(1-s)$ to obtain
\[
0\le u-1+\frac{(2+v)s}{1-s}+f\frac{4s-3}{1-s}.
\]
If $s\le3/4$, the term involving $f$ is nonpositive, and $v\le\rho$ gives $u\ge1-R(s)$. If $s>3/4$, the lower bound is negative and holds automatically. At $s=0$, divide (2) by $y$ and take the one-sided limits.

Conversely, choose a pair in (1) and take $f=0,\ v=\eta=\kappa=\rho$. Each bracket in (2) is affine in $y$ and nonnegative both at $s$ and at the corresponding outer endpoint. The budget thus holds from $s$ to each outer endpoint. The table covers the other six pieces, and (1) enforces both slope changes. This proves (1). In particular, at $s=0$ the interval for $u$ is empty.

## 4. Minimum radius and rational knot values

Throughout this section assume $0\le X\le1/4,\ C\ge0,\ I\ne\varnothing$. Since $C\ge0$ implies $Q\le r+bw$, we have $m<w$. Thus we can choose $\ell$ in $I$ different from $w$. An interval of positive length survives the removal of two points, and in the singleton case $m=E<w$. Consequently, when asking only whether any pair in (1) exists, requiring a genuine right extra knot creates no further obstruction.

**Theorem.** With real knot values the minimum $s_*$ of $D$ is as follows.
- If $C>0$, it is the unique solution of $L(s_*)+R(s_*)=\delta$ in $(0,r)$.
- If $C=0$, it is $\min\{r,\ \delta/(2+\rho+\delta)\}$.

If $s_*<r$, every candidate attaining the minimum satisfies
\[
u=w+L(s_*)=1-R(s_*),\qquad f=0,\qquad v=\eta=\kappa=\rho. \tag{3}
\]
If $b,X,Z,Q$ are rational, restricting every knot value to be rational leaves the infimum unchanged. Under that restriction the infimum is unattained if and only if $s_*<r$.

**Proof.** For $s<r$ in the range of §3, (1) is nonempty exactly when $\delta\le L(s)+R(s)$. The right side increases strictly from zero. If $C>0$, it tends to infinity as $s\uparrow r$. If $C=0$, solve $R(s)=\delta$. When this root is at least $r$, no radius $s<r$ is possible. In that case choose $\ell\in I,\ \ell\ne w$ and take $u=1,\ v=f=\eta=\kappa=0$. We have $S(2-y)=-\delta y(1-y/r)<0$ precisely in the interior of the fourth piece. The slack is nonnegative throughout all other closed pieces. This attains $D=r$.

When the root is smaller than $r$, the two endpoints of the interval for $u$ in (1) coincide at $s=s_*$. Since $R(s_*)\le\delta<1$, we have $0<s_*<1/(3+\rho)<3/4$. The test on the right at $y=s_*$ therefore excludes both $v<\rho$ and $f>0$. The inequalities $v\le\eta\le\kappa\le\rho$ from the last three pieces give (3). The construction in §3 attains the minimum. If $C>0$, both brackets in (2) vanish at $y=s_*$ and are positive at their outer endpoints. The set of violation times is exactly $(2-s_*,2)\cup(2,2+s_*)$. If $C=0,\ s_*<r$, the left bracket vanishes identically and violations occur only on the right.

For rational data we can choose a rational value satisfying $\ell\in I,\ \ell\ne w$. Even in the singleton case $E=m>0$, putting $J=Q-2r=bE+2\sqrt C>0$ gives
\[
E=(J^2+b^2 E^2-4C)/(2bJ)\in\mathbb Q
\]
The case $E=m=0$ is immediate. For an interval of positive length, use the density of the rationals. This makes the construction for $s_*=r$ rational.

If $s_*<r$, (3) precludes rational attainment. For any $s_*<s<r$, take a rational $0\le z<\rho$ sufficiently close to $\rho$ that
\[
\delta<L(s)+(2+z)s/(1-s).
\]
Replacing $R(s)$ in (1) by $(2+z)s/(1-s)$ then gives an interval of positive length for $u$, so we can choose $u$ rational. Taking $v=\eta=\kappa=z,\ f=0$ gives the same sufficiency argument as in §3. This proves the assertion about the infimum over rational knot values.

**A boundary example.** For $(b,X,Z,Q)=(3/4,1/10,1/8,5/8)$ we have $w=1/2,\ C=0,\ m=1/6$. The choice $\ell=1/3$ differs from $w$ and makes the left extra knot genuine. Here $s_*=1/(3+2\sqrt2)=3-2\sqrt2<1/4$. With $u=1/2$ and the remaining values from (3), there are no violations on the left, and on the right we have $S(2+y)=y[-1/2+(3/2+\sqrt2)y]$. Although the data are rational, no choice of entirely rational knot values attains this minimum radius.

## 5. Violations farther from time 2 and nonattainment caused by a lost change of slope

Write $D_*=\inf_q D(q)$ for the infimum over all candidates. All integer knot values remain free. First consider the cases with $0\le X\le1/4$ outside §4, namely
\[
C<0\quad\text{or}\quad (C\ge0,\ I=\varnothing)
\]
With $E=\sqrt{1-4X}$, put
\[
K(\ell)=(Q-2r-b\ell)/2,\qquad
z_*=K(E)+\sqrt{K(E)^2-C}
\]
Then
\[
\boxed{D_*=1-\frac{b}{1+z_*}}. \tag{4}
\]
Over real knot values the infimum is unattained if and only if $E=2X$, equivalently $X=\rho/2$. If the data $b,X,Z,Q$ are rational, the infimum over rational knot values is the same, and rational attainment is equivalent to rationality of $E$.

**Proof.** If $\ell>E$, the slack is negative somewhere inside the second piece, so $D(q)>1$. Suppose $\ell\le E$ and $\ell\ne2X$. On the third piece, for $0<\xi\le1,\ z=(1-\xi)/\xi$, we have
\[
S/\xi^2=z^2-2K(\ell)z+C.
\]
If $C<0$, the larger of the two roots is positive. If $C\ge0,\ I=\varnothing$, either $m>E$ or $m=E=2X>0$. In the former case $K(E)>\sqrt C$. In the latter $K(E)=\sqrt C$, but $\ell=E$ is excluded. In all cases, for each $\ell\le E$ preserving a genuine left knot, the larger root
\[
z_+(\ell)=K(\ell)+\sqrt{K(\ell)^2-C}
\]
is positive and simple. As $z$ decreases from infinity to zero, the slack on the third piece first vanishes at time $1+b/(1+z_+(\ell))$ and becomes negative immediately afterwards. The root $z_+(\ell)$ decreases strictly with $\ell$ and extends continuously to $E$ even when that endpoint is excluded. Indeed, $K\mapsto K+\sqrt{K^2-C}$ has positive derivative on the whole real line for $C<0$ and is strictly increasing on $K\ge\sqrt C$ for $C\ge0$. Thus the right side of (4) is a lower bound and belongs to $[r,1)$.

To prove sharpness, choose any $\ell\in[0,E]\setminus\{2X\}$. Take $u=1$ if $Q<b$ and $u=b$ if $Q=b$, and set $v=f=\eta=\kappa=0$. Then $bu\ne Q$, so the right knot is also genuine. The slack is nonnegative throughout the first two and the last three pieces. Every time on the fourth piece is within distance $r$ of time 2. On the fifth piece the slack is negative exactly for $0<y<(1-u)/(3-u)$, whose upper endpoint is at most $r/(2+r)<r$. Hence $D(q)=1-b/(1+z_+(\ell))$. If $\ell=E$ is allowed, it attains the bound. Otherwise, approaching $E$ from below with $\ell$ gives a sequence whose radii tend to the infimum. The excluded endpoint $E=2X$ is positive, so such an approach is possible. Strict decrease makes $\ell=E$ necessary for attainment. For rational data $X=\rho/2$ cannot occur. If $E$ is irrational, approach it from below by rational numbers. If $E$ is rational, this construction gives rational attainment.

**When the left extra knot already violates the budget.** For $1/4<X\le1/2$, let $z_0$ be the unique positive root of $2z^2+(1-2X)z+1/4-X=0$. The same substitution on the first piece gives $D_*=2-1/(2(1+z_0))>3/2$. The allocation on the first piece is fixed. The slack is negative from immediately after its first zero through the right endpoint of that piece. Choose $\ell=0$ and use the preceding choices of $u,v,f,\eta,\kappa$. Both extra knots are genuine. On the remaining pieces we have $|t-2|\le3/2$ for $1/2\le t\le3$, and the budget holds for $t\ge3$. Thus the infimum is attained. For rational data these knot values are rational.

## 6. Moving inward from the endpoint prescription

Suppose $0\le X\le1/4$ and fix a triple $(b,X,Q)$ for which [B] gives a correction meeting the budget at every time when $w=1$. Put $C_0=r(1-Q)>0$. Then $C=C_0-br\delta$. For the third piece, evaluate the inequality at $E$, the upper endpoint allowed on the left when we temporarily set aside the requirement that the left extra knot be genuine.

- If $Q-2r-2\sqrt{C_0}<bE$, then for all sufficiently small $\delta>0$ we have $C>0$ and $I\ne\varnothing$. For $E>0$ we get $m<E$. For $E=0$ we get $m=0$ and $2X>0$. The root in §4 tends to zero since $R(s_*)\le\delta$. Dividing its defining equation by $s_*$ gives
\[
\lim_{\delta\downarrow0}\frac{D_*}{\delta}
=\left(\frac{1-Q}{r}+2+\rho\right)^{-1}.
\]
- If $Q-2r-2\sqrt{C_0}=bE$, then $K(E)=\sqrt{C_0}$. Existence under the endpoint prescription implies $E\ne2X$. For every $0<\delta<1$, either $C<0$ or $m>E$. Thus (4) gives, as the perturbation tends to zero from above,
\[
D_*=1-\frac b{1+\sqrt{C_0}+\sqrt{br\delta}}
\ \longrightarrow\ 1-\frac b{1+\sqrt{C_0}}>r.
\]
The endpoint prescription itself has minimum radius zero. The positive jump comes from the interior point on the third piece where the cost was tangent to its ceiling.

For example, take $b=9/10,\ X=1/4$. For $Q=1/2$ the limiting ratio is $1/(6+\sqrt2)$. For $Q=3/5$ we have $D_*=1-3/(4+\sqrt\delta)$, which tends to $1/4$. In the latter example $\ell=0,\ u=1,\ v=f=\eta=\kappa=0$ attains the endpoint prescription. The coefficients $(1,-2/5,1/25)$ give a perfect square on the third piece, and the fourth piece has coefficients $(1/25,0,0)$.

**The first loss of attainment due to a missing change of slope.** Take $b=Q=4/5,\ X=\rho/2$, so that $E=2X=\rho$. For the endpoint prescription, $\ell=0,\ u=1,\ v=f=\eta=\kappa=0$ gives an extension meeting the budget at all times. Moving inward gives
\[
C=(1-4\delta)/25,\qquad K(E)=\rho^2/5,\qquad
\delta_0=(1-\rho^4)/4=3\sqrt2-4 .
\]
For $0<\delta<\delta_0$, we have $C>K(E)^2$ and hence $m<E$. The minimum in §4 is attained with real knot values. At $\delta=\delta_0$, we have $m=E$. The only choice that keeps the first three pieces within budget, $\ell=E$, removes the change of slope at the left extra knot. For $\delta>\delta_0$, either $m>E$ or $C<0$. Thus the infimum in (4) is unattained throughout $\delta_0\le\delta<1$. At the threshold itself, allowing $\ell=E$ would make the slack on the third piece a perfect square. For $\ell<E$ a negative interval remains between the two roots. This transition concerns attainment of the infimum of $D$. Meeting the original budget at every time is already impossible for every $\delta>0$ in the range considered.

## 7. Arbitrarily small rational changes and two test times

Fix $b=9/10,\ X=1/4,\ Q=1/2$. When $Z=r=1/10$, the choice $\ell=0,\ u=1,\ v=f=\eta=\kappa=0$ meets the budget on every closed piece. The coefficients on the third, fourth and fifth pieces are $(1,-3/10,1/20)$, $(1/20,0,0)$ and $(0,0,2)$, respectively. The other five pieces pass the test in §2. The two jumps in the slope of $q_{12}$ are $-1,-10/9$.

For each integer $N\ge4$, change only $Z$, setting it equal to $(N-1)/(10N)$. Then
\[
w=1-1/N,\qquad C=(5N-9)/(100N),\qquad E=m=0.
\]
Indeed, $4C\ge9/100$ is equivalent to $11N\ge36$. The budget on the left forces $\ell=0$, and the jump in the slope of $q_{12}$ at the right extra knot is $-10w/9\ne0$. Take $v=f=\eta=\kappa=0$ and compare the following two candidates.

| Value at time 2 | Slack on the only piece with violations | All violation times on the full interval |
|---|---|---|
| $u=1$ | $S(2-y)=y((5N+1)y-1)/N$ | $(2-1/(5N+1),2)$ |
| $u=w$ | $S(2+y)=y((2N+1)y-1)/N$ | $(2,2+1/(2N+1))$ |

Substituting into (2), we obtain $2y^2$ on the opposite side in the first row and $Cy^2/r^2$ on the opposite side in the second. For each candidate the other six pieces have nonnegative slack throughout, including their endpoints. The two violation sets are disjoint. Consequently, at any single test time at least one of these candidates passes. Moreover, for every finite set of test times fixed independently of $N$, the first candidate passes every test for all sufficiently large $N$. The slack at time 2 itself is zero.

For each $N$, however, the following two rational test times together rule out every candidate.
\[
2-y_N,\quad 2+y_N,\qquad y_N=1/(10N).
\]
Suppose the slack is nonnegative at both times. Using only $v\le1,\ f\ge0,\ y_N<3/4$ in (2), without assuming that the last three pieces meet the budget, gives
\[
1/N\le L(y_N)+3y_N/(1-y_N).
\]
Yet multiplying the right side by $N$ gives
\[
\frac{5N-9}{10N-10}+\frac{3N}{10N-1}<\frac12+\frac13<1.
\]
This contradiction proves that, for each of these perturbed data sets, the minimum number of test times needed to rule out every candidate is two. The pair of times depends on the data. We make no claim that a single finite set of tests works uniformly across all parameters.

## 8. Scope and checks

The impossibility of satisfying the budget simultaneously at all times follows from [R] §4. The setting in [T] §4 has one extra knot, [P] fixes $b=9/10,\ Z=1/10$, and [B] prescribes $Z=1-b$. The constraints on the last three pieces come from [A] §2. Here we keep the same cost ceiling and study the location of violations via (1), the infimum of the radius and its rational attainment, the effect of moving inward from the endpoint prescription and detection at two times. A candidate minimizing $D$ can still violate the budget. This optimization concerns when violations occur and leaves the amount of the overrun outside its scope. We also leave aside further subdivisions and other values of $\theta$.

As supplementary checks, we recomputed the coefficients on all eight pieces and the slope jumps at the two extra knots for 600 rational allocations using the table in [B]. For §7 we checked all closed pieces in rational arithmetic for the unperturbed example and for both candidates at each $4\le N\le100$, giving 194 perturbed candidates. We also checked the inequality for the two test times. For the boundary example in §4 we verified the root and the equality on the final piece in $\mathbb Q(\sqrt2)$. For §6 we used rational arithmetic to check the first zero on the third piece and the negative slack at the original point of contact for $Q=3/5,\ \delta=1/n^2,\ 2\le n\le100$. We also verified the identity for $\delta_0$ in $\mathbb Q(\sqrt2)$. The analytic proofs above establish the general claims.

### Reference versions and sections used

- [B] *When the supremum is unattained as the right extra knot moves in a six-cell LP*, §§1–3, 5–6. SHA-256 14e150082561895d549e2ef1458cbb46527229250aa4f1efb2bd82f798f49812
- [P] *Prescribing q₂₂ at the second extra knot can prevent a common extension in a six-cell LP*, §§1–5. SHA-256 bb18a73ee6de64b211bd87f9a53028c7318393af40a07ff491ea22d562466e85
- [A] *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2, 5. SHA-256 402dcf375e1b947898ded7210a35fdb2f3f6732b435ba2a13feabce69dab0837
- [R] *Prescribing only q₁₂ at two interior knots in the second six-cell LP family*, §§1–4. SHA-256 95405a79199e0bf31936bb206a81ca83bc3df4a48d40056c786529ebd0ccfeb3
- [T] *Prescribing the value at one extra knot in a six-cell LP correction*, §4. SHA-256 d687f2452bc2e821f9d06bf1376767e4ce16b29b2537b50f245bf511c1e24c58
