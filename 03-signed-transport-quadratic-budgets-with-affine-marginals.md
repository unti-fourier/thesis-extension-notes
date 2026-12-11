# Quadratic budgets for signed transport with affine marginals

*Unrefereed research note in progress.*

A quadratic budget selects a sublevel set on the endpoint face obtained by lexicographically minimizing the constant and linear costs. At zero quadratic allowance, every point minimizing the quadratic cost on that face can be recovered by exact optimizers.

## The recovery criterion

Fix a finite bipartite graph with labelled edge set $E$. Write $A$ for its incidence matrix, with $+1$ at each row endpoint and $-1$ at each column endpoint. A plan is a real vector $x\in\mathbb R^E$ of signed edge masses. The row and column marginals are probabilities, with signed vector $b(t)=(\mu(t),-\nu(t))=b_0+t b_1$. Suppose $Ax=b(t)$ is feasible for every sufficiently small $t>0$. On that same interval each edge has nonnegative cost $c_e(t)=c_{0e}+t c_{1e}+t^2c_{2e}$. Zero-cost edges are allowed. Put
$$
H_j(x)=\sum_{e\in E}c_{je}|x_e|,\qquad C_t(x)=H_0(x)+tH_1(x)+t^2H_2(x),
\qquad V_t=\min_{Ax=b(t)} C_t(x).
$$

At the endpoint set $F_{-1}=\{q:Aq=b_0\}$. For $j=0,1,2$ in order, let $m_j=\min_{F_{j-1}}H_j$ and $F_j=\{q\in F_{j-1}:H_j(q)=m_j\}$. These are the successive optimal faces in the sign-split linear program, expressed on the original labels. The proof below gives attainment at each step.

**Theorem.** Let $B_t=V_t+s_t$ with $s_t\ge0$ and $s_t/t^2\to\gamma\in[0,\infty)$. For a prescribed plan $q$, there exists a family $x_t\to q$ with $Ax_t=b(t)$ and $C_t(x_t)\le B_t$ for every sufficiently small $t>0$ if and only if
$$
\boxed{q\in F_1\quad\text{and}\quad H_2(q)-m_2\le\gamma.}
$$
Convergence is coordinatewise on the original edge labels. The criterion includes equality at a positive $\gamma$, even if $s_t/t^2$ approaches it from below. If $s_t=o(t^2)$, the recoverable set is exactly $F_2$. Every prescribed $q\in F_2$ has an affine family of exact stage optimizers tending to it, including when $s_t=0$ throughout. Allowing recovery along some sequence $t_n\downarrow0$ gives the same set.

## A dual branch selected at the moving marginals

For a signed edge $\ell=(e,\sigma)$ with $\sigma=\pm1$, write $a_\ell=\sigma A_e$ and $w_\ell(x)=\max(\sigma x_e,0)$. Splitting the variables into their positive and negative parts gives the dual constraints $a_\ell\cdot\phi\le c_e(t)$ and dual objective $b(t)\cdot\phi$. The primal is feasible and bounded below. Finite linear programming duality gives attainment and equality of the two values. Fix one potential to zero in each connected component. Sums of edge costs along paths bound the remaining potentials, so a dual optimal vertex exists at each stage.

Choose optimal vertices along a sequence $t_n\downarrow0$. Each vertex is determined by independent tight signed columns forming a spanning forest. One such forest recurs on a subsequence. Its equations give a single polynomial $\phi(t)=\phi_0+t\phi_1+t^2\phi_2$. The forest is fixed while the potential can vary. Each slack $R_\ell(t)=c_e(t)-a_\ell\cdot\phi(t)$ is a quadratic or lower-degree polynomial nonnegative on that subsequence. On a common right neighbourhood each slack is either identically zero or strictly positive. Let $S$ be the signed columns with identically zero slack.

For every plan, the dual gap at its own marginals satisfies
$$
C_t(x)-(Ax)\cdot\phi(t)=\sum_\ell w_\ell(x)R_\ell(t).
$$
At the selected stages, optimal plans use only columns in $S$. Their marginals therefore belong to the closed finitely generated cone spanned by $S$. This cone contains $b_0$ by closure, and $b(u)$ at one selected time $u>0$. Represent these two vectors using $S$ and subtract the two signed masses on each edge to obtain plans $k,y$ respectively. Their remaining signs are tight. Hence $C_t(k)=b_0\cdot\phi(t)$ and $C_t(y)=b(u)\cdot\phi(t)$ for all $0<t<u$. With $\theta=t/u$, the affine plan $p_t=(1-\theta)k+\theta y$ has marginals $b(t)$. Convexity and the dual lower bound give $C_t(p_t)=V_t=b(t)\cdot\phi(t)$. This proves optimality on a full interval for both the moving and the frozen marginals at the same stage costs.

## Necessity and recovery at equality

Write $R_\ell(t)=\sum_{j=0}^2 r_{\ell j}t^j$, and let $d_\ell$ be the order of its first nonzero coefficient, with $d_\ell=\infty$ for identically zero slack. Every finite leading coefficient is positive. For $Aq=b_0$ using no sign of order below $j$,
$$
H_j(q)-b_0\cdot\phi_j=\sum_{d_\ell=j}w_\ell(q)r_{\ell j}\ge0 .
$$
The plan $k$ attains equality for all three $j$. Successive minimization now gives $m_j=b_0\cdot\phi_j$, and $F_j$ consists of the endpoint plans using only signs of order greater than $j$. In particular, the quadratic coefficient of the *moving* value $b(t)\cdot\phi(t)$ is $m_2+b_1\cdot\phi_1$. The term due to marginal motion cancels when excess is measured relative to $V_t$.

