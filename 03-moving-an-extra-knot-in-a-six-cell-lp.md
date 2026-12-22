# Moving an extra knot in a six-cell LP correction

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

We use the data and notation of *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–5. We study the example in §5 of that note in the parameter range specified below. In this range a free knot value allows an extra breakpoint anywhere inside the cell to the left of the connection. Subdividing the connecting cell alone never gives a correction on the full interval. We also determine what happens when the knot must retain the old midpoint value or the proportions within each group.

## 1. Two cells and three ways to move a knot

Take $\theta\in\mathbb Q$ with $\sqrt2<\theta\le2$ and set $\beta=(1,2)$ and $\gamma=(-\theta,-\theta,-\theta-3)$. Keep all the integer knots $0,\ldots,6$. The **connecting cell** $[2,3]$ joins groups 2 and 3 in the new numbering. The extra knot at $3/2$ in §5 of the earlier note lies in the **cell to its left**, $[1,2]$. We consider only these two cells.

On each cell let $s$ denote time measured from its left endpoint and let $\tau\in(0,1)$ be the proposed local time of the extra knot. First keep the original left endpoint, midpoint and right endpoint vectors fixed. Place them at local times $0,\tau,1$, respectively, and interpolate affinely on each of the two closed pieces. We also examine two ways of changing the middle vector while keeping both endpoints fixed. One preserves the proportions within each group and adjusts the group totals to the new time. The other lets us choose the middle vector subject to the constraints on both pieces.

For a nonnegative solution of the original equations in the closed unit ball of the sup norm, we have $d_j=0,\ h=1$. The left and right groups must have total masses $(1-s,s)$. Moving the unchanged midpoint vector gives masses $(1/2,1/2)$ at the new knot, so the group equations hold only for $\tau=1/2$. On both pieces, interpolation preserves nonnegativity, membership in the ball and a total option mass of one. Even when the group equations fail, the cost ceiling of 4 minus the cost is therefore $S=\sum g_{jk}q_{jk}$. The **cost test alone** asks whether $S\ge0$ throughout the cell.

## 2. The connecting cell $[2,3]$

For $u=1,\ v=f=0$ in the earlier note, the original chord runs between two unit vectors in the option coordinates, with $q_{22}=1$ at the left endpoint and $q_{31}=1$ at the right. Moving the midpoint vector unchanged gives the following mass in the right group.

$$
w(s)=
\begin{cases}
s/(2\tau),&0\le s\le\tau,\\
1-(1-s)/(2(1-\tau)),&\tau\le s\le1 .
\end{cases}
$$

We have $q_{22}=1-w,\ q_{31}=w$. The corresponding entries of $g$ are $2s,\ 2s-\theta(1-s)$, respectively. Thus the slack is

$$
S=2s-\theta(1-s)w(s).
$$

On the left piece, $S=s[2-\theta(1-s)/(2\tau)]$. The bracket is increasing, so the slack is nonnegative on that entire piece if and only if $\tau\ge\theta/4$. On the right piece, put $z=1-s\in[0,1-\tau]$ to obtain

$$
S=2-(2+\theta)z+\theta z^2/(2(1-\tau)).
$$

The derivative with respect to $z$ is at most $-2$, so the right piece attains its minimum at the join. Hence the **cost test alone** holds exactly for $\theta/4\le\tau<1$. Enforcing the group equations leaves only $\tau=1/2$. The interpolation then follows the original chord and has no change of slope.

On this cell alone, with the same endpoints and a free knot value, we can obtain a genuine change of slope at every $\tau$. At the knot set $q_{22}=1-\tau,\ q_{32}=\tau$ and all other option masses to zero. On both pieces $q_{22}=1-s,\ q_{31}+q_{32}=s$, and the slack is

$$
(2-\theta)s(1-s)+2s^2+s q_{32}\ge0 .
$$

