# Sharp ordered trimming for five labels with eight through twelve excess atoms

*Extension 5 · English research note · Work in progress · 25 December 2026*

**Verification status.** The mathematics, including the corrected argument for (F10), passed independent written review. The full integer certificate was reproduced and a second implementation checked every order profile. The complete English text and all seven source blocks in Appendices A–G passed independent review. This draft is unpublished and has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

Five probability laws on the line are to be trimmed into successive closed intervals. We bound the square of the least mass deleted by a constant times the sum of the four strict adjacent inversion probabilities. For total budgets of 13, 14, 15, 16 and 17 labelled atoms, the sharp constants are $7,29/4,29/4,22/3,22/3$. Three explicit words attain the bounds. The upper bound uses a circle inequality for every admissible circumference, directional derivatives along one or more choices of atoms, and the lattice of maximum retained sets. A chain of ties determines all the linear equations at an extremum. Off-chain ties still enter the directional derivatives. Exact integer elimination on the resulting spaces covers arbitrary real masses. We include the two full computations, the checks on smaller examples, and the limits of the reproducibility claims.

## 1. Statement and conventions

Let $X_1,\ldots,X_5$ be independent real random variables with finitely supported probability laws $P_1,\ldots,P_5$. Combine masses at a common point in a single law and discard zero masses. A point used by several labels counts once per label. Allow at most $N=5+b$ positive labelled atoms, with integer $b\ge0$. Write
$$
\begin{aligned}
 T&=\max_{-\infty=t_0\le t_1\le\cdots\le t_5=+\infty}
       \sum_{i=1}^5P_i([t_{i-1},t_i]\cap\mathbb R),&
 R&=5-T,\\
 E_i&=\Pr(X_i>X_{i+1}),&
 E&=\sum_{i=1}^4E_i,\\
 C_{5,N}&=\sup\left\{\frac{R^2}{E}\ \middle|\ E>0,\quad
             \sum_{i=1}^5\#\operatorname{supp}P_i\le N\right\}.
\end{aligned}
$$
A repeated finite cut may retain a singleton. An interval with equal infinite endpoints contains no real point. There is no comparison from row 5 to row 1.

**Theorem.** For the five indicated budgets,
$$
\boxed{C_{5,13}=7,\qquad C_{5,14}=C_{5,15}=\frac{29}{4},
\qquad C_{5,16}=C_{5,17}=\frac{22}{3}.}
$$
All five suprema are attained at distinct positions with positive rational masses. The budget is an upper bound, so a single witness may serve two budgets.

To compare with the odd-label allocation rule of [1, §1.2], put
$$
 g(t)=\frac{2t}{t+1}\quad(t\in\mathbb Z_{\ge0}),\qquad
 S(k)=\sum_{j=0}^3g\left(\left\lfloor\frac{k+j}{4}\right\rfloor\right),
 \qquad k=\left\lfloor\frac{b-1}{2}\right\rfloor .
$$
The prediction is $(25+S(k))/4$ for $b\ge1$. At $b=6$, [1, Theorem 1] gives $34/5$, strictly above $27/4$. At $b=7$ it gives $7$, the base case here. Thus the rule holds throughout $7\le b\le12$. This argument makes no extension to $b\ge13$ and gives no classification of all equality cases in the five new budgets.

| Excess $b$ | Budget $N$ | $k$ | $S(k)$ | Sharp constant | Atoms in the witness |
|---:|---:|---:|---:|---:|---:|
| 8 | 13 | 3 | $3$ | $7$ | 12 |
| 9 | 14 | 4 | $4$ | $29/4$ | 14 |
| 10 | 15 | 4 | $4$ | $29/4$ | 14 |
| 11 | 16 | 5 | $13/3$ | $22/3$ | 16 |
| 12 | 17 | 5 | $13/3$ | $22/3$ | 16 |

### 1.1. Physical words

A row is the list of atoms of one label in order of position. Sort all atoms by physical position, ordering ties by increasing label. An ordered subsequence has nondecreasing labels. The atoms retained by any cuts form such a subsequence. Conversely, for each $1\le j\le4$ put the cut at the greatest selected location of a label at most $j$, with $-\infty$ for an empty selection. This retains the whole subsequence, possibly with more atoms. Hence $T$ is the maximum ordered subsequence weight. A tied adjacent comparison contributes zero to $E$ and has the increasing order in this expansion. Replacing the expanded positions by distinct increasing ranks preserves $T$ and $E$. If $E=0$ all rows occur in order and $R=0$.

In a word with $n_0$ distinct ranks one can compute $T$ by taking four weakly increasing gaps in $\{0,\ldots,n_0\}$ and assigning the five consecutive pieces to their labels. The number of cut tuples is $\binom{n_0+4}{4}$. Reflection reverses the order and replaces $i$ by $6-i$, preserving the problem.

## 2. Attainment

A digit gives the label. Each numerator list is in physical order. Divide every entry by the indicated denominator. A common point is never needed.

| $k$ | Word | Denominator | Positive numerators |
|---:|---|---:|---|
| 3 | `343451212323` | 5 | `1 1 1 4 5 4 1 1 3 1 1 2` |
| 4 | `34345451212323` | 10 | `3 2 2 6 2 2 8 8 2 2 6 2 2 3` |
| 5 | `3434545121212323` | 15 | `4 3 3 9 3 3 12 11 2 2 2 2 8 3 3 5` |

Here is a derivation using the construction of [2, §2.1, (A3)]. Use contact counts $t=(1,1,1,0),(1,1,1,1),(2,1,1,1)$, respectively. In this section these are construction parameters. Section 5 defines counts from an arbitrary adjacent order. Put $d_0=d_5=0$ and $d_i=g(t_i)/5$. Begin with main atoms of labels 1 through 5, in that order, of masses $1-d_{i-1}-d_i$. Between main atoms $i$ and $i+1$ insert the block
$$
 \big((i+1)_{d_i/t_i},\,i_{d_i/t_i}\big)^{t_i}
$$
if $t_i>0$. A zero count leaves the gap empty. Each row now has mass one. At least one member of each displayed pair must be deleted. Keeping one label throughout each block realizes the deletion $d_i$ simultaneously, since successive blocks are compatible across their endpoints. The only inversions are within the blocks. Each nonempty block costs
$$
 \frac{t_i(t_i+1)}2\left(\frac{d_i}{t_i}\right)^2
 =\frac{d_i^2}{g(t_i)}.
$$
The expanded word has retained weight $L=5-S(k)/5$ and energy $S(k)/25$.

Immediately before and after the central main atom the two parts have optimal retained weights $2-d_1$ and $2-d_4$. Split that atom into consecutive pieces of weights $L/2-(2-d_1)$ and $L/2-(2-d_4)$. Their sum is $1-d_2-d_3$, and the pairs of numerators in the displayed units are $(2,1),(3,3),(5,4)$. Both halves now have optimum $L/2$.

Put the second half first. If $\alpha_i$ is the mass of label $i$ in the original first half, the change in adjacent energy is
$$
 \sum_{i=1}^4\{\alpha_i(1-\alpha_{i+1})-(1-\alpha_i)\alpha_{i+1}\}
 =\alpha_1-\alpha_5=1 .
$$
An ordered subsequence using both halves can use only label 3, of total mass one. Thus $T=L/2>1$, $E=1+S(k)/25$ and $R^2/E=(25+S(k))/4$. The counts $6+2k$ are within budget.

Program C independently enumerates all cuts. For a denominator $d$, each energy entry is the integer $d^2 E_i$.

| Atoms | Cuts | $T$ | $d^2(E_1,E_2,E_3,E_4)$ | $E$ | $R^2/E$ |
|---:|---:|---:|---|---:|---:|
| 12 | 1,820 | $11/5$ | $(1,11,16,0)$ | $28/25$ | $7$ |
| 14 | 3,060 | $21/10$ | $(4,54,54,4)$ | $29/25$ | $29/4$ |
| 16 | 4,845 | $31/15$ | $(12,114,129,9)$ | $88/75$ | $22/3$ |

## 3. Adjacent orders and their physical realization

Let $c_i$ be the positive number of atoms in row $i$. Within each row use indices $0,\ldots,c_i-1$. For $1\le i\le4$ let $p_i(j)$ count the atoms of row $i+1$ before atom $j$ of row $i$. The sequence is nondecreasing with entries from $0$ to $c_{i+1}$. For masses $x_{ij}$, independence gives
$$
 E(x)=\sum_{i=1}^4\sum_{j=0}^{c_i-1}x_{ij}
                   \sum_{k<p_i(j)}x_{i+1,k}.
 \tag{F1}
$$
The four shuffles are jointly realizable. Start with row 1 and insert each new row in the specified gaps of its predecessor, respecting its internal order. Existing comparisons are unchanged.

A **retained path** uses an interval of consecutive labels. In each used row it takes a nonempty interval of consecutive atoms. If the last index in row $i$ is $j$ and the first in row $i+1$ is $k$, require $k\ge p_i(j)$. Write $T'$ for the largest path weight and $R'=5-T'$ at unit row mass. Every such path is physically ordered, so $T'\le T$ and $R'\ge R$.

**Realization lemma.** For every profile $(c,p)$ a physical order realizes
$$
 \boxed{T=T'.} \tag{F2}
$$
Take the partial order generated by all same-row and adjacent-row comparisons in the shuffles. Acyclicity follows from the insertion construction. At every step output the largest label among the currently minimal atoms. Suppose $x$ comes before $y$ and has the smaller label. Just before outputting $x$, choose a minimal predecessor of $y$ among the remaining atoms, allowing $y$ itself. Its label is at most that of $x$. A path of generating comparisons from it to $y$ passes through the row of $x$, since each step changes the label by at most one. The encountered atom in that row equals or follows $x$ by the row order. Thus $x$ precedes $y$ in the partial order itself. The first visits to successive higher labels on the path supply any missing intermediate labels between $x$ and $y$. Apply this to consecutive selected atoms and fill gaps in each selected row. The resulting retained path contains the original subsequence, proving (F2).

The lemma lets us use the physical bound at the preceding budget in induction on compressed profiles. It also gives a way to realize a compressed example without specifying comparisons of distant rows.

## 4. Why an extremum with minimal support exists

Allow all rows to have the same mass $h>0$ and put
$$
 D_P(x)=\sum_{z\notin P}x_z,\qquad
 D(x)=\min_P D_P(x)=5h-T'(x).
$$
The quotient $D^2/E$ is homogeneous of degree zero. To maximize it for $D>0$, minimize $E$ subject to the common row sums and $D_P\ge1$ for every path. The family of profiles at bounded size is finite.

For compactness first replace each mass $x_z$ by $\min(x_z,1)$. Every affected outside sum contains a term now equal to one. Every other outside sum is unchanged. Restore the smaller row totals to the largest clipped total, increasing entries only up to their original values. The original common total gives sufficient room. These changes leave all constraints valid and every final coordinate at most its original value. The energy in (F1) cannot increase, and the final common total is at most $\max_i c_i$. We may therefore minimize on a closed bounded set. A feasible point has positive energy. Indeed, if $E=0$ then all positive adjacent rows are ordered and one path through their positive support, filling any internal zeros, retains mass $5h$. At a minimum $D=1$ by scaling.

Removing zero atoms preserves $E$ and cannot increase $T'$ since every path in the reduced rows lifts by filling intervening zeros. Two consecutive atoms of a row with no atom of either neighboring row between them have identical adjacent comparisons. Merging them preserves $E$ and $T'$ since a path using one may include both. These operations also respect the budget. Normalize again to unit row mass.

Suppose the target at some $b$ is violated. Choose a global maximizer of the compressed quotient with the fewest positive atoms, and among these choose one with the greatest number of tied maximum paths. Both choices are possible by finiteness of the combinatorial data. There are no mergeable pairs. By (F2) and the upper bound at $b-1$, this representative must have exactly $5+b$ atoms whenever the preceding target is at most the current one. This is the induction step used in §11. It deals with zero-mass faces before the strict positivity tests in the certificate.

## 5. An adjacent-edge estimate on a circle

### 5.1. Counting effective alternations

For an arbitrary positive profile let
$$
 t_i=|\operatorname{range}p_i|-1-
     \mathbf1_{\{p_i(0)=0,\ p_i(c_i-1)=c_{i+1}\}},
 \qquad G=\sum_{i=1}^4g(t_i).
$$
In the shuffle of two rows, coalesce successive occurrences of the same row into blocks. The left row has one block per distinct entry of $p_i$. The right row has fewer blocks precisely when the shuffle starts and ends in the left row, and then has one fewer. Thus $t_i+1$ is the smaller block count. In particular $0\le t_i\le\min(c_i-1,c_{i+1}-1)$ and $\sum_i t_i\le b$. Since $g(t+1)-g(t)=2/((t+1)(t+2))$ decreases, moving a unit from a larger count to a smaller one cannot decrease the sum if their difference is at least two. Hence for $b\le12$,
$$
 \boxed{G\le4g(3)=6.} \tag{F3}
$$

### 5.2. Passage intervals and descents

For an atom $x$ of mass $a_x$, let $v_x$ be the maximum weight of a **retained path ending at $x$**. Its passage interval is $[v_x-a_x,v_x]$. All these intervals lie in $[0,T']$. Within each row they are ordered with disjoint interiors, by extending to the next atom. For adjacent rows, a physically earlier $x$ in row $i$ can be followed by a later $y$ in row $i+1$, so $v_x\le v_y-a_y$.

A different kind of path selects one atom in every row in label order, allowing descents in physical rank. Write $F(x)$ for the least number of descents up to $x$ starting in row 1, and $J$ for its minimum in row 5. Row 1 has $F=0$. For $y$ in row $i+1$,
$$
 F(y)=\min_{x\text{ in row }i}\big(F(x)+\mathbf1_{\{x>y\}}\big),
$$
where $>$ compares physical ranks. In each row these numbers are nonincreasing with range at most one. This follows by comparing the cost of the same predecessor at two positions. The recurrence also explains the short computation `jof`. Track the first index attaining the minimum. Its first forward successor is the first index attaining that same minimum in the next row. If there is no forward successor, the minimum increases by one and is attained at index zero.

For **every** $\tau\ge T'$ translate the interval at $x$ by $-(\tau-T')F(x)$ and denote its new endpoints by $s_x,e_x$. The translations are nondecreasing within a row and span at most $\tau-T'$. The translated row therefore has span at most $\tau$ and disjoint interiors even after projection to a circle of circumference $\tau$. For adjacent $x,y$,
$$
 e_x-s_y=v_x-(v_y-a_y)+(\tau-T')(F(y)-F(x))
 \le \tau\mathbf1_{\{x>y\}}. \tag{F4}
$$
For a forward pair the untranslated endpoint difference and the translation correction are both nonpositive. For an inversion the respective bounds are $T'$ and $\tau-T'$.

Use the lifted line coordinates to define
$$
 \mu_i=\sum_{x\text{ in row }i}a_x(s_x+e_x)/2,\qquad
 D_i=\mu_{i+1}-\mu_i+\tau E_i .
$$
A row has occupied length one. The first row starts at or above zero, so $\mu_1\ge1/2$. The last row ends at or below $T'-(\tau-T')J$, giving $\mu_5\le T'-1/2-(\tau-T')J$. Summation yields
$$
 4\tau\{R'-\tau E+(\tau-T')J\}
 \le \sum_{i=1}^4 4\tau(1-D_i). \tag{F5}
