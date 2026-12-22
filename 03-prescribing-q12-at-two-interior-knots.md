# Prescribing only q₁₂ at two interior knots in the second six-cell LP family

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. The result has not been verified in Lean. Priority is unconfirmed.*

## 1. The question and the result

We use the second six-cell family described in [A], §§1–2 and 5, and [T], §§1–2. Take $\theta\in\mathbb Q,\ \sqrt2<\theta\le2$ and put $p=\theta-1,\ \rho=\sqrt2-1$. Thus $0<1/3<\rho<p\le1$.

Keep the integer knots $0,1,\ldots,6$ and insert exactly two more, at $a\in(0,1)$ and $1+b$ with $0<b<1$. We prescribe two values of the same coordinate and write the second as a proportion of its group total.
\[
q_{12}(a)=X,\qquad q_{12}(1+b)=Z,\qquad w=\frac{Z}{1-b}.
\]
We may choose the values at all integer knots. The value of $q_{22}$ at the second extra knot is also free. Adjacent closed intervals share a single value at their common endpoint, and we interpolate affinely on each interval. At each of the two extra knots, the vector of decision variables must have different left and right slopes.

**Simultaneous extension theorem.** An admissible correction of this form exists on the whole interval $[0,6]$ if and only if
\[
\boxed{0\le X\le M(a),\qquad (1-b)p\le Z\le1-b.} \tag{1}
\]
Here $a_0=2-\sqrt2$ and
\[
M(a)=
\begin{cases}
a & 0<a\le 1/3,\\
(1-a)/2 & 1/3<a\le 1/2,\\
(2-6a+5a^2)/(2(1-a)) & 1/2<a\le a_0,\\
\rho a & a_0<a<1 .
\end{cases} \tag{2}
\]
The two prescribed values in (1) can attain their respective upper bounds simultaneously. We can choose the correction so that $q_{12}$ itself changes slope at both extra knots. If $a,b,X,Z$ are also rational, we can take every coordinate at every knot to be rational.

The left side is $[0,1]$. The right side is $[1,6]$, including the last four cells. Suppose each side admits an extension when it may choose its own value at time 1. Then the two sides admit a common extension. The proof uses the budget on the entire right side and the freedom to choose $q_{22}(1+b)$.

## 2. Data and budget slack

For each group $j=0,\ldots,6$ the prescribed total mass is $\lambda_j(t)=\max(0,1-|t-j|)$. The option masses and the auxiliary variables are nonnegative and satisfy $\sum_k q_{jk}+d_j=\lambda_j(t)$ and $h-\sum_jd_j=1$. Under these constraints, membership in the closed unit $\ell^\infty$ ball centred at the origin is equivalent to $d_j=0,\ h=1$. Thus the shared vector at time 1 is determined by the group 1 masses $(1-\ell,\ell)$ and the auxiliary variables, where $\ell=q_{12}(1)\in[0,1]$.

The table gives the coefficients from [A], §1, for our choice of parameters. Each triple lists the values of $g_{jk}$ at times $j-1,j,j+1$. Ignore entries outside the interval, set the values at all remaining integer knots to zero and interpolate affinely on each cell.

| Group | Option 1 | Option 2 | Option 3 |
|---|---|---|---|
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-\theta,2,-1)$ | $(-\theta,3,-2)$ | $(-\theta-3,3,-1)$ |
| 4 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 5 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 6 | $(0,2,0)$ | | |

The unit cost of $q_{jk}$ is $4-g_{jk}$. The auxiliary variables have zero cost. Before imposing the ball constraint, the minimum cost is zero, attained at $q=0,\ d_j=\lambda_j,\ h=2$. Inside the ball, $\sum q_{jk}=1$, so the slack under the cost ceiling of 4 is $S=\sum g_{jk}q_{jk}$. We require $S\ge0$ at every time. Fix the auxiliary variables at the values forced by the ball constraint. If the group totals and nonnegativity hold at both endpoints of a closed piece, interpolation preserves the equations, nonnegativity and the ball constraint throughout the piece.

## 3. The exact set of shared values allowed by the left side

Necessarily $0\le X\le a$. At time $a$ the masses in groups 0 and 1 are forced to be $(q_{01},q_{11},q_{12})=(1-a,a-X,X)$. The graph of $x(t)=q_{12}(t)$ consists of the two segments joining the successive points $(0,0),(a,X),(1,\ell)$. The table gives
\[
S(t)=2-6t+5t^2-2(1-t)x(t),\qquad
D=S(a)=2-6a+5a^2-2(1-a)X .
\]

