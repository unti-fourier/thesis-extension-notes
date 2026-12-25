# Sharp ordered trimming for six labels with 6 to 191 extra atoms

**Extension 5 · English research note · 25 December 2026 · Work in progress**

**Verification status.** The corrected mathematical arguments have received independent written checks, including an independent integer proof for the two smallest budgets. The complete English draft passed an independent full-text mathematical audit before the status and reference updates in this edition. It has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

For six independent real random variables with finitely supported laws, let $R$ be the least total mass lost under ordered closed cuts and let $E$ be the sum of the five consecutive strict inversion probabilities. With at most $6+b$ labelled atoms, we compute the sharp constant in $R^2\le C E$ for every $6\le b\le191$. At **every** positive-energy maximizer the minimum descent count is one, every positive atom lies on a shortest path, and each label has an atom free of incident inversions in the lifted order.

For $b\ge8$ in this range we first exclude zero descents by a simultaneous variation and control the energy by a finite-atom correction to an interval packing. We then optimize over retained sets meeting every row and respecting the terminal height. A probability distribution on the optimal sets bounds the number of available switches between consecutive rows. A separate argument handles the loss of a single atom at the auxiliary maximum. For $b=6,7$ a finite calculation with integer certificates treats all real masses, including equality. The constants there are $29/3$ and $39/4$. Section 10 joins this result to the previously treated range $b\ge192$.

## 1. Model and result

### 1.1. The physical problem

Take independent $X_i\sim P_i$ for $1\le i\le6$, each $P_i$ a finitely supported probability law on the real line. We call label $i$ a row. Merge coincident atoms within a row, discard zero masses, and count a position used by different rows once for each such row. Impose the total budget
$$
 \sum_{i=1}^6 \#\operatorname{supp} P_i\le 6+b.
$$
For $-\infty=c_0\le c_1\le\cdots\le c_6=+\infty$ take the closed intervals intersected with the real line. Write
$$
 E=\sum_{i=1}^5\Pr(X_i>X_{i+1}),\qquad
 T=\max_c\sum_{i=1}^6 P_i([c_{i-1},c_i]),\qquad R=6-T.
 \tag{1}
$$
Repeated finite cuts can retain a singleton. The energy has no edge from row 6 to row 1. Set
$$
 C_{6,6+b}=\sup_{E>0}\frac{R^2}{E},\qquad W=\frac{4R^2}{E},
 \qquad \mathcal F=W-36 .
$$
Here $W$ and $\mathcal F$ refer to the input under consideration. A physical maximizer attains the displayed supremum over the full budget.

Sort the positive atoms by position, breaking ties by increasing label. The resulting sequence of labels and masses is the **physical word**. Replace its positions by distinct ranks in $(0,1)$ in that order. Inverted adjacent-label products still sum to $E$. The largest weight of a subsequence with nondecreasing labels is $T$. Indeed any closed-cut selection is such a subsequence. Conversely set each internal cut at the largest selected original position among the labels up to that cut, using $-\infty$ when the set is empty. This retains the entire selected subsequence, including ties and skipped rows. Thus the rank replacement preserves both statistics. We have $1\le T\le6$ and $E=0$ exactly when $R=0$. Consecutively subdividing a letter into positive parts at distinct ranks preserves both statistics, since one can keep all its parts whenever one is kept.

A path chooses one positive atom in each row in label order. A descent is a decrease in rank from one choice to the next. Write $J$ for the minimum number of descents. An atom on a path attaining $J$ is **good**, and all others are **bad**. If $f_i(x)$ is the least number of descents on a prefix ending at rank $x$ in row $i$, define
$$
 H_i(x)=f_i(x)+x .
$$
The virtual initial and terminal atoms have heights $0,J+1$. A **principal atom** has no inverted pair in height with a positive atom of either neighboring row, including these virtual rows. A row with no principal atom is **deficient**.

### 1.2. Sharp value and structure

Define
$$
 g(t)=\frac{2t}{t+1},\qquad
 \delta_r=g(r+1)-g(r)=\frac{2}{(r+1)(r+2)},\qquad
 G_5(5r+h)=5g(r)+h\delta_r\quad(0\le h<5).
$$
For the given budget let
$$
 k=\lfloor b/2\rfloor=5r+h,\qquad L=G_5(k).
$$

**Theorem 1.** For all integers $6\le b\le191$ a positive-energy maximum exists, and
$$
 \boxed{C_{6,6+b}=\frac{36+F_b}{4}.}
 \tag{2}
$$
If $k$ is even or $b=7$, set $F_b=L$. In the other cases set
$$
 F_b=L-\frac{\eta^2}{L+\kappa}
 \tag{3}
$$
using the following disjoint cases.

| Condition for odd $k$ with $b\ne7$ | $\eta$ | $\kappa$ |
|:---|:---:|:---:|
| $h=0$ | $2/(r+1)$ | $2(r-1)$ |
| $h>0$, $r$ odd | $\delta_r$ | $2(r+1)^2/(r+2)$ |
| $h>0$, $r$ even, $\min(h-1,5-h)\ge r$ | $\delta_r$ | $2r$ |
| $h>0$, $r$ even, $\min(h-1,5-h)<r$ | $\delta_r$ | $2r^2/(r+1)$ |

Every physical maximizer satisfies
$$
 \boxed{J=1,\qquad\text{all positive atoms are good},\qquad
        \text{every row has a principal atom}.}
 \tag{4}
$$
Positive rational masses at distinct ranks attain (2). The value is unchanged if the budget must be used exactly.

| Extra atoms $b$ | $F_b$ | $C_{6,6+b}$ |
|---:|---:|---:|
| 6 | $8/3$ | $29/3$ |
| 7 | $3$ | $39/4$ |
| 8, 9 | $4$ | $10$ |
| 10, 11 | $24/5$ | $51/5$ |
| 12, 13 | $16/3$ | $31/3$ |
| 14, 15 | $424/75$ | $781/75$ |
| 16, 17 | $6$ | $21/2$ |
| 18, 19 | $512/81$ | $857/81$ |
| 20, 21 | $20/3$ | $32/3$ |

**Proof plan.** Section 2 gives independent witnesses. Sections 3–7 prove (4) for $8\le b\le191$ and §8 computes the resulting optimum. Section 9 treats $b=6,7$ independently of that reduction. Appendices A–C give complete executable proofs of the finite calculations. The separate questions of enumerating extremal physical words and determining the uniqueness of their masses lie outside Theorem 1.

### 1.3. Attainment

Fix a word of length $m$ using all six labels. Allow nonnegative weights and equal positive row sums. Write $D_w$ for the least weight outside a nondecreasing subsequence and $Q_w$ for the sum of inverted adjacent-label products. The quotient $D_w^2/Q_w$ is homogeneous of degree zero. On a positive-energy input, scale to $D_w=1$ and truncate each coordinate at one. Every subsequence complement still has weight at least one. If it lost weight, a single truncated coordinate already supplies one.

Let $s$ be the largest row sum after truncation. In each row restore weights towards their original scaled values until its sum is $s$. This is possible because the original common sum was at least $s$. The complement inequalities persist and $Q_w$ is at most its original scaled value. Equal row sums at most $m$, nonnegative coordinates and all complement inequalities now define a compact set. On this set the common sum is positive, and $Q_w=0$ would permit retention of every positive atom. A minimum of $Q_w$ on a nonempty such set therefore has $Q_w>0$ and $D_w=1$ by scaling. Take the best of the finitely many words of length at most $6+b$, normalize the rows and delete zero coordinates. The examples below ensure nonemptiness. All variations of a physical maximum will use its actual positive support.

## 2. Lower bounds in physical order

### 2.1. Allocating pairs of atoms

An allocation is a vector $(t_1,\dots,t_5)$ of nonnegative integers. The largest $\sum_i g(t_i)$ with $\sum_i t_i\le k$ is $G_5(k)$. The increments $\delta_r$ are positive and strictly decreasing, so moving a unit from a largest to a smallest entry improves the sum whenever their difference is at least two. A **balanced** vector has $h$ entries $r+1$ and the rest $r$.

An ordinary contact of count $t_i>0$ and width $d_i>0$ inserts the block
$$
 \big((i+1)_{d_i/t_i},\, i_{d_i/t_i}\big)^{t_i}
$$
between the main letters of rows $i$ and $i+1$, deducting $d_i$ from each main mass. A subscript denotes mass. A nondecreasing subsequence omits at least one letter of each pair. The two letters have equal mass, so retaining just one label throughout the block attains the least deletion $d_i$. The $t_i(t_i+1)/2$ inverted products sum to $d_i^2/g(t_i)$. Successive blocks are ordered relative to one another. A zero count has zero width and no block. Throughout the paper a cost term with denominator zero forces its width to be zero, and that term is then omitted.

For a balanced vector split $t=t_3=p+q$. Define
$$
 \begin{aligned}
 A&=g(t_1)+g(t_2),& B&=g(t_4)+g(t_5),\\
 D_c&=A-B+\frac{2(q-p)}{t+1},&
 M_c&=L+\frac{8pq}{t+1},\qquad w=\frac{D_c}{M_c}.
 \end{aligned}
 \tag{5}
$$
Use two components $H$ and $L_{\rm w}$, placing $L_{\rm w}$ **first** in physical order. The main letters of $H$ have labels $1,2,3$ in this order, with ordinary widths $d_i=g(t_i)(1-w)/6$ for $i=1,2$. The main letters of $L_{\rm w}$ have labels $4,5,6$, with $d_i=g(t_i)(1+w)/6$ for $i=4,5$. End $H$ with $p$ pairs $(4_{u/p},3_{u/p})$ and start $L_{\rm w}$ with $q$ pairs $(4_{v/q},3_{v/q})$, where
$$
 u=\frac{2p[1+(2q+1)w]}{6(t+1)},\qquad
 v=\frac{2q[1-(2p+1)w]}{6(t+1)} .
 \tag{6}
$$
Deduct $u+v$ from each of the main masses of 3 and 4 in addition to the ordinary deductions. Main masses start at one. Put $a=A(1-w)/6$ and $c=B(1+w)/6$.

Within the two components the maximum retained masses are $3-a-v$ and $3-c-u$. Their equality and sum follow from
$$
 6(a+v-c-u)=D_c-M_cw=0,\qquad
 6(a+v+c+u)=L-D_cw .
$$
The cross-component inversion products sum to $v+(1-v)(1-u)+u=1+uv$. The remaining terms satisfy
$$
 \frac{a^2}{A}+\frac{c^2}{B}+
 \frac{u^2}{g(p)}+\frac{v^2}{g(q)}+uv
 =\frac{L-2D_cw+M_cw^2}{36}.
$$
A subsequence meeting both components can use only labels 3 and 4 and has weight at most two. Since $L<10$, each pure optimum exceeds two. Thus, for the positive choices below,
$$
 F=L-D_c^2/M_c,\qquad T=3-F/12,\qquad
 E=1+F/36,\qquad W=36+F .
 \tag{7}
$$
There are $6+2k$ atoms.

### 2.2. Choice of the split

For $I=t-r\in\{0,1\}$ with $I\le h$, let $x_0$ count the larger ordinary entries on the left. Then $d_0=2x_0-h+I$ runs by twos from $-c_I$ to $c_I$, where
$$
 c_0=\min(h,4-h),\qquad c_1=\min(h-1,5-h).
$$
Indeed, each side has two ordinary positions. Directly from (5),
$$
 D_c/\delta_r=d_0+(q-p)(r+2-I).
 \tag{8}
$$
This integer has the parity of $k$. For even $k$ take $I=0$ if $r$ is even and $I=1$ otherwise. Both $t$ and $h-I$ are then even. Use $p=q$ and $d_0=0$.

For odd $k$, the term $8pq/(t+1)$ is largest at a nearest equal split for a fixed $t$. If $h=0$, then $t=r$ is odd, $d_0=0$, and $|q-p|=1$ minimizes the numerator and maximizes the denominator of the loss. For odd $r$ and positive $h$, choose $I=1$, $p=q$ and $|d_0|=1$. This attains the smallest possible $|D_c|=\delta_r$ and gives a larger denominator than $I=0$.

For even $r$ and odd $h$, choosing $I=0$, $p=q$ and $|d_0|=1$ gives $|D_c|=\delta_r$ with extra denominator $2r^2/(r+1)$. The larger central count gives at most $2r$ extra. With $q-p=1$, the choice $d_0=-r$ attains that denominator and the same numerator exactly when $c_1\ge r$. If $c_1<r$, then $c_1\le r-2$ and $I=1$ forces $|D_c|\ge3\delta_r$. The increase of the denominator is less than two and $L\ge3$, so this cannot improve the loss. This proves the ordinary choices in (3), including $r=0$.

