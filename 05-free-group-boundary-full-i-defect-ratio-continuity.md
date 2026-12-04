# Continuity of the full $I$-defect on free group boundaries at proportional radii

*Work in progress, 3 December 2026. The continuity, attainment and modulus proofs and the two critical coefficients have been independently checked in writing. This supplement is unrefereed and has not been verified in Lean.*

The limiting defect $\Gamma(\rho)$ is continuous in the ratio $\rho$ of test radius to support radius. It reaches $2$ at $\rho=1/2$. Writing $T=\log(1/(1-2\rho))$, the gap to $2$ is asymptotic to $2\log(3/2)/T$ as $\rho$ approaches $1/2$ from below. In the scalar problem, imposing reflection symmetry on the density reduces the coefficient to $\log 2$. An optimal density exists at each subcritical ratio.

## The value and its parameter

Give $F_k$ its standard symmetric generators and write $B_R=B(e,R)$ for the closed word ball. A continuous field on $X=\partial F_k$ assigns a probability row $p_x$ supported in $B_R$ to every $x$. Extend each row by zero and put $\phi_y(h)=p_{hy}(h)$, the **unnormalized source column**. With $(\lambda_g v)(h)=v(g^{-1}h)$, the defect of a field is

$$
\max_{g\in B_m}\max\left\{
\sup_{x\in X}\|p_x-\lambda_gp_{g^{-1}x}\|_1,\ 
\sup_{y\in X}\|\phi_y-\lambda_g\phi_y\|_1\right\}.
$$

For integer radii $R_n\to\infty$ and $m_n/R_n\to\rho\in(0,1)$, the infima of these defects converge to $\Gamma(\rho)$ for every sequence of finite ranks $k_n\ge2$. We use the variational formula for this limit from the [fixed-ratio theorem](05-free-group-boundary-full-i-defect-all-fixed-ratios.md).

Write $s=2\rho$ and index the scalar problem by the total arm length $s$. For $0\le s\le2$ and a nonnegative $L^1$ probability density $F$ on $[0,1]$, extended by zero, let

$$
\begin{aligned}
O_F(a,b)&=\int_0^\infty \min\{F(a+x),F(b+x)\}\,dx,\\
Q_s(F)&=\min_{a,b\ge0,\ a+b\le s}O_F(a,b),\\
V(s)&=\sup_F Q_s(F),\qquad D(s)=2(1-V(s))=\Gamma(s/2).
\end{aligned}
$$

We use the same $O_F$ and $Q_s(F)$ for nonnegative densities of smaller mass. The minimum can be taken on $a+b=s$, $a\ge b$. Extending both arms by $c$ drops the first $c$ units from the overlap integral. Interchanging the two arms preserves the integral. Throughout, $\log$ is natural unless a base is displayed.

**Theorem.** $\Gamma$ extends to a continuous nondecreasing function on $[0,1]$, with $\Gamma(0)=0$ and $\Gamma(\rho)=2$ for $\rho\ge1/2$. For $0<\rho<1/2$, every weak limit point of a maximizing sequence of density measures is absolutely continuous and its density attains the optimum. This also holds for near-maximizers at ratios tending to $\rho$. Two quantitative conclusions hold.

1. For $\delta\downarrow0$ the modulus on the whole interval satisfies
   $$
   \omega_\Gamma(\delta)
   :=\sup_{0\le\rho\le1-\delta}\big(\Gamma(\rho+\delta)-\Gamma(\rho)\big)
   =O\!\left(\frac{\log\log(1/\delta)}{\log(1/\delta)}\right).
   $$
2. Put $r=1-2\rho$, $T=\log(1/r)$, and let $V_{\rm sym}$ denote the supremum defining $V$ with the restriction $F(y)=F(1-y)$ almost everywhere. As $r\downarrow0$, the two gaps satisfy
   $$
   \begin{aligned}
   2-\Gamma((1-r)/2)=2V(1-r)&=\frac{2\log(3/2)}{T}+O(T^{-2}),\\
   2V_{\rm sym}(1-r)&=\frac{\log 2}{T}+O(T^{-2}).
   \end{aligned}
   $$

