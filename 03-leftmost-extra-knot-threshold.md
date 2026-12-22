# A sharp threshold for an extra knot in the leftmost cell of a six-cell LP correction

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

## 1. The problem and the threshold

We use the notation of *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2 and 5. Sections 2–3 of *Moving an extra knot in a six-cell LP correction* treat the cells $[2,3]$ and $[1,2]$. Here we subdivide only $[0,1]$. The earlier bound $a\le\sqrt2$ assumed a single chord across the first cell. We now have two affine pieces there and may choose a new value at time 1.

For $\theta\in\mathbb Q,\ \sqrt2<\theta\le2$, set $\beta=(1,2)$ and $\gamma=(-\theta,-\theta,-\theta-3)$. Keep the integer knots $0,1,\ldots,6$ and insert exactly one additional knot at $\tau\in(0,1)$. We may choose all knot values freely. Adjacent intervals share the value at their common endpoint, and we interpolate affinely on every closed interval of the refined grid. At every time the path must satisfy nonnegativity, the equations, the closed unit $\ell^\infty$ ball constraint and the cost ceiling of 4.

**Proposition.** Let $D=\theta^2+2\theta-4$ and define

$$
\tau_*=\frac{\theta^2-2}{D}
$$

A real-valued correction on the full interval with the extra knot at the prescribed time $\tau$ exists if and only if

$$
\boxed{\tau_*\le\tau<1.}
$$

For each such time, there is a correction whose slope changes at the extra knot. The set of times for which we can choose rational values for every coordinate at every knot is $[\tau_*,1)\cap\mathbb Q$. The lower endpoint is itself rational and attained. In particular, the same time $\tau=1/2$ works for every parameter in the stated range.

## 2. How the next two cells constrain the value at time 1

In group $j$, denote the mass of option $k$ by $q_{jk}$. Write $\lambda_j(t)=\max(0,1-|t-j|)$ for the hat function at the corresponding integer knot. The nonnegative variables satisfy

$$
\sum_k q_{jk}+d_j=\lambda_j(t)\quad(0\le j\le6),\qquad
h-\sum_j d_j=1 .
$$

The ball constraint gives $h\le1$, so $d_j=0$ for all groups and $h=1$. Conversely, when the nonnegative option masses in each group sum to $\lambda_j(t)$, every coordinate is at most one. The option masses sum to one. The unit costs are $4-g_{jk}(t)$ for the options and zero for the auxiliary variables. Subtracting the cost from the ceiling gives the budget slack $S(t)=\sum_{jk}g_{jk}(t)q_{jk}(t)$.

Call a continuous piecewise affine path on this grid a *candidate* if it satisfies the equations, the ball constraint and nonnegativity everywhere and meets the budget throughout $[1,6]$. Every correction admissible on the full interval is a candidate.

Write $a=1+q_{12}(1)$ at time 1 and $u=q_{22}(2)$ at time 2. At time 3 let the probability vector of group 3 be $(1-v-f,v,f)$. The cells from time 1 to time 2 and from time 2 to time 3 remain undivided. On each, let $s\in[0,1]$ denote the time elapsed since its left endpoint. The coefficient table in §2 of the first note gives

$$
\begin{aligned}
S(1+s)&=(1-s)^2+(a-1-u)s(1-s),\\
S(2+s)&=(1+u-\theta-3f)s(1-s)+(2+v+f)s^2 .
\end{aligned}
$$

Divide the first expression by $1-s$ and take the limit as $s\uparrow1$. Divide the second by $s$ and take the limit as $s\downarrow0$. The budget on these two cells then requires

$$
q_{12}(1)=a-1\ \ge\ u\ \ge\ \theta-1+3f\ \ge\ \theta-1=:p .
$$

Keeping the original value $a=1$ at time 1 would already be impossible. The necessity argument below covers every candidate, allowing the values at all integer knots to vary.

## 3. The greatest possible slack on the leftmost cell

For $0\le t\le1$ put $x(t)=q_{12}(t)$. The group totals give $q_{01}=1-t,\ q_{11}=t-x(t)$ and $0\le x(t)\le t$. In the coordinate order $(q_{01},q_{11},q_{12})$, the entries of $g$ are $(2(1-t),-2+3t,-4+5t)$. Hence

$$
S(t)=2-6t+5t^2-2(1-t)x(t).
$$

For $0\le t<1$, decreasing $x(t)$ increases the slack. At $t=1$ the slack is independent of $x(1)$. Every candidate satisfies $x(0)=0,\ x(\tau)\ge0,\ x(1)\ge p$. Since the interpolation weights on each piece are nonnegative, all candidates obey the same lower bound

$$
x(t)\ge x_*(t)=
\begin{cases}
0,&0\le t\le\tau,\\
p\,\dfrac{t-\tau}{1-\tau},&\tau\le t\le1 .
\end{cases}
$$

Since $p\in(0,1]$, the inequalities $0\le x_*(t)\le t$ hold at the endpoints of both pieces and hence on each entire piece. Substituting $x_*$ gives an upper bound $S_*$ on the slack of every candidate. Section 4 constructs a path attaining this bound that also meets the budget on the other five cells.

On the left piece $S_*(t)=5(t-3/5)^2+1/5>0$. On the right piece set $z=1-t$ to obtain

