# A structural reduction for ordered trimming with a finite atom budget in small dimensions

**Extension 5. English research manuscript. Work in progress, 24 December 2026.**

**Verification status.** The corrected mathematical arguments have undergone independent written review and exact finite checks on the local verification machine. The two-atom argument in §14 has also passed a separate independent mathematical review. The complete English text assembled here has passed an independent full-text mathematical audit. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

For independent finitely supported laws on the line, we compare the mass lost under ordered closed cuts with the sum of strict inversion probabilities between successive labels. We prove that, in the ranges below, every physical maximizer has minimum path descent count one. Every positive atom belongs to a shortest path, and each row has an atom free of residual inversions. The proof optimizes an auxiliary ratio with fixed lifted positions and a fixed family of admissible subsequences. It controls all maximizers of that auxiliary problem, including points on its proper faces. A separate argument transfers the conclusion to the original masses when precisely one atom disappears. In five and six dimensions, passage to intervals and estimates on the original conditional costs rule out a path with no descent. We stop at the structural reduction.

## 1. Statement and conventions

Let $n\ge5$ and $b\ge0$ be integers. For $1\le i\le n$ let $P_i$ be a finitely supported probability law on the real line, and take independent $X_i\sim P_i$. A row means one label $i$. Merge atoms at a common position within a row and discard zero masses. A position shared by different labels costs one atom for each label using it. The total number of positive labelled atoms is at most $n+b$.

For $-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$ use closed intervals, intersected with the real line. Put
$$
 E=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\qquad
 T=\max_c\sum_{i=1}^n P_i([c_{i-1},c_i]),\qquad R=n-T.
$$
A repeated finite cut can retain a singleton. An empty block still enforces the order between earlier and later retained blocks. Ties have zero cost. The sum has no edge from $n$ to $1$. Write
$$
 C_{n,n+b}=\sup_{E>0}\frac{R^2}{E},\qquad W=4C_{n,n+b},\qquad N=n-1.
$$
Thus $N$ in this paper counts adjacent comparisons. At a physical maximizer $W=4R^2/E$.

Order the atoms by physical position, breaking ties by increasing label. Identify these ranks with distinct points of $(0,1)$ in the same order. A path selects one positive atom from each row, in label order. Its descent count is the number of consecutive choices that decrease in physical rank. Denote the minimum by $J$. An atom is **good** if some path of count $J$ contains it. If $F_i(x)$ is the minimum number of descents up to the atom $x$ of row $i$, its lifted height is $H_i(x)=F_i(x)+x$. Add virtual unit atoms of heights $0,J+1$ at the two ends. A **principal atom** has no inverted pair in height with any positive atom of either adjacent row, including the virtual rows.

**Structural theorem.** In each of the following ranges a positive-energy maximum is attained. For **every** physical maximizer,
$$
 \boxed{J=1,\qquad \text{every positive atom is good},\qquad
        \text{each row contains a principal atom}.}
$$

| Number of rows | Sufficient excess budget |
|---:|---:|
| $5$ | $b\ge9593$ |
| $6$ | $b\ge192$ |
| $7$ | $b\ge19$ |
| $n\ge8$ | $b\ge6$ |

The thresholds are sufficient. Their optimality is open here. The conclusion concerns a total budget and the physical maximum over that budget. The argument uses no sharp-value formula for that maximum.

**Proof plan.** Section 2 constructs lower bounds without any structural assumption. Section 3 gives the physical variations. Sections 4–9 prove the structural conclusion for every auxiliary maximizer, conditional on $J=1$ for the physical input. Sections 10–13 exclude all other descent counts using physical estimates alone. Section 14 transfers the result back to every physical maximizer. Section 15 records why a stronger proposed lower bound must be withdrawn and gives checks on the conventions. Section 16 lists the finite checks and the reference versions. The labels (V1)–(V23) identify the successive estimates.

### 1.1. Finite words and attainment

A retained set for a closed cut is a subsequence with nondecreasing labels. Conversely, given such a subsequence, put each internal cut at the greatest selected physical position among labels up to its index, with value $-\infty$ if none has been selected. This retains the entire subsequence. Thus $T$ is its maximum possible weight. The tie convention preserves every strict adjacent comparison, so $E$ is the sum of products of masses over inverted adjacent-label pairs in the word. Distinct ranks preserve these two statistics. In particular $E=0$ if and only if $R=0$, since every row has positive total mass. Consecutive subdivision of a letter of one label preserves both statistics.

Here is the compactness argument, applicable also at the small dimensions in this paper. Fix a word of length $s$ containing every label. Temporarily allow nonnegative masses with a common positive row sum. Let $D_w$ be the minimum mass outside a nondecreasing subsequence and $Q_w$ the sum of the inverted products. Scaling the masses preserves $D_w^2/Q_w$. For a positive-energy word scale to $D_w=1$. Truncate every coordinate at one. Each complement of a nondecreasing subsequence still has mass at least one, since either some truncated coordinate in it alone supplies one or its mass is unchanged.

Let $m'$ be the largest row sum after truncation. In each row restore mass towards its pre-truncation vector until the row sum is $m'$. This is possible because the original common sum was at least $m'$. The result satisfies $D_w\ge1$ and its $Q_w$ is no larger than before truncation. The restored coordinates may exceed one, but each is at most $m'\le s$. The set given by equal row sums at most $s$, nonnegative coordinates and all complement inequalities is compact. On this set the common sum is positive and $Q_w>0$. Its minimum, when the set is nonempty, has $D_w=1$ by scaling. There are finitely many words of length at most $n+b$, and a decreasing word gives a positive-energy example. Renormalize a minimizing word to probability rows and delete zero coordinates. This proves attainment. Subsequent physical variations use only this actual positive support.

## 2. Independent lower bounds

For integers $t\ge0$ put $g(t)=2t/(t+1)$. For $p\ge1$ and $k=pr+s$ with $0\le s<p$ put
$$
 G_p(k)=(p-s)g(r)+s g(r+1).
$$
This is the maximum of $\sum_{i=1}^p g(t_i)$ over nonnegative integers with $\sum_i t_i\le k$. Indeed, the increments $2/((t+1)(t+2))$ are positive and strictly decreasing. Balancing any two entries differing by at least two strictly improves the sum. For zero comparisons put $G_0(k)=0$.

### 2.1. The construction used in the return argument

For odd $n\ge5$ with $b\ge1$ and even $n\ge6$ with $b\ge0$ we have
$$
 \boxed{W\ge n^2+G_N(K),\qquad
 K=\begin{cases}
 \lfloor(b-1)/2\rfloor & n\text{ odd},\\
 2\lfloor b/4\rfloor & n\text{ even}.
 \end{cases}}
 \tag{A3}
$$

Choose a balanced allocation of $K$ cells, one count $t_i$ for each of the $N$ comparisons. Set $d_0=d_n=0$ and $d_i=g(t_i)/n$. In an expanded word place a main atom at each label $i$ in increasing order, of mass
$$
 a_i=1-d_{i-1}-d_i>0.
$$
Between main atoms $i$ and $i+1$ put the contact
$$
 \big((i+1)_{d_i/t_i},\,i_{d_i/t_i}\big)^{t_i}
$$
when $t_i>0$. A subscript denotes mass. When $t_i=0$ the contact is empty and its cost is zero. More generally the same recipe works for any positive widths on the occupied contacts that leave the main masses positive.

In each pair of a contact at least one letter must be lost. Taking all the letters of just one label in that contact attains the bound simultaneously in all contacts. All letters from successive blocks are compatible across their common boundary. The cost of a nonempty contact is
$$
 \frac{t_i(t_i+1)}2\left(\frac{d_i}{t_i}\right)^2
 =\frac{d_i^2}{g(t_i)}.
$$
Thus for the chosen widths the expanded word has maximum retained mass $L_{\rm exp}=n-G_N(K)/n$ and energy $G_N(K)/n^2$.

**Odd number of rows.** Write $n=2m+1$. The optimal retained masses strictly before and strictly after the central main atom are
$$
 P=m-\sum_{i=1}^{m-1}d_i,\qquad
 Q=m-\sum_{i=m+2}^{2m}d_i.
$$
The two possible widths in a balanced allocation differ by at most $1/n$. Hence
$$
 |P-Q|\le (m-1)/n\le 1-4/n<a_{m+1}.
$$
The strict last inequality holds even at $n=5$ because each $g(t)<2$. Split the central main atom into two positive consecutive pieces so that each part of the word has maximum retained mass $L_{\rm exp}/2$. The count is $n+2K+1\le n+b$.

**Even number of rows.** Write $n=2m$ and $K=Nr+s$. Since $N$ is odd and $K$ is even, $s$ and $r$ have the same parity. Use $r$ at the central contact if $r$ is even, and $r+1$ there if $r$ is odd. In the latter case $s\ge1$. The remaining multiplicities of both entries are even and can be paired symmetrically. The central contact has an even number of cells. Cut at its middle pair boundary, or between the two main atoms if it is empty. The reflection exchanging the labels and reversing the order gives equal retained masses on the two halves. The count is $n+2K\le n+b$.

**Physical order.** In both cases put the second half first. If $c_i$ was the mass of row $i$ in the first half, the change on edge $i$ is
$$
 c_i(1-c_{i+1})-(1-c_i)c_{i+1}=c_i-c_{i+1}.
$$
The changes sum to $c_1-c_n=1$. An ordered subsequence using both halves can use only their overlapping label range, of size at most one for odd $n$ and two for even $n$. The half optimum exceeds the respective bound, since $L_{\rm exp}>n-2(n-1)/n$. Consequently
$$
 T=L_{\rm exp}/2,\qquad E=1+G_N(K)/n^2,\qquad
 \frac{4R^2}{E}=n^2+G_N(K).
$$
This proves (A3) directly.

### 2.2. Four auxiliary witnesses for eight rows

Only lower bounds are needed here. For $n=8$ take $j=1$ or $2$ and use $j$ one-cell contacts among the first three comparisons and $j+1$ among the last three. Leave comparison 4 empty. Take the main masses as in §2.1.

For $b=4j+2$ put
$$
 U=\frac{4j(j+1)}{2j+1},\qquad D_{\rm exp}=U/8.
$$
Use width $D_{\rm exp}/(2j)$ on the left and $D_{\rm exp}/(2(j+1))$ on the right. The two deletion sums are equal. Cutting between labels 4 and 5 and rotating gives
$$
 T=4-D_{\rm exp}/2,\qquad
 E=1+D_{\rm exp}^2/U,\qquad 4R^2/E=64+U.
$$
For $b=4j+3$ use width $1/8$ in all occupied contacts. The left optimum exceeds the right by $1/8$. Move the cut into the main atom of label 4 so that its last $1/16$ joins the right half. That main atom had mass at least $7/8$. The extra subdivision balances the retained masses. The two halves now share only label 4, so the rotation argument still applies and gives $4R^2/E=64+2j+1$. The four bounds are $200/3,67,344/5,69$ at $b=6,7,10,11$ respectively.

### 2.3. Numerical inputs for the proof

Throughout, $W_0$ is a proved lower bound on $W$. The following table uses §2.2 and (A3), with monotonicity in the permitted budget. A smaller bound in the table than the available witness value is intentional.

| $n$ | $b$ | $W_0$ |
|---:|---:|---:|
| 5 | $\ge9593$ | $4949/150$ |
| 6 | $\ge192$ | $91/2$ |
| 7 | $19$–$22$ | $56$ |
| 7 | $\ge23$ | $49+23/3$ |
| 8 | $6,7,8,9$ | $200/3,67,68,68$ respectively |
| 8 | $10,11,\ge12$ | $344/5,69,70$ respectively |
| 9 | $6,\ge7$ | $83,84$ respectively |
| $\ge10$ | $\ge6$ | $n^2+2$ |

In detail, $G_4(4796)=8-1/150$, $36+G_5(96)=4778/105>91/2$, $G_6(9)=7$ and $G_6(11)=23/3$. At eight rows, $G_7(4)=4$ and $G_7(6)=6$. At nine rows, $G_8(2)=2$ and $G_8(3)=3$. For $n\ge10$ at least two cells are available in (A3). None of these calculations assumes anything about the arrangement of an optimal physical word.

## 3. Shortest paths and variations of the physical maximum

### 3.1. The lift and the terminal edge

