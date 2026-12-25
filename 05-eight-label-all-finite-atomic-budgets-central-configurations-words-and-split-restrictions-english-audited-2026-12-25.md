# Sharp ordered trimming for eight labels at every finite atom budget

**Extension 5 · Central configurations, physical words and restrictions on mass splits · 25 December 2026**

**English research manuscript · Work in progress.** The arguments for the upper bounds and reduced configurations received an independent written mathematical check. A separate written check of the physical words, mass intervals and counts used those structural conclusions. The independent written mathematical audit of the complete English draft returned **PASS**. A separate reviewer’s final comparison of this edition with that draft is pending. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked, priority has not been assessed and the public availability of the companion manuscripts remains unconfirmed.

## Abstract

For eight independent real random variables with finitely supported laws, we maximize the squared loss under ordered closed cuts divided by the sum of the seven adjacent strict inversion probabilities. The total budget is $8+b$ positive labelled atoms. The structural theorem [S] and the central optimization theorem [C] give the value for $b\ge6$. We give a proof for $0\le b\le5$ and classify the equality cases for every budget. Two types of reduced configurations suffice. A central transfer occurs exactly at excesses $3,5,7,9,11$. A test on every physical prefix characterizes the allowed interleavings. It also determines the exact interval of real masses for a split letter. At odd excess $2k+1$, a contact letter with a proper nonempty interval of split ratios occurs for some extremal word exactly when $k\ge7$ and $14\nmid k$. At excess 15 one such interval has upper endpoint $1/3$. We count expanded label words, including the effect of reversal and the distinction between using the full budget and imposing an upper bound.

## 1. Setting and results

### 1.1. The physical problem

For $i=1,\ldots,8$ let $X_i$ be independent real random variables with finitely supported laws $P_i$. A row means one label $i$. Discard zero masses and combine masses at the same position within a row. A position used by different rows costs one atom per row using it. Each row has mass one. We allow at most $8+b$ positive labelled atoms in total, where $b$ is a nonnegative integer. With $-\infty=c_0\le c_1\le\cdots\le c_8=+\infty$ and all intervals intersected with the real line, put

$$
 E=\sum_{i=1}^7 \Pr(X_i>X_{i+1}),\qquad
 T=\max_c\sum_{i=1}^8 P_i([c_{i-1},c_i]),\qquad R=8-T,
 \qquad C_{8,8+b}=\sup_{E>0}\frac{R^2}{E}.
 \tag{1}
$$

Repeated finite cuts can retain a singleton. An empty row in a selection still leaves all earlier and later selections in order. The cost has no edge from row 8 to row 1.

Sort atoms by position, breaking ties in increasing label order, and assign distinct increasing ranks in $(0,1)$. This gives the **physical word** with its masses. For any weighted word $W$, write $T(W)$ for the largest weight of a nondecreasing subsequence of labels, allowing the empty subsequence. The closed-cut optimum is exactly this quantity. A cut gives such a subsequence. Conversely, place each internal cut at the largest position selected in rows up to its index, using $-\infty$ for an empty prefix. All selected atoms are retained. The convention for ties preserves strict adjacent inversions, so $E$ is the sum of the products of the masses of inverted pairs from consecutive labels. In particular $E=0$ exactly when $T=8$. Such inputs are excluded from the quotient.

We count **expanded label strings**. A string is counted once if some positive real masses on it attain the optimum. Coordinates, continuous choices of masses and ways of identifying positions have no additional weight in the count. Distinct ranks always realize a string. Ties can be reinstated by identifying the positions of consecutive strictly increasing blocks. Consecutively subdividing any one letter into positive pieces at distinct ranks preserves $T$ and $E$, since a subsequence using one piece can include them all and the inverted products add. Thus the sharp values for an upper bound and for exact use agree. Their sets of strings can differ.

Reflection reverses the word and replaces each label $i$ by $9-i$, carrying its mass along. It preserves $T$ and $E$. We count a distinct reflected string separately and also give the number of fixed strings.

### 1.2. Value theorem

Use the notation

$$
 \begin{gathered}
 k=\lfloor b/2\rfloor=7r+h,\quad 0\le h<7,\qquad
 g(t)=\frac{2t}{t+1},\qquad
 \delta_r=g(r+1)-g(r)=\frac{2}{(r+1)(r+2)},\\
 L=G_7(k)=7g(r)+h\delta_r,\qquad
 \mathcal F=\frac{4R^2}{E}-64 .
 \end{gathered}
 \tag{2}
$$

The positive increments $\delta_r$ strictly decrease. Consequently the largest sum of $g(t_i)$ over seven nonnegative integer counts of total at most $k$ is $L$. Equality requires the full total and a **balanced allocation**, with $h$ entries $r+1$ and the others $r$. Indeed, transferring one unit from a larger to a smaller count strictly increases the sum if the two differ by at least two.

**Theorem 1.** For every integer $b\ge0$ a positive-energy maximum exists and

$$
 \boxed{\displaystyle C_{8,8+b}=\frac{64+F_b}{4}.}
 \tag{3}
$$

If $k$ is even or $b\in\{3,7,11\}$, then $F_b=L$. In the other cases set

$$
 F_b=L-\frac{\eta^2}{L+\kappa}.
 \tag{4}
$$

| Case in (4) | $\eta$ | $\kappa$ |
|:---|:---:|:---:|
| $h=0$ | $2/(r+1)$ | $2(r-1)$ |
| $h>0$, $r$ odd | $\delta_r$ | $2(r+1)^2/(r+2)$ |
| $h>0$, $r$ even, $\min(h-1,7-h)\ge r$ | $\delta_r$ | $2r$ |
| $h>0$, $r$ even, $\min(h-1,7-h)<r$ | $\delta_r$ | $2r^2/(r+1)$ |

Every maximizer has the same retention and energy,

$$
 \boxed{\displaystyle T_*=4-\frac{F_b}{16},\qquad E_*=1+\frac{F_b}{64}.}
 \tag{5}
$$

Here $0\le F_b\le L<14$, so $T_*>3$. The claim about every maximizer includes all positive real masses and both budget conventions.

| Excess $b$ | $C_{8,8+b}$ | Excess $b$ | $C_{8,8+b}$ |
|:---:|:---:|:---:|:---:|
| 0–2 | $16$ | 10 | $86/5$ |
| 3 | $65/4$ | 11 | $69/4$ |
| 4–5 | $33/2$ | 12–13 | $35/2$ |
| 6 | $50/3$ | 14–15 | $124/7$ |
| 7 | $67/4$ | 16–17 | $107/6$ |
| 8–9 | $17$ | 18–19 | $1666/93$ |

### 1.3. Equality theorem and scope of the proof

**Theorem 2.** At excesses $0,1,2$ all equality cases come from the two increasing components $1234$ and $5678$, with the subdivisions and cumulative mass inequalities in §9. For $b\ge3$, take the regular configurations of §6.1 or the central transfers of §6.2, including their reflections. Interleave the two components in their respective orders subject to (G) in §7. A regular configuration may use one additional subdivision at odd excess, with exactly the masses in (S) of §8.1. A transfer already uses the additional letter. These rules are necessary and sufficient. The attaining label string determines the component orders, the type of reduced configuration and the positions of any subdivision. For $b\ge3$ the masses are unique on a string without subdivision, and a single split parameter with an explicit interval describes all masses on a subdivided string.

**Theorem 3.** At exact odd excess $b=2k+1$, there exists an attaining string with a subdivided contact letter whose admissible split ratios form a nonempty proper subinterval of $(0,1)$ if and only if $k\ge7$ and $14\nmid k$. Sections 9–10 give exact counting formulas at every budget and the counts through excess 19.

The following division of the argument specifies which assertions are inherited.

* For $b\ge6$, [S, §1, structural theorem] gives the structure of **every** physical maximizer. The value in (3)–(4) and positive rational attainment in this range follow from [C, §1, (1)–(2)]. For eight rows the exceptional odd-budget test there is $\min(h,6-h)>r(r+2)$, possible only for $r=0$ and $1\le h\le5$. For odd $k$ this gives $b=3,7,11$ on extending the formula to small budgets. Only 7 and 11 lie in the cited range.
* Sections 2–4 supply the small-budget argument, including the structural conclusion, without extending the hypotheses of the two cited theorems by assumption. We use the dimension-independent arguments of [N, §§3.1, 5, 7.1] with eight rows. The value theorems of [N] and [6] concern seven rows with $6\le b\le18$ and six rows with $6\le b\le191$, respectively.
* The classification of all maximizers is outside the stated scope of [C]. We use its inequalities and keep track of strictness, vanishing coordinates and the physical meaning of equality. Sections 5–10 give the proposed classification, split restrictions and counts. Appendix A certifies a finite set of rational comparisons in the proof. Appendix B reproduces the count table. Finite tests of physical strings are reported separately in §11.

## 2. Existence and two elementary comparisons

### 2.1. Compactness at small budgets

We give the normalization in [S, §1.1] since the quotient is undefined at some points of a closed mass simplex. Fix a word of length $s$ containing every label. Allow nonnegative masses of a common positive row sum for the moment. Write $D$ for the least mass outside a nondecreasing subsequence and $Q_0$ for the sum of adjacent inverted products. The objective $D^2/Q_0$ is invariant under common scaling.

For positive energy, scale to $D=1$. Clip every coordinate at one. Every complement of a nondecreasing subsequence still has mass at least one. A clipped coordinate in a complement suffices on its own, and the other complements were unchanged. Let $m$ be the largest clipped row sum. Restore each smaller row towards its original coordinates until its sum is $m$. This is possible since the common original sum is at least $m$. The complement inequalities persist and $Q_0$ has not increased relative to the scaled original.

Minimize $Q_0$ over nonnegative coordinates with equal row sums at most $s$ and all those complement inequalities. For each word with a positive-energy assignment this is a nonempty compact set. The common sum is at least $1/8$, and $Q_0=0$ would give an ordered positive support and a complement of mass zero. The minimum is positive. At a minimum $D=1$, since otherwise a common reduction improves the cost. Normalize to unit row sums and remove zeros. Taking the best among finitely many words proves attainment under the cap whenever a positive-energy example exists. Consecutive subdivision then gives exact attainment. Any maximizer using exactly the allowed number is also a maximizer under the cap.

### 2.2. Witnesses for $0\le b\le5$

The word $56781234$ with all masses one gives $T=4$, $E=1$. One or two consecutive extra pieces give the same ratio. For the next budgets the following data are in physical order. Each list of numerators has the common denominator indicated.

| $b$ | String | Denominator | Mass numerators |
|:---:|:---|---:|:---|
| 3 | 45656781234 | 16 | 1 14 2 2 14 16 16 16 16 16 15 |
| 4 | 567878121234 | 8 | 8 8 7 1 1 7 7 1 1 7 8 8 |

At 3 the two pure parts $4565678$ and $1234$ each retain $63/16$ and $E=65/64$. At 4 the parts $567878$ and $121234$ each retain $31/8$ and $E=33/32$. Indeed in either example the internal adjacent reversals cost one equal-mass deletion each, and a subsequence visiting the first part and then the second can use only a common label 4, if present. The cross cost is one. Subdivide once more at 4 to obtain 5. Hence the lower bounds for $4R^2/E$ at excesses 0 through 5, in order, are

$$
 (K_0,K_1,K_2,K_3,K_4,K_5)=(64,64,64,65,66,66).
 \tag{6}
$$

### 2.3. Two rows with arbitrary total masses

Call an atom a participant if it belongs to an inversion between the two rows in their given strict order. A right-row atom occurring before a left-row atom makes such an inversion. Let $P$ be the sum of the inverted products, $d$ the minimum mass deleted to order the two rows, and $t$ the smaller of the two participant counts. A cut retaining left letters before it and right letters after it realizes the optimum. Nonparticipants can always be retained. If $t=0$ then $d=P=0$. Throughout, a zero capacity forces its associated deletion variable to vanish and we omit the corresponding quotient.

For $t>0$ the comparison of [N, (N15)] is

$$
 P\ge\frac{d^2}{g(t)} .
 \tag{7}
$$

After reversing and exchanging sides if needed, read the $t$ left participants from right to left. Write $a_j$ for their masses, $A_j$ for the cumulative sums from $A_0=0$, and $b_j$ for the right mass before the current letter. Cutting just after it gives $d\le A_{j-1}+b_j$. Deleting these $t$ left letters suffices. Thus $z_j=\min\{a_j,(d-A_{j-1})_+\}$ sums to $d$ and

$$
 P=\sum_j a_j b_j\ge\sum_j z_j\left(d-\sum_{l<j}z_l\right)
 =\frac{d^2+\sum_j z_j^2}{2}\ge\frac{t+1}{2t}d^2 .
$$

At equality $z_j=d/t>0$. Since each $b_j>0$, equality forces $a_j=z_j$ and $b_j=(t-j+1)d/t$. Successive differences of the $b_j$ give right blocks of mass $d/t$. Thus the participating part in increasing order consists of $t$ right-left pairs of blocks of equal mass $d/t$. At least one side is unsplit throughout. The other side can have positive consecutive pieces within a block. Conversely these blocks give equality, as seen by combining the pieces and using the disjoint inverted pairs. This comparison needs neither row to have unit total mass.

## 3. Small budgets force one descent and a principal atom in each row

Throughout this section $0\le b\le5$ and the input maximizes the positive-energy quotient under the cap. We first establish a bound that allows arbitrary paths.

