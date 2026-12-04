# Two-sided approximation of the one-third boundary defect by finite linear programs

*Unrefereed work in progress, 3 December 2026. The estimates below have been independently checked in writing. They have not been verified in Lean. Priority is undetermined.*

Let $\Gamma$ be the limiting full $I$-defect for the standard free group boundary when the test radius divided by the support radius tends to $1/3$. Two finite rational linear programs give lower and upper bounds for $\Gamma$ with a gap tending to zero at an explicit rate. The estimate is uniform over all probability densities in the one-dimensional variational formula. No bound on their height, variation or translation modulus is required.

## The variational value and the two programs

For $F\ge0$ in $L^1([0,3])$ with integral one, extend $F$ by zero and define
$$
O_F(a,b)=\int_0^\infty \min\{F(a+t),F(b+t)\}\,dt,\qquad
Q(F)=\min_{a,b\ge0,\ a+b\le2}O_F(a,b),\qquad V=\sup_F Q(F).
$$
The variables $a,b$ are the two arm lengths. Translation is continuous in $L^1$, so the minimum exists. Increasing the arms by the same amount removes an initial part of the integral. Thus symmetry gives $Q(F)=\min_{0\le b\le1}O_F(2-b,b)$.

The companion note proves $\Gamma=2(1-V)$ for support radii $R\to\infty$, test radii $m$ satisfying $m/R\to1/3$ and any sequence of finite free group ranks at least two. The group quantity takes the maximum of the range defect and the unnormalized source defect of the same continuous probability field. The companion also gives $128/103\le\Gamma\le66/53$. The error estimate below concerns computation of $\Gamma$ after passing to the limit in the group radii. [Companion note on the one-third limit and its numerical bounds](05-free-group-boundary-full-i-defect-one-third-refined.md)

Set $h=3/N$ for an integer $N\ge1$. Use the $N$ cells $[ih,(i+1)h)$ in $[0,3)$, and let $\mathcal H_h$ consist of the probability densities constant on those cells.

- **Lower bound for the overlap.** Set $L_h=\max_{F\in\mathcal H_h}Q(F)$. This tests every admissible arm pair.
- **Upper bound for the overlap.** Choose either $\beta=h\lfloor2/h\rfloor$ or $\beta=2$. Set $M=\lfloor1/h\rfloor$, $(a_j,b_j)=(\beta-jh,jh)$ for $0\le j\le M$, and $U_h^\beta=\sup_F\min_j O_F(a_j,b_j)$ over all probability densities. The first choice tests the outermost grid diagonal. The second samples the true boundary $a+b=2$.

Write $U_h$ for either choice. Then $L_h\le V\le U_h$, so
$$
2(1-U_h)\le\Gamma\le 2(1-L_h).
\tag{1}
$$
One can also test all grid points in the triangle $a+b\le2$ in the upper program. Its value lies between $V$ and the outermost-grid-diagonal value.

Both programs are exact finite linear programs. For the upper one, choose a cell width $\delta$ on which both arms align. Take $\delta=h$ on the grid diagonal or grid triangle, and $\delta=h/3=1/N$ if $\beta=2$ requires a finer mesh. If $z_i$ are the cell masses, extended by zero, then for $a=A\delta,\ b=B\delta$ the histogram gives
$$
O(a,b)=\sum_{\ell\ge0}\min\{z_{A+\ell},z_{B+\ell}\}.
$$
For any density with those masses the same sum is an upper bound, by integrating the minimum on each cell. A single histogram therefore attains these bounds simultaneously.

For the lower program, move $b$ from zero to one with $a=2-b$. The breakpoints of the integrand in $t$ come from $0,\ ih-2+b,\ jh-b$ for $0\le i,j\le N$. Their order can change only at $b=ih,\ 2-ih,\ 1+(j-i)h/2$. Between consecutive such values the cell pairs stay fixed and their interval lengths are affine in $b$. It suffices to test these values in $[0,1]$ and both endpoints. For each test the overlap is a sum of minima of pairs of masses with nonnegative rational coefficients. In either program, maximize a common lower bound for the test sums over the mass simplex. Replace each minimum by a nonnegative variable bounded above by both masses. Taking these variables equal to the minima proves exactness.

