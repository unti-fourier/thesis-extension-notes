# The full $I$-defect on free group boundaries at fixed test-to-support ratios

*Work in progress, 3 December 2026. The variational formula, its endpoint values and the criterion for optimality of the uniform density have been independently checked in writing. These proofs are unrefereed and have not been verified in Lean.*

When the test radius $m$ is a fixed proportion of the support radius $R$, the limiting defect is determined by probability densities on the unit interval. The same formula holds along every sequence of finite free group ranks at least two. The limit reaches its maximum $2$ at ratios of one half and above. Below one half, a periodic triangular perturbation shows that the uniform density is optimal exactly at the ratios $1/(2j)$ for integers $j\ge2$.

## The proportional-radius limit

Give $F_k$ its standard symmetric generating set. Write $B_R=B(e,R)$ for the closed word ball and $X=\partial F_k$ for the boundary of infinite reduced words. A continuous field $p:X\to\operatorname{Prob}(B_R)$ has probability rows $p_x$, extended by zero to $F_k$. The arrow $(h,y)$ goes from $y$ to $hy$, so its coefficient in the **unnormalized source column** is $\phi_y(h)=p_{hy}(h)$. With $(\lambda_g v)(h)=v(g^{-1}h)$ and the full $\ell^1$ norm, put

$$
\begin{aligned}
d_m(p)&=\max_{g\in B_m}\sup_x\|p_x-\lambda_g p_{g^{-1}x}\|_1,\\
s_m(p)&=\max_{g\in B_m}\sup_y\|\phi_y-\lambda_g\phi_y\|_1,\\
I_m^{(k)}(R)&=\inf_p\max\{d_m(p),s_m(p)\}.
\end{aligned}
$$

**Theorem.** Fix $0<\rho<1$. Let $R_n,m_n$ be integer radii with $R_n\to\infty$ and $m_n/R_n\to\rho$. The finite ranks $k_n\ge2$ may vary arbitrarily. For any probability density $F$ on $[0,1]$, extend $F$ by zero and set

$$
O_F(a,b)=\int_0^\infty\min\{F(a+t),F(b+t)\}\,dt,\qquad
Q_\rho(F)=\min_{\substack{a,b\ge0\\a+b\le2\rho}}O_F(a,b).
$$

Then
$$
\lim_{n\to\infty}I_{m_n}^{(k_n)}(R_n)
=\Gamma(\rho)=2\left(1-\sup_F Q_\rho(F)\right).
$$

The overlap is continuous by $L^1$ continuity of translations. Increasing both arms by $c$ discards the integral over $[0,c]$, so the minimum equals $\min_{0\le b\le\rho}O_F(2\rho-b,b)$. In particular,
$$
\Gamma(\rho)=2\ \Longleftrightarrow\ \rho\ge\tfrac12,\qquad
\Gamma\!\left(\tfrac1{2j}\right)=\tfrac2j\quad(j=1,2,\ldots).
$$
These conclusions allow approach from either side, including $m_n=\lfloor R_n/(2j)\rfloor$. At $\rho=1/3$, the substitution $H(u)=\rho F(\rho u)$ gives a density on $[0,3]$ and an arm sum at most $2$. The exact value at that ratio remains open. [Bounds at one third](05-free-group-boundary-full-i-defect-one-third-refined.md) · [Grid approximation at one third](05-free-group-boundary-one-third-grid-convergence.md)

## Why the source bound confines the limiting depth

Choose near-minimizers along the lower limit. The constant field $\delta_e$ bounds both defects by $2$, so the chosen defects are at most $2+o(1)$. Suppress $n$ and put $q=2k-1\ge3$. A finite vertex set $U$ in the left Cayley tree has $(q-1)|U|+2c(U)$ boundary edges, where $c(U)$ counts its components. Each boundary edge contributes twice to the sum of translation differences over the symmetric generators. Integrating over the level sets of each column gives, once $m\ge1$,

