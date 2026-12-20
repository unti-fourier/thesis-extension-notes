# Retained row prices and the gap between two capacity cutoff bounds

**Work in progress (WIP).** The mathematical argument and the full English text have passed independent written checks. It has not been verified in Lean or peer reviewed. Priority is unassessed.

When we restore the rows dropped by a capacity cutoff, we can scale every feasible measure by the same factor or choose a new distribution to maximize common mass. For the finite label sets below, the ratio of the two optimal masses exceeds the best uniform scaling factor by at least $1/45$. A dual certificate attributes the entire difference to the one retained row.

## 1. The family and the two ratios

Consider the common-measure problem for a countably infinite discrete pair groupoid with the two-sided raw $I$-norm. Fix

$$
a>0,\qquad \tfrac13\le t\le\tfrac23,\qquad
q=1+t,\qquad b=qa,\qquad a\le B<b.
$$

Let $E$ be any finite subset of $[2b,\infty)$, possibly empty. Take a sequence of point weights whose distinct values are exactly

$$
R=D=\{a,b\}\cup E,
$$

each occurring infinitely often. Thus every label in $D$ occurs as an actual row capacity in $R$. The elements of $E$ need not be integer multiples of $a$ or $b$.

Write $e_d$ for unit mass at $d\in D$. At capacity $r\in R$ a finite list of slots gives the vector

$$
\sum_j\frac{\ell_j^2}{r d_j}e_{d_j},
\qquad d_j\in D,\quad 0\le\ell_j\le d_j,\quad \sum_j\ell_j\le r.
$$

Labels may repeat. The empty list gives zero. Let $K_r$ be the smallest closed convex subset of $\mathbb R_+^D$ containing these vectors and closed under coordinatewise decrease within the nonnegative orthant. For finite $D$ this is the weak measure hull in the [common-measure formula](06-discrete-pair-groupoid-common-measure-constant.md). All masses are at most one since $\ell_j^2/d_j\le\ell_j$. Each $K_r$ is compact.

Keep all labels when dropping the rows above $B$. Put

$$
K=\bigcap_{r\in R}K_r,\qquad K_B=\bigcap_{r\in R,\ r\le B}K_r=K_a,
\qquad |\mu|=\sum_{d\in D}\mu_d.
$$

Define

$$
M=\max_{\mu\in K}|\mu|,\qquad M_B=\max_{\mu\in K_B}|\mu|,\qquad
\kappa=\max\{u\in[0,1]:uK_B\subseteq K\}.
$$

The maxima exist by compactness and closedness. The inclusion gives $\kappa M_B\le M$. The full problem has $M>0$ since a sufficiently small positive multiple of $e_a$ fits every row. The cutoff relaxes only the row constraints. We make no identification of $1/M_B$ with the amenability constant of a reduced groupoid.

## 2. What persists when heavy labels are added

**Two-label baseline.** For $E=\varnothing$, dividing by $a$ gives just the weights $1,q$ with $1<q<2$, each occurring infinitely often. In [equation (1) of the two-cluster note](06-discrete-pair-groupoid-two-weight-clusters.md), $c(1)=1$ and $c(q)=1/\lambda$, so the objective for $0\le\theta\le1$ is $\max\{1-\theta+q\theta,(1-\theta)/\lambda+\theta\}$. For $C>0$, bounding this objective by $C$ is equivalent to $X+qY\le1$ and $X/\lambda+Y\le1$ for masses $(X,Y)=(1-\theta,\theta)/C$ at $a,b$, where

$$
\lambda=\frac{1+t^2}{1+t}.
$$

Their intersection has maximum mass $1-t(1-t)/2$.

**Claim for this family.** Adding every label in $E$ together with its capacity constraint leaves the two-label values unchanged. More precisely,

$$
M_B=1,\qquad \kappa=\lambda,\qquad
\frac{M}{M_B}=1-\frac{t(1-t)}2.
$$

In particular,

$$
\boxed{\frac{M}{M_B}-\kappa=\frac{t(1-t)^2}{2(1+t)}\ge\frac1{45}.}
$$