### 3.1. An eight-row circular estimate

Let $r_x$ be the best weight of a nondecreasing subsequence ending at atom $x$ of mass $a_x$. Put the interval $[r_x-a_x,r_x]$ in $[0,T]$. Within each row the interiors are disjoint, with total length one. If an atom of row $i$ precedes one of row $i+1$ physically, the right endpoint of the first interval is at most the left endpoint of the second. Write $m_i$ for the first moment of the indicator of the interval union of row $i$ and set $D_i=m_{i+1}-m_i+T\Pr(X_i>X_{i+1})$. The moments lie in $[1/2,T-1/2]$, by packing unit mass at either end. Thus $T\ge1$ and

$$
 R-TE\le 7-m_8+m_1-TE=\sum_{i=1}^7(1-D_i).
$$

We adapt [N, (N7)–(N12)] to eight rows. Identify the endpoints of $[0,T]$. For the source row of an edge write $a_j,e_j,z_j$ for its interval lengths, right endpoints and following gaps in circular order. The gaps sum to $d_0=T-1$. Use the representative $[\,\cdot\,]_T$ in $[0,T)$, and set

$$
 \phi(y)=\sum_j a_j(a_j/2+[y-e_j]_T),\qquad
 v_j=\phi(e_j+)-1/2=\sum_l z_l\sum_{\nu\in(j,l]}a_\nu .
$$

The inner sum runs forward and is empty for $l=j$. Indeed, cutting at $e_j$, the contributions from lengths and half lengths sum to $1/2$, and the path from $e_\nu$ to $e_j$ pays gap $z_l$ just for $\nu\in(j,l]$. If $f$ is the receiving row's indicator, $D_i\ge\int\phi f$. An interval point $y<e_j$ in the receiving row forces an inversion with atom $j$ and supplies the wrap of length $T$. Endpoints of measure zero have no effect.

Use $0\le f\le1$, $\int f=1$ and integrate the linear ramps of $\phi-1/2$. Each ramp starts at $v_j$ and ends at $v_{j+1}+Ta_{j+1}$. For $0\le\theta\le d_0/2$ this gives

$$
 1-D_i\le \frac12-\theta+\int_0^T(\theta-\phi(y)+1/2)_+\,dy
 =\frac12-\theta+\frac12\sum_j
 \big((\theta-v_j)_+^2-(\theta-v_j-Ta_j)_+^2\big).
 \tag{8}
$$

For $a\ge0$ the derivative in $u$ of $(u_+^2-(u-Ta)_+^2)/2$ is $\min(Ta,u_+)$. Hence the final expression is jointly convex in $\theta$ and the gaps at fixed $T$. For $T>1$, use the convex combination of gap vectors concentrated at a single gap $l$ with weights $z_l/d_0$. At each vertex choose its minimizing $\theta$ and use the weighted mean of these choices in (8). This bounds $1-D_i$ by the weighted mean of the vertex minima.

At a single gap, read backwards starting with the interval just before the gap. Let $s_j$ be the mass already read, so $v_j=d_0s_j$. Telescoping the first squares in (8) at consecutive cumulative masses leaves $(1-\theta)^2/2$ plus a sum of terms

$$
 \lambda_j(\theta-d_0(s_j+a_j))-\lambda_j^2/2,\qquad
 \lambda_j=\min\{a_j,(\theta-d_0(s_j+a_j))_+\}.
$$

Indeed the last positive part at total mass one vanishes. Put $\Lambda=\sum\lambda_j$ and let $t$ count indices with $s_j+a_j<1/2$. Only these can have $\lambda_j>0$, since $\theta\le d_0/2$ and $d_0>0$. Since $\lambda_j\le a_j$, we have $\sum \lambda_j(s_j+a_j)\ge(\Lambda^2+\sum \lambda_j^2)/2$. For $t>0$ use $\sum\lambda_j^2\ge\Lambda^2/t$ and maximize the resulting quadratic in $\Lambda$. For $t=0$ use $\Lambda=0$. After multiplying by $4T$ and minimizing in $\theta$ the bound is

$$
 \begin{aligned}
 U_T(t)&=2T\min_{0\le\theta\le(T-1)/2}
 \left((1-\theta)^2+\frac{\theta^2t}{T+(T-1)t}\right)\\
 &=g(t)+\frac{[T(3-T)-g(t)]_+^2}{2T-g(t)} .
 \end{aligned}
 \tag{9}
$$

The second line follows by taking the smaller of $(T-1)/2$ and $1-t/(T(1+t))$ as minimizer. The first line gives monotonicity and concavity in $t\ge0$ by taking the infimum of nondecreasing concave functions.

Reflect the interval coordinate and exchange the two rows to bound the same $D_i$ from the other side. For an interior row, pair the two vertex choices at the **same physical gap of its interval union**, exchanging the two ends under reflection. From the opposite ends of the cut count only cumulative masses strictly below $1/2$. In a row of $c$ letters the two counts sum to at most $c-1$, or $c-2$ when the half mass occurs exactly at a boundary. At an end row just one count is needed. Choose one gap per row with the above weights. In every realization the fourteen incident counts sum to at most $b$. Averaging both bounds on each edge and applying integer concavity gives, for $b\le5$,

$$
 4T(R-TE)\le\frac{(14-b)U_T(0)+bU_T(1)}2 .
 \tag{10}
$$

At $T=1$ there is no gap distribution. Equation (8) at $\theta=0$ gives $1-D_i\le1/2$ directly, and $U_1(t)=2$ for all $t$. Thus (10) includes this endpoint.

### 3.2. A strict bound for the retention

Set $\mathcal Y=4T(8-T)$. The witnesses give $E\le4R^2/K_b$, whence

$$
 \mathcal Y-\frac{\mathcal Y^2}{K_b}\le4T(R-TE).
$$

For $1\le T\le3$ use $K_b\ge64$, $b\le5$, $U_T(0)=T(3-T)^2/2$ and $U_T(1)\le V(T)=1+(T(3-T)-1)^2/(2T-1)$. An explicit certificate for the resulting contradiction is

$$
 \begin{aligned}
 P(T)&=256(2T-1)\left(\mathcal Y-\mathcal Y^2/64-
            (9U_T(0)+5V(T))/2\right)\\
 &=-448T+640T^2+64T^3+320T^4-128T^5,\\
 (1+x)^5P\left(\frac{1+3x}{1+x}\right)
 &=448+5568x+23680x^2+42624x^3+29120x^4+960x^5 .
 \end{aligned}
 \tag{11}
$$

All coefficients are positive. The substitution with $x\ge0$ covers $[1,3)$ and the leading coefficient gives $P(3)=960>0$. For $3\le T\le17/5$ the two $U$ values are $0,1$. The function $\mathcal Y$ increases and stays above $K_b/2$. The margin $\mathcal Y-\mathcal Y^2/K_b-b/2$ is smallest at $17/5$. There $\mathcal Y=1564/25$, and the minimum over (6) with its respective $b$ is $1019/2500>0$. This also contradicts (10). Consequently

$$
 T>17/5,\qquad E<529/400 .
 \tag{12}
$$

### 3.3. Paths, heights and residual costs

A path chooses one positive atom in each row in label order. Write $J$ for the least number of decreases of physical rank on a path. We have $E\ge J$ by independent sampling. To exclude $J=0$ we use the deletion argument of [N, (N4)], valid for $n\ge3$ under the hypothesis $R^2/E>2(n-1)$.

Take the earliest increasing path $w_1,\ldots,w_8$ by always taking the first available later rank, starting at the earliest atom in row 1. Greedy comparison with an increasing path guarantees completion. With

$$
 D_0=\sum_{i=1}^7\big(\Pr(X_i>w_{i+1})+\Pr(w_i>X_{i+1})\big)
$$

the cuts at $w_{i+1}$ give $R\le D_0$, since all ranks of row $i$ earlier than $w_i$ precede $w_{i-1}$ for $i>1$. Every closed cut retains at least one chosen atom, by taking the first $i$ with $w_i\le c_i$. Remove the least chosen mass $\epsilon$ from each path letter and divide all remaining masses by $1-\epsilon$. Positive energy implies $0<\epsilon<1$. The resulting statistics satisfy

$$
 R'\ge\frac{R-7\epsilon}{1-\epsilon},\qquad
 E'=\frac{E-\epsilon D_0}{(1-\epsilon)^2}.
$$

No product quadratic in the removed masses occurs, since the path is increasing. For $C=R^2/E\ge16>14$ one has $\epsilon\le E/D_0\le E/R<R/14$, and

$$
 (R-7\epsilon)^2-C(E-\epsilon D_0)
 \ge \epsilon R(C-14)+49\epsilon^2>0 .
$$

Thus $R'>0$, $E'>0$ and the quotient improves on a smaller support. Maximality excludes this case. Equation (12) now forces $J=1$.

Let $f_i(x)$ be the least number of descents in a prefix ending at rank $x$ in row $i$. Its lifted height is $H_i(x)=f_i(x)+x$. Add virtual unit atoms at ranks 0 and 1 with prefix costs 0 and $J$ at the two ends. The recursion $f_{i+1}(y)=\min_x(f_i(x)+\mathbf1_{\{x>y\}})$ makes $f_i$ nonincreasing in rank with total drop at most one. The height span in a row is strictly less than one. For every edge the residual is

$$
 \mathbf1_{\{x>y\}}+f_i(x)-f_{i+1}(y)
 =\lceil H_i(x)-H_{i+1}(y)\rceil
 =\mathbf1_{\{H_i(x)>H_{i+1}(y)\}} .
 \tag{13}
$$

Indeed the recursion gives nonnegativity and some predecessor of residual zero. The span then gives a difference strictly below one for every predecessor. Summing on a path gives the descent count minus $J$. Write $p_i$ for the expected residual on edge $i$ to $i+1$, including the terminal edge to height 2. The initial edge costs zero. Thus

$$
 E=1+e,\qquad e=\sum_{i=1}^8 p_i<129/400<13/40 .
$$

A **good** atom occurs on a shortest path. A **principal** atom has no incident lifted inversion with any adjacent atom, including the virtual rows. These definitions agree with [S, §§1, 3.1].

### 3.4. Quantiles and the cost of deleting outer atoms

Use quantile levels $\alpha_i=1/2$ except when a real edge $i$ has $p_i\ge9/40$. There is at most one such edge. In that case use $\alpha_i=3/8$, $\alpha_{i+1}=5/8$. Choose an actual atom of height $m_i$ whose closed lower and upper masses are at least $\alpha_i$ and $1-\alpha_i$ respectively, in lifted order.

For each real edge let $A_0=1-\alpha_i$ and $B_0=\alpha_{i+1}$. We have $p_i<A_0B_0$ in every case.

| Edge | $A_0,B_0$ in either order | Strict upper bound for $p_i$ |
|:---|:---:|:---:|
| Ordinary | $1/2,1/2$ | $9/40$ |
| Selected | $5/8,5/8$ | $13/40$ |
| Neighbor of selected edge | $3/8,1/2$ | $1/10$ |

If $m_i>m_{i+1}$, the two closed tails would cost at least $A_0B_0$. Heights are distinct, so $m_i<m_{i+1}$. Also $m_8<2$ because the upper tail has mass at least $3/8>e$.

On edge $i$ remove the mass $x_i$ of row $i$ above $m_{i+1}$ and the mass $y_i$ of row $i+1$ below $m_i$. Write $w_i=x_i+y_i$. The inverted products incident to these removals on this edge have sum $p_i^{\rm out}$ satisfying

$$
 p_i^{\rm out}\ge B_0x_i+A_0y_i-x_i y_i,\qquad
 w_i\le A_0+B_0-2\sqrt{A_0B_0-p_i}.
 \tag{14}
$$

The product of the two removed masses corrects for double counting. For the second bound use $x_i\le A_0$, $y_i\le B_0$ and $(A_0-x_i)(B_0-y_i)\ge A_0B_0-p_i$. The three rows of the table give respectively $w_i<4/5,4/5,3/10$. For instance, with these three bounds denoted by $W_i$, the differences $4(A_0 B_0-\bar p_i)-(A_0+B_0-W_i)^2$ are $3/50,3/50,31/1600$, where $\bar p_i$ is the corresponding cost bound in the table. Hence $p_i^{\rm out}\ge(\min(A_0,B_0)-w_i/4)w_i\ge3w_i/10$. On the terminal edge remove the mass above 2 and take $w_8=p_8^{\rm out}=p_8$.

Within each row the lower and upper removals are disjoint. No quantile atom is removed. An inversion left on edge $i$ after its own removals has **both** ends strictly inside $(m_i,m_{i+1})$. Neither end can be removed by the other incident edge. The open intervals for consecutive comparisons are disjoint, so no surviving atom participates on two edges. This proves both the mass count and the accounting of the residual products. With $w=\sum w_i$ and $p^{\rm out}=\sum p_i^{\rm out}$, the surviving cost is $e-p^{\rm out}$ and

$$
 p^{\rm out}\ge3w/10,\qquad w<13/12 .
$$

