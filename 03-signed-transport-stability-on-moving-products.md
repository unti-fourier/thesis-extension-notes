# Stability of signed transport on moving compact products

**Research note in progress · 5 December 2026.** Unrefereed. Priority remains unverified.

For the cost $\int xy\,d|\sigma|$, the smallest admissible coordinate can affect an optimizer even when its prescribed marginal gives that point zero mass. Keeping both limiting minima gives a problem whose value, near-optimal plans, and Jordan decompositions can all be compared with those of the moving problems. The earlier notes give a quantitative estimate for the values and a written proof for sequences of plans. Here the four conclusions are stated for filters and matched to independently audited Lean declarations. [Earlier value estimate](./03-stability-of-signed-transport-with-product-cost.md) · [Earlier proof for near-optimal plans](./03-stability-of-near-optimal-signed-transport-plans.md)

## Four stability conclusions

Fix a rectangle $W=[c,A]\times[d,B]$ with $0<c\le A$ and $0<d\le B$. At each index $i$ the admissible set is the **full product** of nonempty compact sets $K_i\subset[c,A]$ and $J_i\subset[d,B]$. A feasible plan is a finite real signed Borel measure $\sigma$ on $K_i\times J_i$ with prescribed probability marginals $\mu_i,\nu_i$. Write $C(\sigma)=\int xy\,d|\sigma|$ and let $V_i$ be its infimum over feasible plans. We identify each measure with its pushforward under inclusion into the ambient line or plane. Weak convergence means convergence against every bounded continuous real function.

Let $\mathcal F$ be a proper filter on the index set. Assume that $\mu_i\Rightarrow\mu$, $\nu_i\Rightarrow\nu$, and that the **actual minima** $z_i=(a_i,b_i)=(\min K_i,\min J_i)$ converge to $z=(\alpha,\beta)$ along $\mathcal F$. Define $V_*$ by the same problem with marginals $\mu,\nu$ on

$$
R_*=(\operatorname{supp}\mu\cup\{\alpha\})\times
     (\operatorname{supp}\nu\cup\{\beta\}).
$$

1. **Values.** $V_i\to V_*$ along $\mathcal F$. Each fixed problem attains its value. The hypotheses concern only the admissible axes, their minima, and the marginals.
2. **Every joint cluster point.** Let $\sigma_i$ be feasible with excess $\Delta_i=C(\sigma_i)-V_i\to0$ along $\mathcal F$. The pair $(\sigma_i^+,\sigma_i^-)$ has a joint weak cluster point. For every such pair $(P,N)$, the two limits are realized on a common proper refinement. The two parts survive in the difference, with $P=(P-N)^+$ and $N=(P-N)^-$. In fact $N=\ell\delta_z$, where $\ell=N(W)$, and $P-N$ is the image of an optimizer on $R_*$.
3. **Recovery of a prescribed optimizer.** Given any optimizer $\tau$ on $R_*$, there is one family of feasible plans $\rho_i$ with the exact stage marginals such that $\rho_i\Rightarrow\tau$, $C(\rho_i)\to C(\tau)=V_*$, and $C(\rho_i)-V_i\to0$, all on the original filter $\mathcal F$. Individual stage costs may exceed $V_i$.
4. **Convergence on an entire refinement.** Fix any proper refinement $\mathcal H$ of $\mathcal F$, including $\mathcal F$ itself. If feasible $\sigma_i$ converge weakly to a signed measure $\tau$ and their excess tends to zero on $\mathcal H$, then on that same $\mathcal H$

   $$
   \sigma_i^+\Rightarrow\tau^+,\qquad
   \sigma_i^-\Rightarrow\tau^-,\qquad
   |\sigma_i|\Rightarrow|\tau|.
   $$

## Proof

The product probability is feasible, so $V_i\le AB$. Since $C(\sigma)\ge cd\,|\sigma|(W)$, a uniform cost bound puts both Jordan parts in weakly compact sets of positive measures on $W$. On a fixed compact product the marginal constraints are weakly closed and $C$ is weakly lower semicontinuous, which gives attainment.

At one stage write $\sigma=P-N$ in Jordan form and let $(a,b)$ be its corner. Move an $x$ coordinate under $P$ to $a$ with probability $dN_X/dP_X$ and a $y$ coordinate to $b$ with probability $dN_Y/dP_Y$, independently given $(x,y)$. These densities lie in $[0,1]$ by the marginal balances. Moving all of $N$ to $(a,b)$ at the same time preserves the signed marginals. The term $(x-a)(y-b)$ can only decrease in the positive part. Comparing the costs gives

