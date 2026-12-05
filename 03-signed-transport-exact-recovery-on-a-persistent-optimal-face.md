# Exact recovery of signed transport optimizers on a fixed finite graph

**Unrefereed work in progress · 5 December 2026.** The proof and the four-edge example have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

When atoms merge, a prescribed limit optimizer can admit feasible approximations whose costs converge to the minimum even though every exact stage optimizer has a different limit. The criterion below gives exact recovery. Dual equality selects the edges and signs on which to work. Directed cuts determine whether the marginal error can be corrected using those edges.

## A sufficient condition for a prescribed optimizer

Fix finite row and column label sets $U,V$ and an edge set $E\subset U\times V$. At stage $i$, the row coordinates $x_{i,u}$ are distinct and the column coordinates $y_{i,v}$ are distinct. In a common compact rectangle $W\subset(0,\infty)^2$ they converge along a net to $x_u,y_v$, respectively. Limit coordinates may coincide. Write

$$
\rho_i(e)=(x_{i,u},y_{i,v}),\qquad \rho(e)=(x_u,y_v),\qquad
c_{i,e}=x_{i,u}y_{i,v},\qquad c^0_e=x_u y_v
$$

for $e=(u,v)$. Let $\mu_i,\nu_i$ be the prescribed probability marginals on the two label sets. A feasible stage plan is a real signed array $\gamma$ on $E$ with these row and column sums. Its cost is $C_i(\gamma)=\sum_e c_{i,e}|\gamma_e|$. Fix a finite limit relation $R_*\supset\rho(E)$ in $W$ and a specified optimizer $\tau$ on $R_*$ for the given limit probability marginals and cost $C_*(\tau)=\int xy\,d|\tau|$.

Choose $S\subset E$ and signs $s_e\in\{-1,1\}$ on $S$. Orient each positive edge from row to column and each negative edge from column to row. Let $D$ be outgoing minus incoming flow at each vertex. For $w\ge0$ on $S$, the signed array $sw=(s_e w_e)$ has the required stage marginals exactly when $Dw=b_i$, where $b_i=(\mu_i,-\nu_i)$. Assume the following three conditions.