Suppose $w>0$. Eight quantile atoms and at least one other removed atom are unavailable for surviving comparisons. Using the smaller participant count $t_i$ on each, $2\sum t_i\le b-1$. At $b=0$ this is already impossible. For $1\le b\le5$ we have $\sum g(t_i)\le\lfloor(b-1)/2\rfloor\le K_b-64$. Apply (7) to the surviving comparisons and make their optimal deletions. On each of the two levels the retained letters are ordered in physical rank by row. Indeed the remaining lifted inversions have been removed, each intervening row still has its quantile, and the terminal removal excludes all ranks of level two or more. The two retentions are each at most $T$. Twice applying Cauchy–Schwarz gives

$$
 \begin{aligned}
 2R&\le8+w+\sqrt{(K_b-64)(e-p^{\rm out})},\\
 \frac{4R^2}{E}&\le\frac{(8+w)^2}{1+p^{\rm out}}+K_b-64<K_b .
 \end{aligned}
$$

The final inequality follows from $64(1+3w/10)-(8+w)^2=w(16/5-w)>0$. This contradicts (6). Therefore $w=0$. Each quantile is principal. Replacing the quantile of any one row by any positive atom of that row leaves the heights strictly ordered between the virtual endpoints, so (13) puts that atom on a shortest path. This proves the structural conclusion at every small budget.

## 4. The principal boundary and the small-budget optimum

### 4.1. Two levels

We can now work at a physical maximizer for any $b$. Section 3 covers $b\le5$, and [S, §1] supplies the same conclusions for $b\ge6$. Goodness and $J=1$ imply that all prefix costs are 0 or 1. Call level 0 the high component $H$ and level 1 the low component $Q$, following the physical construction in which $Q$ can precede $H$. In lifted order $H$ comes first. The physical and lifted orders agree within each component. Row 1 is entirely high, row 8 entirely low.

Every principal letter is above all atoms of the preceding row and below all atoms of the following row in lifted order. In a row, participants against the preceding row lie below its principals, and participants against the following row lie above them. Comparisons therefore use disjoint letters, and a principal in an intervening row orders all pairs from rows at distance at least two. This gives a sequence of principal blocks with only the corresponding two rows between successive blocks. Optimal deletions on different comparisons can be combined.

Choose a **principal boundary** $j$ with a high principal in $X=j$ and a low principal in $Y=j+1$. Such a boundary exists by the order of the principal blocks. A row with principals on both levels can allow two choices. All rows before $X$ are high and all rows after $Y$ are low. Under reflection the new minimum prefix cost is the old minimum suffix cost, equal to $1-f_i$ by goodness. Thus the levels interchange and $j$ becomes $8-j$.

### 4.2. Costs and counts at a boundary

We give the specialization of [C, (C1)–(C4)]. Use $x$ for the mass of low $X$ and $y$ for the mass of high $Y$. On the central edge restricted to $H$ write $p$ for the smaller participant count and $u$ for the minimum deletion. On $Q$ use $q,v$. Deleting all high $Y$ or all low $X$ in the respective comparisons gives $u\le y$, $v\le x$. Write $t_i,d_i$ for the corresponding counts and deletions on other edges. Their participants lie on a single level for each edge. Set

$$
 \begin{gathered}
 t=t_j=p+q,\quad A=\sum_{i<j}g(t_i),\quad B=\sum_{i>j}g(t_i),\quad
 a=\sum_{i<j}d_i,\quad c=\sum_{i>j}d_i,\\
 S=A+B+g(t),\qquad \Delta=j-4,\qquad z=4-T,\qquad
 \xi=x-v-y+u .
 \end{gathered}
 \tag{15}
$$

The central count adds the two within-level counts. The smaller participant count across the whole lifted edge can differ. The optimal weights within $H,Q$ separately are $j-x+y-a-u$ and $8-j+x-y-c-v$. Each is at most $T$. The only cross-level residual products are between low $X$ and high $Y$, of total $xy$. This gives

$$
 \begin{aligned}
 a+v+\xi&\ge z+\Delta,\qquad c+u-\xi\ge z-\Delta,\\
 e&\ge a^2/A+c^2/B+u^2/g(p)+v^2/g(q)+xy .
 \end{aligned}
 \tag{16}
$$

All four zero-capacity conventions of §2.3 apply. For example $A=0$ forces $a=0$ but permits the other coordinates. Independently of the sign of $\xi$, reserve one principal in every row, using the designated high $X$ and low $Y$. Each ordinary edge needs at least $2t_i$ participants and the central comparisons at least $2p+2q$. These are disjoint and avoid the reserved letters. Hence $2\sum t_i\le b$.

For any sign, $xy\ge uv$ and

$$
 \frac{u^2}{g(p)}+\frac{v^2}{g(q)}+uv
 =\frac{(u+v)^2}{2}+\frac12\left(\frac{u^2}{p}+\frac{v^2}{q}\right)
 \ge \frac{(u+v)^2}{g(t)} .
$$

Consequently, setting $Z=2R/E$,

$$
 2z\le a+c+u+v\le\sqrt{Se},\qquad
 \boxed{\mathcal F\le S-(8-Z)^2\le S\le L\le k.}
 \tag{17}
$$

Indeed $2R=8+2z$ and $4R^2/E=2Z(2R)-Z^2(1+e)$, with $2Z\sqrt{Se}-Z^2e\le S$. This proof also handles $S=0$.

### 4.3. Locating the boundary before choosing the sign

Choose a boundary minimizing $|j-4|$. If the distance is positive, reflect to have $\Delta\ge1$, irrespective of the sign of $\xi$. The following argument is the physical variation in [C, §7.1].

The total incident residual cost per unit mass at any atom is at most $\rho=2E/R=4/Z$. Move an amount $\epsilon>0$ from a nonprincipal atom to a principal in the same row, keeping the support positive. The lifted order stays fixed. If the donor's conditional residual cost is $D$, energy decreases by exactly $\epsilon D$ by (13). Retention increases by at most $\epsilon$. Maximality implies $(R-\epsilon)^2E\le R^2(E-\epsilon D)$. Letting $\epsilon$ decrease to zero proves the bound.

In particular $x\le\rho$. If a high $Y$ exists, it is inverted in height with the entire low $X$ mass. Otherwise, when $x>0$, consider the first low $X$ in lifted order. It cannot be principal since that would permit the closer boundary $j-1$. All predecessors in row $j-1$ are high, so an earlier low $Y$ must be inverted with it. This $Y$ is then inverted with all low $X$. The need for the nearest boundary is genuine. The reflection of the witness at $b=3$ has string $56781234345$ with numerators $(15,16,16,16,16,16,14,2,2,14,1)$ over 16. It admits boundaries 4 and 5. At 5 the low mass of row 5 is $15/16$, greater than $\rho=1/2$.

Since $v+\xi=x-y+u\le x$, we have $z\le a+x-\Delta$. Interpolate this estimate for $2z$ with the sum of the first two inequalities of (16). For $0\le s\le1$,

$$
 2R\le8-2s(\Delta-x)+(1+s)a+(1-s)(c+u+v).
$$

Use capacities $A,S-A$, including the constant coordinate of cost one, and $x\le\rho<1$ as justified below. The constant coefficient stays positive since $\Delta\le3$. Expansion as in [C, (14)] gives

$$
 \mathcal F\le S-2s\{16(\Delta-\rho)-(2A-S)\}+s^2(S+4\Delta^2).
 \tag{18}
$$

For $b\le5$, (6) and (17) give $S-\mathcal F\le1$, $S\le2$, $Z\ge7$ and $\rho\le4/7$. Take $s=1/(5\Delta)$. The loss from $S$ in (18) is at least

$$
 \frac25(48/7-2)-\frac6{25}=\frac{298}{175}>1 ,
$$

a contradiction. For $b\ge6$ the value and the strict allocation comparison in [C, §§1, 3.3] give $S=L$, $L-F_b\le1/3$ and $\rho\le4/(8-\sqrt{1/3})<11/20$. For the balanced counts, $2A-L\le(2\Delta-1)g(r)+(3+\Delta)\delta_r\le4\Delta$. The latter follows directly for $r=0$ and from $g(r)<2$, $\delta_r\le1/3$ for $r\ge1$, $1\le\Delta\le3$. The same $s$ now gives a loss at least $(2/5)(16(1-11/20)-4)-18/25=14/25>1/3$. This recovers [C, §7.2] in the present dimension.

A boundary $j=4$ therefore exists. Fix it. **Only now** reflect if necessary to have $\xi\ge0$. Reflection preserves this boundary, exchanges $x,y$, $u,v$, $p,q$, $a,c$ and $A,B$, and negates $\xi$.

### 4.4. Charging the additional letter and settling excesses 0 through 5

Set $\sigma=1$ if the number of low 4 letters is greater than $q$, and $\sigma=0$ otherwise. In the count of §4.2 reserve $p$ high 4 participants, $p$ high 5 letters, $q$ low 5 participants and $q+\sigma$ low 4 letters for the central edge. They do not overlap the reserved principals or the ordinary participants. Thus

$$
 2\sum_{i=1}^7 t_i+\sigma\le b,\qquad
 x\ge v+\xi,\quad y\ge u,\quad xy\ge u(v+\xi).
 \tag{19}
$$

The mass bounds use $x-v-\xi=y-u\ge0$. The indicator $\sigma$ is a count, whereas $\xi$ is a mass difference. In particular $\sigma=1$ does not imply $\xi>0$. A split of a participating low 4 can give $\sigma=1$ with $\xi=0$. Conversely when $\sigma=0$ and $q>0$ one still has to test positive shifts. If $\sigma=q=0$, then $x=v=\xi=0$.

For $b=3,4,5$, (6) attains the capacity upper bound (17), giving $F_b=L=1,2,2$ respectively. For $b=0,1,2$ the only possibility with positive capacity is $b=2$, $S=1$, with a single unit and no additional letter. If the unit is ordinary, both central masses $x,y$ are zero by the exact count, and one of $a,c$ is zero. If the unit is central, only one of $p,q$ is positive. A high-only central comparison leaves $x=v=0$ and $\xi=u-y\le0$, so the first retention inequality gives $z\le0$. A low-only comparison leaves $y=u=0$ and $\xi=x-v\ge0$, so the second gives $z\le0$. In every case $T\ge4$ and $E>1$ by positive contact cost, yielding a quotient strictly below 16.

Thus $S=0$ at equality for $b\le2$. Equations (6) and (17) give $Z=8$, and equality in $2Z\sqrt{Se}-Z^2e\le S$ gives $e=0$. Hence $T=4$, $E=1$, $xy=0$ and (16) forces $\xi=x-y=0$. Both $x$ and $y$ vanish. The only component letters are the principal groups in $1234$ and $5678$, each of total mass one per label. This includes subdivisions of a group. Section 9 gives the full interleaving conditions in this case.

### 4.5. Full balanced counts at every larger budget

For $b\ge3$ compare the deficit $\varepsilon=L-F_b$ with the loss in capacity of changing the counts, as in [C, (6)]. At $r=0$ the deficit is zero or $1/k\le1/3$ in the positive-deficit cases under consideration. One missing unit loses at least one and the last step from an unbalanced allocation to balance gains at least $2-g(2)=2/3$. For $r\ge1$,

$$
 \varepsilon\le\frac{4}{(r+1)^2(L+2(r-1))}
 <\frac{4}{(r+1)(r+2)(r+3)}=\delta_r-\delta_{r+1}.
 \tag{20}
$$

The first bound follows from (4), or by a nearest central split with $t=r$ in [C, §3.3]. The strict comparison follows from $L\ge14r/(r+1)$ and $r^2+9r-8>0$. A missing unit loses at least $\delta_r$. A last improving transfer into balance gains at least $\delta_r-\delta_{r+1}$ by the three possible balanced output pairs. Thus a bound by the capacity of any smaller or unbalanced allocation is strictly below the attained value. We obtain $\sum t_i=k$ and $t_i\in\{r,r+1\}$ at every maximizing boundary. These arguments prove the value part of Theorem 1. Its assertion about all maximizing masses will follow from equality in the next two sections.

## 5. Excluding positive shifts below full capacity

Here $b\ge3$, $j=4$, and the allocation is full and balanced. We first derive the weighted estimate for a zero shift. We then prove strict exclusion of $\xi>0$ when $F_b<L$. This latter conclusion requires examining equality in the relaxation used for the value bound in [C, §§5, 8].

### 5.1. The quadratic form and the integer choice

For $t=t_4=p+q$ define

$$
 D_c=A-B+\frac{2(q-p)}{t+1},\qquad
 M_c=L+\frac{8pq}{t+1}.
 \tag{21}
$$

The quadratic form $u^2/g(p)+v^2/g(q)+uv$ has matrix $Q_c$ with off-diagonal entries $1/2$ and diagonal $1/g(p),1/g(q)$. It is positive definite on its active coordinates and

$$
 Q_c^{-1}=2\left[
 \begin{pmatrix}p&0\\0&q\end{pmatrix}
 -\frac1{t+1}\begin{pmatrix}p^2&pq\\ pq&q^2\end{pmatrix}\right].
$$

Delete the rows and columns corresponding to zero counts, including both for $t=0$. For $-1\le w\le1$, take weights $1-w,1+w$ in (16). This gives

$$
 2R\le8+(1-w)a+(1+w)c+(1+w)u+(1-w)v-2w\xi .
 \tag{22}
$$

At $\xi=0$ Cauchy–Schwarz with the constant coordinate of cost one gives

$$
 \mathcal F\le L-2D_c w+M_c w^2,\qquad
 \mathcal F\le L-D_c^2/M_c\quad\text{at }w=\omega=D_c/M_c .
 \tag{23}
