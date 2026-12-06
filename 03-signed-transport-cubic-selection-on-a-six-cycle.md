# A cubic cost difference on a six-edge transport cycle

**Unrefereed work in progress · December 2026.** The results have been independently checked in writing. Lean verification is outstanding. Priority is unconfirmed.

Two motions of three row points and three column points give product costs that agree on every edge through order $h^2$. For the first motion, a whole segment of transport plans minimizes the cost. For the second, a difference of $4h^3/3$ between the endpoints selects a unique optimizer. The limiting coordinates on each axis are pairwise distinct, and the same optimizer sets apply when signed plans are allowed.

## The six-edge example

Give each row and column mass $1/3$. Allow only $(i,i)$ and $(i,i+1)$ for $i=1,2,3$, with cyclic column indices. Let $D$ put mass $1/3$ on each diagonal edge and $R$ put mass $1/3$ on each cyclic edge. If $t_i$ is the mass on $(i,i)$, the row equations give $1/3-t_i$ on $(i,i+1)$, and the column equations give $t_i=t_{i-1}$. Thus every feasible real array is $z_\theta=\theta D+(1-\theta)R$ for $\theta\in\mathbb R$. The nonnegative plans form the segment $0\le\theta\le1$.

For $\lambda\in\{0,1\}$ and $0<h<1/4$, take the coordinates

$$
\begin{gathered}
a=(1,2,3),\qquad b=(2,1,3),\qquad u=(0,1,0),\qquad v=(0,1,1),\\
x^\lambda(h)=(1+\lambda h^2)a+hu,\qquad
y^\lambda(h)=(1-\lambda h^2)b+hv .
\end{gathered}
$$

All coordinates are positive. With $(p\otimes q)_{ij}=p_iq_j$, the product cost array is exactly

$$
c_h^\lambda=a\otimes b+h(u\otimes b+a\otimes v)+h^2u\otimes v
 +\lambda h^3(a\otimes v-u\otimes b)-\lambda^2h^4a\otimes b .
$$

Write $C_h^\lambda(z)=\sum_{ij}c_{h,ij}^\lambda|z_{ij}|$ over the allowed edges. For a cost array $p\otimes q$, three times the difference between the costs of $D$ and $R$ is the alternating edge sum $B(p,q)=\sum_{i=1}^3p_i(q_i-q_{i+1})$. Direct substitution gives $B(a,b)=B(u,v)=0$, $B(u,b)=-2$ and $B(a,v)=2$. Applying this sum to the displayed expansion yields

$$
C_h^\lambda(D)-C_h^\lambda(R)=\frac{4\lambda h^3}{3}.
$$

| Motion | Exact optimizers | Excess cost of $z_\theta$ for $0\le\theta\le1$ |
| --- | --- | --- |
| $\lambda=0$ (affine coordinates) | The entire segment $[R,D]$ | $0$ |
| $\lambda=1$ (quadratic coordinates) | $R$ alone | $4\theta h^3/3$ |

To check the table with unrestricted signs, set $\alpha=C_h^\lambda(D)>0$ and $\beta=C_h^\lambda(R)>0$. The endpoint plans have disjoint supports, so the cost for every real $\theta$ is $\alpha|\theta|+\beta|1-\theta|$. For $\theta<0$ it exceeds the cost at $R$ by $(-\theta)(\alpha+\beta)$. For $\theta>1$ it exceeds the cost at $D$ by $(\theta-1)(\alpha+\beta)$. Hence every signed optimizer lies in the segment.

At $h=0$ this segment is optimal for both motions. For $\lambda=1$ and $\theta>0$, the limit plan $z_\theta$ puts mass $\theta/3$ at $(a_1,b_1)=(1,2)$, where the limiting $R$ has zero mass. A continuous test equal to one near this point and zero near the other limiting edges separates the two. Thus the loss of exact recovery persists for weak convergence of measures.

## What second-order data determine on a fixed polytope

Let $P$ be a fixed nonempty bounded polytope of labelled arrays. Consider linear objectives $\langle c_h,z\rangle$ with $c_h=c_0+hc_1+h^2c_2+r_h$ and $\|r_h\|_\infty=o(h^2)$ as $h\downarrow0$. Starting from $F_{-1}=P$, define $F_k$ by minimizing $\langle c_k,z\rangle$ on $F_{k-1}$ for $k=0,1,2$. For every sufficiently small $h>0$,

$$
G_h:=\arg\min_{z\in P}\langle c_h,z\rangle
=\arg\min_{z\in F_2}\langle r_h,z\rangle .
$$

Indeed, compare any vertex outside $F_2$ with a fixed vertex in $F_2$. At the first index $k$ where their coefficients differ, the outside vertex has larger cost, by $h^k(d+o(1))$ with $d>0$. Finiteness excludes all such vertices at once. On $F_2$ the first three coefficients are constant.

For a given $z\in F_2$, exact labelled recovery means choosing $z_h\in G_h$ for every sufficiently small $h>0$ with $z_h\to z$. This holds exactly when $z\in G_h$ for all sufficiently small $h$. Among the finitely many closed faces of $F_2$, those excluding $z$ stay a positive distance away. Conversely, eventual membership allows the choice $z_h=z$. Thus recovery of all of $F_2$ is equivalent to eventual constancy of the residual objective on $F_2$. Recovery of one relative interior point already forces this condition. In the six-edge example $F_2=[R,D]$ for both motions, and the cubic term decides between the two optimizer sets in the table.
