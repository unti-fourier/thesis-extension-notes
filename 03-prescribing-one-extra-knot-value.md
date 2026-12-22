# Prescribing the value at one extra knot in a six-cell LP correction

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

## 1. Admissible times and prescribed values

We use the second six-cell family as defined in [A], §§1–2 and 5. We restrict its parameters to

$$
\theta\in\mathbb Q,\qquad \sqrt2<\theta\le2,\qquad
\beta=(1,2),\qquad \gamma=(-\theta,-\theta,-\theta-3)
$$

Keep the integer knots $0,\ldots,6$ and insert exactly one knot in the interior of a cell, at time $t=i+r$ with $i=0,\ldots,5,\ 0<r<1$. Adjacent closed intervals share a single value at their common endpoint. Interpolate affinely on each piece. At every time the path must satisfy the equations, remain nonnegative, lie in the closed unit ball of $\ell^\infty$ centred at the origin and have cost at most 4. At the extra knot we require the vector of decision variables to have different left and right slopes.

Fix the time and value of the extra knot. We say that the **prescribed value extends** if there is a choice of values at all integer knots that gives an admissible correction on the full interval. If only the time is prescribed, we may also choose the value at the extra knot. Write

$$
\rho=\sqrt2-1,\qquad p=\theta-1,\qquad
\kappa=\frac{\theta^2-2}{2},\qquad r_*=\frac{\kappa}{p+\kappa}.
$$

Then $0<\rho<p\le1$. The set of admissible times, measured from time zero, is

$$
\boxed{[r_*,1)\ \cup\ (1,2).}
$$

This classification of times follows from [B], §§2–3, and [C], §§1–4. Here we determine exactly which **values at the extra knot** extend in each of the two cells. For a rational time and a prescribed rational value, we show that a rational extension exists whenever a real one does. We also find the smallest possible jump in the slope of one coordinate, measured in absolute value. The example in §4 shows why a condition that is necessary for the fixed endpoints in [B], §3.2, need no longer hold when the endpoints are free.

## 2. Why only the first two cells can work

Write $q_{jk}$ for an option mass, with the group index first, and $\lambda_j(t)=\max(0,1-|t-j|)$ for the total mass of the group. The equations $\sum_k q_{jk}+d_j=\lambda_j(t)$ and $h-\sum_j d_j=1$ in [A], §1, together with nonnegativity and the ball constraint, force $d_j=0,\ h=1$. Conversely, with these auxiliary values, nonnegative option masses with the prescribed group totals satisfy the ball constraint. The group totals force the omitted entries in the extra knot vectors of §§3–4 to be zero. Using the option coefficients from [A], §1, we write the budget slack (the cost ceiling minus the cost) as $S=\sum_{jk} g_{jk}q_{jk}$. At the integer knots write

$$
\ell=q_{12}(1),\qquad u=q_{22}(2),\qquad
(q_{31},q_{32},q_{33})(3)=(1-v-f,v,f)
$$

Each probability vector has nonnegative entries.

At time $2+s$, group 2 contributes $s[(1-s)+q_{22}(2+s)]$ to the slack. Group 3 has mass $s$ and each of its coefficients is at most $-\theta(1-s)+3s$. Thus the estimate in [B], §2, gives

$$
0\le S(2+s)/s\le (1-\theta)(1-s)+q_{22}(2+s)+3s\qquad(0<s\le1)
$$

Taking the limit from the right at time 2 and using continuity gives $u\ge p$. This argument applies even if the path bends inside $[2,3]$.

If the path is a single chord on $[0,1]$, its slack is $S=2(1-t)^2-2(1+\ell)t(1-t)+t^2$. The budget holds throughout this cell if and only if $\ell\le\rho$. Indeed, the slack equals $(\sqrt2(1-t)-t)^2+2(\rho-\ell)t(1-t)$, and the square vanishes at an interior point. On $[1,2]$ a single chord has slack $S(1+s)=(1-s)^2+(\ell-u)s(1-s)$, so the budget holds throughout that cell if and only if $\ell\ge u$.

If both cells remain undivided, we obtain the contradiction $p\le u\le\ell\le\rho$. This is the argument in [B] that rules out all four cells $[2,3],[3,4],[4,5],[5,6]$ as locations for the sole extra knot.

Both constructions below use the following integer knot values. At time 2 give group 2 the vector $(1-p,p)$. At every integer knot from time 3 onwards put all mass on the first option of the corresponding group. Do the same at time 0 and take $(1-\ell,\ell)$ at time 1. At each knot all other groups have zero mass. The general slack formula for a chord on $[2,3]$ is