Use the positive physical support of a maximizer. In addition to $F_i(x)$ let $G_i^{\rm path}(x)$ be the least number of descents from $x$ to the last row. The superscript separates this suffix cost from the allocation function of §2. Use virtual positions $0,1$ at rows $0,n+1$ of mass one and prefix costs $0,J$. Neither virtual edge introduces a physical descent.

The prefix recursion is
$$
 F_{i+1}(y)=\min_x\big(F_i(x)+\mathbf1_{\{x>y\}}\big).
$$
It also holds at the terminal position. For $x<x'$ in a single row the decrease $F_i(x)-F_i(x')$ belongs to $\{0,1\}$. The suffix cost increases by zero or one. Hence a row's heights have span strictly less than one. On every edge, including both virtual ones, let
$$
 r(x,y)=\mathbf1_{\{x>y\}}+F_i(x)-F_{i+1}(y)
       =\lceil H_i(x)-H_{i+1}(y)\rceil.
$$
The recursion gives nonnegativity and some predecessor of $y$ with residual zero. The span bound then gives $H_i(x)-H_{i+1}(y)<1$ for every predecessor. Thus $r(x,y)=\mathbf1_{\{H_i(x)>H_{i+1}(y)\}}$. Along each path the sum telescopes to its descent count minus $J$. In particular a path is shortest exactly when its heights increase, including the terminal comparison. Taking expectations gives
$$
 E=J+e,\qquad e=\sum_{i=0}^n\sum_{x,y}P_i(x)P_{i+1}(y)r(x,y).
$$

Every row contains a good atom. The minimum descent count through $x$ is $F_i(x)+G_i^{\rm path}(x)$. Comparing to a good atom in that row shows that the sum is $J$ or $J+1$. Call the latter atoms **bad**. A bad atom physically earlier than a good one must have prefix cost larger by one. A bad atom physically later must have the same prefix cost as the good one. In both cases its lifted height is larger. Hence every bad atom is above every good atom in its row.

A good real atom has a good successor at greater height along a shortest path, using the terminal atom as the final successor. It therefore has residual zero to every bad successor as well. A bad atom has residual one to every good successor, since otherwise a shortest prefix to the bad atom and a shortest suffix from the good one would give a shortest path through the bad atom. Regard the terminal atom as good. All good heights are strictly below $J+1$. The lowest and highest good heights, denoted by $\ell_i$ and $u_i$, respectively, both increase strictly with $i$. For the minima use a good predecessor of the next minimum, and for the maxima a good successor of the previous maximum.

### 3.2. Conditional costs

At an atom $x$ of row $i$ write $d_i(x)$ for the sum of the masses of all its residual-inversion neighbors on the two incident edges. Define
$$
 \lambda_i=\max_x d_i(x),\qquad m_i=\min_xd_i(x).
$$
Thus a row has a principal atom if and only if $m_i=0$. Every principal atom is good. At the initial virtual row set $m_0=\lambda_0=0$. At the terminal row put
$$
 m_{n+1}=\lambda_{n+1}=b_n,\qquad
 b_n=P_n\{H_n>J+1\},
$$
the last row's bad mass. Write $\sum_i\lambda_i$ for the sum including the terminal term.

Let $\Lambda_i$ be the maximum of the **physical** conditional cost on real row $i$, obtained by using physical descents. If $\bar F_i$ denotes the mean prefix cost in row $i$, the residual conditional cost minus the physical one is $\bar F_{i-1}-\bar F_{i+1}$. The two occurrences of $F_i(x)$ cancel. Since $\bar F_1=0$, $\bar F_n=J+b_n$ and $\bar F_{n+1}=J$,
$$
 \sum_{i=1}^n\Lambda_i=2J+\sum_{i=1}^{n+1}\lambda_i.
$$
The same-row widths are identical for the two costs. The individual maxima need not coincide.

### 3.3. Two variations

Put $\rho=2E/R$. Move a small positive mass $s$ in row $i$ from a maximizing atom of $d_i$ to a minimizing one. With the support fixed the new energy is $E-s(\lambda_i-m_i)$, and retention increases by at most $s$. Comparing the ratio with $(R-s)^2/(E-s(\lambda_i-m_i))$ and taking the right derivative gives
$$
 \boxed{\lambda_i-m_i\le\rho.}
 \tag{V1}
$$

Next choose a maximizing atom $w_i$ in **each** real row, with no path requirement. For all sufficiently small $s>0$ the laws
$$
 P_i(s)=(1+s)P_i-s\delta_{w_i}
$$
have the same positive support. Every retained mass increases by a factor of at most $1+s$. In particular $R(s)\ge R-sT$. Each internal product contributes twice its original cost before the subtractions at the chosen atoms. The terminal product contributes only once, since the virtual mass stays fixed. Therefore
$$
 E'(0)=2e-b_n-\sum_{i=1}^n d_i(w_i)
       =2e-\sum_{i=1}^{n+1}\lambda_i.
$$
Maximality implies $E'(0)\ge-\rho T$. Using $R+T=n$ gives
$$
 \boxed{\sum_i\lambda_i\le n\rho-2J.}
 \tag{V2}
$$

### 3.4. Truncation from one or both sides

In each row $i$ keep all atoms of height below $\ell_{i+1}$, with $\ell_{n+1}=J+1$. This discards every bad atom and retains at least $\ell_i$'s atom. The loss in row $i$ is charged to the incoming cost at $\ell_{i+1}$. The retained rows are ordered in height. Splitting their union at the integer levels yields at most $J+1$ physically ordered subsequences, each of mass at most $T$. Hence
$$
 \boxed{(J+1)R-nJ\le\sum_i\lambda_i\le n\rho-2J.}
 \tag{V3}
$$

There is a saving at any row $k$ containing a principal atom. For $i<k$ keep the good atoms above $u_{i-1}$, with $u_0=0$. For $i>k$ use the previous upper cut. In row $k$ keep good atoms strictly between $u_{k-1}$ and $\ell_{k+1}$. A principal atom lies in this interval. Every other row retains at least one good atom. The resulting rows are ordered.

For $i<k$, the conditional cost at $u_i$ pays for the low cut in row $i+1$ and for all bad mass in row $i-1$. Row $k-1$, if present, has no bad atom, since any such atom would invert against the principal atom in row $k$. The upper cut in row $k$ includes the bad mass there. For $i>k$, including the terminal row, the cost at $\ell_i$ pays for the upper cut in row $i-1$. These charges omit row $k$ itself. Thus
$$
 \boxed{(J+1)R-nJ\le\sum_i\lambda_i-\lambda_k\le n\rho-2J-\lambda_k.}
 \tag{A1}
$$
The construction retains every row consisting of a single atom.

For $J\ge1$, $E\le4R^2/W_0$ and $\rho\le8R/W_0$ give
$$
 \boxed{R\le\frac{J(n-2)W_0}{(J+1)W_0-8n}.}
 \tag{V4}
$$
The denominator is positive in §2.3. For $J=0$, (V3) rules out $W_0>8n$. We handle the equality case and the two smaller dimensions in §§11–13.

## 4. A constrained variation on a fixed lifted word

Assume in §§4–9 that the physical maximizer has $J=1$. Write $e_0=E-1$ for its residual cost. Put $w_0=(W_0-4n)/(n-2)$. By (V4),
$$
 R\le W_0/(2w_0),\qquad E\le W_0/w_0^2,\qquad \rho\le4/w_0.
$$
The numerical inequalities proved in §7.1 give $w_0>4$ and $W_0<2w_0^2$. In particular $0\le e_0<1$ and $\rho<1$.

### 4.1. What stays fixed

Fix the physical positions of all the original positive atoms, their original lifted heights $H^0$, and the set of original one-atom rows. Each original letter has a fixed address, its index in the physical word. Call their unique atoms the anchors. Write $M$ for the number of original rows containing more than one atom, so that $M\le\min(n,b)$ and there are $n-M$ anchors.

Take the finite family $\mathscr L_0$ of subsets of the original addresses that contain every anchor, have all $H^0<2$, and have nondecreasing labels when read in increasing $H^0$. It is nonempty because an original shortest path qualifies. For varying probability masses $\mu$ on these addresses, including zeros, set
$$
 L(\mu)=\max_{S\in\mathscr L_0}\sum_{x\in S}\mu(x),
 \qquad D(\mu)=n-L(\mu).
$$
In particular $0\le D\le M$. Compute $e(\mu)$ with the **original** residual indicators and fixed unit endpoints. Then the physical energy of $\mu$ is always $1+e(\mu)$ by telescoping, including on the boundary of the simplex. The two integer levels of any admissible subset are physically ordered separately. At the physical input this gives $L\le2T$ and $n+D\ge2R$.

Maximize
$$
 \boxed{W'=\max_{\mu:\ e(\mu)\le e_0}
                   \frac{(n+D(\mu))^2}{1+e(\mu)}}
 \tag{V5}
$$
over the product of the closed probability simplexes. This maximum exists by compactness and continuity. The original input is feasible, so $W'\ge W\ge W_0$. Fix **any** maximizing $\mu$ and use $D,e$ for its values. Define
$$
 Z=\frac{n+D}{1+e},\qquad h=\frac2Z.