The estimates are independent of the free group rank. Attainment here concerns the scalar density in the limiting problem. The endpoint values refer to the continuous extension.

## Weak limits and subcritical optimizers

Inclusion of the arm triangles makes $V$ nonincreasing. Write $\omega_F(h)=\sup_{|u|\le h}\|F(\cdot+u)-F\|_1$. Comparing $(sa,sb)$ and $(ta,tb)$ on the unit triangle gives $|Q_t(F)-Q_s(F)|\le2\omega_F(|t-s|)$. Translations are continuous in $L^1$, so each $Q_s(F)$ is continuous in $s$ and their supremum $V$ is lower semicontinuous. The density $h^{-1}\mathbf1_{[0,h]}$ has $L^1$ distance $2$ from its translate by $h$. Thus the fixed-density argument alone gives no uniform control on a maximizing sequence.

For the other semicontinuity, take $s_i\to s>0$ and a subsequence with $V(s_i)\to v=\limsup_i V(s_i)$. Choose $F_i$ with $Q_{s_i}(F_i)\ge V(s_i)-o(1)$. Along a further subsequence $F_i\,dx$ converges weakly on $[0,1]$ to a probability $P=f\,dx+\sigma$, with $\sigma$ singular. Fix this limit before choosing an arm. For $a,b>0$ and $a+b<s$, the pair is eventually admissible. The measures

$$
\mathbf1_{[0,\infty)}(x)\min\{F_i(a+x),F_i(b+x)\}\,dx
$$

are supported on $[0,1]$ and have mass at least $v-o(1)$. A weak limit along a subsequence for this pair has mass at least $v$ and is dominated by both $T_{-a}P$ and $T_{-b}P$, where $T_{-a}P(E)=P(E+a)$. Domination follows by testing against nonnegative continuous functions on the line before taking the limit.

If a Lebesgue-null Borel set $Z$ carries $\sigma$, Tonelli's theorem gives $\int_{\mathbb R}\sigma(Z+u)\,du=0$. For almost every difference $b-a$ the two translated singular parts are therefore mutually singular. The common dominated measure for such a pair is absolutely continuous and has density at most both $f(a+x)$ and $f(b+x)$ on $x\ge0$. Hence $O_f(a,b)\ge v$ for almost every interior pair. Continuity of $O_f$ extends this inequality to the entire closed triangle, including pairs that could share an atom at the integration endpoint.

Writing $\alpha=\int f$, homogeneity gives $v\le Q_s(f)\le\alpha V(s)\le V(s)$, including when $\alpha=0$. This proves upper semicontinuity. For $s<1$ the uniform density gives $V(s)\ge1-s$. At a subcritical limit $s>0$, continuity gives $v=V(s)>0$, so $\alpha=1$ and $f$ is optimal. The argument applies along any weakly convergent subsequence of near-maximizers. At $s=0$ the bound $0\le D(s)\le 2s$ gives continuity from the right. For $1\le s\le2$, the pair $(1,0)$ gives $V(s)=0$.

## A modulus uniform in the ratio

First, a one-sided bound displays the role of an optimizer's tail. For $0<s<1$ and $s<t\le2$, stretch an optimizer $F_s$ by $t/s$, preserving its mass. The overlap at $(a,b)$ becomes $O_{F_s}(sa/t,sb/t)$. Trimming the stretched density at $1$ removes mass $u=\int_{s/t}^1F_s$. For $a\ge b$, the overlap can decrease only where $a+x>1$, and its loss there is at most the integral of the stretched density at $a+x$. Thus the loss is at most $u$. Restoring $u\mathbf1_{[0,1]}$ adds at least $u(1-t)_+$ in each test, by superadditivity of the pointwise minimum. Thus $D(t)-D(s)\le2\min\{1,t\}u$.

For an estimate independent of the optimizer, take $0<s<1$, $h>0$ and $s+h\le2$. We claim that every integer $J\ge2$ with $hJ^{2J}\le s/2$ satisfies

