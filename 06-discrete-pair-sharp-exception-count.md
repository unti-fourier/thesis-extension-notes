# Exactly k exceptional rows can be necessary for k recurrent weights

**Work in progress (WIP).** The mathematical argument and the full English text have passed an independent written check. Unrefereed. Priority unassessed. The results of this note have not been verified in Lean.

For each positive integer $k$, the worst-case number of exceptional capacities needed to preserve the sharp amenability constant is exactly $k$. This holds even for integer weights, with each exceptional weight occurring just once. In the examples, deleting any one exception strictly increases the maximum common mass, and the full problem has a unique maximizing measure with all $k$ labels in its support.

The upper bound is a dimension argument. To prove sharpness for $k\ge2$, we keep all recurrent rows and, for each recurrent capacity, add a nearby exceptional capacity in an adjacent gap. Curvature makes the recurrent rows slack, while positive dual prices make every exceptional row necessary. Section 3 gives a small four-label certificate independent of the general construction.

## 1. Model and upper bound

Let $D$ be a set of $k\ge1$ distinct positive numbers and $E$ a finite set of other positive numbers. A weight sequence on $\mathbb N$ takes every value in $D$ infinitely often, every value in $E$ a positive finite number of times, and no other values. Throughout, deletion of an exceptional capacity removes all its occurrences. The order of the sequence is immaterial.

For a finitely supported complex kernel $f$ on the discrete pair groupoid, the coordinates $T_{ij}=w_j f(i,j)$ turn convolution into matrix multiplication. Use the completion $A_w$ in the two-sided raw $I$-norm

$$
\|T\|_I=\max\left\{\sup_i\sum_j|T_{ij}|,\quad
\sup_j\frac{1}{w_j}\sum_i w_i|T_{ij}|\right\}.
$$

For capacity $c>0$ let $K_c\subseteq\mathbb R_+^D$ be the closed convex downward hull of the finite slot vectors

$$
\sum_r\frac{\ell_r^2}{c d_r} e_{d_r},\qquad
d_r\in D,\quad 0\le\ell_r\le d_r,\quad\sum_r\ell_r\le c .
$$

Here $e_d$ denotes the unit vector at label $d$. Labels may repeat and the empty list is allowed. Downward closure permits coordinatewise decreases within the nonnegative orthant. Each hull is compact because $\ell_r^2/d_r\le\ell_r$ bounds the total mass by one. For $S\subseteq E$ write

$$
K(S)=\bigcap_{c\in D\cup S}K_c,\qquad
M(S)=\max_{x\in K(S)}\mathbf1^{\mathsf T}x.
$$

The [common-measure formula](06-discrete-pair-groupoid-common-measure-constant.md), in the section “The sharp constant”, gives $\mathrm{AM}(A_w)=1/M(E)$, where $\mathrm{AM}$ is the infimum of uniform bounds for approximate diagonals in the completed projective tensor product. Indeed the finite cluster set is $D$. The exceptional capacities occur as outer rows only. Measures carried by this finite set have the ordinary coordinate topology under weak convergence. A common positive multiple of any one $e_d$ is feasible, by taking one slot of length $\min(c,d)$ at each of the finitely many distinct capacities and decreasing its mass as needed. Thus the reciprocal is finite.

**Proposition 1.** One always has

$$
M(E)=\min_{\substack{S\subseteq E\\ \lvert S\rvert\le k}}M(S).
\tag{1}
$$

**Proof.** Call the right side $z$. The inequality $M(E)\le z$ follows by removing constraints. In the affine hyperplane $\mathbf1^{\mathsf T}x=z$ of dimension $k-1$, take the sections of $K(\varnothing)$ and of each $K_c$ for $c\in E$. Every subfamily of at most $k$ sections intersects, by taking a maximizer for the corresponding exceptions with all recurrent rows imposed and scaling down to mass $z$.

If a minimal empty subfamily existed, it would have at least $k+1$ members. For each of $k+1$ distinct members choose a point in all the other members of that subfamily. The points are affinely dependent. Splitting a nonzero affine dependence into its positive and negative parts and normalizing gives a common point of two convex hulls on disjoint groups of the chosen points. For every member, one of these groups lies entirely in it. This contradicts emptiness and proves (1).

