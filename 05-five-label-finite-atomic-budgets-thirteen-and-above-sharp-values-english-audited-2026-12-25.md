# Sharp ordered trimming for five labels with at least thirteen excess atoms

*Extension 5 · English research note · Work in progress · 25 December 2026*

**Verification status.** The mathematical argument has received independent written review. This draft incorporates the lower bound for the middle integrand and a disjoint accounting of the additional costs. A further independent review covered (A6)–(A9). The independent written mathematical audit of the complete English draft and the finite certificate in Appendix A returned **PASS**. A separate reviewer's final comparison of this edition with that draft is pending. This work in progress has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty and priority remain unverified. Public availability of the cited editions and other requirements for publication remain unconfirmed.

## Abstract

For five independent random variables with finite support on the real line, we minimize the total probability mass discarded when the five laws are restricted to successive closed intervals. We determine the largest squared loss divided by the sum of the four strict adjacent inversion probabilities, with at most $5+b$ labelled atoms, for every integer $b\ge13$. The value depends on the balanced division of $\lfloor(b-1)/2\rfloor$ among four comparisons. A split of the central atom gives a rational extremal example. For the upper bound we assign intervals with disjoint interiors to the atoms of the third row and compare their positions with optimal retention in the two outer pairs. When the resulting four counts exceed the allocation budget, missing atoms force additional inversion costs. A finite rational certificate bounds the remaining quadratic expressions on continuous regions. The proof applies to arbitrary real masses.

## 1. Problem and theorem

Let $X_i$ have law $P_i$ for $1\le i\le5$, with the $X_i$ independent and each law a probability measure of finite support on $\mathbb R$. We call label $i$ a row. Combine masses at the same point within a row and discard zero masses. If different labels occur at a common point, count one atom for each such label. The budget is an upper bound
$$
 n_{\rm phys}=\sum_{i=1}^5\#\operatorname{supp}P_i\le 5+b.
$$
For weakly increasing cuts $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$ put
$$
\begin{aligned}
 T_0&=\max_c\sum_{i=1}^5 P_i([c_{i-1},c_i]\cap\mathbb R),&
 R&=5-T_0,\\
 E_i&=\Pr(X_i>X_{i+1})\quad(1\le i\le4),&
 E&=\sum_{i=1}^4 E_i .
\end{aligned}
$$
Two equal finite cuts can retain a singleton. An interval with equal infinite endpoints contains no real point. A tie contributes zero to $E_i$. There is no comparison from row 5 to row 1. The quantity of interest is
$$
 C_{5,5+b}=\sup\left\{\frac{R^2}{E}\ \middle|\ E>0,\ n_{\rm phys}\le5+b\right\}.
$$
Write $W=4R^2/E$ for a single input. For nonnegative integers $j,k$ define
$$
 g(j)=\frac{2j}{j+1},\qquad
 G(k)=G_4(k)=\sum_{i=0}^{3}g\!\left(\left\lfloor\frac{k+i}{4}\right\rfloor\right).
$$
The differences $g(j+1)-g(j)=2/((j+1)(j+2))$ are positive and strictly decreasing. Moving a unit from a larger count to a smaller one increases the sum of the four $g$ values whenever the counts differ by at least two. Thus $G(k)$ is the largest sum under a total count at most $k$. A balanced allocation uses all $k$ units and has counts differing by at most one.

**Theorem.** For every integer $b\ge13$, set $K=\lfloor(b-1)/2\rfloor$. Then
$$
 \boxed{\displaystyle C_{5,5+b}=\frac{25+G_4(K)}4.}
$$
The supremum is attained with positive rational masses at distinct positions. The budgets $b=2K+1$ and $b=2K+2$ allow respectively $2K+6$ and $2K+7$ atoms. The lower bound uses $2K+6$ atoms. The upper bound allows $2K+7$ throughout.

| Excess $b$ | Total budget | $K$ | Sharp value |
|---|---|---:|---:|
| 13, 14 | 18, 19 | 6 | $89/12$ |
| 15, 16 | 20, 21 | 7 | $15/2$ |
| 17, 18 | 22, 23 | 8 | $91/12$ |
| 57, 58 | 62, 63 | 28 | $8$ |
| 9591, 9592 | 9596, 9597 | 4795 | $7911801/959200$ |
| 9593 | 9598 | 4796 | $4949/600$ |

**Scope and earlier results.** The five-label calculation in [F, §1] treats $8\le b\le12$. The structural theorem in [S, §1] and the sharp formula in [C, §1] have the sufficient five-label threshold $b\ge9593$. The present argument covers in particular the 9,580 intervening budgets $13\le b\le9592$ and also gives the upper bound beyond them. The construction in §2 specializes [S, §2.1], also used in [F, §2]. The upper bound starts from an arbitrary physical word. It requires no structural theorem about maximizers. We prove only the sharp value and its attainment.

**Plan of the upper bound.** Sections 3–5 reduce the energy estimate to four widths and four integer counts. Each count measures the number of positive pieces in a partition of one width. Section 6 explains how a total count greater than $K$ forces additional cost. Section 7 identifies the ranges in which the basic estimate suffices. Sections 8–9 use the additional cost in the remaining ranges. They reduce the continuous inequalities to finitely many rational comparisons, all given in Appendix A.

### 1.1. Physical order

Sort the atoms by position, breaking ties by increasing label. Call the resulting sequence of labels and masses the physical word, as in [F, §1.1] and [R, §1.1]. The atoms retained by closed cuts have nondecreasing labels in this order. Conversely, given any subsequence with nondecreasing labels, put cut $c_j$, $1\le j\le4$, at the greatest selected position of a label at most $j$, using $-\infty$ if none was selected. The cuts retain the subsequence and may retain more. This proves that $T_0$ is the maximum weight of a nondecreasing subsequence, including when rows are skipped.

By independence, the energy on an edge is the sum of the products of the masses of all pairs in which the larger label comes first. The rule at ties makes this exactly the strict comparison. Replacing the ordered positions by distinct increasing ranks preserves both statistics. If $E=0$ the entire word is ordered. Conversely, retaining every positive atom forces $E=0$. We may therefore take $E,R>0$ in the upper bound. Reversing the word and sending label $i$ to $6-i$ preserves both statistics.

## 2. A construction attaining the value

Choose four balanced positive counts $k_1,\ldots,k_4$ of sum $K\ge6$. Set $c'_0=c'_5=0$ and $c'_i=g(k_i)/5$ for $1\le i\le4$. In an expanded word place one main atom of each label in increasing order with mass $1-c'_{i-1}-c'_i>1/5$. Between main atoms $i$ and $i+1$ insert
$$
 \big((i+1)_{c'_i/k_i},\,i_{c'_i/k_i}\big)^{k_i},
