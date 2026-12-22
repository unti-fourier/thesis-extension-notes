# Irrational knot values for LP corrections with continuous rational data

*Work in progress. The mathematical argument and the full English text have passed independent written checks. The note has not been peer reviewed. This example has not been verified in Lean. Priority is unconfirmed.*

Can continuous rational data force irrational knot values when the grid is fixed? Yes. In the example below, every admissible correction that is affine on each of seven prescribed cells has an irrational coordinate at each of the six interior knots. Inserting the single rational knot $10/3$ permits rational values at every knot. We make no claim of minimality.

## 1. A fixed grid and a shared budget slack

Fix a rational matrix $A$ and a polyhedral norm $N$ given by the maximum of finitely many rational linear forms. Write $c(t)p$ for the objective and $\mathcal V(t)$ for its minimum over the full feasible set $P_t$. Define

$$
P_t=\{p\ge0:Ap=b(t)\},\quad Q_t=\{p\in P_t:N(p-z(t))\le R(t)\},\quad
D_t=\{p\in Q_t:c(t)p\le\mathcal V(t)+s(t)\}
$$

The right-hand side $b$, objective coefficients $c$, centre $z$, radius $R$ and allowance $s$ are all continuous on the closed time interval. Each has an affine formula with rational coefficients on each closed cell of a fixed grid of rational times. We require $R,s\ge0$, a finite attained full minimum and $D_t\ne\varnothing$ at every time. On each open cell both the full problem on $P_t$ and the ball-constrained problem on $Q_t$ must admit affine minimizers.

A correction is a continuous choice $p(t)\in D_t$. On the fixed grid we require it to be affine on each **entire closed cell**, with no additional breakpoints. Its values at the knots, called anchors, are free to choose. The two cells incident to an interior knot share one anchor. Rationality means that **every coordinate of every anchor**, including the two endpoint values, is rational.

The setting and the chord test come from *From one-sided limits to piecewise affine LP corrections*, §§1, 3–4. Section 1 of *When rational LP data force irrational knot values* leaves the continuous case open. Its example in §§2–3 allows jumps.

**What continuity changes.** In the example with jumps, write $p=(U,V)$, $L(p)=U+2V$ and $M(p)=2U+V$. The ball centre is zero on the open cells. The actual centres $(0,15)$ and $(15,0)$ at times 1 and 2 give lower bounds which, together with the actual budgets, force $L(p_1)=15$ and $M(p_2)=15$. The centres and budgets at the outer endpoints also fix those anchors. Extending the open-cell centres and radii continuously removes the two lower bounds of 15. The objective and allowance have unequal one-sided limits, so changing the knot data alone cannot make that example continuous.

There is a further constraint. For continuous data, the budget slack of a shared anchor $p_j$ at time $j$ has the same value from both sides. It is

$$
A_j=\mathcal V(j)+s(j)-c(j)p_j
$$

To see this, extend an affine full minimizer from one incident open cell to the knot, and denote its endpoint by $v$. Continuity gives $v\in P_j$. For any $q\in P_j$, the direction $q-v$ lies in $\ker A$. A nonnegative affine coordinate that vanishes at any interior time vanishes throughout the cell and at its endpoints. Thus $q-v$ is nonnegative on the zero coordinates of the minimizer at each interior time. A sufficiently small positive step in that direction is feasible there, so $c(t)(q-v)\ge0$. Passing to the endpoint proves optimality of $v$ at $j$. Both limiting full values therefore agree with $\mathcal V(j)$.

In that example write $p_1=(3-2x,6+x)$ and $p_2=(6+y,3-2y)$. The left and right slacks at time 1 are $1$ and $3(x-1)$, and at time 2 they are $3(y+1)$ and $1$. The actual slacks at both knots are zero. These values cannot coexist at $x=y=\sqrt2$ under continuity. The construction below uses a single $A_j$ at each knot. Two zero slacks, $A_2=A_5=0$, pass linear inequalities from one cell to the next.

## 2. A fixed matrix and continuous data

Use the integer grid $0,\ldots,7$ on $[0,7]$. Let $\lambda_j$ be the continuous function that equals one at knot $j$, vanishes at the other knots and is affine on each cell. For $t=i+u$, $0\le u\le1$, the only possibly nonzero terms are $\lambda_i=1-u$ and $\lambda_{i+1}=u$.

For each group $j$ introduce one variable $q_{jk}$ for every option $k$ in the table below, and one variable $d_j$. Add a single variable $h$. All variables are nonnegative. The full problem has the fixed system of equations

$$
\sum_k q_{jk}+d_j=\lambda_j(t)\quad(0\le j\le7),\qquad
h-\sum_{j=0}^7d_j=1 .
$$