First allow the slopes at the extra knot to agree. Write $[v]_+=\max(v,0)$. For $0<t\le a$, setting $\eta=a/t-1\ge0$ gives
\[
(a/t)^2 S(t)=D+2(2-3a-X)\eta+2\eta^2 .
\]
For $a\le t<1$, setting $H=1-a,\ \xi=H/(1-t)-1\ge0$ gives
\[
(H/(1-t))^2 S(t)=D-2\big((2+\ell)H-1\big)\xi+\xi^2 .
\]
Each new variable ranges over $[0,\infty)$, and the omitted endpoints have $S(0)=2,\ S(1)=1$. Minimizing the two quadratics therefore shows that the budget holds throughout both closed pieces if and only if
\[
D\ge \tfrac12[3a+X-2]_+^2,\qquad
D\ge[(2+\ell)(1-a)-1]_+^2. \tag{3}
\]
The first inequality implies $D\ge0$. Before imposing a change of slope, the left side therefore allows precisely the following set of shared values.
\[
L_0=[0,1]\cap(-\infty,E],\qquad E=\frac{2a-1+\sqrt D}{1-a}. \tag{4}
\]
If $X\notin[0,a]$ or if the first inequality in (3) fails, set $L_0=\varnothing$. The set is also empty if $E<0$. For $q_{12}$ the jump in slope at the first extra knot, measured as the right derivative minus the left derivative, is
\[
J_a=\frac{\ell-X/a}{1-a}.
\]
The mass in group 0 is affine throughout the first cell, and the other mass in group 1 is $t-x(t)$. Hence the set of shared values that give a genuine change of slope is exactly $L=L_0\setminus\{X/a\}$.

### A closed formula for the upper bound

Under the mass bounds above, $L_0$ is nonempty if and only if (3) holds at $\ell=0$. Put $F(t)=(2-6t+5t^2)/(2(1-t))$. On the first piece, $x(t)=Xt/a$, so at every positive time on this piece the budget bounds $X/a$ from above by $F(t)/t$. With $z=t/(1-t)$, this ratio becomes $1/z-1+z/2$. It decreases up to $z=\sqrt2$ and increases thereafter. For $a\le a_0$ the first piece therefore gives the upper bound $F(a)$ on the prescribed mass, and for $a\ge a_0$ it gives $\rho a$.

On the second piece, put $\ell=0$ in (3). For $a\le1/2$ the identity $D-(1-2a)^2=(1-a)(1-a-2X)$ gives the upper bound $(1-a)/2$, and for $a\ge1/2$ the bound is $F(a)$. When $a\le1/2$ we have $(1-a)/2\le F(a)$. Imposing $X\le a$ as well gives a change of formula at $a=1/3$. For $1/2\le a\le a_0$ we have $F(a)/a\le1/2$, and for $a\ge a_0$ we have $\rho a\le F(a)$. Combining the bounds gives (2).

## 4. The right side admits every shared value when feasible

Put $u=q_{22}(2)$ and write the group 3 masses at time 3 as $(1-v-f,v,f)$. Since $[2,3]$ remains undivided, we have
\[
S(2+s)=(1+u-\theta-3f)s(1-s)+(2+v+f)s^2,\qquad 0\le s\le1.
\]
Taking the limit as $s\downarrow0$ in $S(2+s)/s$ shows that $u\ge p+3f\ge p$ is necessary.

On the second cell use local time $s=t-1$. We must have $0\le w\le1$. Writing $x=q_{12}(1+s),\ y=q_{22}(1+s)$ gives
\[
S(1+s)=(1-s)^2+sx-(1-s)y.
\]
For $b\le s\le1$, interpolation forces $x=w(1-s)$. Taking the limit as $s\uparrow1$ in $S(1+s)/(1-s)$ gives the necessary condition $w\ge u$. Thus if $w<p$, no choice of the value at time 1 allows an extension.

