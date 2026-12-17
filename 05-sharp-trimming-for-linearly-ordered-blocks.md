# Sharp trimming for five or more linearly ordered blocks

**Work in progress.** The proof for all $n\ge5$, including the short-interval case and the attaining construction, has been independently checked on paper. Lean 4.27.0 (Mathlib commit a3a10db0e9d66acbebf76c5e6a135066525ac900) checked the theorem `SharpTrimming.sharp_trimming` for every $n\ge5$. It gives the sharp upper bound and attainment for atomless probability measures on the real line, using strict adjacent inversions and ordered cuts that allow empty surviving pieces. This Lean verification covers that theorem. The note is unrefereed and priority remains unconfirmed.

How much mass must be discarded to put $n$ distributions on the line in order if we know only the sum of the inversion probabilities of successive pairs? For equally weighted atomless distributions, the sharp coefficient in the squared deletion bound is
$\frac14 n^2+\frac12 n-\frac12$ for every $n\ge5$.

A family attaining the bound makes two passes through the same interval, with successive intervals overlapping by $2/n$ before folding. For the upper bound we pack the laws into unit arcs from the two ends of the chain, leaving one edge free to absorb the remaining displacement. The number of possible integer shifts grows with $n$. A quadratic estimate treats all shifts for both parities.

## 1. The ordered cuts and the theorem

Let $\mu_1,\ldots,\mu_n$ be atomless nonnegative Borel measures on $\mathbb R$ of equal mass $m\in(0,\infty)$. This includes singular continuous laws. Write $P_i=\mu_i/m$ and take independent $X_i$ with laws $P_i$. For extended real numbers $a\le b$ put $I(a,b)=\{x\in\mathbb R:a\le x<b\}$. Define

$$
\begin{aligned}
 T&=\max_{-\infty=c_0\le c_1\le\cdots\le c_n=+\infty}
      \sum_{i=1}^n P_i(I(c_{i-1},c_i)),\\
 R&=n-T,\qquad
 E=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}).
\end{aligned}
$$

Block $i$ keeps its mass in $I(c_{i-1},c_i)$. Repeated cuts allow empty surviving blocks. The surviving parts must stay in order even across an empty block, and their masses may differ. The energy $E$ uses just the $n-1$ adjacent pairs. There is no comparison of the last block with the first. Atomlessness makes the endpoint convention immaterial.

**Theorem.** For every integer $n\ge5$,

$$
\boxed{\quad R^2\le B_n E,\qquad
 C_n:=\sup_{E>0}\frac{R^2}{E}=B_n,\qquad
 B_n=\frac{n^2+2n-2}{4}.\quad}
\tag{1}
$$

The inequality includes $E=0$. The supremum is over all families just described and is attained. In the original mass units the deletion is $R_n=mR$ and the sum of adjacent inversion masses is $E_n=m^2E$, so $R_n^2\le B_n E_n$ with the same sharp coefficient.

This gives the exact remainder in the [asymptotic bound](05-asymptotic-trimming-for-linearly-ordered-blocks.md) and recovers the [six- and seven-block constants](05-sharp-trimming-for-six-and-seven-linearly-ordered-blocks.md) and the [eight-block constant](05-sharp-trimming-for-eight-linearly-ordered-blocks.md). We give the proof in full. Sections 2–4 reduce the problem to one real parameter. Section 5 proves the bound on every branch of that parameter. Section 6 constructs an example for each $n$.

## 2. From ordered cuts to densities bounded by one

Let $F_i(t)=P_i(I(-\infty,t))$. For the first $i$ blocks let $G_i(t)$ be the maximum mass retained with final right endpoint $t$. Maximizing over the starting point $s$ of the last piece gives

$$
 G_1=F_1,\qquad
 G_i(t)=F_i(t)+\max_{-\infty\le s\le t}
     \bigl(G_{i-1}(s)-F_i(s)\bigr) \qquad (2\le i\le n).
