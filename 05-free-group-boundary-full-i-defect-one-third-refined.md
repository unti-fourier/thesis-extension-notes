# The full $I$-defect on free group boundaries at test-to-support ratio one third

*Unrefereed work in progress, 3 December 2026. The limit formula, the seven-arm certificate and the restricted optimality statements have been independently checked in writing. The finite allocations and overlaps have also been checked by exact arithmetic. The proofs have not been verified in Lean. Priority is undetermined.*

For a free group boundary, test every word of length at most $m$ on a continuous probability field supported in the closed word ball of radius $R$. As $R\to\infty$ and $m/R\to1/3$, the full $I$-defect has a common limit $\Gamma$, even when the finite rank varies. We prove

$$
\frac{2300}{1847}\le\Gamma\le\frac{66}{53},
\qquad
\frac{66}{53}-\frac{2300}{1847}=\frac{2}{97891}.
$$

The lower bound uses just seven arm pairs in a one-dimensional variational formula. In that formula the minimum scalar defect $2(1-Q(F))$ is exactly $66/53$ among densities assigning mass at least $1/424$ to $[76/48,77/48)$. The unrestricted value of $\Gamma$ remains undetermined.

## The boundary problem and its limit

Give the free group $F_k$ of finite rank $k\ge2$ its standard symmetric generators, and write $q=2k-1$. Let $B_R=B(e,R)$ be the closed word ball. The boundary $X=\partial F_k$ consists of infinite reduced words with the prefix topology. Left multiplication acts by concatenation and reduction. A field is a continuous map $p:X\to\operatorname{Prob}(B_R)$, with each row $p_x$ extended by zero off $B_R$. The arrow $(h,y)$ starts at $y$ and ends at $hy$. Its coefficient is $\phi_y(h)=p_{hy}(h)$, the **unnormalized source column** at $y$.

Write $(\lambda_g v)(h)=v(g^{-1}h)$ and use the full $\ell^1$ norm. For the closed test ball $B_m$ set

$$
\begin{aligned}
d_m(p)&=\max_{g\in B_m}\sup_x\|p_x-\lambda_g p_{g^{-1}x}\|_1,\\
s_m(p)&=\max_{g\in B_m}\sup_y\|\phi_y-\lambda_g\phi_y\|_1,\\
I_m^{(k)}(R)&=\inf_p\max\{d_m(p),s_m(p)\}.
\end{aligned}
$$

