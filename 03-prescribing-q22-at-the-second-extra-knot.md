# Prescribing q₂₂ at the second extra knot can prevent a common extension in a six-cell LP

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

## 1. The question and the result

In the second six-cell LP family of [A], §§1–2 and 5, and [R], §§1–2, fix

\[
\theta=2,\qquad a=\tfrac12,\qquad b=\tfrac9{10},\qquad
Z=q_{12}(1+b)=\tfrac1{10}.
\]

Keep the integer knots $0,\ldots,6$ and insert exactly two additional knots at $a,1+b$. Interpolate affinely on each closed piece. The two remaining prescribed values are
\[
X=q_{12}(a),\qquad Q=q_{22}(1+b)
\]
Here $Q$ is the mass itself. The corresponding proportion in [T], §4, is $Y=Q/b$. We may choose the values at every integer knot. Adjacent pieces must agree in every coordinate at their common endpoint. At each extra knot the vector of decision variables must have different left and right slopes.

An extension on the left alone covers $[0,1]$. An extension on the right alone covers $[1,6]$, including the last four cells. Each side may then choose its own value at time 1. A different question asks whether the data at each extra knot extend to the whole interval when that knot is the only one added.

**Result for a fixed left prescription.** Take $X=1/4$. The left side admits an extension. The three intervals below give the ranges of *Q* for an extension on the right alone, for a common extension and for separate extensions with no common value at time 1, respectively.
\[
\boxed{[0,9/10],\qquad [0,3/5],\qquad (3/5,9/10].} \tag{1}
\]
The rational value $Q=18/25$ lies in the third interval. In §5 we keep the same times and the same $\theta,Z$ and allow $X$ to vary.

## 2. Testing the budget on an entire closed piece