This extends the fixed-mass argument of [the three-row note](06-discrete-pair-three-essential-exceptional-rows.md), Section 2. The conclusion concerns the value. It need not preserve the whole feasible set. For $k=1$, take $D=\{2\}$ and $E=\{3\}$. The masses without and with the exception are $1$ and $5/6$, respectively. At capacity $3$, concentrating the lengths up to their cap $2$ maximizes the sum of squares at lengths $2,1$.

**Extension of (1) to a finite set of cluster labels.** The minimum in (1) still exists when $E$ is countably infinite, provided $\inf_i w_i>0$, every label in $D$ is recurrent, each value in $E$ occurs finitely often, and the entire set of finite tail cluster values is $D$. The assumption on cluster values ensures that all subsystems use the same $k$ labels.

First replace the minimum by an infimum $z$. By the finite case every finite subsystem admits mass $z$. The corresponding closed sections in the compact set $K(\varnothing)$ have the finite intersection property, so $M(E)=z$.

To obtain a minimum, take a sequence $S_n$ of at most $k$ exceptions with $M(S_n)\to z$. Pass to a subsequence of constant cardinality along which every position in the ordered lists converges in $[0,\infty]$. Any finite limit outside $D$ must be an eventually constant exceptional value, since otherwise infinitely many distinct capacities would approach it. Collect those exceptional limits in $S_*$. Each other position tends to some $d\in D$ or to infinity.

For $x\in K_d$ and $c>0$, scaling each length in a list at $d$ by $\min(1,c/d)$ gives $\min(c/d,d/c)x\in K_c$. Copying the original list $\lfloor c/d\rfloor$ times gives $(d\lfloor c/d\rfloor/c)x\in K_c$. Both statements pass from lists to the whole hull because the preimage of $K_c$ under nonnegative scalar multiplication is closed, convex and downward closed. The first factor tends to one as $c\to d$, the second as $c\to\infty$ with any fixed $d\in D$. Taking the minimum of one and the applicable factors over the finitely many positions yields $\rho_n\to1$ with $\rho_n K(S_*)\subseteq K(S_n)$ for large $n$. Hence $z\ge M(S_*)$, proving attainment. This argument counts the available labels. Bounding only the support of a particular optimizer would give no such dimension bound by this proof.

## 2. From prices to actual rows

Write $m=\min D$. For $m\le c<2m$, set $H_c=m^2+(c-m)^2$ and use the prices

$$
b_c(d)=
\begin{cases}
d/c,&c\le d,\\[1mm]
\displaystyle\frac{c}{d}\left(1-\frac{(c-d)^2}{H_c}\right),&d<c.
\end{cases}
$$

**Row test.** Every $x\in K_c$ satisfies $b_c\cdot x\le1$. Conversely, this inequality implies $x\in K_c$ for $x\ge0$ satisfying

$$
\sum_{d>m} x_d\,\frac{\max(c,d)}{\min(c,d)}\le1 .
\tag{2}
$$

**Proof.** The price per squared length is positive and at most $1/H_c$. For $c\le d$ use $H_c\le c^2$. For $d<c$ use $H_c\le d^2+(c-d)^2$, since $d\ge m>c/2$. Equality in the price bound holds at $m$.

Fill spare capacity with additional slots of label $m$. With those labels fixed, moving length between any two strictly fractional slots to one of the two endpoints can only increase or preserve price for a suitable choice of endpoint, by convexity. Repetition leaves at most one fractional slot. At most one slot is full since $c<2m$. If none is full the single positive length $c$ has price one. A full slot of label $d\le c$ contributes $1-(c-d)^2/H_c$ and the remainder costs at most $(c-d)^2/H_c$. The bound passes to the hull by continuity, linearity and positivity.

For the converse use length $\min(c,d)$ at $d$ and length $(c-d)_+$ at $m$, where $s_+=\max(s,0)$. The remainder is less than $m$. The resulting vector

$$
V_{cd}=\frac{\min(c,d)}{\max(c,d)}e_d+
\frac{(c-d)_+^2}{cm}e_m
$$

has price one, including when $d=m$. For $d>m$ give $V_{cd}$ weight $x_d\max(c,d)/\min(c,d)$, and give the remaining weight to $V_{cm}$. The mixture agrees with $x$ off $m$ and has price one. Its $m$-coordinate can therefore be decreased to $x_m$.

This uses the two-slot construction of Section 3 of the three-row note with a pointwise check of the mixing weights. We use sufficiency only where (2) is verified.

## 3. Four recurrent weights and four essential exceptions