$$
0\le D(s+h)-D(s)\le\frac{11}{J}+\frac{4}{J^2}. \tag{1}
$$

Take any input density $F$ and put $T(L)=\int_{1-L}^1F$. Choose $0<l<w<L\le1$ with $w\le s/2$. Set $W=F\mathbf1_{[0,1-L)}$, $G=W*(\mathbf1_{[0,L]}/L)$ and $H=G+T(L)\mathbf1_{[0,1]}$. Then $H$ is a probability density on $[0,1]$. Every right translation of $W$ by $u\ge0$ extends the overlap integral down to $-u$, so concavity of the minimum gives $O_G\ge O_W$. Translating the averaging kernel gives $\|G(\cdot+v)-G\|_1\le2|v|/L$.

Fix a target pair $a+b=s+h$, $a\ge b$. Scale it by $s/(s+h)$ and call its smaller arm $b_0$. Choose an interval of length $w$ in $[0,s/2]$ containing $b_0$. For $z$ in this interval, compare with the old pair $(s-z,z)$ and put $d_z=s-2z$. The loss $O_F(s-z,z)-O_W(s-z,z)$ is at most

$$
T(L)-T(l)+\int_{[1-l,1]-d_z}F(y)\,dy .
$$

Indeed, when the larger argument belongs to $[1-L,1-l)$ charge its density. When it belongs to $[1-l,1]$ charge the density at the smaller argument. For each fixed $y$ the second interval contains $y$ for at most $l/2$ units of $z$. By averaging, some $z$ costs at most $l/(2w)$ in the last integral. The two arm displacements from $(s-z,z)$ to $(a,b)$ sum in absolute value to at most $h+2w$. Moving the smoothed density costs at most $(2h+4w)/L$ in overlap. Since $H\ge G$, this yields

$$
Q_{s+h}(H)\ge Q_s(F)-\left(T(L)-T(l)+\frac{l}{2w}+\frac{2h+4w}{L}\right).
$$

Now take $l_i=hJ^{2i}$, $w_i=Jl_i$, $L_i=J^2l_i$ for $0\le i<J$. The largest $L_i$ is at most $s/2$. The shells have disjoint interiors, so one $i$ has $T(L_i)-T(l_i)\le1/J$. Choose this one width triple for $F$ before testing any target pair. Only $z$ depends on the pair. The three losses are at most $1/J$, $1/(2J)$ and $4/J+2/J^2$. Taking the supremum over inputs and multiplying by two proves (1).

For $B=\log(1/h)\ge128$ and $\sqrt h\le s<1$, choose $J=\lfloor B/(8\log B)\rfloor$. Then $J\ge B/(16\log B)$ and $hJ^{2J}\le e^{-3B/4}\le\sqrt h/2$. Formula (1) bounds the increment by $208\log B/B$. For $s<\sqrt h$ the uniform density bounds it by $2(\sqrt h+h)$, and for $s\ge1$ it is zero. Taking $h=2\delta$ proves the all-ratio bound.

## The critical coefficient

Write $r=1-2\rho$, $T=\log(1/r)$, $s=1-r$, and $\lambda=\log(3/2)$. For a pair $a+b=1-r$, $a\ge b$, put $L=b+r$. Then $r\le L\le(1+r)/2$, $a=1-L$, and the overlap is the integral on $0\le x\le L$ of $\min\{F(u),F(v)\}$ with
$$
u=L-r+x,\qquad v=1-L+x.
$$

### Counting intervals at both endpoints

For any $0<\theta<1$, bound the minimum by $F(v)$ on $[0,\theta L]$ and by $F(u)$ on $[\theta L,L]$. The resulting intervals, in the endpoint coordinates $1-v$ and $u+r$, respectively, are $[(1-\theta)L,L]$ and $[(1+\theta)L,2L]$. Their upper-to-lower endpoint ratios agree when $1/(1-\theta)=2/(1+\theta)$, namely at $\theta=1/3$. Both intervals then have logarithmic width $\lambda$. In the original coordinates this gives
$$
Q_{1-r}(F)\le O_F(a,b)\le
\int_{1-L}^{1-2L/3}F(y)\,dy+
\int_{4L/3-r}^{2L-r}F(y)\,dy. \tag{2}
$$