The coordinate $q_{32}$ vanishes at both endpoints and is positive at the knot. This proves the local claim.

### Why subdividing only the connecting cell cannot give a correction on the full interval

The obstruction persists even if we choose new values at all integer knots. Suppose that the path is a single chord on each of $[0,1]$ and $[1,2]$. For $a=1+q_{12}(1),\ u=q_{22}(2)$, the two closed-cell tests in §2 of the earlier note give $1+u\le a\le\sqrt2$. Indeed, the first cell requires $-2a+2\sqrt2\ge0$ and the second requires $a-1-u\ge0$.

At time $2+s$, group 2 contributes $s[(1-s)+q_{22}(2+s)]$ to the slack. Each entry of $g$ for group 3 is at most $-\theta(1-s)+3s$, and this group has mass $s$. Writing the argument of $S$ here in absolute time, we obtain for every continuous admissible correction

$$
0\le S(2+s)/s\le(1-\theta)(1-s)+q_{22}(2+s)+3s
\quad(0<s\le1).
$$

Continuity at time 2 and the limit from the right give $1+u\ge\theta>\sqrt2$, contradicting the upper bound from the first two cells. Thus no location in the connecting cell works for the full interval if only that cell is subdivided. The argument holds for any number of extra knots to the right of time 2 and any values assigned to them.

## 3. The cell $[1,2]$ containing the original extra knot

Fix $a=a'=b'=1,\ u=1,\ v=f=0$ as in §§4–5 of the earlier note. Here $s=t-1$, and we order the coordinates as $(q_{11},q_{12},q_{21},q_{22})$. In this order, the coefficient vector $g$ and the original values at the left endpoint, midpoint and right endpoint are

$$
g=(1,1+s,-(1-s),-2(1-s)),\qquad
P=(1,0,0,0),\quad B=(0,1/2,0,1/2),\quad T=(0,0,0,1).
$$

### 3.1. Keeping all four midpoint coordinates fixed

Placing $P,B,T$ unchanged at $0,\tau,1$ gives

$$
S(s)=
\begin{cases}
1-\dfrac{3s(1-s)}{2\tau},&0\le s\le\tau,\\[4pt]
\dfrac{(1-s)(4\tau-1-s)}{2(1-\tau)},&\tau\le s\le1 .
\end{cases}
$$

For $\tau\le1/2$ the minimum on the left piece is $(3\tau-1)/2$. For $\tau\ge1/2$ it is $1-3/(8\tau)$. Thus the left piece passes the cost test exactly when $\tau\ge1/3$. On the right piece the second factor in the numerator decreases as $s\uparrow1$, so the necessary and sufficient condition there is $\tau\ge1/2$. The **cost test alone** therefore holds exactly for $1/2\le\tau<1$. Imposing **all constraints** leaves only $\tau=1/2$. In absolute time the two sets are $[3/2,2)$ and $\{3/2\}$, respectively. The slack always vanishes at the right endpoint itself, so checking only that endpoint misses the restriction.

### 3.2. All admissible knot values for these endpoints

Keep $P,T$ fixed. The general nonnegative option vector at the knot satisfying the group equations is

$$
B_\tau(x,y)=(1-\tau-x,x,\tau-y,y),\qquad 0\le x\le1-\tau,\quad 0\le y\le\tau
$$

With these group totals, both affine pieces satisfy the equations, the ball constraint and nonnegativity. The budget holds throughout the closed cell if and only if

$$
\boxed{x=1-\tau,\qquad 0\le y\le\min\{\tau,\,2\sqrt{\tau(1-\tau)}\}.}
$$

To prove this, use the group equations to write $S=(1-s)^2+s q_{12}-(1-s)q_{22}$. On the right piece, $q_{12}=x(1-s)/(1-\tau)$ and $q_{22}\to1$ as time approaches the right endpoint. Hence

$$
\lim_{s\uparrow1}\frac{S}{1-s}=\frac{x}{1-\tau}-1.
$$

