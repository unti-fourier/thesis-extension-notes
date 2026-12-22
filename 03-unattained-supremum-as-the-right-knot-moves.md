# When the supremum is unattained as the right extra knot moves in a six-cell LP

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

## 1. Setup and result

In the second six-cell LP family studied in [P], fix $\theta=2,\ a=1/2$. For each $0<b<1$, assign all of the mass of group 1 to option 2 at the right extra knot, so that $Z=q_{12}(1+b)=1-b$. We impose this allocation only at that knot. Interpolation determines the masses on the adjacent pieces. Moving the knot while holding $Z=1/10$ fixed is a separate problem.

Keep the integer knots $0,\ldots,6$ and insert exactly two extra knots at $a,1+b$. Interpolate affinely on each closed piece, with adjacent pieces sharing every coordinate at their common endpoint. We may choose the values at all integer knots subject to the constraints. Each extra knot must be genuine, meaning that the vector of decision variables has different left and right slopes there. Nonnegativity, the equations, the ball constraint and the cost ceiling must hold at every time.

Fix a real value $X=q_{12}(1/2)$. Write the set of all real values $Q=q_{22}(1+b)$ that admit an extension to the whole interval under these conditions as $\mathcal Q_b(X)$. Here $Q$ is the mass itself. Its share of the group total is $Q/b$.

**Theorem.** If $X\notin[0,1/4]$, then $\mathcal Q_b(X)=\varnothing$. For $0\le X\le1/4$, put
\[
r=1-b,\qquad E=E(X)=\sqrt{1-4X},\qquad
\rho=\sqrt2-1,\quad X_*=\rho/2,\quad b_*=\frac4{5-\rho}=\frac4{6-\sqrt2}
\]
The supremum of the admissible masses is
\[
U_b(X)=
\begin{cases}
 b & b(1-E)\le4r,\\
 bE+2\sqrt{br(1-E)} & b(1-E)>4r .
\end{cases} \tag{1}
\]
The exact feasible set is
\[
\mathcal Q_b(X)=
\begin{cases}
 {[0,U_b(X))} & X=X_*,\ b_*\le b<1,\\
 {[0,U_b(X)]} & \text{otherwise}.
\end{cases} \tag{2}
\]
Thus the pairs (*b*, *X*) for which the feasible set is nonempty and its supremum is unattained form the set $[b_*,1)\times\{X_*\}$. In a neighborhood of $9/10$ this is the graph of a single constant function. The constant is the exceptional value of $X$. The corresponding mass supremum $U_b(X_*)$ is given by (1).

## 2. The original constraints and the budget on a closed piece

We use the notation of [A], §§1–2 and 5, and [P], §2. For each group $j=0,\ldots,6$ write $q_{jk}$ for the mass assigned to option *k*. All variables, including the auxiliary variables, are nonnegative. The equations and the ball constraint are
\[
\sum_k q_{jk}+d_j=\lambda_j(t)=\max(0,1-|t-j|),\qquad
h-\sum_jd_j=1,\qquad \|(q,d,h)\|_\infty\le1 .
\]
They force $d_j=0,\ h=1$. Conversely, any nonnegative allocation of the total $\lambda_j(t)$ within each group, together with these auxiliary values, satisfies the equations and the ball constraint. The group totals are affine on each piece, so it suffices to check these conditions at both endpoints.

