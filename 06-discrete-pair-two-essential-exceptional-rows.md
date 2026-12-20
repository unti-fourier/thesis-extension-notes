# Two exceptional rows can be necessary and always suffice for the optimal mass

**Work in progress (WIP).** The mathematical argument and the full English text have passed an independent written check. Unreviewed. Priority unassessed. The results in this note have not been verified in Lean.

With two recurrent weights, a finite family of exceptional rows has the same maximum common mass as some subfamily of at most two exceptional rows. The number two is sharp. In the example below, keeping both exceptional rows lowers the maximum by $1/504$ compared with keeping the smaller of the two single-exception maxima.

## 1. The model

Give the countably infinite discrete pair groupoid point weights $w_i>0$. Let $m$ and $qm$ recur infinitely often, where $m>0$ and $q>1$. For a finite set $E\subset(0,\infty)\setminus\{1,q\}$, let each value $cm$ with $c\in E$ occur a positive finite number of times. There are no other weights.

In matrix coordinates $T_{ij}=w_j f(i,j)$ the product is matrix multiplication. Write $A_w$ for the completion of the finitely supported matrices in the two-sided raw $I$-norm

$$
\|T\|_I=\max\left\{\sup_i\sum_j|T_{ij}|,\quad
\sup_j\frac1{w_j}\sum_i w_i|T_{ij}|\right\}.
$$

Use units of $m$ for lengths, capacities and labels. The finite cluster set is exactly $\{1,q\}$ because all exceptional occurrences together form a finite set of indices. Each exceptional weight still imposes a row constraint. Repeating it finitely many times leaves that constraint unchanged.

For capacity $c>0$ let $K_c$ be the smallest closed convex subset of the nonnegative quadrant that is downward closed in coordinatewise order and contains every finite slot vector

$$
\sum_j\frac{\ell_j^2}{c d_j}e_{d_j},
\qquad d_j\in\{1,q\},\qquad
0\le\ell_j\le d_j,\qquad\sum_j\ell_j\le c.
$$

The masses $X,Y$ are the coordinates at $1,q$, with unit vectors $e_1,e_q$. Labels may repeat and the empty list gives zero. Each hull is compact since $\ell_j^2/d_j\le\ell_j$ bounds total mass by one.

For $S\subseteq E$ define

$$
K(S)=K_1\cap K_q\cap\bigcap_{c\in S}K_c,\qquad
M(S)=\max_{(X,Y)\in K(S)}(X+Y).
$$

The [common-measure formula](06-discrete-pair-groupoid-common-measure-constant.md) gives $\mathrm{AM}(A_w)=1/M(E)$, where $\mathrm{AM}$ is the infimum of uniform bounds for approximate diagonals in the projective tensor product. All the subproblems keep the same two labels. The [single-exception calculation](06-discrete-pair-finite-exception-threshold-asymptotics.md) treats one additional capacity. Here we compare imposing the rows separately and jointly.

## 2. An exact reduction for the value

**Proposition.** For every finite $E$ as above,

$$
\boxed{\displaystyle M(E)=\min_{\substack{S\subseteq E\\ |S|\le2}}M(S).}
\tag{1}
$$

**Proof.** Write $z$ for the minimum on the right. Dropping rows gives $M(E)\le z$. For the reverse inequality consider the subsets of $[0,z]$

$$
J_0=\{Y:(z-Y,Y)\in K_1\cap K_q\},\qquad
J_c=\{Y:(z-Y,Y)\in K_c\}\quad(c\in E).
$$

These are closed intervals whenever nonempty. Every subproblem with at most two exceptional rows admits mass exactly $z$ by scaling a maximizing vector towards zero. Thus all the intervals are nonempty and every two intersect, including pairs involving $J_0$. The intervals attaining the largest left endpoint and the smallest right endpoint intersect. Hence the former endpoint is at most the latter. Any common $Y$ proves $M(E)\ge z$.

This argument is the elementary interval intersection property on a fixed mass slice. It gives a subfamily preserving the value. It does not identify the full feasible sets or their entire maximizing faces.

## 3. Two rows that are both essential

Take

$$
q=\frac43,\qquad r=\frac75,\qquad s=\frac{12}7,\qquad E=\{r,s\}.
$$

For example, take the two exceptional weights once each and then alternate the two recurrent weights forever. In integer units the recurrent weights can be $105,140$ and the exceptions $147,180$.

### Exact row constraints

For this calculation any $q\le c\le q^2=16/9$ is allowed. On $K_1$ the row of capacity $c$ is equivalent to

$$
X+p_cY\le H_c,\qquad
p_c=\frac c2+\frac16,\qquad H_c=\frac{1+(c-1)^2}{c}.
\tag{2}
$$

In fact $K_1$ is the triangle $X+qY\le1$ in the nonnegative quadrant. The bound follows by summing squared lengths and the two intercepts come from single slots of length one.