Suppose $x_t\to q$ is within budget. In the gap identity each summand is nonnegative and the sum is $O(t^2)$. A sign of order zero thus carries $O(t^2)$ mass, and a sign of order one carries $O(t)$ mass. This gives $q\in F_1$. Keeping the terms of order two and using continuity of $w_\ell$ yields
$$
\liminf_{t\downarrow0}\frac{C_t(x_t)-V_t}{t^2}
\ \ge\sum_{d_\ell=2}w_\ell(q)r_{\ell2}=H_2(q)-m_2 .
$$
The argument applies along any sequence on which the plans converge.

For sufficiency fix $q\in F_1$ and set $g=H_2(q)-m_2$. Take $x_t^q=(1-\theta)q+\theta y$ with the same $u,y$ as above. Exact affinity of the marginals gives $Ax_t^q=b(t)$. At the frozen marginals the gap is exactly $C_t(q)-b_0\cdot\phi(t)=t^2g$. Convexity gives
$$
0\le C_t(x_t^q)-V_t\le (1-\theta)t^2g .
$$
For $g=0$ this is exact optimality. For $g<\gamma$ it gives the budget eventually. At $g=\gamma>0$, put
$$
\rho_t=\min\left\{1,\frac{s_t}{(1-\theta)t^2g}\right\},\qquad
z_t=\rho_t x_t^q+(1-\rho_t)p_t .
$$
Both plans in this mixture have marginals $b(t)$, and $C_t(z_t)\le V_t+s_t$. Since $\rho_t\to1$ and $p_t\to k$, the whole family converges to $q$.

## Two checks on four edges

**Choosing the dual at the endpoint can lose a cubic term.** Take row probabilities $(1/2+t,1/2-t)$, column probabilities $(1/2,1/2)$ and $0<t<1/2$. The costs and feasible plans are
$$
c(t)=\begin{pmatrix}2+t+t^2&2+t\\1&1\end{pmatrix},
\qquad x_t(r)=\begin{pmatrix}r&1/2+t-r\\1/2-r&r-t\end{pmatrix},
\quad r\in\mathbb R.
$$
In row-then-column order, $\phi(t)=(2+t+t^2,1,0,t^2)$ is feasible and tight on the three positive entries of $x_t(t)$. Thus $V_t=3/2+(3/2)t+t^2+t^3$. The frozen marginals also admit $\psi(t)=(2+t,1,0,0)$ as an optimum, witnessed by $x_0(0)$. On the moving problem it gives $b(t)\cdot\psi(t)=V_t-t^3$. Here $F_1=\{x_0(r):0\le r\le1/2\}$, $m_2=0$ and $H_2(x_0(r))=r$ on $F_1$. The recoverable interval is $0\le r\le\min(\gamma,1/2)$. Directly, $x_t(r)$ has excess $t^2(r-t)$ for $t\le r\le1/2$.

**A cubic term can exclude one path to a recoverable endpoint.** Now give both axes probabilities $(1/2+t,1/2-t)$ and every edge cost $t^2$. The feasible matrices have entries $r,\,1/2+t-r,\,1/2+t-r,\,r-2t$ in row order. At $r=0$ the sum of absolute entries is $1+4t$ and at $r=2t$ it is $1$. Both paths have the same labelled endpoint. Their excesses are $4t^3$ and zero, respectively. The second path recovers the endpoint under the exact budget.

## Sources and verification

Hikaru Awazu's original preprint, first posted on arXiv in 2025, characterizes amenability of discrete group actions on compact Hausdorff spaces through associated Banach algebras (Theorem 5.2). The finite-graph transport problem belongs to the *Thesis extension research notes* collection. An earlier note there treats weak limits under coordinate mergers and prescribed first-order budgets. The result here concerns prescribed edge masses before any such merger and budgets on the quadratic scale. [Awazu, arXiv:2504.08357v5](https://arxiv.org/abs/2504.08357v5) · [Earlier finite-graph budget criterion](03-signed-transport-weak-limits-and-excess-budgets.md#recovery-under-a-prescribed-budget)

For the underlying polyhedral geometry, Müller and Regensburger give a sign-compatible decomposition into elementary points and recession directions, and identify the elementary points by intersecting with closed orthants. The proof above derives the budget threshold from the orders of the dual slacks. [Müller and Regensburger (2016), Theorem 13 and Proposition 15](https://www.frontiersin.org/journals/genetics/articles/10.3389/fgene.2016.00090/full)

The theorem has been checked in writing twice, including an independent audit. One Lean lemma identifies all minimizing indices of a finite family of quadratic polynomials for sufficiently small positive $t$, including all ties at the lexicographic minimum. Another gives convex recovery on a fixed feasible set with a common optimizer and a prescribed exact quadratic excess. The moving-marginal theorem proved here remains unformalized. Priority in the literature is unconfirmed.
