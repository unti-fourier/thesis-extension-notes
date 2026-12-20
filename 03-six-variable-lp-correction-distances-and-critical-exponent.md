# Nearest $\ell^p$ corrections and a critical exponent in a six-variable linear program

*Work in progress. The mathematical argument has passed an independent written check. The full English text has also passed an independent written check. The result has not been verified in Lean. This note is unrefereed, and priority is unconfirmed.*

At residual width $t^2$, the Euclidean and $\ell^3$ norms select exactly the same nearest corrections. Yet the Euclidean minimum can equal $t^2$, while the $\ell^3$ minimum is always strictly smaller. We determine all nearest points for $1<p<\infty$ and the critical exponent at which a distance budget of $t^2$ first becomes attainable at some time. We also identify which points of the $\ell^\infty$ nearest set arise as $p\to\infty$.

## The two constraints on a correction

Fix $0<t<1/2$ and write
$$
\delta=t^2,\qquad m=\delta/2,\qquad v=t\sin(\log t),\qquad
a=|v|/2,\qquad b=1-a,\qquad \lambda=a/m=|v|/\delta.
$$
In the order $(x_1,x_2,y_1,y_2,r,k)$, let $P_t$ be the set of nonnegative vectors satisfying
$$
y_i-x_i+r+k=1\quad(i=1,2),\qquad x_1+x_2-2r=\delta.
$$
Let $H$ be the matrix of these equations in the displayed order. The linear program minimizes $6\delta k$ over $P_t$. Our reference point $z(t)\in P_t$ has
$$
x_1=y_1=m+\max(v,0),\qquad x_2=y_2=m+\max(-v,0),\qquad r=a,\qquad k=b.
$$
The reference path extends to a Lipschitz path at zero since $|v|\le t$ and $v'(t)=\sin(\log t)+\cos(\log t)$ for $t>0$.

**Residual width.** Let $S(w)$ denote the positive support of $w$ and $e_k$ the unit vector for $k$. For $c\ge0$, a point $\tilde z\in P_t$ belongs to $\mathcal A_c(t)$ if there exist an optimal point $w$ of the linear program and a multiplier $\pi\in\mathbb R^3$ for which $\rho=6\delta e_k-H^\top\pi$ satisfies
$$
\rho_\ell\le c\delta\quad(\ell\in S(\tilde z)),\qquad
\rho_\ell\ge-c\delta\quad(\ell\in S(w)).
$$
The two bounds use the same multiplier. Both witnesses may be chosen afresh at each time.

**Distance budget.** Using all six coordinates, put
$$
D_p(c,t)=\min_{\tilde z\in\mathcal A_c(t)}\|\tilde z-z(t)\|_p.
$$
The pointwise budget has coefficient one. We ask whether $D_p(c,t)\le t^2$. We treat continuous selection with an arbitrary finite distance constant separately.

## Distances and all nearest points

For $1<p<\infty$ define
$$
f_p(x)=1+|1-2x|^p+2|1-x|^p+|x|^p.
$$
Let $\theta_p$ be the unique solution in $(1/2,2/3)$ of
$$
2(2\theta_p-1)^{p-1}+\theta_p^{p-1}=2(1-\theta_p)^{p-1}.
$$
Write $h_p=\min\{a,m\theta_p\}$, $F_t=P_t\cap\{k=0\}$ and $B_t=P_t\cap\{x_1x_2=0\}$.

**Proposition.** The distance and admissible set are given by the following table.

| Width coefficient | Admissible set | $D_p(c,t)$ |
|---|---|---|
| $0\le c<1$ | $F_t$ | $3^{1/p}b$ |
| $1\le c<6/5$ | $F_t\cup B_t$ | $m\,f_p(\min\{\lambda,\theta_p\})^{1/p}$ |
| $c\ge6/5$ | $P_t$ | $0$ |

For $c<1$ the unique nearest point is $z(t)+(0,0,b,b,0,-b)$. For $c\ge6/5$ it is $z(t)$.