$$

### 5.3. The one-edge inequality

We prove
$$
 \boxed{4\tau(1-D_i)\le g(t_i).} \tag{F6}
$$
Fix one edge and call its earlier and later labels left and right. Within each left block move its intervals together against its original rightmost endpoint. Within each right block pack against its original leftmost endpoint. The block spans only shrink. For a fixed opposite atom all members of the block have the same inversion indicator. For any pair of blocks, the tightest comparison in (F4) uses the largest $e_x$ in the left block and the smallest $s_y$ in the right block. These extrema stay fixed. Packing increases or preserves $\mu_i$ and decreases or preserves $\mu_{i+1}$, so it suffices to bound the resulting gain. Each packed block can now be treated as one interval. If needed, exchange the two rows and reverse both the physical order and the passage coordinate, sending $[s,e]$ to $[-e,-s]$. The inversion indicators, (F4) and $D_i$ are preserved. We can thus give the left row $c=t_i+1$ blocks.

Let their positive lengths be $a_j$ with right endpoints $e_j$, where $\sum_j a_j=1$. Let $B$ be the projection of the right intervals onto the circle. It has length one. With the remainder in $[0,\tau)$ set
$$
 \phi(y)=\sum_{j=1}^c a_j\left(\frac{a_j}{2}+
                         ((y-e_j)\bmod \tau)\right).
$$
For $y$ in a right interval, $y-e_j+\tau\mathbf1_{\{\text{inversion}\}}\ge0$ by (F4), and this number dominates its remainder. Integrating against the right intervals on the line and summing with weights $a_j$ gives
$$
 D_i\ge\int_B\phi(y)\,dy .
$$
Indeed the left center of block $j$ is $e_j-a_j/2$. We can enlarge the choice of $B$ to all measurable sets of length one.

### 5.4. Concentrating the gaps

Fix the cyclic order and lengths of the left blocks. Their intervening gap lengths are nonnegative and sum to $\tau-1$. Put $v_j^\circ=\phi(e_j)$ with the right-continuous convention. Each directed distance from another endpoint to $e_j$ is a sum of specified lengths and gaps. The self-distance is zero. Thus $v_j^\circ$ is affine in the gaps, including when some gaps vanish.

Between endpoints the slope of $\phi$ is one. At $e_j$ the downward jump is $\tau a_j$. Integrating on the rising segments and collecting their two ends at each jump gives
$$
 \int_{\mathbb R/\tau\mathbb Z}(\theta-\phi)_+
 =\frac12\sum_j\big[(\theta-v_j^\circ)_+^2
                   -(\theta-v_j^\circ-\tau a_j)_+^2\big].
$$
For any set of length one its integral of $\phi$ is at least $\theta-\int(\theta-\phi)_+$. Choosing a set of the lowest values up to a threshold of length one, taking a portion of a level set if necessary, attains the optimal bound. For $\tau=1$ use the whole circle and any threshold at least the supremum. The greatest possible gain for the given gaps is therefore
$$
 1-\min_{|B|=1}\int_B\phi
 =\inf_{\theta\in\mathbb R}
  \left\{1-\theta+\frac12\sum_j
   [(\theta-v_j^\circ)_+^2-(\theta-v_j^\circ-\tau a_j)_+^2]\right\}.
$$
For $a\ge0$ the derivative of $z_+^2-(z-a)_+^2$ is $2\min(\max(z,0),a)$, which is nondecreasing. The expression in braces is jointly convex in the gaps and the threshold. Its partial infimum is convex in the gaps, as follows by interpolating two minimizing thresholds with their two gap vectors. A convex function on this simplex is bounded above by its largest value at a vertex. The degenerate simplex $\tau=1$ already has only one point. It suffices to treat a single gap, with the left intervals filling $[0,1]$.

### 5.5. The last block when the circumference is small

Index the packed blocks from the right, let $M_0=0$, $M_j=\sum_{k\le j}a_k$ and $h=\tau-1$. The $j$th block is $[1-M_j,1-M_{j-1}]$. The weighted center of the packed left row is $1/2$. On the interior of that block the remainder adds $\tau$ for exactly the endpoints to the right, of total weight $M_j$. Thus $\phi(y)=y-1/2+\tau M_j$ there, and $\phi(y)=y-1/2$ on the gap $(1,\tau)$.

Let a minimizing right set occupy length $r_j$ in block $j$, with $\ell=\sum_j r_j$. The remaining length must fit in the gap, so
$$
 \boxed{1-\ell\le h.} \tag{F7}
$$
Since the slope is one, the smallest integral for these lengths uses the leftmost portions. A block contributes $(1/2+hM_j)r_j+r_j^2/2$ and the gap contributes $(1-\ell)/2+(1-\ell)^2/2$. Consequently, at this vertex the gain is bounded by
$$
 \ell-\frac12\left(\ell^2+\sum_j r_j^2\right)-h\sum_j M_jr_j .
$$
Write $r=r_c$ and $u=\ell-r$. For $j<c$ use $M_j\ge\sum_{k\le j}r_k$, and keep $M_c=1$ exactly. Then
$$
 \sum_j M_jr_j\ge\frac12\left(u^2+\sum_{j<c}r_j^2\right)+r .
$$
The gain is at most
$$
 u-\frac{\tau}{2}\left(u^2+\sum_{j<c}r_j^2\right)+r(1-\ell-h).
$$
The last term is nonpositive by (F7), including $1\le\tau<2$. If $c=1$, then $u=0$. If $c\ge2$, Cauchy–Schwarz and a one-variable square completion give
$$
 u-\frac{\tau c}{2(c-1)}u^2\le\frac{c-1}{2\tau c}.
$$
The bound holds at every vertex, hence for the original gaps and before packing. Multiplying by $4\tau$ proves (F6).

## 6. Bounds from the descent count

Combining (F5) and (F6) gives, for every $\tau\ge T'$,
$$
 4\tau\{R'-\tau E+(\tau-T')J\}\le G. \tag{F8}
$$
In the rest of the proof $C=R'^2/E$ denotes the quotient of a compressed point of positive energy. In particular $R'>0$. Write $X=T'R'\le25/4$.

### 6.1. Positive descent count

If $J\ge1$ and $C>25/4$, then $\tau=R'/E=C/R'>T'$ is admissible. Substitution gives
$$
 G\ge4J\tau(\tau-T')=J\{4C-25+(2\tau-5)^2\}.
$$
Including the case $C\le25/4$ yields
$$
 \boxed{C\le\frac{25+G/J}{4}\quad(J\ge1).} \tag{F9}
$$
When $J\ge2$ and $b\le12$, this is at most $7$.

### 6.2. Zero descents and the sign of the denominator

For $J=0$ the bound is
$$
 \boxed{C\le\frac{625}{4(25-G)}.} \tag{F10}
$$
If $C\ge2X$, choose $\tau=R'/(2E)=C/(2R')\ge T'$. Then (F8) gives $G\ge C$. Whenever $C\le G$, (F10) follows from $G\le6$ and $625-4G(25-G)=(25-2G)^2\ge0$.

In the remaining case $G<C<2X$ we have $X>C/2>G/2$. At $\tau=T'$, (F8) gives $X-X^2/C\le G/4$. The denominator $X-G/4$ is now positive, so
$$
 C\le\frac{X^2}{X-G/4}\le
 \frac{(25/4)^2}{25/4-G/4}.
$$
The second inequality uses the derivative $X(X-G/2)/(X-G/4)^2$ and $X\le25/4$. This completes the corrected proof. The integer threshold in `hit` is unchanged.

**Negative control for a putative bound $X\ge4$.** The positive word `121232343454545` has denominator 200 and numerators `198 2 2 196 2 2 196 2 2 196 1 1 1 1 198`. Direct evaluation of all 3,876 cuts and of the compressed paths gives
$$
 J=0,\quad T=T'=992/200,\quad R'=1/25,\quad
 E=(4+4+4+3)/40000,\quad C=64/15.
$$
Here $t=(1,1,1,2)$, $G=13/3$ and $X=124/625<4$. In fact $X-G/4<0$. A division by that quantity before the case split would be invalid.

**Why further tests are needed.** At $b=12$, take
$$
 c=(2,3,5,4,3),\qquad
 p=((0,1),(2,3,4),(0,1,2,4,4),(0,0,1,2)).
$$
This has $J=0$, $t=(1,2,2,2)$ and $G=5$. The bound $125/16$ from (F10) exceeds $22/3$. A common set of row masses must satisfy the comparisons on both sides of each interior row. We next exploit this condition.

## 7. Variations at a hypothetical violating maximum

For $b=9,10$ put $K=29/4$, and for $b=11,12$ put $K=22/3$. Throughout this section assume a positive maximizer as in §4 with $C>K$. The calculation for $b=8$ omits all filters in this section.

### 7.1. Width of the conditional costs

Define $\rho=2E/R'=2R'/C$. We claim
$$
 \boxed{\rho<1.} \tag{F11}
$$
Suppose $R'\ge K/2$. Since a whole row can be kept, $29/8\le R'\le4$. On this interval $R'(5-R')$ decreases, so **under this hypothesis** $4\le X\le319/64$. Equation (F8) at $\tau=T'$ implies
$$
 G\ge4X(1-X/C)>4X(1-X/K)
 \ge 4X(1-4X/29)\ge1595/256>6.
$$
The last quadratic decreases for $X\ge4$ and its stated minimum occurs at $319/64$. This contradicts (F3). Now $R'<K/2<C/2$ proves (F11).

The conditional cost of an atom is the total mass of adjacent atoms inverted with it. Moving a small amount $\epsilon$ within its row from a greater to a smaller cost lowers $E$ by $\epsilon$ times their difference. Each path weight changes by at most $\epsilon$, so the new $R'$ is at least $R'-\epsilon$. Differentiating this lower bound on the quotient at zero shows that the cost difference cannot exceed $\rho$. If one row's first and last atoms enclose all of a neighboring row, their costs from that neighbor differ by one. If their comparisons with the other neighbor agree, including the case of a missing neighbor, this violates (F11). This proves both directions of the `ranges` test.

### 7.2. Selecting one atom in each row

Let $w$ select one atom in each row. For an atom $z$, let $L_w(z)$ count its inverted neighbors in $w$. Put $A_w=\sum_z x_z L_w(z)$ and let $\mathcal M$ be the family of maximum retained paths at $x$. For sufficiently small $s>0$ the row vectors
$$
 x_i(s)=(1+s)x_i-s\,\delta_{w_i}
$$
are positive and still have sum one. Differentiating the energy and taking the right derivative of the finite maximum gives
$$
 \dot E=2E-A_w,\qquad
 \dot T'=T'-\min_{P\in\mathcal M}|P\cap w|.
$$
The right derivative of the quotient is nonpositive. Equivalently $2\dot R'/R'\le\dot E/E$, whence
$$
 \boxed{\frac{A_w}{\rho}+\min_{P\in\mathcal M}|P\cap w|\le5.} \tag{F12}
$$
For a weighted average of choices the same argument replaces $A_w$ and the intersection count by their averages. The minimum over paths is taken **after** averaging the intersection counts for each path.

The integer $q_w=\sum_i\min_{z\text{ in row }i}L_w(z)$ satisfies $A_w\ge q_w$. If $q_w>0$, the test $q_w+|P\cap w|\ge5$ for every maximum path contradicts (F11) and (F12). Another useful test concerns $Z_w=\{z:L_w(z)=0\}$. Call $w$ eligible if a retained path contains $Z_w$. Its zero set has mass at most $T'$, so $A_w\ge R'$ and $A_w/\rho\ge C/2$. Any one retained path certifying containment suffices, even if it has smaller weight than $T'$.

### 7.3. Two and three choices

Suppose $r$ eligible choices meet every maximum path at least once each and, for each such path, at least one choice meets it at least twice. Averaging their directions gives $C/2+1+1/r\le5$. Hence
$$
 \boxed{r=2\ \Longrightarrow\ C\le7,\qquad
        r=3\ \Longrightarrow\ C\le22/3.} \tag{F13}
$$
A single eligible choice meeting every maximum path twice already gives $C\le6$. The program uses the three-choice test only at $b=11,12$. Testing the intersection requirements on a superset of $\mathcal M$ is safe. Restricting the list of paths used to certify eligibility can miss an exclusion, but cannot give a false certificate of eligibility.

## 8. The lattice of ties

### 8.1. Switches and path weights

At boundary $i$ use a totally ordered list of switch pairs. Its first entry $(0,0)$ means that the path has not yet begun, and its last entry $(c_i,c_{i+1})$ means that the path has finished. Ordinary entries, in increasing order of $j$, are
$$
 (j+1,p_i(j))\quad\text{with}\quad p_i(j)<c_{i+1}
$$
using just the last $j$ for each value of $p_i(j)$. Both components are nondecreasing. At a maximum with positive masses a switch must use the earliest possible next atom, and the last current atom compatible with it. Otherwise the path could gain a positive atom. Likewise a path starts at the first atom of its initial row and ends at the last atom of its final row.