## An effective error bound

For integers $s\ge3$ and $J\ge1$ with $s^{2J}\le N$, we have
$$
0\le U_h-L_h\le
\frac{1}{3((3/2)^J-1)}+\frac5s+\frac6{s^2}.
\tag{2}
$$
In particular, for $N\ge256$ and natural logarithms,
$$
U_h-L_h\le18\exp\!\left(
-\frac{\log(3/2)}{\sqrt{2\log2}}\sqrt{\log N}\right).
\tag{3}
$$
The interval for the defect in (1) has twice this overlap gap. The same estimates hold for the upper program using the full grid triangle.

**Truncation near the right endpoint.** Take any input density $F$ with sampled minimum $\theta$. Write $T_\ell=[3-\ell h,3)$ and $t_\ell=\int_{T_\ell} F$. Fix integers $1\le k<K\le N$ and $1\le B\le M+1$. Put $W=F\mathbf1_{[0,3-Kh)}$. For each target $b\in[0,1]$, take $B$ consecutive indices starting at $\min(\lfloor b/h\rfloor,M-B+1)$. They satisfy $|b-b_j|\le Bh$, including the endpoints. Write $d_j=a_j-b_j=\beta-2jh\ge0$. Truncation can remove a positive contribution only when the larger coordinate $a_j+t$ lies in $T_K$. Bound the integrand by $F(a_j+t)$ on $T_K\setminus T_k$ and by $F(b_j+t)$ when $a_j+t\in T_k$. This gives
$$
O_F(a_j,b_j)-O_W(a_j,b_j)
\le t_K-t_k+\int_{T_k-d_j}F .
$$
The $B$ translated intervals have length $kh$ and are spaced $2h$ apart. Their multiplicity is at most $\lceil k/2\rceil$ almost everywhere. At least one of these indices has last integral at most $\lceil k/2\rceil/B$.

**One histogram for all arms.** Convolve $W$ with the uniform probability density on $[0,Kh]$, and call the result $G$. It is supported in $[0,3]$ and has mass $1-t_K$. For a right translate $\tau_uW(t)=W(t-u)$, $u\ge0$, the overlap integral after substitution starts at $-u$. Concavity of the minimum then gives $O_G\ge O_W$. Translating the uniform kernel gives $\|\tau_vG-G\|_1\le2|v|/(Kh)$. Since $0\le2-\beta<h$, the sum of the two arm displacements from the selected sample to $(2-b,b)$ is at most $(2B+1)h$. Changing the two arguments of the minimum therefore costs at most $(4B+2)/K$ in overlap.

Let $P_h$ take the average on each cell. Integration over pairs of points in the same cell gives
$$
\|P_hG-G\|_1\le h^{-1}\int_{-h}^h\|\tau_vG-G\|_1\,dv\le 2/K .
$$
This costs at most $4/K$ for the two arms together. The probability histogram $D=P_hG+(t_K/3)\mathbf1_{[0,3)}$ restores the discarded mass. Superadditivity of the minimum gives an additional overlap of at least $t_K(3-\max(a,b))/3\ge t_K/3$ on every target. The selected index can vary with $b$, but the output $D$ depends only on $F,K,h$. Taking the minimum over the arms gives
$$
Q(D)\ge\theta-\left(\frac23t_K-t_k+
                  \frac{\lceil k/2\rceil}{B}+\frac{4B+6}{K}\right).
\tag{4}
$$

