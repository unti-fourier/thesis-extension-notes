# Sharp ordered trimming for five labels with eleven and twelve atoms

*Research manuscript in progress · 24 December 2026*

**Verification status.** The mathematical results passed an independent written audit subject to the clarifications incorporated below. The completed English manuscript has since passed an independent full-text audit. A final independent comparison of this edition with the audited text is pending. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

For five independent, finitely supported laws on the line, measure disorder by the sum of the four strict adjacent inversion probabilities. Measure the cost of restoring order by the minimum mass deleted using successive closed intervals. We determine the largest ratio of the squared deletion cost to the disorder when the total number of labelled atoms is at most eleven or twelve. The two values are $34/5$ and $7$, respectively. The eleven-atom value exceeds a natural allocation prediction by $1/20$. We give an elementary witness, locate the unique optimum in its three-parameter family and classify all eleven-atom maximizers. There are eight weighted words after expanding ties by increasing label. The upper bounds use exact integer calculations over adjacent row orders. A reduction to stationary points on faces treats arbitrary positive real masses. The appendices contain the certificates and checks on physical orders, ties and boundary cases. Induction on the number of positive atoms makes the boundary argument exhaustive, and the finite checks supplement the proof.

## 1. Problem and results

### 1.1. Closed cuts and the budget