The second component of the incoming switch gives the initial index $k$ in a row, and the first component of the outgoing switch gives its terminal prefix length $l$. Take $[k,l)$ with $k<l$ in a used row. Two successive initial sentinels or two successive final sentinels give an unused row. Use an initial sentinel at the left exterior boundary and a final one at the right exterior boundary. This describes the switch paths, including single whole rows. A maximum path cannot have an available extension to an earlier or later row. The programs can discard such extendible paths.

Before removing extendible paths, the valid switch vectors are closed under componentwise minimum and maximum. For a minimum in a given row, take the path supplying the smaller end $l$. The new start is at most its start. For a maximum take the path supplying the larger start $k$. The new end is at least its end. These comparisons preserve strict nonemptiness in the respective used cases. An initial unused pair forces the minimum to be initially unused there, and a final unused pair forces the maximum to be finally unused. In the opposite operation a pair of two initial or two final sentinels leaves the other path's pair unchanged. This also treats the exterior boundaries.

Write $a(P)$ for the atom indicator vector of a retained path. Each row contributes a prefix of length $l$ minus a prefix of length $k$. Sorting two switch values into their minimum and maximum preserves the sum of each of those prefix indicators. Thus
$$
 a(P)+a(Q)=a(P\wedge Q)+a(P\vee Q). \tag{F14}
$$
If both paths are maximum, the two terms on the right must have maximum weight as well. The maximum paths consequently form a finite distributive lattice inside the product of the four chains. Every deletion of paths below is justified by keeping all true maxima. The remaining search list need not itself be a lattice.

### 8.2. A chain suffices for all tie equations

Take a maximal chain $P_0<\cdots<P_k$ of $\mathcal M$. It contains the least and greatest elements. For $Q\in\mathcal M$ put $Q_j=Q\wedge P_j$. The element $P_{j-1}\vee Q_j$ lies in the interval from $P_{j-1}$ to $P_j$. This is a cover, so it equals one endpoint. Also $P_{j-1}\wedge Q_j=Q_{j-1}$. By (F14),
$$
 a(Q_j)-a(Q_{j-1})\in
 \{0,\ a(P_j)-a(P_{j-1})\}.
$$
Since $Q_0=P_0$ and $Q_k=Q$, summing proves
$$
 \operatorname{span}\{a(Q)-a(P_0): Q\in\mathcal M\}
 =
 \operatorname{span}\{a(P_j)-a(P_{j-1}):1\le j\le k\}. \tag{F15}
$$
The reverse inclusion follows by subtracting two differences from $P_0$.

For each cover let $I$ consist of the coordinates that change. In these coordinates $P_{j-1}\vee(Q\wedge P_j)$ clamps $Q$ between the endpoints. Equality to one endpoint gives the following necessary alternative for every maximum path, including those outside the chain,
$$
 \boxed{Q|_I\le P_{j-1}|_I\quad\text{or}\quad Q|_I\ge P_j|_I.} \tag{F16}
$$
The same alternative must hold simultaneously on all coordinates in $I$. It provides the mask used in the search.

### 8.3. Negative control for testing only the chain

At $b=9$, give each atom of row $i$ mass $1/c_i$ in the profile
$$
 c=(2,2,2,4,4),\qquad
 p=((0,1),(0,0),(0,2),(0,1,2,3)).
$$
There are twelve maximum paths of weight $13/4$. All use all five rows, so the four ordinary terminal prefix lengths identify them. Select the zero-based row indices $w=(1,1,1,3,1)$. Its zero set is contained in the path $(2,2,2,3)$, proving eligibility. The intersection counts are $2,3,3,2,3,4$ along the maximal chain
$$
 \begin{aligned}
 &(1,2,1,1),\ (2,2,1,1),\ (2,2,1,2),\\
 &(2,2,1,3),\ (2,2,2,3),\ (2,2,2,4).
 \end{aligned}
$$
Yet the maximum path $(1,2,1,3)$ has just one intersection with $w$. All twelve pass (F16) for the displayed covers. Program C checks these assertions. Equation (F15) recovers linear equalities, while the minimum intersection in (F12) still requires control of the entire active family.

## 9. Positive definiteness and exact recovery

### 9.1. Eliminating flat directions

Let $x$ be the extremal representative of §4, $C=R'^2/E$ its value, and $P_0$ an active path. In this section $D$ denotes the fixed **linear** form $D_{P_0}$. Let $V$ consist of row-sum-zero vectors satisfying all the homogeneous tie equations. For $y\in V$ and small positive or negative $s$, active outside masses at $x+sy$ stay equal and all inactive inequalities remain strict. Hence
$$
 \mathcal F(v)=C E(v)-D(v)^2
$$
vanishes at $x$, has zero first variation along $V$ and is nonnegative on $V$ as a quadratic form.

If $0\ne y\in V$ and $\mathcal F(y)=0$, choose the sign so $D(y)\ge0$. Then $\mathcal F(x+sy)=0$ along the line. Move until some mass vanishes or a new outside sum reaches the common active value. A finite first event exists because a nonzero zero-row-sum vector has a negative component. The common deletion stays positive, so the energy stays positive too. At a zero mass, deleting the zero cannot lower the quotient and gives a maximizer of smaller support. At a new tie without loss of support the former ties persist and the active family grows. Both contradict the choice of $x$. Thus $\mathcal F$ is positive definite on $V$.

A direction supported on odd rows alone, or even rows alone, has $E(y)=0$ by (F1). A nonzero such vector cannot belong to $V$. The tie map must therefore be injective on each parity's space of within-row changes. By (F15) the number $k$ of chain increments must satisfy
$$
 \boxed{k\ge\max(c_1+c_3+c_5-3,\ c_2+c_4-2).} \tag{F17}
$$
In particular every direction transferring mass between consecutive atoms of one row must be detected by at least one increment. This explains the two separate necessary tests for chain length and detected cuts.

### 9.2. From the tangent space to a homogeneous system

Let $B$ be the solution space of the tie equations and equality of the five row sums. It is $\mathbb R x\oplus V$ because $x$ has row sums one. Stationarity and homogeneity give for every real $\lambda$ and $y\in V$
$$
 C E(\lambda x+y)=\mathcal F(y)+(\lambda D(x)+D(y))^2 .
$$
The right side is positive on every nonzero vector of $B$. Thus the restriction of $E$ to $B$ is positive definite. Define $Q(u,v)=E(u+v)-E(u)-E(v)$. The first variation of $\mathcal F$ at $x$ vanishes on $B$, including the scaling direction. Consequently
$$
 z=\frac{C}{D(x)}x,\qquad Q(z,y)=2D(y)\quad(y\in B).
$$
The system has a unique solution. For a $Q$-orthogonal basis $w_j$ of $B$,
$$
 z=\sum_j\frac{D(w_j)}{E(w_j)}w_j,\qquad E(z)=D(z)=C.
$$
Indeed, $Q(z,z)=2E(z)=2D(z)$, and scaling $x$ gives $D(z)=C$. Every coefficient of the system can be obtained over the integers. Positive coordinates and all outside sums at least $D(z)>0$ are then tested exactly. This argument explains why searching rational stationary directions covers the unrestricted real-mass maximum.

## 10. Exhaustiveness of the integer certificate

Program A is the primary certificate. It works at exact excess $b$ after boundary induction. Its tests are necessary for the representative in §4 under a **strict** violation. They need not retain all equality cases.

### 10.1. Profiles and an independent count

An internal gap of row $i$ must be separated by at least one atom of row $i-1$ or row $i+1$. Otherwise merging is possible. For a choice of $p_i$, a gap after $j$ on the left is separated precisely when $p_i(j)<p_i(j+1)$. A gap before $k$ on the right is separated precisely when $k$ occurs as an entry of $p_i$, for $0<k<c_{i+1}$. The masks in `steps` record these tests. The recursion `gen` carries those gaps in the current row still needing separation. Distinct such gaps require distinct next-row atoms. The endpoint rows require $c_1-1\le c_2$ and $c_5-1\le c_4$. The first bound with $c_2\le b+2-c_1$ implies $2(c_1-1)\le b+1$. The final row uses exactly the remaining budget. Reflection allows $c\le c^{\rm rev}$ lexicographically. When the row counts are palindromic, both orientations of the shuffles are kept.

For fixed $c$ the number of unmergeable profiles is
$$
 \boxed{\displaystyle
 \mathcal N(c)=\sum_{1\le d_i\le c_i}
 (-1)^{\sum_i(c_i-d_i)}
 \prod_{i=1}^5\binom{c_i-1}{d_i-1}
 \prod_{i=1}^4\binom{d_i+d_{i+1}}{d_i}.} \tag{F18}
$$
Apply inclusion and exclusion to the events that specified row gaps have neither neighbor present. Contracting all those gaps leaves $d_i$ atoms in row $i$. The unconstrained shuffles of consecutive reduced rows are independent choices, by §3. Expanding the contracted groups restores the prescribed empty gaps uniquely in each adjacent comparison. Program B verifies (F18) separately at every row-count vector in its orientation range.

At $b>8$, `use` first requires the width test of §7.1 and $J\le1$. By (F9) and (F10), a violation requires
$$
 G>4K-25\quad(J=1),\qquad
 G>25\left(1-\frac{25}{4K}\right)\quad(J=0).
$$
All these comparisons are exact. At $b=8$ every unmergeable profile goes to the path stage.

### 10.2. Path generation and dominance

The recursion `dag` generates the switches of §8. A path starting in row $i>1$ can be extended backwards when $p_{i-1}(0)=0$. A path stopping in row $i<5$ can be extended forwards if $p_i(c_i-1)<c_{i+1}$. Strict positivity permits the removal of both types. The bit of each atom records its membership in the path.

For two masks $x,y$ the rowwise minimum coefficient in $a(y)-a(x)$ is $-1$ if any atom is lost, $+1$ if the whole row is gained and zero otherwise. Sum these minima over the five unit simplices. A positive sum proves strict dominance of $y$. With zero sum, a nonconstant difference on at least one row also proves strict dominance at every positive point. The check for a newly full row skips some comparisons without making an unjustified deletion. All maxima remain, and every discarded path either has an extension or is strictly dominated. Thus testing outside masses on the survivors suffices at a positive candidate.

### 10.3. Bit sets for the variation tests

The product of the five row sizes indexes the possible selections. In `marks` the first row varies fastest. For a row of size $y$ with $z$ preceding combinations, each of its atoms has an indicator consisting of blocks of $z$ ones recurring every $zy$ bits. The geometric sum used to make this mask is integral because the period divides the product. Masks for distinct atoms of one row are disjoint.

For each atom the two masks in `cross` record inversions with the selected atom of the next or the preceding row. The union tests $L_w\ge1$ and the intersection tests $L_w\ge2$. Intersecting these over a row gives two indicators whose sum is the row minimum. Descending updates of `q` compute the sets where $q_w$ reaches thresholds 1 through 5. For a retained path, intersecting the union masks over its complement tests $Z_w\subseteq P$. Taking the union of this test over the available paths produces certified eligible choices. The remaining descending updates count meetings with a path at thresholds 1 through 4. Together these implement the single-choice test of §7, including an eligible double hit. If the same choice passes this combined test on every possible active path, it excludes the representative. In particular an eligible double hit gives $A_w/\rho+|P\cap w|\ge C/2+2>5$ on that path.

For multiple choices, `tester` first keeps only eligible choices meeting every possible active path. For each path it forms the set of these choices with a double hit. Any empty set prevents this exclusion. Otherwise one must hit every such set with at most two or three choices. A superset of another requirement is redundant. Branching over the members of any one requirement is complete, as every solution includes one of them. Remove all requirements already hit and decrease the allowance. With allowance one take the intersection. If the number of nonempty requirements is at most the allowance, choose one member per requirement. This proves the covering test, including solutions using fewer choices.

### 10.4. Search over covers

A switch code stores the four terminal prefix lengths in fields of five bits. Initial and final sentinels have digits 0 and 15. Ordinary lengths are at most 13 because $N\le17$ and four other rows are nonempty. The comparison mask `0x84210` selects bit 4 of each field. If all coordinate differences are nonnegative, there is no borrow and these bits stay zero. Otherwise the least significant negative difference is in $[-15,-1]$ with no incoming borrow, so its base-32 digit has bit 4 set. This proves the packed product-order comparisons, including comparisons after masking out unchanged coordinates.

For comparable switch vectors $a<b'$ the program considers a directed link from $a$ to $b'$. The following reductions retain at least one entire maximal chain of any true active family.

1. If the changed coordinates split into two nonempty parts for which both complementary intermediate vectors occur, those two vectors have meet $a$ and join $b'$. By (F14), when the endpoints are maximum, both intermediates are maximum. A true cover is impossible. Program A tries the three cuts of the four fields. It can leave extra links.
2. At the bottom of a proposed chain all true active vectors must be above that bottom. Each cover further restricts the possible active set by (F16). A proposed top imposes the upper restriction only for testing that chain as complete. These are `up`, `mask` and `low` in A. Every use of `fails` on a true chain therefore has a superset of the true active family. A partial chain that does not yet give a valid terminal family may still be extended.
3. If consecutive increments change disjoint coordinate sets and the exchanged intermediate vector exists, the two possible intermediates have meet and join equal to the endpoints of the two steps. Again (F14) forces the exchanged intermediate to be active. Among longest active chains choose the lexicographically least sequence of packed codes. It cannot have a larger increment followed by a smaller exchangeable one, because exchanging them preserves length and decreases the first different code. Thus the order test leaves this chain. The new intermediate is found by subtracting the first increment from the last code. Disjoint fields prevent any mixed-coordinate carry.
4. For an increment let $P_1,P_2$ be the disjoint lost and gained atom masks. Across a consecutive pair within a row the difference coefficient changes precisely when one of their two membership indicators changes. The union of the two exclusive-or masks with their one-bit shifts gives `zz` after removing row starts. The mask `need` tracks undetected cuts. Backward recursion gives an upper bound on future length and a union of all detectable cuts. If even these fail (F17) or the consecutive-pair requirement, no continuation can work.

The chain search tries all remaining starts, extensions and qualifying stops. A failed homogeneous tie system which already forces common mass zero also excludes all its extensions.

### 10.5. Integer elimination in A

The first vector of `unit` gives a unit common row sum. The remaining vectors are the successive differences within each row and span the zero-row-sum subspace. For each new equality `tie` evaluates the form on the current basis. It pivots on a nonzero value from the zero-row-sum part and eliminates by integral cross multiplication, removing common factors. If all those values vanish, a nonzero first value forces common mass zero. Otherwise the equation is redundant. The sign convention keeps the first vector's row sum positive.