Take $D=(15,18,20,22)$ in this coordinate order and $E=\{16,17,21,25\}$. The price inequalities $n_c\cdot x\le h_c$ below have $n_c/h_c=b_c$.

| $c$ | $n_c$ | $h_c$ |
|---:|:---|---:|
| 15 | (15,18,20,22) | 15 |
| 16 | (960,1017,1130,1243) | 904 |
| 17 | (4335,4122,4580,5038) | 3893 |
| 18 | (135,117,130,143) | 117 |
| 20 | (180,164,150,165) | 150 |
| 21 | (735,686,637,638) | 609 |
| 22 | (990,946,891,822) | 822 |
| 25 | (495,506,495,474) | 429 |

The first line in each of the next two tables uses all rows. Each subsequent line drops just the indicated exception. In the primal table $x=v/Q$ and $I$ lists the tight rows in order.

| Dropped | $v$ | $Q$ | $I$ | Maximum mass |
|---:|:---|---:|:---|---:|
| none | (103508,14457,29036,27797) | 200700 | (16,17,21,25) | 9711/11150 |
| 16 | (316936,52719,81412,91399) | 622800 | (15,17,21,25) | 30137/34600 |
| 17 | (364538,33285,115280,89705) | 692010 | (16,21,22,25) | 100468/115335 |
| 21 | (35270351,6814530,6412032,11092290) | 68388525 | (16,17,20,25) | 59589203/68388525 |
| 25 | (1654094,306075,467600,442295) | 3293550 | (15,16,21,22) | 159448/182975 |

Substitution gives $Qh_c-n_c\cdot v=0$ on $I$. The remaining slacks, in increasing order of the remaining nontight capacities, are given below. In all five cases $x_{15}>1/2$ and the total mass is less than one. Every capacity-to-label ratio and its reciprocal are at most $5/3$, so the sum in (2) is less than $5/6$. This verifies all actual rows. In particular, at $c=25$ we have $15c>18^2$, outside the uniform sufficient range in the three-row note. The pointwise mixture check still applies.

| Dropped | Remaining slacks | $a$ in order $I$ | $L$ | $\det(n_c)_{c\in I}$ |
|---:|:---|:---|---:|---:|
| none | (5400,67200,160707,105948) | (2156,734,5575,27875) | 23147400 | -2083266000 |
| 16 | (259500,432969,634716) | (539,9,50,250) | 207600 | -74736000 |
| 17 | (33840,43980,632595) | (3564,2475,3670,7237) | 12456180 | 224211240 |
| 21 | (1840050,22898400,20191788) | (1663,2942,33450,97005) | 68388525 | -1025827875 |
| 25 | (19761300,2195700,2980605) | (7237,252,175,625) | 1097850 | -19761300 |

For each line the positive integers $a_c$ satisfy $\sum_{c\in I}a_c n_c=L\mathbf1$. Thus $\sum_{c\in I}a_c h_c/L$ bounds the mass from above and agrees with $\sum_j v_j/Q$. Equality forces every row in $I$ to be tight. The nonzero determinants give uniqueness.

The most restrictive triple drops $16$. Even this triple allows the strictly positive extra mass

$$
\frac{30137}{34600}-\frac{9711}{11150}=\frac{539}{7715800}.
$$

Removing further constraints cannot decrease the maximum. The full problem has $\mathrm{AM}(A_w)=11150/9711$, strictly larger than the constant for every proper subsystem of exceptions.

## 4. A sharp family in every dimension

**Theorem 2.** Let $N=k-1\ge1$ and choose an integer $m\ge4N$. For $0\le i\le N$ set

$$
d_i=m+i,\qquad \varepsilon=\frac{1}{256m^2},\qquad
\tau_i=
\begin{cases}
i+\varepsilon,&i<N,\\
N-\varepsilon,&i=N,
\end{cases}
\qquad c_i=m+\tau_i .
$$

Use $D=\{d_0,\ldots,d_N\}$ and $E=\{c_0,\ldots,c_N\}$. All exceptions are distinct and disjoint from $D$, including for $N=1$. The maximizing common measure is unique and strictly positive at every label. For every $i$,

$$
M(E\setminus\{c_i\})-M(E)\ \ge\ \frac{1}{2^{19}m^8}>0.
\tag{3}
$$

Multiplying all weights and lengths by $256m^2$ preserves each slot mass and gives integer weights. With $m=4N$ the largest weight is $O(k^3)$. Thus the number in (1) cannot be replaced by a smaller number for any $k$.