$$
M=\sup_y\|\phi_y\|_1\le\frac{q+1}{2(q-1)}s_m(p)\le s_m(p).
$$

Draw $x$ from the uniform nonbacktracking boundary law $\nu$ and $h$ from $p_x$. Write $\kappa=|x\wedge h|$ for their common prefix length. The cylinder probabilities give $d(h_\#\nu)/d\nu(x)=q^{2\kappa-|h|}$. Averaging this density first in $h$ and then changing $x$ to $hy$ gives $\mathbb E q^{2\kappa-|h|}=\int\|\phi_y\|_1\,d\nu(y)\le M$. Thus for $u>0$,

$$
\Pr(2\kappa/R>1+u)\le M\,3^{-uR}.
$$

The depth $2\kappa/R$ lies in $[0,2]$. Pass to a subsequence on which its law converges weakly to a probability $P$ on $[0,1]$ and $d_m(p)\to d$.

Fix $a,b>0$ with $a+b<2\rho$. The integer arms $A=\lfloor aR/2\rfloor$, $B=\lfloor bR/2\rfloor$ eventually satisfy $A+B\le m$. Start with $y\sim\nu$ and prepend reduced words $U,V$ of lengths $A,B$. Choose their last letters uniformly without replacement from the $q$ letters allowed before $y$, then extend each word backwards independently by uniform reduced steps. Each of $Uy,Vy$ has law $\nu$. The word $UV^{-1}$ has length $A+B$, so the rows $\lambda_{U^{-1}}p_{Uy}$ and $\lambda_{V^{-1}}p_{Vy}$ differ by at most $d_m(p)$.

In the right Cayley tree the rays from $U^{-1},V^{-1}$ toward $y$ meet at $e$. Project both rows onto this tripod, label the two incoming arms, rescale by $2/R$ and average. Projection and averaging contract total variation. On its own ray a sampled point projects at depth $\kappa$ from its starting vertex. Projection onto the full tripod can also follow the other arm. Given the first row's sampled point, its arm and $y$, the probability of following the other arm for at least $\ell$ edges is at most $q^{-(\ell-1)}/(q-1)$. The expected extra distance is at most $q/(q-1)^2\le3/4$ for either row. This and the integer rounding give a mean displacement at most $2(3/4+1)/R$ per row.

The two limiting rows are therefore images of the same $P$ on a fixed tripod. For arm $a$, a depth $t<a$ lies on its incoming arm at distance $a-t$ from the junction, and $t\ge a$ lies on the outgoing ray at distance $t-a$. The other row uses arm $b$. Weak lower semicontinuity of the total variation norm gives common mass at least $1-d/2$ for each fixed interior pair.

Write $P=f\,dt+\sigma$, with $\sigma$ carried by a Lebesgue null set $Z$. On the common outgoing ray the singular parts are mutually singular for almost every difference $b-a$, since $\int_{\mathbb R}\sigma(Z+v)\,dv=0$. The incoming arms have disjoint interiors. A shared junction atom requires both $a$ and $b$ to be atoms of $P$. Hence $O_f(a,b)\ge1-d/2$ for almost every interior pair. Translation continuity extends this **inequality** to the closed triangle, even when $P$ has endpoint atoms. Adding the missing mass uniformly on $[0,1]$ gives a probability density $F$ with $Q_\rho(F)\ge1-d/2$. This proves the lower bound.

## Recovering a field from a density

For fixed $F$, take $T=\lfloor R/2\rfloor$ and $\delta=1/(T+1)$. Put mass $w_i=\int_{i\delta}^{(i+1)\delta}F$ at prefix $i$ of each boundary word for $0\le i\le T$, with $w_i=0$ otherwise. For a word $g$ the rays from $e$ and $g$ to the same end have incoming lengths $A+B=|g|$. Their prefix rows share mass
$$
\sum_{\ell\ge0}\min(w_{A+\ell},w_{B+\ell})\ \ge\ O_F(\delta A,\delta B).
$$
If the scaled arm sum exceeds $2\rho$, shrink both arms proportionally. Each moves by at most $\eta=(\delta m-2\rho)_+\le2(m/R-\rho)_+\to0$. With $\omega_F(v)=\sup_{|s|\le v}\|F(\cdot+s)-F\|_1$, the range defect is at most $2(1-Q_\rho(F))+4\omega_F(\eta)$ simultaneously for all test words.

Now split each vertex's mass equally among its $q$ children away from the end $x$, and call the resulting operator $C$. Disjoint child sets preserve the norm of signed rows, and the parent map commutes with left translation of both the tree and the end. Thus $C^T$ preserves each range defect, gives continuous rows and has support in $B_{2T}\subseteq B_R$. To compute its source mass, write $y=y_1y_2\cdots$ and let $y^{(T)}$ be the tail after $T$ letters. The neighbor of $h$ toward $hy$ is $hy_1$, giving
$$
\phi_y^{C^Tp}(h)=q^{-T}\phi^p_{y^{(T)}}(hy_1\cdots y_T).
$$
There are $q^i$ length-$i$ words that can precede this tail without cancellation. Right translation is a bijection, so every new column has mass $q^{-T}\sum_{i=0}^Tq^iw_i$. Its translation defect is at most twice this mass, hence at most $3\max_i w_i\to0$, uniformly in rank and test length. The last limit follows from absolute continuity of the integral of $F$. Taking the upper limit at fixed $F$ and then the supremum of $Q_\rho(F)$ over densities proves the formula.

## When the uniform density is optimal

**Theorem.** For $0<\rho<1$, the uniform density on $[0,1]$ maximizes $Q_\rho$ exactly for
$$
\rho\in[1/2,1)\ \cup\ \{\,1/(2j):j=2,3,\ldots\,\}.
$$
For $s=2\rho<1$, let $n=\lfloor1/s\rfloor$ and $\ell=1-ns$. Then
$$
\Gamma(\rho)\le\frac{2s}{1+\ell(s-\ell)/4}.
$$
If $\ell>0$, densities arbitrarily close to the uniform density in $L^\infty$ give a strict improvement over $2s=4\rho$. The fraction displayed here is the defect of a particular density. The exact value of $\Gamma(\rho)$ at general subcritical ratios remains undetermined.

**Proof.** First take $s=2\rho$ throughout the full range $0<\rho<1$ and put $j=\lceil1/s\rceil$. Since $js\ge1$, the densities $F(\cdot+js)$ and $F$ have disjoint supports up to null sets. Telescoping translations on the whole line gives
$$
2\le j\|F(\cdot+s)-F\|_1=2j(1-O_F(s,0)).
$$
The uniform density has overlap $(1-\max\{a,b\})_+$, so
$$
\frac{2}{\lceil1/(2\rho)\rceil}\le\Gamma(\rho)\le\min(2,4\rho).
$$
If $s\ge1$, the admissible pair $(1,0)$ gives zero overlap for every density. All densities then realize the scalar value $2$. If $s=1/j<1$, the two bounds coincide at $2/j$ and the uniform density realizes it.

It remains to test the uniform density when $0<s<1$ and $1/s$ is not an integer. Use the $s$-periodic triangular wave
$$
H(t)=\frac{s}{4}-\operatorname{dist}(t-\ell/2,s\mathbb Z).
$$
It is $1$-Lipschitz and $|H|\le s/4$. The distance term has mean $s/4$ over each full period. The remaining interval of length $\ell$ is centered at a peak, so
$$
A:=\int_0^1 H(t)\,dt
=\int_0^\ell\!\left(\frac{s}{4}-|t-\ell/2|\right)dt
=\frac{\ell(s-\ell)}4.
$$
For $0<\eta\le1$, put $U=1+\eta H$, $Z=1+\eta A$ and $F_\eta=\mathbf1_{[0,1]}U/Z$. Since $U\ge1-\eta s/4>0$, this is a probability density, and $F_\eta$ tends uniformly to $\mathbf1_{[0,1]}$ as $\eta\downarrow0$. At the pair $(s,0)$ the two periodic factors agree on $[0,1-s]$. The omitted interval $[1-s,1]$ is a full period of $U$ with integral $s$. Hence $Z\,O_{F_\eta}(s,0)=Z-s$.

For a pair on the line $a+b=s$, exchange the arms if necessary and write $a=s-b$ with $0\le b\le s/2$. The zero extension first restricts the common integration interval to $[0,1-s+b]$. On this interval periodicity gives
$$
Z\,O_{F_\eta}(s-b,b)
=\int_0^{1-s+b}\min\{U(t-b),U(t+b)\}\,dt .
$$
Here $U$ is defined on the whole line, including $t-b<0$. On $[0,1-s]$ both entries are at least $U(t)-\eta b$. The added interval of length $b$ contributes at least $b(1-\eta s/4)$. Consequently
$$
Z\bigl(O_{F_\eta}(s-b,b)-O_{F_\eta}(s,0)\bigr)
\ge b[1-\eta(1-3s/4)]\ge 3sb/4.
$$
Every such pair with $b>0$ therefore has strictly larger overlap than $(s,0)$. For $a+b<s$, extending both arms by $c=(s-a-b)/2$ drops an interval of length $c$ on which both density values are at least $(1-\eta s/4)/Z$. Thus only $(s,0)$ and $(0,s)$ minimize overlap on the full triangle.

It follows that this density has defect
$$
2\bigl(1-Q_\rho(F_\eta)\bigr)=\frac{2s}{1+\eta\,\ell(s-\ell)/4}.
$$
For $0<\ell<s$ this is strictly less than $2s$ for every $\eta>0$ in the stated range. Taking $\eta=1$ proves the upper bound. The same computation at $\ell=0$ gives nonconstant scalar optimizers alongside the uniform density at the subcritical ratios $1/(2j)$.

## Comparison with earlier results

The earlier GitHub note gives $I_m^{(k)}(R)\sim4m/R$ for $m=o(R)$, uniformly in rank. At $\rho=1/(2j)$ it obtains $2/j$ under the extra condition $jm-R/2\to+\infty$. The endpoint argument above covers every sequence with that ratio. [Earlier test-ball theorem, equations (2) and (8) and the critical-ratio discussion](https://github.com/unti-fourier/thesis-extension-notes/blob/main/05-free-group-boundary-full-i-defect-test-balls.md)

Anantharaman-Delaroche (2000), Example 2.7(4), uses prefix probabilities for amenability of the $F_2$ boundary. Bell and Nagórko (2021 preprint), Proposition 2.5, express edge variation of supported probability rows on a finite graph as a linear program. Bardadyn, Kwaśniewski and McKee (2025 version), equations (4.5)–(4.6), define the two fibre sums and their maximum in the groupoid $I$-norm. Here it is the source sum of each translation residual that yields the depth bound. [Boundary prefix construction](https://arxiv.org/html/math/0005014#S2) · [Graph row variation](https://arxiv.org/html/2109.04891#S2) · [Groupoid fibre norms](https://arxiv.org/html/2303.09997v4#S4.SS1)

For a scalar comparison, Geng, Ding, Guo and Kumar (2019), §2.4, equation (7), bound variations of translated laws on the entire real line. The integral in $O_F(a,b)$ starts where the two rays meet, so both arm lengths enter the optimization. [Geng et al., equation (7)](https://arxiv.org/html/1809.10224#S2.SS4)

The Hexagon abstract contributed by K. Slutsky (2026) concerns Borel amenability and hyperfiniteness on conull restrictions. For Zenodo, only a previously checked abstract of M. Lupini (2026) on exactness and strong amenability at infinity was available for comparison. We did not identify the same variational formula in these records or the passages cited above. Priority remains undetermined. [Hexagon record 2612.00062v1](https://hexagonmath.org/2612.00062v1) · [Zenodo record 23362599](https://zenodo.org/records/23362599)
