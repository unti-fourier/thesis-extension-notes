# Cycle identities on the edges used by a signed transport optimizer

**Unrefereed work in progress · 5 December 2026.** The argument and the coalescing four-edge example have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

On a fixed finite transport graph, an exact optimizer forces a cost identity around every cycle on which its edge masses can be perturbed in both directions without changing sign. When atoms merge, identifying these cycles requires information about the labelled stage plan. Relative interior at the limit can coexist with a stage optimizer that uses only two of four edges.

## The two-sided perturbation

Let $E\subset U\times V$ be a fixed finite bipartite graph. At stage $i$, a real signed plan $\gamma$ has prescribed probability row and column sums. Write these equations as $A\gamma=b_i=(\mu_i,-\nu_i)$, with $+1$ at the row and $-1$ at the column of each edge. The cost is $C_i(\gamma)=\sum_{e\in E}c_{i,e}|\gamma_e|$, with $c_{i,(u,v)}=x_{i,u}y_{i,v}>0$. For recovery, take all stage coordinates in a common compact rectangle in $(0,\infty)^2$ and test weak convergence against continuous functions there.

Fix an exact stage optimizer $\gamma_i$. Traverse a simple cycle $L$ and put $z_e=+1$ for a step from row to column, $-1$ for the reverse step and $0$ off $L$. Then $Az=0$. Suppose every edge on $L$ has nonzero mass and write $s_e=\operatorname{sgn}(\gamma_{i,e})$ there. With $\lambda_i=\frac12\min_{e\in L}|\gamma_{i,e}|$, both $\gamma_i+\lambda_i z$ and $\gamma_i-\lambda_i z$ have the same marginals and keep the signs on $L$. Optimality gives

$$
0\le C_i(\gamma_i\pm\lambda_i z)-C_i(\gamma_i)
=\pm\lambda_i\sum_{e\in L}z_e s_e c_{i,e}.
$$

The two inequalities force $\sum_{e\in L}z_e s_e c_{i,e}=0$ **at that stage**, even if $\lambda_i$ tends to zero. If a fixed set of labelled edges eventually carries the prescribed nonzero signs along a recovery net, the identity holds on all its fundamental cycles at every sufficiently late stage. Signs known only along a subnet give the conclusion along that subnet.

A zero edge contributes an absolute value at the origin. For sufficiently small real $r$, the cost increment along $rz$ is $rp+|r|q$, where

$$
p=\sum_{\gamma_{i,e}\ne0}c_{i,e}\operatorname{sgn}(\gamma_{i,e})z_e,
\qquad q=\sum_{\gamma_{i,e}=0}c_{i,e}|z_e|.
$$

Thus optimality gives $|p|\le q$. A cycle contained in the support has $q=0$, which recovers the identity above.

## Relative interior after atoms merge

On a fixed labelled face with prescribed signs, each signed coordinate $s_e\gamma_e$ is nonnegative. If it is positive somewhere on that face, it is positive at every relative interior point. Otherwise the segment from the positive point could be extended beyond a relative interior zero, giving a negative value on the face. Coordinatewise convergence to such a labelled lift therefore gives eventual positive margins on those edges. After labels merge, continuous tests near a limit atom detect the sum over its fibre. A block of positive mass can be carried by just some of its labelled edges.

Take all four edges with both axes equal to $(1,1+h)$, $0<h<1$, and both marginals equal to $(1/2,1/2)$. All feasible signed arrays and their costs are given by

$$
\gamma_h(t)=\begin{pmatrix}t&1/2-t\\1/2-t&t\end{pmatrix},\qquad
C_h(t)=2(1+h)\bigl(|t|+|1/2-t|\bigr)+h^2|t|,\quad t\in\mathbb R .
$$

Since $|t|+|1/2-t|\ge1/2$, the cost is at least $1+h+h^2|t|$. The unique stage minimizer is $t=0$, of cost $1+h$. It places mass $1/2$ on each off-diagonal edge. As $h\downarrow0$, it converges weakly to $\tau=\delta_{(1,1)}$ and its cost tends to $1$. The limit optimal face is the singleton $\{\tau\}$, so $\tau$ belongs to its relative interior.

The array $\gamma_h(1/4)$ puts positive mass on all four edges and has the exact stage marginals. Under the merger map $\rho$ its signed measure and its total variation satisfy $\rho_\#\gamma_h(1/4)=\tau$ and $\rho_\#|\gamma_h(1/4)|=|\tau|$. Its excess cost is $h^2/4$. For the all-positive sign pattern the cycle sum is

$$
1-(1+h)-(1+h)+(1+h)^2=h^2 .
$$

Both diagonal entries vanish in the actual optimizer. Only increasing $t$ from zero keeps all four entries nonnegative. The nonzero cycle sum is thus consistent with exact recovery of $\tau$ by the off-diagonal plans.

## Relation to the sufficient condition

Vanishing of the fundamental cycle sums yields a vertex potential with differences $s_ec_{i,e}$ on the chosen edges, by summing along a spanning forest. The sufficient recovery criterion also requires dual inequalities on the remaining edges, lifts that preserve the signed plan and its total variation while approximating the fine marginals, and cut conditions that allow those marginals to be corrected. In its four-edge example with distinct limit atoms, weak recovery of an interior target forces every cycle edge to retain its sign, and a nonzero cycle sum rules out exact recovery. In the coalescing example above the limit tests see only one atom. [Sufficient condition for exact recovery on a fixed finite graph](03-signed-transport-exact-recovery-on-a-persistent-optimal-face.md)
