# Sharp ordered trimming for seven labels with six to eighteen extra atoms

**Extension 5 · Finite atomic budgets and extremal words · 25 December 2026**

**English research note. Work in progress.** The mathematical arguments for the bound and for the equality classification have received separate independent written checks. The classification check took the structural conclusions of the bound as hypotheses. This note supplies those conclusions before using them. The full English text has passed an independent mathematical audit. The results have not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been assessed.

## Abstract

Seven independent real random variables have finitely supported laws. We ask how much mass must be discarded to put the seven laws in order, relative to the total probability of strict inversion on consecutive pairs. We determine the sharp squared-loss ratio for each total budget from 13 through 25 labelled atoms. The proof first places optimal subsequence intervals on a circle. A bound on how many atoms can contribute on the two sides of one row forces the energy into a short range. Median cuts in a lifted order then give a principal atom in every row of an extremizer. A separate calculation disposes of the case where all the extra atoms could have been used in pairs. Equality requires a division of the fourth label between two components. We describe all their interleavings, give the exact restrictions on one optional subdivision and count the extremal rank words for each of the six odd excess budgets.

## 1. The problem and the results

### 1.1. Physical positions and cuts

Let $X_1,\ldots,X_n$ be independent, with finitely supported probability laws $P_1,\ldots,P_n$ on the real line. Merge masses at coincident positions within a label and omit zero masses. A position occupied by several labels counts once per label. The atoms of one label form a row. Write $c_i$ for the number of positive atoms of label $i$. The budget is $\sum_i c_i\le N=n+b$. We usually take $n=7$.

For $-\infty=u_0\le u_1\le\cdots\le u_n=+\infty$ use closed cuts, intersecting each interval with the real line. Define

$$
\begin{aligned}
 E&=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\\
 T&=\max_u\sum_{i=1}^n P_i([u_{i-1},u_i]),\qquad R=n-T,\\
 C_{n,N}&=\sup\left\{\frac{R^2}{E}: E>0,\quad\sum_i c_i\le N\right\}.
\end{aligned}
$$

Repeated finite cuts may retain a singleton. Two equal infinite endpoints give the empty set. An empty retained row does not release the order constraint between earlier and later rows. There is no comparison from the last label back to the first.

Write $i_w$ for a letter of label $i$ and weight $w$. In the **physical word**, sort by position and break ties by increasing label. Then $T$ is the greatest weight of a subsequence with nondecreasing labels. Indeed, a closed cut retains such a subsequence. Conversely, take the $i$th internal cut at the greatest selected position among labels at most $i$, using $-\infty$ for an empty set. These cuts keep all selected letters. We write $T(W)$ for the same subsequence optimum in any subword $W$, with the original weights.

Replacing the expanded positions by distinct ranks preserves $T$ and $E$. By independence, $E$ is the sum of the products of the weights of all pairs in which $i+1$ precedes $i$. Zero energy is equivalent to full retention, since each row has positive total mass. Splitting one letter into consecutive positive pieces of the same label preserves both quantities. Any subsequence using one piece can take the whole run. Thus an upper budget can always be filled exactly at distinct ranks. Reversing the physical word and replacing each label $i$ by $n+1-i$ preserves both quantities.

### 1.2. The sharp values

Put

$$
 g(t)=\frac{2t}{t+1},\qquad
 G_m(k)=\max\left\{\sum_{i=1}^m g(t_i):
 t_i\in\mathbb Z_{\ge0},\ \sum_i t_i\le k\right\}.
$$

Here $g(0)=0$ and $G_0(0)=0$. For $m>0$, write $k=mq+r$ with $0\le r<m$. The increments $g(t+1)-g(t)=2/((t+1)(t+2))$ are positive and strictly decreasing. Moving one unit from a larger entry to a smaller one when their difference is at least two increases the sum. The maximizing allocations therefore use all $k$ units and have entries $q,q+1$, with exactly $r$ of the latter. We call these allocations balanced. In particular $G_m(k)=(m-r)g(q)+rg(q+1)$.

**Theorem 1 (seven labels).** For integers $6\le b\le18$, set $k=\lfloor(b-1)/2\rfloor$, $L=G_6(k)$ and $K_b=49+L$. Then

$$
 \boxed{\displaystyle C_{7,7+b}=\frac{49+G_6(\lfloor(b-1)/2\rfloor)}4.}
 \tag{N1}
$$

All the values are attained with positive rational masses at distinct integer ranks, for both the upper and exact budgets.

| Extra atoms $b$ | Total budget $7+b$ | $k$ | $L$ | Sharp ratio |
|---:|---:|---:|---:|---:|
| 6 | 13 | 2 | $2$ | $51/4$ |
| 7, 8 | 14, 15 | 3 | $3$ | $13$ |
| 9, 10 | 16, 17 | 4 | $4$ | $53/4$ |
| 11, 12 | 18, 19 | 5 | $5$ | $27/2$ |
| 13, 14 | 20, 21 | 6 | $6$ | $55/4$ |
| 15, 16 | 22, 23 | 7 | $19/3$ | $83/6$ |
| 17, 18 | 24, 25 | 8 | $20/3$ | $167/12$ |

**Theorem 2 (all extremizers in this range).** Form the two component words of §2 from any balanced allocation. Interleave them without changing the order within either component. When $b$ is even, one letter in one component may first be split into two consecutive positive pieces within that component. These are all the possibilities, subject exactly to the weighted prefix condition (N26). With no split, the count condition (N27) suffices and is necessary. Section 10 gives the admissible split ratios. Section 11 counts the words for odd $b$ and describes ties and reflection.

### 1.3. Relation to the companion notes

The conventions agree with [F, §1.1]. Its Theorem 1 gives a general lower bound and proves sharpness for $N\ge10^{24}n^6$. The all-budget theorem of [G, Theorem 1] assumes $n\ge20$. Its odd expression suggests (N1). The five-extra-atom result [S, Theorems 1 and 3] covers the adjoining budget $b=5$. We use these papers for context and notation. We give the contact construction, lifting identity and two-row estimate here, including their hypotheses. No large-budget upper bound, large-$n$ structure theorem or classification at a neighboring budget enters the proof. The claims of Theorems 1 and 2 concern only the thirteen stated budgets.

The proof of the lower bound in §2 is independent of the upper bound. Sections 3–6 reduce any possible extremizer to one descent and small residual energy. Sections 7–8 prove the upper bound and its structural consequences. Sections 9–11 deduce the equality classification and count. Appendix A gives the exact finite certificates used in the proof. Appendices B–D provide independent calculations and direct checks.

## 2. Two components and a lower bound

Fix a balanced allocation $(t_1,\ldots,t_6)$ of $k$. Write

$$
 d_i=\frac{g(t_i)}7,\qquad
 D_H=\sum_{i=1}^3 d_i,\qquad D_L=\sum_{i=4}^6 d_i,\qquad
 c=\frac{1+D_H-D_L}{2}.
$$

Start with the high component $H=(1,2,3,4_c)$ and the low component $L_{\rm w}=(4_{1-c},5,6,7)$, with every unmarked letter initially of mass one. Their names refer to their physical positions in the following witness. We will later allow other interleavings.

For $t_i>0$, deduct $d_i$ from the two original allocations on the ends of edge $i$ within its component. Between those main letters insert the contact

$$
 \big((i+1)_{\lambda_i},\, i_{\lambda_i}\big)^{t_i},
 \qquad \lambda_i=d_i/t_i=\frac{2}{7(t_i+1)}.
$$

There is no insertion or deduction at $t_i=0$. All label totals are one. The fourth label loses $d_3$ from its high share and $d_4$ from its low share.

Individual widths differ by at most $1/7$. The difference of the two **sums** of three widths can reach $3/7$, as for $(1,1,1,0,0,0)$. To check positivity directly, every ordinary main mass is at least $1-8/21=13/21$. One central main mass is

$$
 c-d_3=\frac{1+d_1+d_2-d_3-d_4-d_5-d_6}{2}.
$$

For $k\le6$ each width is at most $1/7$, giving a lower bound $3/14$. For $k=7,8$ all widths are between $1/7$ and $4/21$, giving at least $11/42$. Reversing the indices proves the same bounds for $1-c-d_4$.

Each of the $t_i$ disjoint inverted pairs costs at least one of its two letters in an ordered subsequence. Removing one entire side of the contact attains this loss. Consecutive contacts share a label but no letters. All main letters fit between the retained sides of their incident contacts, so the choices combine. The inversion cost inside a contact is

$$
 \frac{t_i(t_i+1)}2\lambda_i^2=\frac{d_i^2}{g(t_i)}.
$$

A zero-capacity term is used only with zero loss and contributes zero. There are no other internal inversions between consecutive labels of a component. Thus

$$
 T(H)=3+c-D_H=4-c-D_L=T(L_{\rm w})=T_*,
 \qquad T_*=\frac72-\frac{L}{14}.
$$

Concatenate $L_{\rm w}$ then $H$. A subsequence meeting both uses only label 4 and has weight at most one. The two cross-component inversion costs on edges 3 and 4 are $1-c$ and $c$. We obtain

$$
 \boxed{T=T_*,\qquad E=1+\frac L{49},\qquad
 \frac{R^2}{E}=\frac{K_b}{4}.} \tag{N2}
$$

The construction uses $8+2k$ atoms. With even $b$ there is one spare atom, which can be used by a consecutive subdivision.

Two short witnesses will also serve as checks below. Write a label string followed by its integer mass numerators in physical order.

| $b$ | Labels | Numerators | Denominator | $T$ | $E$ |
|---:|---|---|---:|---:|---:|
| 6 | `456767121234` | `7 14 12 2 2 12 12 2 2 12 14 7` | 14 | $47/14$ | $51/49$ |
| 7, 8 | `45676712123234` | `3 7 6 1 1 6 6 1 1 5 1 1 6 4` | 7 | $23/7$ | $52/49$ |

## 3. Zero descents and removal of an earliest path

### 3.1. A simultaneous deletion

A path chooses one atom in each row, in label order. Its descents are its strict decreases of physical rank. Write $J$ for the fewest descents of a path. Independent sampling gives $E$ as the mean descent count. In particular $E\ge J$.

The next argument works for any finite $n\ge3$. Suppose $J=0$. Choose $w_1$ at the leftmost position of row 1 and $w_{i+1}$ at the earliest position of row $i+1$ strictly after $w_i$. Here and below all ranks have already been separated. Comparing successively with any increasing path shows that this construction reaches row $n$. Put

$$
 D=\sum_{i=1}^{n-1}
 \big(\Pr(X_i>w_{i+1})+\Pr(w_i>X_{i+1})\big).
$$

Use $u_i=w_{i+1}$ for the internal cuts. In row $i>1$, all atoms before $w_i$ are before $w_{i-1}$ by the earliest choice. The other discarded atoms are those after the upper cut. This gives

$$
 R\le D. \tag{N3}
$$

Every closed cut retains at least one of the chosen path atoms. In fact let $i$ be the first index with $w_i\le u_i$. Such an index exists since $u_n=+\infty$. If $i>1$ then $u_{i-1}<w_{i-1}<w_i$. At $i=1$ the lower cut is $-\infty$.

The rank convention matters here. All cuts and all probabilities in this deletion argument use the expanded positions, which preserve the original optimum and give a common set of cuts before and after any deletion.

Assume $E>0$ and take $t$ to be the smallest of the chosen masses. Then $0<t<1$, since $t=1$ would give a deterministic increasing path with zero energy. Remove $t$ from each chosen atom and divide each remaining law by $1-t$. Write primes for the new quantities. The observation about **every** cut and the absence of inverted pairs on the path give

$$
 T'\le\frac{T-t}{1-t},\qquad
 R'\ge\frac{R-(n-1)t}{1-t},\qquad
 E'=\frac{E-tD}{(1-t)^2}.
$$

For the last identity, expand each adjacent product. The coefficient of $t^2$ vanishes on every edge, and the two linear terms sum to $-tD$.

If $C=R^2/E>2(n-1)$, then $tD\le E$ gives $t\le E/R<R/(2(n-1))$. In particular the lower bound for $R'$ is positive. Now

$$
\begin{aligned}
 (R-(n-1)t)^2-C(E-tD)
 &=t(CD-2(n-1)R)+(n-1)^2t^2\\
 &\ge tR(C-2(n-1))+(n-1)^2t^2>0.
\end{aligned}
$$

Zero energy after deletion would force $R'=0$, which is impossible. At least one chosen atom has disappeared. We have proved