$$
\begin{aligned}
S_*(t)
 &=1-2(1+\theta)z+
     \left(5+\frac{2(\theta-1)}{1-\tau}\right)z^2\\
 &=\bigl(1-(1+\theta)z\bigr)^2
     +\frac{D(\tau-\tau_*)}{1-\tau}z^2 .
\end{aligned}
$$

Here $D=(\theta^2-2)+2(\theta-1)>0$ and $D(1-\tau_*)=2(\theta-1)$. Thus if $\tau\ge\tau_*$, the slack of this construction is nonnegative throughout the right piece.

For necessity we must check that the time at which the square vanishes lies on the right piece. Set $t_\theta=\theta/(1+\theta)$. Then

$$
t_\theta-\tau_*=
\frac{(\theta-1)^2+1}{(1+\theta)D}>0 .
$$

Hence if $\tau<\tau_*$, we have $\tau<t_\theta<1$ and every candidate satisfies

$$
S(t_\theta)\le S_*(t_\theta)
 =\frac{D(\tau-\tau_*)}{(1-\tau)(1+\theta)^2}<0
$$

Changing the value at the extra knot or at any integer knot cannot remove this budget violation.

At the boundary $\tau=\tau_*$ we have $S_*(t_\theta)=0$. Since $t_\theta$ lies strictly inside the right piece, both endpoint weights there are positive. The coefficient of the second option mass in the slack has absolute value $2(1-t_\theta)>0$. Feasibility therefore forces $x(\tau)=0,\ x(1)=p$. The inequalities in §2 also force $u=p,\ f=0$. We make no claim that all remaining knot values are unique.

## 4. An eight-knot construction and rational knot values

Suppose $\tau_*\le\tau<1$. Set every unlisted option mass to zero and take $d_j=0,\ h=1$ throughout the interval.

| Time | Option masses |
| --- | --- |
| $0$ | $q_{01}=1$ |
| $\tau$ | $q_{01}=1-\tau,\ q_{11}=\tau$ |
| $1$ | $q_{11}=2-\theta,\ q_{12}=\theta-1$ |
| $2$ | $q_{21}=2-\theta,\ q_{22}=\theta-1$ |
| $3$ | $q_{31}=1$ |
| $4$ | $q_{41}=1$ |
| $5$ | $q_{51}=1$ |
| $6$ | $q_{61}=1$ |

Interpolate linearly between successive vectors in this table. The values from either side agree at each shared knot, so the path is continuous on $[0,6]$. On each piece $\lambda_j$ is affine, so the group equations at the endpoints hold throughout the piece. Interpolation preserves nonnegativity and the ball constraint. The first two pieces realize $x_*$ from §3. The slope of $q_{12}$ changes from $0$ to $p/(1-\tau)>0$, giving a genuine breakpoint at the extra knot.

On each of the five remaining cells, measure $s$ from its left endpoint. Substituting $a=\theta,\ u=p,\ v=f=0,\ b'=a'=1$ gives the following slacks.

| Closed cell | Slack for $0\le s\le1$ |
| --- | --- |
| $[1,2]$ | $(1-s)^2$ |
| $[2,3]$ | $2s^2$ |
| $[3,4]$ | $2(1-s)^2$ |
| $[4,5]$ | $s^2$ |
| $[5,6]$ | $(1-2s)^2+s^2$ |

All five slacks are nonnegative, including at both endpoints of each cell. This proves sufficiency on the full interval. If the extra knot time $\tau$ is irrational, the coordinate $q_{01}(\tau)=1-\tau$ is irrational in every correction. When $\theta,\tau$ are rational, every coordinate in the knot table is rational.

Finally, $\theta^2-2>0$ and $\theta^2\le2\theta$ imply $0<\tau_*\le1/2$. Equality $\tau_*=1/2$ occurs precisely when $\theta=2$. The set of times that work for every parameter in the stated range is therefore $[1/2,1)$. The common-time assertion allows the knot values to depend on $\theta$.

## 5. Boundary cases and arithmetic checks

For $\theta=3/2$ the threshold is $\tau_*=1/5$, and at that threshold the slack vanishes at time $3/5$ on the right piece. For example, $\tau=1/6$ falls below the threshold. At time $3/5$ the slack of any candidate is then at most $-1/125$. For $\theta=2$ we have $\tau_*=1/2$, with contact at time $2/3$.

We interpolated $g$ directly from the option table in the first note and recovered the quadratic slack on each piece from its values at the endpoints and midpoint. Using rational arithmetic, we checked the minimum at the endpoints and, for a convex quadratic with an interior vertex, at that vertex.

There are 35 rational values of $\theta$ in the stated range with denominator at most 13 in lowest terms. For each one we tested the distinct times obtained by combining $\tau=k/12$ for integers $1\le k\le11$ with $\tau_*,\ \tau_*/2,\ (1+\tau_*)/2,\ 99\tau_*/100,\ \tau_*+(1-\tau_*)/100$. This gave 197 pairs below the threshold, 35 at the threshold and 325 above it. Across all 557 pairs and 3,899 closed intervals the slacks of the interpolated path in §4 agreed with the criterion. At and below the threshold we also checked the slack at $t_\theta$.

These finite checks concern the explicit construction. Necessity for arbitrary knot values follows from the bounds and the interior evaluation in §§2–3.

### Related notes

- *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2 and 5.
- *Moving an extra knot in a six-cell LP correction*, §§1–3.

This result applies only to the second six-cell family with the parameters specified in §1 and a single extra knot in the leftmost cell. The review status above concerns this note alone.