At $r=0$ one may take $t=0$ and $|w|\le1/3$. For $r\ge1$, the selected splits satisfy $|D_c|\le2/(r+1)$ and $L\ge5$. Hence
$$
 (2t+1)|w|\le\frac{2(2r+3)}{(r+1)L}\le1 .
$$
Equality in the last estimates together would require $r=1$, $L=5$ and $t=r+1$, which is impossible when $h=0$. Thus positive counts have positive widths. Each ordinary width and the sum $u+v$ are bounded by $2(1+|w|)/6$, with $|w|\le1/5$ in this dense case. This proves positivity of the main masses as well.

### 2.3. The spare atom and the two smallest budgets

An additional letter can equalize the components when $b$ is odd and $B>A+g(t)$. Use $w=0$, $p=0$, $q=t$, and prepend a 3 of mass $\xi=(B-A-g(t))/12$ to $L_{\rm w}$, deducting it from the main 3 in $H$. The pure losses from three are $A/6+v+\xi$ and $B/6-\xi$, both $L/12$. The cross-component energy is one. For $r\ge1$, $|A-B|\le2\delta_r<g(r)$, so this strict imbalance is impossible. Among the remaining odd budgets with odd $k$ here it occurs at $b=7$, where one may take $(t_1,\dots,t_5)=(1,0,0,1,1)$, giving $\xi=1/12$. These masses are positive.

For reference the following are direct witnesses, with numerators listed in physical order. They need no structural conclusion.

| $b$ | Physical word | Numerators | Denominator | $T$ | $E$ |
|---:|:---|:---|---:|---:|---:|
| 6 | 434545656123 | 2, 2, 6, 1, 1, 7, 1, 1, 8, 9, 9, 7 | 9 | $25/9$ | $29/27$ |
| 7 | 3454565612323 | 1, 10, 2, 2, 8, 2, 2, 10, 12, 10, 2, 2, 9 | 12 | $11/4$ | $13/12$ |

For example, scan the word from the left. For a letter $i$ of weight $m$ add $m$ times the already scanned mass of $i+1$ to the energy, with zero at $i=6$. Replace the best weight ending in $i$ by $m$ plus the largest existing weight ending in a label at most $i$, allowing zero. This gives the table. Appendix B applies the same check to 186 witnesses with 19,345 atoms in total. In particular the following lower bounds at a physical maximum follow by monotonicity in the budget.
$$
 \begin{array}{c|ccccc}
 b\ \text{at least}&8&10&12&16&20\\ \hline
 W\ \text{at least}&40&204/5&124/3&42&128/3
 \end{array}
 \tag{9}
$$

## 3. Physical variations and the exclusion of zero descents

In §§3–8 assume $8\le b\le191$. Fix any physical maximizer. This section gives the details of the lift used in [S, §3] and a sharper variation when $J=0$.

### 3.1. The terminal residual

Assign physical ranks $0,1$ to the two unit virtual atoms in rows $0,7$ and prefix costs $0,J$. The recursion
$$
 f_{i+1}(y)=\min_x\big(f_i(x)+\mathbf1_{\{x>y\}}\big)
$$
holds up to the virtual terminal. In a fixed row the prefix cost drops by zero or one as rank increases, by comparing the two minima. The least suffix cost increases by zero or one. The heights in a row have span strictly less than one. On each of the seven edges write
$$
 r(x,y)=\mathbf1_{\{x>y\}}+f_i(x)-f_{i+1}(y)
       =\lceil H_i(x)-H_{i+1}(y)\rceil .
$$
The recursion makes this integer nonnegative, with some predecessor giving zero. The span bound then gives height difference less than one for every predecessor. Thus $r(x,y)=\mathbf1_{\{H_i(x)>H_{i+1}(y)\}}$. The sum along a path is its descent count minus $J$. Taking expectations gives
$$
 E=J+e,\qquad
 e=\sum_{i=0}^6\sum_{x,y}P_i(x)P_{i+1}(y)r(x,y).
 \tag{10}
$$
In particular, the full path is shortest exactly when its heights increase **through the terminal atom**.

The sum of the prefix and suffix minima through a given atom is $J$ or $J+1$, by comparison with a good atom of that row. A bad atom physically earlier than a good one has prefix cost greater by one. A bad atom physically later has the same prefix cost as the good one. In either case it has greater height. Write $\ell_i,u_i$ for the lowest and highest good atoms in lifted order and use their names also for their heights. Both sequences of heights increase strictly. For the first use a good predecessor of the next minimum and for the second a good successor of the previous maximum. All good heights lie below $J+1$.

A bad atom inverts with every good successor. Otherwise an optimal prefix to the bad atom and a shortest continuation from the good successor would yield a shortest path through it. A good atom has no inversion to a bad successor, since it has a higher good successor and bad atoms are higher still in that next row. In particular a principal atom is good. Denote the last row's bad mass by $\tau=P_6\{H_6>J+1\}$.

### 3.2. Cost widths and simultaneous variation

Let $d_i^0(x)$ be the total mass of the residual inversion neighbors of $x$ on both incident edges. Its difference from the analogous physical conditional cost is the constant $\mathbb E f_{i-1}-\mathbb E f_{i+1}$ on that row. Put
$$
 Z_*=\frac{2R}{E},\qquad \rho=\frac{2E}{R}=\frac4{Z_*}.
$$
Transferring $\epsilon$ from a row maximizer of $d_i^0$ to a row minimizer decreases $E$ by exactly $\epsilon$ times the width, and increases $T$ by at most $\epsilon$. Taking the right derivative at zero gives
$$
 \max_x d_i^0(x)-\min_x d_i^0(x)\le \rho .
 \tag{11}
$$
Use the simultaneous variation
$$
 P_i(s)=(1+s)P_i-s\delta_{\ell_i}\qquad(1\le i\le6)
 \tag{12}
$$
for sufficiently small positive $s$. It keeps the support fixed. Put $C_-=\tau+\sum_{i=1}^6 d_i^0(\ell_i)$. The selected path has zero residual, hence
$$
 e(s)=e+(2e-C_-)s+(e-C_-)s^2 .
 \tag{13}
$$
Indeed the internal products scale quadratically before subtraction. The terminal contribution scales as $(1+s)\tau$, which accounts for the additional $\tau$ in $C_-$. Since $R(s)\ge R-sT$, maximality gives $C_-\le 2e+\rho T=6\rho-2J$.

In each row keep all atoms below $\ell_{i+1}$, with $\ell_7=J+1$. The loss is charged to the next minimum, or to the terminal cost. Only good atoms remain, each row keeps its minimum, and the retained rows are ordered in height. Splitting the retained set by integer levels gives at most $J+1$ physically nondecreasing subsequences. Thus
$$
 (J+1)R-6J\le C_-\le6\rho-2J .
$$
For $J\ge1$ and $W\ge W_0$ with $(J+1)W_0>48$, use $\rho\le8R/W_0$ to obtain
$$
 R\le \frac{4JW_0}{(J+1)W_0-48}.
 \tag{14}
$$

### 3.3. A path meeting every maximal subsequence

Suppose $J=0$. Greedily choose the first atom $x_1$ of row 1, then the earliest $x_i$ following $x_{i-1}$ in row $i$. An increasing path ensures success by induction. The corresponding path has physical cost zero. Let $C_*$ be the sum of the six physical conditional costs at these markers.

Keep row $i$ from $x_i$ up to but excluding $x_{i+1}$, with no upper limit on the last row. By greediness, every loss below $x_i$ is inverted with $x_{i-1}$ and each upper loss with $x_{i+1}$. Hence $R\le C_*$.

Every inclusion-maximal nondecreasing subsequence meets this marker path. If it avoids the path, label its letters as before or after the marker of their own row. A first letter after its marker permits prepending $x_1$. A last letter before its marker permits appending $x_6$. Otherwise somewhere a before letter of row $i$ immediately precedes an after letter of row $j\ge i$ in the subsequence. Insert $x_i$ between them. All alternatives contradict maximality.

Apply (12) with $x_i$ in place of $\ell_i$. The new positive weights imply that an optimal subsequence is inclusion-maximal, so
$$
 T(s)\le(1+s)T-s,\qquad
 E(s)=E+(2E-C_*)s+(E-C_*)s^2 .
$$
Comparing the quotient with the one using $R-s(T-1)$ gives
$$
 R\le C_*\le 2E+\frac{2E}{R}(T-1)=\frac{10E}{R}.
$$
Equality $R^2=10E$ would force $C_*=R$ and $E-C_*=R^2/10-R<0$, since $R\le5$. The linear term of $E(R-s(T-1))^2-R^2E(s)$ would vanish and its quadratic coefficient would be positive. This contradicts maximality for small $s>0$. Thus $J=0$ forces $W<40$ at a physical maximum, contrary to (9).

## 4. Energy strictly below two

For $b\ge20$ use $W_0=128/3$ in (14). Its right side decreases with positive $J$ because $W_0<48$. Thus
$$
 E\le \frac{4R^2}{W_0}\le\frac{16W_0}{(W_0-24)^2}=\frac{96}{49}<2.
$$
For $8\le b\le19$ we retain the extra cost forced by finitely many atoms when passing to continuous intervals.

### 4.1. A finite-atom correction

For a physical atom of mass $m$, let $v$ be the largest retained mass of a nondecreasing subsequence ending at it. Assign the interval $(v-m,v]\subset[0,T]$ to it. Earlier letters of the same or a smaller label can precede the atom, so their intervals end at or before $v-m$. Intervals within a row are disjoint up to endpoints. The indicator $f_i^{\rm int}$ of their union has integral one. In this section write $f_i^{\rm int}$ simply as $f_i$. Let the passage energy be the sum of the integrals of $\mathbf1_{\{s>t\}}f_i(s)f_{i+1}(t)$ over the square $[0,T]^2$.

Each physically ordered adjacent pair contributes zero to this integral. An inverted pair contributes at most its product of masses. More precisely, fix one atom interval on one side. If the opposing density overlaps it in a set of length $a$, the loss from the physical products to the integral is at least $a^2/2$. Indeed, every opposing interval with positive overlap comes from an inverted pair. The two coordinates in the overlap set give a square of area $a^2$, half of which has the order excluded by the inversion integral. These squares for different atoms on the fixed side have disjoint interiors up to null sets.

Write $s_i$ for the number of atoms in row $i$ and $h_i$ for the overlap length of the two row supports on edge $i$. Summing the squares and applying Cauchy–Schwarz separately with either side fixed, we may take the stronger of the two bounds. Thus for any packing of energy $E_{\rm pack}$ obtained by decreasing the passage energy,
$$
 E\ge E_{\rm pack}+\frac12\sum_{i=1}^5
       \frac{h_i^2}{\min(s_i,s_{i+1})}
 \ge E_{\rm pack}+\frac{15(2-T)_+^2}{6+b}.
 \tag{15}
$$
For the last step $h_i\ge(2-T)_+$. Root the chain at a row of greatest size, and bound each edge minimum by the size of the more distant endpoint. Their sum is at most $\sum s_i-\max s_i\le5(6+b)/6$. Apply Cauchy–Schwarz again.

### 4.2. Packing into unit arcs

Assume $E\ge2$. Then $T\le6-\sqrt{W_0/2}$ by (9). We need only $1\le T<2$. When $T=1$ the passage energy is $5/2$. The comparison below includes this endpoint. For $1<T<2$, row 1 fills $[0,1]$ and moving row 6 to $[T-1,T]$ cannot increase energy. Identify the endpoints of $[0,T]$ to place intervals on a circle, still evaluating inversion costs in the linear coordinates.

With $C_i(s)=\int_0^s f_i(t)\,dt$, the conditional cost for an interior row is $1-C_{i-1}+C_{i+1}$. Its endpoint values agree. When the previous row fills a unit arc, the cost is nonincreasing on that arc and nondecreasing on its complement, by differentiation almost everywhere. Fill the last portion of the arc and the first portion of the complement, preserving the mass on each. Since densities are at most one this cannot increase the integral. It yields one unit arc. Proceed from row 2 to row 5.

Starting at zero, lift successive arc starts by steps $\Delta_i\in[0,T]$ representing the circular displacements. The final start is congruent to $T-1$, so for some integer $1\le j\le5$,
$$
 \sum_i\Delta_i=jT-1,\qquad r_i=1-\Delta_i\in[1-T,1],
 \qquad\sum_i r_i=6-jT.
$$
The packed energy is
$$
 E_{\rm pack}=j-1+\sum_i\psi_T(r_i),\qquad
 \psi_T(r)=\tfrac12(r_+)^2-\tfrac12(2-T-r)_+^2 .
 \tag{16}
$$
For independent uniform offsets on successive arcs, the unreduced difference has the distribution of $r_i-U-V$ for independent uniform $U,V$ on $[0,1]$. Its ceiling after division by $T$ has values $1,0,-1$ almost surely. The two nonzero probabilities are the triangular areas in (16). Reducing both coordinates modulo $T$ adds the difference of the second and first winding numbers to that ceiling. These corrections telescope to $j-1$.