$$
S(2+s)=(1+u-\theta-3f)s(1-s)+(2+v+f)s^2.
$$

Let $s\in[0,1]$ measure time from the left endpoint of each cell. With the chosen knot values, the cells from $[2,3]$ through $[5,6]$ have respective slacks

$$
2s^2,\qquad 2(1-s)^2,\qquad s^2,\qquad (1-2s)^2+s^2 .
$$

All four are nonnegative at both endpoints and throughout each cell. The group totals are affine on every piece, so interpolating the shared knot values preserves the equations on each closed piece. It also preserves nonnegativity and membership in the ball, and the pieces join continuously.

## 3. A prescribed value in the leftmost cell

At time $r$ the only option masses that can be nonzero have the form

$$
(q_{01},q_{11},q_{12})=(1-r,r-X,X)
$$

A real extension exists if and only if

$$
\boxed{0\le X\le U(r):=\min\{\rho r,\ pr-\kappa(1-r)\}.} \tag{1}
$$

If the upper bound is negative, the admissible set is empty. Otherwise $U(r)<r$.

The path is a single chord on $[1,2]$, so $\ell\ge u\ge p$. Put $x(t)=q_{12}(t)$. On the leftmost cell we have

$$
S(t)=2-6t+5t^2-2(1-t)x(t).
$$

With the extra knot value fixed, lowering $\ell$ to $p$ cannot decrease the slack on this cell. With $\ell=u=p$ the slack on $[1,2]$ is $(1-s)^2$, and we may use the remaining knot values from §2. Thus it suffices to test the path on which $x$ joins the three points $(0,0),(r,X),(1,p)$.

If $X\ge pr$, then $x(t)\ge pt$ throughout the cell. The slack is then negative at $t=\sqrt2/(1+\sqrt2)$, where the square in §2 vanishes. Hence $X<pr$. Extending the two affine pieces as lines across the entire cell gives

$$
x(t)=\max\{mt,\ p-B(1-t)\},\qquad m=X/r,\quad B=(p-X)/(1-r).
$$

The slack is the smaller of the two expressions obtained by substituting these lines. Thus the budget holds if and only if both expressions are nonnegative on all of $[0,1]$. The extended lines themselves need not be nonnegative. By §2 the first expression is nonnegative throughout the cell if and only if $m\le\rho$. With $z=1-t$ the second expression becomes

$$
(1-(2+p)z)^2+2(B-p-\kappa)z^2 .
$$

The square vanishes at the interior point $z=1/(2+p)$, so the second expression is nonnegative throughout the cell if and only if $B\ge p+\kappa$. This gives (1). Conversely, (1) also ensures $X<pr$, and the endpoint bounds on each piece give $0\le x(t)\le t$ for the actual path.

Consequently a time in the leftmost cell is admissible exactly when $r\ge r_*$. At the lower endpoint we must have $X=0$. The value $r_*=(\theta^2-2)/(\theta^2+2\theta-4)$ agrees with the threshold in [C].

## 4. A prescribed value in the cell $[1,2]$

At time $1+r$, let $w,Y$ denote the respective proportions of mass assigned to the second option within groups 1 and 2. The option masses are

$$
(q_{11},q_{12},q_{21},q_{22})
=((1-r)(1-w),(1-r)w,r(1-Y),rY),\qquad 0\le w,Y\le1.
$$

Put $T=r/(1-r)$. For $0\le L\le\rho$ and $w\ge p$ define

$$
G_L(w,T)=
\begin{cases}
w+1/T,&T(w-L)\le1,\\
L+2\sqrt{(w-L)/T},&T(w-L)>1 .
\end{cases}
$$

A real extension exists if and only if

$$
\boxed{p\le w\le1,\qquad 0\le Y\le\min\{1,G_\rho(w,T)\}.} \tag{2}
$$

### Necessity and sufficiency

Here $\ell\le\rho$ and $u\ge p$. Use local time $s=t-1$ and evaluate the masses below at time $1+s$. As in [B], §3.2, we have

$$
S(1+s)=(1-s)^2+s q_{12}-(1-s)q_{22}.
$$

On the right piece $r\le s\le1$ we have $q_{12}=w(1-s)$, and $q_{22}$ interpolates between $rY$ and $u$. The slack is $(1-s)R(s)$, where $R(s)=1-s+sw-q_{22}$ is affine. Once we have checked the budget at the join on the left piece, the only additional condition on the right piece is $R(1)=w-u\ge0$. This condition comes from the limit as $s\uparrow1$. The slack at time 2 itself is zero. Combining the limit condition with the lower bound from §2 gives $w\ge p>\rho$.