We prove the formulas directly and then identify the dual price responsible for the gap.

## 3. Two upper bounds on the full label space

For an arbitrary nonnegative vector $\mu$ put

$$
X=\sum_{d\in D\setminus\{b\}}\mu_d,\qquad Y=\mu_b.
$$

At capacity $a$, every slot has length at most $a$. Its contribution to $X+qY$ is at most $\ell_j^2/a^2$. Using $\sum_j\ell_j^2\le(\sum_j\ell_j)^2\le a^2$ gives

$$
X+qY\le1\qquad(\mu\in K_a).
$$

At capacity $b$, replace each slot of label $d\in E$ and length $\ell$ by two slots of label $a$ and length $\ell/2$. These fit since $\ell\le b<2a$. The total length and $Y$ are unchanged, and $X$ can only increase because

$$
2\frac{(\ell/2)^2}{ba}=\frac{\ell^2}{2ba}\ge\frac{\ell^2}{bd}.
$$

This replacement serves only to bound the aggregated coordinates. Let $sa$ be the total length at label $a$ after replacement. For lengths in units of $a$, take two fractional entries and move length from the smaller to the larger until one entry becomes zero or one. This increases the sum of squares and reduces the number of fractional entries. Hence that sum is at most $\phi(s)=\lfloor s\rfloor+(s-\lfloor s\rfloor)^2$. The remaining length is at most $b-sa$. Consequently

$$
\frac{X}{\lambda}+Y\le
\frac{\phi(s)}{1+t^2}+(1-s/q)^2,\qquad 0\le s\le q.
$$

The right side is convex on each of $[0,1]$ and $[1,q]$. It equals one at $0,q$ and is $1/(1+t^2)+t^2/q^2<1$ at $1$. Thus

$$
X/\lambda+Y\le1\qquad(\mu\in K_b).
$$

Both linear inequalities extend from lists to the respective hulls because their coefficients are nonnegative.

Set $x=(1+t^2)/2$ and $y=(1-t)/2$. Then $x+qy=x/\lambda+y=1$, so every $\mu\in K$ satisfies

$$
|\mu|=y(X+qY)+x(X/\lambda+Y)\le x+y.
$$

## 4. Feasibility and the inclusion factor

The unit mass $e_a$ belongs to $K_a$, so $M_B=1$. The second inequality applied to $\kappa e_a$ gives $\kappa\le\lambda$.

For $z\ge1$ write $z=n+u$, $n=\lfloor z\rfloor$, $0\le u<1$, and put $\Lambda(z)=(n+u^2)/(n+u)$. For $r,r_0\in R$ with $r\ge r_0$ and $z=r/r_0$, take $n$ copies of a list at $r_0$ and a further copy with lengths multiplied by $u$. The length is at most $r$, and every mass coordinate scales by $\Lambda(z)$. The preimage of $K_r$ under this scaling is closed, convex and downward closed. Hence

$$
\Lambda(r/r_0)K_{r_0}\subseteq K_r.
$$

For $z\ge2$,

$$
\Lambda(z)-\frac89=
\frac{(u-4/9)^2+(9n-16)/81}{n+u}>0.
$$

Every omitted capacity satisfies $r\ge b$. Applying the inclusion from $a$ to each such row and using downward closure in every row, including $a$, gives the simultaneous bound

$$
\kappa\ge \min_{r\in R,\ r\ge b}\Lambda(r/a)=\Lambda(b/a)=\lambda.
$$

Indeed, at $r=b$ the factor is $\Lambda(q)=\lambda$. For each additional row $r\in E$ we have $r\ge2b$, so the factor exceeds $8/9$, while $\lambda<x+y=1-t(1-t)/2\le8/9$. This proves the equality for $\kappa$.

To attain the mass bound take $\nu=xe_a+ye_b$. At $a$ mix $e_a$ and $q^{-1}e_b$ with weights $x,qy$. A single slot of length $a$ at label $b$ gives $q^{-1}e_b$. At $b$ mix $\lambda e_a$ and $e_b$ with weights $x/\lambda,y$. The vector $\lambda e_a$ comes from two lengths $a,ta$ at label $a$.