There are 9 equations and 25 variables, comprising 16 option variables, 8 variables $d_j$ and $h$. Throughout the interval take $N=\ell^\infty$, $z=0$, $R=1$ and $s=4$. The centre need not satisfy the equations. Inside the ball, $h\le1$ forces every $d_j=0$ and $h=1$. Conversely, for a full feasible point with all $d_j=0$, each option variable is at most one and $h=1$, so the point lies in the ball.

For each option let $(L_{jk},D_{jk},R_{jk})$ list the values of a scalar function $g_{jk}$ at knots $j-1,j,j+1$. Ignore entries outside $[0,7]$, set the values at all other knots to zero and interpolate affinely on each closed cell. The symbol $R_{jk}$ denotes the value at the right neighbour. The ball radius remains $R=1$.

| $j$ | Option 1 | Option 2 | Option 3 |
| --- | --- | --- | --- |
| 0 | $(0,2,0)$ | | |
| 1 | $(-2,1,1)$ | $(-4,1,2)$ | |
| 2 | $(-1,0,1)$ | $(-2,0,2)$ | |
| 3 | $(-1,0,-1)$ | $(-2,1,-1)$ | $(-1,1,-4)$ |
| 4 | $(-1,2,-1)$ | $(-1,3,-2)$ | $(-4,3,-1)$ |
| 5 | $(1,0,-1)$ | $(2,0,-2)$ | |
| 6 | $(1,1,-2)$ | $(2,1,-4)$ | |
| 7 | $(0,2,0)$ | | |

Give $q_{jk}$ the cost coefficient $4-g_{jk}(t)$ and give $d_j$ and $h$ zero cost. These functions are continuous and affine with rational coefficients on each cell. Every option costs at least one per unit. The choice $d_j=\lambda_j(t)$, $q=0$, $h=2$ is an affine minimizer on each cell and gives $\mathcal V(t)=0$. In the ball the option variables sum to one, so the actual budget slack is

$$
4-c(t)p=\sum_{j,k}g_{jk}(t)q_{jk}.
$$

A point of $Q_t$ belongs to $D_t$ exactly when this sum is nonnegative.

## 3. Chords and affine minimizers on the prescribed grid

At knot $j$ a point of $Q_j$ is specified by a probability vector $\mu_j$ on the options in group $j$. All other groups and all $d$ coordinates vanish, and $h=1$. Write $E_{j,k}$ for the full decision vector putting unit mass on option $k$ of group $j$.

On $[i,i+1]$ the chord joining two anchors has option vectors $(1-u)\mu_i$ and $u\mu_{i+1}$ in the two active groups. It satisfies the equations, nonnegativity and the ball constraint. Denote the three averages of the entries in group $j$ under $\mu_j$ by $\bar L_j,A_j,\bar R_j$. Interpolating the costs and the option vectors gives the slack

$$
A_i(1-u)^2+H_i u(1-u)+A_{i+1}u^2,\qquad
H_i=\bar R_i+\bar L_{i+1}.
$$

Here $H_i$ is the full coefficient of $u(1-u)$, written $2b$ in the earlier chord test. Every $A_j$ is nonnegative. The exact budget test on the whole cell is

$$
H_i+2\sqrt{A_i A_{i+1}}\ge0
$$

Indeed, subtracting $(\sqrt{A_i}(1-u)-\sqrt{A_{i+1}}u)^2$ from the slack leaves $(H_i+2\sqrt{A_iA_{i+1}})u(1-u)$. If both endpoint slacks are positive, the square vanishes at an interior point. If either is zero, nonnegativity near that endpoint requires $H_i\ge0$. This also covers two zero endpoint slacks.

**Affine minimizers in the ball.** In each row below, the two options maximize $g$ within their respective groups at both ends of the cell. By affinity they do so throughout the cell. The group masses are fixed, so the chord between the corresponding pure anchors minimizes cost on $Q_t$.

| Cell index $i$ | Options in groups $i$ and $i+1$ | $(A_i,H_i,A_{i+1})$ |
| --- | --- | --- |
| 0 | $(1,1)$ | $(2,-2,1)$ |
| 1 | $(2,1)$ | $(1,1,0)$ |
| 2 | $(2,3)$ | $(0,1,1)$ |
| 3 | $(2,2)$ | $(1,-2,3)$ |
| 4 | $(3,2)$ | $(3,1,0)$ |
| 5 | $(1,2)$ | $(0,1,1)$ |
| 6 | $(1,1)$ | $(1,-2,2)$ |