### 4.1. Row identities and curvature

Index coordinates by $j=0,\ldots,N$. Write $b(t)_j=b_{m+t}(d_j)$ and let $B$ have rows $b(i)$ and $R$ have rows $b(\tau_i)$. We first control $B$ and then the displacement to $R$.

For $0\le t,j\le N$, allowing real $j$ for the derivative estimates, set

$$
A_t=1+t/m,\qquad
Q(t,j)=\frac{t(t-j)_+^2}{(m^2+t^2)A_j},\qquad
L(t,j)=(t-j)_+-Q(t,j).
$$

We use the triangular change of variables from the consecutive-weight calculation. In the present notation the two price branches give

$$
C(t)_j:=A_t b(t)_j=A_j+\frac{2}{m}L(t,j).
\tag{4}
$$

For $j<t$ use $1-(m+t)^2/(m^2+t^2)=-2mt/(m^2+t^2)$. For $j\ge t$ both sides equal $A_j$. Denote by $C$ the matrix with rows $C(i)$.

The function $Q$ is continuously differentiable and separately convex, with

$$
0\le Q_t\le\tfrac14,\qquad 0\le -Q_j\le\tfrac14,\qquad
Q_{tt}(t,0)\ge4t/m^2,\qquad Q_{jj}(N,j)\ge N/m^2.
\tag{5}
$$

Use one-sided derivatives at the outer endpoints. To check this, put $u=t/m$, $v=j/m$ and $g(u)=u/(1+u^2)$. Then $Q=m g(u)(u-v)_+^2/(1+v)$ and $0\le u,v\le1/4$. For $u>v$, use $0\le g'\le1$ and $g''\ge-6u$. The two signed first derivatives $Q_t$ and $-Q_j$ are nonnegative and bounded by $3u^2$ and $2u^2+u^3$, respectively. For convexity,

$$
\partial_u^2\!\left[g(u)(u-v)^2\right]\ge2g(u)-6u^3>0,\qquad
\partial_v^2\!\left[\frac{(u-v)^2}{1+v}\right]=\frac{2(1+u)^2}{(1+v)^3}.
$$

Both first derivatives match zero at the diagonal. For the quantitative bounds, with $U=N/m$,

$$
Q_{tt}(t,0)=\frac{2u(3-u^2)}{m(1+u^2)^3},\qquad
Q_{jj}(N,j)=\frac{2N(1+U)^2}{m^2(1+U^2)(1+v)^3}.
$$

The first is at least $4u/m$ and the second at least $2N/[m^2(1+U^2)(1+U)]$, as required.

### 4.2. Both unperturbed systems have a positive margin

Consider $Bx=\mathbf1$ and $B^{\mathsf T}y=\mathbf1$. Put $z_i=A_N y_i/A_i$. Taking row zero and column $N$ as references in (4) gives the equivalent systems

$$
\begin{aligned}
\sum_j A_jx_j&=1,& \sum_j L(i,j)x_j&=i/2,\\
\sum_i z_i&=1,& \sum_i L(i,j)z_i&=(N-j)/2 .
\end{aligned}
\tag{6}
$$

The diagonal steps use $L(i,i-1)=1-Q(i,i-1)\ge3/4$ by (5). The first system determines $x_0,\ldots,x_{N-1}$ in order and then $x_N$ by normalization. The second determines $z_N,\ldots,z_1$ in reverse order and then $z_0$. In particular $B$ is nonsingular. The initial entries are

$$
x_0=(1+m^{-2})/2>1/2,\qquad z_N=1/[2L(N,N-1)]\ge1/2.
$$

Let $\Delta_1^2,\Delta_2^2$ denote centered second differences of step one in the respective arguments. At $1\le j<N$, taking the differences of the two equations involving $L$ yields

$$
\begin{aligned}
(1-Q(j+1,j))x_j&=\sum_{\ell<j}\Delta_1^2Q(j,\ell)x_\ell,\\
(1-Q(j,j-1))z_j&=\sum_{i>j}\Delta_2^2Q(i,j)z_i .
\end{aligned}
\tag{7}
$$

Indeed the second difference of the positive part picks out just the diagonal coordinate. The right-hand coefficients are nonnegative. For the terms $\ell=0$ and $i=N$, use (5) and the identity

$$
\Delta^2 f(s)=\int_{-1}^1(1-|r|) f''(s+r)\,dr .
$$

