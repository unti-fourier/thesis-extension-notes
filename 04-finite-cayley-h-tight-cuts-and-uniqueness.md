# Tight cuts and uniqueness for the finite Cayley coefficient

*Unreviewed work in progress. The criterion, its three applications, and the coordinate-product perturbation below have been independently checked in writing. They have not been verified in Lean. Novelty and priority remain undetermined.*

A sharp flow bound gives the value of the finite Cayley coefficient $H$. To decide whether it determines the maximizing function as well, one can read the possible upper level sets from the flow and their heights from the directional budgets. On a coordinate product, even fixing both marginals leaves an interval of different maximizers.

## A criterion for uniqueness

Let $K$ be a finite group of order $N$ with symmetric generating set $S\subseteq K\setminus\{e\}$. Use left steps, counting measure, and word length $\ell$ from $e$. Put $b(x)=\bar\ell-\ell(x)$, where $\bar\ell$ is the mean length. Define $H(K,S)$ as the maximum of $J(y)=\sum_x b(x)y(x)$ over real functions of sum zero subject to
$$
 V_s(y)=\sum_x |y(x)-y(s^{-1}x)|\le B_s,\qquad
 B_s=2-\frac{V_s(\ell)}{N}\quad(s\in S).
$$

Fix symmetric weights $\lambda_s=\lambda_{s^{-1}}\ge0$ and a flow $\phi$ with divergence $b$ (outflow minus inflow). On the undirected edge $a=\{x,sx\}$ require $|\phi_a|\le c_a=2\lambda_s$. The factor two counts both orientations, including both endpoints in the same $V_s$ when $s=s^{-1}$. For a subset $U$ write
$$
 C_s(U)=|U\triangle sU|,\qquad h_U=\mathbf{1}_U-\frac{|U|}{N}\mathbf{1},\qquad
 q(U)=\sum_s\lambda_s C_s(U)-\sum_{x\in U}b(x).
$$
Summing the divergence on $U$ gives $q(U)=\sum_{a\in\partial U}(c_a-\phi_U(a))\ge0$, where $\phi_U(a)$ is the signed outward flow. Call $U$ **tight** if $q(U)=0$. Contract the edges with $|\phi_a|<c_a$. A tight set is exactly a union of the resulting components with no positive saturated edge entering it. Zero-capacity edges may cross freely.

**Proposition.** Suppose *all* nonempty proper tight sets form a chain $U_1\subsetneq\cdots\subsetneq U_r$. Set $M_{si}=C_s(U_i)$ and let $\Lambda=\{s:\lambda_s>0\}$ index the positive-weight rows. If there is a vector $t\ge0$ with $Mt\le B$ and $M_\Lambda t=B_\Lambda$, then $y_*=\sum_i t_i h_{U_i}$ attains the upper bound $\sum_s\lambda_s B_s$. If $M_\Lambda$ has column rank $r$, this maximizer is unique.

**Proof.** For any feasible $y$, let $L_j$ be the upper sets at its successive distinct values above its minimum and let $\delta_j>0$ be the corresponding jumps. Centering gives $y=\sum_j\delta_j h_{L_j}$. On each edge, differences of these nested indicators all have the same sign whenever nonzero, so $V_s(y)=\sum_j\delta_j C_s(L_j)$ for each $s$. Hence
$$
 \sum_s\lambda_sB_s-J(y)
 =\sum_s\lambda_s\bigl(B_s-V_s(y)\bigr)+\sum_j\delta_j q(L_j).
$$
The vector $t$ in the proposition makes both sums zero and certifies sharpness of this particular bound. Every maximizer must now use only tight sets for its positive jumps and exhaust every budget in $\Lambda$. Its jumps on the chain, padded with zeros, therefore solve the same active equations. Full column rank fixes the jumps, and centering fixes the additive constant. This is a sufficient rank condition. If it fails, the remaining inequalities can still matter.

The level-set identity is the cut-function case of the extension in L. Lovász (1983), “Submodular functions and convexity,” *Mathematical Programming: The State of the Art*, pp. 235–257. The closure description of tight cuts has its classical network counterpart in J.-C. Picard and M. Queyranne (1980), “On the structure of all minimum cuts in a network and applications,” *Mathematical Programming Study* 13, pp. 8–16. Here the rows of $M$ retain the budget for each Cayley direction.