$$

Indeed the squared dual norm adds $64$, $A(1-w)^2$, $B(1+w)^2$ and the value of $Q_c^{-1}$ on $(1+w,1-w)$. We have $|D_c|\le L\le M_c$, with $L>0$. For $\xi>0$ and $w>0$ dropping $-2w\xi$ in (22) is strict.

For use below we recall the finite integer argument of [C, §3]. Let $I=t-r\in\{0,1\}$, and let $d_0$ now denote the number of large ordinary counts on the left minus the number on the right. For $I\le h$ the possibilities for $d_0$ run in steps of two from $-c_I$ to $c_I$, with $c_0=\min(h,6-h)$ and $c_1=\min(h-1,7-h)$. This follows by putting $h-I$ large counts into two groups of three. Then

$$
 \frac{D_c}{\delta_r}=d_0+(q-p)(r+2-I)\equiv k\pmod 2 .
 \tag{24}
$$

Here congruence applies to the integer on the left, and follows from $d_0\equiv h-I$, $q-p\equiv r+I$ modulo two. For even $k$ take $I$ of the parity of $r$, $d_0=0$ and $p=q$ to obtain zero loss. For odd $k$ the least regular loss $D_c^2/M_c$ is the expression subtracted in (4), including the comparison of regular candidates when a transfer does better.

* At $h=0$, $t=r$ is odd and $|q-p|=1$ minimizes the numerator and maximizes the denominator.
* For odd $r$ and positive even $h$, take $I=1$, $p=q$, $|d_0|=1$. Parity forces at least $\delta_r$ in absolute value, while $2(r+1)^2/(r+2)$ is a larger extra denominator than $2(r-1)$ at $I=0$.
* For even $r$ and odd $h$, $I=0$, $p=q$, $|d_0|=1$ gives $|D_c|=\delta_r$ with extra denominator $2r^2/(r+1)$. At $I=1$ the largest extra denominator is $2r$, at $|q-p|=1$. If $c_1\ge r$ use $q-p=1$, $d_0=-r$. Otherwise $r\ge2$, $c_1\le r-2$ and $|D_c|\ge3\delta_r$ at $I=1$. The gain in denominator is less than two, with $L\ge7$ here, so $I=0$ wins.

For $r=0$ the extra denominators are both zero. These calculations show that the right side of (23) at its minimum is at most $F_b$ for every allocation and central split, also when $F_b=L$.

### 5.2. A closed upper-bound problem

Assume in §§5.2–5.5 that $F_b<L$. Then $k$ is odd, and for $r=0$ only $k=3,5$ at even excess remain. We prove that a physical maximum must have $\xi=0$ after the orientation in §4.3.

