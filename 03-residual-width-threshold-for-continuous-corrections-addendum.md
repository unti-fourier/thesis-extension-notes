# The sharp residual width for continuous corrections in the six-variable example

*Addendum to [Pointwise reduced-cost corrections without a continuous selection](03-pointwise-reduced-cost-corrections-without-a-continuous-selection.md). Unrefereed work in progress. The mathematical argument and the full English addendum have passed independent written checks. No Lean verification or priority is claimed.*

**Threshold.** Keep the linear program and reference path fixed. For a residual width $ct^2$ with $c\ge1$, a correction at Euclidean distance exactly $t^2$ exists at every positive time in the example. A continuous admissible correction at distance $O(t^2)$ near zero exists **if and only if $c\ge6/5$**. At equality the reference path itself works.

## Data and pointwise witnesses

For $0<t<1/2$ put $\delta=t^2$. In nonnegative coordinates $(x_1,x_2,y_1,y_2,r,k)$ minimize $6\delta k$ subject to

$$
y_i-x_i+r+k=1\quad(i=1,2),\qquad x_1+x_2-2r=\delta.
$$

Write $A$ for this constraint matrix and $S(a)$ for the positive support of $a$. A feasible $\tilde z$ is admissible if some minimizer $w$ and one multiplier $\pi_t$ give a residual $\rho=6\delta e_k-A^\top\pi_t$ satisfying

$$
\rho_\ell\le c\delta\quad(\ell\in S(\tilde z)),\qquad
\rho_\ell\ge-c\delta\quad(\ell\in S(w)).
$$

Both witnesses may be chosen afresh at each time. With $v=t\sin(\log t)$, the Lipschitz reference path $z(t)$ has
$x_1=y_1=\delta/2+\max(v,0)$, $x_2=y_2=\delta/2+\max(-v,0)$, $r=|v|/2$ and $k=1-r$.

Choose $i=1$ if $v\ge0$ and $i=2$ otherwise, with $j$ the other index. Keep $r,k$ and set $\tilde x_i=\tilde y_i=\delta+|v|$, $\tilde x_j=\tilde y_j=0$. The equations hold and four coordinates change by $\delta/2$ in absolute value. In the order $(x_i,x_j,y_i,y_j,r,k)$ take $w=(2+\delta,0,2+\delta,0,1,0)$, which attains zero. For $\pi_t=\delta(p_1,p_2,s)$ with $(p_i,p_j,s)=(1,4,2)$, the residual in that order is $\delta(-1,2,-1,-4,-1,1)$. Thus $c=1$ suffices pointwise.

## Why continuity fails for $1\le c<6/5$

Suppose a continuous admissible path on $(0,R]$, $0<R<1/2$, satisfies $\|\tilde z(t)-z(t)\|_2\le Mt^2$ for some finite $M\ge0$. For $0<t\le\min\{R,1/(2(M+1))\}$ we have $\tilde k\ge1-t/2-Mt^2>1/2$.

At any such time take arbitrary witnesses. The minimizer has $k^*=0$, so
$x_1^*+x_2^*=\delta+2r^*>0$ and $y_1^*+y_2^*=2+\delta>0$. Choose $i$ maximizing $x_i^*$. Since $y_i^*-x_i^*=1-r^*$ for both indices, $i$ also maximizes $y_i^*$. Hence $x_i,y_i\in S(w)$.

For the other index $j$, the column relation $A_k+A_{x_j}-A_{x_i}-2A_{y_i}=0$ cancels the common multiplier exactly. If $\tilde x_j>0$, the two upper bounds on $S(\tilde z)$ and the two lower bounds on $S(w)$ give

$$
6\delta=\rho_k+\rho_{x_j}-\rho_{x_i}-2\rho_{y_i}
\le (1+1+1+2)c\delta=5c\delta,
$$

which is impossible. Thus $\tilde x_j=0$, while $\tilde x_1+\tilde x_2=\delta+2\tilde r>0$. The continuous difference $\tilde x_1-\tilde x_2$ must have constant sign on this interval. Yet

$$
|(\tilde x_1-\tilde x_2)-v|\le\sqrt{2}\,Mt^2.
$$

At $t_m^\pm=\exp(-2\pi m\pm\pi/2)$ we have $v(t_m^\pm)=\pm t_m^\pm$, forcing opposite signs for large $m$.

## Attainment at $c=6/5$

In the original coordinate order take
$w=(2+\delta,0,2+\delta,0,1,0)$ and $\pi_t=\delta(6,18,12)/5$. Then

$$
\rho/\delta=(-6,6,-6,-18,0,6)/5.
$$

The upper bound holds on every coordinate. The lower bound holds on $S(w)=\{x_1,y_1,r\}$, so the entry $-18/5$ at $y_2$ is allowed. Taking $\tilde z=z$ gives distance zero at the threshold and for every larger width.

This conclusion concerns only the stated data. We make no claim here about pointwise admissible corrections at distance \(t^2\) for \(0\le c<1\).