For each $r\in E$, both $r/a$ and $r/b$ are at least two. Scaling the pure unit masses from their own capacities and decreasing coordinates gives $(8/9)e_a,(8/9)e_b\in K_r$. Since $x+y\le8/9$, their convex hull with zero contains $\nu$. The same vector therefore attains $M=x+y$ across all rows.

## 5. Why the retained row matters

For a real price vector $p$ write $h_r(p)=\max_{\mu\in K_r}p\cdot\mu$. In this finite problem the mass dual is

$$
M=\min\left\{\sum_{r\in R}h_r(p_r):
  p_r\ge0,\quad\sum_{r\in R}p_r=\mathbf1\right\}.
$$

**Attainment and nonnegative prices.** Any such prices give an upper bound by summation. To prove the reverse inequality, fix $\eta>0$. The compact convex product $\prod_r K_r$ is disjoint from the closed affine set of diagonal tuples $(z)_{r\in R}$ with $z\in\mathbb R^D$ and $\mathbf1\cdot z=M+\eta$. A closest pair exists and has positive distance. The vector from the product point to the diagonal point strictly separates the two sets, as follows by differentiating squared distance along segments in either set.

Write this vector in blocks $v_r$. The separating functional is bounded below on the affine set, forcing $\sum_r v_r=\beta\mathbf1$. Thus

$$
0\le\sum_r h_r(v_r)<\beta(M+\eta),
$$

so $\beta>0$. Divide the blocks by $\beta$. Replacing each resulting block by its positive part leaves its support value unchanged, since coordinates with negative prices can be set to zero in $K_r$. The price sums are now at least one in every coordinate. Divide all prices in each coordinate by their sum there. This restores the sum to one without increasing any support value. The normalized nonnegative prices form a compact product of simplices and the objective is continuous. Letting $\eta$ decrease to zero proves the minimum formula.

For any minimizing prices and any maximizer $\mu_B$ in $K_B$,

$$
\begin{aligned}
M-\kappa M_B
&=\sum_{r\in R}\bigl(h_r(p_r)-\kappa p_r\cdot\mu_B\bigr)\\
&\ge(1-\kappa)h_a(p_a).
\end{aligned}
$$

All terms from omitted rows are nonnegative because $\kappa\mu_B\in K$. At the retained row use $\mu_B\in K_a$. Every label admits a positive one-slot mass at $a$, so $h_a(p_a)>0$ whenever $p_a\ne0$. For $\kappa<1$, equality $M=\kappa M_B$ would require zero retained price in every optimal certificate.

Here Section 3 gives explicit prices through

$$
p_a\cdot\mu=y(X+qY),\qquad
p_b\cdot\mu=x(X/\lambda+Y),\qquad p_r=0\quad(r\in E).
$$

They sum to $\mathbf1$. Their support values at $a,b$ are $y,x$, attained by $e_a,e_b$ respectively. With $\mu_B=e_a$ this optimal certificate gives equality in the retained row bound,

$$
M-\kappa M_B=(1-\lambda)y=\frac{t(1-t)^2}{2(1+t)}.
$$

## 6. Two different minima

The mass ratio is smallest at $t=1/2$, where it equals $7/8$. The derivative of the gain is $(1-t)(1-3t-2t^2)/(2(1+t)^2)<0$ throughout the specified interval. The least gain is therefore $1/45$ at $t=2/3$.

| $b/a$ | Inclusion factor $\kappa$ | Mass ratio $M/M_B$ | Gain |
|---|---:|---:|---:|
| $4/3$ | $5/6$ | $8/9$ | $1/18$ |
| $3/2$ | $5/6$ | $7/8$ | $1/24$ |
| $5/3$ | $13/15$ | $8/9$ | $1/45$ |

The uniform gain is asserted only for the stated range of $t$, the single retained capacity $a$ and the additional labels and capacities in $[2b,\infty)$. The two-label value comes from the earlier classification. The point of this calculation is its persistence under these additions and the exact contribution of the retained price.
