# Central optimization and exact ordered trimming under a total atom budget

**Extension 5. English research note. Work in progress, 25 December 2026.**

**Status.** The central comparison and the analytic exclusion for odd row counts have received independent written mathematical checks. The details below have been rederived for this note. This complete English text has passed an independent full-text written mathematical audit. It has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

We compute the greatest squared loss under ordered closed cuts divided by the sum of successive strict inversion probabilities, with a bound on the total number of labelled atoms. We use the structural theorem of [S] in the ranges stated below. After lifting the atoms of a maximizer, only the comparison between two central rows can involve both levels. Its two within-level deletion problems, and the possible use of one additional atom, determine the answer. For odd row counts we rule out all improvements over the split central construction by inequalities in the integer counts. For even row counts we locate the central comparison, solve the integer allocation and treat the remaining continuous optimization, including the unbounded range of counts for six rows. Two rational comparisons finish the proof. All lower bounds are constructed directly in physical order.

## 1. The problem and the answer

Take independent real random variables $X_i$ with finitely supported laws $P_i$, $1\le i\le n$. Each row has mass one. Merge atoms at the same position within a row and omit zero masses. A common position used by several labels counts once per label. Impose
$$
 \sum_{i=1}^n \#\operatorname{supp}P_i\le n+b .
$$
For $-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$ take closed intervals intersected with the real line. Define
$$
 E=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\qquad
 T=\max_c\sum_{i=1}^n P_i([c_{i-1},c_i]),\qquad R=n-T .
$$
The inversion cost is zero at a tie. There is no last-to-first comparison. A repeated finite cut may keep a singleton. Put
$$
 C_{n,n+b}=\sup_{E>0} R^2/E,\qquad
 \mathcal F=4R^2/E-n^2,\qquad F_{n,b}=4C_{n,n+b}-n^2 .
$$
Here $\mathcal F$ refers to one input. The theorem is limited to the following integer ranges. Its thresholds are sufficient conditions.

| Rows | Excess budget |
|---:|---:|
| $n=5$ | $b\ge9593$ |
| $n=6$ | $b\ge192$ |
| $n=7$ | $b\ge19$ |
| $n\ge8$ | $b\ge6$ |

Write $N=n-1$ for the number of comparisons. For nonnegative integers put
$$
 g(s)=\frac{2s}{s+1},\qquad
 \delta_r=g(r+1)-g(r)=\frac{2}{(r+1)(r+2)},\qquad
 G_N(Nr+h)=N g(r)+h\delta_r\quad(0\le h<N).
$$
The maximum of $\sum_i g(t_i)$ over $N$ nonnegative integers with $\sum_i t_i\le k$ equals $G_N(k)$. Every increment is positive and the increments strictly decrease. Transferring one unit from a largest entry to a smallest one improves the sum whenever they differ by at least two. We call an allocation **balanced** if it has $h$ entries $r+1$ and $N-h$ entries $r$, where $k=Nr+h$.

**Theorem.** Throughout the table,
$$
 \boxed{C_{n,n+b}=(n^2+F_{n,b})/4.}
$$
For odd $n$ the increment is
$$
 \boxed{F_{n,b}=G_N\!\left(\left\lfloor(b-1)/2\right\rfloor\right).}
$$
For even $n$ set $k=\lfloor b/2\rfloor=Nr+h$, $0\le h<N$, and $L=G_N(k)$. The increment is $L$ if $k$ is even or if
$$
 b\ \text{is odd}\quad\text{and}\quad \min(h,N-1-h)>r(r+2).
 \tag{1}
$$
In all other cases $k$ is odd and
$$
 \boxed{F_{n,b}=L-\frac{\eta^2}{L+\kappa}.}
 \tag{2}
$$

| Condition | $\eta$ | $\kappa$ |
|:---|:---:|:---:|
| $h=0$ | $2/(r+1)$ | $2(r-1)$ |
| $h>0$ and $r$ odd | $\delta_r$ | $2(r+1)^2/(r+2)$ |
| $r$ even and $\min(h-1,N-h)\ge r$ | $\delta_r$ | $2r$ |
| $r$ even and $\min(h-1,N-h)<r$ | $\delta_r$ | $2r^2/(r+1)$ |

In the last two rows $h>0$ follows from the parity of $k$. In particular the sparse case $r=0$ gives $L=k$ and a loss $1/k$ when $k$ is odd and $b$ is even. The stated ranges have $k\ge3$. All values are attained by positive rational masses at distinct integer positions. Requiring exactly $n+b$ atoms gives the same values.

### 1.1. Logical dependencies

Section 2 proves the lower bounds without assuming any structure of a maximizer. Section 3 solves the finite integer choice needed for the even constructions, independently of the upper bound. Only then do we invoke [S, §1, structural theorem] for existence, one descent, goodness of every positive atom and a principal atom in every row. The structural theorem has its own independent lower bounds in [S, §2]. In particular, its proof requires no evaluation of the central optimum here. We use the physical variation from [S, §3.3] and include its short proof.

The formulas agree with [G, (G2), (G4)–(G7)] on the common domain. We use its convention for the two central levels and give the details of the comparison anew. No conclusion of [G] that assumes a larger dimension is being applied to a smaller one. The upper-bound calculations below use a relaxation. They do not require the unrestricted physical realization of its points.

### 1.2. Physical words

Order the labelled atoms by position, resolving ties in increasing label order. Replacing these ranks by distinct increasing integers preserves $E$ and $T$. Indeed $E$ sums the products for inverted pairs of consecutive labels. A closed-cut selection is a subsequence with nondecreasing labels. Conversely put each internal cut at the greatest selected position among labels up to that index, or $-\infty$ if there is none. This retains the selected subsequence, also when some labels are skipped. Thus $T$ is the maximum weight of such a subsequence. In particular $E=0$ implies $R=0$. Subdividing a letter consecutively into positive parts at new distinct ranks preserves both statistics. An ordered subsequence using one part can keep them all, and the incident products add.

## 2. Independent physical lower bounds

### 2.1. A two-label block

In a word of increasing main labels, a contact on comparison $i$ of count $t_i>0$ and width $d_i>0$ deducts $d_i$ from each main allocation and inserts between the two main letters the block
$$
 \big((i+1)_{d_i/t_i},\,i_{d_i/t_i}\big)^{t_i}.
$$
Subscripts give masses. For a zero count we set the width to zero and insert nothing. At least one member of each displayed pair must be lost. Keeping one label throughout the block attains loss $d_i$. There are $t_i(t_i+1)/2$ inverted products, with total $d_i^2/g(t_i)$. The adjacent blocks are ordered relative to each other, even when they share a label. Thus within one component the losses and the costs add.

We use two words $H$ on the smaller labels and $L_{\rm w}$ on the larger labels. Place $L_{\rm w}$ first in physical order, followed by $H$. A nondecreasing subsequence meeting both is confined to their common label range. It weighs at most one when just one label is shared and at most two when two labels can be shared.

### 2.2. Odd row counts

Let $n=2m+1$, $s=m+1$, $K=\lfloor(b-1)/2\rfloor$. Balance the $K$ units over $N=2m$ contacts, splitting the larger counts as evenly as possible between the $m$ left and $m$ right positions. Set
$$
 A=\sum_{i<s}g(t_i),\qquad B=\sum_{i\ge s}g(t_i),\qquad
 c_*=\frac12+\frac{A-B}{2n},\qquad d_i=\frac{g(t_i)}n.
$$
Use $H$ on $1,\ldots,s$ with allocation $c_*$ at $s$, and $L_{\rm w}$ on $s,\ldots,n$ with allocation $1-c_*$ there. The other allocations are one. Insert the blocks of §2.1. We have $|A-B|\le1$. Each middle share is at least $(n-1)/(2n)\ge2/n$, and the adjacent width is strictly less than $2/n$. Every other main letter loses less than $4/n$. This proves strict positivity even at $n=5$.

The pure optima $m+c_*-A/n$ and $m+1-c_*-B/n$ coincide. The two cross-word products are $1-c_*$ and $c_*$. With $F=A+B=G_N(K)$ we get
$$
 T=\frac n2-\frac F{2n},\qquad E=1+\frac F{n^2},\qquad \mathcal F=F .
 \tag{3}