$$
 \boxed{J=0,\ C>2(n-1)\ \Longrightarrow\
 \text{strictly larger ratio on a smaller support}.} \tag{N4}
$$

### 3.2. A low-energy estimate

If $E<1$, then $J=0$. If also $R^2>2(n-1)E$, we have $E>0$ and $D\ge R>2E$. Consequently $E-tD\le E(1-t)^2$, so deletion keeps $E'<1$ and strictly improves the ratio. The number of positive atoms cannot decrease indefinitely. Including the zero-energy case gives

$$
 \boxed{E<1\quad\Longrightarrow\quad R^2\le2(n-1)E.} \tag{N5}
$$

For $n=7$ our lower bound is at least $51/4>12$. When proving the upper bound we can therefore replace any putative violation with $J=0$ by a stricter one with $J>0$ after finitely many steps. Once the bound is proved, the same argument excludes equality with $J=0$. This avoids any assumption about continuity of a ratio at zero energy. Existence at the claimed value already follows from §2.

### 3.3. A minimal counterexample to an unconditional zero-descent bound

A path with zero descents can coexist with a ratio above 12. Use the following word and numerators with denominator 1000.

~~~text
12345671234
1 1 1 500 1000 1000 1000 999 999 999 500
~~~

The first seven letters are an increasing path. They give $T=3503/1000$. To see optimality, the initial three letters have total weight $3/1000$. The two remaining increasing blocks have weights $7/2$ and $3497/1000$, and a selection meeting both uses only their copies of label 4 within those blocks. The inversion products give $E=1-1/2000+2(999/10^6)=500749/500000$. Thus

$$
 \frac{R^2}{E}=\frac{12229009}{1001498}>12.
$$

The earliest-path deletion with $t=1/1000$ leaves $E'=1$ and $T'=3497/999$, hence ratio $12222016/998001$. Minimality of eleven atoms follows because at most ten atoms leave at least four singleton rows. If $J=0$, those singletons are in order, so $T\ge4$. For $E\ge1$ the ratio is then at most 9, and for $E<1$ apply (N5). This example concerns the distinction between an arbitrary input and an extremizer.

## 4. Lifted order and the two-descent bound

### 4.1. The residual identity

Rescale distinct physical ranks to $(0,1)$. For $x$ in row $i$ write $f_i(x)$ for the least number of descents up to $x$. Let $I(x,y)=\mathbf1_{\{x>y\}}$. Then $f_1=0$ and

$$
 f_{i+1}(y)=\min_x(f_i(x)+I(x,y)).
$$

Use the level $f_i(x)$ and the height $h(x)=f_i(x)+x$. Adjoin virtual unit atoms at physical positions 0 and 1 with prefix costs 0 and $J$, hence heights 0 and $J+1$. They add no physical descents. Within a real row, $x<x'$ implies $0\le f_i(x)-f_i(x')\le1$ by comparing predecessors. Thus the height span of each row is strictly less than one. Always read a lifted row in increasing height order.

For consecutive rows, including virtual endpoints, the residual

$$
 r(x,y)=I(x,y)+f_i(x)-f_{i+1}(y)
       =\lceil h(x)-h(y)\rceil
       =\mathbf1_{\{h(x)>h(y)\}}
$$

is nonnegative by the recurrence. For each $y$, some predecessor has residual zero and height strictly below $h(y)$. The span bound puts every predecessor below $h(y)+1$, proving the indicator formula. The same reasoning applies to the terminal atom. The residuals on a path sum to its descents minus $J$. Averaging proves $E=J+e$, where $e$ is the sum of the lifted inversion costs through the terminal edge. The initial residual vanishes.

An atom is **good** if it lies on a shortest path, and **bad** otherwise. A principal atom has no incident lifted inversion, including comparisons to the virtual ends. Write $\beta_i$ for bad mass in row $i$ and $B=\sum_i\beta_i$. For a bad atom followed by a good one the residual is one. Indeed, a minimum prefix through the bad atom and a shortest-path suffix from the good atom would concatenate to a shortest path if the residual vanished. This also applies at the terminal edge. Thus

$$
 e\ge B-\sum_{i=1}^{n-1}\beta_i\beta_{i+1}.
$$

These facts give the parts of the lifting argument of [G, §3.1] and [S, §2] needed here.

### 4.2. A bound independent of the atom budget

Take $n=7$ and $J=2$. For $e\ge16/19$, $R\le6$ gives $R^2/E\le38/3$. Suppose $e<16/19$.

The sum of adjacent bad-mass products is at most the product of the odd and even row totals, hence at most $B^2/4$. If $B\ge2$, stop at the first row where cumulative mass reaches 2 and shorten that final mass to make the sum exactly 2. The expression $\beta_1+\sum_{i=2}^7\beta_i(1-\beta_{i-1})$ cannot increase under this operation. At sum 2 it is at least 1 by the odd-even estimate. This contradicts $e<1$. Solving the quadratic on $B<2$ gives

$$
 B\le2-2\sqrt{1-e}.
$$

Now order the seven real rows by height as positions on the line and append the unit terminal row at height 3. The eight-row energy is exactly $e$. Denote its maximum retention by $\widehat T$. A subsequence using the terminal atom has all its real letters below 3. A subsequence omitting that atom loses at most $B$ by discarding heights above 3, since these have prefix cost at least 3 and are bad. The remaining real letters separate into levels 0, 1 and 2, each physically retainable with weight at most $T$. Thus $\widehat T\le3T+\max(1,B)$. By (N5) for eight rows,

$$
 7-3T\le\sqrt{14e}+(B-1)_+.
$$

Here $u_+=\max(u,0)$. If $B>1$, then $e>3/4$ and

$$
 B-1<1-2\sqrt{3/19}<5/24<\sqrt e/4.
$$

Since $\sqrt{14}+1/4<4$, throughout $0\le e<16/19$ we obtain $7-3T\le4\sqrt e$, with strict inequality for $0<e<16/19$. From $3R\le14+4\sqrt e$ and Cauchy–Schwarz,

$$
 \boxed{J=2\quad\Longrightarrow\quad
 \frac{R^2}{E}\le\frac{14^2/2+4^2}{9}=\frac{38}3<\frac{51}4.} \tag{N6}
$$

For $J\ge3$, $R\le6$ gives a ratio at most 12.

### 4.3. Why the intermediate comparison needs equality at zero residual

Use denominator 3 in the word

~~~text
567345123
1 3 3 2 3 2 3 3 1
~~~

Each of the three indicated increasing runs of length three has mass $7/3$. Any selection using more than one run has weight at most one, since consecutive runs overlap in just one label and the first and last have disjoint reversed ranges. Each path has one descent across the two edges incident to label 3 and another across the two edges incident to label 5. Hence $J=E=2$, $T=7/3$ and $7-3T=4\sqrt e=0$.

Nine atoms are minimal for this equality with $J=2$ and $e=0$. Every adjacent residual vanishes on positive support. The whole word in lifted order is therefore ordered by row, and the mass in each of its three levels is at most $T$. At $T=7/3$ all three level totals must equal $7/3$. With at most eight atoms there is at most one nonsingleton row and it can meet at most two levels. Some level would have integer mass. The ratio is $98/9$, strictly below the final bound $38/3$ in (N6).

## 5. A circular interval estimate with an atom count

We return to the physical word. This section requires no restriction on $J$, no principal atoms and no lower bound on the masses.

### 5.1. Intervals made from optimal retentions

For a letter $x$ of mass $a_x$ let $r_x$ be the best weight ending at $x$ in the physical word. Its interval is $I_x=[r_x-a_x,r_x]\subset[0,T]$. The left endpoint is the best weight of a subsequence strictly before $x$ whose last label is at most that of $x$, allowing the empty subsequence.

Within a row the intervals have disjoint interiors and total length one. If a letter of row $i$ physically precedes a letter of row $i+1$, its right endpoint is at most the other's left endpoint. Write $m_i$ for the mean of the interval midpoints of row $i$, weighted by their lengths. Equivalently it is the first moment of density one on their union. Put $E_i=\Pr(X_i>X_{i+1})$ and $D_i=m_{i+1}-m_i+TE_i$. A density of mass one bounded by one on $[0,T]$ has mean between $1/2$ and $T-1/2$. For the lower bound compare it with the indicator of $[0,1]$. The missing mass on that interval is replaced at positions at least one. Reflection gives the upper bound. Thus $T\ge1$ and

$$
 R-TE\le 6-m_7+m_1-TE=\sum_{i=1}^6(1-D_i).
 \tag{N7}
$$

### 5.2. The potential of a row

Identify the endpoints of $[0,T]$. For one row list its interval lengths $a_1,\ldots,a_c$ in circular order, their right endpoints $e_j$ and the gap $z_j$ immediately after each. In this section $c$ denotes a count. Write $h=T-1$. We have $\sum a_j=1$, $\sum z_j=h$. With $[u]_T$ the representative in $[0,T)$ modulo $T$, define

$$
 \phi(y)=\sum_{j=1}^c a_j\big(a_j/2+[y-e_j]_T\big).
$$

If the row is $i$ and $f$ is the density of row $i+1$, then $D_i\ge\int_0^T\phi(y)f(y)\,dy$. In fact at $y$ in an interval of row $i+1$ the unwrapped difference from the $j$th midpoint is $y-e_j+a_j/2$. If $y<e_j$, the order implication in §5.1 forces a physical inversion and supplies the extra $T$. If $y\ge e_j$, the difference already covers the displayed contribution. Endpoint values on sets of zero length are immaterial.

Put $v_j=\phi(e_j+)-1/2$. Then

$$
 \boxed{\displaystyle v_j=\sum_{\ell=1}^c z_\ell
                  \sum_{r\in(j,\ell]}a_r.} \tag{N8}
$$

The inner indices run forward around the circle, with the empty sum when $\ell=j$. To prove the formula, measure the forward distance from each $e_r$ to $e_j$, taking zero for $r=j$. The part from interval lengths, together with the half lengths, contributes $\sum_r a_r^2/2+\sum_{r<s}a_ra_s=1/2$ in the order cut at $e_j$. A gap $z_\ell$ contributes precisely for the starting indices in $(j,\ell]$. Equivalently, $v_{j+1}-v_j=z_j-ha_{j+1}$.

### 5.3. Continuous receivers and concentration of the gaps

Only $0\le f\le1$ and $\int f=1$ are needed now. For every $\theta\ge0$,

$$
 1-D_i\le\frac12-\theta+
       \int_0^T(\theta-\phi(y)+1/2)_+\,dy.
$$

Indeed $\int(\phi-1/2)f\ge\theta-\int(\theta-\phi+1/2)_+$. Between consecutive right endpoints the potential has slope one and it drops by $Ta_j$ at $e_j$. The ramp starting at $v_j$ ends at $v_{j+1}+Ta_{j+1}$ in the shifted coordinates. Integration and cyclic reindexing give

$$
 1-D_i\le F(\theta,z):=\frac12-\theta+
 \frac12\sum_j\big\{(\theta-v_j)_+^2-(\theta-v_j-Ta_j)_+^2\big\}.
 \tag{N9}
$$

For $a\ge0$ the derivative of $(u_+^2-(u-Ta)_+^2)/2$ is $\min(Ta,\max(0,u))$, which is nondecreasing. By (N8), $F$ is jointly convex in $\theta,z$ on the simplex with $T$ fixed. Restrict $\theta$ to $[0,h/2]$. For $h>0$ write $z=\sum_j(z_j/h)h\mathbf e_j$. Choose a minimizing $\theta_j$ at each vertex $h\mathbf e_j$. Convexity at the weighted mean of these pairs proves

$$
 \min_{0\le\theta\le h/2}F(\theta,z)
 \le\sum_j \frac{z_j}{h}\min_{0\le\theta\le h/2}F(\theta,h\mathbf e_j).
$$

This justifies minimizing before averaging. When $h=0$, (N9) with $\theta=0$ gives $1-D_i\le1/2$ directly.

### 5.4. The half-mass count at a concentrated gap

Cut the circle at the single positive gap, and read the intervals backwards from the one just before that gap. Let $s_j$ be the sum already read before interval $j$. Then $v_j=hs_j$. Since the next cumulative mass is $s_j+a_j$, telescoping in (N9) separates the term $(1-\theta)^2/2$ and leaves the sum of

$$
 \frac12\big\{(\theta-h(s_j+a_j))_+^2
          -(\theta-h(s_j+a_j)-a_j)_+^2\big\}.
$$

Here $T=h+1$ and the terminal positive part $(\theta-h)_+$ is zero. Define

