# A common measure for the sharp amenability constant of a weighted discrete pair groupoid

**Work in progress (WIP). Unreviewed. Priority unassessed.**

The sharp bound for an approximate diagonal can be expressed using one probability measure that satisfies every row constraint at once. The formula applies to an arbitrary set of finite cluster values, including an unbounded one. Earlier notes compute explicit constants for a single cluster value and for particular two-cluster regimes. [One-cluster estimates](06-discrete-pair-groupoid-weight-clusters.md) · [Two-cluster formula](06-discrete-pair-groupoid-two-weight-clusters.md)

## The algebra and the row constraints

Give the discrete unit space $\mathbb N$ point masses $w_i>0$ with $\inf_i w_i>0$. For a finitely supported complex kernel $f$ on the pair groupoid $\mathbb N\times\mathbb N$, the coordinates $a_{ij}=w_j f(i,j)$ turn convolution into matrix multiplication. Let $A_w$ be the completion in the two-sided raw $I$-norm

$$
\|a\|_I=\max\left\{\sup_i\sum_j |a_{ij}|,\quad
                      \sup_j\frac{1}{w_j}\sum_i w_i|a_{ij}|\right\}.
$$

Write $D=\bigcap_{n\ge0}\overline{\{w_k:k\ge n\}}$, taking closures in $[0,\infty)$. Thus a value repeated at infinitely many indices counts as a cluster value. Use $Y=[0,\infty]$ as the compact space of labels. For each outer row $i$, form the finite measures

$$
\sum_{j=1}^{s}\frac{\ell_j^2}{w_i t_j}\,\delta_{t_j},
\qquad t_j\in D,\quad 0\le\ell_j\le t_j,\quad \sum_{j=1}^{s}\ell_j\le w_i .
$$

Labels may repeat. Let $K_i$ be the smallest convex set of finite positive measures on $Y$ containing these configurations that is weakly closed and downward closed in the measure order.

## The sharp constant

Let $\mathrm{AM}(A_w)$ be the infimum of uniform norm bounds for approximate diagonals in the completed projective tensor product $A_w\widehat\otimes_\pi A_w$. For each $a\in A_w$, a net $(z_\alpha)$ must satisfy $a\cdot z_\alpha-z_\alpha\cdot a\to0$, $\pi(z_\alpha)a\to a$, and $a\pi(z_\alpha)\to a$, where $\pi$ is multiplication. Writing $\mathcal P(D)$ for probabilities on $Y$ carried by $D$, the verified equality is

$$
\begin{aligned}
\mathrm{AM}(A_w)
&=\inf\{C>0\mid \exists\rho\in\mathcal P(D),\ \forall i,\ C^{-1}\rho\in K_i\}\\
&=\left(\sup_{\mu\in\bigcap_i K_i}\mu(Y)\right)^{-1}.
\end{aligned}
$$

The equality takes values in $[0,\infty]$, with $0^{-1}=\infty$.

For the lower bound, start with any approximate diagonal of bound $C$. At row $i$ and middle index $k$, extend the coefficient $u_{ik}v_{ki}$ from elementary tensors $u\otimes v$ to the completed tensor product. Evaluate this coefficient at $z_\alpha$, place its absolute value at $w_k$, and sum over $k$. Along one refining ultrafilter these row measures converge weakly to the same $\Lambda$ for every $i$. The row and weighted column estimates give $\Lambda/C\in K_i$ for every $i$, and $1\le\Lambda(Y)\le C$. Since $\Lambda$ is carried by $D$, its normalization $\rho=\Lambda/\Lambda(Y)$ is the required probability by downward closure.

Conversely, a common measure of mass $M>0$ yields an approximate diagonal for every bound $C>1/M$. Taking the infimum gives the sharp constant.

Lean 4.27.0 checked the common-measure extraction in `DiscretePairSharpLower.common_probability_in_all_hulls` and the two equalities in `DiscretePairSharpConstant.rawAmenabilityConstant_eq_common` for the weighted matrix completion above. The final declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.
