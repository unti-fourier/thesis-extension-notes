# Ordered trimming for seven labels at every finite atom budget

**A direct proof, extremal words and restrictions on splitting an atom**

Extension 5 · English research manuscript · Work in progress · 25 December 2026

**Status.** Separate independent written mathematical checks covered the upper bound and equality structure, then the weights, interleavings and counts. The second check assumed the structural conclusions that are proved in §§3–7. The complete English draft and both appendices passed an independent mathematical audit. The reviewer confirmed all 16 clarifications and reproduced the results of Appendices A and B. A second reviewer has yet to check the final changes against the draft. Exact correspondence with the individual samples used in earlier checks remains unverified (HOLD). This work in progress has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority and public availability of the companion manuscripts have not been established.

## Abstract

Consider seven independent real random variables with finitely supported laws. Ordered closed intervals retain a maximum mass $T$. Let $E$ be the sum of the six probabilities that a sample from one law exceeds a sample from the next. We determine the greatest value of $(7-T)^2/E$ for every total atom budget and describe all maximizing words and their positive real weights. A single energy estimate, followed by a choice of asymmetric quantiles, gives the structure needed for the upper bound. The proof applies directly to candidate inputs and requires no prior existence theorem for maximizers.

For positive excess, the maximizing words interleave the two ordered components described below. An extra atom can split one letter, with a precise interval of admissible weights. The number of completed main letters decides the unsplit problem through 82 extra atoms, fails at 83 and 84, works again at 85 and 86, and fails thereafter. The even budgets requiring a counting correction form three arithmetic progressions with common difference 48. The size of the correction depends on the budget. At 20 extra atoms there are 10,705,300 maximizing words using the budget exactly. Of these, 1,972,288 have a proper restriction on the split ratio, all at main letters.

## 1. Problem, results and scope

### 1.1. Masses, cuts and words

For $1\le i\le7$ let $X_i\sim P_i$ be independent, with each $P_i$ a finitely supported probability law on $\mathbb R$. Call label $i$ a row. Omit zero masses and merge coincident atoms within a row. Count a position occupied by several labels once for each such label. For an integer $b\ge0$ impose
$$
 \sum_{i=1}^7 \#\operatorname{supp}P_i\le 7+b .
$$
Take $-\infty=u_0\le u_1\le\cdots\le u_7=+\infty$. Each interval is closed and intersected with the real line. Put
$$
 E=\sum_{i=1}^6\Pr(X_i>X_{i+1}),\qquad
 T=\max_u\sum_{i=1}^7 P_i([u_{i-1},u_i]),\qquad R=7-T,
 \qquad C_{7,7+b}=\sup_{E>0}\frac{R^2}{E}.
$$
A repeated finite cut can retain a singleton. Equal infinite endpoints give an empty interval. Even an empty row in a retained selection leaves the order constraint in force. Only consecutive labels are compared, with zero cost at a tie.

The **physical word** lists the atoms by increasing position, breaking ties by increasing label. Write $i_w$ for a letter with label $i$ and weight $w$. For any subword $A$ write $T(A)$ for the largest weight of a nondecreasing subsequence of labels, allowing the empty subsequence. The original $T$ equals this quantity on the full word. A cut retains an ordered subsequence. Conversely, place the $i$th internal cut at the greatest selected position with label at most $i$, using $-\infty$ when this set is empty. These cuts retain every selected letter.

The energy $E$ is the sum of products of weights over pairs in which $i+1$ precedes $i$. Thus replacing the expanded positions by distinct ranks in $(0,1)$ preserves $T$ and $E$. Every row is nonempty, so $E=0$ exactly when $T=7$. We always have $1\le T\le7$. Reflection reverses the physical word and replaces each label $i$ by $8-i$, carrying the weights along. It preserves both statistics. Consecutive subdivision at distinct ranks into positive parts of the same label also preserves both, since an optimum using one part can keep them all.

We count expanded **label strings** that admit at least one maximizing assignment of positive masses. Coordinate choices, choices of tied positions and variations of the masses within one string do not multiply the count. Reflection-related strings are counted separately unless they coincide. To recover all ties, group consecutive letters into strictly increasing blocks and give one common position to each block, increasing between blocks. These are exactly the groupings that expand back to the given word under our conventions.

### 1.2. Sharp ratio and equality theorem

For $t\ge0$ put $g(t)=2t/(t+1)$. For nonnegative integers write
$$
 \delta_r=g(r+1)-g(r)=\frac{2}{(r+1)(r+2)},\qquad
 G_6(6r+s)=6g(r)+s\delta_r,\quad 0\le s<6.
$$
The increments $\delta_r$ of $g$ are positive and strictly decreasing in $r$. Thus the maximum of $\sum_{i=1}^6g(t_i)$ over nonnegative integer entries with sum at most $k=6r+s$ is $G_6(k)$. Transferring one unit from a larger entry to a smaller one strictly improves the sum if the entries differ by at least two. The maximizing allocations use all $k$ units and have $s$ entries $r+1$ and $6-s$ entries $r$. We call these allocations balanced.

**Theorem 1.** For every integer excess budget $b\ge0$,
$$
 \boxed{
 C_{7,7+b}=
 \begin{cases}
 9,& b=0,\\[1mm]
 \displaystyle\frac{49+G_6(\lfloor(b-1)/2\rfloor)}4,& b\ge1 .
 \end{cases}}
 \tag{1}
$$
Both the upper budget and the requirement of exactly $7+b$ atoms give this maximum. Positive rational masses at distinct integer positions suffice for attainment.

The following values illustrate the transition between the two earlier ranges and the adjacent pairs of equal values.

| Excess $b$ | $k$ | Sharp ratio |
|---|---:|---:|
| 0 | — | $9$ |
| 1, 2 | 0 | $49/4$ |
| 3, 4 | 1 | $25/2$ |
| 5, 6 | 2 | $51/4$ |
| 17, 18 | 8 | $167/12$ |
| 19, 20 | 9 | $14$ |
| 21, 22 | 10 | $169/12$ |
| 23, 24 | 11 | $85/6$ |
| 25, 26 | 12 | $57/4$ |

For $b\ge1$ the integer $k$ in the table and the related quantities are defined by
$$
 k=\lfloor(b-1)/2\rfloor=6r+s,\qquad L=G_6(k),\qquad K=49+L,
 \qquad T_*=\frac72-\frac L{14}.
 \tag{2}
$$
For a positive-energy input write $W=4R^2/E$. In particular $W$ refers to one word. The target is $K$.

**Theorem 2.** For $b\ge1$ every maximizing word is an order-preserving interleaving of the components in §2 for a balanced allocation of $k$, subject to the weighted prefix test (G) in §8. For $b=2k+1$ the weights of each maximizing string are unique. For $b=2k+2$ one may leave the last atom unused or subdivide exactly one component letter into two positive pieces consecutive in that component. Exact use requires the subdivision. The interval in (H) and its reflected form give all admissible weights. The characterization includes arbitrary physical ties via §1.1.

**Theorem 3.** For the unsplit words the main-letter test (I) in §9 is necessary. It suffices for every balanced allocation exactly when $k\le40$ or $k=42$. In the other cases the two tests in (J) complete the decision. A proper positive restriction on the split ratio of some contact letter occurs exactly when
$$
 k=41\quad\text{or}\quad k\ge43\ \text{and}\ k\not\equiv18\pmod{24}.
 \tag{3}
$$
Let $O_k$ count the maximizing strings at excess $2k+1$. At excess $2k+2$ the exact-use count is
$$
 E_k^{\rm word}=2(7+2k)O_k-\Delta_k,\qquad
 \Delta_k>0\ \Longleftrightarrow\
 k\in\{40,42,44\}+24\mathbb Z_{\ge0}.
 \tag{4}
$$
Here $E_k^{\rm word}$ is a count. Sections 10–11 give the split analysis and the recurrence for both counts, including reflection. At $b=0$ there are 28 maximizing permutations and no reflection-fixed one.

### 1.3. Relation to the companion manuscripts

The sharp values overlap earlier work. [V, Theorems 1–2] treats $6\le b\le18$ for seven labels, including equality. Its §1.3 describes the adjoining five-extra-atom result. For seven labels and $b\ge19$, [S, §1] proves a structural theorem for every physical maximizer and [C, §1] gives the sharp value, positive rational attainment and agreement between upper and exact budgets. [C, §10] leaves a classification of all equality cases outside its scope. [X, Theorem 1] concerns six labels with $6\le b\le191$.

Here we give a common direct argument, including the small budgets. We develop the equality and enumeration results across the whole range, in particular beyond $b=18$. We include the needed arguments for earliest-path deletion, the circular estimate and two-row contacts from [V, §§3–5 and 7–8]. The direct proof is independent of the structural theorem in [S], the optimum in [C] and the six-label result. We make no claim of priority.

## 2. A construction and the zero-excess case

### 2.1. The two components

For a balanced allocation $t=(t_1,\ldots,t_6)$ set
$$
 d_i=\frac{g(t_i)}7,\qquad
 \lambda_i=\frac{2}{7(t_i+1)},\qquad d_i=t_i\lambda_i,
 \qquad D_H=d_1+d_2+d_3,\qquad D_L=d_4+d_5+d_6,
 \qquad c=\frac{1+D_H-D_L}{2}.
 \tag{5}
$$
Start with four **main letters** in each component,
$$
 H=(1_1,2_1,3_1,4_c),\qquad Q=(4_{1-c},5_1,6_1,7_1).
$$
The high component $H$ is placed later and the low component $Q$ earlier in the first witness. These names continue to denote the same components when we interleave them. For $1\le i\le6$ deduct $d_i$ from the main masses of $i$ and $i+1$ in their common component. Insert between them the **contact**
$$
 \big((i+1)_{\lambda_i},\,i_{\lambda_i}\big)^{t_i}.
 \tag{6}
$$
If $t_i=0$ nothing changes. The two shares of label 4 pay separately for contacts 3 and 4. Each row has total mass one.

All ordinary main masses exceed $1-4/7$. The central mass in $H$ is
$$
 c-d_3=\frac{1+d_1+d_2-d_3-d_4-d_5-d_6}{2}.
$$
For $r=0$ all $d_i\le1/7$, giving at least $3/14$. For $r\ge1$ we have $1/7\le d_i<2/7$, giving strictly more than $1/14$. Reversing the indices proves the same positivity for $1-c-d_4$.

In a contact at least one letter from each of the $t_i$ disjoint inverted pairs must be deleted. Removing one side everywhere in that contact realizes loss $d_i$. The choices in successive contacts fit together with all main letters. The energy within contact $i$ is
$$
 \frac{t_i(t_i+1)}2\lambda_i^2=\frac{g(t_i)}{49}.
$$
The two pure optimum weights are
$$
 T(H)=3+c-D_H=T_*,\qquad T(Q)=4-c-D_L=T_*.
$$
Place all of $Q$ before all of $H$. A nondecreasing selection meeting both components can use only 4s, of total weight at most one. The cross-component costs are $1-c$ from low 4s before high 3s and $c$ from low 5s before high 4s. Hence
$$
 T=T_*,\qquad R=K/14,\qquad E=1+L/49=K/49,\qquad W=K.
$$
There are $8+2k$ positive atoms. If one further atom is required, split a letter consecutively in physical order into two positive rational parts. This proves attainment of the proposed lower bound without using an upper bound.

### 2.2. A witness at the transition

At $b=19$, take $t=(2,2,2,1,1,1)$. The expanded string and the numerators of its weights in units of $1/42$ are
~~~text
45456567671212123232343434
12 6 6 30 6 6 30 6 6 36 34 4 4 4 4 26 4 4 4 4 26 4 4 4 4 16
~~~
Each label has numerator sum 42. Here $T=3$, $R=4$, $E=8/7$ and $R^2/E=14$. Subdividing the initial 4 into consecutive 4s with numerators 1 and 11 gives exact use at $b=20$.

### 2.3. Seven atoms