On the left piece $0\le s\le r$ we have

$$
q_{12}=\ell+\bigl((1-r)w-\ell\bigr)s/r,\qquad q_{22}=sY.
$$

Substituting $z=s/(1-s)$ gives

$$
\frac{S(1+s)}{(1-s)^2}=1+(\ell-Y)z+\frac{w-\ell}{T}z^2,\qquad 0\le z\le T .
$$

The ratio is positive at $z=0$. At all remaining points the budget holds if and only if

$$
Y\le\min_{0<z\le T}\left(\ell+\frac1z+\frac{w-\ell}{T}z\right)=G_\ell(w,T)
$$

The minimum occurs at $\min\{T,\sqrt{T/(w-\ell)}\}$. The two formulas agree when $T(w-\ell)=1$. Before minimization, the coefficient of $\ell$ in the expression is $1-z/T\ge0$. Hence $G_\ell\le G_\rho$, proving necessity of (2).

Conversely, suppose (2) holds. Choose $\ell=\rho,\ u=p$ and the remaining knot values as in §2. The left piece meets the budget up to and including the join. On the right piece, $R$ is nonnegative at both endpoints and hence throughout the piece. The slack on the first chord is exactly the square in §2, and the last four cells have the slacks given there.

If only the time is prescribed, then for every $0<r<1$ we may take $w=p,\ Y=0$. With this choice the expression on the left piece is nonnegative even for $\ell=0$.

### An example where freeing one endpoint changes the answer

The endpoints in [B], §3.2, give $\ell=0,\ u=1$. In that case the right piece requires $w=1$, and the left piece requires $rY\le\min\{r,2\sqrt{r(1-r)}\}$. Now take $\theta=2,\ r=9/10,\ w=1,\ Y=4/5$. The prescribed vector is

$$
(q_{11},q_{12},q_{21},q_{22})(19/10)=(0,1/10,9/50,18/25).
$$

Since $18/25>3/5$, this value fails the test with the fixed endpoints. Choose $\ell=1/3,\ u=1$ and take the remaining values as in §2. The normalized slack on the left piece is $1-7z/15+2z^2/27$. On $0\le z\le9$ it attains its minimum at the interior point $z=63/20$, with value $53/200>0$. The slack on the right piece is $14(1-s)^2/5$. Since $\ell<\rho$, the first chord also meets the budget. This gives a rational extension on all seven closed pieces.

For $\theta<2$ the earlier choice $w=p,\ Y=0$ also shows that an extension is possible with $w<1$.

## 5. Rational extensions and changes of slope

### Rational knot values

At the extra knot, the group corresponding to the right endpoint of the subdivided cell has total mass $r$. Thus $r$ is rational whenever every coordinate at every knot is rational. Conversely, suppose the prescribed value admits a real extension and both $r$ and that value are rational. We show that we can choose rational values at every integer knot. In (1), taking $\ell=u=p$ suffices. In (2), $w,Y,T$ are rational, but the construction used the irrational number $\rho$.

If $Y<G_\rho$, continuity allows us to move slightly below $\rho$ and choose a rational $\ell$. If $T(w-\rho)<1$, then even in the case $Y=G_\rho$, staying on the same branch leaves $G_\ell=w+1/T$ unchanged. The boundary $T(w-\rho)=1$ is impossible for rational $w,T$.

It remains to consider $T(w-\rho)>1$ with $Y=G_\rho$. Squaring and substituting $\rho^2=1-2\rho$ gives

$$
(Y^2+1-4w/T)+(4/T-2Y-2)\rho=0.
$$

Both coefficients are rational, so the coefficient of the irrational number must vanish. This gives $1/T=(1+Y)/2$. Yet $Y>\rho$ and $\rho>1/3$ imply

$$
1/T>(1+\rho)/2>1-\rho\ge w-\rho,
$$

contradicting the branch condition. Hence in every case we can choose a rational $\ell$. The choice $u=p$ and the other knot values in §2 are rational.

The times that allow rational values at every knot therefore form the intersection of the set in §1 with $\mathbb Q$. Its lower endpoint $r_*$ is rational and attained. Time 1 is excluded because it is already a knot. At $\theta=2$ we have $r_*=1/2,\ p=1$, and (2) forces $w=1$. By [C], §4, and (2), the set of real times that work for every parameter in the stated range is $[1/2,1)\cup(1,2)$. The knot values may depend on the parameter.

### The smallest absolute jump in slope