For each group $j=0,\ldots,6$, write $q_{jk}$ for the mass assigned to option *k*. All variables are nonnegative. We impose the equations and ball constraint
\[
\sum_k q_{jk}+d_j=\lambda_j(t)=\max(0,1-|t-j|),\qquad
h-\sum_j d_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
These constraints force $d_j=0,\ h=1$, so each group has total mass $\lambda_j(t)$. Conversely, nonnegative masses with these totals and the indicated auxiliary variables satisfy the equations and the ball constraint. Affine interpolation preserves these conditions if they hold at both endpoints of a piece. The only free parameter at time 1 is $\ell=q_{12}(1)\in[0,1]$. The group 1 masses are $(1-\ell,\ell)$.

For each coefficient $g_{jk}$ from [A], §1, the table lists its values at times $j-1,j,j+1$. Ignore entries outside the interval, set the values at all remaining integer knots to zero and interpolate affinely on each cell.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

The unit costs of the masses are $4-g_{jk}$. The auxiliary variables have zero cost. Before imposing the ball constraint, the minimum cost is zero, attained at $q=0,\ d_j=\lambda_j,\ h=2$. Inside the ball the slack under the cost ceiling of 4 is $S=g\cdot q$. We require nonnegative slack at every time. With the parameter $0\le\xi\le1$ running from the left endpoint of a piece to its right endpoint, we have
\[
S=A(1-\xi)^2+H\xi(1-\xi)+C\xi^2,\quad
(A,H,C)=(g_L\cdot q_L,\ g_L\cdot q_R+g_R\cdot q_L,\ g_R\cdot q_R).
\]
The slack is nonnegative on the entire piece if and only if
\[
A,C\ge0,\qquad H\ge-2\sqrt{AC}. \tag{2}
\]
Indeed, after checking the endpoints, write the slack as $(\sqrt A(1-\xi)-\sqrt C\,\xi)^2+(H+2\sqrt{AC})\xi(1-\xi)$. If $AC>0$, evaluating at the interior point where the square vanishes proves necessity. If an endpoint value is zero, the linear coefficient in the inward direction there must be nonnegative, which requires $H\ge0$.

## 3. Values at time 1 allowed by each side

The group totals determine the masses at the two extra knots.
\[
(q_{01},q_{11},q_{12})(1/2)=(1/2,1/2-X,X),\qquad
(q_{11},q_{12},q_{21},q_{22})(19/10)=(0,1/10,9/10-Q,Q)
\]
All unlisted masses vanish. In particular, we need $0\le X\le1/2,\ 0\le Q\le9/10$.

Write $u=q_{22}(2)$ at time 2 and let the group 3 masses at time 3 be $(1-v-f,v,f)$. The undivided cell $[2,3]$ has coefficients $(0,u-1-3f,2+v+f)$. Condition (2) forces $u=1,\ f=0$. We can then put all the mass on the first option of the active group at each integer time from 3 to 6. The last four cells have coefficients $(0,0,2),(2,0,0),(0,0,1),(1,-2,2)$, respectively, and all satisfy (2). No separate assumption fixing the value at time 2 is needed.

The table in §2 gives the coefficients on the first four pieces.

| Closed piece | $A$ | $H$ | $C$ |
|---|---|---|---|
| $[0,1/2]$ | $2$ | $1-2X$ | $1/4-X$ |
| $[1/2,1]$ | $1/4-X$ | $-\ell$ | $1$ |
| $[1,19/10]$ | $1$ | $1/5+9\ell/10-Q$ | $(1-Q)/10$ |
| $[19/10,2]$ | $(1-Q)/10$ | $0$ | $0$ |

**Left side.** We need $0\le X\le1/4$. In this range the first piece always meets the budget, and the second meets it exactly when $\ell\le E=\sqrt{1-4X}$. The jump in the slope of $q_{12}$, defined as the right derivative minus the left derivative, is $2(\ell-2X)$. The group totals and this coordinate determine all other masses on the left. Requiring a genuine change of slope at the left extra knot therefore gives the set
\[
L_X=[0,E]\setminus\{2X\}. \tag{3}
\]
For $X$ outside this range the set is empty.

**Right side.** For $0\le Q\le9/10$ the fourth piece always meets the budget. Applying (2) to the third piece gives
\[
\ell\ge m(Q):=\max\left\{0,\frac{10Q-2-2\sqrt{10(1-Q)}}9\right\}. \tag{4}
\]
At the second extra knot the jumps in the slopes of $q_{12},q_{22}$ are $(\ell-1)/b,\ (b-Q)/(b(1-b))$, respectively. Since the group totals are affine there, the decision vector has no change of slope precisely when both jumps vanish. Requiring a genuine change of slope gives the set
\[
R_Q=
\begin{cases}
[m(Q),1] & 0\le Q<9/10,\\
[5/9,1) & Q=9/10,\\
\varnothing & \text{otherwise}.
\end{cases} \tag{5}
\]
The function $m$ vanishes on $[0,3/5]$ and is strictly increasing on $[3/5,9/10]$, with maximum $5/9$. Thus the right side alone admits $\ell=5/9$ throughout the range.

A common extension exists if and only if $L_X\cap R_Q\ne\varnothing$. Indeed, a shared $\ell$ makes every coordinate agree at time 1, and the choices above complete the remaining cells. For $X=1/4$ we have $L_X=\{0\}$, proving (1). In particular, at $Q=3/5$ the slack on the third piece is $(1-6\xi/5)^2$. Equality at the interior zero is allowed. The two jumps in the slope of $q_{12}$ are $-1,-10/9$, both nonzero.

## 4. A rational counterexample

Take $X=1/4,\ Q=18/25$. The left side is feasible only with $\ell=0$. Its two pieces have coefficients $(2,1/2,0),(0,0,1)$. On the third piece, $t=7/4$ corresponds to $\xi=5/6$. Direct substitution gives
\[
S(7/4)=\frac{3+3\ell-5Q}{24}.
\]
With the forced value $\ell=0$, the masses at time $7/4$ in the order $(q_{11},q_{12},q_{21},q_{22})$ are $(1/6,1/12,3/20,3/5)$, giving
\[
S(7/4)=-1/40 .
\]
The values at both endpoints of this piece are already determined. Changing later knot values cannot remove the violation.

On the right alone, taking $\ell=1/3$ gives the coefficients $(1,-11/50,7/250)$ on the third piece. Since $(11/50)^2=121/2500<280/2500=4(7/250)$, the entire piece meets the budget. Use the construction in §3 for the rest of the right side. The jumps in the slope of $q_{12}$ at the extra knots in the separate left and right extensions are $-1,-20/27$, respectively. The right prescription from [T], §4, and the left prescription from [R], §6, are thus incompatible under the budget even when every integer knot value is free.

**A nontrivial interval of left choices.** Keep $Q=18/25$ and change the left prescription to $X=6/25$. Then $L_X=[0,1/5]$. For example, $\ell=1/10$ gives a left slope jump of $-19/25$. The slack on the third piece is nondecreasing in $\ell$. Even at the largest allowed value $\ell=1/5$, the coefficients are $(1,-17/50,7/250)$ and the slack at $t=62/35$ ($\xi=6/7$) is $-4/6125$. The obstruction persists when the left side allows a range of values. The same witness still works on the right alone.

## 5. Varying the left prescription at the same fixed times

Let $0\le X\le1/4$ and put $E=\sqrt{1-4X}$. When both extra knots must be genuine changes of slope, the supremum of the values of $Q$ admitting a common extension is
\[
Q_{\max}(X)=
\begin{cases}
9/10 & 0\le X\le14/81,\\
(9/10)E+(3/5)\sqrt{1-E} & 14/81<X\le1/4 .
\end{cases} \tag{6}
\]
The admissible interval is $[0,Q_{\max}(X)]$ except at $X=(\sqrt2-1)/2$, where it is $[0,Q_{\max}(X))$.

To prove this, restrict attention to $0\le Q\le9/10$ and temporarily set aside the exclusions for zero slope jumps. A common value exists exactly when $m(Q)\le E$. The condition $E\ge5/9$ is equivalent to $X\le14/81$, in which case the entire right range is available. When $E<5/9$, the second term in the maximum in (4) equals $1-(1+\sqrt{10(1-Q)})^2/9$. The condition for a common value then becomes
\[
\sqrt{10(1-Q)}\ge 3\sqrt{1-E}-1
\]
The right-hand side is positive, so squaring yields (6).

If $m(Q)<E$, the open interval $(m(Q),E)$ contains a value $\ell\ne2X$. It also satisfies $\ell<1$, so $q_{12}$ changes slope at both extra knots. If $m(Q)=E$, the only possible shared value is $\ell=E\le5/9$, and the right knot is genuine. The slope jump on the left vanishes exactly when $E=2X$. Solving gives $X=(\sqrt2-1)/2$. In this case $0<E<5/9$, so $m(Q)=E$ occurs only at the upper endpoint. At $X=1/4$ we have $E=0$ but $E\ne2X$, in agreement with the closed interval in (1).

**Rational extensions.** If $X,Q$ are rational and a common extension exists, we can choose every coordinate at every knot to be rational. When the open interval above is nonempty, choose a rational value in it, avoiding the excluded point. The case $m(Q)=E=0$ is immediate. If $m(Q)=E>0$, then $9E=10Q-2-2\sqrt{10(1-Q)}$, and $Q>3/5$ implies $10Q-2\ne0$. Squaring the equality and using the rationality of $E^2=1-4X$ shows that $\sqrt{10(1-Q)}$ is rational. Thus $\ell=E$ is rational as well. The rational choices in §3 suffice for the remaining knots.

## 6. Checks, scope and reference versions

We checked the coefficient tables in [A] and [R] at the rational parameters used here. We recomputed the coefficients from the dot products of endpoint data and checked the slacks at the violating times and the separate witnesses in both examples of §4 using exact rational arithmetic.

As a supplementary check we used $\ell\in\{i/30:0\le i\le30\}\cup\{5/9\}$, $X\in\{i/60:0\le i\le30\}\cup\{14/81\}$ and $Q\in\{i/50:0\le i\le45\}$ with integer indices. For the 1,024 pairs on the left and the 1,472 pairs on the right, we checked the coefficients on each piece and compared the decisions from (2) and the slope jumps with (3) and (5), respectively. Of the 1,472 pairs $(X,Q)$, we excluded the 690 with $X>1/4$ because they violate the budget on the left. For all 782 remaining pairs, $m(Q)\le E$ and $Q\le Q_{\max}(X)$ from (6) gave the same decision. The proof establishes the irrational exception and the necessary and sufficient conditions on the full intervals.

The results here are restricted to the values of $\theta,a,b,Z$ in §1. We make no claim about a third extra knot, other knot positions or general coefficients. The simultaneous extension theorem in [R] leaves $q_{22}$ at the second extra knot free, so the two results are compatible.

- [A] *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2, 5. SHA-256 402dcf375e1b947898ded7210a35fdb2f3f6732b435ba2a13feabce69dab0837
- [T] *Prescribing the value at one extra knot in a six-cell LP correction*, §4. SHA-256 d687f2452bc2e821f9d06bf1376767e4ce16b29b2537b50f245bf511c1e24c58
- [R] *Prescribing only q₁₂ at two interior knots in the second six-cell LP family*, §§1–4, 6–7. SHA-256 95405a79199e0bf31936bb206a81ca83bc3df4a48d40056c786529ebd0ccfeb3
