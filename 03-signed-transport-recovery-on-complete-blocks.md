# Recovering signed transport plans when atoms merge

**Unrefereed work in progress · 5 December 2026.** The proof has been independently checked in writing. Lean verification remains outstanding. Priority is unconfirmed.

A sufficient condition for stability when atoms merge is that each allowed limiting pair lifts to a complete block, with balanced marginal masses in each graph component. The limiting relation can be sparse. The size of the correction depends on the marginal error and the graph diameter, uniformly in the block sizes.

## Statement

Work in $W=[a,A]\times[b,B]$ with $a,b>0$. A plan is a real signed array on the allowed pairs, with the prescribed row and column sums. Its cost is $C(\sigma)=\sum_{u,v}uv\,|\sigma(u,v)|$, and $\|\sigma\|_{\rm TV}=\sum_{u,v}|\sigma(u,v)|$. We test weak convergence of these atomic measures against $C(W)$.

Fix finite $X\subset[a,A]$, $Y\subset[b,B]$ and a relation $R\subset X\times Y$. At each stage take finite $X_i,Y_i$ in the respective intervals and surjections $p_i:X_i\to X$, $q_i:Y_i\to Y$. Set $P_i=p_i\times q_i$ and assume

$$
h_i^X=\max_{u\in X_i}|u-p_i(u)|\to0,\qquad
h_i^Y=\max_{v\in Y_i}|v-q_i(v)|\to0,\qquad R_i=P_i^{-1}(R).
$$

The last equality allows every pair above each limiting edge and requires every stage edge to project into $R$. Write $\bar\mu_i=(p_i)_\#\mu_i$, $\bar\nu_i=(q_i)_\#\nu_i$ for the pushforwards of the prescribed probability marginals. For limit probabilities $\mu,\nu$ on $X,Y$, assume

$$
\varepsilon_i=\|\bar\mu_i-\mu\|_1+\|\bar\nu_i-\nu\|_1\longrightarrow0.
$$

Weak convergence of the marginals implies this condition by testing with continuous functions constant near each limiting atom. In each connected component of the undirected bipartite graph on $X\sqcup Y$, require the total row mass of $\bar\mu_i$ to equal the total column mass of $\bar\nu_i$. This balance holds for feasible stage marginals and passes to the limit. Let $D$ be the largest component diameter, with each edge of length one.

Then the stage minima $V_i$ converge to the limit minimum $V_*$. For each prescribed limit optimizer $\tau$, there are near-optimal plans $\rho_i$ with the exact stage marginals such that $\rho_i\Rightarrow\tau$, $C(\rho_i)\to C(\tau)$ and $C(\rho_i)-V_i\to0$. If the limit optimizer is unique, every choice of exact stage minimizers converges weakly to it along the entire net.

## Distribution and correction

Let $k_x$ be the normalized restriction of $\mu_i$ to the fiber over $x$ when $\bar\mu_i(x)>0$. On a zero-mass fiber use any probability on it. Surjectivity ensures the fiber is nonempty. Define $l_y$ from $\nu_i$ in the same way. Distribute each edge mass $z(x,y)$ according to $k_x\otimes l_y$ to form the array $L_i z$. The blocks are disjoint, so $(P_i)_\#L_i z=z$ and $|L_i z|=L_i|z|$.

Orient edges from rows to columns. In each component the vertex demands $d_i=(\bar\mu_i-\mu,\nu-\bar\nu_i)$ sum to zero. Match their positive and negative parts within the component and send each matched mass along a shortest path. The signed edge flow $\eta_i$ has row sums $\bar\mu_i-\mu$ and column sums $\bar\nu_i-\nu$. The total mass routed is $\varepsilon_i/2$ and each path uses at most $D$ edges. The same routing with demands $(\mu,-\nu)$ gives a feasible limit plan.

For any feasible limit plan $\tau$, set $\rho_i=L_i(\tau+\eta_i)$. Its row marginal on each fiber is $\bar\mu_i(x)k_x$, exactly the restriction of $\mu_i$. The column identity follows likewise. The within-stage correction satisfies

$$
\|\rho_i-L_i\tau\|_{\rm TV}=\|\eta_i\|_1\le D\varepsilon_i/2.
$$

Put $h_i=\max(h_i^X,h_i^Y)$ and $\kappa_i=B h_i^X+A h_i^Y$. For $f\in C(W)$ let $\omega_f$ be its modulus of continuity in the max metric. The lift moves atoms by at most $h_i$ and preserves absolute mass on each block. Since the weight $uv$ changes by at most $\kappa_i$ there,

$$
\begin{aligned}
|\langle f,\rho_i-\tau\rangle|&\le\omega_f(h_i)\|\tau\|_1+\|f\|_\infty D\varepsilon_i/2,\\
|C(\rho_i)-C(\tau)|&\le\kappa_i\|\tau\|_1+AB D\varepsilon_i/2.
\end{aligned}
$$

Conversely, for a feasible stage plan $\gamma$, the pushforward $\bar\gamma=(P_i)_\#\gamma$ is supported on $R$, and $\bar\gamma-\eta_i$ has the limit marginals. The triangle inequality on each block gives $C(\bar\gamma)\le C(\gamma)+\kappa_i\|\gamma\|_{\rm TV}$. Minima are attained by finite dimensionality, closed marginal constraints and $C\ge ab\|\cdot\|_{\rm TV}$. Applying the two estimates to minimizers, with $\delta_i=AB D\varepsilon_i/2$, gives

$$
\frac{V_*-\delta_i}{1+\kappa_i/(ab)}\le V_i\le(1+\kappa_i/(ab))V_*+\delta_i.
$$

For exact stage minimizers, the pushforwards are eventually bounded on the fixed finite graph. Every cluster point has the limit marginals and is optimal by the pushforward estimate. Uniqueness gives convergence of the whole net of pushforwards. The original plans have the same weak limit because pushing forward changes their $f$-integrals by at most $\omega_f(h_i)V_i/(ab)$.

## Two finite relations

On $X=Y=\{1,2\}$ allow only $(1,1),(1,2),(2,2)$. These three edges form a path of diameter $3$. Row masses $(1/4,3/4)$ and column masses $(3/4,1/4)$ force edge masses $3/4,-1/2,3/4$ in that order, giving $V_*=19/4$. Each of the three allowed pairs can be split into a complete block.

In the five-point closed-relation example, $r$ merges with $3$. The stage omits $(1,r)$ above the allowed pair $(1,3)$. There the stage minima tend to $6$, the limit minimum is $5$, and every weak recovery of the limit optimizer has limiting excess $8$ above the stage minima. [Signed transport on a fixed closed relation](./03-signed-transport-on-a-fixed-closed-relation.md)