For distinct indices $i,j\in\{1,2\}$, use the order $(x_i,x_j,y_i,y_j,r,k)$ and put
$$
Q_{ij}(s,K)=(\delta+2a-2s,\ 0,\ \delta+2a-s-K,\ s-K,\ a-s,\ b+K).
$$
In the middle range the nearest points are exactly $Q_{ij}(h_p,0)$ for the indices with $z_{x_j}=m$. There is one if $v\ne0$ and there are exactly two if $v=0$. The two-point case occurs only in the middle range.

### Which points are admissible?

In the order with $i$ first, $w^{(i)}=(2+\delta,0,2+\delta,0,1,0)$ is feasible with objective zero. Hence $F_t$ is the optimal face. Each of its points is admissible with itself as witness and $\pi=0$.

For $\pi=\delta(q_1,q_2,\sigma)$ the normalized residual in this order is
$$
g=\rho/\delta=(q_i-\sigma,q_j-\sigma,-q_i,-q_j,2\sigma-q_i-q_j,6-q_i-q_j).
$$
Suppose $c<6/5$ and $\tilde k>0$ at an admissible point. Denote its witness coordinates by stars. Then $k^\ast=0$ and $y_1^\ast+y_2^\ast=2+\delta$. If both $y$ coordinates were positive, we would obtain $6=g_k-g_{y_1}-g_{y_2}\le3c$, which is impossible. Choose $i,j$ with $y_i^\ast>0$ and $y_j^\ast=0$. The equations give $x_j^\ast=r^\ast-1\ge0$ and $x_i^\ast=1+r^\ast+\delta>0$. Thus $r,x_i,y_i$ all belong to the witness support, and
$$
6=g_k-g_r-2g_{x_i}-2g_{y_i}\le6c.
$$
This forces $c\ge1$. If $\tilde x_j>0$, then $6=g_k+g_{x_j}-g_{x_i}-2g_{y_i}\le5c$, again impossible. Hence $\tilde z\in B_t$.

Conversely, if $\tilde x_j=0$, take $w^{(i)}$ and $(q_i,q_j,\sigma)=(1,4,2)$. Then $g=(-1,2,-1,-4,-1,1)$ meets both bounds at $c=1$. For $c=6/5$, take $w^{(1)}$ and $\pi=\delta(6,18,12)/5$. In the original order $g=(-6,6,-6,-18,0,6)/5$. The upper bound holds everywhere and the lower bound holds on $\{x_1,y_1,r\}$. Increasing $c$ preserves both bounds.

### Proof of the distance formula

On $F_t$ the change in $k$ is $-b$ and the two changes in $y$ sum to $2b$. Convexity gives a lower bound of $2b^p$ for the sum of their absolute $p$th powers. Equality in the total bound $3b^p$ requires equal changes in $y$ and no change in $x_1,x_2,r$. The point stated above realizes these conditions.

On a branch of $B_t$ with $\tilde x_j=0$, put $M=z_{x_j}=z_{y_j}\in\{m,m+2a\}$, $s=a-\tilde r$ and $K=\tilde k-b$. In the order with $i$ first, the difference vector is
$$
(M-2s,-M,M-s-K,-M+s-K,-s,K).
$$
Since $|M-s-K|^p+|M-s+K|^p\ge2|M-s|^p$,
$$
\|\tilde z-z(t)\|_p^p\ge M^p f_p(s/M)+|K|^p,\qquad s\le a.
$$
First minimize this lower bound allowing every $s\le a$. The function $f_p$ is strictly convex, with $f_p'(1/2)<0<f_p'(2/3)$. Its unique minimizer is therefore the root $\theta_p$ above. The relaxed minimum requires $K=0$ and $s=\min\{a,M\theta_p\}$. These values are feasible since $0\le s\le a$ and the resulting vector is $Q_{ij}(s,0)$. Thus the relaxation is exact on each branch.

The branch minimum in the $p$th power is
$$
M^p\min_{x\le a/M}f_p(x).
$$
It increases strictly with $M>0$ since the domain shrinks and $f_p\ge1$. This selects exactly the branches with $M=m$. Taking $s=K=0$ on such a branch bounds the distance by $4^{1/p}m\le2\delta<1/2$, whereas the distance to $F_t$ exceeds $3/4$. This proves the proposition.

Direct substitution gives $\theta_2=\theta_3=4/7$. Thus the sets of nearest points coincide for these two exponents at every width and time. In the middle range $h_2=\min\{a,2\delta/7\}$ and $D_2(c,t)^2=3h_2^2+(\delta-2h_2)^2$.