All seven rows pass the budget test. The given grid therefore provides affine minimizers for both problems and admissible points at every time, including the knots. The minimizing branches in this table are chosen separately on each cell. They need not agree at a shared knot.

## 4. What the shared anchors force

In the two-option groups $1,2,5,6$ write the probabilities as $(2-v,v-1)$, with $v=a,b,b',a'$ respectively in $[1,2]$. Here $b$ and $b'$ are scalar parameters, distinct from the right-hand side $b(t)$. For groups 3 and 4 write

$$
\mu_3=(2-x,x-1-e,e),\qquad
\mu_4=(2-y,y-1-f,f)
$$

with $1\le x,y\le2$, $0\le e\le x-1$ and $0\le f\le y-1$. These parameters cover all possible anchors in the balls. Averaging the triples in §2 with the same probabilities on both sides of each knot gives the following coefficients.

| $i$ | $A_i$ | $H_i$ | $A_{i+1}$ |
| --- | --- | --- | --- |
| 0 | $2$ | $-2a$ | $1$ |
| 1 | $1$ | $a-b$ | $0$ |
| 2 | $0$ | $b-x+e$ | $x-1$ |
| 3 | $x-1$ | $-2-3e-3f$ | $y+1$ |
| 4 | $y+1$ | $b'-y+f$ | $0$ |
| 5 | $0$ | $a'-b'$ | $1$ |
| 6 | $1$ | $-2a'$ | $2$ |

Put $\alpha=\sqrt2$. The six cells outside $[3,4]$ require

$$
x-e\le b\le a\le\alpha,\qquad y-f\le b'\le a'\le\alpha
$$

and the central cell requires

$$
2+3e+3f\le2\sqrt{(x-1)(y+1)}
$$

Since $(\alpha+1)(\alpha-1)=1$, the arithmetic–geometric mean inequality and the two chains give

$$
\begin{aligned}
2+3e+3f
&\le2\sqrt{(x-1)(y+1)}\\
&\le(\alpha+1)(x-1)+(\alpha-1)(y+1)\\
&\le2+(\alpha+1)e+(\alpha-1)f.
\end{aligned}
$$

Both $\alpha+1$ and $\alpha-1$ are strictly less than 3. Since $e,f\ge0$, this forces $e=f=0$. Thus the third options in groups 3 and 4, included to provide the affine minimizers in §3, cannot relax the shared-anchor constraint. Now $x,y\le\alpha$ and $(x-1)(y+1)\ge1$. The product reaches one only at $x=y=\alpha$. Both chains must be equalities.

Conversely, take $a=b=x=y=b'=a'=\alpha$ and $e=f=0$. These choices give probability vectors. In cell order the seven chord slacks are

$$
\begin{aligned}
&[\alpha(1-u)-u]^2,\qquad (1-u)^2,\qquad (\alpha-1)u^2,\\
&\left[\sqrt{\alpha-1}(1-u)-\sqrt{\alpha+1}\,u\right]^2,\\
&(\alpha+1)(1-u)^2,\qquad u^2,\qquad [(1-u)-\alpha u]^2.
\end{aligned}
$$

All are nonnegative throughout the closed cells. At each knot the actual data agree with the incident extensions, and the chords use the same decision vector there. They give a continuous admissible correction on $[0,7]$. Each of the six interior anchors necessarily contains the coordinates $2-\alpha$ and $\alpha-1$. Hence no choice of rational anchors works on this fixed grid.

## 5. Adding one rational knot

Take $E_{j,1}$ at all eight integer knots, corresponding to $a=b=x=y=b'=a'=1$ and $e=f=0$. The table in §4 gives nonnegative slack on every chord outside the central cell. On $[3,4]$ use $u=t-3$ and set

$$
p(3+u)=
\begin{cases}
(1-3u)E_{3,1}+2uE_{3,2}+uE_{4,1},&0\le u\le1/3,\\
(1-u)E_{3,2}+uE_{4,1},&1/3\le u\le1 .
\end{cases}
$$

The two pieces meet at $t=10/3$ with value $\tfrac{2}{3}E_{3,2}+\tfrac{1}{3}E_{4,1}$. The group masses are $1-u$ and $u$ throughout. This preserves nonnegativity, the equations, the ball constraint and the chosen values at 3 and 4. The three functions $g$ for options $(3,1),(3,2),(4,1)$ on this cell are $-u$, $1-2u$ and $-1+3u$, respectively. The slack is $2u^2$ on the first piece and $(1-2u)^2+u^2$ on the second.

Thus on the refined grid every knot time and every coordinate of all nine anchors is rational. The obstruction proved in §4 concerns the original seven cells with no interior breakpoints.