$$
The pure optimum exceeds one because $F<2N$. The word has $n+1+2K\le n+b$ letters.

### 2.3. Even row counts with matched central blocks

Let $n=2m$, $X=m$, $Y=m+1$. For any balanced allocation of $k$ let
$$
 A=\sum_{i<m}g(t_i),\qquad B=\sum_{i>m}g(t_i),\qquad
 t=t_m=p+q,\qquad L=A+B+g(t),
$$
where $p,q$ are nonnegative integers. Define
$$
 D_c=A-B+\frac{2(q-p)}{t+1},\qquad
 M_c=L+\frac{8pq}{t+1},\qquad w=D_c/M_c .
$$
On the left use $d_i=g(t_i)(1-w)/n$ and on the right $d_i=g(t_i)(1+w)/n$. Put $a=A(1-w)/n$, $c=B(1+w)/n$. The two central widths are
$$
 u=\frac{2p[1+(2q+1)w]}{n(t+1)},\qquad
 v=\frac{2q[1-(2p+1)w]}{n(t+1)} .
 \tag{4}
$$
Only choices for which the masses are positive at positive counts will be used. Omit any block of count zero. Put the ordinary left blocks in $H$ on rows $1,\ldots,m$ and the right blocks in $L_{\rm w}$ on rows $m+1,\ldots,n$. Finish $H$ with $p$ pairs $(Y_{u/p},X_{u/p})$ and start $L_{\rm w}$ with $q$ pairs $(Y_{v/q},X_{v/q})$. The two central main masses are $1-d_{m-1}-u-v$ and $1-d_{m+1}-u-v$. All other main masses are one less their incident widths.

The pure optima are $m-a-v$ and $m-c-u$. Substitution gives
$$
 n(a+v-c-u)=D_c-M_cw=0,\qquad
 n(a+v+c+u)=L-D_cw.
$$
The cross-word products sum to $v+(1-v)(1-u)+u=1+uv$. The remaining calculation is
$$
 \frac{a^2}{A}+\frac{c^2}{B}+\frac{u^2}{g(p)}+\frac{v^2}{g(q)}+uv
 =\frac{L-2D_c w+M_c w^2}{n^2}.
$$
Here and throughout, a zero denominator in a cost term forces the corresponding numerator variable to be zero and the term is omitted. We obtain (3) with $F=L-D_c^2/M_c$. Its pure optimum exceeds two since $n\ge6$ and $F<2(n-1)$. The atom count is $n+2k$.

### 2.4. An additional letter

For odd $b$, if $B>A+g(t)$, take $p=0$, $q=t$, $u=0$, $v=g(t)/n$ and all ordinary widths $g(t_i)/n$. Prepend one $X$ of mass
$$
 \xi=\frac{B-A-g(t)}{2n}>0
$$
to $L_{\rm w}$ before its central block, deducting this mass from the main $X$ of $H$. The construction includes $t=0$. This letter has no within-word inversion. The pure losses from $m$ are $A/n+v+\xi$ and $B/n-\xi$, both $L/(2n)$. The cross-word costs sum to $(v+\xi)+(1-v-\xi)=1$. The ordinary and central blocks contribute $L/n^2$, giving (3) with $F=L$ and at most $n+2k+1$ letters.

Indeed $\xi\le (m-1)/n$ and the main $X$ loses less than $4/n+\xi\le (m+3)/n\le1$ including both incident widths. The other main letters are positive as well. Reversing the two orders handles $A>B+g(t)$. The strict inequality is essential if the additional letter is to have positive mass.

## 3. The integer optimization for even row counts

This section concerns the witnesses alone. Later the central upper bound will have the same quadratic expression.

### 3.1. The possible left and right counts

Set $I=t-r\in\{0,1\}$. We require $h\ge I$. Let $x_0$ be the number of large ordinary counts on the left. Since each side has $m-1$ positions,
$$
 \max(0,h-I-m+1)\le x_0\le\min(m-1,h-I).
$$
Thus $d_0=2x_0-h+I$ runs by twos from $-c_I$ to $c_I$, where
$$
 c_0=\min(h,N-1-h),\qquad c_1=\min(h-1,N-h).
$$
We have $A-B=d_0\delta_r$ and
$$
 \frac{D_c}{\delta_r}=d_0+(q-p)(r+2-I).
 \tag{5}
$$
This integer has the parity of $k$. In fact $q-p\equiv r+I\pmod2$ and $N$ is odd. For $I=0,1$ the two values of $g(t)/\delta_r$ are $r(r+2)$ and $(r+1)^2$, respectively. Since $c_1\le c_0+1$, the strict inequality for $I=1$ implies the one for $I=0$. Thus (1) is precisely the condition for the construction of §2.4 to be possible among balanced allocations. Equality in its width test would give mass zero.

### 3.2. Minimizing the ordinary loss

For even $k$, $r$ and $h$ have the same parity. Use $I=0$ for even $r$ and $I=1$ for odd $r$. Both $t$ and $h-I$ are even. We may set $p=q$ and $d_0=0$. This gives $D_c=0$.

Suppose $k$ is odd. We minimize $D_c^2/M_c$ over all balanced allocations and splits. The extra denominator $8pq/(t+1)$ is largest at a nearest equal split.

1. For $h=0$ the count $t=r$ is odd and $d_0=0$. Taking $|q-p|=1$ both minimizes $|D_c|$ and maximizes $M_c$. This gives $|D_c|=2/(r+1)$ and $M_c-L=2(r-1)$.
2. For odd $r$ and $h>0$, $h$ is even. Take $I=1$, $p=q$ and $|d_0|=1$. The resulting $|D_c|=\delta_r$ is minimal by parity. The extra denominator $2(r+1)^2/(r+2)$ exceeds $2(r-1)$, the best at $I=0$.
3. For even $r$, $h$ is odd. At $I=0$ choose $p=q$, $|d_0|=1$ to get $|D_c|=\delta_r$ and extra denominator $\kappa_0=2r^2/(r+1)$. At $I=1$ the maximum extra denominator is $\kappa_1=2r$, reached at $|q-p|=1$. With $q-p=1$ the choice $d_0=-r$ is possible precisely if $c_1\ge r$. It gives $|D_c|=\delta_r$ and realizes the larger denominator.
4. If $r$ is even and $c_1<r$, then $r\ge2$, $c_1\le r-2$ and $|q-p|\ge1$ at $I=1$. Equation (5) forces $|D_c|\ge3\delta_r$. Since $\kappa_1-\kappa_0=2r/(r+1)<2$ and $L\ge3$, the ratio $(L+\kappa_1)/(L+\kappa_0)$ is less than nine. The choice at $I=0$ wins.

When $r=0$ the two extra denominators are both zero and the ordinary optimum can equally be taken at $t=0$. These comparisons prove exactly the four lines of (2) for the ordinary witnesses.

### 3.3. Positivity and the cost of changing the counts

For $r=0$ we may use $t=0$ and $|w|\le1/k\le1/3$. The widths are at most $(1+|w|)/n$. For $r\ge1$ each selected split satisfies
$$
 |D_c|\le 2/(r+1),\qquad
 (2t+1)|w|\le\frac{2(2r+3)}{(r+1)L}\le\frac5L<1 .
$$
Indeed $L\ge N\ge7$ for $n\ge8$, and for $n=6$ the range gives $r\ge19$, $L\ge5g(19)=19/2$. Thus positive counts have positive widths in (4). Their sum is
$$
 u+v=\frac{2[t+(p-q)w]}{n(t+1)}\le\frac{2(1+|w|)}n .
$$
Each ordinary width obeys the same bound. Since $|w|\le1/L$ in this dense range, $4(1+|w|)/n<1$ for both dimension ranges. All main masses are strictly positive. The arguments of §2 now prove every claimed lower bound, including attainment with rational masses. To fill the exact budget use the subdivision of §1.2.