## Which nearest points survive at the endpoint exponents?

The scalar minimizer has the same limit at both ends of the exponent range.
$$
\lim_{p\downarrow1}\theta_p=\lim_{p\to\infty}\theta_p=\tfrac12.
$$
Indeed, a subsequential limit above $1/2$ as $p\downarrow1$ would turn the defining equation into $3=2$. For the other limit the equation gives
$$
1<\frac{\theta_p}{1-\theta_p}<2^{1/(p-1)}.
$$
Consequently, at each fixed time in the middle range, both limits select
$$
Q_{ij}(h_1,0),\qquad h_1=\min\{a,m/2\},\qquad z_{x_j}=m.
$$
When $v=0$ both points persist in both limits.

To identify these limits directly, the branch bound at $p=1$ uses $f_1(x)=1+|1-2x|+2|1-x|+|x|$. This function decreases strictly up to $1/2$ and increases strictly thereafter. The same argument with $K=0$ gives exactly the selected points and $D_1=2\delta-3h_1$.

For the maximum norm, setting the coordinate $x_j$ to zero costs $M\ge m$. With $M=m$, the condition $|m-2s|\le m$ forces $0\le s\le m$. The larger absolute error in the $y$ pair is $|m-s|+|K|$. Hence $D_\infty=m$ and all nearest points are
$$
Q_{ij}(s,K),\qquad z_{x_j}=m,\qquad
0\le s\le\min\{a,m\},\qquad |K|\le s.
$$
These bounds give feasible points since $s\le a$, $|K|\le s$ and $b>m$. If $v\ne0$ this is a triangle. The limit from finite exponents selects its $\ell^1$ minimizer, on the line $K=0$.

For $c<1$ the $\ell^1$ distance is at least $3b$ from the changes in $k$ and the sum of the two $y$ changes. Equality forces both $x$ coordinates and $r$ to stay fixed, giving the same unique point as for $1<p<\infty$. In $\ell^\infty$ the change in $k$ forces distance at least $b$. Equality forces both $y$ changes to equal $b$ since they sum to $2b$. The equations then give the full segment
$$
z(t)+(R,R,b,b,R,-b),\qquad -\min\{a,m\}\le R\le b.
$$
The finite-exponent limit selects $R=0$. For $c\ge6/5$ both endpoint norms select $z(t)$ alone.

## When does a distance budget of $t^2$ suffice?

For $c<1$ the budget always fails, and for $c\ge6/5$ the minimum is zero. In the rest of this section fix $1\le c<6/5$. Define
$$
L(p)=\min_{0\le x\le2/3}f_p(x)^{1/p}\qquad(1\le p<\infty).
$$
This is continuous by joint continuity on the fixed compact interval of minimization. It decreases strictly because each value before minimization is the $\ell^p$ norm of
$$
(1,1-2x,1-x,1-x,x),
$$
which has at least two nonzero entries. For two exponents, evaluate both norms at a minimizer for the smaller exponent. Since $L(1)=5/2$ and $L(2)=\sqrt{12/7}$, there is exactly one $p_\ast\in(1,2)$ with $L(p_\ast)=2$.

For $p_\ast\le p<2$, let $r_p$ be the unique root
$$
f_p(r_p)=2^p,\qquad 0<r_p\le\theta_p.
$$
Indeed, $f_p(0)=4>2^p$, $f_p$ decreases strictly up to $\theta_p$, and $f_p(\theta_p)\le2^p$. Thus $r_{p_\ast}=\theta_{p_\ast}$, while $r_p<\theta_p$ for $p_\ast<p<2$.

The table gives both feasibility and equality of the **minimum** distance with the budget. Recall that $\lambda=|\sin(\log t)|/t$.

| Exponent | Times with $D_p(c,t)\le t^2$ | Times with $D_p(c,t)=t^2$ |
|---|---|---|
| $1\le p<p_\ast$ | None | None |
| $p=p_\ast$ | $\lambda\ge\theta_{p_\ast}$ | All feasible times |
| $p_\ast<p<2$ | $\lambda\ge r_p$ | $\lambda=r_p$ |
| $p=2$ | All | $v=0$ |
| $2<p\le\infty$ | All | None |