On the final basis `solve` orthogonalizes using $2E(w)z-Q(z,w)w$ at a previously accepted vector $w$, dividing only by common factors. A nonpositive pivot is incompatible with positive definiteness on $B$. For a positive basis, §9.2 gives the stationary direction by adding $2D(w)w/(2E(w))$. The variable `v` is a common denominator updated by least common multiples. If the integer numerator vector is $x$ and $r=D(x)$, then $E(x)=vr$ and the candidate quotient is $r/v$. The program checks this identity, strict positivity and outside feasibility before recording a candidate, and reduces the reported mass vector by its greatest common divisor. Comparisons of quotients use integer cross products.

### 10.6. The independent computation in B

The second implementation enumerates shuffles by choosing the occupied positions of the left row, derives both sets of predecessor counts and checks the profile count by (F18). Its descent recurrence runs over every atom of each row. It constructs a directed graph with successive atoms of each row linked. Between adjacent rows it links the last possible left predecessor to the first right successor with that predecessor count. Paths from sources to sinks are the inclusion-maximal retained paths. Every extension through an intermediate atom would use the same or an intermediate label, so the consecutive and adjacent links suffice. Program B tests eligibility against all these paths before dominance removal and indexes choices by a direct Cartesian product.

The three binary digits used for path intersection counts suffice since there are only five rows. They also suffice for $q_w$ in this filtered search. The sum of row minima is at most eight. Equality would force every atom in row 1 to follow the selected atom in row 2, which in turn must follow every atom in row 3. The same argument with rows 3, 4 and 5 forces row 3 after row 5. Every choice would then have at least two descents, already excluded. At $b=8$ this filter is inactive.

Switches are compared as tuples, the chain is explored from top to bottom, and there is no exchange-order reduction on successive increments. If two strictly intermediate paths have indicators summing to those of the endpoints, maximality forces both to be active. This suffices for B's cover rejection even when the intermediate indicators were found without splitting the coordinates. All active candidates still have to pass the clamping test (F16).

In each row use its proper prefix masses as variables and the common total $h$ as the last variable shared by all rows. Differencing recovers the individual masses. The derivative of a path weight at a prefix variable is the difference of its two neighboring membership bits. Its $h$ coefficient is the number of selected final atoms. Program B reduces the tie equations in these coordinates. Multiplication by the product of the absolute nonzero pivots clears the denominators in back substitution. On the resulting free columns it forms the matrix of $Q$ and the right side $2D$. Fraction-free elimination updates a trailing entry by subtracting the pivot-column times pivot-row product from the pivot times that entry, then dividing by the preceding pivot, initially one. The bordered minor identity for a Schur complement makes these pivots the leading principal minors. Equivalently each positive pivot produces a positive scalar multiple of the next ordinary Schur complement. Positivity of all pivots tests positive definiteness. Exact divisibility is checked. After determinant-scaled back substitution the code verifies the common row sums, all maximal paths, every basis equation and the energy identity. This supplies a second route to the same stationary directions.

## 11. Certificate results and proof of the theorem

### 11.1. Primary certificate and exact reproduction

The complete program in Appendix A was independently reproduced with assertions enabled. Its digest and exact byte convention are given in §14. The initial profile count uses the reflection convention in §10.1. The next column counts admission to the path stage. The last three columns count calls on consistent tie spaces, positive definite restrictions and feasible positive stationary candidates. Different chains can give the same candidate.

| $b$ | Profiles | Admitted | Tie spaces tested | Positive definite | Positive feasible |
|---:|---:|---:|---:|---:|---:|
| 8 | 38,984 | 38,984 | 254,261 | 140,213 | 10,909 |
| 9 | 91,454 | 19,550 | 30,554 | 17,865 | 411 |
| 10 | 214,042 | 69,207 | 120,737 | 62,507 | 1,012 |
| 11 | 499,732 | 155,224 | 341,962 | 176,408 | 2,530 |
| 12 | 1,157,880 | 483,925 | 1,285,398 | 565,709 | 6,221 |
| **Total** | **2,002,092** | **766,890** | **2,032,912** | **962,702** | **21,083** |

### 11.2. Independent full enumeration

Appendix B uses the second search and elimination method of §10.6. Its first two counts agree at each budget with the preceding table. Among B's seven internal counters, the last three count consistent systems, positive definite systems and feasible positive candidates. They count visits under a different search order and different reductions.

| $b$ | Profiles | Admitted | Tie spaces tested | Positive definite | Positive feasible |
|---:|---:|---:|---:|---:|---:|
| 8 | 38,984 | 38,984 | 439,000 | 268,412 | 23,577 |
| 9 | 91,454 | 19,550 | 66,751 | 43,552 | 1,265 |
| 10 | 214,042 | 69,207 | 363,164 | 224,951 | 4,695 |
| 11 | 499,732 | 155,224 | 1,419,979 | 883,059 | 16,751 |
| 12 | 1,157,880 | 483,925 | 7,272,211 | 4,235,085 | 68,529 |
| **Total** | **2,002,092** | **766,890** | **9,561,105** | **5,655,059** | **114,817** |

For each enumeration the **residual maximum** is the largest quotient that reaches the end of that search. Both searches give the following results. The last column counts distinct triples of row sizes, shuffles and primitive mass vectors at the residual maximum. The first triple in sorted order also agrees in every row and is included in Program C.

| $b$ | $N$ | Residual maximum | Target $K$ | $K$ minus residual maximum | Distinct triples |
|---:|---:|---:|---:|---:|---:|
| 8 | 13 | $97/14$ | $7$ | $1/14$ | 2 |
| 9 | 14 | $793/114$ | $29/4$ | $67/228$ | 2 |
| 10 | 15 | $238/33$ | $29/4$ | $5/132$ | 1 |
| 11 | 16 | $2544/359$ | $22/3$ | $266/1077$ | 1 |
| 12 | 17 | $761/104$ | $22/3$ | $5/312$ | 1 |

The residual maxima answer a conditional search question. A true equality word may use fewer atoms or fail a necessary condition for a **strict violation**. None of these residual values is asserted to be the sharp constant.

### 11.3. Boundary induction

At $b=7$ the physical bound is $7$ by [1, Theorem 1]. Equation (F2) transfers that bound to every compressed profile in the base budget. The supplementary calculation in F also gives maximum $7$ on the search at exact excess seven, over 16,377 unmergeable profiles in the stated orientation range.

Inductively, the bound already proved at $b-1$ is at most the target at $b$. A violation by a physical word gives a violation for a compressed profile by $T'\le T$. By §4 we may choose an unmergeable positive maximizer with exactly $5+b$ atoms and maximal tie count among minimum-support maximizers. Sections 5–10 show that at least one chain for this point reaches the positive feasible stage of A with its actual quotient. The corresponding residual maximum is strictly smaller than the target in each of the five rows. This contradiction proves the upper bounds. Section 2 supplies the matching physical lower bounds, completing the proof.

The induction, path reductions and positive-definiteness argument apply to real masses. The finite calculation exhausts order and tie data and solves the necessary systems exactly. No numerical approximation or restriction to a grid of input masses enters the proof. The second enumeration checks the computation independently. The sample checks below are supplementary.

## 12. Examples and limits of the checks

### 12.1. A positive seventeen-atom example

Consider the word `34345123454512323` with denominator $255$ and numerators
`80 55 55 124 38 198 57 4 38 38 38 179 57 143 55 55 61`.
It has the profile at the end of §6, $J=0$ and a central atom of mass $4/255$. Its 5,985 cut tuples give
$$
 T=T'=514/255,\qquad R=761/255,\qquad
 E=\frac{3249+38242+33321+4332}{255^2}=\frac{79144}{255^2}.
$$
Thus $R^2/E=761/104=22/3-5/312$. This example and the three attainment words account for 15,710 cut tuples. The negative control for (F10) adds a separate 3,876.

### 12.2. Eight checks without a chain search

Program C directly enumerates nonempty intervals of atoms on consecutive rows. It excludes strictly extendible paths and dominated alternatives from the list of possible maximizers, then rechecks feasibility against **all** paths. For each proposed set of $m$ active outside constraints, it works in the original atom coordinates with $D=1$. Let $A$ have four consecutive row-sum differences followed by the selected outside indicators, and let $H$ represent $Q$. The system is
$$
 \begin{pmatrix}A&0\\ H&A^{\mathsf T}\end{pmatrix}
 \binom{y}{\eta}
 =
 \binom{(0,0,0,0,1,\ldots,1)^{\mathsf T}}{0}.
$$
The multiplier sign is immaterial. Take $m$ from one plus the lower bound in (F17) through the smaller of $b+1$ and the available path count. Indeed an independent basis of active differences has dimension at least that lower bound, and at most $b$ on the $b+1$ dimensional common-sum space with a nonzero solution. One additional active value fixes scale. At the chosen extremal representative the quadratic form is positive definite on the null space of these constraints by §9, so an independent constraint basis gives a nonsingular bordered system. Program C checks only the eight profiles in the table. It does not replace the full enumeration.

| Profile | Systems | Nonsingular | Positive feasible | Largest quotient |
|---|---:|---:|---:|---:|
| $b=8$ residual representative | 93 | 56 | 24 | $97/14$ |
| $b=9$ residual representative | 1,023 | 758 | 12 | $793/114$ |
| $b=10$ residual representative | 562 | 368 | 16 | $238/33$ |
| $b=11$ residual representative | 22,698 | 10,368 | 173 | $2544/359$ |
| $b=12$ residual representative | 16,368 | 5,920 | 144 | $761/104$ |
| Twelve-atom witness | 7 | 4 | 4 | $7$ |
| Fourteen-atom witness | 37 | 16 | 16 | $29/4$ |
| Sixteen-atom witness | 176 | 48 | 48 | $22/3$ |
| **Total** | **40,964** | **17,538** | **437** | |

In each case the recorded primitive mass vector occurs among the maximizing solutions in this check. Program C also reconstructs the three attainment words from the prescribed contacts and tests both negative controls.

### 12.3. Geometric and combinatorial checks

Program D compares physical and compressed weights, passage inequalities and the circle bound with rational inputs. Its second part integrates by tracking the lengths and first moments below a threshold in the piecewise linear distribution of $\phi$. Program E compares the bit tests with explicit selections, covers and lattice operations. The counts are visits and may include repetitions.

| Check | Count | Detail |
|---|---:|---|
| Physical realization against compressed weight | 2,046 | Uniform and varying masses, plus four words |
| Passage circumferences | 9,205 | 1,540 below two |
| Edge comparisons | 36,820 | Four per circumference |
| Gap configurations and convexity | 64,904 | 16,597 below two |
| Separately constructed tight circle cases | 637 | 196 below two |
| One-atom-per-row choices | 45,218 | Two batches of 35,178 and 10,040 |
| Path incidence comparisons | 513,720 | Including double hits |
| Direct cover comparisons | 2,842 | 136 first succeed at three choices |
| Pairs of switch paths | 36,731 | 8,013 incomparable |
| Off-chain active path checks | 92 | Including the cover restriction |

These checks agreed. The explicit example of §8.3 is a further check of how the active set must be handled.

### 12.4. Weaker filters and two unreproduced historical counts

Program F also varies the primary choice filter at excess nine and ten. In the single-choice version it returns false immediately after an unsuccessful single-choice test. In the version without choice filters it replaces `fails` by a function returning false. Both retain the initial analytic admission tests.

| Search variant | $b=9$ tie spaces | $b=10$ tie spaces | Reproduction status |
|---|---:|---:|---|
| Primary A | 30,554 | 120,737 | Reproduced |
| Single-choice exclusions only | 54,449 | 225,089 | Reproduced |
| No selection-based exclusions | 394,662 | 1,752,152 | Reproduced |
| Earlier auxiliary counts | 392,294 | 1,745,357 | **HOLD** |

The two specified weaker variants give the same respective residual maxima $793/114$ and $238/33$. The exact earlier auxiliary implementation and its pruning choices were unavailable. Reproduction of its two counts remains open. The proof uses neither historical count.

## 13. Reference editions and scope

The two entries below identify the audited English editions used here. A byte-for-byte comparison confirmed the correspondence between the audited and public editions of [2]. A separate public edition of [1] and the external publication status of both references remain unverified.

**[1]** *Sharp ordered trimming for five labels with eleven and twelve atoms*. Audited English edition of 24 December 2026, 76,724 bytes and 1,327 LF characters.

- `05-five-label-small-budget-counterexample-and-sharp-eleven-twelve-atom-values-english-audited-2026-12-24.md`
- SHA-256 `0e87b39739fde6cd13de9a5536ffc1cbbd9c0e5c50f0356b820860b66fa90dac`

Theorem 1 in §1.1 supplies the twelve-atom base and the eleven-atom exception. Sections 1.2 and 1.3 specify the comparison rule and ties. Sections 3–5 and Appendix B give the preceding order reduction and base certificate. The classification in its Theorem 2 concerns eleven atoms.

**[2]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Audited English edition of 25 December 2026, manuscript heading dated 24 December 2026, 90,706 bytes and 1,195 LF characters.

- `05-small-dimension-atomic-budget-structural-reduction-english-audited-2026-12-25.md`
- SHA-256 `9ac5ce81fb7b0ac6e7d811cd334d312a992e6f13a5868bfac45876926861d0a9`

In [2] the symbol $N$ counts adjacent comparisons. Here it counts permitted atoms as in [1]. Section 2.1 of [2] gives the independent construction (A3), §3.1 the prefix descents, and §§6.1 and 11.3–11.4 background for passage and packing. Its structural theorem for five labels assumes $b\ge9593$. The present upper bound invokes no principal-atom or optimal-descent structure from that range.