Write $\varepsilon$ for $L$ minus the best increment just constructed. For $r=0$, $\varepsilon\le1/k<2/3$. For $r\ge1$ a choice with $t=r$, $|q-p|\le1$ and $|d_0|\le1$ with opposing signs gives $|D_c|\le2/(r+1)$ and $M_c\ge L+2(r-1)$. It obeys the same positivity bounds. Hence
$$
 \varepsilon\le\frac4{(r+1)^2(L+2(r-1))}
 <\frac4{(r+1)(r+2)(r+3)}=\delta_r-\delta_{r+1}.
 \tag{6}
$$
For the strict comparison substitute $L\ge 2Nr/(r+1)$. The sufficient inequality becomes $r^2+(2N-5)r-8>0$. It holds for $N\ge7,\ r\ge1$, and for $N=5,\ r\ge19$.

The loss in capacity from using fewer than $k$ units is at least $\delta_r$ in the dense case. With exactly $k$ units and an unbalanced allocation the last improving transfer into balance gives a gain of at least $\delta_r-\delta_{r+1}$. Its output pair is $(r,r)$, $(r,r+1)$ or $(r+1,r+1)$ up to order. The three gains are $\delta_{r-1}-\delta_r$, $\delta_{r-1}-\delta_{r+1}$ and $\delta_r-\delta_{r+1}$. In the sparse case a missing unit loses at least one, and merging two unit entries loses $2-g(2)=2/3$ at the last step in reverse. Consequently any upper estimate by the capacity of a particular allocation that is competitive with the witnesses must use all $k$ units and be balanced. This observation will also apply when a boundary operation discards a unit.

## 4. From the structural theorem to the central inequalities

### 4.1. Two levels and a boundary

Fix a physical maximizer. We now use [S]. Map its strictly ordered ranks into $(0,1)$. A path selects one positive atom in each row in row order. Its descent count is the number of decreases in the selected ranks. The minimum $J$ is one. Every atom lies on a minimum path. Write $f_i(x)$ for the minimum number of descents up to rank $x$ in row $i$, and use lifted height $f_i(x)+x$. The only levels $f_i$ are 0 and 1. Row 1 is entirely on 0 and row $n$ entirely on 1. The residual for a pair on consecutive rows is
$$
 \mathbf1_{\{x>y\}}+f_i(x)-f_{i+1}(y)
 =\mathbf1_{\{f_i(x)+x>f_{i+1}(y)+y\}} .
$$
For clarity, the prefix recursion ensures a nonnegative residual and a predecessor giving zero. In a row the prefix count is nonincreasing in rank and changes by at most one, so the heights have span less than one. The residual, the ceiling of the height difference, is therefore at most one. Summing the weighted identities telescopes to $E=1+e$, where $e$ is the sum of lifted inverted products. Neither virtual endpoint contributes.

A principal atom has no incident lifted inversion. Each row has one by [S]. Every principal lies above all predecessors and below all successors in lifted order. In a row the participants against the preceding row lie below its principal letters, and the participants against the following row lie above them. Thus the two sets are disjoint. The portions between consecutive principal blocks consist solely of letters of those two rows. All other comparisons are separated by an intervening principal. This also shows why choices on neighboring comparison blocks can be concatenated.

Choose $1\le j<n$ with a level-zero principal in row $X=j$ and a level-one principal in row $Y=j+1$. Such a boundary exists by the ordering of the principal blocks and the two end levels. A row whose principals occur on both levels allows two choices. Every row before $X$ is on level zero, and every row after $Y$ is on level one. Call level zero $H$ and level one $L_{\rm w}$, in keeping with the physical witnesses. For a general maximizer these are subsequences, with no assumption that either is a contiguous physical word. Within either level physical and lifted order agree.

Reversing rank order and replacing each label $i$ by $n+1-i$ preserves the two physical statistics. The new prefix count equals the old minimum suffix count, which is $1-f_i(x)$ by goodness. The two levels are exchanged and lifted order reverses. We may thus reflect a chosen boundary, sending $j$ to $n-j$.

### 4.2. A comparison with participant counts

On a single two-label comparison use $\delta$ for the minimum deletion to obtain ordered labels, $P$ for inverted products, and $s$ for the smaller number of participating letters on the two sides. If $s=0$ both quantities are zero. Otherwise read the participating left-row letters from the right, or the participating right-row letters from the left, choosing the smaller list. If its masses are $a_i$ and $A_i=\sum_{l\le i}a_l$, put
$$
 z_i=\min(a_i,(\delta-A_{i-1})_+).
$$
Discarding the entire list works, so $\sum z_i=\delta$. A cut retaining the current letter and deleting the preceding part of this list shows that its inverted neighbors have mass at least $\delta-A_{i-1}$. Consequently
$$
 P\ge\sum_i z_i\left(\delta-\sum_{l<i}z_l\right)
 =\tfrac12\left(\delta^2+\sum_i z_i^2\right)
 \ge\delta^2/g(s).
$$
The argument permits unequal or zero total masses. Only the participating letters need be trimmed.

### 4.3. The two retained masses and the charge to the budget

Let $x$ be the mass of $X$ on $L_{\rm w}$, $y$ the mass of $Y$ on $H$. In the central comparison restricted to $H$ use smaller participant count $p$ and deletion $u$. On $L_{\rm w}$ use $q$ and $v$. We have $y\ge u$, $x\ge v$. For each ordinary comparison $i\ne j$ let $t_i,d_i$ be its smaller participant count and deletion. All its participants lie on its own level. For example, a low $X$ cannot be below a predecessor in lifted order. Put
$$
 \begin{gathered}
 t=t_j=p+q,\qquad
 A=\sum_{i<j}g(t_i),\quad B=\sum_{i>j}g(t_i),\quad
 a=\sum_{i<j}d_i,\quad c=\sum_{i>j}d_i,\\
 \Delta=j-n/2,\qquad z=n/2-T,\qquad \xi=x-v-y+u .
 \end{gathered}
$$
The count $t$ is the sum of two within-level counts. The smaller participant count of the entire lifted central edge can differ from $t$.

The two separately attainable retention masses are $j-x+y-a-u$ and $n-j+x-y-c-v$. Each is at most $T$. Only a low $X$ and high $Y$ contribute to cross-level residual products, giving $xy$. Applying §4.2 and Cauchy–Schwarz on the ordinary sides yields
$$
 \boxed{a+v+\xi\ge z+\Delta,\qquad c+u-\xi\ge z-\Delta.}
 \tag{C1}
$$
$$
 \boxed{e\ge a^2/A+c^2/B+u^2/g(p)+v^2/g(q)+xy.}
 \tag{C2}
$$
These hold for either sign of $\xi$. For the next count reflect if necessary to have $\xi\ge0$. Reflection interchanges $a,c$, $u,v$, $p,q$, $x,y$ and negates $\Delta,\xi$. Let $\sigma=1$ if there are more than $q$ low $X$ letters, and $\sigma=0$ otherwise. Reserve the designated high principal of $X$, the designated low principal of $Y$ and a principal in each other row. In addition to the ordinary participants, count at least $p$ high $X$ participants, $p$ high $Y$ letters, $q$ low $Y$ participants and $q+\sigma$ low $X$ letters. None doubles an ordinary participant or a reserved letter. Hence
$$
 \boxed{2\sum_{i=1}^N t_i+\sigma\le b,\qquad
 x\ge v+\xi,\quad y\ge u,\quad xy\ge u(v+\xi).}
 \tag{C3}
$$
The last three statements use $x-v-\xi=y-u\ge0$. If $\sigma=0$ and $q=0$, then $x=v=\xi=0$.

### 4.4. The capacity bound

Even without choosing the sign of $\xi$ we have $xy\ge uv$ and
$$
 \frac{u^2}{g(p)}+\frac{v^2}{g(q)}+uv
 =\frac{(u+v)^2}{2}+\frac12\left(\frac{u^2}p+\frac{v^2}q\right)
 \ge\frac{(u+v)^2}{g(t)} .
$$
Delete zero coordinates according to the convention in §2.3. With $S=A+B+g(t)$ and $Z=2R/E$ we obtain
$$
 \boxed{2z\le a+c+u+v\le\sqrt{S e},\qquad
 \mathcal F\le S-(n-Z)^2\le S\le G_N(\lfloor b/2\rfloor).}
 \tag{C4}
