# Signed transport on a fixed closed relation

**Unrefereed work in progress · 5 December 2026.** The example and proof have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

For signed transport on the fixed closed relation below, the minimum of $\int xy\,d|\sigma|$ tends to $6$ along a family of weakly convergent probability marginals. At the limiting marginals the minimum is $5$. The unique limit optimizer is a weak limit of feasible plans with the exact stage marginals. Every family realizing this weak limit has costs tending to $14$. [Comparison with full products](./03-stability-of-near-optimal-signed-transport-plans.md)

## The five allowed pairs

In $W=[1,3]^2$, put $E=\{1,3\}$ and $r=3-h$ for $0<h<1$. At stage $h$ take

$$
R_h=E^2\cup\{(r,r)\},\qquad
\mu_h=\nu_h=\tfrac14\delta_1+\tfrac12\delta_r+\tfrac14\delta_3.
$$

A feasible plan is a finite real signed Borel measure $\sigma$ with these marginals and $|\sigma|(W\setminus R_h)=0$. Weak convergence is tested against $C(W)$. As $h\downarrow0$, the marginals tend weakly to $\mu_*=\nu_*=\tfrac14\delta_1+\tfrac34\delta_3$. The coordinate minima stay at $1$, and the Hausdorff distance between $R_h$ and $R_*=E^2$ is $h$ in the max metric.

The isolated row at $r$ forces mass $1/2$ at $(r,r)$. Set $s=\sigma(\{(1,3)\})$. The row and column sums give the following corner masses. Every $s\in\mathbb R$ is feasible at each stage and in the limit.

| Plan | $(1,1)$ | $(1,3)$ | $(3,1)$ | $(3,3)$ |
| --- | ---: | ---: | ---: | ---: |
| Stage $\sigma_h(s)$ | $1/4-s$ | $s$ | $s$ | $1/4-s$ |
| Limit $\sigma_*(s)$ | $1/4-s$ | $s$ | $s$ | $3/4-s$ |

At $s=1/8$ all five stage masses are positive. For arbitrary $s$, summing the absolute atom masses with weights $xy$ gives the two cost functions

$$
F_h(s)=\tfrac12 r^2+10|s-\tfrac14|+6|s|,\qquad
F_*(s)=|s-\tfrac14|+6|s|+9|s-\tfrac34|.
$$

The triangle inequality gives $F_h(s)\ge F_h(1/4)+4|s-1/4|$. The first two terms of $F_*$ together are $7$-Lipschitz, so $F_*(s)\ge F_*(3/4)+2|s-3/4|$. Thus the minimizers are unique and

$$
V_h=F_h(1/4)=\tfrac12(3-h)^2+\tfrac32\longrightarrow6,\qquad V_*=F_*(3/4)=5.
$$

## The cost of weak recovery

Write $\delta_{xy}=\delta_{(x,y)}$. The unique limit optimizer is $\tau=-\tfrac12\delta_{11}+\tfrac34(\delta_{13}+\delta_{31})$. The feasible plans $\sigma_h(3/4)=\tau+\tfrac12(\delta_{rr}-\delta_{33})$ converge weakly to $\tau$. Their excess over $V_h$ is exactly $8$ at every stage.

For any feasible family $\sigma_h(s_h)$, the integral of the continuous function $(y-x)_+/2$ is exactly $s_h$. Weak convergence to $\tau$ therefore forces $s_h\to3/4$. Substituting into the cost formula gives $F_h(s_h)\to14$ and $F_h(s_h)-V_h\to8$. In the explicit family above, the two atoms that cancel in the weak limit contribute $(r^2+9)/2\to9$ to the cost. This accounts for the difference $14-5$.

## One fixed closed relation

Allow the same closed set $\Gamma=\{(t,t)\mid 1\le t\le3\}\cup E^2$ at every stage and in the limit. Write $\Delta(t)=(t,t)$ and let $\pi_1$ be the first projection. For every Borel $B\subset(1,3)$, $\Gamma\cap\pi_1^{-1}(B)=\Delta(B)$. Thus for any signed plan on $\Gamma$ with first marginal $\mu$, its restriction to the diagonal segment $\Delta((1,3))$ equals $\Delta_\#(\mu|_{(1,3)})$. This forces exactly $\tfrac12\delta_{rr}$ there at stage $h$ and zero there in the limit. The same corner equations and costs follow. All four corners are available throughout. The change occurs when the isolated row and column at $r$ merge with those at $3$.