Conversely, suppose $p\le w\le1$. For any $\ell\in[0,1]$, at time $1+b$ choose the vector $(q_{11},q_{12},q_{21},q_{22})$ to be
\[
((1-b)(1-w),(1-b)w,b,0)
\]
and take $u=p$ at time 2. At each integer knot from time 3 onwards, put all the mass of the corresponding group on its first option. For $0\le s\le b$ we have $y=0$, so $S=(1-s)^2+sx\ge0$. For $b\le s\le1$ we have $y=p(s-b)/(1-b)$ and
\[
S=(1-s)(1-s+sw-y).
\]
The second factor is affine, with endpoint values $1-b+bw>0$ and $w-p\ge0$. On the last four cells, with $s\in[0,1]$ measured from the left endpoint of each cell, the respective slacks are
\[
2s^2,\qquad 2(1-s)^2,\qquad s^2,\qquad (1-2s)^2+s^2 .
\]
The budget holds throughout every closed piece. In this construction the slope of $q_{22}$ jumps by $p/(1-b)>0$, so the vector changes slope even when $\ell=w$. Thus if $p\le w\le1$, the set of shared values allowed by the right side is $[0,1]$. Otherwise it is empty. The jump in the slope of $q_{12}$ is $J_{1+b}=(\ell-w)/b$. Requiring a change of slope in this coordinate as well removes $\{w\}$ from the set.

## 5. Choosing a common value and obtaining rational knot values

Assume (1). If $X>0$, take $\ell=0$. By (3) this choice is admissible on the left, and $J_a<0,\ J_{1+b}<0$. If $X=0$, take $\ell=1/3$. Then $x(t)\le t/3$, so the slack on the left is at least
\[
(\sqrt2(1-t)-t)^2+2(\rho-1/3)t(1-t)
\]
and the jumps satisfy $J_a>0,\ J_{1+b}<0$. In both cases we can use the construction on the right without modification, and all coordinates agree at time 1. This proves sufficiency in (1). Necessity follows from §§3–4. For rational input, all the knot values chosen here are rational.

Condition (1) also follows if each prescribed value separately extends to the whole interval with only its own extra knot, as in [T]. In the problem with only the left extra knot, the undivided cell $[1,2]$ imposed $\ell\ge p$. We cannot impose this restriction when both extra knots are present. The next example shows why.

## 6. A rational example with a unique shared value

Take $\theta=2,\ a=b=1/2,\ X=1/4,\ Z=1/2$. Then $p=w=1$ and $D=0$, so (4) allows only $\ell=0$. The jumps in slope are $J_a=-1,\ J_{1+b}=-2$. With the choices in §4 the first four pieces have slacks
\[
\begin{array}{c|c}
0\le t\le1/2 &(1-2t)(2-3t)\\
1/2\le t\le1 &(1-2t)^2\\
0\le s=t-1\le1/2 &(1-s)^2+s^2\\
1/2\le s=t-1\le1 &2(1-s)^2
\end{array}
\]
and the last four cells have the slacks given in §4. If we keep only the left extra knot, the chord on $[1,2]$ must have nonnegative slack $(1-s)^2+(\ell-u)s(1-s)$. This requires $\ell\ge u\ge1$, making an extension impossible.

## 7. Checks and scope

Using the coefficient table in [A], we computed $A=g_L\cdot q_L,\ H'=g_L\cdot q_R+g_R\cdot q_L,\ C=g_R\cdot q_R$ from the coefficients and masses at the two endpoints of each piece. We used rational arithmetic to test nonnegativity of the slack on each entire closed piece by checking the three conditions $A\ge0,\ C\ge0,\ (H'\ge0\ \lor\ (H')^2\le4AC)$.

We used $G=\{i/12\mid i=0,1,\ldots,12\},\ G^\circ=G\setminus\{0,1\}$. For $a\in G^\circ,\ X/a,\ell\in G$, all 1,859 cases agreed with (3). For the 143 pairs $a,X/a$, the choices in §5 agreed with (2). For $\theta=10/7,3/2,5/3,2$ and $b\in G^\circ,\ w\in G\cup\{p\},\ \ell\in G$, we tested the explicit path in §4 in 7,579 cases. In each case the path met the budget if and only if $w\ge p$. We also checked the last four cells for all four values of $\theta$. We checked all eight pieces and the slope jumps in §6 separately. These finite calculations check the formulas. The analytic argument proves necessity even when all integer knot values are free.

The result concerns only this six-cell family with just $q_{12}$ prescribed at the two indicated locations. We draw no conclusion when $q_{22}$ at the second extra knot or values at the integer knots are also prescribed, or for general coefficients or other subdivisions.

### Versions consulted

- [A] *Pointwise feasibility and shared knot values in a six-cell LP family*, §§1–2, 5. SHA-256 402dcf375e1b947898ded7210a35fdb2f3f6732b435ba2a13feabce69dab0837
- [T] *Prescribing the value at one extra knot in a six-cell LP correction*, §§1–5. SHA-256 d687f2452bc2e821f9d06bf1376767e4ce16b29b2537b50f245bf511c1e24c58