$$
Indeed $2R=n+2z$, and
$4R^2/E=2Z(2R)-Z^2(1+e)$ with $2Z\sqrt{Se}-Z^2e\le S$.
For $S=0$ the same estimate applies. For even $n$ the independent lower bounds and §3.3 now force the allocation at any chosen boundary of a physical maximizer to be full and balanced.

## 5. The central relaxation

The estimates below treat a fixed boundary and fixed counts. In applying them we can consider allocations separately. The number of choices is finite at a fixed budget. All upper bounds in this section use the ordinary capacities $A,B$ for the chosen boundary. Thus the general definition of $M_c$ below uses $S$ in place of the balanced capacity $L$.

### 5.1. The weighted bound at zero shift

In $u,v$ the quadratic form $u^2/g(p)+v^2/g(q)+uv$ has matrix $Q$ with diagonal $1/g(p),1/g(q)$ and off-diagonal $1/2$. On the active coordinates it is positive definite and its inverse is
$$
 Q^{-1}=2\left[
 \begin{pmatrix}p&0\\0&q\end{pmatrix}
 -\frac1{t+1}\begin{pmatrix}p^2&pq\\pq&q^2\end{pmatrix}\right].
$$
If $p=0$ or $q=0$, delete the corresponding coordinate on both sides. For $t=0$ the form is empty.

For $\xi=0$ multiply the two bounds in (C1) by $1-w$ and $1+w$, respectively, for $-1\le w\le1$. We get
$$
 2R\le n+2\Delta w+(1-w)a+(1+w)c+(1+w)u+(1-w)v .
$$
Cauchy–Schwarz with the constant coordinate of cost one and the form in (C2) gives, writing $D_c=A-B+2(q-p)/(t+1)$ and $M_c=S+8pq/(t+1)$,
$$
 \boxed{\mathcal F\le S-2(D_c-2n\Delta)w+(M_c+4\Delta^2)w^2 .}
 \tag{C5}
$$
The central contribution before collecting coefficients is $(1+w,1-w)Q^{-1}(1+w,1-w)^{\mathsf T}$. At either endpoint of the weight interval one of the inequalities simply has coefficient zero.

For $d=|D_c-2n\Delta|$, $M=M_c+4\Delta^2$, the loss to subtract from $S$ is
$$
 \mathscr L(d,M)=
 \begin{cases}
 d^2/M & 0\le d\le M,\ M>0,\\
 2d-M & d>M,\\
 0 & d=M=0 .
 \end{cases}
$$
The minimizing weight has the sign of $D_c-2n\Delta$ and magnitude $\min(1,d/M)$ for $M>0$. At $\Delta=0$, $|D_c|\le S\le M_c$, so no clipping is needed. For $\xi>0$ the right side of the linear estimate for $2R$ has the additional term $-2w\xi$. Thus (C5) still holds for each $w\ge0$ in the allowed interval.

### 5.2. Truncating the low comparison

Use $\xi\ge0$. With a spare letter, $\sigma=1$, keep the bound $v^2/g(q)$ for the low comparison. When $\sigma=0$ and $q>0$, all $q$ low $X$ letters participate. List their masses in increasing lifted order as $a_i'$, with cumulative sums $J_i'$ starting at $J_0'=0$. Write $B_i$ for the mass of low $Y$ before the $i$-th such letter. A cut just after it gives $v\le x-J_i'+B_i$. With $\zeta=x-v\ge\xi$, define
$$
 l_i=(J_i'-\zeta)_+-(J_{i-1}'-\zeta)_+ .
$$
These lengths sum to $v$, satisfy $0\le l_i\le a_i'$ and give $B_i\ge\sum_{k\le i}l_k$. If $l_1>0$, the first letter has $a_1'-l_1=\zeta$. If $l_1=0$, the term $\xi l_1$ vanishes. Hence the low cost is at least
$$
 \begin{aligned}
 \Psi_q(v,\xi)
 &=\frac{v^2}{2}+
 \min_{\substack{l_i\ge0\\\sum_i l_i=v}}
 \left(\frac12\sum_i l_i^2+\xi l_1\right)\\
 &=\boxed{\begin{cases}
 v^2/g(q-1) & v\le(q-1)\xi,\\
 (v+\xi)^2/g(q)-\xi(v+\xi) & v\ge(q-1)\xi .
 \end{cases}}
 \end{aligned}
 \tag{C6}
$$
For $q>1$ the remaining $q-1$ lengths are equal at a minimum with $l_1$ fixed, and $l_1=(v-(q-1)\xi)_+/q$. For $q=1$ the only length is $v$. The common endpoint is then $v=0$ with zero cost in both formulas. In all cases $\Psi_q\ge v^2/g(q)$.

In the first branch we may use a spare letter and replace $q$ by $q-1$ while keeping $v,\xi$. This means that the same inequalities hold with the smaller count and $\sigma=1$. The new charge is smaller by one atom. The point $v=(q-1)\xi$ belongs to both descriptions and can always be treated by the smaller count. Explicitly the first branch has a block starting with $X_\xi$ followed by $q-1$ equal pairs of total width $v$ per side. In the second branch let $d=(v+\xi)/q$. Use $Y_{d-\xi},X_d$ followed by $q-1$ pairs $Y_d,X_d$. Each cut after a complete pair costs $v$, a cut at the beginning costs $v+\xi$, and crossing just a $Y$ cannot improve the cut. Its cost is the second expression. At equality $d-\xi=0$ omit this zero letter. These local descriptions illustrate the two costs. Our upper bound uses the inequalities even when a collection of such blocks has no physical realization.

### 5.3. Homogenization and boundary rules

For any physical input with $E>0$,
$$
 4R^2/E=\max_{\lambda\ge0}\big(2\lambda(2R)-\lambda^2 E\big).
