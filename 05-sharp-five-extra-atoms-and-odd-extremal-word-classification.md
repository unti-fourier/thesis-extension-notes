# Sharp ordered trimming with five extra atoms and the classification of odd extremal words

**Extension 5. English research manuscript, 24 December 2026. Work in progress.**

**Verification status.** The corrected argument for (S1)–(S24) and the full English manuscript, including the expanded proofs and both appendices, passed an independent written mathematical audit. This edition makes the restriction on the selection in (S8) explicit. The work has not been peer reviewed or verified in Lean. External sources have not been checked and priority has not been established.

## Abstract

For $n\ge5$ ordered probability laws with finite support on the real line, let $R$ be the smallest total mass lost by ordered closed cuts and $E$ the sum of strict inversion probabilities for consecutive labels. With at most five atoms beyond one per law, the sharp bound is $4R^2\le(n^2+2)E$. For odd $n$ we determine the sharp value for every way of allocating exactly five extra atoms and classify every positive-energy equality word for the overall bound. In each such word, exactly two neighboring-label comparisons in a lifted order carry the excess energy. Each uses two atoms of mass $1/n$. One principal mass is divided between two levels, and a strict inequality between the numbers of principal letters in physical prefixes characterizes the permitted interleavings.

The proof first identifies all atoms lying on some path of minimum descent count and accounts separately for the remaining atoms. A second cut bound comes from passing through an interval of the latter atoms. These bounds reduce all chain lengths to finitely many quadratic inequalities on explicit polytopes. We prove the reduction to triples of vertices and supply an exact integer certificate. A five-label restriction is essential. Omitting it admits a strictly positive counterexample to the relaxed inequality.

## 1. Statements and conventions

### 1.1. The problem

Let $n\ge5$ be an integer. For $1\le i\le n$, the law $P_i$ of $X_i$ is a probability measure with **finite** support on $\mathbb R$. The variables are independent. At a fixed label, merge coincident atoms first and discard zero masses. Write $a_i=\#\operatorname{supp}P_i$. A common location costs one atom for each label using it. Thus the budget counts labelled atoms and excludes any diffuse part.

For $-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$, use the real points of the closed intervals $[c_{i-1},c_i]$. A repeated finite cut can retain a singleton, while two equal infinite endpoints give the empty set. Define
$$
 E=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\qquad
 T=\max_c\sum_{i=1}^n P_i([c_{i-1},c_i]),\qquad R=n-T.
$$
There is no comparison from $n$ to $1$. A tie costs zero. Put
$$
 C_{n,N}=\sup\left\{\frac{R^2}{E}\ \middle|\ E>0,\ \sum_i a_i\le N\right\}.
$$
We use $x_+=\max(x,0)$. A **point label** has $a_i=1$. For a **split label** we have $a_i>1$. The split pattern $\lambda$ lists all multiplicities greater than one in decreasing order, with repetitions. In $C^\lambda_{n,n+5}$ the positions of these labels can vary, and the budget is exactly $n+5$.

### 1.2. Results

**Theorem 1.** For every $n\ge5$,
$$
 \boxed{C_{n,n+5}=\frac{n^2+2}{4}.}
 \tag{S1}
$$
The same value holds with exactly $n+5$ labelled atoms. It is attained at distinct integer positions with rational positive masses.

**Theorem 2.** For odd $n\ge5$ the seven exact patterns have the following sharp values, all attained with rational masses at distinct ranks.
$$
\begin{array}{c|c}
 \lambda & C^\lambda_{n,n+5}-n^2/4\\ \hline
 (6)&0\\
 (5,2)&1/4\\
 (4,3)&1/3\\
 (4,2,2)&1/2\\
 (3,3,2)&1/2\\
 (3,2,2,2)&1/2\\
 (2,2,2,2,2)&1/2
\end{array}
\tag{S2}
$$
Subtracting one from each part gives the seven partitions of five. All fit already at $n=5$.

**Theorem 3.** For odd $n\ge5$, equality in $4R^2=(n^2+2)E$ with $E>0$ under the budget of Theorem 1 requires exactly $n+5$ atoms. After the tie convention of Section 1.3, the words in (S22)–(S24) are necessary and sufficient. This classifies equality for the overall bound. Smaller pattern-specific maxima in the first three rows of (S2) have separate witnesses. We do not classify all even equality words.

In the notation of the related manuscripts [P] and [Q], the coefficients at $n+3$ and $n+4$ are respectively $(n^2+1)/4$ for both parities and $(n^2+2)/4$ for even $n$, $(n^2+1)/4$ for odd $n$. The fifth extra atom increases the odd coefficient by $1/4$ and leaves the even coefficient unchanged. We give the arguments needed here, including the local pair bound and the attaining examples.

### 1.3. Physical words

Order all atoms by position, resolving ties by increasing label. A letter $i_w$ carries mass $w$ at label $i$. The subscript is omitted for unit mass. A subsequence is ordered if its labels are nondecreasing. Its weight is the sum of its masses.

The letters retained by a cut form an ordered subsequence. Conversely, for each internal cut take the greatest position selected at a label at most its index, with value $-\infty$ if nothing has yet been selected. These cuts retain the proposed ordered subsequence, possibly together with more letters. This proves that $T$ is the maximum subsequence weight and the maximum exists. By independence the energy sums products of masses over pairs in which a letter of label $i+1$ precedes one of label $i$, for $1\le i<n$. This counts strict inversions once, including when other labels share their positions. Replacing every position by its distinct rank in the expanded word preserves both quantities.

At zero energy every atom of each label precedes every atom of the next label in this order. All labels occur, so transitivity gives $T=n$. In particular the inequality holds at zero energy, and these cases are excluded from all ratio and equality classifications below.

Reversing physical order and replacing $i$ by $n+1-i$ preserves both $T$ and $E$. Dividing a letter into consecutive copies with positive masses summing to the old mass, using distinct new ranks, preserves both as well. Any ordered subsequence meeting the new run can keep the whole run, and all comparisons with other labels are unchanged.

### 1.4. The even lower bound

Let $n=2m\ge6$, $d=1/n$. For $i=1,m+1$ write
$$
 W_i=\big(i_{1-d},(i+1)_d,i_d,(i+1)_{1-d},i+2,\ldots,i+m-1\big).
$$
Place $W_{m+1}$ before $W_1$. An ordered subsequence stays in one word. Within either word the only conflict is the pair of small letters and either one can be deleted. The intervening edge in label order costs one, so
$$
 T=m-d,\qquad E=1+2d^2,\qquad R^2/E=(n^2+2)/4.
$$
This uses $n+4$ atoms. Split one letter consecutively to use $n+5$. Odd witnesses will be given with the proof of the pattern values.

## 2. Minimum descents and the exact residual energy

### 2.1. Prefixes and suffixes

Use distinct physical ranks rescaled into $(0,1)$. A **row** is one label. A path chooses one atom in each row in label order. For positions $x,y$ put $I(x,y)=\mathbf1_{\{x>y\}}$. Let $J$ be the minimum number of descents of a path. Let $F_i(x)$ be the minimum number of descents up to $x$ in row $i$, and $G_i(x)$ the corresponding minimum starting there. Thus $F_1=G_n=0$ and
$$
 F_{i+1}(y)=\min_x\{F_i(x)+I(x,y)\},\qquad
 G_i(x)=\min_y\{I(x,y)+G_{i+1}(y)\}.
$$
We can append a virtual initial position $0$ with prefix cost zero and a virtual final position $1$ with prefix cost $J$. Their masses are one. Neither changes the number of descents.

Call an atom **good** if a shortest path uses it, and **bad** otherwise. Every row contains a good atom. Between fixed neighbors $a,b$ the value $I(a,x)+I(x,b)$ belongs to $\{I(a,b),I(a,b)+1\}$. Replacing a single atom of a shortest path therefore costs at most one extra descent, including at the ends. Concatenation of minimizing prefixes and suffixes now gives
$$
 F_i(x)+G_i(x)=
 \begin{cases}J&x\text{ good},\\ J+1&x\text{ bad}.\end{cases}
 \tag{S3}
$$
On any path of length $J+1$ in descent count, both costs at any bad atom on that path are minimal, since their lower bounds already sum to $J+1$. The corresponding assertion on a shortest path holds at every atom of that path.

### 2.2. Heights and their order within a row

Define the level of $x$ as $F_i(x)$, its height as $H(x)=F_i(x)+x$, and its lifted position by increasing height. The virtual heights are $0$ and $J+1$. For two positions $x<x'$ in a real row, the prefix recurrence yields $0\le F_i(x)-F_i(x')\le1$. Consequently **the height span of any row is strictly less than one**. When the levels differ, the physical order within that row wraps around the level boundary. In all lifted constructions we sort even the atoms of a single label by height.

On a consecutive pair, including a virtual endpoint, put
$$
 r(x,y)=I(x,y)+F_i(x)-F_{i+1}(y)
       =\lceil H(x)-H(y)\rceil\ge0 .
 \tag{S4}
$$
The formula uses distinct physical ranks and the virtual endpoint conventions. Nonnegativity follows from the prefix recurrence. Along a path the sum of the residuals is its cost minus $J$. A shortest path thus has strictly increasing heights. In particular the earliest good atom of each row precedes the earliest good atom of the next row, by taking a shortest path through the latter. The latest good atoms increase as well, by taking a shortest path through the former.

### 2.3. All four kinds of edge

For good $x,y$ take a shortest path through $x$ and replace the next atom by $y$. Nonnegativity of every residual and the one-descent bound give $r(x,y)\le1$. For good $x$ and bad $y$ the same replacement gives cost $J+1$, with a minimal prefix at $y$. Thus $r(x,y)=0$. For bad $x$ and good $y$, take a shortest path through $y$ and change its predecessor to $x$. The prefix to $x$ is minimal, and the suffix from $y$ has cost $J-F_{i+1}(y)$. Hence $r(x,y)=1$. At the terminal edge these conclusions also follow from (S3). At the initial edge all residuals are zero.

Every bad atom lies above all good atoms in its row. Indeed, for a given good atom take its successor on a shortest path, using the terminal position if necessary. The good atom lies below that successor, and every bad atom in the same row lies above it by the preceding paragraph. Finally, if $x,y$ are both bad, replacing $y$ by any good atom of its row can only increase the ceiling in (S4), and the resulting residual is one. This proves $0\le r\le1$ in every case. It is exactly the indicator of a lifted inversion.

Let $b_i$ be the bad mass in row $i$, $B=\sum_i b_i$, $q=\#\{i:b_i>0\}$, $t_b$ the number of bad atoms and $h$ the number of good atoms beyond one per row. Thus $b_i<1$ and $q\le t_b$, $t_b+h\le5$. On real edges let $P_G$ sum products of original masses over lifted inversions between good atoms of consecutive labels. Define $P_B$ in the same way for bad atoms. Averaging the telescoping identity over the independent path gives
$$
 \boxed{E=J+B-\sum_{i=1}^{n-1} b_i b_{i+1}+P_G+P_B.}
 \tag{S5}
$$
In detail, the mixed contribution is $\sum_{i=1}^n b_i(1-b_{i+1})$ with $b_{n+1}=0$. This includes the bad mass in the final row. Good-to-bad edges cost zero in residuals. On a bad-to-bad pair only a lifted inversion restores the product subtracted in (S5). These signs and the terminal term will be needed in the two different compressions below.

## 3. Two ways to retain ordered mass

### 3.1. The good rows