For the coordinate $q_{12}$, let $J$ denote the right slope minus the left slope at the extra knot. At each admissible time, minimizing the absolute jump over all admissible real knot values gives

$$
\begin{array}{c|c|c}
\text{Absolute time}&J&\min |J|\\ \hline
r&(\ell-X/r)/(1-r)>0&
\max\{(p-\rho)/(1-r),\kappa/r\}\\
1+r&(\ell-w)/r<0&(p-\rho)/r
\end{array}
$$

The first row follows from $\ell\ge p$ and (1), with equality in the bound at $\ell=p,\ X=U(r)$. The second follows from $\ell\le\rho,\ w\ge p$ and (2), with equality at $\ell=\rho,\ w=p,\ Y=0$. In both cells every admissible extension has a genuine change of slope. These minima concern only the indicated coordinate.

At any rational admissible time, restricting the knot values to rational vectors leaves the infimum unchanged. In the first row the two upper bounds in (1) coincide at

$$
r_c=\frac{\kappa}{\kappa+p-\rho}=\frac{\theta+\sqrt2}{\theta+\sqrt2+2}
$$

Since $r_c/(1-r_c)=(\theta+\sqrt2)/2$ and $\theta$ is rational, $r_c$ is irrational. For $r\le r_c$ we have $U(r)=pr-\kappa(1-r)$, so rational knot values attain the minimum. For $r>r_c$ the minimum requires $X=\rho r$, an irrational value. We can approach this upper bound from below with rational values, so the infimum is not attained over the rationals. In the second row the minimum requires $\ell=\rho$, again irrational. We can keep $w=p,\ Y=0$ fixed and take rational values of $\ell$ approaching this bound from below. Here too, rational knot values approach the minimum without attaining it.

## 6. Arithmetic checks and scope

We evaluated $g$ and the masses at both endpoints of each piece directly from the option table in [A], §1, and the chosen knot values. With subscripts $L,R$ for the two endpoints, we formed $A=g_L\cdot q_L,\ H=g_L\cdot q_R+g_R\cdot q_L,\ C=g_R\cdot q_R$. In the local coordinate $\xi\in[0,1]$ running from 0 at the left endpoint to 1 at the right, the slack is $A(1-\xi)^2+H\xi(1-\xi)+C\xi^2$. We checked the group totals, nonnegativity and the ball constraint at both endpoints of every piece. On each of the seven closed pieces we required $A,C\ge0$ and checked that either $H\ge0$ or $H^2\le4AC$ held. We determined all signs exactly in $\mathbb Q(\sqrt2)$.

- We used $\theta=10/7,3/2,5/3,7/4,2$. For each parameter we took the union of the times $r=k/10$ for integers $1\le k\le9$ and the list $1/3,2/3,3/4,19/20,99/100,r_*,r_*/2,(1+r_*)/2$.
- In the leftmost cell we tested $X=kr/8$ for integers $0\le k\le8$ and both upper bounds in (1), keeping the distinct values in $[0,r]$. With $\ell=u=p$, the construction was admissible in 269 of 851 cases. All 851 results agreed with (1).
- In the next cell we used $w\in\{0,1/3,1/2,2/3,3/4,1,p,(1+p)/2\}$ and $Y\in\{0,1/3,1/2,2/3,4/5,1,w+1/T\}\cap[0,1]$. With $\ell=\rho,\ u=p$, the construction was admissible in 1,615 of 3,432 cases. All 3,432 results agreed with (2). In each admissible case we also verified a rational extension with the same prescribed value by taking $\ell=\lfloor 2^n\sqrt2\rfloor/2^n-1$ for some integer $0\le n\le7$.

In the example in §4, changing only the value at time 1 changed the coefficients $(A,H,C)$ on the left piece from $(1,-13/25,7/250)$ to $(1,-11/50,7/250)$. The other six pieces met the budget in both cases.

These finite checks concern the explicit extensions. The inequalities in §§2–4 prove necessity for arbitrary choices of the integer knot values. The results apply only to one extra interior knot in the specified family. We do not address general variation of the five connection coefficients, multiple extra knots or optimization of a slope change across all coordinates.

## Related notes

- [A] *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2 for the equations, option table and slack on a chord, and §5 for the parameters and the obstruction on the fixed grid.
- [B] *Moving an extra knot in a six-cell LP correction*, §2 for the right-hand limit that rules out the last four cells, and §3.2 for the test with fixed endpoints and the extension to the full interval.
- [C] *A sharp threshold for an extra knot in the leftmost cell of a six-cell LP correction*, §§1–4, especially §§3–4 for the threshold, attainment at the lower endpoint and rationality.