## Reading the earlier certificates

The cited calculations supply functions attaining the respective bounds.

- For the two axes and the diagonal in $G\times G$, every edge off the root $o$ has strict slack, and the punctured graph is connected. Only $\{o\}$ is tight among nonempty proper sets. The active row $(2)$ fixes its jump. Bailey and Cameron (2021, §3) describe the underlying diagonal graph. [Diagonal generating set](04-finite-cayley-h-diagonal-generators.md) · [Bailey and Cameron](https://arxiv.org/abs/2101.02451)
- Starting with all nonidentity elements on the two axes of a product, adding all mixed elements makes every nonidentity element a direction. Give each edge capacity $1/N$ and send $1/N$ from the root to each other vertex, leaving all other flows zero. This has divergence $b$ and again leaves just the singleton tight set, with the same active row $(2)$. [All mixed generators](04-finite-cayley-h-all-mixed-generators.md)
- On $C_d\times C_{dm}$ with the common diagonal, $d,m\ge2$, the tight sets other than the empty and full sets are $\{o\}$ and $D=C_d\times\langle m\rangle$. The nonroot part of $D$ and each outer block are connected by edges of strict slack. Distinct outer blocks are joined by zero-flow edges of positive capacity. For $m=2$ there is just one outer block. The saturated edges order the three regions from the root outwards. A horizontal direction and a vertical direction leaving $D$ give the active rows $(2,0)$ and $(2,2d^2)$. Their determinant is $4d^2$. At $(d,m)=(2,2)$ the second jump is forced to zero although $D$ is tight. [Common cyclic diagonal](04-finite-cayley-h-common-cyclic-diagonal-two-cuts.md)

## A segment of maximizers on the coordinate product

Let $K=P\times Q$, where $|P|=p\ge2$ and $|Q|=q\ge2$. Use all nonidentity elements on the two coordinate axes. Set
$$
 f(x)=\mathbf{1}_{\{e_P\}}(x)-1/p,\qquad g(z)=\mathbf{1}_{\{e_Q\}}(z)-1/q,\qquad
 \alpha=\frac{1-1/p}{q},\qquad \beta=\frac{1-1/q}{p}.
$$
The additive word length gives $b(x,z)=f(x)+g(z)$. The coordinate budgets are $2q\alpha$ and $2p\beta$. In each $P$-slice give edges capacity $1/p$ and send $1/p$ from $e_P$ to every other point. Use $1/q$ in the same way on each $Q$-slice. The divergences add to $b$. The cuts $\{e_P\}\times Q$ and $P\times\{e_Q\}$ are tight and cross.

Consider $Y_t(x,z)=\alpha f(x)+\beta g(z)+t f(x)g(z)$. At $t=0$ the differences across positive flows are $\alpha$ or $\beta$, and every edge of strict slack has equal endpoint values. The variation identities below show that every coordinate budget is attained. Thus $Y_0$ is a maximizer. The perturbation $fg$ has zero row and column sums, so every $Y_t$ is centered and has this same objective. For each $s\in P\setminus\{e_P\}$ and $h\in Q\setminus\{e_Q\}$,
$$
 V_{(s,e_Q)}(Y_t)=2\sum_z|\alpha+t g(z)|,\qquad
 V_{(e_P,h)}(Y_t)=2\sum_x|\beta+t f(x)|.
$$
Indeed $f(x)-f(s^{-1}x)=\mathbf{1}_{\{e_P\}}(x)-\mathbf{1}_{\{s\}}(x)$, and the same identity holds for $g$. The signed sums, including the factor two, already equal the budgets. Feasibility on this line is therefore equivalent to nonnegativity of every term inside the absolute values. Substituting the two values of $f$ and of $g$ gives the exact interval
$$
 -\min\left\{\frac{p-1}{p(q-1)},\frac{q-1}{q(p-1)}\right\}
 \ \le t\le\
 \min\left\{\frac{p-1}{p},\frac{q-1}{q}\right\}.
$$
Zero is an interior point. Since $f(e_P)g(e_Q)>0$, distinct parameters in this closed interval give distinct maximizers, even with both marginals fixed.
