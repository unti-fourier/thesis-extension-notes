# Stability of signed transport with a product cost

**Work in progress · 2 December 2026.** Unpublished, unrefereed research note. The proofs were checked in writing and have no Lean formalization.

Let $K,J\subset(0,\infty)$ be nonempty compact sets of admissible values, with minima $a,b$. For probability laws $\mu,\nu$ on these sets define
$$
 V_{K,J}(\mu,\nu)=\inf_\sigma\int_{K\times J}xy\,d|\sigma|(x,y),
$$
where $\sigma$ is a finite real signed measure with marginals $\mu,\nu$. Write $S$ for the set of negative Jordan masses of optimal plans. For a continuous profile, its admissible set is its range. An admissible row with zero marginal mass can carry entries of both signs. This distinction affects even a two-point limit.

## A vanishing row

Take $K=J=\{1,3\}$, $\mu_\varepsilon=\varepsilon\delta_1+(1-\varepsilon)\delta_3$ and $\nu=(\delta_1+\delta_3)/2$, with $0<\varepsilon<1/2$. In increasing order of values the plan
$$
 \begin{pmatrix}\varepsilon-\tfrac12&\tfrac12\\[2pt]1-\varepsilon&0\end{pmatrix}
$$
has cost $5-4\varepsilon$. This is exact. The function $\phi(x)=2x-5/2$ satisfies $|\phi(x)+\phi(y)|\le xy$ on $[1,3]^2$, as the two inequalities are affine in each variable and hold at the four corners. The resulting lower bound $\int\phi\,d\mu_\varepsilon+\int\phi\,d\nu$ equals the displayed plan's cost.

The laws $\mu_\varepsilon$ converge even in total variation to $\delta_3$. If the row $1$ remains admissible, the same certificate and matrix at $\varepsilon=0$ give limiting cost **5**. If the limiting left profile is constant $3$, its range is $\{3\}$ and the cost is **6**, since $3\int y\,d\nu=6$ and the positive plan attains it. Both problems fit inside the same compact positive interval.

## A uniform bound

Write $Q_\gamma$ for the increasing quantile of a positive measure $\gamma$, parametrized by Lebesgue measure on $(0,\gamma(\mathbb R))$. With $N=1+\ell$, set
$$
 P(\ell)=\ell ab+\int_0^N
 Q_{\mu+\ell\delta_a}(u)\,Q_{\nu+\ell\delta_b}(N-u)\,du .
