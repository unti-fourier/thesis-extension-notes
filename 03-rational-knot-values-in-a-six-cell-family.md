# Rational knot values in a six-cell family of continuous LP corrections

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

**Result.** We remove one cell on the left of a seven-cell example and allow the mixed coefficient of the budget slack on the new connecting cell to be any rational affine function satisfying (1) in §2. If the resulting problem has an admissible real correction on the fixed six-cell grid $0,\ldots,6$, it has a correction on the same grid with rational values at all seven knots. Thus this modification loses the ability to force irrational knot values. We leave the slack coefficients on the other five cells unchanged and make no claim about the minimum number of cells in general.

## 1. The modification and the continuous LP data

We start with the seven-cell example in *Irrational knot values for LP corrections with continuous rational data*. On the left we remove the cell enforcing $a-b\ge0$. We delete the original group 2, relabel groups $0,1,3,4,5,6,7$ as $0,\ldots,6$ in that order and join the original groups 1 and 3 directly. The proof below is independent of the irrationality result for the seven-cell example.

The knots are all the integers in $[0,6]$. For each knot $j$, let $\lambda_j$ be the continuous function that equals one there, vanishes at every other knot and is affine on each cell. Introduce a variable $q_{jk}$ for each option in each group, a variable $d_j$ for each group and a single variable $h$. All variables are nonnegative. The fixed matrix imposes eight equations.

$$
\sum_k q_{jk}+d_j=\lambda_j(t)\quad(0\le j\le6),\qquad
h-\sum_j d_j=1.
$$

There are 14 options and 22 variables in total. Each triple in the table gives the values of $g_{jk}$ at knots $j-1,j,j+1$. Ignore entries outside the interval, set the values at all other knots to zero and interpolate affinely on each closed cell. The parameters $\ell,m,n,d$ are rational. The coefficient $d$ is distinct from the variables $d_j$.