For $0<r\le1/3$ take $L_j=r(3/2)^j\le1/3$ for $j=0,\ldots,N-1$, where
$$
N=1+\left\lfloor\frac{T-\log 3}{\lambda}\right\rfloor.
$$
All $N$ tests are admissible. On the left, $4L_{j+1}/3-r=2L_j-r$. On the right, $1-2L_{j+1}/3=1-L_j$. Thus consecutive intervals on each side meet only at endpoints. Across the two sides, the left intervals end at or before $2/3-r$ and the right intervals start at or after $2/3$. Summing (2) uses at most the total mass $1$, so $V(1-r)\le1/N$ for arbitrary densities.

### One density for every arm

The split at $x=L/3$ suggests weighting the ends in the ratio $2:1$, since $2/(L+x)=1/(L-x)$ at that point. On $[0,1]$ take
$$
F_r(y)=\frac{1}{Z_r}\left(\frac{2}{r+y}
            +\frac{1}{\max\{1-y,\,2r/3\}}\right),
\qquad Z_r=3T+1+\lambda+2\log(1+r).
$$
The first term integrates to $2\log((1+r)/r)$. The second integrates to $\log(3/(2r))+1$, including mass $1$ from its constant end segment before normalization.

Keep the first term at $u$ and the second at $v$. Both omitted terms are nonnegative, so even when the two argument intervals overlap,
$$
Z_r O_{F_r}(a,b)\ \ge\
\int_0^L\min\left\{\frac{2}{L+x},\frac{1}{\max\{L-x,\,2r/3\}}\right\}\,dx .
$$
On $0\le x\le L/3$ we have $L-x\ge2L/3\ge2r/3$, and the smaller term is $1/(L-x)$. On $L/3\le x\le L$, the second term is at least $3/(2L)$ and the first is at most $3/(2L)$. The integral on the right is therefore exactly
$$
\int_0^{L/3}\frac{dx}{L-x}+\int_{L/3}^L\frac{2\,dx}{L+x}
=\lambda+2\lambda .
$$
The same estimate covers $L=r$, where the cutoff first meets the split, and $L=(1+r)/2$, where $u=v$. Together with (2) it yields the finite inequalities
$$
\frac{6\lambda}{3T+1+\lambda+2\log(1+r)}
\ \le\ 2-\Gamma((1-r)/2)\ \le\ \frac{2}{N}
\qquad(0<r\le1/3). \tag{3}
$$
The floor in $N$ gives $\log 2\le T-N\lambda<\log 3$, including when the last scale equals $1/3$. Hence both bounds in (3) are $2\lambda/T+O(T^{-2})$.

### The coefficient under reflection symmetry

For a symmetric probability density exactly half the mass lies in $[0,1/2]$. Keeping only the bound by $F(u)$ gives $Q_{1-r}(F)\le\int_{L-r}^{2L-r}F$. For $0<r\le1/4$ use all scales $L_j=2^jr\le1/4$. The resulting intervals lie in $[0,1/2]$ and have disjoint interiors, giving
$$
2V_{\rm sym}(1-r)\le\frac1M,\qquad
M=1+\left\lfloor\frac{T-\log 4}{\log 2}\right\rfloor .
$$

For the lower bound take the symmetric density
$$
H_r(y)=\frac{1/\max\{y,r\}+1/\max\{1-y,r\}}{2(1+T)}
\quad(0\le y\le1).
$$
Each numerator term integrates to $1+T$. Since $r\le L$, the two denominators selected at $u$ and $v$ satisfy $\max\{u,r\}\le L+x$ and $\max\{1-v,r\}=\max\{L-x,r\}\le L+x$. Integrating $1/(L+x)$ from $0$ to $L$ gives $\log 2$ for every arm. Thus $2V_{\rm sym}(1-r)\ge(\log 2)/(1+T)$. With $M=T/\log 2+O(1)$ this proves the symmetric expansion. The loss in the leading coefficient is $2\log(3/2)-\log 2=\log(9/8)>0$.