Use original masses throughout. A set of good survivors must meet every row and contain no lifted inversion on any consecutive pair of rows. These two conditions suffice for global order by transitivity through the intermediate rows. Within a row read the survivors by increasing height. A shortest path is one feasible set. Let $d_G$ be the minimum mass of good atoms deleted subject to these conditions. An optimal set splits by levels $0,\ldots,J$, and the survivors on each level are physically ordered. Each level can use its own cuts. We obtain
$$
 \boxed{(J+1)T\ge n-B-d_G,\qquad
 R\le\frac{nJ+B+d_G}{J+1}.}
 \tag{S6}
$$

It is useful to treat the inversions as the edges of an undirected graph for purposes of deletion. A feasible set is independent and meets every row. For an upper bound on a deficit we impose one inequality for each inclusion-maximal such set. Any feasible set can be enlarged to a maximal one and masses are nonnegative. The relevant optimum maximizes surviving **mass**, or equivalently minimizes deleted mass. Maximal sets may have different weights, and ties between different optimizing sets are kept as distinct choices. No optimization by cardinality is used.

### 3.2. Few extra good atoms

If $q\ge3$, then $h\le2$. An inversion between good atoms requires a noninitial good atom on the left and a nonfinal good atom on the right. Thus there can be only one such pair, between rows having two good atoms each. If its masses are $u,v$, deleting the cheaper atom suffices and costs $\min(u,v)$. With $\eta=d_G$ this proves
$$
 0\le\eta\le1,\qquad P_G\ge\eta^2,\qquad
 t_b\ge4\ \Longrightarrow\ \eta=0
 \quad(q\ge3).
 \tag{S7}
$$
When the pair does not exist both quantities vanish.

### 3.3. Switching through bad rows

Let $[l,r]$ be a nonempty consecutive interval of real labels, each having bad mass. Choose $S$ entirely from the bad atoms in rows $l,\ldots,r$, so $S\subseteq\bigcup_{i=l}^{r}\mathrm{Bad}_i$, where $\mathrm{Bad}_i$ denotes the set of bad atoms in row $i$. Require $S$ to meet every one of these rows and to contain no lifted inversion between consecutive rows. Write $w(S)$ for its total mass. When $q\ge3$,
$$
 \boxed{(J+2)T\ge n-B-\eta+w(S)-
             \sum_{l<i<r}(1-b_i).}
 \tag{S8}
$$
Only intervals admitting such a selection contribute inequalities.

To prove this, start with an optimum good set from (S6). Suppose $l<r$. Read its rows through $l$ inclusive, then the selected bad atoms of rows $l,\ldots,r$, then its good rows from $r$ inclusive with one added to every height in this last portion. The first join is within row $l$, where every good atom precedes every bad one in lifted order. The second join is within row $r$. The largest selected bad height is strictly below the smallest surviving good height there plus one, by the row span bound. Within each of the three portions the heights increase, including within each label. Only good survivors in the strict interior are lost, of mass at most the displayed sum.

When $l=r$, keep the good rows through $l$ once, append the selected bad atoms there and shift the remaining good rows starting at $l+1$. If there is a following row, the bad-to-good residual one implies that the last selected bad height is below every following good height plus one on this edge. The inequality is strict because the real positions are distinct. At the last label there is no further join. No good mass is subtracted in a singleton interval, and the endpoint row is not duplicated.

In either construction all real heights are in $(0,J+2)$, since a bad prefix costs at most $J+1$ and a good prefix at most $J$. Each of the $J+2$ integral levels gives a physically ordered subsequence. The original masses have been used at most once, and summing the level bounds proves (S8). This also covers an interval touching the first or last row and an interval of two rows.

## 4. Finite models for the upper bound

The two models in this section use nonnegative real coordinates with row sums one. Their boundaries include zero coordinates. In applying a strictness or equality test, each coordinate representing an actual atom or an aggregate of a nonempty set of positive atoms is positive. The interval variables introduced for inequalities can be zero.

### 4.1. At most two rows with bad mass

Suppose $q\le2$. Combine all bad atoms in each affected row into one coordinate of mass $b_i$, retaining all good atoms separately. Drop rows with just one point. The remaining $m$ rows, in label order, have lengths $1+c_1,\ldots,1+c_m$ for a composition $c$ of $t=h+q\le5$ into positive parts. For $t=0$ take the unique empty composition. Mark the $q$ affected rows, placing their aggregate last. In each row let $R_i$ be the list of good coordinates in increasing height. Write $\beta_i$ for the total bad mass of this compressed row, zero on an unmarked row.

For each successive pair of lists shuffle them preserving their internal orders, requiring the first letter to come from the left and the last from the right. Record an edge $(u,v)$ if the left coordinate $u$ follows the right coordinate $v$. Write $\mathcal A$ for all these edges. The restrictions on the first and last letters follow from Section 2.2. Across a gap of omitted point rows the empty edge set is available by placing the entire left list first. In fact no good inversion is possible across such a gap, by comparison with the intervening point rows and the increasing extreme good positions. No inversion involving a dropped point row was lost. The graph therefore encodes the deletion problem exactly for the given data. It is harmless to test additional graphs from shuffles that need not come from a physical word.

With $x_u$ the mass of coordinate $u$, define
$$
 \begin{aligned}
 P&=B+\sum_{(u,v)\in\mathcal A}x_ux_v-\sum_{i=1}^{m-1}\beta_i\beta_{i+1},\\
 z&=(n-(J+1)T)_+,\qquad
 E-J\ge P,\qquad 0\le z\le m-w(S)\quad\text{for every }S .
 \end{aligned}
 \tag{S9}
$$
Here $S$ runs over the maximal independent good selections meeting all $m$ rows. The energy bound drops $P_B$ and possibly subtracts an extra product across a gap. We perform no comparison between the positions of aggregated bad atoms. For any $S$, restore the $n-m$ omitted good point atoms and sum by levels as in (S6). This gives the stated bound even with the positive part, since $w(S)\le m$. Equivalently the tightest right side is $B+d_G$. In the empty model $S=\varnothing$ and $z=0$.

### 4.2. At least three affected rows and large bad mass

Suppose $q\ge3$ and $B>2$. We use a different compression. Keep the $m=q$ rows with bad mass. Row $i$ now consists of its $c_i$ bad atoms, in lifted order, followed in storage by a single coordinate of mass $1-\beta_i$ for all its good atoms. Here $t=t_b=\sum_i c_i\le5$, $\beta_i$ is the sum of the bad coordinates and $R_i$ lists just those bad coordinates. The storage position of the good aggregate has no ordering significance. For $t=3$ allow an independent $\eta\in[0,1]$ as in (S7). For $t\ge4$ set $\eta=0$.

Adjacent compressed lists can be shuffled without restrictions. For a genuine neighboring pair, take exactly its lifted bad inversions. Across a gap put all right atoms first, obtaining the complete bipartite graph. Its product sum cancels the spurious subtraction $\beta_i\beta_{i+1}$ exactly. It also prevents an independent selection meeting both sides of the gap. Thus an interval admitting a selection in the compressed model really is a consecutive interval for the application of (S8). With the new meaning of $\mathcal A$, use
$$
\begin{aligned}
 P&=B+\eta^2+\sum_{(u,v)\in\mathcal A}x_ux_v
             -\sum_{i=1}^{m-1}\beta_i\beta_{i+1},\qquad E-J\ge P,\\
 z&=(n-(J+2)T)_+,\qquad B\ge2,\\
 z&\le B+\eta-w(S)+\sum_{l<i<r}(1-\beta_i)
          \quad(1\le l\le r\le m).
\end{aligned}
\tag{S10}
$$
Use every maximal independent selection $S$ meeting all rows of the indicated interval and confined to it. The energy inequality follows from (S5) and (S7). The last right side is nonnegative because $w(S)\le B$. The model includes $B=2$ as a closed boundary. For $J=0$ and **positive** $z$, (S6) gives a further constraint
$$
 z=n-2T\le 2(B+\eta)-n\le 2(B+\eta)-5.
$$
We use this only in the corresponding positive-deficit tests. In particular it is absent from the estimate with coefficient five in Section 5. When $J=0$ and $z=0$, that estimate alone gives $E\ge1$ and the baseline bound follows from $T\ge n/2$. In both models $0\le z\le6$ suffices, by (S9) or a singleton interval in (S10) and $B+\eta\le6$.

### 4.3. At least three affected rows and $B\le2$

This case has a short direct proof. Let $D=B+\eta$. The sum of neighboring bad products is bounded by the product of the totals on the two parities of the original rows, hence by $B^2/4$. By (S5)–(S7),
$$
 E\ge J+p,\qquad p=B-B^2/4+\eta^2,\qquad
 R\le\frac{nJ+D}{J+1}.
 \tag{S11}
$$
We have $27p>4D^2$. Indeed the difference is concave in $B$ on $[0,2]$. Its endpoint values are $23\eta^2$ and $11-16\eta+23\eta^2$, and $B>0$. For $J=1$ a stronger comparison is
$$
 (n^2+2)(1+p)>(n+D)^2.
$$
Again the difference is concave in $B$. At zero the difference is $(n\eta-1)^2+1+\eta^2$. At two, the function
$$
 L_n(y)=\frac{(n+y)^2}{n^2+2}-1,\qquad
 \partial_n L_n(y)=\frac{2(n+y)(2-ny)}{(n^2+2)^2}
$$
decreases with $n\ge5$ at $y=2+\eta$. At $n=5$ the difference is $5-14\eta+26\eta^2>0$. This settles $J=1$ strictly. The remaining cases of (S11) will use the same comparison as (S9).

## 5. From the finite inequalities to all chain lengths

### 5.1. The inequalities to be certified

For (S9) take $k=J,\ g=P$. For (S10) take $k=J+1,\ g=P-1$. In both cases $E\ge k+g$ and $R\le(nk+z)/(k+1)$. The first two tests, on the full polytopes before imposing any $k=1$ restrictions, are
$$
 \begin{array}{ll}
 27P-4z^2\ge0 & \text{in (S9)},\\
 5(P-1)-z^2\ge0 & \text{in (S10)} .
 \end{array}
 \tag{S12}
$$
In (S9) the first inequality is strict when $z>0$ and all represented masses are positive. We need no strictness assertion for the second test. For $k=1$ and $z>0$, include the additional constraint in Section 4.2 when using (S10). The remaining tests are
$$
 \begin{array}{lll}
 2g-z^2\ge0 &\text{if }0\le z\le2/5,\\
 (a^2+2)(1+g)-(a+z)^2\ge0 &\text{if }2/5\le z\le6 .
 \end{array}
 \tag{S13}
$$
Usually $a=5$. The sole modified graph uses $a=6$ for $n\ge6$ and three subregions with $a=5$ for $n=5$, as proved in Section 6. Both tests include $z=2/5$ in their respective domains. Their thresholds for $g$ coincide there when $a=5$. Sections 7–9 and Appendix A certify all statements about these tests, including the restrictions on their zeros.

### 5.2. The comparison away from $k=1$

In (S11) put $k=J$, use $D$ in place of $z$ and $p$ in place of $g$. Let $c=27/4$ in (S9) and (S11), and $c=5$ in (S10). For $k\ne1$ Cauchy–Schwarz gives
$$
 (nk+z)^2\le(n^2 k+c)(k+z^2/c)\le(n^2k+c)E.
$$
This form makes no division by $k+z^2/c$. Subtraction after multiplication by $4(k+1)^2$ reduces the desired comparison to
$$
 (n^2+2)(k+1)^2-4(n^2k+c)
   =n^2(k-1)^2+2(k+1)^2-4c\ge0.