A path chooses one atom in every row in label order. A descent is a decrease in physical rank from one choice to the next. Let $J$ be the smallest possible descent count. Independent sampling makes $E$ the mean descent count, so $J\le E$.

At $b=0$ the path is unique, $E=J$, and the word is a permutation. Its $J+1$ increasing runs in label order give $T\ge\lceil7/(J+1)\rceil$. For $J=1,\ldots,6$ this bounds the ratio by $9,8,25/3,25/4,5,6$, respectively. The value 9 requires exactly one descent and $T=4$. The descent must follow label 3 or 4. In the former case interleave the chains $123$ and $4567$. The optimum is four plus the largest excess of the first chain's prefix count over the second's, including the empty prefix. Thus the first chain may never lead. There are $\binom73-\binom72=14$ such paths, by exchanging the two steps up to the first lead in each forbidden path. All have the required descent. Reflection gives the other 14 and exchanges the two classes. This proves the assertions at zero excess.

## 3. An energy bound for every excess budget

We work with $b\ge1$, $E>0$ and a word satisfying $W\ge K$. We first prove
$$
 \boxed{E<34/25.}\tag{A}
$$
The descent count, the number of atoms on shortest paths and the size of the least mass are unrestricted in this section.

### 3.1. A circle of length $T$

We derive the estimate [V, (N11)–(N12)] to specify its hypotheses. Associate to a physical letter $x$ of mass $a_x$ the interval $[r_x-a_x,r_x]$, where $r_x$ is the largest weight of a nondecreasing subsequence ending there. The left endpoint is the largest compatible weight strictly before $x$. Intervals in one row have disjoint interiors and total length one. When a letter of row $i$ precedes one of row $i+1$, its right endpoint does not exceed the other's left endpoint.

All intervals lie in $[0,T]$. Let $m_i$ be the first moment of density one on the union of intervals of row $i$. Write $E_i=\Pr(X_i>X_{i+1})$ and $D_i=m_{i+1}-m_i+TE_i$. The moment of a unit mass of density at most one on $[0,T]$ lies between the moments for $[0,1]$ and $[T-1,T]$. Thus
$$
 R-TE\le 6-m_7+m_1-TE=\sum_{i=1}^6(1-D_i).
 \tag{7}
$$

Identify the endpoints of $[0,T]$. In the left row of one edge, list interval lengths $a_j$, right endpoints $e_j$ and succeeding gaps $z_j$ in circular order. Put $h=T-1=\sum_jz_j$ and take residues $[\,\cdot\,]_T$ in $[0,T)$. Define
$$
 \phi(y)=\sum_j a_j\big(a_j/2+[y-e_j]_T\big).
$$
For the indicator density $f$ of the right row we have $D_i\ge\int\phi f$. Indeed the unwrapped expression $a_j/2+y-e_j$ measures distance from the midpoint. Where $y<e_j$, the interval order implication forces the corresponding physical inversion, which supplies the extra $T$ upon wrapping. Endpoints are immaterial to the integral.

The potential increases with slope one between endpoints and drops by $Ta_j$ at $e_j$. Its shifted starting values satisfy
$$
 v_j=\phi(e_j+)-1/2=\sum_\ell z_\ell\sum_{\nu\in(j,\ell]}a_\nu.
 \tag{8}
$$
The inner indices follow the circular order, with an empty set for $\ell=j$. To see this, cut at $e_j$ and sum the forward distances from all endpoints to the cut. The interval lengths and half lengths contribute $\sum a_j^2/2+\sum_{j<l}a_ja_l=1/2$. Gap $\ell$ contributes exactly for starting indices in $(j,\ell]$.

For $\theta\ge0$, use $0\le f\le1$ and $\int f=1$ to obtain
$$
\begin{aligned}
 1-D_i&\le \tfrac12-\theta+\int_0^T(\theta-\phi+1/2)_+\,dy\\
 &=F(\theta,z):=\tfrac12-\theta+
 \tfrac12\sum_j\big((\theta-v_j)_+^2-(\theta-v_j-Ta_j)_+^2\big).
\end{aligned}
\tag{9}
$$
Here $x_+=\max(x,0)$. The second line integrates the ramps, reindexing the upper endpoints cyclically. Each difference of half squares, as a function of $u=\theta-v_j$, has nondecreasing derivative $\min(Ta_j,\max(0,u))$. Consequently $F$ is jointly convex in $(\theta,z)$ for fixed $T$ and lengths.

Restrict $\theta$ to $[0,h/2]$. For $h>0$, choose a minimizing $\theta_\ell$ for each gap vector $h\mathbf e_\ell$ with all gap length at index $\ell$. At the convex combination of these pairs with weights $z_\ell/h$, the gap vector is $z$. Hence
$$
 \min_\theta F(\theta,z)\le
 \sum_\ell(z_\ell/h)\min_\theta F(\theta,h\mathbf e_\ell).
$$
This step allows a different minimizing parameter for each concentrated gap.

### 3.2. Counting intervals on the two sides of a gap

At one concentrated gap, read backwards starting with the interval just before it. If $s_j$ is the mass already read before interval $j$, then $v_j=hs_j$. Telescope the terms $(\theta-hs_j)_+^2$ against $(\theta-h(s_j+a_j))_+^2$ in (9), using $\theta\le h/2$. The initial term gives $(1-\theta)^2/2$ after combining with $1/2-\theta$. The remaining summands are
$$
 \tfrac12\big((\theta-h(s_j+a_j))_+^2-
             (\theta-h(s_j+a_j)-a_j)_+^2\big)
 =l_j(\theta-h(s_j+a_j))-l_j^2/2,
$$
where $l_j=\min(a_j,(\theta-h(s_j+a_j))_+)$. Set $\Lambda=\sum l_j$ and let $t$ count indices with $s_j+a_j<1/2$. This count is independent of $\theta$ and includes every positive $l_j$. Since $s_j$ dominates the preceding sum of $l$'s,
$$
 \sum l_j(s_j+a_j)\ge(\Lambda^2+\sum l_j^2)/2.
$$
For $t>0$ use $\sum l_j^2\ge\Lambda^2/t$. The extra contribution to $(1-\theta)^2/2$ is at most
$$
 \theta\Lambda-\frac12\left(h+\frac{h+1}{t}\right)\Lambda^2.
$$
Maximizing this quadratic in $\Lambda$ gives
$$
 F(\theta,h\mathbf e_\ell)\le
 \tfrac12\left((1-\theta)^2+\frac{\theta^2t}{T+(T-1)t}\right).
$$
When $t=0$ all $l_j$ vanish, giving the same expression. We conclude that the bound on $4T(1-D_i)$ from this row is a gap-weighted average of
$$
 U_T(t)=2T\min_{0\le\theta\le(T-1)/2}
 \left((1-\theta)^2+\frac{\theta^2t}{T+(T-1)t}\right).
 \tag{10}
$$
For fixed $\theta$ the expression is nondecreasing and concave in $t\ge0$. The infimum preserves both properties, by comparing at a convex combination with the convex combination of the two infima.

Reflect the interval coordinate $y\mapsto T-y$, reverse physical ranks and interchange the two rows. This preserves the implication from physical order to interval order. It gives a second bound from the right row with the same $D_i$, since the mean difference and inversion indicator are unchanged. The argument needs only the interval order implication, disjoint interiors in each row and the prescribed masses. Average the two bounds per edge. In an interior row with $c_i$ letters use the same physical gap for its two incident estimates, with the same gap weight. From the two ends of the cut row count cumulative masses *strictly* below $1/2$. The counts sum to at most $c_i-1$, since at least one interval is missed, and two are missed at an exact half cut. For an end row the one incident count also satisfies this bound.