\tag{2}
$$

This is the known single-path last-passage recursion. See [Dauvergne, Nica and Virág (2021), §2.1, equations (5)–(7)](https://arxiv.org/pdf/2106.09836#page=8), the [metric composition law in Lemma 2.4](https://arxiv.org/pdf/2106.09836#page=9) and the explicit recursion in the [proof of Lemma 3.10](https://arxiv.org/pdf/2106.09836#page=15). To match their convention, map the extended line increasingly and homeomorphically onto $[0,1]$, place the transformed $F_i$ on line $n+1-i$ and extend it constantly past $1$. The CDFs are continuous and vanish at the left endpoint, so the left limits in the path increments give the same values.

On the compact extended line each $F_i$ is continuous. A running maximum of a continuous function on a compact interval is continuous, by uniform continuity. Thus all the maxima in (2) exist. Following maximizing cuts backwards gives an ordered partition, including the option $s=t$. In particular $G_n(+\infty)=T$ and $1\le T\le n$, since an entire block can always be kept.

Use the passage values as new coordinates. The function $G_i-F_i$ is nondecreasing, so $G_i$ is nondecreasing as well. Taking $s=t$ in (2) gives $G_i\ge G_{i-1}$. The independent variables $G_i(X_i)$ take values in $[0,T]$. The nonempty inverse image of a closed interval $[\alpha,\beta]$ under $G_i$ is a closed interval $[l,r]$ in the extended line. Giving both infinite endpoints zero mass, we have

$$
 P_i([l,r])=F_i(r)-F_i(l)
 \le G_i(r)-G_i(l)\le\beta-\alpha.
$$

Covering Borel sets by intervals now shows that the image law is dominated by Lebesgue measure. In particular it has density at most one and no atom at $T$. Also,

$$
 X_i\le X_{i+1}\quad\Longrightarrow\quad
 G_i(X_i)\le G_i(X_{i+1})\le G_{i+1}(X_{i+1}).
$$

Thus the change of coordinates creates no adjacent inversion.

For $1\le T\le n$ let $D_n(T)$ be the infimum of the sum of adjacent inversion probabilities for independent variables with densities $0\le f_i\le1$ of integral one on $[0,T)$. For the original family we have $E\ge D_n(T)$. In this auxiliary minimization we fix the interval length $T$. The new laws need not have maximum retained mass equal to $T$.

## 3. Packing the blocks with one edge left free

First replace the two end laws by the uniform laws on $[0,1)$ and $[T-1,T)$. The first replacement maximizes the mass in every initial segment, the last in every final segment. The density bound therefore ensures that neither end comparison gets worse.

For an interior block $i$, write $H_l(z)=\int_0^z f_l(t)\,dt$ for the current CDFs. The cost of the two comparisons involving $i$ is

$$
 \int_0^T w_i(z)f_i(z)\,dz,\qquad
 w_i(z)=1-H_{i-1}(z)+H_{i+1}(z).
\tag{3}
$$

Here $w_i(0)=w_i(T)=1$, so $w_i$ extends to a continuous periodic function, absolutely continuous on each period. We can describe the densities on a circle of circumference $T$ while still evaluating (3) on the line.

### A replacement with a prescribed neighbor

Suppose the preceding block has density one on the arc $I=[a,a+1)\pmod T$ and zero elsewhere. Then $w_i'=f_{i+1}-\mathbf 1_I$ almost everywhere. The cost is nonincreasing along $I$ and nondecreasing along the complementary arc, both traversed in the positive direction. Let $r$ be the current mass of block $i$ in $I$. With $x_+=\max(x,0)$,

$$
 h=(2-T)_+,\qquad h\le r\le1,
$$

because the complement has length $T-1$. Fill the last $r$ units of $I$ and the first $1-r$ units of its complement at density one. This gives $[a+1-r,a+2-r)\pmod T$.

On each region the replacement preserves its mass. Let $\gamma$ be the cost at the dividing point between its filled and unfilled parts. Then $(w_i-\gamma)(f_i^{\rm old}-f_i^{\rm new})\ge0$ almost everywhere there. Integration cancels the constant term, proving that (3) cannot increase. Full and empty regions are immediate. If the following block occupies $I$, the derivative is $\mathbf 1_I-f_{i-1}$. Fill the first $r$ units of $I$ and the last $1-r$ units of the preceding complement, giving $[a-1+r,a+r)\pmod T$.

### The order of the updates

Choose any edge $k$ between blocks $k$ and $k+1$, where $1\le k<n$. Update blocks $2,\ldots,k$ in increasing order using their left neighbors. Then update $n-1,\ldots,k+1$ in decreasing order using their right neighbors. Either list may be empty. Each step accounts for both comparisons involving the current block, with its neighbors in their current positions. The total cost never increases.

For $k=\lfloor n/2\rfloor$, an even chain $n=2q$ uses $q-1$ updates on each side. An odd chain $n=2q+1$ uses $q-1$ on the left and $q$ on the right. Its middle block is updated once, from the right. No simultaneous minimization of the middle blocks is required.

Keep the real starting points $a_i$ of the arcs before reducing modulo $T$. Set $a_1=0$ and $a_n=T-1$. On the left use $a_{i+1}=a_i+1-r_i$ and on the right use $a_i=a_{i+1}-1+r_i$, with $r_i$ the mass used in the corresponding replacement. Define the remaining displacement by $r_k=a_k+1-a_{k+1}$. Thus $r_i=a_i+1-a_{i+1}$ for every edge. Put

$$
 M=n-2,\qquad S=\sum_{i\ne k}r_i,\qquad
 Mh\le S\le M,\qquad
 r_k=n-T-S.
\tag{4}
$$

The last identity follows by telescoping. Only the $M$ numbers with $i\ne k$ are constrained to be masses. The free displacement $r_k$ can be negative or exceed one.

## 4. The exact scalar minimization

Let $U_1,\ldots,U_n$ be independent uniform variables on $[0,1)$. Write

$$
 Z_i=a_i+U_i,\qquad N_i=\lfloor Z_i/T\rfloor,\qquad Y_i=Z_i-TN_i.
$$

The $Y_i$ have the packed laws on $[0,T)$. Since $-T<Y_i-Y_{i+1}<T$, the indicator of the ordinary linear inversion is

$$
 \mathbf 1_{\{Y_i>Y_{i+1}\}}=
 \left\lceil\frac{Z_i-Z_{i+1}}{T}\right\rceil-N_i+N_{i+1}.
\tag{5}
$$

The floor terms cancel in the sum because $N_1=N_n=0$. An individual ceiling term need not be a probability.

For independent uniform $U,V$ on $[0,1)$ define

$$
 \Phi_T(r)=\mathbb E\left\lceil\frac{r-U-V}{T}\right\rceil,\qquad
 \Psi(v)=\Pr(U+V<v).
$$

Since $Z_i-Z_{i+1}=r_i-(1-U_i)-U_{i+1}$, the expected sum in (5) is $\sum_i\Phi_T(r_i)$. Areas in the unit square give

$$
 \Psi(v)=
 \begin{cases}
 0 & v\le0,\\
 v^2/2 & 0\le v\le1,\\
 1-(2-v)^2/2 & 1\le v\le2,\\
 1 & v\ge2.
 \end{cases}
$$

For $h\le r\le1$ we have $r-2\ge-T$ and $r\le T$. Almost surely the ceiling is then the indicator of $U+V<r$, giving $\Phi_T(r)=r^2/2$.

It follows that

$$
 \boxed{\displaystyle
 D_n(T)=\min_{Mh\le S\le M}
 \left\{\frac{S^2}{2M}+\Phi_T(n-T-S)\right\}.}
\tag{6}
$$

Indeed, starting from any admissible family, packing does not increase its energy. The $M$ ordinary terms contribute at least $S^2/(2M)$ by Cauchy–Schwarz, and (4) specifies the remaining term. Conversely, for any allowed $S$ set $r_i=S/M$ for every $i\ne k$ and construct the starts from the two ends as in §3. Each unit interval projects to a density bounded by one since $T\ge1$. The sum in (5) now has exactly the expectation in braces. Finally $\Phi_T$ is continuous by dominated convergence on compact $r$-intervals, since $U+V$ has no atoms. Thus a minimizer exists.

## 5. A uniform bound for every integer branch

Write $B=B_n$ and $R=n-T$. We prove that the expression in braces in (6) is at least $R^2/B$ for every feasible $S$. Decompose

$$
 n-S=jT+d,\qquad
 j=\left\lfloor\frac{n-S}{T}\right\rfloor,\qquad 0\le d<T .
$$

The identity $\Phi_T(r+T)=\Phi_T(r)+1$ removes the integer part. For $0\le d\le T$ the ceiling in $\Phi_T(d)$ equals $1$ on $U+V<d$, equals $-1$ on $U+V\ge d+T$, and vanishes otherwise, up to null sets. Reflection in the unit square gives probability $\Psi(2-T-d)$ for the second event. The objective is therefore

$$
 S_j(d)=n-jT-d,\qquad
 F_j(d)=\frac{S_j(d)^2}{2M}+j-1+\Psi(d)-\Psi(2-T-d).
\tag{7}
$$

At fixed $T$, the feasible part of a branch and its possible indices are

$$
 I_{T,j}=[0,T)\cap[2-jT,n-Mh-jT],\qquad
 \left\lfloor\frac2T\right\rfloor\le j\le
 \left\lfloor\frac{n-Mh}{T}\right\rfloor.
$$

The quotient in the upper floor is $n-2-(n-4)/T$ for $T\le2$ and $n/T$ for $T\ge2$. The largest possible index over all $T$ is $\lfloor n/2\rfloor$. For $j\ge1$ we will bound the algebraic expression (7) throughout $[0,T]$, including any endpoints excluded by the constraints on $S$. In the following calculations set $S=S_j(d)$.

### 5.1. The quadratic part, $h\le d\le1$

For $j\ge1$ we have

$$
 F_j(d)=\frac{S^2}{2M}+j-1+\frac{d^2}{2},\qquad
 jR=n(j-1)+S+d .
$$

Apply Cauchy–Schwarz to the vectors
$(n\sqrt{j-1},\sqrt{2M},\sqrt2)$ and
$(\sqrt{j-1},S/\sqrt{2M},d/\sqrt2)$. This gives

$$
 j^2R^2\le [n^2(j-1)+2(n-1)]F_j(d).
$$

For every integer $j\ge1$,

$$
 Bj^2-n^2(j-1)-2(n-1)=(j-2)\bigl(B(j+2)-n^2\bigr)\ge0.
\tag{8}
$$

At $j=1$ this is $B-2(n-1)=(n^2-6n+6)/4>0$ for $n\ge5$. At $j=2$ it is zero. For $j>2$ use $4B-n^2=2(n-1)>0$. This proves $R^2\le BF_j(d)$ throughout this part, with no sign restriction on $S$.

### 5.2. The flat part of the distribution function, $2\le d\le T$

For every $j\ge0$,

$$
 F_j(d)=\frac{S^2}{2M}+j,\qquad
 0\le(j+1)R=nj+S+d-T\le nj+S .
$$

Squaring and applying Cauchy–Schwarz yields
$(j+1)^2R^2\le(n^2j+2M)F_j(d)$. By (8) at index $j+1$, the coefficient is at most $B(j+1)^2$. This covers all feasible points with $j=0$, since then $d=n-S\ge2$.

### 5.3. The negative correction for $1\le T\le2$ and $0\le d\le h$

Here $h=2-T$, $R=M+h$ and $j\ge1$. Put $\lambda=n-2j$. Since $S=\lambda+jh-d$, we can substitute $d=\lambda+jh-S$ after expanding the two triangular areas in (7). Keeping the negative term and completing the square yields

$$
 \begin{aligned}
 F_j(d)
 &=\frac{S^2}{2M}+j-1+hd-\frac{h^2}{2}\\
 &=\frac{(S-Mh)^2}{2M}
   +\frac{M+h^2-\lambda(1-h)^2}{2}.
 \end{aligned}
\tag{9}
$$

If $\lambda\le0$, then $F_j(d)\ge(M+h^2)/2$. Consequently

$$
 R^2=(M+h)^2\le(M+1)(M+h^2)\le B F_j(d),
$$

using $B\ge2(M+1)$ from (8). This case also handles formal indices beyond the feasible branches.

If $\lambda>0$, integrality gives $\lambda\ge1$. Define

$$
 h_0=\frac{\lambda}{n-j-1}\in(0,1],\qquad
 S-Mh=\lambda-(n-j-1)h+(h-d).
$$

Indeed $n-j-1=\lambda+j-1\ge\lambda$. For $0\le h\le h_0$ the square in (9) is smallest at $d=h$, where §5.1 applies.

For $h_0\le h\le1$, discard the square and subtract the desired lower bound. It suffices to prove

$$
 L(h)=\frac{M+h^2-\lambda(1-h)^2}{2}-\frac{(M+h)^2}{B}\ge0 .
$$

The quadratic coefficient is $(1-\lambda)/2-1/B<0$. At $h=h_0$ take $d=h_0$. The square in (9) vanishes, so §5.1 gives $L(h_0)\ge0$. At $h=1$, the inequality is $B\ge2(M+1)$. Concavity proves the claim, including the single-point case $h_0=1$. In particular the odd case $\lambda=1$ needs no separate estimate.

### 5.4. The remaining interval and the branch endpoints

For $j\ge1$ and $1\le d\le b=\min(2,T)$,

$$
 F_j(d)=\frac{(n-jT-d)^2}{2M}+j-\frac{(2-d)^2}{2}.
$$

Its quadratic coefficient $1/(2M)-1/2$ is negative. It suffices to check both ends of the entire interval, even when feasibility truncates it. At $d=1$ apply §5.1. If $b=2$ apply §5.2. For $1\le T<2$ the right endpoint is the start of the next branch. In fact,

$$
 F_j(T)=F_{j+1}(0)=\frac{(n-(j+1)T)^2}{2M}+j-\frac{h^2}{2}.
$$

This follows from $\Psi(T)=1-h^2/2$ and $\Psi(2-T)=h^2/2$. Section 5.3 applies at index $j+1$ even if no packing has those parameters.

At $T=1$ only $S=M$ and $(j,d)=(2,0)$ occur, giving $F_2(0)=(n-1)/2$. At $T=2$ the highest branch contains just $d=0$ for even $n$ and $0\le d\le1$ for odd $n$. At $T=n$ we have $R=0$.

We have covered every feasible branch. In particular, choosing a minimizer $S_*$ in (6) and writing $n-S_*=j_*T+d_*$ yields

$$
 E\ge D_n(T)=F_{j_*}(d_*)\ge\frac{(n-T)^2}{B}.
$$

This is the upper bound on $C_n$. The comparison with the original energy uses the minimum in (6).

## 6. Equality from two passes through an interval

The coefficient in (8) is exact at $j=2$. Equality in the vector inequality in §5.1 then suggests $d=2/n$ and $S=2M/n$. We now realize these parameters and check the cuts and inversions directly on the original line.

Set

$$
 \alpha=\frac2n,\qquad b=1-\alpha,\qquad
 T_*=\frac{1+(n-1)b}{2}=\frac n2-1+\frac1n .
$$

The condition $n\ge5$ gives

$$
 T_*-(2-\alpha)=\frac{n^2-6n+6}{2n}>0 .
\tag{10}
$$

Let $Z_i$ be independent and uniform on $[(i-1)b,(i-1)b+1)$ for $1\le i\le n$. The union of these intervals is $[0,2T_*)$. Make two passes through $[0,T_*)$ by setting

$$
 N_i=\mathbf 1_{\{Z_i\ge T_*\}},\qquad X_i=Z_i-T_*N_i .
$$

Each law has density one on the projection of its interval, since $T_*>1$. It is concentrated on $[0,T_*)$, with closed support contained in $[0,T_*]$. The retained portions of the line are disjoint, so at most $T_*$ mass can be kept. Choose the internal cuts

$$
 c_i=\min\{T_*,\,1+(i-1)b\}\qquad (1\le i<n).
$$

Block 1 covers the first unit of the first pass. For $i\ge2$ with $c_{i-1}<T_*$, its left cut is $1+(i-2)b\ge(i-1)b$. Thus the part up to the next cut, or up to $T_*$, lies in its original interval. Since $1+(n-2)b=2T_*-b>T_*$, we have $c_{n-1}=T_*$. The assigned pieces cover the entire first pass, so the actual retained mass is $T_*$.

Each adjacent pair of lifted intervals spans length $1+b=2-\alpha\le T_*$. Hence $|Z_i-Z_{i+1}|<T_*$ almost surely. The identity (5) reduces to

$$
 \mathbf 1_{\{X_i>X_{i+1}\}}=
 \mathbf 1_{\{Z_i>Z_{i+1}\}}-N_i+N_{i+1}.
$$

Here $N_1=0$ and $N_n=1$ almost surely. The sum of the corrections is one. Before projection an inversion in a neighboring pair occupies a triangle of area $\alpha^2/2$ in a unit square. It follows that

$$
 R_*=n-T_*=\frac{2B_n}{n},\qquad
 E_*=1+\frac{(n-1)\alpha^2}{2}=\frac{4B_n}{n^2},
 \qquad \frac{R_*^2}{E_*}=B_n .
$$

This proves sharpness. The value of $T_*$ also gives $n-M\alpha=2T_*+\alpha$, as predicted by the branch $j=2$. By (10), $\alpha\ge(2-T_*)_+$, so this branch is feasible even for $n=5$.

For odd $n$ one middle interval is split into equal halves. For even $n$ the two middle intervals each have a piece of length $1/n$ across the cut. The same calculation gives the following checks.

| $n$ | Retained mass $T_*$ | Deleted mass $R_*$ | Inversion sum $E_*$ | $C_n$ |
|---:|---:|---:|---:|---:|
| 5 | $17/10$ | $33/10$ | $33/25$ | $33/4$ |
| 6 | $13/6$ | $23/6$ | $23/18$ | $23/2$ |
| 7 | $37/14$ | $61/14$ | $61/49$ | $61/4$ |
| 8 | $25/8$ | $39/8$ | $39/32$ | $39/2$ |

Dividing (1) by $n^2$ gives $C_n/n^2=1/4+1/(2n)-1/(2n^2)$. The argument does not classify all attaining families. At $n=4$, both the $j=1$ estimate in (8) and the width condition (10) fail.

## 7. Relation to earlier work

The recursion (2) belongs to the last-passage framework cited in §2. The earlier asymptotic argument used passage values to obtain the density bound and then estimated expected forward distances. The eight-block argument packed laws into arcs from both ends. Here we allow any one edge to carry the remaining displacement. Formula (6) applies to both parities, and (8)–(9) control all integer shifts, including the negative correction for $T<2$. The construction in §6 gives equality for every $n$ in the stated range.

### Ordered thresholds and adjacent ranking probabilities

With the probability CDFs of §2, set

$$
 \begin{aligned}
 J_n&=\frac1{n-1}\max_{c_1\le\cdots\le c_{n-1}}
      \sum_{i=1}^{n-1}\bigl(F_i(c_i)-F_{i+1}(c_i)\bigr),\\
 P_A&=\frac1{n-1}\sum_{i=1}^{n-1}\Pr(X_i<X_{i+1}).
 \end{aligned}
$$

[Nakas et al. (2013)](https://pubmed.ncbi.nlm.nih.gov/22949169/) discuss the multiclass Youden index and its relation to adjacent binary indices under an ordering condition. Here the cutoffs are optimized jointly. In [Syring (2021), §2.1, equation (1)](https://arxiv.org/pdf/2108.04898#page=5), taking each weight equal to $1/2$ and multiplying the maximized objective by $2/(n-1)$ gives $J_n$. Strictly increasing finite cuts can approximate repeated or infinite ordered cuts. Continuity of the CDFs therefore gives the same supremum.

[Hsu and Chen (2016)](https://pubmed.ncbi.nlm.nih.gov/26250879/) use adjacent comparisons to bound the hypervolume under the ROC manifold. [Maiti et al. (2019), §3.3](https://arxiv.org/pdf/1904.10046#page=8) display the mean adjacent probability $P_A$ and the lower bound
$\Pr(X_1<\cdots<X_n)\ge\max\{0,(n-1)P_A-(n-2)\}$.
In §6 the latter bound is zero because $E_*>1$.

The quantity controlled by (1) is the loss for a deterministic ordered partition. Expanding the sum of retained probabilities gives $T=1+(n-1)J_n$. Independence and atomlessness exclude ties. Thus, in the original mass units,

$$
 1-J_n=\frac{R_n}{(n-1)m},\qquad
 1-P_A=\frac{E_n}{(n-1)m^2}.
$$

Consequently the sharp comparison in this normalization is

$$
 \boxed{\displaystyle
 \sup_{P_A<1}\frac{(1-J_n)^2}{1-P_A}
 =\frac{n^2+2n-2}{4(n-1)}\qquad(n\ge5).}
$$

### Scope of the literature check

The comparison covered ordered cutoffs, adjacent ranking, last passage, inversions and distance to monotonicity. The following limits apply.

- **arXiv and journal sources.** The passages cited for the recursion, the ordered objective and $P_A$ were checked in the arXiv texts. The journal comparison for Nakas et al. and Hsu and Chen was limited to their abstracts. [Saks and Seshadhri (2012, revised 2013)](https://arxiv.org/pdf/1204.1098#page=1) study streaming approximation of deletion distance for a sequence. [Travers (2014)](https://arxiv.org/abs/1406.3911) studies inversions and increasing subsequences of random permutations. Those problems have different inputs and comparison counts.
- **GitHub.** The earlier comparison in the [eight-block note, §8](05-sharp-trimming-for-eight-linearly-ordered-blocks.md#8-earlier-work-and-limits-of-the-comparison) covered the [OptimalCutpoints documentation](https://github.com/cran/OptimalCutpoints/blob/master/man/optimal.cutpoints.Rd) on binary criteria and the [DiagTest3Grp repository description](https://github.com/cran/DiagTest3Grp) on three ordinal groups. No further repository coverage was verified for this note.
- **Hexagon.** The abstracts examined concerned [RSK shapes with prescribed margins](https://hexagonmath.org/2612.02138v1) and [increasing subsequences in Luce permutations](https://hexagonmath.org/2612.00170v1). Both address fluctuation questions. A further listing on [random words with prescribed multiplicities](https://hexagonmath.org/2612.02223v1) could not be inspected beyond the search listing.
- **Zenodo.** Only indexed descriptions were compared, including [increasing-subsequence polynomials](https://zenodo.org/records/23448071) and [subsequences of Collatz trajectories](https://zenodo.org/records/18716922). No full-text comparison of Zenodo deposits or systematic coverage of ordered-cutoff software was obtained.

The comparison did not identify the same sharp inequality for all $n\ge5$ in the material inspected. It was limited in scope and does not establish priority.
