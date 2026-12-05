# Exact endpoint-mass limit for the critical recovery field on $\partial F_2$

*Informal research note, 4 December 2026. Unrefereed work in progress. Priority remains undetermined.*

Let $X=\partial F_2$ be the boundary of infinite reduced words for the standard symmetric generators. The test radius is $m$, the common support radius is $R=2m+1$, and $T=\log R$. Thus $d=R-2m=1$. Draw $x$ from a Borel probability measure $\nu_m$ on $X$, then draw $v$ from the row at $x$ of the explicit recovery field defined below. Write $P_{\nu_m,m}$ for the law of the common prefix length $\kappa=|x\wedge v|$.

**Theorem.** For every fixed nonnegative integer $h_0$ and every sequence $(\nu_m)$ of boundary probability measures,

$$
\lim_{m\to\infty}T\,P_{\nu_m,m}\{\kappa>m+1+h_0\}
=\frac{1+\log(3/2)}{3}.
$$

The cutoff is strict, with $m+1=\lceil R/2\rceil$. At each finite radius the tail probability has the same value for every end $x$, so the limit is uniform in the choice of $\nu_m$.

## The recovery field

All logarithms are natural. Set $s=\lfloor\log T/(4\log 3)\rfloor$ for $m\ge1$ and $s=0$ for $m=0$. Put $S=s+1$, $n=m+S$, $K=n-1$, $J=m+1-s$, and $r=S/n$. Choose an index $0\le i\le K$ with probability

$$
w_i=\frac{1}{Z}\int_{i/n}^{(i+1)/n}
 \left(\frac{2}{r+t}+\frac{1}{\max\{1-t,2r/3\}}\right)dt,
\qquad
Z=3\log(1/r)+1+\log(3/2)+2\log(1+r).
$$

Write $v_i$ for the length-$i$ prefix of $x$. Starting at $v_i$, take $J$ steps, at each step choosing uniformly among the three neighbors pointing away from $x$. Their endpoint is $v$. The row depends only on the first $K+1$ letters of $x$, which gives continuity. Since $K+J=R$, every row is supported in the closed word ball $B(e,R)$.

## Proof of the limit

Write $H=m+1+h_0$. Cutting the edge $[v_H,v_{H+1}]$ separates the vertices with $\kappa>H$ from all others. The walk can cross this edge only from $v_{H+1}$ to $v_H$. Thus a starting cell $i\le H$ contributes zero. From $i>H$, crossing requires the first $i-H$ steps to follow successively shorter prefixes. A step into a side branch fixes the common prefix length for the rest of the walk. The crossing probability is $3^{-(i-H)}$ if $J\ge i-H$ and zero otherwise. This gives the same exact probability for every $x$,

$$
p_m=P_{\nu_m,m}\{\kappa>H\}
=\sum_{H<i\le K}w_i-
 \sum_{\substack{H<i\le K\\i-H\le J}}3^{-(i-H)}w_i .
\tag{1}
$$

For $K>H$, put $\beta=(K-H)/S=1-(h_0+2)/S$. The cells in the first sum fill $[1-\beta r,1]$. Under $y=(1-t)/r$, the contribution of the second density term to $Z\sum_{i>H}w_i$ is exactly

$$
B(\beta)=\int_0^\beta\frac{dy}{\max\{y,2/3\}} .
$$

The first term contributes between $0$ and $2\beta r$ since $r+t\ge1$ on these cells. Each such cell satisfies $Zw_i\le 2/n+3/(2S)$. Summing the crossing probabilities using $\sum_{j\ge1}3^{-j}=1/2$ gives

$$
B(\beta)-\frac1n-\frac{3}{4S}\ \le\ Zp_m\ \le\ B(\beta)+2\beta r .
$$

For fixed $h_0$, we have $S\to\infty$, $\beta\to1$, and $r\to0$. Hence $Zp_m\to B(1)=1+\log(3/2)$. Also $n/m\to1$ and $\log S=o(T)$, so the formula for $Z$ gives $T/Z\to1/3$. Taking the product proves the theorem.

## The earlier bound and its verification

The last $\lfloor S/2\rfloor$ cells alone have total mass $(3/4+o(1))/Z$, since $B(1/2)=3/4$. Two of the three possible first steps from each of these prefixes enter a side branch. After scaling by $T$, this part contributes $1/6$. Walks from the same cells that first take a shorter prefix and finish above $H$ contribute a further $1/12$. The other cells above $H$ contribute $(1/4+\log(3/2))/3$.

The finite identity (1) and the exact limit have been independently checked in writing. On 5 December 2026, Lean 4.27.0 verified (1) in `CriticalEndpointMass.splitEndpointMass_eq_deep_sub_return` and the exact limit in `CriticalEndpointMass.tendsto_scaled_endpoint_tail`. The limit theorem uses the rounded $s$ above for each fixed $h_0$ and every sequence $(\nu_m)$ of boundary probability measures. The earlier $1/6$ lower bound was verified in `CriticalEndpointMass.liminf_scaled_endpoint_mass`.

The published second-order estimate bounds the centered remainder for the optimal full $I$-defect, obtained by minimizing over all continuous admissible fields and using the unnormalized source defect. Convergence of that remainder remains open. [Second-order estimate for the critical full $I$-defect](05-f2-boundary-full-i-defect-critical-second-order.md)