For necessity in (2), fill unused capacity with additional light slots. At fixed labels and total length $c$, the price is a convex quadratic in the lengths. It attains a maximum at a vertex of the box cut by the total length equation. Two fractional slots would allow a transfer in both directions. Hence there is at most one fractional slot. Two full slots would use at least two units of length, and one fractional slot alone cannot reach $c\ge q$. Thus there is exactly one full slot. The remainder is less than one, and its price per squared length is highest at label $1$ since $p_c<q$. This leaves two test vectors

$$
P_c=(H_c,0),\qquad Q_c=((c-q)^2/c,q/c).
$$

They use light lengths $1,c-1$, or a full heavy slot of length $q$ and a light slot of length $c-q$. Both have price $H_c$ because $q p_c=1+(c-1)^2-(c-q)^2$. The bound extends to the hull by linearity, continuity and positivity.

Conversely, $K_1$ forces $Y\le1/q\le q/c$. The mixture

$$
(1-\theta)P_c+\theta Q_c,\qquad \theta=cY/q,
$$

has coordinates $(H_c-p_cY,Y)$. Downward closure realizes any smaller nonnegative first coordinate. This proves sufficiency on the required domain.

### Primal and dual certificates

With $p_1=q$ and $H_1=1$, the four rows have the following prices.

| Capacity $c$ | $p_c$ | $H_c$ |
|---|---:|---:|
| $1$ | $4/3$ | $1$ |
| $q$ | $5/6$ | $5/6$ |
| $r$ | $13/15$ | $29/35$ |
| $s$ | $43/42$ | $37/42$ |

In the next table $(i,j,\alpha)$ denotes the combination of rows $i,j$ with weights $\alpha,1-\alpha$.

| Exceptional rows | Maximizing $(X,Y)$ | $M$ | Certificate $(i,j,\alpha)$ |
|---|---|---:|---|
| None | $(5/9,1/3)$ | $8/9$ | $(q,1,2/3)$ |
| $r$ | $(25/49,18/49)$ | $43/49$ | $(r,1,5/7)$ |
| $s$ | $(5/8,1/4)$ | $7/8$ | $(q,s,1/8)$ |
| $r,s$ | $(34/63,1/3)$ | $55/63$ | $(r,s,5/33)$ |

Each combination satisfies $\alpha p_i+(1-\alpha)p_j=1$. Its right side is the listed mass, so it bounds $X+Y$ from above. Both prices are tight at the displayed point. The remaining slacks $H_c-X-p_cY$ are $5/294$ at $q$ for the $r$-only problem, $1/24$ at $1$ for the $s$-only problem, and $1/63$ at each recurrent row for the joint problem. In particular, the joint vector uses $\theta=7/20$ at $r$ and $\theta=3/7$ at $s$ in the actual mixtures above. Every certificate has positive weights on two nonparallel rows, which forces uniqueness of the corresponding maximizing vector.

Consequently

$$
\min\{M(\{r\}),M(\{s\})\}-M(\{r,s\})
=\frac78-\frac{55}{63}=\frac1{504}>0.
$$

The joint sharp constant is $63/55$, exceeding the larger single-exception constant $8/7$ by $1/385$. The unique optimal common probability in the joint problem is $(34/55,21/55)$. No uniqueness claim is made for approximate diagonals.

## 4. Why the two constraints interact

The example belongs to a family. Keep $q=4/3$ and choose

$$
\frac{27}{20}\le r<\frac{36}{25},\qquad s=\frac{12}{5r}.
$$

Then $q<r<5/3<s\le q^2$, so $p_r<1<p_s$. At height $Y=1/3$ the two prices allow the same first coordinate, since

$$
H_c-\frac{p_c}{3}=\frac{5c}{6}+\frac2c-\frac{37}{18}
$$

takes equal values at $r,s$ when $rs=12/5$. This common coordinate is positive since $H_r\ge1/r$ and $p_r<1$. It equals $5/9-v$ with

$$
v=\frac{5(r-4/3)(9/5-r)}{6r}>0.
$$

Thus both original rows have slack $v$. The positive combination of the two exceptional prices with coefficient $(p_s-1)/(p_s-p_r)$ on $r$ proves that the intersection uniquely maximizes mass, giving $M(\{r,s\})=8/9-v$.

After deleting $s$, increase $Y$ slightly along the equality line for $r$. The mass increases at rate $1-p_r>0$. After deleting $r$, decrease $Y$ slightly along the equality line for $s$. The gain per unit decrease is $p_s-1>0$. The positive coordinates and strict recurrent slacks make both perturbations feasible by (2). This proves strictness throughout the family. At $r=36/25$ one has $s=5/3$ and $p_s=1$, so row $s$ alone already certifies the joint value.

As a separate arithmetic check, I enumerated the full slots and a possible partial slot of either label, formed the downward convex hulls and intersected their supporting half-planes with exact rational arithmetic. The four tabulated optima and the family at $r=(135+j)/100$ for $0\le j\le9$ agreed with the proof, including equality at the last endpoint.