$$
 \lambda_j=\min\{a_j,(\theta-h(s_j+a_j))_+\},
 \quad \Lambda=\sum_j\lambda_j,\quad
 t=\#\{j:s_j+a_j<1/2\}.
$$

The integer $t$ is fixed by the row and the cut before minimizing over $\theta$. Every positive $\lambda_j$ is counted by $t$, since $\theta\le h/2$. This also explains the strict inequality at half mass. The displayed summand equals $\lambda_j(\theta-h(s_j+a_j))-\lambda_j^2/2$. As $s_j$ bounds the preceding sum of the $\lambda$'s from above and $a_j\ge\lambda_j$,

$$
 \sum_j\lambda_j(s_j+a_j)\ge
 \frac12\left(\Lambda^2+\sum_j\lambda_j^2\right).
$$

Consequently the bound at the vertex satisfies

$$
\begin{aligned}
 F(\theta,h\mathbf e_\ell)
 &\le\frac{(1-\theta)^2}{2}+\theta\Lambda
       -\frac h2\Lambda^2-\frac T2\sum_j\lambda_j^2\\
 &\le\frac12\left((1-\theta)^2+
                \frac{\theta^2t}{T+(T-1)t}\right).
\end{aligned}\tag{N10}
$$

For $t>0$ use $\sum\lambda_j^2\ge\Lambda^2/t$ and maximize the quadratic in $\Lambda$. For $t=0$, $\Lambda=0$. Define

$$
 \boxed{\displaystyle U_T(t)=2T\min_{0\le\theta\le(T-1)/2}
        \left((1-\theta)^2+\frac{\theta^2t}{T+(T-1)t}\right).}
 \tag{N11}
$$

This bounds $4T$ times the minimized right side of (N9) at the vertex. The unconstrained quadratic minimum occurs at $\theta=1/(1+t/(T+(T-1)t))$. The minimizing parameter in (N11) is therefore $\min((T-1)/2,1-t/(T(1+t)))$. For fixed $\theta$, the expression being minimized is nondecreasing and concave in real $t\ge0$. The pointwise infimum has both properties, since every member at an intermediate argument dominates the convex combination of the two endpoint infima. In particular the integer increments of $U_T$ are nonincreasing.

### 5.5. Paying for both sides of one row

A row on the right side of an edge gives the same kind of bound after reflecting the interval coordinate $y\mapsto T-y$ and interchanging the two rows. The difference of their reflected means is again $m_{i+1}-m_i$. Use the same physical inversion indicator on that edge. The positive-order implication for the two reflected intervals is exactly the reflected version of §5.1. Hence the number $D_i$ being bounded is unchanged.

Each actual gap is the same gap after reflection, with its endpoints exchanged. Pair the two vertex bounds by this gap, using weight $z_j/h$ for both. In a row of $c$ atoms, at this cut count $t^-$ from one end and $t^+$ from the other, counting only cumulative masses strictly below $1/2$. Then $t^-+t^+\le c-1$. If a cumulative mass is exactly $1/2$, the two atoms bordering that cut are both omitted and the sum is $c-2$. At an end row use only its incident side.

Average the two estimates for each edge. Equivalently, select one gap per row using the stated weights and take the product of these seven distributions. In each realization the twelve incident counts have sum at most $\sum(c_i-1)\le b$. Integer concavity and monotonicity bound their sum of $U_T$ values by the balanced sum at total $b$. Averaging this deterministic bound and using (N7), with $b=12q+r$ and $0\le r<12$, gives

$$
 \boxed{\displaystyle
 4T(R-TE)\le\frac{(12-r)U_T(q)+rU_T(q+1)}2.} \tag{N12}
$$

For $T=1$ all $U_T(t)=2$ and the direct estimate following (N9) gives the same assertion. The proof allows arbitrary bad mass and any number of descents.

## 6. A rational certificate for the energy range

Assume $4R^2/E\ge K_b$. In (N11) use the admissible trial values

$$
 \theta=\min\{(T-1)/2,\theta_t\},\qquad
 (\theta_0,\theta_1,\theta_2)=(1,41/50,19/25).
$$

Write $\widehat U_T(t)$ for the resulting upper bound and $\widehat H_b(T)$ for the right side of (N12) with these values. Since $E\le4(7-T)^2/K_b$, a necessary condition is

$$
 4T\left(7-T-\frac{4T(7-T)^2}{K_b}\right)\le\widehat H_b(T).
 \tag{N13}
$$

For the following endpoints, the opposite strict inequality holds throughout $1\le T\le T_0$.

| $b$ | $T_0$ |
|---|---:|
| 6, 7 | $147/50$ |
| 8, 9 | $29/10$ |
| 10, 11 | $143/50$ |
| 12 | $703/250$ |
| 13–16 | $72/25$ |
| 17, 18 | $143/50$ |

Here are the details of the finite sign proof. Form the left side minus the right side of (N13), and multiply by the positive factor $(2T-1)(3T-2)/T$. On splitting at $63/25$ and $66/25$ the trial values are affine on each piece, since $T_0<3$. The two possible nonconstant denominators in the trial fractions are $2T-1$ and $3T-2$. After cancellation the degree is at most five.

On a piece $[l,r]$ substitute $T=(l+rx)/(1+x)$ and multiply by $(1+x)^5$. For a direct expansion put $V=1+x$, $A=l+rx$, $C=7V-A$, $D=2A-V$, $F=3A-2V$. If $h_j=V\min((T-1)/2,\theta_j)$ and $n_j$ counts occurrences of $j$ among the twelve balanced counts, the resulting polynomial is

$$
 \left(4CV^2-\frac{16AC^2}{K_b}\right)DF
 -\sum_{j=0}^2 n_jV(V-h_j)^2DF
 -n_1 h_1^2V^2 F-2n_2h_2^2V^2D.
$$

All 234 coefficients in the 39 pieces are strictly positive. The least is $431801643/4140625000$, the degree-five coefficient on the last piece for $b=10$. Positivity covers $x\ge0$ and the leading coefficient gives the value at the right endpoint before homogenization. Appendix A recovers the coefficients by exact interpolation at the known degree. Appendix B multiplies the factors directly.

Thus $T>T_0$. Substituting $T_0$ in $4(7-T_0)^2/K_b$ gives

$$
 \boxed{\begin{aligned}
 6\le b\le12&\ \Longrightarrow\ E<13/10,\\
 13\le b\le18&\ \Longrightarrow\ E<247/200 .
 \end{aligned}} \tag{N14}
$$

The smallest margins below the two thresholds are $37/46875$ and $137/275000$, respectively. This argument already excludes $J\ge2$ for a potential extremizer. Section 4 gives a separate estimate without an atom budget.

## 7. Recovering a principal atom in every row

Consider an input with $J=1$ and $W:=4R^2/E\ge K_b$. Use increasing lifted height and the virtual endpoints 0 and 2. Let $p_i$ be the lifted inversion cost on the edge from row $i$ to row $i+1$, for $1\le i\le6$. Put $p_7=\Pr(h(X_7)>2)$. By §4 and (N14),

$$
 e=E-1=\sum_{i=1}^7 p_i,\qquad
 e<\begin{cases}3/10& b\le12,\\47/200& b\ge13.\end{cases}
$$

Whenever deletions of total mass at most $D$ leave every row nonempty, in increasing row order by height, with all heights below 2, we have $7-D\le2T$. Indeed each of the two levels retains its order in physical coordinates. Thus $2R\le7+D$. Nonemptiness makes the comparisons of consecutive surviving rows transitive.

### 7.1. A two-row inequality and its equality conditions

Take two finite lists of positive weights in a common strict order. They may have arbitrary total masses. Call the lists left and right in the intended order. A participant is an atom of an inverted pair, with the right atom preceding the left. Let $P$ be the sum of the inverted products, $d$ the least mass that must be deleted to order the lists, and $t$ the smaller participant count. A cut retains the left atoms before it and the right atoms after it. Such cuts realize the optimum, with an empty side allowed for this local problem. Nonparticipants need never be deleted.

For $t>0$ we claim

$$
 \boxed{P\ge\frac{d^2}{g(t)}.} \tag{N15}
$$

When $t=0$, $P=d=0$ and we omit the quotient. Reverse the order and exchange sides if necessary so that the left has $t$ participants. Read these from right to left with weights $a_j$ and cumulative weights $A_j$, starting at $A_0=0$. Let $b_j$ be the right mass preceding the $j$th such atom. A cut just after it gives $d\le A_{j-1}+b_j$. Since deleting all left participants suffices, $d\le A_t$. Put $z_j=\min(a_j,(d-A_{j-1})_+)$. Then $\sum z_j=d$ and

$$
 P=\sum a_j b_j
 \ge\sum_j z_j\left(d-\sum_{v<j}z_v\right)
 =\frac{d^2+\sum z_j^2}{2}
 \ge\frac{t+1}{2t}d^2 .
$$

Here $d-\sum_{v<j}z_v=(d-A_{j-1})_+$. At equality all $z_j=d/t>0$. The first inequality also forces $a_j=z_j$ and $b_j=(t-j+1)d/t$ for every $j$, because each $b_j$ is positive. The first $b_j$ counts all right participants. Their successive differences, taking $b_{t+1}=0$, divide the right participants into $t$ consecutive blocks of weight $d/t$ each.

In increasing order the participating part thus consists of $t$ successive right-left pairs of **blocks** of equal mass $d/t$. Each block on a side with exactly $t$ participants is a single atom. On the other side a block may consist of consecutive positive pieces of the same label. Conversely such blocks, with at least one side unsplit throughout, give equality by merging within blocks and using the disjoint pairs. For example, the right weights $1/3,2/3$ followed by a single left weight 1 give $t=1$ and equality. Counting every block as a single physical atom would miss this possibility.

### 7.2. Median cuts on edges of small cost

Choose for each row an actual height $a_i$ with mass at least $1/2$ on either closed side. Put $a_0=0$ and $a_8=2$. On any real edge with $p_i<1/4$ we have $a_i<a_{i+1}$. The reverse order would invert two masses of at least $1/2$ each. At the terminal edge the same small-cost hypothesis implies $a_7<2$. Distinct ranks preclude equality of heights on different rows.

On such a real edge set

$$
 A_i=\Pr(h(X_i)>a_{i+1}),\qquad
 B_i=\Pr(h(X_{i+1})<a_i),\qquad w_i=A_i+B_i .
$$

Delete those two outside portions for this comparison. Each has mass at most $1/2$. Let $p_i^{\rm out}$ be the inversion cost on this edge touching either portion. The first portion inverts with the closed lower half of the next row and the second with the closed upper half of the preceding row. These rectangles overlap in exactly the product of the two outside portions. Thus

$$
 \boxed{\displaystyle
 p_i^{\rm out}\ge \frac{w_i}{2}-A_iB_i
 \ge\frac{w_i}{2}-\frac{w_i^2}{4},\qquad
 w_i\le1-\sqrt{1-4p_i}.} \tag{N16}
$$

The last step uses $w_i\le1$. For a small terminal edge delete the real mass above 2 and use $w_7=p_7^{\rm out}=p_7$, which satisfies the same bounds. The virtual atom is kept.

Every remaining inversion on a real edge lies in the open interval $(a_i,a_{i+1})$. In particular no median atom participates. At a row with two incident small edges the two open intervals are disjoint, and the outside deletions are on opposite sides of the median. This observation applies also to a string of small edges separated from the other edges by a large cost.

### 7.3. When all edges can be cut at medians

First suppose $b\le12$ and every $p_i\le1/5$, or $b\ge13$ with the bound on $e$ above. Put $w=\sum w_i$ and $p^{\rm out}=\sum p_i^{\rm out}$. The function $u\mapsto1-\sqrt{1-4u}$ is increasing and convex on $[0,1/4]$ and vanishes at zero. Moving mass from a smaller positive entry to a larger entry up to its cap can only increase the sum of these function values. For $b\le12$ we may therefore use the entries $1/5,1/10$ and zeros. For $b\ge13$ we may use a single entry $e$. It follows that

$$
 w\le
 \begin{cases}
 2-1/\sqrt5-\sqrt{3/5}& b\le12,\\
 1-\sqrt{1-4e}& b\ge13
 \end{cases}
 \quad<\frac{42}{53}.
$$

For the first bound use $1/\sqrt5>11/25$ and $\sqrt{3/5}>77/100$. For the second use $\sqrt{1-4e}>\sqrt{3/50}>6/25$.