This limit must be nonnegative. Together with the bound on the mass assigned to the second option in group 1, this forces $x=1-\tau$. The right piece then satisfies $S=(1-s)(1-q_{22})\ge(1-s)^2$. On the left piece we have $q_{12}=(1-\tau)s/\tau,\ q_{22}=ys/\tau$. Set $z=s/(1-s)$ and divide the slack by $(1-s)^2$ to get

$$
\frac{S}{(1-s)^2}=1-\frac{y}{\tau}z+\frac{1-\tau}{\tau}z^2,\qquad
0\le z\le\frac{\tau}{1-\tau}.
$$

The vertex $z=y/[2(1-\tau)]$ lies in this closed interval because $0\le y\le\tau$. The minimum of the ratio is $1-y^2/[4\tau(1-\tau)]$. This proves both directions of the boxed criterion.

- **Preserving the proportions within each group.** Put all the mass of each group on its second option, giving $B_\tau=(0,1-\tau,0,\tau)$. The group totals now vary with the knot time. The condition becomes $\tau^2\le4\tau(1-\tau)$, or equivalently $0<\tau\le4/5$. In absolute time the range is $(1,9/5]$. At the boundary $\tau=4/5$, the slack vanishes on the left piece at $s=2/3$.
- **Choosing the knot value freely.** Setting $y=0$ gives $B_\tau=(0,1-\tau,\tau,0)$ and works for every $0<\tau<1$. Since $q_{12}$ vanishes at both endpoints and is positive at the knot, there is a genuine change of slope. The range in absolute time is $(1,2)$. For every rational knot time in this interval, this choice gives a rational knot value.

Both constructions preserve the original endpoints. On the remaining cells $0,2,3,4,5$, the slack coefficients $(A_i,H_i,A_{i+1})$ of the original chords are, in order,

$$
(2,-2,1),\quad(0,2-\theta,2),\quad(2,0,0),\quad(0,0,1),\quad(1,-2,2).
$$

Each triple satisfies $H_i+2\sqrt{A_iA_{i+1}}\ge0$. Consequently the path from §3.1 with $\tau=1/2$ and every path meeting the boxed criterion in §3.2 extend to admissible corrections on the full interval with those five chords unchanged. Fixing the midpoint vector restricts the location of the knot. Allowing its value to vary removes that restriction.

The table gives absolute times for the cell to the left of the connection, with both endpoint values fixed. The first row tests only the cost ceiling. The remaining rows enforce every constraint.

| Value at the extra knot | Test | Permitted times |
| --- | --- | --- |
| Original midpoint vector | Cost only | $[3/2,2)$ |
| Original midpoint vector | All constraints | $\{3/2\}$ |
| Original proportions with adjusted group totals | All constraints | $(1,9/5]$ |
| Free choice | All constraints | $(1,2)$ |

## 4. Arithmetic checks and scope

We interpolated the two segments directly using the coefficients from the earlier note. On each segment we recovered the quadratic slack from its two endpoint values and its midpoint value. We checked the minimum in rational arithmetic at the endpoints and, for a convex quadratic with an interior vertex, at that vertex. We used 87 distinct interior times from the uniform grids with denominators 12, 15, 20, 24, 28 and 40. For the connecting cell we used 21 distinct parameter values, combining $\theta=k/16$ for integers $23\le k\le32$ with all values $4\tau$ from those grids in the stipulated parameter range. For each of the 1,827 pairs of times and parameter values we checked both the cost test with the original midpoint vector and the construction with a free knot value. On the cell to the left we checked 87 fixed midpoint cases and 7,917 cases with $x=i(1-\tau)/6,\ y=j\tau/12$ for integers $0\le i\le6,\ 0\le j\le12$. These finite checks supplement the proofs in §§2–3.

We make no claim about placing an extra knot in any other cell or about six-cell families in general.