### Bounds on the full subcritical interval

The earlier bounds hold on the entire subcritical interval, including $1/3<r<1$.
$$
\frac{1}{2\log(1+1/r)}
\ \le\ 2V(1-r)\ \le\ \frac{2}{\lfloor\log_2(1+1/r)\rfloor}
\qquad(0<r<1).
$$
Indeed, using $F(u)$ alone gives $Q_{1-r}(F)\le\int_b^{r+2b}F$. For $K=\lfloor\log_2(1+1/r)\rfloor$, the tests $b_i=(2^i-1)r$, $0\le i<K$, give the $K$ intervals $[b_i,b_{i+1}]$ with disjoint interiors. Since $b_{i+1}=r+2b_i\le b_K\le1$, each $b_i$ used as an arm is at most $(1-r)/2$. Hence $KQ_{1-r}(F)\le1$. For the reverse estimate use the density $c[(r+y)^{-1}+(r+1-y)^{-1}]$ on $[0,1]$, where $c=[2\log(1+1/r)]^{-1}$. On $[0,L]$ the selected denominators at $u$ and $v$ are $L+x$ and $r+L-x$, both at most $2L$. Every overlap is at least $c/2$.

The sharp critical expansion rules out every positive Hölder exponent at $\rho=1/2$. The existence and value of a second-order coefficient, as well as the best modulus on the whole ratio interval, remain open. The expansion concerns the limiting function $\Gamma$. For integer radii with $R_n\to\infty$ and $r_n=1-2m_n/R_n\downarrow0$ through positive values, the fixed-ratio theorem at $1/2$ already gives convergence of the finite-radius infima to $2$. Their rate relative to $1/\log(1/r_n)$ in that joint limit remains undetermined.

## Related results and scope of the comparison

The earlier public test-ball note gives the sublinear-radius asymptotic in its equation (2) and bounds for proportional radii in its equation (8). The fixed-ratio theorem cited above supplies the scalar representation used throughout this supplement. Bell and Nagórko (2021 preprint), Proposition 2.5, give a linear program for variation of supported probability rows on finite graphs. [Earlier GitHub test-ball estimates](https://github.com/unti-fourier/thesis-extension-notes/blob/main/05-free-group-boundary-full-i-defect-test-balls.md) · [Bell and Nagórko, Proposition 2.5](https://arxiv.org/html/2109.04891#S2)

For the critical coefficients we revisited two scalar comparisons from the earlier survey. Geng, Ding, Guo and Kumar (2019), §2.4, equation (7), bound the total variation of a probability law under every shift of bounded size on the whole line. Their Theorem 1 expresses that constraint as a central-interval mass bound for symmetric laws that are monotone away from the origin. Madrid and Ramos (2020 preprint), Theorem 1.3, bound a minimum of whole-line product autocorrelations for functions in $L^1\cap L^2$. The overlap here integrates the pointwise minimum from the meeting point of two arms, with a constraint on their total length. [Geng et al., equation (7) and Theorem 1](https://arxiv.org/html/1809.10224) · [Madrid and Ramos, Theorem 1.3](https://arxiv.org/html/2003.06962#S1)

The public Hexagon abstract contributed by K. Slutsky (2026) concerns Borel amenability and hyperfiniteness on conull restrictions. Zenodo coverage was limited to public index results and a previously checked abstract of M. Lupini (2026) on groupoid exactness and strong amenability at infinity. Its full text was unavailable for this comparison. The supplementary comparison was confined to these previously inspected passages and public records. We found no calculation there of either critical coefficient for the half-line minimum with a constraint on the sum of the arms. Priority remains open. [Hexagon record](https://hexagonmath.org/2612.00062v1) · [Zenodo record](https://zenodo.org/records/23362599)