Induction in the two respective directions gives $x_j\ge2j/m^2$ and $z_j\ge N/(2m^2)$ for $1\le j<N$. This range is empty when $N=1$.

Subtract the last two primal rows in (6), and subtract the dual equation at $j=1$ from the one at $j=0$. The nonzero coefficients of these differences are at least $3/4$ by (5). Thus

$$
\sum_{j<N}x_j\le2/3,\qquad \sum_{i>0}z_i\le2/3.
$$

Since $1\le A_i\le5/4$, normalization gives $x_N\ge(1-(5/4)(2/3))/(5/4)=2/15$ and $z_0\ge1/3$. With $y_i=A_i z_i/A_N$ we get

$$
\min_i\{x_i,y_i\}\ge1/(4m^2),\qquad
\|x\|_1,\ \|y\|_1\le1.
\tag{8}
$$

### 4.3. Conditioning and displacement

For induced matrix norms we claim

$$
\|B^{-1}\|_1,\ \|B^{-1}\|_\infty\le8m .
\tag{9}
$$

For $Cw=f$, the equations are $\sum_j A_jw_j=f_0$ and $\sum_j L(i,j)w_j=m(f_i-f_0)/2$. Use the latter at $i=1$ and then take centered second differences for $1\le i<N$. On $w_0,\ldots,w_{N-1}$ the result is

$$
(I-P)w_{<N}=\frac m2(f_1-f_0,\Delta^2 f_1,\ldots,\Delta^2 f_{N-1})^{\mathsf T}.
$$

When $N=1$ the centered differences are absent in both calculations. The nonnegative matrix $P$ has entries $P_{0j}=Q(1,j)$ and $P_{ij}=\Delta_1^2 Q(i,j)$ for $1\le i<N$. Each column sum telescopes to $Q(N,j)-Q(N-1,j)\le1/4$. The vector in parentheses has $\ell^1$ norm at most $4\|f\|_1$ by counting absolute coefficients. Hence $\|w_{<N}\|_1\le(8m/3)\|f\|_1$, and $|w_N|\le\|f\|_1+\|w_{<N}\|_1$.

For $C^{\mathsf T}w=f$ we have $\sum_i w_i=f_N/A_N$ and

$$
\sum_i L(i,j)w_i=\frac m2(f_j-A_j f_N/A_N).
$$

On $w_1,\ldots,w_N$ take the centered differences at $1\le j<N$ followed by the equation at $j=N-1$. The affine term drops out of the differences. The vector in parentheses now has entries $\Delta^2 f_j$ followed by $f_{N-1}-A_{N-1}f_N/A_N$. Its norm has the same bound. The nonnegative matrix subtracted from the identity has entries $\Delta_2^2 Q(i,j)$ in row $j<N$, column $i$, and $Q(i,N-1)$ in row $N$, column $i$. Column sums telescope to $Q(i,0)-Q(i,1)\le1/4$. The same estimates apply with $w_0$ as the last unknown. Thus both $C^{-1}$ and $C^{-\mathsf T}$ have induced $1$-norm at most $1+16m/3$. As $C=\operatorname{diag}(A_i)B$ and $m\ge4$, this proves (9).

Write $H=R-B$. Within any open unit gap (4) gives

$$
b'_j(t)=\frac{2L_t(t,j)-b(t)_j}{mA_t},\qquad
0\le L_t\le1,\qquad 0<b(t)_j\le5/4,
$$

where $b'_j$ denotes differentiation of entry $j$. The prices are continuous at the endpoints. So $|H_{ij}|\le2\varepsilon/m$ and both induced norms of $B^{-1}H$ are at most $16k\varepsilon<1/2$, since $k\le m$. The geometric series for $(I+B^{-1}H)^{-1}$ gives

$$
\|R^{-1}\|_1,\ \|R^{-1}\|_\infty\le16m .
$$

Put $x'=R^{-1}\mathbf1$ and $y'=R^{-\mathsf T}\mathbf1$. From $x'-x=-R^{-1}Hx$ and the transposed calculation for $y$, (8) gives

$$
\|x'-x\|_\infty,\ \|y'-y\|_\infty\le32\varepsilon .
$$

Consequently every coordinate of both vectors is at least $1/(8m^2)$, $x'_0>3/8$, and $\|x'\|_1\le1+32k\varepsilon<3/2$.