$$
where a subscript gives the mass. Each row has mass one. At least one member of each displayed pair must be omitted. Keeping just one label throughout each inserted block attains all these bounds at once, since the labels remain compatible between successive blocks and main atoms. The only adjacent inversions lie within the blocks. Block $i$ costs
$$
 \frac{k_i(k_i+1)}2\left(\frac{c'_i}{k_i}\right)^2
 =\frac{(c'_i)^2}{g(k_i)} .
$$
Thus the retained weight and energy at this stage are $L_{\rm exp}=5-G(K)/5$ and $G(K)/25$.

Before the main atom of label 3 the total mass is $2+c'_2$ and the necessary loss is $c'_1+c'_2$. After it the corresponding quantities are $2+c'_3$ and $c'_3+c'_4$. Hence the separate optima are $2-c'_1$ and $2-c'_4$. Split the main atom of label 3 into two adjacent parts of masses
$$
 L_{\rm exp}/2-(2-c'_1),\qquad L_{\rm exp}/2-(2-c'_4).
$$
Their sum is $1-c'_2-c'_3$ and their absolute difference is at most $1/5$ by balance. Both are positive. Splitting the word between these two parts gives two halves each with optimum $L_{\rm exp}/2$.

Place the second half first. If $\alpha_i$ is the mass of label $i$ in the original first half, the energy increase is
$$
 \sum_{i=1}^4\big\{\alpha_i(1-\alpha_{i+1})-(1-\alpha_i)\alpha_{i+1}\big\}
 =\alpha_1-\alpha_5=1.
$$
The new first half uses labels at least 3 and the new second half labels at most 3. An ordered subsequence meeting both can use only label 3, of total mass one. Since $L_{\rm exp}/2>1$, the final optimum and energy are
$$
 T_0=\frac{5-G(K)/5}{2},\qquad E=1+\frac{G(K)}{25},\qquad
 W=25+G(K).
$$
Placing the letters at successive distinct ranks gives exactly $2K+6$ atoms.

For $K=6$ a word and its mass numerators in physical order, with common denominator 30, are

```text
343434545451212323
9 4 4 4 4 14 4 4 4 4 22 24 6 6 18 6 6 7
```

Here $30T_0=61$ and $900(E_1,E_2,E_3,E_4)=(36,546,438,48)$, so $R^2/E=89/12$.

## 3. Two outer pairs and the passage of row 3

We now fix any admissible input with $E>0$. Multiply each mass by $Z=2R/E$. In this scale each row has mass $Z$, the optimum is $T=ZT_0$ and the energy is $P=Z^2E$. Write
$$
 z=2Z-T,\qquad U=T-Z=Z-z.
$$
The variable $z$ can be negative. Since $4ZR-Z^2E=W$, we have
$$
 \boxed{W=12Z+4z-P.} \tag{A1}
$$
The two sides are indexed by $\mathrm L,\mathrm R$. On the left take the word in its given order with labels $1,2,3$. On the right read backwards and relabel $5,4,3$ as $1,2,3$. We use the terms first, second and third row in the orientation of the side in question.

Let $Z+L_i$ be the optimum in the first two rows of side $i$, and put $d_i=Z-L_i$. Keeping one whole row is possible and the two-row optimum is at most $T$. Thus
$$
 0\le L_i\le\min(Z,U),\qquad d_i\ge z,\qquad
 L_{\rm L}+L_{\rm R}\le 2\min(Z,U)\le T .
$$

### 3.1. Intervals for the central row

For a row 3 atom $y$ of scaled mass $m_y$, let $a_y$ be the largest weight of an ordered subsequence in labels $1,2,3$ strictly before $y$ in the original order. Put $b_y=a_y+m_y$ and $I_y=[a_y,b_y]$. Appending $y$ shows that these intervals lie in $[0,T]$, in physical order with disjoint interiors. If $a'_y$ is the analogous optimum strictly before $y$ in the right orientation, concatenating the left optimum, $y$ and the reversed right optimum gives
$$
 a_y+m_y+a'_y\le T.
$$
Use $[T-b_y,T-a_y]$ on the right. Its left endpoint is an upper bound for $a'_y$. The later arguments need just this upper bound, the lengths, the order and disjoint interiors. In particular, the distance from an interval's left endpoint to $T$ covers that atom and all subsequent row 3 mass on its side.

| Group in the original orientation | Condition | Total mass |
|---|---|---:|
| Early | $b_y\le L_{\rm L}$ | $h_{\rm R}$ |
| Late | $a_y\ge T-L_{\rm R}$ | $h_{\rm L}$ |
| Middle | All others | $M$ |

The early and late groups are disjoint because all masses are positive. Reflection exchanges them. We call the group of mass $h_i$ late on side $i$ and use $m$ for the **number** of middle atoms. In particular $m=0$ exactly when $M=0$. If $\bar i$ is the opposite side, then
$$
 h_{\rm L}+h_{\rm R}+M=Z,\qquad h_i\le L_{\bar i}.
$$
Define
$$
 \tau_i=d_i-z,\qquad u_i=(h_i-\tau_i)_+,\qquad
 \theta_i=(\tau_i-h_i)_+,\qquad x_+=\max(x,0).
$$
We have $\tau_i\ge0$ and $d_i+u_i=z+h_i+\theta_i\le Z$, using $h_i\le U$ when $u_i>0$. The four widths and a signed parameter are
$$
 w=(d_{\rm L},u_{\rm L},d_{\rm R},u_{\rm R}),\qquad
 s=Z+z-d_{\rm L}-d_{\rm R}.
$$
Coordinates $0,2$ will be called outer, and $1,3$ inner. Sections 4–6 associate a nonnegative integer count $t_i$ to each coordinate of $w$. We write $A=g(t_0)+g(t_2)$ and $B=g(t_1)+g(t_3)$.

## 4. Cost on one side

Work in the orientation of one side and suppress its subscript. Use $L,d,\tau,h,u$ and write $[a_y,b_y]$ for the intervals in that orientation. Set $[v]_0^a=\min(a,\max(0,v))$. We represent each row by a cumulative mass coordinate increasing from $0$ to $Z$. Cutting a coordinate interval through an atom only partitions its mass for evaluating products. All pieces have the original atom's comparisons. These bookkeeping cuts neither change the word nor add physical atoms.

### 4.1. Moving the first part of row 2

Group the row 2 atoms according to the mass $p$ of row 1 that precedes them. A group starts at row 2 coordinate $v$. Taking the preceding row 1 atoms and all of row 2 from this group onwards gives $p+Z-v\le Z+L$. In fact
$$
 L=\max\big(\{0\}\cup\{p-v:\text{row 2 group starts}\}\big).
$$
Indeed, the first row 2 atom used by any ordered choice determines a preceding mass $p$, and starting at the beginning of its group can only improve the choice. Choosing row 1 alone gives the term zero.

Intersect the groups with $[0,d]$. Keep positive lengths $a_j$ and denote their starts and preceding masses by $v_j,p_j$. Their number is $t_D$, where $D$ denotes the outer comparison. We have $\sum_j a_j=d$ and $p_j\le L+v_j<Z$. If row 1 has $n_1$ atoms, its possible preceding masses below $Z$ consist of zero and the proper positive prefix sums. Thus $t_D\le n_1$.

Fix a group with data $(v,p,a)$. For a row 3 atom $y$, the part of this clipped group before $y$ has mass at most $(a_y-p)_+$. If any such part occurs, one can first take the $p$ units of row 1 and then that part before $y$. Let $\mathcal N$ be the union of intervals of the row 3 atoms that are **not late on this side**. The cost of this group against those atoms is at least
$$
 J(p,a)=\int_{\mathcal N}\int_0^a
                 \mathbf1_{\{p+t>x\}}\,dt\,dx .
$$
For a nonlate atom $y$ and $x\in I_y$ the inner integral is $[p+a-x]_0^a$, bounded above by the mass of the clipped group after $y$. Integration over $I_y$ weights the estimate by $m_y$.

Move $[p,p+a]$ to $[L+v,L+v+a]$. For each $t$ the change in the indicator integrates over a set of length at most $\Delta=L+v-p$. Disjointness of the passage intervals gives
$$
 0\le J(L+v,a)-J(p,a)\le a\Delta .
$$
The cost of the same portion of row 2 against row 1 is exactly
$$
 a(Z-p)=a(d-v)+a\Delta.
$$
Use the second term to cover the increase of $J$. The first terms sum to
$$
 \sum_j a_j(d-v_j)=\frac{d^2+\sum_j a_j^2}{2},
$$
since the lengths partition $[0,d]$. The moved intervals partition $[L,Z]$, giving the additional integral $\int_{\mathcal N}[Z-x]_0^d\,dx$. The unused amount $a\Delta-J(L+v,a)+J(p,a)$ is nonnegative and will be useful in §6.

### 4.2. The rest of row 2

Let $x$ be the mass of row 2 strictly before a row 3 atom $y$. If $x>d$ then $a_y\ge L+x$. For $L>0$, choose a group attaining $p-v=L$. Its start satisfies $v\le Z-L=d$. Take the preceding row 1 mass and row 2 from that start up to $x$. If $L=0$, row 2 alone suffices.

The row 2 mass in $[d,Z]$ after $y$ is $L$ if $x\le d$ and $Z-x$ otherwise. It is therefore at least $[Z+L-a_y]_0^L$. For each nonlate $y$ we obtain the additional cost
$$
 m_y[Z+L-a_y]_0^L .
$$
This uses only comparisons with row 3. The row 1 cost of row 2 beyond $d$ is still available.

### 4.3. Two lower bounds on the same restricted set of comparisons

The inner comparison concerns row 2 and the late group of row 3. Take the **last** $u$ units of row 2 and the **first** $u$ units of the late group in oriented physical order. Write $C_{\rm core}$ for the inversion cost between just these two portions. If $u=0$, this cost and the inner count $t_U$ are zero. Otherwise $h=u+\tau$.

Read the late atoms from right to left in the current orientation. Let $J_y$ be the late mass from $y$ through the end, including $y$. The disjoint intervals give $T-a_y\ge J_y$. With $x$ as in §4.2, if $x>d$ then
$$
 Z-x\ge Z+L-a_y\ge J_y-(T-Z-L)=J_y-\tau .
$$
If $x\le d$, the mass after $y$ is at least $Z-d\ge u$. In both cases at least $(J_y-\tau)_+$ units of the last $u$ units of row 2 follow $y$.

The successive positive increments $\ell_j$ of $(J_y-\tau)_+$ are precisely the lengths contributed by the late atoms to the first $u$ units of the late group, read backwards. They sum to $u$. Multiplying each increment by the cumulative amount including it gives
$$
 C_{\rm core}\ge\sum_j\ell_j\sum_{k\le j}\ell_k
       =\frac{u^2+\sum_j\ell_j^2}{2}.
$$

For the other bound, intersect each row 2 atom with $[Z-u,Z]$ and list the positive lengths $b_j$ in forward order. Suppose the original atom ends at coordinate $x>Z-u\ge d$, and the amount of late row 3 mass before this atom is $H_x$. There is an ordered choice of weight $L+x$ ending at that row 2 atom, by the argument of §4.2. Append all subsequent late row 3 atoms to get
$$
 T\ge L+x+h-H_x,\qquad
 H_x\ge x-(Z-u).
$$
This estimate survives restriction to the first $u$ late units because $\min(u,H_x)\ge x-(Z-u)$. Consequently
$$
 C_{\rm core}\ge\sum_j b_j\sum_{k\le j}b_k
       =\frac{u^2+\sum_j b_j^2}{2}.
$$
Define $t_U$ as the smaller of the two numbers of positive lengths. We use the **maximum** of the two cost bounds. In particular the list with $t_U$ entries can be used in Cauchy–Schwarz. If a later argument needs a particular list of length $t_U$, its corresponding bound is available.

### 4.4. Summary on one side

Write $\mathcal C(w,t)=w^2/g(t)$ for $t>0$ and $\mathcal C(0,0)=0$. Every width is zero exactly when its count is zero. For $t$ positive lengths of sum $w$, their sum of squares is at least $w^2/t$. Therefore the energy on this side is at least
$$
 \mathcal C(d,t_D)+\mathcal C(u,t_U)
 +\sum_{y\ {\rm nonlate}}\int_{I_y}
    \left([Z-x]_0^d+[Z+L-a_y]_0^L\right)\,dx .
$$
The outer cost uses the row 1 comparisons of the row 2 prefix. Its term $a\Delta$ in §4.1 pays for the increase in the integral over nonlate row 3 atoms. Section 4.2 uses the rest of row 2 against those same nonlate atoms. The restricted comparison in §4.3 uses late atoms only. The two orientations use different adjacent edges. The four counts, in the order of the widths, are
$$
 t=(t_{D,\rm L},t_{U,\rm L},t_{D,\rm R},t_{U,\rm R}).
$$

## 5. Cost of the middle group

An early atom has $b_y\le L_{\rm L}$, so its left integrand is $d_{\rm L}+L_{\rm L}=Z$. A late atom gives the same amount per unit mass on the right. A middle atom occurs in both integrals. On its original interval $I_y$ the sum of the integrands after reflecting the right variable is
$$
\begin{aligned}
 \mathcal I_y(v)={}&[Z-v]_0^{d_{\rm L}}+[Z+L_{\rm L}-a_y]_0^{L_{\rm L}}\\
 &+[v-U]_0^{d_{\rm R}}+[b_y-(d_{\rm R}-z)]_0^{L_{\rm R}} .
\end{aligned}
$$
Put $q=Z+L_{\rm L}$ and $r=d_{\rm R}-z$. Then $q-r=Z+s$ and $T-L_{\rm R}=Z+r$.

For $L_{\rm L}\le v\le T-L_{\rm R}$ we have the **lower bound**
$$
 \mathcal I_y(v)\ \ge\ (q-v)_++(v-r)_+\ \ge\ Z+s .
$$
Indeed, replacing $a_y$ by $v$ and $b_y$ by $v$ can only decrease the clipped terms. The left pair then sums to $(q-v)_+$ for $v\ge L_{\rm L}$, and reflection proves the right identity. The first inequality can be strict. For the unit-mass word $12435$ one has $Z=2$, $T=8$, $L_{\rm L}=L_{\rm R}=2$, $I_y=[4,6]$ and $q=r=4$. At $v=5$ the integrand is 2 and the lower bound is 1.

For $v<L_{\rm L}$ the left pair alone gives $Z$. When $s>0$, use $b_y>L_{\rm L}$ and $s=L_{\rm L}-r\le L_{\rm R}$ to get at least $s$ from the last term. Reflection treats $v>T-L_{\rm R}$. Integrating over the three groups, of combined mass $Z$, gives
$$
 \boxed{P\ge Z^2+sM+\sum_{i=0}^3\mathcal C(w_i,t_i).} \tag{A2}
$$

### 5.1. A stronger estimate when $M\ge4$

Suppose first that $s<0$. In excess of $Z+s$ the middle integrand has at least
$$
 F(v)=\min\{-s,(r-v)_++(v-q)_+\}.
$$
Inside the central range this follows by subtracting $q-r$ from the preceding lower bound. Outside, one side gives $Z$. Set $\lambda=r-q=-Z-s$ and $c=(q+r)/2$. Before the upper truncation, the expression equals $\max\{0,\lambda,\lambda/2+|v-c|\}$. Thus $F$ is nondecreasing in $|v-c|$. Among sets of length $M$ its integral is minimized on $[c-M/2,c+M/2]$, since replacing any missing part of this interval by an equal length outside cannot decrease the integral. We may use this interval on the entire real line.

On that interval the upper truncation is inactive. For $\lambda\le-M$ the untruncated expression is zero there. For $\lambda\ge M$ it is $\lambda\le Z+\lambda=-s$. In the remaining case its maximum is $(M+\lambda)/2\le Z+\lambda$, using $M\le Z$. Direct integration gives the lower bound
$$
 I(M,\lambda)=
 \begin{cases}
 0&\lambda\le-M,\\
 (M+\lambda)^2/4&-M\le\lambda\le M,\\
 M\lambda&\lambda\ge M .
 \end{cases}
$$
For $\beta=M-4\ge0$ this is at least $\beta(M+\lambda)-\beta^2$. In the middle case the difference is $((M+\lambda)/2-\beta)^2$. In the first case the proposed lower bound is nonpositive, and in the last case the difference is $4(\lambda-M)+16$.

Consequently we can add $(M-4)(4-Z-s)$ to (A2). For $s\ge0$ the same addition is valid because this quantity is nonpositive. Dropping the inner cost terms gives
$$
 P\ge Z^2+4s-(M-4)(Z-4)+\sum_{i\in\{0,2\}}\mathcal C(w_i,t_i).
$$
Substitute in (A1) and use $4w-\mathcal C(w,t)\le4g(t)$. Since $Z\ge M\ge4$, this yields
$$
 \boxed{W-25\le-9+4A-(Z-M)(Z-4)\le-9+4A.}\tag{A3}
$$

## 6. Additional costs when atoms are missing

A large total count $\sum_i t_i$ can give a weak bound in (A2). To relate the counts to the physical budget, we record when a row uses fewer atoms than a specified reference count. Each usable nonempty record identifies one of the lengths in §4 and an additional cost proportional to that length. We call the two types of records H and P. The symbol Q denotes a substitute for an outer H when middle atoms occur. A letter P in a selection always denotes the record type, whereas the scalar $P$ is total energy.

### 6.1. Outer H and the substitute Q

If $n_1=t_D$ on a side, record H at its outer coordinate. This requires $t_D>0$, and the first clipped group has $p=0$ because all the possible preceding masses below $Z$ occur. Let $a$ be its length. In moving $[0,a]$ to $[L,L+a]$, the density of the increase of $J$ at $v\in\mathcal N$ is the length of $[0,a]\cap[v-L,v]$ up to endpoints. This is at most $a-[v-L]_0^a$. The measure of $\mathcal N$ is $Z-h$, and every early interval on this side lies in $[0,L]$. The unused part of $aL$ in §4.1 is therefore at least
$$
 aL-a(Z-h)+\int_{\rm middle}[v-L]_0^a\,dv
 =a(h-d)+\int_{\rm middle}[v-L]_0^a\,dv ,
$$
where the integral uses this side's oriented middle intervals. The unused cost is also nonnegative. For $M=0$ we can thus use the additional cost $a(h-d)_+$.

For $M>0$ we use an outer record only when both sides have outer H. Denote the two lengths by $a_{\rm L},a_{\rm R}$. Since
$$
 T-L_{\rm L}-L_{\rm R}=d_{\rm L}+d_{\rm R}-z
 \ge\max(d_{\rm L},d_{\rm R})\ge\max(a_{\rm L},a_{\rm R}),
$$
the sum
$$
 \frac{[v-L_{\rm L}]_0^{a_{\rm L}}}{a_{\rm L}}
 +\frac{[T-v-L_{\rm R}]_0^{a_{\rm R}}}{a_{\rm R}}
$$
is at least one. If neither term is saturated, the two positive parts in the numerators already sum to at least the larger denominator. Integration gives at least $M$. Dividing the two unused costs by their corresponding lengths and adding now gives at least
$$
 h_{\rm L}+h_{\rm R}-d_{\rm L}-d_{\rm R}+M=Z-d_{\rm L}-d_{\rm R}.
$$
At least one side $i$ therefore admits the additional cost $a_i(Z/2-d_i)_+$. Use Q at one such outer coordinate. The certificate covers both possible choices of the guaranteed side. We never require both Q costs.

### 6.2. Inner H

If the number of late atoms on this side is $t_U$, record H at the inner coordinate. If $t_U>0$, the number of positive increments $\ell_j$ equals $t_U$, since it lies between $t_U$ and the number of late atoms. Thus every late atom contributes a positive increment. The last late atom has mass $\tau+a$, where $a$ is the first positive increment read from the right. At least $a$ units of the row 2 suffix follow it. Its excluded $\tau$ units therefore give the additional cost
$$
 a\tau=a(h-u).
$$
These products lie outside $C_{\rm core}$. If there are no late atoms, this record is an **empty H** with $t_U=u=0$. It supplies no length or additional cost. We retain it in the count and treat it explicitly in §§8–9.

### 6.3. Missing atoms in row 2

Let $n_2$ be the number of row 2 atoms. Define
$$
 p_*=(t_D+t_U+1-n_2)_+,\qquad \gamma=Z-d-u\ge0 .
$$
Let $D'$ and $U'$ count the actual row 2 atoms meeting $[0,d]$ and $[Z-u,Z]$, respectively, in positive length. We have $D'\ge t_D$ because the first list in §4.1 used groups, and $U'\ge t_U$ by definition. At most one atom can meet both intervals in positive length. Hence $n_2\ge D'+U'-1$ and $p_*\le2$.

A P record at a coordinate will guarantee an additional cost $a\gamma$ with $a$ one of its $t_D$ or $t_U$ lengths. Consider the gap $[d,Z-u]$.

* If $D'=t_D>0$, the final positive piece on the left has the length $a_D$ of the final clipped group. Its preceding row 1 mass satisfies $p\le L+v$, so $Z-p\ge d-v=a_D$. Every unit of this same atom extending into the gap thus costs at least $a_D$ against later row 1 mass.
* If $U'=t_U>0$, the initial positive piece of the suffix has length $a_U$ in the list $b_j$. The bound for $H_x$ in §4.3 gives at least $a_U$ units of earlier late mass. Every unit of this same atom extending backwards into the gap therefore costs at least $a_U$ against the late group.

We can now assign $p_*$ records to distinct positive-width coordinates on this side.

1. If $p_*=2$, we must have $D'=t_D$, $U'=t_U$ and one common end atom. It spans the gap. Both records are available.
2. If $p_*=1$ and there is a common end atom, then $(D'-t_D)+(U'-t_U)\le1$. At least one list has the required count. Its end atom spans the gap, so assign that record.
3. If $p_*=1$ and the two end atoms are distinct, both counts are exact and no atom lies entirely between them. Their extensions into the gap have lengths $\gamma_D,\gamma_U$ with $\gamma_D+\gamma_U=\gamma$. The total extra cost is at least $a_D\gamma_D+a_U\gamma_U\ge\min(a_D,a_U)\gamma$. Assign P at a coordinate attaining the smaller length.
4. If there is just one positive width and a shortage, all row 2 atoms meet that end interval and its count is exact. The adjacent end atom covers the whole gap, giving one record there. If both widths are zero, $n_2\ge1$ precludes a shortage.

**Disjointness for simultaneous charges.** The two estimates for $C_{\rm core}$ use only the row 2 suffix and the first $u$ late units. Inner H uses the same suffix against the remaining late mass. The gap cost on the inner side uses row 2 **before** the suffix against late mass. The gap cost on the outer side uses row 2 **after** the prefix against row 1. The latter two contributions concern different adjacent edges, even if they use pieces of the same physical atom. The outer H or Q residue came from the prefix against row 1 and from comparisons with nonlate row 3 atoms. This partitions the products needed for the bounds. In particular, in case 3 an outer P may use part of the inner gap cost while an inner H is also used. The inner H is still entirely outside that gap cost.

Use at most one record at any coordinate and at most one P per side. Whenever a nonempty record is selected, the list giving the basic sum of squares on that coordinate has the required number of entries and contains the indicated length. This holds for either possible inner list because inner H forces the count of the $\ell_j$ list and inner P forces the count of the $b_j$ list.

### 6.4. From physical counts to available selections

Let $\ell$ count the H and P records on both sides before replacing any outer H. On each side the reference atom counts for row 1, row 2 and the late group are $t_D+1$, $t_D+t_U+1$ and $t_U+1$. The actual counts for row 1 and the late group can fall short of their respective reference counts by at most one each, precisely the H cases. The shortfall for row 2 is $p_*$. The two late groups in the two orientations are disjoint. Adding the $m$ middle atoms gives
$$
 2\sum_i t_i+6-\ell+m\le n_{\rm phys}\le2K+7 .
$$
There are at most eight records. For a positive count excess $e=\sum_i t_i-K$ we obtain
$$
 \boxed{\ell\ge2e-1+m,\qquad 1\le e\le4.}\tag{A4}
$$
In the finite check we use the indicator $\mu=\mathbf1_{\{m>0\}}$ and retain any $2e-1+\mu$ of the records. This weakening is valid even if there are several middle atoms. With $M=0$ every retained H remains available. With $M>0$, discard a single retained outer H if it is alone, or replace two retained outer H records by one guaranteed Q as in §6.1. In either case we lose at most one record, so at least $2e-1$ remain.

For clarity, on either side let $\mathcal A$ be the set of coordinates with H or Q still available and $\mathcal B$ those with P. The maximum number of coordinates that can be selected on that side is
$$
 c=|\mathcal A|+\mathbf1_{\{\mathcal B\setminus\mathcal A\ne\varnothing\}} .
$$
Choose all of $\mathcal A$ and, if possible, one P outside it. Conversely at most one extra coordinate can come from P. The number of records on the side is $|\mathcal A|+|\mathcal B|\le2c$, since the side has only two coordinates. Hence the sum of the two capacities is at least $\lceil(2e-1)/2\rceil=e$. We can select exactly $e$ distinct coordinates by discarding any surplus choices.

A **mask** records the choice at each of coordinates $0,1,2,3$ by the symbol H, P, Q or 0, with 0 meaning unused. For each admissible record case and each parameter box specified in §9, one mask and, where required, one choice of auxiliary coefficients work throughout that box. The combinatorial capacity just proved ensures that at least one mask is available. The numerical test determines which masks suffice.

An outer H requires positive width, and P is assigned only at positive width. If $M=0$ and an inner H is empty, then $h_i=0$, $h_{\bar i}=Z$ and $Z=h_{\bar i}\le L_i\le Z$. Thus $d_i=0$ on that same side as well. These are the only zero-count exclusions needed in the small-budget test.

## 7. Bounds before using the additional costs

### 7.1. A quadratic in the middle mass

Assume $0\le M\le4$ and write $\Theta=\theta_{\rm L}+\theta_{\rm R}$. Summing the identities $d_i+u_i=z+h_i+\theta_i$ gives
$$
 2z=\sum_i w_i+M-Z-\Theta,\qquad
 2s=Z+M-w_0+w_1-w_2+w_3-\Theta .
$$
From (A1) and (A2),
$$
\begin{aligned}
 W-25\le{}&-(Z-5)^2+\sum_i\big(2w_i-\mathcal C(w_i,t_i)\big)\\
 &+M\left(2-\frac{Z+M-w_0+w_1-w_2+w_3}{2}\right)
 +(M/2-2)\Theta .
\end{aligned}
$$
The last term is nonpositive. Completing the square in $Z-5$ contributes $M^2/16$ in addition to the value at $Z=5$. The coefficients of the widths are $2(1+M/4)$ on the outside and $2(1-M/4)$ on the inside. Using $2cw-\mathcal C(w,t)\le c^2g(t)$ gives
$$
 \boxed{\begin{aligned}
 W-25&\le B_0(A,B,M)\\
 &:=A(1+M/4)^2+B(1-M/4)^2-M/2-7M^2/16 .
 \end{aligned}}\tag{A5}
$$
In particular
$$
 B_0(A,B,M)=A+B+\tfrac12(A-B-1)M+\tfrac1{16}(A+B-7)M^2 .
$$
At $M=4$ this equals $4A-9$. Thus for $M\ge4$ it suffices to test the endpoint $4$ by (A3). Below we test the quadratic only on $[0,4]$.

For this basic bound set $e=0$ also when $\sum_i t_i<K$. We may increase counts to a total of $K$ because both multipliers of $A,B$ in (A5) are nonnegative. This enlargement applies only to (A5), before any selection of records.

### 7.2. An analytic bound for $K\ge60$

Let $i$ denote the total outer count in a tuple of total $K+e$. Using $g(j)=2-2/(j+1)$ gives
$$
 A\le4-\frac8{i+2},\qquad B\le4-\frac8{K+e-i+2}.
$$
Cauchy–Schwarz applied to the two fractions, with numerators weighted by $(1+M/4)^2$ and $(1-M/4)^2$, yields
$$
 B_0(A,B,M)\le 8-\frac{32}{K+e+4}-\frac M2+\frac{M^2}{16}.
$$
From now on $r=\lfloor K/4\rfloor$ and $K=4r+h$ with $0\le h<4$. The exact balanced sum is
$$
 G(K)=4g(r)+h\big(g(r+1)-g(r)\big)
 =8-\frac{32}{K+4}-\frac{2h(4-h)}{(r+1)(r+2)(K+4)} .
$$
For $K\ge60$ the last fraction is at most $8/(16\cdot17\cdot64)<1/2000$.

For $1\le e\le4$ and $e/2\le M\le4$ the function $M/2-M^2/16$ is increasing and is at least $e/4-e^2/64\ge3e/16$. This exceeds $32e/((K+4)(K+e+4))+1/2000$. For $e=0$ and $M\ge1/8$ the decrease is at least $63/1024$, again sufficient.

It remains in the case $e=0$ to take $M<1/8$. If $A-B\le3/4$, then $\partial_M B_0\le-1/8+M/8<0$, and $B_0(A,B,0)=A+B\le G(K)$. Otherwise $A+B<29/4$ since $A<4$. In this case
$$
 B_0(A,B,M)<29/4+3M/2+M^2/64<15/2\le G(K).
$$
This leaves only $e>0$ with $M<e/2$ when $K\ge60$.

### 7.3. The remaining basic tests

For $6\le K<60$ the first loop of Appendix A performs exact quadratic comparisons. At a specified outer count $i$, the maximal $A$ is $g(\lfloor i/2\rfloor)+g(\lceil i/2\rceil)$ and the same rule maximizes $B$ at the complementary count. These choices maximize (A5) simultaneously at every $M$.

The routine `peak` maximizes $B_0-G(K)$ on a closed interval $[l,4]$. It compares both endpoints and, for $A+B<7$, the vertex $4(A-B-1)/(7-A-B)$ when interior. It returns the value and the largest maximizing argument. The pair comparison with $(0,0)$ therefore requires a nonpositive maximum and permits a zero maximum only at $M=0$.

For $K=6,7$ the first loop handles $e=0$. For $8\le K<60$ it handles $0\le e\le4$ on $[e/2,4]$. Together with §7.2 this settles all totals at most $K$. For $K\ge8$ we need only the positive excess cases on $[0,e/2]$, including the overlap at the upper endpoint. For $K=6,7$ and $e>0$ we will use the actual count tuple and shorten $[0,4]$ separately for each tuple in §9.2.

## 8. A bound for each selection of records

Throughout this section $\sum_i t_i=K+e$ with $1\le e\le4$, and the selected mask uses exactly $e$ coordinates. Use $b_i$ for auxiliary scalars, distinct from the excess budget $b$ and the local interval lengths in §4. Write $\mathbf b=(b_0,b_1,b_2,b_3)$.

### 8.1. Separating one length

In a selected nonempty coordinate let $a$ be the length specified in §6 and $a\xi$ its guaranteed extra cost. Take the actual nonnegative rate $\xi$ at this stage. For H it is $(h-d)_+$ on the outside and $h-u$ on the inside. For P it is $\gamma$, and for Q it is $(Z/2-d)_+$. If the other $t-1$ lengths are $a_j$, their sum is $w-a$. The basic and additional costs together are at least
$$
 \boxed{\frac{w^2+a^2+\sum_j a_j^2}{2}+a\xi
 \ \ge\ \mathcal C(w-a,t-1)+a(w+\xi).}\tag{A6}
$$
Indeed the left expression equals $((w-a)^2+\sum_j a_j^2)/2+a(w+\xi)$. If $t=1$, the remaining width is zero.

Use $x=w-a$ and $j=t-1$ for a selected nonempty coordinate, and $a=0$, $x=w$, $j=t$ at an unselected coordinate. A selected empty H has $w=x=a=0$ and physical remaining count zero. For any $j\ge0$ and $0\le b_i\le2$,
$$
 \boxed{2x-\mathcal C(x,j)\le
 \frac{b_i^2+j(2-b_i)^2}{2}-\frac{(x-b_i)^2}{2}.}\tag{A7}
$$
For $j\ge1$ the difference is $(x-j(2-b_i))^2/(2j)$. When $j=0$, $x=0$ and both sides vanish.

### 8.2. A linear bound in the remaining count for $K\ge8$

Here $r\ge2$. Write
$$
 l=g(r),\qquad h'=g(r+1),\qquad
 \delta=h'-l=\frac{2}{(r+1)(r+2)},\qquad
 c_0=g(r)-r\delta=\frac{2r}{r+2}.
$$
Then $G(K)=4c_0+\delta K$. Take $b_i$ to be the projection of the **original** $x_i=w_i-a_i$ onto $[l,h']$. For physical remaining counts,
$$
 \boxed{2x_i-\mathcal C(x_i,j)\le
 c_0+\delta j-\frac{(x_i-b_i)^2}{2}.}\tag{A8}
$$
For $j\le r$ use (A7) with the endpoint $l$. Its affine term in $j$ agrees with $c_0+\delta j$ at $r$ and has slope $2/(r+1)^2\ge\delta$. For $j\ge r+1$ use $h'$. The affine terms agree at $r+1$ and the endpoint slope is $2/(r+2)^2\le\delta$. In each case replacing the endpoint by the nearest point of the interval in the negative square only increases the bound.

To sum the affine terms, use the formal count $j=t_i-1$ at every selected coordinate. This gives $\sum_i j_i=K$. Only a selected empty H has $j=-1$. We never evaluate $g(-1)$ or $\mathcal C(0,-1)$. At that coordinate $b_i=l$ and the physical expression is zero. The formal right side of (A8) needs the added correction
$$
 \Delta_-=\frac{l^2}{2}+\delta-c_0=\frac{2}{(r+2)(r+1)^2}.
$$
We will recover this correction from a fixed square in §8.5. For $K=6,7$ we use (A7) directly with the actual remaining counts, always nonnegative.

### 8.3. Truncating the separated variables before relaxing the costs

Put $y_i=w_i-b_i$. Return to the sum-of-squares bounds in §4 before applying Cauchy–Schwarz. For a selected nonempty coordinate, (A6) bounds its contribution to the right side of the estimate for $W-25$ in §7.1 by
$$
 2x_i-\mathcal C(x_i,j_i)+a_i(2-w_i-\xi_i).
$$
Combining the negative square of (A7) or (A8) with the last term gives the identity
$$
 -\frac{(x_i-b_i)^2}{2}+a_i(2-w_i-\xi_i)
 =-\frac{y_i^2}{2}+a_i(2-b_i-\xi_i)-\frac{a_i^2}{2}.
$$
Fix the original $w_i,b_i,\xi_i$ and the affine or constant part of the bound. Since $\xi_i\ge0$, the last two terms on the right are nonincreasing once $a_i\ge2-b_i$. Replace $a_i$ there by $\min(a_i,2-b_i)$. This only enlarges the upper bound. We keep $w_i$ and $b_i$ fixed, including when $b_i$ came from the projection in §8.2. We do not recompute $x_i$, choose a new auxiliary scalar or reinterpret the truncated $a_i$ as a physical length. Henceforth $a_i$ denotes the variable in the relaxed bound, with $0\le a_i\le2-b_i$ on a selected coordinate and $a_i=0$ otherwise. An actual empty H keeps $a_i=0$.

Only now replace each nonnegative rate by the following affine lower bound. In the table, $i'$ is the other coordinate on the same side, so $0$ pairs with $1$ and $2$ with $3$.

| Record | Lower bound for $\xi_i$ |
|---|---|
| H | $h_{\rm side}-w_i$ |
| P | $\frac23(Z-w_i-w_{i'})$ |
| Q | $\frac{17}{18}(Z/2-w_i)$ |

The H bound follows from §6, the P bound uses $\gamma\ge0$, and Q uses $(Z/2-w_i)_+\ge(17/18)(Z/2-w_i)$. These relaxations can increase the upper bound because the coefficients $a_i$ are nonnegative.

Use the identities
$$
 h_{\rm L}=\frac{Z-M+w_0+w_1-w_2-w_3-\theta_{\rm L}+\theta_{\rm R}}2,
 \qquad h_{\rm R}=Z-M-h_{\rm L}.
$$
The coefficient of the $\theta$ variable for a side is now
$$
 \frac12\left(M-4+\sum_{\rm same\ H}a_i-\sum_{\rm opposite\ H}a_i\right).
$$
It suffices on each side that $M+\sum_{\rm same\ H}a_i\le4$. For $K\ge8$ we use $M\le e/2\le2$ and $2-b_i\le2/3$. For $K=6,7$ each cap is at most one. With $\mu=0$ we have $M=0$, and with $\mu=1$ no outer H is selected, so there is at most one H on either side. In the latter case the code checks the cap plus the upper endpoint of the interval for $M$. We can thus set both $\theta$ variables to zero in the expression for the upper bound.

### 8.4. Completing five squares

Let $\xi_i^0(Z,w,M)$ be the affine entry of the table after setting $\theta_{\rm L}=\theta_{\rm R}=0$, with zero for an unused coordinate. Define
$$
\begin{aligned}
 f(Z,w)={}&M\left(2-\frac{Z+M-w_0+w_1-w_2+w_3}{2}\right)\\
 &+\sum_{i=0}^3a_i\left(2-b_i-\xi_i^0(Z,w,M)-a_i/2\right).
\end{aligned}
$$
For fixed $M,\mathbf b,a$ this is affine in $Z,w$. Denote its coefficients by $D,Y_0,\ldots,Y_3$, so
$$
 f(Z,w)=f(5,\mathbf b)+D(Z-5)+\sum_iY_i y_i .
$$
With $C$ the constant difference from the count bound, the upper bound for $W-25-G(K)$ now reads
$$
 C+f(Z,w)-(Z-5)^2-\tfrac12\sum_i y_i^2
$$
plus $\Delta_-$ for each selected empty H if $K\ge8$. Here
$$
 C=\begin{cases}
 0 & K\ge8,\\
 \displaystyle\sum_i\frac{b_i^2+j_i(2-b_i)^2}{2}-G(K)&K=6,7
 \end{cases}
$$
with $j_i$ the actual remaining count in the second line. The maximum of the variable part over unrestricted $Z,w$ is
$$
 \boxed{\mathcal B(M,a,\mathbf b)=
 f(5,\mathbf b)+\frac{D^2}{4}+\frac12\sum_iY_i^2.}\tag{A9}
$$
Indeed the squares subtracted from this value are $(Z-5-D/2)^2$ and $(y_i-Y_i)^2/2$.

### 8.5. Paying for a selected empty H

Take $K\ge8$ and an empty H at an inner coordinate $i$. There $y_i=-l$ is fixed. Keeping its square subtracts $(l+Y_i)^2/2$ from (A9). The middle term gives $-M/2$ to $Y_i$. H on the other side and P on the same side give nonnegative contributions. Q is outer and contributes nothing to $Y_i$. The empty record itself has $a_i=0$. The only other possible negative contribution is $-a_{i'}/2$ from an outer H on the same side, and then $M=0$. Consequently $Y_i\ge-1$ because $M\le2$ and $a_{i'}\le2/3$. Since $r\ge2$,
$$
 \frac{(l+Y_i)^2}{2}\ge
 \frac{(l-1)^2}{2}
 =\frac{(r-1)^2}{2(r+1)^2}
 \ge \frac{2}{(r+2)(r+1)^2}=\Delta_- .
$$
This works simultaneously for all selected empty H coordinates, since the retained squares are separate. We have now proved
$$
 W-25-G(K)\le C+\mathcal B(M,a,\mathbf b).
$$
For $K\ge8$ the subsequent box test may allow the larger range $0\le a_i\le2-b_i$ even at a possible empty H. The corrected bound is needed at its actual value $a_i=0$, which belongs to this box. For $K=6,7$ the code removes the empty record from the cost calculation and sets $j_i=0$ there.

### 8.6. Why endpoints suffice

The quadratic $\mathcal B$ is separately convex in $M$ and each $a_i$ for fixed $\mathbf b$. To see the coefficients explicitly, use the vectors of slopes of $\xi_i^0$ with respect to $Z$ and $w$. In the H case the four $w$ slopes, listed in the order $i,i'$ and then the two opposite coordinates, are $(-1/2,1/2,-1/2,-1/2)$. For P they are $(-2/3,-2/3,0,0)$ and for Q they are $(-17/18,0,0,0)$. The $Z$ slopes are $1/2,2/3,17/36$, respectively.

If the slopes are $d$ and $y$, the coefficient of $a_i^2$ is $-1/2+d^2/4+\|y\|^2/2$. For $M^2$ the direct term is $-1/2$, the $D$ slope is $-1/2$ and the four $Y$ slopes are $1/2,-1/2,1/2,-1/2$. This gives a coefficient $1/16$ for $M^2$. The other coefficients are as follows.

| Type | Coefficient of $a_i^2$ | Coefficient of $b_i^2$ after $a_i=2-b_i$ |
|---|---:|---:|
| H | $1/16$ | $9/16$ |
| P | $1/18$ | $7/18$ |
| Q | $1/576$ | $11/192$ |

For the last column, substituting $a_i=2-b_i$ adds $1+\partial_{w_i}\xi_i^0$ to the preceding coefficient. Terms from other coordinates are affine in this $b_i$ when the other $b_j$ are fixed. At the endpoint $a_i=0$ the expression $\mathcal B$ is affine in $b_i$. Thus after choosing the $a_i$ endpoints, $\mathcal B$ is separately convex in the $b_i$ as well. We vary the $b_i$ over intervals only in the case $C=0$.

On a product of closed intervals a separately convex function is bounded by repeated linear interpolation from its vertices. First take both endpoints of the $M$ interval and of every $[0,2-b_i]$ in use. Then, for $K\ge8$, take the endpoints of each interval for $b_i$. This order of interpolation accommodates the dependence of the caps on $\mathbf b$. If a point has $M>0$ or a positive separated variable, at least one vertex with positive interpolation weight has that property. Strict negativity at all such vertices therefore gives strict negativity at the point whenever the remaining vertices have nonpositive values.

## 9. Finite certificate and conclusion of the proof

The rational program in Appendix A is part of the proof. We describe its exact finite assertions here. The grids used to choose bounds leave the physical masses free to take arbitrary positive real values.

### 9.1. Selecting a bound when $K\ge8$

For $r=2,3,4$ use $b_i\in[g(r),g(r+1)]$. For all $r\ge5$ the single larger interval $[g(5),2]$ contains every required projection interval, and (A9) has no remaining dependence on $r$. For $\mu=0$ test $M=0$ only. For $\mu=1$ test the entire closed interval $[0,e/2]$ by its endpoints.

For each $e=1,\ldots,4$ and $\mu=0,1$, `masks` enumerates every subset of $2e-1+\mu$ records from the four H and four P positions. Indices $0,\ldots,3$ encode H and $4,\ldots,7$ encode P. In this large-budget test the set `bad` is empty, so possible zero counts impose no filter. Section 8.5 deals with empty H. When $\mu=1$ and both outer H are present, each possible guaranteed Q side yields a separate case. The routine constructs the masks with exactly $e$ selected coordinates and at most one P per side.

The assertion for each case is that **one mask works for the entire box**. The mask may depend on the record set, the guaranteed Q side and the range of $r$. In `affine` a nonzero symbol sets $a_i=2-b_i$. A zero symbol sets $a_i=0$. Unit increments of $Z$ and the four widths recover the coefficients of $f$ exactly. The function `box` tries both endpoints of each separated variable and checks $C+\mathcal B\le0$, requiring strict inequality if $M>0$ or any separated variable is positive. The function `big` repeats this at the required $M$ and $b_i$ endpoints. The case $r=5$ in the program represents all $r\ge5$.

The existential quantifier matters. For example, at $r=2$ there are 117 distinct triples $(e,\mu,\text{mask})$ offered across the cases. Six fail the box test, all with $\mu=1$. With 0 denoting an unused coordinate these are `0HQP` and `QP0H` for $e=3$, and `PHQH`, `PHQP`, `QHPH` and `QPPH` for $e=4$. Each record case still has at least one successful choice. An unsuccessful mask gives no counterexample to the bound on physical words.

### 9.2. Selecting bounds when $K=6,7$

For each $e=1,\ldots,4$ enumerate all nonnegative four-tuples of sum $K+e$. Use their actual $A,B$. If `peak` on $[0,4]$ gives a strictly negative maximum, (A5) and the reduction (A3) already suffice. Otherwise choose the least $l$ among $1/16,2/16,\ldots,4$ for which the maximum on $[l,4]$ is strictly negative. The computation finds such an $l$ for every remaining tuple. This also settles all $M\ge4$.

For $\mu=0$ the only remaining interval is $[0,0]$. For $\mu=1$ cover $[0,l]$ by $[0,\min(l,3/4)]$ and, if $l>3/4$, by $[3/4,l]$ as well. Both pieces include their common endpoint. The function `masks` uses `bad` equal to the set of coordinates with $t_i=0$, applying precisely the exclusions at the end of §6.4. For each record case **and each closed piece separately**, choose a mask and four $b_i$ from $\{1,4/3\}$. The same choices must work at both ends of that piece. They may change between pieces.

The function `small` sets $j_i=\max(0,t_i-\mathbf1_{\{i\ {\rm selected}\}})$ before removing the empty H symbols. Its local tuple `h` holds these $j_i$. It uses the constant difference $C$ of §8.4 from (A7) and checks the $\theta$ condition at the upper endpoint. The test is on the full value $C+\mathcal B$. On the second piece it is possible to have $C>0$ and still obtain a strictly negative bound. No separate sign condition on $C$ is used. Convexity in $M$ and the $a_i$ covers the entire piece. Here $b_i$ are freely chosen parameters of (A7), so no restriction on $x_i$ is involved.

### 9.3. Exact counts and the sharp value

The basic loop checks 9,505 maxima. Each of the four large-budget ranges has 287 record cases when only the minimum required number of records is retained. The small-budget loops give the following counts. A record case split into two pieces is counted once in the last column.

| $K$ | Four-tuples | Tuples requiring the record test | Minimum-size record cases |
|---:|---:|---:|---:|
| 6 | 791 | 216 | 11,947 |
| 7 | 1,035 | 269 | 17,115 |

Every assertion holds. Thus §7 handles totals at most $K$ and the indicated upper ranges of $M$ for larger totals. By (A4) no larger total exceeds $K+4$. For every remaining input, §6 supplies records, §§8–9 give an applicable bound using them, and Appendix A verifies that this bound is nonpositive after subtraction of $25+G(K)$. Hence
$$
 W\le25+G(K).
$$
The construction in §2 attains this value within either budget. Dividing by four proves the theorem. $\square$

## 10. Reproduction and independent checks

**Proof certificate.** Appendix A contains the complete program needed for the finite assertions in §9. It uses integers and rational numbers from the Python standard library. Run the code block with Python 3.9 or later and assertions enabled. It takes no input. In the code, `k` denotes $K$, `m` denotes the indicator $\mu$, and the scalar argument `x` in `bound` and `affine` denotes $M$. In `small`, `x,y` are the two endpoints of the interval for $M$. The expression `i^1` exchanges the two coordinates on a side. To check the six unsuccessful choices in §9.1, collect distinct triples by taking each string in each tuple returned by `masks(e,m,frozenset())` and test `big(2,p,F(e*m,2))` for each string `p`.

The program text between the fences, starting with `from fractions` and including the LF after its last statement, has 3,541 UTF-8 bytes and 94 LF characters. Its measured SHA-256 is `09fac5b5ff15f9e774f261cba8328d9f5a543c26a9047428331a61961a9865de`. Independent recomputations agree on this digest. An earlier reported digest containing `…c26a81…` differs from the measured `…c26a90…`. Byte identity with the initial execution string is unconfirmed. Independent execution of the text printed here reproduced all counts in §9.3.

**Separate integer calculation.** A second implementation expanded the slopes from §8.6 directly. It encoded the endpoint masses in units of $1/240$ and the affine coefficients in units of $1/(36\cdot240)$. Multiplication by $4\cdot36^2\cdot240^2$ then made the comparisons integral. It enumerated all record sets of size **at least** $2e-1+\mu$, subject to the same exclusions and choices of Q. This includes the minimum-size sets in Appendix A. It confirmed the existence of a successful selection in every case.

| Range | All record cases | Cases split at $3/4$ | Closed pieces checked for small budgets |
|---|---:|---:|---:|
| Each of $r=2,3,4$ and $r\ge5$ | 1,168 | — | — |
| $K=6$ | 33,899 | 5,604 | 39,503 |
| $K=7$ | 47,018 | 5,469 | 52,487 |

The largest chosen upper endpoints $l$ were $54/16$ for $K=6$ and $37/16$ for $K=7$. The independent calculation also checked 45,460 basic quadratic maxima including totals below $K$. The integer calculation evaluated 109,698 vertices with multiplicity, covering 30,387 distinct evaluations. These counts describe overlapping checks and are reported separately.

**Construction and auxiliary tests.** For each $K=6,\ldots,4796$ a direct integer calculation used the balanced counts $k_i=\lfloor(K+i-1)/4\rfloor$, $1\le i\le4$, and common denominator $10\operatorname{lcm}_{i}(k_i+1)$. In physical order, an atom of label $i$ and weight $w$ updates the best weight ending at $i$ to $w$ plus the largest current weight ending at a label at most $i$, with initial weights zero. It contributes $w$ times the preceding mass of label $i+1$ to the energy for $i<5$. These checks agreed with §2 for 4,791 words and 23,035,128 atoms. An exhaustive comparison of the $\binom{22}{4}=7{,}315$ weakly increasing four-tuples of gaps in the 18-letter example gave maximum retained weight $61/30$.

Further checks reconstructed the comparison costs on the 120 permutations of five unit atoms and 250,000 sampled inputs with rational masses. The sampling used the fixed seed 251225. The samples included 10,000 with possible ties and merging, 80,000 general random words and 160,000 based on alternating blocks. Among the combined 250,120 inputs, 248,889 had positive energy. The checks included 2,469,643 closed-cut tuples on original positions for the samples with possible ties. No violation of the corrected bounds was found. This sampling is supplementary evidence. The universal upper bound rests on the physical cost estimates, the reduction to continuous boxes and the exact finite certificate.

## References and edition information

The references identify manuscript editions by filename and SHA-256. The labels [S] and [C] refer to the publication candidates. The cited sections and formulas agree with the corresponding audited editions. The references provide context and the provenance of the construction. All arguments needed for the theorem are given here.

**[F]** *Sharp ordered trimming for five labels with eight through twelve excess atoms*. Audited English edition, 25 December 2026, §§1–2.  
`05-five-label-finite-atomic-budgets-eight-through-twelve-english-audited-2026-12-25.md`  
SHA-256 `4a3033c062fedcfc21d71574a00f6beaa44ef300b935d05ffae0a5fee65ceac6`

**[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Manuscript dated 24 December 2026, English publication candidate of 25 December 2026, §1 and §2.1.  
`05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md`  
SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`

**[C]** *Central optimization and exact ordered trimming under a total atom budget*. English publication candidate of 25 December 2026, §1.  
`05-central-optimization-closed-form-large-atomic-budgets-english-public-2026-12-25.md`  
SHA-256 `bb4fe772774145436b30c398798d766055698181710465a15b75264566214a6b`

**[R]** *Sharp ordered trimming for six labels with 6 to 191 extra atoms*. Audited English edition, 25 December 2026, §1.1 for the conventions on physical words.  
`05-six-label-finite-atomic-budgets-six-through-one-hundred-ninety-one-english-audited-2026-12-25.md`  
SHA-256 `033e84876c0baee40e04332891d6054a7b01b53a33aa4d4a705f9b2521332882`

## Appendix A. Complete rational certificate for the upper bound

```python
from fractions import Fraction as F
from itertools import product, combinations
from functools import cache
I=range(4)
def g(t):return F(2*t,t+1)
def G(k):return sum(g((k+i)//4) for i in I)
def bound(A,B,k,x):return A*(1+x/4)**2+B*(1-x/4)**2-x/2-7*x*x/16-G(k)
def peak(A,B,k,l):
    pts=[l,F(4)]
    if A+B<7:
        c=4*(A-B-1)/(7-A-B)
        if l<c<4:pts.append(c)
    return max((bound(A,B,k,x),x) for x in pts)
n=0
for k in range(6,60):
    for e in range(1 if k<8 else 5):
        for i in range(k+e+1):
            h=lambda j:g(j//2)+g(j-j//2)
            assert peak(h(i),h(k+e-i),k,F(e,2))<=(0,0)
            n+=1
print('base',n,flush=True)
@cache
def masks(e,m,bad):
    ans=[]
    for subset in combinations(range(8),2*e-1+m):
        h=set(subset)&set(I)
        p={i-4 for i in subset if i>=4}
        if p&bad or h&bad&{0,2}:continue
        if not m and any(i-1 not in bad for i in h&bad):continue
        for q in ((0,2) if m and {0,2}<=h else (-1,)):
            menu=['0'+('P' if i in p else '')+('Q' if i==q else 'H' if i in h and (i%2 or not m) else '') for i in I]
            ps=tuple(''.join(s) for s in product(*menu) if s.count('0')==4-e and s[:2]!=('P','P') and s[2:]!=('P','P'))
            assert ps
            ans.append(ps)
    return ans
@cache
def affine(p,b,x):
    a=[2-b[i] if p[i]!='0' else F(0) for i in I]
    def f(Z,w):
        v=x*(2-(Z+x-w[0]+w[1]-w[2]+w[3])/2)
        for i in I:
            if a[i]==0:continue
            if p[i]=='H': price=(Z-x+sum(w[2*(i//2):2*(i//2)+2])*2-sum(w))/2-w[i]
            if p[i]=='P': price=F(2,3)*(Z-w[i]-w[i^1])
            if p[i]=='Q': price=F(17,18)*(Z/2-w[i])
            v+=a[i]*(2-b[i]-price-a[i]/2)
        return v
    c=f(F(5),b)
    return c+(f(F(6),b)-c)**2/4+sum((f(F(5),[b[i]+(i==j) for i in I])-c)**2 for j in I)/2
@cache
def box(p,b,x,C):
    for s in product(*( ('0',k) if k!='0' else ('0',) for k in p)):
        v=C+affine(''.join(s),b,x)
        if v>0 or (v==0 and (x or any(s[j]!='0' and b[j]<2 for j in I))):return False
    return True
@cache
def big(r,p,x):
    for b in product((g(r),g(r+1) if r<5 else F(2)),repeat=4):
        if not box(p,b,F(0),0) or not box(p,b,x,0):return False
    return True
for r in range(2,6):
    n=0
    for e,m in product(range(1,5),range(2)):
        for ps in masks(e,m,frozenset()):
            assert any(big(r,p,F(e*m,2)) for p in ps)
            n+=1
    print('large',r,n,flush=True)
@cache
def small(t,p,x,y,k):
    h=[max(0,t[i]-(p[i]!='0')) for i in I]
    p=''.join(p[i] if t[i] else '0' for i in I)
    for b in product((F(1),F(4,3)),repeat=4):
        if max(b)>=2 or min(b)<0 or any(y+2-b[i]>4 and p[i]=='H' for i in I):continue
        C=sum((b[i]**2+h[i]*(2-b[i])**2)/2 for i in I)-G(k)
        if box(p,b,x,C) and box(p,b,y,C):return True
    return False
for k in (6,7):
    n=nt=nt1=0
    for e in range(1,5):
        for t in product(range(k+e+1),repeat=4):
            if sum(t)!=k+e:continue
            A=sum(g(i) for i in t[::2])
            B=sum(g(i) for i in t[1::2])
            nt+=1
            if peak(A,B,k,F(0))[0]<0:continue
            nt1+=1
            l=next(x for x in (F(i,16) for i in range(1,65)) if peak(A,B,k,x)[0]<0)
            for m in (0,1):
                w=min(l*m,F(3,4))
                for ps in masks(e,m,frozenset(i for i in I if not t[i])):
                    for x,y in [(F(0),w)]+([(w,l)] if m and w<l else []):
                        assert any(small(t,p,x,y,k) for p in ps)
                    n+=1
    print('small',k,nt,nt1,n,flush=True)
```

**Research in progress.** The complete English draft, including the certificate in Appendix A, passed an independent written mathematical audit (**PASS**). The audit did not establish byte identity with the initial execution string or reproduce every earlier auxiliary count in §10. A final comparison of this edition with the preceding draft by a separate reviewer is pending. There has been no peer review, Lean verification, external primary-source check or verification of priority. Public availability of the cited editions and other publication dependencies remain unverified.
