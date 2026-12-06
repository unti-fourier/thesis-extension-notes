# Weak limits and cost loss when signed transport coordinates merge

**Unrefereed work in progress.** The arguments and example have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

## Three edges collapsing to one point

Give two row labels and two column labels the same marginal masses $(1/4,3/4)$ on each axis. Allow the three edges $(1,1),(1,2),(2,1)$, written here as pairs of labels. The second row and the second column each have only one edge. The marginal equations therefore force the signed edge masses, in the order displayed, to be

$$
(-1/2,\ 3/4,\ 3/4).
$$

Put the two labels on each axis at coordinates $(1,1+h)$ for $h>0$. Charge each edge its product of coordinates times its absolute mass. The unique feasible plan is an exact optimizer of cost $2+3h/2$. As $h\downarrow0$, its coordinate measure converges weakly to $\delta_{(1,1)}$, the unique feasible plan after the merger. The stage minimum tends to $2$ and the limit plan costs $1$. At the merged point, positive mass $3/2$ meets negative mass $1/2$. Cancelling $1/2$ from each accounts for the entire cost difference.

Keep the column coordinates and move the row coordinates to $(h^2,2h^2)$. The same signed masses now meet at $(0,1)$. The stage cost tends to zero, which is the cost of $\delta_{(0,1)}$. Cancellation at a point of zero product cost is invisible to the cost.

## Which measures are weakly attainable?

Fix finite row and column label sets $U,V$ and an allowed edge set $E\subseteq U\times V$. The coordinates $x_u(h),y_v(h)$ and probability marginals $\mu(h),\nu(h)$ admit convergent real power series at $h=0$. For all sufficiently small $h>0$, assume feasibility, positive coordinates and pairwise distinct coordinates **within each axis**. Labels can coincide in position at $h=0$, where zero coordinates are allowed. For a real edge array $\gamma$ with the prescribed row and column sums, write

$$
\rho_h(u,v)=(x_u(h),y_v(h)),\qquad
C_h(\gamma)=\sum_{e=(u,v)\in E}x_u(h)y_v(h)|\gamma_e|.
$$

At a positive stage, distinct positions on each axis identify the labelled plans with the coordinate measures on $\rho_h(E)$ having the specified marginals. Their total variation costs agree.

Use the standard linear program for signed edge arrays. Orient edges from rows to columns and delete one redundant incidence equation per connected component. The result is $\bar A\gamma=b(h)$ with $\bar A$ of full row rank and $b(h)$ obtained from $(\mu(h),-\nu(h))$. Component balance follows from feasibility and persists at $0$. Write $\gamma=p-q$ with $p,q\ge0$ and minimize $\sum_{e=(u,v)\in E}x_u(h)y_v(h)(p_e+q_e)$. Removing any common positive mass from $p_e,q_e$ preserves $\gamma$ and lowers this linear objective. Thus $p_e q_e=0$ at each stage optimum and the split cost there equals $C_h(\gamma)$.

For each basis $J$ of $M=[\bar A,-\bar A]$, the basic entries are $M_J^{-1}b(h)$ and the remaining entries vanish. Each basic entry and each difference of two basic objective values is analytic at $0$. Its sign for small positive $h$ is determined by its first nonzero Taylor coefficient, with identically zero entries and ties allowed. Finiteness gives one interval $0<h<\delta$ on which the set $\mathcal O$ of bases giving feasible solutions of minimum cost is constant. This includes degenerate basic solutions. Write $\gamma^J(h)$ for the signed array of basis $J$ and set

$$
K=\operatorname{conv}\{\gamma^J(0):J\in\mathcal O\}.
$$

Positive stage costs make the optimal face of the split problem compact. Its vertices are basic feasible solutions, so the optimal labelled arrays form the convex hull of the $\gamma^J(h)$ for $J\in\mathcal O$. These finitely many arrays extend continuously to $0$ and bound all optimal arrays in $\ell^1$. Taking a convergent subsequence of the convex coefficients puts every subsequential label limit in $K$. Conversely, the fixed coefficients of any $\gamma\in K$ give an analytic family of exact optimizers on **all** of $0<h<\delta$ with limit $\gamma$.

The weakly attainable coordinate measures are exactly

$$
(\rho_0)_\#K=\left\{\sum_{e\in E}\gamma_e\,\delta_{\rho_0(e)}:\gamma\in K\right\}.
$$

Indeed, from any weakly convergent sequence of stage optimizers as $h\downarrow0$ one can extract a convergent subsequence of their bounded label arrays. For each continuous test $f$ on a common compact box, the finite list $f(\rho_h(e))$ converges uniformly in $e$ to $f(\rho_0(e))$. This identifies the weak limit. Conversely, the fixed convex coefficients above recover each displayed measure along all sufficiently small $h>0$.

## When does weak recovery preserve cost?

Let $V_{\rm lab}(0)$ be the minimum with the endpoint marginals and the original labels. Every $\gamma\in K$ attains this value, and the stage minima tend to it. To see this, choose a right inverse $H$ of $\bar A$. Any feasible endpoint array $\eta$ has feasible signed approximants $\eta+H(b(h)-b(0))$ of cost tending to $C_0(\eta)$. Comparing them with an exact optimal family tending to $\gamma$ proves the assertion.

Fix a weakly attainable measure $\tau$ and any $\gamma\in K$ with $(\rho_0)_\#\gamma=\tau$. At each position $\xi\in\rho_0(E)$, let $P_\xi,N_\xi$ be the sums of the positive and negative parts of the edge masses there, both counted positively. The endpoint unit cost is $c(\xi)=\xi_1\xi_2$. Since $\tau(\{\xi\})=P_\xi-N_\xi$,

$$
V_{\rm lab}(0)-\int xy\,d|\tau|
=\sum_{\xi\in\rho_0(E)}c(\xi)\bigl(P_\xi+N_\xi-|P_\xi-N_\xi|\bigr)
=2\sum_{\xi\in\rho_0(E)}c(\xi)\min(P_\xi,N_\xi).
$$

Thus exact stage optimizers recover both $\tau$ and its total variation cost precisely when each position with $c(\xi)>0$ receives mass of at most one sign in the chosen lift. The left side depends only on $\tau$, so the criterion gives the same answer for every attainable lift.