**Public edition of [2].** `05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md` (SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`). The only changes replace the machine identifier with `the local verification machine` in four places.

## 14. Source integrity and reproduction

All seven source blocks below are plain ASCII Python with LF line endings. Each digest covers the code alone from the first byte after the opening fence through the LF immediately before the closing fence. Keep spaces, blank lines and the final LF. The primary certificate in A is reproduced verbatim. B contains the independent full implementation. C–F provide the supplementary checks and controlled variants. G is a driver for this edition. Only Python's standard library is required. The recorded full calculations used Python 3.13.15 with assertions enabled.


| Block | Bytes | LF | SHA-256 |
|---|---:|---:|---|
| A | 8605 | 257 | `9819a6396df13d7b04620f240dbdd2eda4131031ac07cf257fe18c47535bf828` |
| B | 14632 | 394 | `7a78f05aebd3a49afc38ca180e63f126ee36dbbb2716b16a50aedc42989a75f3` |
| C | 8889 | 217 | `1152a4e89ac27ca8b62cc22f5bfd3c6fe424d790bf5f760849df95eeebe03300` |
| D | 5348 | 144 | `951574d653f7d634c208b593c38d8b79e46255568df0393c64cebdea12905a56` |
| E | 5330 | 142 | `9ae3c8da845217c204bd69689ea97f0980827a75fcc15a025040fc91a6416664` |
| F | 791 | 15 | `ef4968e2f10fa4e45a497a03ad1276ff694137cacd7917de3e67e66282d5af2e` |
| G | 1666 | 39 | `e4e9aea14ff31459c01ece7c49ff09844f833d26866a0f7bad81a6ed629457ca` |

### 14.1. Running the checks

Programs A and B are independent standalone scripts. C is standalone as well. To run any block A through F from the original note, extract only the source in G as `reproduce.py`, check its digest against the table, and use the following command with the note's filename and a single program letter.

```text
python3 -I -B -S reproduce.py NOTE.md A
```

Use B for the second full search, C for the cut and bordered checks, D for passage and circle checks, E for selection and lattice checks, and F for the base and weaker filters. The driver checks the six program digests before executing the requested code. D loads the definitions in B and C. E additionally loads A's definitions. F makes the indicated changes to verified source strings in memory. Run only reviewed code. These scripts require no data files beyond the note when using the driver.

A reports the budget, profile count, the four subsequent counts from §11.1, residual maximum, number of maximizing triples and first triple. B prints progress and a final line per budget. On its final line the two initial counts follow the budget, then a seven-entry list whose final three entries are the last three columns of §11.2. In A and B each triple consists of the row sizes, the four predecessor-count sequences and the primitive masses in row order. The contact words in §2 give masses in physical order. C uses indices 0 through 4 for the residual representatives in increasing budget order, followed by indices 5 through 7 for the three witnesses.

## Appendix A. Primary integer certificate

```python
from itertools import combinations_with_replacement as cwr
from math import gcd
from functools import cache

@cache
def steps(a,b):
    return [(t,sum(1<<j for j in range(a-1) if t[j]<t[j+1]),sum(1<<(j-1) for j in set(t) if 0<j<b)) for t in cwr(range(b+1),a)]
def gen(b,c=(),p=(),need=0):
    if not c:
        for a in range(1,b+2):
            if 2*(a-1)<=b+1:yield from gen(b+1-a,(a,),(),(1<<(a-1))-1)
    elif len(c)==5:
        if not b and not need and c<=c[::-1]:yield c,p
    else:
        for m in range(max(need.bit_count(),1),b+2):
            if len(c)==4 and (b+1!=m or c[0]>m or m>c[-1]+1):continue
            for t,l,r in steps(c[-1],m):
                if need&~l==0:yield from gen(b+1-m,c+(m,),p+(t,),((1<<(m-1))-1)^r)

from fractions import Fraction as F
def g(i): return F(2*i,i+1)
def jof(c,p):
    z=0;idx=0
    for i,f in enumerate(p):
        idx=f[idx]
        if idx==c[i+1]:idx=0;z+=1
    return z
def ttree(c,p):
    out=[]
    for i,a in enumerate(p):
        out.append(len(set(a))-1-int(a[0]==0 and a[-1]==c[i+1]))
    return tuple(out)

def ranges(c,p):
    for i,t in enumerate(p):
        if t[0]==0 and t[-1]==c[i+1]:
            if not i or not any(0<u<c[i] for u in p[i-1]):return False
        if t[0]>0 and t[-1]<c[i+1]:
            if i==3 or p[i+1][0]==p[i+1][-1]:return False
    return True


@cache
def hit(ts,par,K):
    return sum(g(t) for t in ts)>(4*K-25 if par else 25*(1-25/(4*K)))
def use(c,p,K):
    j=jof(c,p)
    if not ranges(c,p) or j>1:return False
    ts=tuple(sorted(ttree(c,p)))
    return hit(ts,j,K)
def dag(c,p):
    n=sum(c); off=[0]
    for m in c:off.append(off[-1]+m)
    codes=[]
    def rec(i,a,z,S):
        base=1<<off[i]
        if i<4:
            m=c[i+1]
            for j in range(a,c[i]):
                k=p[i][j]
                if k<m and (j==c[i]-1 or p[i][j+1]>k):
                    rec(i+1,k,z|((j+1)<<(5*i)),S+base*((2<<j)-(1<<a)))
            if p[i][-1]<m:return
        codes.append((z|(((15*33825)&-(1<<(5*i))) if i<4 else 0),S+base*((1<<c[i])-(1<<a))))
    for i in range(5):
        if not i or p[i-1][0]:rec(i,0,0,0)
    rows=[(1<<s)-(1<<r) for r,s in zip(off,off[1:])]
    D=[(z,x,sum(1<<i for i,g in enumerate(rows) if x&g==g)) for z,x in codes]
    P=[]
    for z,x,h in D:
        for zz,y,w in D:
            if w&~h==0:continue
            m=y&~x; r=x&~y
            i=0
            for g in rows:
                if g&m==g:i+=1
                if g&r:i-=1
            if i>0 or i==0 and any((m&g and m&g!=g) or (r&g and r&g!=g) for g in rows):break
        else:P.append((z,x))
    return sorted(P),off

@cache
def unit(c):
    n=sum(c);start={sum(c[:i]) for i in range(5)}
    return (tuple(int(i in start) for i in range(n)),)+tuple(tuple(int(i==k)-int(i+1==k) for i in range(n)) for k in range(1,n) if k not in start)
def sub(x,y,a,b):
    if not b:return x
    d=gcd(a,b);a//=d;b//=d
    return tuple(a*u-b*v for u,v in zip(x,y))
def tie(B,inc,dec):
    H=[sum(x[j] for j in inc)-sum(x[j] for j in dec) for x in B]
    for k in range(1,len(B)):
        if H[k]:
            if H[k]<0:H=[-v for v in H]
            return tuple(sub(x,B[k],H[k],H[i]) for i,x in enumerate(B) if i!=k)
    return () if H[0] else B

@cache
def marks(c):
    u=1
    for i in c:u*=i
    H=(1<<u)-1
    z=1;r=[]
    for y in c:
        C=H//((1<<(z*y))-1)*((1<<z)-1)
        r.extend(C<<(j*z) for j in range(y))
        z*=y
    return H,r
def bits(x):
    while x:
        j=x&-x;yield j.bit_length()-1;x^=j

def cross(c,p,ax,off):
    H,rows=marks(c)
    C=[0]*sum(c);D=C.copy()
    for i,t in enumerate(p):
        a=off[i];b=off[i+1];r=0
        for j,k in enumerate(t):
            C[a+j]=sum(rows[b:b+k])
            for l in range(k):D[b+l]|=rows[a+j]
    B=[s|t for s,t in zip(C,D)]
    q=[H,0,0,0,0,0]
    for a,b in zip(off,off[1:]):
        r=s=H
        for i in range(a,b):r&=B[i];s&=C[i]&D[i]
        for j in (s,r):
            if j:
                for h in range(5,0,-1):q[h]|=q[h-1]&j
    Z=0;X=[];A=[];V=[]
    full=(1<<sum(c))-1
    for x in ax:
        f=H
        for j in bits(x^full):
            f&=B[j]
            if not f:break
        Z|=f
        a=b=d=e=0
        for j in bits(x):
            v=rows[j];e|=d&v;d|=b&v;b|=a&v;a|=v
        A.append(a);X.append(b)
        V.append(q[5]|(q[4]&a)|(q[3]&b)|(q[2]&d)|(q[1]&e))
    return H,Z,A,X,[v|(b&Z) for v,b in zip(V,X)]
def tester(c,p,ax,off):
    H,Z,A,X,V=cross(c,p,ax,off)
    def test(U,k):
        if len(U)<=k:return True
        if k==1:
            y=H
            for x in U:y&=x
            return bool(y)
        f=U[0]
        while f:
            bit=f&-f
            if test([x for x in U if x&bit==0],k-1):return True
            f^=bit
        return False
    cache={}
    def fails(mask):
        if mask in cache:return cache[mask]
        t=H;v=Z
        for i in bits(mask):t&=V[i];v&=A[i]
        if t:cache[mask]=True;return True
        if not v:cache[mask]=False;return False
        L=sorted(set(v&X[i] for i in bits(mask)),key=int.bit_count)
        if not L[0]:cache[mask]=False;return False
        lp=[x for j,x in enumerate(L) if all(x&y!=y for y in L[:j])]
        cache[mask]=test(lp,3 if sum(c)>=16 else 2)
        return cache[mask]
    return fails
def test(c,p,stats):
    P,off=dag(c,p)
    rank=max(sum(c[1::2])-2,sum(c[::2])-3)
    if len(P)<=rank:return
    W=[z for z,x in P];A=[x for z,x in P];m=len(A)
    full=(1<<sum(c))-sum(1<<i for i in off[:-1])-1
    N=[[] for _ in W];U=[0]*m;n=[0]*m;idx=set(W)
    M=range(sum(c))
    fails=tester(c,p,A,off) if sum(c)>=14 else lambda _:False
    if fails((1<<m)-1):return
    low=[sum(1<<j for j,y in enumerate(W) if not (x-y)&0x84210) for x in W]
    up=[sum(1<<j for j,y in enumerate(W) if not (y-x)&0x84210) for x in W]
    for i in reversed(range(m)):
        a=W[i];u=A[i]
        for j in range(i+1,m):
            q=W[j]-a
            if q&0x84210:continue
            if any((w:=q&f) and w!=q and a+w in idx and W[j]-w in idx for f in (31,1023,32767)):continue
            v=A[j]
            P1=u&~v;P2=v&~u
            zz=full&((P1^2*P1)|(P2^2*P2))
            f=sum((31<<k) for k in (0,5,10,15) if q&(31<<k))
            mask=sum(1<<j0 for j0,x in enumerate(W) if not (((a&f)-(x&f))&0x84210) or not (((x&f)-(W[j]&f))&0x84210))
            N[i].append((j,zz,q,mask))
            U[i]|=zz|U[j];n[i]=max(n[i],n[j]+1)
    if max(n)<rank:return

    X=[tuple(i for i in M if (mask>>i)&1==0) for mask in A]
    E=tuple((off[i]+j,off[i+1]+k) for i,t in enumerate(p) for j,z in enumerate(t) for k in range(z))
    def cost(y):return sum(y[i]*y[j] for i,j in E)
    def Q(x,y):return sum(x[i]*y[j]+y[i]*x[j] for i,j in E)
    def out(x,t):return sum(x[l] for l in t)
    def solve(B,i):
        stats[1]+=1
        H=[];U=X[i];R=0
        for y in B[1:]+B[:1]:
            z=y
            for x,h in H:
                z=sub(z,x,h,Q(z,x))
            f=cost(z)
            if f<=0:return
            d=gcd(*z)
            if d>1:z=tuple(v//d for v in z);f//=d*d
            H.append((z,2*f))
        stats[2]+=1
        v=1;x=(0,)*sum(c)
        for y,a in H:
            b=out(y,U)
            if not b:continue
            h=gcd(v,a)
            x=tuple((a//h)*i+(2*b*(v//h))*j for i,j in zip(x,y))
            v*=a//h
        if min(x)<=0:return
        r=out(x,U)
        if not r or any(out(x,t)<r for t in X):return
        stats[3]+=1
        assert cost(x)==v*r
        yield r,v,tuple(t//gcd(*x) for t in x)

    def walk(i,need,t,t0,H,C):
        if not need and t<=0 and not fails(H&low[i]):
            B=unit(c)
            for u,v in C:
                B=tie(B,tuple(bits(u)),tuple(bits(v)))
                if not B:return
            yield from solve(B,i)
        for j,zz,q,mask in N[i]:
            if n[j]+1<t or need&~(zz|U[j]):continue
            if q<t0 and W[j]-t0 in idx and all(((t0>>z)&31)==0 or ((q>>z)&31)==0 for z in (0,5,10,15)):continue
            if not fails(H&mask):
                yield from walk(j,need&~zz,t-1,q,H&mask,C+((A[i]&~A[j],A[j]&~A[i]),))
    for i in range(m):
        if n[i]>=rank and U[i]==full and not fails(up[i]):
            yield from walk(i,full,rank,0,up[i],())

def check(b):
    K=F(7) if b==8 else F(29,4) if b<=10 else F(22,3)
    z=[0]*4;u=0;v=1;sol=set();cnt=0
    for c,p in gen(b):
        cnt+=1
        if b>8 and not use(c,p,K):continue
        z[0]+=1
        for a,d,x in test(c,p,z):
            if a*v>d*u:u,v=a,d;sol.clear()
            if u*d==v*a:sol.add((c,p,x))
    print(b,cnt,z,F(u,v),len(sol),sorted(sol)[:1],flush=True)
    assert F(u,v)<=K
for b in range(8,13):check(b)
```

## Appendix B. Independent full enumeration

```python
from itertools import product, combinations, combinations_with_replacement, accumulate
from functools import cache
from math import gcd, lcm, comb, prod
from collections import Counter
from fractions import Fraction
from bisect import bisect_right
@cache
def plans(N,rows):
    if rows==1:return [(N,)]
    return [(k,)+a for k in range(1,N-rows+2) for a in plans(N-k,rows-1)]
@cache
def mob(c):
    return sum((-1)**(sum(c)-sum(v))*prod(comb(a-1,x-1) for a,x in zip(c,v))*prod(comb(d+z,z) for d,z in zip(v,v[1:])) for v in product(*(range(1,a+1) for a in c)))
@cache
def shuf(a,b):
    res=[]
    for l in combinations(range(a+b),a):
        r=tuple(j for j in range(a+b) if j not in l)
        # An unsplit consecutive pair in one projection must be split in the other
        z=sum(1<<i for i in range(a-1) if l[i]+1==l[i+1])
        u=sum(1<<i for i in range(b-1) if r[i]+1==r[i+1])
        left=tuple(k-j for j,k in enumerate(l))
        right=tuple(k-j for j,k in enumerate(r))
        t=min(a-z.bit_count(),b-u.bit_count())-1
        res.append((z,u,left,right,t))
    return res
@cache
def place(a,b,need,final):
    return [(p,q,v,t) for z,v,p,q,t in shuf(a,b) if not z&need and (not final or not v)]
def entries(c):
    e,d,f,h,j=c
    for a,aa,v,x in place(e,d,(1<<(e-1))-1,False):
        for b,bb,w,y in place(d,f,v,False):
            for i,ii,o,z in place(f,h,w,False):
                for k,kk,u,t in place(h,j,o,True):
                    yield (a,b,i,k),(aa,bb,ii,kk),(x,y,z,t)
def diagrams(b):
    for c in plans(5+b,5):
        if c>c[::-1]:continue
        if any(u>v+w+1 for v,u,w in zip((0,)+c,c,c[1:]+(0,))):
            assert not mob(c)
            continue
        ctr=0
        for p,q,t in entries(c):
            ctr+=1
            yield c,p,q,t
        assert ctr==mob(c),(c,ctr,mob(c))
def stage(c,p,q):
    # prefix minima with all row states
    last=(0,)*c[0]
    for right in q:
        low=last[-1]
        last=tuple(min(last[k-1],low+1) if k else low+1 for k in right)
    return last[-1]
def width(c,p,q):
    # Reject cost range one solely from one neighboring row
    for a,L,R,n,m in zip(c,(None,)+q,p+(None,), (0,)+c,c[1:]+(0,)):
        u=L[-1]-L[0] if L else 0
        v=R[-1]-R[0] if R else 0
        if u==n and n and not v or v==m and m and not u:return False
    return True
def Kmax(b):
    return ((7,1) if b==8 else (29,4) if b<11 else (22,3))
scale=lcm(*range(1,15))
gamma=[2*i*scale//(i+1) for i in range(14)]
def feasible(c,p,q,t,b):
    s,h=Kmax(b)
    g=sum(gamma[j] for j in t)
    if g*h<=(4*s-25*h)*scale and 4*s*g<=(100*s-625*h)*scale:return False
    if not width(c,p,q):return False
    j=stage(c,p,q)
    return j<=1 and ((g*h>(4*s-25*h)*scale) if j else (4*s*g>(100*s-625*h)*scale))
def make(c,p,q):
    # Directed Hasse diagram of atoms w.r.t. same/adjacent rows
    # weighted paths represented by indices, P masks, and switch coordinates from actual incidence
    pos=tuple(accumulate(c,initial=0))
    n=pos[-1]
    row=tuple(((1<<a)-1)<<s for a,s in zip(c,pos))
    edges=[[] for _ in range(n)]
    source=set(range(n))
    inc=[]
    for i,a in enumerate(c):
        for j in range(a-1):
            edges[pos[i]+j].append(pos[i]+j+1)
            source.discard(pos[i]+j+1)
        if i<4:
            for k,l in enumerate(q[i]):
                if l and (not k or q[i][k-1]<l):
                    edges[pos[i]+l-1].append(pos[i+1]+k)
                    source.discard(pos[i+1]+k)
    paths=[[] for _ in range(n)]
    for j in range(n-1,-1,-1):
        if edges[j]:paths[j]=[(1<<j)|s for x in edges[j] for s in paths[x]]
        else:paths[j]=[1<<j]
    allp=[u for s in source for u in paths[s]]
    # simplex lower bound for A-B, no tuple order assumption
    masks=[]
    whole={s:tuple(v for v in row if (s&v)==v) for s in allp}
    for b in allp:
        for a in allp:
            if a==b:continue
            f=sum(1 for r in whole[a] if r&b==0)
            if not f:continue
            neg=b&~a
            m=sum(1 for r in row if r&neg)
            if f>m or f==m and any((r&neg and r&neg!=r) or (r&(a&~b) and r&(a&~b)!=r) for r in row):break
        else:masks.append(b)
    # 0 before, c_i+1 after
    def coord(s):
        lo=bisect_right(pos,(s&-s).bit_length()-1)-1
        hi=bisect_right(pos,s.bit_length()-1)-1
        return tuple(0 if i<lo else c[i]+1 if i>=hi else (s&row[i]).bit_length()-pos[i] for i in range(4))
    items=sorted((coord(s),s) for s in masks)
    return pos,row,items,allp

def indices(x):
    while x:
        j=x.bit_length()-1
        yield j
        x^=1<<j
@cache
def choices(c):
    # lexicographic product, explicit assignment involving all five rows
    n=sum(c)
    a=[0]*n
    ptr=tuple(accumulate(c,initial=0))
    for mask,sel in enumerate(product(*(range(x,y) for x,y in zip(ptr,ptr[1:])))):
        for z in sel:a[z]|=1<<mask
    return (1<<prod(c))-1,tuple(a)
def varfilter(c,p,q,pos,paths,b,allp):
    omega,chosen=choices(c)
    # direct comparison sets with previous and next rows
    nxt=[sum(chosen[pos[i+1]:pos[i+1]+k]) for i,t in enumerate(p) for k in t]+[0]*c[-1]
    prv=[0]*c[0]+[sum(chosen[pos[i]+k:pos[i+1]]) for i,t in enumerate(q) for k in t]
    safe=[omega^(a|d) for a,d in zip(prv,nxt)]
    eligible=0
    allbits=(1<<pos[-1])-1
    for P in allp:
        rejected=0
        for atom in indices(allbits-P):
            rejected|=safe[atom]
        eligible|=omega^rejected
    # binary counter for single selections. Distinct atoms per row have disjoint marks.
    def add(triple,v):
        x,y,z=triple
        return (x^v,y^(x&v),z^(x&y&v))
    bitsq=(0,0,0)
    for i in range(5):
        ok=two=omega
        for j in range(pos[i],pos[i+1]):
            ok&=(prv[j]|nxt[j])
            two&=prv[j]&nxt[j]
        bitsq=add(add(bitsq,ok),two)
    A,B,C=bitsq
    ge1=A|B|C
    ge2=B|C
    ge3=C|(A&B)
    ge4=C
    ge5=C&(A|B)
    once=[];twice=[];single=[]
    for P in paths:
        hits=0,0,0
        for j in indices(P):hits=add(hits,chosen[j])
        u,v,w=hits
        one=u|v|w
        two=v|w
        once.append(one)
        twice.append(two)
        single.append((eligible&two)|ge5|(ge4&one)|(ge3&two)|(ge2&((u&v)|w))|(ge1&w))
    # direct search from an uncovered path for a double hit, with no minimal-set filtering
    def cover(need,r):
        if not need:return True
        if r==1:
            s=omega
            for y in need:s&=y
            return bool(s)
        if len(need)<=r:return True
        z=min(need,key=int.bit_count)
        for a in indices(z):
            mk=1<<a
            if cover([x for x in need if not x&mk],r-1):return True
        return False
    memo={}
    def reject(upper):
        if upper in memo:return memo[upper]
        sm=omega
        cand=eligible
        for j in indices(upper):
            sm&=single[j]
            cand&=once[j]
            if not (sm|cand):break
        ok=bool(sm)
        if not ok and cand:
            need={twice[j]&cand for j in indices(upper)}
            ok=0 not in need and cover(need,3 if b>=11 else 2)
        memo[upper]=ok
        return ok
    return reject

def nodeprofile(c,p,q,t,b,stats,solve=None,cmp=False):
    low=max(c[0]+c[2]+c[4]-3,c[1]+c[3]-2)
    pos,rows,items,allp=make(c,p,q)
    m=len(items)
    if m<=low:return
    stats[0]+=1
    P=tuple(y for x,y in items)
    W=tuple(x for x,y in items)
    full=(1<<m)-1
    if b>8:
        fails=varfilter(c,p,q,pos,P,b,allp)
        if fails(full):return
    else:
        fails=lambda x:False
    stats[1]+=1
    # tuple comparison, with non-packed switch coordinates
    below=[];above=[]
    for a,d,e,f in W:
        below.append(sum(1<<j for j,(x,y,z,v) in enumerate(W) if x<=a and y<=d and z<=e and v<=f))
        above.append(sum(1<<j for j,(x,y,z,v) in enumerate(W) if x>=a and y>=d and z>=e and v>=f))
    # Build the coordinate derivatives of the path function at actual row cuts
    # at a cut, increasing the prefix increases the previous atom, lowers next atom
    cuts=[i for h,j in zip(pos,pos[1:]) for i in range(h,j-1)]
    last=[y-1 for y in pos[1:]]
    attrs=[tuple(((w>>j)&1)-((w>>(j+1))&1) for j in cuts)+(sum((w>>j)&1 for j in last),) for w in P]
    req=(1<<b)-1
    links=[[] for x in W]
    span=[0]*m
    dep=[0]*m
    # descend from maximum to minimum, use all possible two-point decompositions via indicator vectors
    for j in range(m):
        for i in indices(below[j]^(1<<j)):
            mid=(above[i]&below[j])^((1<<i)|(1<<j))
            lo,hi=P[i]&P[j],P[i]|P[j]
            blocked=False
            if mid:
                rr=set()
                for z in indices(mid):
                    y=P[z]
                    if y&lo==lo and y|hi==hi:
                        if y in rr:
                            blocked=True;break
                        rr.add((hi^lo)^y)
            if blocked:continue
            # clamp by testing for a strictly intermediate coordinate vector
            diff=[a for a in range(4) if W[j][a]!=W[i][a]]
            allowed=below[i]|above[j]
            for a in indices(full^allowed):
                if all(W[a][v]<=W[i][v] for v in diff) or all(W[a][v]>=W[j][v] for v in diff):
                    allowed|=1<<a
            changed=sum(1<<v for v in range(b) if attrs[j][v]!=attrs[i][v])
            span[j]|=span[i]|changed
            dep[j]=max(dep[j],1+dep[i])
            links[j].append((i,allowed,changed))
    if max(dep)<low:return
    stats[2]+=1
    prepare=None
    def walk(j,upper,req,C):
        nonlocal prepare
        if not req and len(C)>low and not fails(upper&above[j]):
            stats[3]+=1
            if solve:
                if prepare is None:prepare=solve(c,p,q,pos,allp,attrs,stats)
                yield from prepare(C)
        for i,allow,adj in links[j]:
            if len(C)+dep[i]<low or req&~(span[i]|adj):continue
            upper1=upper&allow
            if not fails(upper1):
                yield from walk(i,upper1,req&~adj,C+(i,))
    for j in range(m):
        if dep[j]>=low and span[j]==req and not fails(below[j]):
            yield from walk(j,below[j],req,(j,))

def linear(c,p,q,pos,allp,attrs,count):
    n=pos[-1]
    b=n-5
    directed=[(pos[i]+j,pos[i+1]+k) for i,edge in enumerate(p) for j,a in enumerate(edge) for k in range(a)]
    def solve(C):
        # row echelon of constraints in cumulative-mass variables with h last
        piv={}
        A=attrs[C[0]]
        for e in C[1:]:
            eq=[a-t for a,t in zip(A,attrs[e])]
            for j in range(b+1):
                w=eq[j]
                if not w:continue
                if j==b:return
                vec=piv.get(j)
                if vec is None:
                    if abs(w)>1:
                        g=gcd(*eq)
                        if g>1:eq=[x//g for x in eq]
                    piv[j]=eq
                    break
                v=vec[j]
                for i in range(j+1,b+1):
                    eq[i]=v*eq[i]-w*vec[i]
                eq[j]=0
        count[4]+=1
        # common scaling of the free basis by product of diagonal entries
        d=b+1-len(piv)
        scale=prod(abs(x[k]) for k,x in piv.items())
        zero=(0,)*d
        Y=[zero]*(b+1)
        free=d
        for j in range(b,-1,-1):
            line=piv.get(j)
            if line is None:
                free-=1
                Y[j]=(0,)*free+(scale,)+(0,)*(d-free-1)
            else:
                v=line[j]
                val=[0]*d
                for i in range(j+1,b+1):
                    w=line[i]
                    if w:
                        for k,x in enumerate(Y[i]):val[k]-=w*x
                if abs(v)>1:assert all(x%v==0 for x in val)
                Y[j]=tuple(x//v for x in val)
        # construct mass columns via differences, Q by summing over ordered inversion pairs
        x=[]
        t=0
        for size in c:
            r=zero
            for j in range(size):
                l=Y[t] if j+1<size else Y[b]
                x.append(tuple(a-z for a,z in zip(l,r)))
                r=l
                t+=int(j+1<size)
        coeff=[0]*d
        coeff[-1]=5*scale
        for i,v in enumerate(A):
            if v:
                for j,a in enumerate(Y[i]):coeff[j]-=v*a
        # Each column gives one admissible displacement of all atom masses
        col=list(zip(*x))
        pairs=[[(j,a[i]) for i,j in directed if a[i]] for a in col]
        mat=[[sum(z*col[j][k] for k,z in row) for j in range(d)] for row in pairs]
        H=[[mat[i][j]+mat[j][i] for j in range(d)]+[2*coeff[i]] for i in range(d)]
        # Sylvester via fraction-free elimination of leading minors
        prev=1
        for s in range(d):
            h=H[s];v=h[s]
            if v<=0:return
            for i in range(s+1,d):
                m=H[i];k=m[s]
                for j in range(s+1,d+1):
                    u=v*m[j]-k*h[j]
                    if prev!=1:assert not u%prev
                    m[j]=u//prev
            prev=v
        count[5]+=1
        # back substitution for det(Q) times solution
        scalez=prev
        raw=[0]*d
        for i in range(d-1,-1,-1):
            m=H[i]
            a=m[d]*scalez-sum(m[j]*raw[j] for j in range(i+1,d))
            assert a%m[i]==0
            raw[i]=a//m[i]
        if raw[-1]<=0:return
        result=[]
        for v in x:
            z=sum(k*a for k,a in zip(v,raw))
            if z<=0:return
            result.append(z)
        common=scale*raw[-1]
        assert all(sum(result[j:k])==common for j,k in zip(pos,pos[1:]))
        deleted=sum(v*a for v,a in zip(coeff,raw))
        if deleted<=0:return
        T=5*common-deleted
        if any(sum(result[i] for i in indices(m))>T for m in allp):return
        for v,rhs in zip(col,coeff):
            assert sum(v[i]*result[j]+v[j]*result[i] for i,j in directed)==2*scalez*rhs
        assert sum(result[i]*result[j] for i,j in directed)==scalez*deleted
        count[6]+=1
        k=gcd(*result)
        yield Fraction(deleted,scalez),tuple(z//k for z in result)
    return solve
def independent(b,lim=0):
    top=Fraction(0);best=set()
    tot=admit=0;counts=[0]*7
    for c,p,q,t in diagrams(b):
        tot+=1
        if b>8 and not feasible(c,p,q,t,b):continue
        admit+=1
        for r,y in nodeprofile(c,p,q,t,b,counts,linear):
            assert r<=Fraction(*Kmax(b)),(c,p,r,y)
            if r>top:top=r;best.clear()
            if r==top:best.add((c,p,y))
        if lim and admit==lim:break
        if admit%100000==0:print('at',b,admit,top,counts,flush=True)
    print('complete',b,tot,admit,counts,top,len(best),sorted(best)[:1],flush=True)

for b in range(8,13): independent(b)
```

## Appendix C. Direct cuts, both negative controls and eight bordered checks

```python
from itertools import combinations
from math import gcd
from fractions import Fraction
from itertools import combinations_with_replacement,accumulate,product
from fractions import Fraction as R
from math import comb, lcm
def checkword(labels, weights, scale, expected=None):
    a=tuple(int(z)-1 for z in labels)
    n=len(a)
    assert n==len(weights) and min(weights)>0
    assert [sum(w for i,w in zip(a,weights) if i==j) for j in range(5)]==[scale]*5
    bylab=[[k for k,v in enumerate(a) if v==i] for i in range(5)]
    costs=[sum(weights[x]*weights[y] for x in bylab[i] for y in bylab[i+1] if y<x) for i in range(4)]
    prefixes=[list(accumulate((w if i==j else 0 for i,w in zip(a,weights)),initial=0)) for j in range(5)]
    m=0;d=0
    for cuts in combinations_with_replacement(range(n+1),4):
        k=(0,)+cuts+(n,)
        h=sum(prefixes[j][k[j+1]]-prefixes[j][k[j]] for j in range(5))
        if h>m:m=h;d=0
        if h==m:d+=1
    e=[0]*n;f=[0]*n
    for u in range(n):
        i=a[u]
        e[u]=weights[u]+max([e[v] for v in range(u) if a[v] in (i-1,i)]+[0])
    for i in range(1,5):
        for u in bylab[i]:
            f[u]=min(f[v]+(v>u) for v in bylab[i-1])
    C=R((5*scale-m)**2,sum(costs))
    if expected is not None:assert C==expected
    J=min(f[v] for v in bylab[4])
    print(labels,'h',scale,'cuts',comb(n+4,4),'wins',d,'T',m,'E',costs,'C',C,'J',J,'Trel',max(e))
    assert m==max(e)
    return C
def standard(ti,unit):
    def g(t):return R(2*t,t+1)
    d=[int(g(t)*unit/5) for t in ti]+[0]
    cats=[]
    for i in range(5):
        h=unit-d[i-1]-d[i]
        if i==2:
            target=(5*unit-sum(d))//2
            after=target-(2*unit-d[3])
            cats+=[(3,h-after)]
            at=len(cats)
            cats+=[(3,after)]
        else:cats+=[(i+1,h)]
        if d[i]:
            v=d[i]//ti[i];cats+=[(i+2,v),(i+1,v)]*ti[i]
    cats=cats[at:]+cats[:at]
    return (''.join(str(x) for x,y in cats),[y for x,y in cats],unit)
W5=[('343451212323',[1,1,1,4,5,4,1,1,3,1,1,2],5,R(7)),('34345451212323',[3,2,2,6,2,2,8,8,2,2,6,2,2,3],10,R(29,4)),('3434545121212323',[4,3,3,9,3,3,12,11,2,2,2,2,8,3,3,5],15,R(22,3)),('34345123454512323',[80,55,55,124,38,198,57,4,38,38,38,179,57,143,55,55,61],255,R(761,104))]
def decode(text,weights):
    a=tuple(int(i)-1 for i in text)
    order=tuple(tuple(j for j,x in enumerate(a) if i==x) for i in range(5))
    c=tuple(len(t) for t in order)
    p=tuple(tuple(sum(k<j for k in y) for j in x) for x,y in zip(order,order[1:]))
    q=tuple(tuple(sum(k<j for k in x) for j in y) for x,y in zip(order,order[1:]))
    vec=tuple(weights[x] for t in order for x in t)
    return c,p,q,vec
def chains(keys):
    def le(i,j):return all(a<=b for a,b in zip(keys[i],keys[j]))
    def walk(path):
        a=path[-1]
        B=[j for j in range(a+1,len(keys)) if le(a,j)]
        if not B:yield path
        for j in B:
            if all(k==j or not le(k,j) for k in B):
                yield from walk(path+(j,))
    yield from walk((0,))
data=[((1, 2, 3, 4, 3), ((0,), (2, 3), (0, 1, 4), (0, 0, 1, 2)), (33, 25, 8, 14, 9, 10, 9, 12, 6, 6, 6, 6, 21)),
((2, 3, 4, 3, 2), ((0, 1), (1, 2, 3), (1, 2, 3, 3), (0, 0, 1)), (196, 73, 73, 130, 66, 102, 14, 66, 87, 30, 181, 58, 58, 211)),
((2, 3, 5, 3, 2), ((0, 1), (2, 3, 4), (0, 1, 2, 3, 3), (0, 0, 1)), (61, 19, 19, 43, 18, 21, 18, 2, 18, 21, 18, 43, 19, 19, 61)),
((2, 3, 4, 4, 3), ((0, 1), (2, 3, 4), (0, 1, 2, 4), (0, 0, 1, 2)), (346, 83, 83, 293, 53, 161, 102, 15, 151, 102, 181, 73, 73, 73, 73, 283)),
((2, 3, 5, 4, 3), ((0, 1), (2, 3, 4), (0, 1, 2, 4, 4), (0, 0, 1, 2)), (198, 57, 57, 143, 55, 80, 55, 4, 55, 61, 55, 124, 38, 38, 38, 38, 179))]
for text1,wt,D,vt in W5[:3]:
    c,p,q,v1=decode(text1,wt)
    data.append((c,p,v1))
def bordered(A,Q):
    # solve against D=1 using arbitrary-pivot integer equations, scaling the rows retaining sign
    n=len(Q)
    r=len(A)
    t=n+r
    eq=[list(a)+[0]*r+[int(j>=4)] for j,a in enumerate(A)]
    for j,z in enumerate(Q):
        eq.append(z+[a[j] for a in A]+[0])
    for k in range(t):
        r=k
        while r<t and not eq[r][k]:r+=1
        if r==t:return None
        eq[k],eq[r]=eq[r],eq[k]
        src=eq[k]
        den=src[k]
        for j in range(k+1,t):
            row=eq[j]
            z=row[k]
            if not z:continue
            d=gcd(den,z)
            a=den//d;b=z//d
            for i in range(k+1,t+1):
                row[i]=a*row[i]-b*src[i]
    ret=[0]*t;den=1
    for j in range(t-1,-1,-1):
        row=eq[j]
        lhs=row[t]*den-sum(row[i]*ret[i] for i in range(j+1,t) if row[i])
        div=row[j]
        d=gcd(lhs,div)
        mult=div//d
        if mult!=1:
            for i in range(j+1,t):ret[i]*=mult
            den*=mult
        ret[j]=lhs//d
    if den<0:den=-den;ret=[-x for x in ret]
    return tuple(ret[:n]),den
def forms(c,p):
    n=sum(c)
    off=tuple(accumulate(c,initial=0))
    allsets=[]
    # direct enumeration of all nonempty contiguous intervals, with no start/end or block shortcut
    def gen(i,s,m):
        for a in range(s,c[i]):
            z=m
            for j in range(a,c[i]):
                z|=1<<(off[i]+j)
                allsets.append(z)
                if i<4:gen(i+1,p[i][j],z)
    for i in range(5):gen(i,0,0)
    active=[]
    for f in sorted(allsets,key=int.bit_count,reverse=True):
        if not any(r&f==f for r in active):active.append(f)
    def win(x,y):
        val=0;strict=False
        for i,j in zip(off,off[1:]):
            v=[((x>>t)&1)-((y>>t)&1) for t in range(i,j)]
            val+=min(v)
            strict|=max(v)>min(v)
        return val>0 or (val==0 and strict)
    filt=[m for m in active if all(not win(z,m) for z in active)]
    return allsets,filt
def rawcheck(idx,c,p,z):
    n=sum(c);b=n-5
    rank=max(c[0]+c[2]+c[4]-3,c[1]+c[3]-2)
    ptr=tuple(accumulate(c,initial=0))
    allsets,W=forms(c,p)
    H=[[0]*n for _ in range(n)]
    for i,t in enumerate(p):
        for a,e in enumerate(t):
            for j in range(e):H[ptr[i]+a][ptr[i+1]+j]=H[ptr[i+1]+j][ptr[i]+a]=1
    start=[tuple(int(ptr[r]<=j<ptr[r+1])-int(ptr[r+1]<=j<ptr[r+2]) for j in range(n)) for r in range(4)]
    out=[tuple(1-((w>>j)&1) for j in range(n)) for w in W]
    it=reg=valid=0;top=0;best=set()
    for m in range(rank+1,min(b+1,len(W))+1):
        for u in combinations(out,m):
            it+=1
            sol=bordered(start+list(u),H)
            if not sol:continue
            reg+=1
            v,h=sol
            if min(v)<=0:continue
            assert len({sum(v[i:j]) for i,j in zip(ptr,ptr[1:])})==1
            if any(sum(v[t] for t in range(n) if not (mask>>t)&1)<h for mask in allsets):continue
            valid+=1
            E=sum(sum(a*b for a,b in zip(v,row))*weight for row,weight in zip(H,v))//2
            val=Fraction(h*h,E)
            if val>top:top=val;best.clear()
            if val==top:
                d=gcd(*v)
                best.add(tuple(w//d for w in v))
    assert z in best,(z,top,best)
    print(idx,len(allsets),it,reg,valid,top,len(best),flush=True)
    return it

def offchain():
    c=(2,2,2,4,4)
    p=((0,1),(0,0),(0,2),(0,1,2,3))
    off=tuple(accumulate(c,initial=0))
    rows=[set(range(a,b)) for a,b in zip(off,off[1:])]
    weights=[4//a for a in c for j in range(a)]
    allsets,_=forms(c,p)
    value=lambda u:sum(v for j,v in enumerate(weights) if u>>j&1)
    total=max(map(value,allsets))
    assert total==13
    active={}
    for u in allsets:
        if value(u)!=total:continue
        S={j for j in range(off[-1]) if u>>j&1}
        assert all(R&S for R in rows)
        key=tuple(max(S&r)+1-off[i] for i,r in enumerate(rows[:4]))
        assert key not in active
        active[key]=S
    assert len(active)==12
    chosen={i+j for i,j in zip(off,(1,1,1,3,1))}
    zeros=set(range(off[-1]))
    for i,row in enumerate(p):
        for j,k in enumerate(row):
            for a in range(k):
                x,y=off[i]+j,off[i+1]+a
                if x in chosen:zeros.discard(y)
                if y in chosen:zeros.discard(x)
    assert zeros<=active[2,2,2,3]
    path=((1,2,1,1),(2,2,1,1),(2,2,1,2),(2,2,1,3),(2,2,2,3),(2,2,2,4))
    keys=sorted(active)
    assert tuple(keys.index(i) for i in path) in set(chains(keys))
    assert [len(active[i]&chosen) for i in path]==[2,3,3,2,3,4]
    assert len(active[1,2,1,3]&chosen)==1
    for a,b in zip(path,path[1:]):
        I=[i for i in range(4) if a[i]!=b[i]]
        for k in active:
            assert all(k[i]<=a[i] for i in I) or all(k[i]>=b[i] for i in I)
    print('off-chain example',total,len(active))

if __name__=="__main__":
    for d in W5:checkword(*d)
    for d,t in zip(W5,[(1,1,1,0),(1,1,1,1),(2,1,1,1)]):
        assert standard(t,d[2])==d[:3]
    checkword('121232343454545',[198,2,2,196,2,2,196,2,2,196,1,1,1,1,198],200,R(64,15))
    offchain()
    assert sum(rawcheck(i,*d) for i,d in enumerate(data))==40964
```

## Appendix D. Passage and circle checks

```python
def measure(c,p,q,y,scale,times,stats):
    assert len(y)==5 and all(sum(row)==scale and min(row)>0 for row in y)
    # greedy linear extension from pair orders, check physical vs passage
    f=[];v=[];e=[]
    pos=tuple(accumulate(c,initial=0))
    for i in range(5):
        m=[];a=[];energy=0
        for j,w in enumerate(y[i]):
            if not i:
                prior=0;cost=0
            else:
                prior=max(v[i-1][:q[i-1][j]],default=0)
                cost=min(F+(k>=q[i-1][j]) for k,F in enumerate(f[i-1]))
                energy+=w*sum(y[i-1][q[i-1][j]:])
            m.append(cost)
            a.append(w+max(prior,a[-1] if a else 0))
        f.append(m);v.append(a)
        if i:e.append(energy)
    T=max(map(max,v))
    J=min(f[-1]);E=sum(e)
    Tphysical=[0]*5
    left=[0]*5
    for step in range(sum(c)):
        i=max(i for i in range(5) if left[i]<c[i] and (i==0 or q[i-1][left[i]]<=left[i-1]) and (i==4 or p[i][left[i]]<=left[i+1]))
        Tphysical[i]=max(Tphysical[:i+1])+y[i][left[i]]
        left[i]+=1
    assert max(Tphysical)==T
    stats['words']+=1
    stats['J'+str(J)]+=1
    if E:
        X=T*(5*scale-T)
        if J==0:
            stats['J0 X small']+=X<4*scale**2
    pp=tuple(min(1+sum(x!=z for x,z in zip(t,t[1:])),1+sum(x!=z for x,z in zip(h,h[1:])))-1 for t,h in zip(p,q))
    G=sum(Fraction(2*i,i+1) for i in pp)
    assert G<=6
    if E:
        target=Fraction((5*scale-T)**2,E)
        if not J:assert target<=625/(4*(25-G))
        else:assert target<=(25+G/J)/4
        for K in (Fraction(29,4),Fraction(22,3)):
            if target>K:assert 2*E<scale*(5*scale-T)
    for Q in [T+i for i in times]:
        stats['radii']+=1
        stats['less2']+=int(Q<2*scale)
        epts=[[a-(Q-T)*b for a,b in zip(V,F)] for V,F in zip(v,f)]
        spts=[[k-h for k,h in zip(E1,Y)] for E1,Y in zip(epts,y)]
        for S,V in zip(spts,epts):
            assert V[-1]-S[0]<=Q and all(a<=b for a,b in zip(V,S[1:]))
        mu=[sum((u+w)*a for u,w,a in zip(st,en,ms)) for st,en,ms in zip(spts,epts,y)]
        tot=0
        for i in range(4):
            stats['edges']+=1
            for j,x in enumerate(epts[i]):
                for k,r in enumerate(spts[i+1]):
                    assert x<=r+(k<p[i][j])*Q
            loss=2*Q*(2*scale**3-scale*(mu[i+1]-mu[i])-2*Q*e[i])
            tot+=loss
            assert (pp[i]+1)*loss<=2*pp[i]*scale**4
            if (pp[i]+1)*loss==2*pp[i]*scale**4:stats['tight']+=1
        assert 4*Q*((5*scale-T+(Q-T)*J)*scale**2-Q*E)<=tot
def nonuniform(c,p,q,z):
    raw=[tuple(1+(z+j*j+2*j+i+sum(sum(t) for t in p))%7 for j in range(a)) for i,a in enumerate(c)]
    scale=lcm(*map(sum,raw))
    return tuple(tuple(t*(scale//sum(a)) for t in a) for a in raw),scale
def passagecheck():
    counts=Counter()
    for b in range(8,13):
        used=0
        for j,(c,p,q,t) in enumerate(diagrams(b)):
            if j%277:continue
            used+=1
            if used>220:break
            y,D=nonuniform(c,p,q,j)
            measure(c,p,q,y,D,[0,1,D//3,D,20*D+7],counts)
            D=lcm(*c)
            measure(c,p,q,[[D//a]*a for a in c],D,[0,1,D//2,3*D],counts)
    for w,h,D,k in W5:
        c,p,q,z=decode(w,h)
        u=tuple(accumulate(c,initial=0))
        measure(c,p,q,[z[x:y] for x,y in zip(u,u[1:])],D,[0,1,D,D*10],counts)
    print(counts)
passagecheck()
from itertools import combinations,product
from functools import cache
from fractions import Fraction as R
from collections import Counter
@cache
def weak(n,c):
    if c==1:return ((n,),)
    return tuple((x,)+y for x in range(n+1) for y in weak(n-x,c-1))
def gain(m,g):
    d=sum(m)
    n=d+sum(g)
    s=2*d*d
    ends=[]
    a=0
    for b,r in zip(m,g):
        a+=b
        ends.append(a)
        a+=r
    assert a==n
    events=Counter()
    area=sum(x*x for x in m)
    for e,p in zip(ends,m):
        v=area+sum(2*w*((e-x)%n) for w,x in zip(m,ends))
        events[v]+=1
        events[v+2*n*p]-=1
    h=s;mom=0;count=0;low=0
    for high in sorted(events):
        room=count*(high-low)
        if room>=h:
            y=R(2*h*low*count+h*h,count)+mom
            return 1-y/(2*s*s)
        mom+=room*(low+high);h-=room
        low=high;count+=events[high]
    assert False
def circlecheck():
    num=small=eq=vert=0
    for d in range(1,8):
        for c in range(1,min(5,d)+1):
            for raw in weak(d-c,c):
                m=tuple(i+1 for i in raw)
                for h in range(0,d+3):
                    bound=R((c-1)*d,2*(d+h)*c)
                    vertices=[gain(m,tuple(h*int(j==i) for j in range(c))) for i in range(c)]
                    for gs in weak(h,c):
                        z=gain(m,gs)
                        num+=1;small+=h<d;eq+=z==bound
                        assert z<=bound,(m,gs,z,bound)
                        assert h*z<=sum(r*zz for r,zz in zip(gs,vertices))
                        if sum(x!=0 for x in gs)<=1:vert+=1
    print(num,small,eq,vert)
    tight=under=0
    for c in range(1,8):
        for den in range(1,8):
            for rad in range(den,4*den+1):
                d=rad*c*den;n=rad*rad*c
                m=(d-(c-1)*den*den,)+(den*den,)*(c-1)
                z=gain(m,(0,)*(c-1)+(n-d,))
                assert z==R((c-1)*d,2*n*c)
                tight+=1;under+=rad<2*den
    print('tight',tight,'under2',under)
circlecheck()
```

## Appendix E. Selection, cover and lattice checks

```python
def hitdirect(c,p,stats):
    P,off=dag(c,p)
    keys,weights=zip(*P);n=sum(c)
    W=list(weights)
    H,Z,A,X,V=cross(c,p,W,off)
    pred=tester(c,p,W,off)
    comp=[set(indices(z)) for z in W]
    ng=[set() for _ in range(n)]
    for i,t in enumerate(p):
        for u,nw in enumerate(t):
            for v in range(nw):
                ng[off[i]+u].add(off[i+1]+v)
                ng[off[i+1]+v].add(off[i]+u)
    lab=[list(range(a,b)) for a,b in zip(off,off[1:])]
    assert H==(1<<prod(c))-1
    ops=[];single=[]
    for idw,u in enumerate(product(*lab[::-1])):
        w=set(u)
        L=[len(row&w) for row in ng]
        qv=sum(min(L[k] for k in row) for row in lab)
        zero={i for i,x in enumerate(L) if x==0}
        eligible=any(zero<=s for s in comp)
        assert bool(Z>>idw&1)==eligible
        stats['choices']+=1
        stats['eligible']+=int(eligible)
        seen=set();twice=set();uniq=set()
        for j,s in enumerate(comp):
            overlap=len(s&w)
            if overlap:seen.add(j)
            if overlap>=2:twice.add(j)
            if (qv>0 and qv+overlap>=5) or (overlap>=2 and eligible):uniq.add(j)
            assert bool(A[j]>>idw&1)==(j in seen)
            assert bool(X[j]>>idw&1)==(j in twice)
            assert bool(V[j]>>idw&1)==(j in uniq)
            stats['path marks']+=1
        if eligible:ops.append((seen,twice))
        if uniq:single.append(uniq)
    families=[set(range(len(P)))]
    for j in range(min(len(P),4)):
        families.append({k for k,x in enumerate(keys) if all(((x>>h)&31)>=((keys[j]>>h)&31) for h in range(0,20,5))})
        families.append({k for k,x in enumerate(keys) if all(((x>>h)&31)<=((keys[j]>>h)&31) for h in range(0,20,5))})
    for fam in families:
        if not fam:continue
        mask=sum(1<<j for j in fam)
        fast=pred(mask)
        expected=any(fam<=u for u in single)
        if not expected:
            sets={frozenset(twice&fam) for once,twice in ops if fam<=once}
            possible={frozenset()}
            for r in range(1,3+int(n>=16)):
                possible|={a|d for a in possible for d in sets}
                if frozenset(fam) in possible:
                    expected=True;stats['win'+str(r)]+=1;break
        else:stats['single']+=1
        stats['families']+=1
        assert fast==expected
def latt(c,p,q,stats,wt=None):
    off,rows,items,allp=make(c,p,q)
    def code(m):
        i=bisect_right(off,(m&-m).bit_length()-1)-1
        j=bisect_right(off,m.bit_length()-1)-1
        return tuple(0 if u<i else 15 if u>=j else (m&rows[u]).bit_length()-off[u] for u in range(4))
    A={code(s):s for s in allp}
    assert len(A)==len(allp)
    def both(a,b):return tuple(min(x,y) for x,y in zip(a,b)),tuple(max(x,y) for x,y in zip(a,b))
    def eq(a,b,c,d):return a&b==c&d and a|b==c|d
    for i,j in combinations(A,2):
        x,y=both(i,j)
        assert eq(A[i],A[j],A[x],A[y])
        stats['pairs']+=1
        if i not in (x,y):stats['diamonds']+=1
    if wt is None:wt=[lcm(*c)//a for a in c for _ in range(a)]
    f={s:sum(wt[k] for k in indices(A[s])) for s in A}
    act=sorted(k for k in A if f[k]==max(f.values()))
    assert {A[k] for k in act}<={s for k,s in items}
    for chain in chains(act):
        stats['chains']+=1
        for z in act:
            stats['test']+=1
            if z not in (act[h] for h in chain):stats['off chain']+=1
            v=A[act[0]]
            for i,j in zip(chain,chain[1:]):
                x,y=act[i],act[j]
                d=[r for r in range(4) if x[r]!=y[r]]
                t=all(z[r]>=y[r] for r in d)
                assert t or all(z[r]<=x[r] for r in d)
                if t:v+=A[y]-A[x]
                s=both(z,x)[0];u=both(z,y)[0]
                assert A[u]==A[s]+(A[y]-A[x] if t else 0)
                assert eq(A[u],A[x],A[s],A[y] if t else A[x])
            assert v==A[z]
def controls():
    stats=Counter()
    for b in range(9,13):
        k=0
        for j,(c,p,q,t) in enumerate(diagrams(b)):
            if not feasible(c,p,q,t,b):continue
            k+=1
            if k%101==0:
                stats['profiles']+=1
                hitdirect(c,p,stats)
                latt(c,p,q,stats)
            if k>=6500:break
    for d,h,u,w in W5:
        c,p,q,y=decode(d,h)
        latt(c,p,q,stats,y)
    print(stats)
controls()
def is_three(c,p,b):
    pairs,off=dag(c,p)
    A=[m for _,m in pairs]
    if len(A)<=max(c[0]+c[2]+c[4]-3,c[1]+c[3]-2):return
    H,Z,one,two,S=cross(c,p,A,off)
    if not Z:return
    single=H;who=Z
    for x,y in zip(one,S):
        single&=y;who&=x
    if single or not who:return
    scans=set()
    for j in indices(who):
        z=sum(1<<k for k,a in enumerate(two) if a>>j&1)
        if z:scans.add(z)
    goal=(1<<len(A))-1
    doubles={a|b for a in scans for b in scans}
    if goal in doubles:return
    if any(a|b==goal for a in doubles for b in scans):
        return True
def find_three():
    stats=Counter()
    for b in range(11,13):
        k=0;got=0
        for c,p,q,t in diagrams(b):
            if not feasible(c,p,q,t,b): continue
            k+=1
            if is_three(c,p,b):
                if not got:print('sample',b,c,p)
                hitdirect(c,p,stats);got+=1
                if got==30:break
            if k>10000:break
        print(b,k,got)
    print(stats)
find_three()
```

## Appendix F. Base calculation and weaker filters

```python
# The driver supplies verified source strings for A and B.
def substitute(text,old,new):
    assert text.count(old)==1
    return text.replace(old,new)
base=substitute(independent_source,"for b in range(8,13): independent(b)","independent(7)")
base=substitute(base,"if b==8 else (29,4)","if b<=8 else (29,4)")
exec(compile(base,"base-seven","exec"),{})
defs=primary_source.split("for b in range(8,13):check(b)")[0]
one=substitute(defs,"if not v:cache[mask]=False;return False","cache[mask]=False;return False")
none=substitute(defs,"fails=tester(c,p,A,off) if sum(c)>=14 else lambda _:False","fails=lambda _:False")
for name,version in (("single",one),("none",none)):
    print(name,flush=True)
    scope={}
    exec(compile(version,name,"exec"),scope)
    for b in (9,10):scope["check"](b)
```

## Appendix G. Source verification and driver

```python
from pathlib import Path
from hashlib import sha256
import re
import sys

expected={
    "A":"9819a6396df13d7b04620f240dbdd2eda4131031ac07cf257fe18c47535bf828",
    "B":"7a78f05aebd3a49afc38ca180e63f126ee36dbbb2716b16a50aedc42989a75f3",
    "C":"1152a4e89ac27ca8b62cc22f5bfd3c6fe424d790bf5f760849df95eeebe03300",
    "D":"951574d653f7d634c208b593c38d8b79e46255568df0393c64cebdea12905a56",
    "E":"9ae3c8da845217c204bd69689ea97f0980827a75fcc15a025040fc91a6416664",
    "F":"ef4968e2f10fa4e45a497a03ad1276ff694137cacd7917de3e67e66282d5af2e",
}

def replay(raw,which):
    if not __debug__:
        raise RuntimeError("Enable assertions")
    fence=bytes([96])*3
    blocks=re.findall(b"^"+fence+rb"python\n(.*?)^"+fence+rb"\n",raw,re.M|re.S)
    assert len(blocks)==7 and which in expected
    programs={}
    for key,source in zip("ABCDEF",blocks[:6]):
        if sha256(source).hexdigest()!=expected[key]:
            raise ValueError("Source mismatch in "+key)
        programs[key]=source.decode("ascii")
    scope={"__name__":"support","primary_source":programs["A"],
           "independent_source":programs["B"]}
    if which in ("D","E"):
        prefix=programs["B"].split("for b in range(8,13): independent(b)")[0]
        exec(compile(prefix,"B-definitions","exec"),scope)
        exec(compile(programs["C"],"C-definitions","exec"),scope)
    if which=="E":
        prefix=programs["A"].split("for b in range(8,13):check(b)")[0]
        exec(compile(prefix,"A-definitions","exec"),scope)
    scope["__name__"]="__main__"
    exec(compile(programs[which],which,"exec"),scope)

if __name__=="__main__":
    replay(Path(sys.argv[1]).read_bytes(),sys.argv[2])
```

## Closing status

The corrected mathematical result and both full enumerations have undergone independent checks. The English manuscript and its source blocks passed independent review. A final independent check of the differences between this audited edition and the reviewed manuscript is pending. The two historical auxiliary counts remain on hold. This note does not settle the full equality classification or the extension beyond excess twelve. Peer review, Lean verification, external primary-source checks and a priority assessment remain outstanding.
