# Cost preservation for all optimal signed transport plans

**Unrefereed work in progress.** The results below have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

When several edges of a transport graph merge at one point, positive and negative masses can cancel. One average of limiting optimal basic solutions decides whether every weakly convergent sequence of exact optimizers preserves cost. A finite linear program gives the largest possible loss and a family attaining it.

## The attainable limits

Fix a finite bipartite graph with allowed edges $E$. A plan is a real edge array $\gamma$ with prescribed row and column sums. At $h>0$ the coordinates on each axis are positive and pairwise distinct. They and the two probability marginals extend real analytically to $h=0$. Assume feasibility for every sufficiently small $h>0$. For $e=(u,v)$ write $\rho_h(e)=(x_u(h),y_v(h))$. The stage cost and its minimum are

$$
C_h(\gamma)=\sum_{e=(u,v)\in E}x_u(h)y_v(h)|\gamma_e|,
\qquad V(h)=\min_\gamma C_h(\gamma).
$$

At the endpoint, edges in $B_\xi=\{e:\rho_0(e)=\xi\}$ occupy the same position and have the same unit cost $w_\xi=\xi_1\xi_2\ge0$. Let $V_0$ be the minimum with the endpoint marginals and the original labels.

The earlier note identifies the weakly attainable measures and computes the loss at a prescribed weak limit. We use its recovery result below. This comparison is based on a locally retained copy of that note. [Weak limits and cost loss when signed transport coordinates merge](03-signed-transport-weak-limits-and-costs-at-merging-coordinates.md)

Let $\gamma^1(h),\ldots,\gamma^r(h)$ be the signed arrays from all bases of the positive/negative split linear program whose basic solutions are feasible and optimal on a common interval $0<h<\delta$. Degenerate bases may give repeats. Set $v^j=\gamma^j(0)$ and $K=\operatorname{conv}\{v^1,\ldots,v^r\}$. The recovery result gives $V(h)\to V_0$, $C_0=V_0$ on $K$, and precisely $(\rho_0)_\#K$ as the set of weak limits. Each convex combination $\sum_j\lambda_j v^j$ is recovered by the exact optimizers $\sum_j\lambda_j\gamma^j(h)$ for all $0<h<\delta$.

## One average tests every optimal sequence

Take $\bar v=(v^1+\cdots+v^r)/r$. **Every weakly convergent sequence of exact stage optimizers preserves cost if and only if, in each block with $w_\xi>0$, all nonzero entries of $\bar v$ have the same sign.** The universal property requires that for every $h_n\downarrow0$ and every choice of exact optimizers $\gamma_n$ at $h_n$,

$$
(\rho_{h_n})_\#\gamma_n\rightharpoonup\tau
\quad\Longrightarrow\quad
C_{h_n}(\gamma_n)\longrightarrow\int xy\,d|\tau|.
$$

Equivalently, each positive-cost block admits one $\sigma_\xi\in\{-1,1\}$ such that $\sigma_\xi v^j_e\ge0$ for every $e\in B_\xi$ and every $j$. Any average giving every $v^j$ strictly positive weight works.

To prove the test, take $a,b\in K$. Their midpoint also has labelled cost $V_0$. Hence

$$
0=\tfrac12\bigl(C_0(a)+C_0(b)\bigr)-C_0((a+b)/2)
 =\sum_{e:\,a_e b_e<0}w_{\rho_0(e)}\min(|a_e|,|b_e|).
$$

On each positive-cost edge, all nonzero entries across $K$ therefore have the same sign. The average retains every sign that occurs on that edge. Within a block, merging loses twice the smaller of its positive and negative masses times $w_\xi$. If the average passes the test, every point of $K$ does. If it fails, recovering the average itself gives an exact optimal family with strictly positive limiting loss. Zero-cost blocks contribute zero regardless of their signs.

## A linear program for the largest loss

Let $S_{\xi j}=\sum_{e\in B_\xi}v^j_e$. The largest value of $V_0-\int xy\,d|\tau|$ among attainable weak limits $\tau$ is **$V_0-L$**, where

$$
\begin{aligned}
L=\min_{\lambda,t}\quad &\sum_{\xi:\,w_\xi>0} w_\xi t_\xi\\
\text{subject to}\quad &\lambda_j\ge0,\qquad \sum_j\lambda_j=1,\\
&t_\xi\ge(S\lambda)_\xi,\qquad t_\xi\ge-(S\lambda)_\xi
  \quad(w_\xi>0).
\end{aligned}
$$

For fixed $\lambda$, the minimum over $t$ is the cost of the measure with mass $(S\lambda)_\xi$ at $\xi$. Thus $L$ minimizes the weak-limit cost over exactly the attainable measures $(\rho_0)_\#K$. This cost is continuous on the compact simplex of coefficients. A minimizing $\lambda$ used in the recovery family gives stage costs tending to $V_0$ and a weak limit costing $L$. In particular, $L=V_0$ is the numerical form of the sign test.

For an individual weakly convergent sequence, the cancellation calculation also works with continuous coordinates and arbitrary feasible plans. Let $P_{\xi,n}$ and $N_{\xi,n}$ be the positive and negative masses in $B_\xi$, both counted positively. Weak convergence on a common compact box bounds the total variations, which equal the labelled $\ell^1$ norms. Continuous tests separating the finitely many limiting positions give $P_{\xi,n}-N_{\xi,n}\to\tau(\{\xi\})$. Replacing the stage unit costs by their endpoint values therefore gives

$$
C_{h_n}(\gamma_n)-\int xy\,d|\tau|
=2\sum_\xi w_\xi\min(P_{\xi,n},N_{\xi,n})+o(1).
$$

For this sequence, cost is preserved exactly when the smaller mass tends to zero in each positive-cost block.