$$
Then $V=\min_{0\le\ell\le1}P(\ell)$ and $S=\operatorname{argmin}_{[0,1]}P$. To see this, a plan with negative mass $\ell$ pays at least $\ell ab$ on its negative part. The marginals of its positive Jordan part are $\mu,\nu$ plus two measures of mass $\ell$. Moving the added measures to the respective minima decreases their quantiles. For positive marginals of mass $N$, opposite ranks minimize the product integral. Indeed, at any two thresholds the joint upper tail has mass at least $(s_1+s_2-N)_+$, where $s_1,s_2$ are the marginal tail masses. Opposite ranks attain this bound, which integrates to the product cost. This is the positive fixed-marginal rearrangement used here. [Tchen (1980)](https://doi.org/10.1214/aop/1176994668)

The padded quantiles give a continuous $P$ by translation continuity in $L^1$. For $\ell\ge1$ they give $P(\ell)=b\int x\,d\mu+a\int y\,d\nu+(2\ell-1)ab$, which is increasing. At each minimizing $\ell$, subtract $\ell\delta_{(a,b)}$ from the positive opposite-rank coupling. Cancellation of mass $v>0$ would lower the cost by $2abv$ below the global lower bound. Thus every minimizing parameter is attained as a negative Jordan mass. For continuous profiles on compact phase spaces, push the two Jordan parts to values separately for the lower bound. For the upper bound, lift the positive coupling by splitting the ranges into bins and distributing each cell mass by the product of the normalized restrictions of the padded phase marginals to its two inverse images. A weak-star cluster as the mesh vanishes preserves both marginals and cost. Subtract the atom at a pair of minimizing phase points.

Let the laws and admissible sets now vary. Write $(a_n,b_n)$ and $(a,b)$ for their actual minima. Suppose all left values lie in a common compact positive interval with upper bound $A$, and all right values in one with upper bound $B$. Put $d_X=W_1(\mu_n,\mu)$ and $d_Y=W_1(\nu_n,\nu)$. For $0\le\ell\le1$,
$$
 |P_n(\ell)-P(\ell)|
 \le B d_X+A d_Y+
 \ell\bigl(B|a_n-a|+A|b_n-b|+|a_nb_n-ab|\bigr).
 \tag{1}
$$

Indeed, the padded left quantile equals its minimum for the first $\ell$ units of rank, then equals the original quantile shifted by $\ell$. Its $L^1(0,N)$ difference from the limiting padded quantile is exactly $d_X+\ell|a_n-a|$. Reversing the right rank preserves the analogous distance. Subtract the two products and then add the difference of the negative costs. On a compact interval weak convergence gives $d_X,d_Y\to0$. In one dimension $W_1=\int|F_n-F|=\int_0^1|Q_n-Q|$, and the CDFs converge at every continuity point of the limit. [Vallender, 1973 original](https://www.mathnet.ru/eng/tvp4387) and [1974 translation](https://doi.org/10.1137/1118101)

At fixed admissible ranges, or more generally when $a_n=a$ and $b_n=b$, $|V_n-V|\le B d_X+A d_Y$. For moving minima the right side of (1) at $\ell=1$ bounds $|V_n-V|$. Thus weak convergence of the laws together with $a_n\to a$ and $b_n\to b$ gives convergence of costs.

## What converges for optimizers

Under the same convergence assumptions, $\sup_{s\in S_n}\operatorname{dist}(s,S)\to0$. Indeed $P(s)\le V+2\|P_n-P\|_\infty$ on $S_n$, and $P$ stays strictly above $V$ on every compact set disjoint from $S$. A unique limiting negative mass therefore attracts every choice of optimal masses. For the plans themselves on a fixed $K\times J$, $\|\sigma_n\|\le V_n/(ab)$, the marginal constraints are weak-star closed along convergent data, and weighted variation is weak-star lower semicontinuous. Every cluster plan is optimal, with convergence of plans when the limiting plan is unique.

A tie can prevent Hausdorff convergence of $S_n$ even with both minima fixed. In the same two-point table, keep $\varepsilon$ fixed and replace the larger row value $3$ by $r\in(1,3]$. The row labels are now $1,r$ and the column labels remain $1,3$. Put $u=1/2-\varepsilon$ and write the first matrix entry as $-k$. The other entries in row order are $\varepsilon+k,\ 1/2+k,\ u-k$. The cost is convex in $k$. On $[0,u]$ its slope is $4-2r$, immediately to the left its slope is $2-2r<0$, and immediately to the right it is $4+4r>0$. Thus $S=\{0\}$ for $r<2$, $S=[0,u]$ for $r=2$, and $S=\{u\}$ for $r>2$. The same mass sets result with both admissible ranges fixed to $[1,3]$, by the formula for $P$.

## Prior work and scope of the check

Carroll, Massaneda and Ortega-Cerdà already minimize an integral against the total variation of real signed plans with probability marginals. Their proposition on $[0,1]$ gives zero infimum for the cost $|x-y|^p$ when $p>1$. The estimate (1) and the disappearing-row example above concern the strictly positive cost $xy$. [Carroll, Massaneda and Ortega-Cerdà (2020), revised author version](https://arxiv.org/abs/2003.03165v3)

A check on 2 December 2026 covered the public GitHub note collections and targeted README searches, the Hexagon catalog, and Zenodo record metadata. Searches included “signed couplings”, “signed transport”, and combinations with “total variation” or “negative mass”. No matching statement of the moving-minimum estimate and the two-point discontinuity was identified in the material checked. This was a limited comparison. Priority remains unverified. [GitHub note collection at the checked revision](https://github.com/unti-fourier/thesis-extension-notes/tree/88de46da30dc17c3818eed5830229730b5a96e07) · [Hexagon](https://hexagonmath.org/) · [Zenodo](https://zenodo.org/)