Both defects are evaluated on the same field. Substituting $x=hy$ in coordinate $h$ of the range residual gives $\phi_y(h)-\phi_y(g^{-1}h)$. This explains the two fiber norms in the definition. [Bardadyn, Kwaśniewski and McKee (2025), §4.1, equations (4.5)–(4.6)](https://arxiv.org/html/2303.09997v4#S4.SS1)

Extend each probability density $F\in L^1_+([0,3])$ by zero to $\mathbb R$. Define its common mass at arm lengths $a,b$ and its least common mass by

$$
O_F(a,b)=\int_0^\infty\min\{F(a+t),F(b+t)\}\,dt,\qquad
Q(F)=\min_{\substack{a,b\ge0\\a+b\le2}}O_F(a,b).
$$

The minimum exists by $L^1$ continuity of translations. Put $V=\sup_F Q(F)$ over all these probability densities. For positive integer radii $R_n\to\infty$ and $m_n/R_n\to1/3$, and for any sequence of finite ranks $k_n\ge2$, the limit formula is

$$
\lim_{n\to\infty} I_{m_n}^{(k_n)}(R_n)
=\Gamma=2(1-V).
\tag{1}
$$

The ranks need no common upper bound.

## Proof of the limit formula

**From fields to a density.** Take fields within $o(1)$ of the infimum along a subsequence realizing the lower limit $D_*$. The constant row $\delta_e$ gives $D_*\le2$, so the source defects of these fields are bounded. We suppress the sequence index on $q=2k_n-1$. On the left Cayley tree a finite set $E$ of $c(E)$ components spans $|E|-c(E)$ edges. Its edge boundary has size $(q-1)|E|+2c(E)$. Summing the generator differences of $\mathbf1_E$ counts each boundary edge twice. Applying this identity to the superlevel sets of each column gives

$$
M:=\sup_y\|\phi_y\|_1\le\frac{q+1}{2(q-1)}s_m(p)\le s_m(p).
\tag{2}
$$

Sample an end $x$ from the uniform boundary measure $\nu$ and then $h$ from $p_x$. Write $\kappa_x(h)$ for their common prefix length. The Radon–Nikodym derivative of $h_\#\nu$ at $x$ is $q^{2\kappa_x(h)-|h|}$, by the ratio of cylinder measures before and after translation. Its expectation under the joint law is $\sum_h\int p_x(h)\,d(h_\#\nu)(x)=\int\|\phi_y\|_1\,d\nu(y)\le M$. Thus $\Pr(\kappa_x(h)\ge u)\le M q^{R-2u}$. The laws of $2\kappa_x(h)/m$ have bounded support since $2R/m\to6$. For every $\eta>0$ the mass above $3+\eta$ is at most $M q^{R-(3+\eta)m}\to0$, uniformly in $q\ge3$ along the sequence. Pass to a further subsequence on which the laws converge weakly to a probability $P$ on $[0,3]$ and $d_m(p)\to d\le D_*$. [Boyer and Pinochet Lobos (2016), §1.1, boundary measure and its derivative](https://arxiv.org/html/1601.00668#S1.SS1)

Fix $a,b>0$ with $a+b<2$. Given $y\sim\nu$, construct words $U,V$ of lengths $\lfloor am/2\rfloor,\lfloor bm/2\rfloor$, which are positive for sufficiently large $m$. Choose their last letters uniformly without replacement from the $q$ choices admissible before $y$. Extend both words backwards independently given these letters and $y$, using uniform nonbacktracking steps. The first letter under $\nu$ is uniform and each subsequent letter is uniform over the $q$ choices that keep the word reduced. This stationary chain is reversible, so both $Uy$ and $Vy$ have law $\nu$. In the right Cayley tree the rays from $U^{-1}$ and $V^{-1}$ to $y$ meet at $e$. The word $UV^{-1}$ has length $|U|+|V|\le m$, hence

$$
\|\lambda_{U^{-1}}p_{Uy}-\lambda_{V^{-1}}p_{Vy}\|_1\le d_m(p).
$$

Project the two rows onto the tripod consisting of the incoming arms and the shared outgoing ray. For $h\sim p_{Uy}$ the projection of $U^{-1}h$ onto its own ray has depth $\kappa_{Uy}(h)$ from $U^{-1}$. Projection onto the whole tripod can move it further only along the other arm from the junction. Conditional on $U,y,h$, moving at least $j$ edges requires $j$ prescribed letters of $V^{-1}$, of probability at most $q^{-(j-1)}/(q-1)$. The expected displacement is at most $q/(q-1)^2\le3/4$ edges, also with the arms exchanged.

Scale distances by $2/m$ and place the tripods in three fixed labeled half-lines joined at zero. Projection and rounding together change the averaged own-ray positions by at most $2(3/4+1)/m$ in mean distance. Their limiting laws therefore put a depth $t$ sampled from the same $P$ at distance $a-t$ on the first incoming arm for $t<a$, and at height $t-a$ on the outgoing ray otherwise. The second law uses $b$ and the other arm. Pushforward and averaging contract full variation. Weak lower semicontinuity then gives common mass at least $1-d/2$ for every fixed interior pair.

Write $P=f\,dt+\sigma$, where $\sigma$ is carried by a Lebesgue-null set $Z$. Fubini gives $\int_{\mathbb R}\sigma(Z+v)\,dv=0$, so the singular parts translated onto the outgoing ray are mutually singular for almost every difference $b-a$. The incoming arms have disjoint interiors. To share a junction atom, both $a$ and $b$ must be atoms of $P$, whose possible differences form a countable set. Hence almost every interior pair satisfies $O_f(a,b)\ge1-d/2$. The inequality extends to the closed triangle by $L^1$ translation continuity, even at pairs that can share a singular atom. The probability density $F=f+(1-\int_0^3 f)/3$ on $[0,3]$ has $Q(F)\ge1-d/2$. This proves $\Gamma\le D_*$ for the variational value in (1).

**Recovering a field from every density.** Fix $F$ and put $T=\lfloor R/2\rfloor$, $\delta=3/(T+1)$. Give the length-$i$ prefix of $x$ mass $w_i=\int_{i\delta}^{(i+1)\delta}F(t)\,dt$ for $0\le i\le T$, with $w_i=0$ for $i>T$. This defines a continuous probability field. For a test word $g$, the rays from $e$ and $g$ towards $x$ meet after $A,B$ steps with $A+B=|g|$. Their common mass is $\sum_{j\ge0}\min(w_{A+j},w_{B+j})\ge O_F(\delta A,\delta B)$ by integration over cells. If $\delta(A+B)>2$, rescale the two arms proportionally to have sum $2$. Each length changes by at most $\eta=(\delta m-2)_+$. With $\omega_F(v)=\sup_{|u|\le v}\|F(\cdot+u)-F\|_1$ this yields

$$
d_m(p)\le2(1-Q(F))+4\omega_F(\eta).
\tag{3}
$$

Let $\pi_x(h)$ be the neighbor of $h$ towards $x$ and split each parent's mass equally among its $q$ children by $(Cp)_x(h)=p_x(\pi_x(h))/q$. The child sets are disjoint and $\pi_x(gh)=g\pi_{g^{-1}x}(h)$. Thus $C$ preserves the norm of each signed range difference. The parent is locally constant in $x$, and $C^T p$ is continuous with support in $B_{2T}\subseteq B_R$. For $y=y_1y_2\cdots$, with tail $y^{(T)}$ after $T$ letters, the parent of $h$ towards $hy$ is $hy_1$. Iterating gives

$$
\phi_y^{C^Tp}(h)=q^{-T}\phi_{y^{(T)}}^p(hy_1\cdots y_T).
$$

The initial column contains $q^i$ words of length $i$ admissible before the end, each of mass $w_i$. Right translation preserves column mass, so

$$
s_m(C^Tp)\le2q^{-T}\sum_{i=0}^T q^i w_i
\le\frac{2q}{q-1}\max_i w_i\le3\max_i w_i .
\tag{4}
$$

Here $\delta m\to2$ and $\max_i w_i\to0$ by absolute continuity of the integral of $F$. Equation (3) still holds for the output field because $C$ preserves each range difference. Taking the upper limit and then the infimum over $F$ gives $\limsup_n I_{m_n}^{(k_n)}(R_n)\le\Gamma$. This completes the proof of (1).

## The seven-arm bound for all densities

Increasing both arms by $c\ge0$ removes the initial interval $[0,c)$ from the overlap integral. By symmetry the minimum on the triangle is attained on its outer edge. Write

$$
J_F(b)=O_F(2-b,b),\qquad Q(F)=\min_{0\le b\le1}J_F(b).
$$

Divide $[0,3)$ into the 144 cells $I_i=[i/48,(i+1)/48)$ indexed from zero, and set $z_i=\int_{I_i}F$. For $b=j/48$, $0\le j\le48$, put $d=48-j$. In the integral for $J_F(b)$ the coordinate $b+t$ is paired with $b+t+2d/48$. Integrating the minimum over each cell gives

$$
J_F(j/48)\le H_j(z):=\sum_{i=j}^{143-2d}\min(z_i,z_{i+2d}).
\tag{5}
$$

A density constant on the cells with these masses attains equality in (5) simultaneously on all 49 grid arms.

Use the following seven nonnegative integer weights.

| $j=48b$ | 0 | 12 | 14 | 16 | 19 | 20 | 24 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $w_j$ | 1150 | 120 | 40 | 377 | 8 | 32 | 120 |

For each term in $w_jH_j$, assign an integer $\alpha$ from $0$ to $w_j$ to the farther cell $i+2d$ and $w_j-\alpha$ to the nearer cell $i$. The resulting linear combination bounds the term from above. The integer check at the end gives the complete assignments in order, indexed by $u=\lfloor i/2\rfloor$. Their coefficients on the original 144 cells are $697$ everywhere except at cell 76, where the coefficient is $689$. Since the weights sum to $1847$, this proves for every density

$$
1847\,Q(F)\le \sum_j w_j J_F(j/48)
\le \sum_j w_j H_j(z)\le 697-8z_{76}.
\tag{6}
$$

Taking the supremum gives $V\le697/1847$ and hence $\Gamma\ge2300/1847$ by (1).

The exceptional cell can also be located before summing the full table. The displacement $2d$ preserves parity. For each row the assignment lists the pairs $(u,u+d)$ for $\lfloor j/2\rfloor\le u\le71-d$. Their pooled coefficients on the 72 indices are all $697$. Lifting to $(2u,2u+2d)$ and $(2u+1,2u+1+2d)$ gives two copies, except at the first pair of the only odd row, $j=19$. There the nearer index must be at least $19$. The pair $(19,77)$ remains and $(18,76)$ drops out. Its near and far allocations were $0$ and $8$, which accounts for the entire correction in (6).

**Scope of the finite optimum.** The histogram in the integer check has mass only on the odd cells. Its least overlap on all 49 grid arms is $1394/3694=697/1847$, and it has that overlap on each of the seven weighted arms. Thus either finite test family has exactly this optimal least overlap over all densities. At $b=1/96$ the two coordinates differ by 95 cells, so the same histogram has zero overlap. This accounts for the difference between the finite-arm optimum and the unresolved all-arm optimization.

## Attainment under the cell-mass condition

Let $F_*$ distribute masses $(7,6,7,5,2,6,7,6,7)/53$ uniformly on the successive nine intervals of width $1/3$. For any histogram of width $h$, the only integration breakpoints as $b$ varies are $0$ and the nonnegative translated cell boundaries $ih-2+b$ and $\ell h-b$. Their order changes only when $b=2-ih$, $b=\ell h$ or $b=1+(\ell-i)h/2$. Between these values $J_F(b)$ is affine, since each interval has constant height and affine length. For $F_*$ the points $b=j/6$, $0\le j\le6$, therefore suffice. In that order the seven values of $106J_{F_*}(b)$ are

$$
(40,40,40,40,44,49,66).
$$

Thus $Q(F_*)=20/53$, and (1) gives the unrestricted upper bound $\Gamma\le66/53$.

Since $697-1847(20/53)=1/53$, (6) gives the additional conclusion

$$
z_{76}=\int_{76/48}^{77/48} F(t)\,dt\ \ge\ \frac1{424}
\quad\Longrightarrow\quad Q(F)\le\frac{20}{53}.
\tag{7}
$$

The whole cell lies in $[4/3,5/3)$ where $F_*$ has height $6/53$. Its cell mass is exactly $(6/53)/48=1/424$. Hence the minimum of $2(1-Q(F))$ over the class in (7) is attained and equals $66/53$. Any strict improvement would require less mass in that cell. The odd-cell histogram above illustrates that this necessary condition alone permits $Q(F)=0$.

The same minimum is attained if $F$ is required to be constant on the eighteen equal intervals of $[0,3]$. For this separate restriction let $p_\ell$ be those interval masses. Splitting each interval into two equal halves gives, at $b=j/12$,

$$
2J_F(j/12)=\sum_{t=0}^{11+j}
\min\bigl(p_{\lfloor(j+t)/2\rfloor},p_{\lfloor(24-j+t)/2\rfloor}\bigr).
$$

Use the four rows at the end of the check to assign the weights $33,4,8,8$ to the two endpoints for $j=0,3,4,5$, respectively. Every coefficient on the eighteen masses is $40$, so $106Q(F)\le40\sum_\ell p_\ell=40$. The same $F_*$ is constant on these intervals and attains equality.

The companion supplement gives rational lower and upper approximations to the unrestricted variational value, with a mesh error uniform over densities. Its earlier enclosure $128/103\le\Gamma\le66/53$ also follows from the bounds above. [Supplement on convergence of the finite linear programs](05-free-group-boundary-one-third-grid-convergence.md)

## Reproducing the integer certificates

The following Python code uses only integer arithmetic and rational fractions. In each row of the seven-arm table a pair gives the allocation to the farther cell and its number of consecutive occurrences. The check counts coefficients on the original 144 cells, evaluates the finite-arm witness and verifies the two all-arm attainment claims using the breakpoint argument above.

```python
from fractions import Fraction

# Each row is indexed by j = 48 b. The first entry is w_j.
rows = {
    0:  (1150, [(453,8),(537,2),(577,2),(697,12)]),
    12: (120, [(120,2),(76,2),(84,1),(92,1),(0,4),(63,1),(71,3),(120,4),(0,12)]),
    14: (40, [(40,1),(0,2),(40,1),(16,1),(0,4),(22,1),(18,1),(40,6),(0,14)]),
    16: (377, [(377,2),(289,1),(305,1),(301,1),(325,1),(333,1),(325,1),
               (208,1),(204,1),(182,1),(186,1),(133,4),(0,16)]),
    19: (8, [(8,3),(0,1),(8,1),(0,1),(8,4),(4,1),(8,4),(0,19)]),
    20: (32, [(32,3),(0,3),(32,8),(0,20)]),
    24: (120, [(120,12),(0,24)])
}
coeff = [0] * 144
paired = [0] * 72
for j, (weight, runs) in rows.items():
    d = 48 - j
    assert all(0 <= far <= weight and count > 0 for far, count in runs)
    allocation = [far for far, count in runs for _ in range(count)]
    assert len(allocation) == 72 - d - j//2
    for u, far in enumerate(allocation, start=j//2):
        paired[u] += weight - far
        paired[u+d] += far
    for i in range(j, 144-2*d):
        far = allocation[i//2 - j//2]
        coeff[i] += weight - far
        coeff[i+2*d] += far

weight_sum = sum(weight for weight, _ in rows.values())
assert weight_sum == 1847
assert paired == [697] * 72
assert coeff == [689 if i == 76 else 697 for i in range(144)]

def overlap_numerator(masses, j):
    # Cell width is 1/n and b = j/n. Normalize by sum(masses).
    n = len(masses)//3
    gap = 2*(n-j)
    return sum(min(masses[i], masses[i+gap]) for i in range(j, len(masses)-gap))

first = [61] * 8
second = [50,54,51,54] * 2
odd = (first + second + first + [50,50,50,50,10,50,51,38]
       + [34,0,0,35,0,35,14,21] + second + first + second + first)
masses = [v for mass in odd for v in (0,mass)]
assert len(masses) == 144 and min(masses) == 0 and sum(masses) == 3694
scores = [overlap_numerator(masses, j) for j in range(49)]
assert min(scores) == 1394 and all(scores[j] == 1394 for j in rows)
assert Fraction(min(scores), sum(masses)) == Fraction(max(coeff), weight_sum)
half_cells = [v for v in masses for _ in range(2)]
assert overlap_numerator(half_cells, 1) == 0  # b = 1/96

nine = [7,6,7,5,2,6,7,6,7]
halves = [v for v in nine for _ in range(2)]
assert sum(halves) == 106
assert [overlap_numerator(halves, j) for j in range(7)] == [40,40,40,40,44,49,66]
v_star = Fraction(40,106)
assert Fraction(6,53)/48 == (697-weight_sum*v_star)/8 == Fraction(1,424)

# Eighteen equal intervals. Each list gives the farther endpoint's allocation.
coarse_rows = {
    0: (33, [19,7,19,7,25,7,33,7,33,7,33,7]),
    3: (4,  [4,4,4,0,0,0,0,4,4,0,0,0,0,0,0]),
    4: (8,  [2,8,8,8,2,8,6,8,0,0,0,0,0,0,0,0]),
    5: (8,  [8,2,8,8,8,4,0,0,0,0,0,0,0,0,0,0,0])
}
coarse = [0] * 18
for j, (weight, allocation) in coarse_rows.items():
    assert len(allocation) == 12+j
    for t, far in enumerate(allocation):
        assert 0 <= far <= weight
        coarse[(j+t)//2] += weight-far
        coarse[(24-j+t)//2] += far
assert coarse == [40] * 18
assert Fraction(40, 2*sum(w for w, _ in coarse_rows.values())) == v_star

lower = 2*(1-Fraction(697,1847))
upper = 2*(1-v_star)
assert (lower, upper, upper-lower) == (Fraction(2300,1847), Fraction(66,53),
                                      Fraction(2,97891))
```

## Comparison with public results

The earlier public test-ball theorem gives $RI_m^{(k)}(R)\to4m$ for fixed $m$ and $RI_m^{(k)}(R)/m\to4$ uniformly in rank for $1\le m=o(R)$. Its range-only estimate gives leading term $2m/R$ in that regime. At $m/R\to1/3$ its full-defect inequality gives $[1,4/3]$. [Public test-ball theorem, equations (2), (5) and (8)](https://github.com/unti-fourier/thesis-extension-notes/blob/main/05-free-group-boundary-full-i-defect-test-balls.md)

Anantharaman-Delaroche (2000), Example 2.7(4), proves amenability of the $F_2$ boundary action using prefix probabilities. Bell and Nagórko (2021 preprint), Optimization Problem I and Proposition 2.5, optimize variation of vertex rows along graph edges with prescribed supports. Ozawa (2026), Definition 27, uses a sum of row-defect suprema for a finite test set. Here the raw source columns give the depth bound (2). A related scalar comparison is equation (7) of Geng, Ding, Guo and Kumar (2019), which controls translations of a law on the whole real line in an expected-cost problem. In (1) the overlap is restricted to the shared outgoing ray after two specified depths. [Anantharaman-Delaroche, Example 2.7(4)](https://arxiv.org/html/math/0005014#S2) · [Bell and Nagórko, §2](https://arxiv.org/html/2109.04891#S2) · [Ozawa, Definition 27](https://arxiv.org/html/2604.22412v4#S9) · [Geng et al., §2.4, equation (7)](https://arxiv.org/html/1809.10224#S2.SS4)

The earlier public-index review on 3 December 2026 used terms for free group boundaries, amenability, support radius, variation and limits. The GitHub project index and test-ball theorem were read directly. The GitHub-scoped search identified no matching limit formula. The Hexagon- and Zenodo-scoped searches returned no indexed results. A direct reading of the Hexagon abstract contributed by K. Slutsky (2026) concerned Borel amenability and hyperfiniteness on conull restrictions. The Zenodo comparison was confined to a previously inspected abstract of M. Lupini (2026) on exactness and strong amenability at infinity for étale groupoids. Fresh Zenodo full text and unindexed material were outside the review. The passages examined yielded no identification of the same limit. The comparison covered the variational problem and makes no priority claim for the integer certificates. [GitHub project index](https://github.com/unti-fourier/thesis-extension-notes/blob/main/README.md) · [Hexagon record 2612.00062v1](https://hexagonmath.org/2612.00062v1) · [Zenodo record 23362599](https://zenodo.org/records/23362599)
