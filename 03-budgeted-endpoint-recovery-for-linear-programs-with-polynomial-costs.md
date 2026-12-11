# Budgeted endpoint recovery for linear programs with polynomial costs

*Research note in progress, unrefereed.*

If a linear program with a continuous right-hand side and polynomial costs can approach a prescribed point along one sequence of solutions within budget, it can reach the same endpoint along a continuous path. The coefficients below degree $d$ select a face at time zero. The allowance at scale $t^d$ determines how far above its minimum the last coefficient can be on that face.

## The endpoint criterion

Fix $A\in\mathbb R^{m\times n}$ of arbitrary rank. Let $b:\mathbb R\to\mathbb R^m$ be continuous on $[0,T)$ for some $T>0$, and put

$$
P(t)=\{x\geq 0\mid Ax=b(t)\},\qquad
c(t)=\sum_{j=0}^{d}t^j c_j,\qquad H_j(x)=c_j^\top x,
$$

where $d\geq1$. For all sufficiently small $t>0$, assume that $P(t)$ is nonempty and that $c(t)^\top x$ is bounded below on $P(t)$. Write $V(t)=\inf_{x\in P(t)}c(t)^\top x$. Let the slack $s(t)$ be nonnegative for all sufficiently small $t>0$, with $s(t)/t^d\to\gamma\in\mathbb R$ as $t\to0^+$. Thus $\gamma\geq0$. The slack may be discontinuous and its value at zero is immaterial.

Set $F_{-1}=P(0)$ and $F_j=\arg\min_{x\in F_{j-1}} H_j(x)$ for $0\leq j\leq d$. For $q\in F_{d-1}$ write $g(q)=H_d(q)-\inf_{F_{d-1}}H_d$. The proof supplies a minimizer of this last coefficient whenever the criterion applies.

**Theorem.** For any prescribed vector $q$, the following are equivalent.

1. There are $t_n\to0^+$ and $x_n\to q$ such that, eventually, $x_n\in P(t_n)$ and $c(t_n)^\top x_n-V(t_n)\leq s(t_n)$.
2. $q\in F_{d-1}$ and $g(q)\leq\gamma$.
3. There are $r>0$ and a continuous $y:[0,r)\to\mathbb R^n$ with $y(0)=q$ such that, for every $0<t<r$, $y(t)\in P(t)$ and $c(t)^\top y(t)-V(t)\leq s(t)$. If $\gamma=0$, this same path can be chosen to satisfy $c(t)^\top y(t)=V(t)$ throughout $(0,r)$.

The times in (1) may approach zero nonmonotonically. For a convergent sequence in (1), the constraints give $Aq=\lim_n b(t_n)=b(0)$ and $q\geq0$. In (2), membership in $F_{d-1}\subseteq P(0)$ supplies the endpoint feasibility used to construct the path. Every budget comparison uses the objective, right-hand side and optimal value at the same positive time.

## Proof

**From a sequence to the endpoint face.** After removing redundant rows, choose a primal and dual feasible basis at each sufficiently late stage. Finiteness gives a subsequence with one common basis. Let $L$ send the original right-hand side to the corresponding basic vector, with zero entries outside the basis. Its endpoint vector $z_0=L b(0)$ is feasible by passage to the limit. Write $R(t)^\top=c(t)^\top(I-LA)$ for the polynomial reduced costs. On the subsequence,

$$
0\leq R_i(t_n)x_{n,i},\qquad
\sum_i R_i(t_n)x_{n,i}=c(t_n)^\top x_n-V(t_n)\leq s(t_n).
$$

If the first nonzero coefficient of $R_i$ has order $m<d$, it is positive. Dividing the individual bound by $t_n^m$ gives $q_i=0$. For every $v\in P(0)$ we have $c(t)^\top(v-z_0)=\sum_i R_i(t)v_i$. At $v=q$ all coefficients below order $d$ of this difference vanish. Each reduced cost is nonnegative on a sufficiently small right interval, so $z_0$ minimizes the full objective at the fixed right-hand side $b(0)$ throughout that interval. Comparing first unequal coefficients shows $z_0\in F_d$, and the coefficient ties give $q\in F_{d-1}$. Keeping just the order-$d$ reduced costs in the nonnegative sum and dividing by $t_n^d$ yields $H_d(q)-H_d(z_0)\leq\gamma$.