### 4.4. Why every recurrent row is slack

Use the scaled excess

$$
F(t)=A_t\big(b(t)\cdot x'-1\big)
=\sum_j C(t)_j x'_j-A_t.
$$

It is concave on each closed unit gap by (4), since the positive parts are affine there and the $Q$ terms are convex. We have $F(\tau_i)=0$. On the open gaps, $|F'|=|2\sum_j L_t(t,j)x'_j-1|/m\le2/m$. Thus $|F(i)|\le2\varepsilon/m$ at every integer, including $N$.

For $0\le i<N$ put $s=i+1/2$. By (5), $Q(t,0)-2t^3/(3m^2)$ is convex. Therefore

$$
\frac{Q(i,0)+Q(i+1,0)}2-Q(s,0)\ge\frac{s}{2m^2}\ge\frac{1}{4m^2}.
$$

All the other $Q$ terms contribute with the same sign. Using $x'_0>1/4$ gives

$$
F(s)\ge-\frac{2\varepsilon}{m}+\frac{2x'_0}{4m^3}
\ge\frac{15}{128m^3}.
$$

For each $i<N$ use the midpoint to its right, and for $i=N$ use the midpoint to its left. In either case $\tau_i=(1-2\varepsilon)i+2\varepsilon s$. Concavity yields

$$
0=F(\tau_i)\ge (1-2\varepsilon)F(i)+2\varepsilon F(s),
\qquad
1-b(i)\cdot x'=-F(i)/A_i\ge\frac{3\varepsilon}{16m^3}.
\tag{10}
$$

In particular $b(0)_j=A_j\ge1$ gives $\sum_j x'_j\le1$. All ratios in (2) are at most $5/4$. For any nonnegative vector of mass at most one with first coordinate greater than $1/4$, the left side of (2) is less than $15/16$. Thus (10) and $Rx'=\mathbf1$ give actual feasibility in every row.

### 4.5. Optimality and a witness for every deletion

Every feasible $v$ satisfies $Rv\le\mathbf1$. Hence

$$
\mathbf1^{\mathsf T}v=(y')^{\mathsf T}Rv\le(y')^{\mathsf T}\mathbf1
=\mathbf1^{\mathsf T}x'.
$$

Since $y'>0$, equality forces $Rv=\mathbf1$. Invertibility gives $v=x'$. This proves uniqueness for the maximizing common measure and for its normalization to a probability. No uniqueness of approximate diagonals is asserted.

Delete the exception $c_i$ and put

$$
\eta=\frac{\varepsilon}{256m^4},\qquad
v=x'+\eta R^{-1}e_i .
$$

Here $e_i$ selects row $i$ of the exceptional system. Then $Rv=\mathbf1+\eta e_i$, and

$$
\|v-x'\|_1\le16m\eta=\frac{\varepsilon}{16m^3}.
$$

Since $\varepsilon/(16m^3)<1/(8m^2)$ and $\varepsilon/(16m^3)<1/8$, the coordinate bounds in Section 4.3 give $v>0$ and $v_0>1/4$. Every recurrent price changes by at most $20m\eta<3\varepsilon/(16m^3)$. Thus (10) keeps every recurrent row below price one. Row zero again bounds total mass by one, so (2) realizes $v$ in all remaining rows. Finally

$$
\mathbf1^{\mathsf T}(v-x')=\eta y'_i\ge\frac{\eta}{8m^2}=\frac1{2^{19}m^8}.
$$

This proves (3). The construction uses rational matrices and one explicit deletion direction per row. The gap in (3) is a lower bound, with no claim of sharpness for its size.

## 5. Scope of the checks

The sharp examples have finite weight ranges. The proof uses actual slot mixtures in both the full and reduced systems. The reduction preserves the optimal value with all recurrent rows retained. Section 1 states additional hypotheses for its extension to infinitely many distinct exceptions.

The four-label tables were checked by exact rational arithmetic, including the tight rows, all remaining slacks, the mixing weights, the dual identities and the determinants. As a supplementary check of the family, the inverse estimates, positive margins, recurrent slack and all deletion witnesses were tested at $m=4N$ for $N=1,2,3,4,5,6,8,10,12,15,20$, and at $m=4N+1$ and $m=11N$ for $N=1,3,6$. The proof for arbitrary $N$ is the argument in Section 4. The general common-measure formula is used as an earlier result. No formal verification or claim of priority is made for the sharp count.