### 4.3. The scalar minimum

Minimize (16) over all the indicated closed domains. Choose a minimizer with least $j$, then with the most coordinates equal to one. Replacing $1-T$ by 1 reduces $j$ by one at unchanged cost. At $j=1$ a coordinate $1-T$ is excluded by the sum. Thus no lower endpoint occurs.

If a coordinate is strictly negative and another is interior, vary the two at fixed sum, keeping the first in $[1-T,0]$. On that segment the first summand has second derivative $-1$ in the interior. The other summand has second derivative at most one on each piece and a continuous first derivative at the joins. The sum is concave. An interior minimum is constant along this segment, so decrease the first until it reaches $1-T$ or the other reaches 1. Either endpoint contradicts the choice. If the only interior coordinate were negative, it would equal $2-jT$, positive for $j=1$ and below $1-T$ for $j\ge2$. The minimizing tuple therefore lies in $[0,1]^5$.

On this interval $\psi_T$ is convex, affine up to $2-T$ and quadratic thereafter. Jensen's inequality gives a lower bound for the minimum by the least of the following expressions for $1\le j\le5$, $T\le6/j$, with $s=T-1$.
$$
 P_j(T)=
 \begin{cases}
  5/2-s+(j-5/2)s^2,&(5-j)T\le4,\\
  j-1+(6-jT)^2/10,&(5-j)T\ge4 .
 \end{cases}
 \tag{17}
$$
Both branches agree at their joint endpoint. At $T=1$ the same lower bound follows directly.

For each budget interval let $B$ be its upper endpoint. The table gives the least value of
$$
 P_j(T)+\frac{15}{6+B}(2-T)^2-\frac{4(6-T)^2}{W_0}
$$
over these branches with $1\le T\le T_{\max}$. In both rows $2(6-T_{\max})^2<W_0$, so the interval covers all possibilities under $E\ge2$. Only the two endpoints and any interior minimum of a quadratic have to be tested. Appendix C gives the exact arithmetic.

| $b$ | $W_0$ | $T_{\max}$ | Least difference |
|---:|---:|---:|---:|
| 8–11 | $40$ | $153/100$ | $104009/1700000$ |
| 12–19 | $124/3$ | $73/50$ | $2498/19375$ |

The strictly positive differences contradict (15) and $E\le4(6-T)^2/W_0$. Since $J\le E$ by (10), §3 now gives
$$
 \boxed{J=1,\qquad E<2,\qquad Z_*^2=W/E>20.}
 \tag{18}
$$

## 5. Maximization with a retained set meeting all six rows

### 5.1. Which sets qualify on a face

Fix the physical addresses of the original maximizer and vary their row probability masses, allowing zeros. Set
$$
 e=E-1,\qquad \bar e=\max\{e_{\rm orig},79/80\}<1,\qquad e\le\bar e.
$$
Removing addresses cannot lower $J$. Since $E<2$ throughout this closed feasible set, the minimum on the current positive support is still one. Compute heights on that support.

An admissible set consists of positive atoms, meets **every** row, has nondecreasing labels in increasing height order, and satisfies
$$
                  \boxed{H_i(x)<2\quad\text{for every retained atom}.}
 \tag{19}
$$
Equivalently, require the set to respect the two virtual endpoints as well. A shortest path qualifies. Every atom in a qualifying set is good, since one can choose one member of each row through that atom and continue to the terminal. Let $L_*$ be the greatest admissible weight. Define
$$
 D=6-L_*,\qquad W'=\frac{(6+D)^2}{1+e},\qquad Z=\frac{6+D}{1+e}.
 \tag{20}
$$
We maximize $W'$ on the specified domain. This changes the fixed family in [S, §4.1]. Here the six rows must each be met on the **current positive support**.

On passing to a limit, every atom positive at the limit stays positive sufficiently near it. Every shortest path at the limit remains a shortest path at such nearby points because its physical descents remain one. Its prefixes must minimize prefix cost on both supports, since an improvement would shorten the whole path. Consequently heights agree on the atoms of a qualifying limit set, by choosing a path through each one. The set persists, and its weight converges. Thus $L_*$ is lower semicontinuous and $W'$ upper semicontinuous. The compact domain has a maximizer. At the original input the two integer levels of an admissible set each weigh at most $T$, by (19). Hence
$$
 W\le W'_{\rm orig}\le\max W'.
 \tag{21}
$$
All the conclusions below concern **any** maximizer of (20) until the return to physical masses in §7.

### 5.2. Why the terminal condition matters

For the physical word $563456123$ take mass numerators
$$
 (1,1,1,2,1,1,2,2,1)
$$
over 2. The prefix minima in physical order are $(2,2,1,1,1,1,0,0,0)$. Here $J=1$, $E=7/4$ and $T=5/2$. The lifted word is $123345656$ with levels $123$, $3456$, $56$. With (19) its all-row optimum is $5$. Allowing the last two atoms gives $11/2$, by keeping all letters through the first 5, followed by both 6s. On the final four letters the order $5656$ loses at least one half. Thus the uncapped value exceeds $2T$.

The same defect occurs above the lower bound $W=40$. For $64345456561212323$ take numerators
$$
 (3,40,40,200,60,60,180,60,60,237,257,43,43,217,40,40,220)
$$
over 300. The prefix minima in physical order are one entry equal to 2, nine entries equal to 1 and seven equal to 0. In particular a prefix reaching a late 3 without descending can take the early 4 at its first descent. The three levels in order are $1212323$, $434545656$, $6$. Direct summation gives $E=103149/90000$ and the scan of §2.3 gives $T=777/300$, so $W=465124/11461$. The optimal all-row numerator is 1554 with (19) and 1557 without it. These last two numbers can be checked by scanning the indicated levels in order. Start a subsequence only at label 1. For a letter of row $i$ extend the better of the previous optima ending in $i$ or $i-1$, with the empty state at 0 and unavailable states of value $-\infty$. Keep the old state if it is better and read the answer at row 6.

### 5.3. Turning the energy constraint into a strict inequality

Work on the relative interior of the current support face. Truncation below the next $\ell_{i+1}$ keeps a qualifying set. Thus $D\le C_-$. Under (12),
$$
 L_*(s)\le(1+s)L_*-cs
$$
with $c=0$ initially, and also with $c=1$ since the first row's lowest good atom can be inserted in every qualifying set and is mandatory in a maximum. The support and the admissible sets stay fixed for small positive $s$. Using (13) gives
$$
 C_-\le 2e+\frac{2(L_*-c)}{Z}.
 \tag{22}
$$
Indeed, if the energy constraint prevents this direction, its first derivative must be nonnegative and then $C_-\le2e$. Otherwise compare the ratio with the lower bound obtained from the displayed estimate on $L_*(s)$. This argument also covers a zero first derivative of the energy.

