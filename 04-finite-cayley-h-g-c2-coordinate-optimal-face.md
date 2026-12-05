# All maximizers of the finite Cayley coefficient on $G\times C_2$

*Unreviewed work in progress. The proof has been independently checked in writing. It has not been verified in Lean. Priority remains undetermined.*

Let $G$ be a finite group of order $n$ with identity $e$, and write $C_m=\mathbb Z/m\mathbb Z$. On $K=G\times C_2$, the generating set $S$ consists of **every nonidentity horizontal step** $s_h=(h,0)$ for $h\ne e$ and the single vertical step $v=(e,1)$. The word length is $\ell(x,z)=\mathbf1_{\{x\ne e\}}+\mathbf1_{\{z=1\}}$. Put $a=1-1/n$, so the mean length is $\bar\ell=a+1/2$.

For a real array $y$ of total sum zero, use counting measure and left translation to define

$$
 J(y)=\sum_{u\in K}(\bar\ell-\ell(u))y(u),\qquad
 V_s(y)=\sum_{u\in K}|y(u)-y(s^{-1}u)|,\qquad
 B_s=2-\frac{V_s(\ell)}{2n}.
$$

The finite Cayley coefficient $H(K,S)$ is the maximum of $J(y)$ under $V_s(y)\le B_s$ for every $s\in S$. Each horizontal step changes $\ell$ at $e$ and $h$ in each row, and the vertical step changes it at all $2n$ vertices. Thus $B_{s_h}=2a$ and $B_v=1$.

**Theorem.** The value is

$$
 H(K,S)=\left(1-\frac1n\right)^2+\frac14 .
$$

For $n\ge2$, every maximizer occurs exactly once on the following closed segment, with $0\le w\le1/[2(n-1)]$.

| Height $z$ | $y(e,z)$ | $y(x,z)$ for each $x\ne e$ |
|---|---|---|
| $0$ | $o=a^2/2+1/4-(n-1)w/2$ | $p=-a/(2n)+w/2$ |
| $1$ | $q=a^2/2-1/4+(n-1)w/2$ | $r=-a/(2n)-w/2$ |

## The edge count and its equality conditions

Assume $n\ge2$. Write $m_z=\sum_x y(x,z)$ and $c_x=\sum_z y(x,z)$. Centering gives $J(y)=c_e+m_0$. In each row the ordered pair $u\to x$, with $u\ne x$, has the unique left label $h=xu^{-1}$. Its reverse has label $h^{-1}$. Thus, even for a nonabelian group,

$$
 \sum_{h\ne e} V_{s_h}(y)
 =2\sum_{z=0}^1\sum_{\{u,x\}\in\binom{G}{2}}|y(u,z)-y(x,z)|.
$$

For an involution the two orientations occur in the same directional sum.

Give each undirected horizontal edge capacity $1/n$. In each row send $1/n$ from $e$ to every other vertex, with zero flow between nonidentity vertices. On each vertical edge send its full capacity $1/2$ from height $0$ to height $1$. The two divergences (outflow minus inflow) are $f(x)=\mathbf1_{\{x=e\}}-1/n$ and $g(z)=\mathbf1_{\{z=0\}}-1/2$. Pairing them with $y$ gives

$$
 c_e\le\frac1{2n}\sum_{h\ne e}V_{s_h}(y)\le a^2,\qquad
 m_0\le\frac14 V_v(y)\le\frac14 .
$$

The centered array $y_0(x,z)=a f(x)/2+g(z)/(2n)$ has horizontal variations $2a$, vertical variation $1$, and $(c_e,m_0)=(a^2,1/4)$. Hence the bound is sharp.

For every maximizer, an edge between two nonidentity vertices contributes $|y(u,z)-y(x,z)|/n$ to the gap in the horizontal bound. Equality forces the entries at all nonidentity vertices to agree within each row. At $n=2$ each row already has a single such vertex. The saturated flows impose $o\ge p$, $q\ge r$, $o\ge q$, and $p\ge r$ in the notation of the table. The attained bounds, centering, and equality of the nonidentity columns give the marginal sums.

$$
 (m_0,m_1)=(1/4,-1/4),\qquad c_e=a^2,\qquad c_x=-a/n\quad(x\ne e).
$$

These margins alone allow row perturbations $d,-d$ with $\sum_xd_x=0$, a space of dimension $n-1$. Equality on the edges of zero flow makes the $d_x$ equal for $x\ne e$, leaving one parameter.

Solving the marginal equations with $w=p-r$ gives the table. The other successive differences are $o-q=1/2-(n-1)w$ and $q-p=(n-2)(1/(4n)+w/2)$. The flow inequalities therefore give precisely the stated interval. Conversely, each array in the interval has

$$
 V_{s_h}(y)=2\big((o-p)+(q-r)\big)=2(c_e-c_h)=2a,\qquad
 V_v(y)=2(m_0-m_1)=1.
$$

It attains $J=a^2+1/4$, and its entries recover $w=p-r$. In the coordinate-product family $y_0+t f(x)g(z)$ of the companion note, the parameter is $t=1/2-nw$. [Tight cuts and uniqueness for the finite Cayley coefficient](04-finite-cayley-h-tight-cuts-and-uniqueness.md#a-segment-of-maximizers-on-the-coordinate-product)

## Small orders and two cyclic examples

For $n=1$, a centered array is $(u,-u)$, its budget is $4|u|\le1$, and $J=u$. The unique maximizer is $(1/4,-1/4)$ with value $1/4$. For $n=2$, the middle values coincide, $q=p$, throughout the segment. The parameter still ranges from $0$ to $1/2$ and $H=1/2$.

In the two cyclic examples, the four entries are listed in the same order $(o,p,q,r)$ as in the theorem.

| $K$ | $H(K,S)$ | Range of $w$ | $(o,p,q,r)$ |
|---|---:|---|---|
| $C_4\times C_2$ | $13/16$ | $0\le w\le1/6$ | $(17,-3,1,-3)/32+(w/2)(-3,1,3,-1)$ |
| $C_6\times C_2$ | $17/18$ | $0\le w\le1/10$ | $(43,-5,7,-5)/72+(w/2)(-5,1,5,-1)$ |