**From the face to a path.** Freeze both the truncated objective $\sum_{j<d}t^jc_j$ and the full objective at one sufficiently small positive time. The signs and zero sets of the finitely many polynomial reduced costs stabilize. For each nearby feasible right-hand side, minimizing the two frozen objectives therefore gives the faces selected by $H_0,\ldots,H_{d-1}$ and by $H_0,\ldots,H_d$, respectively. For each frozen objective the Euclidean nearest point on its optimal face depends continuously on the right-hand side. This gives two continuous paths $u,z$ on a right interval including zero. Choose the truncated optimizer nearest to $q$, so $u(0)=q$, and choose the full optimizer nearest to the origin, so $z(0)\in F_d$. The two points minimize the same lower coefficients at each time. Consequently their actual cost gap satisfies

$$
E(t)=c(t)^\top u(t)-V(t)
    =t^d\bigl(H_d(u(t))-H_d(z(t))\bigr),
\qquad E(t)/t^d\longrightarrow g(q).
$$

- If $g(q)<\gamma$, the path $u$ itself satisfies the budget on a sufficiently small interval.
- If $g(q)=\gamma>0$, the cap $f(t)=\min\{1,(s(t)/t^d)/\max(\gamma,E(t)/t^d)\}$ tends to one even when $s$ jumps. A continuous minorant $0\leq w(t)\leq f(t)$ with $w(t)\to1$ therefore gives $w(t)E(t)\leq s(t)$ for all small $t>0$. To see why such a minorant exists, clip $f(1/v)$ to $[0,1]$ for $v>0$. The max-norm distance from $(1/t,0)$ to the graph of this clipped function is continuous in $t>0$, lies below $f(t)$ for small $t$, and tends to one since the graph heights tend to one at infinity. The path $w(t)u(t)+(1-w(t))z(t)$ has right-hand side $b(t)$, has excess exactly $w(t)E(t)$, and extends continuously to $q$.
- If $\gamma=0$, the endpoint condition gives $q\in F_d$. Apply the same nearest-point construction through $q$ with degree bound $d+1$. Its truncation removes the identically zero coefficient of degree $d+1$, so the resulting path minimizes the full objective at every sufficiently small positive time. This includes $s(t)=o(t^d)$ with positive slack.

Sampling any of these paths at times tending to zero gives (1).

## Relation to earlier work and verification

Spjøtvold, Tøndel and Johansen (2005, Theorem 11) treat a fixed linear objective and a right-hand side affine in a vector parameter. On their full-dimensional domain of parameters admitting optima, their algorithm continuously selects the optimizer of least Euclidean norm. Translating the variables by $q$ gives the corresponding nearest-point selection for a frozen objective. For a fixed linear multi-objective problem with a lexicographic optimum, Sherali and Soyster (1983) show that suitable scalar weights reproduce the entire lexicographic optimal set. [Spjøtvold, Tøndel and Johansen](https://doi.org/10.3182/20050703-6-CZ-1902.00903) · [Sherali and Soyster](https://link.springer.com/article/10.1007/BF00934527)

An earlier finite-graph note treats recovery of labelled signed plans under a prescribed excess budget. Here the question is which prescribed endpoints a general standard-form LP admits at scale $t^d$, with a continuous right-hand side and a continuous recovery path even at equality. Priority for this combined statement remains unconfirmed. [Earlier finite-graph budget criterion](03-signed-transport-weak-limits-and-excess-budgets.md#recovery-under-a-prescribed-budget)

Lean 4.27.0 checked `StandardFormLP.PolynomialBudget.polynomial_budget_recovery_iff`. The three conditions above correspond to `sequenceRecovery`, `endpointCondition` and `continuousRecovery`. The formal degree bound is $d=k+1$. The hypotheses `hlp`, `hs0` and `hs` encode, respectively, eventual feasibility and lower boundedness, eventual nonnegativity of the slack, and its normalized right limit. The path predicate requires continuity on $[0,r)$ and includes exact optimality on $(0,r)$ when $\gamma=0$. The recorded declaration uses only `propext`, `Classical.choice` and `Quot.sound`.