1. **Dual equality on the chosen edges.** A potential $\phi^0$ on the labels satisfies $\phi^0_u-\phi^0_v=s_ec^0_e$ on $S$ and $|\phi^0_u-\phi^0_v|<c^0_e$ on $E\setminus S$. Choose a spanning forest of $S$. On each cycle $L$ formed by adding one of the remaining edges of $S$ to the forest, require $\sum_{e\in L}\epsilon_{L,e}s_ec_{i,e}=0$ at every sufficiently late stage. Here $\epsilon_{L,e}$ is $+1$ when the cycle traverses the edge from row to column, and $-1$ otherwise. If $S$ is a forest, there are no cycle equations.
2. **A lift of the signed plan and its total variation.** Treat $sw$ and $w=|sw|$ as measures on the labelled edges. Define the set of lifts by the two measure identities

   $
   K_\tau=\bigl\{w\in[0,\infty)^S:\ \rho_\#(sw)=\tau,\quad
            \rho_\#|sw|=\rho_\#w=|\tau|\bigr\}.
   $

   Require $K_\tau\ne\varnothing$ and $\eta_i=\min_{w\in K_\tau}\|b_i-Dw\|_1\to0$. Within each fibre all nonzero masses of a lift have the sign of the target mass. A zero-mass fibre receives no mass, and $|\tau|(R_*\setminus\rho(S))=0$. The allowed distributions form a product of finite simplices, so the minimum exists. These identities hold before correcting the fine marginals. The masses on individual labels may oscillate.
3. **Marginal cuts.** Eventually $b_i(H)\le0$ for every vertex set $H\subset U\sqcup V$ with no outgoing edge of the oriented $S$. Here $b_i(H)$ is the sum over its vertices. Testing a weakly connected component and its complement gives balance in that component.

Then at every sufficiently late stage there is an **exact stage optimizer** $\gamma_i$ such that $(\rho_i)_\#\gamma_i$ converges weakly to $\tau$ along the original net and $C_i(\gamma_i)\to C_*(\tau)$. The choice of $\gamma_i$ depends on the prescribed $\tau$.

## Proof

Keep $\phi^0$ at each root of the forest and solve $\phi_{i,u}-\phi_{i,v}=s_ec_{i,e}$ along its edges. The cycle equations give the same equality on every remaining edge in $S$. Write $n=|U|+|V|$ and $\varepsilon_i=\max_E|c_{i,e}-c^0_e|$. Each tree path has at most $n-1$ edges, so $\|\phi_i-\phi^0\|_\infty\le(n-1)\varepsilon_i$. The strict inequalities on the finitely many edges outside $S$ therefore persist. Every feasible array $\gamma$ satisfies

$$
C_i(\gamma)\ge\sum_{e=(u,v)}(\phi_{i,u}-\phi_{i,v})\gamma_e
=\langle\phi_i,b_i\rangle .
$$

A feasible array with the chosen signs on $S$ and zero elsewhere attains equality. The potentials live on the labels, even when two labels have the same limit coordinate.

Choose a lift $w_i\in K_\tau$ attaining $\eta_i$. Put $r=b_i-Dw_i$ and $M=\|r\|_1/2$, the total positive residual since $\sum_v r_v=0$. If $M=0$, take the correction $d_i=0$. Otherwise give each oriented edge forward capacity $M$ and reverse capacity $w_{i,e}$. For any vertex set $H$ with a forward edge leaving it, the outgoing capacity is at least $M\ge r(H)$. If no forward edge leaves $H$, the outgoing capacity is $\sum_{e\ {\rm entering}\ H}w_{i,e}$, which is at least $r(H)$ by condition 3.

Join a source to the positive residuals and the negative residuals to a sink, using their absolute sizes as capacities. A source-side cut with original vertices $H$ has capacity $M-r(H)$ plus the outgoing capacity just bounded. The finite max-flow/min-cut theorem gives a flow of value $M$. Remove cycles and decompose the rest into simple paths. Each path uses at most $n-1$ original edges and their weights sum to $M$. Subtracting reverse flow from forward flow gives a correction $d_i$ satisfying

$$
w_i+d_i\ge0,\qquad D(w_i+d_i)=b_i,\qquad
\|d_i\|_1\le (n-1)\eta_i/2 .
$$

The reverse capacities enforce $d_{i,e}\ge-w_{i,e}$ even when positive entries of the lift approach zero. Set $\gamma_i=s(w_i+d_i)$ on $S$ and zero elsewhere. The dual bound now gives exact optimality.

Let $h_i=\max_{e\in E}\|\rho_i(e)-\rho(e)\|_\infty$ and let $\omega_f$ be the modulus of continuity of $f\in C(W)$ in this metric. The signed pushforward identity tests the uncorrected lift against $f$. The total variation identity gives $\sum_e w_{i,e}=\|\tau\|_{\rm TV}$ and $\sum_e c^0_e w_{i,e}=C_*(\tau)$. Consequently

$$
\begin{aligned}
\left|\int f\,d((\rho_i)_\#\gamma_i)-\int f\,d\tau\right|
&\le \omega_f(h_i)\|\tau\|_{\rm TV}+\|f\|_\infty(n-1)\eta_i/2,\\
|C_i(\gamma_i)-C_*(\tau)|
&\le \varepsilon_i\|\tau\|_{\rm TV}+\bigl(\max_E c_{i,e}\bigr)(n-1)\eta_i/2 .
\end{aligned}
$$

Both bounds tend to zero along the original net.

## A four-edge graph where the optimal face shrinks

Take all four edges between rows $(1,2)$ and columns $(1,3+h)$ with $0<h<1$. Prescribe $(m,1-m)$ on both axes, where $m=1/3$. Every feasible array and its cost have the form

$$
\tau(t)=\begin{pmatrix}t&m-t\\m-t&m+t\end{pmatrix},\qquad
F_h(t)=|t|+(5+h)|m-t|+(6+2h)|m+t| .
$$

At $h=0$ the optimizer interval is $[-m,0]$. Every target in that interval lifts with zero marginal error and satisfies the cut condition. For the sign pattern $(-,+,+,+)$, the cycle sum is $-1-(3+h)-2+(6+2h)=h$. This is the slope of $F_h$ on $(-m,0)$. The slope to the left of $-m$ is $-12-3h$, so convexity gives the unique stage minimizer $t=-m$. For a prescribed $-m<t\le0$, the same array has excess cost exactly $h(t+m)\to0$, while the exact stage optimizers converge to $\tau(-m)$. The failure occurs in the stage cycle equation, even with all four edges present and both marginals exact.

In the six-edge graph the cycle equation holds exactly while the costs on its leaves vary. In the five-point example an isolated edge is forced to carry mass above a fibre of zero target variation. These examples illustrate the two distinct hypotheses. [Six-edge recovery example](03-signed-transport-exact-recovery-on-a-six-edge-graph.md) · [Five-point example on a fixed closed relation](03-signed-transport-on-a-fixed-closed-relation.md)