$$
For integral $k\ge0$, $k\ne1$, the only zero at $n\ge5$ is $n=5$, $k=0$, $c=27/4$. Here (S11) is strict in its cost bound, and so is (S12) for (S9) at positive deficit and positive represented masses. With zero deficit we would have $R=0$. Thus all these positive-energy cases lie strictly below the bound.

### 5.3. The comparison at $k=1$

Case (S11) was settled separately. For either finite model $z=0$ gives $R\le n/2$ and $E\ge1$ by (S12). At positive deficit we have $R=(n+z)/2$. For $z\le2/5$ use
$$
 (n^2+2)(1+z^2/2)-(n+z)^2=\tfrac12(nz-2)^2.
$$
For $z\ge2/5$, $L_n(z)$ is nonincreasing for $n\ge5$ and strictly decreases over any nondegenerate interval in that range. Thus (S13) at its specified $a\le n$ gives $g\ge L_n(z)$. This proves the upper bound of (S1).

The zero analysis in Section 9 forces the same two-rectangle structure for any positive-mass equality in either part of (S13). On such a structure the elementary comparison $2P\ge z^2$ holds on the entire model, as shown there. In particular a high-region zero leading to equality cannot circumvent the square identity. All positive-energy overall equality cases must satisfy
$$
 \boxed{q=0,\quad J=1,\quad z=2/n,\quad
 E=1+2/n^2,\quad T=n/2-1/n.}
 \tag{S14}
$$
The structural argument for this statement is completed before we use it for the classification.

## 6. A five-label restriction and a positive counterexample to its omission

### 6.1. The exceptional graph

Suppose (S9) has $q=0$, $m=5$ and all four consecutive edges active, meaning that each neighboring pair has a lifted inversion. The budget forces five binary rows. For $n=5$ these are all the labels. At $k=J=1$ let $a_i,b_i'$ denote the earlier and later atoms of row $i$ **in lifted order**, of masses $x_i$ and $1-x_i$. In this section the prime distinguishes a letter from a bad mass. Each neighboring pair has lifted order
$$
 a_i<a_{i+1}<b_i'<b_{i+1}'.
$$
Indeed the extreme good positions increase, and the conflict is required. Both first-row levels equal zero and both final-row levels equal one. For the latter assertion use goodness and the zero suffix cost in the last row. Now set $z=(5-2T)_+$. At least one of the following must hold.
$$
 \boxed{z\le1+2x_2\quad\text{or}\quad z\le3-2x_4
                   \quad\text{or}\quad z\le2.}
 \tag{S15}
$$