$$
\int \bigl[2b(x-a)+2a(y-b)+(x-a)(y-b)\bigr]\,dN\le C(\sigma)-V.
$$

As the excess tends to zero and $z_i\to z$, this bound forces every joint limit $(P,N)$ to satisfy $N=\ell\delta_z$. The limiting marginal identities give $P_X=\mu+\ell\delta_\alpha$ and $P_Y=\nu+\ell\delta_\beta$. Both measures are carried by $R_*$, and their difference has the prescribed marginals. For the lower value bound, first refine the filter to realize $\liminf V_i$, then extract the two Jordan parts of stage minimizers together. Continuity of $xy$ on $W$ gives $V_*\le C(P-N)\le\int xy\,d(P+N)=\liminf V_i$.

For the upper bound, choose the desired optimizer $\tau=G-\ell\delta_z$ in Jordan form. Move the probability coupling $G/(1+\ell)$ to the marginals $(\mu_i+\ell\delta_{a_i})/(1+\ell)$ and $(\nu_i+\ell\delta_{b_i})/(1+\ell)$. On compact intervals the marginal $W_1$ distances tend to zero. The shadow construction of Eckstein and Nutz gives positive couplings converging to this specified coupling. For the sum metric, the shadow's $W_1$ displacement is the sum of the two marginal distances. The Lean proof of this positive-coupling step uses coordinate couplings with mean displacement tending to zero. [Eckstein and Nutz (2022), Definition 3.1 and Lemma 3.2](https://arxiv.org/pdf/2110.06798v3#page=8)

Restore the mass $1+\ell$ to get $G_i$, and set $\rho_i=G_i-\ell\delta_{z_i}$. The marginal equalities give feasibility on each full product. On the original filter $\rho_i\Rightarrow\tau$ and $|\rho_i|\le G_i+\ell\delta_{z_i}$, so $\limsup C(\rho_i)\le C(\tau)$. Together with the lower bound and $V_i\le C(\rho_i)$, this proves value convergence and recovery for the same family.

For any near-optimal family, value convergence now gives $\int xy\,d(P+N)=V_*$ at every joint cluster point. A common atom of mass $u=\min\{P(\{z\}),\ell\}$ at the corner would disappear from both parts of the difference. Hence
$V_*\le C(P-N)=V_*-2\alpha\beta u$. Positivity forces $u=0$. If the signed plans already converge to $\tau$ on $\mathcal H$, every joint cluster point on $\mathcal H$ therefore equals $(\tau^+,\tau^-)$. Relative compactness gives convergence of the pair on all of $\mathcal H$. Adding the two components yields weak convergence of the variation measures.

## Verification and a written example

Independent written audits matched the four statements above to the following declarations checked in Lean 4.27.0. The recorded axioms for each are `propext`, `Classical.choice`, and `Quot.sound`.

| Conclusion | Declaration in `SignedTransportCorner.ProductCost.ValueLimit` |
| --- | --- |
| Values | `stageValue_tendsto` |
| Joint cluster points | `exists_joint_jordan_cluster` and `every_joint_jordan_cluster_is_optimal` |
| Prescribed optimizer | `near_optimal_recovery_of_prescribed_optimizer` |
| Entire refinement | `jordan_and_variation_tendsto_on_refinement` |

An independent audit confirmed the Lean 4.27.0 proofs for this finite example. They establish the exact marginals, the two plan costs, the stage and limit optimal values, and the total variation norm of the difference after pushforward to the plane. The signed plans, their Jordan parts, and their total variation measures all converge weakly along any proper filter for which $h\to0$. The individual row and column tail estimates remain written results. Take $0<h<1/2$, $K_h=\{1,1+h,2,3\}$, $J_h=\{1,2,3\}$, and both marginals $\delta_3$. Set
$\sigma_h=\delta_{(1+h,3)}+\delta_{(3,1)}-\delta_{(1+h,1)}$ and let $\sigma_0$ denote the same expression at $h=0$. The bound $|\phi(x)+\phi(y)|\le xy$ on $[1,3]^2$ for $\phi(t)=2t-5/2$ gives the lower bound $2\phi(3)=7$. The feasible plan $\sigma_0$ has cost $7$ on each stage product and on $R_*$, so $V_h=V_*=7$. As $h\downarrow0$, the excess $4h$ vanishes and the Jordan parts converge weakly. Four distinct unit atoms remain in $\sigma_h-\sigma_0$, so $\|\sigma_h-\sigma_0\|_{\mathrm{TV}}=4$ throughout. [Earlier written example](./03-stability-of-near-optimal-signed-transport-plans.md#a-weak-star-limit-at-total-variation-distance-four)