$$
Then
$$
 \boxed{W'\ge W,\qquad D=W'/Z-n,\qquad e=W'/Z^2-1.}
 \tag{V6}
$$
The letter $h$ now denotes a cost width bound.

### 4.2. Recomputing paths on a face

Deleting zero masses cannot lower the minimum path count. On the surviving support the expected sum of the old residuals is $e<1$. Since the sum on each path is a nonnegative integer, some positive path has zero sum. Its descent count is one, so the recomputed minimum is again one.

Every good atom for the surviving support lies on a new shortest path, which is also shortest on the original support. Along that path each prefix is optimal for both supports. Thus every new good atom was originally good and its height agrees exactly with $H^0$. In particular this holds for every anchor. Any ordered selection of new good atoms containing the anchors can be used in the fixed family $\mathscr L_0$.

We can now compute $d_i,m_i,\lambda_i$ by §3 on the surviving positive support, using the recomputed heights. For variations within this face the old and new residual sums agree with the physical energy minus one. The individual conditional costs change by row constants, as §3.2 shows. The widths and the sum of the maxima **including the terminal term** are unchanged. These statements give no permission to replace $\mathscr L_0$ by a new family. Section 15.2 gives a numerical example of the difference.

### 4.3. Variations on this face

A small transfer $s$ from a positive atom of maximal conditional cost to one of minimal cost reduces $e$ by $s(\lambda_i-m_i)$. This variation is feasible even at an active cost constraint. It decreases $D$ by at most $s$ because the admissible family is fixed. The one-sided ratio comparison yields
$$
 \boxed{\lambda_i-m_i\le\frac{2(1+e)}{n+D}=h.}
 \tag{V7}
$$

Use the simultaneous variation of §3.3 on all positive rows of the face, with $w_i$ maximizing the recomputed cost. A singleton law is unchanged. Each member of $\mathscr L_0$ contains the original $n-M$ anchors, hence
$$
 L(s)\le(1+s)L-s(n-M),\qquad
 D(s)\ge D-s(M-D).
$$
The cost derivative is $2e-\sum_i\lambda_i$. If this is negative the variation is feasible for small $s>0$ and maximality gives $e'(0)\ge-h(M-D)$. If it is nonnegative the same inequality holds directly since $D\le M$. This includes a zero derivative with a potentially infeasible second-order change. We obtain
$$
 \boxed{\sum_i\lambda_i\le2e+h(M-D)=h(n+M)-2=:a.}
 \tag{V8}
$$

The truncations in §3.4 use only recomputed good atoms and keep at least one in each row. They retain all anchors and qualify for $\mathscr L_0$. Consequently
$$
 \boxed{D\le a,\qquad Z\ge\frac{W'-2(n+M)}{n-2}.}
 \tag{V9}
$$
For each row $k$ with a principal atom the two-sided truncation gives
$$
 \boxed{D\le a-\lambda_k.}
 \tag{V10}
$$
In particular $\alpha=a-D$ is nonnegative and bounds $\lambda_k$ on every such row. All these conclusions apply to every auxiliary maximizer. The distinction between one maximizer and all of them will be essential in §14.

## 5. Rows without a principal atom and simultaneous trimming

Call a real row **deficient** if $m_i>0$. In this section use the positive support and its recomputed lift. Set
$$
 u=1-2h,\qquad \beta=1-h.
$$
We will have $0<h<1/2$ throughout the auxiliary argument.

### 5.1. Covering a deficient row

If row $i$ is deficient, each of its atoms lies below some atom of row $i-1$ or above some atom of row $i+1$. The first mass is bounded by the cost at the highest preceding atom and the second by the cost at the lowest succeeding atom. This argument includes the virtual neighbors. Thus $\lambda_{i-1}+\lambda_{i+1}\ge1$, and (V7), with zero width at the virtual rows, gives
$$
 \boxed{m_{i-1}+m_{i+1}\ge u.}
 \tag{V11}
$$

### 5.2. Simultaneous removal of incident cost

Choose $0\le w_i\le m_i$ at each row, allowing the terminal row and taking $w_0=0$. Each $m_i$ is at most the expected incident cost and hence at most $e<1$. In lifted order use mass coordinates within each row. For index $i$ remove the top $w_i$ of row $i-1$ and the bottom $w_i$ of row $i+1$ whenever that neighbor exists. Take the union of all removals. Partial atom lengths are used for estimating mass and cost.

At a fixed atom in row $i$, let $A,B$ be its incoming and outgoing conditional costs. The removals specified by $i$ cover at least
$$
 \min(A,w_i)+\min(B,w_i)\ge w_i
$$
of its incident cost, since the inversion sets are end segments and $A+B\ge m_i$. Integrate against the original unit mass of row $i$. A product on edge $i,i+1$ may be charged by both ends, but their common rectangle has mass at most $w_iw_{i+1}$. Distinct edges consist of distinct products, even if two cuts in a row meet. The virtual terminal row uses the same calculation, with only an incoming cost. The removed residual cost therefore satisfies
$$
 \boxed{P_{\rm removed}\ge
        \sum_i w_i-\sum_{i=0}^{n}w_iw_{i+1}.}
 \tag{V12}
$$
In particular $e$ dominates the right side. The mass removed from any row is at most the sum of its two neighboring $w$'s.

### 5.3. Consecutive deficient rows

When all atoms are good the first and last rows have principal atoms, namely the lowest atom of the first row and the highest of the last. A deficient run then has length at least two by (V11). For any consecutive deficient rows $i,i+1$, use (V11) to choose weights with
$$
 w_{i-1}+w_{i+1}=u,\qquad w_i+w_{i+2}=u
$$
and all others zero. The two groups have opposite parity. The sum of neighboring products is at most their total product $u^2$. Thus
$$
 \boxed{P_{\rm removed}\ge2u-u^2=1-4h^2,\qquad e\ge1-4h^2.}
 \tag{V13}
$$
The total mass removed is at most $4u$, and each row keeps mass at least $1-u=2h$. Weights at principal rows are zero. In particular, for a chosen pair in a run the nonzero weights lie in that run and all charged products lie within the run and its two bounding rows.

## 6. An interval estimate for unequal row masses

We state the estimate for an ordered finite word with $s\ge2$ rows of masses $M_i\in[\gamma,1]$, where $\gamma>0$. The order can be physical or lifted. Let $T'$ be the largest weight of an ordered subsequence, $\eta=\sum_iM_i-T'$, and $P$ the sum of adjacent inversion products. Then
$$
 \boxed{P<\tfrac34\gamma^2\quad\Longrightarrow\quad
            \eta^2\le2(s-1)P.}
 \tag{V14}
$$
A sufficient, more flexible hypothesis is
$$
 \boxed{\begin{aligned}
  \phi(M,L)&=\min_{0\le c\le L}\{cM+(L-c)^2\}\\
  &=\begin{cases}ML-M^2/4 & M\le2L,\\ L^2 & M\ge2L,\end{cases}\\
  P&<\min\{\phi(M_i,M_{i+1}),\phi(M_{i+1},M_i)\}
      \quad(1\le i<s).
 \end{aligned}}
 \tag{V15}
$$
Both orientations are imposed. The function is nondecreasing in each argument, so (V14) follows from this version by $\phi(\gamma,\gamma)=3\gamma^2/4$.

### 6.1. Passage intervals

For a letter of mass $p$ let $v$ be the maximum weight of an ordered subsequence ending at that letter. Replace it by density one on $[v-p,v]$ inside $[0,T']$. If an earlier letter can precede it in an ordered subsequence, the earlier interval ends no later than $v-p$. In particular intervals in one row have disjoint interiors. Each row becomes a density between zero and one. An ordered pair of letters stays ordered, so the adjacent inversion integral cannot increase. More precisely, if a pair of image intervals has an inverted portion of positive area then the entire original pair was inverted.

This is an estimate on the original word via an interval representation. No cut of an original atom is required. Conversely, if some mass had already been trimmed from atoms before applying this estimate, a selected subword on the remaining portions can be enlarged to the original masses at the same addresses without harming its order.

### 6.2. Packing the interior rows

Pack the first row flush left and the last flush right. This cannot increase the cost. For two rows the resulting ordered endpoints already suffice for §6.3. Otherwise process interior rows from left to right. Let the preceding interval be $[a,b]$ and let $f$ be the current density in the following row. For a row of mass $M$ being placed, the two incident costs have unit cost function
$$
 w(x)=|[a,b]\cap(x,T']|+\int_0^x f(t)\,dt.
$$
Here and below interval length ignores endpoints. Put $L=\min(b-a,\int f)$. On $[0,a]$ the cost is at least $L$, on $[a,b]$ it is nonincreasing and on $[b,T']$ it is nondecreasing. It is 1-Lipschitz and $w(T')\ge L$.

Let $c=w(b)$. If $c\ge L$, the incident cost is at least $ML\ge\phi(M,L)$. If $c<L$ and the length of $\{w<L\}$ is at most $M$, filling this entire interval and placing the remaining mass at cost at least $L$ gives a lower bound for the cheapest placement. Relative to the baseline $cM$, the two passages from $c$ to $L$ contribute at least $(L-c)^2/2$ each. For example, the integral of $w-c$ on a side of the sublevel interval is at least the area of the ramp of slope one ending at height $L-c$ at its outer boundary. The remaining mass contributes nonnegatively above the baseline. In both cases $P\ge\phi(M,L)$, contrary to (V15) for the neighbor of mass $L$.

There is therefore more than $M$ length below $L$. A lowest-cost interval of length $M$ can be taken in $[a,T']$ with left endpoint at most $b$ and right endpoint at least $b$. Indeed, take all points below the filling level and complete from the two boundary level sets. Monotonicity on each side of $b$ permits a connected choice containing $b$, also when the minimum is attained on an interval. Moving the row to this interval cannot increase cost. Both its endpoints are at least those of the preceding row.

### 6.3. Order at the final interval and the overlap sum

At the final interior placement, the last row is already $[a_*,T']$. We need the new left endpoint to be at most $a_*$. This is automatic if $a_*\ge b$. If $a_*<b$, then $c=b-a_*<L$ by the preceding argument, so $a_*>a$. The minimum plateau is $[a_*,b]$ and has length $c$. If $c\ge M$ the incident cost would be at least $M^2$, excluded by the reverse orientation of (V15) since $\phi(M_{\rm neighbor},M)\le M^2$. Thus the plateau fits in the new interval. We can include it all. This proves the required endpoint order at the last step as well.

Write the packed intervals as $[a_i,b_i]$ and put $r_i=(b_i-a_{i+1})_+$. The two endpoint lists are nondecreasing, so the inverted part of an adjacent rectangle has area $r_i^2/2$. Telescoping the lengths between $a_1=0$ and $b_s=T'$ gives
$$
 \eta=\sum_{i<s}(b_i-a_{i+1})\le\sum_{i<s}r_i,\qquad
 P\ge\tfrac12\sum_{i<s}r_i^2.
$$
Cauchy–Schwarz proves the assertion. The case of one row has $\eta=P=0$.

## 7. Thresholds and the exclusion of bad atoms in the auxiliary problem

### 7.1. Bounds independent of the auxiliary support

For the next table use a lower bound $W_c\le W_0$ and an upper bound $M_c\ge M$. Put
$$
 w_c=\frac{W_c-4n}{n-2},\qquad
 z_c=\frac{W_c-2(n+M_c)}{n-2}.
$$
In particular $w_0\ge w_c$, and (V9) gives $Z\ge z_c$. The last three columns are the margins
$$
 A_c=2w_c^2-W_c,\quad B_c=2z_c^2-W_c-4,\quad
 C_c=4z_c^2-2(n+4)z_c-(n-9).
$$

| $n$ | $M_c$ | $W_c$ | $w_c$ | $z_c$ | $A_c$ | $B_c$ | $C_c$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
|5|5|$4949/150$|$1949/450$|$1949/450$|$229013/50625$|$26513/50625$|$54376/50625$|
|6|6|$91/2$|$43/8$|$43/8$|$393/32$|$265/32$|$177/16$|
|7|7|$56$|$28/5$|$28/5$|$168/25$|$68/25$|$106/25$|
|8|6|$200/3$|$52/9$|$58/9$|$8/81$|$1004/81$|$1009/81$|
|8|7|$67$|$35/6$|$37/6$|$19/18$|$91/18$|$46/9$|
|8|8|$68$|$6$|$6$|$4$|$0$|$1$|
|9|6|$83$|$47/7$|$53/7$|$351/49$|$1355/49$|$1590/49$|
|9|9|$84$|$48/7$|$48/7$|$492/49$|$296/49$|$480/49$|

For eight rows the three lines concern $b=6$, $b=7$ and $b\ge8$. For nine rows the two lines concern $b=6$ and $b\ge7$.

For $n\ge10$ take $M_c=n$, $W_c=n^2+2$ and $v=n-2\ge8$. Then
$$
 z_c=w_c=v-2/v,\qquad B_c=v^2-4v-18+8/v^2>0,\qquad A_c=B_c+4.
$$
Also $2z_c-(n+4)=v-6-4/v\ge3/2$, whereas $(n-9)/(2z_c)<1/2$. Thus $C_c>0$.

These exact bounds give $w_c>4$ and $W_0<2w_0^2$ because $W/(W-4n)^2$ decreases for $W>4n$. In the auxiliary argument $Z\ge z_c>4$, so $h<1/2$. By (V9),
$$
 W'\le(n-2)Z+2(n+M_c),\qquad
 e\le W_c/z_c^2-1.
$$
For the second inequality divide the first by $Z^2$ and use monotonicity. Also $2Z^2-(n-2)Z-2(n+M_c)-4$ is strictly increasing for $Z\ge z_c$ and starts at $B_c$. Consequently
$$
 W'\le2Z^2-4,\qquad e\le1-h^2.
$$
The strict reverse of the necessary bound in (V18) below holds throughout, since $2Z-(n+4)-(n-9)/(2Z)$ is positive at $z_c$ and increasing thereafter. For $n<9$ the derivative check uses $4Z^2>9-n$.

**The equality boundary.** Equality $e=1-h^2$ requires $n=8$, $M=8$, $Z=6$ and $W'=68$. Then $D=a$ in (V9). If there were a first deficient row, it could not be row 1, whose lowest good atom is principal. The lowest good atom in the first deficient row has no outgoing inversion. It must have an incoming one, so its preceding row is principal but has strictly positive maximum cost. This contradicts (V10) with $D=a$. Thus every row already has a principal atom at this boundary. If bad atoms occurred, the last row in which they occurred would have maximum cost at least one, impossible by (V7) with minimum zero. The boundary therefore has the required structure. In the rest of §§7–9 we may suppose $e<1-h^2$.

### 7.2. A last bad row

Suppose $j$ is the last real row containing a bad atom and let $t$ be the total bad mass in that row. Every bad atom there inverts against the entire following row, including the virtual terminal if $j=n$. Thus $\lambda_j\ge1$ and $m_j\ge\beta$. By (V11), $m_{j-1}+m_{j+1}\ge u$. Take $w_j=\beta$ and weights totaling $u$ on its two neighbors. Formula (V12) gives
$$
 \boxed{e\ge\beta+(1-\beta)u=1-2h^2.}
 \tag{V16}
$$

If the bad rows form two or more runs, the ends of two runs have minima at least $\beta$ and are nonadjacent. Giving each weight $\beta$ yields $e\ge2\beta>1$. If there are several bad rows in one run, a bad atom in row $j-1$ inverts against at least $1-t$ of row $j$. Hence $m_{j-1}\ge\beta-t$. Also $m_{j+1}\ge t$, including when $j=n$. With neighbor weights totaling $\beta$ this time,
$$
 \boxed{e\ge\beta+h\beta=1-h^2.}
 \tag{V17}
$$
This contradicts the strict cost bound.

There can only be one bad row. It cannot be the first, and if it were the last, its highest good atom would have zero cost. Indeed all atoms of the preceding row would be good and below it, and the terminal is above it. This is incompatible with $m_j\ge\beta$.

### 7.3. Trimming around an isolated bad row

Now $1<j<n$. Put $v=\max(u,t)$. Choose
$$
 w_j=\beta,\qquad w_{j-1}+w_{j+1}=v,\qquad w_{j+1}\ge t
$$
and zero elsewhere. These choices are possible because $m_{j+1}\ge t$ and the two minima sum to at least $u$. All bad atoms of row $j$ are removed by the upper trim there. By (V12) the remaining cost $P$ satisfies
$$
 0\le P\le e-\beta-hv<h(\beta-v).
$$
In particular $v<\beta$ and $h<1-v\le2h$. The two neighbors of $j$ have mass $h$ each. Every other real row has mass at least $1-v$, including row $j$. The two small rows are nonadjacent. Write $L_0=1-v$. The two oriented thresholds are bounded below by
$$
 hL_0-L_0^2/4\ge h(L_0-h),\qquad
 hL_0-h^2/4\ge h(L_0-h).
$$
Here $L_0\le2h$ is used in the first inequality. The inequalities (V15) are therefore strict.

The real mass removed is at most $2(\beta+v)$. All surviving portions lie on recomputed good atoms, with the original heights. A singleton row on the positive support is on every shortest path. Hence its atom is ordered with every good atom in every other row, by taking a path through that other atom. We may restore any omitted anchors to the retained subword. The unnormalized estimate of §6 yields
$$
 D\le2(\beta+v)+\sqrt{2N(e-\beta-hv)}
   \le2\beta+\frac{2(e-\beta)}h+\frac{Nh}4.
$$
For the second inequality set $p=e-\beta-hv\ge0$ and use $\sqrt{2Np}-2p/h\le Nh/4$. Substitution of (V6) cancels $W'/Z$ and gives the necessary inequality
$$
 \boxed{2Z\le n+4+\frac{n-9}{2Z}.}
 \tag{V18}
$$
Section 7.1 proves its strict reverse. Thus the auxiliary maximizer has no bad atom.

## 8. Three estimates for a deficient run

We are still at an arbitrary maximizer of (V5). All its positive atoms are good. The end rows are principal and every deficient run has length at least two.

### 8.1. A neighboring principal row

Let $i$ be the first deficient row. Since $i-1$ is principal, (V10) gives $\lambda_{i-1}\le\alpha=a-D$. Covering row $i$ as in §5.1 shows
$$
 m_{i+1}\ge1-h-\alpha,\qquad m_i+m_{i+2}\ge u.
$$
The second inequality uses the deficiency of $i+1$. Place weight $(1-h-\alpha)_+$ at $i+1$ and total weight $u$ on $i,i+2$. Applying (V12) gives
$$
 e\ge u+(1-u)(1-h-\alpha)_+\ge1-2h(h+\alpha).
$$
Insert $h=2/Z$ and $\alpha=n-2+(2(n+M)-W')/Z$. After clearing the positive denominator,
$$
 2Z^2-4(n-2)Z+3W'-8(n+M)-8\le0.
$$
Completing the square gives a necessary condition for any deficiency,
$$
 \boxed{3W'-2(n-2)^2-8(n+M)-8\le0.}
 \tag{V19}
$$

### 8.2. A quadratic estimate after trimming

Use (V13) on a consecutive pair of deficient rows. All remaining row masses are at least $1-u=2h$. The remaining energy satisfies
$$
 P\le e-2u+u^2<3h^2=\tfrac34(1-u)^2.
$$
The strict inequality follows from $e<1-h^2$. Apply (V14), restoring any omitted anchors as in §7.3, to obtain
$$
 D\le4u+\sqrt{2N(e-2u+u^2)}.
$$
More generally, given such a bound with coefficient $Q$ in place of $2N$, set $p=e-2u+u^2$. Use the exact identity
$$
 W'=2Z(n+D)-Z^2(1+e).
$$
Since $2Z\sqrt{Qp}-Z^2p\le Q$ and $8Zu-Z^2(2u-u^2)=-(Z-4)^2$, the result for $Q=2N$ is
$$
 \boxed{W'-n^2\le2N-(Z-n)^2-(Z-4)^2.}
 \tag{V20}
$$

### 8.3. The two-row estimate with a participant count

For two rows of arbitrary nonnegative masses in a strict order, let $\delta$ be the least mass to delete for the first row to precede the second. Let $P$ be their inversion cost and $t$ the smaller of the two counts of positive atoms belonging to an inversion of this pair. Then
$$
 \boxed{\delta^2\le g(t)P.}
 \tag{A2}
$$
If $t=0$ then $P=\delta=0$. Otherwise reflect both order and labels if necessary so that the first row has $t$ participants. Read these participants from right to left, with masses $a_j$ and partial sums $A_j$, including $A_0=0$. The mass of the second row below participant $j$ is at least $(\delta-A_{j-1})_+$ by cutting immediately after it. Every first-row nonparticipant precedes every second-row atom and so lies below the first-row participants. One may delete all first-row participants, giving $A_t\ge\delta$. Put
$$
 z_j=\min\{a_j,(\delta-A_{j-1})_+\}.
$$
Then $\sum_j z_j=\delta$, and
$$
 P\ge\sum_j z_j\left(\delta-\sum_{a<j}z_a\right)
  =\frac12\left(\delta^2+\sum_j z_j^2\right)
  \ge\frac{t+1}{2t}\delta^2.
$$
The partial length of the final participant in this calculation is only for counting products. A minimizing two-row cut keeps all nonparticipants and can use whole atoms. This proves (A2) without any normalization of the two rows.

In a row containing a principal atom, participants with the preceding row lie below that principal atom and participants with the following row lie above it. Hence the two participant sets are disjoint. If every row is principal, pairwise minimizing deletions can be combined without losing a chosen principal atom in any row. Because each row still has positive mass, adjacent order implies order across every pair of rows.

### 8.4. A single run and the exterior budget

Suppose exactly one deficient run has length $r$. Include its two bounding principal rows in a block of $r+2$ rows. Each deficient row has at least two positive atoms, since with all atoms good a singleton must be principal. Moreover, the lowest atom of the first deficient row has no outgoing inversion and therefore requires an incoming participant in the left bounding row. The highest atom of the last deficient row likewise requires a participant in the right bounding row. These two participants are distinct from the reserved principal atoms. Thus the block consumes at least $r+2$ excess atoms even before accounting for any participation of its bounding rows in exterior contacts.

There are $r+1$ interior edges and $N-r-1$ exterior edges. Let $e_{\rm in}$ and $e_{\rm out}$ be their costs. The terminal cost is zero. Use (V13) inside the block. Its charged products are all on interior edges. The block alone satisfies the mass and residual-cost hypotheses used in §8.2. Its deletion is therefore at most
$$
 4u+\sqrt{2(r+1)(e_{\rm in}-2u+u^2)}.
$$
A retained subword of the trimmed block can be enlarged to the original masses of its selected addresses. Restore a principal atom at each bounding row if it was omitted. This is compatible with the entire interior because the lowest and highest good heights increase along the rows. In particular a principal atom on the left is below all later rows of the block, and the analogous right atom is above all earlier ones.

Every row outside the run is principal. The exterior participants are disjoint from one another across edges in a given row and from the interior participants in the two bounding rows. Reserving one atom per row and the $r+2$ excess atoms just counted gives
$$
 2\sum_{\rm out}t_i\le b-r-2.
$$
Use (A2) and Cauchy–Schwarz on the exterior edges. Their minimizing deletions cost at most $\sqrt{G_{\rm out}e_{\rm out}}$, where $G_{\rm out}=G_{N-r-1}(\lfloor(b-r-2)/2\rfloor)$. Apply these deletions also to the selected parts of the bounding rows. They leave the two reserved principal atoms, so the interior and the two exterior pieces concatenate in order. In particular there is no reliance on transitivity through an empty row. All anchors are retained or can be restored.

A final Cauchy–Schwarz inequality combines the two square roots. The estimate in §8.2 holds with
$$
 \boxed{Q=2(r+1)+G_{N-r-1}\!\left(\left\lfloor\frac{b-r-2}{2}\right\rfloor\right)}
 \tag{V21}
$$
in place of $2N$ in (V20). The case $b<r+2$ has already been excluded by counting. We only apply (V21) after establishing a single deficient run.

## 9. Every auxiliary maximizer has a principal atom in every row

### 9.1. Immediate cases

For $n\ge10$ the left side of (V19) is at least $n^2-8n-10>0$, by $W'\ge n^2+2$ and $M\le n$. For $n=9$ the two lines of §7.1 give lower bounds $23,2$. For $n=8$ and $b=6,7$ they give $8,1$. For $n=6$ the lower bound is $1/2$. All these exclude deficiency.

For $n=5$ the sum of the two squares in (V20) is at least $1/2$. Deficiency would give $W'-25\le15/2$, whereas $W'-25\ge4949/150-25>15/2$.

### 9.2. Eight rows with $b\ge8$

We have $W'\ge68$, $Z\ge6$, $h\le1/3$, $u\ge1/3$ and $e\le8/9$. The equality boundary of §7.1 is settled. For two distinct deficient runs choose the weights of §5.3 in each run. The nonzero weights in different runs are never adjacent, so (V12) gives $e\ge2(2u-u^2)\ge10/9$. Only one run can occur, of length at most six.

Number the rows of such a run locally from 1 to $r$ in this paragraph. The rows immediately outside it have zero minimum cost. For $r=6$, (V11) gives $m_2,m_5\ge u$ and $m_1+m_3,m_4+m_6\ge u$. Choose $w_2=w_5=u$ and totals $u$ on each indicated pair. The neighboring products sum to at most $3u^2$, including the product at the join of rows 3 and 4. Hence $e\ge4u-3u^2\ge1$ for $1/3\le u\le1$.

For $r=5$, use $m_2,m_4\ge u$ and $m_1+m_3\ge u$. This gives $e\ge3u-2u^2\ge7/9$. Thus
$$
 \tfrac{16}{9}Z^2\le W'\le6Z+32.
$$
The quadratic on the left minus the affine upper bound is increasing for $Z\ge6$ and positive at $144/23$. It follows that
$$
 Z<144/23,\qquad
 \alpha=6+(2(8+M)-W')/Z\le6-36/Z<1/4.
$$
Use (V10) at both bounding principal rows and cover the two ends of the run. We obtain $m_2,m_4\ge1-h-\alpha>5/12$. In (V12) take equal weights $w_2=w_4=c$ just above $5/12$, with $w_1+w_3=1/3$ and other weights zero. Then
$$
 e\ge2c+\tfrac13(1-2c)>\tfrac56+\tfrac13(1-\tfrac56)=\tfrac89,
$$
a contradiction.

It remains to test $r=2,3,4$. We have $(Z-8)^2+(Z-4)^2=8+2(Z-6)^2$. Direct substitution in (V21) for the first two lines and (V20) for the last gives the following bounds.

| $b$ | Upper bound for $Q$ | Upper bound for $W'-64$ | Lower bound for $W'-64$ |
|---:|---:|---:|---:|
| 8 or 9 | 11 | 3 | 4 |
| 10 or 11 | 12 | 4 | $24/5$ or $5$ |
| at least 12 | 14 | $6-2(Z-6)^2$ | 6 |

In the last line $Z\ge(70-32)/6>6$ by (V9). The contradiction is strict there too.

### 9.3. Seven rows with $b\ge19$

Now $W'\ge56$, $Z\ge28/5$, $h\le5/14$, $u\ge2/7$ and $e\le11/14$. Two runs would give $e\ge2(2u-u^2)\ge48/49$. Suppose the single run has length $r\ge4$. At the second and penultimate rows of this run, (V10) at the two bounding principal rows gives minima at least $1-h-\alpha$. Use these two weights, replacing negative values by zero. Even if adjacent they give
$$
 e\ge1-(h+\alpha)^2.
$$
If $1-h-\alpha\le0$ the right side is already nonpositive. Since $M\le7$ and $\alpha\ge0$, we have $2\le5Z+30-W'$ and $Z(h+\alpha)\le5Z+30-W'$. Thus
$$
 W'-2Z^2+(5Z+30-W')^2\ge0.
$$
The left side is strictly decreasing as a function of $W'$ up to the allowed upper bound $5Z+28$. For $28/5\le Z\le6$ substitute the lower bound 56. The resulting upper bound is
$$
 23Z^2-260Z+732\le0,
$$
by convexity and the two endpoint values $-68/25,0$. For $Z\ge6$, (V13) gives $W'\ge2Z^2-16$. Substitution gives the upper bound
$$
 -16+(5Z+46-2Z^2)^2\le0,
$$
since the term being squared is at least 2 by feasibility, and decreases from 4. The only possible equality is $Z=6$, $W'=56$. Then $u=1/3$ and $e=2u-u^2$. The remaining cost after (V13) is zero, so §8.2 gives $D\le4/3$, whereas (V6) gives $D=7/3$.

For $r=2,3$ and $19\le b\le22$, the coefficient in (V21) is at most $56/5$. The minimum of $(Z-7)^2+(Z-4)^2$ is $9/2$. Thus $W'-49\le67/10<7$. For $b\ge23$, even (V20) gives $W'-49\le15/2<23/3$. These contradictions finish the seven-row case.

**Conclusion of the auxiliary argument.** For an original physical maximizer with $J=1$, every maximizer of (V5), on its own positive support, has only good atoms and contains a principal atom in each row. This assertion includes maximizers attaining the residual-cost constraint and maximizers losing some of the original atoms. We have yet to prove $J=1$ for the physical input and to transfer the support conclusion to that input.

## 10. Excluding two or more descents in the physical problem

Return to the original physical maximizer. In this section $e=E-J$ and the conditional width bound is $\rho$ from (V1). No conclusion of §§4–9 about its support is used.

If $J\ge3$, (V4) gives
$$
 1\le E/J\le
 \frac{4J(n-2)^2W_0}{((J+1)W_0-8n)^2}
 \le\frac34.
$$
The expression decreases in $W_0$ and in $J$ on the indicated range. The final bound is its value at $W_0=n^2$, $J=3$.

Suppose $J=2$. Write
$$
 R_c=\frac{2(n-2)W_c}{3W_c-8n},\qquad
 e_c=4R_c^2/W_c-2,\qquad \rho_c=8R_c/W_c.
$$
Then $0\le e\le e_c$ and $\rho\le\rho_c$. For $n\ge12$, $W_c=n^2+2$, the strict inequality $e_c<0$ is equivalent to positivity of
$$
 (3W_c-8n)^2-8(n-2)^2 W_c
 =v^4+32v^3+340v^2+1216v+164,\qquad v=n-12.
$$
For the smaller cases the pairs $(e_c,\rho_c)$ are as follows.

| $n$ | $W_c$ | $e_c$ | $\rho_c$ |
|---:|---:|---:|---:|
|5|$4949/150$|$-1838534/2898867$|$800/983$|
|6|$91/2$|$-16066/31329$|$128/177$|
|7|56|$-3/14$|$5/7$|
|8|$200/3$|$22/289$|$12/17$|
|8|67|$1054/18769$|$96/137$|
|8|68|$-2/1225$|$24/35$|
|9|83|$2414/31329$|$112/177$|
|9|84|$22/675$|$28/45$|
|10|102|$574/12769$|$64/113$|
|11|123|$1486/78961$|$144/281$|

Every nonnegative $e_c$ in the table satisfies $e_c<1-\rho_c$, $e_c<3/4$ and $9W_c>8n^2+8N$. A last bad row would have minimum at least $1-\rho$ by (V1), but each row minimum is at most $e$. Hence all atoms are good. Their heights lie below 3, and (V14) on the lifted word with unit row masses gives
$$
 (3R-2n)_+^2\le2Ne.
$$
Indeed a retained lifted subword of mass at least $n-\sqrt{2Ne}$ splits into at most three physical subsequences. Thus
$$
 \frac{R^2}{E}\le
 \frac{(2n+\sqrt{2Ne})^2}{9(2+e)}
 \le\frac{2n^2+2N}{9}<\frac{W_c}{4}.
$$
This excludes $J=2$.

## 11. Zero descents and the scalar packing problem

### 11.1. The equality case at $W_0=8n$

Assume $J=0$. If $W_0>8n$, then (V3) gives $R\le n\rho<R$, a contradiction. If $W_0=8n$, (A1) gives $\lambda_k=0$ at every principal row. The lowest good atom of row 1 is principal. At the first deficient row, if any, its lowest good atom would have an incoming inversion and hence the preceding principal row would have positive maximum cost. Thus all real rows are principal and all their maxima vanish. The terminal inversion mass then vanishes too. This would give $E=e=0$. The remaining cases are $n=5,6$. In §§11.5–13 the symbol $D$ denotes $2R-n$ for the physical problem. Section 14 resumes the auxiliary notation of §4.

### 11.2. Physical endpoint costs

The condition $J=0$ permits bad atoms. In particular it does not guarantee a principal atom in the last row. We use the physical maxima $\Lambda_i$ in the two bounds
$$
 R\le\sum_{i=2}^n\Lambda_i,\qquad R\le\sum_{i=1}^{n-1}\Lambda_i.
$$

For the first inequality use induction, with one row immediate. If the earliest physical atom of row 2 precedes the earliest of row 1, then $\Lambda_2\ge1$. Pay one to omit row 1 and apply the induction hypothesis to the suffix, which still has a no-descent path. Its sum omits its first row, and the remaining conditional costs have not changed.

Otherwise take $a_1$ to be the earliest atom of row 1 and recursively choose $a_i$ as the earliest atom of row $i$ following $a_{i-1}$. A no-descent path ensures these choices exist. Keep row $i$ from $a_i$ up to the next marker $a_{i+1}$, with no upper limit on row $n$. The loss below $a_i$ is charged to $a_{i-1}$ and the loss above $a_{i+1}$ to $a_{i+1}$. The first row has no lower loss and row 2 has no lower loss in the present case. Thus the charge at $a_1$ is zero. Adding the other physical conditional costs proves the first bound. Simultaneous reversal of positions and labels proves the second.

By §3.2 and (V2),
$$
 \boxed{\Lambda_1,\Lambda_n\le n\rho-R,\qquad
        \sum_{i=1}^n\Lambda_i\le n\rho.}
$$

### 11.3. Passage coordinates and packing on a circle

Use the passage intervals of §6.1 on the **physical** word, with common mass one and $T'=T$. Write $f_i$ for the initial densities on $[0,T]$ and $C_i(x)=\int_0^x f_i$. The first row fills $[0,1]$, since only its own earlier letters can precede a letter of label 1 in a nondecreasing subsequence. The passage energy is at most $E$. More locally, at every point $x$ in the closed support of $f_i$ the continuous conditional cost is bounded by $\Lambda_i$. Its components are $1-C_{i-1}(x)$ and $C_{i+1}(x)$, with a missing neighbor contributing zero. This follows first inside the image of an atom by §6.1 and then on the closed support by continuity.

Replace the last row by $[T-1,T]$, which cannot increase cost. We identify the endpoints of $[0,T]$ to place unit intervals on a circle. All inversions are still measured on the line. If $T=1$, every density is one almost everywhere and $4R^2/E\le8N<W_0$. Hence take $1<T<n$.

For an internal row, write $w=1-C_{\rm prev}+C_{\rm next}$ with the current neighboring distributions. This is periodic because both endpoint values are one. If the preceding row is a unit arc, $w$ is nonincreasing along that arc and nondecreasing on its complement, by $w'=f_{\rm next}-f_{\rm prev}$. One may preserve the mass in that arc by filling its last portion and the first portion of the complement. Each move is towards lower cost, since the density is at most one. The union is a unit arc. With a following arc, fill its first portion and the last portion of its preceding complement. Alternatively one may minimize freely over unit arcs after this step. Thus we can pack from both ends, leaving any chosen interior row until last. In this procedure the density of the chosen row $i$ before its final replacement is the original $f_i$.

### 11.4. Energy of an arbitrary final packing

Let the starts be $a_1=0$, $a_n=T-1$ and the other $a_i$ taken modulo $T$. For each edge choose $\Delta_i\in[0,T]$ congruent to $a_{i+1}-a_i$ modulo $T$. Define
$$
 r_i=1-\Delta_i,\qquad
 \sum_{i=1}^N\Delta_i=kT-1,\qquad
 \sum_{i=1}^N r_i=n-kT.
$$
Then $1\le k\le N$ since $T>1$. Either representative at a zero circular displacement is allowed. For $1-T\le r\le1$ set
$$
 \psi_T(r)=\tfrac12(r_+)^2-\tfrac12(2-T-r)_+^2.
$$
The packed energy satisfies
$$
 E_{\rm pack}=k-1+\sum_{i=1}^N\psi_T(r_i).
$$
To see this, lift the starts from zero by the nonnegative steps $\Delta_i$. At consecutive positions add independent uniform offsets on $[0,1]$. Before reduction modulo $T$ their difference has the law of $r_i-U-V$ with $U,V$ independent uniform variables. The indicator of inversion after reduction is the ceiling of the difference divided by $T$, minus the first winding number plus the second. The winding terms telescope to $k-1$. The ceiling can only be $1,0,-1$ almost surely. The probabilities at $1,-1$ are the two triangle areas in $\psi_T$. This proves the formula including both displacement endpoints.

### 11.5. Separation at the two small-dimensional thresholds

We prove that any such packing with $4(n-T)^2\ge W_0 E_{\rm pack}$ must satisfy
$$
 k=2,\qquad b_T<r_i<1\quad\text{for all }i,\qquad
 b_T=(2-T)_+ .
$$
Here $W_0=4949/150$ or $91/2$ according as $n=5$ or $6$. This argument imposes no extra restrictions on the starts. It therefore also applies to the special packings used below.

**Reduction to the convex part.** For fixed $T$ minimize the scalar cost on the closed set of tuples failing the displayed conclusion, subject only to $1-T\le r_i\le1$ and the indicated sum for each allowed $k$. If this set is empty there is nothing to prove. Among minimizers choose the least $k$, then the largest number of coordinates equal to 1. A coordinate $1-T$ can be replaced by 1 while reducing $k$ by one. This preserves the cost because $\psi_T(1)-\psi_T(1-T)=1$, and the tuple still fails the conclusion. At $k=1$ such a coordinate is incompatible with the sum. Thus there is no lower endpoint.

Put $c_T=\min(0,2-T)$. Below $c_T$ the second derivative of $\psi_T$ is $-1$. Everywhere else it is at most one, with a continuous first derivative at the joins. If a coordinate lies strictly below $c_T$ and a second coordinate is interior, vary the two with their sum fixed, keeping the first in $[1-T,c_T]$. The total cost is concave along that segment. The current point is interior and minimizing, so the cost is constant on the segment. Move towards decreasing the first coordinate until it reaches $1-T$ or the second reaches 1. The tuples still fail the conclusion and either endpoint contradicts our choice. If there is only one interior coordinate and all others are 1, the sum forces its value to be $2-kT$. At $k=1$ this is at least $c_T$, and for $k\ge2$ it is below $1-T$. This proves the reduction.

On $[c_T,1]$ the function is convex. It is quadratic $r^2/2$ for $r\ge b_T$ and affine $b_T r-b_T^2/2$ below $b_T$. Let $D_k=n-kT$ and $\bar r=D_k/N$.

**The unconstrained mean.** For $\bar r\ge b_T$, Jensen gives
$$
 E_{\rm pack}\ge k-1+\frac{D_k^2}{2N}.
$$
For $k=1$ this gives ratio $4R^2/E_{\rm pack}\le8N$. For $k\ge3$, use $kR=(k-1)n+D_k$ and Cauchy–Schwarz to bound the ratio by
$$
 \frac{4((k-1)n^2+2N)}{k^2}\le\frac{4(2n^2+2N)}9<W_0.
$$

If $\bar r\le b_T$ and $T\ge2$, then $k\ge2$, $E_{\rm pack}\ge k-1$ and $T\ge n/k$. The ratio is at most $4n^2(k-1)/k^2\le n^2<W_0$. If $1<T<2$, write $s=T-1$. For $\bar r\le b_T$ the affine estimate is
$$
 E_{\rm pack}\ge N/2-s+(k-N/2)s^2.
$$
Here $k=1$ cannot occur. For $k\ge3$ the ratio is at most $8N$, since $2N(k-N/2)\ge1$. For $k=2$ the mean condition gives $s\le1/(N-2)$. The ratio bound $4(N-s)^2/(N/2-s+(2-N/2)s^2)$ is increasing on this interval, by differentiation. At the upper endpoint its values are $98/3$ and $784/19$, respectively, both strictly below the corresponding $W_0$.

**A coordinate at 1 when $k=2$.** Put $D= n-2T=2R-n$. If the other $N-1$ coordinates have mean at least $b_T$, the cost is at least
$$
 \frac32+\frac{(D-1)^2}{2(N-1)}.
$$
Cauchy–Schwarz bounds the ratio by $2(n+1)^2/3+2(N-1)<W_0$. For smaller remaining mean and $T\ge2$, use $D\le1$ and cost at least $3/2$. For smaller remaining mean and $T<2$, the affine bound for $k=2$ gains $(1-b_T)^2/2=s^2/2$ at the distinguished coordinate. This bounds the ratio by $32$ for $n=5$ and $128/3$ for $n=6$. In the latter case the bound $4(5-s)^2/(5/2-s)$ is increasing up to $s=1$.

**A coordinate at or below $b_T$ when $k=2$.** We may assume $\bar r\ge b_T$. Increasing that coordinate to $b_T$ and equalizing the others can only reduce the convex cost. Hence
$$
 E_{\rm pack}\ge 1+\frac{b_T^2}{2}
                  +\frac{(n-2T-b_T)^2}{2(N-1)}.
$$
For $T\ge2$ the ratio is bounded by $n^2+2(N-1)<W_0$. For $T<2$ subtract $4(n-T)^2$ from $W_0$ times this energy bound. The resulting quadratic in $T$ has the following exact coefficients.

| $n$ | Quadratic coefficient | Linear coefficient | Constant | Discriminant |
|---:|---:|---:|---:|---:|
|5|$4049/225$|$-2949/50$|$4847/100$|$-232603/22500$|
|6|$391/16$|$-177/2$|$167/2$|$-2639/8$|

Both differences are strictly positive. This eliminates every tuple failing the claimed strict quadratic conditions. In particular, in every packing of an input meeting the threshold,
$$
 \sum_i r_i=D=2R-n,\qquad
 E\ge E_{\rm pack}=1+\tfrac12\sum_i r_i^2.
$$

## 12. Endpoint control for six rows and stability for five rows

### 12.1. Six rows

For $n=6$, $W_0=91/2$, §11.2 gives
$$
 \Lambda_1,\Lambda_6\le6\rho-R\le s,\qquad
 s=\frac{5R}{91}=\frac{5(6+D)}{182}.
$$
On the original passage densities we have $C_2(1)\le\Lambda_1$ by evaluating the first row at its right endpoint. Also $1-C_5(T-1)\le\Lambda_6$, since the support of the original last density starts at or before $T-1$. Pack rows 2 and 5 first against the two end intervals, preserving exactly these two masses by §11.3. Their starts become $1-C_2(1)$ and $T-2+(1-C_5(T-1))$. Pack the remaining rows without changing those starts. This gives $r_1,r_5\le s$.

The strict quadratic case of §11.5 is the only possibility. If $D\ge5s$, the least sum of squares with these two upper bounds is obtained by setting the two end entries equal to $s$ and equalizing the three others. Indeed the unconstrained mean is at least $s$, and moving mass from a larger middle entry to a smaller unsaturated end entry decreases the sum. Thus
$$
 E\ge1+s^2+(D-2s)^2/6.
$$
The difference
$$
 \frac{91}{2}\left(1+s^2+\frac{(D-2s)^2}{6}\right)-(6+D)^2
 =\frac{12683}{2184}D^2-\frac{2969}{182}D+\frac{1052}{91}
$$
has discriminant $-29/12$ and is positive. If $D\le5s$ then $D\le150/157$. The general bound $E\ge1+D^2/10$ gives a difference
$$
 \tfrac{91}{2}(1+D^2/10)-(6+D)^2
 =\tfrac{71}{20}D^2-12D+\tfrac{19}{2}.
$$
It is decreasing up to $150/157$ and has value $62881/49298>0$ there. Both cases contradict $W_0 E\le4R^2=(6+D)^2$.

### 12.2. Five rows and the available square error

Let $n=5$, $W_0=33-1/150=4949/150$, $D=5-2T$, $D_*=8/5$ and
$$
 \mathcal S=E-E_{\rm pack},\qquad \sigma^2=\frac{2E}{150\cdot33}.
$$
The cost saving $\mathcal S$ includes the original passage loss. For every final packing of §11.3, §11.5 and direct expansion give
$$
 \begin{aligned}
 \sum_{i=1}^4(r_i-D/4)^2+\frac{25}{132}(D-D_*)^2+2\mathcal S
 &=2E-\frac{2(5+D)^2}{33}\\
 &\le\sigma^2 .
 \end{aligned}
$$
Since $R\le4$, first use $\sigma^2\le128/(4950W_0)$ to get $|D-D_*|<0.065$. Then $5+D<6.665$. Substitution of $\sigma^2\le2(6.665)^2/(4950W_0)$ gives $|D-D_*|<0.06$. One further substitution gives
$$
 \sigma^2\le\frac{2(6.66)^2}{4950W_0}
           =\frac{36963}{68048750}<0.0234^2.
$$
These terminating decimals are exact rational bounds. In particular $1.67<T<1.73$.

### 12.3. Leaving each interior row until last

Use a separate packing for each $i=2,3,4$. Pack both sides toward $i$, leaving its original density unchanged until the last operation. At that operation take a unit arc minimizing the incident cost over all circular placements. This costs at most the placement with the prescribed overlap in §11.3. Such an arc exists by continuity.

The two neighboring displacements $r_L,r_R$ lie strictly between $2-T$ and 1. A sufficiently small shift changes them by opposite amounts, with their sum fixed and the integer $k$ unchanged. The local energy is quadratic, so optimality gives $r_L=r_R$. Equivalently the two endpoint values of the unit cost $w$ are equal. Denote this level by $c$.

For clarity, take the final arc to be $[0,1]$ in local circular coordinates. The neighboring arcs start at $-1+r_L$ and $1-r_R$. We have
$$
 r_L,r_R\in[D/4-\sigma,D/4+\sigma],\qquad r_L+r_R<1.
$$
Inside $[0,1]$ the derivative of $w$ is $-1$ up to $r_L$, zero until $1-r_R$, and $1$ from there to 1. Outside, the following arc contributes slope $1$ up to $2-r_R$ and the preceding arc contributes slope $-1$ after $T-1+r_L$. Overlapping portions cancel. Thus $w\le c$ inside and $w\ge c$ outside. On each side of both endpoints the absolute deviation from $c$ dominates the distance to the nearer endpoint truncated at
$$
 \ell=\min(r_L,r_R,1-r_L,1-r_R,T-2+r_L,T-2+r_R).
$$
Indeed on the inner arc the two ramps have lengths $r_L,r_R$. On the outer arc the ramps persist for at least the minimum of the other four lengths, with a constant middle portion. In particular
$$
 \ell\ge\tfrac12-D/4-\sigma>0.0616>2\sigma.
$$

Let $z_i$ be the mass of the original $f_i$ outside the chosen arc. The hole mass inside is also $z_i$. After subtracting the level $c$, both terms in the saving are nonnegative. On either side of the boundary, inner or outer, the mass within distance $s$ of the two endpoints is at most $2s$. Integrating the truncated distance gives a total saving at least
$$
 2\int_0^\ell(z_i-2s)_+\,ds.
$$
If $z_i\ge2\ell$ this is at least $2\ell^2>\sigma^2/2$, impossible. Thus the last saving is at least $z_i^2/2$. This argument pays separately for the exterior excess and the interior holes.

### 12.4. Fixed comparison intervals

For one common reference use the projected unit intervals $I_i$ starting at $(i-1)(1-D/4)$ modulo $T$. Let
$$
 p_i=\tfrac12\int_0^T|f_i-\mathbf1_{I_i}|
     =\int_{I_i}(1-f_i)=\int_{I_i^c}f_i.
$$
In the packing leaving $i$ last, a real lift of its final start differs from the reference start by $-\sum_{a<i}(r_a-D/4)$. Since the four errors sum to zero, the absolute value is at most
$$
 \sqrt{\frac{(i-1)(5-i)}4}\left(\sum_{a=1}^4(r_a-D/4)^2\right)^{1/2}.
$$
This follows by subtracting the mean from the indicator vector of the first $i-1$ indices. The total variation between two unit arcs is at most the absolute shift. Combining this with $z_i^2\le2\mathcal S$ by Cauchy–Schwarz gives
$$
 p_i\le\sqrt{1+\frac{(i-1)(5-i)}4}
       \sqrt{\sigma^2-\frac{25}{132}(D-D_*)^2}.
$$
Each inequality refers to the same original density and its fixed comparison interval, although the packing used in its proof depends on $i$. Since $\sqrt7+\sqrt2<4.08$,
$$
 \boxed{p_2+p_3+p_4\le
  4.08\sqrt{\sigma^2-\frac{25}{132}(D-D_*)^2}.}
 \tag{V22}
$$

## 13. The no-descent path in five rows

### 13.1. Physical conditional costs after passage

Put $a=(T-1/2)/2=1-D/4$. The middle reference intervals are
$$
 I_2=[a,a+1],\qquad I_3=[0,1/2]\cup[T-1/2,T],\qquad
 I_4=[T-a-1,T-a].
$$
Write $x=\min\operatorname{supp} f_2$ and $y=\max\operatorname{supp} f_4$ for closed supports. The hypothesis $J=0$ supplies a path of physically increasing ranks. The image intervals of its chosen consecutive atoms occur in order. Hence there is a
$$
 t\in\operatorname{supp} f_3,\qquad x\le t\le y.
$$
We have $x\le a+p_2$ and $T-y\le a+p_4$ by the holes at the ends of the reference intervals. By §12, both upper bounds are below $0.65$, so $y>1/2$ and $x<T-1/2$.

If the initial $t$ lies below $1/2$, replace it by the last support point of $f_3$ in $[0,1/2]$. If it lies above $T-1/2$, replace it by the first support point in $[T-1/2,T]$. Each choice preserves $x\le t\le y$. Use the new $t$ in all the following estimates.

Apply the physical conditional bound of §11.3 at $x$ and $y$, using the density upper bound one on the outer rows. Apply it at $t$, at the right end of the first row and at the left end of the original fifth row. The last endpoint is at most $T-1$. This gives
$$
 \begin{aligned}
 \Lambda_2+\Lambda_4
 &\ge2-\int_0^x(1-f_3)-\int_y^T(1-f_3),\\
 \Lambda_1+\Lambda_3+\Lambda_5
 &\ge2+C_2(1)-C_2(t)+C_4(t)-C_4(T-1).
 \end{aligned}
$$
The maxima here belong to the physical word before packing. In particular the first line uses the bound $1-x$ on the preceding mass to the right of $x$, and $1-(T-y)$ on the following mass to the left of $y$.

### 13.2. Counting the holes once

Set
$$
 L_3=\int_0^{\min(x,1/2)}(1-f_3),\qquad
 R_3=\int_{\max(y,T-1/2)}^T(1-f_3).
$$
Then $\int_0^x(1-f_3)\le L_3+(x-1/2)_+$. We claim
$$
 C_2(1)-C_2(t)-\int_0^x(1-f_3)
 \ge \tfrac32-a-t-p_2-L_3-(1/2-t)_+.
$$
For $t\le a$, the interval $[a,1]$ contributes at least $1-a-p_2$, and $(x-1/2)_+\le(t-1/2)_+$. This gives the claim. For $a\le t\le1$, the deficit in $[t,1]$ and the hole of length $(x-a)_+$ starting at $a$ are disjoint up to endpoints because $x\le t$. Their sum is at most $p_2$. Also $(x-1/2)_+\le a-1/2+(x-a)_+$. For $t\ge1$, use $C_2(1)-C_2(t)\ge1-t$ and $(x-a)_+\le p_2$. These are all cases.

Reflection in $T/2$ gives the corresponding lower bound for $C_4(t)-C_4(T-1)-\int_y^T(1-f_3)$ with $t$ replaced by $T-t$, $p_2$ by $p_4$ and $L_3$ by $R_3$. By the choice of the support point,
$$
 L_3+R_3+(1/2-t)_++(t-T+1/2)_+\le p_3.
$$
Indeed if $t<1/2$, the interval from $t$ to $1/2$ has no mass in its interior and is disjoint from the initial hole counted up to $x$. The reflected statement holds at the other end. All four charges are inside $I_3$. This is why the support point must be moved before counting the holes.

Adding the estimates, using $2a=T-1/2$ and $D=5-2T$, gives
$$
 \boxed{\sum_{i=1}^5\Lambda_i
 \ge\tfrac52+D-(p_2+p_3+p_4).}
 \tag{V23}
$$

### 13.3. The final strict comparison

On the other hand, $\sum_i\Lambda_i\le5\rho\le20(5+D)/W_0$. Put $d_0=D-D_*$. From (V22)–(V23),
$$
 0<\tfrac{41}{10}-\frac{132}{W_0}
 \le -(1-20/W_0)d_0+
       4.08\sqrt{\sigma^2-\tfrac{25}{132}d_0^2}.
$$
Cauchy–Schwarz would imply
$$
 \left(\tfrac{41}{10}-132/W_0\right)^2
 \le\left[\tfrac{132}{25}(1-20/W_0)^2+(408/100)^2\right]\sigma^2 .
$$
With the upper bound $36963/68048750$ for $\sigma^2$, the left side minus this enlarged right side is exactly
$$
 \frac{733634210192071}{2083363602873437500}>0.
$$
This contradiction rules out $J=0$ in the last remaining case. Combined with §10, it proves $J=1$ at every physical maximizer in the stated ranges.

## 14. Returning from the auxiliary optimum to the physical maximizer

We now know that the original physical maximizer has $J=1$. By §9 every maximizer of (V5) has only good atoms and a principal atom in each row of its positive support. The original mass vector need not have been selected as an auxiliary maximizer. This section addresses that distinction.

### 14.1. The non-strict comparison and its equality case

Let $b_0\le b$ be the excess on the actual positive support of the physical input. Choose an arbitrary maximizer of (V5), losing $s_0$ of those atoms. Its excess is $b'=b_0-s_0$. The surviving positive atoms are good also in the original lift, at the same heights, by §4.2. When $s_0=0$ the two support graphs coincide. A principal atom is characterized by absence of incident inversions on a positive support. Consequently all the structural conclusions then hold for the original masses.

For $s_0>0$ apply (A2) to the auxiliary positive support. At least one principal atom per row is excluded from the participant counts, and the two participant sets in any row are disjoint. With $t_i$ the smaller count on edge $i$ we have $2\sum_i t_i\le b'$. The combined deletions preserve every anchor and yield a member of the original family $\mathscr L_0$. The terminal cost is zero. Hence
$$
 D^2\le G_N(\lfloor b'/2\rfloor)e,\qquad
 W'=\frac{(n+D)^2}{1+e}\le n^2+G_N(\lfloor b'/2\rfloor)
$$
by Cauchy–Schwarz, also when $e=0$.

If $\lfloor b'/2\rfloor\le K$ from (A3), the full comparison is
$$
 n^2+G_N(K)\le W
 \le \frac{(n+D_{\rm orig})^2}{1+e_0}
 \le W'\le n^2+G_N(\lfloor b'/2\rfloor)
 \le n^2+G_N(K).
$$
Here $D_{\rm orig}$ is evaluated on the original masses with the fixed family of §4.1. All inequalities are equalities. In particular the physical input is itself a maximizer of (V5). Section 9 applies to **every** such maximizer, so it applies to the original support without losing any atom. This resolves the non-strict case without assuming the desired conclusion about the physical support.

For odd $n$ this comparison covers all losses. For even $n$ it covers every loss except possibly
$$
 \boxed{b=4a+3,\qquad b_0=b,\qquad s_0=1.}
$$
Indeed $b'\le b-1$, and when $b\equiv3\pmod4$ we still have $\lfloor(b-2)/2\rfloor=2\lfloor b/4\rfloor$. The exceptional case therefore requires the physical input to have used the entire budget.

### 14.2. Restoring the one lost address

Let $x$ be the lost atom and $i$ its row. In the remaining argument all masses, unless explicitly qualified, are those of the **original physical maximizer**. Use its original lifted heights. The surviving set has a principal atom in each row, since it is the positive support considered in §9 and all heights there agree with the original ones. Changing the weights on this set to other strictly positive weights does not affect its inversion graph.

Restoring $x$ cannot destroy a principal atom in its own row, since only different rows are compared. If $x$ were bad, it would invert against every atom of the following row, all of which are good, or against the unit terminal atom when $i=n$. Thus $\lambda_i\ge1$ and $m_i=0$, contrary to (V1) and $\rho<1$ from §4. It follows that all original atoms are good.

Only the two neighbors of row $i$ could now be deficient. The principal atoms of the left neighbor on the surviving set lie below a surviving principal atom in row $i$, and those of the right neighbor lie above it. To destroy both neighboring rows of principal atoms, $x$ would have to lie below a left principal atom and above a right principal atom at the same time. Thus at most one row is deficient.

Suppose one is deficient. By simultaneous reflection of ranks and labels take it to be $j=i+1$. For good atoms this reflection changes $H$ to $J+1-H$, since the reversed prefix cost is the original suffix cost. It preserves all the required comparisons. The last row cannot be deficient when all atoms are good, since its highest atom is then principal. Thus $j+1=i+2\le n$.

Every principal atom of row $j$ on the surviving support must be crossed by $x$. Each had been higher than every surviving atom of row $i$. Consequently $x$ is the highest atom of row $i$ in lifted order. Let $y$ be the **lowest atom of row $j+1$ in lifted order**. The lowest physical rank in that row can be a different atom.

Define
$$
 A=P_j\{v:H_j(v)<H_i(x)\},\qquad
 B=P_j\{v:H_j(v)>H_{j+1}(y)\}.
$$
Since each atom in the deficient row inverts with at least one neighbor and $x,y$ are the relevant extrema, $A+B\ge1$. The neighboring rows still have principal atoms. A highest atom in such a row cannot invert with its preceding row, and a lowest one cannot invert with its following row. This includes the two virtual endpoints. Therefore
$$
 d_i(x)=A,\qquad d_{j+1}(y)=B,\qquad
 A\le\lambda_i\le\rho,\qquad B\le\lambda_{j+1}\le\rho.
$$
In particular $A,B>0$.

### 14.3. Two strict losses

Use the physical quantity
$$
 Z_*=\frac{2R}{E}=\frac4\rho,\qquad 2R=W/Z_*.
$$
It is defined from the physical ratio independently of the auxiliary $Z$. At least one of the two neighboring maxima is at least $1/2$. Apply (A1) with that principal row as the omitted index. Then
$$
 \frac12\le n\rho-2-(2R-n)
       =n-2-\frac{W-4n}{Z_*},
$$
so that
$$
 \boxed{Z_*\ge\frac{W-4n}{n-5/2}>6.}
 \tag{A4}
$$
This strict bound is asserted here only for the even dimensions and budgets of the structural theorem. For $n=6$ the lower bound $91/2$ gives $43/7$. For $n=8$ even the weaker (A3) bound 66 gives $68/11$, while $200/3$ gives $208/33$. For even $n\ge10$ use $W\ge n^2+2$ and $n^2-10n+17>0$. It follows that
$$
 A,B\ge1-\frac4{Z_*}>\frac2{Z_*}.
$$

### 14.4. Remove two atoms without changing the remaining masses

Delete $x,y$, of positive masses $p,q$ respectively. After deleting $x$ the set of addresses is exactly the auxiliary positive support. Every atom of row $j$ survives and has positive mass there. Since $B>0$, $y$ still participates in an inversion with row $j$ on that support. In particular $y$ was not its row's surviving principal atom. Deleting $y$ preserves at least one such atom in that row and can create no inversion in any other row. Thus all rows still have principal atoms of positive mass.

Define $e''$ as the sum of the products of **unchanged original masses** over residual inversions whose endpoints remain, using the **fixed original heights**. The virtual atoms stay fixed and the terminal cost is zero. No new lift or normalization is used. Since $x,y$ lie in the nonadjacent rows $i,i+2$,
$$
 \boxed{e=e''+pA+qB,\qquad e=E-1.}
$$
The two subsets of row $j$ may overlap. A product with $x$ and a product with $y$ are different even when they use the same row-$j$ atom. No product has been subtracted twice. After the removals the real row sums are $1-p$, $1-q$ in the two affected rows and one elsewhere. The physical cost of these unequal rows minus one need not equal $e''$.

### 14.5. Charging the surviving participants

For each edge $\ell$ use the smaller participant count $t_\ell$, deletion $\delta_\ell$ and residual product sum $P_\ell$ in this remaining word. By (A2),
$$
 \delta_\ell^2\le g(t_\ell)P_\ell,\qquad \sum_\ell P_\ell=e''.
$$
This use of (A2) is valid for the two rows of reduced mass. On either side of a surviving principal atom the incoming and outgoing participants are disjoint. Reserving one principal atom in each row, we obtain
$$
 2\sum_\ell t_\ell\le(n+b-2)-n=b-2,\qquad
 \sum_\ell g(t_\ell)\le
 G_N(\lfloor(b-2)/2\rfloor)=:G.
$$
The two-row cuts keep all nonparticipants. In particular they preserve the reserved atoms. The combined deletions leave an ordered lifted subword of mass at least $n-p-q-\sum_\ell\delta_\ell$. It splits at height one into two physically admissible subsequences of the original input. Thus
$$
 2T\ge n-p-q-\sum_\ell\delta_\ell,\qquad
 \boxed{2R-n\le p+q+\sqrt{Ge''}.}
$$
The term $p+q$ accounts for the missing real mass. This estimate requires no lower bound on the sign of $2R-n-p-q$.

### 14.6. Contradiction and conclusion

At the physical maximum $W=2Z_*(2R)-Z_*^2(1+e)$. Applying the two preceding identities gives
$$
 \begin{aligned}
 W&\le 2Z_*(n+p+q+\sqrt{Ge''})-Z_*^2(1+e''+pA+qB)\\
  &=n^2+G-(Z_*-n)^2-(Z_*\sqrt{e''}-\sqrt G)^2\\
  &\qquad+Z_*p(2-Z_*A)+Z_*q(2-Z_*B)\\
  &<n^2+G .
 \end{aligned}
$$
Both final terms are strictly negative by §14.3. But $b=4a+3$ gives $\lfloor(b-2)/2\rfloor=2a$, exactly the allocation in (A3). Thus $W\ge n^2+G$. This contradiction excludes the last possible deficient row.

We have proved the structural theorem for every original physical maximizer. The proof uses only the independently constructed lower bounds and the stated support comparisons. It needs no formula for the optimal allocation at the physical cut. $\square$

## 15. A withdrawn lower bound and checks on the hypotheses

### 15.1. Why the old comparison fails

We withdraw the proposed assertion that $W\ge n^2+G_N(\lfloor(b-1)/2\rfloor)$ holds for both parities. The odd case remains valid in the range of (A3). The proof above uses (A3) throughout. The following equality obstruction explains why the difference matters.

At $n=8$, $b=15$ the withdrawn expression is $64+G_7(7)=71$. If $W\ge71$, the structural theorem already proved using the weaker lower bounds gives all good atoms, two levels and a principal atom in every row. Apply (A2) on the whole physical support in lifted order. Let $L_{\rm all}$ denote the largest lifted retention and put $D=8-L_{\rm all}$. Combining contact cuts and restricting a retained subword to the two levels gives
$$
 71\le W\le\frac{(8+D)^2}{1+e}\le64+G_7(7)=71.
$$
Indeed $D\le\sum_i\delta_i\le\sqrt{G_7(7)e}$. Equality forces $G_7(7)$ to be attained, so all seven smaller participant counts are one. Equality in the last two Cauchy–Schwarz bounds gives $\sqrt e=\sqrt7/8$, all seven costs $1/64$, and $\delta_i=1/8$ throughout. With one participating atom on at least one side, every participant on the other side inverts with it. The deletion is the lesser of the two participating masses and the cost is their product. Equality therefore requires **both** participating masses to be $1/8$ in each contact.

Choose a principal atom of each row as a separator. Between successive separators $i,i+1$ only these two labels can occur, by their order with the other principal atoms. Within that portion the participants form two consecutive blocks in reversed label order, with any nonparticipants before or after them in the ordered direction. For the contact $4,5$ the optimal prefix mass before these two blocks is
$$
 4-3/8-1/8=7/2.
$$
The last subtraction reserves the participating part of row 4. After the two blocks the optimum is $4-3/8=29/8$. Equality requires each of the two height levels to have optimum exactly $(8-7/8)/2=57/16$, strictly between these values. Indeed their optima are each at most $T$ and their sum is at least $L_{\rm all}=2T$.

A division outside the two blocks makes one level too large. A division strictly inside them makes the sum of the two separate optima strictly larger than $L_{\rm all}$. Within the first block, its positive prefix is available on the first level and the full second block is available on the second level. Within the second block use the full first block and the positive suffix of the second. At the join use both full blocks separately. In each case the preceding and following contacts retain their own optima. This proves that equality is impossible. Attainment then rules out the withdrawn bound. This obstruction does not require solving an optimization problem on a particular support.

### 15.2. Zero coordinates and fixed eligibility

Take the physical labels $(5,1,2,3,1,2,3,4)$ and two mass vectors in units of $1/100$,
$$
 (100,1,80,80,99,20,20,100),\qquad
 (100,0,80,70,100,20,30,100).
$$
Both have $J=1$. The residual costs are $0.952$ and $0.940$. The anchors are the first and last addresses. In the first vector the prefix costs are $(1,0,0,0,0,0,0,0)$. In the second, on surviving addresses $1,3,4,5,6,7,8$, the recomputed costs are $(1,1,1,0,0,0,0)$. On the second vector the original eligible family gives $L=3.80$, while using the recomputed heights for eligibility would give $3.50$ even with the original anchors. Keeping the old heights but requiring the newly singleton row 1 as an extra anchor also gives $3.50$. These values follow by maximizing over subsets of the seven positive addresses with the indicated mandatory letters. Width invariance is insufficient to justify changing the objective.

### 15.3. Endpoints and the oriented threshold

In the word
$$
 5_\epsilon,\ 1,\ 2,\ 3,\ 4,\ 5_{1-\epsilon},\ 6
 \qquad(0<\epsilon<1)
$$
unmarked atoms have mass one. Here $J=0$ but $m_6=\epsilon$ in the lift. In the word $2_\epsilon,1,2_{1-\epsilon},3,4,5,6$ we have $J=0$, $\lambda_1=0$ and $\Lambda_1=\epsilon$. This explains the use of the physical endpoint lemma in §11.2.

For the word $3_{0.3},1_{0.4},2_{0.2},3_{0.7},1_{0.6}$ the row masses are $1,0.2,1$. The adjacent cost is $0.18$ and the optimum retained mass is $1.3$. Thus $\eta^2=0.81>4P=0.72$, even though $P<\phi(0.2,1)=0.19$ at both neighbors of the middle row. The reverse threshold is $\phi(1,0.2)=0.04$. This refutes the version checking just the middle mass as the first argument.

### 15.4. The remaining cost and the order of the second deletion

Take this physical word with subscripts in units of $1/16$,
$$
 5_{15}\ 6_1\ 5_1\ 6_{15}\ 7_{15}\ 8_1\ 7_1\ 8_{15}\quad
 1_{16}\ 2_{15}\ 3_8\ 2_1\ 4_1\ 3_8\ 4_{15}.
$$
Delete the atoms $x=2_1$ and $y=4_1$ in positions 12 and 13. Before deletion $J=1$, $E=137/128$, $T=31/8$ and $R=33/8$. The two participating masses in row 3 are $A=B=1/2$ and $p=q=1/16$. In the fixed lift the remaining products sum to
$$
 e''=1/128.
$$
The physical product sum of the remaining submeasures is $E''=121/128$, so $E''-1=-7/128$ would give an impossible negative residual. With the correct definition the retention estimate is sharp on this local example,
$$
 2R-8=\tfrac14=p+q+\sqrt{2e''}.
$$
Dropping the missing mass term would fail.

Move the last atom $4_{15}$ to the beginning of the physical word. Every atom is still good. Now the physically earliest atom of row 4 is principal, whereas its lowest atom in lifted order is $4_1$, which participates in an inversion. This demonstrates the importance of specifying the order in §14.2. Neither example is asserted to maximize the physical ratio.

## 16. Finite checks, reference versions and limits of the result

### 16.1. Scope of the computations

The following counts describe the earlier independent checks on the local verification machine, using Python 3.13.15 with integer and rational arithmetic. They refer to the corrected arguments. They exclude work on other hosts. Several lines count tests of different predicates on the same inputs. Counts of directions, words, edges and states are kept separate. These are finite consistency checks. The universal assertions and the strict comparisons in this paper rest on the proofs above.

**Variations and support changes.** For lengths 2 through 7, the short-word test took every word containing each label from 1 to $n$, for every $2\le n\le\text{length}$. Each row had integer mass 12 divided as evenly as possible among its letters, followed by normalization. Additional nonuniform and rotated examples used row totals 1,000 and 4 through 10 labels.

| Test | Count |
|---|---:|
| Exhaustive short words | 52,602 |
| Additional weighted and rotated inputs | 12,096 |
| Adjacent residual comparisons | 570,442 |
| Truncations about a principal row | 336,019 |
| Simultaneous removals in (V12) | 129,396 |
| Strictly improving directions detected by violation of (V1), (V2) | 1,183 and 30 |
| Short words with $J=0$, including those without a last-row principal atom | 3,208, of which 1,427 lacked one |

Among the short words, 15,368 inputs with $J=1$ and $e_0<1$ were used for the fixed-family comparison. In each row the options were to keep the masses or to move the full mass of one atom to another atom of that row. There were 164,785 states satisfying the cost constraint. They lost zero, one, two or three atoms in 15,368, 68,994, 68,613 and 11,810 cases respectively. There were 618,479 two-sided truncation tests for (V10). Recomputing the lift changed individual maxima in 997 cases, including 432 changes of the terminal term. The widths and the sum including the terminal term agreed. For 55,738 directions detected by (V7) and 10,524 detected by (V8), a feasible strict improvement was checked. These tests of necessary conditions did not classify the other states as maxima.

**Masses and deficiency.** For $(T,s)=(6,2),(5,3),(6,3),(4,4),(3,5),(3,6)$ take nonempty subsets of the $T$ unit cells in each of $s$ rows, with a common rescaling when needed. This gave 468,888 arrays. There were 5,269 checks under (V14) and 6,677 under both orientations of (V15), including 4,279 with unequal masses. In the tests of deficient rows there were 1,544 checks of (V13), 825 of (V16), 200 of (V17), 213 of the isolated-row estimate leading to (V18), and 322 checks of (V19)–(V20) with the required parameter hypotheses. For (V21) there were 1,253 run tests of lengths 2 through 6, including 706 with exterior contacts.

**Physical packing.** A unit interval used $S$ cells on a circle of $M$ cells. With the end starts fixed, every choice of the interior starts was tested. For five rows use $1\le S\le8$ and $S\le M\le3S$, together with $(10,17),(20,34),(30,51),(40,68)$. For six rows use $1\le S\le5$ in the same range, together with $(6,13),(7,15),(8,17),(9,19)$. Among 685,292 and 549,286 placements respectively, 4 and 22 reached the respective ratio thresholds. All such placements were in the strict quadratic case. All 22 six-row placements violated the joint endpoint requirement.

The supplementary five-row tests included 3,402 density configurations, 1,404 meeting the high-ratio condition, and 4,212 last-row placements for the three interior indices. The 2,394 checks of (V23) comprised 756 left, 1,386 middle and 252 right cases for the support point. In 960 cases the conditional lower bounds already contradicted the variation bound. In the physical-word tests 30 five-row inputs with $J=0$ meeting the threshold, totaling 3,600,000 atoms, failed (V2). The exact last placements used a 16-fold grid refinement to accommodate fractional minimizing starts. The separate six-row checks included 7,252 zero-descent words, 7,162 with positive energy. The 45 high-ratio words, totaling 378,000 atoms, failed the physical endpoint requirement.

**Lower bounds and the return to physical masses.** There were 10,076 direct construction tests for (A3). Of these, 5,440 used odd $n=5,7,9,11$, balanced base counts 0 through 3 and all choices of the larger entries. Another 1,512 used even $n=6,8,\ldots,16$ and mirrored assignments with base counts 0 through 5 and even central count. The remaining 3,124 included the specified budget endpoints. These tests and the four eight-row witnesses of §2.2 covered 723,064 atoms. For $5\le n\le32$, $1\le b\le100$, and losses from 1 through $b$, the 141,400 budget comparisons left 350 exceptions to the direct comparison, exactly the even-row one-loss case at $b\equiv3\pmod4$.

A separate enumeration of 411,462 words on 3 through 6 rows of length at most 8 gave 473 supports with the required principal structure. There were 15,771 insertion tests, 888 all-good examples with deficiency, 588 rotations and 2,360 contact checks. A structured test of the two deletions used 3,960 inputs on 6, 8, 10 and 12 rows with $b\equiv3\pmod4$, including 3,168 in the theorem's ranges, and 31,680 contact checks. Of the 3,960 inputs, 814 met $Z_*>6$ and $\max(A,B)\le4/Z_*$. Of these, 547 also passed (V1)–(V2), including 356 in range. Omitting $p+q$ failed in all 3,960 tests before the Cauchy–Schwarz relaxation and in 1,052 after it. These were local checks of the argument, with no assumption of physical extremality. The cut obstruction of §15.1 was also tested at 1,024 divisions. The 473 supports were counted as distinct label words in lifted order. The 588 rotation cases count insertion examples admitting a suitable cut, with one count per example irrespective of the number of admissible cut positions.

**Scalar thresholds.** The initial 18 rational parameter checks were extended through $n=512$, with 511 combinations of dimension and lower-bound case, 511 checks at $J=2$ and 129,810 at $3\le J\le n-1$. The polynomial and monotonicity arguments in §§7 and 10 cover all larger dimensions.

**Checks during manuscript preparation.** On the local verification machine the 52,602 short words were enumerated again to verify the path and height identities, including 72,903 individual terminal comparisons. The count of 1,427 zero-descent words lacking a last-row principal atom was reproduced. Direct weighted-subsequence and product-sum computations checked 16 lower-bound witnesses from §2, including the four variants in §2.2 and the 9,598-atom input at five rows. The 511 threshold cases and the 129,810 comparisons for three or more descents were checked again. The 141,400 budget comparisons and both complete circle grids were repeated as well. The latter used the inverted areas of unit-cell pairs directly, counting a coincident pair at half area, before comparing the qualifying placements to the quadratic expression. The scalar quadratics, the strict margin in §13.3, all three eligibility choices for the second vector in §15.2 and the unequal-mass example in §15.3 were also recalculated. Both orders of the 15-atom example in §15.4 were checked directly from prefix and suffix recursions, weighted subsequence maxima and the remaining products. The repeated checks are not added to the historical counts.

### 16.2. Reference versions

The following English research manuscripts, both audited versions dated 24 December 2026, were used to check definitions and proof dependencies. The identifiers refer to their exact UTF-8 byte sequences.

**[G]** *Sharp ordered trimming at every finite atom budget and a six-variable reduction for prescribed label sizes*. See §§1.1, 2.1–2.3, 3 and 4.1 for the word model, attainment, contacts, the lift and the two-row estimate (G11). Here the simultaneous variation chooses a maximum-cost atom in each row independently. The small-dimensional reduction is proved above without invoking a large-dimension formula. This version has 112,643 bytes and 1,462 line feeds. Its SHA-256 is `a035a29a664d4454727a618f675cdff1b81184312154ff2a12f409461d988981`.

**[F]** *Sharp constants for ordered trimming with a finite budget of labelled atoms*. See §§1.1, 2.1, 2.3, 3 and 4.1–4.2 for the word and passage conventions, interval packing, branch separation and the method of leaving one row until last. Sections 11–13 above give the scalar and endpoint arguments for the present thresholds. This version has 94,922 bytes and 1,264 line feeds. Its SHA-256 is `b9332dd7d71b0d76b5aba29bd227fa053c2389e50d7ea109e66078f361e9f131`.

### 16.3. Scope and status

The structural theorem concerns the specified dimension and budget ranges. This manuscript leaves the optimization after the structural reduction, the sharp constants for general budgets and any unresolved smaller budgets outside its scope.

**Research in progress.** The corrected mathematics has received independent written review and exact finite checks on the local verification machine. The two-atom return in §14 has separately passed independent mathematical review. This English manuscript has passed an independent full-text mathematical audit. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.