**Choosing a scale.** For $0\le i<J$ take $k=s^{2i}$, $B=sk$, $K=s^2k$. Since $B\le N/3$, the index window fits. The last two terms in (4) are at most $5/s+6/s^2$. Put $u_i=t_{s^{2i}}$, $e_i=(2/3)u_{i+1}-u_i$ and $r=3/2$. Then
$$
\sum_{i=0}^{J-1}r^{J-i}e_i=u_J-r^Ju_0\le1,\qquad
\sum_{i=0}^{J-1}r^{J-i}=3(r^J-1).
$$
One scale has $e_i\le1/[3(r^J-1)]$. Apply (4) at that scale, then take the supremum over inputs to get (2). For (3) put $x=\sqrt{\log N/(2\log2)}$, $J=\lfloor x\rfloor$, $s=2^J$. We have $s^{2J}\le N$ and $J\ge2$. The first term of (2) is at most $(3/5)r^{-J}$, the other two sum to at most $11r^{-J}$, and $r^{-J}\le r\,r^{-x}$.

## Half-cell shifts and the terminal cell

A histogram can have a large overlap on the sampled boundary and zero overlap half a cell away. For $h=1/(2n)$, place density $2/3$ on even-indexed cells and zero on odd-indexed cells, starting at index zero. This has mass one. On the grid diagonal the arms differ by an even number of cells and the least overlap is $1/3$, attained at $(2,0)$. At $(2-h/2,h/2)$ the difference is an odd number of cells and the overlap is zero. Thus the grid-diagonal and all-arm minima of the same histogram can differ by $1/3$ for arbitrarily small $h$. Estimates (2) and (3) compare optimized values by constructing a new histogram.

There is a sharper estimate in terms of the mass of just the terminal cell. Suppose $h=1/n$, $N=3n$, and let $z_i$ be histogram cell masses, extended by zero, with grid-diagonal minimum $\theta$. Then
$$
L_h\ge\theta-\frac{z_{N-1}}{3}.
\tag{5}
$$
To prove it, replace $z_i$ by $y_i=(z_i+z_{i-1})/2$ on $[0,3+h)$. By concavity and right translation, the grid-diagonal overlaps remain at least $\theta$. For $b=(j+1/2)h$, $a=2-b$, $0\le j<n$, write $d=2n-2j-1$ and denote the histogram overlap by $O_y$. Dropping the initial half cell gives
$$
\begin{aligned}
2O_y(a,b)
&\ge 2\sum_{i\ge j+1}\min(y_i,y_{i+d})\\
&\ge\sum_{i\ge j+1}\big[\min(z_{i-1},z_{i+d})+
                         \min(z_i,z_{i+d-1})\big]\ge2\theta .
\end{aligned}
$$
The two sums on the right are the original overlaps at the neighboring grid arms $b=jh$ and $b=(j+1)h$. Since the extended support also ends at a grid point, every breakpoint in $b$ is a multiple of $h/2$. The bound holds between them by affinity. Cutting off the extra cell of mass $v=z_{N-1}/2$ costs at most $v$, by counting the larger coordinate once. Redistributing $v$ uniformly on $[0,3)$ restores at least $v/3$ of overlap on every arm, proving (5).

For $h=1/n$, either sampled diagonal gives the same $U_h$. An optimal upper histogram with terminal mass $O(h)$ would imply $U_h-L_h=O(h)$ by (5). The existence of such a choice, an unconditional linear rate, the sharp convergence rate and the exact numerical value of $\Gamma$ remain open here.

## Relation to earlier work

Bell and Nagórko (2021 preprint), Optimization Problem I and Proposition 2.5, study an edge-variation problem for probability rows on graphs with prescribed supports. Geng, Ding, Guo and Kumar (2019), §2.4, equation (7), compare translations of laws on the whole real line in an expected-cost problem. The overlap here integrates only the common tail after two nonnegative depths, and its discretization must control the boundary $a+b=2$. These comparisons use the sources examined in the companion note. [Bell and Nagórko, §2](https://arxiv.org/html/2109.04891#S2) · [Geng et al., §2.4](https://arxiv.org/html/1809.10224#S2.SS4)