For finite $p>1$ the test is $f_p(\min\{\lambda,\theta_p\})\le2^p$. At $p=p_\ast$ every feasible time gives the same minimum because the argument has reached $\theta_{p_\ast}$. For $p_\ast<p<2$ equality holds precisely at $|\sin(\log t)|=r_p t$. At $p=2$ the value at zero is exactly $2^p$, and for $p>2$ it is strictly smaller. The endpoint formulas give the rows for $p=1,\infty$. The times with $\sin(\log t)=0$ and those with $|\sin(\log t)|=1$ both accumulate at zero, so both outcomes occur arbitrarily near zero whenever $p_\ast\le p<2$.

## An integer certificate for the critical exponent

The exact bounds are
$$
\boxed{\frac{2823}{2347}<p_\ast<\frac{5047}{4196}}.
$$
Write $G_p(x)=f_p(x)-2^p$. Set $T=10^9$, $x_0=507818872/T$ and
$$
A=T(2x_0-1,x_0,1-x_0,2)
 =(15637744,507818872,492181128,2000000000).
$$
For this calculation write $p=1+r/d$. The two rows give integer bounds for the four powers in the order of $A$.

| Exponent | $r$ | $d$ | $k_1$ | $k_2$ | $k_3$ | $k_4$ |
|---|---|---|---|---|---|---|
| $p_-=2823/2347$ | 476 | 2347 | 430285445 | 871593917 | 866082405 | 1150939580 |
| $p_+=5047/4196$ | 851 | 4196 | 430285263 | 871593857 | 866082342 | 1150939661 |

For each row and each of its four entries, integer exponentiation gives
$$
k_i^d<A_i^r T^{d-r}<(k_i+1)^d.
$$
Thus $u_i=(A_i/T)^{p-1}$ lies strictly between $k_i/T$ and $(k_i+1)/T$. Substitute these rational bounds according to the signs of the coefficients in
$$
\begin{aligned}
G_p(x_0)&=1+(2x_0-1)u_1+x_0u_2+2(1-x_0)u_3-2u_4,\\
G_p'(x_0)&=p(2u_1+u_2-2u_3).
\end{aligned}
$$
The first row gives
$$
G_{p_-}(x_0)>2\cdot10^{-7},\qquad -7\cdot10^{-9}<G_{p_-}'(x_0)<0.
$$
By convexity, the tangent at $x_0$ bounds $G_{p_-}$ from below. Throughout $[1/2,2/3]$ this bound exceeds $2\cdot10^{-7}-7\cdot10^{-9}/6>0$. The minimizer lies in this interval, so $L(p_-)>2$. For $p_+$ the single evaluation $G_{p_+}(x_0)<-5\cdot10^{-8}$ gives $L(p_+)<2$. Strict decrease of $L$ proves the enclosure.

**Numerical approximation.** Bisection in the two defining equations gives $p_\ast\approx1.20281218058$. The rational enclosure above uses only the eight integer comparisons and rational arithmetic.

## Continuous selection near zero

Fix $1\le p\le\infty$. A continuous path $\tilde z(t)\in\mathcal A_c(t)$ on some $(0,T_0]$, $0<T_0<1/2$, with $\|\tilde z(t)-z(t)\|_p\le C t^2$ for some finite $C\ge0$ exists exactly when $c\ge6/5$.

Indeed, $F_t$ stays at distance at least $b>3/4$ in every norm considered here. This excludes $c<1$ and forces any such path in the middle range into $B_t$ for all sufficiently small positive times. There $u=\tilde x_1-\tilde x_2$ satisfies $|u|=\delta+2\tilde r>0$. Continuity forces a constant sign on that interval. Yet $|u-v|\le2Ct^2$, and $t_n^\pm=\exp(-2\pi n\pm\pi/2)$ gives $v(t_n^\pm)=\pm t_n^\pm$, forcing opposite signs for large $n$. For $c\ge6/5$ the reference path itself works.

Thus in the middle range a pointwise choice within $2t^2$ exists for every exponent, even though no finite distance constant permits a continuous choice. All conclusions here concern the specified program and reference path.