Multiply by $Z$ and use $D+L_*=6$ to obtain $W'\le24+4Z-2c$. For $c=0$ this yields $Z\ge4$ and $12-L_*=W'/Z\le10$. With $c=1$ it gives
$$
 W'\le22+4Z,\qquad Z\ge9/2,\qquad
 e=\frac{W'}{Z^2}-1\le\frac{79}{81}<\frac{79}{80}.
 \tag{23}
$$
In particular the constraint is slack, and every row-sum-zero variation on the current face is available for small steps.

### 5.4. A common probability distribution on maximizers

Scale conditional costs to $d_i(x)=Z d_i^0(x)$ and put $B_6=Z\tau$. There is a single probability distribution on the maximizing admissible sets for which the inclusion probabilities $\pi_i(x)$ satisfy
$$
 d_i(x)+2\pi_i(x)=\nu_i\quad\text{within each positive row}.
 \tag{24}
$$
To prove this, project the vectors $d+2\mathbf1_S$ for the maximizing sets $S$ onto the subspace of variations with zero sum in each row. If their convex hull omitted zero, separation would give a variation with negative inner product against all of them. The one-sided derivative of $L_*$ is the maximum of the corresponding set-weight derivatives, since the family is finite. Differentiating (20) gives a strictly positive derivative of $W'$ in this direction, a contradiction. A convex combination projecting to zero gives (24).

Set $\nu_0=0$ and $\nu_7=B_6$. Weighting by atom masses and summing yields
$$
 \sum_{i=1}^6\nu_i+B_6=2Ze+2L_*=24-2Z.
 \tag{25}
$$
Each real-real cost is counted twice and the terminal cost once before adding $B_6$. Every principal atom can be inserted in an admissible set by comparison with its neighbors and the terminal, so its row has $\nu_i=2$. Write $a_i=\pi_i(\ell_i)$ and $b_i=\pi_i(u_i)$. The extreme atoms at the two ends are mandatory, giving $a_1=b_6=1$, $\nu_1=2$, $\nu_6\ge2$.

### 5.5. Truncations on the two sides of a comparison

Put $\alpha=22+4Z-W'\ge0$. Cutting below the next minimum gives $ZD\le\sum_i d_i(\ell_i)+B_6$. The opposite construction retains the good atoms above the previous maximum, with $u_0=0$. The cost at $u_i$ covers the low good atoms of row $i+1$ and all bad atoms of row $i-1$. The remaining last-row bad mass costs $B_6$. Thus $ZD\le\sum_i d_i(u_i)+B_6$ as well. By (24)–(25) and $ZD=W'-6Z$,
$$
 \sum_{i=2}^6 a_i\le\alpha/2,\qquad
 \sum_{i=1}^5 b_i\le\alpha/2,\qquad
 \boxed{\sum_{i=1}^5(a_{i+1}+b_i)\le\alpha.}
 \tag{26}
$$

On an edge $i,i+1$ use only the good atoms in lifted order. Let $\delta_i^{\rm del}$ be $Z$ times the minimum deletion to order these two rows. One can retain $\ell_i$ and $u_{i+1}$, since each is compatible with every good atom on the opposite side. Before this pair cut below the next minimum, and after it retain the good atoms above the preceding maximum. Both joins respect the order. Bad atoms of rows through $i-1$ are charged at the next minimum. From row $i$ onwards they are charged at the next maximum or the terminal. Consequently
$$
 ZD\le\delta_i^{\rm del}
       +\sum_{j\le i}d_j(\ell_j)+\sum_{j\ge i+1}d_j(u_j)+B_6,
$$
where sums are over real rows. The two mandatory endpoints save four in (24), giving
$$
 2-\alpha\le\delta_i^{\rm del}\le
 \min\{d_i(u_i),d_{i+1}(\ell_{i+1})\}\le\min(\nu_i,\nu_{i+1}).
 \tag{27}
$$
The middle bound follows by discarding on one side all good atoms that invert with the indicated extreme on the other. In particular every real $\nu_i$ is nonnegative and at least $2-\alpha$.

### 5.6. Last row with a bad atom

For a deficient row $i$, every atom lies below the highest **positive** predecessor or above the lowest positive successor in height. The costs at these two neighboring extrema cover row $i$, including the virtual neighbors. By (24) this gives
$$
                     \nu_{i-1}+\nu_{i+1}\ge Z.
 \tag{28}
$$
Here the predecessor may itself be bad. This is the covering argument underlying [S, (V11)].

If some atom is bad, take the last row $j$ containing one. It inverts with the entire next row or the terminal, so $\nu_j\ge Z>4$. In particular $j\ne1$ and row $j$ is deficient. The two neighbors contribute at least $Z$ by (28). The terms in (25) left over after these three contribute at least $6-\alpha$ and, independently, at least four. The following cases verify both bounds.

* For $j=3,4$ the remaining real rows include both endpoints and a third row.
* For $j=2,5$ the three remaining real rows are consecutive and include an endpoint. If their middle row has a principal atom, use its two units and the endpoint's two units. Otherwise its neighbors contribute at least $Z>4$. Use (27) for the third term in either estimate.
* For $j=6$ the terms already used are $\nu_5,\nu_6,B_6$. Among rows $1,2,3$ use the same middle-row argument and retain nonnegativity on row 4.

It follows that
$$
 24-2Z\ge2Z+6-\alpha,\qquad 24-2Z\ge2Z+4.
$$
Thus a bad atom forces $W'\le40$ and $Z\le5$. The first inequality rules out bad atoms for $b\ge10$ by (9). The case $W'=40$ is included in the switch argument below.

## 6. Switch probabilities and the atom count

### 6.1. The projection must use good atoms

Project the lifted order onto the **good** atoms of rows $i,i+1$, writing $X$ for the left label and $Y$ for the right. It starts with $X$ and ends with $Y$. A switch is an occurrence of consecutive $XY$ in this projection. Every maximizing all-row set uses exactly one switch, from its last selected $X$ to its first selected $Y$. Any intervening good $X$ or $Y$ could be inserted, contradicting positivity and optimality. The first switch is used exactly when the lowest good $Y$ is selected, and the last exactly when the highest good $X$ is selected. To see the converse in each assertion, use that the first right letter follows the initial left run and the last left letter precedes the final right run.

Consequently an edge with one switch uses two units of the sum in (26), and an edge with two switches uses one unit. An edge with $s$ switches requires at least $s$ good atoms in each of its rows. With three switches the probability of the middle switch is $1-a_{i+1}-b_i$.

In the nine-letter example of §5.2 the full projection on rows 5 and 6 reads $5656$, but the last two letters are bad. The good projection reads $56$, and $a_6+b_5=2$. Counting the two switches before removing the bad atoms would incorrectly assign one unit.

### 6.2. A bound when a row lacks a principal atom

In the absence of bad atoms, rows 1 and 6 have principal atoms, namely their lowest and highest atoms respectively. An isolated deficient row would have $Z\le2+2$ by (28), contradicting (23). Thus any deficiency occurs in a run of length at least two within rows 2 through 5.

If rows 3 and 4 are both deficient, apply (28) to them and use the two endpoints for the remaining four units. Otherwise a deficient run must be rows 2 and 3 or rows 4 and 5, and the two rows outside the run and its immediate neighbors are principal rows. In each case
$$
 24-2Z\ge2Z+4 .
$$
Together with §5.6 this shows that **either** a bad atom **or** a deficient row entails
$$
             Z\le5,\qquad 0\le\alpha\le42-W'.
 \tag{29}
$$
We assume such a defect in the following exclusions.

### 6.3. An interior row of size three

Suppose all atoms are good. Let $2\le j\le5$ have exactly three atoms, each neighboring comparison having three switches. Denote the scaled masses of row $j$ in height order by $m_1,m_2,m_3$, with sum $Z$. In the left projection each right run is a singleton. The highest left atom lies between the second and third atoms of $j$. In the right projection each left run is a singleton. The lowest right atom lies between the first and second atoms of $j$. The two extreme neighbors have no costs on their outer sides, by monotonicity of the good extrema. Equation (24) gives
$$
 \nu_{j-1}+\nu_{j+1}=Z+m_2+2b_{j-1}+2a_{j+1}.
 \tag{30}
$$
Every atom of row $j$ inverts with a neighbor, so this row is deficient.

Let $r_*=1-a_j-b_{j-1}$ be the left middle-switch probability. The left atom immediately preceding the second atom of $j$ in that projection has selection probability at least $r_*$. Moving from it to the highest left atom increases the outgoing cost by $m_2$ and cannot increase the incoming cost. Subtracting the two equations (24) in that row gives $m_2+2b_{j-1}\ge2r_*$. Hence the sum in (30) is at least $Z+2r_*$. Reversing this comparison on the right gives the same lower bound with the right middle-switch probability.

Row $j$ has a deficient neighbor. Apply (28) to that neighbor. The four rows used by the two bounds are distinct, and the remaining two include an endpoint. Their contribution is at least $4-\alpha$ by (27). Therefore
$$
 24-2Z\ge 2Z+2r_*+4-\alpha,\qquad
 \boxed{2r_*\le42-W'}
 \tag{31}
$$
for either middle switch.

### 6.4. Exclusion in each budget interval

**Extra budget 8 or 9.** Here $\alpha\le2$. If one edge has a single switch, the other four must have at least three switches each. These four edges touch at least five rows, requiring at least $5\cdot3+1=16$ atoms. Otherwise at most two edges have two switches. At least three have three or more, touching at least four rows, for a total of at least $4\cdot3+2\cdot2=16$. The available total is at most 15. This argument includes bad atoms, since all counts used were lower bounds from the good projection.

**Extra budget 10 or 11.** All atoms are good by §5.6 and $\alpha\le6/5$. Every edge has at least two switches and at most one has exactly two. The other four touch at least five rows, requiring at least 17 atoms. At 17 there is one end row with two atoms and all other rows have three, up to reflection. The end comparison uses one probability unit. Each of the other four edges has exactly three switches, with middle probability at least $4/5$. Take an interior three-atom row incident to two such comparisons. Equation (31) requires $8/5\le6/5$, a contradiction.

**Extra budget 12 through 15.** Now $\alpha\le2/3$ and every edge has at least three switches. The four interior rows cannot all have four or more atoms, since that would require at least $16+6=22$ atoms. An interior row of size three forces exactly three switches on both sides. At least one of the two middle probabilities is at least $1-\alpha/2\ge2/3$ by (26). Equation (31) would give $4/3\le2/3$.

**Extra budget 16 through 191.** Equations (9), (23) and (29) force $W'=42$, $Z=5$ and $\alpha=0$. Then
$$
 L_*=18/5,\qquad D=12/5,\qquad e=17/25 .
$$
The lower bound $D\le C_-$ and (22) with $c=1$ give $C_-=D$. In (13) the quadratic coefficient is $e-D=-43/25$. The variation is feasible by (23). The lower bound for the perturbed numerator is $(6+D-s(L_*-1))^2$, with equality at zero. After comparison with the unperturbed ratio the linear coefficient vanishes by (22) at equality, and the quadratic coefficient is strictly positive. This gives a strict improvement.

We have proved that **every** auxiliary maximum in (21) has all positive atoms good and a principal atom in each row.

## 7. Returning to the physical maximizer

### 7.1. Two rows and the ordinary capacity

For two consecutive rows in a strict order, of arbitrary nonnegative masses, call an atom a participant if it belongs to an inverted pair. Write $t$ for the smaller participant count, $d$ for the minimum mass to delete to put the labels in order, and $P$ for the sum of inverted products. Then
$$
                       d^2\le g(t)P .
 \tag{32}
$$
For $t=0$ both $d$ and $P$ vanish. Otherwise orient by reversing both orders if needed so that the left row has $t$ participants. Read them from right to left with masses $a_l$ and partial sums $A_l$, starting at $A_0=0$. Their respective inverted right masses are at least $(d-A_{l-1})_+$ by cutting just after the current letter. Put $z_l=\min(a_l,(d-A_{l-1})_+)$. Removing the entire list works, hence $\sum_l z_l=d$. Consequently
$$
 P\ge\sum_l z_l\left(d-\sum_{j<l}z_j\right)
   =\tfrac12\left(d^2+\sum_l z_l^2\right)\ge d^2/g(t).
$$
This proves the estimate of [G, (G11)] also after unequal amounts have been removed from the rows.

Whenever every row has a principal atom, its participants against the preceding row lie below all its principals and those against the next row lie above them. The two sets are disjoint. One can perform the five pair deletions together, retaining all principals. The ordered sets on consecutive rows join because each intermediate row retains a principal. On a good support with $6+b'$ letters, reserve one principal per row. If $t_i$ is the smaller participant count on edge $i$ then $2\sum_i t_i\le b'$. At an auxiliary maximum the combined retention is admissible, so Cauchy–Schwarz gives
$$
 D^2\le G_5(\lfloor b'/2\rfloor)e,\qquad
 W'\le36+G_5(\lfloor b'/2\rfloor).
 \tag{33}
$$
The latter bound uses $(6+D)^2\le(36+G_5(\lfloor b'/2\rfloor))(1+e)$ and covers $e=0$.

### 7.2. How much an allocation can lose

For odd $k=5,7,\ldots,95$ put $\varepsilon=L-F_{2k}=L-F_{2k+1}$. We will use
$$
 \begin{gathered}
 0<\varepsilon\le1/5,\qquad
 G_5(k)-G_5(k-1)>\varepsilon,\\
 \begin{cases}
 2/3>\varepsilon,&k=5,\\
 \delta_r-\delta_{r+1}>\varepsilon,&k\ge7 .
 \end{cases}
 \end{gathered}
 \tag{34}
$$
The last improving transfer into a balanced vector ends at $(r,r)$, $(r,r+1)$ or $(r+1,r+1)$ up to order. The respective gains are $\delta_{r-1}-\delta_r$, $\delta_{r-1}-\delta_{r+1}$ and $\delta_r-\delta_{r+1}$. The successive differences decrease with $r$. At $k=5$ only $(1,1)$ is possible at the final step, giving $2/3$. Appendix B tests the two strict gaps for each of the 46 odd counts. Their least margin is $16/75075$. Thus any competitive capacity must use all units and be balanced. For even $k$ this follows from strict increase and strict discrete concavity alone.

### 7.3. Only one missing address can matter

Let the original positive support have $6+b_0$ letters, and fix an auxiliary maximum with $6+b'$ positive letters. A surviving good atom lies on a shortest path also present in the original support. As in §5.1, its prefix cost and height agree on the two supports. Thus if $b'=b_0$ we have obtained (4), regardless of any difference in the masses.

If $b'<b_0$ and $G_5(\lfloor b'/2\rfloor)\le F_b$, then
$$
 36+F_b\le W\le W'_{\rm orig}\le\max W'
 \le36+G_5(\lfloor b'/2\rfloor)\le36+F_b .
$$
All these inequalities are equalities. The original mass vector is itself an auxiliary maximizer, so §6 applies to it directly. This step uses the conclusion for every auxiliary maximum.

By (34) the only remaining possibility is odd $k$, $b=2k+1$, $b_0=b$, $b'=b-1$. Return to the original masses and heights. On the surviving addresses the inversion graph is unchanged. Restoring the missing atom cannot destroy the principal in its own row. If the atom were bad, it would invert with the whole next row or the terminal, since all surviving atoms are good. Its cost would be at least one, whereas the minimum cost on its row is zero and (11), (18) give $\rho<1$. Thus all original atoms are good.

The restored height cannot simultaneously be below a principal of the preceding row and above a principal of the next row. These two principals straddle a surviving principal on the restored row. Consequently at most one row $j$ can be deficient. The endpoints always have principals now, so any such $j$ is interior.

### 7.4. Removing the neighbors of a median

Suppose row $j$ is deficient. Write $A_0$ for the mass of this row below the highest atom of row $j-1$ and $B_0$ for its mass above the lowest atom of row $j+1$. These are the two extreme atoms' full conditional costs, since the good extrema increase. Each adjacent row has a principal, so
$$
 A_0+B_0\ge1,\qquad 0<A_0,B_0\le4/Z_*<1.
 \tag{35}
$$
Choose a row-$j$ median atom in height order, with at least half the mass weakly on either side. Remove all atoms in the two neighboring rows inverting with it. There is at least one, and each removed atom has conditional cost at least $1/2$ by the median property. The two neighboring rows are nonadjacent, so no product is charged twice. Every old principal survives and the median becomes principal. Keep the original masses and heights of the remaining atoms, without renormalization.

Let $p_0>0$ be the removed mass. In the surviving comparisons let $d_i$ be minimum deletion multiplied by $Z_*$, $P_i^{\rm sc}$ the residual cost multiplied by $Z_*^2$, and $t_i$ the smaller participant count. The remaining ordered retention splits into two physical subsequences, so $2R-6\le p_0+\sum_i d_i/Z_*$. Also $e\ge p_0/2+\sum_i P_i^{\rm sc}/Z_*^2$. Using $W=2Z_*(2R)-Z_*^2 E$ gives
$$
 \mathcal F\le -(Z_*-6)^2+\sum_i(2d_i-P_i^{\rm sc})
                  +Z_*p_0(2-Z_*/2).
 \tag{36}
$$
The last term is strictly negative by (18). Each contact contributes at most $g(t_i)$ by (32) and completion of a square. Removing two or more atoms would give $2\sum_i t_i\le b-2$, hence $\sum_i t_i\le k-1$, impossible by (34). The same holds after a single removal if $\sum_i t_i<k$.

### 7.5. Exhausting both participant counts

After exactly one removal a competitive vector therefore satisfies
$$
                    2\sum_i t_i=2k=b-1 .
 \tag{37}
$$
It must also be balanced. If the two participant counts on edge $i$ are $l_i,r_i$, disjointness and the six reservations give
$$
 b-1=2\sum_i\min(l_i,r_i)\le\sum_i(l_i+r_i)\le b-1 .
$$
**Both counts on every edge equal $t_i$.** This is essential before dropping a participant from either side.

For example, for left and right labels $X,Y$ the ordered list
$$
 X_{1/2},\ Y_{1/8},\ Y_{1/8},\ X_{1/2},\ Y_{3/4}
$$
has one participating $X$ and two participating $Y$ atoms. Removing the first $Y$ leaves a positive inversion product and the smaller count is still one. The remaining product is $1/16$, so a bound using zero capacity after this removal would be false.

### 7.6. A strict loss at the opposite extreme

In the one-removal case the opposite neighboring row is untouched. Its extreme facing $j$ has scaled conditional cost $B'$ equal to $Z_*$ times one of the two quantities in (35). Thus $B'\ge Z_*-4>0$. The extreme inverts only with row $j$, and its inverted neighbors include every participant of row $j$ on that edge. Denote its scaled mass by $s$, and abbreviate the edge data as $t,d,P$. Then $t\ge1$, $d\le B'$, and, by (37) and (32),
$$
                  P\ge sB'+\frac{(d-s)_+^2}{g(t-1)}.
 \tag{38}
$$
Indeed removing the extreme reduces the smaller count to at most $t-1$ and leaves deletion at least $(d-s)_+$. At $t=1$ this forces $d\le s$.

We can weaken the bound by replacing $s$ by $\min(s,d)$. Write $z=d-\min(s,d)$. Then
$$
 2d-P\le(2-B')d+B'z-z^2/g(t-1).
$$
For $B'\ge2$ use $d\ge z$ and maximize in $z$ to get $g(t-1)$. For $B'<2$ use $d\le B'$ and maximize the last two terms, giving $2B'-B'^2/g(t)$ since $1-g(t-1)/4=1/g(t)$. These calculations include $t=1$ with $z=0$.

In the second case the deficit from $g(t)$ is at least $(B'-g(t))^2/g(t)$. Also $Z_*\le B'+4<6$, so $(Z_*-6)^2\ge(2-B')^2$. Minimizing the sum of the two squares over $B'$ gives the following guaranteed loss from the balanced capacity in (36).
$$
 \boxed{\min\left\{g(t)-g(t-1),\,
                   \frac{(2-g(t))^2}{1+g(t)}\right\}.}
 \tag{39}
$$
For all 82 pairs $(k,t)$ with odd $5\le k\le95$ and $t$ an entry of a balanced vector, this exceeds $\varepsilon$ by at least $213/65975$, attained in this comparison at $(95,19)$. Appendix B checks all pairs. This contradicts the witness lower bound and rules out the last deficient row. The return to **every** physical maximum in (4) is complete for $8\le b\le191$.

## 8. The two central rows and the sharp upper bound

We now specialize the comparison of [C, (C1)–(C8)] to the present six-row range. Sections 3–7 supplied its structural input. The estimates using the larger lower bound in [C] will be replaced by (34) and the finite comparisons below.

### 8.1. Two levels

By goodness and $J=1$, the only prefix levels are zero and one. All of row 1 is on level zero and all of row 6 on level one. Call the levels $H$ and $L_{\rm w}$ as in §2. Each gives a physically ordered list when read by height. There is no requirement here that the two lists occupy consecutive physical blocks.

The principal atoms of consecutive rows are ordered. Choose an edge $j$ with a principal of $X=j$ on $H$ and a principal of $Y=j+1$ on $L_{\rm w}$. Such an edge exists by going from the first to the last principal row. Every row before $X$ is on $H$ and every row after $Y$ on $L_{\rm w}$, by comparison with the designated principals and then the intervening principals. A row with principals on both levels can allow two choices. Simultaneously reversing ranks and labels exchanges the levels and reverses height order. Indeed the new prefix minimum is the old suffix minimum $1-f_i$ by goodness.

Write $x$ for the mass of $X$ on $L_{\rm w}$, $y$ for the mass of $Y$ on $H$. On the central comparison restricted to $H$ write $p,u$ for the smaller participant count and deletion. On $L_{\rm w}$ write $q,v$ for the corresponding quantities. For ordinary comparisons use $t_i,d_i$ for the smaller count and deletion, now in **unscaled** units. Their participants lie on the ordinary comparison's own level. In particular a level-one $X$ cannot invert with a predecessor, and a level-zero $Y$ cannot invert with a successor. Define
$$
 \begin{gathered}
 t_j=t=p+q,\qquad A=\sum_{i<j}g(t_i),\quad B=\sum_{i>j}g(t_i),
 \quad S=A+B+g(t),\\
 a=\sum_{i<j}d_i,\qquad c=\sum_{i>j}d_i,\qquad
 \Delta=j-3,\quad z=3-T,\quad \xi=x-v-y+u .
 \end{gathered}
$$
Here $p+q$ counts the two within-level comparisons. It may differ from the smaller participant count on the full lifted edge.

The two separately attainable retained masses are $j-x+y-a-u$ and $6-j+x-y-c-v$. Indeed ordinary deletions join across principal atoms, with the designated principal of $X$ or $Y$ at the central join. Each mass is at most $T$. The only cross-level residual products are between the low $X$ and high $Y$, of total cost $xy$. By (32) and Cauchy–Schwarz,
$$
 \begin{aligned}
 a+v+\xi&\ge z+\Delta,& c+u-\xi&\ge z-\Delta,\\
 e&\ge a^2/A+c^2/B+u^2/g(p)+v^2/g(q)+xy .
 \end{aligned}
 \tag{40}
$$
We have $x\ge v$, $y\ge u$. Reserve the designated principals and one principal in each remaining row. Count ordinary participants, then at least $p$ of each central label on $H$ and $q$ of each on $L_{\rm w}$. The counts do not overlap, by the separation at principals on each row. If there are more than $q$ low $X$ atoms, count one additional atom, writing $\sigma=1$ in this case and $\sigma=0$ otherwise. Thus
$$
                    2\sum_i t_i+\sigma\le b .
 \tag{41}
$$
The inequalities $xy\ge uv$ and
$$
 \frac{u^2}{g(p)}+\frac{v^2}{g(q)}+uv
 =\frac{(u+v)^2}{2}+\frac12\left(\frac{u^2}p+\frac{v^2}q\right)
 \ge\frac{(u+v)^2}{g(t)}
$$
give $2z\le a+c+u+v\le\sqrt{Se}$. Completing the square using $2R=6+2z$ gives
$$
 \mathcal F\le S-(6-Z_*)^2\le S\le L.
 \tag{42}
$$
When $k$ is even, this proves the answer. Otherwise $k$ is one of the odd counts in (34). The witnesses and (42) force a full balanced allocation at any chosen boundary, and
$$
                Z_*\ge6-\sqrt{1/5}>11/2,\qquad \rho<8/11.
 \tag{43}
$$

### 8.2. The principal boundary closest to the center

Choose the principal boundary minimizing $|\Delta|$. If this distance is positive, reflect to have $\Delta=1$ or $2$. This orientation does not require a sign condition on $\xi$. Every conditional residual cost is at most $\rho$, by (11) with a principal in the same row. If there is a high $Y$, its cost includes every low $X$, so $x\le\rho$. Otherwise, if $x>0$, consider the first low $X$ in lifted order. If it were principal then $j-1$ would be an admissible boundary nearer the center. It has no inversion with the preceding row. Thus some earlier low $Y$ inverts with it and hence with every low $X$. Again $x\le\rho$.

Since $v+\xi=x-y+u\le x$, the first inequality in (40) gives $z\le a+x-\Delta$. Combine twice this inequality with the sum of the two inequalities in (40) using respective weights $s,1-s$ in $[0,1]$. Then
$$
 2R\le6-2s(\Delta-x)+(1+s)a+(1-s)(c+u+v).
$$
Using the unit cost coordinate and capacities $A,L-A$ in Cauchy–Schwarz, followed by $0\le x\le\rho<1$, gives
$$
 L-\mathcal F\ge
 2s\{12(\Delta-8/11)-(2A-L)\}-s^2(L+4\Delta^2).
 \tag{44}
$$
Take $s=1/10$. At each of the 280 balanced ordered vectors across the 46 odd counts, take the sum $A$ of the first $2+\Delta$ capacities. In the 560 tests the least excess of (44)'s right side over $\varepsilon$ is $21646391/157377000>0$ (Appendix B). This contradicts the lower bound. We have found a boundary at $j=3$. We may now reflect to obtain $\xi\ge0$ while preserving $j=3$, and determine $\sigma$ in that orientation. In particular
$$
 x-v-\xi=y-u\ge0,\qquad xy\ge u(v+\xi).
$$

### 8.3. A weighted estimate and the low-level deletion

Use (5) for this balanced central edge. At $\xi=0$, weight the two retention inequalities by $1-w,1+w$ for $-1\le w\le1$. For general $\xi\ge0$ the result is
$$
 2R\le6+(1-w)a+(1+w)c+(1+w)u+(1-w)v-2w\xi .
$$
We can drop the last term at $\xi=0$ or $w\ge0$. The matrix of $u^2/g(p)+v^2/g(q)+uv$ has inverse, on the active coordinates,
$$
 2\left(\begin{pmatrix}p&0\\0&q\end{pmatrix}
 -\frac1{t+1}\begin{pmatrix}p^2&pq\\pq&q^2\end{pmatrix}\right).
$$
This follows by multiplication after deleting any zero-capacity coordinate. Cauchy–Schwarz applied to (40), including the unit term of $E$, gives
$$
             \mathcal F\le L-2D_cw+M_cw^2 .
 \tag{45}
$$
At zero shift the choice $w=D_c/M_c$ is allowed since $|D_c|\le L\le M_c$. The best value over the integer splits is $F_b$ by §2.2. Appendix B also checks all 3,080 splits. At positive shift (45) remains available for $w\ge0$.

When $\sigma=0$ and $q=0$ we have $x=v=\xi=0$. For $\sigma=0$, $q>0$, there are exactly $q$ low $X$ atoms, all participating. In height order let their masses be $a_i'$ with partial sums $J_i'$ starting at zero. The mass $B_i$ of low $Y$ before each one satisfies $v\le x-J_i'+B_i$ by cutting just after it. Write $\zeta=x-v\ge\xi$ and
$$
 l_i=(J_i'-\zeta)_+-(J_{i-1}'-\zeta)_+.
$$
Then $\sum_i l_i=v$, $0\le l_i\le a_i'$ and $B_i\ge\sum_{j\le i}l_j$. If $l_1>0$ we have $a_1'-l_1=\zeta$. Thus the low-level product sum is at least
$$
 \begin{aligned}
 \Psi_q(v,\xi)
 &=\tfrac12v^2+
 \min_{\substack{l_i\ge0\\\sum l_i=v}}
       \left(\tfrac12\sum_i l_i^2+\xi l_1\right)\\
 &=\begin{cases}
 v^2/g(q-1),&v\le(q-1)\xi,\\
 (v+\xi)^2/g(q)-\xi(v+\xi),&v\ge(q-1)\xi .
 \end{cases}
 \end{aligned}
 \tag{46}
$$
For $q>1$ equalize the last $q-1$ lengths and take $l_1=(v-(q-1)\xi)_+/q$. For $q=1$ take $l_1=v$. The common endpoint at $q=1$ is $v=0$, with zero cost. In all cases $\Psi_q\ge v^2/g(q)$.

### 8.4. The closed relaxation and its boundary

Use $W=\max_{\lambda\ge0}\{2\lambda(2R)-\lambda^2E\}$. In this subsection and the next two, multiply $a,c,u,v,\xi$ by $\lambda$ and reuse the letters for the scaled variables. By (40)–(41) and (46), $\mathcal F$ is bounded by the maximum of
$$
 \begin{aligned}
 l&=a+v+\xi,\qquad l'=c+u-\xi,\\
 Q_*&=a^2/A+c^2/B+u^2/g(p)+P_L+u(v+\xi),\\
 \Phi&=12\lambda-\lambda^2-36+4\min(l,l')-Q_* .
 \end{aligned}
 \tag{47}
$$
Use nonnegative variables with the zero-capacity conventions. With a spare ($\sigma=1$) use $P_L=v^2/g(q)$. Without a spare use (46) for positive $q$, and impose $v=\xi=0$, $P_L=0$ for $q=0$. This relaxation drops other physical constraints on the masses. We need only an upper bound on it.

Indeed $4\min(l,l')\le2(a+c+u+v)$ and $(a+c+u+v)^2\le S Q_*$. Hence $\Phi\le S-(6-\lambda)^2$, also at $S=0$. The objective is negative at $\lambda=0$. On any nonempty superlevel set the negative squares bound $\lambda$ and all active widths against the linear terms. Then $\min(l,l')\le c+u-\xi$ bounds $\xi$. The regions are closed with equal values at their junction, so a maximum exists. Formula (45) holds here under the same sign condition, by using $2(1-w)l+2(1+w)l'$ in place of $4\min(l,l')$ and completing squares.

Suppose a maximum in this relaxation exceeds $F_b$. It must retain all $k$ units by (34). A positive-capacity ordinary side of zero total width can be dropped from the count. A positive $p$ with $u=0$ can also be dropped, as can a positive $q$ with $v=0$ and a spare. Without a spare the first branch of (46), **including** its common boundary, permits replacement of $q$ by $q-1$ with a spare at unchanged cost bound. The charge in (41) decreases by one atom and the pair count decreases by one. Each such reduction contradicts (34). A coordinate with zero capacity from the start simply stays zero. The case $\xi=0$ has already been covered by (45).

### 8.5. Positive shift without a spare

Here $q>0$ and $v>(q-1)\xi$. Set $w_0=v+\xi>q\xi$. The central cost is
$$
 u^2/g(p)+w_0^2/g(q)+(u-\xi)w_0 .
$$
If $u>0$, decrease $u$ and $\xi$ by the same small amount, increasing $v$ to keep $w_0$ fixed. Both arguments of the minimum are unchanged and the cost decreases. This variation is made inside the relaxation. Hence $u=p=0$, $q=t$ at a competitive maximum.

At fixed $w_0$ the slopes of $\Phi$ in $\xi$ on the two active pieces are $w_0$ and $w_0-4$. A nonzero slope prevents an interior maximum with only one active constraint. A flat piece can be followed to equality or a boundary at no loss. The boundaries $\xi=0,w_0/t$ have been covered. At equality,
$$
                  \xi=c-a-w_0,\qquad 0<\xi<w_0/t.
$$
Substituting in (47) gives
$$
 12\lambda-\lambda^2-36+(4-w_0)a-a^2/A+w_0c-c^2/B
                  +4w_0-(1+1/g(t))w_0^2.
$$
Completing squares at an interior maximum forces $\lambda=6$, $a=A(2-w_0/2)$, $c=Bw_0/2$. The remaining expression is
$$
 4A+2H_0w_0-C_0w_0^2,\qquad
 H_0=2-A,\qquad C_0=1+1/g(t)-(A+B)/4 .
 \tag{48}
$$
All balanced entries here are at least one, so $A\ge2$. When $A=2$ one has $C_0\ge2/3$ (Appendix B). For $C_0>0$ the derivative is strictly negative at $w_0>0$. For $C_0=0$ it is negative since $H_0<0$ in that case. For $C_0<0$ strict convexity along the displayed one-variable curve excludes an interior maximum. The remaining strict inequalities persist along a sufficiently short part of that curve. This covers the no-spare case.

### 8.6. Positive shift with a spare

With $p=0$ we have $D_c=A-B+g(t)\ge0$ since $|A-B|\le2\delta_r\le g(t)$. Thus (45) with $w=D_c/M_c$ applies even at positive shift. With $p>0$ we have $u>0$, and $v>0$ if $q>0$. For $q=0$ fix $v=0$ throughout.

The two slopes in $\xi$ are $4-u$ and $-4-u$. As before move along a flat piece to a boundary or the equality of both arguments, since a nonzero slope excludes a maximum in the interior of a single piece. The equality face has $\xi=(c+u-a-v)/2>0$. On it the objective becomes
$$
 12\lambda-\lambda^2-36+2(a+c+u+v)
 -a^2/A-c^2/B-u^2/g(p)-v^2/g(q)-u(c+u-a+v)/2 .
$$
For fixed $u$ the interior choices are
$$
 \lambda=6,\quad a=A(1+u/4),\quad c=B(1-u/4),\quad v=g(q)(1-u/4).
$$
Substitution leaves $A+B+g(q)+2H'u-C'u^2$, with
$$
 C'=\frac1{g(p)}+\frac12-\frac{A+B+g(q)}{16},\qquad
 H'=1+\frac{A-B-g(q)}4>0.
$$
The strict sign follows from $|A-B|\le g(t)$ and $g(t),g(q)<2$. Thus $C'>0$ is necessary. At $C'u=H'$ the face equation gives
$$
 \xi=\frac2{q+1}-\left(1+\frac1p+\frac1{2(q+1)}\right)u .
$$
The complete necessary interior test and its value are
$$
 C'u=H',\qquad 0<u<\frac2{(q+1)(1+1/p)+1/2},
 \qquad \Phi=A+B+g(q)+H'u .
 \tag{49}
$$
The strict upper endpoint here enforces $\xi>0$. Appendix B tests 2,800 choices with $p>0$. Five choices remain, with three distinct parameter lists.

| $k$ | $A$ | $B$ | $(p,q)$ | $\Phi$ | Witness $F_b$ | Multiplicity |
|---:|---:|---:|:---:|---:|---:|---:|
| 7 | $2$ | $7/3$ | $(2,0)$ | $244/47$ | $424/75$ | 2 |
| 7 | $2$ | $8/3$ | $(1,0)$ | $152/29$ | $424/75$ | 1 |
| 9 | $7/3$ | $8/3$ | $(2,0)$ | $796/135$ | $512/81$ | 2 |

Each value is strictly smaller than the physical witness. This completes the sharp upper bound for $8\le b\le191$.

## 9. A finite integer proof for six and seven extra atoms

The first two lower bounds in §2.3 have $W<40$. We prove optimality and (4) here without using §§3.2–8. Appendix A is the full independent verifier. Its linear systems have real unknowns and integer coefficients.

### 9.1. Adjacent orders and compression

Number the atoms within each row from zero in physical order. Let $c_i$ count the atoms in row $i$, and let $p_{ij}$ count the row-$(i+1)$ atoms before atom $j$ of row $i$. Each $p_i$ is a nondecreasing list in $\{0,\ldots,c_{i+1}\}$. The adjacent shuffles determine every descent test between neighboring rows, the energy, and both prefix and suffix minima. In particular, the residual incidence graph is fixed. Any choice of these lists can be realized, by inserting the next row into the existing order according to its prescribed shuffle with the current last row.

Keep only the order relations within a row and between neighboring rows and take their transitive closure. A retained chain in the relaxation uses a consecutive interval of labels, in nondecreasing order, with the stated within-row order and each successive crossing in the prescribed adjacent order. Every such chain is a physical subsequence in every realization by transitivity. Its maximum weight is therefore a lower bound for physical $T$.

There is a realization attaining that lower bound simultaneously for every positive mass vector. Among the currently available minimal atoms in the remaining partial order, repeatedly emit the one of greatest label. Suppose an emitted atom of label $i$ is followed later by an atom $y$ of label $j>i+1$. At the moment the first atom was emitted, trace predecessors of $y$ among the remaining atoms along same-row and neighboring-row relations until reaching a minimal one. Its label is at most $i$ by the emission rule. Along the forward path to $y$ take successive first visits to $i+1,\dots,j-1$. They occur strictly between the emitted atom and $y$ in the output. Thus a nondecreasing subsequence skipping these labels at that step can be enlarged. Every inclusion-maximal subsequence in this realization is a chain in the relaxation. We call its greatest chain weight $T_{\rm adj}$.

If two consecutive atoms of the same row have no atom of either neighboring row between them, merge them by adding masses. Their comparisons to both neighboring rows coincide. A relaxed chain using one can use both, and one using the merged letter expands back to both. Hence $T_{\rm adj}$ and $E$ are unchanged. The atoms have the same prefix and suffix minima and the same residual neighbors, so path and principal-atom tests transfer in both directions. Repeat to obtain a reduced order.

Given a physical maximizer, these operations can only increase its ratio, and the result has a physical realization within the budget. It must therefore attain the same maximum. All the required structural tests depend only on the reduced comparisons and transfer back to the original physical word. This justifies doing variations on the greatest-label-first realization even when the original physical order differs.

### 9.2. Exhaustion of reduced orders and maximal chains

The generator in Appendix A implements the following finite choices.

1. Choose a positive composition of $6+b'$ into six row sizes, $0\le b'\le b$. Run the two budget ranges successively. Once the bound at $b=6$ is known, compressed supports of that size or smaller cannot attain the strictly larger target at $b=7$.
2. For each adjacent shuffle enumerate all nondecreasing lists $p_i$. A gap $j$ between atoms $j,j+1$ of row $i$ is separated from the right exactly when $p_{ij}<p_{i,j+1}$. A gap $j$ of row $i+1$ is separated from the left exactly when $j+1$ occurs in $p_i$. Pass the gaps still needing separation to the next shuffle. All gaps of row 1 need right separation, and none may remain after the last shuffle.
3. Reverse the physical order and replace $i$ by $7-i$. In the reversed comparison the entry for the old next-row index $j$ is the number of old entries strictly greater than $j$, in descending order of $j$. Keep the lexicographically smaller representative, with equality allowed. The quotient, $J$ and membership in shortest paths are invariant. Once all atoms are good the lifted order reverses, as in §8.1, so the principal-atom conclusion also transfers.
4. To compute $J$, begin at the first atom of row 1. From index $u$ take index $p_{iu}$ if it exists, otherwise descend to zero and count a descent. This chooses the earliest possible next lifted rank in an infinite repetition of the physical order. Induction on rows proves minimality, since the earliest available copy after a given rank is nondecreasing in that rank. Skip $J\ge3$ because $R\le5$ and $E\ge J$ give $R^2/E\le25/3<29/3$. Skip words with no inverted pair, which have zero energy.
5. Generate inclusion-maximal chains by their last letter. Within a row they continue horizontally to the next atom, or cross from position $l$ to the first available next-row index $j=p_{il}$ when that index exists. Only the last $l$ with this same entry can cross in a maximal chain, as an omitted same-row letter could otherwise be inserted. A chain starts at the first atom of a row if no preceding-row atom lies before it, and it can end at a last atom if no following-row atom lies after it. The first and last rows have the corresponding free endpoints. These are precisely the maximal chains. We store their sets of atoms as bit masks.

### 9.3. Linear necessary conditions

Write $m_x>0$ for the masses with a common row sum $s>0$. In this homogeneous formulation write $D_P=6s-M_P$ for the mass outside a maximal chain $P$ of weight $M_P$, $R=\min_P D_P$ and $E$ for the sum of inverted products. The quotient is unchanged by row normalization. Let $d_x$ be the physical cost at an atom, the sum of its inverted neighbors' masses, and let $O_P$ be the zero-one vector of the complement of $P$.

At a positive-support maximum put $\rho=2E/R$. There are multipliers satisfying
$$
 q_P\ge0,\qquad \sum_P q_P=\rho,\qquad
 q_P>0\ \Longrightarrow\ D_P=R,
 \qquad d_x-\sum_P q_P O_P(x)=\gamma_i\quad(x\text{ in row }i).
 \tag{50}
$$
For a proof take the projections of $d-\rho O_P$ for the minimizing complements onto row-sum-zero directions. If zero is outside their convex hull, a common strictly negative direction improves $R^2/E$, since the derivative of $R$ is the least of the active complement derivatives. This contradicts maximality. More explicitly, in direction $v$ the sign of the derivative is the sign of
$$
 \min_{P:D_P=R}\big(\rho O_P-d\big)\cdot v .
$$
A convex combination of the projections giving zero proves (50). Multiplying by masses and summing yields
$$
 s\sum_i\gamma_i=2E-\rho R=0 .
$$
Conversely, with nonnegative multipliers supported on the least complements, the row equations and $\sum_i\gamma_i=0$ force $(\sum_Pq_P)R=2E$. This is how the code eliminates the nonlinear definition of $\rho$.

For a target $C=A/D$ in lowest terms, use the linear inequalities
$$
             2D D_P-A\sum_Q q_Q\ge0\qquad\text{for every }P.
 \tag{51}
$$
At (50) these are equivalent to $R^2/E\ge C$. Use strict inequalities to test a strict improvement. Because all equations and the left sides are homogeneous in the masses and multipliers, positive masses and any strict inequalities can simultaneously be scaled to have lower bound one. The non-strict inequalities retain lower bound zero. This replacement is exact for arbitrary real solutions.

### 9.4. Real feasibility with checked integer certificates

First relax the implication in (50). If a feasible solution has $q_P>0$ and $D_P>\min_Q D_Q$, take both branches
$$
             q_P=0\qquad\text{or}\qquad D_P\le D_Q
                       \quad\text{for all }Q .
 \tag{52}
$$
All solutions to (50) are covered, including ties, and that same $P$ can never violate the implication again on the branch. This recursion has finite depth.

For the linear system write $\mathsf A y=0$, $\mathsf B y\ge h$, with $y$ the vector of masses followed by multipliers. The initial rows of $\mathsf B$ form the identity. Equal row totals, within-row differences in (50) and the zero sum of the six representative equations form the initial equalities. Integer elimination in the function **lp** reduces vectors modulo the equalities by multiplying by an absolute pivot, subtracting an integer multiple of the pivot row and dividing out a common positive divisor. The pivot rows span the equality rows by induction. Reduction to zero certifies membership in that span.

The tableau searches for nonnegative slacks of $\mathsf B y-h$ after equality elimination. Each returned result is independently checked against the current input matrices. For a feasible return, clearing denominators gives a positive integer $d$ and an integer vector $y$ with $\mathsf A y=0$, $\mathsf B y\ge d h$. For an infeasible return a tableau row with negative constant and no positive free coefficient supplies nonnegative integer coefficients $z$. The verifier recomputes
$$
 z^{\mathsf T}h>0,\qquad
 z^{\mathsf T}\mathsf B\in\operatorname{rowspan}(\mathsf A)
 \tag{53}
$$
from the input rows. These checks imply $0=z^{\mathsf T}\mathsf B y\ge z^{\mathsf T}h>0$ for any putative solution. The valid conclusions rely only on these checks, the completed traversal and the coverage of (52). Pivot choices affect the amount of work.

In the strict run any feasible solution respecting the implication would fail an assertion. In the weak run such a solution is tested by direct integer products for equality. The code then enumerates all paths, verifies the minimum is one, checks coverage of every row atom by one-descent paths, and computes the prefix minima to test incident residuals. The local variable named **bad** at the end of the verifier marks atoms incident to a residual inversion. The earlier path test already establishes that all atoms are good. Consequently the virtual terminal adds no inversion. An unmarked atom in each row proves the principal condition.

One feasible weak solution on a branch suffices for the structural test, because the three conclusions depend only on the positive-support comparisons. Strict improvement on any branch is tested separately by the complete strict run. This reasoning makes no assumption about uniqueness of the feasible masses.

### 9.5. Reproduction and scope of the counts

The following are the counts for Appendix A. The second column of results adds the reduced supports of size 13 after the first bound has been established.

| Quantity | $0\le b'\le6$, target $29/3$ | $b'=7$, target $39/4$ |
|:---|---:|---:|
| Reduced orders tested | 45,167 | 81,181 |
| Maximal chains | 360,938 | 804,620 |
| Strict linear systems | 48,767 | 88,119 |
| Strict infeasibility leaves | 46,967 | 84,650 |
| Strict improvements | 0 | 0 |
| Weak linear systems | 48,769 | 88,115 |
| Weak infeasibility leaves | 46,961 | 84,645 |
| Weak feasible leaves | 7 | 3 |

The feasible leaves have distinct reduced comparison data within each budget. The two runs cover 126,348 orders and 1,165,558 chains per pass. Every feasible weak order passes all three structural checks. A global improvement would be attained by §1.3 and after compression would yield a strict solution of (50)–(51). A physical maximizer violating (4) would yield a weak order violating the structural checks. Thus neither is possible. Together with §2.3 this finishes the proof of Theorem 1.

An earlier calculation reported 48,455 and 87,327 strict linear systems, with 46,811 and 84,254 infeasibility leaves. Its total numbers of orders and maximal chains agree. The internal branch counts can differ with the feasible point and the violated implication chosen. The earlier solver was unavailable for a line-by-line comparison. Reproduction of those particular branch counts remains **HOLD**. The independent proof above uses the traversal and integer checks in Appendix A.

## 10. Relation to the previous range and verification scope

### 10.1. The junction at 192 extra atoms

The structural theorem of [S] and the optimization theorem of [C] already cover six rows for $b\ge192$. In that range $r\ge19$ and the extra-letter condition $\min(h,4-h)>r(r+2)$ in [C] cannot hold. Thus their formula continues (2)–(3), with the even-$k$ case unchanged. The present note proves the finite interval $6\le b\le191$ independently of that structural threshold. Combining the two results gives the six-row statement for all $b\ge6$. There is no assertion here about other row counts, sharpness of a structural threshold below six extra atoms, or prescribed row-by-row budgets.

For comparison, [S] uses $W_0=91/2$ at six rows. At $b=192$ the construction gives $36+G_5(96)=4778/105>91/2$, whereas at $b=190,191$ it gives $103512/2275=91/2-1/4550$. At six rows, [S, (V19)] excludes deficiency for $W'>136/3$ even with six nonsingleton rows. The earlier auxiliary ratio there uses the fixed family in [S, (V5)]. The two-atom return in [S, (A4)] obtains $Z_*>6$ from $W>45$. For the zero-descent comparison in [S, §12.1] write $s=(48/W_0-1)(6+t)/2$. The discriminant in $t$ of
$$
 W_0\big(1+s^2+(t-2s)^2/6\big)-(6+t)^2
$$
is $828W_0-17664-29W_0^2/3$. At the witness values $W_0=36+F_b$ it is $11200/87723$ for $b=172$ and $-823297291040/4867538822523$ for $b=174$. Appendix B verifies these comparisons. They are included to explain the change of proof. No step of §§3–9 requires this discriminant test.

### 10.2. What is reproduced

Appendix A proves the two smallest upper bounds and their structural assertions. Appendix B checks the physical lower bounds, all the stated finite allocation comparisons and the older threshold figures. Appendix C verifies the scalar packing comparisons. These are finite arithmetic parts of the proof. The variational arguments, passage estimates, support limits, combinatorial coverage and boundary reductions are proved in the text.

A separate calculation for $10\le b\le15$ reported 896 auxiliary quadratics with least margin $49/400$. The coefficients, indexing set and intervals for that calculation were unavailable for reproduction. Its status is **HOLD** and it plays no role in this proof. Section 6 uses switch probabilities for these budgets.

### 10.3. References and edition correspondence

The citations below use the audited English editions. For a public counterpart, the matching key is the full title together with the indicated mathematical statements. The SHA-256 digests identify the audited sources. Any separately edited public copy requires its own identifier and a check of the cited statements. Public-copy byte identity and publication status are unverified here.

* **[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Manuscript dated 24 December 2026, audited edition of 25 December 2026. The relevant counterparts are the structural theorem in §1, the physical variations in §3, the covering argument (V11), the passage and packing arguments in §§6 and 11, and the return to the physical maximum in §14. Sections 5–7 of the present note change the retained family, the deficiency argument and the last return estimate. Audited source, 90,706 bytes and 1,195 LF. SHA-256
~~~text
9ac5ce81fb7b0ac6e7d811cd334d312a992e6f13a5868bfac45876926861d0a9
~~~

* **[G]** *Sharp ordered trimming at every finite atom budget and a six-variable reduction for prescribed label sizes*. Audited edition of 24 December 2026. The relevant counterparts are the conventions and formulas of §1, the constructions of §2, the lift of §3 and (G11) in §4.1. The dimension hypotheses of its main theorems are retained. Audited source, 112,643 bytes and 1,462 LF. SHA-256
~~~text
a035a29a664d4454727a618f675cdff1b81184312154ff2a12f409461d988981
~~~

* **[C]** *Central optimization and exact ordered trimming under a total atom budget*. Audited edition of 25 December 2026. The relevant counterparts are the six-row entry in §1, the constructions and integer choices in §§2–3, the central inequalities (C1)–(C8) in §§4–5 and 8, and the nearest-boundary comparison in §7. The comparisons particular to the present smaller budgets are in §§7–8 above. Audited source, 54,010 bytes and 780 LF. SHA-256
~~~text
0b36a27d3176140fd887c11aecd1b8d016f003c605e20a14dc555baf97330d61
~~~

The publication dependencies for the continuation to $b\ge192$ in §10.1 are [S, §1] for the large-budget structure and [C, §1] for its sharp value. The audited [C, §10] identifies the same editions of [S] and [G], and [S, §16] identifies the same [G]. The finite interval of Theorem 1 can be checked from this note alone.

**Local publication candidates.** An independent comparison of the two local files below with the audited editions found no changes to the mathematics. The contents and availability of any externally distributed copies remain unverified.

* **[S]** `05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md` (SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`) differs from the audited edition only in replacing four occurrences of the verification machine's name with a generic description.
* **[C]** `05-central-optimization-closed-form-large-atomic-budgets-english-public-2026-12-25.md` (SHA-256 `bb4fe772774145436b30c398798d766055698181710465a15b75264566214a6b`) changes only the reference to [S] in §10. It identifies the [S] publication candidate alongside the audited source.

## Appendix A. Complete integer verifier for the two smallest budgets

Each of the three Python blocks is a separate standalone program. Use Python 3.13 with assertions enabled and only the standard library. For example, supply one block on standard input to `python3 -I -B -S`. Each digest covers the UTF-8 code between the fences, including the final LF and excluding both fences. All three blocks reproduce the programs used in the independent mathematical checks.

In Appendix A the printed group identifiers 6 and 7 refer to the largest excess in each run. The flag 0 is the weak pass and 1 the strict pass. The counters **graphs**, **paths**, **lp**, **no** and **eq** give the orders, chains, linear systems, rejection leaves and feasible leaves of §9.5. An absent counter is zero. For each feasible leaf the program prints the row counts, shuffle data and a positive integer mass vector in row order with the common divisor removed. The test uses only integer arithmetic.

Source length 5,544 bytes, 135 LF. SHA-256 `11b92c6015bd642d2c92ebb7ec94f37f6c89ef7881f15060b6c792c9b69d1d28`.

~~~python
from itertools import combinations, combinations_with_replacement as cwr, product
from math import gcd,lcm
from functools import cache
from collections import Counter

@cache
def pairs(a,b,gaps):
    return [(p,tuple(j for j in range(b-1) if j+1 not in p))
            for p in cwr(range(b+1),a) if all(p[j]<p[j+1] for j in gaps)]
def gen(c,gaps):
    if len(c)==1:
        if not gaps: yield ()
        return
    for p,g in pairs(c[0],c[1],gaps):
        for e in gen(c[1:],g): yield (p,)+e
def graphs(b):
    for t in combinations(range(1,6+b),5):
        c=tuple(v-u for u,v in zip((0,)+t,t+(6+b,)))
        if c>c[::-1]: continue
        for p in gen(c,tuple(range(c[0]-1))):
            rev=tuple(tuple(sum(x>j for x in a) for j in reversed(range(d)))
                      for a,d in zip(p[::-1],c[:0:-1]))
            if (c,p)>(c[::-1],rev): continue
            J=u=0
            for a,d in zip(p,c[1:]):
                u=a[u]
                if u==d: J+=1; u=0
            if J>2: continue
            s=0; ends=[]; paths=[]; edges=[]
            for i,d in enumerate(c):
                L=[0] if not i or p[i-1][0] else []
                for j in range(d):
                    if i:
                        for k,l in enumerate(p[i-1]):
                            if l==j and (k+1==c[i-1] or p[i-1][k+1]>j):
                                L=L+ends[s-c[i-1]+k]
                    L=[y+(1<<(s+j)) for y in L]; ends.append(L)
                    if i<5: edges.extend((s+j,s+d+h) for h in range(p[i][j]))
                if i==5 or p[i][-1]==c[i+1]: paths.extend(L)
                s+=d
            if edges: yield c,p,edges,paths
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def sub(x,y): return [a-b for a,b in zip(x,y)]
def norm(x):
    g=gcd(*x)
    return [a//g for a in x] if g>1 else x
def lp(E,B,h):
    n=len(E[0]); free=list(range(n)); piv=[]
    def reduce(v):
        for j,w in piv:
            if v[j]:
                a,b=abs(w[j]),v[j] if w[j]>0 else -v[j]
                v=norm([a*x-b*y for x,y in zip(v,w)])
        return v
    for v in E:
        w=reduce(v+[0])
        if any(w):
            j=min((j for j in free if w[j]),key=lambda j:abs(w[j])!=1)
            free.remove(j); piv.append((j,w))
    base=[i for i in range(len(B)) if i not in free]
    T=[]
    for i in base:
        v=reduce(B[i]+[1])
        T.append([v[-1],dot(v[:-1],h)-v[-1]*h[i]]+[v[j] for j in free])
    while True:
        j=min((j for j,t in enumerate(T) if t[1]<0),key=base.__getitem__,default=None)
        if j is None:
            d=lcm(*(t[0] for t in T)); sol=[d*x for x in h]
            for i,t in zip(base,T): sol[i]+=d//t[0]*t[1]
            y=sol[:n]
            assert all(dot(v,y)==0 for v in E)
            assert all(dot(v,y)==z>=d*a for v,z,a in zip(B,sol,h))
            return y
        t=T[j]
        k=min((k for k in range(len(free)) if t[k+2]>0),key=free.__getitem__,default=None)
        if k is None:
            coeff=[t[0]]+[-a for a in t[2:]]
            ids=[base[j]]+free
            assert min(coeff)>=0 and dot(coeff,[h[i] for i in ids])>0
            v=[dot(coeff,col) for col in zip(*(B[i] for i in ids))]
            assert not any(reduce(v+[0]))
            return None
        i=k+2; a=t[i]; u=[-v for v in t]; u[i]=t[0]; u[0]=a; T[j]=u
        for l,w in enumerate(T):
            if l!=j and w[i]:
                b=w[i]; w[i]=0
                T[l]=norm([a*w[0]]+[a*z+b*y for z,y in zip(w[1:],u[1:])])
        base[j],free[k]=free[k],base[j]

def check(c,p,edges,paths,A,D,strict,C):
    m=sum(c); r=len(paths); n=m+r
    I=[[int(i==j) for j in range(n)] for i in range(n)]
    O=[[1-(y>>j&1) for j in range(m)] for y in paths]
    G=[[0]*m+[-x for x in z] for z in zip(*O)]
    for i,j in edges: G[i][j]=G[j][i]=1
    E=[]; reps=[]; s=0
    for a in c:
        if s: E.append([1]*c[0]+[0]*(s-c[0])+[-1]*a+[0]*(n-s-a))
        reps.append(G[s]); E.extend(sub(G[j],G[s]) for j in range(s+1,s+a)); s+=a
    E.append(list(map(sum,zip(*reps))))
    B=I+[[2*D*x for x in v]+[-A]*r for v in O]
    def visit(E,B,h):
        C['lp']+=1; y=lp(E,B,h)
        if y is None: C['no']+=1; return
        R=[dot(v,y) for v in O]; low=min(R)
        for j,z in enumerate(y[m:]):
            if z and R[j]!=low:
                visit(E+[I[m+j]],B,h)
                visit(E,B+[sub(v,O[j])+[0]*r for v in O],h+[0]*r)
                return
        cost=sum(y[i]*y[j] for i,j in edges)
        assert not strict and D*low**2==A*cost>0
        C['eq']+=1
        def f(x): return sum(v<a[u] for a,u,v in zip(p,x,x[1:]))
        paths1=[x for x in product(*map(range,c)) if f(x)==1]
        assert all({x[i] for x in paths1}==set(range(c[i])) for i in range(6))
        assert not any(f(x)==0 for x in product(*map(range,c)))
        F=[[min(f(x+(j,)) for x in product(*map(range,c[:i]))) for j in range(a)]
           for i,a in enumerate(c)]
        bad=[set() for _ in c]
        for i,a in enumerate(p):
            for j,t in enumerate(a):
                for l in range(c[i+1]):
                    if (l<t)+F[i][j]-F[i+1][l]: bad[i].add(j); bad[i+1].add(l)
        assert all(len(v)<a for v,a in zip(bad,c))
        print(c,p,[z//gcd(*y[:m]) for z in y[:m]],flush=True)
    visit(E,B,[1]*m+[0]*r+[strict]*r)
for strict in [0,1]:
    for lo,hi,A,D in [(0,6,29,3),(7,7,39,4)]:
        C=Counter()
        for b in range(lo,hi+1):
            for c,p,e,v in graphs(b):
                C['graphs']+=1; C['paths']+=len(v)
                check(c,p,e,v,A,D,strict,C)
        print(hi,strict,C,flush=True)
~~~

## Appendix B. Witnesses, allocations and central comparisons

The function **lower** searches all balanced vectors and their central splits to find a witness for each excess budget. It checks the positive masses, length, individual row sums, physical retained weight and energy. In **compare**, the two strict capacity margins per odd count implement (34), the displacement checks implement (44), and the one-removal checks implement (39). The split and stationary tests use (45), (48) and (49). The variable **T** inside these functions can denote the vector of five counts. The returned physical retention is computed separately by **verify**. The final interpolation in **old** checks only the historical comparison of §10.1.

| Quantity checked | Count | Result |
|:---|---:|:---|
| Physical witnesses | 186 | 19,345 atoms in total |
| Missing-unit and transfer comparisons | 92 | Minimum margin $16/75075$ |
| Distinct count pairs in (39) | 82 | Minimum margin $213/65975$ |
| Ordered balanced vectors for odd $k\ge5$ | 280 | Both offsets tested |
| Displacements | 560 | Minimum margin $21646391/157377000$ |
| Ordinary central splits | 3,080 | Minimum excess loss zero |
| Spare cases with $p>0$ | 2,800 | Five interior candidates, all below target |

Source length 4,404 bytes, 143 LF. SHA-256 `82e53c859853bb481da77cba912ad2e2b894d54fb5c81f22e6908ffdba96bedf`.

~~~python
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
from collections import Counter
def g(x):return Q(2*x,x+1)
def incr(r):return g(r+1)-g(r)
def G(k):
 r,h=divmod(k,5)
 return 5*g(r)+h*incr(r)
def F(b):
 k=b//2;r,h=divmod(k,5)
 L=G(k)
 if k%2==0 or b==7:return L
 if h==0:v,c=Q(2,r+1),2*(r-1)
 elif r%2:v,c=incr(r),Q(2*(r+1)**2,r+2)
 elif min(h-1,5-h)>=r:v,c=incr(r),2*r
 else:v,c=incr(r),Q(2*r*r,r+1)
 return L-v*v/(L+c)
def tuples(k):
 r,h=divmod(k,5)
 for hi in combinations(range(5),h):
  yield tuple(r+(i in hi) for i in range(5))
def data(T,p):
 a,b,t,c,d=T
 A=g(a)+g(b);B=g(c)+g(d)
 q=t-p;L=A+B+g(t)
 D=A-B+Q(2*(q-p),t+1);M=L+Q(8*p*q,t+1)
 return A,B,q,L,D,M
def word(T,p,spare=False):
 A,B,q,L,D,M=data(T,p)
 t=p+q
 w=Q(0) if spare else D/M
 d=[g(T[i])*(1-w if i<2 else 1+w)/6 for i in range(5)]
 u=Q(2*p,6*(1+t))*(1+(2*q+1)*w)
 v=Q(2*q,6*(1+t))*(1-(2*p+1)*w)
 d[2]=u+v
 extra=(B-A-g(t))/12 if spare else Q(0)
 assert not spare or (p==0 and extra>0)
 main=[1-d[i-1]*(i>=1)-(d[i] if i<5 else 0)-extra*(i==2) for i in range(6)]
 assert all(x>0 for x in main)
 def pairs(i,m,xx):
  if not m:assert xx==0;return []
  assert xx>0
  return [(i+1,xx/m),(i,xx/m)]*m
 H=[];Lw=([(3,extra)] if spare else [])+pairs(3,q,v)
 for i in range(6):
  dest=H if i<3 else Lw
  dest.append((i+1,main[i]))
  if i in (0,1,3,4):dest.extend(pairs(i+1,T[i],d[i]))
 H.extend(pairs(3,p,u))
 return Lw+H
def verify(word,target):
 M=lcm(*(x.denominator for _,x in word));n=len(word)
 wt=[int(x*M) for _,x in word];ids=[i for i,_ in word]
 assert min(wt)>0 and all(sum(w for w,i in zip(wt,ids) if i==a)==M for a in range(1,7))
 ends=[0]*7;cum=[0]*8;E=0
 for i,z in zip(ids,wt):
  E+=z*cum[i+1];cum[i]+=z
  ends[i]=max(ends[:i+1])+z
 T=max(ends)
 assert E>0 and Q(4*(6*M-T)**2,E)==36+target
 return Q(T,M),Q(E,M*M),M
def lower():
 ct=Counter();prev=0
 for b in range(6,192):
  k=b//2
  v=F(b)
  assert v>=prev;prev=v
  assert b!=7 or F(b)==3
  sols=[]
  for T in tuples(k):
   for p in range(T[2]+1):
    A,B,q,L,D,M=data(T,p)
    if L-D*D/M==v:sols.append((T,p,False))
    if b%2 and p==0 and B>A+g(q):
     assert b==7
     sols.append((T,p,True))
  assert sols
  z=word(*sols[0])
  t,E,M=verify(z,v)
  assert len(z)==6+2*k+(b==7)
  assert E==1+v/36 and t==3-v/12
  ct['count']+=1;ct['length']+=len(z)
  if b<=21 or b in (172,174,190,191):print(b,str(v),str((36+v)/4),str(t),str(E))
 print(ct)
def compare():
 gap=[];offs=[];one=[];splits=[];pos=[];hits=[];H0=[]
 for k in range(5,96,2):
  r,h=divmod(k,5);L=G(k);loss=L-F(2*k+1)
  assert 0<loss<=Q(1,5) and F(2*k+1)==F(2*k)
  gap.append((L-G(k-1)-loss,k,'missing'))
  gap.append(((Q(2,3) if k==5 else incr(r)-incr(r+1))-loss,k,'transfer'))
  for t in sorted(set(T[2] for T in tuples(k))):
   one.append((min(g(t)-g(t-1),(2-g(t))**2/(1+g(t)))-loss,k,t))
  for T in tuples(k):
   for delta in (1,2):
    A=sum(map(g,T[:2+delta]))
    s=Q(1,10)
    off=2*s*(12*(delta-Q(8,11))-(2*A-L))-s*s*(L+4*delta*delta)
    offs.append((off-loss,k,T,delta))
   t=T[2]
   for p in range(t+1):
    A,B,q,l,D,M=data(T,p)
    assert L==l and abs(A-B)<=g(t) and abs(D)<=M
    splits.append((D*D/M-loss,k,T,p))
    if not p:
     C0=1+1/g(t)-(A+B)/4
     H0.append((A,C0,k,T))
     assert A>=2 and (A!=2 or C0>=Q(2,3)) and D>=0
     continue
    pos.append((k,T,p))
    H=1+(A-B-g(q))/4
    C=1/g(p)+Q(1,2)-(A+B+g(q))/16
    U=2/((q+1)*(1+Q(1,p))+Q(1,2))
    assert H>0
    if H<C*U:
     u=H/C
     a=A*(1+u/4);c=B*(1-u/4);v=g(q)*(1-u/4)
     xi=(c+u-a-v)/2
     assert xi>0 and xi==Q(2,q+1)-(1+Q(1,p)+Q(1,2*(q+1)))*u
     J=a*a/A+c*c/B+u*u/g(p)+(v*v/g(q) if q else 0)+u*(v+xi)
     z=A+B+g(q)+H*u
     assert 4*(a+v+xi)-J==z<L-loss
     hits.append((k,A,B,p,q,z,L-loss))
 print('gap',len(gap),min(gap),'disp',len(offs),min(offs),'missing-one',len(one),min(one))
 print('C5',len(splits),min(splits),len(H0),min(H0),'spare',len(pos),'hits',len(hits),Counter(hits))
 assert min(one)[0]==Q(213,65975) and min(offs)[0]==Q(21646391,157377000)
 assert min(gap)[0]>0 and min(splits)[0]==0
def old():
 for b in [172,174,190,191]:
  W=36+F(b)
  disc=828*W-17664-Q(29,3)*W*W
  # recompute by interpolation D=0,1,-1
  def poly(t):
   s=(48/W-1)*(6+t)/2
   return W*(1+s*s+(t-2*s)**2/6)-(6+t)**2
  a=(poly(1)+poly(-1))/2-poly(0)
  d=(poly(1)-poly(-1))/2
  assert d*d-4*a*poly(0)==disc
  print('discriminant',b,str(W),str(disc),str(Q(91,2)-W))
lower()
compare()
old()
~~~

## Appendix C. Rational comparison of the packing branches

The loop variable **k** denotes the winding index $j$ of (16)–(17). For each budget interval use the largest budget in (15) and the smallest witness bound in (9). On each closed branch the function **quad** evaluates both endpoints and the vertex whenever it is an interior minimum. A fourth evaluation checks the recovered quadratic. The formulas in §4 establish the degree bound. The two assertions on the minima are the margins of §4.3.

Source length 984 bytes, 29 LF. SHA-256 `caf8c46f29fd49ca252f4e1c6bd452e9d91c41e96f0a3e014c680b53fb088c7f`.

~~~python

from fractions import Fraction as Q
def quad(fn,x,y):
 a=(fn(1)+fn(-1))/2-fn(0); b=(fn(1)-fn(-1))/2
 assert fn(Q(3,2))==Q(9,4)*a+Q(3,2)*b+fn(0)
 X=[x,y]
 if a>0 and x<(-b/(2*a))<y:X.append(-b/(2*a))
 return min((fn(t),t) for t in X)
def pack(B,W,Tm):
 assert Tm<2 and 2*(6-Tm)**2<W
 # T=1..max, k=1..5; use minimum k then largest # of ones
 allvals=[]
 for k in range(1,6):
  left=Q(1);right=min(Tm,Q(6,k))
  top=Q(4,5-k) if k<5 else Q(10)
  for tag,lo,hi in [('affine',left,min(right,top)),('quadr',max(left,top),right)]:
   if lo>hi:continue
   def fn(T):
    s=T-1
    cost=Q(5,2)-s+(k-Q(5,2))*s*s if tag=='affine' else k-1+(6-k*T)**2/Q(10)
    return cost+Q(15,6+B)*(2-T)**2-4*(6-T)**2/W
   v,t=quad(fn,lo,hi);allvals.append((v,t,k,tag))
   assert v>0
 print(B, min(allvals), [str(v) for v,t,k,tag in allvals])
 return min(allvals)[0]
assert pack(11,Q(40),Q(153,100))==Q(104009,1700000)
assert pack(19,Q(124,3),Q(73,50))==Q(2498,19375)
W=Q(128,3)
assert 16*W/(W-24)**2==Q(96,49)
~~~

---

**Research in progress.** The corrected mathematics and the independent integer proof have received written and exact arithmetic checks. The English draft passed an independent full-text mathematical audit. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.
