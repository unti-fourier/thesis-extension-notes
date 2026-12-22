# Pointwise feasibility and shared knot values in a six-cell LP family

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

**Scope and result.** We retain group 2 of the seven-cell example and remove only group 3. Joining the original groups 2 and 4 replaces the cells $[2,3]$ and $[3,4]$ by a single cell. We vary only the five values that govern this connection. In this family, pointwise feasibility at every time is equivalent to the existence of a continuous correction. On the prescribed six-cell grid, a correction with real knot values exists if and only if one with rational knot values exists. The two tests can give different answers.

## 1. Continuous data for the new connection

Relabel the original groups $0,1,2,4,5,6,7$ as $0,\ldots,6$ in that order. The prescribed knots are the integers in $[0,6]$. Let $\lambda_j$ be the continuous function that takes the value one at knot $j$ and zero at all other knots and is affine on each closed cell. Write $q_{jk}$ for the mass of each option, with the group index first. Add one variable $d_j$ per group and one variable $h$ for the whole system. All variables are nonnegative. The following equations have a fixed rational coefficient matrix.

$$
\sum_k q_{jk}+d_j=\lambda_j(t)\quad(0\le j\le6),\qquad h-\sum_{j=0}^6d_j=1 .
$$

There are 13 options, 21 variables in all and 8 equations. Each triple in the table gives the values of $g_{jk}$ at knots $j-1,j,j+1$. Ignore entries outside the interval, set the values at all remaining knots to zero and interpolate affinely on each closed cell.

