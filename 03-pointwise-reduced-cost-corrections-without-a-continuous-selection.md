# Pointwise reduced-cost corrections without a continuous selection

*Research note in progress. Unrefereed. The mathematical argument and the full English text have passed independent written checks. The counterexample has not been formalized in Lean. No priority is claimed.*

A Lipschitz reference path in a linear program with a fixed matrix and quadratic data admits a feasible correction at Euclidean distance exactly $t^2$ at every $t\in(0,1/2)$. Yet no continuous path of admissible corrections stays within $O(t^2)$ of the reference near zero. The obstruction comes from a forced choice between two coordinates, even when the optimizer and the multiplier can be chosen afresh at each time.

## The test and the two claims

Write $P_t=\{a\ge 0: Aa=b(t)\}$ and $S(a)=\{\ell:a_\ell>0\}$. For $t>0$, call $\tilde z\in P_t$ **admissible** if there exist
$w\in\arg\min_{a\in P_t}c_t^\top a$ and a multiplier $\pi_t$ such that, with $\rho=c_t-A^\top\pi_t$,

$$
\rho_\ell\le t^2\quad(\ell\in S(\tilde z)),\qquad
\rho_\ell\ge -t^2\quad(\ell\in S(w)).
$$

Both bounds use the same multiplier and the same fixed width. Only one minimizing witness is required at each time. Neither witness needs to depend continuously on time.

The example below has the following properties.

1. For every $0<t<1/2$ there is an admissible $\tilde z$ with $\|\tilde z-z(t)\|_2=t^2$.
2. For every $0<R<1/2$ and every finite $M\ge 0$, there is no continuous $\tilde z:(0,R]\to\mathbb R^6$ that is admissible and satisfies $\|\tilde z(t)-z(t)\|_2\le Mt^2$ for every $t\in(0,R]$.

The constant $M$ controls only the distance. The residual width remains $t^2$ throughout.

## A fixed matrix and a Lipschitz reference path

Put $\delta=t^2$. In nonnegative coordinates $(x_1,x_2,y_1,y_2,r,k)$ impose

$$
y_i-x_i+r+k=1\quad(i=1,2),\qquad x_1+x_2-2r=\delta.
$$

Minimize $c_t^\top a=6\delta k$. Set $v(0)=0$ and $v(t)=t\sin(\log t)$ for $0<t<1/2$. With $a_+=\max(a,0)$ for a scalar $a$, define $z(t)$ by

$$
\begin{aligned}
x_1=y_1&=\delta/2+v(t)_+,&
x_2=y_2&=\delta/2+(-v(t))_+,\\
r&=|v(t)|/2,& k&=1-r.
\end{aligned}
$$

The equations hold since $x_1+x_2=\delta+|v(t)|$ and $r+k=1$. All coordinates are nonnegative. The derivative $v'(t)=\sin(\log t)+\cos(\log t)$ is bounded for $t>0$, and $|v(t)-v(0)|\le t$. Thus $z$ is Lipschitz on $[0,1/2)$.

For distinct $i,j\in\{1,2\}$ and $\pi_t=\delta(p_1,p_2,s)$, the normalized residual in the order $(x_i,x_j,y_i,y_j,r,k)$ is

$$
\frac{\rho}{\delta}
=(p_i-s,\ p_j-s,\ -p_i,\ -p_j,\ 2s-p_i-p_j,\ 6-p_i-p_j).
$$

## A correction at each time

Take $i=1$ when $v(t)\ge0$ and $i=2$ otherwise. Let $j$ be the other index. Keep $r,k$ unchanged and set

$$
\tilde x_i=\tilde y_i=\delta+|v(t)|,\qquad
\tilde x_j=\tilde y_j=0.
$$

This preserves the three equations. Four coordinates change by $\delta/2$ in absolute value, so the Euclidean distance is exactly $\delta$.

Choose $w$ with $x_i^*=y_i^*=2+\delta$, $x_j^*=y_j^*=0$, $r^*=1$ and $k^*=0$. It is feasible and attains the minimum zero. Taking $(p_i,p_j,s)=(1,4,2)$ gives

$$
\rho/\delta=(-1,2,-1,-4,-1,1).
$$

The upper bound holds on $S(\tilde z)\subseteq\{x_i,y_i,r,k\}$ and the lower bound holds on $S(w)=\{x_i,y_i,r\}$. This includes the times when $v(t)=0$.

## Why every continuous choice fails

Suppose there were such a continuous path for some $R$ and $M$. Since $k(t)\to1$ and $|\tilde k(t)-k(t)|\le Mt^2$, we have $\tilde k(t)>0$ for all sufficiently small positive $t$. The upper bound at $\tilde k$ gives $p_1+p_2\ge5$.

Fix any witnesses $w,\pi_t$ for this correction at such a time. Since the minimum is zero and $t>0$, we have $k^*=0$. The equations give $y_1^*+y_2^*=2+\delta$. If both coordinates were positive, the two lower bounds would give $p_1,p_2\le1$, a contradiction. Hence exactly one $y_i^*$ is positive. With $y_j^*=0$,

$$
x_j^*=r^*-1\ge0,\qquad x_i^*=1+r^*+\delta>0.
$$

The lower bounds at $y_i^*$ and $x_i^*$ now imply $p_i\le1$ and $s\le1+p_i\le2$. Thus $p_j\ge4$ and $\rho_{x_j}/\delta=p_j-s\ge2$. The upper bound for the correction forces $\tilde x_j=0$. Feasibility gives $\tilde x_1+\tilde x_2=\delta+2\tilde r>0$.

Consequently $\tilde x_1-\tilde x_2$ is continuous and never zero on some interval $(0,R']$. It must have constant sign there. But $x_1-x_2=v(t)$ on the reference path, so

$$
\left|\tilde x_1-\tilde x_2-v(t)\right|\le\sqrt{2}\,Mt^2.
$$

At $t_m^\pm=\exp(-2\pi m\pm\pi/2)$ we have $v(t_m^\pm)=\pm t_m^\pm$. For sufficiently large integers $m$ the two signs therefore persist in the corrected difference. This contradicts constancy of sign.

The pointwise construction has limit $z(0)$ at zero. The failure occurs on every interval of positive times approaching zero, even if continuity at zero is omitted.

## Scope

This example isolates the two full-cost support inequalities in *Budget recovery from pointwise reduced-cost bounds*. That criterion takes regular feasible reference paths as inputs. The example concerns the separate task of constructing one by correcting a prescribed path. It makes no assertion about a larger residual width or about semialgebraic reference paths.