Let $X_1,\ldots,X_5$ be independent real random variables. Each law $P_i$ is a probability measure supported on finitely many atoms. At one label, combine atoms at the same location and discard zero masses. A location occupied by several labels counts once for each of them. For weakly ordered cuts
$$
-\infty=t_0\le t_1\le\cdots\le t_5=+\infty
$$
use the real points of the closed intervals $[t_{i-1},t_i]$. A repeated finite cut can retain a singleton. An interval with two equal infinite endpoints contains no real point. Put
$$
\begin{aligned}
T&=\max_t\sum_{i=1}^5P_i([t_{i-1},t_i]), & R&=5-T,\\
E&=\sum_{i=1}^4 E_{i,i+1}, & E_{i,i+1}&=\Pr(X_i>X_{i+1}),\\
C_{5,N}&=\sup\left\{\frac{R^2}{E}\ \middle|\ E>0,\,
\sum_{i=1}^5\#\operatorname{supp}P_i\le N\right\}.
\end{aligned}
\tag{1}
$$
There is no comparison from label 5 to label 1. A tie has zero inversion cost. We use $b=N-5$ for the allowed number of atoms beyond one per label. In an enumeration at an exact support size, $b$ denotes the actual excess at that size.

**Theorem 1.** With the conventions in (1),
$$
\boxed{C_{5,11}=\frac{34}{5}>\frac{27}{4},\qquad C_{5,12}=7.}
\tag{2}
$$
Both maxima have witnesses at distinct integer locations with positive rational masses. The same values hold if the respective budgets of eleven and twelve atoms must be used in full.

**Theorem 2.** Every maximizer at budget eleven uses eleven positive labelled atoms. After sorting ties by increasing label there are exactly eight weighted words, counting reflection separately and ignoring the numerical values of distinct ordered locations. Section 6 gives the words, their masses and the exact rule for recovering tied maximizers.

### 1.2. The extrapolation being tested

To specify the comparison, take the odd-label allocation rule at five labels. For $b\ge1$ let
$$
k=\lfloor(b-1)/2\rfloor=4q+h,\qquad 0\le h<4,\qquad
g(j)=\frac{2j}{j+1}.
$$
The prediction is
$$
\widehat C_b=\frac{25+(4-h)g(q)+h g(q+1)}4.
\tag{3}
$$
It allocates one extra atom to a split and $k$ pairs as evenly as possible among four adjacent comparisons. In the odd case of [F, (F2)–(F3)], the parity correction vanishes and our function $g$ equals $2\phi$ there. Eleven atoms fall outside the range of that large-budget theorem. At $b=0$ use the separate deterministic value $\widehat C_0=9/2$. We ask whether equality with the prediction extends to every small budget. A strict excess leaves any lower bound given by (3) intact.

| Excess $b$ | Budget $N$ | Prediction $\widehat C_b$ | Sharp value $C_{5,N}$ |
|---:|---:|---:|---:|
| 0 | 5 | $9/2$ | $9/2$ |
| 1 | 6 | $25/4$ | $25/4$ |
| 2 | 7 | $25/4$ | $25/4$ |
| 3 | 8 | $26/4$ | $26/4$ |
| 4 | 9 | $26/4$ | $26/4$ |
| 5 | 10 | $27/4$ | $27/4$ |
| 6 | 11 | $27/4$ | $34/5$ |
| 7 | 12 | $28/4$ | $7$ |

We certify all eight entries below. Thus $(n,b)=(5,6)$ is the first failure in lexicographic order with the number $n\ge5$ of labels compared first. This formulation only uses the prediction at the smallest allowed label count. It makes no assertion about the least excess across other label counts.

### 1.3. From cuts to words

Sort atoms by position and expand a common position in increasing label order. Write $i_w$ for a letter of label $i$ and mass $w$, omitting the subscript at mass one. We call the list of atoms at a given label a row. A subsequence is ordered if its labels are nondecreasing.

The letters retained by any closed cut form an ordered subsequence. Conversely, given an ordered subsequence, let $t_j$ for $1\le j\le4$ be the greatest selected location among labels at most $j$, using $-\infty$ if that set is empty. These cuts retain every selected letter, possibly with additional ones. Thus $T$ is the maximum ordered subsequence weight. This proves existence of the maximum and explains the repeated-cut convention.

Independence gives the contribution $xy$ for each pair in which a letter $(i+1)_y$ precedes a letter $i_x$. Ordering a tied block by increasing label excludes exactly its tied comparisons from this sum. Replacing the expanded letters by distinct ranks preserves $E$ and the closed-cut value $T$. With $E=0$, every row precedes the next in the expanded order, whence $T=5$. We exclude these cases from all ratio and maximizer statements.

Reflection reverses the word and sends each label $i$ to $6-i$, carrying the mass with its letter. Both $E$ and $T$ are invariant. When each row has a common unnormalized mass $M>0$, the corresponding deletion is $5M-T_{\rm raw}$ and the energy is the sum of the unnormalized products. The ratio of the squared deletion to the energy is invariant under this normalization.

At distinct locations one may put cuts in gaps, so the half-open convention $[t_{i-1},t_i)$ and the closed convention give the same optimum there. At shared locations the theorem uses closed intervals throughout. For example, four point labels at zero followed by $(1-\epsilon)\delta_0+\epsilon\delta_{-1}$ give $E=\epsilon$ and half-open retained weight 1 for $0<\epsilon<1$. Thus the uncorrected half-open ratio at shared locations can be unbounded.

## 2. An elementary strict counterexample

### 2.1. The eleven letters

Place the following atoms at positions $1,\ldots,11$. Divide each entry in the numerator row by 12 to obtain the corresponding mass.

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Label | 4 | 3 | 4 | 5 | 1 | 2 | 1 | 2 | 3 | 2 | 3 |
| Numerator | 2 | 4 | 10 | 12 | 9 | 3 | 3 | 6 | 3 | 3 | 5 |

The row sizes are $(2,3,3,2,1)$ and each label has total numerator 12. At position $j$ of label $a_j$ and numerator $m_j$, the maximum weight ending there is
$$
L_j=m_j+\max\bigl(\{0\}\cup\{L_i:i<j,\ a_i\le a_j\}\bigr).
$$
In order the values are
$$
2,\ 4,\ 14,\ 26,\ 9,\ 12,\ 12,\ 18,\ 21,\ 21,\ 26.
$$
The four inversion numerators in units of $1/144$ are $(9,57,104,0)$. Consequently
$$
T=\frac{13}{6},\qquad R=\frac{17}{6},\qquad E=\frac{85}{72},\qquad
\frac{R^2}{E}=\frac{34}{5}=\frac{27}{4}+\frac1{20}.
\tag{4}
$$
This already disproves the all-budget extrapolation. It requires no upper-bound computation. As a separate check, seven of the $\binom{15}{4}=1365$ weakly ordered placements of four cuts in the twelve gaps attain numerator 26.

### 2.2. The continuous family and its unique optimum

For $0<v<w$, $0<d<1/2$ and $w+d<1$, concatenate the following two words in the physical order $L,H$.
$$
\begin{aligned}
L&=(4_v,3_w,4_{1-v},5),\\
H&=(1_{1-d},2_d,1_d,2_{1-2d},3_d,2_d,3_{1-w-d}).
\end{aligned}
$$
Inside $L$ the cheaper deletion is $v$. Inside $H$ there are two disjoint inverted pairs, each with both masses $d$. Removing one letter from each pair suffices and is necessary. A subsequence meeting both words can use only label 3 and has weight at most one. The four energy contributions are $d^2,w+d^2,1-w+wv,0$. Hence
$$
T=\max(2+w-v,3-w-2d),\qquad E=1+2d^2+wv.
\tag{5}
$$

Fix $w,d$ and set $v_0=2w+2d-1$. For $v<v_0$, $R=3-w+v$, and
$$
\frac{\partial}{\partial v}\frac{R^2}{E}
 =\frac{R}{E^2}\left[(1-w)(2-w)+4d^2+wv\right]>0.
$$
For $v>v_0$, $R=2+w+2d$ is constant and $E$ strictly increases with $v$. These comparisons reach the algebraic point $v_0$ even if it lies outside the permitted open interval. If $v_0\ge w$, the increasing branch stays positive up to $v_0$. If $v_0\le0$, the denominator on the comparison segment is at least $1+2w^2-w\ge7/8$. We only evaluate the rational expressions at such an exterior point.

At $v=v_0$ put $u=w-1/3$ and $s=d-1/4$. Direct expansion gives
$$
34E-5R^2=63u^2+48us+48s^2.
\tag{6}
$$
Its matrix has leading entry 63 and determinant $63\cdot48-24^2=2448$. The only maximum in the full admissible family is therefore $(v,w,d)=(1/6,1/3,1/4)$, giving (4). The unequal masses $v,w$ at the first inversion of $L$ allow the two retained weights to coincide.

### 2.3. One descent and a principal atom in every row

A path selects one atom in each row, in label order. Its descent count is the number of strict decreases in physical position. For this example every path has at least one descent. If its row 3 atom is at position 2 then the preceding row 2 atom is later. Otherwise its row 3 atom is later than every row 4 atom. The path through $5,8,11,3,4$ has one descent.

For a position $x$ write $F(x)$ for the least descent count of a path up to $x$. Here $F=1$ at positions 1 through 4 and $F=0$ elsewhere, by the recurrence taking the minimum of $F(y)+\mathbf1_{\{y>x\}}$ over the preceding row. Lift position $x$ to $x+11F(x)$. On an adjacent pair $(x,y)$ the residual
$$
\mathbf1_{\{x>y\}}+F(x)-F(y)
$$
is the indicator that the lifted order is inverted, as one can check directly. Summing along a path subtracts one descent because $F$ is zero on row 1 and one on row 5. A principal atom here means one incident to no residual inversion.

In original position numbers the residual pairs are $(2,1),(7,6),(10,9)$. Their product numerators are $8,9,9$. This gives $E=1+26/144$. The principal positions by label are $5,8,11,3,4$, respectively. Of the 36 paths, exactly 21, 14 and 1 have one, two and three descents. The failure of (3) thus occurs even with a principal atom in every row. The upper bound does not require a principal atom in any row.

## 3. Reducing the order data

### 3.1. Adjacent shuffles

Let $c_i\ge1$ be the size of row $i$, with $\sum c_i=5+b$. Within row $i$ number the atoms $j=0,\ldots,c_i-1$ in physical order and write $x_{ij}$ for their masses. Encode the interleaving of rows $i,i+1$ by
$$
p_i(j)=\#\{\text{atoms of row }i+1\text{ preceding atom }(i,j)\}.
$$
The sequence $p_i$ is weakly increasing with values between 0 and $c_{i+1}$ inclusive. Every such sequence specifies a unique interleaving of those two rows. Every list of four interleavings is realized by a physical word. Starting with row 1, insert each next row in the gaps of the previous row as prescribed, preserving all earlier orders. Other letters in a gap place no restrictions on the insertion.

We call $(c,p)$ a diagram. It specifies the energy exactly,
$$
E(x)=\sum_{i=1}^4\sum_{j=0}^{c_i-1}x_{ij}
                 \sum_{0\le l<p_i(j)}x_{i+1,l}.
\tag{7}
$$
It omits comparisons between rows with nonconsecutive labels.

To define a relaxed path, choose an interval of consecutive labels and a nonempty list of atoms in each row of the interval. Read the lists in increasing label order. Within a row its indices increase. If $j$ is its last index in row $i$ and $l$ its first in row $i+1$, the condition is $l\ge p_i(j)$. By transitivity these letters occur in the prescribed order in every realization of the diagram. The relaxation enlarges the admissible deletion estimate by testing fewer retained subsequences. Single-row paths are allowed. Let $T'$ be the maximum weight of a relaxed path, and let $R'=5-T'$ for unit row masses. Equivalently, for the atom set $S$ of a path let $\ell_S$ be its outside mass,
$$
\ell_S(x)=\sum_{(i,j)\notin S}x_{ij},\qquad
R'(x)=\min_S\ell_S(x).
$$
The last formula applies to unnormalized equal row masses as well. We have
$$
T'\le T,\qquad R'\ge R.
\tag{8}
$$
An upper bound for $(R')^2/E$ therefore proves the same bound for every physical realization. If $E=0$, all positive letters of each row precede those of the next, and $R'=0$.

### 3.2. Merging and removing atoms

A gap between two consecutive letters of one row can be removed if neither neighboring row places an atom there. At an end row we use its only neighbor. The adjacent comparisons of the two letters then coincide. Replacing them by one letter of the sum of their masses preserves (7). A relaxed path using just one can include both, and the merged letter can be expanded back to both. Thus $T'$ is preserved. This argument concerns the relaxed paths, which suffice for (8). The full physical optimum can involve skipped labels.

Call a diagram reduced if every internal gap in every row is separated by a neighboring letter. Repeated merging terminates at a reduced diagram. In the code, `steps(a,b)` chooses the $a$ positions of the earlier label among $a+b$ positions, using zero-based indices $t_j$. Then $p(j)=t_j-j$. The gap after its $j$th atom is separated from the right exactly when $p(j)\ne p(j+1)$. In the following row the internal gap with $l$ atoms to its left is separated from the left exactly when some $p(j)=l$. The sets in `gen` implement both conditions, with an empty initial set and a separate test at row 5. Its recursion spends $m-1$ extra atoms when the next row has size $m$. Reflection permits $c\le c^{\rm rev}$ in lexicographic order. Both orientations may still be present for a palindromic size vector.

At a zero coordinate, remove all zero letters and recompute the shuffles. Every row still has mass one. Every relaxed path after removal was possible before removal, whereas a path using a zero letter as a bridge may disappear. Therefore
$$
E_{\rm after}=E_{\rm before},\qquad
T'_{\rm after}\le T'_{\rm before},\qquad
R'_{\rm after}\ge R'_{\rm before}.
\tag{9}
$$
For a nondecreasing sequence of proposed upper bounds, induction on the actual number of atoms now handles every boundary and every merge. The induction is on the **relaxed** inequalities. A previously known bound for physical words alone would not justify this step.

For an independent count, simultaneous removal of specified gaps merges their blocks. If $k_i$ blocks remain in row $i$, there are $\binom{c_i-1}{k_i-1}$ choices of the surviving gaps. Interleaving neighboring block rows and expanding the blocks gives exactly the orders in which all specified gaps lack neighboring letters. Inclusion and exclusion give the number of reduced diagrams at $c$ as
$$
\sum_{1\le k_i\le c_i}
 (-1)^{\sum_i(c_i-k_i)}
 \prod_{i=1}^5\binom{c_i-1}{k_i-1}
 \prod_{i=1}^4\binom{k_i+k_{i+1}}{k_i}.
\tag{10}
$$

### 3.3. The finite family of linear forms

For positive masses, a maximum path can always include any further compatible letter. In particular, there are no holes between two selected atoms of the same row. In `rays` each atom has a bit position, ordered by row and then by index. To form paths ending at an atom, extend a path ending at the immediately preceding atom of the same row, or at any compatible atom of the preceding row. If there are no predecessors, start a singleton. Taking the union over endpoints and dropping proper subsets retains every inclusion-maximal path.

To see why a missing singleton start at a letter having a predecessor is harmless, consider any inclusion-maximal path. Its first letter has no eligible predecessor, since one could otherwise prepend it. Its steps in one row are consecutive, and every change of row is an allowed edge. Induction along that path gives its bit set in the recursion. Every generated path is feasible. Consequently maximal paths suffice even when one later takes limits at a boundary.

There is a further safe reduction. For two retained sets $X,Y$ and a whole row $G$, the minimum contribution of the row to $m(X)-m(Y)$ at unit row mass is
$$
\begin{cases}
-1 & (Y\setminus X)\cap G\ne\varnothing,\\
 1 & X\cap G=G,\ Y\cap G=\varnothing,\\
 0 & \text{otherwise}.
\end{cases}
\tag{11}
$$
Indeed this is the smallest coefficient on the simplex of that row. Sum these minima over the independent rows to obtain $l$. If $l>0$, $X$ strictly dominates $Y$. At $l=0$, a nonconstant coefficient vector on any row gives strict dominance for every strictly positive mass vector. If the difference is constant on every row, the forms agree on the product of simplices, and one representative suffices.

The function `wins(X,Y)` uses $l>0$, or $l=0$ together with either a larger integer bit mask for $X$ or a nonempty proper symmetric difference on some row. The latter condition implies nonconstancy on that row. The mask ordering breaks ties consistently when the forms agree. If a symmetric difference covers a whole row with both signs present, this test may retain a redundant form. It remains safe. A chain of removals ends at a surviving form since at a fixed interior mass vector each removal increases the retained weight or, at equal weight, the integer mask. All active forms survive up to identical restrictions on the affine space of equal row masses.

## 4. Why the integer certificate covers all real masses

### 4.1. A minimum on a face of equal path weights

Fix a reduced diagram. On the compact product of the five unit simplices consider
$$
\mathcal H(x)=\kappa E(x)-\nu R'(x)^2,\qquad \kappa,\nu>0.
$$
A bound $\kappa/\nu$ is valid exactly when $\mathcal H\ge0$. For example $(\kappa,\nu)=(34,5)$ certifies $34/5$. On the cell where $\ell_{S_0}$ is smallest, the function is the quadratic polynomial $\kappa E-\nu\ell_{S_0}^2$. The cell includes ties. Use the full family of path forms, or the equivalent surviving family of Section 3.3.

At a strictly positive minimizing point take a maximal independent family of equalities
$$
\ell_{S_j}-\ell_{S_0}=0,\qquad 1\le j<k,
\tag{12}
$$
among the active forms, restricting their differentials to the space of zero row sums. This last space has dimension $b$. The tangent space $V_0$ of (12) with row sums fixed has dimension $b-k+1$. Every other active equality is preserved along $V_0$, and each inactive inequality is strict near the point. Small moves in both signs of any tangent direction are allowed. The first derivative vanishes there and the restricted quadratic form is positive semidefinite.

If a nonzero tangent vector has zero quadratic value, the polynomial is constant along the line in that direction. The maximal segment in the cell containing the point has two finite endpoints by compactness. Each endpoint has a zero coordinate or a new independent active equality. Indeed an equality met for the first time has nonzero derivative along this line. The point is a convex combination of the two endpoint minima. Repeating this argument reduces dimension at each step. The surviving positive representatives have positive definite tangent form, including tangent dimension zero.

A negative minimum is therefore detected either by the boundary induction (9) or by a positive representative. For zeros the same decomposition retains both endpoints. Section 6 rules out mixing with zero-energy boundary points on the diagrams that can attain equality.

### 4.2. Two necessary conditions for retaining a basis

Put $t=c_2+c_4-2$, the dimension of variations in the even rows alone. The odd rows contribute $b-t$. Along either of these two subspaces the quadratic part of $E$ vanishes, since every product in (7) uses one variable of each parity. The other quadratic term is $-\nu\ell_{S_0}^2\le0$. A positive definite tangent space meets neither subspace in a nonzero vector. Hence
$$
b-k+1\le\min(t,b-t),\qquad
1+\max(t,b-t)\le k\le b+1.
\tag{13}
$$
In addition, if every chosen active form has the same coefficient on one of the within-row difference directions, that direction belongs to $V_0$ and contradicts positive definiteness. This explains the coordinate test in `run`. The test is applied to a family spanning the active equalities. Smaller subfamilies may be discarded because it suffices to keep at least one full independent family at each required point.

### 4.3. Homogeneous integer elimination

The code uses a reference vector with a 1 at the first atom of each row, together with the consecutive differences $e_j-e_{j-1}$ internal to each row. These form a basis of the vector space of equal row sums. The reference has positive common sum, while the remaining vectors span its zero-sum subspace.

For a linear equation with evaluations $H_i$ on a current basis $(v_i)$, `cut` chooses a tangent pivot $H_j\ne0$, $j>0$, and replaces each remaining vector by
$$
|H_j|v_i-\operatorname{sgn}(H_j)H_i v_j.
\tag{14}
$$
When $H_i=0$ one can leave $v_i$ unchanged. Division by a positive common divisor preserves the span and the sign of the common sum of the reference vector. The resulting family is a basis of the kernel. A missing tangent pivot means dependence or inconsistency at positive common sum. An independent family in (12) always supplies a nonzero tangent pivot at each step.

Let $Q$ denote the symmetric bilinear form summing $x_i y_j+x_j y_i$ over inversion pairs of atom indices. Thus $Q(x,x)=2E(x)$. For the eleven-atom bound the bilinear form in the program is
$$
H(x,y)=17Q(x,y)-5\ell_{S_0}(x)\ell_{S_0}(y).
$$
After (12) the code saves the tangent vectors. Positive definiteness would imply $H(y,y)>0$ on each nonzero saved vector. Checking these diagonal entries is only a necessary test. It may allow additional candidates, all of which are checked against the desired inequality.

For every saved tangent vector $y$, impose $H(y,x)=0$ by (14). With a positive definite tangent form these equations are independent on $V_0$. They leave a single ray with positive common row sum. The second loop over `B[1:]` takes its list of directions before the successive assignments to `B`, so the whole saved tangent family is used. In tangent dimension zero no stationarity equation is needed.

Finally test positivity of each coordinate, $r=\ell_{S_0}(x)>0$ and $\ell_S(x)\ge r$ for all surviving forms. If $r=0$ the desired quadratic is nonnegative and equality would force $E=0$. All signs can be checked on the integer ray because the objective is homogeneous of degree two. The last assertion tests $H(x,x)\ge0$. Equalities are stored after division by the greatest common divisor of all coordinates.

This proves completeness for the upper bound without discretizing the masses. The three counters in the main program record diagrams, families passing the two preliminary tests, and positive feasible stationary candidates. In particular the middle counter is taken before all independence checks, and distinct families can give the same point.

## 5. Executed bounds and attaining examples

### 5.1. Integer certificates

Appendix A uses $H(x,x)=34E-5r^2$ for $0\le b\le6$. Appendix B uses $H(x,x)=2(7E-r^2)$ at $b=7$. Appendix C computes the sharper targets at $0\le b\le5$ by using $K_b Q(x,y)-8\ell_{S_0}(x)\ell_{S_0}(y)$, where
$$
(K_0,K_1,K_2,K_3,K_4,K_5)=(18,25,25,26,26,27).
$$
The targets $K_b/4$ are nondecreasing, so (9) applies consecutively. At $b=6$ the lower budgets have target at most $27/4$, and at $b=7$ their target is at most $34/5$.

The following are the executed counts. The final two columns use the respective targets in A or B and the sharper target in C. The number of preliminary families is independent of those coefficients.

| $b$ | Diagrams after the size-vector test | Preliminary families | Positive candidates, A or B | Positive candidates, C |
|---:|---:|---:|---:|---:|
| 0 | 16 | 16 | 15 | 15 |
| 1 | 48 | 5 | 3 | 3 |
| 2 | 145 | 57 | 33 | 22 |
| 3 | 427 | 138 | 77 | 78 |
| 4 | 1,115 | 1,210 | 293 | 269 |
| 5 | 2,727 | 4,213 | 908 | 908 |
| 6 | 6,714 | 39,779 | 4,235 | — |
| 7 | 16,377 | 360,037 | 26,031 | — |

All required inequalities passed. In A no positive equality ray occurs for $b<6$, and one occurs at $b=6$. In B two positive equality tuples remain after removing identical tuples. In C the corresponding counts in increasing $b$ are $3,1,0,2,0,4$. The zeros for $b=2,4$ are consistent with attainment by a smaller support. The reduction in Sections 3–4 proves the upper bounds in the table in Section 1.2 for arbitrary positive real masses.

### 5.2. Direct lower bounds

In the next table the displayed word lists the labels in physical order. Divide every listed numerator by $M$ to obtain the masses. Each row of the distribution sums to $M$ before division. The column $L$ is the maximum subsequence weight before division and $U$ lists the four inversion numerators before division by $M^2$. Every ratio is $(5M-L)^2/\sum U_i$.

| $b$ | Word | Numerators in word order | $M$ | $L$ | $U$ |
|---:|---|---|---:|---:|---|
| 0 | `53412` | 1,1,1,1,1 | 1 | 2 | 0,1,0,1 |
| 1 | `345123` | 1,2,2,2,2,1 | 2 | 5 | 0,2,2,0 |
| 3 | `34512123` | 2,5,5,4,1,1,4,3 | 5 | 12 | 1,10,15,0 |
| 5 | `3434512123` | 3,2,2,8,10,8,2,2,8,5 | 10 | 23 | 4,50,54,0 |
| 6 | `43451212323` | 2,4,10,12,9,3,3,6,3,3,5 | 12 | 26 | 9,57,104,0 |
| 7 | `343451212323` | 1,1,1,4,5,4,1,1,3,1,1,2 | 5 | 11 | 1,11,16,0 |
| 7 | `343415452323` | 2,1,1,3,5,1,1,4,4,1,1,1 | 5 | 11 | 0,16,11,1 |

The $b=5$ value agrees with Theorem 1 of [S] at $n=5$. For $b=2,4$ reuse the preceding support. To use one additional atom exactly, split a letter into consecutive positive copies at distinct new ranks. Any ordered subsequence meeting the run can take the whole run, and every comparison with another row stays unchanged.

For either twelve-letter witness,
$$
T=11/5,\qquad R=14/5,\qquad E=28/25,\qquad R^2/E=7.
$$
Appendix G checks each row of the table by the endpoint recursion in Section 2.1, by all weakly ordered gap cuts, and by direct inversion products. The twelve-letter words have six and fourteen optimal gap placements, respectively, out of 1,820 each. These examples and the upper bounds prove Theorem 1 and the minimality assertion in Section 1.2. We make no classification claim for the twelve-atom maximizers.

## 6. Equality with eleven atoms

### 6.1. The surviving diagram and its reflection

Suppose $E>0$ and $R^2/E=34/5$. By (8) and the proved relaxed bound, $R'=R$ and the relaxed inequality is also an equality. A support of at most ten atoms or an available merge would contradict the sharper relaxed bound $27/4$. The diagram is therefore reduced with eleven positive atoms.

Appendix A gives the following single positive stationary equality tuple after the size-vector test. Each component of $p$ is indexed from the first atom in its row. Each row in the mass vector is listed in its physical occurrence order.
$$
\begin{aligned}
 c&=(1,2,3,3,2),\\
 p&=((0),(2,3),(0,1,3),(0,0,1)),\\
 12x&=((12),(10,2),(5,3,4),(3,6,3),(3,9)).
\end{aligned}
\tag{15}
$$
Its reflection is
$$
\begin{aligned}
 c&=(2,3,3,2,1),\\
 p&=((0,1),(1,1,2),(1,2,2),(0,0)),\\
 12x&=((9,3),(3,6,3),(4,3,5),(2,10),(12)).
\end{aligned}
\tag{16}
$$

### 6.2. Excluding additional zeros on flat directions

We justify why a list of stationary representatives suffices here. Apply the segment decomposition of Section 4.1 to a strictly positive zero of $34E-5(R')^2$ within one diagram. The same reference form $\ell_{S_0}$ remains minimal at every endpoint of the decomposition. At every zero-coordinate endpoint (9) and the sharper bound imply
$$
34E-5(R')^2\ge(34-5\cdot27/4)E=E/4.
\tag{17}
$$
A zero at such an endpoint has $E=0$ and $\ell_{S_0}=R'=0$. If every terminal point in the decomposition had this property, linearity of $\ell_{S_0}$ would give $R'=0$ at the initial point. This contradicts its positive energy. There is therefore a positive stationary equality representative in the same diagram. It must be (15) or (16).

It remains to exclude a mixture of that representative with a zero-energy point. In (15), the first two atoms of row 3 precede every atom of row 2, and the last atom of row 3 follows every atom of row 4. For *any* nonnegative masses in this diagram, with unit row sums and row 3 masses $a_1,a_2,a_3$,
$$
E_{23}\ge a_1+a_2,\qquad E_{34}\ge a_3,\qquad
\boxed{E_{23}+E_{34}\ge1.}
\tag{18}
$$
Reflection exchanges the two comparisons. Thus (18) also holds on (16), including its entire boundary. By (17) no zero-coordinate endpoint is possible in either diagram. Every terminal point is the unique positive tuple for the given orientation. Taking convex combinations gives the same tuple. This proves uniqueness of the masses within each diagram, including possible flat directions left by the reduction.

### 6.3. A direct calculation on the equality face

For an additional check, write the ordinary prefix masses of the five rows in (15) as
$$
(1),\quad(a,1),\quad(b,c,1),\quad(d,e,1),\quad(f,1).
$$
In this paragraph $b$ is a coordinate. The six outside forms from the path recursion are
$$
3-a+c,\quad3-b+f,\quad3-c+d+f,\quad3,\quad4-b-e,\quad4-c+d-e.
\tag{19}
$$
They can also be obtained by listing the possible contiguous runs in each visited row and dropping dominated choices. Equation (7) gives
$$
E=ac+1-a+d(c-b)+1-c+f(1-e).
$$
At (15) the constant form 3 is strictly larger than the other five, which equal $17/6$. Their equality equations have rank three and are equivalent to
$$
a=2c-d-f,\qquad b=c-d,\qquad e=1-f.
$$
Set $u=c-2/3$, $s=d-1/4$, $t=f-1/4$. Where the five forms are minimal, substitution yields
$$
34E-5(R')^2
 =63u^2-24u(s+t)+12(s+t)^2+17(s-t)^2.
\tag{20}
$$
The determinant of the two-variable block in $u,s+t$ is $63\cdot12-12^2=612>0$. The remaining square controls $s-t$. Thus (20) is positive definite and vanishes at just the specified tuple. This calculation checks the local equality face. The preceding argument covers the other faces as well.

### 6.4. Recovering the physical order

For (15) take a directed edge between successive letters in each row. For every atom $(i,j)$ also put the first $p_i(j)$ letters of row $i+1$ before it and the others after it. Linear extensions of these relations are exactly the physical realizations. Recursively choosing all available letters with no remaining predecessor counts each extension once. The order within each row is fixed, so a label word uniquely specifies its extension.

There are 74 extensions for (15). The following histogram uses the true physical optimum, allowing skipped labels. The corresponding raw energy is always 170.

| Maximum physical weight in twelfths | 26 | 30 | 31 | 33 | 34 | 35 | 38 | 40 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Extensions | 4 | 1 | 4 | 4 | 9 | 30 | 10 | 12 |

Indeed the four cuts can be placed at gap indices $0\le h_1\le\cdots\le h_4\le11$, with $h_0=0,h_5=11$. A zero-based position $j$ of label $i$ is kept for $h_{i-1}\le j<h_i$. All gap choices are checked in Appendix G. This suffices at distinct ranks since an ordered subsequence can be separated by cuts between ranks. Precisely the extensions of weight 26 attain the bound.

| Word with the masses of (15) | Reflected word with the masses of (16) |
|---|---|
| `34341545232` | `43412152323` |
| `34345145232` | `43412512323` |
| `34345415232` | `43415212323` |
| `34345451232` | `43451212323` |

To assign masses, read the word from left to right, consuming the next mass in the corresponding row of (15) or (16). The two size vectors differ, so reflection does not identify two words in the same column. The list is necessary by the relaxed bound and (17)–(18), and sufficient by the physical check. This proves Theorem 2 at distinct positions.

### 6.5. Tied locations

After coalescing within a label, a block at one position expands into strictly increasing labels. Thus one may merge any adjacent ascents of a listed word into tied blocks, including several consecutive ascents forming a longer increasing block. Conversely every tied maximizer arises this way by Section 1.3. The block masses remain attached to the indicated labels.

In the order of the four rows of the preceding table, each column has $5,6,5,6$ ascents. Each ascent gap may be collapsed independently. There are
$$
2(2^5+2^6+2^5+2^6)=384
$$
patterns of equalities and strict inequalities of locations, including the eight distinct-rank patterns. Distinct patterns are counted before choosing actual real coordinates. Appendix G checks all 384 by direct closed cuts and strict physical comparisons. Internal cuts can be restricted to support positions in this check. In fact the cuts from Section 1.3 use those positions or $-\infty$, and every initial $-\infty$ among the internal cuts can be raised to the least support position without loss. A trailing empty label can be handled by repeating the final selected position. This completes the classification.

## 7. Cross-checks and reproducibility

### 7.1. A second normalization

The proof in Sections 3–6 uses A, B and C for the upper bounds, together with the elementary enumeration in G for the physical orders. A second calculation uses a different normalization. Allow a variable common row mass $M$ and minimize $E$ subject to
$$
x\ge0,\qquad \sum_jx_{ij}=M\quad(1\le i\le5),\qquad
\ell_S(x)\ge1\quad\text{for every relaxed path }S.
\tag{21}
$$
If the feasible set is empty, there is no point with $R'>0$. Otherwise scaling an input with $R'>0$ by $1/R'$ gives a feasible point with minimum outside mass one. Conversely any feasible point with $R'>1$ can be scaled down to this level, strictly decreasing the energy since $E=0$ would force $R'=0$. The required bound $C$ amounts to $\min E\ge1/C$ in (21).

There is a compact set containing a minimizer. Put $m_*=\max_i c_i$. For $M>m_*$ first replace every coordinate by $\min(x_{ij},1)$, then increase coordinates within their original upper limits until each row has sum $m_*$. This is possible because every truncated row has sum at most $m_*$ and every original row has sum $M$. If an outside sum involved a reduced coordinate, that coordinate alone still contributes at least one. All other outside sums are unchanged. The energy cannot increase. Thus restricting to $M\le m_*$ suffices for existence. We use stationarity on the original feasible set, where there is no artificial upper boundary on $M$.

At a positive minimizing point choose linearly independent active rows of (21) spanning all active rows. At least one constraint is tight. A zero direction of the restricted positive semidefinite quadratic gives a line of constant energy as in Section 4.1. At least one endpoint of the feasible portion is finite, since a nonzero change of the atom vector cannot stay nonnegative for all real multiples. Moving to a finite endpoint reaches a zero coordinate or increases the rank of the active constraints. Boundary induction again uses (9). For this minimum test a single finite endpoint suffices. The two-sided argument for the equality classification uses the compact unit simplices of Section 4.

**Suffix coordinates in Appendix D.** Introduce $u_{ij}=\sum_{l\ge j}x_{il}$, with $u_{i0}=M$ and $u_{i,c_i}=0$. The $b$ internal suffix sums and $M$ determine every atom by a difference. For a path with membership bits $a_{ij}$ the retained mass is
$$
 M\sum_i a_{i0}+
 \sum_i\sum_{j=1}^{c_i-1}(a_{ij}-a_{i,j-1})u_{ij}.
\tag{22}
$$
To obtain a maximum path, start at the first atom of its initial row. Take consecutive atoms until the desired transition and start the next row at the earliest compatible atom. In the final row take all remaining atoms. Each extra compatible letter increases the weight for positive masses. The routine `levels` enumerates these choices, merges equal slopes by retaining the largest constant at $M=1$, and tests dominance on the product of the row simplices. At a vertex of a row simplex its suffix coordinates are a prefix of ones followed by zeros. Thus the row minimum of a difference of slopes is the least partial sum, including zero. This explains the test `beats`.

In these coordinates an inversion term in (7) is
$$
 (u_{ij}-u_{i,j+1})(M-u_{i+1,p_i(j)}).
$$
Appendix D homogenizes (21) by replacing the right side 1 by a final positive coordinate $r$. In `mult` the index $-1$ denotes a zero suffix when evaluating masses and energy. The final entry is set to zero for these evaluations. It retains its value $r$ in the inequality tests. The recursive elimination selects independent active equations. Only the vectors preceding the last basis vector are eligible as pivots. They have $r=0$, while the last vector keeps a strictly positive $r$ under elimination. For each such choice, orthogonal elimination using the bilinear form $Q$ with $Q(x,x)=2E(x)$ tests the tangent pivots. Given a pivot direction $y$ with $q=Q(y,y)>0$, the update $x\mapsto qx-Q(x,y)y$, up to a positive scalar, imposes stationarity in that direction. All pivots are positive at a positive definite restriction. Recursion over larger sets of active rows precedes this test. The program also recomputes each feasible energy from the atom vector by (7).

This calculation shares the shuffle generator and size-vector symmetry with A. It uses neither test in Section 4.2. For $b=6,7$ it found 3,070 and 20,041 positive feasible candidates, respectively, with the same sets of primitive positive equality tuples as A and B. The candidate counts reflect different stationarity systems.

### 7.2. Independent mathematical audit

The independent audit reproduced the 83-line source in A and the 83-line twelve-atom version in B reconstructed by changing the objective and the final invocation. It confirmed the bounds at the smaller targets, the witness calculations, the physical extensions and the tied cases. The independent calculation also solved (21) in **prefix** coordinates with both orientations included, using its own path enumeration and linear solver. In $b+1$ variables $y$ write $E=y^{\mathsf T}Gy/2$. If $A_0$ is a matrix of independent active constraints, the system is
$$
 \begin{pmatrix} A_0&0\\G&A_0^{\mathsf T}\end{pmatrix}
 \binom{y}{\eta}=\binom{\mathbf1}{0}.
\tag{23}
$$
The matrix is nonsingular for a positive definite restriction. Indeed, in the homogeneous system $y$ is tangent and $y^{\mathsf T}Gy=0$, so $y=0$ and then $\eta=0$ by row independence. The audit considered sizes 1 through $b+1$ without the tests of Section 4.2. It reported the following counts and zero violations.

| $b$ | Reduced diagrams, both orientations | Constraint families | Nonsingular systems | Positive feasible solutions counted by family |
|---:|---:|---:|---:|---:|
| 0 | 16 | 16 | 15 | 15 |
| 1 | 76 | 84 | 26 | 4 |
| 2 | 253 | 519 | 400 | 43 |
| 3 | 730 | 2,574 | 1,475 | 178 |
| 4 | 1,954 | 12,944 | 9,274 | 454 |
| 5 | 5,002 | 66,244 | 46,017 | 1,894 |
| 6 | 12,438 | 372,940 | 263,377 | 7,097 |
| 7 | 30,311 | 2,471,832 | 1,669,464 | 42,786 |

The independent report identifies its separate solver as 5,761 bytes, 141 LF, SHA-256
`53dde5730aa573dbc9471604706ec175a7b1646cf9d8e243e96168e2ac3498f7`.
The source of that solver is not included here and was unavailable for byte comparison or replay. The last three columns were taken from the independent report. A subsequent independent full-text audit reproduced all 32 counts in the table with a new solver using prefix coordinates and exact integer elimination. Appendix H checks the diagram column here, and Appendix D supplies a separate executable calculation of (21) for the two largest budgets. The proofs of Theorems 1 and 2 require no appeal to the unavailable source.

### 7.3. Scope of the supplementary programs

* **E** is the 97-line diagnostic for $b=7$. It reports the same 26,031 positive candidates and two distinct equality tuples as B. No loss was printed. In each of the two tuples the minimum descent count is one and every row has a principal atom in the sense of Section 2.3. These are properties of two computed representatives. They do not classify all physical twelve-atom maximizers.
* **F** is the 89-line diagnostic using a fixed positive outside mass and retaining the initial filters from A. It found 3,143 positive candidates at $b=6$ and the same unique equality tuple after the size-vector test. Its use here is corroborative. Appendix D treats the normalized problem without these filters.
* The sources of E and F were absent from the material originally supplied to the independent auditor. The versions printed here were executed in preparing this text. Independent byte comparison of the two earlier diagnostic versions remains open. No proof relies on either diagnostic.
* **G** performs the calculations of Sections 2, 5.2 and 6.4–6.5. Its last loop verifies the polynomial identities for the derivative numerator, (6), the active equalities and (20) at the 27 points of $\{0,1/2,1\}^3$. Each difference has degree at most two in each variable separately, so successive univariate interpolation proves these identities. Signs and all admissible parameter ranges are addressed analytically.
* **H** uses (10) for every row-size vector through $b=7$ and compares the two path constructions in a common coordinate system. It checks 27,569 diagrams after symmetry, 129,436 surviving outside forms in A and 331,124 inversion pairs. Every retained form from D occurs in A after converting weights by (22). The five extra forms in A are redundant. The difference between the dominance tests does not remove any required form. The numbers in this paragraph count occurrences across diagrams.

### 7.4. Related manuscripts and limits

[F] *Sharp constants for ordered trimming with a finite budget of labelled atoms*, audited research manuscript, 24 December 2026. We use the conventions of (F1) and compare the odd allocation in (F2)–(F3).

[S] *Sharp ordered trimming with five extra atoms and the classification of odd extremal words*, audited research manuscript, 24 December 2026. The value at ten atoms agrees with its formula (S1).

The arguments above are self-contained for the five-label budgets in the table. No general small-dimension formula or equality classification at twelve atoms is asserted. The counterexample to extrapolation concerns a sharp constant. It follows already from (4), irrespective of any proposed characterization of equality in the allocation construction.

## 8. Reproduction guide

All eight source blocks below were executed with assertions enabled using CPython 3.13.15 and its standard library. The calculations of inequalities use integers or exact fractions. Each source is complete, with LF line endings and one final LF. The hashes cover the bytes between the opening and closing fences, excluding the fence lines. The 83-line blocks are given separately to preserve the exact target coefficients and calls.

| Appendix | Bytes | LF | SHA-256 of source |
|---|---:|---:|---|
| A | 3414 | 83 | `1695775cbfa068bdec89d748c64c77b8c65bd9307e72436b695d923d947827b0` |
| B | 3395 | 83 | `8cb0e20c9c3a346b28d949e1fd00de851083f8cec77b6eefa9ffd315e0f57bc0` |
| C | 3431 | 83 | `e39794f0a984469bd5fc39d58c6889655adf679efd85e6a726e0011106426984` |
| D | 4361 | 118 | `48beaa7b0025196d699fcc83f3b1fbb4ff8d0b5184ea0f6408aebb87648226e3` |
| E | 4026 | 97 | `995aa242eead9dad5ad88a62e67b60ef3a19f44f857246fdacba3c1efd46c700` |
| F | 3714 | 89 | `e5c577ee75c737e03cdd5d6feb9721499dd31875ae1ae53d099230bdc9bde86f` |
| G | 4326 | 120 | `b50669933c97ffed4eca61f5e27068717635213598658bc8390d8b355f45ce8f` |
| H | 1544 | 41 | `4a0286426be5b8ea261683dc4168f7398842711dd39ad89277662e467b4d4e0a` |

The following reader checks the table against the Markdown source before executing the requested blocks. Run it as the standard input of `python3 -I -B -S - manuscript.md`, with the manuscript path as the first argument. An optional second argument such as `ABCG` selects a subset. H takes the definitions in A and D from the same text without invoking their main loops. A through G also run individually. Keep Python assertions enabled. Inspect the source before execution.

The entries of `expected` give the length and SHA-256 of each program's standard output in the recorded run, encoded as ASCII with LF endings. The reader prints the output and checks both values. A change in Python's formatting of containers can change the output hashes. The mathematical comparisons and the counts in Sections 5–7 specify the checks independently of this formatting.

```python
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
from pathlib import Path
import re
import sys

expected = {
    'A': (523, '8ddee27f97c90b13b2f781bdabcba888891373273499fcc7a69e7d60678e7cf0'),
    'B': (262, '8b595b8aaf8205087872b9f8d348aed26c6d1015b8eb5b6f07eb6a9366f01fb8'),
    'C': (359, 'c3a5fa0453dbebe1f548fcfb5b72231bea41e686fb92dee3167b5e3a64db229d'),
    'D': (306, 'b0bc17b0161be725d7483349020f70a895f1457c5d5a5bfca4f2f9f8693d4921'),
    'E': (95, '7fa8792875e663a661ea8dcd0994d82677ebd77cda7f5bfcf66215f766554fcf'),
    'F': (523, 'd3f65d6b8e526c62277be6072d19cd041491da974fc7dbf407f474213d0134b3'),
    'G': (568, '5d067ad6d7c8debaf01df511107a9a99ba707baa4b587d46a39c685b27f06a9a'),
    'H': (168, '63972722718202cc71807239886d6944780d28964627a5ad7ef675f4dce549b9'),
}

def extract(data):
    assert __debug__ and b'\r' not in data
    manifest = re.findall(
        rb'^\| ([A-H]) \| (\d+) \| (\d+) \| \x60([0-9a-f]{64})\x60 \|$',
        data, re.M)
    listings = re.findall(
        rb'^## Appendix ([A-H])\. [^\n]*\n\n\x60{3}python\n(.*?)^\x60{3}$',
        data, re.M | re.S)
    assert len(manifest) == len(listings) == 8
    src = {i.decode(): s for i, s in listings}
    assert sorted(src) == sorted(expected) == [i.decode() for i, *_ in manifest]
    for i, n, l, digest in manifest:
        s = src[i.decode()]
        assert len(s) == int(n) and s.count(b'\n') == int(l)
        assert sha256(s).hexdigest().encode() == digest
        compile(s, '<listing ' + i.decode() + '>', 'exec')
    return src

def replay(data, selection='ABCDEFGH'):
    src = extract(data)
    for i in selection:
        env = {}
        if i == 'H':
            for j in ('A', 'D'):
                env[j] = {}
                exec(src[j].split(b'def run(b):', 1)[0], env[j])
        log = StringIO()
        with redirect_stdout(log):
            exec(src[i], env)
        out = log.getvalue().encode('ascii')
        actual = len(out), sha256(out).hexdigest()
        print(i, *actual, flush=True)
        print(out.decode(), end='', flush=True)
        assert actual == expected[i], i

if __name__ == '__main__':
    replay(Path(sys.argv[1]).read_bytes(), *sys.argv[2:])
```

## Appendix A. The eleven-atom bound and stationary equality tuples

```python
from itertools import combinations as C
from functools import lru_cache
from math import gcd
from collections import Counter
@lru_cache(None)
def steps(a,b):
    out=[]
    for t in C(range(a+b),a):
        p=tuple(x-i for i,x in enumerate(t))
        out.append((p,{i+1 for i in range(a-1) if p[i]!=p[i+1]},set(p)))
    return out
def gen(c,p,left,b):
    a=c[-1]
    if len(c)==5:
        if not b and c<=c[::-1] and all(i in left for i in range(1,a)):yield c,p
        return
    for m in range(1,b+2):
        for t,u,v in steps(a,m):
            if all(i in left or i in u for i in range(1,a)):yield from gen(c+(m,),p+(t,),v,b+1-m)
def rays(c,p):
    V=[];P=[];E=[];groups=[];s=0
    for i,m in enumerate(c):
        groups.append(((1<<m)-1)<<s)
        for j in range(m):
            r=s+j
            choices=[r-1] if j else []
            if i:
                for t,v in enumerate(p[i-1]):
                    if v>j:E.append((s-c[i-1]+t,r))
                    else:choices.append(s-c[i-1]+t)
            if j:V.append(tuple(int(a==r)-int(a==r-1) for a in range(sum(c))))
            P.append({2**r+x for a in choices for x in P[a]} or {2**r})
        s+=m
    V.insert(0,tuple(int(any(g&(-g)==1<<a for g in groups)) for a in range(s)))
    def wins(x,y):
        l=sum(int(y&g==0 and x&g==g)-int(bool(y&~x&g)) for g in groups)
        return l>0 or (l==0 and (x>y or any((x^y)&g not in (0,g) for g in groups)))
    U=set().union(*P)
    U=[x for x in U if not any(x!=y and x&y==x for y in U)]
    A=[tuple(i for i in range(s) if not(x>>i)&1) for x in sorted(U) if not any(wins(y,x) for y in U)]
    return V,A,E
def cut(V,H):
    j=next((i for i in range(1,len(V)) if H[i]),None)
    if j is None:return []
    def reduce(x,a):
        if not a:return x
        y=tuple(abs(H[j])*r-(a if H[j]>0 else -a)*s for r,s in zip(x,V[j]))
        d=gcd(*y)
        return tuple(t//d for t in y)
    return [reduce(x,H[i]) for i,x in enumerate(V) if i!=j]
def run(b):
    Z=Counter();sol=set()
    for a in range(1,b+2):
        for c,p in gen((a,),(),set(),b+1-a):
            Z['layouts']+=1
            V,A,E=rays(c,p)
            def out(x,S):return sum(x[i] for i in S)
            M=[[out(x,S) for x in V] for S in A]
            def Q(x,y):return sum(x[i]*y[j]+y[i]*x[j] for i,j in E)
            t=sum(c[1::2])-2
            for k in range(max(t,b-t)+1,min(b+1,len(A))+1):
                for ix in C(range(len(A)),k):
                    if any(len({M[i][j] for i in ix})<2 for j in range(1,b+1)):continue
                    Z['bases']+=1
                    B=V;S=A[ix[0]]
                    for i in ix[1:]:
                        B=cut(B,[out(x,A[i])-out(x,S) for x in B])
                        if not B:break
                    if not B:continue
                    def H(x,y):return 17*Q(x,y)-5*out(x,S)*out(y,S)
                    if any(H(y,y)<=0 for y in B[1:]):continue
                    for y in B[1:]:
                        B=cut(B,[H(y,x) for x in B])
                        if not B:break
                    if not B or min(B[0])<=0:continue
                    x=B[0];r=out(x,S)
                    if not r or min(out(x,Ai) for Ai in A)<r:continue
                    Z['positive']+=1
                    assert H(x,x)>=0
                    if H(x,x)==0:
                        sol.add((c,p,tuple(v//gcd(*x) for v in x)))
    print(b,Z,sorted(sol))
for b in range(7):run(b)
```

## Appendix B. The twelve-atom bound

```python
from itertools import combinations as C
from functools import lru_cache
from math import gcd
from collections import Counter
@lru_cache(None)
def steps(a,b):
    out=[]
    for t in C(range(a+b),a):
        p=tuple(x-i for i,x in enumerate(t))
        out.append((p,{i+1 for i in range(a-1) if p[i]!=p[i+1]},set(p)))
    return out
def gen(c,p,left,b):
    a=c[-1]
    if len(c)==5:
        if not b and c<=c[::-1] and all(i in left for i in range(1,a)):yield c,p
        return
    for m in range(1,b+2):
        for t,u,v in steps(a,m):
            if all(i in left or i in u for i in range(1,a)):yield from gen(c+(m,),p+(t,),v,b+1-m)
def rays(c,p):
    V=[];P=[];E=[];groups=[];s=0
    for i,m in enumerate(c):
        groups.append(((1<<m)-1)<<s)
        for j in range(m):
            r=s+j
            choices=[r-1] if j else []
            if i:
                for t,v in enumerate(p[i-1]):
                    if v>j:E.append((s-c[i-1]+t,r))
                    else:choices.append(s-c[i-1]+t)
            if j:V.append(tuple(int(a==r)-int(a==r-1) for a in range(sum(c))))
            P.append({2**r+x for a in choices for x in P[a]} or {2**r})
        s+=m
    V.insert(0,tuple(int(any(g&(-g)==1<<a for g in groups)) for a in range(s)))
    def wins(x,y):
        l=sum(int(y&g==0 and x&g==g)-int(bool(y&~x&g)) for g in groups)
        return l>0 or (l==0 and (x>y or any((x^y)&g not in (0,g) for g in groups)))
    U=set().union(*P)
    U=[x for x in U if not any(x!=y and x&y==x for y in U)]
    A=[tuple(i for i in range(s) if not(x>>i)&1) for x in sorted(U) if not any(wins(y,x) for y in U)]
    return V,A,E
def cut(V,H):
    j=next((i for i in range(1,len(V)) if H[i]),None)
    if j is None:return []
    def reduce(x,a):
        if not a:return x
        y=tuple(abs(H[j])*r-(a if H[j]>0 else -a)*s for r,s in zip(x,V[j]))
        d=gcd(*y)
        return tuple(t//d for t in y)
    return [reduce(x,H[i]) for i,x in enumerate(V) if i!=j]
def run(b):
    Z=Counter();sol=set()
    for a in range(1,b+2):
        for c,p in gen((a,),(),set(),b+1-a):
            Z['layouts']+=1
            V,A,E=rays(c,p)
            def out(x,S):return sum(x[i] for i in S)
            M=[[out(x,S) for x in V] for S in A]
            def Q(x,y):return sum(x[i]*y[j]+y[i]*x[j] for i,j in E)
            t=sum(c[1::2])-2
            for k in range(max(t,b-t)+1,min(b+1,len(A))+1):
                for ix in C(range(len(A)),k):
                    if any(len({M[i][j] for i in ix})<2 for j in range(1,b+1)):continue
                    Z['bases']+=1
                    B=V;S=A[ix[0]]
                    for i in ix[1:]:
                        B=cut(B,[out(x,A[i])-out(x,S) for x in B])
                        if not B:break
                    if not B:continue
                    def H(x,y):return 7*Q(x,y)-2*out(x,S)*out(y,S)
                    if any(H(y,y)<=0 for y in B[1:]):continue
                    for y in B[1:]:
                        B=cut(B,[H(y,x) for x in B])
                        if not B:break
                    if not B or min(B[0])<=0:continue
                    x=B[0];r=out(x,S)
                    if not r or min(out(x,Ai) for Ai in A)<r:continue
                    Z['positive']+=1
                    assert H(x,x)>=0
                    if H(x,x)==0:
                        sol.add((c,p,tuple(v//gcd(*x) for v in x)))
    print(b,Z,sorted(sol))
run(7)
```

## Appendix C. The sharp targets at smaller budgets

```python
from itertools import combinations as C
from functools import lru_cache
from math import gcd
from collections import Counter
@lru_cache(None)
def steps(a,b):
    out=[]
    for t in C(range(a+b),a):
        p=tuple(x-i for i,x in enumerate(t))
        out.append((p,{i+1 for i in range(a-1) if p[i]!=p[i+1]},set(p)))
    return out
def gen(c,p,left,b):
    a=c[-1]
    if len(c)==5:
        if not b and c<=c[::-1] and all(i in left for i in range(1,a)):yield c,p
        return
    for m in range(1,b+2):
        for t,u,v in steps(a,m):
            if all(i in left or i in u for i in range(1,a)):yield from gen(c+(m,),p+(t,),v,b+1-m)
def rays(c,p):
    V=[];P=[];E=[];groups=[];s=0
    for i,m in enumerate(c):
        groups.append(((1<<m)-1)<<s)
        for j in range(m):
            r=s+j
            choices=[r-1] if j else []
            if i:
                for t,v in enumerate(p[i-1]):
                    if v>j:E.append((s-c[i-1]+t,r))
                    else:choices.append(s-c[i-1]+t)
            if j:V.append(tuple(int(a==r)-int(a==r-1) for a in range(sum(c))))
            P.append({2**r+x for a in choices for x in P[a]} or {2**r})
        s+=m
    V.insert(0,tuple(int(any(g&(-g)==1<<a for g in groups)) for a in range(s)))
    def wins(x,y):
        l=sum(int(y&g==0 and x&g==g)-int(bool(y&~x&g)) for g in groups)
        return l>0 or (l==0 and (x>y or any((x^y)&g not in (0,g) for g in groups)))
    U=set().union(*P)
    U=[x for x in U if not any(x!=y and x&y==x for y in U)]
    A=[tuple(i for i in range(s) if not(x>>i)&1) for x in sorted(U) if not any(wins(y,x) for y in U)]
    return V,A,E
def cut(V,H):
    j=next((i for i in range(1,len(V)) if H[i]),None)
    if j is None:return []
    def reduce(x,a):
        if not a:return x
        y=tuple(abs(H[j])*r-(a if H[j]>0 else -a)*s for r,s in zip(x,V[j]))
        d=gcd(*y)
        return tuple(t//d for t in y)
    return [reduce(x,H[i]) for i,x in enumerate(V) if i!=j]
def run(b):
    Z=Counter();sol=set()
    for a in range(1,b+2):
        for c,p in gen((a,),(),set(),b+1-a):
            Z['layouts']+=1
            V,A,E=rays(c,p)
            def out(x,S):return sum(x[i] for i in S)
            M=[[out(x,S) for x in V] for S in A]
            def Q(x,y):return sum(x[i]*y[j]+y[i]*x[j] for i,j in E)
            t=sum(c[1::2])-2
            for k in range(max(t,b-t)+1,min(b+1,len(A))+1):
                for ix in C(range(len(A)),k):
                    if any(len({M[i][j] for i in ix})<2 for j in range(1,b+1)):continue
                    Z['bases']+=1
                    B=V;S=A[ix[0]]
                    for i in ix[1:]:
                        B=cut(B,[out(x,A[i])-out(x,S) for x in B])
                        if not B:break
                    if not B:continue
                    def H(x,y):return [18,25,25,26,26,27][b]*Q(x,y)-8*out(x,S)*out(y,S)
                    if any(H(y,y)<=0 for y in B[1:]):continue
                    for y in B[1:]:
                        B=cut(B,[H(y,x) for x in B])
                        if not B:break
                    if not B or min(B[0])<=0:continue
                    x=B[0];r=out(x,S)
                    if not r or min(out(x,Ai) for Ai in A)<r:continue
                    Z['positive']+=1
                    assert H(x,x)>=0
                    if H(x,x)==0:
                        sol.add((c,p,tuple(v//gcd(*x) for v in x)))
    print(b,Z,len(sol))
for b in range(6):run(b)
```

## Appendix D. Fixed outside mass with suffix coordinates

```python
from itertools import combinations as C,accumulate
from math import gcd
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def steps(a,b):
    out=[]
    for t in C(range(a+b),a):
        p=tuple(x-i for i,x in enumerate(t))
        out.append((p,{i+1 for i in range(a-1) if p[i]!=p[i+1]},set(p)))
    return out
def gen(c,p,left,b):
    a=c[-1]
    if len(c)==5:
        if not b and c<=c[::-1] and all(i in left for i in range(1,a)):yield c,p
        return
    for m in range(1,b+2):
        for t,u,v in steps(a,m):
            if all(i in left or i in u for i in range(1,a)):yield from gen(c+(m,),p+(t,),v,b+1-m)
def levels(c,p):
    off=[sum(c[:i]) for i in range(5)]
    def seg(i,j):
        r=1<<(off[i]+j)
        for k in range(j,c[i]):
            if i<4 and p[i][k]<c[i+1]:
                for tail in seg(i+1,p[i][k]): yield r|tail
            if k+1<c[i]: r|=1<<(off[i]+k+1)
        yield r
    D={}
    for i in range(5):
        for w in seg(i,0):
            bits=tuple((w>>j)&1 for j in range(sum(c)))
            v=tuple(bits[j]-bits[j-1] for j in range(1,len(bits)) if j not in off)
            h=sum(bits[j] for j in off)
            D[v]=max(D.get(v,-1),h)
    def beats(a,b):
        it=iter(v-u for v,u in zip(a,b))
        return a[-1]-b[-1]+sum(min([0]+list(accumulate(next(it) for _ in range(k-1)))) for k in c)>=0
    return {a for a in [v+(h,) for v,h in D.items()] if all(v+(h,)==a or not beats(v+(h,),a) for v,h in D.items())}

def mult(c,p):
    s=sum(c)-5
    # Variables are the masses of suffixes after each internal gap and the common total.
    offset=0
    nxt=[]
    R=[]
    for m in c:
        u=[s]+list(range(offset,offset+m-1))+[-1]
        R.extend(zip(u,u[1:]))
        nxt.append(u)
        offset+=m-1
    Z=[]
    for i,P in enumerate(p):
        for j,k in enumerate(P):
            if k:
                a=nxt[i][j];b=nxt[i][j+1];d=nxt[i+1][k]
                Z.append((a,b,d))
    return R,Z
def feasible(c,p):
    s=sum(c)-5;T=s+1
    A=[tuple(-j for j in v[:-1])+(5-v[-1],-1) for v in sorted(levels(c,p))]
    R,Z=mult(c,p)
    cone=[tuple(int(i==j) for j in range(T+1)) for i in range(T+1)]
    def dot(a,x):return sum(u*v for u,v in zip(a,x) if u and v)
    def Q(x,y):
        xx=x[:-1]+(0,);yy=y[:-1]+(0,)
        return sum((xx[a]-xx[b])*(yy[s]-yy[d])+(yy[a]-yy[b])*(xx[s]-xx[d]) for a,b,d in Z)
    def rec(B,j):
        # Eliminate all constraints that are still undecided, using only independence and consistency.
        for k in range(j,len(A)):
            v=A[k];L=[dot(v,x) for x in B]
            pivot=next((r for r in range(len(B)-1) if L[r]),-1)
            if pivot<0:continue
            if L[pivot]<0:L=[-y for y in L]
            def sub(i):
                if not L[i]:return B[i]
                u=L[pivot];w=L[i]
                return tuple(u*x-w*y for x,y in zip(B[i],B[pivot]))
            D=[sub(i) for i in range(len(B)) if i!=pivot]
            if len(D)>1: yield from rec(D,k+1)
            # Positive pivots and stationary vector through orthogonalization of the restriction of 2E.
            while len(D)>1:
                y=D[0]
                q=Q(y,y)
                if q<=0:break
                def orth(x):
                    t=Q(x,y)
                    if not t:return x
                    u=gcd(t,q)
                    return tuple((q//u)*a-(t//u)*b for a,b in zip(x,y))
                D=[orth(x) for x in D[1:]]
            if len(D)!=1:continue
            x=D[0];r=x[-1];m=x[s]
            if m<=0:continue
            y=x[:-1]+(0,)
            w=tuple(y[a]-y[b] for a,b in R)
            if min(w)<=0 or any(dot(t,x)<0 for t in A):continue
            # Explicit re-evaluation in the original atom chart.
            o=0;C=0
            for i,v in enumerate(p):
                C+=sum(w[o+l]*sum(w[o+c[i]:o+c[i]+a]) for l,a in enumerate(v))
                o+=c[i]
            assert Q(x,x)==2*C
            yield r,C,tuple(t//gcd(*w) for t in w)
    yield from rec(cone,0)
def run(b):
    m=0;sol=set()
    for i in range(1,b+2):
        for c,p in gen((i,),(),set(),b-i+1):
            for r,E,x in feasible(c,p):
                m+=1
                a=34*E-5*r*r if b<7 else 7*E-r*r
                assert a>=0,(b,c,p,r,E,x)
                if not a:sol.add((c,p,x))
    print(b,m,sorted(sol),flush=True)
run(6)
run(7)
```

## Appendix E. Descent and principal-atom diagnostic at twelve atoms

```python
from itertools import combinations as C
from functools import lru_cache
from math import gcd
from collections import Counter
@lru_cache(None)
def steps(a,b):
    out=[]
    for t in C(range(a+b),a):
        p=tuple(x-i for i,x in enumerate(t))
        out.append((p,{i+1 for i in range(a-1) if p[i]!=p[i+1]},set(p)))
    return out
def gen(c,p,left,b):
    a=c[-1]
    if len(c)==5:
        if not b and c<=c[::-1] and all(i in left for i in range(1,a)):yield c,p
        return
    for m in range(1,b+2):
        for t,u,v in steps(a,m):
            if all(i in left or i in u for i in range(1,a)):yield from gen(c+(m,),p+(t,),v,b+1-m)
def rays(c,p):
    V=[];P=[];E=[];groups=[];s=0
    for i,m in enumerate(c):
        groups.append(((1<<m)-1)<<s)
        for j in range(m):
            r=s+j
            choices=[r-1] if j else []
            if i:
                for t,v in enumerate(p[i-1]):
                    if v>j:E.append((s-c[i-1]+t,r))
                    else:choices.append(s-c[i-1]+t)
            if j:V.append(tuple(int(a==r)-int(a==r-1) for a in range(sum(c))))
            P.append({2**r+x for a in choices for x in P[a]} or {2**r})
        s+=m
    V.insert(0,tuple(int(any(g&(-g)==1<<a for g in groups)) for a in range(s)))
    def wins(x,y):
        l=sum(int(y&g==0 and x&g==g)-int(bool(y&~x&g)) for g in groups)
        return l>0 or (l==0 and (x>y or any((x^y)&g not in (0,g) for g in groups)))
    U=set().union(*P)
    U=[x for x in U if not any(x!=y and x&y==x for y in U)]
    A=[tuple(i for i in range(s) if not(x>>i)&1) for x in sorted(U) if not any(wins(y,x) for y in U)]
    return V,A,E
def cut(V,H):
    j=next((i for i in range(1,len(V)) if H[i]),None)
    if j is None:return []
    def reduce(x,a):
        if not a:return x
        y=tuple(abs(H[j])*r-(a if H[j]>0 else -a)*s for r,s in zip(x,V[j]))
        d=gcd(*y)
        return tuple(t//d for t in y)
    return [reduce(x,H[i]) for i,x in enumerate(V) if i!=j]
def run(b):
    Z=Counter();sol=set()
    for a in range(1,b+2):
        for c,p in gen((a,),(),set(),b+1-a):
            Z['layouts']+=1
            V,A,E=rays(c,p)
            def out(x,S):return sum(x[i] for i in S)
            M=[[out(x,S) for x in V] for S in A]
            def Q(x,y):return sum(x[i]*y[j]+y[i]*x[j] for i,j in E)
            t=sum(c[1::2])-2
            for k in range(max(t,b-t)+1,min(b+1,len(A))+1):
                for ix in C(range(len(A)),k):
                    if any(len({M[i][j] for i in ix})<2 for j in range(1,b+1)):continue
                    Z['bases']+=1
                    B=V;S=A[ix[0]]
                    for i in ix[1:]:
                        B=cut(B,[out(x,A[i])-out(x,S) for x in B])
                        if not B:break
                    if not B:continue
                    def H(x,y):return 7*Q(x,y)-2*out(x,S)*out(y,S)
                    if any(H(y,y)<=0 for y in B[1:]):continue
                    for y in B[1:]:
                        B=cut(B,[H(y,x) for x in B])
                        if not B:break
                    if not B or min(B[0])<=0:continue
                    x=B[0];r=out(x,S)
                    if not r or min(out(x,Ai) for Ai in A)<r:continue
                    Z['positive']+=1
                    if H(x,x)<0:print("loss",c,p,x,r,Q(x,x));return
                    if H(x,x)==0:
                        sol.add((c,p,tuple(v//gcd(*x) for v in x)))
    print(b,Z,len(sol))
    def inspect(c,p,x):
        off=0;f=[0]*c[0];u=[f]
        for m,v in zip(c[1:],p):
            f=[min(a+int(j>i) for a,j in zip(f,v)) for i in range(m)]
            u.append(f)
        J=min(f)
        good=[[True]*m for m in c]
        for i,v in enumerate(p):
            for l,r in enumerate(v):
                for j in range(c[i+1]):
                    if int(r>j)+u[i][l]-u[i+1][j]:good[i][l]=good[i+1][j]=False
        return J,tuple(i+1 for i,g in enumerate(good) if not any(g))
    print(Counter(inspect(*s) for s in sol))
    print(next((s for s in sorted(sol) if inspect(*s)[1]),None))
run(7)
```

## Appendix F. Fixed outside mass with the preliminary filters

```python
from itertools import combinations as C
from functools import lru_cache
from math import gcd
from collections import Counter
@lru_cache(None)
def steps(a,b):
    out=[]
    for t in C(range(a+b),a):
        p=tuple(x-i for i,x in enumerate(t))
        out.append((p,{i+1 for i in range(a-1) if p[i]!=p[i+1]},set(p)))
    return out
def gen(c,p,left,b):
    a=c[-1]
    if len(c)==5:
        if not b and c<=c[::-1] and all(i in left for i in range(1,a)):yield c,p
        return
    for m in range(1,b+2):
        for t,u,v in steps(a,m):
            if all(i in left or i in u for i in range(1,a)):yield from gen(c+(m,),p+(t,),v,b+1-m)
def rays(c,p):
    V=[];P=[];E=[];groups=[];s=0
    for i,m in enumerate(c):
        groups.append(((1<<m)-1)<<s)
        for j in range(m):
            r=s+j
            choices=[r-1] if j else []
            if i:
                for t,v in enumerate(p[i-1]):
                    if v>j:E.append((s-c[i-1]+t,r))
                    else:choices.append(s-c[i-1]+t)
            if j:V.append(tuple(int(a==r)-int(a==r-1) for a in range(sum(c))))
            P.append({2**r+x for a in choices for x in P[a]} or {2**r})
        s+=m
    V.insert(0,tuple(int(any(g&(-g)==1<<a for g in groups)) for a in range(s)))
    def wins(x,y):
        l=sum(int(y&g==0 and x&g==g)-int(bool(y&~x&g)) for g in groups)
        return l>0 or (l==0 and (x>y or any((x^y)&g not in (0,g) for g in groups)))
    U=set().union(*P)
    U=[x for x in U if not any(x!=y and x&y==x for y in U)]
    A=[tuple(i for i in range(s) if not(x>>i)&1) for x in sorted(U) if not any(wins(y,x) for y in U)]
    return V,A,E
def cut(V,H):
    j=next((i for i in range(1,len(V)) if H[i]),None)
    if j is None:return []
    def reduce(x,a):
        if not a:return x
        y=tuple(abs(H[j])*r-(a if H[j]>0 else -a)*s for r,s in zip(x,V[j]))
        d=gcd(*y)
        return tuple(t//d for t in y)
    return [reduce(x,H[i]) for i,x in enumerate(V) if i!=j]
def run(b):
    Z=Counter();sol=set()
    for a in range(1,b+2):
        for c,p in gen((a,),(),set(),b+1-a):
            Z['layouts']+=1
            V,A,E=rays(c,p)
            def out(x,S):return sum(x[i] for i in S)
            M=[[out(x,S) for x in V] for S in A]
            def Q(x,y):return sum(x[i]*y[j]+y[i]*x[j] for i,j in E)
            t=sum(c[1::2])-2
            for k in range(max(t,b-t)+1,min(b+1,len(A))+1):
                for ix in C(range(len(A)),k):
                    if any(len({M[i][j] for i in ix})<2 for j in range(1,b+1)):continue
                    Z['bases']+=1
                    B=V;S=A[ix[0]]
                    for i in ix[1:]:
                        B=cut(B,[out(x,A[i])-out(x,S) for x in B])
                        if not B:break
                    if not B:continue
                    z=next((i for i,y in enumerate(B) if out(y,S)),None)
                    if z is None:continue
                    B=list(B);w=B.pop(z)
                    if out(w,S)<0:w=tuple(-a for a in w)
                    d=out(w,S)
                    H=[tuple(d*j-h*i for i,j in zip(w,y)) for y in B for h in [out(y,S)]]
                    if any(Q(y,y)<=0 for y in H):continue
                    B=[w]+H
                    for y in H:
                        B=cut(B,[Q(y,x) for x in B])
                        if not B:break
                    if not B or min(B[0])<=0:continue
                    x=B[0];r=out(x,S)
                    if not r or min(out(x,Ai) for Ai in A)<r:continue
                    Z['positive']+=1
                    assert 17*Q(x,x)>=5*r*r
                    if 17*Q(x,x)==5*r*r:
                        sol.add((c,p,tuple(v//gcd(*x) for v in x)))
    print(b,Z,sorted(sol))
for b in range(7):run(b)
```

## Appendix G. Witnesses, polynomial identities, physical words and ties

```python
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product

def energy(lab, mass, pos):
    return tuple(sum(mass[i]*mass[j] for i,a in enumerate(lab) if a==k
                     for j,b in enumerate(lab) if b==k+1 and pos[i]>pos[j])
                 for k in range(1,5))

def cutcheck(lab, mass, pos):
    # Each cut can be moved to a support location without a loss.
    # Indices -1 and max(pos)+1 stand for the two infinite ends.
    H=Counter()
    for t in combinations_with_replacement(range(max(pos)+1),4):
        c=(-1,)+t+(max(pos)+1,)
        H[sum(w for a,w,x in zip(lab,mass,pos) if c[a-1]<=x<=c[a])]+=1
    return max(H)

def gaps(lab, mass):
    H=Counter()
    for t in combinations_with_replacement(range(len(lab)+1),4):
        c=(0,)+t+(len(lab),)
        H[sum(w for i,(a,w) in enumerate(zip(lab,mass)) if c[a-1]<=i<c[a])]+=1
    return max(H), H[max(H)], sum(H.values())

def score(word, mass, C4):
    lab=tuple(map(int,word))
    assert len(lab)==len(mass) and min(mass)>0
    d=sum(w for a,w in zip(lab,mass) if a==1)
    assert all(sum(w for a,w in zip(lab,mass) if a==k)==d for k in range(1,6))
    e=energy(lab,mass,range(len(lab)))
    L=[]
    for i,(a,w) in enumerate(zip(lab,mass)):
        L.append(w+max([0]+[L[j] for j in range(i) if lab[j]<=a]))
    t,h,s=gaps(lab,mass)
    assert t==max(L) and sum(e)>0 and 4*(5*d-t)**2==C4*sum(e)
    print(word,d,t,h,s,e)
    return lab,L

cases=[
    ('53412',(1,1,1,1,1),18),
    ('345123',(1,2,2,2,2,1),25),
    ('34512123',(2,5,5,4,1,1,4,3),26),
    ('3434512123',(3,2,2,8,10,8,2,2,8,5),27),
    ('43451212323',(2,4,10,12,9,3,3,6,3,3,5),Q(136,5)),
    ('343451212323',(1,1,1,4,5,4,1,1,3,1,1,2),28),
    ('343415452323',(2,1,1,3,5,1,1,4,4,1,1,1),28)]
for z in cases:
    a,L=score(*z)
    if len(a)==11:
        assert L==[2,4,14,26,9,12,12,18,21,21,26]
        rows=[[j for j,x in enumerate(a,1) if x==k] for k in range(1,6)]
        desc=Counter(sum(i>j for i,j in zip(p,p[1:])) for p in product(*rows))
        assert desc=={1:21,2:14,3:1}
        lift=lambda i:i+11*(i<=4)
        inv=[(i,j) for r,s in zip(rows,rows[1:])
             for i in r for j in s if lift(i)>lift(j)]
        assert sorted(inv)==[(2,1),(7,6),(10,9)]
        assert set(range(1,12))-set(sum(inv,()))=={3,4,5,8,11}
        print(sorted(desc.items()),sorted(inv))

P=((0,),(2,3),(0,1,3),(0,0,1))
W=((12,),(10,2),(5,3,4),(3,6,3),(3,9))
rows=[[(i,j) for j in range(len(r))] for i,r in enumerate(W)]
pred={x:set() for r in rows for x in r}
for r in rows:
    for x,y in zip(r,r[1:]):pred[y].add(x)
for r,s,p in zip(rows,rows[1:],P):
    for x,k in zip(r,p):
        pred[x].update(s[:k])
        for y in s[k:]:pred[y].add(x)

def orders(left, prefix=()):
    if not left:yield prefix
    for x in sorted(left):
        if left.isdisjoint(pred[x]):
            yield from orders(left-{x},prefix+(x,))
hist=Counter()
eq=set()
ties=Counter()
for z in orders(set(pred)):
    lab=tuple(i+1 for i,j in z)
    mass=tuple(W[i][j] for i,j in z)
    t,h,s=gaps(lab,mass)
    assert s==1365 and sum(energy(lab,mass,range(11)))==170
    hist[t]+=1
    if t!=26:continue
    for a,b in ((lab,mass),(tuple(6-i for i in lab[::-1]),mass[::-1])):
        word=''.join(map(str,a))
        eq.add(word)
        choices=[(0,1) if i<j else (1,) for i,j in zip(a,a[1:])]
        for inc in product(*choices):
            pos=[0]
            for r in inc:pos.append(pos[-1]+r)
            assert sum(energy(a,b,pos))==170 and cutcheck(a,b,pos)==26
            ties[word]+=1
assert hist=={26:4,30:1,31:4,33:4,34:9,35:30,38:10,40:12}
assert len(eq)==8 and sum(ties.values())==384
print(sorted(hist.items()))
print(sorted(ties.items()))

# Each identity has degree at most two in each independent variable.
for u,s,t in product((Q(0),Q(1,2),Q(1)),repeat=3):
    v,w,d=u,s,t
    R=3-w+v
    E=1+2*d*d+w*v
    assert 2*E-w*R==(1-w)*(2-w)+4*d*d+w*v
    E0=1+2*d*d+w*(2*w+2*d-1)
    i=w-Q(1,3)
    j=d-Q(1,4)
    assert 34*E0-5*(2+w+2*d)**2==63*i*i+48*i*j+48*j*j
    c=u+Q(2,3)
    d=s+Q(1,4)
    f=t+Q(1,4)
    a,b,e=2*c-d-f,c-d,1-f
    out=(3-a+c,3-b+f,3-c+d+f,4-b-e,4-c+d-e)
    E=a*c+1-a+d*(c-b)+1-c+f*(1-e)
    assert len(set(out))==1
    assert 34*E-5*out[0]**2==63*u*u-24*u*(s+t)+12*(s+t)**2+17*(s-t)**2
print('identities OK')
```

## Appendix H. Diagram counts, dominance and inversion pairs

```python
from math import comb,prod
from itertools import combinations,product
from collections import Counter

def allcounts(b):
    for c in combinations(range(1,b+5),4):
        yield tuple(j-i for i,j in zip((0,)+c,c+(5+b,)))

def count(c):
    return sum((-1)**(sum(c)-sum(k))*prod(comb(x-1,y-1) for x,y in zip(c,k))
               *prod(comb(x+y,x) for x,y in zip(k,k[1:]))
               for k in product(*(range(1,x+1) for x in c)))

def compare(A,D):
    totals=Counter()
    for b in range(8):
        hit=Counter()
        full=0
        for x in range(1,b+2):
            for c,p in A['gen']((x,),(),set(),b+1-x):
                hit[c]+=1
                V,S,edges=A['rays'](c,p)
                forms={tuple(-sum(y[i] for i in s) for y in V[1:])+
                       (5-sum(V[0][i] for i in s),) for s in S}
                small=D['levels'](c,p)
                assert small<=forms
                totals['diagrams']+=1
                totals['outside']+=len(S)
                totals['extra']+=len(forms-small)
                totals['inversions']+=len(edges)
                base=[sum(c[:j]) for j in range(5)]
                direct={(base[i]+a,base[i+1]+h) for i,P in enumerate(p)
                        for a,k in enumerate(P) for h in range(k)}
                assert direct==set(edges) and len(edges)==len(direct)
        for c in allcounts(b):
            q=count(c)
            full+=q
            assert hit[c]==(q if c<=c[::-1] else 0)
        print(b,sum(hit.values()),full)
    print(sorted(totals.items()))
compare(A,D)
```

---

**Closing status.** This is a research manuscript in progress. The mathematical results passed an independent written audit with the clarifications incorporated here. The completed English manuscript has since passed an independent full-text audit. A final independent comparison of this edition with the audited text is pending. The audit covers Part I only. Parts II and III fall outside its scope. This paper does not classify all twelve-atom maximizers. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.