Choose one gap per row with these weights. In every realization the twelve incident counts total at most $\sum_i(c_i-1)\le b$. Balancing the counts by concavity and averaging proves, for $b=12q+s'$ with $0\le s'<12$,
$$
 4T(R-TE)\le \frac{(12-s')U_T(q)+s'U_T(q+1)}2.
 \tag{11}
$$
When $T=1$ use (9) at $\theta=0$ directly. It gives $1-D_i\le1/2$ and all $U_T(t)=2$, so (11) still holds.

### 3.3. A continuous majorant uniform in $k$

Suppose towards a contradiction that $E\ge34/25$. Since $W\ge K$,
$$
 1\le T\le7-\sqrt{17K/50}<3,\qquad
 y-\frac{y^2}{K}\le4T(R-TE),\qquad y=4T(7-T).
 \tag{12}
$$
For $a=g(t)$ the coefficient of $\theta^2$ added to $(1-\theta)^2$ in (10) is $a/(2T-a)$. The unconstrained minimizer is $1-a/(2T)$. Completing the square with the upper constraint gives
$$
 U_T(t)=F_T(a):=a+\frac{[T(3-T)-a]_+^2}{2T-a}.
 \tag{13}
$$
This function is convex in $a\in[0,2]$. The fraction is the supremum over $z\ge0$ of $2z(T(3-T)-a)-z^2(2T-a)$, each term affine in $a$. At $(T,a)=(1,2)$ take the continuous value 2. Indeed $0\le [T(3-T)-a]_+\le2T-a$ on this domain. The function is nondecreasing, either from (10) or by differentiation.

Use the endpoint bounds
$$
 U_0=F_T(0)=T(3-T)^2/2,\qquad
 U_1=1+\frac{(T(3-T)-1)^2}{2T-1}\ge F_T(1),
$$
$$
 U_2=F_T(2)=
 \begin{cases}
 T(T^2-5T+8)/2,&1\le T\le2,\\
 2,&2\le T<3.
 \end{cases}
$$
First increase the count budget on the right of (11) to $2(k+1)$, using monotonicity. This is valid for both parities.

If $0\le k\le5$, then $L=k$ and the balanced twelve counts are zeros and ones. Their half sum of values is bounded above by
$$
 H=(5-L)U_0+(L+1)U_1.
 \tag{14}
$$
If $k\ge6$, every count after balancing is at least one. For the twelve arguments $a$ in (13) their half sum is $G_6(k+1)$, since the twelve entries repeat a balanced six-tuple twice. Use the chord between 1 and 2. The resulting upper bound is
$$
 6U_2-(12-G_6(k+1))(U_2-F_T(1)).
$$
Now
$$
 \frac{G_6(k+1)-L}{12-L}=\frac1{6(r+2)-s}\le\frac1{13}.
$$
As $U_2-F_T(1)\ge0$, first lower the subtracted coefficient to $12(12-L)/13$, then replace $F_T(1)$ by $U_1$ with its nonnegative coefficient. This gives the upper bound
$$
 H=6U_2-\frac{12}{13}(12-L)(U_2-U_1).
 \tag{15}
$$
This order of substitution avoids any reliance on monotonicity after discarding a positive part.

### 3.4. The rational certificate

The two inequalities (11)–(12) would require
$$
 P=26(2T-1)\{y(K-y)-KH\}\le0.
$$
The following polynomial maps of $0\le X,Z\le1$ cover all required pairs. Use (14) in I and (15) in II and III.

| Region | $L$ | $T$ |
|---|---|---|
| I | $5X$ | $1+(48-L)Z/25$ |
| II | $6+6X$ | $1+Z$ |
| III | $6+6X$ | $2+(680-39(L-6))Z/1000$ |

There is no possible $L$ strictly between 5 and 6. The bound $7-\sqrt{17(49+L)/50}$ is convex in $L$. For the affine upper edges $T_{\rm top}$ of I and III the endpoint differences $17(49+L)/50-(7-T_{\rm top})^2$, in order of $L=0,5,6,12$, are
$$
 \frac{17}{1250},\quad\frac{26}{625},\quad
 \frac{47}{1250},\quad\frac{271}{250000}.
$$
Since $T_{\rm top}<7$, these comparisons and convexity give the covering. Region II supplies the lower strip of the second range.

After clearing $2T-1$, each polynomial has degree at most 6 in $X$ and at most 5 in $Z$. Indeed the term involving $y^2$ has degree at most five in $T$, and the other terms have degree at most four in $T$ with at most two additional powers of $L$. Each substituted $T$ is affine in each variable separately. In the tensor Bernstein basis of degrees $(6,5)$ the exact minimum coefficients are

| Region | Number of coefficients | Minimum |
|---|---:|---:|
| I | 42 | $312$ |
| II | 42 | $2184$ |
| III | 42 | $33076060581291/488281250000$ |

Appendix A provides the rational calculation. The basis functions are nonnegative and sum to one on the closed square. Thus $P>0$ throughout each region, contradicting (11)–(12). This proves (A). The finite coefficient calculation is part of the proof for a continuum of parameters.

## 4. From a candidate word to one descent

### 4.1. Removing a path with no descents

We use the earliest-path argument of [V, §3.1] while keeping $b$ and $K$ fixed. Suppose $J=0$. Start with the first letter $w_1$ of row 1 and in each next row take the first letter $w_{i+1}$ after $w_i$, identifying letters with their distinct ranks. The greedy choices never pass the corresponding ranks of any increasing path, so they reach row 7. Write
$$
 D_0=\sum_{i=1}^6\{\Pr(X_i>w_{i+1})+\Pr(w_i>X_{i+1})\}.
$$
Cuts at $w_{i+1}$ for $1\le i\le6$ give $R\le D_0$. Indeed in row $i>1$ every atom before $w_i$ is before $w_{i-1}$ by minimality. Also every system of cuts retains at least one chosen atom. For the first $i$ with $w_i\le u_i$, the lower cut is either $-\infty$ or strictly below $w_{i-1}<w_i$.

Let $\eta$ be the smallest chosen mass. It belongs to $(0,1)$ because $E>0$. Subtract $\eta$ at all seven chosen atoms and renormalize each row by $1-\eta$. Using the original expanded ranks for both optimizations gives
$$
 T'\le\frac{T-\eta}{1-\eta},\qquad
 R'\ge\frac{R-6\eta}{1-\eta},\qquad
 E'=\frac{E-\eta D_0}{(1-\eta)^2}.
$$
There is no quadratic term in the energy numerator because the chosen path is increasing. Write $C=R^2/E\ge K/4\ge49/4>12$. Then $\eta\le E/D_0\le E/R<R/12$, so the lower bound for $R'$ is positive. Zero energy after deletion would force $R'=0$. Moreover
$$
 (R-6\eta)^2-C(E-\eta D_0)
 =\eta(CD_0-12R)+36\eta^2>0.
$$
Thus the ratio strictly increases and at least one atom disappears. The process must terminate at $J>0$. In particular we do not replace $K$ by a target for the smaller number of surviving atoms. The resulting word still satisfies the original upper budget and $W\ge K$, so (A) applies to it as well. Once we prove $W\le K$ for $J>0$, this strict improvement excludes even equality at $J=0$. No continuity of the quotient at zero energy is needed.

### 4.2. Lifted order

Now $1\le J\le E<34/25$ gives $J=1$. For a letter at rank $x$ in row $i$ let $f_i(x)$ be the minimum number of descents on a path ending there. Then
$$
 f_1=0,\qquad
 f_{i+1}(y)=\min_x(f_i(x)+\mathbf1_{\{x>y\}}),\qquad
 H_i(x)=f_i(x)+x.
$$
Call $f_i(x)$ the level and $H_i(x)$ the height. Add virtual unit atoms of ranks 0 and 1, with prefix costs 0 and 1, hence heights 0 and 2. In a fixed row, moving the final rank to the right lowers its minimum prefix cost by at most one and never raises it, since this holds for each predecessor in the recurrence. For ranks $x<y$ of this row the height difference is $y-x$ or $y-x-1$. Consequently each row has height span strictly less than one.

For adjacent choices, including the virtual ends, the residual is
$$
 \mathbf1_{\{x>y\}}+f_i(x)-f_{i+1}(y)
 =\lceil H_i(x)-H_{i+1}(y)\rceil
 =\mathbf1_{\{H_i(x)>H_{i+1}(y)\}}.
 \tag{16}
$$
The recurrence gives nonnegativity and a predecessor of residual zero. Its height is strictly below the next height, so the span bound puts every predecessor less than one unit above that next height. This proves the last equality, also at the terminal edge. The initial edge has residual zero. At the terminal edge the minimum over row 7 is $J=1$, so again a predecessor of zero residual exists. Summing telescopically, a path has residual sum equal to its descent count minus one. Call an atom **good** if some one-descent path contains it, and **principal** if it is incident to no lifted inversion, including at the virtual ends.

Let $p_i$ be the product-mass cost of the lifted inversions on edge $i$ for $1\le i\le6$, and let $p_7$ be the mass in row 7 of height above 2. Averaging (16) gives
$$
 E=1+e,\qquad e=\sum_{i=1}^7p_i<9/25.
 \tag{17}
$$
If deletions of mass $D'$ leave every row nonempty, in order by height and below 2, the survivors in each level are physically retainable. Thus $7-D'\le2T$, or $2R\le7+D'$. Nonemptiness lets one pass from adjacent ordered rows to all rows.

### 4.3. A two-row contact inequality

Consider two weighted rows in a strict common order. The intended order is left then right. Call an atom a participant if it occurs in an inverted pair. Write $p$ for the sum of inverted products, $d$ for the least mass deleted to order the rows and $t$ for the smaller of the two participant counts. The local optimum is realized by a cut, with an empty side allowed. Nonparticipants can always be retained. If $t=0$, both $p$ and $d$ vanish. For $t>0$,
$$
 p\ge d^2/g(t).
 \tag{18}
$$
For the proof, reverse the order and exchange sides if necessary so that the left side has $t$ participants. Read them from right to left with masses $a_j$ and cumulative masses $A_j$, starting at $A_0=0$. Let $b_j>0$ be the right mass preceding the $j$th such participant in the original order. A cut just after it gives $d\le A_{j-1}+b_j$, and $d\le A_t$. Put $z_j=\min(a_j,(d-A_{j-1})_+)$. Then $\sum z_j=d$, and
$$
 p=\sum a_jb_j
 \ge\sum_j z_j\left(d-\sum_{\nu<j}z_\nu\right)
 =\frac{d^2+\sum z_j^2}{2}
 \ge\frac{t+1}{2t}d^2.
$$
At equality $z_j=d/t>0$. Positivity of $b_j$ forces $a_j=z_j$ and $b_j=(t-j+1)d/t$. Taking successive differences, with $b_{t+1}=0$, partitions the right participants into consecutive blocks of mass $d/t$. Thus in increasing order the participants form $t$ successive right-left pairs of equal-mass blocks. At least one side has just one atom per block. On the other side a block can be divided into consecutive positive parts. Conversely, merging within blocks and comparing the disjoint inverted pairs gives equality for precisely this form. This is [V, (N15)] with arbitrary row masses.

## 5. Asymmetric quantiles force a principal atom in every row

### 5.1. Choice of quantiles

Use $\alpha_i=1/2$ throughout unless some real edge $i$ has $p_i\ge23/100$. There is at most one such edge by (17). For it set $\alpha_i=37/100$ and $\alpha_{i+1}=63/100$, leaving all other values unchanged. Choose an actual atom of each row with height $m_i$ whose lower closed mass is at least $\alpha_i$ and upper closed mass at least $1-\alpha_i$. Put $m_0=0$, $m_8=2$.

On real edge $i$ write $a=1-\alpha_i$ and $c=\alpha_{i+1}$ locally.

| Edge | $(a,c)$ | Strict upper bound on $p_i$ |
|---|---|---:|
| Ordinary | $(1/2,1/2)$ | $23/100$ |
| Concentrated | $(63/100,63/100)$ | $36/100$ |
| Adjacent to the concentrated edge | $(37/100,1/2)$ or its reverse | $13/100$ |

Concentration here is defined only on real edges. A terminal cost, even one exceeding $23/100$, stays in (17) and is charged separately. The last bound follows by subtracting the concentrated cost from the strict total bound. In every row of the table $p_i<ac$. The opposite order of the quantiles would invert the two closed masses of sizes at least $a,c$. Distinct ranks rule out equal heights. At the terminal edge $1-\alpha_7\ge37/100>e$ forces $m_7<2$. We have proved $m_0<m_1<\cdots<m_8$.

### 5.2. Cost of the outer portions

On edge $i$ let $A_i$ be the row-$i$ mass above $m_{i+1}$, and $B_i$ the row-$(i+1)$ mass below $m_i$. Put $w_i=A_i+B_i$. Let $p_i^{\rm out}$ count inversions on this edge with at least one member in these two portions, counting each pair once. By inclusion and exclusion,
$$
 p_i\ge p_i^{\rm out}\ge cA_i+aB_i-A_iB_i.
$$
Indeed pair the first portion with the lower closed mass in the next row and the second with the upper closed mass in the preceding row. We have $A_i\le a$, $B_i\le c$, so
$$
 (a-A_i)(c-B_i)\ge ac-p_i,\qquad
 w_i\le a+c-2\sqrt{ac-p_i}.
$$
The values of $ac-p_i$ in the three rows are strictly greater than $0.02$, $0.0369$ and $0.055$, respectively. Their square roots exceed $0.14$, $0.19$ and $0.23$. Hence $w_i<0.72,0.88,0.41$, respectively. All terminating decimals in the proof denote exact rationals. For the two symmetric cases
$$
 p_i^{\rm out}\ge aw_i-w_i^2/4\ge(8/25)w_i .
$$
In the adjacent case minimize $cA+aB-AB$ subject to $A+B=w$, $A,B\ge0$, dropping the upper bounds. With the smaller coefficient $0.37$ the minimum is $0.37w$ up to $w=0.13$, and $0.435w-w^2/4-0.13^2/4$ thereafter. Subtracting $0.32w$ from the latter gives a concave quadratic with endpoint values $0.0065$ and $0.0009$ on $[0.13,0.41]$. This proves the same cost bound in all cases.

At the end take $w_7=p_7^{\rm out}=p_7$. The two removed portions of any one row are disjoint because its neighboring quantiles are ordered. Thus $w=\sum w_i$ is the actual mass removed. With $p^{\rm out}=\sum p_i^{\rm out}$ we have
$$
 p^{\rm out}\ge(8/25)w,\qquad 0\le w<9/8 .
 \tag{19}
$$

### 5.3. Residual contacts and the count of atoms

An inversion on a real edge left after omitting its two outer portions has both heights strictly between $m_i$ and $m_{i+1}$. In fact the lower height in row $i+1$ is above $m_i$, and the higher one in row $i$ is below $m_{i+1}$. Neither can belong to an outer portion removed on a neighboring edge. Thus the remaining inversion costs total $e-p^{\rm out}$. Their participant groups are disjoint across edges, and the seven quantile atoms survive without participating. The terminal inversions are all gone.

If $w>0$, at least one whole positive atom was removed. Writing $t_i'$ for the smaller remaining participant count on each edge, we have
$$
 7+1+2\sum_{i=1}^6 t_i'\le 7+b,\qquad \sum_i t_i'\le k .
$$
Apply (18) separately to the remaining contacts. The optimal deletions can be combined since participants are disjoint and nonparticipants can be kept. Cauchy–Schwarz bounds the additional deleted mass by $\sqrt{L(e-p^{\rm out})}$. Each row retains its quantile. Hence
$$
 2R\le7+w+\sqrt{L(e-p^{\rm out})},\qquad
 W\le\frac{(7+w)^2}{1+p^{\rm out}}+L.
$$
If the remaining cost or $L$ vanishes the square-root term is zero without any division. The last inequality uses the two coordinates $\sqrt{1+p^{\rm out}}$ and $\sqrt{e-p^{\rm out}}$, whose squared norm is $E$. But for $0<w<9/8$,
$$
 49(1+p^{\rm out})-(7+w)^2
 \ge w(42/25-w)>0,
$$
contradicting $W\ge49+L$.

Therefore $w=0$. Each quantile is principal, and every atom lies strictly between the neighboring quantiles. Substituting any one atom for the quantile in its row preserves strict height order from 0 to 2. Equation (16) makes this a one-descent path. We have established
$$
 \boxed{W\ge K,\ J>0\ \Longrightarrow\
 J=1,\ \text{all atoms are good and every row has a principal atom}.}
 \tag{B}
$$
This implication has been proved for individual candidate words. No attainment assumption entered it.

## 6. Why the extra pair of contact participants cannot improve the bound

### 6.1. Capacity and its equality conditions

Assume (B). Each principal atom lies above all atoms of the preceding row and below all atoms of the following row. An intervening principal therefore separates nonadjacent rows, using the ordered chain of principals for greater distances. In each row incoming participants lie below its principals, outgoing participants above them. Each gap between successive principal groups contains only the contact of those two rows. The terminal cost is zero.

Return to the full lifted lists. On edge $i$ let $t_i$ denote the smaller participant count, and let $d_i$ be the least local deletion mass, without yet assuming (5). Put $S=\sum_i g(t_i)$. Reserving a principal in each row gives $2\sum t_i\le b$. Simultaneous contact deletions and (18) give
$$
 2R\le7+\sum_i d_i,\qquad
 E\ge1+\sum_{i:t_i>0}\frac{d_i^2}{g(t_i)},\qquad
 \boxed{W\le49+S.}\tag{C}
$$
The last step pairs $(7,(\sqrt{g(t_i)})_i)$ with $(1,(d_i/\sqrt{g(t_i)})_i)$ on positive contacts. At equality the second vector is $1/7$ times the first. Both preceding inequalities must also be equalities. Thus $d_i=g(t_i)/7$, $E=1+S/49$, $T=7/2-S/14$, and every contact has the block structure in §4.3. These conclusions include the case of no contacts.

If $S\le L$ this settles the upper bound. Suppose $S>L$. Then $b=2k+2$ and $\sum_i t_i=k+1$, since a sum at most $k$ gives $S\le L$. The atom count is tight. There is precisely one principal per row and exactly $t_i$ participants on each side of contact $i$.

### 6.2. Integer restrictions and orientation

For $\sum t_i=k+1$ the exact identity is
$$
 \boxed{\frac{S-L}{\delta_r}
 =1-\sum_{i=1}^6\frac{(t_i-r)(t_i-r-1)}{t_i+1}.}
 \tag{D}
$$
Indeed $g(t)-g(r)=\delta_r[(t-r)-(t-r)(t-r-1)/(t+1)]$. Each subtracted term in (D) is nonnegative for integer $t_i$. Under $S>L$ each is strictly less than one.

If $r=0$, every entry is 0, 1 or 2 and at most one is 2, since a 2 contributes $2/3$. If $r\ge1$,
$$
 (r+1)/2\le t_i\le2r+1 .
 \tag{20}
$$
For $t_i\le r/2$ the numerator $(r-t_i)(r-t_i+1)$ is at least $t_i+1$, including at $t_i=0$. For $t_i\ge2r+2$, put $v=t_i-r\ge3$. Then $v(v-1)\ge2v-1\ge t_i+1$. Both excluded ranges contradict strictness.

Every atom has level 0 or 1. The unique principals occur in row order, starting at level 0 and ending at level 1. For the latter assertion, every last-row atom is good and its minimum prefix cost is one. For any good atom its minimum prefix and suffix descent counts sum to one, by concatenating at that atom. Under reflection its level therefore changes to one minus its old level, and its new height is $2-H_i(x)$ if its new rank is $1-x$. This reverses the lifted order and preserves participation and principality. We may arrange that the number $j$ of level-zero principals satisfies $4\le j\le6$.

In the rest of §6 abbreviate
$$
 a_0=2j-7,\quad t=t_j,\quad A=\sum_{i<j}g(t_i),\quad B=\sum_{i>j}g(t_i),
 \quad d=d_j,\quad a'=\sum_{i<j}d_i,\quad c'=\sum_{i>j}d_i.
$$
The letters $A,B$ denote the actual capacities of the two sides. A zero capacity forces its corresponding deletion sum to vanish. In all quotients with these capacities we omit that whole coordinate. By Cauchy–Schwarz,
$$
 E\ge1+(a')^2/A+(c')^2/B+p_j.
 \tag{21}
$$

### 6.3. Two retentions and the central cost

Let $x$ be the entire left participating mass of edge $j$. Put $\xi=x-d\ge0$, since deleting that side suffices locally. All atoms of rows before $j$ have level zero, being below the next principal. Every level-one atom of row $j$ is above its unique principal, hence an outgoing participant. Deleting that left side in full and using ordinary contact deletions before $j$ retains mass at least $j-a'-x$ in level zero. Together with (C) this gives
$$
 2R\le 7+a'+c'+d,\qquad
 2R\le 2(7-j)+2a'+2x.
 \tag{22}
$$
These are the majority-side bounds of [V, (N21)].

For $t>0$ read the left participants in **increasing** height order, with masses $b_i$ and cumulative masses $C_i$, $C_0=0$, $C_t=x$. Cutting immediately after participant $i$ deletes the remaining left mass $x-C_i$ and the right mass preceding it. The latter is at least $(C_i-\xi)_+$. Write
$$
 z_i=(C_i-\xi)_+-(C_{i-1}-\xi)_+.
$$
Then $0\le z_i\le b_i$ and $\sum z_i=d$. When $z_1>0$ we have $b_1=z_1+\xi$. Hence
$$
 p_j\ge\sum_i b_i(C_i-\xi)_+
 \ge\frac{d^2+\sum_i z_i^2}{2}+\xi z_1.
$$
For $t=1$ we have $z_1=d>0$ and $p_j\ge dx$. Otherwise, at fixed $z_1$ equalize the remaining $t-1$ entries in the relaxed simplex to obtain the lower bound
$$
 \frac{d^2}{2}+\frac{z_1^2}{2}+\frac{(d-z_1)^2}{2(t-1)}+\xi z_1.
$$
The minimizing first entry on $[0,d]$ is $(d-(t-1)\xi)_+/t$. Substitution gives
$$
 \begin{aligned}
 p_j&\ge x^2/g(t)-\xi x &&(x>t\xi),\\
 p_j&> d^2/g(t-1) &&(x\le t\xi,\ t\ge2).
 \end{aligned}
 \tag{23}
$$
The strict inequality includes $x=t\xi$. Equality there or in the second region would require $z_1=0$. The first left participant then contributes zero to the first lower sum but strictly positive actual cost, because it participates. This is the strict branch of [V, (N22)]. Use (C) with the same deletion masses and with capacity $g(t-1)$ in place of $g(t)$. The strict energy inequality makes $W<49+L$, since the revised counts sum to $k$.

### 6.4. Completing the squares on the other branch

Assume $x>t\xi$ and $t>0$. Introduce the positive scale $\lambda=2R/E$ and
$$
 a=\lambda a',\quad c=\lambda c',\quad u=\lambda x,\quad z=\lambda\xi,
 \quad m=a_0\lambda-a+c-u,\quad
 P=(\lambda-7)^2+\frac{(a-A)^2}{A}+\frac{(c-B)^2}{B}.
$$
These symbols are local to the comparison. In particular $0\le z<u/t$. The two bounds for $\lambda(2R)$ in (22) share the term $7\lambda+a+c+u$, from which one subtracts $z$ or $m$. Use the smaller bound, (21), (23) and the identity $W=2\lambda(2R)-\lambda^2 E$. Completing three squares gives
$$
 \boxed{
 W\le49+A+B-P+2u-\frac{u^2}{g(t)}+uz-2\max(z,m).
 }\tag{E}
$$
The reference capacity $A+B+g(t-1)$ is at most $L$, by reducing the central count by one. Define
$$
 D=7a_0-A+B-2-\frac2t,\qquad
 M=\frac{a_0^2+A+B}{4}-1-\frac1{g(t)} .
 \tag{24}
$$

For $u\ge2$, use $\max(z,m)\ge z$ and
$$
 2u-\frac{u^2}{g(t)}+(u-2)z-g(t-1)
 =-\frac{t-1}{2t}(u-2)^2+(u-2)(z-u/t).
$$
This is strictly negative at $u>2$, including $t=1$. At $u=2$ equality with the reference bound would require $P=0$ and $m\le z$. When $P=0$ we have $m=D+2/t$, which is greater than $z$ if $D\ge0$. We handle the one case with $D<0$ below.

For $0<u<2$ put $h=2-u$. The inequality $uz-2\max(z,m)\le-hm$ follows separately from $z\le m$ and $z\ge m$. Also
$$
 2u-u^2/g(t)-g(t-1)=2h/t-h^2/g(t).
$$
Substituting $m$ into (E), the terms varying with $\lambda-7,a-A,c-B$ are
$$
 -P-h\{a_0(\lambda-7)-(a-A)+(c-B)\}
 \le h^2(a_0^2+A+B)/4 .
$$
This uses the same omission rule for zero capacities. We obtain
$$
 W-\{49+A+B+g(t-1)\}\le-h(D-hM),
 \qquad
 D-2M=7a_0+1-\frac1t-\frac{a_0^2+3A-B}{2}.
 \tag{25}
$$
It suffices to have $D\ge0$ and $D-2M>0$, since $D-hM$ interpolates between those values for $0<h<2$.

### 6.5. Signs, sparse counts and a missing central contact

For $j=5,6$ use $A<2(j-1)$, $B\ge0$ and $t\ge1$. They give $D>0$ and $D-2M>0$ directly in (24)–(25), with $a_0=3,5$ respectively.

For $j=4$ and $r\ge1$, (20) yields
$$
 A\le 6-\frac3{r+1},\qquad
 B\ge4-\frac8{r+3}\ge2.
$$
Thus $D=5-A+B-2/t>0$ for $t\ge2$. If $t=1$, (20) forces $r=1$ and $A\le9/2$, again giving $D>0$. Furthermore
$$
 2(D-2M)\ge1-\frac2t+\frac9{r+1}-\frac8{r+3}>0.
$$
For $t\ge2$ the last difference of fractions is positive. For $t=1$ use $r=1$.

For $j=4$, $r=0$ and $t>0$, we have $A\le10/3$ since at most one entry equals 2. This gives $D-2M>0$. If $t=2$ then $D>0$. For $t=1$, negativity requires $A>3+B$, forcing the three left counts to be a permutation of $(2,1,1)$ and both right counts to be zero. Hence $k=4$ and
$$
 D=-1/3,\qquad M=-11/12,\qquad L-A-B-g(t-1)=2/3 .
$$
For $0<h<2$ the gain $h/3-11h^2/12$ is at most $1/33<2/3$. At $u=2$ the bound by the reference capacity already loses $2/3$. This disposes of $D<0$. When $D=0$, (25) gives strictness for $0<u<2$, and $z<2/t$ gives strictness at $u=2$.

Finally if $t=0$, (20) forces $r=0$. We have $x=d=0$. Define $\lambda,a,c,P$ as in §6.4, with the same omission rule. Using (21)–(22) directly without a central denominator gives
$$
 W\le49+A+B-P-2\max(0,a_0\lambda-a+c).
$$
Here $A+B\le k+1\le6$ and $A+B-L\le1$. If $P>1$ we are done. If $P\le1$, Cauchy–Schwarz gives
$$
 a_0\lambda-a+c\ge7a_0-A+B-\sqrt{a_0^2+A+B}>\tfrac12 .
$$
For $j=4$ use $A\le10/3$ to get $11/3-\sqrt7>1/2$. For $j=5,6$ use $A\le6$ and $a_0\ge3$. The penalty exceeds one. We have proved, in the structural setting of this section,
$$
 \boxed{S>L\ \Longrightarrow\ W<K.}\tag{F}
$$
Thus a candidate with $J>0$ can only attain $W=K$, with $S=L$ and equality throughout (C). The strict reduction in §4.1 now rules out any candidate with $J=0$. Together with §2, this proves Theorem 1.

## 7. All equality cases in lifted order

### 7.1. The fourth principal group must occupy both levels

At equality we have $J=1$, all atoms good, and at least one principal per row. We also have
$$
 S=L,\qquad d_i=g(t_i)/7,\qquad E=1+L/49,\qquad T=T_*.
 \tag{26}
$$
The counts need not yet be assumed balanced. In particular an even budget still allows the possibility $\sum t_i=k+1$ at this stage.

Suppose that the first four rows have their principal groups entirely in level zero. Delete the **left** participants on edges 1 through 4, including the outgoing contact of row 4. By equality in (18) the cost on each side of edge $i$ is $d_i$. All atoms in the first three rows lie below the next principal. A level-one atom of row 4 must be an outgoing participant, since it is above all its principals. Consequently the remaining four-row selection is ordered in level zero and
$$
 T\ge4-\sum_{i=1}^4d_i,\qquad
 2(T-T_*)\ge1-\sum_{i=1}^4d_i+d_5+d_6 .
 \tag{27}
$$
If $k\le5$, the right side is at least $1-L/7>0$. If $k\ge6$, every $t_i$ is positive. Indeed $\sum t_i<k$ is impossible by strict growth of $G_6$. At sum $k$ equality forces balance. At sum $k+1$ equation (D) now has a total subtracted sum of **one**, and a zero entry alone contributes $r(r+1)>1$. Thus $1/7\le d_i<2/7$ in this case, and (27) exceeds $1-8/7+2/7=1/7$. Both cases contradict $T=T_*$.

Reflection excludes four final principal groups wholly in level one. The principal groups occur in increasing row order. At most one group can occupy both levels, and without a split at row 4 one of the two excluded configurations occurs. Hence exactly the fourth principal group occupies both levels.

### 7.2. Recovering the masses

All atoms of rows 1–3 are in level zero and all of rows 5–7 in level one. Contacts 1–3 lie between level-zero principals and contacts 4–6 between level-one principals. There must be at least eight principal atoms, so
$$
 8+2\sum_i t_i\le7+b,\qquad \sum_i t_i\le k.
$$
Equation (26) and strict discrete concavity now force $\sum_i t_i=k$ and balance.

Write $c$ for the total mass of level-zero 4s. Within each level height order is physical order. By the block equality in (18), the pure retentions are $3+c-D_H$ and $4-c-D_L$. Their sum is $7-L/7=2T_*$ and each is at most $T_*$. Both equal $T_*$, so $c$ has the value in (5).

Merge each principal group within a level and each contact block within a level for the purpose of describing the two component lists. The resulting words and masses are exactly (5)–(6). The minimal number of letters is $N=8+2k$. At odd excess this exhausts the budget. At even excess the only possible increase is a single positive subdivision of one main or contact letter. Its pieces are consecutive in their own component. Physically, letters of the other component may separate them.

## 8. Returning to physical order and recovering the split

### 8.1. A weighted prefix test

Interleave $H,Q$ in any way preserving their separate orders, with the chosen subdivision already made if present. At a physical prefix with $i$ high and $j$ low letters put
$$
 U_i=T(H[:i]),\qquad V_j=T_*-T(Q[j:]).
$$
The slice before index $i$ consists of the first $i$ letters, and the slice from $j$ omits the first $j$. Both functions are nondecreasing. The exact criterion is
$$
 \boxed{U_i\le V_j\quad\text{at every physical prefix}.}\tag{G}
$$
Necessity follows by concatenating a best high prefix subsequence and a best low suffix subsequence. Every high label is at most every low label. The concatenated weight is $U_i+T_*-V_j$ and cannot exceed $T_*$ at equality.

Conversely, (G) bounds every selection using high letters followed by low letters, including either pure case. A passage in the other direction must go from a low 4 to a high 4. In a selection with such a passage let $x$ be its first low 4 and $y$ its last high 4. Every selection between them, including both ends, consists solely of 4s, even with repeated passages. Only high letters are selected before $x$, and only low letters after $y$.

There is a pure low optimum keeping all low 4s, by deleting the 5 side of contact 4 and optimizing the other contacts. Before $x$ this optimum keeps only earlier low 4s. At the prefix immediately before $x$, (G) thus bounds the weight selected so far by $U_i\le V_j$ and then by the mass of low 4s strictly before $x$. Likewise a pure high optimum keeps all high 4s by deleting the 3 side of contact 3. At the prefix ending with $y$, (G) bounds the selection still to come by $T_*-U_i$, at most the mass of high 4s strictly after $y$. These two groups and the selected middle 4s are disjoint. The total is at most $1<T_*$. This argument allows both pieces of a subdivided 4. Since a pure optimum attains $T_*$, we have $T=T_*$.

### 8.2. Cross-component energy and the actual levels

If a high 3 has appeared while any low 4 remains, the high main letters 1 and 2 are complete, even if one was subdivided. Their combined weight is
$$
 (1-d_1)+(1-d_1-d_2)>8/7.
$$
Thus $U_i>1$, whereas the low optimum keeping all low 4s gives $V_j\le1-c<1$. This violates (G). All low 4s therefore precede all high 3s. Reflection interchanges the two components and exchanges prefixes and suffixes. It preserves the condition $T(H[:i])+T(Q[j:])\le T_*$. It follows that all low 5s precede all high 4s.

The only cross-component costs are now $1-c$ and $c$. Internal costs are unchanged by interleaving or subdivision. We get $E=1+L/49$, which proves sufficiency in (G).

The levels agree with the actual shortest-prefix computation. Every high atom is reachable without a descent using earlier high main letters. A low 4 cannot be reached this way, because all 3s come later. A low 5 cannot be reached without a descent via a high 4, and the same obstruction propagates to labels 6 and 7. A path using high main letters through label 3 and low main letters from 4 onward has one descent. Any one low main choice can be replaced by an arbitrary low letter of that row, retaining this property by the neighboring main positions and the separation just proved. For a high letter use high main choices through 4 and low main choices from 5 onward, replacing its own row choice. This proves goodness for each atom and identifies the levels, including both pieces of any split.

### 8.3. The complete real mass interval

For a **high split** of a letter of label $a$ and mass $w$, the canonical merge moves the earlier piece into the later one and deletes the earlier position. The merged word must satisfy (G). In that word, at the gap chosen for the new earlier piece, let $i,j$ be the two prefix lengths. The original letter is the next high letter. Let $C_H$ be the maximum weight in the high prefix using only labels at most $a$. The exact condition on the earlier mass $\alpha$ is
$$
 \boxed{0<\alpha<w,\qquad \alpha\le V_j-C_H.}\tag{H}
$$
In fact the high optimum is unchanged before the first piece and at or after the second. Between the pieces it is $\max(U_i,C_H+\alpha)$ because there is no other high letter there. Moving all mass later can only decrease that intermediate optimum. The merged test is therefore necessary and accounts for $U_i$. The earliest intervening prefix gives the strongest new condition since $V_j$ is nondecreasing.

For a **low split**, move the later piece into the earlier one and delete the later position. The original letter is the previous low letter at the insertion gap. Let $C_Q$ be the best weight in the remaining low suffix with labels at least $a$, excluding the split letter. With $\beta$ the later mass the conditions are the merged test and
$$
 0<\beta<w,\qquad \beta\le T_*-U_i-C_Q .
 \tag{28}
$$
Here moving the mass earlier weakly decreases the remaining low optimum, and the last prefix before the later piece is decisive since $U_i$ is nondecreasing.

Write $B$ for the applicable weak upper bound. If $B\le0$, this location admits no positive split. If $0<B<w$, the admissible interval is $(0,B]$. If $B\ge w$, every mass in $(0,w)$ works. The untouched part always has strictly positive mass. These alternatives describe real weights without a rationality hypothesis.

### 8.4. Uniqueness and the direction of merging

By §8.2 the first physical 3 identifies the two types of 4. Every low 4 precedes that 3, and every high 4 follows the high main 3. Labels 1–3 are high and labels 5–7 are low. Thus the expanded string alone gives the two component strings. An unsplit component has no consecutive equal labels. A split creates exactly one adjacent equal pair in exactly one component, regardless of the number of intervening letters of the other component in the physical word.

The canonical directions in §8.3 identify the specific occurrence to remove. From the row counts $c_i$ **after** this removal, or from an originally unsplit word, recover the unique allocation using
$$
 c_i=1+\mathbf1_{\{i=4\}}+t_{i-1}+t_i,\qquad t_0=t_7=0,
 \tag{29}
$$
successively from the left. The interleaving, source letter and insertion gap are recovered as well. This proves uniqueness for counting and, together with §§7–8.3, proves Theorem 2.

Allowing either merge direction would destroy uniqueness. At $b=2$ the word $451671234$ with masses $1/2$ on both 1s and both 4s, and one on each other letter, has $T=7/2$ and $E=1$. Merging its 1s at the later position gives $45671234$. Merging at the earlier position gives $45167234$. Both shorter strings attain the optimum. Only the first is the canonical merge.

## 9. The exact range of the main-letter test

### 9.1. Necessary counts and the two critical pairs

Work first on an unsplit word. At a prefix let $h,\ell$ count the completed high and low main letters. At every nonempty proper prefix it is necessary that
$$
 \boxed{\ell>h.}\tag{I}
$$
To prove this, put $B_0=T(Q[j:])$. For $1\le h\le3$ and $1\le\ell\le3$, respectively,
$$
\begin{aligned}
 h-\sum_{\nu\le h}d_\nu &\le U_i\le h-\sum_{\nu<h}d_\nu,\\
 4-\ell-\sum_{\nu\ge3+\ell}d_\nu &\le B_0\le4-\ell-\sum_{\nu>3+\ell}d_\nu .
\end{aligned}
\tag{30}
$$
Immediately after high main letter $h$ the completed main letters have mass $h-2\sum_{\nu<h}d_\nu-d_h$. Completed contacts restore $\sum_{\nu<h}d_\nu$ to the optimum. A partial contact adds between zero and $d_h$. Reflection gives the suffix bound. These bounds continue to hold during a split **contact** letter when every main letter is intact.

For $h=\ell\in\{1,2,3\}$ let $I=\{1,\ldots,h\}\cup\{3+h,\ldots,6\}$. This set has four members. We get
$$
 2(U_i-V_j)\ge1-\sum_{\nu\in I}d_\nu+\sum_{\nu\notin I}d_\nu.
$$
For $r=0$ this is at least $3/7$, since every $d_i\le1/7$. For $r\ge1$ it exceeds $1-8/7+2/7=1/7$. A smaller $\ell$ leaves at least as much low suffix weight as at the corresponding equal count. At $h=4$ with $\ell<4$, the high optimum is already $T_*$ with a nonempty low suffix. Counts equal at 0 or 4 occur only at the empty or full prefix, since both components start and end with a main letter. This proves (I).

If (I) holds and either $h=0$ or $\ell=4$, (G) is strict at a nonempty proper prefix. Indeed the first low main letter and last high main letter belong to every respective pure optimum. For interior counts with $\ell\ge h+2$, (30) gives $U_i+B_0\le2<T_*$, since $L<12$. The only remaining pairs are $(h,\ell)=(1,2),(2,3)$.

### 9.2. An exact integer comparison

At one of these two pairs, let $p$ be the number of letters already read in high contact $h$ and $q$ the number already read in low contact $h+4$. Use zero before the first letter and twice the contact count after the last. In this calculation the contacts are unsplit. Put
$$
 a=t_h-\lceil p/2\rceil,\quad c'=\lfloor q/2\rfloor,\qquad
 o=\begin{cases}6,&h=1,\\1,&h=2.\end{cases}
$$
An alternating prefix of length $p$ retains $\lceil p/2\rceil$ equal letters' worth of mass, by the disjoint inverted pairs and selection of the larger labels. The suffix after $q$ letters retains $t_{h+4}-\lfloor q/2\rfloor$ units by the reflected argument. Hence
$$
\begin{aligned}
 U_i&=h-\sum_{\nu<h}d_\nu-a\lambda_h,\\
 B_0&=4-\ell-\sum_{\nu>3+\ell}d_\nu-c'\lambda_{h+4},\\
 U_i+B_0&=3-d_o-a\lambda_h-c'\lambda_{h+4}.
\end{aligned}
$$
Write $t_\nu=r+\varepsilon_\nu$ with $\varepsilon_\nu\in\{0,1\}$ and $\sum\varepsilon_\nu=s$. A common denominator for (5), the main masses and $T_*$ is
$$
 D=14(r+1)(r+2),\quad
 D\lambda_\nu=4(r+2-\varepsilon_\nu),\quad
 Dd_\nu=4r(r+2)+4\varepsilon_\nu.
 \tag{31}
$$
Then $D(T_*-3+d_o)=(7-r)(r+2)-2s+4\varepsilon_o$. Therefore (G) at these two pairs becomes
$$
 \boxed{
 4\{(r+2-\varepsilon_h)a+(r+2-\varepsilon_{h+4})c'\}
 \ \ge\ (r-7)(r+2)+2s-4\varepsilon_o .
 }\tag{J}
$$
The left side minus the right side is exactly $D(V_j-U_i)$.

The left side can vanish while (I) holds throughout. Place the low letters through main letter number $h+1$, then the high letters through contact $h$, then the remaining low word and the remaining high word. This gives $a=c'=0$. A balanced allocation can always have $\varepsilon_o=0$ since $s\le5$. Consequently (I) alone suffices for *every* balanced allocation exactly when
$$
 (r-7)(r+2)+2s\le0
 \quad\Longleftrightarrow\quad k\le40\ \text{or}\ k=42.
 \tag{32}
$$
For $r\le5$ the left side is negative. At $r=6$ it is $-8+2s$, at $r=7$ it is $2s$, and from $r=8$ it is positive.

In this same sufficient range (I) also decides a word with one split contact and intact main letters, for every positive division. Moving both contact parts to either one of their positions leaves the main counts unchanged at the retained prefixes. Both unsplit words pass (I). Their weighted bounds imply (G) throughout the split by monotonicity in the moved mass, or directly by (H) and (28). In all ranges apply (J) to the unsplit word and (H) or (28) to any desired split.

### 9.3. Two failures if a main letter is split

Counting a main letter only when its last part has appeared is insufficient for applying (I) after such a split. At $b=2$ the following two examples use numerators in units of $1/4$.

| String | Numerators in physical order | $T$ | $E$ | $R^2/E$ |
|---|---|---:|---:|---:|
| $445671234$ | $1,1,4,4,4,4,4,4,2$ | $7/2$ | 1 | $49/4$ |
| $415671234$ | $2,3,4,4,4,1,4,4,2$ | $15/4$ | 1 | $169/16$ |

The first just subdivides the initial low 4, yet its first prefix has $h=\ell=0$. The second passes the completed-count test at every proper nonempty prefix. After the initial low 4, the available mass for an early high 1 is only $1/2$, whereas the early piece has mass $3/4$. In fact with masses $\alpha,1-\alpha$ on the two 1s of the second string, $0<\alpha<1$, the best weight is $\max(7/2,3+\alpha)$ and $E=1$. It attains the optimum precisely for $\alpha\le1/2$. For a split main letter use the canonical merged word and the real mass interval of §8.3.

## 10. The first failures and all contact restrictions

### 10.1. A positive-mass counterexample at $b=83$

Here $k=41$. Choose $t=(7,7,7,7,7,6)$. In units of $1/392$ the high main masses are $(294,196,196,99)$ and the low main masses are $(97,196,198,296)$. Every contact letter has numerator 14 except on edge 6, where it has 16. Use the 90-letter interleaving
$$
 Q[:16]\ H[:15]\ Q[16:]\ H[15:].
$$
It satisfies (I) throughout. The only failures of (G) are

| Prefix length | $i$ | $j$ | $392U_i$ | $392V_j$ |
|---:|---:|---:|---:|---:|
| 30 | 14 | 16 | 392 | 391 |
| 31 | 15 | 16 | 392 | 391 |
| 32 | 15 | 17 | 392 | 391 |

For example, the completed low main 4, contact 4 and main 5 account for the first 16 letters. The remaining low optimum there is $688/392$. The first high main 1 and seven units of contact 1 give $392/392$. In this order low 4s precede high 3s and low 5s precede high 4s, so the cross cost is one. Also all low 4s precede all high 4s. For any selection going from low to high across 4, the bounds of §8.1 at the first low 4 and last high 4 involved hold since these boundaries are outside the three failing prefixes. Equivalently one can evaluate the physical subsequence recurrence in §12. The result is
$$
 T_*=\frac{1079}{392},\quad T=\frac{1080}{392},\quad
 E=\frac{1665}{1372},\qquad
 \frac{R^2}{E}=\frac{173056}{11655}<\frac{1665}{112}=C_{7,90}.
$$

The overcount can also be obtained without the weighted recurrence. In (J) a failure with (I) requires the unique 6 at index $o$ and $a=c'=0$. By reflection take $o=6$. A path passing (I) must start with 16 low letters. By the time high letter 14 is read, the path first violates (G) exactly if the low count is 16 or 17. If it is greater, it can never drop back into the offending cells. There is one prefix ending at high letter 14 with 16 lows, and 14 such prefixes with 17 lows, according to where the extra low letter occurs among the first 13 high letters or at one of their ends.

Let $j$ be the low count just before high main letter 2, which is high letter 16. We need $31\le j\le44$. There are $j-15$ or $j-16$ places for high letter 15 respectively. The next 14 high contact letters can interleave freely with the remaining $44-j$ lows, after which the rest is forced. Doubling for reflection gives exactly
$$
 2\sum_{j=31}^{44}\{j-15+14(j-16)\}
 \binom{14+44-j}{14}=17{,}836{,}508{,}970
$$
excess strings counted by (I) alone.

### 10.2. A contact split at $b=84$

Keep these masses in numerator units and divide the fourteenth high letter, a 2 of numerator 14. For a real $0<\alpha<14$ take the 91-letter word
$$
 Q[:16]\ H[:13]\ 2_{\alpha}\ Q[16:]\ 2_{14-\alpha}\ H[14:] .
 \tag{33}
$$
The subscripts in (33) are numerators. The canonical merge passes (G). It leaves only thirteen high letters before the rest of $Q$, with high optimum $378/392$ at that turn. The next letter is a 2, so the same optimum is available under the label restriction in (H). Thus the cap is $(391-378)/392=13/392$.

Directly, during the intervening low run the high prefix has optimum $(378+\alpha)/392$, while the largest available low suffix there has numerator 688. The other prefixes give at most the pure optimum. Any reverse passage has the bound in §8.1, since all low 4s are in the first run and all high 4s in the last. The two pieces cross no low letter of label 1 or 3 as their weights vary. Consequently
$$
 392T=\max(1079,1066+\alpha),\qquad
 392^2E=186480,\qquad
 \boxed{0<\alpha\le13\quad\text{for equality}.}
$$
The upper endpoint is attained. The corresponding fraction of the contact letter is $13/14$.

### 10.3. Existence of a proper restriction for arbitrary $k$

At an internal gap of an admissible unsplit path suppose the next high letter belongs to contact $h$. Let $p$ count letters already read in it. For odd $p$ the next letter is the smaller label. The best preceding high selection restricted to that label has weight $C_H=U_i-\lambda_h$, since the odd prefix has one more larger letter than smaller letters. Thus the full open mass interval is admissible. For even $p$ the next letter is the larger label and $C_H=U_i$. A proper positive cap occurs exactly when
$$
 0<V_j-U_i<\lambda_h .
 \tag{34}
$$
Advancing this whole high contact letter preserves the main counts. Outside the two critical pairs, the new vertex still satisfies (G) by §9.1, precluding (34). At a critical pair write
$$
 P=(r-7)(r+2)+2s-4\varepsilon_o,\qquad A=4(r+2-\varepsilon_h).
$$
If $P\le0$, the term $Aa$ alone is at least $A$ because the next contact letter exists and $p$ is even. Hence no proper cap is possible in the sufficient range of (32). In the uniform case $s=0$ the slack in (J) is a multiple of $4(r+2)$ whenever $r\equiv3\pmod4$. Here too only the full interval or no positive split can occur. This last congruence with $s=0$ is $k\equiv18\pmod{24}$.

For the converse choose $h=1$, $q=0$ and $a=\lfloor P/A\rfloor+1$. We specify choices giving $0<P<At_1$ with $P$ not divisible by $A$. Thus $1\le a\le t_1$ and $0<Aa-P<A$. Read $Q$ through its second main letter, then $H$ through its first main letter and $p=2(t_1-a)$ contact letters, then the rest of $Q$ followed by the rest of $H$. At the turn the slack is $Aa-P$. Before this turn during the high run $U$ only increases towards its value there. During the following low run $V$ only increases. The outer runs automatically satisfy (G). This constructs an admissible path at the required gap.

* For $r=6,s=5$ choose $\varepsilon_1=1,\varepsilon_6=0$. Then $A=28$, $P=2$.
* For $r\ge7,s>0$ take $\varepsilon_1=0$ and take $\varepsilon_6=0$ for $s\le4$, or 1 for $s=5$. Distribute the other ones among indices 2 through 5. Here $P=(r-7)(r+2)+d$ with $d=2s$ for $s\le4$ and $d=6$ otherwise. We have $0<d<r+2$, so $P$ is positive, below $4r(r+2)$ and not divisible by $A=4(r+2)$.
* For $s=0$ and $r\ge8$ outside $r\equiv3\pmod4$, we have $P=(r-7)(r+2)$, strictly between 0 and $4r(r+2)$ and not divisible by $A$.

Reflection covers low splits. This proves (3), with an existential quantifier over balanced allocations and insertion gaps. A location forbidding every positive split is distinct from a location admitting a proper, nonempty subinterval.

## 11. Enumeration, reflection and the correction for even excess

### 11.1. Weighted paths for unsplit words

For each balanced allocation use the unsplit components of lengths $u,v$ with $N=u+v=8+2k$. On the grid $0\le i\le u,\ 0\le j\le v$ allow a vertex exactly when $U_i\le V_j$. A high letter moves one step in $i$, a low letter one step in $j$. Define
$$
 P_{00}=1,\qquad
 P_{ij}=\mathbf1_{\{U_i\le V_j\}}(P_{i-1,j}+P_{i,j-1})\quad(i+j>0),
 \qquad \boxed{O_k=\sum_{t\ {\rm balanced}}P_{uv}} .
 \tag{35}
$$
Use zero outside the grid. The recurrence classifies paths by their last step. The recovery in §8.4 proves that distinct choices count distinct strings. The same $O_k$ is the unsplit portion of the next even upper budget.

A reflection-fixed unsplit word requires $t_i=t_{7-i}$ by (29). In that case $u=v$ and reflection sends $(i,j)$ to $(u-j,u-i)$, preserving the allowed set. Every allowed path to the line $i+j=u$ completes uniquely to a reflection-fixed path by reflecting the first half in reverse order. Hence the fixed count is
$$
 F_k=\sum_{\substack{t\ {\rm balanced}\\t_i=t_{7-i}\ {\rm for\ all}\ i}}
        \ \sum_{i=0}^u P_{i,u-i}.
 \tag{36}
$$
The number of reflection orbits is $(O_k+F_k)/2$.

### 11.2. Counting all positive subdivisions

A valid unsplit path starts with a low letter and ends with a high one. A high piece placed before all low letters fails (H), and a low piece placed after every high letter fails (28). Thus every exact-use split is obtained at an internal gap of its canonical merged word. At each of the $N-1$ such gaps there are two candidates.

1. Insert an early part of the next high letter.
2. Insert a late part of the previous low letter.

Both source letters exist, and the pieces are adjacent in their own component. Every candidate giving a positive interval yields one string regardless of the chosen mass. The recovery argument identifies the component, deleted occurrence and gap, so this procedure has no multiplicities even when the two parts are physically consecutive.

If $U_i<V_j$, both choices admit a small positive mass, since $C_H\le U_i$ and $C_Q\le T_*-V_j$. Internal equality is possible only at the two pairs in (J). At $U_i=V_j$ the high choice is allowed exactly for odd $p$. For even $p$ the next letter is the larger contact label or the next main letter, so $C_H=U_i$. For odd $p$ the difference $U_i-C_H$ equals $\lambda_h$. For the low choice reflection gives the same rule with $q$, since the reflected number of contact letters read is $2t_{h+4}-q$, of the same parity as $q$. In particular equality at a gap can prohibit a split altogether without producing a proper positive cap.

Let $Q_{ij}$ denote the number of allowed paths from $(i,j)$ to $(u,v)$, computed by starting with $Q_{uv}=1$ and using the two successors in (35). The subscripted count is distinct from the low word $Q$. Each internal vertex occurs on $P_{ij}Q_{ij}$ complete paths. Thus
$$
 \Delta_k=\sum_{t\ {\rm balanced}}
 \sum_{\substack{0<i+j<N\\U_i=V_j}}
 P_{ij}Q_{ij}
 \left(\mathbf1_{\{p\ {\rm even}\}}+\mathbf1_{\{q\ {\rm even}\}}\right),
 \qquad
 \boxed{E_k^{\rm word}=2(N-1)O_k-\Delta_k.}
 \tag{37}
$$
The endpoints of the path are excluded. Reflection interchanges the two split components. A fixed split string would have to have its unique adjacent equal pair in both components, which is impossible.

| Excess and interpretation | Number of strings | Fixed by reflection | Orbits |
|---|---:|---:|---:|
| $2k+1$, upper or exact | $O_k$ | $F_k$ | $(O_k+F_k)/2$ |
| $2k+2$, exact | $E_k^{\rm word}$ | 0 | $E_k^{\rm word}/2$ |
| $2k+2$, upper | $E_k^{\rm word}+O_k$ | $F_k$ | $(E_k^{\rm word}+O_k+F_k)/2$ |

### 11.3. Precisely which budgets need a correction?

At an internal equality in (J) write
$$
 M=a+c',\qquad J'=\varepsilon_h a+\varepsilon_{h+4}c',
 \qquad z'=4M-r+7.
$$
Then
$$
 z'(r+2)=4J'+2s-4\varepsilon_o.
 \tag{38}
$$
For $r\le5$ the right side of (J) is strictly negative, so equality requires $r\ge6$. In (38) the lower bound is $-2$, because $\varepsilon_o=1$ requires $s\ge1$. The upper bound is $4M+10=z'+r+3$. Thus $z'\ge0$ and $z'(r+1)\le r+3$, forcing $z'\in\{0,1\}$.

* If $z'=0$, then $r=4M+7$ and $4J'+2s=4\varepsilon_o$. The possibilities are $s=0,J'=0$ or $s=2,\varepsilon_o=1,J'=0$.
* If $z'=1$, then $r=4M+6$ and $4M+8=4J'+2s-4\varepsilon_o$. Since $J'\le M$ and $s\le5$, we must have $s=4,\varepsilon_o=0,J'=M$.

Each possibility gives a genuine correction. Choose $h=1,a=M,c'=0$ and the following entries.

| $k$ | $\varepsilon_1$ | $\varepsilon_6$ |
|---|---:|---:|
| $40+24M$ | 1 | 0 |
| $42+24M$ | 0 | 0 |
| $44+24M$ | 0 | 1 |

Fill the remaining entries to give sum $s$. The contact counts read are $p=2(t_1-M)$ and $q=0$, both even. As in §10.3, read through the second low main letter, the high main 1 and $p$ high contact letters, the rest of $Q$, then the rest of $H$. Both monotonicity arguments still apply with zero slack at the turn. It is an internal vertex on a complete allowed path with both candidates prohibited. This proves
$$
 \boxed{\Delta_k>0\iff k=40+24M,\ 42+24M\ \text{or}\ 44+24M
       \quad(M\in\mathbb Z_{\ge0}).}
$$
Equivalently the affected even excesses are $82+48M,86+48M,90+48M$. Theorems 1–3 are proved.

### 11.4. A second count for the first corrections

For $k=40,42$ every (I) path is valid. In the case $h=1$ equality requires $t_6=r$, $a=c'=0$, so $p\in\{2t_1-1,2t_1\}$ and $q\in\{0,1\}$. Put $b_2=2+2t_4$, $b_3=3+2(t_4+t_5)$ and $v=4+2(t_4+t_5+t_6)$. Let $j=b_3+x$ be the number of low letters consumed just before high main 2. After the forced $b_2$ low letters there are $y=j-b_2$ additional lows and $u_1=1+2t_1$ highs before that main letter.

The four equality vertices have local coordinates $(i,q)$ with $i\in\{u_1-1,u_1\}$ and $q\in\{0,1\}$. Within this portion of the path, the numbers of interleavings through such a vertex are
$$
 \binom{i+q}{i}\binom{u_1-i+y-q}{u_1-i}.
$$
Count the forbidden directions in (37) at each vertex. Their weighted sum is $(y+1)+0+2+(u_1+1)=6+2t_1+2t_5+x$. After the second high main letter the $2t_2$ contact letters interleave with the remaining $v-j$ lows. Everything else is forced. Reflection supplies the $h=2$ contribution. Thus for these two values of $k$,
$$
 \Delta_k=
 2\sum_{\substack{t\ {\rm balanced}\\t_6=r}}
 \sum_{x=0}^{1+2t_6}
 (6+2t_1+2t_5+x)
 \binom{1+2t_2+2t_6-x}{2t_2}.
 \tag{39}
$$
This gives $\Delta_{40}=10{,}854{,}660{,}480$ and $\Delta_{42}=10{,}838{,}836{,}710$. The general weighted recurrence gives $\Delta_{44}=326{,}304{,}077{,}436$. At $k=40,42$ there is a correction even though no contact has a proper positive split restriction. The correction counts forbidden placements, while (3) concerns nonempty proper intervals.

## 12. Numerical checks and how to reproduce them

The rational certificate in Appendix A establishes the global sign needed in §3. This section summarizes the finite checks carried out in deriving and independently checking the results. Appendix B reproduces the tabulated counts by a weighted path computation. The all-budget assertions and the real mass intervals follow from the preceding proofs.

### 12.1. Counts

The first column gives the odd excess. The final two columns refer to the **next** even excess. The counts distinguish different reflected strings.

| $2k+1$ | $O_k$ | $F_k$ | Odd orbits | Even exact | Even upper |
|---:|---:|---:|---:|---:|---:|
| 1 | 5 | 3 | 4 | 70 | 75 |
| 3 | 56 | 0 | 28 | 1,008 | 1,064 |
| 5 | 337 | 23 | 180 | 7,414 | 7,751 |
| 7 | 1,106 | 0 | 553 | 28,756 | 29,862 |
| 9 | 2,062 | 62 | 1,062 | 61,860 | 63,922 |
| 11 | 1,904 | 0 | 952 | 64,736 | 66,640 |
| 13 | 662 | 42 | 352 | 25,156 | 25,818 |
| 15 | 9,570 | 0 | 4,785 | 401,940 | 411,510 |
| 17 | 62,214 | 354 | 31,284 | 2,861,844 | 2,924,058 |
| 19 | 214,106 | 0 | 107,053 | 10,705,300 | 10,919,406 |
| 21 | 400,670 | 950 | 200,810 | 21,636,180 | 22,036,850 |
| 23 | 364,000 | 0 | 182,000 | 21,112,000 | 21,476,000 |
| 25 | 124,130 | 638 | 62,384 | 7,696,060 | 7,820,190 |

The odd counts from 7 through 17 agree with [V, §11.3]. Enumeration of all 5,040 permutations at zero excess found 5,039 of positive energy and 28 maximizers, all with $J=1,T=4$.

### 12.2. Physical checks at 19 and 20 extra atoms

For direct evaluation, initialize $A_1,\ldots,A_7$ and all previously seen masses $s_i$ to zero. For each letter $a_w$ in physical order add $w s_{a+1}$ to the energy, with $s_8=0$, then increase $s_a$ by $w$ and set $A_a=w+\max_{i\le a} A_i$. The final maximum of the $A_i$ is $T$. For path checks take minima from the two ends, adding one for each descent. For $J=1$ an atom is good precisely when the two minima there sum to one.

For $k=9$ the 20 balanced allocations gave 214,106 distinct strings before splitting. One enumeration placed the high letters in order, choosing nondecreasing numbers of preceding low letters subject to (I). Each string passed the direct physical checks for row masses, $T$, $E$, both descent minima, all atoms good, and the match between components and actual prefix levels. Every allocation was recovered, no string was repeated and none was fixed by reflection. A second calculation by comparison of all position pairs checked 3,196 of the strings. For the full set, sort the ASCII strings in increasing lexicographic order, append one LF to each, and concatenate. The SHA-256 digest is

~~~text
3ccb667ec0b75445204ca08ca5463bf2fa72e77c31afebacad9df857a2393e22
~~~

At $b=20$ every base string has 25 internal gaps. A first check covered the 5,352,650 high placements, explicitly evaluated 30,941 split examples and used reflection for the low count. The subsequent independent check used physical prefix and suffix optima to compute both directions at every gap. For example, when moving an early part $\alpha$ of label $a$ to a gap before its original position, only a selection taking the early part and omitting the later one can improve the old optimum. A selection taking both has only equal labels between them and can be merged back. The best selection taking the early part alone has weight
$$
 C_{\rm phys}+\alpha+S_{\rm phys},
$$
where the prefix optimum is restricted to labels at most $a$, and the suffix optimum to labels at least $a$ with the original letter excluded. This gives an independent cap by subtraction from $T_*$. The low calculation uses reflection. Intersecting with the strict positivity interval gave the same answer as (H) and (28) in every case.

| Type of choice | High | Low | Total |
|---|---:|---:|---:|
| Admissible placements | 5,352,650 | 5,352,650 | 10,705,300 |
| Contact splits | 3,125,422 | 3,125,422 | 6,250,844 |
| Main splits | 2,227,228 | 2,227,228 | 4,454,456 |
| Main splits with a proper cap | 986,144 | 986,144 | 1,972,288 |
| Contact splits with a proper cap | 0 | 0 | 0 |

The high main counts with a proper cap, in label order $1,2,3,4$, are $748{,}930$, $89{,}768$, $147{,}446$, $0$. The low counts in order $4,5,6,7$ are their reverse. Thus all 1,972,288 proper restrictions concern main letters. The nonempty interval count excludes the exterior high insertion before the first letter and the exterior low insertion after the last letter, each impossible for all 214,106 base strings.

An additional enumeration actually formed **all 10,705,300 words of length 27**, with one admissible positive mass assignment per word. For a reproducible choice in the integer units of (31), take the smaller of the applicable cap and the original numerator minus one for the inserted piece. At this budget both quantities are positive at every internal gap. It recomputed the seven mass totals, physical retention and energy. From each resulting label string it separated the components at the first 3 as in §8.4, recognized the repeated component label and located the occurrence removed by the canonical merge. The triples consisting of the recovered base string, side and gap covered the $214{,}106\cdot2\cdot25$ possibilities once each. There were no discrepancies or reflection-fixed strings. The split involved label 4 in 963,036 strings, and the two pieces were physically adjacent in 5,566,756 strings. The latter count also equals $26\cdot214{,}106$.

Separate checks of 50,750 positive examples included the shortest-path and goodness tests. A further 9,373 examples exceeded the proposed weight limit and failed the retention requirement as expected. The exhaustive string check used one assignment per string. It does not enumerate the continuous intervals of positive masses.

### 12.3. Other checks

For $k=2,\ldots,120$, a weighted calculation covered 1,254 balanced allocations and 6,839,130 grid vertices. Exactly 24,896 vertices passed the main-count test while failing the weighted test. Each was checked in a physical interleaving by placing the first $j$ low letters, the first $i$ high letters, the remaining low letters and the remaining high letters. The retention increased above $T_*$ and the ratio decreased. All 688 internal equality vertices agreed with (J), with 172 of each parity pair. Inserting a small and a large part on both sides at each such vertex gave 1,376 allowed and 1,376 forbidden cases, as predicted by parity. The 76 budgets in this range satisfying (3) each supplied a contact example at its cap and a failing example just beyond it. At $b=84$ the 27 half-integer numerator choices from $1/2$ to $27/2$ agreed with §10.2.

A separate counting method used unrestricted binomial path counts and subtracted paths according to the first horizontal step into a forbidden vertex. Vertical steps cannot leave the allowed region. For a first exit at $(i,j)$ count unrestricted paths to $(i-1,j)$ and subtract those with each earlier first exit, using binomial coefficients for the intervening path. Multiply the resulting first-exit counts by the unrestricted counts to the target. Subtract their sum from the unrestricted total. Applying this method to components with one letter actually subdivided gives a second test of the split counts. The two inserted masses used were half a unit of (31) and the original numerator minus half a unit. Since all caps have integer numerators, the first detects any positive interval and the count difference detects proper caps. Across $k=0,\ldots,12$, $39,\ldots,45$ and $63,\ldots,69$, all 43,592 substitutions agreed with the weighted calculation.

Direct generation of the 128,976 possible reflected half-path completions for palindromic allocations at $k=0,2,\ldots,12$ gave (36). For excesses 1 through 7, checking all interleavings without first filtering by (G) gave respectively 70, 1,008, 1,260, 22,968, 11,286, 250,536 and 56,056 candidates. The even tests included each choice of the letter to divide with a small positive inserted mass. All maximizing counts agreed with the table. In the sparse comparison of §6.5, enumeration of the 747 ordered choices of counts and boundary with $r=0$ and $S>L$ included 333 empty central contacts and precisely three permutations of the exceptional negative-$D$ case.

## Appendix A. Exact Bernstein certificate for (A)

The two appendices use Python 3 with the standard library and assertions enabled. Each code digest covers the UTF-8 bytes starting at the first import and ending with one LF after the last statement, excluding the Markdown fences.

Write $b_{j,n}(x)=\binom nj x^j(1-x)^{n-j}$. For $n=5,6$ the square matrix with entries $b_{j,n}(i/n)$ is invertible. A polynomial of degree at most $n$ vanishing at these $n+1$ points vanishes identically, and these basis functions are independent by their distinct orders at zero. The code solves for the coefficients first in $Z$ and then in $X$. The degree bounds in §3.4 make this an exact change of basis. Positivity is tested on **all 126 coefficients**, including those on the boundary of each square. Values at the interpolation nodes alone would give no such sign certificate.

SHA-256 of the code block is `89d33b679fcc9d4a4a21aae25ac2d4b502420ee908e16780efdf5420a250d725`.

~~~python
from fractions import Fraction as F
from math import comb

def sample(region, x, z):
    L = 5*x if region == 1 else 6+6*x
    K = 49+L
    T = (1+(48-L)*z/25, 1+z, 2+(680-39*(L-6))*z/1000)[region-1]
    y = 4*T*(7-T)
    U0 = T*(3-T)**2/2
    U1 = 1+(T*(3-T)-1)**2/(2*T-1)
    U2 = T*(T*T-5*T+8)/2 if region == 2 else F(2)
    H = ((5-L)*U0+(L+1)*U1 if region == 1 else
         6*U2-F(12,13)*(12-L)*(U2-U1))
    return 26*(2*T-1)*(y*(K-y)-K*H)

def bernstein(values):
    n = len(values)-1
    rows = []
    for i, y in enumerate(values):
        x = F(i,n)
        rows.append([comb(n,j)*x**j*(1-x)**(n-j)
                     for j in range(n+1)] + [y])
    for j in range(n+1):
        p = next(i for i in range(j,n+1) if rows[i][j])
        rows[p], rows[j] = rows[j], rows[p]
        rows[j] = [a/rows[j][j] for a in rows[j]]
        for i in range(n+1):
            if i != j:
                c = rows[i][j]
                rows[i] = [a-c*b for a,b in zip(rows[i],rows[j])]
    return [row[-1] for row in rows]

expected = (312, 2184, F(33076060581291,488281250000))
for region, target in enumerate(expected,1):
    grid = [bernstein([sample(region,F(i,6),F(j,5)) for j in range(6)])
            for i in range(7)]
    B = [b for col in zip(*grid) for b in bernstein(col)]
    assert len(B) == 42 and min(B) == target and all(b > 0 for b in B)
    print(region, len(B), min(B))
~~~

## Appendix B. Reproducing the word counts

Use the common denominator in (31). A letter is represented by its label, integer mass and a flag, zero for a main letter and one for a contact letter. The prefix routine records both the unrestricted optimum and the compatible optimum immediately before each letter. Reflecting the low word gives the suffix data. The two grid arrays count paths ending and starting at each vertex. The code tests the two caps themselves, so the result can be compared with the parity rule in (37).

For comparison the count using only (I) for one allocation is
$$
 \mathcal N(t)=
 \sum_{x=0}^{1+2t_6}
 \binom{2+2t_1+2t_5+x}{1+2t_1}
 \binom{1+2t_2+2t_6-x}{2t_2}.
$$
Indeed, in the notation of §11.4, the first high main letter must follow $b_2$ low letters, the second must follow at least $b_3$, and the third must follow all $v$. These three requirements suffice for (I), since only a high main letter can reduce the count difference. For $j=b_3+x$ the first factor interleaves $1+2t_1$ high letters with $j-b_2$ low letters before high main 2, and the second interleaves the next $2t_2$ highs with $v-j$ lows. This is the count in [V, §11.2], used here for comparison also outside the range where (I) decides the weighted test.

The printed columns are odd excess, odd count, odd fixed count, odd orbit count, exact count and upper-budget count at the next even excess, $\Delta_k$, and the excess of the (I)-only count over $O_k$. The last two columns check the first corrections and the failure at 83. The integer assertions check the main and contact totals at 20 and compare the three budget criteria on the indicated finite range. This program counts paths. The direct physical checks in §12.2 used a separate enumeration.

SHA-256 of the code block is `5dc617c7d8cc8588b36590a79ef194ef7c6526573412e4c4cf19c55d1d1e26ac`.

~~~python
from itertools import combinations
from math import comb

def prefixes(word):
    best = [0]*8
    U, C = [0], []
    for label, w, _ in word:
        C.append(max(best[:label+1]))
        best[label] = C[-1]+w
        U.append(max(best))
    return U, C

def tally(t):
    r = sum(t)//6
    D = 14*(r+1)*(r+2)
    unit = [4*(2*r+2-x) for x in t]
    d = [x*y for x,y in zip(t,unit)]
    c = (D+sum(d[:3])-sum(d[3:]))//2
    T = (7*D-sum(d))//2

    def part(start, masses):
        out = []
        for i,w in enumerate(masses,start):
            if i > start:
                w -= d[i-2]
            if i < start+3:
                w -= d[i-1]
            out.append((i,w,0))
            if i < start+3:
                z = unit[i-1]
                out.extend([(i+1,z,1),(i,z,1)]*t[i-1])
        return out

    H = part(1,[D,D,D,c])
    Q = part(4,[D-c,D,D,D])
    u,v = len(H),len(Q)
    U,C = prefixes(H)
    R,B = prefixes([(8-a,w,m) for a,w,m in Q[::-1]])
    V = [T-x for x in R[::-1]]
    assert U[-1] == R[-1] == T
    P = [[0]*(v+1) for _ in range(u+1)]
    Z = [[0]*(v+1) for _ in range(u+1)]
    for i in range(u+1):
        for j in range(v+1):
            if U[i] <= V[j]:
                P[i][j] = (int(i+j == 0) + (P[i-1][j] if i else 0)
                           + (P[i][j-1] if j else 0))
    fixed = sum(P[i][u-i] for i in range(u+1)) if t == t[::-1] else 0
    counts, limited = [0,0], [0,0]
    delta = 0
    for i in range(u,-1,-1):
        for j in range(v,-1,-1):
            if U[i] > V[j]:
                continue
            Z[i][j] = (int(i+j == u+v) + (Z[i+1][j] if i < u else 0)
                       + (Z[i][j+1] if j < v else 0))
            n = P[i][j]*Z[i][j]
            if not n or i+j in (0,u+v):
                continue
            assert i < u and j > 0
            for (_,w,m),cap in ((H[i],V[j]-C[i]),(Q[j-1],T-U[i]-B[v-j])):
                if cap <= 0:
                    assert U[i] == V[j]
                    delta += n
                else:
                    counts[m] += n
                    if cap < w:
                        limited[m] += n
    assert sum(counts)+delta == 2*(u+v-1)*P[u][v]
    naive = sum(comb(2+2*t[0]+2*t[4]+x,1+2*t[0]) *
                comb(1+2*t[1]+2*t[5]-x,2*t[1]) for x in range(2+2*t[5]))
    return P[u][v],fixed,*counts,*limited,delta,naive-P[u][v]

def totals(k):
    r,s = divmod(k,6)
    rows = (tally(tuple(r+int(i in e) for i in range(6)))
            for e in combinations(range(6),s))
    return tuple(map(sum,zip(*rows)))

for k in [*range(13),40,41,42,43,44]:
    odd,fixed,main,contact,lm,lc,delta,extra = totals(k)
    even = main+contact
    print(2*k+1,odd,fixed,(odd+fixed)//2,even,even+odd,delta,extra)
    if k == 9:
        assert (main,contact,lm,lc) == (4454456,6250844,1972288,0)
    assert (extra == 0) == (k <= 40 or k == 42)
    assert (delta > 0) == (k >= 40 and k%24 in (16,18,20))
    assert (lc > 0) == (k == 41 or (k >= 43 and k%24 != 18))
~~~

## Companion manuscripts and review status

The reference keys are local to this manuscript. In particular [S] below denotes the structural paper, independently of any keys used in [V]. The version identifiers below specify the texts cited. The publication candidates for [S] and [C] are used for the corresponding references. Their public availability has not been confirmed.

**[V]** *Sharp ordered trimming for seven labels with six to eighteen extra atoms*. Audited English manuscript of 25 December 2026. See §§1.1–1.3 for the conventions, values and equality theorem, §2 for the construction, §3.1 for (N4), §4.1 for the height identity, §5 for (N7)–(N12), §7.1 for (N15), §8 for (N20)–(N22), and §§9–11 for (N25)–(N27), the split tests, counts and ties.

`05-seven-label-finite-atomic-budgets-six-through-eighteen-and-extremal-words-english-audited-2026-12-25.md`

SHA-256 `9223e32f87387c3d7a90446bbb93420f486d66dac0acc2f418984b5218ee2aa6`

**[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Publication candidate of 25 December 2026, manuscript dated 24 December 2026. The structural theorem in §1 includes seven rows at excess at least 19. The thresholds there are sufficient.

`05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md`

SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`

**[C]** *Central optimization and exact ordered trimming under a total atom budget*. Publication candidate of 25 December 2026. See the table and theorem in §1, the attainment statement and §1.1 for the use of the structural result. Section 10 specifies the scope of the classification.

`05-central-optimization-closed-form-large-atomic-budgets-english-public-2026-12-25.md`

SHA-256 `bb4fe772774145436b30c398798d766055698181710465a15b75264566214a6b`

**[X]** *Sharp ordered trimming for six labels with 6 to 191 extra atoms*. Audited English manuscript of 25 December 2026. See §1, Theorem 1, for the six-label range.

`05-six-label-finite-atomic-budgets-six-through-one-hundred-ninety-one-english-audited-2026-12-25.md`

SHA-256 `033e84876c0baee40e04332891d6054a7b01b53a33aa4d4a705f9b2521332882`

**Work in progress.** The mathematical arguments have received independent written checks. The complete English draft, including Appendices A and B, passed an independent mathematical audit covering all 16 clarifications. A separate review of the final differences from the draft is pending. Exact correspondence with the individual samples used in earlier checks remains unverified (HOLD). The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority and public availability of the companion manuscripts have not been established.