* If $F_2(b_2')=0$, both first-row atoms followed by $b_2'$ lie in increasing physical order. Hence $T\ge2-x_2$.
* Otherwise, if $F_4(a_4)=1$, use $a_4$ followed by both final-row atoms. This gives $T\ge1+x_4$.
* In the remaining case the first atoms of rows two through four have level zero and their second atoms level one, by monotonicity along both lists. The two ordered triples have combined weight three, giving $T\ge3/2$.

Each proposed right side in (S15) is nonnegative. This justifies the positive part even when $5-2T<0$. The code checks the union by testing three closed polytopes, in the order first, third, second. They can overlap. The branch counts below refer to the ordered **level decisions** in the proof, which are disjoint.

For $n\ge6$ on this graph, there can be additional point labels. We use the comparison at $a=6$ on the entire high region, with no condition from (S15).

### 6.2. Why the extra constraint matters

The relaxed graph admits the positive point
$$
 (x_1,x_2,x_3,x_4,x_5)=(1/100,1/100,1/2,99/100,99/100),
 \qquad z=249/100 .
$$
In a maximal independent selection meeting every row, one row keeps both letters. Every row before it keeps just its first letter and every row after it just its second. Indeed the forbidden pair is $b_i',a_{i+1}$. A double row forces both chains, and if all rows keep only one letter the transition from first letters to second letters allows a further letter, including at either end. In the five possible orders of the double row the losses are
$$
 (249,347,396,347,249)/100.
$$
The two minimizers are distinct. All five inequalities in (S9) hold. However,
$$
 P=\sum_{i=1}^4(1-x_i)x_{i+1}=\frac{5049}{5000},\qquad
 27(1+P)-(5+z)^2=-\frac{3671}{2000}.
$$
The right sides in (S15) are $1.02,1.02,2$. Hence this point violates the union and cannot represent the claimed actual deficit. It disproves the high-region relaxation without (S15) at $a=5$.

### 6.3. A finite cross-check of the three decisions

The first and second lifted letters give two individually increasing lists of length five. Choosing the ranks of the first list, requiring $a_i<b_i'$ and $a_{i+1}<b_i'$, gives 14 lifted orders. A level boundary must follow the end of row one and precede the start of row five, giving 43 order-boundary pairs. Shuffle the two levels into physical order while preserving each internal order. There are 8,676 such proposals with their generating data. Recompute both shortest-path recursions, insist on the proposed prefix levels and $F+G=1$ everywhere, then forget the auxiliary names of the letters. The surviving 1,452 distinct physical label words fall into the three ordered branches above in counts 726, 492 and 234. Appendix B checks these counts. The proof of (S15) applies to arbitrary positive masses without enumeration.

## 7. The finite polytopes and all their vertices

### 7.1. What is enumerated

Appendix A gives the complete certificate. Here we prove why its finite checks suffice. A **configuration** consists of an ordered composition, a choice of marked rows and one order-preserving shuffle on each consecutive pair of the compressed lists. It records no masses, no length of an omitted gap and no particular optimizing set. The program variable `q` is the actual number of marked rows for the three calls $0,1,2$. The last call `q=3` encodes all of (S10), including four and five affected rows. In that call the actual number is the length of the composition. The parameter `b` separates the two models.

The function `comps` enumerates every ordered list of positive parts of the prescribed sum, including the empty list at zero. A part $c_i$ gives $c_i+1$ coordinates. Marking the last coordinate as prescribed in Section 4 leaves exactly the list to be compared. In `edges` choose the positions of the left list within the shuffle. If its zero-based $k$-th letter occupies rank $i$, exactly $i-k$ right letters precede it. This determines every product in $\mathcal A$ once. The restriction on first and last positions is imposed precisely in (S9). An empty product of choices supplies one tuple, including for no real rows.

One can also recover the configuration counts without generating the graphs. For each choice of $c$ and marks, let $u_i=|R_i|$. Its contribution is
$$
 \prod_{i=1}^{m-1}\binom{u_i+u_{i+1}-2}{u_i-1}\quad\text{in (S9)},\qquad
 \prod_{i=1}^{m-1}\binom{u_i+u_{i+1}}{u_i}\quad\text{in (S10)}.
$$
The first product fixes the first and last letters and chooses the remaining left positions. The second chooses all left positions freely. Take the product to be one for $m=0,1$. Summing over $0\le t\le5$, all ordered compositions, and the indicated choices of marks gives $(244,312,168,186)$ in the order of Section 9.1. Different physical realizations, including omitted runs of different lengths, can map to one configuration.

The function `survive` enumerates subsets of the specified row lists, tests that every row is met, excludes both ends of an edge being selected, and checks that each missing letter has a selected neighbor. The last condition is equivalent to inclusion maximality, since adding a letter cannot destroy the row condition. In (S10) the lists and edges are restricted to the same interval. The list of additional good masses contains exactly the strict interior rows. Different row intervals, different sets with the same optimizing weight and different ways of realizing a minimum are logically distinct. The program imposes all required inequalities together. It does not multiply the region count by the number of optimizing sets.

The formula in `P` uses a product of bad totals even when a compressed graph has an empty edge list. In (S9) the individual marked coordinate is the entire bad total of that row. In (S10) the bad total is the sum of the compared list. The optional interval for $\eta$ is a separate two-coordinate simplex and does not contribute a row to `survive`.

### 7.2. Homogeneous coordinates

A region is the base polytope together with the inequalities for one call of `test`. Regions may overlap along boundaries, may have lower dimension or may be empty. At scale $x_0=1$ start with the product of row simplices, including $(\eta,1-\eta)$ when present, and the interval $0\le z\le6$. Store the interval as the last two coordinates $(6-z,z)$. The vertices of the product choose one unit coordinate from every simplex and one of the interval endpoints. In homogeneous integer coordinates the equations are
$$
 x_0>0,\qquad \sum_{i\in X}x_i=x_0\quad\text{for each simplex }X,
 \qquad x_{-2}+x_{-1}=6x_0,\quad x_i\ge0.
 \tag{S16}
$$
Here negative indices refer to the last two entries of a vector. All affine inequalities are homogenized linearly and all quadratic objectives to degree two. For example $B$ in a quadratic objective becomes $x_0 B$, the constant one becomes $x_0^2$ and $z$ is read as $x_{-1}$ before division by $x_0$. A nonzero nonnegative sum of such rays is divided by the greatest common divisor of its coordinates in `mix`. It has a unique representative at scale one. Signs and zero tests are unaffected by positive scaling.

### 7.3. Clipping and degeneracies

Maintain the vertices and a set of active inequalities at each. Initially these are the zero coordinate indices. A new inequality $h\ge0$ has its own negative index. If every vertex satisfies it, the inequality is redundant on the current polytope and can be omitted even if it is tight on a face. Otherwise retain the nonnegative vertices and mark the new index at equality.

For each pair $x,y$ with $h(x)>0>h(y)$, let $A$ be the intersection of their active sets. All vertices containing $A$ in their active sets form the vertex set of the least face containing $x,y$. To see this, the relative midpoint of the normalized pair lies on exactly the common constraints. Every other constraint is slack near it within the affine space of those equations. The midpoint therefore lies in the relative interior of that face, and any face containing the midpoint contains both endpoints. Consequently the pair is an edge precisely when no third vertex has all indices in $A$. This works on a proper face of the original product and does not require simplicity of the polytope.

For a crossing edge the new ray is $-h(y)x+h(x)y$. Its active set is exactly $A$ together with the new index. These are all new vertices. In fact a new vertex in the relative interior of an old face of dimension at least two would have a nonzero line direction there annihilating the cutting functional. A short segment would survive, contradicting extremality. Retained old vertices remain extreme. If there is no strictly positive vertex, the result is the face of zero vertices or the empty set. The procedure retains precisely those vertices, and an empty list stays empty. Thus `vertices` produces the entire vertex set even for coincident constraints, a point, a lower-dimensional face, or an empty region.

## 8. Why triples of vertices suffice

### 8.1. Positive index on the affine slice

Let $\Phi$ denote one test objective with $x_0=1$. The positive index of its quadratic part is the maximum dimension of a linear subspace of directions on which that form is positive definite. Use the affine space of the simplex equations and of the last coordinate sum in (S16). Row $i$ has $c_i$ independent directions. All second-degree terms in $P$ other than the optional $\eta^2$ are products across consecutive compressed rows. Thus they are bilinear between the two row parities. The $z^2$ term in every test is nonpositive and there is no mixed term with $z$ on this slice.

Freeze all row directions of the parity of smaller total dimension and, if present, the independent $\eta$ direction. The quadratic form is nonpositive on what remains. A positive definite subspace must inject into the frozen coordinates by projection, so
$$
 \operatorname{ind}_+(\Phi)\le
 \min\left(\sum_{i\ {\rm odd}}c_i,\sum_{i\ {\rm even}}c_i\right)
 +\mathbf1_{\{\eta\ {\rm present}\}}
 \le2.
 \tag{S17}
$$
Indeed $t\le5$ and the extra direction occurs only for $t=3$. Restricting to smaller affine faces cannot increase this index. It is essential here to fix the homogenizing coordinate.

### 8.2. Minima and the decomposition of zeros

On a nonempty compact region choose any global minimum. Work on its least face, in whose relative interior it lies. All tangential first derivatives vanish there and the restricted quadratic part is positive semidefinite. If that part has a nonzero null direction, the objective is constant on the line in that direction through the minimum. The two endpoints of the maximal segment in the face are minima in lower-dimensional faces and the original point is a convex combination of them. Repeat by induction on dimension. The remaining faces have positive definite restricted quadratic part, or dimension zero. Their dimensions are at most two by (S17).

A point of a face of dimension at most two is a convex combination of at most three vertices. For example, start with any convex representation by its vertices and eliminate a coefficient using an affine dependence whenever there are more than three. Thus nonnegativity on all sets of at most three vertices proves nonnegativity everywhere. Moreover **each** zero of a nonnegative objective is a convex combination of zeros on those small hulls. Merely finding one minimizing face would be insufficient for the equality argument.

### 8.3. Exact tests on pairs and triples

Use homogeneous $\Phi$ and any of the positive representatives $v_i$ of the vertices. Put
$$
 D_i=\Phi(v_i),\qquad M_{ii}=2D_i,\qquad
 M_{ij}=\Phi(v_i+v_j)-D_i-D_j\quad(i\ne j).
$$
Then $2\Phi(\sum_i t_iv_i)=t^\top M t$. Nonnegative coefficients are sufficient because normalized nonzero combinations describe precisely the corresponding convex hull. We check $D_i\ge0$ and put the zero vertices in a set $Z$. For $M_{ij}\ge0$ the pair is safe, and any zero here is a combination of zero vertices. For $s=M_{ij}<0$ the two-variable test is $4D_iD_j-s^2\ge0$, which in particular forces both diagonals positive. If equality holds the unique zero ray in that pair is generated by $-s v_i+2D_i v_j$. Add its primitive representative to $Z$.

With at most one negative off-diagonal pair on a triple, use that pair and the nonnegative remaining terms. A zero is a combination of the zero generators already recorded. Otherwise two negative pairs meet at a pivot $i$. Call the other indices $j,k$ and write
$$
 a=M_{ii}>0,\quad b=M_{ij}<0,\quad c=M_{ik}<0,\qquad
 A=aM_{jj}-b^2,\quad B'=aM_{kk}-c^2,\quad S=aM_{jk}-bc .
$$
With coordinates $u,v,w\ge0$ on the triple, completing the square gives
$$
 a\,t^\top M t=(au+bv+cw)^2+Av^2+2Svw+B'w^2.
$$
The pair tests give $A,B'\ge0$. At $S<0$ the code verifies the **strict** inequality $AB'>S^2$ for the present data, so a nonzero zero is impossible. This is a certificate for these regions, with no assertion that this strict test is necessary on arbitrary inputs. At $S\ge0$ all terms after the square are nonnegative. A zero with $v,w>0$ requires $A=B'=S=0$ and $u=-(bv+cw)/a$. It is the sum of two nonnegative multiples of the pair zeros with pivot $i$. If either $v$ or $w$ is zero, the pair analysis applies directly. The loops visit every pivot with two negative neighbors. A triple can therefore be visited more than once.

Normalizing sums of rays at $x_0=1$ changes their weights by positive factors. It follows from this analysis and Section 8.2 that every zero is a convex combination of the normalized members of $Z$. A zero generator is not required to be a vertex of the polytope.

### 8.4. A necessary test for positive masses

For $v,w\in Z$, nonnegativity implies $\Phi(v+w)\ge0$. In any nonnegative combination representing a zero, the mixed terms between all generators used with positive coefficients must vanish separately. Let $N_0$ be the number of represented mass coordinates, excluding $x_0$, the optional auxiliary pair and the last two entries. A zero with positive deficit and all represented masses positive therefore requires
$$
 \boxed{\exists v\in Z,\ v_{-1}>0,\quad
    \forall i\in\{1,\ldots,N_0\}\ \exists w\in Z,\
       w_i>0,\quad \Phi(v+w)=0.}
 \tag{S18}
$$
Choose $v$ contributing to the positive deficit and, separately for each coordinate, $w$ contributing to that mass. The latter may equal $v$. Only the returned Boolean in `test` uses this condition. All nonnegativity assertions have already run whether the Boolean is true or false.

Condition (S18) is **only necessary** in general. On the simplex of three coordinates $x,y,t$ with $x,y$ required positive and $t$ the deficit, the form $xy$ vanishes at the vertices. The $t$ vertex is compatible separately with the $x$ and $y$ vertices, but no zero has both masses positive. The two mass witnesses need not be compatible with each other. We use a failed test for exclusion, and a passed test to restrict the graphs requiring further analysis.

## 9. Certificate results and the structure forced by equality

### 9.1. Counts and interpretation

In the table the last row of models refers to the flag `q=3` of the program. A pair is an unordered pair of different vertices of a tested region. A pivot is a distinguished vertex and an unordered pair of its negative neighbors. A region is one invocation of the test, including any empty or lower-dimensional regions. There is no identification of a boundary vertex across different regions.

| Model | Configurations | Regions | Vertices | Pairs | Negative pairs | Pivots | Recorded regions |
|---|---:|---:|---:|---:|---:|---:|---:|
| (S9), 0 | 244 | 735 | 23,787 | 509,211 | 9,427 | 59,861 | 44 |
| (S9), 1 | 312 | 936 | 34,960 | 770,184 | 2,823 | 10,049 | 0 |
| (S9), 2 | 168 | 504 | 21,754 | 521,660 | 432 | 598 | 0 |
| (S10), 3 or more | 186 | 558 | 18,878 | 431,595 | 2,762 | 23,149 | 0 |
| **Total** | **910** | **2,733** | **99,379** | **2,232,650** | **15,444** | **93,657** | **44** |

There are three tests per configuration except that one high-region test is replaced by four, adding three. Indeed five binary rows with all four edges active require $t=m=5$ and all parts one. On each edge the only active shuffle is the one in Section 6.1. In the first test of (S9) the program asserts that the necessary condition (S18) always fails. This proves the strictness used in Section 5.2. In the first test of (S10) we use only nonnegativity. The final column counts just the low and high tests of (S13) that pass (S18) and reach the checks in `record`. The 44 entries are regions, not a count of isolated mass vectors or physical words.

### 9.2. Two disjoint rectangles

On each recorded region the code verifies that $q=0$ and exactly two neighboring pairs have a nonempty inversion graph. Each nonempty graph is a complete rectangle, meaning that if $U$ and $V$ are its sets of left and right endpoints, respectively, its edge set is all of $U\times V$. There are no repeated edges in a shuffle, so counting $|U||V|$ edges suffices. The four endpoint sets, called **arms**, are disjoint even if the two edges have a common label. Each row has at least one coordinate outside the arms. Call such atoms **principal**. Omitted point rows are also principal.

The compression for $q=0$ kept every nontrivial good row. Its nonempty edges must be genuine neighboring labels in the original chain, since we put empty graphs across gaps. Denote the two arm masses of edge $i$ by $u_i,v_i$ for $i=1,2$ in this paragraph. Covering its conflicts requires deleting a whole arm. The principal atoms keep every row nonempty when the cheaper arm of each edge is removed, and disjointness permits both choices simultaneously. Hence
$$
 \begin{aligned}
 z&\le d_G=\min(u_1,v_1)+\min(u_2,v_2),\\
 P&=u_1v_1+u_2v_2
    \ \ge\ \min(u_1,v_1)^2+\min(u_2,v_2)^2
    \ \ge\ d_G^2/2\ \ge\ z^2/2 .
 \end{aligned}
 \tag{S19}
$$
This conclusion follows from the verified graph properties and holds for any masses in such a model. It does not require sufficiency of (S18).

By Section 5, a positive-energy equality must have $k=1$ and $z>0$. At low deficit (S13) must be tight. At high deficit the comparison with $L_n$ must also be tight, so the tested high form vanishes. The necessary test therefore leads in both cases to the graphs just described. In particular $q=0$, $k=J=1$, and (S5) gives $E=1+P$. Applying (S19) and the square identity of Section 5.3 proves (S14), and every inequality in (S19) must be equality. All four arm masses are positive. Equality of a product with the square of the smaller factor forces equality of its two factors. The two minima must also coincide. Thus each of the four masses equals $1/n$ and $d_G=2/n$.

### 9.3. The count of configurations and tied optima

A rectangle configuration with a principal atom on every row has at least four extra atoms. The direct enumeration in Appendix B gives the following numbers by extra count $t$ and compressed row count $m$.

| $t$ | $m=3$ | $m=4$ | $m=5$ | Total |
|---:|---:|---:|---:|---:|
| 4 | 1 | 1 | 0 | 2 |
| 5 | 7 | 10 | 3 | 20 |

Thus the table contains 22 configurations. To verify that both closed regions are represented for each, give each arm total mass $1/5$, equally divided among its coordinates. Divide each row's remaining mass equally among its principal atoms. This is strictly positive. Put $z=2/5$. In every configuration the minimum deletion is $2/5$ and there are four distinct maximizing survivor sets, one for each choice of the deleted arm on each of the two edges. The tests give $2P=z^2$ and $27(1+P)=(5+z)^2$. Therefore (S18) must hold in both regions. None of these graphs is the four-active-edge exception. This accounts for $22\cdot2=44$ recorded regions and proves the interpretation of the count without treating graph feasibility as a physical realization theorem.

The certificate proves the upper bound in (S1) for all $n\ge5$. Before constructing all the odd equality words, we prove the improved odd bounds in the first three rows of (S2).

## 10. Isolated splits and a local comparison for two neighbors

The letters in Sections 10 and 11 denote local masses and positions. We use $j$ for the descent count after removing all split labels. It need not be $J$. In every case considered in these two sections, at least one point label remains. The remaining point positions break into $j+1$ consecutive nondecreasing runs. Each run with its assigned portions yields its own feasible ordered subsequence in the original word. Their total mass is bounded by $(j+1)T$. The two neighboring points of a gap have positions $a,b$ in label order. At a missing left or right end use $-\infty$ or $+\infty$ respectively.

### 10.1. No adjacent split labels

When the split labels are isolated, each occupied gap contains one law $U$. If $a\le b$ assign the mass on $[a,b]$ to that run. The two local costs total $\Pr(U\notin[a,b])$. If $a>b$ assign $U\ge a$ to the left run and $U\le b$ to the right. The cost is $1+\Pr(b<U<a)$, by the two strict comparisons. The assigned pieces are disjoint. If $p$ is the unassigned mass summed over the gaps, it follows that
$$
 E=j+p,\qquad (j+1)T\ge n-p,\qquad
 \frac{R^2}{E}\le
 \begin{cases}
 p&j=0,\\
 n^2j/(j+1)^2&j\ge1
 \end{cases}
 \le n^2/4\qquad(E>0).
 \tag{S20}
$$
For $j=0$ use $R\le p$ and $p\le n$. For $j\ge1$ use $R\le(nj+p)/(j+1)$ and
$n^2j(j+p)-(nj+p)^2=p(n(n-2)j-p)\ge0$. The reduction uses only the point runs and does not require any restriction on the size of an isolated law's support within the finite model.

### 10.2. Two adjacent split labels, with $a\le b$

Suppose $U,V$ are the only split labels and are consecutive in label order. Put
$$
 e=\Pr(a>U)+\Pr(U>V)+\Pr(V>b)-\mathbf1_{\{a>b\}},\qquad
 g_0(t)=t^2/2-(t-1)_+^2 .
$$
Then $E=j+e$. We shall assign portions losing a mass $d_0\in[0,2]$ with
$$
 (j+1)T\ge n-d_0,\qquad e\ge g_0(d_0).
$$
These two claims use no bound on the individual support sizes.

For $a\le b$ put
$$
 d_0=2-\max_{a\le t\le b}
    \{\Pr(a\le U\le t)+\Pr(t\le V\le b)\}.
$$
Finite support guarantees attainment, including at repeated endpoints. Write $p_-=\Pr(U<a)$, $p_+=\Pr(V>b)$, $s_0=p_-+p_+$, $A_0=1-p_-$, $B_0=1-p_+$. The extra loss is
$$
 D_0=d_0-s_0=\min_{a\le t\le b}\big(\Pr(U>t)+\Pr(V<t)\big).
$$
List $U\ge a$ from the right and $V\le b$ from the left in intervals of their actual masses, with mass coordinates $\xi\in[0,A_0]$ and $\nu\in[0,B_0]$. This represents the product measure without splitting physical atoms at a cut. If the corresponding positions $u_0,v_0$ satisfy $u_0\le v_0$, a cut between them is permissible and gives $D_0\le\xi+\nu$, since the two strict tails are bounded by those coordinates. Null sets of interval endpoints do not affect the area. The triangle $\xi+\nu<D_0$ inside the rectangle therefore consists of inversions. As $D_0\le A_0+B_0$, the area gives
$$
 \Pr(U>V)\ge
 \tfrac12\{D_0^2-(D_0-A_0)_+^2-(D_0-B_0)_+^2\}.
$$
If one rectangle side is zero the same formula gives zero. After adding $s_0$ and subtracting $g_0(d_0)$, the two remainders are
$$
 \begin{cases}
 s_0(1-d_0)+s_0^2/2&0\le d_0\le1,\\
 p_-p_++(p_--d_0+1)_+^2/2+(p_+-d_0+1)_+^2/2&1\le d_0\le2.
 \end{cases}
$$
They are nonnegative. The maximizing portions extend the run containing this gap, proving the assignment bound.

### 10.3. The descending gap

For $a>b$ use the high, low and middle bands $[a,\infty)$, $(-\infty,b]$, $(b,a)$ with the indicated masses.
$$
 \begin{array}{c|ccc}
       &\text{high}&\text{low}&\text{middle}\\\hline
 U&A&C&u\\
 V&D&B'&v
 \end{array}
 \qquad A+C+u=D+B'+v=1 .
$$
Use the original submeasures without rescaling. The minimum deletions in the high and low bands are
$$
 \begin{aligned}
 d_H&=\min_{t\ge a}\{\Pr(U>t)+\Pr(a\le V<t)\},\\
 d_L&=\min_{t\le b}\{\Pr(t<U\le b)+\Pr(V<t)\}.
 \end{aligned}
$$
Taking extreme cuts gives $d_H\le\min(A,D)$ and $d_L\le\min(C,B')$. Append the retained high mass $A+D-d_H$ to the left run and prepend the retained low mass $C+B'-d_L$ to the right. Thus $d_0=u+v+d_H+d_L$ proves the assignment bound.

Let $C_H,C_L,C_M$ denote the inversion costs within each of the three bands. The remaining contribution to $\Pr(U>V)$ is $A(B'+v)+uB'$. The two outer edges cost $C+u$ and $D+v$. Expanding and subtracting one gives the exact identity
$$
 e=u+v-uv+CD+C_H+C_L+C_M.
$$
The mass-coordinate argument in Section 10.2 applies within each of the two outer bands, with no triangle truncation since each deletion is at most both side masses. Thus $C_H\ge d_H^2/2$, $C_L\ge d_L^2/2$ and $CD\ge d_Hd_L$. Putting $s_0=u+v$ gives
$$
 e\ge s_0-s_0^2/4+(d_0-s_0)^2/2
    =d_0^2/2+(1-d_0)s_0+s_0^2/4 .
$$
For $d_0\le1$ this is at least $g_0(d_0)$. For $d_0\ge1$ it equals $g_0(d_0)+(s_0-2(d_0-1))^2/4$. This proves both claims in every case.

### 10.4. Where an improvement over the baseline is possible

For $0\le d_0\le2$, $g_0(d_0)\ge d_0^2/4$. On $[1,2]$ the difference is $(2-d_0)(3d_0-2)/4$. If $j\ne1$, Cauchy–Schwarz as in Section 5.2 gives
$$
 R^2/E\le(n^2j+4)/(j+1)^2<n^2/4,
$$
since $n^2(j-1)^2>16$. For $j=1$, $d_0\ge1$, we have $g_0(d_0)\ge d_0/2$ by $(d_0-1)(2-d_0)\ge0$. Also $2d_0/n+d_0^2/n^2\le12d_0/25<d_0/2$. Now use $R\le(n+d_0)/2$.

If $j=1$, $d_0<1$ and $a\le b$, one run consists of unaffected point labels, of integer length $p_0$. We have $T\ge\max(p_0,n-p_0-d_0)$. At $p_0\ge n/2$ this suffices because $E\ge1$. Otherwise
$$
 \frac{R^2}{E}\le\frac{(p_0+d_0)^2}{1+d_0^2/2}
 \le p_0^2+2\le(n-1)^2/4+2<n^2/4 .
$$
Hence only $j=1$, $a>b$, $d_0<1$, $T<n/2$ can require a larger coefficient.

## 11. Sharp odd coefficients with at most two split labels

### 11.1. The one-sided support restriction

Suppose $n=2m+1$ and we are in the last case of Section 10.4. Put $z=n-2T$, so $0<z\le d_0<1$. The point runs have integer lengths at most $m$ with sum $2m-1$. By simultaneous reversal we can take the left length to be $m$ and the right length $m-1$. The high and low constraints respectively give
$$
 A+D-d_H\le(1-z)/2,\qquad
 C+B'-d_L\le(3-z)/2.
$$
Each high submeasure alone is admissible. Thus $A,D\le(1-z)/2$, and expanding the second inequality gives
$$
 u+v+D+d_L\ge(1+z)/2-A\ge z .
$$

Let one of the two laws have at most $p$ atoms, where $p=2$ or $3$. Write
$$
 \alpha=\frac p{2(p-1)},\qquad
 f_p(t)=
 \begin{cases}
 \alpha t^2&0\le t\le1/(4\alpha),\\
 t/2-1/(16\alpha)&t\ge1/(4\alpha).
 \end{cases}
$$
We claim $e\ge f_p(z)$. The function is increasing and $1/2$-Lipschitz, with $f_p(t)\le t/2$. If either $u$ or $v$ is at least $z/2$, then $u+v-uv\ge\max(u,v)$ suffices. Otherwise $C,B'>1/2$.

Consider the low part of the law with at most $p$ atoms. Its total $C_0$ is at least $1/2$. If this is the left law, read it from the right. If it is the right law, read it from the left. Denote the masses by $w_i$, padding by zeros at the end to length $p$. A cut at the $i$-th positive letter shows that the opposing strict tail forming inversions with it has mass at least $(d_L-\sum_{j<i}w_j)_+$. This works at ties because the cut retains both atoms on its boundary.

Put $x=\min(d_L,\sum_{i<p}w_i)$. In the lower bound from the first $p-1$ terms stop after their first $x$ units of mass, truncating only the coefficient of the last term needed. The resulting masses $w_i'$ sum to $x$ and agree with the original prefix up to that term. The contribution is bounded below by
$$
 \sum_{i<p}w_i'\left(d_L-\sum_{j<i}w_j'\right)
 =d_Lx-x^2/2+\tfrac12\sum_{i<p}(w_i')^2
 \ge d_Lx-x^2/2+\frac{x^2}{2(p-1)} .
$$
If $x<d_L$ the final letter contributes at least $(C_0-x)(d_L-x)$, and for $x=d_L$ this expression is zero. Adding gives
$$
 C_L\ge C_0(d_L-x)+\alpha x^2
 \ge \min_{0\le y\le d_L}\{(d_L-y)/2+\alpha y^2\}=f_p(d_L).
$$
The minimum occurs at $y=\min(d_L,1/(4\alpha))$. Since $CD\ge D/2$ and $u+v-uv\ge(u+v)/2$, the exact formula of Section 10.3 yields $e\ge f_p(d_L)+(u+v+D)/2\ge f_p(z)$.

### 11.2. Coefficient comparison

For $z\le1/(4\alpha)$,
$$
 (n^2+1/\alpha)(1+\alpha z^2)-(n+z)^2
 =\frac{(n\alpha z-1)^2}{\alpha}.
$$
For $1/(4\alpha)\le z\le1$ the analogous difference with $f_p(z)$ in place of $\alpha z^2$ is concave. Its first endpoint is positive since $n>4$. At one the difference is at least
$(n^2+1)(1+5/12)-(n+1)^2=(5n^2-24n+5)/12>0$.
As $R=(n+z)/2$, this proves
$$
 \boxed{R^2/E\le\frac{n^2+1/\alpha}{4}
              =\frac{n^2}{4}+\frac{p-1}{2p}.}
 \tag{S21}
$$
Together with (S20) this gives the upper bounds for $(5,2)$ and $(4,3)$, without specifying which law has the smaller support. Equation (S20) gives the bound for $(6)$.

### 11.3. Witnesses

Write $s=m+1$. For $(6)$ use $s_{1/2},s+1,\ldots,n,1,\ldots,m,s_{1/2}$ and divide the last half into five consecutive equal letters. Both bands retain $n/2$. A subsequence using both bands can use only $s$. The two outside costs at $s$ sum to one. Thus $T=n/2$ and $E=1$.

For $K=1,2$ put
$$
 w=\frac{2}{n(K+1)},\qquad \tau=Kw,\qquad c=(1+\tau)/2
$$
and concatenate the following two words in the indicated order.
$$
 \begin{aligned}
 L&=(s_{1-c},s+1,\ldots,n),\\
 H&=(1,\ldots,m-1,m_{1-\tau},
          \underbrace{s_w,m_w,\ldots,s_w,m_w}_{K\ \text{pairs}},s_{c-\tau}).
 \end{aligned}
$$
Every mass is positive. The $K$ displayed inverted pairs are disjoint, so a subsequence of $H$ must lose at least $Kw$. Dropping every small $s$ attains that loss. The two band maxima are $m+1-c=m+c-\tau=(n-\tau)/2$, and a mixed subsequence uses only $s$. At the fold the early $s$ and the high $s$ contribute $1-c$ and $c$ on the two neighboring edges. The alternating part has exactly $K(K+1)/2$ inversions of product $w^2$. Consequently
$$
 T=(n-\tau)/2,\qquad E=1+K(K+1)w^2/2,\qquad
 R^2/E=n^2/4+\frac{K}{2(K+1)} .
$$
For $K=1$ split the final $s$ into three positive consecutive pieces to obtain $(5,2)$. For $K=2$ the pattern is already $(4,3)$. These words give equality in (S21) at $p=K+1$.

## 12. Necessity of the odd equality construction

Let $n=2m+1\ge5$ and $d=1/n$. Consider a positive-energy overall equality word after rank expansion. We now use (S14) and (S19). All atoms are good, the levels are zero and one, and $T=n/2-d$. The two nonempty rectangles occur at distinct edges of the original chain. Call these edges **contacts**, indexed by the smaller of their two labels. Each of their four disjoint arms has mass $d$.

### 12.1. The full lifted word

First sort all letters by height, temporarily ignoring the physical interleaving of the levels. On a contact $i$, the arm of row $i$ is its final block and the arm of row $i+1$ is its initial block. Indeed a left endpoint that follows a right endpoint forces every later left atom to do so, and every earlier right atom is also inverted with it. Completeness of the rectangle puts the entire right arm before the entire left arm. Every nonparticipating left atom precedes every right atom, and every nonparticipating right atom follows every left atom. Thus the two arms occur between the principal blocks of $i$ and $i+1$.

For rows separated by at least one other row, take a principal atom in every intervening row. The first is above every atom of the earlier endpoint row, successive principals are ordered, and the last is below every atom of the later endpoint row. This proves that no additional inversions can be concealed on nonneighboring rows. It also shows that adjacent contacts at a common label have the label's principal block between its two arms. The lifted word consists of principal blocks in increasing label order, with a block of label $i+1$ followed by a block of label $i$ inserted at every contact $i$. Each of the two blocks has mass $d$.

### 12.2. Why both arms lie on the same level

For each rectangle independently delete one of its two entire arms. Every one of the four choices keeps an ordered set in the lifted word, of mass $n-2d=2T$. The two level restrictions are individually physically ordered. Their masses must therefore both be $T$, for every choice. Holding one deletion fixed and switching the other shows that the two arms of the switched rectangle have identical mass on each level.

There are already at least $n$ principal atoms and four disjoint nonempty arms. At most one further atom is available. If one arm met both levels, its partner would do so as well, requiring two additional atoms. This is impossible. The two arms of each contact are consequently confined together to one level. This step uses both the budget and strict positivity.

Every unsplit principal block has mass one minus $d$ times the number of incident contacts. If no principal block met both levels, every mass in a surviving level would be an integral multiple of $d$. But $T/d=n^2/2-1$ is not an integer for odd $n$. The boundary must split a principal block. There is just one level boundary in the lifted word, and the budget now forces exactly two principal letters at that split, one principal letter at every other label and exactly one letter in each of the four arms. Thus exactly $n+5$ positive labelled atoms are used.

### 12.3. The central label and its shares

Write $H$ for the word on level zero, $L$ for the word on level one. These names will also specify the two component words in the converse construction. The lifted concatenation is $H$ then $L$, while their physical order is a shuffle. If the divided principal label is $s$, the indices less than $s$ are entirely in $H$, and those greater than $s$ entirely in $L$. A contact $i<s$ belongs to $H$, while a contact $i\ge s$ belongs to $L$. Let $I$ be the two-element set of contacts and $r=\#\{i\in I:i<s\}$. Write $c$ for the **total** mass of $s$ in $H$, including an arm if present.

The separate equalities for maximal survivors give
$$
 s-1+c-rd=T,\qquad n-s+1-c-(2-r)d=T .
$$
Since $0<c<1$ and $|r-1|d<1/2$, these force
$$
 \boxed{s=m+1,\qquad c=\tfrac12+(r-1)d,\qquad
             d=1/n,\qquad I\subseteq\{1,\ldots,n-1\},\quad |I|=2.}
 \tag{S22}
$$
The shares $c,1-c$ refer to the entire label on each side. An incident arm is charged to its own side before the principal mass is computed.

## 13. The words and the physical prefix condition

### 13.1. Construction for any two contacts

Choose $I$ and set the quantities in (S22). Form $H$ on $1,\ldots,s$ and $L$ on $s,\ldots,n$. Take $I_H=\{i\in I:i<s\}$ and $I_L=I\setminus I_H$. For each word $W=H,L$ give every label in its range allocation $a_i^W=1$, except $a_s^H=c,\ a_s^L=1-c$. Visit the labels in increasing order in that word. At $i$ write one principal letter of mass $\pi_i^W$, and if $i\in I_W$ append the two small letters indicated below before proceeding to the next principal letter.
$$
 \boxed{\pi_i^W=a_i^W-d\big(\mathbf1_{\{i-1\in I_W\}}+
                             \mathbf1_{\{i\in I_W\}}\big),\qquad
           i_{\pi_i^W}\ \text{followed, at a contact, by }(i+1)_d,\ i_d.}
 \tag{S23}
$$
All allocations are recovered exactly. Outside $s$ the principal mass is at least $1-2d>d$. In $H$ the central principal has mass $c-d\mathbf1_{\{s-1\in I\}}$. If $r=0$ there is no such contact, and for $r\ge1$ this mass is at least $1/2-d$. The same argument with $2-r$ gives the lower bound $1/2-d$ in $L$. Since $d\le1/5$, both are strictly greater than $d$. Thus the word has exactly $n+5$ positive letters, and a principal letter can be recognized by weight.

A shuffle preserves the internal physical orders of $L$ and $H$. For a physical prefix $P$ write $\ell(P)$ for the number of principal letters from $L$ and $h(P)$ for the number from $H$. The criterion for a shuffle is
$$
 \boxed{\ell(P)>h(P)\qquad\text{for every nonempty proper physical prefix }P.}
 \tag{S24}
$$
At the two excluded prefixes the counts agree. Both words have $m+1$ principal letters.

### 13.2. Deriving the exact prefix test

Let $T_*=n/2-d$. The best ordered weight in each whole component is $T_*$. Indeed only the disjoint small pairs are inverted in either word, so exactly $d$ is lost per pair in that component. The total masses before this loss are $m+c$ and $m+1-c$ by (S22).

For an arbitrary physical prefix let $U$ be the best ordered weight of its $H$ letters and let $V$ be $T_*$ minus the best ordered weight of the remaining $L$ suffix. The $H$ letters come from an initial part of $H$ and the $L$ letters left over form a final part of $L$. We have
$$
 \begin{aligned}
 U&=\text{mass of the }H\text{ prefix}
                 -d\,\#\{\text{completed }H\text{ pairs in the prefix}\},\\
 V&=\text{mass of the }L\text{ prefix}
                 -d\,\#\{\text{started }L\text{ pairs in the prefix}\}.
 \end{aligned}
$$
The first formula deletes from pairs with both members present. In the second, the suffix loses $d$ precisely for pairs not yet started. These formulas include a boundary between the two small letters. Since all $H$ labels are at most all $L$ labels, concatenating an optimal $H$ prefix subsequence and an optimal $L$ suffix subsequence yields weight $U+T_*-V$. Hence an extremal shuffle must satisfy $U\le V$ at every prefix.

For brevity put $h=h(P)$ and $\ell=\ell(P)$. The bounds needed to convert the test into counts are
$$
 \begin{array}{ll}
 U=0 & h=0,\\
 h-rd\le U\le h & 1\le h\le m,\\
 U=T_* & h=m+1,\\[1mm]
 V=0 & \ell=0,\\
 \ell-c-(2-r)d\le V\le\ell-c &1\le\ell\le m+1 .
 \end{array}
$$
In the middle range for $H$, the first $h$ allocations sum to $h$. Each contact with both principals seen reduces this value by $d$ after the optimal deletion. A contact immediately after the latest principal has charged $d$ to that principal. It restores zero before it starts and restores $d$ once it has started, whether one or both letters have been read. For $L$ the initial $\ell$ allocations sum to $\ell-c$. A contact with both principals seen costs $d$ in $V$. At the last principal a pending contact reduces the allocation by $d$ until both small letters have been read, when its net reduction is zero. This proves the bounds. Both components start and end with principal letters.

If $1\le h\le m$ and $1\le\ell\le h$, then $U-V\ge c-rd=1/2-d>0$. If $0\le h\le m$ and $\ell>h$, then $V-U\ge1-c-(2-r)d=1/2-d>0$. If $\ell=0<h$, we have $U>0=V$. If $h=m+1$ and the prefix is proper, $\ell\le m$ and $V<T_*=U$. Both counts can be zero only at the empty prefix. At the full word $U=V=T_*$. These cases prove the equivalence of the prefix weight test and (S24).

### 13.3. Sufficiency, including the fold energy

At the first $H$ letter, (S24) requires at least two $L$ principals already present. Thus every $s$ letter of $L$ occurs before any $H$ letter. By the $m$-th principal of $H$ all $m+1$ principals of $L$ have appeared, so $L$ has ended. This precedes the first $s$ in $H$, even when that $s$ is the first member of the contact at $s-1$. Consequently any transition from $L$ to $H$ in a nondecreasing subsequence uses label $s$ on both sides of the transition. It cannot have an earlier $H$ letter or a later $L$ letter, and its weight is at most one. Every other ordered subsequence can be split at a prefix into an $H$ part followed by an $L$ part, either possibly empty. Its weight is at most $U+T_*-V\le T_*$. Taking one component gives equality, so $T=T_*$.

On the edge $s-1,s$ all the low share $1-c$ of $s$ precedes the mass of $s-1$. On $s,s+1$ the high share $c$ follows the mass of $s+1$. These cross-component products sum to one. Within the components there is one product $d^2$ for each contact, including contacts on either of those two edges. There are no other consecutive-label inversions. Hence
$$
 E=(1-c)+c+2d^2,\qquad
 R^2/E=\frac{(n/2+d)^2}{1+2d^2}=\frac{n^2+2}{4}.
$$
This proves sufficiency. The order and mass arguments of Section 12 and the necessity in Section 13.2 prove the converse.

### 13.4. All four remaining patterns

Putting the whole $L$ before the whole $H$ satisfies (S24) for every contact set. The following choices work even for $m=2$.

| Contact indices | Multiplicities greater than one |
|---|---|
| $m,m+1$ | $(4,2,2)$ |
| $m-1,m$ | $(3,3,2)$ |
| $1,m+1$ | $(3,2,2,2)$ |
| $1,n-1$ | $(2,2,2,2,2)$ |

To check the counts, each label has one principal except $s$, which has two. Each incident contact adds one letter. All are at distinct ranks. These attain the four equal upper bounds, completing (S1) and (S2), and prove existence in the classification for every odd $n\ge5$.

## 14. Ties and the number of odd equality words

### 14.1. Physical ties

For tied data the exact rule is to merge coincident masses at each single label first, expand each common position in increasing label order, and apply (S22)–(S24) to that word. Equivalently, all tied equality data are obtained from classified expanded words by making consecutive blocks of **strictly increasing labels** coincident, keeping block positions strictly ordered. Such a block re-expands in its original order. Conversely the blocks supplied by the actual physical positions in a canonical expansion always have this property.

Arbitrary mergers require a new test. At $n=5$ take $I=\{1,4\}$ and $L$ before $H$, so the word is
$$
 3_{1/2},4_{4/5},5_{1/5},4_{1/5},5_{4/5},
 \quad 1_{4/5},2_{1/5},1_{1/5},2_{4/5},3_{1/2}.
$$
Make the third and fourth letters coincident. Their increasing-label expansion reverses their order, removing one small inversion. The low component is now ordered with weight $5/2$, the high component still retains $23/10$, and a mixed subsequence can use only $3$. We get $T=5/2$, $E=26/25$, and $R^2/E=625/104<27/4$. A tie of a descending pair therefore need not preserve extremality. Merging two masses of the same label would reduce the budget used and is also incompatible with positive-energy odd equality.

### 14.2. Counting distinct rank words

Count weighted label words at distinct ranks, with physical reversal and label reflection counted separately whenever they produce different words. A classified word determines its decomposition. Labels below $s$ belong to $H$ and those above $s$ to $L$. All the $s$ letters of $L$ precede the first label below $s$, and all the $s$ letters of $H$ follow the last label above $s$. The first label below $s$ precedes every $s$ of $H$ and the last label above $s$ follows every $s$ of $L$ by the component orders. Thus the $s$ letters are uniquely assigned. Inside each component the two-letter inversions identify the contacts. Equal small masses at a repeated label introduce no further choices once the internal orders are fixed.

For each $I$, let $\ell_a$ and $h_b$ count the principal letters among the first $a$ letters of $L$ and $b$ of $H$. In the rectangle $0\le a\le |L|$, $0\le b\le |H|$, allow the two corner states $(0,0),(|L|,|H|)$ and every state with $\ell_a>h_b$. Set $D_{0,0}=1$ and set forbidden or out-of-range states to zero. At each other allowed state put
$$
 D_{a,b}=D_{a-1,b}+D_{a,b-1}.
$$
The final letter read distinguishes the two terms. Induction counts exactly the allowed shuffles, and uniqueness of the decomposition permits addition over all $I$. In this table each pattern is an exact multiplicity pattern of a positive-energy overall equality word.

| $n$ | $(4,2,2)$ | $(3,3,2)$ | $(3,2,2,2)$ | $(2,2,2,2,2)$ | Total |
|---:|---:|---:|---:|---:|---:|
| 5 | 2 | 8 | 8 | 20 | **38** |
| 7 | 5 | 18 | 118 | 196 | **337** |
| 9 | 14 | 48 | 672 | 1,440 | **2,174** |
| 11 | 42 | 140 | 3,204 | 8,747 | **12,133** |
| 13 | 132 | 432 | 14,208 | 47,602 | **62,374** |
| 15 | 429 | 1,386 | 60,668 | 241,821 | **304,304** |

These counts concern expanded words. They do not count choices of real locations, partitions into tied blocks or labelled names for otherwise identical atoms.

## 15. Scope and reproducibility

### 15.1. Which computations enter the proof

The finite proof in Appendix A establishes (S12), (S13) and the structural exclusions in Section 9. It covers continuous masses on closed polytopes, including their degenerate faces. The comparison in Section 5 passes from these polytopes to every $n\ge5$. No discretization of the positive mass simplex or upper cutoff on $n$ enters the inequality. The mathematical reduction and the code must be used together. In particular the code alone does not justify the compression, the physical restrictions in (S15), the bound on the positive index, the reconstruction of equality words or the tie convention.

The full English manuscript passed an independent written mathematical audit after clarification of the interval restriction in (S8). The audit included execution of the original integer certificate in Appendix A and the supplementary checks in Appendix B. A separate implementation reproduced the vertex sets of all 2,733 regions and the aggregate counts in Section 9. The supplementary checks below are distinct from the certificate.

### 15.2. Supplementary checks

Appendix B supplies exact finite checks. The program uses integral weights at a common denominator for each word and computes the best subsequence ending in each label. When a letter $i_x$ arrives, take the greatest previous weight ending in a label at most $i$, or zero, and add $x$. This improves the previous value at $i$ since $x>0$. Count the cost by multiplying $x$ by the earlier mass of label $i+1$. The direct calculation of $T,E$ does not use the two-component classification.

* The binary case program checks the level decisions of Section 6 and the relaxed positive counterexample. The rectangle program checks the 22 graphs, counting four tied optimal sets for each indicated mass vector.
* For each odd $n$ from 5 to 205 the program checks witnesses for all seven patterns. For each even $n$ from 6 to 206 it checks both the four-extra-atom witness and its split version.
* For odd $5\le n\le35$ it compares the principal-letter test with the exact prefix and suffix optima at 1,039,712 states for 3,416 contact choices. The six printed rows reproduce Section 14.2.
* For $n=5$ it evaluates all 1,248 shuffles across all contact choices and finds 38 distinct winners. For each winner it tests all $2^9$ choices of cuts between consecutive ranks to form coincident blocks. Of 19,456 word-and-block choices, 1,872 preserve the original canonical expansion, and 3,324 in total give equality after re-expansion. Every equality expansion is among the 38 words. The counts include different choices that produce the same expanded word. The explicit counterexample in Section 14.1 is checked separately.

These finite examples supplement the general arguments. They do not enumerate all arbitrary positive masses or all possible input words of a fixed length. The proof of the bounds uses the continuous polynomial certificate, and the classification uses the equality argument for arbitrary odd $n$.

### 15.3. Limits and related manuscripts

The scope is the pure finite model of Section 1 with closed ordered cuts and strict neighboring inversions. Neither all even equality words nor the optimal constants for larger intermediate budgets are settled by this argument. The exact enumeration in Section 14 is a recurrence for distinct-rank words. The results make no priority claim.

* [F] *Sharp constants for ordered trimming with a finite budget of labelled atoms*. Audited English research draft, 24 December 2026. The general model and the comparisons for two adjacent laws motivate Sections 1 and 10.
* [P] *The sharp ordered trimming inequality with three extra atoms and the classification of extremal words*. Audited English research draft, 24 December 2026. The smaller budget and its word classification provide the comparison in Section 1.
* [Q] *Sharp ordered trimming with four extra atoms and the constants for all five split patterns*. Audited English research draft, 24 December 2026. The minimum-descent approach, the even example and the local band estimates are developed there for four extra atoms.

## Appendix A. Complete integer certificate

Run the next Python block with assertions enabled and arbitrary-precision integers. It uses only the standard library. Python 3.13.15 was used for the reproduction. No input files are needed. The four output lists have the columns of Section 9.1 in order, preceded by their model indices. Check that all four appear and the program terminates successfully. The certificate invokes its first test for (S9) inside an assertion, so disabling assertions would also suppress a required computation.

The exact code between the fences, including the LF after its final line and excluding the fence lines, has 5,586 UTF-8 bytes and 151 LF characters. Its SHA-256 is `6dbff802e952215456c1900a6522c72b878804523c37f2ae52deeb98f5712132`.

```python
from itertools import combinations as C, product
from math import gcd
if not __debug__: raise RuntimeError('enable assertions')

def comps(t):
    if t==0: yield ()
    for i in range(1,t+1):
        for a in comps(t-i): yield (i,)+a

def edges(X,Y,b):
    n=len(X)+len(Y)
    for L in C(range(n),len(X)):
        if not b and (L[0] or L[-1]==n-1): continue
        yield [(X[k],Y[j]) for k,i in enumerate(L) for j in range(i-k)]

def survive(R,A):
    U=sum(R,())
    for bits in product(range(2),repeat=len(U)):
        S={i for i,t in zip(U,bits) if t}
        if not all(S.intersection(X) for X in R): continue
        if any(x in S and y in S for x,y in A): continue
        if all(i in S or any((x==i and y in S) or (y==i and x in S)
                            for x,y in A) for i in U): yield S

def mix(a,x,b,y):
    h=tuple(a*i+b*j for i,j in zip(x,y))
    g=gcd(*h)
    return tuple(i//g for i in h)

def vertices(rows,H):
    V={}
    for S in product(*rows):
        for t in (0,6):
            v=(1,)+tuple(int(i in S) for X in rows for i in X)+(6-t,t)
            V[v]={i for i,x in enumerate(v) if x==0}
    for j,h in enumerate(H,1):
        A={x:h(x) for x in V}
        if min(A.values(),default=0)>=0: continue
        W={x:s if A[x]>0 else s|{-j} for x,s in V.items() if A[x]>=0}
        for x in V:
            if A[x]<=0: continue
            for y in V:
                if A[y]>=0: continue
                s=V[x]&V[y]
                if any(s<=r for p,r in V.items() if p!=x and p!=y):continue
                W[mix(-A[y],x,A[x],y)]=s|{-j}
        V=W
    return list(V)

def add(x,y):return tuple(a+b for a,b in zip(x,y))

def test(V,F,N,L):
    D=list(map(F,V))
    assert min(D,default=0)>=0
    Z={v for v,d in zip(V,D) if d==0}
    m=len(V)
    L[1]+=1
    L[2]+=m
    L[3]+=m*(m-1)//2
    M=[[0]*m for _ in V]
    for i,x in enumerate(V):
        M[i][i]=2*D[i]
        for j in range(i):
            s=F(add(x,V[j]))-D[i]-D[j]
            M[i][j]=M[j][i]=s
            if s<0:
                L[4]+=1
                a=4*D[i]*D[j]-s*s
                assert a>=0
                if a==0:Z.add(mix(-s,x,2*D[i],V[j]))
    for i,h in enumerate(M):
        for j,k in C([a for a,t in enumerate(h) if t<0],2):
            L[5]+=1
            s=h[i]*M[j][k]-h[j]*h[k]
            if s<0:
                assert (h[i]*M[j][j]-h[j]**2)*(h[i]*M[k][k]-h[k]**2)>s*s
    return any(x[-1]>0 and all(any(y[i]>0 and F(add(x,y))==0 for y in Z)
               for i in range(1,N+1)) for x in Z)

def mass(x,S):return sum(x[i] for i in S)

def check(q,ts):
    b=q==3
    L=[0]*7
    for t in ts:
      for c in comps(t):
        m=len(c)
        if m<q:continue
        p=1
        rows=[]
        for a in c:
            rows.append(tuple(range(p,p+a+1)))
            p+=a+1
        N=p-1
        if b and t==3:rows.append((p,p+1))
        for I in ([tuple(range(m))] if b else C(range(m),q)):
            R=[r[:-1] if i in I else r for i,r in enumerate(rows[:m])]
            for E in product(*(edges(X,Y,b) for X,Y in zip(R,R[1:]))):
                L[0]+=1
                A=sum(E,[])
                B=R if b else [(rows[i][-1],) if i in I else () for i in range(m)]
                def B0(x):return mass(x,sum(B,()))
                def eta(x):return x[p] if b and t==3 else 0
                def P(x):
                    return (x[0]*B0(x)+eta(x)**2+sum(x[i]*x[j] for i,j in A)
                       -sum(mass(x,X)*mass(x,Y) for X,Y in zip(B,B[1:])))
                if b:
                    H=[lambda x:B0(x)-2*x[0]]
                    for i in range(m):
                      for j in range(i,m):
                        for S in survive(R[i:j+1],sum(E[i:j],[])):
                            D=[v[-1] for v in rows[i+1:j]]
                            H.append(lambda x,D=D,S=S:B0(x)+eta(x)-mass(x,S)+mass(x,D)-x[-1])
                    test(vertices(rows,H),lambda x:5*(P(x)-x[0]**2)-x[-1]**2,N,L)
                    H.append(lambda x:2*(B0(x)+eta(x))-5*x[0]-x[-1])
                else:
                    H=[lambda x,S=S:m*x[0]-mass(x,S)-x[-1] for S in survive(R,A)]
                    assert not test(vertices(rows,H),lambda x:27*P(x)-4*x[-1]**2,N,L)
                def low(x):return 2*x[0]-5*x[-1]
                def gap(x):return P(x)-int(b)*x[0]**2
                def record(ok):
                    if not ok:return
                    assert q==0 and sum(bool(Y) for Y in E)==2
                    used=set()
                    for Y in E:
                        U={i for i,j in Y}
                        W={j for i,j in Y}
                        assert len(Y)==len(U)*len(W) and not (U|W)&used
                        used.update(U|W)
                    assert all(set(X)-used for X in R)
                    L[6]+=1
                record(test(vertices(rows,H+[low]),lambda x:2*gap(x)-x[-1]**2,N,L))
                H.append(lambda x:-low(x))
                cases=[(5,[])]
                if q==0 and m==5 and all(E):
                    cases=[(6,[]),(5,[lambda x:x[0]+2*x[R[1][0]]-x[-1]]),
                       (5,[lambda x:2*x[0]-x[-1]]),(5,[lambda x:3*x[0]-2*x[R[3][0]]-x[-1]])]
                for n,J in cases:
                    record(test(vertices(rows,H+J),
                      lambda x:(n*n+2)*(gap(x)+x[0]**2)-(n*x[0]+x[-1])**2,N,L))
    return L

expected=[
    [244,735,23787,509211,9427,59861,44],
    [312,936,34960,770184,2823,10049,0],
    [168,504,21754,521660,432,598,0],
    [186,558,18878,431595,2762,23149,0]]
for q,row in enumerate(expected):
    got=check(q,range(6))
    assert got==row
    print(q,got)
```

## Appendix B. Reproducible checks of the branches, words and counts

Execute the following block after Appendix A in the same interpreter, retaining its definitions. This block checks the examples and finite counts of Sections 6, 9, 14 and 15. It does not replace any part of Appendix A. With the same fence convention, the block has 9,609 UTF-8 bytes and 263 LF characters. Its SHA-256 is `976c570824507085c8b04f956a17ff0c205480670147a3329287574a9f6ae975`.

```python
# Run after the main certificate in the same interpreter.
from collections import Counter
from math import lcm

def binary_cases():
    # E and L refer here to the first and second atom of each lifted row.
    stats = Counter()
    words = set()
    for E in C(range(10),5):
        L = tuple(x for x in range(10) if x not in E)
        if any(E[i] >= L[i] for i in range(5)): continue
        if any(E[i+1] >= L[i] for i in range(4)): continue
        stats['lifts'] += 1
        for b in range(L[0]+1,E[-1]+1):
            stats['cuts'] += 1
            for S in C(range(10),b):
                stats['proposals'] += 1
                a = iter(range(b))
                c = iter(range(b,10))
                w = [next(a) if k in S else next(c) for k in range(10)]
                pos = [w.index(t) for t in range(10)]
                rows = list(zip(E,L))
                F = [0]*10
                G = [0]*10
                for X,Y in zip(rows,rows[1:]):
                    for y in Y:
                        F[y] = min(F[x]+(pos[x]>pos[y]) for x in X)
                for X,Y in reversed(list(zip(rows,rows[1:]))):
                    for x in X:
                        G[x] = min(G[y]+(pos[x]>pos[y]) for y in Y)
                if F != [0]*b+[1]*(10-b): continue
                if any(x+y != 1 for x,y in zip(F,G)): continue
                word = tuple(next(i for i,X in enumerate(rows) if t in X) for t in w)
                assert word not in words
                words.add(word)
                stats[0 if F[L[1]]==0 else 1 if F[E[3]]==1 else 2] += 1
    assert len(words)==1452 and [stats[i] for i in range(3)]==[726,492,234]
    assert [stats[k] for k in ('lifts','cuts','proposals')]==[14,43,8676]
    print('five binary rows',len(words),stats)

def rectangular_cases():
    # All candidate shapes. Use strictly positive integral witnesses at z = 2/5.
    stats = Counter()
    for t in (4,5):
        for c in comps(t):
            p = 1
            rows = []
            for a in c:
                rows.append(tuple(range(p,p+a+1)))
                p += a+1
            for E in product(*(edges(X,Y,False) for X,Y in zip(rows,rows[1:]))):
                if sum(map(bool,E))!=2: continue
                arms = []
                for G in E:
                    if not G: continue
                    X = {i for i,j in G}
                    Y = {j for i,j in G}
                    if len(X)*len(Y)!=len(G): break
                    arms.extend((X,Y))
                if len(arms)!=4 or any(X&Y for X,Y in C(arms,2)): continue
                centers = [set(X)-set.union(*arms) for X in rows]
                if not all(centers): continue
                h = 5*lcm(*(len(X) for X in arms+centers))
                v = {i:h//(5*len(X)) for X in arms for i in X}
                for X,Y in zip(rows,centers):
                    k = h-sum(v.get(i,0) for i in X)
                    for i in Y: v[i] = k//len(Y)
                    assert mass(v,X)==h and min(v[i] for i in X)>0
                A = sum(E,[])
                z = 2*h//5
                P = sum(v[i]*v[j] for i,j in A)
                opt = [mass(v,S) for S in survive(rows,A)]
                assert max(opt)==len(c)*h-z and opt.count(max(opt))==4
                assert 2*P==z*z and 27*(h*h+P)==(5*h+z)**2
                stats[t,len(c)] += 1
    assert stats=={(4,3):1,(4,4):1,(5,3):7,(5,4):10,(5,5):3}
    assert sum(stats.values())==22
    print('rectangular configurations',stats)

def relaxed_point():
    x = [1,1,50,99,99]
    z = 249
    losses = [sum(100-t for t in x[:i])+sum(x[i+1:]) for i in range(5)]
    assert losses==[249,347,396,347,249] and min(losses)==z
    P = sum((100-r)*s for r,s in zip(x,x[1:]))
    assert P==10098 and 27*(10000+P)-(500+z)**2==-18355
    assert z>max(100+2*x[1],300-2*x[3],200)

relaxed_point()
binary_cases()
rectangular_cases()

# Ranks are read from left to right. The mass unit is 1/u.
def scan(n,word,u):
    best = [0]*(n+1)
    totals = [0]*(n+2)
    energy = 0
    for i,x in word:
        assert 1<=i<=n and x>0
        best[i] = max(best[:i+1])+x
        energy += totals[i+1]*x
        totals[i] += x
    assert totals[1:n+1]==[u]*n
    return max(best),energy

def pattern(word):
    return tuple(sorted((a for a in Counter(i for i,x in word).values()
                         if a>1),reverse=True))

def words(n,I):
    s = n//2+1
    L = [i for i in I if i>=s]
    H = [i for i in I if i<s]
    c = n+2*(len(H)-1)
    def band(first,last,contacts,share):
        result = []
        for i in range(first,last+1):
            h = share if i==s else 2*n
            h -= 2*((i in contacts)+(i-1 in contacts))
            assert h>2
            result.append((i,h))
            if i in contacts: result.extend([(i+1,2),(i,2)])
        return result
    return band(s,n,L,2*n-c),band(1,s,H,c)

types = [(6,),(5,2),(4,3),(4,2,2),(3,3,2),(3,2,2,2),(2,)*5]

def witnesses(n):
    m,s = n//2,n//2+1
    for K in (0,1,2):
        if K==0:
            u = 10
            word = [(s,5)]+[(j,u) for j in range(s+1,n+1)]
            word += [(j,u) for j in range(1,s)]+[(s,1)]*5
        else:
            u = (2 if K==1 else 6)*n
            w = 2 if K==1 else 4
            c = (u+K*w)//2
            word = [(s,u-c)]+[(j,u) for j in range(s+1,n+1)]
            word += [(j,u) for j in range(1,m)]+[(m,u-K*w)]+[(s,w),(m,w)]*K
            word += [(s,c-K*w)] if K==2 else [(s,1),(s,1),(s,c-K*w-2)]
        T,E = scan(n,word,u)
        assert len(word)==n+5 and pattern(word)==types[K]
        assert 12*(n*u-T)**2==(3*n*n+[0,3,4][K])*E and E>0
    for k,I in enumerate([(m,m+1),(m-1,m),(1,m+1),(1,n-1)],3):
        L,H = words(n,I)
        T,E = scan(n,L+H,2*n)
        assert len(L+H)==n+5 and pattern(L+H)==types[k]
        assert T==n*n-2 and E==4*n*n+8

def even_witness(n):
    u = 2*n
    def band(i):
        return [(i,u-2),(i+1,2),(i,2),(i+1,u-2)]+[
            (j,u) for j in range(i+2,i+n//2)]
    word = band(n//2+1)+band(1)
    i,x = word[0]
    for w in (word,[(i,1),(i,x-1)]+word[1:]):
        T,E = scan(n,w,u)
        assert T==n*n-2 and E==4*n*n+8

def retain(w):
    D = {}
    for i,x in w:
        D[i] = max((v for j,v in D.items() if j<=i),default=0)+x
    return max(D.values(),default=0)

expected_words = {
    5:(2,8,8,20,38),
    7:(5,18,118,196,337),
    9:(14,48,672,1440,2174),
    11:(42,140,3204,8747,12133),
    13:(132,432,14208,47602,62374),
    15:(429,1386,60668,241821,304304)
}
log = Counter()

def count_words(n):
    s = n//2+1
    totals = Counter()
    for I in C(range(1,n),2):
        L,H = words(n,I)
        T = n*n-2
        U = [retain(H[:b]) for b in range(len(H)+1)]
        W = [retain(L[a:]) for a in range(len(L)+1)]
        assert U[-1]==W[0]==T
        grid = []
        for a in range(len(L)+1):
            line = []
            for b in range(len(H)+1):
                l = sum(x!=2 for i,x in L[:a])
                h = sum(x!=2 for i,x in H[:b])
                ok = (a,b) in ((0,0),(len(L),len(H))) or l>h
                assert ok==(U[b]+W[a]<=T)
                if ok:
                    assert not b or all(i>s for i,x in L[a:])
                    assert a==len(L) or all(i<s for i,x in H[:b])
                log['states'] += 1
                value = int(a==b==0)+(grid[a-1][b] if a else 0)
                value += line[-1] if b else 0
                line.append(value if ok else 0)
            grid.append(line)
        totals[pattern(L+H)] += grid[-1][-1]
        log['contacts'] += 1
    if n in expected_words:
        result = tuple(totals[k] for k in types[3:])+(sum(totals.values()),)
        assert result==expected_words[n]
        print(n,result)

def five_shuffles():
    winners = set()
    for I in C(range(1,5),2):
        L,H = words(5,I)
        for M in C(range(10),len(L)):
            a,b = iter(L),iter(H)
            w = [next(a) if t in M else next(b) for t in range(10)]
            T,E = scan(5,w,10)
            ok = all(sum((1 if t in M else -1)*(w[t][1]!=2)
                         for t in range(a))>0 for a in range(1,10))
            assert E>0 and 4*(50-T)**2<=27*E
            assert ok==(4*(50-T)**2==27*E)
            if ok:
                assert tuple(w) not in winners
                winners.add(tuple(w))
            log['shuffles'] += 1
    assert len(winners)==38
    return winners

def tie_tests(winners):
    for w in winners:
        for mask in range(1<<(len(w)-1)):
            blocks = [[]]
            canonical = True
            for a,(i,x) in enumerate(w):
                if a and mask>>(a-1)&1: blocks.append([])
                if blocks[-1] and blocks[-1][-1][0]>=i: canonical = False
                blocks[-1].append((i,x))
            expanded = []
            for block in blocks:
                t = Counter()
                for i,x in block: t[i] += x
                expanded.extend(sorted(t.items()))
            T,E = scan(5,expanded,10)
            assert 4*(50-T)**2<=27*E
            exact = E>0 and 4*(50-T)**2==27*E
            if canonical:
                assert exact and tuple(expanded)==w
                log['canonical'] += 1
            if exact:
                assert tuple(expanded) in winners
                log['equal'] += 1
            log['mergers'] += 1
    L,H = words(5,(1,4))
    L[2],L[3] = L[3],L[2]
    assert scan(5,L+H,10)==(25,104)

for n in range(5,206,2): witnesses(n)
for n in range(6,207,2): even_witness(n)
for n in range(5,36,2): count_words(n)
tie_tests(five_shuffles())
assert log==dict(states=1039712,contacts=3416,shuffles=1248,
                 canonical=1872,equal=3324,mergers=19456)
print(log)
```

**End of the audited English research draft.** The corrected mathematics and the full English manuscript passed an independent written audit. No peer review, Lean verification, external source check or verification of priority is claimed.