| $j$ | Option 1 | Option 2 | Option 3 |
| --- | --- | --- | --- |
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,\ell+m)$ | $(-4,1,\ell+2m)$ | |
| 2 | $(n,0,-1)$ | $(2n,1,-1)$ | $(2n+d,1,-4)$ |
| 3 | $(-1,2,-1)$ | $(-1,3,-2)$ | $(-4,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

Let $S$ be one plus the largest entry in any triple. Assign $q_{jk}$ the cost coefficient $S-g_{jk}(t)$ and give the remaining variables zero cost. The right-hand side and the cost coefficients are continuous on the closed interval and affine with rational coefficients on each closed cell. The full problem has minimum zero at all times, with $q=0,\ d_j=\lambda_j,\ h=2$ giving an affine minimizer on each cell.

Intersect the feasible set with the unit $\ell^\infty$ ball centred at the origin. The budget limits the cost to the full minimum plus an allowance $S$. A feasible point of the full problem lies in the ball exactly when $h=1$ and $d_j=0$ for every group. Indeed, $h\le1$ and the last equation force these conditions. Conversely, they give $q_{jk}\le\lambda_j\le1$ for every option. Since $\sum q_{jk}=1$, the budget slack is $\sum g_{jk}q_{jk}$. A correction is a continuous path that satisfies all these constraints at every time and is affine on each entire closed cell. The values at all seven knots are free to choose, with one value shared by both cells at each interior knot.

## 2. Shared knot values and affine minimizers

At each knot it suffices to choose a probability vector on the options of the corresponding group. For groups $1,4,5$ use $(2-v,v-1)$ with $v=a,b',a'$, respectively. For groups $2,3$ use

$$
(2-x,x-1-e,e),\qquad (2-y,y-1-f,f)
$$

The ranges $a,b',a',x,y\in[1,2]$, $0\le e\le x-1$ and $0\le f\le y-1$ cover all possible choices. Write $t=i+u$ with $0\le u\le1$. On this cell the chord between the two knot values assigns masses $1-u,u$ to the two groups. It therefore preserves nonnegativity, all equations and the ball constraint. Substituting the interpolated costs and coordinates into the budget slack gives

$$
A_i(1-u)^2+H_i u(1-u)+A_{i+1}u^2
$$

The endpoint coefficients $A$ are the averages of the middle entries of the triples under the corresponding probability vectors. The mixed coefficient $H_i$ is the sum of the average right entry in the left group and the average left entry in the right group.

| $i$ | $A_i$ | $H_i$ | $A_{i+1}$ |
| --- | --- | --- | --- |
| 0 | $2$ | $-2a$ | $1$ |
| 1 | $1$ | $\ell+ma+nx+de$ | $x-1$ |
| 2 | $x-1$ | $-2-3e-3f$ | $y+1$ |
| 3 | $y+1$ | $b'-y+f$ | $0$ |
| 4 | $0$ | $a'-b'$ | $1$ |
| 5 | $1$ | $-2a'$ | $2$ |

Only $H_1$ varies with the four parameters. Since the endpoint slacks are nonnegative, the budget holds on the entire closed cell exactly when $H_i+2\sqrt{A_iA_{i+1}}\ge0$. Indeed, subtracting the square $(\sqrt{A_i}(1-u)-\sqrt{A_{i+1}}u)^2$ leaves the left-hand side of this inequality multiplied by $u(1-u)$. If both endpoint slacks are positive, necessity follows at the interior point where the square vanishes. If either slack is zero, nonnegativity near that endpoint requires $H_i\ge0$.

**Conditions on the grid.** Write $d_+=\max(d,0)$ and assume

$$
n+d_+\ge0,\qquad
\ell+\max(m,2m)+2n+d_+\ge-2. \tag{1}
$$

On cell 1 choose an option in group 1 that maximizes the right entry. In group 2 choose whichever of options 2 and 3 has the larger left entry, allowing either in a tie. The first inequality in (1) gives $2n+d_+\ge n$, so in each group the chosen option maximizes $g$ at both ends of the cell. By affinity it does so throughout. The resulting chord minimizes cost in the ball and has slack one at both ends. The second inequality in (1) guarantees the budget throughout the cell. On cells $0,2,3,4,5$ the option pairs $(1,1),(2,2),(3,2),(1,2),(1,1)$, respectively, likewise maximize the entries in their groups at both ends. Their slack coefficients in cell order are

$$
(2,-2,1),\quad (1,-2,3),\quad (3,1,0),\quad (0,1,1),\quad (1,-2,2).
$$

All five triples pass the test above. Thus the integer grid suffices for affine minimizers of both problems and there is an admissible point at every time, including the knots. We do not assume that the minimizers chosen on adjacent cells agree at their common knot.

## 3. A one-variable test for a real correction

Set $\alpha=\sqrt2$, $T=\sqrt{1+\alpha}$, $w=\sqrt{x-1}$ and $w_0=1/T=\sqrt{\alpha-1}$. Cell 0 and the three cells on the right impose

$$
a\le\alpha,\qquad y-f\le b'\le a'\le\alpha.
$$

The condition on cell 2 is $2+3e+3f\le2w\sqrt{y+1}$. Using $0\le w\le1$ and $y\le\alpha+f$ gives

$$
2+3e+3f\le2w\sqrt{T^2+f}\le 2wT+(w/T)f.
$$

The last inequality follows from $\sqrt{T^2+f}-T=f/(\sqrt{T^2+f}+T)$. Since $3-w/T>0$, we obtain

$$
w_0\le w\le1,\qquad 0\le e\le E(w)=\tfrac23(Tw-1). \tag{2}
$$

Conversely, under (2) the choice $y=b'=a'=\alpha,\ f=0$ satisfies the conditions on the right and on cell 2. The inequality $3w^2-2Tw+2>0$ follows from $T^2=1+\alpha<6$. Hence $E(w)<w^2=x-1$, so the probabilities in group 2 remain feasible.

The remaining condition on cell 1 is $\ell+ma+n(1+w^2)+de+2w\ge0$. We can vary $a\in[1,\alpha]$ and $e\in[0,E(w)]$ independently. Maximizing over these two intervals gives the following necessary and sufficient condition for a real correction.

$$
\max_{w_0\le w\le1}\Phi(w)\ge0,\qquad
\Phi(w)=\ell+\max(m,m\alpha)+n(1+w^2)+d_+E(w)+2w. \tag{3}
$$

The polynomial $\Phi$ has degree at most two. For a quadratic, check both endpoints and the vertex if it lies in the interval. In the affine case the endpoints suffice.

## 4. From real to rational knot values

**Positive maximum.** Continuity gives an interior point $w_0<w<1$ with $\Phi(w)>0$ and allows us to take $w$ rational. Then $E(w)>0$. Choose rational values of $a,e$ in the ranges $1\le a<\alpha,\ 0\le e<E(w)$ close enough to the maximizing pair that the inequality on cell 1 remains strict. Now $x=1+w^2$ is rational as well. Since $2+3e<2wT$, we can approximate $\alpha$ from below by a rational $y>1$ close enough to retain $2+3e<2w\sqrt{y+1}$. Taking $b'=a'=y,\ f=0$ satisfies all the conditions.

**Zero maximum.** Let $K=\mathbb Q(\sqrt2)$. If $T$ belonged to $K$, the square of its conjugate would be $1-\sqrt2<0$, which is impossible. Thus $T,1/T\notin K$. At the left endpoint we have $E(w_0)=0,\ w_0^2\in K$, so $\Phi(w_0)$ is an element of $K$ plus $2/T$ and cannot vanish.

If $d>0$, write $\Phi(w)=nw^2+Bw+C$ with

$$
B=2+\tfrac23dT,\qquad C=\ell+\max(m,m\alpha)+n-\tfrac23d\in K .
$$

As $B\notin K$, we have $\Phi(1)\ne0$. The inequality $B>0$ implies that an interior maximum requires $n\ne0$. A zero maximum there would give a double root, requiring $B^2=4nC$. But

$$
B^2=4+\tfrac49d^2(1+\alpha)+\tfrac83dT\notin K .
$$

Thus the maximum cannot be zero in this case.

In the remaining case $d\le0$, condition (1) gives $n\ge0$. The function $\Phi$ is strictly increasing, so $\Phi(1)=0$. Consequently $\max(m,m\alpha)=-\ell-2n-2$ is rational, ruling out $m>0$. Hence $a=1$ maximizes the contribution from group 1. Taking $x=2,\ e=f=0,\ y=b'=a'=1$ gives equality on cell 1, the inequality $2\le2\sqrt2$ on cell 2 and all the other required inequalities. This gives rational values at every knot even in the boundary case. The converse is immediate.

## 5. The direct connection and the scope of the result

Keeping the triples of the surviving groups unchanged gives $(\ell,m,n,d)=(0,1,-1,1)$ and $S=4$, and (1) holds. The old chain $x-e\le b\le a$ gives way to the single condition $x-e\le a+2\sqrt{x-1}$ on the new cell. We may take $a=y=b'=a'=1,\ x=2,\ e=f=0$ as above. At the seven knots in order, put unit mass on options $(1,1,2,1,1,1,1)$. The resulting chords with shared knot values have slack coefficients

$$
(2,-2,1),\quad(1,-1,1),\quad(1,-2,2),\quad
(2,0,0),\quad(0,0,1),\quad(1,-2,2).
$$

All six pass the closed-cell test. The boundary case also occurs. Taking $(\ell,m,n,d)=(-2,0,0,0)$ satisfies (1) and gives $\Phi(w)=2w-2$, whose maximum is zero. The same rational knot values work, with slack $(1-2u)^2$ on cell 1.

The obstruction applies to the family obtained by removing this particular cell while keeping the slack coefficients of the other five cells and the endpoint slacks of the connecting cell fixed. We draw no conclusion about grids outside (1) or about six-cell constructions that change the endpoint slacks, the other cells or the geometry of the feasible sets.

**Supplementary check.** We checked the coefficient table in §2 against the triples in §1 for all 72 pure choices of knot values on all six cells. We also compared the two descriptions at the origin and at each unit vector in the four-dimensional parameter space to check the affine dependence on the parameters. Since the coefficients in both descriptions are affine in each probability vector, agreement on pure choices extends to mixtures. The proof of the equivalence between real and rational feasibility is in §§3–4.