$$
The maximizing multiplier is $Z$. Multiply $a,c,u,v,\xi$ by $\lambda$ and reuse the same letters for the scaled variables in (7) and its stationary tests. In the physical boundary argument of §7 the variables again denote the unscaled masses. Put
$$
 \begin{aligned}
 l&=a+v+\xi-\Delta\lambda,\qquad
 r'=c+u-\xi+\Delta\lambda,\\
 Q_*&=a^2/A+c^2/B+u^2/g(p)+P_L+u(v+\xi),\\
 \Phi&=2n\lambda+4\min(l,r')-\lambda^2-Q_*-n^2 .
 \end{aligned}
 \tag{7}
$$
Take $\lambda,a,c,u,v,\xi\ge0$, with the zero-capacity restrictions. With a spare, $P_L=v^2/g(q)$. Without a spare use (C6) for $q>0$, and for $q=0$ impose $v=\xi=0$, $P_L=0$. By (C1)–(C3) and (C6), the maximum of $\Phi$ bounds the physical increment from above. Only these inequalities and nonnegativity are used. In particular, we impose no constraints on the remaining row masses in this relaxation.

The closed regions include $\lambda=0$. We have
$$
 4\min(l,r')\le2(a+c+u+v),\qquad
 Q_*\ge a^2/A+c^2/B+u^2/g(p)+v^2/g(q)+uv.
$$
Completing squares, or using $(a+c+u+v)^2\le S Q_*$, gives $\Phi\le S-(n-\lambda)^2$. For $S=0$ all four widths are zero. Thus at $\lambda=0$ the value is at most $S-n^2<0$. Positive levels of interest are attained away from that face.

Every nonempty superlevel set at a fixed finite value is bounded. The negative squares control $\lambda$ and all active widths against the linear terms. With those bounded, $\min(l,r')\le c+u-\xi+\Delta\lambda$ also bounds $\xi$ from above. The regions are closed and the two formulas at the junction agree. The maximum on each nonempty closed region therefore exists. When a shared face is assigned to the smaller count, we first take the maximum on the closure and then use that assignment. Formula (C5) applies in this relaxation at $\xi=0$, and at $\xi\ge0$ for $w\ge0$. Indeed replace $4\min(l,r')$ by $2(1-w)l+2(1+w)r'$ and complete the same squares, including the one in $\lambda$.

We will use this optimization only when a competitive point must employ all $k=\lfloor b/2\rfloor$ units. An ordinary side with positive capacity and zero total width can then be removed from the count, contradicting competitiveness. A positive $p$ with $u=0$ can likewise be dropped. With a spare, a positive $q$ with $v=0$ can be dropped. Without a spare, $v=0$ belongs to the smaller-count branch if $q>0$. These reductions preserve the values in (7), or improve the cost bound, with the newly available count convention. The same argument disposes of the common boundary of (C6). A side whose capacity was zero to start with just has its variable fixed at zero. It causes no loss of count. In particular neither $A=0$ nor $B=0$ by itself rules out a stationary point.

### 5.4. A positive shift without a spare

Suppose $\sigma=0$, $\xi>0$ and we are outside the smaller-count branch. Then $q>0$, $v>(q-1)\xi$. Put $w=v+\xi$ in this subsection only. This $w$ is a scaled mass, distinct from the weight in (C5). We have $w>q\xi$. At fixed $w$, the part of the cost involving the two central comparisons is
$$
 u^2/g(p)+w^2/g(q)+(u-\xi)w .
$$
Decrease $u$ and $\xi$ by the same amount, increasing $v$ to keep $w$ fixed. Both arguments of the minimum in (7) stay fixed, $w>q\xi$ is preserved and the cost strictly decreases if $u>0$ and the step is positive. **This variation is in the relaxed region obtained from (C1), (C2) and (C6).** It makes no assertion about moving masses on a physical support. A competitive maximum in this part of the region therefore has $u=0$, $p=0$, $q=t>0$.

At fixed $w$ the two arguments are $a+w-\Delta\lambda$ and $c-\xi+\Delta\lambda$. In the first active piece the slope in $\xi$ is $w$, and in the second it is $w-4$. With only one constraint active the objective is affine there. A nonzero slope excludes an interior maximum. A flat piece can be followed to equality of the two arguments or to a boundary with no decrease. Thus it suffices to consider the equal-retention face
$$
 \xi=c-a-w+2\Delta\lambda,\qquad 0<\xi<w/t.
$$
Substitution in (7) gives
$$
 2(n-2\Delta+\Delta w)\lambda-\lambda^2+
 (4-w)a-a^2/A+w c-c^2/B+4w-(1+1/g(t))w^2-n^2 .
$$
In the relative interior, completing the squares forces
$$
 \lambda=n-2\Delta+\Delta w,\qquad
 a=A(2-w/2),\qquad c=B w/2.
$$
These formulas include an absent ordinary side, since its variable is identically zero. After the squares have been maximized, the remaining function of $w$ is
$$
 (n-2\Delta)^2+4A-n^2+2H_0 w-C_0 w^2,\qquad
 C_0=1+\frac1{g(t)}-\Delta^2-\frac{A+B}{4},\quad
 H_0=(n-2\Delta)\Delta+2-A.
$$
For $C_0<0$ strict convexity is asserted **only along this one-variable curve on the equal-retention face after completion of squares**. It excludes a relative interior maximum there. The argument uses the openness of the remaining strict inequalities along the curve. If $C_0=0\ne H_0$ the function has nonzero slope. If $C_0=H_0=0$ follow the flat curve to the boundary. The superlevel bound prevents escape to infinity, and the formulas extend continuously until a width, $\lambda$, $\xi$ or $w/t-\xi$ reaches zero.

In the remaining case $C_0>0$ stationarity gives $C_0w=H_0$. Substitution in the face equation gives $\xi=(2+1/t)w-4$. Thus the necessary interior test is
$$
 \boxed{\begin{gathered}
 C_0>0,\qquad C_0w=H_0,\qquad \frac{4t}{2t+1}<w<2,\\
 \Phi=(n-2\Delta)^2+4A+H_0w-n^2 .
 \end{gathered}}
 \tag{C7}
$$
A point retained by the test still needs a value comparison. The lower and upper endpoints of the open interval correspond to $\xi=0$ and $\xi=w/t$, respectively.

## 6. Odd dimensions by analytic exclusion

Let $n=2m+1$. When $b$ is odd, (C4) agrees with §2.2 and proves the result. Let $b=2k$ and put
$$
 K=k-1=Nr+h,\quad 0\le h<N,\qquad F_0=G_N(K).
$$
In this section the quotient $r$ is taken at $k-1$. Assume a physical value greater than $F_0$ at the maximum. Any competitive region of §5 then has $S>F_0$, uses all $k$ units and has $\sigma=0$. Losing one unit brings the upper bound down to $F_0$. In particular all reductions in §5.3 apply. We treat the zero-shift and positive-shift cases separately.

### 6.1. The restriction on individual counts

For each nonnegative integer $s$,
$$
 g(r)+(s-r)\delta_r-g(s)
 =\delta_r\frac{(s-r)(s-r-1)}{s+1}.
$$
Summing over the $N$ entries of total $k$ gives
$$
 0<S-F_0=\delta_r
 \left(1-\sum_i\frac{(t_i-r)(t_i-r-1)}{t_i+1}\right)\le\delta_r.
 \tag{8}
$$
Every summand is nonnegative. For a single entry,
$$
 \frac{(s-r)(s-r-1)}{s+1}<1
 \quad\Longleftrightarrow\quad (s-r-1)^2<r+2 .
$$
When $r=0$ the entries are $0,1,2$, with at most one 2 since each 2 costs $2/3$ in the sum. When $r\ge1$ we have
$$
 \frac{r+1}{2}\le s\le 2r+1,\qquad
 2-\frac4{r+3}\le g(s)\le 2-\frac1{r+1}.
 \tag{9}
$$
For the upper bound $s\ge2r+2$ would give a square at least $(r+1)^2\ge r+2$. For the lower one, $s<(r+1)/2$ gives $s\le r/2$ by integrality. For $r\ge2$ the square is at least $(r/2+1)^2\ge r+2$. For $r=1$ the value zero is excluded directly.

In the stated ranges, the sparse case has $m\ge4$. In fact for $n=7$ and $b$ even we have $k\ge10$, hence $r\ge1$. For $n=5$ and $b$ even we have $k\ge4797$ and $r\ge1199$.

### 6.2. Zero shift at a distant boundary

Here we can reflect to make $\Delta>0$, since zero shift is preserved. Write $d,M$ as in §5.1. We have $|D_c|\le S<2N$ and
$$
 M\le A+B+2t+4\Delta^2
$$
by $4pq\le t^2$. If $\Delta\ge3/2$, then
$$
 d>2n(\Delta-1)+2,\qquad
 \delta_r M\le 2N+4+4\Delta^2.
$$
For the second bound use $\delta_r\le1$ and $2t\delta_r\le4$ from (8)–(9). The square of $2n(\Delta-1)+2$ is greater than $2N+4+4\Delta^2$ for $n\ge5$. At $\Delta=3/2$ this is $(n+2)^2>2n+11$ and the difference increases thereafter. Hence $d^2>\delta_r M$ and $d>\delta_r$. If $d\le M$, (C5) loses more than $\delta_r$. If $d>M$, the clipped loss $2d-M>d$ does so as well. Both contradict (8).

### 6.3. Zero shift at the nearest boundary

We have $\Delta=1/2$, with $m$ ordinary counts on the left and $m-1$ on the right. In particular
$$
 n-D_c\ge 2m+1-A-g(t)+B,\qquad M\le A+B+2t+1.
 \tag{10}
$$
We show again that $d>\delta_r$ and $d^2>\delta_r M$.

For $r=0$ we have $A+g(t)\le m+1+1/3$, $A\le m+1/3$ and $t\le2$. Therefore
$$
 n-D_c\ge m-\tfrac13+B,\qquad M\le m+B+\tfrac{16}3.
$$
For $m\ge4$ and $B\ge0$, $(m+B-1/3)^2>m+B+16/3$. This gives the claim.

For $r\ge1$ use (9) to get
$$
 n-D_c\ge 2m-3+\frac{m+1}{r+1}-\frac{4(m-1)}{r+3},
 \qquad M\le4m+4r+1 .
 \tag{11}
$$
For $m=3$ the first lower bound is $3-4(r-1)/((r+1)(r+3))\ge5/2$, since $(r+1)(r+3)-8(r-1)=(r-2)^2+7$. Each unit increase in $m$ adds at least one. Thus for $m\ge3$,
$$
 n-D_c\ge m-\tfrac12,\qquad
 \delta_r M\le\frac{2(4m+4r+1)}{(r+1)(r+2)}
 \le\frac{4m+5}{3}<(m-\tfrac12)^2 .
$$
The middle bound uses monotone decrease from $r=1$, seen by comparing consecutive terms. The strict final inequality holds at $m=3$ and the gap increases. For $m=2$ and $r\ge1199$ the first lower bound in (11) is $1+3/(r+1)-4/(r+3)>1/2$. Now $\delta_r M\le2(4r+9)/((r+1)(r+2))<1/4$ and $\delta_r<1/2$. This proves the claim in every case. Both pieces of the clipped loss again contradict (8).

### 6.4. Positive shift

Having oriented the shift to be positive, we must allow either sign of $\Delta$. At $|\Delta|\ge3/2$ we have $C_0\le2-\Delta^2<0$, so §5.4 leaves no interior maximum. At $\Delta=-1/2$, $H_0=1-m-A<0$. At $\Delta=1/2$, (C7) requires $H_0<2C_0$, or equivalently
$$
 A-B>2m-1-2/t .
 \tag{12}
$$
Here $t\ge1$. If $r=0$, then $A\le m+1/3$ and $2m-1-2/t\ge2m-3>m+1/3$ for $m\ge4$. If $r\ge1$ and $m\ge4$, then $A<2m$ and $B\ge m-1$ by (9), whence $A-B<m+1\le2m-3$.

For $m=3$ the dense bound gives $A-B<4$, sufficient when $t\ge2$. If $t=1$ then $r=1$ by (9), $A\le9/2$ and $B\ge2$, so $A-B\le5/2<3$. Finally at $m=2$ we have $r\ge1199$. In particular $B\ge4/3$, $A<4$, $t\ge6$ and $A-B<8/3\le3-2/t$. This disposes of (12). No possible branch exceeds $F_0$, finishing the odd proof without a finite search.

## 7. Locating the even boundary

Suppose $n=2m$ and retain the notation $k=Nr+h$, $L=G_N(k)$. By (C4) and §3.3 the counts at the boundary under consideration are balanced. Choose a boundary whose $|j-m|$ is smallest among all admissible principal boundaries. For this section orient by position, independently of the sign of $\xi$. If the distance is positive we may suppose $\Delta=j-m\ge1$.

### 7.1. A physical conditional bound

Put $\rho=2E/R=4/Z$. Every residual conditional cost at an atom of the maximizer is at most $\rho$. Indeed moving mass $\epsilon>0$ from that atom to a principal of the same row lowers $E$ by exactly $\epsilon$ times the residual conditional cost. The difference of the physical and residual conditional costs is constant within the row by cancellation of the prefix terms. Alternatively the same lift remains valid for sufficiently small transfers on the positive support. The retention can increase by at most $\epsilon$ since each retained subsequence gains at most that amount. Maximality implies
$$
 (R-\epsilon)^2 E\le R^2(E-\epsilon\,d_i)
$$
for the residual conditional cost $d_i$, and division followed by the limit proves the bound.

If any high $Y$ exists, its residual cost includes every low $X$, giving $x\le\rho$. If there is no high $Y$ and $x>0$, take the first low $X$ in lifted order. A principal there would allow boundary $j-1$ since row $j-1$ has a high principal. That would be closer to $m$. Otherwise the letter must be inverted with an earlier low $Y$, since all predecessors of $X$ are high. That $Y$ is inverted with the entire low $X$ mass. Thus in all cases
$$
 x\le \rho .
 \tag{13}
$$

By (C4), $|n-Z|\le\sqrt{\varepsilon}$ for the witness deficit of §3.3. For $n\ge8$ we have $\varepsilon\le1/3$, hence $\rho\le4/(8-\sqrt{1/3})<11/20$. For $n=6$, (6) gives $\varepsilon\le 4/(20^2(19/2+36))$ and $\rho<17/25$.

### 7.2. A strict loss for a displaced boundary

The first part of (C1) gives $z\le a+x-\Delta$ because $v+\xi=x-y+u\le x$. Combine it with the sum of (C1) using $0\le s\le1$. This gives
$$
 2R\le n-2s(\Delta-x)+(1+s)a+(1-s)(c+u+v).
$$
Apply the quadratic cost estimate of (C4), with capacities $A$ and $L-A$ for the two groups. Since $0\le x\le\rho<1\le\Delta$, expansion yields
$$
 \mathcal F\le L-2s\{2n(\Delta-\rho)-(2A-L)\}
                   +s^2(L+4\Delta^2).
 \tag{14}
$$
Here $2A-L\le(2\Delta-1)g(r)+(m+\Delta-1)\delta_r$ since the number of left positions is $m+\Delta-1$.

For $m\ge4$ this last bound is at most $m\Delta$. At $r=0$ use $m+\Delta-1\le m\Delta$. For $r\ge1$ use $4\Delta-2+(m+\Delta-1)/3\le m\Delta$ for $1\le\Delta\le m-1$. The latter follows by checking the two endpoints in $\Delta$. For $m=3,\ r\ge19$ it is at most $4\Delta-2$, since $m+\Delta-1\le (2\Delta-1)(r+2)$.

Choose $s=1/(5\Delta)$. For $n\ge8$ the loss in (14) is at least
$$
 \frac25\{2n(1-11/20)-n/2\}-\frac{2n-2+4}{25}
 =\frac{2n-2}{25}\ge\frac{14}{25}.
$$
For six rows the loss is at least
$$
 \frac25\left(8-\frac{12(17/25)-2}{\Delta}\right)
 -\frac{10/\Delta^2+4}{25}\ge\frac{22}{125},
$$
with the weakest bound at $\Delta=1$. Both exceed the corresponding $\varepsilon$. This contradicts the independent witnesses, proving that a boundary $j=m$ exists. We now fix it and reflect if necessary to have $\xi\ge0$. This second reflection preserves $\Delta=0$.

## 8. Completing the even optimization

When the construction attains $L$, (C4) settles the problem. Henceforth $k$ is odd and (1) fails. The independent ordinary witness gives $F_{\rm ord}=L-\eta^2/(L+\kappa)$. Suppose that the maximum exceeds it. At a competitive maximum of (7) all units are used and balanced by (6) and the sparse comparison in §3.3. By (C5) at $\Delta=0$ a zero shift gives at most $F_{\rm ord}$, by the integer minimization of §3.2. A decrease in count, including the first branch of (C6), is also impossible. We must analyze $\xi>0$.

### 8.1. No spare

In the dense case $A\ge(m-1)g(r)>2$, since $m\ge4$ or $m=3$ and $r\ge19$. Thus $H_0=2-A<0$ excludes (C7). In the sparse case (C7) requires $t=1$ and $A+B=k-1$ even. Here $C_0=2-(A+B)/4$. For $A=0$ the strict interval $4/3<w<2$ requires $2<B<4$. For $A=1$ it requires $5<A+B<6$. Neither is possible. For $A>2$, $H_0<0$. For $A=2$ only the flat case $B=6$ could be stationary. In that case the completed value is $8$, below $9-1/9$ at $k=9$. This also follows from the general flat-boundary argument of §5.4.

### 8.2. A spare with $p=0$ or $q=0$

A spare at full count requires odd $b$. The failure of (1) gives $|A-B|\le g(t)$ for every balanced choice by §3.1. If $p=0$, then $D_c=A-B+g(t)\ge0$, so $w=D_c/M_c\in[0,1]$ in (C5) still gives the ordinary bound despite the positive shift. This includes $p=q=0$. If $p>0$ and $q=0$ we fix $v=0$ and omit its cost in what follows. This face will produce both of the remaining numerical candidates.

There is no sparse case left with a spare. Indeed $r=0$ and odd $k$ imply $1\le h=k\le N-2$ because $N-1$ is even, and (1) then holds for odd $b$.

### 8.3. A spare with $p>0$

Here $u>0$, and if $q>0$ then $v>0$, by the count argument. At fixed other variables the two slopes of (7) in $\xi$ are $4-u$ and $-4-u$. With just one constraint active a nonzero slope prevents an interior maximum, and a flat portion can be followed to a boundary or to equality. The relevant face has
$$
 \xi=\frac{c+u-a-v}{2}>0 .
$$
On that face (7) becomes
$$
 2n\lambda-\lambda^2-n^2+2(a+c+u+v)
 -a^2/A-c^2/B-u^2/g(p)-v^2/g(q)-u(c+u-a+v)/2 .
$$
Holding $u$ fixed, the interior choices after completing squares are
$$
 \lambda=n,\qquad a=A(1+u/4),\qquad
 c=B(1-u/4),\qquad v=g(q)(1-u/4).
$$
For zero capacities these equations simply give zero. Substitution leaves
$$
 A+B+g(q)+2H'u-C'u^2,\qquad
 C'=\frac1{g(p)}+\frac12-\frac{A+B+g(q)}{16},\qquad
 H'=1+\frac{A-B-g(q)}4 .
$$
Since $|A-B|\le g(t)$,
$$
 H'\ge\frac12\left(\frac1{t+1}+\frac1{q+1}\right)>0.
$$
Consequently stationarity requires $C'>0$. At $C'u=H'$ the equation for $\xi$ reduces to
$$
 \xi=\frac2{q+1}-\left(1+\frac1p+\frac1{2(q+1)}\right)u.
$$
Our last interior test is therefore
$$
 \boxed{\begin{gathered}
 C'u=H',\qquad
 0<u<U=\frac2{(q+1)(1+1/p)+1/2},\\
 \Phi=A+B+g(q)+H'u .
 \end{gathered}}
 \tag{C8}
$$
At $u=0$ the high count can be dropped. At $u=U$ the shift is zero. The test applies without dividing by $q$ at $q=0$.

Inserting the lower bound for $H'$ into $H'<C'U$ gives
$$
 \begin{aligned}
 A+B
 &<\frac{16}{g(p)}+8-g(q)
 -4\left(\frac1{t+1}+\frac1{q+1}\right)
   \left((q+1)(1+1/p)+1/2\right)\\
 &=10-\frac{4q+2}{t+1}<10.
 \end{aligned}
 \tag{15}
$$
This necessary condition has no upper cutoff on $r$ in dimension six, so that dimension needs a separate argument.

### 8.4. All six-row counts

For $n=6$, $b\ge192$, we have $r\ge19$ and two ordinary positions per side. Thus
$$
 A+B\ge4g(19)=38/5,\qquad |A-B|\le2\delta_{19}=1/105,
 \qquad C'\le21/40+1/(2p).
$$
With $s=1/p\in(0,1]$, bound $C'U$ by
$$
 \frac{21/20+s}{(q+1)(1+s)+1/2}.
$$
At $q=0$ this is at most $41/50$. For $q\ge1$ replace $q$ by 1 in the denominator and obtain at most $41/90$. Both resulting functions increase in $s$, so the maxima occur at $s=1$. On the other hand $H'\ge419/420$ at $q=0$, and $H'\ge209/420$ at $q\ge1$. Both comparisons contradict $H'<C'U$. These bounds cover every $r\ge19$, including arbitrarily large $p$ or $q$.

### 8.5. The two remaining candidates

For $n\ge12$, $A+B\ge(n-2)g(1)\ge10$. For $n=10$, $r\ge2$ gives $A+B\ge8g(2)>10$. For $n=8$, $r\ge5$ gives $A+B\ge6g(5)=10$. By (15) the only ranges left are $n=8$, $1\le r\le4$ and $n=10$, $r=1$.

The finite proof uses exact rational operations. For each $r$ take $0\le h<N$ with $k=Nr+h$ odd and $c_0\le r(r+2)$. The budget with a spare is $2k+1$. Enumerate each $I,x_0$ in §3.1 and $0\le p\le r+I$ once, taking $q=r+I-p$. Multiplicities of arrangements within a side are irrelevant since all constraints in the test depend only on these counts. Do not discard $q=0$. The counts below are before the stationary test and include choices failing (15).

| $n$ | $r$ | $p=0$ | $p>0$ | $0<H'<C'U$ with $p>0$ |
|---:|---:|---:|---:|---:|
| 8 | 1 | 16 | 24 | 2 |
| 8 | 2 | 15 | 37 | 0 |
| 8 | 3 | 16 | 56 | 0 |
| 8 | 4 | 15 | 67 | 0 |
| 10 | 1 | 16 | 24 | 0 |

Both surviving choices have $n=8$, $x_0=q=0$, $A=3$.

| $k$ | $I$ | $B$ | $p$ | $H'$ | $C'$ | $u$ | $\xi$ | $\Phi$ | $F_{\rm ord}$ | $F_{\rm ord}-\Phi$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 9 | 0 | $11/3$ | 1 | $5/6$ | $13/12$ | $10/13$ | $1/13$ | $95/13$ | $712/93$ | $421/1209$ |
| 11 | 1 | $4$ | 2 | $3/4$ | $13/16$ | $12/13$ | $2/13$ | $100/13$ | $824/99$ | $812/1287$ |

For reproducibility the following is a complete finite check. It also recomputes the ordinary comparison by minimizing the loss over all the same count choices, without using the four-line formula.

~~~python
from fractions import Fraction as Q

def g(i):
    return Q(2*i, i+1)

def candidates(n, r, h):
    m = n//2
    for I in range(min(1, h)+1):
        t = r+I
        for x in range(max(0, h-I-m+1), min(m-1, h-I)+1):
            y = h-I-x
            A = x*g(r+1)+(m-1-x)*g(r)
            B = y*g(r+1)+(m-1-y)*g(r)
            for p in range(t+1):
                yield I, x, A, B, p, t-p

def ordinary(L, data):
    def value(row):
        I, x, A, B, p, q = row
        D = A-B+Q(2*(q-p), p+q+1)
        M = L+Q(8*p*q, p+q+1)
        return L-D*D/M
    return max(map(value, data))

counts = []
hits = []
for n, last in [(8, 4), (10, 1)]:
    N = n-1
    for r in range(1, last+1):
        zero = pos = hit = 0
        for h in range(N):
            k = N*r+h
            if k%2 == 0 or min(h, N-1-h) > r*(r+2):
                continue
            L = (N-h)*g(r)+h*g(r+1)
            data = list(candidates(n, r, h))
            base = ordinary(L, data)
            for I, x, A, B, p, q in data:
                assert A+B+g(p+q) == L and abs(A-B) <= g(p+q)
                if p == 0:
                    zero += 1
                    assert A-B+g(q) >= 0
                    continue
                pos += 1
                C = 1/g(p)+Q(1, 2)-(A+B+g(q))/16
                H = 1+(A-B-g(q))/4
                U = 2/((q+1)*(1+Q(1, p))+Q(1, 2))
                assert H > 0
                if H < C*U:
                    hit += 1
                    u = H/C
                    a, c, v = A*(1+u/4), B*(1-u/4), g(q)*(1-u/4)
                    xi = (c+u-a-v)/2
                    F = A+B+g(q)+H*u
                    assert xi > 0 and a+v+xi == c+u-xi
                    energy = a*a/A+c*c/B+u*u/g(p)+u*(v+xi)
                    if q:
                        energy += v*v/g(q)
                    assert 4*(a+v+xi)-energy == F < base
                    hits.append((n, k, I, x, p, q, F, base))
        counts.append((n, r, zero, pos, hit))

assert counts == [(8, 1, 16, 24, 2), (8, 2, 15, 37, 0),
                  (8, 3, 16, 56, 0), (8, 4, 15, 67, 0),
                  (10, 1, 16, 24, 0)]
assert hits == [(8, 9, 0, 0, 1, 0, Q(95, 13), Q(712, 93)),
                (8, 11, 1, 0, 2, 0, Q(100, 13), Q(824, 99))]
~~~

Each possible interior value is strictly below a physical lower bound. Sections 5 and 8 exhaust the boundary and interior possibilities. The contradiction proves the even formula. Together with §6 and the direct constructions this completes the theorem.

## 9. Boundary checks and numerical evidence

### 9.1. Why a missing ordinary side cannot be discarded

Consider only the local test with $n=5$, $b=6$. This lies outside the five-row range of the theorem. Take $j=3$, $A=2$, $B=0$, $p=0$, $q=1$, $\Delta=1/2$. In (C7) we have $C_0=5/4$, $H_0=2$, $w=8/5$, $\xi=4/5$, $\lambda=24/5$ and $a=12/5$ in scaled variables. The value is $\Phi=11/5>G_4(2)=2$. A physical witness, with all subscripts divided by 12, is
$$
 4_2\ 3_4\ 4_{10}\ 5_{12}\quad
 1_9\ 2_3\ 1_3\ 2_6\ 3_3\ 2_3\ 3_5 .
$$
The pure retentions are both $13/6$, and a subsequence using both parts weighs at most two. The cost is $1+1/8+1/18=85/72$. Thus $\mathcal F=11/5$ actually occurs. This example checks the $B=0$ face and the need for a dimension and budget restriction. We make no optimality assertion for that budget here.

### 9.2. Why the choice of principal boundary matters

Take eight rows and the physical word
$$
 5_{3/4}\ 6_1\ 7_1\ 8_1\quad
 1_{1/6}\ 1_{1/6}\ 1_{1/6}\ 1_{1/6}\ 1_{1/6}\ 1_{1/6}\
 2_1\ 3_1\ 4_1\ 5_{1/4}.
$$
Here $J=1$, every atom is good and every lifted letter is principal. A path choosing the first $5$ descends at the preceding edge, and a path choosing the last $5$ descends at the following edge. Both boundaries $j=4,5$ are possible. We have $E=1$, $T=17/4$ and $\rho=8/15$. At $j=5$ the low mass of row 5 is $x=3/4>\rho$. At $j=4$ the low mass of row 4 is zero. Even the conditional bound on all residual degrees holds, since they vanish. This word is not asserted to be a maximizer. It shows that the structural and degree conditions alone do not imply (13) for an arbitrary choice of boundary.

### 9.3. An additional-letter example

For $n=10$, $b=27$, $k=13$ use $r=1$, $h=4$, $t=1$, $A=4$, $B=16/3$. Section 2.4 gives $v=1/10$ and $\xi=1/60$. The full increment is $31/3$, hence $C_{10,37}=331/12$. It is the strict inequality $B-A>g(1)$ that supplies the positive extra mass.

### 9.4. Checks separate from the proof

The bounded enumeration in §8.5 forms part of the proof and its full code is included there. The following additional tests use integer or rational operations. They check the formulas on finite samples. The analytical estimates cover the infinite ranges.

* **Physical witnesses.** The tests used 24 consecutive budgets starting at 9593 for five rows, 80 starting at 192 for six, 80 starting at 19 for seven and 96 starting at 6 for each dimension 8 through 24. All 1,816 words passed positive-mass, row-sum, budget and exact $(T,E,\mathcal F)$ checks. In the odd construction the left side received the floor of half the larger counts. At even $k$ the two differences were zero. For odd $k$ the ordinary choices in order of the four cases were $q-p=1$ with $h=0$, $p=q$ with $d_0=-1$, $q-p=1$ with $d_0=-r$, and $p=q$ with $d_0=-1$. The additional-letter construction was used for odd $k$ satisfying (1), taking $I=0$ and the smallest feasible $x_0$. Larger counts came first within a side. Of the 1,816 words, 872 were odd-dimensional, 472 used even $k$ in even dimension, 91 used the additional letter and the four ordinary odd-$k$ cases accounted for 42, 154, 129 and 56.
* **Direct evaluation.** In a left-to-right scan of the word, keep the cumulative masses $M_i$ and the best subsequence weights $B_i$ ending at each label, initially zero. At a letter of label $i$ and mass $a$, add $a M_{i+1}$ to the cost if $i<n$, increase $M_i$ by $a$, and replace $B_i$ by $a+\max_{l\le i} B_l$ using the old weights. The final maximum is $T$. This computation also checks both controls in §§9.1–9.2 independently of the stationary formulas.
* **Integer optimization.** For $n=6$ use $r\in\{19,20,21,22,50,100\}$ and $k\ge96$. For $n=8,10,\ldots,22$ use $0\le r\le6$ and $k\ge3$. With every $0\le h<N$ satisfying the bound on $k=Nr+h$, enumerate all $I,x_0,p$ as in §8.5 without its parity or spare filters. The 34,694 choices checked the parity identity, the minimum ordinary loss, the strict spare test and the gap to an unbalanced allocation.
* **Truncation.** For $1\le q\le4$ take low $X$ masses in $\{1,2,3\}$ and the intervening $Y$ masses immediately before them in $\{0,1,2\}$, with first $Y$ mass positive. Determine $v$ by all cuts following an $X$ and the initial cut. For every integer $\xi$ from zero through $x-v$ compare the cost to (C6) and evaluate the constructed block by the same cuts. The 22,395 tests included both strict branches and their common boundary. The identity of the two formulas was checked separately at $\xi=3/4$, $v=(q-1)\xi$ for $1\le q\le6$, including $q=1,v=0$.
* **Odd exclusion.** At $\Delta=1/2$ test $k=10,\ldots,23$ for seven rows, $3,\ldots,23$ for nine rows and $3,\ldots,19$ for eleven rows. Use nondecreasing count lists separately on the two sides, with entries $0,1,2$ in the sparse case and the integer interval in (9) otherwise. Choose the central entry by the required total $k$. Retain $S>G_N(k-1)$ and check (C5) for every central split, and the obstruction to (C7) for both orientations when $t>0$. At five rows use just the balanced counts for $k=4797,\ldots,4800$. These checks passed. No finite cutoff on $k$ is used in §6.
* **Square completions.** Use $A,B$ independently in $\{0,2,11/3\}$. With $0\le t\le9$ and all $p+q=t$, substitution of the widths of §2.3 scaled by $n$ checked the two linear identities and the cost polynomial at weights $-1,-3/5,0,2/5,1$ in 2,475 cases. On the completed face of §5.4, use $1\le t\le9$, $5\le n\le14$, $1\le j<n$ and $w=1/4,8/5,2$ for 20,655 checks. On the completed face of §8.3 use $1\le p\le t\le9$ and $u=1/9,1,3/2$ for 1,215 checks. The last two tests substitute in the objective and in the formula for the shift before imposing stationarity. They test algebraic identities, so their sample points need not satisfy the strict inequalities for an interior optimum.

## 10. Reference versions and scope

**[S]** *A structural reduction for ordered trimming with a finite atom budget in small dimensions*. Audited English version of 25 December 2026, manuscript dated 24 December 2026. The structural theorem in §1 and the lift and physical variation in §3 are the inputs used here. This note cites the audited original. The candidate for publication, `05-small-dimension-atomic-budget-structural-reduction-english-public-2026-12-25.md` (SHA-256 `537ab941849f7b7a14e8d0d013e5976ecc107d46ff8def55228ff9164dede992`), anonymizes four occurrences of the machine name without changing the mathematics. Its final independent comparison and repository check are pending. Audited original SHA-256
~~~text
9ac5ce81fb7b0ac6e7d811cd334d312a992e6f13a5868bfac45876926861d0a9
~~~

**[G]** *Sharp ordered trimming at every finite atom budget and a six-variable reduction for prescribed label sizes*. Audited English version of 24 December 2026. See in particular §§1.2, 2.3–2.6, 4.1, 6.1 and 8 for the formulas, contact constructions and central comparison in the earlier dimension range. SHA-256
~~~text
a035a29a664d4454727a618f675cdff1b81184312154ff2a12f409461d988981
~~~

This note proves the total-budget values in the table of §1. Other budgets, the optimality of the thresholds, a classification of all equality cases and extensions to separately prescribed row budgets remain outside its conclusions.

**Research in progress.** The mathematical arguments have received independent written checks. This complete English text has passed an independent full-text written mathematical audit. It has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.