When $\sigma=0$ and $q>0$, all $q$ low 4 letters participate. In increasing lifted order let their masses be $a_i'$ with cumulative sums $J_i'$ from zero. The mass $B_i'$ of low 5 before the current one satisfies $v\le x-J_i'+B_i'$ by cutting after it. Put $\zeta=x-v\ge\xi$ and $l_i=(J_i'-\zeta)_+-(J_{i-1}'-\zeta)_+$. Then $0\le l_i\le a_i'$, $\sum l_i=v$ and $B_i'\ge\sum_{\nu\le i}l_\nu$. When $l_1>0$ the unused part of $a_1'$ is $\zeta$, so the cost is at least $(v^2+\sum l_i^2)/2+\xi l_1$. For $q>1$ minimize by equalizing the last $q-1$ coordinates and taking $l_1=(v-(q-1)\xi)_+/q$. For $q=1$ take $l_1=v$. This is [C, (C6)],

$$
 \Psi_q(v,\xi)=
 \begin{cases}
 v^2/g(q-1),&v\le(q-1)\xi,\\
 (v+\xi)^2/g(q)-\xi(v+\xi),&v\ge(q-1)\xi .
 \end{cases}
 \tag{25}
$$

At $q=1$ the first branch contains only $v=0$ and costs zero. The formulas agree on their common boundary. In either branch $\Psi_q(v,\xi)\ge v^2/g(q)$.

Use $4R^2/E=\max_{\lambda\ge0}(2\lambda(2R)-\lambda^2E)$. **In the rest of §5 all five masses $a,c,u,v,\xi$ in the relaxation are scaled by $\lambda$**, retaining their symbols. At the physical optimum the multiplier is $Z>0$. With $\Delta=0$, the upper-bound problem from [C, (7)] is to maximize

$$
 \begin{aligned}
 l&=a+v+\xi,\qquad r'=c+u-\xi,\\
 Q_*&=a^2/A+c^2/B+u^2/g(p)+P_L+u(v+\xi),\\
 \Phi&=-(\lambda-8)^2+4\min(l,r')-Q_* .
 \end{aligned}
 \tag{26}
$$

Take all variables nonnegative and impose the zero-coordinate rules. For $\sigma=1$ use $P_L=v^2/g(q)$. For $\sigma=0,q>0$ use (25), and for $\sigma=q=0$ require $v=\xi=0$, $P_L=0$. These inequalities follow from (16) and (19). No row-sum or physical realization constraint is imposed in (26).

The objective is continuous on the closed regions. Every nonempty superlevel set is bounded because $4\min(l,r')\le2(a+c+u+v)$ and the negative squares control all active widths and $\lambda$. Then $r'=c+u-\xi$ bounds $\xi$ from above. Thus a maximum exists for each fixed set of counts. The same square completion as in (17) gives $\Phi\le S-(8-\lambda)^2$, also for a reduced count. In particular $\lambda=0$ is strictly suboptimal. For $\xi=0$, replacing $4\min(l,r')$ by $2(1-w)l+2(1+w)r'$ and completing squares yields (23) for $\Phi$. For $\xi>0$ this estimate gains the term $-4w\xi$.

Here and below a competitive maximum of (26) means one with value at least $F_b$. We exclude every such maximum with positive shift. This suffices even though the relaxed domain may be larger. Indeed a physical equality case gives a feasible point of (26) of value at least $F_b$. After exclusion, every competitive maximum has zero shift and hence value at most $F_b$ by (23)–(24). The physical point must itself be a relaxed maximum. This order of argument justifies the variations below.

At a competitive point no positive capacity can have zero associated width if the count can be dropped. Dropping a positive ordinary side of zero width, a positive $p$ with $u=0$, or a positive $q$ with zero width and $\sigma=1$ leaves an upper bound by a strictly smaller capacity. For $\sigma=0$, $q>0$, the entire first branch of (25), **including the common endpoint**, permits $q$ to be replaced by $q-1$ with $\sigma=1$, keeping $v,\xi$. The bound and the reduced count respect (19). This also handles $v=0$. All these possibilities lose strictly by §4.5. A coordinate whose count is zero from the outset is identically zero throughout the appropriate face.

### 5.3. Positive shift with $\sigma=0$

We must have $q>0$ and $w=v+\xi>q\xi>0$, where $w$ here is a scaled mass. At fixed $w$ the central cost is

$$
 u^2/g(p)+w^2/g(q)+(u-\xi)w .
$$

If $u>0$, decrease $u$ and $\xi$ by the same small positive amount and increase $v$ to keep $w$ fixed. Both $l,r'$ are unchanged and the cost strictly decreases. This variation is performed in (26), where the widths can move without having to preserve a given word. Therefore $u=0$, $p=0$, $q=t>0$. We now have $l=a+w$, $r'=c-\xi$. If $l<r'$, increase $\xi$ slightly at fixed $w$. The objective increases at rate $w$. If $r'<l$, decrease $w$ slightly at fixed $\xi$. The derivative in $w$ is $\xi-2w/g(t)<0$. This last variation excludes even the possible zero slope in $\xi$ at $w=4$. Thus **both** constraints bind. These strict moves matter for classifying every maximizing point, since following a possible flat segment to an endpoint would only control its value.

On the equal-retention face, $\xi=c-a-w$, $0<\xi<w/t$. Substitution gives

$$
 \Phi=-(\lambda-8)^2+(4-w)a-a^2/A+wc-c^2/B
       +4w-(1+1/g(t))w^2 .
$$

At an interior maximum in the remaining active coordinates we must have $\lambda=8$, $a=A(2-w/2)$, $c=Bw/2$. The same formulas give zero for absent coordinates. Along this curve the value is $4A+2H_0w-C_0w^2$, with

$$
 H_0=2-A,\qquad C_0=1+1/g(t)-(A+B)/4 .
$$

The remaining inequalities are open along the curve. Strict convexity for $C_0<0$ excludes a local maximum. At $C_0=0$ a zero slope would require $A=2$, impossible in the dense case and incompatible with $C_0=0$ for the sparse counts here. Otherwise stationarity requires $C_0>0$, $C_0w=H_0$. At stationarity $\xi=(2+1/t)w-4$, so [C, (C7)] requires

$$
 \frac{4t}{2t+1}<w<2 .
 \tag{27}
$$

For $r\ge1$ we have $A\ge3g(r)\ge3$, hence $H_0<0$. For $r=0$ the only cases are $k=3,5$, $t=1$, and $w=(2-A)/(2-(k-1)/4)$. At $k=3$ this is at most $4/3$. At $k=5$ it is at most 1 because $B\le3$ forces $A\ge1$. Neither qualifies. The lower endpoint can actually occur with zero shift. At $b=6$ the string $54565676781234$ with numerators $(2,2,9,1,1,10,1,1,11,12,12,12,12,10)$ over 12 has $Z=8$ and $v=2/12$ before scaling, giving $w=4/3$ and $\xi=0$.

### 5.4. Positive shift with $\sigma=1$

Full use of the counts requires odd $b$ in (19), hence $r\ge1$ here. Both ordinary capacities are positive and $|A-B|\le3\delta_r\le g(r)\le g(t)$. If $p=0$, then $D_c=A-B+g(t)\ge0$. It is strictly positive by the odd parity in (24). Use $w=D_c/M_c>0$ in (26) and (23). The negative term $-4w\xi$ makes the bound strictly below $F_b$.

Now $p>0$, $u>0$, and $v>0$ if $q>0$. For $q=0$ simply fix $v=0$. Both $a,c$ are positive. If $l<r'$, decrease $c$ a little. This keeps the minimum fixed and strictly lowers the cost, including when $u=4$. If $r'<l$, decreasing $\xi$ increases the minimum and reduces the cost. Thus a positive-shift maximum lies on

$$
 \xi=(c+u-a-v)/2>0 .
$$

There $\Phi$ becomes

$$
 -(\lambda-8)^2+2(a+c+u+v)
 -a^2/A-c^2/B-u^2/g(p)-v^2/g(q)-u(c+u-a+v)/2 .
$$

At fixed $u$ the interior conditions are $\lambda=8$, $a=A(1+u/4)$, $c=B(1-u/4)$, $v=g(q)(1-u/4)$. They include $q=0$. Upon substitution the objective is $A+B+g(q)+2H'u-C'u^2$ with

$$
 C'=\frac1{g(p)}+\frac12-\frac{A+B+g(q)}{16},\qquad
 H'=1+\frac{A-B-g(q)}4
 \ge\frac12\left(\frac1{t+1}+\frac1{q+1}\right)>0 .
$$

Stationarity requires $C'>0$, $C'u=H'$. Substitution gives

$$
 \begin{gathered}
 \xi=\frac2{q+1}-\left(1+\frac1p+\frac1{2(q+1)}\right)u,\qquad
 0<u<\frac2{(q+1)(1+1/p)+1/2},\\
 \Phi=A+B+g(q)+H'u .
 \end{gathered}
 \tag{28}
$$

In particular an upper endpoint in (28) is a zero shift. Using the strict upper bound for $H'/C'$ and the displayed lower bound for $H'$ gives [C, (15)],

$$
 \begin{aligned}
 A+B
 &<16/g(p)+8-g(q)
  -4\left(\frac1{t+1}+\frac1{q+1}\right)
       \left((q+1)(1+1/p)+1/2\right)\\
 &=10-\frac{4q+2}{t+1}<10 .
 \end{aligned}
 \tag{29}
$$

Since $A+B\ge6g(r)$, only $1\le r\le4$ remain.

### 5.5. Finite rational certificate for (28)

For each $r$ take all seven-tuples in $\{r,r+1\}^7$ with $k=\sum t_i$ odd and $\lfloor k/7\rfloor=r$. For every $1\le p\le t_4$ set $q=t_4-p$. Permutations within each ordinary side leave (28) unchanged. Group by $(k,A,B,p,q)$, keeping the sides ordered. Appendix A implements these exact rational operations. It tests all 184 groups for $1\le r\le4$ without using the sharper bound in (29) to discard any group.

| $r$ | Ordered choices | Distinct systems |
|---:|---:|---:|
| 1 | 96 | 24 |
| 2 | 157 | 37 |
| 3 | 224 | 56 |
| 4 | 283 | 67 |
| Total | 760 | 184 |

The stationary shifts are negative in 181 groups, zero in one, and strictly positive in the following two.

| $k$ | $p$ | $q$ | $A$ | $B$ | Scaled $u$ | Scaled $\xi$ | $\Phi$ | $F_b-\Phi$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 9 | 1 | 0 | $3$ | $11/3$ | $10/13$ | $1/13$ | $95/13$ | $421/1209$ |
| 11 | 2 | 0 | $3$ | $4$ | $12/13$ | $2/13$ | $100/13$ | $812/1287$ |

The zero-shift group has $k=11$, $p=1$, $q=0$, $A=10/3$, $B=4$, $\Phi=8$. It is outside the open interval. Both positive candidates fall strictly short. This finite certificate, together with the reduction to (28), excludes every positive-shift maximum for $F_b<L$.

## 6. All reduced equality configurations

Return to **unscaled physical masses** and the central boundary $j=4$. The following construction uses a principal letter for each row of the relevant component before any optional subdivision. A contact letter is a member of one of the alternating pairs below.

### 6.1. Regular configurations

For $b\ge3$ take every balanced allocation with total $k$ and every integer split $t=t_4=p+q$ with $p,q\ge0$ satisfying

$$
 \boxed{L-D_c^2/M_c=F_b,\qquad \omega=D_c/M_c.}
 \tag{30}
$$

Use the ordinary and central widths

$$
 \begin{aligned}
 d_i&=\begin{cases}
 g(t_i)(1-\omega)/8,&i<4,\\
 g(t_i)(1+\omega)/8,&i>4,
 \end{cases}\\
 u&=\frac{p[1+(2q+1)\omega]}{4(t+1)},\qquad
 v=\frac{q[1-(2p+1)\omega]}{4(t+1)} .
 \end{aligned}
 \tag{31}
$$

Start with the main letters $1234$ in $H$ and $5678$ in $Q$. Start each main mass at one and subtract the incident ordinary widths from it. Subtract $u+v$ from each of the main masses 4 and 5 as well. In this notation $i_m$ means one letter of label $i$ and mass $m$.

* Between ordinary neighbors $i,i+1$ insert $t_i$ copies of $((i+1)_{d_i/t_i},i_{d_i/t_i})$.
* At the end of $H$ append $p$ copies of $(5_{u/p},4_{u/p})$.
* At the beginning of $Q$ prepend $q$ copies of $(5_{v/q},4_{v/q})$.

Omit a block of zero count before forming any quotient. These rules restore every row sum to one. We have $x=v$, $y=u$. There are $8+2k$ letters. At odd excess one may subdivide a single main or contact letter into two consecutive positive pieces in its own component. Other-component letters may lie between the pieces physically. The interleaving and the actual mass are subject to §§7–8.

To see strict positivity for every choice in (30), first take $r\ge1$. From $\omega^2=(L-F_b)/M_c$ and (20),

$$
 (2t+1)|\omega|\le\frac{2(2r+3)}{(r+1)L}\le5/L<1.
$$

For $r=0$ one has $t\le1$ and either $\omega=0$ or $|\omega|=1/k\le1/3$ in a regular configuration at $b\ge3$. When $t=1$ a positive count in (31) then has factor $1+\omega$ or $1-\omega$. In all cases positive counts have positive widths. Moreover

$$
 d_i<1/3\quad(i\ne4),\qquad
 u+v=\frac{t+(p-q)\omega}{4(t+1)}<1/3 .
 \tag{32}
$$

Thus each main mass is positive. At $F_b<L$ the zero-shift result of §5 and (23) force (30). Both retention inequalities are equalities because $|\omega|<1$. The Cauchy–Schwarz step in (22) includes the coordinate of mass one and dual coefficient 8. Proportionality fixes the primal vector to be $1/8$ times the inverse cost matrix applied to the dual coefficients. This gives (31), using $Q_c^{-1}$ for the central coordinates and equality in the ordinary sums of squares for each $d_i$. It also gives $E=(64+F_b)/64$ and $2R=(64+F_b)/8$, proving (5) here.

### 6.2. Central transfers

At odd excess, when $F_b=L$ and $B>A+g(t)$, take $p=0$, $q=t$, $\omega=0$ in the mass and block rules (31), without requiring (30). Deduct

$$
 \xi=\frac{B-A-g(t)}{16}>0
 \tag{33}
$$

from the main 4 of $H$ and prepend a single $4_\xi$ to $Q$, before its central pairs. Include the reflected configurations. The transfer uses $8+2k+1$ letters, so there is no further subdivision.

For $r\ge1$ the bound $|A-B|\le3\delta_r\le g(r)$ forbids a transfer. At $r=0$ write $l_0,m_0$ for the left and right numbers of ordinary ones. Then $0\le l_0,m_0\le3$, $t=0$ or 1 and $m_0>l_0+t$. This gives $1\le k=l_0+m_0+t\le5$. All five occur, for example at $t=0$ with $(l_0,m_0)=(0,1),(0,2),(0,3),(1,3),(2,3)$. Thus transfers occur exactly at

$$
 b=3,\ 5,\ 7,\ 9,\ 11 .
$$

Here $\xi\le3/16$, and $x=v+\xi=(B-A+g(t))/16\le1/4$, $y=0$. The incident ordinary width at the main 4 is at most $1/8$, so the reduced main mass stays positive. Reflection exchanges the roles of 4 and 5 and the two levels.

### 6.3. Why these are all configurations

At $F_b=L$, equality in (17) implies $Z=8$, $8\sqrt e=\sqrt L$ and $2z=\sqrt{Le}$. Thus (5) holds again. Each retention inequality in (16) is tight, every positive comparison attains (7), $xy=uv$, the ordinary widths are $g(t_i)/8$, and $u=p/[4(t+1)]$, $v=q/[4(t+1)]$. The last conclusion follows by proportionality first between the ordinary capacities and $g(t)$, then between $p$ and $q$ in the central quadratic form. It includes zero coordinates.

For either value regime, use the orientation $\xi\ge0$ and put $\gamma=y-u=x-v-\xi\ge0$. At equality in the energy bound,

$$
 0=xy-uv=u\xi+(u+v+\xi)\gamma+\gamma^2 .
 \tag{34}
$$

At zero shift this gives $x=v$, $y=u$. When $F_b=L$, tightness in (16) then gives $D_c=0$, precisely (30) with $\omega=0$. A positive shift is possible only at $F_b=L$, by §5. Equation (34) now gives $\gamma=0$, $u=y=0$, $x=v+\xi$. The high central count is $p=0$. Equating the two losses $a+v+\xi$ and $c-\xi$ gives (33).

By (7) at equality the total participating mass on **each** side of a positive comparison equals its deletion, in equal alternating blocks. All remaining mass on an ordinary row is principal. At zero shift every high 5 and every low 4 is accounted for by its within-level central comparison. At positive shift exactly $\xi$ of low 4 remains outside that comparison. It must precede every low 5 and forms a single additional letter, since there is room for only one beyond the eight designated principals and $2k$ participants. This proves both the placement and the count restriction of the transfer. In the regular case there is at most one additional letter, so the only other freedom is subdivision inside a principal group or a contact block. For instance at $b=5$ the regular components $1234$, $54565678$ have $p=0$, $q=1$. Splitting the low 4 gives $\sigma=1$, while splitting the high 1 gives $\sigma=0$. For example, equal division of the indicated letter in the order $QH$ gives $5445656781234$ and $5456567811234$ respectively, both with $\xi=0$.

### 6.4. Pure weights and internal costs

These computations also verify the converse data needed for interleaving. In a pair block of $t_i$ alternating pairs with unit mass $d_i/t_i$ per letter, an optimum deletes $d_i$ by (7) or the disjoint pairs. Its products sum to $t_i(t_i+1)(d_i/t_i)^2/2=d_i^2/g(t_i)$. The same statements hold for the two central blocks, including subdivisions. The extra transfer letter has no within-component inversion.

For regular data the pure optimal weights are $4-a-v$ and $4-c-u$. By (21), (30) and (31),

$$
 8(a+v-c-u)=D_c-M_c\omega=0,\qquad
 8(a+c+u+v)=L-D_c\omega=F_b.
$$

They both equal $T_*$. The weighted square computation of §5.1 gives
$\sum_{i\ne4}d_i^2/g(t_i)+u^2/g(p)+v^2/g(q)+uv=F_b/64$.
For the transfer the pure losses are $a+v+\xi=c-\xi=L/16$, and $xy=0$. The internal cost is $L/64$ by (31). Hence for both types

$$
 T(H)=T(Q)=T_*,\qquad
 E_{\rm internal}+xy=F_b/64 .
 \tag{35}
$$

At $b\le2$ these identities hold with $x=y=0$. In every case the order $QH$ attains the pure weight, since any subsequence switching from $Q$ to $H$ can use only labels 4 and 5 and so weighs at most two. Its cross cost is computed in §7.3. Other interleavings need a further test.

## 7. Physical interleavings

### 7.1. The prefix criterion

Take one of the component pairs, including any proposed subdivision **with its actual masses**. A shuffle preserves the order within each component. Index prefixes by the numbers $i,j$ already read in $H,Q$. Write $H[:i]$ for the first $i$ letters and $Q[j:]$ for the suffix after $j$ letters, and put

$$
 U_i=T(H[:i]),\qquad V_j=T_*-T(Q[j:]).
$$

Both sequences are nondecreasing. The criterion is

$$
 \boxed{\displaystyle U_i\le V_j\quad\text{at every physical prefix, including the endpoints}.}
 \tag{G}
$$

For a maximizing physical word recovered from the lift, every low 4 precedes every high 5 physically. Otherwise the residual in (13) from low 4 to high 5 would be two. Thus at any cut the optimal high prefix and optimal low suffix concatenate in label order. Their combined mass is $U_i+T_*-V_j$, proving necessity.

We will also see that a proposed shuffle with an incorrectly ordered high 5 and low 4 cannot give equality by a different interpretation of its components. This is useful for counting label strings.

### 7.2. Arbitrarily many returns between components

Condition (G) bounds any subsequence using only $H$ and then $Q$, with either part possibly empty. A return from $Q$ to $H$ needs more care because **both 4 and 5** can occur in both components. In any nondecreasing subsequence containing such a return, take the first selected $Q$ and the last selected $H$. Every selected letter from the former through the latter, including their endpoints, has label 4 or 5, regardless of how many further changes of component occur inside this interval.

There exists a pure optimum in $Q$ retaining every 5. In its central pairs keep the 5 blocks, and in the ordinary 5–6 pairs keep the 5 blocks as well. Keep any initial transfer 4 and all main letters and make an optimal choice in the later pairs. These choices concatenate. Up to any occurrence of a 4 or 5, this optimum has used only 4 and 5, even if some 6 has already appeared. The reflected assertion in $H$ gives a pure optimum retaining every 4 whose selected letters from any 4 or 5 onwards use only 4 and 5.

Just before the first selected $Q$, the initial selected $H$ mass is at most $U_i\le V_j$. Restrict the stated pure $Q$ optimum to its remaining suffix. The mass lost bounds $V_j$ from above and is at most the preceding $Q$ mass of labels 4 and 5. Just after the last selected $H$, the final selected $Q$ mass is at most $T_*-V_j\le T_*-U_i$. The pure $H$ optimum bounds this by the following $H$ mass of labels 4 and 5. The two bounding masses lie strictly outside the middle interval, one before and one after. Thus they and the selected middle mass use disjoint portions of rows 4 and 5. Their sum is at most two, strictly below $T_*$. This proves $T=T_*$ under (G), since a pure optimum is always available.

### 7.3. Forced orders, energy and actual levels

By the first high 3, all main letters of the first two rows are complete and all of contact 1 is complete. Retaining the optimum there gives

$$
 U_i\ge2-d_1-d_2>4/3 .
$$

To see the first bound, row 1 is complete, row 2 lacks at most its mass $d_2$ in the next contact, and resolving contact 1 costs $d_1$. Here and below a missing width is zero. If any low 4 or 5 remains, the pure $Q$ optimum of §7.2 gives $V_j\le x+(1-y)\le1+x<4/3$. The last inequality follows from (32), the transfer bound $x\le1/4$ or its reflection, and the zero widths of §4.4. Hence all low 4 and 5 letters precede every high 3. By reflection all low 6 letters precede every high 4 and 5. Within $H$ the first 3 precedes all 4 and 5, and within $Q$ the last 6 follows all 4 and 5. These comparisons are strict in the expanded ranks.

In fact a shuffle attaining $T_*$ cannot have a high 5 before a low 4 even without assuming (G). At that high 5 the high prefix restricted to labels at most 3 already retains at least $3-d_1-d_2-d_3>2$. This concatenates with the low suffix, whose deficit from $T_*$ is at most $1+x<4/3$. The resulting weight exceeds $T_*$. In all other shuffles with $T=T_*$ the concatenation in §7.1 is valid. Thus the test covers any proposed representation of an attaining string.

Under the forced orders, the only physical cross-component inversion products on edges 3, 4 and 5 sum to

$$
 x+(1-x)(1-y)+y=1+xy .
$$

On edge 4 the other cross pair, low 4 with high 5, is increasing in physical rank. By (35) the total energy is $E_*$. This proves sufficiency for the quotient.

The components also agree with the intrinsic levels. The high main letters of the preceding rows give an increasing path prefix to every high letter, including a high 5 if present. A low 4 cannot have an increasing prefix through row 3, and a low 5 cannot follow a high 4 in such a prefix. A low 6 cannot follow a high 5 either. The assertion propagates through rows 7 and 8. Conversely, the main path through high 1–4 and low 5–8 has one descent. Substitute any letter for its own row on that path. Within either component the neighboring main letters are ordered around it. A low 4 moves the descent to edge 3 and a high 5 moves it to edge 5. All other choices retain just the central descent. Thus every atom is good, with exactly the stipulated prefix level.

### 7.4. Decoding and a canonical merge

On an attaining string the following rule uses labels alone.

| Label | Component |
|:---|:---|
| 1, 2, 3 | $H$ |
| 6, 7, 8 | $Q$ |
| 4 | $Q$ before the first 3, $H$ thereafter |
| 5 | $H$ after the last 6, $Q$ otherwise |

The forced orders prove the rule. For $b\ge3$, neither unsplit component has two consecutive copies of any label. Thus a subdivision is detected by the unique equal adjacent pair **within a component**, even if the two letters are separated physically. To get a unique base shuffle, merge the early high piece into the later high piece, or merge the later low piece into the earlier low piece. In each case keep the physical rank of the receiving piece. Deleting the other piece recovers a unique gap in the base word. An initial 4 of $Q$, or dually a final 5 of $H$, marks a transfer. It has no accompanying subdivision.

Remove a transfer for the following count recovery and combine any subdivided pair. Then $p$ is the number of 5 letters in $H$ and $q$ the number of 4 letters in $Q$. With $t_0=t_8=0$, the multiplicities $n_i$ in the two components together satisfy $n_i=1+t_{i-1}+t_i$. Starting at row 1 determines every $t_i$ in turn, and $t_4=p+q$. Equivalently the three ordinary counts on each side are read from that end. This determines the balanced allocation, the central split, the transfer direction if any, and the unique component interleaving. The mass formulas now prove uniqueness on every unsplit attaining word. On a split word they fix all masses except the division of a single positive total. In particular summing over models introduces no duplication.

## 8. Real mass intervals and the existence of a restricted contact split

### 8.1. The split criterion

Here $b\ge3$ is odd and the configuration is regular. Consider a high letter of label $a$ and mass $w$. Start from the **canonically merged** shuffle with its masses, which must itself satisfy (G). Insert the early piece of mass $\alpha$ at a gap with $i$ high and $j$ low letters already used, where the next high letter is the chosen letter. Leave $w-\alpha$ at its original place. Let $C_i$ be the largest weight of a subsequence of $H[:i]$ ending at a label at most $a$, including the empty subsequence. The exact additional test is

$$
 \boxed{0<\alpha<w,\qquad \alpha\le V_j-C_i.}
 \tag{S}
$$

Indeed between the pieces no other high letter occurs. The new high prefix optimum is $\max(U_i,C_i+\alpha)$, while $V_j$ can only increase as low letters are read. After both pieces have appeared every optimum involving one can take both, and all high prefix optima are the original ones. Conversely, moving the early high mass to the later piece only decreases or preserves the affected high prefix optima. Hence (G) for the merged word is necessary. Apply the reflected rule to a low letter, using its **later** mass as parameter and merging it into the earlier piece. Equivalently, at a gap after $j>0$ low letters, let $B_j$ be the best subsequence in $Q[j:]$ starting at a label at least the label of the $j$th low letter. Its delayed mass must be at most $T_*-U_i-B_j$ and strictly between zero and the whole letter mass.

A cap at most zero permits no positive split. A cap at least $w$ permits all positive splits. A **proper restriction** means a cap strictly between zero and $w$. Equality at this cap is allowed. The endpoints giving a zero piece are always excluded.

Two examples at $b=5$ clarify the hypotheses.

* In $1567878212344$ with numerators $(7,8,8,7,1,1,7,1,1,7,8,4,4)$ over 8, the local test for the final split 4 has $C_i=23/8$, $V_j=31/8$. The merged word starts with a high 1 and fails (G). Directly $T=19/4$, $E=33/32$, and $R^2/E=338/33<33/2$.
* In $5678718121234$ with numerators $(8,8,7,1,1,2,7,5,1,1,7,8,8)$ over 8, the two pieces of high 1 have masses $2/8,5/8$. Keeping the early or the late rank gives the distinct optimal strings $567871821234$ and $567878121234$. Only the latter is the canonical base. Counting both merges would duplicate the split string.

### 8.2. The first contact restriction

At $b=15$ take the 23-letter string

~~~text
54565121676273287348434
~~~

with the following numerators over 28, for $0<\alpha<3$,

$$
 (3,3,21,4,4,25,3,3,20,4,4,22,20,3,3,4,4,22,
       \alpha,24,3-\alpha,3,22).
$$

Every row has numerator sum 28. The counts are all one, $p=0$, $q=1$, $\omega=1/7$. The high letter of label 4 in contact 3 is split at physical ranks 19 and 21. The merged word satisfies (G) and the insertion gap has $(i,j)=(7,11)$, $28C_i=28U_i=75$ and $28V_j=76$. Therefore the exact condition is $0<\alpha\le1$, or early mass fraction at most $1/3$.

For a direct check over the entire open interval $0<\alpha<3$, retain the maximum intercept at each slope for subsequences ending in each label, measured in numerator units. Start with the empty line of slope and intercept zero. At label $a$ add its affine mass to every line ending at a label at most $a$, keeping the largest intercept for a common end and slope. Earlier lines ending at $a$ may be replaced since the new mass is positive. After processing the whole word the maxima over the ends for slopes $-1,0,1$ are $100,100,99$. The inverted products give the constant polynomial 868 in numerator units. Thus

$$
 28T=\max(100-\alpha,100,99+\alpha),\qquad
 28^2 E=868,\qquad E=31/28 .
 \tag{36}
$$

| $\alpha$ | Retention | Quotient |
|---:|---:|---:|
| $1/2$ | $25/7$ | $124/7$ |
| $1$ | $25/7$ | $124/7$ |
| $3/2$ | $201/56$ | $61009/3472$ |
| $2$ | $101/28$ | $15129/868$ |

The last two positive assignments on the same string fail equality. The existence statement below concerns proper restrictions. It does not prescribe a common cap for all strings.

### 8.3. When a proper contact restriction exists

Let $b=2k+1$. We prove

$$
 \boxed{\text{Some attaining string has a proper contact restriction}
       \quad\Longleftrightarrow\quad k\ge7\ \text{and}\ 14\nmid k.}
 \tag{37}
$$

For $k=0$ there are no contacts. For $1\le k<7$ odd, parity in (24) rules out a regular configuration giving $F_b=L$, so only transfers are available. For $k=2,4,6$ the regular masses are integer multiples of the contact unit $1/8$. Transfers cannot be subdivided. When $14\mid k$ and $k>0$, all counts are the same even $r$, and (30) forces $p=q$, $\omega=0$. Every mass is an integer multiple of the contact unit $1/[4(r+1)]$. In either integral situation the cap in (S) is an integer multiple of that unit, and a proper restriction on a contact is impossible.

For the converse let $k\ge7$ and $14\nmid k$. We give an optimal regular allocation with a specific permissible insertion. Put

$$
 \lambda_1=\frac{d_1}{t_1}=\frac{1-\omega}{4(t_1+1)},\qquad
 \Gamma=\frac{u}{\lambda_1}.
$$

It suffices to have $0<\Gamma<t_1$ and $\Gamma\notin\mathbb Z$. Read $Q$ through the end of the ordinary contact 5, so $j=2q+1+2t_5$. Then $V_j=1-u$. Indeed the remaining suffix has optimal weight $3-d_5-d_6-d_7$, and $T_*=4-c-u$. Read the main 1 of $H$ and $a=t_1-\lceil\Gamma\rceil$ complete pairs of contact 1. Its next letter is 2, and $C_i=U_i=1-(t_1-a)\lambda_1$ at $i=1+2a$. The base order $Q[:j]$, $H[:i]$, $Q[j:]$, $H[i:]$ satisfies (G) by monotonicity and the positive slack at the selected gap. Insert an early part of this next 2 there. Its cap divided by the letter mass is exactly $\lceil\Gamma\rceil-\Gamma\in(0,1)$.

It remains to specify the choices giving this slack. Write $l_0,m_0$ now for the numbers of large ordinary counts on the left and right. In the following table fill the unused positions on each side arbitrarily with the required remaining number of large counts. Each other count is $r$. The rows for odd $k$ are applied in the indicated order, using the first applicable row.

| Case | $t$ | $(p,q)$ | $(l_0,m_0)$ | $t_1$ |
|:---|:---:|:---:|:---:|:---:|
| Even $k$ | $r+I$, $I=r\bmod 2$ | $(t/2,t/2)$ | $((h-I)/2,(h-I)/2)$ | $r+1-I$ |
| Odd $k$, $h=0$ | $r$ | $((r+1)/2,(r-1)/2)$ | $(0,0)$ | $r$ |
| Odd $k$, $r$ odd, $h>0$ | $r+1$ | $(t/2,t/2)$ | $(h/2-1,h/2)$ | $r$ |
| Odd $k$, $r=2$, $h=3,5$ | 3 | $(2,1)$ | $((h+1)/2,(h-3)/2)$ | 3 |
| Remaining odd $k$ | $r$ | $(t/2,t/2)$ | $((h-1)/2,(h+1)/2)$ | $r$ |

In each row $0\le l_0-(t_1-r)\le2$, $0\le m_0\le3$ and $l_0+m_0+t-r=h$. For even $k$ and even $r$, the excluded multiples of 14 are exactly the missing case $h=0$. For odd $k$, even $r\ge2$ the test $\min(h-1,7-h)\ge r$ can hold only at $r=2$, $h=3,5$. Thus the integer comparisons of §5.1 verify (30) in the entire table.

For even $k$ we have $\omega=0$, $p=q=t/2>0$ and $t_1=t\pm1$. Hence $\Gamma=p(t_1+1)/(t+1)=p\pm p/(t+1)$ lies strictly between zero and $t_1$ and is nonintegral, including $t=2$, $t_1=1$.

For odd $k$, we have $\omega<0$, $p\ge q$ and $t_1=t$ or $t-1$. Then

$$
 \Gamma=(p-\theta)\frac{t_1+1}{t+1},\qquad
 \theta=\frac{2p(q+1)|\omega|}{1+|\omega|}.
$$

For $h=0$ substitution gives $\theta=(r+1)^2/[2r(r+7)]<1/2$. For $h>0$ we have $|D_c|=\delta_r$, $M_c\ge7$ and $2p(q+1)\le(t+1)^2/2$, giving $0<\theta\le(r+2)/[7(r+1)]<1/2$. When $t_1=t-1$ we have $p=t/2$ and $p-\Gamma=\theta+(p-\theta)/(t+1)<1$. When $t_1=t$ this difference is just $\theta$. Thus $p-1<\Gamma<p\le t_1$, as required. This completes the proof of (37).

## 9. Exact subdivisions and counts at excesses 0, 1 and 2

The components of §4.4 start as $H=1234$ and $Q=5678$ with unit masses. For exact use insert $b$ additional pieces, with $0\le b\le2$. Each original letter is replaced within its component by positive pieces with sum one. Condition (G) becomes the cumulative mass test

$$
 \text{high mass used}\ \le\ \text{low mass used}
 \qquad\text{at every physical prefix}.
 \tag{38}
$$

It follows directly by cutting at the switch from high to low. A switch in the reverse direction cannot occur in a nondecreasing subsequence here. The test ensures that all 5 letters precede all 4 letters, so $E=1$.

For the canonical base keep just the last piece of every high letter and the first piece of every low letter, assigning unit mass to each retained rank. This can only help (38). The base is a path of four up steps $Q$ and four down steps $H$ staying at nonnegative height, with height equal to the number of low letters minus the number of high letters read. There are $\binom84-\binom83=14$ such paths by reflecting the initial segment up to the first negative height of a failing path.

A positive-height gap in a base path can receive an early piece of the next high letter or a late piece of the preceding low letter. A height-zero gap cannot receive either. Indeed both an unfinished high mass and a missing part of a low mass consume nonnegative slack. At the end of a height-zero gap neither can be outstanding, and a late low piece would already have consumed slack immediately before its insertion. For one early high piece the intervening base steps up to its parent are all low, and the reflected statement holds for a late low piece. Thus each positive gap works for either choice.

For two pieces on the same side, choose a multiset of two such gaps. If both refer to the same parent, the parent becomes three pieces, with the usual open simplex of positive masses summing to one. Otherwise two different letters each have one free split. Only one parent of the same side can be unfinished at a time, and the total incomplete fraction is strictly below one. All positive choices work.

For one piece on each side choose two positive gaps, allowing either order within a common gap. During any overlap, the unfinished high letter is the next base high letter and the incompletely credited low letter is the preceding base low letter. Write $\alpha$ for the early high mass and $\beta$ for the first low mass. The slack consumed is $\alpha+1-\beta$. Height at least two suffices, and at height one the exact condition is

$$
 0<\alpha,\beta<1,\qquad \alpha\le\beta .
 \tag{39}
$$

At an overlap in a height-one gap the earlier high piece must have been inserted in that very gap. Otherwise a previous up step since its insertion would force the insertion height to be zero or less. Similarly the delayed low piece cannot be later than this gap, since a down step before its insertion would leave zero height. Therefore (39) occurs precisely when the two insertions share a height-one gap and the early high piece comes first. These instructions also give the inverse of the canonical merge, so each string is counted once.

For a base path let $m$ count its positive gaps and $n_a$ count those with next high label $a$. The multiplicities of $m=4,5,6,7$ among the fourteen paths are $1,3,5,5$. The following sums run over the paths, with the small enumeration given in Appendix B.

| Quantity | Computation | Count |
|:---|:---|---:|
| One extra piece | $2\sum m$ | 168 |
| Two on a specified side | $\sum\binom{m+1}{2}$ | 300 |
| Triple division on a specified side | $\sum\sum_{a=1}^4\binom{n_a+1}{2}$ | 120 |
| One on each side | $\sum(m^2+m)$ | 600 |
| Ordered mass condition (39) | Sum of the numbers of height-one gaps | 48 |

Thus the 1,200 full-use strings at $b=2$ consist of 240 triple divisions and 960 divisions of two distinct letters. The 48 restricted strings involve the pairs $(1,5),(2,6),(3,7),(4,8)$ with counts $14,10,10,14$. For example $5156781234$ with numerators $(2,a,2,4,4,4,4-a,4,4,4)$ over 4 requires $0<a\le2$. At $a=3$ its retention is $17/4$ and its energy remains one.

Reflection fixes six base paths. A fixed string with two additional pieces requires a symmetric base and one insertion of each kind at reflected gaps. For each of its $m$ positive gaps choose the early high insertion. This determines the low insertion, with a second ordering possible if the gap after step four is positive and chosen. Both orderings in that middle gap are reflection invariant. Thus the number is $\sum_{\rm symmetric}(m+\mathbf1_{\{\text{height after step four}>0\}})=40$. No odd-length string is fixed because no label equals its complement.

## 10. Counting physical strings at arbitrary budgets

### 10.1. Two path counts and one extra letter

Use $b\ge3$ and a particular reduced model, meaning the ordered counts, central split and, where applicable, transfer direction. Write $m=|H|$, $n=|Q|$ for the two unsplit lengths. Mark grid point $(i,j)$ admissible when $U_i\le V_j$. Write $X_{ij}$ for the number of admissible paths from the origin to it, and $Y_{ij}$ for the number from it to the endpoint. Put $X_{00}=Y_{mn}=1$, with off-grid entries zero. Away from their respective initial entries, use

$$
 \begin{aligned}
 X_{ij}&=\mathbf1_{\{U_i\le V_j\}}(X_{i-1,j}+X_{i,j-1}),\\
 Y_{ij}&=\mathbf1_{\{U_i\le V_j\}}(Y_{i+1,j}+Y_{i,j+1}) .
 \end{aligned}
 \tag{40}
$$

The unsplit count is $X_{mn}$, since every path determines a shuffle and §7.4 gives injectivity. At even $b$ sum this over the regular models. At odd $b$ the exact-use count is

$$
 \boxed{\displaystyle
 2\sum_{\rm regular}\ \sum_{\substack{0\le i<m\\0\le j\le n}}
 X_{ij}Y_{ij}\mathbf1_{\{V_j>C_i\}}
 +\sum_{\rm transfer}X_{mn}.}
 \tag{41}
$$

The first sum before doubling counts high splits. Every path through the chosen gap occurs exactly once in the product, and (S) permits some positive mass precisely at a strictly positive cap. This includes adjacent pieces. Reflection gives the low count after summing over **all** regular models. Equality of high and low counts for an individual model is unnecessary and can fail. For example, at $b=5$ the counts $(1,0,0,1,0,0,0)$ with $p=1$ give 347 high splits and 313 low splits. In the second sum each transfer is already a full-use word and receives no further split.

At odd $b$ add the regular unsplit counts for the upper-bound convention. At even $b\ge4$ every equality case uses the full budget. Both statements follow directly from the minimum number of letters forced in §6. Equivalently one can add the preceding upper-bound count precisely when the preceding sharp value equals the current one, since the present full-use strings have a different length. This convention includes the three equal initial values.

### 10.2. Fixed strings under reflection

At odd excess the exact-use fixed count is zero. At even $b\ge4$, uniqueness of decoding requires a symmetric allocation $t_i=t_{8-i}$ and $p=q$. Conversely these conditions give $\omega=0$, equal lengths $m=n$, and each component is the reflection of the other, with its masses. The grid involution takes $(i,j)$ to $(m-j,m-i)$, preserving admissibility by the prefix and suffix definitions. A fixed path consists of any admissible half path to $i+j=m$ followed by its uniquely determined reflected half. Thus the fixed count is

$$
 \sum_{\rm symmetric\ regular}\sum_{i=0}^{m}X_{i,m-i}.
 \tag{42}
$$

For upper-bound counts include fixed strings from smaller budgets with the same sharp value. For either convention the number of orbits is half the sum of the number of strings and the corresponding fixed count.

### 10.3. Numerical counts

The columns distinguish exact use of $8+b$ atoms from use of at most that many. A fixed count refers to the expanded string. Both fixed columns are included to avoid assigning the odd-length vanishing result to a cap containing even-length words.

| $b$ | Exact | At most | Fixed, exact | Fixed, at most |
|---:|---:|---:|---:|---:|
| 0 | 14 | 14 | 6 | 6 |
| 1 | 168 | 182 | 0 | 6 |
| 2 | 1,200 | 1,382 | 40 | 46 |
| 3 | 112 | 112 | 0 | 0 |
| 4 | 1,115 | 1,115 | 49 | 49 |
| 5 | 22,958 | 24,073 | 0 | 49 |
| 6 | 6,276 | 6,276 | 0 | 0 |
| 7 | 3,750 | 3,750 | 0 | 0 |
| 8 | 13,468 | 13,468 | 188 | 188 |
| 9 | 378,698 | 392,166 | 0 | 188 |
| 10 | 24,074 | 24,074 | 0 | 0 |
| 11 | 12,604 | 12,604 | 0 | 0 |
| 12 | 21,752 | 21,752 | 180 | 180 |
| 13 | 751,074 | 772,826 | 0 | 180 |
| 14 | 3,680 | 3,680 | 0 | 0 |
| 15 | 150,228 | 153,908 | 0 | 0 |
| 16 | 1,606 | 1,606 | 74 | 74 |
| 17 | 70,664 | 72,270 | 0 | 74 |
| 18 | 22,920 | 22,920 | 0 | 0 |
| 19 | 1,100,160 | 1,123,080 | 0 | 0 |

At $b=3,5,7,9,11$ the transfer counts, including reflection, are $112,270,3750,3790,12604$, respectively. Thus $b=5$ has 22,688 regular subdivisions and 270 transfers, and $b=9$ has 374,908 subdivisions and 3,790 transfers. At $b=15$ there are 69,118 main-letter splits and 81,110 contact splits. Of these, 21,782 and 5,082 respectively have a proper mass cap.

## 11. Scope of the finite checks

Sections 2–10 apply to arbitrary positive **real** masses. The rational certificate in §5.5 is a finite proof step after the reduction in (29). The tests below check the computations and the translations between physical words and reduced configurations. They do not discretize the real-mass problem in the proof.

### 11.1. Independent physical calculations

For numerator masses at a common denominator $D$, maintain the best subsequence weight ending at each label. On reading $(a,m)$, replace the entry at $a$ by $m$ plus the previous maximum at labels at most $a$, allowing the empty subsequence. For energy add $m$ times the mass already seen at label $a+1$, with a zero sentinel after 8. The resulting retention numerator and energy numerator have denominators $D$ and $D^2$. Check the eight row sums and **exclude zero energy before any quotient test**. A second calculation used the suffix order and the mass of smaller adjacent labels still to come.

* At $b=0,1,2$ all 9,310 candidate interleavings were tested with every positive integer composition of each row mass at denominator four, giving 67,102 mass assignments. The 301 zero-energy assignments on 45 strings were excluded. The remaining comparisons agreed with (38)–(39). In particular there were 240 triple divisions, 960 double divisions of distinct letters and 48 strings with a joint restriction.
* For unsplit regular models at even $b$ and transfers at odd $b$, full enumeration at $b=3,4,5,6,7,8,9,10,11,12,14$ covered 4,583,398 shuffles and 90,891 attaining strings. Adding $b=16,18$ gave 65,233,754 shuffles and 115,417 attaining strings. The physical search allowed every interleaving before testing (G). On attaining strings the decoded model, prefix and suffix descent counts, level assignments, row totals and optimum statistics agreed.
* In another count one can classify paths by their first entry into the forbidden region. At each possible first failing high step, count all prefixes to its preceding point by a binomial coefficient, subtract those already failing by their first bad step, and multiply by the unrestricted number of suffixes. Subtract the total from $\binom{m+n}{m}$. Applying this to the original models and to subdivided components with an early mass of half a numerator unit gave the same counts as (40)–(41). The half unit detects feasibility because the original cap in numerator units is integral. Leaving only half a unit at the other end detects whether all positive splits are permitted.

### 11.2. Actual split strings

For the following six excesses the test examined both components of all eligible ordinary shuffles. For every gap and chosen letter it also computed the permitted interval directly from physical subsequences. In the high orientation, a new subsequence that improves on the base must use the early piece and omit the late one. The best such weight is the sum of the largest prefix weight ending at a label at most $a$, the early mass, and the largest suffix weight starting at a label at least $a$ after omitting the old rank of that letter. The prefix is before the insertion gap and the suffix begins at that gap in the original string. Comparing with $T_*$ gives a cap which agreed with (S) after clipping both bounds to $[0,w]$. Use reflection for the low orientation.

| $b$ | Candidate positions | Realized strings | Proper caps |
|---:|---:|---:|---:|
| 5 | 26,760 | 22,688 | 1,086 |
| 9 | 430,976 | 374,908 | 15,910 |
| 13 | 870,080 | 751,074 | 23,178 |
| 15 | 161,920 | 150,228 | 26,864 |
| 17 | 77,088 | 70,664 | 13,924 |
| 19 | 1,191,840 | 1,100,160 | 207,384 |
| Total | 2,758,664 | 2,469,722 | 288,346 |

All **2,469,722** feasible strings were actually constructed with one positive split each and checked in physical order for retention, energy and row sums. There were 1,115,352 main-letter and 1,354,370 contact subdivisions. The pieces were physically adjacent in 1,379,332 strings. The 288,346 proper caps comprised 245,616 main and 42,730 contact cases. Independent checks included the endpoint and a mass strictly above it for each proper cap, recovery of the base and inserted position, duplicate detection and a separate check of the lifted levels on 40,515 strings. The 288,942 impossible positions were kept separate. Appendix C reproduces the positive constructions and the table, including one physical mass assignment per feasible string. It also checks the four real-parameter examples of §8.2 with a common denominator.

The exact-use counts in §10.3 sum to 2,586,521, accounted for by 1,382 initial strings, 115,417 unsplit regular or transfer strings and 2,469,722 regular split strings. The sum of the exact-use fixed counts is 537.

### 11.3. Further checks of the existence criterion

The balanced allocations and central integer splits for $1\le k\le280$ give 106,700 formal choices before selecting the optimal configurations. The checks of (37) for $7\le k\le280$ include 254 constructive cases and 20 multiples of 14. For each constructive case an interior mass, the cap and a mass between the cap and the whole letter were checked in both orientations, giving 1,524 physical comparisons. A separate comparison for $7\le k\le140$ used 953 optimal regular models. For $i=1,2,3$, take a high prefix ending after the main $i$ and $a$ full pairs of contact $i$, $0\le a<t_i$. Pair it with the low prefix ending after the main $i+4$ and $c$ full pairs of contact $i+4$, $0\le c\le t_{i+4}$. Each model contributes $\sum_{i=1}^3 t_i(t_{i+4}+1)$ such pairs of positions. Among 434,331 pairs there were 14,717 proper caps. Testing the same three mass choices in both orientations on those proper caps gave 88,302 physical comparisons.

**Historical sample identity remains on hold.** The exact membership of an earlier set of 1,566 numerical samples has not been established. No identity of that sample set with the independent tests above is asserted. None of the theorems uses that identification.

## 12. Reference versions and limitations

The filenames and SHA-256 digests below identify the exact companion texts. For [S] and [C] we cite the versions prepared for publication. Their mathematical passages used here agree with the corresponding audited manuscripts. Public availability of these references has not been verified.

**[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Manuscript dated 24 December 2026, publication candidate dated 25 December 2026. See §1 and §1.1 for the range, structure and attainment, and §§3.1–3.3 for the lift and physical variation.

`05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md`

SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`

**[C]** *Central optimization and exact ordered trimming under a total atom budget*. Publication candidate dated 25 December 2026. See §§1–3 for the value, witnesses and integer choices, §§4–5 for (C1)–(C7) and the relaxation, §§7–8 for the even boundary, (C8) and (15), and §10 for the scope of the value theorem.

`05-central-optimization-closed-form-large-atomic-budgets-english-public-2026-12-25.md`

SHA-256 `bb4fe772774145436b30c398798d766055698181710465a15b75264566214a6b`

**[N]** *Sharp ordered trimming for seven labels with six to eighteen extra atoms*. Audited English manuscript dated 25 December 2026. See §1 for its seven-row scope, §3.1 for (N4), §5 for (N7)–(N12), and §7.1 for the two-row equality conditions in (N15).

`05-seven-label-finite-atomic-budgets-six-through-eighteen-and-extremal-words-english-audited-2026-12-25.md`

SHA-256 `9223e32f87387c3d7a90446bbb93420f486d66dac0acc2f418984b5218ee2aa6`

**[6]** *Sharp ordered trimming for six labels with 6 to 191 extra atoms*. Audited English manuscript dated 25 December 2026. Theorem 1 specifies the six-row range, included here to distinguish the companion problems.

`05-six-label-finite-atomic-budgets-six-through-one-hundred-ninety-one-english-audited-2026-12-25.md`

SHA-256 `033e84876c0baee40e04332891d6054a7b01b53a33aa4d4a705f9b2521332882`

The results here concern a total atom budget and expanded physical label strings. Separate prescribed row budgets, a count of possible real coordinate assignments and the optimization of the cap among all restricted strings are outside the scope of this manuscript.

## Appendix A. An exact certificate for the 184 stationary systems

This block is self-contained. It uses exact rational arithmetic on the grouped choices in §5.5. The loop bounds follow from (29). For every system with nonnegative stationary shift, the program also checks that the value computed from the original cost agrees with the stationary formula.

Code block, UTF-8 with the final LF and excluding the fences, 2,066 bytes, 64 LF, SHA-256 `863b5bbc5ed4a80c1539dda8ae7760757e9647019e6c3b8609752df667a30f0c`.

~~~python
from fractions import Fraction as F
from itertools import product
from collections import Counter

def g(t):
    return F(2*t, t+1)

def deficit(k):
    r, h = divmod(k, 7)
    assert k % 2 and r >= 1
    L = (7-h)*g(r) + h*g(r+1)
    if h == 0:
        return F(4, (r+1)**2)/(L + 2*(r-1))
    if r % 2:
        kap = F(2*(r+1)**2, r+2)
    elif min(h-1, 7-h) >= r:
        kap = 2*r
    else:
        kap = F(2*r*r, r+1)
    return (g(r+1)-g(r))**2/(L+kap)

counts, signs, keep = [], Counter(), []
for r in range(1, 5):
    mult = Counter()
    for t in product((r, r+1), repeat=7):
        k = sum(t)
        if k//7 != r or k % 2 == 0:
            continue
        A, B = sum(map(g, t[:3])), sum(map(g, t[4:]))
        for p in range(1, t[3]+1):
            mult[k, A, B, p, t[3]-p] += 1
    counts.append((sum(mult.values()), len(mult)))
    for k, A, B, p, q in sorted(mult):
        C = 1/g(p) + F(1, 2) - (A+B+g(q))/16
        H = 1 + (A-B-g(q))/4
        assert C > 0 and H > 0
        u = H/C
        a, c, v = A*(1+u/4), B*(1-u/4), g(q)*(1-u/4)
        xi = (c+u-a-v)/2
        assert xi == F(2, q+1) - (1+F(1, p)+F(1, 2*(q+1)))*u
        bound = 2/((q+1)*(1+F(1, p))+F(1, 2))
        assert (u < bound) == (xi > 0)
        signs[(xi > 0)-(xi < 0)] += 1
        if xi < 0:
            continue
        value = A+B+g(q)+H*u
        cost = a*a/A+c*c/B+u*u/g(p)+(v*v/g(q) if q else 0)+u*(v+xi)
        assert value == 4*(a+v+xi)-cost
        gap = A+B+g(p+q)-deficit(k)-value
        if xi == 0:
            assert (k, p, q, A, B, value) == (11, 1, 0, F(10, 3), 4, 8)
            continue
        assert min(a, c, u) > 0 and (v > 0 if q else v == 0)
        assert gap > 0
        keep.append((k, p, q, A, B, u, xi, value, gap))
assert counts == [(96, 24), (157, 37), (224, 56), (283, 67)]
assert signs == {-1: 181, 0: 1, 1: 2}
assert keep == [
    (9, 1, 0, 3, F(11, 3), F(10, 13), F(1, 13), F(95, 13), F(421, 1209)),
    (11, 2, 0, 3, 4, F(12, 13), F(2, 13), F(100, 13), F(812, 1287))
]
print(counts, sorted(signs.items()))
for row in keep:
    print(*row)
~~~

## Appendix B. Counts from the two components

This independent block generates all reduced configurations for a given budget. The initial counts use the fourteen base paths. In the remaining cases the program counts the high and low splits separately before checking their aggregate equality. The five columns are those of §10.3. Use Python 3.9 or later with assertions enabled for all three appendices.

Code block, UTF-8 with the final LF and excluding the fences, 5,085 bytes, 162 LF, SHA-256 `a923656bcd205422263202a3737bc23253e54b2b63742d9a757fe7d9bc246324`.

~~~python
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import comb, lcm

def g(t):
    return F(2*t, t+1)

def score(b):
    k = b//2
    r, h = divmod(k, 7)
    L = (7-h)*g(r) + h*g(r+1)
    if k % 2 == 0 or b in (3, 7, 11):
        return L
    if h == 0:
        return L-F(4, (r+1)**2)/(L+2*(r-1))
    kap = 2*r if min(h-1, 7-h) >= r else F(2*r*r, r+1)
    if r % 2:
        kap = F(2*(r+1)**2, r+2)
    return L-(g(r+1)-g(r))**2/(L+kap)

def mirror(W):
    return [(9-a, x) for a, x in reversed(W)]

def models(b):
    assert b >= 3
    r, h = divmod(b//2, 7)
    inc = score(b)
    for big in combinations(range(7), h):
        t = [r+(i in big) for i in range(7)]
        z = t[3]
        A, B = sum(map(g, t[:3])), sum(map(g, t[4:]))
        L = A+B+g(z)
        cases = []
        for p in range(z+1):
            q = z-p
            D = A-B+F(2*(q-p), z+1)
            M = L+F(8*p*q, z+1)
            if L-D*D/M == inc:
                cases.append((p, D/M, F(0)))
        if b % 2 and inc == L and abs(B-A) > g(z):
            if B > A:
                cases.append((0, F(0), (B-A-g(z))/16))
            else:
                cases.append((z, F(0), -(A-B-g(z))/16))
        for p, w, x in cases:
            q = z-p
            u = F(p, 4*(z+1))*(1+(2*q+1)*w)
            v = F(q, 4*(z+1))*(1-(2*p+1)*w)

            def side(ns, weight, shift, count, width):
                W = []
                prev = 0
                for a, n in enumerate(ns, 1):
                    d = g(n)*(1-weight)/8
                    W.append((a, 1-prev-d))
                    if n:
                        W += [(a+1, d/n), (a, d/n)]*n
                    prev = d
                W.append((4, 1-prev-u-v-max(shift, 0)))
                if count:
                    W += [(5, width/count), (4, width/count)]*count
                if shift < 0:
                    W.append((5, -shift))
                return W

            H = side(t[:3], w, x, p, u)
            Q = mirror(side(t[:3:-1], -w, -x, q, v))
            den = lcm(*(m.denominator for a, m in H+Q))
            assert all(m > 0 for a, m in H+Q)
            assert all(sum(m for a, m in H+Q if a == i) == 1
                       for i in range(1, 9))
            assert len(H+Q) == 8+2*(b//2)+bool(x)
            def integral(W):
                return [(a, int(m*den)) for a, m in W]
            yield integral(H), integral(Q), den, bool(x)

def profile(W):
    U, C, best = [0], [], [0]*9
    for a, x in W:
        c = max(best[:a+1])
        C.append(c)
        best[a] = c+x
        U.append(max(best))
    return U, C

def grid(U, V):
    X = [[0]*len(V) for u in U]
    for i, u in enumerate(U):
        for j, v in enumerate(V):
            if u <= v:
                X[i][j] = (int(i == j == 0)
                           + (X[i-1][j] if i else 0)
                           + (X[i][j-1] if j else 0))
    return X

def count(H, Q, T):
    U, C = profile(H)
    R, _ = profile(mirror(Q))
    assert U[-1] == R[-1] == T
    V = [T-x for x in R[::-1]]
    X = grid(U, V)
    Y = grid(R, [T-x for x in U[::-1]])
    m, n = len(H), len(Q)
    fixed = sum(X[i][m-i] for i in range(m+1)) if H == mirror(Q) else 0
    high = sum(X[i][j]*Y[n-j][m-i]
               for i in range(m) for j in range(n+1) if V[j] > C[i])
    return X[m][n], fixed, high

def initial():
    paths = one = two = triples = joint = f0 = f2 = 0
    for up in combinations(range(8), 4):
        H = [sum(x not in up for x in range(i)) for i in range(9)]
        d = [i-2*H[i] for i in range(9)]
        if min(d) < 0:
            continue
        I = [i for i in range(9) if d[i] > 0]
        m = len(I)
        paths += 1
        one += 2*m
        two += 2*comb(m+1, 2)+m*(m+1)
        triples += 2*sum(comb(n+1, 2) for n in Counter(H[i] for i in I).values())
        joint += d.count(1)
        if d == d[::-1]:
            f0 += 1
            f2 += m+int(4 in I)
    assert (triples, joint) == (240, 48)
    return [(paths, f0), (one, 0), (two, f2)]

def report(last):
    first = initial()
    cap = capfixed = 0
    rows = []
    for b in range(last+1):
        if b < 3:
            exact, fixed = first[b]
        else:
            exact = fixed = high = low = transfers = 0
            for H, Q, den, transfer in models(b):
                T = (4-score(b)/16)*den
                paths, pal, splits = count(H, Q, T)
                if transfer:
                    transfers += paths
                elif b % 2:
                    high += splits
                    low += count(mirror(Q), mirror(H), T)[2]
                else:
                    exact += paths
                    fixed += pal
            assert high == low
            exact += transfers+2*high
        if b == 0 or score(b) != score(b-1):
            cap = capfixed = 0
        cap += exact
        capfixed += fixed
        rows.append((exact, cap, fixed, capfixed))
        print(b, *rows[-1])
    return rows

rows = report(19)
assert sum(i[0] for i in rows) == 2586521
assert sum(i[2] for i in rows) == 537
~~~

## Appendix C. A physical check of all regular split strings through excess 19

Run this block after Appendix B in the same namespace. It enumerates admissible base shuffles, tests both split orientations and constructs a positive physical assignment for every feasible gap. The early mass in the high orientation is half a numerator unit at the original denominator, so it fits every positive cap. Every admissible base shuffle ends with a high letter because $U_m=T_*$ and $V_j<T_*$ for $j<n$. Thus a next high position exists at every gap tested below. The four printed columns are those of §11.2. The zero-energy sentinel in the physical calculation is checked on the increasing word.

Code block, UTF-8 with the final LF and excluding the fences, 2,641 bytes, 69 LF, SHA-256 `5826938d07f0a33182ab364ef5f9f1c81771ff12bc344de125799ab44a7e8ccb`.

~~~python
def physical(W, den):
    best, seen, energy = [0]*9, [0]*10, 0
    for a, m in W:
        assert m > 0 and 1 <= a <= 8
        energy += m*seen[a+1]
        seen[a] += m
        best[a] = m+max(best[:a+1])
    assert seen[1:9] == [den]*8
    if energy == 0:
        return None
    return max(best), energy

def paths(H, Q, T):
    U, C = profile(H)
    R, _ = profile(mirror(Q))
    V = [T-v for v in R[::-1]]
    def visit(i, j, W, positions):
        if i == len(H) and j == len(Q):
            yield W, positions, C, V
        if i < len(H) and U[i+1] <= V[j]:
            yield from visit(i+1, j, W+[H[i]], positions+[i+j])
        if j < len(Q):
            yield from visit(i, j+1, W+[Q[j]], positions)
    yield from visit(0, 0, [], [])

def split_check(b):
    seen = set()
    tested = proper = 0
    for H, Q, den, transfer in models(b):
        if transfer:
            continue
        T = int((4-score(b)/16)*den)
        E = int((1+score(b)/64)*den**2)
        for reflect in (False, True):
            M, N = (mirror(Q), mirror(H)) if reflect else (H, Q)
            for W, positions, C, V in paths(M, N, T):
                assert physical(W, den) == (T, E)
                doubled = [(a, 2*m) for a, m in W]
                i = 0
                for gap in range(len(W)):
                    pos = positions[i]
                    a, m = W[pos]
                    cap = V[gap-i]-C[i]
                    tested += 1
                    if cap > 0:
                        proper += int(cap < m)
                        trial = (doubled[:gap]+[(a, 1)]+doubled[gap:pos]
                                 +[(a, 2*m-1)]+doubled[pos+1:])
                        if reflect:
                            trial = mirror(trial)
                        assert physical(trial, 2*den) == (2*T, 4*E)
                        code = bytes(label for label, mass in trial)
                        assert code not in seen
                        seen.add(code)
                    i += int(gap == pos)
                assert i == len(M)
    print(b, tested, len(seen), proper)
    return tested, len(seen), proper

assert physical([(a, 1) for a in range(1, 9)], 1) is None
for alpha in (1, 2, 3, 4):
    labels = map(int, "54565121676273287348434")
    masses = [3, 3, 21, 4, 4, 25, 3, 3, 20, 4, 4, 22, 20, 3, 3, 4, 4,
              22, 0, 24, 3, 3, 22]
    masses = [2*m for m in masses]
    masses[18], masses[20] = alpha, 6-alpha
    assert physical(list(zip(labels, masses)), 56) == (max(200, 198+alpha), 3472)
checks = [split_check(b) for b in (5, 9, 13, 15, 17, 19)]
assert tuple(map(sum, zip(*checks))) == (2758664, 2469722, 288346)
~~~

**Research status.** This English manuscript remains a work in progress. The complete English draft passed an independent written mathematical audit. A final comparison with that draft by a separate reviewer is pending. It has not been peer reviewed or verified in Lean. External primary sources, priority and public availability of the companion versions remain unchecked.