Perform all outside deletions. In each surviving real contact use (N15) to order its two lists, deleting only participants. The median atoms survive throughout. If $w>0$ at least one further atom has been removed before these inner comparisons. The sum of the two participant counts over all contacts is therefore at most $b-1$, since the seven medians are reserved and no participant is counted at two contacts. Writing $t_i$ for the smaller counts gives $2\sum t_i\le b-1$ and $\sum g(t_i)\le L$. The inner costs sum to at most $e-p^{\rm out}$. By Cauchy–Schwarz,

$$
 2R\le7+w+\sqrt{L(e-p^{\rm out})},\qquad
 p^{\rm out}\ge w/2-w^2/4.
$$

For $0<w<42/53$,

$$
 49(1+w/2-w^2/4)-(7+w)^2=w(42-53w)/4>0.
$$

Apply Cauchy–Schwarz to the last bound on $2R$, using the two denominator parts $1+p^{\rm out}$ and $e-p^{\rm out}$, omitting a zero part. We get

$$
 \boxed{\displaystyle w>0\quad\Longrightarrow\quad
 W\le\frac{(7+w)^2}{1+p^{\rm out}}+L<49+L.} \tag{N17}
$$

### 7.4. One edge with concentrated cost

It remains to exclude $b\le12$ with a distinguished edge of cost $p\ge1/5$. There can be only one, since $e<3/10$. Two different deletion arguments are needed.

**Survival for the original edge minima.** On each of the six original real edges choose a minimizing two-list deletion, of mass $d_i$, independently of all the other choices. Take $d_7=p_7$ at the terminal edge. For two neighboring real edges let $t,u$ be the smaller participant counts on their original lists. The three rows need at least $t+\max(t,u)+u$ atoms even if the middle row is used twice. Thus

$$
 t+\max(t,u)+u\le b+3\le15,\qquad
 t+u\le10,\qquad g(t)+g(u)\le 2g(5)=10/3 .
$$

By (N15), $d_i+d_{i+1}\le\sqrt{(10/3)e}<1$. Also $d_6+d_7\le\sqrt{3e}<1$ because $g(t)\le2$ and $p_7\le\sqrt{p_7}$. The first row loses at most $d_1<1$. Consequently the union of the original minimizing deletions leaves every row nonempty. All consecutive comparisons are ordered, and the last row lies below 2. We may conclude $2R\le7+\sum d_i$.

**A numerical bound on the small-edge minima.** Now use the median cuts of §7.2 only to bound those original $d_i$ on edges other than the distinguished one. No union of these new cuts with the distinguished deletion is required. Let $e_0=e-p<1/10$, and let $w',p'$ be the sums of $w_i,p_i^{\rm out}$ on the small edges. Then