Each triple gives the values of $g_{jk}$ at times $j-1,j,j+1$. Ignore entries outside the interval, assign zero at all remaining integer knots and interpolate affinely between consecutive integers.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-2,2,-1)$ | $(-2,3,-2)$ | $(-5,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

The unit costs of the masses are $4-g_{jk}$. The auxiliary variables have zero cost. Before imposing the ball constraint, the minimum cost is zero because the costs are nonnegative and the choice $q=0,\ d_j=\lambda_j,\ h=2$ attains zero. Inside the ball the total mass is 1, so the slack under the cost ceiling of 4 is $S=g\cdot q$.

On each closed piece let normalized time $0\le\xi\le1$ run from the left endpoint to the right. With subscripts $L,R$ for the two endpoints, we have
\[
S=A(1-\xi)^2+H\xi(1-\xi)+C\xi^2,\qquad
(A,H,C)=(g_L\cdot q_L,\ g_L\cdot q_R+g_R\cdot q_L,\ g_R\cdot q_R).
\]
The condition $S\ge0$ on the entire piece is equivalent to
\[
A,C\ge0,\qquad H+2\sqrt{AC}\ge0. \tag{3}
\]
Indeed, after checking the endpoints, write $S$ as $(\sqrt A(1-\xi)-\sqrt C\,\xi)^2+(H+2\sqrt{AC})\xi(1-\xi)$. This proves sufficiency. For necessity when $AC>0$, evaluate at the interior point where the square vanishes. When $AC=0$, the coefficient of the inward linear term at an endpoint with zero slack is *H* and must be nonnegative.

## 3. Values at the shared knot allowed by each side

The only free parameter at time 1 is $\ell=q_{12}(1)\in[0,1]$. The masses in group 1 are $(1-\ell,\ell)$. At the two extra knots the group totals and the prescriptions give
\[
(q_{01},q_{11},q_{12})(1/2)=(1/2,1/2-X,X),\qquad
(q_{11},q_{12},q_{21},q_{22})(1+b)=(0,r,b-Q,Q).
\]
All unlisted masses vanish at the respective knots. In particular, nonnegativity requires $0\le X\le1/2,\ 0\le Q\le b$.

**The last four cells.** Write the group 2 masses at time 2 as $(1-u,u)$ and the group 3 masses at time 3 as $(1-v-f,v,f)$. The undivided cell $[2,3]$ has coefficients $(0,u-1-3f,2+v+f)$. By (3) and nonnegativity we must have $u=1,\ f=0$. Use this forced value at time 2 and put all the mass of the active group on its first option at each integer time from 3 to 6. The last four cells then have the respective coefficients
\[
(0,0,2),\quad (2,0,0),\quad (0,0,1),\quad (1,-2,2)
\]
and all four satisfy (3). No value at time 2 was prescribed in advance.

**The two pieces on the left.** On $[0,1/2]$ and $[1/2,1]$ the table gives the respective coefficients $(2,1-2X,1/4-X)$ and $(1/4-X,-\ell,1)$. By (3) we need $0\le X\le1/4$. In this range, the budget condition reduces to $\ell\le E$. The jump in the slope of $q_{12}$, defined as the right derivative minus the left derivative, is $2(\ell-2X)$. The affine group totals and this coordinate determine all the other masses. Thus the shared values giving a genuine left extra knot are exactly
\[
L_X=[0,E]\setminus\{2X\}. \tag{4}
\]

**The two pieces in the second cell.** Set $s=t-1,\ x=q_{12}(1+s),\ y=q_{22}(1+s)$. The coefficients for groups 1 and 2 are $(1,1+s,-(1-s),-2(1-s))$ and the masses are $(1-s-x,x,s-y,y)$. Hence
\[
 S(1+s)=(1-s)^2+sx-(1-s)y .
\]
On the third piece, from time 1 to the right extra knot, $0\le s\le b$. Interpolation gives $x=\ell+(r-\ell)s/b,\ y=Qs/b$. With $\xi=s/b$ the coefficients are
\[
 (A,H,C)=(1,\ 2r+b\ell-Q,\ r(1-Q)).
\]
From the right extra knot to time 2, $b\le s\le1$. Interpolation gives $x=1-s,\ y=Q+(1-Q)(s-b)/r$, so
\[
 S(1+s)=(1-Q)(1-s)^2/r\ge0 .
\]
For $0\le Q\le b$, consider the budget before testing for a change of slope at the right extra knot. By (3), a given shared value allows an extension meeting the budget throughout the right side if and only if
\[
 \ell\ge m_b(Q):=\max\left\{0,\frac{Q-2r-2\sqrt{r(1-Q)}}{b}\right\}. \tag{5}
\]
At the right extra knot the jumps in the slopes of $q_{12},q_{22}$ are $(\ell-1)/b,\ (b-Q)/(br)$, respectively. The group totals determine the remaining masses, so the vector fails to change slope precisely when $(\ell,Q)=(1,b)$. The set of shared values allowed by the right side $[1,6]$ with a genuine extra knot is therefore
\[
 R_{b,Q}=
 \begin{cases}
 {[m_b(Q),1]} & 0\le Q<b,\\
 {[m_b(b),1)} & Q=b,\\
 \varnothing & \text{otherwise}.
 \end{cases} \tag{6}
\]
The second entry in the maximum in (5) is continuous and strictly increasing in $Q$. Thus $m_b$ is nondecreasing and strictly increasing wherever it is positive. Its endpoint values are
\[
 m_b(0)=0,\qquad M_b:=m_b(b)=\max\{0,5-4/b\}<1 .
\]
In particular, if $0<b\le4/5$, then $m_b$ vanishes throughout its domain. For the right side alone, the choice $\ell=M_b$ always works. The admissible masses fill the closed interval $[0,b]$.

## 4. Which constraint determines the supremum?

Assume $0\le X\le1/4,\ 0\le Q\le b$. Since $\ell$ determines every coordinate at time 1 and we have an extension over the last four cells, a common extension exists if and only if $L_X\cap R_{b,Q}\ne\varnothing$. Temporarily dropping the requirement that the extra knots be genuine leaves the range $m_b(Q)\le\ell\le E$ for the shared value. The identity
\[
 Q-2r-2\sqrt{r(1-Q)}=b-(\sqrt{1-Q}+\sqrt r)^2
\]
and the fact that $E\ge0$ give
\[
 m_b(Q)\le E
 \quad\Longleftrightarrow\quad
 \sqrt{1-Q}+\sqrt r\ge\sqrt{b(1-E)}. \tag{7}
\]
The sum of square roots in (7) decreases strictly as $Q$ increases. At $Q=b$ it equals $2\sqrt r$. There are three cases.

* If $b(1-E)<4r$, the mass bound $Q=b$ is attainable before imposing the slope conditions. On the third piece $[1,1+b]$, setting $Q=b$ gives $H+2\sqrt{AC}=4r-b(1-\ell)$, which is positive at $\ell=E$.
* If $b(1-E)=4r$, then at $Q=b$ both the mass bound and the budget inequality on the third piece are tight. The same identity forces $\ell=E$.
* If $b(1-E)>4r$, the budget on the third piece binds first. Subtracting $\sqrt r$ from the right-hand side of the inequality in (7) gives a quantity greater than $\sqrt r$. We can therefore square without changing the condition, obtaining the supremum $1-(\sqrt{b(1-E)}-\sqrt r)^2=bE+2\sqrt{br(1-E)}<b$. At the supremum, equality holds in (7) and (3) forces $\ell=E$.

At $b(1-E)=4r$ both expressions give $b$. Thus, with $U_b(X)$ as in (1), the admissible interval before requiring genuine knots is $[0,U_b(X)]$. In the last two cases, taking $\ell=E$ at the supremum gives slack $(1-\xi-\sqrt{r(1-Q)}\,\xi)^2$ on the third piece. Since $Q\le b<1$, the zero at $\xi=1/(1+\sqrt{r(1-Q)})$ lies in the interior of this piece. The budget permits equality there.

## 5. When a genuine change of slope rules out the upper endpoint

If $m_b(Q)<E$, the open interval $(m_b(Q),E)$ contains a point distinct from $2X$. Choose that point as $\ell$. Then $\ell<1$ as well, so both knots are genuine. If $m_b(Q)=E$, the only candidate is $\ell=E\le M_b<1$. The right knot is genuine, and the slope jump on the left vanishes exactly when $E=2X$. Thus for fixed *b*, a pair (*X*, *Q*) satisfying (7) is excluded exactly when
\[
 m_b(Q)=E=2X . \tag{8}
\]
In particular, when $E=0$ we have $X=1/4$, so equality throughout the interval on which $m_b$ vanishes causes no exclusion. For example, at $b=4/5,\ X=1/4$ the mass bound and budget bind simultaneously, yet $Q=b$ is attained with $\ell=0$. At $X=0$ we have $E=1>M_b$, so even at $Q=b$ we can choose an admissible $0<\ell<1$.

The equation $E=2X$ has just one solution in $0\le X\le1/4$, namely $X=X_*=(\sqrt2-1)/2$, and then $E=\rho>0$. Since the lower bound on the right varies continuously and monotonically from zero to its maximum, a value $Q$ satisfying (8) exists precisely under the following equivalent conditions.
\[
 M_b\ge\rho\quad\Longleftrightarrow\quad b\ge b_*
\]
By continuity of $m_b$ and strict increase where it is positive, this $Q$ is unique and equals $U_b(X_*)$. Every smaller nonnegative $Q$ satisfies $m_b(Q)<\rho$ and admits an extension. Removing the upper endpoint therefore leaves the supremum unchanged.

* For $b<b_*$, even at $X=X_*$ we can attain $Q=b$. Every nonempty feasible set contains its supremum.
* At $b=b_*$, take $X=X_*$. At the mass bound $Q=b$ the only possible shared value is $\rho$, which makes the left slope jump vanish. This boundary pair belongs to the exceptional set. All other nonempty feasible sets at this parameter contain their suprema.
* For $b>b_*$, nonattainment occurs precisely at the same $X=X_*$. Now the budget fixes the upper endpoint at a value $Q<b$. The right extra knot introduces no further cases of nonattainment.

This proves (2). We have $M_{7/8}=3/7>\rho$ because $(10/7)^2>2$. Thus the interval $7/8<b<1$ is a neighborhood of $9/10$ on which the exceptional set is the graph $X=X_*$.

## 6. Specialization, checks and scope

At $b=9/10$ we have $r=1/10$, and the second entry in the maximum in (5) becomes $(10Q-2-2\sqrt{10(1-Q)})/9$. We obtain $M_b=5/9$. The condition $b(1-E)\le4r$ is equivalent to $E\ge5/9$, or $X\le14/81$. The other branch gives $(9/10)E+(3/5)\sqrt{1-E}$. This recovers (4)–(6) of [P], including the unique half-open interval. At $X=1/4$ the right side alone allows $[0,9/10]$, while the common extension allows $[0,3/5]$, with $Q=3/5$ attained.

In the notation for proportions in [T], §4, we have $w=1,\ Y=Q/b$. The problem in [T] allows just one extra knot. Here we also insert a knot on the left and use its prescribed value in (4). The construction on the right in [R], §4, is free to choose $Q=0$. Here we determine the possible shared values for each prescribed $Q$.

As a supplementary check, we used the coefficient table in [P] to recompute the endpoint dot products and slope jumps in exact rational arithmetic. We checked the formulas on 308 pairs $(X,\ell)$ on the left and 3,738 triples $(b,Q,\ell)$ on the right. We also checked the extension over the last four cells using the same table. The index $i$ in the following sets ranges over integers.
\[
\begin{aligned}
\ell&\in\{i/10:0\le i\le10\}\cup\{1/3,5/9,3/7\},\\
X&\in\{i/40:0\le i\le20\}\cup\{14/81\},\\
b&\in\{1/10,1/2,7/10,4/5,5/6,6/7,13/15,7/8,9/10,10/11,19/20,99/100\},\\
Q&\in\{bi/20:0\le i\le20\}\cup(\{3/5,18/25\}\cap[0,b]).
\end{aligned}
\]
In $\mathbb Q(\sqrt2)$ we also verified $E(X_*)^2=4X_*^2$ and $b_*(1-\rho)=4(1-b_*)$. The inequalities in §§3–5 prove the result over the full parameter range, including the boundary $b=b_*$ and the uniqueness of the exceptional *X* for each *b* where nonattainment occurs.

The knot times, prescribed masses and correction values here are real. Restricting $X$ to rational values excludes $X_*$. We do not consider taking the supremum over rational masses alone, varying $\theta$, varying $Z$ independently or subdividing the grid further.

## 7. Reference versions

- [P] *Prescribing q₂₂ at the second extra knot can prevent a common extension in a six-cell LP*, §§1–5. SHA-256 bb18a73ee6de64b211bd87f9a53028c7318393af40a07ff491ea22d562466e85
- [A] *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2, 5. SHA-256 402dcf375e1b947898ded7210a35fdb2f3f6732b435ba2a13feabce69dab0837
- [R] *Prescribing only q₁₂ at two interior knots in the second six-cell LP family*, §§1–4. SHA-256 95405a79199e0bf31936bb206a81ca83bc3df4a48d40056c786529ebd0ccfeb3
- [T] *Prescribing the value at one extra knot in a six-cell LP correction*, §4. SHA-256 d687f2452bc2e821f9d06bf1376767e4ce16b29b2537b50f245bf511c1e24c58