| New group | Option 1 | Option 2 | Option 3 |
| --- | --- | --- | --- |
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,\beta_1)$ | $(-2,0,\beta_2)$ | |
| 3 | $(\gamma_1,2,-1)$ | $(\gamma_2,3,-2)$ | $(\gamma_3,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

The five parameters $\beta_1,\beta_2,\gamma_1,\gamma_2,\gamma_3$ are rational, each at most 3. We also require $\gamma_1\le\max(\gamma_2,\gamma_3)$. This last condition lets us choose affine minimizers inside the ball on the integer grid without further subdivision.

The unit cost of $q_{jk}$ is $4-g_{jk}(t)$ and the cost coefficients of $d_j,h$ are zero. We minimize the total cost. The right-hand side and the cost vector are continuous across the knots and affine with rational coefficients on each closed cell. The full LP has minimum zero, attained on each cell by the affine branch $q=0,\ d_j=\lambda_j(t),\ h=2$. Impose the closed unit ball of $\ell^\infty$ centred at zero and set the cost ceiling at the full minimum plus 4. A feasible point lies in the ball exactly when $d_j=0$ for every group and $h=1$. The last equation gives necessity, and the converse follows from $q_{jk}\le\lambda_j(t)\le1$. Inside the ball we have $\sum_{j,k}q_{jk}=1$, so the budget slack, defined as the ceiling minus the cost, is $\sum_{j,k}g_{jk}(t)q_{jk}$.

## 2. Shared knot values and the budget on closed cells

An admissible point satisfies the equations, nonnegativity, the ball constraint and the cost ceiling. Pointwise feasibility asks for such a point at every time, with no consistency requirement between times. At a knot, any probability vector on the corresponding group meets the budget because all middle entries of its triples are nonnegative. A continuous correction chooses admissible points continuously and may bend inside a cell. On the prescribed grid we require a single value at each knot, shared by adjacent cells, and affine interpolation across each entire closed cell. Rationality means that every coordinate at all seven knots, including both endpoints, is rational.

For groups 1, 4 and 5, respectively, take $z=a,b',a'$ and write the corresponding probability vector as $(2-z,z-1)$ with $1\le z\le2$. For groups 2 and 3 write

$$
\mu_2=(1-u,u),\qquad \mu_3=(1-v-f,v,f),\qquad
0\le u,v\le1,\quad 0\le f\le1-v .
$$

Number the cells by their left endpoints. On cell $i$ put $s=t-i$. The chord between the two knot values assigns masses $1-s,s$ to the left and right groups, respectively. It preserves nonnegativity, the equations and the ball constraint. Its budget slack is $A_i(1-s)^2+H_i s(1-s)+A_{i+1}s^2$. Each endpoint coefficient $A$ is the mean of the middle entries in its group, weighted by the chosen probability vector. The coefficient $H_i$ is the sum of two means, one for the right entries in the left group and one for the left entries in the right group. This gives the following table.

| $i$ | $A_i$ | $H_i$ | $A_{i+1}$ |
| --- | --- | --- | --- |
| 0 | $2$ | $-2a$ | $1$ |
| 1 | $1$ | $a-1-u$ | $0$ |
| 2 | $0$ | $H$ | $2+v+f$ |
| 3 | $2+v+f$ | $b'-1-v$ | $0$ |
| 4 | $0$ | $a'-b'$ | $1$ |
| 5 | $1$ | $-2a'$ | $2$ |

$$
H=(1-u)\beta_1+u\beta_2+(1-v-f)\gamma_1+v\gamma_2+f\gamma_3 .
$$

The budget holds on the entire closed cell exactly when $H_i+2\sqrt{A_i A_{i+1}}\ge0$. Subtracting $(\sqrt{A_i}(1-s)-\sqrt{A_{i+1}}s)^2$ from the slack leaves the left-hand side of this inequality multiplied by $s(1-s)$. If both endpoint slacks are positive, necessity follows at the interior point where the square vanishes. If one endpoint slack is zero, necessity follows by considering points arbitrarily close to that endpoint. Thus, subject to the probability constraints, the chords with shared knot values meet the budget on all six closed cells if and only if

$$
1+u\le a\le\sqrt2,\qquad 1+v\le b'\le a'\le\sqrt2,\qquad H\ge0. \tag{1}
$$

The central test in the seven-cell example involved a square root. Here the new connection gives a linear inequality because the original group 2 has zero slack. In the notation of the other six-cell family cited in §6, deleting the original group 2 gives endpoint slacks $1,x-1$ on the connecting cell. In the present family both cells incident to the original group 2 have zero slack at that knot.

## 3. Two tests from one affine function

Put $\gamma_*=\max(\gamma_1,\gamma_3)$ and $z_+=\max(z,0)$. For $0\le r\le1$ define

$$
C=\beta_1+\gamma_*,\qquad L=(\beta_2-\beta_1)_++(\gamma_2-\gamma_*)_+,\qquad
M(r)=C+Lr .
$$

Under the bounds $0\le u,v\le r$, this is the maximum of $H$ subject to the probability constraints. Indeed, for fixed $v$, assign all the remaining mass $1-v$ of group 3 to the option with the larger of $\gamma_1,\gamma_3$, choosing option 1 in a tie. Then choose $u,v$ independently, setting each to $r$ if its coefficient is positive and to zero otherwise. For rational $r$ this gives a rational maximizer.

**Prescribed grid.** Let $\rho=\sqrt2-1$. By (1), a real correction on this grid exists if and only if $M(\rho)\ge0$. For sufficiency, use the maximizer at this bound and put $a=1+u,\ b'=a'=1+v$. Now assume $M(\rho)\ge0$. If $C\ge0$, take $r=0$. If $C<0$, then $L>0$ and we can take $r=-C/L$. In the latter case the chosen number is rational and satisfies $0<r\le\rho$, hence $r<\rho$. In both cases $M(r)\ge0$, so the same construction gives rational values at every knot. At the boundary $M(\rho)=0$, rationality of the coefficients and irrationality of $\rho$ force $C=L=0$, already covered by the choice $r=0$.

**Pointwise feasibility.** On cells $0,1,3,4,5$ take the respective pairs of options $(1,1),(2,1),(3,2),(1,2),(1,1)$, listed from left group to right group. Within each group the chosen option maximizes $g$ at both ends of the cell. The equations fix both group masses at each time. Affine interpolation therefore gives a minimizing branch inside the ball on each cell. In the same order, the slack coefficients are

$$
(2,-2,1),\quad(1,1,0),\quad(3,1,0),\quad(0,1,1),\quad(1,-2,2)
$$

All five triples pass the closed-cell test. On cell 2 take an option maximizing $\beta$ in group 2 and an option maximizing $\gamma$ among options 2 and 3 in group 3. By the assumption in §1 each choice maximizes the corresponding function at both ends. The slack of the minimizing branch inside the ball is exactly

$$
s(1-s) M(1)+3s^2,\qquad M(1)=\max(\beta_1,\beta_2)+\max(\gamma_1,\gamma_2,\gamma_3).
$$

Hence an admissible point exists at every time if and only if $M(1)\ge0$. If $M(1)<0$, all knots are feasible individually, yet even the minimum inside the ball exceeds the budget on the part of cell 2 where $0<s<-M(1)/(3-M(1))$. These minimizing branches establish the pointwise test. Their choices at a shared knot need not agree.

## 4. Constructing a continuous correction

Suppose $M(1)\ge0$. At the maximizer from §3 with $r=1$, each of $u,v$ is either zero or one. Set $a=a'=1,\ b'=1+v$. On cells $0,2,3,5$ use the chords between the chosen knot values. In particular, $H=M(1)$ on cell 2 and $H_3=0$ on cell 3. We can handle cells 1 and 4 with a single formula by orienting their local time as follows.

| Cell | Local time $\sigma$ | Group of mass $1-\sigma$ | Group of mass $\sigma$ | $\xi$ |
| --- | --- | --- | --- | --- |
| 1 | $t-1$ | 1 | 2 | $u$ |
| 4 | $5-t$ | 5 | 4 | $v$ |

In the group order given in the table, the four entries of $g$ are $(1,1+\sigma,-(1-\sigma),-2(1-\sigma))$ on both cells. If $\xi=0$, the chord using only option 1 in each group has slack $(1-\sigma)^2$. If $\xi=1$, assign the four masses

$$
\begin{cases}
(1-2\sigma,\sigma,0,\sigma),&0\le\sigma\le1/2,\\
(0,1-\sigma,0,\sigma),&1/2\le\sigma\le1
\end{cases}
$$

The formulas agree at the midpoint. They preserve both group totals and nonnegativity and give the chosen values at both endpoints. All other groups have zero mass on these cells. Set $d_j=0,\ h=1$ throughout the interval. On the first and second halves in local time the respective slacks are

$$
1-3\sigma+3\sigma^2=3(\sigma-1/2)^2+1/4,\qquad (1-\sigma)^2 .
$$

These paths join continuously at every knot. Use the midpoints $3/2,\ 9/2$ of cells 1 and 4, respectively, as extra knots exactly on the cells where $\xi=1$. All knot times and all coordinates of the knot values are rational, including those at the extra knots. Conversely, any continuous correction gives pointwise feasibility at every time.

Since the slope $L$ is nonnegative, the tests yield three cases.

| Condition | Feasible at every time | Continuous correction | Real correction on the fixed grid | Rational correction on the fixed grid |
| --- | --- | --- | --- | --- |
| $M(1)<0$ | No | No | No | No |
| $M(\rho)<0\le M(1)$ | Yes | Yes | No | No |
| $M(\rho)\ge0$ | Yes | Yes | Yes | Yes |

## 5. When the two tests differ

Retaining the original triples in the direct connection gives $\beta=(1,2),\ \gamma=(-1,-1,-4)$. Then $M(r)=r$, and choosing option 1 at every knot gives a rational correction on the prescribed grid.

For the same connection, fix $\beta=(1,2)$ and set $\gamma=(-\theta,-\theta,-\theta-3)$ for rational $\theta\ge1$. Then $M(r)=1-\theta+r$. Pointwise feasibility at every time and the existence of a continuous correction are each equivalent to $\theta\le2$. A correction on the prescribed six-cell grid, whether real or rational, exists if and only if $\theta\le\sqrt2$. For example, at $\theta=3/2$, condition (1) would require both $u\ge1/2$ and $u\le\sqrt2-1$, so even a real correction on the prescribed grid is impossible. Taking $u=1,\ v=f=0$ in §4 gives a rational continuous piecewise affine correction with just one extra knot at time $3/2$. The same construction works at $\theta=2$.

This result applies only to the family obtained by removing the original group 3 and varying the five entries specified in the table. It leaves open whether other six-cell systems can force irrational knot values. We make no claim about the minimum number of cells or variables.

## 6. Related notes and arithmetic checks

- *Irrational knot values for LP corrections with continuous rational data*, §§2–4, gives the seven-cell data and the conditions on shared knot values.
- *Rational knot values in a six-cell family of continuous LP corrections*, §§1–2, is used only for comparison with the family that omits the original group 2.

After removing the original group 3 from the seven-cell table, we checked the slack coefficients on all six cells for all 48 pure choices of knot values. For the five parameters we tested the origin, each unit vector and the direct connection. We also checked by exact arithmetic all 2,375 admissible tuples in §1 with integer entries in $-2,\ldots,2$. Of these, 1,882 admit a rational correction on the prescribed grid, 335 admit a continuous correction but no real correction on that grid, and 158 fail pointwise feasibility at some time. We also checked the agreement of the two interpolation formulas at the midpoint and compared the slack polynomials coefficient by coefficient. These finite checks supplement the proofs in §§2–4.