$$
 w'\le1-\sqrt{1-4e_0}<1/4,\qquad
 p'\ge w'/2-(w')^2/4\ge 2w'/5 .
$$

For each small real edge, deleting its outside portions and then ordering its remaining lists gives an upper bound for its original minimum. The remaining participants lie strictly between its two medians. Across all small real edges, these comparisons leave out the seven median atoms and have disjoint participation within each row. We need no saving for any outside atom. Thus $2\sum t_i\le b$ for these remaining contacts. Put $L'=G_5(\lfloor b/2\rfloor)$ if the distinguished edge is real and $L'=G_6(\lfloor b/2\rfloor)$ otherwise. These counts refer only to the inner pieces of small edges. A vertex shared with the distinguished edge may still be used in this count, because the separate estimate on the distinguished edge uses its original rows and takes no credit for a smaller budget. The small terminal cost, if present, is already included in $w'$. Hence

$$
 \sum_{\rm small}d_i\le w'+\sqrt{L'(e_0-p')}\le\sqrt{L'e_0}.
$$

For $e_0=0$ all three quantities $w',p'$ and the sum of the small minima are zero. Otherwise the decrease in the square root is at least $\sqrt{L'}p'/(2\sqrt{e_0})$, which covers $w'$ since $L'\ge3$ and $\sqrt{30}/5>1$.

For a distinguished real edge the two original rows have at most $b+2$ atoms together. Use $g_*=g(\lfloor(b+2)/2\rfloor)$. The original minimum is at most $\sqrt{g_*p}$. We obtain

$$
 \boxed{\displaystyle W\le
 \frac{(7+\sqrt{g_*p})^2}{1+p}+L'
 \le\frac{(7+\sqrt{g_*/5})^2}{6/5}+L'<K_b.} \tag{N18}
$$

The first inequality uses the parts $1+p$ and $e_0$ in Cauchy–Schwarz. The fraction decreases for $p>g_*/49$, by differentiation in $\sqrt p$. The last strict comparison is equivalent to $Y=6(K_b-L')-245-g_*>0$ and $Y^2>980g_*$. The seven rational checks for $b=6,\ldots,12$ appear in both certificates, with the first using $Y/5$.

For a distinguished terminal edge the analogous bound is $(7+p)^2/(1+p)+G_6(\lfloor b/2\rfloor)$. The fraction decreases for $1/5\le p<3/10$, and the bound is at most $216/5+6<51$.

### 7.5. The resulting structure

Only $w=0$ in §7.3 is possible. All atoms lie strictly between the neighboring medians, taking the virtual bounds at the ends. Each median therefore has no incident lifted inversion. In the median path replace any one atom by an arbitrary atom of its row. The heights still increase from 0 to 2, so the resulting path has zero residual sum. Every atom is good. Together with §§3–6 this gives the structural implication needed after removing any zero-descent violation,

$$
 \boxed{W\ge K_b,\ J>0\quad\Longrightarrow\quad
 J=1,\ B=0,\ \text{every row has a principal atom}.} \tag{N19}
$$

## 8. The case of a fully used even budget

### 8.1. Separating the contacts

Assume (N19). A principal atom is higher than every atom of the preceding row and lower than every atom of the following row. In particular, for nonconsecutive rows an intervening principal orders every pair from those rows. Within a row, atoms participating on the incoming edge are below all its principals, and atoms participating on the outgoing edge are above them. Between two successive principal groups there is just the contact of those rows. Any atom there that has no inversion would itself belong to a principal group. The terminal edge has zero cost since all atoms are good.

Use $t_i,d_i$ for the smaller participant count and the minimum deletion on real edge $i$ of the original lifted lists. Write $S=\sum_i g(t_i)$. Reserving one principal per row gives $2\sum_i t_i\le b$. Contact deletions can be made simultaneously and leave all principals. Thus

$$
 2R\le7+\sum_i d_i,\qquad
 e\ge\sum_{i:t_i>0}\frac{d_i^2}{g(t_i)},\qquad
 \boxed{W\le49+S.} \tag{N20}
$$

The last step takes the scalar product of $(7,(\sqrt{g(t_i)})_i)$ and $(1,(d_i/\sqrt{g(t_i)})_i)$ over positive contacts. At equality their proportionality factor is fixed by the first coordinate. Consequently

$$
 d_i=g(t_i)/7,\qquad e=S/49,\qquad
 T=7/2-S/14
$$

and (N15) is an equality at every contact. In particular this proves the required assertions when $S\le L$ and $W\ge K_b$, including $S=L$.

Suppose instead $S>L$. Then necessarily $b=2z$ is even and $\sum t_i=z$, since every smaller total gives $S\le G_6(z-1)=L$. All capacity inequalities used for the count are tight. There is exactly one principal in each row and each contact has $t_i$ participants on **each** side.

### 8.2. Retaining the majority side of the lifted order

All heights lie in levels 0 and 1. The principals occur in row order, beginning at level 0 and ending at level 1. For the last assertion, a shortest path through any last-row atom has prefix cost one there. We can arrange that the number $j$ of level-zero principals is at least four. Indeed reflection reverses the word and replaces label $i$ by $8-i$. Since every atom is good, its minimum prefix and suffix costs sum to one. Its reflected prefix cost is therefore one minus its old prefix cost, and the reflected heights are $2-h$ on reversing physical positions by $x\mapsto1-x$. This preserves the principal and participation relations up to reversal. Thus $4\le j\le6$.

In §§8.2–8.4 only, let $k=t_j$ denote the **central count**, distinct from the total used in §2. Put

$$
 l=\sum_{i<j}t_i,\quad r=\sum_{i>j}t_i,\quad
 A=G_{j-1}(l),\quad B'=G_{6-j}(r),\quad
 a=\sum_{i<j}d_i,\quad b'=\sum_{i>j}d_i,\quad d=d_j .
$$

Thus $l+r+k=z$ and $r=0$ when $j=6$. Write $P_c$ for the central cost. By (N15) and Cauchy–Schwarz, $e\ge a^2/A+(b')^2/B'+P_c$, with the usual omission of a zero capacity and its zero numerator.

Let $x$ be the total left participation mass at contact $j$, and $\xi=x-d\ge0$. All atoms in rows $1,\ldots,j-1$ have level zero, since the next principal has that level. Any level-one atom in row $j$ must participate on the outgoing edge. It lies above its own principal and cannot be a second principal. Delete the entire left participation of edge $j$ and use the ordinary optimal deletions on the edges before $j$. This retains at least $j-a-x$ in one physical level. Together with the two-level estimate it gives

$$
 \boxed{\begin{aligned}
  2R&\le 7+a+b'+d,\\
  2R&\le 2(7-j)+2a+2(d+\xi).
 \end{aligned}} \tag{N21}
$$

### 8.3. The cost of the central contact

For $k>0$ read the left participants now in **increasing** height order, with masses $a_i$ and cumulative masses $C_i$, $C_0=0$, $C_k=x$. Cutting after the $i$th such atom deletes the remaining left mass $x-C_i$ and the right mass preceding that atom. The latter must be at least $(C_i-\xi)_+$. Define

$$
 z_i=(C_i-\xi)_+-(C_{i-1}-\xi)_+ .
$$

Then $0\le z_i\le a_i$ and $\sum z_i=d$. Using $(C_i-\xi)_+=\sum_{v\le i}z_v$, and $a_1=z_1+\xi$ when $z_1>0$, gives

$$
 P_c\ge\sum_i a_i(C_i-\xi)_+
 \ge\frac{d^2}{2}+\frac12\sum_i z_i^2+\xi z_1.
$$

For $k=1$ we have $z_1=d$. For $k>1$, hold $z_1$ fixed and equalize the remaining $k-1$ entries. Minimizing $z_1^2/2+(d-z_1)^2/(2(k-1))+\xi z_1$ over $[0,d]$ gives $z_1=(d-(k-1)\xi)_+/k$. Substitution yields

$$
 \boxed{\displaystyle
 P_c\ge
 \begin{cases}
 (d+\xi)^2/g(k)-\xi(d+\xi),& d\ge(k-1)\xi,\\
 d^2/g(k-1),& k>1,\ d\le(k-1)\xi .
 \end{cases}} \tag{N22}
$$

For $k=1$ the first expression is $d(d+\xi)$. For $k>1$ on the first branch the minimizing entries after the first are all $(d+\xi)/k$, while on the second branch they are $d/(k-1)$. The expressions agree at their common endpoint. In the second range, including the endpoint, the bound by $d^2/g(k-1)$ is strict for a positive contact. Equality would force the actual $z_1$ to be zero. But then the first left participant has strictly positive inversion cost while its contribution to the first lower sum is zero. Thus (N20) applies with a strict energy inequality and with $k$ replaced by $k-1$ in the capacity. The total count drops to $z-1$, giving $W<K_b$.

### 8.4. A polynomial comparison on the whole half-line

For $k>0$ in the remaining range put

$$
 v=d-(k-1)\xi>0,\quad s=\xi/v,\quad
 D=4+(4k-2)s,\quad \lambda=1/D,\quad a_0=2j-7.
$$

Then $x=v(1+ks)$, $d=v(1+(k-1)s)$ and (N22) gives

$$
 P_c\ge v^2 Q_k(s),\qquad
 Q_k(s)=\frac{(1+ks)(1+k+k(k-1)s)}{2k}>0 .
$$

Take weights $1-\lambda,\lambda$ on the two bounds in (N21). The combined upper bound on $2R$ is

$$
 7-a_0\lambda+(1+\lambda)a+(1-\lambda)b'
       +(1+\lambda)d+2\lambda\xi .
$$

Apply Cauchy–Schwarz using the energy parts $1,a^2/A,(b')^2/B',v^2Q_k(s)$. The result is

$$
 W\le (7-a_0\lambda)^2+A(1+\lambda)^2+B'(1-\lambda)^2+
 \frac{\big((1+\lambda)(1+(k-1)s)+2\lambda s\big)^2}{Q_k(s)}.
$$

For $k=0$ we have $d=x=\xi=0$, take $D=4$ and $\lambda=1/4$, and omit the last term. Subtracting the first three terms from $K_b$ and multiplying by $D^2$ gives $P_0$. For $k>0$, clearing the remaining positive factor $2kQ_k(s)$ in the full difference gives $P(s)$, where

$$
 \begin{aligned}
 P_0&=(K_b-49-A-B')D^2+2(7a_0-A+B')D-(a_0^2+A+B'),\\
 P(s)&=P_0(1+ks)(1+k+k(k-1)s)\\
 &\hspace{12mm}-2k\big((D+1)(1+(k-1)s)+2s\big)^2 .
 \end{aligned} \tag{N23}
$$

The test is $P_0>0$ at $D=4$ for $k=0$ and $P(s)>0$ for all $s\ge0$ otherwise. The latter polynomial has degree at most four.

Enumerate $3\le z\le9$, $4\le j\le6$, $l+r+k=z$ with nonnegative integer entries and with $r=0$ if $j=6$. A necessary condition for $S>L$ is $49+A+B'+g(k)>K_b$. All other entries are covered by (N20). This leaves the following finite list, grouped by the central count.

| $k$ | Tuples $(z,j,l,r,k)$ | Coefficients tested |
|---:|---:|---:|
| 0 | 28 | 28 |
| 1 | 50 | 250 |
| 2 | 37 | 185 |
| 3 | 8 | 40 |
| Total | 123 | 503 |

Of these coefficients, 115 are zero and the other 388 are positive. The smallest positive coefficient is $16/3$ and the smallest constant term is 6. In Appendix A the degree-zero call at $k=0$ evaluates at $s=0$, so it uses exactly $P_0$ with $D=4$. Appendix B starts with every six-entry allocation and expands the difference before the simplification in (N23). The signs prove strict positivity at every finite $s\ge0$. The limiting case $v=0$ for a positive contact was covered directly in §8.3. Hence

$$
 \boxed{S>L\quad\Longrightarrow\quad W<K_b}
 \tag{N24}
$$

under the structure of §8.1. This contradicts the input threshold.

### 8.5. Conclusion of the upper bound

For $J>0$, (N19) and §§8.1–8.4 force any input at or above the threshold to satisfy $W=K_b$, $S=L$ and equality in (N20). For $J=0$, (N4) would strictly improve any such input and eventually give a violation with $J>0$. This excludes every zero-descent input at or above the threshold. Together with (N2) this proves Theorem 1. The equality implications of (N20) are now available without any assumption about a split central label.

## 9. Equality and the two physical components

Restore $k=\lfloor(b-1)/2\rfloor$. At equality, §§7–8 give $J=1$, all atoms good, a principal in each row, $S=L$, $d_i=g(t_i)/7$, $e=L/49$ and $T=T_*$. Every positive contact has the equality form of §7.1. In particular its total participating mass on **each** side is $d_i$. This is the point at which the structure proved for the upper bound enters the classification.

### 9.1. The principal group that must split

In the lifted word the principal groups occur in increasing row order. At most one group can meet both levels. Suppose the first four rows have their principal groups wholly in level zero. Delete the left participating portions of edges 1 through **4**, including the boundary of the four rows. The remaining atoms of those rows are in order. The first three rows are below the next principal and hence in level zero. In row 4 any letter above level zero was above its own principal group and had to be a participant on edge 4. The surviving four-row word is therefore physically retainable. This gives

$$
 T\ge 4-\sum_{i=1}^4 d_i\ge4-L/7,\qquad
 4-L/7-T_*=\frac{7-L}{14}\ge\frac1{42}>0
$$

since $L\le20/3$. Reflection excludes four complete final principal groups in level one. If no group split, or if a group other than the fourth split, at least one of these two configurations would occur. Thus

$$
 \boxed{\text{Exactly row 4 has principals in both levels.}} \tag{N25}
$$

All atoms of rows 1–3 lie in level zero and all atoms of rows 5–7 in level one. Contacts 1–3 lie between level-zero principals, and contacts 4–6 between level-one principals. Within a level the lifted order is physical order.

Let $c$ be the total mass of label 4 in level zero. Within the two levels use $D_H=\sum_{i=1}^3d_i$ and $D_L=\sum_{i=4}^6d_i$ as in §2, before imposing balance. The two pure retentions are $3+c-D_H$ and $4-c-D_L$ by the block equality in (N15). Their sum is $7-L/7=2T_*$, and each is at most $T_*$. Thus they are equal and $c=(1+D_H-D_L)/2$ as in §2. The eight required principal positions and the contact counts give $8+2\sum t_i\le7+b$. Now $\sum t_i\le k$ and $\sum g(t_i)=G_6(k)$. Strictly decreasing positive increments force the balanced allocation with sum $k$.

The lifted word consists of the two words of §2, the high component $H$ in level zero followed by the low component $L_{\rm w}$ in level one. Indeed nonadjacent rows are separated by an intervening principal, and in each contact the alternating blocks exhaust all nonprincipals. After merging adjacent pieces within a principal group or a block in one component, all masses are fixed by the row totals and the just determined central shares. The minimum number of letters is $8+2k$. For odd $b$ this exhausts the budget. For even $b$ the only additional possibility is one subdivision into two positive pieces of a main letter or a single letter of a contact. The pieces are consecutive in their own component and may have letters of the other component between them physically.

### 9.2. Which interleavings attain equality?

Consider any order-preserving interleaving of the two components just described, with any permitted subdivision. For a physical prefix $P$ let $H\cap P$ be its high subword and $L_{\rm w}\setminus P$ the low subword still to come. Define

$$
 U(P)=T(H\cap P),\qquad V(P)=T_*-T(L_{\rm w}\setminus P).
$$

The exact criterion is

$$
 \boxed{U(P)\le V(P)\quad\text{for every physical prefix }P.} \tag{N26}
$$

To prove necessity, concatenate an optimal high prefix subsequence with an optimal low suffix subsequence. Every high label is at most every low label. Their sum of weights is $U(P)+T_*-V(P)$, which cannot exceed $T_*$ at equality by §8.

For sufficiency we prove the retention and the energy directly. A subsequence using only high letters followed by low letters, including either pure case, has weight at most $T_*$ by (N26). Consider one that passes from a low letter to a high letter. Such a passage can only use two copies of 4. Let $a$ be the first selected low 4 and $b_0$ the last selected high 4. All selected letters from $a$ to $b_0$ are 4. Before $a$ only high letters are selected and after $b_0$ only low letters are selected.

There is a pure low optimum keeping every low 4, obtained by deleting the 5 side of contact 4 and using optimal choices elsewhere. Before any low 4 the only low letters kept by this optimum are earlier low 4s. Hence, for the prefix $P$ just before $a$,

$$
 U(P)\le V(P)\le\text{mass of low 4s strictly before }a.
$$

Dually, keep every high 4 by deleting the 3 side of contact 3. For the prefix $Q$ ending at $b_0$,

$$
 T(L_{\rm w}\setminus Q)\le T_*-U(Q)
 \le\text{mass of high 4s strictly after }b_0 .
$$

The two sets of 4s used for these bounds and the middle selection are disjoint. Thus every subsequence with a reverse passage has weight at most $1<T_*$. This argument allows repeated passages and subdivisions. Pure components attain $T_*$, so $T=T_*$.

If a high 3 had appeared with a low 4 still to come, both main high letters 1 and 2 would already be complete. Hence $U(P)\ge26/21>1$ for that prefix, while the low optimum keeping all low 4s gives $V(P)\le1-c<1$. This is impossible. Reflection interchanges the components and exchanges prefixes and suffixes. The inequality $T(H\cap P)+T(L_{\rm w}\setminus P)\le T_*$ is invariant under this operation. Thus all low 5s precede all high 4s as well. The cross-component cost is exactly $(1-c)+c=1$ and the internal cost is $L/49$ by §2. This proves sufficiency independently of the upper bound.

For completeness, the indicated assignment of levels is intrinsic. Every high atom is reachable with no descent by using earlier high principals. No low 4 is so reachable, since all 3s occur later. No low 5 is so reachable via a high 4, and the same obstruction propagates to 6 and 7. A path using high principals in rows 1–3 and low principals from row 4 onwards has one descent. Replacing a low principal by any low atom of the same row still gives one descent, by the order of the neighboring principals and the separation of low 4s from high 3s. High atoms can likewise be included by using the high principal sequence through row 4 followed by the low principals from row 5. Hence the two components agree with the actual prefix levels.

## 10. The exact freedom of an even-budget split

For an even budget one may leave the spare atom unused. To use it, fix the component, the letter of weight $w$ and label $a$, and the two positions in the physical interleaving. The following tests give the full real interval of admissible splits for those positions. In the tests on a merged word use (N26), equivalently the unsplit count test (N27) proved below.

**High component.** First move the earlier piece into the later one, removing the earlier position. The resulting word must pass the unsplit test. Let $C_H$ be the best weight among the preceding high letters with labels at most $a$, taken just before the early piece. Use the prefix $P$ ending with that piece. If its weight is $\alpha$ and the later weight is $w-\alpha$, the remaining condition is

$$
 0<\alpha<w,\qquad \alpha\le V(P)-C_H .
$$

Indeed prefixes before the first piece and at or after the second have the same high optimum as in the merged word. Between the two pieces the high optimum is $\max(U_{\rm before},C_H+\alpha)$, since there is no intervening high letter. Moving all mass later weakly reduces that optimum. Thus the merged test is necessary and handles the term $U_{\rm before}$. The low function $V$ is nondecreasing, so the first prefix containing the early piece gives exactly the additional constraint.

**Low component.** Move the later piece into the earlier one. The resulting word must pass the unsplit test. Let $C_L$ be the best weight of a low subsequence strictly after the later piece with labels at least $a$, and $P$ the prefix just before that piece. With later weight $\beta$ and earlier weight $w-\beta$ the remaining condition is

$$
 0<\beta<w,\qquad \beta\le T_*-U(P)-C_L .
$$

Between the two positions the optimum in the remaining low word is the maximum of its value after the later piece and $\beta+C_L$. Moving all mass earlier weakly reduces the suffix optimum. Since $U$ is nondecreasing, the last intervening prefix is decisive. In both tests equality in the weak upper bound is allowed subject to positivity of both pieces.

A split inside a contact leaves the main counts intact. The proof in §11.1 works throughout a partly read block, so every positive division works precisely when the main counts pass the test on the interleaving. For main letters the ratio can matter. For example, take $b=6$, $(t_i)=(1,0,0,1,0,0)$, with the following masses in units of $1/14$.

~~~text
4 1 5 4 5  6  7   1  2 1  2  3 4
5 s 2 2 12 14 14 12-s 2 2 12 14 7
~~~

Here $0<s<12$. Merging the first 1 into the second gives the pure low word followed by the high word. The first piece has $C_H=0$ and $V(P)=5/14$, since the first low main letter has been used. Thus equality is equivalent to $s\le5$. At $s=5$ we have $T=47/14$, $E=51/49$ and ratio $51/4$. At $s=6$ the retention rises to $24/7$ with the same energy, giving $625/51$. The physical label string alone cannot decide equality for this subdivision.

## 11. Counting extremal words

### 11.1. Reducing the prefix test to two counts

Suppose every main letter is unsplit. This includes the case of splitting one contact letter. Let $h,\ell$ count the high and low main letters in a prefix. We claim

$$
 \boxed{\text{(N26) holds throughout}\quad\Longleftrightarrow\quad
 \ell>h\ \text{at every nonempty proper prefix}.} \tag{N27}
$$

Write $U=U(P)$, $V=V(P)$, $B_0=T(L_{\rm w}\setminus P)=T_*-V$ and $D_{\rm tot}=\sum_i d_i=L/7$. For $1\le h\le3$ and $1\le\ell\le3$, respectively,

$$
 \begin{aligned}
 h-\sum_{i\le h}d_i&\le U\le h-\sum_{i<h}d_i,\\
 4-\ell-\sum_{i\ge3+\ell}d_i&\le B_0
              \le4-\ell-\sum_{i>3+\ell}d_i .
 \end{aligned}
$$

Immediately after high main letter $h$, the main masses sum to $h-2\sum_{i<h}d_i-d_h$ and the completed contacts restore $\sum_{i<h}d_i$. Until the next main letter a partial contact can add between zero and $d_h$, by monotonicity and the optimum for the complete contact. The second formula follows by reading the low suffix in reverse and reflecting labels. This argument remains valid with one subdivided contact letter. The empty prefix and the complete word give $U=V$. At $h=0,4$ the high optimum is $0,T_*$ respectively. At $\ell=0,4$ the low suffix optimum is $T_*,0$ respectively.

For $h=\ell\in\{1,2,3\}$ let $I=\{1,\ldots,h\}\cup\{3+h,\ldots,6\}$, a set of four indices. The lower bounds give

$$
 2(U-V)=2(U+B_0-T_*)\ge
 1-\sum_{i\in I}d_i+\sum_{i\notin I}d_i\ge3/7.
$$

For $k\le6$ use $0\le d_i\le1/7$. For $k=7,8$ use $1/7\le d_i\le4/21$. Thus the **undoubled** violation is at least $3/14$. For $\ell<h\le3$ the low suffix can only be larger than at the corresponding equal count, and $h=4,\ell<4$ leaves a nonempty low suffix with $U=T_*$. Equality of counts at 0 or 4 occurs only at the empty or complete word, since each component starts and ends with a main letter.

For $\ell=h+1$ the upper bounds, including the endpoint values, give

$$
 2(V-U)\ge 1-D_{\rm tot}
           +2\left(\sum_{i<h}d_i+\sum_{i>4+h}d_i\right)
 \ge2/7 .
$$

The parentheses include at least one index. For $k\le6$ the sum of the widths outside one such index is at most $5/7$. For $k=7,8$ use $D_{\rm tot}\le20/21$ and at least $1/7$ within the parentheses. The undoubled margin is at least $1/7$. A larger low count only decreases the suffix optimum. This proves (N27), including for an even budget without a main subdivision.

For a check on the factor two take $t=(1,0,0,1,1,1)$ and use the prefix with labels $4,5,4,1$ and numerators $21,6,6,36$ in units of $1/42$. Here $h=\ell=1$, $U=6/7$, $V=9/14$ and $U-V=3/14$. In particular the undoubled violation need not reach $1/3$.

### 11.2. A binomial formula

Count unsplit interleavings for a given allocation. In the high component the first three main positions are $a_1=1$, $a_2=2+2t_1$, $a_3=3+2(t_1+t_2)$. In the low component the second and third are $b_2=2+2t_4$, $b_3=3+2(t_4+t_5)$, and its last letter is its fourth main letter at $v=4+2(t_4+t_5+t_6)$.

By (N27) the first high main letter must follow the second low one, the second high must follow the third low, and the third high must follow the entire low word. These requirements suffice, since only a high main letter can decrease the count difference and the fourth high main letter ends the word. Let $j$ low letters have appeared just before the second high main letter. Thus $b_3\le j\le v$. Start with the forced $b_2$ low letters. Interleave $a_2-1$ high letters with the next $j-b_2$ low letters and then place the second high main letter. Interleave $2t_2$ further high letters with all remaining low letters. The rest is forced. Therefore the number is

$$
 \begin{aligned}
 \mathcal N(t)
 &=\sum_{j=b_3}^{v}
    \binom{a_2+j-b_2-1}{1+2t_1}
    \binom{2t_2+v-j}{2t_2}\\
 &=\sum_{x=0}^{1+2t_6}
    \binom{2+2t_1+2t_5+x}{1+2t_1}
    \binom{1+2t_2+2t_6-x}{2t_2}.
 \end{aligned}
$$

Here $x=j-b_3$. Contacts 3 and 4 occur in forced portions, which explains why their counts drop out of the second expression.

Different choices cannot represent the same expanded label string. Indeed with $t_0=t_7=0$,

$$
 c_i=1+\mathbf1_{\{i=4\}}+t_{i-1}+t_i .
$$

Recover the allocation successively from the left. All labels other than 4 specify their own component. Every low 4 precedes the first 3 by §9.2, whereas every high 4 follows the high main 3. Thus the assignment of the 4s and the whole interleaving can be recovered, and the weights are determined.

### 11.3. Counts, reflection and ties

Sum over the balanced allocations. The ordinary count distinguishes a word from its reflected word whenever the two differ. Reflection reverses physical order **and** replaces $i$ by $8-i$, carrying the weights with their letters. The fixed words and the optional orbit count are included separately. A nonfixed orbit contains two words, so the orbit count is half the sum of the ordinary count and the fixed count.

| Odd $b$ | Allocations | Expanded words | Fixed by reflection | Orbits |
|---:|---:|---:|---:|---:|
| 7 | 20 | 1,106 | 0 | 553 |
| 9 | 15 | 2,062 | 62 | 1,062 |
| 11 | 6 | 1,904 | 0 | 952 |
| 13 | 1 | 662 | 42 | 352 |
| 15 | 6 | 9,570 | 0 | 4,785 |
| 17 | 15 | 62,214 | 354 | 31,284 |
| Total | 63 | 77,518 | 458 | 38,988 |

Appendix A also counts the shuffles by a lattice recurrence. Remove the forced first low main letter and final high main letter. The remaining high word consists of three blocks starting with a main letter, the remaining low word of three blocks ending with one. At each lattice point allow the sum of the two incoming counts exactly when the number of completed low blocks is at least the number of started high blocks. This is (N27) with the first low letter already accounted for. The initial point has count one. Appendix C checks the binomial formula against the weighted prefix test and counts the reflection-fixed words. For $k=2$ the unsplit count is 337, which agrees with [S, §14.2] at the adjoining budget. At $b=6$ this counts only the unsplit family.

We count expanded words, excluding actual coordinate choices. To reconstruct tied configurations, partition an expanded word into consecutive strictly increasing label blocks and assign a single position to each block in increasing order of blocks. These and only these groupings re-expand to the specified word after the within-label merger of §1.1. Tying a descent can change the outcome. In the second example of §2 tie positions 4 and 5. On re-expansion $T=24/7$, $E=51/49$ and $R^2/E=625/51<13$. Arbitrary ties must therefore be tested in their canonical expanded order.

This proves Theorem 2, including the continuous choice described by §10 for even budgets.

## 12. Reference editions and reproducibility

The following English research manuscripts are identified by title, edition and SHA-256 of the entire Markdown file. All three are the audited editions dated 24 December 2026. Their status as working papers is unchanged. The references specify the conventions and comparisons used here.

* **[F]** *Sharp constants for ordered trimming with a finite budget of labelled atoms*. Sections 1.1–1.2 and 2 give the problem, the allocation and the word model. At $n=7$, [F, (F2)] has $N_0=8$, its allocation total is our $k$, its $A$ is $L/2$, and its correction vanishes. Thus its general lower bound is the value in (N2). The large-budget hypothesis of [F, (F3)] does not cover the present upper bound.
  SHA-256 `b9332dd7d71b0d76b5aba29bd227fa053c2389e50d7ea109e66078f361e9f131`.
* **[G]** *Sharp ordered trimming at every finite atom budget and a six-variable reduction for prescribed label sizes*. See Theorem 1, (G2), and §§2, 3.1 for the odd allocation, the construction and the residual notation. The expression $4C_{7,7+b}-49$ agrees with the formal substitution of seven labels in (G2). The hypothesis of that theorem restricts its use to $n\ge20$.
  SHA-256 `a035a29a664d4454727a618f675cdff1b81184312154ff2a12f409461d988981`.
* **[S]** *Sharp ordered trimming with five extra atoms and the classification of odd extremal words*. See Theorems 1 and 3, §§2–3 and §14.2. Its value for seven labels at $b=5$ is $51/4$. At $b=6$ the same value allows a further subdivision subject to §10.
  SHA-256 `77b5cde586afb5de93bf6cd5611be1c6ca2c9d2172652d4ebdb992be151c729a`.

### Scope of the calculations

Each Python block below runs on its own with the standard library, with assertions enabled. The reported runs used Python 3.13.15 with `-I -B -S`. Save or supply just the contents of the chosen block to a fresh interpreter. The mathematical comparisons use integers or exact rational arithmetic.

* The algebra in §§6–8 establishes a degree bound and a finite list of signs sufficient for the entire continuous domain. Appendix A certifies these signs. Appendix B verifies them independently from the unsimplified inequalities by direct polynomial multiplication.
* The unsplit word counts are finite combinatorial evaluations of §11. Appendix A uses the lattice recurrence. Appendix C uses the binomial expression and a separate enumeration from the weighted prefix test.
* The split samples in Appendix C and the local tests in Appendix D are supplementary. The arguments for arbitrary positive real masses, including all real split ratios, are the proofs in the text. No grid of masses supplies a compactness or continuity step.

## Appendix A. Exact certificate and lattice count

The coefficient routine constructs the Lagrange basis on $0,\ldots,n$ in ascending powers. Degrees five and four suffice by §§6 and 8.4. All of the finite evaluation points in §6 lie on the indicated polynomial piece after substitution. The leading coefficient checks its right endpoint. For (N18), `c` is $g_*/5$ and `y` is $Y/5$. In the second loop `k` is the central count and `w` is $K_{2z}$. In the last loop `k` returns to the total allocation.

The source between the following fences contains 91 LF-terminated lines, 2,387 ASCII bytes including the last LF. Its SHA-256 is `02bc575fac090125e9a8d3636dadc607a3992b2ed65757b0ccf5f1e15a8574ec`.

~~~python
from fractions import Fraction as F
from itertools import combinations, accumulate
from collections import Counter

def g(t):
    return F(2*t,t+1)

def G(m,t):
    if not m:
        assert not t
        return 0
    q,r=divmod(t,m)
    return (m-r)*g(q)+r*g(q+1)

def K(b):
    return 49+G(6,(b-1)//2)

def coeff(f,n):
    y=[F(0)]*(n+1)
    for i in range(n+1):
        u=[F(f(F(i)))]
        for j in range(n+1):
            if i!=j:
                u=[(v-j*w)/(i-j) for v,w in zip([0]+u,u+[0])]
        y=[a+b for a,b in zip(y,u)]
    return y

def U(T,t):
    x=min((T-1)/2,[1,F(41,50),F(19,25)][t])
    return 2*T*((1-x)**2+x*x*t/(T*(1+t)-t))

def gap(T,b):
    q,r=divmod(b,12)
    H=((12-r)*U(T,q)+r*U(T,q+1))/2
    Y=4*T*(7-T-4*T*(7-T)**2/K(b))-H
    return Y*(2*T-1)*(3*T-2)/T

assert __debug__
tests=[]
for b,z in enumerate([2940]*2+[2900]*2+[2860]*2+[2812]+[2880]*4+[2860]*2,6):
    v=F(z,1000)
    p=[F(1),F(63,25),F(66,25),v]
    for l,r in zip(p,p[1:]):
        tests+=coeff(lambda x:(1+x)**5*gap((l+r*x)/(1+x),b),5)
    assert 4*(7-v)**2<K(b)*(F(13,10) if b<=12 else F(247,200))
    if b<=12:
        c=g((b+2)//2)/5
        y=F(6,5)*(K(b)-G(5,b//2))-49-c
        assert y>0 and y*y>196*c
print(len(tests),min(tests))
assert min(tests)>0

def poly(x):
    D=4+(4*k-2)*x
    P=(w-49-A-B)*D**2+2*(7*a-A+B)*D-(a*a+A+B)
    return P*(1+k*x)*(1+k+k*(k-1)*x)-2*k*((D+1)*(1+(k-1)*x)+2*x)**2

cnt=Counter()
tests=[]
for z in range(3,10):
    w=K(2*z)
    for j in range(4,7):
        a=2*j-7
        for l in range(z+1):
            for r in range(z-l+1 if j<6 else 1):
                A,B=G(j-1,l),G(6-j,r)
                k=z-l-r
                if 49+A+B+g(k)<=w:
                    continue
                y=coeff(poly,4 if k else 0)
                assert y[0]>0 and min(y)>=0
                cnt[k]+=1
                tests+=y
print(sorted(cnt.items()),len(tests),min(x for x in tests if x))

def count(t):
    u=[]
    v=[]
    for i in range(3):
        u+=[1]+[0]*(2*t[i])
        v+=[0]*(2*t[i+3])+[1]
    d=[0]*(len(v)+1)
    for i,x in enumerate(accumulate(u,initial=0)):
        for j,y in enumerate(accumulate(v,initial=0)):
            d[j]=int(i+j==0)+(d[j]+(d[j-1] if j else 0))*(y>=x)
    return d[-1]

for k in range(3,9):
    q,r=divmod(k,6)
    print(2*k+1,sum(count([q+(i in S) for i in range(6)])
                     for S in combinations(range(6),r)))
~~~

Output

~~~text
234 431801643/4140625000
[(0, 28), (1, 50), (2, 37), (3, 8)] 503 16/3
7 1106
9 2062
11 1904
13 662
15 9570
17 62214
~~~

## Appendix B. Direct coefficient expansion

This implementation computes $G$ by enumerating compositions. In §6 it stores the coefficients of the homogenized factors in ascending order and convolves them. In §8 it starts with the difference between $K_b$ and the squared Cauchy–Schwarz bound. In particular it constructs $Q_k$ as $(1+ks)^2/g(k)-s(1+ks)$. The extra evaluations in the code check the correspondence of these expansions to the original rational functions.

The enumeration includes 14,931 choices of a six-entry allocation and a majority size $j$. Of these, 897 have $S>L$. Grouping by $(z,j,l,r,k)$ and applying the necessary test using $A,B'$ gives the 123 cases of §8.4. The printed sign test for the concentrated edge is $Y^2-980g_*$. Its minimum is $1201/49$. An upper rational approximation to the one square root in (N18) gives an additional lower bound on the strict gap.

~~~python
from fractions import Fraction as Q
from collections import Counter

from functools import lru_cache
def g(t): return Q(2*t,1+t)
@lru_cache(None)
def comps(n,k):
    if n==0:return ((),) if k==0 else ()
    return tuple((x,)+tail for x in range(k+1) for tail in comps(n-1,k-x))
@lru_cache(None)
def alloc(n,k):
    arr=[(sum(map(g,x),Q(0)),x) for x in comps(n,k)]
    m=max(r[0] for r in arr)
    opt=[x for e,x in arr if e==m]
    assert all(max(x,default=0)-min(x,default=0)<=1 for x in opt)
    return m,opt
def G(n,k):return alloc(n,k)[0]
def goal(b):return 49+G(6,(b-1)//2)

# Homogeneous linear factors are stored by increasing degree in the second indeterminate.
def times(*terms):
    res=[Q(1)]
    for seq in terms:
        if isinstance(seq,(int,Q)): seq=[Q(seq)]
        v=[Q(0)]*(len(res)+len(seq)-1)
        for i,x in enumerate(seq):
            for j,y in enumerate(res):v[i+j]+=x*y
        res=v
    return res
def plus(*terms):
    U=[Q(0)]*max(map(len,terms))
    for t in terms:
        for i,y in enumerate(t):U[i]+=y
    return U
def minus(a,b):return plus(a,times(-1,b))
def evalat(a,x):
    y=0
    for k in a[::-1]:y=k+x*y
    return y
def rel_n13(b,T):
    t0=(T-1)/2
    q,r=divmod(b,12)
    h=0
    for i in range(12):
        t=q+(i<r)
        X=min(t0,[1,Q(41,50),Q(19,25)][t])
        h+=T*((1-X)**2+X*X*t/(T+(T-1)*t))
    return (4*T*(7-T-4*T*(7-T)**2/goal(b))-h)*(2*T-1)*(3*T-2)/T
def cert_n13(b,l,r):
    W=[1,1]
    A=[l,r]
    C=minus(times(7,W),A)
    d=minus(times(2,A),W)
    f=minus(times(3,A),times(2,W))
    prod=times(d,f)
    ans=times(minus(times(4,C,W,W),times(Q(16)/goal(b),A,C,C)),prod)
    q,rem=divmod(b,12)
    for j,nj in Counter(q+int(i<rem) for i in range(12)).items():
        cut=[1,Q(41,50),Q(19,25)][j]
        assert r<=2*cut+1 or l>=2*cut+1
        h=[min(cut,(t-1)/2) for t in A]
        k=minus(W,h)
        ans=minus(ans,times(nj,W,k,k,prod))
        if j:ans=minus(ans,times(nj*j,h,h,W,W,(f if j==1 else d)))
    assert len(ans)==6 and min(ans)>0
    for x in [Q(0),Q(1,8),Q(7,15),Q(2,3),Q(1),Q(6),Q(119)]:
        assert evalat(ans,x)==rel_n13(b,(l+r*x)/(1+x))*(1+x)**5
    assert ans[-1]==rel_n13(b,r)
    return ans
def all_n13():
    result=[]
    for b,top in zip(range(6,19),[2940,2940,2900,2900,2860,2860,2812,2880,2880,2880,2880,2860,2860]):
        high=Q(top,1000)
        endpoints=[Q(1),Q(63,25),Q(66,25),high]
        local=[(v,b,part,i) for part,(a,c) in enumerate(zip(endpoints,endpoints[1:])) for i,v in enumerate(cert_n13(b,a,c))]
        result+=local
        cap=Q(13,10) if b<=12 else Q(247,200)
        d=cap-4*(7-high)**2/goal(b)
        assert d>0
        print("b",b,"min coeff",min(local)[0],"gap to E ceiling",d)
    print("total",len(result),"minimum",str(min(result)[0]),min(result)[1:])
def verify_n18():
    for b in range(6,13):
        c=g(1+b//2)
        base=goal(b)-G(5,b//2)
        R=6*base-245-c
        assert R>0 and R*R>980*c
        # Bound the square root from above on a rational grid.
        import math
        q=Q(1+math.isqrt(c.numerator*10**12//(5*c.denominator)),10**6)
        assert q*q>c/5
        gap=base-Q(5,6)*(7+q)**2
        print("b",b,"sign test",R*R-980*c,"strict gap >",gap.numerator*1000000//gap.denominator,"/1000000")
        assert gap>0
    assert (Q(7)+Q(1,5))**2/(1+Q(1,5))+6 < 51

def central(K,j,lcap,rcap,k):
    d=[4,4*k-2] if k else [4]
    a=2*j-7
    p=plus(d,[1])
    m=minus(d,[1])
    y=minus(times(7,d),[a])
    rem=plus(times(K,d,d),times(-1,y,y),times(-lcap,p,p),times(-rcap,m,m))
    if k:
        w=[1,k]
        r=[0,1]
        e=minus(times(1/g(k),w,w),times(w,r))
        linear=plus(times(p,minus(w,r)),times(2,r))
        out=times(2*k,minus(times(rem,e),times(linear,linear)))
    else:out=rem
    assert len(out)==(5 if k else 1)
    assert out[0]>0 and min(out)>=0,(K,j,lcap,rcap,k,out)
    for s in [Q(0),Q(5,71),Q(1,3),Q(13),Q(103,23),Q(1111,7)]:
        lm=Q(1,4+(4*k-2)*s) if k else Q(1,4)
        baseline=K-(7-(2*j-7)*lm)**2-lcap*(1+lm)**2-rcap*(1-lm)**2
        rv=baseline/(lm*lm)
        if k:
            X=1+k*s
            dd=X-s
            e0=X**2/g(k)-s*X
            cp=((1+lm)*dd+2*lm*s)**2/e0
            rv=(baseline-cp)*2*k*e0/lm**2
        assert rv==evalat(out,s)
    return out
def all_central():
    compressed=set()
    raw=0
    coeff=[]
    nontrivial=0
    for z in range(3,10):
        K=goal(2*z)
        num=0
        for v in comps(6,z):
            for j in [4,5,6]:
                l,k,r=v[:j-1],v[j-1],v[j:]
                A=G(len(l),sum(l))
                B=G(len(r),sum(r))
                raw+=1
                S=sum(map(g,v))
                if 49+A+B+g(k)<=K:
                    assert 49+S<=K
                    continue
                if 49+S>K:
                    nontrivial+=1
                    assert sum(map(g,l))<=A and sum(map(g,r))<=B
                idx=(z,j,sum(l),sum(r),k)
                if idx in compressed:continue
                compressed.add(idx)
                num+=1
                co=central(K,j,A,B,k)
                coeff.extend((c,idx,i) for i,c in enumerate(co))
        print("z",z,"cases",num)
    print("allocations with j",raw,"S>L",nontrivial)
    print("grouped cases",len(compressed),sorted(Counter(idx[-1] for idx in compressed).items()))
    print('coeffs',len(coeff),'zero',sum(not c for c,_,_ in coeff),'positive',sum(c>0 for c,_,_ in coeff))
    print("least positive",min(c for c,_,_ in coeff if c>0))
    print("least constant",min(c for c,_,j in coeff if j==0))

assert __debug__
all_n13()
verify_n18()
all_central()
~~~

Output

~~~text
b 6 min coeff 432374019/1328125000 gap to E ceiling 457/63750
b 7 min coeff 12/13 gap to E ceiling 1041/32500
b 8 min coeff 68206/203125 gap to E ceiling 9/1300
b 9 min coeff 60/53 gap to E ceiling 83/2650
b 10 min coeff 431801643/4140625000 gap to E ceiling 427/66250
b 11 min coeff 4/3 gap to E ceiling 19/625
b 12 min coeff 25588073419/183105468750 gap to E ceiling 37/46875
b 13 min coeff 84/55 gap to E ceiling 137/275000
b 14 min coeff 84/55 gap to E ceiling 137/275000
b 15 min coeff 132/83 gap to E ceiling 3293/415000
b 16 min coeff 8834624/9765625 gap to E ceiling 3293/415000
b 17 min coeff 276/167 gap to E ceiling 2849/835000
b 18 min coeff 4561263477/6523437500 gap to E ceiling 2849/835000
total 234 minimum 431801643/4140625000 (10, 2, 5)
b 6 sign test 3649/25 strict gap > 300329 /1000000
b 7 sign test 16969/25 strict gap > 1300329 /1000000
b 8 sign test 676/9 strict gap > 153126 /1000000
b 9 sign test 5464/9 strict gap > 1153126 /1000000
b 10 sign test 1201/49 strict gap > 49639 /1000000
b 11 sign test 27241/49 strict gap > 1049639 /1000000
b 12 sign test 5321/16 strict gap > 639573 /1000000
z 3 cases 20
z 4 cases 22
z 5 cases 21
z 6 cases 17
z 7 cases 8
z 8 cases 15
z 9 cases 20
allocations with j 14931 S>L 897
grouped cases 123 [(0, 28), (1, 50), (2, 37), (3, 8)]
coeffs 503 zero 115 positive 388
least positive 16/3
least constant 6
~~~

## Appendix C. Physical words and subdivision tests

For each of the 78 balanced allocations with $2\le k\le8$, use mass units of $1/42$. The dynamic program `keep` retains the best subsequence ending at each label. The function `energy` accumulates the cost of earlier letters of the next label. The path calculation minimizes descents from both ends separately. The sum of the two minima at an atom equals $J$ exactly when the atom is good.

The enumeration extends a prefix when its actual two component weights pass (N26). Every complete interleaving so obtained is tested for the physical retention, energy, minimum descent count, goodness of each atom, recovery of the levels and absence of duplicate label strings for its $k$. The binomial count is checked for every allocation separately. The $k=2$ control is printed first. The first seven output rows give $k$, number of words, fixed words and reflection orbits. The next row gives the number of allocations, prefix grid points including corners and complete unsplit words.

The last row counts 1,320 possible letters to split, including 624 main letters, 44,544 choices of positive parts in units of $1/84$, and 419,760 comparisons at intermediate prefixes. For each split the last count ranges over all possible amounts of the other component read while the parts are separated. Prefixes outside this interval are covered by the merged word. The code checks the local inequalities of §10 at those states, including states that need not occur in a successful shuffle. It does not enumerate every subdivided physical word.

~~~python
from fractions import Fraction as Q
from itertools import combinations, accumulate
from math import comb

assert __debug__

def keep(word):
    # Best ending weight by label, with the empty subsequence available.
    a = [0]*8
    for i,w in word:
        a[i] = max(a[:i+1])+w
    return max(a)

def energy(word):
    earlier = [0]*9
    e = 0
    for i,w in word:
        e += earlier[i+1]*w
        earlier[i] += w
    return e

def paths(word):
    rows = [[] for _ in range(8)]
    for x,(i,w) in enumerate(word):
        rows[i].append(x)
    f = [0]*len(word)
    r = [0]*len(word)
    for i in range(2,8):
        for x in rows[i]:
            f[x] = min(f[y]+(y>x) for y in rows[i-1])
    for i in range(6,0,-1):
        for x in rows[i]:
            r[x] = min(r[y]+(x>y) for y in rows[i+1])
    J = min(f[x] for x in rows[7])
    return J, f, all(a+b==J for a,b in zip(f,r))

def example(labels,weights,D,T,E,J):
    assert len(labels)==len(weights)
    w = list(zip(map(int,labels),weights))
    assert all(sum(x for i,x in w if i==j)==D for j in range(1,8))
    assert min(weights)>0 and keep(w)==D*T and energy(w)==D*D*E
    assert paths(w)[0]==J
    return (7-T)**2/E

assert example("456767121234",[7,14,12,2,2,12,12,2,2,12,14,7],
               14,Q(47,14),Q(51,49),1)==Q(51,4)
assert example("45676712123234",[3,7,6,1,1,6,6,1,1,5,1,1,6,4],
               7,Q(23,7),Q(52,49),1)==13
assert example("45667712123234",[3,7,6,1,1,6,6,1,1,5,1,1,6,4],
               7,Q(24,7),Q(51,49),1)==Q(625,51)
assert example("12345671234",[1,1,1,500,1000,1000,1000,999,999,999,500],
               1000,Q(3503,1000),Q(500749,500000),0)==Q(12229009,1001498)
assert example("45671234",[499,999,999,999,999,999,999,500],
               999,Q(3497,999),Q(1),1)==Q(12222016,998001)
assert example("567345123",[1,3,3,2,3,2,3,3,1],
               3,Q(7,3),Q(2),2)==Q(98,9)
for s in range(1,12):
    T = Q(47+max(s-5,0),14)
    ratio = example("4154567121234",[5,s,2,2,12,14,14,12-s,2,2,12,14,7],
                    14,T,Q(51,49),1)
    assert (ratio==Q(51,4))==(s<=5)

def components(t):
    # Units of 1/42. A main position is marked by 1.
    d = [12*r//(1+r) for r in t]
    c = 21+(sum(d[:3])-sum(d[3:]))//2
    def build(start,budget):
        word,flags = [],[]
        for offset,w in enumerate(budget):
            i = start+offset
            left = d[i-2] if offset else 0
            right = d[i-1] if offset<3 else 0
            main = w-left-right
            assert main >= (9 if i==4 else 26)
            word.append((i,main))
            flags.append(1)
            if right:
                r = t[i-1]
                assert right%r==0
                word.extend([(i+1,right//r),(i,right//r)]*r)
                flags.extend([0,0]*r)
        return word,list(accumulate(flags,initial=0))
    H,h = build(1,[42,42,42,c])
    L,l = build(4,[42-c,42,42,42])
    assert all(sum(w for i,w in H+L if i==j)==42 for j in range(1,8))
    return H,h,L,l,147-sum(d)//2,1764+6*sum(d)

def binomial(t):
    a,b,_,_,c,d = t
    return sum(comb(2+2*a+2*c+x,1+2*a)*comb(1+2*b+2*d-x,2*b)
               for x in range(2+2*d))

def enumerate_words(t,seen):
    H,h,L,l,T,E = components(t)
    u,v = len(H),len(L)
    U = [keep(H[:i]) for i in range(u+1)]
    V = [T-keep(L[j:]) for j in range(v+1)]
    assert U[-1]==T and V[0]==0
    for i in range(u+1):
        for j in range(v+1):
            if i+j in (0,u+v):
                continue
            assert (U[i]<=V[j])==(l[j]>h[i])
            if h[i]==l[j]:
                assert U[i]-V[j]>=9
            if l[j]==h[i]+1:
                assert V[j]-U[i]>=6
    def visit(i,j,word,levels):
        if U[i]>V[j]:
            return 0,0
        if i+j==u+v:
            assert keep(word)==T and energy(word)==E
            assert paths(word)==(1,levels,True)
            labels = tuple(a for a,w in word)
            assert labels not in seen
            seen.add(labels)
            rev = [(8-a,w) for a,w in word[::-1]]
            return 1,int(word==rev)
        n = f = 0
        if i<u:
            a,b = visit(i+1,j,word+[H[i]],levels+[0])
            n += a
            f += b
        if j<v:
            a,b = visit(i,j+1,word+[L[j]],levels+[1])
            n += a
            f += b
        return n,f
    n,f = visit(0,0,[],[])
    assert n==binomial(t)
    return n,f,(u+1)*(v+1)

def split_checks(t):
    H,h,L,l,T,_ = components(t)
    H = [(a,2*w) for a,w in H]
    L = [(a,2*w) for a,w in L]
    T *= 2
    U = [keep(H[:i]) for i in range(len(H)+1)]
    V = [T-keep(L[j:]) for j in range(len(L)+1)]
    sites = mains = ratios = states = 0
    for i,(a,w) in enumerate(H):
        C = keep([(b,m) for b,m in H[:i] if b<=a])
        sites += 1
        mains += h[i+1]-h[i]
        for z in range(1,w):
            early = keep(H[:i]+[(a,z)])
            assert keep(H[:i]+[(a,z),(a,w-z)])==U[i+1]
            ratios += 1
            for j,v in enumerate(V):
                states += 1
                assert (early<=v)==(U[i]<=v and z<=v-C)
                if h[i+1]==h[i]:
                    assert (early<=v)==(l[j]>h[i])
    for j,(a,w) in enumerate(L):
        C = keep([(b,m) for b,m in L[j+1:] if b>=a])
        sites += 1
        mains += l[j+1]-l[j]
        for z in range(1,w):
            late = T-keep([(a,z)]+L[j+1:])
            assert T-keep([(a,w-z),(a,z)]+L[j+1:])==V[j]
            ratios += 1
            for i,u in enumerate(U):
                states += 1
                assert (u<=late)==(u<=V[j+1] and z<=T-u-C)
                if l[j+1]==l[j]:
                    assert (u<=late)==(l[j]>h[i])
    return sites,mains,ratios,states

splits = [0]*4
grids = words = allocations = 0
for k in range(2,9):
    seen = set()
    n = f = 0
    q,r = divmod(k,6)
    for S in combinations(range(6),r):
        t = tuple(q+(j in S) for j in range(6))
        a,b,grid = enumerate_words(t,seen)
        splits = [x+y for x,y in zip(splits,split_checks(t))]
        allocations += 1
        grids += grid
        n += a
        f += b
    assert n==len(seen)
    words += n
    print(k,n,f,(n+f)//2)
print(allocations,grids,words)
print(*splits)
~~~

Output

~~~text
2 337 23 180
3 1106 0 553
4 2062 62 1062
5 1904 0 952
6 662 42 352
7 9570 0 4785
8 62214 354 31284
78 7230 77855
1320 624 44544 419760
~~~

## Appendix D. Two local checks

For the circular estimate, take every ordered list of at most four positive integer lengths with sum $M=1,\ldots,5$ and every nonnegative integer gap vector of the same size with sum $0\le Z\le3M$. Lengths in the model are these integers divided by $M$. The computation starts at the actual circular endpoints and checks (N8) and the counts on reflection. It then minimizes the integral of $\phi-1/2$ over a receiver of mass one with density at most one, by filling the lowest available heights of the ramps. This is a continuous minimization for each fixed sampled configuration, since transferring density from a higher value to a lower available value decreases the integral. Both axes are scaled by $M^2$ and the routine returns twice the scaled integral. On a height band starting at $u$ with $a$ active slopes, the lowest portion of length $v$ costs $2uv+v^2/a$ in these units. The calculation tests the two directions and the paired count estimate on 24,810 configurations.

For the local equality in (N15), use binary words of lengths 2 through 8 beginning with the right label and ending with the left one. All letters participate. Assign each weight independently from 1 through 3 for lengths at most 7 and from 1 through 2 for length 8. Evaluate every cut, and compare equality with the number and masses of the maximal constant-label blocks. There are 100,363 inputs. The last output line gives the input count and the equality counts by smaller participant count.

~~~python
from fractions import Fraction as Q
from collections import Counter
from functools import lru_cache
from itertools import accumulate, product

assert __debug__
@lru_cache(None)
def comps(n,k):
    if n==0:return ((),) if k==0 else ()
    return tuple((x,)+tail for x in range(k+1) for tail in comps(n-1,k-x))


# scale the horizontal and vertical axes by M^2. The desired measure of the receiver is M^2.
@lru_cache(None)
def ut(M,Z,t):
    T=Q(M+Z,M)
    ell=Q(t,T+(T-1)*t)
    r=min((T-1)/2,1/(1+ell))
    return 2*T*((1-r)**2+ell*r*r)
def rampmin(segments,area):
    weights=Counter()
    for st,en in segments:
        weights[st]+=1
        weights[en]-=1
    active=0
    cost2=0
    prev=min(weights)
    for x in sorted(weights):
        dw=x-prev
        if active and area<=dw*active:
            return cost2+2*prev*area+Q(area**2,active)
        area-=dw*active
        cost2+=active*dw*(x+prev)
        active+=weights[x]
        prev=x
    raise AssertionError
def circle(a,z):
    M,Z,c=sum(a),sum(z),len(a)
    D=M+Z
    # coordinates modulo the circumference, independently integrate the lower rearrangement
    X=list(accumulate(v+w for v,w in zip(a,z)))
    ends=[x-w for x,w in zip(X,z)]
    v,cc=[],[]
    for j,E in enumerate(ends):
        twice=sum(u*(u+2*((E-e)%D)) for u,e in zip(a,ends))-M*M
        assert twice>=0 and not twice%2
        v.append(twice//2)
        m,calc=0,0
        for i in range(1,c):
            m+=a[(j+i)%c]
            calc+=m*z[(j+i)%c]
        assert calc==v[-1]
        raw=a[j+1:]+a[:j+1]
        left=sum(2*x<M for x in accumulate(raw))
        right=sum(2*x<M for x in accumulate(raw[::-1]))
        assert left+right==c-1-int(any(2*x==M for x in accumulate(raw)))
        cc.append((left,right))
    ramps=[(v[j],v[j]+M*(z[j]+a[(j+1)%c])) for j in range(c)]
    assert all(ramps[j][1]-v[(j+1)%c]==D*a[(j+1)%c] for j in range(c))
    min2=rampmin(ramps,M*M)
    Y=2*Q(D,M)*(1-Q(min2,M**4))
    limit=sum(w*ut(M,Z,t[1]) for w,t in zip(z,cc))/Z if Z else ut(M,Z,0)
    assert Y<=limit,(a,z,Y,limit)
    return Y,limit,cc
def checkcircle(maxM):
    results=Counter()
    for M in range(1,maxM+1):
        for c in range(1,min(4,M)+1):
            for a0 in comps(c,M-c):
                a=tuple(x+1 for x in a0)
                for Z in range(3*M+1):
                    for z in comps(c,Z):
                        y,h,C=circle(a,z)
                        # after reflection the gap immediately before the old atom follows it
                        zr=(z[-1],)+z[:-1]
                        t,b,W=circle(a[::-1],zr[::-1])
                        assert all(W[(c-2-i)%c]==(C[i][1],C[i][0]) for i in range(c))
                        assert y+t<=h+b<=ut(M,Z,(c-1)//2)+ut(M,Z,c//2)
                        results["both"]+=1
                        results["ramp"]+=2*c
                        results["half"]+=sum(i+j<c-1 for i,j in C)
                        results["h=0"]+=Z==0
                        results["equality-one"]+=int(t==b)+int(y==h)
                        results["gaps>=2"]+=sum(v>0 for v in z)>=2
    print(sorted(results.items()))


def contacts():
    counts=Counter()
    tested=0
    for n in range(2,9):
        for mid in product([0,1],repeat=n-2):
            # 1 denotes the right label. Every letter participates.
            letters=(1,)+mid+(0,)
            t=min(letters.count(1),letters.count(0))
            for masses in product(range(1,4 if n<8 else 3),repeat=n):
                total_left=sum(m for i,m in zip(letters,masses) if not i)
                cost=right=0
                d=left=total_left
                runs=[]
                last=None
                for i,m in zip(letters,masses):
                    if i:
                        right+=m
                    else:
                        cost+=right*m
                        left-=m
                    d=min(d,right+left)
                    if last!=i:
                        runs.append(0)
                    runs[-1]+=m
                    last=i
                diff=2*t*cost-(t+1)*d*d
                assert diff>=0
                assert (diff==0)==(len(runs)==2*t and min(runs)==max(runs))
                tested+=1
                if diff==0:
                    counts[t]+=1
    print(tested,sorted(counts.items()))

checkcircle(5)
contacts()
~~~

Output

~~~text
[('both', 24810), ('equality-one', 222), ('gaps>=2', 23802), ('h=0', 30), ('half', 10248), ('ramp', 181398)]
100363 [(1, 11), (2, 37), (3, 27), (4, 2)]
~~~

## Status and limits

The conclusions here concern seven labels and $6\le b\le18$ under the finite positive-support, closed-cut and strict-inversion conventions of §1. The other budgets and label counts mentioned for comparison retain the scope of their respective sources. The two small counterexamples in §§3–4 concern intermediate statements.

**Research in progress.** The upper-bound argument received an independent written mathematical check. The equality argument received a separate independent written check conditional on the structural and equality conclusions proved in §§7–8. The full English manuscript has passed an independent mathematical audit. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been assessed.
