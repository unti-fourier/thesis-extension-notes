# The sharp quotient for minimum-length two-mark obstructions in five-label ordered trimming

*Extension 5 · English research manuscript · Work in progress · 25 December 2026*

**Status.** An independent written mathematical audit confirmed the sharp global quotient before the English WIP was prepared. Independent review of the full English WIP identified an error in the choice of a subsequence in the type BA argument in §4.2. This edition incorporates the correction verified during that review. A separate reviewer’s final comparison of this edition with the original WIP is pending. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty, priority, public availability of the cited editions and other publication dependencies remain unverified.

## Abstract

In five-label ordered trimming, two marked atoms of the same label share a fixed mass. Putting the entire mass at either mark gives two aggregate optima. A formula that uses just these optima can overestimate the mass retained at an interior split. We consider such failures when the open interval of indices between the marks excludes their label and its neighbors. For each number $k$ of other occurrences of the marked label, the shortest failures have $8+k$ letters. Over the union of these minimum-length classes, the maximum of the squared removed mass divided by the sum of the four strict inversion probabilities is $71/13$. Ten positive atoms attain it. The proof reduces the orders to four cases and bounds the retention and inversion cost jointly. In the decisive case, unmarked atoms of label 3 lie on both sides of an early atom of label 2.

## 1. The problem and the result

### 1.1. Physical order and the quotient

Let $X_1,\ldots,X_5$ be independent with finitely supported probability laws $P_1,\ldots,P_5$ on the real line. Row $i$ has label $i$ and total mass one. Combine masses of the same label at the same position and omit zero masses. Sort the remaining atoms by position, listing distinct labels at a tie in increasing order. The resulting **physical word** has one letter $i_z$ per positive atom, with label $i$ and mass $z$. Letters of the same label at distinct positions count separately, even when consecutive in the word.

For $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$, use the closed intervals $[c_{i-1},c_i]$. Put
$$
 \begin{aligned}
 T&=\max_c\sum_{i=1}^5 P_i([c_{i-1},c_i]\cap\mathbb R),\qquad R=5-T,\\
 E_{i,i+1}&=\Pr(X_i>X_{i+1}),\qquad E=\sum_{i=1}^4 E_{i,i+1}.
 \end{aligned} \tag{1}
$$
We study $R^2/E$ for $E>0$. Equal finite cuts may retain a singleton. Only the four indicated edges contribute to $E$.

We use the conventions of [F, §1] and [A, §1.1]. Letters retained by closed cuts have nondecreasing labels in physical order. Conversely, given a nondecreasing subsequence, put each internal cut $c_i$ at the last selected position of label at most $i$, using $-\infty$ if there is none. These cuts retain the entire subsequence and may retain additional letters. Thus $T$ equals the maximum weight of a nondecreasing subsequence. The empty selection is allowed. Independence gives $E_{i,i+1}$ by summing the products of masses over all pairs with $i+1$ before $i$. The expansion of ties assigns zero cost to equal positions. Replacing the expanded positions by distinct increasing ranks preserves both $T$ and $E$.

### 1.2. Two marks and an obstruction

Mark two letters of label $\lambda$ at indices $e<f$ in the expanded word. Their positions are distinct. With the order and all unmarked weights fixed, give the marks masses $x,a-x$ in that order, where $0<x<a$. Let $k$ be the number of other letters of label $\lambda$. The feasible parameters are
$$
 (a,k)=(1,0)\quad\text{or}\quad 0<a<1,\quad k\in\mathbb Z_{\ge1}.
$$
The unmarked mass of that label is $p=1-a$. We require the **index condition**
$$
 |\lambda_i-\lambda|>1\qquad(e<i<f), \tag{2}
$$
where $\lambda_i$ denotes the label at index $i$. This includes entries that expansion of a tie puts between the marks. Testing only the open interval of real coordinates would change the problem [C, §§1–2].

Write $T(x)$ for the optimum in (1). For comparison put the entire mass at the earlier or the later mark and delete the other. Write $U=T(a)$ and $V=T(0)$ for these aggregate optima. Deleting a zero-weight letter preserves the optimum. The formula under test is
$$
 T(x)=\max\{\min(U,V),\,U-a+x,\,V-x\}\qquad(0\le x\le a). \tag{J1}
$$
An **obstruction** is a word with the specified marked pair, unmarked weights and total $a$ for which (J1) fails at some positive split. The test varies $x$ while holding the other data fixed. We will exhibit a maximizing split at which (J1) itself fails.

### 1.3. Sharp global value

For fixed $k$, the minimum length of an obstruction satisfying (2) is $8+k$ [M, Theorem 1]. The same minimum holds with any feasible $a$ prescribed [C, Proposition 2]. Write $\mathcal O_k$ for the class of such obstructions of length exactly $8+k$, allowing every feasible $a$ and all placements of the $k$ unmarked occurrences consistent with (2).

**Theorem 1.** Over all $k\ge0$, all words in $\mathcal O_k$ and all their positive splits,
$$
 \boxed{\displaystyle
 \max_{\substack{k\ge0,\ \mathsf W\in\mathcal O_k\\0<x<a(\mathsf W)}}
 \frac{(5-T_{\mathsf W}(x))^2}{E_{\mathsf W}}=\frac{71}{13}.} \tag{3}
$$
Here $E_{\mathsf W}$ is independent of the split. The maximum is attained for $k=2$ and $a=15/22$ at ten distinct positions.

Minimality in (3) is taken separately for each $k$. The theorem compares all these classes together. The two-mark orders in the equality classification of [F, §8.1] satisfy a one-sided gap restriction that rules out the obstructions studied here. We use the physical conventions and the two-mark decomposition from that work. Sections 2–7 prove (3). Failure of (J1) forces at least three letters on each side of the marked label. At minimum length each side has exactly three. This count leads to four formulas for the cost. The crossing of the two affine terms in the unconditional identity (5) gives a lower bound on the retained mass.

## 2. Reducing the split and the length

### 2.1. Four conditional optima

For $i,j\in\{0,1\}$ let $A_{ij}$ be the maximum weight of selected **unmarked** letters over nondecreasing subsequences selecting the earlier mark exactly when $i=1$ and the later mark exactly when $j=1$. The two marked weights are omitted from each conditional sum. All four states are feasible because the two marks have the same label. These are conditions on subsequences. A system of closed cuts realizing a subsequence may retain an extra mark, so imposing the exclusions directly on cuts can change a conditional value [F, §8, (14)].

Partitioning the subsequences by their two decisions gives
$$
 T(x)=\max\{A_{00},A_{10}+x,A_{01}+a-x,A_{11}+a\}. \tag{4}
$$
Deleting selected marks gives $A_{00}\ge\max(A_{10},A_{01})$ and $\min(A_{10},A_{01})\ge A_{11}$. Consequently, with $B=\max(A_{00},A_{11}+a)$,
$$
 \begin{aligned}
 U&=\max(B,A_{10}+a),\qquad V=\max(B,A_{01}+a),\\
 B&\le U,V\le B+a,\qquad T(x)=\max\{B,U-a+x,V-x\}.
 \end{aligned} \tag{5}
$$
Indeed, substituting the two maxima adds only $B-a+x$ and $B-x$ to (4), both bounded by $B$ on $[0,a]$.

We recall the test in [A, §§2, 5.1] and [M, §2]. Equality $B=\min(U,V)$ gives (J1) by (5). If $B<\min(U,V)$, then $|U-V|<a$. The increasing and decreasing affine terms in (5) cross at an interior point, and their maximum is minimized there. Therefore
$$
 x_*=\frac{a+V-U}{2}\in(0,a),\qquad
 T_*:=T(x_*)=\max\left\{B,\frac{U+V-a}{2}\right\}<\min(U,V). \tag{6}
$$
At this split the right side of (J1) is at least $\min(U,V)$. Thus a word is an obstruction exactly when $B<\min(U,V)$. In particular every obstruction satisfies
$$
 U=A_{10}+a>B,\qquad V=A_{01}+a>B,\qquad
 A_{10},A_{01}>A_{11}. \tag{7}
$$

By (2), each atom of either neighboring label has the same order comparison with both marks. If an atom of mass $z$ forms an inversion with the marked pair, its contribution is $xz+(a-x)z=az$. Hence $E$ stays fixed. Since $T(x)\le5$, it suffices to bound the quotient at $T_*$.

### 2.2. The two sides of a shortest obstruction

If the gap between the marks contains no larger label, a subsequence selecting just the first mark of the pair can insert the second. This would give $A_{10}=A_{11}$. If the gap has no smaller label, the reverse insertion gives $A_{01}=A_{11}$. By (2) and (7), $\lambda=3$ and the gap contains both 1 and 5, with no other labels.

Denote the segment before the earlier mark by $\mathcal L$, the gap by $\mathcal G$ and the segment after the later mark by $\mathcal R$. Let $\ell,r$ be the respective masses of unmarked 3's in $\mathcal L,\mathcal R$, so $\ell+r=p$. Define four quantities.

- $u$ is the maximum subsequence weight in $\mathcal L$ on labels at most 3.
- $v$ is the maximum subsequence weight in $\mathcal R$ on labels at least 3.
- $I$ is the total mass of 1's before the later mark.
- $F$ is the total mass of 5's after the earlier mark.

All subsequences used in optima have nondecreasing labels. Selecting both marks excludes the gap. When only the first is taken, skipping the gap permits the optimum $v$ on the right. Using the gap permits only 5's after that mark, and all of them can be taken. The other single-mark decision is symmetric. Thus
$$
 A_{11}=u+v,\quad A_{10}=u+\max(v,F),\quad A_{01}=\max(u,I)+v .
$$
By (7) these reduce to
$$
 A_{10}=u+F,\qquad A_{01}=I+v,\qquad u<I\le1,\quad v<F\le1. \tag{8}
$$

Here is the counting argument of [A, §5.4], [M, §3.1] and [C, §3.1]. If rows 4 and 5 are singletons, the 5 is in the gap. The 4 must be in $\mathcal L$ since $v<1$. Their joint selection gives $A_{00}\ge2$. Only unmarked 3's can then contribute to $v$, so $v\le1-a$ and $V=I+v+a\le2$. This contradicts (7).

Reflection reverses the word and replaces each label $i$ by $6-i$. It preserves the expansion convention at ties, the cost and the subsequence optima after exchanging the two marks and replacing $x$ by $a-x$. It rules out simultaneous singletons in rows 1 and 2 as well. Thus, writing $n_i$ for the number of letters of row $i$,
$$
 n_1+n_2\ge3,\qquad n_3=2+k,\qquad n_4+n_5\ge3. \tag{9}
$$

For completeness, the construction in [C, §3.2, (13)–(17)] attains this length. Take $h=3a/4$, $c=1-h$, and a prefix $\mathsf P$ of $k$ equal letters of label 3 and total mass $p$, empty for $k=0$. Use distinct increasing positions in the order
$$
 \mathsf P\quad 4_h\quad 2_c\quad 3_x\quad 1_1\quad 5_1\quad
 3_{a-x}\quad 4_c\quad 2_h.
$$
Here $c>p$ and $p+h<1$. After omission of both marks, the prefix through $2_c$ has optimum $\max(p+h,c)$, and the final two letters have optimum $\max(c,h)$. Both are at most one. The middle 1 excludes that prefix and the middle 5 excludes the final two letters. Hence $A_{00}=2$. Since $u=v=c$ and $I=F=1$, we get $B=2$ and $U=V=2+a/4$. This gives an obstruction for every feasible pair. The rest of the proof uses $n_1+n_2=n_4+n_5=3$.

## 3. Four types of order and their costs

### 3.1. Which rows can split?

Project onto rows 1 and 2, keeping track of the three segments. The lower side has exactly three letters. The only possibilities are the following. Each entry gives only the projection of its segment onto these two labels.

| Lower type | $\mathcal L$ | $\mathcal G$ | $\mathcal R$ |
|---|---|---|---|
| A | $2_b$ | $1_1$ | $2_{1-b}$ |
| B | $1_b$ | $1_{1-b}$ | $2_1$ |
| C | empty | $1_{1-\sigma}$ | $2_1$ followed by $1_\sigma$ |

Each split parameter is strictly between zero and one. All 2's in $\mathcal L$ would give $u\ge1$, and (2) excludes every 2 from the gap. If there are two 2's, the sole 1 is in the gap. Putting both 2's in $\mathcal R$ gives $A_{00}\ge2$ while $U=\ell+F+a\le2$. This leaves type A. If there is one 2, it is in $\mathcal R$. At least one 1 lies in the gap. If the other 1 is also in the gap or occurs in $\mathcal R$ before the 2, the same contradiction applies. The remaining choices give B and C.

Reflect this table for rows 4 and 5. In upper type A the three entries are $4_{1-d},5_1,4_d$. In upper type B they are $4_1,5_{1-d},5_d$. In upper type C they are $5_\tau$ followed by $4_1$ in $\mathcal L$, then $5_{1-\tau}$ in the gap, with neither label in $\mathcal R$. The letters with weights $b$ and $d$ are specified by position and label. Neither parameter is required to be the smaller of two masses.

In a two-letter type name the first letter gives the lower type. In CB the 4 in $\mathcal L$ and all the 5's give $A_{00}\ge2$ while $U=\ell+F+a\le2$. In CC, $v=r$ and the 1's of total weight $I$ followed by the 2 in $\mathcal R$ give $A_{00}\ge I+1\ge I+v+a=V$. Thus up to reflection the possibilities are
$$
 \boxed{\mathrm{AA},\qquad\mathrm{BA},\qquad\mathrm{BB},\qquad\mathrm{CA}.} \tag{10}
$$

### 3.2. The relevant portions of row 3

In the orientations in (10), there is exactly one 4 in $\mathcal L$ and exactly one 2 in $\mathcal R$. Call them the early 4 and the late 2. When present, the 2 in $\mathcal L$ and the 4 in $\mathcal R$ are the early 2 and the late 4. The following quantities all count **unmarked mass of label 3** in the expanded order.

| Symbol | Portion counted |
|---|---|
| $t$ | Before the early 4 |
| $s$ | After the late 2 |
| $j$ | Before the letter of mass $b$ in $\mathcal L$ for lower type A or B |
| $n$ | After the letter of mass $d$ in $\mathcal R$ for upper type A or B |

We have $0\le t\le\ell$, $0\le j\le\ell$ when defined, and $0\le s,n\le r$. A subscripted $n_i$ counts letters, whereas $n$ denotes a mass. Write $z_+=\max(z,0)$. For lower A or B, the choice between taking all the left 3's and first taking the letter of mass $b$ gives $u=\ell+(b-j)_+$. For lower C, $u=\ell$. On the upper side $v=r+(d-n)_+$. Also $F=1$ in (10), and $I=1$ except in CA, where $I=1-\sigma$.

Put $D=2-E$ and $m=t+s$. In lower type A,
$$
 E_{12}+E_{23}=b+bj+(1-b)(1-s)=1+bj-(1-b)s .
$$
The early 2 precedes the 1 and has $j$ units of row 3 before it. The late 2 has $1-s$ units of row 3 before it. In lower types B and C the only 2 has mass one. The sums of the two edge costs are respectively $1-s$ and $1-s+\sigma$. Reflection gives the upper costs. Adding yields
$$
 D=\begin{cases}
 (1-d)t+(1-b)s-bj-dn & \mathrm{AA},\\
 (1-d)t+s-dn & \mathrm{BA},\\
 t+s & \mathrm{BB},\\
 (1-d)t+s-\sigma-dn & \mathrm{CA}.
 \end{cases} \tag{11}
$$
No assumption about the placement of the other 3's has been added.

## 4. Separating three types from the maximum

Write
$$
 y=2-T_*,\qquad
 \frac{R(x)^2}{E}\le\frac{(3+y)^2}{2-D},\qquad R(x)=5-T(x). \tag{12}
$$
The estimates below give $E>0$ throughout. Since a whole row can be retained, $T_*\ge1$. For a fixed $y$, an upper bound on $D$ strictly below 2 gives an upper bound on the quotient in (12).

### 4.1. Type BB

Take the $t$ units before the early 4, then that 4 and all the 5's. Taking all the 1's, the late 2 and the subsequent $s$ units gives a second choice. Thus $A_{00}\ge2+\max(t,s)$. Since $U,V<2+a$ by (7)–(8), both $t$ and $s$ are strictly less than $a$. It follows that $D=t+s<2a$ and $D\le1-a$, whence $0\le D<2/3$. Also $T_*\ge2+D/2$. Consequently
$$
 \frac{R(x)^2}{E}\le\frac{(3-D/2)^2}{2-D}<\frac{16}{3}. \tag{13}
$$
The middle expression increases with $D$, since its derivative is $(3-D/2)(1+D/2)/(2-D)^2>0$. Its value at $D=2/3$ is $16/3$.

### 4.2. Type BA

Set $q_R=(d-n)_+$. All the 1's followed by the late 2 and subsequent 3's give $A_{00}\ge2+s$. If the late 2 preceded the late 4, the 3's between them would have total mass $s-n$. After the late 2 one could take either all $s$ units of 3's or those $s-n$ units followed by the late 4. The better choice contributes $\max(s,s-n+d)=s+q_R$. This would give
$$
 A_{00}\ge2+s+q_R\ge2-\ell+q_R=V,
$$
contrary to (7). Hence the late 4 precedes the late 2, and $n\ge s$. From $2+s<V$ we get $d>\ell+s+n\ge m$. Therefore
$$
 D=(1-d)t+s-dn\le m(1-d)\le1/4 ,
$$
with strict inequality in the final bound since either $m=0$ or $m(1-d)<m(1-m)\le1/4$. As $T_*\ge2$, the quotient is strictly less than $36/7$.

### 4.3. Type CA

Here $U=2-r$ and $T_*<U$, so $y>r\ge0$. The early 4 with preceding 3's and the 5 gives $T_*\ge2-d+t$. The gap 1 followed by the late 2 and subsequent 3's gives $T_*\ge2-\sigma+s$. Hence
$$
 d\ge y+t,\qquad \sigma\ge y+s.
$$
Taking both marks gives $T_*\ge A_{11}+a=1+(d-n)_+$, so $n\ge(d+y-1)_+\ge(2y-1)_+$. By (11),
$$
 D\le t(1-y-t)-y-y(2y-1)_+
 \le D_C:=\frac{(1-y)^2}{4}-y-y(2y-1)_+ .
$$
Since $0<y\le1$, $D_C<1/4$. The difference
$$
 36(2-D_C)-7(3+y)^2
 =12y-16y^2+36y(2y-1)_+
$$
is $4y(3-4y)$ for $y\le1/2$ and $8y(7y-3)$ for $y\ge1/2$. Both are positive on their respective ranges. Thus the quotient is at most $36/7$.

## 5. Type AA and the exceptional order

### 5.1. Comparing the positions of the 2's and 4's

Put $q_L=(b-j)_+$ and $q_R=(d-n)_+$. From (7)–(8),
$$
 U=2-r+q_L,\qquad V=2-\ell+q_R,\qquad
 A_{11}+a=1+q_L+q_R. \tag{14}
$$
Taking the 3's before the early 4, that 4 and the 5 gives $A_{00}\ge2-d+t$. The reflected choice gives $A_{00}\ge2-b+s$.

If the early 2 precedes the early 4, the part before the 4 can take either all $t$ units of 3's or the 2 followed by $t-j$ units. This gives
$$
 A_{00}\ge2-d+t+q_L,\qquad d>r+t\ge m, \tag{15}
$$
where the strict bound follows from $A_{00}<U$. If the late 2 precedes the late 4, reflection gives
$$
 A_{00}\ge2-b+s+q_R,\qquad b>\ell+s\ge m. \tag{16}
$$

We first show $D<1/4$. If $m=0$, (11) gives $D\le0$. Suppose $m>0$. When both order comparisons in (15) and (16) hold, $b,d>m$, giving $D<m(1-m)$. When only the first holds, $n\ge s$ and $D\le(1-d)m<m(1-m)$. Reflection covers the other single comparison. If neither holds, $j\ge t$ and $n\ge s$. Then $2-d+t\le A_{00}<U$ gives $d+q_L>r+t$, so $b+d>m$. Equation (11) gives $D\le m(1-b-d)<m(1-m)$. Since $m(1-m)\le1/4$, this proves the claim in every case. In particular, if $y\le0$ then $R(x)^2/E<36/7$.

### 5.2. Bounds from the crossing

Assume $y>0$ and orient the word by reflection so that $d\ge b$. The two basic selections and the **crossing bound** in (6) give
$$
 b\ge y+s,\qquad d\ge y+t,\qquad
 2-y=T_*\ge\frac{U+V-a}{2}=\frac{3+q_L+q_R}{2}.
$$
In particular
$$
 q_L+q_R\le1-2y,\qquad y\le1/2,\qquad
 j+n\ge b+d-q_L-q_R\ge m+4y-1. \tag{17}
$$
Using only the bound $T_*\ge A_{11}+a$ from the two-mark state would give the weaker inequality $q_L+q_R\le1-y$.

If $j<t$, a positive mass of 3's separates the early 2 from the subsequent early 4. By (15), $d\ge y+t+q_L$. If $n<s$, the late 2 precedes the late 4, and (16) would give $b\ge y+s+q_R>d$, since $q_R\ge d-n$. We have proved
$$
 n\ge s,\qquad j<t\ \Longrightarrow\ d\ge y+t+q_L. \tag{18}
$$
We will use the rearrangement
$$
 D=m(1-b-d)+b(t-j)+d(s-n). \tag{19}
$$

### 5.3. Two ranges with a common upper bound

For $1/4\le y\le1/2$, (17)–(19) give
$$
 b(t-j)+d(s-n)\le b(m-j-n)\le-y(4y-1).
$$
Consequently
$$
 D\le m(1-2y-m)-y(4y-1)\le\frac14-3y^2. \tag{20}
$$
The second inequality maximizes a quadratic over all real $m$. The resulting upper bound $(3+y)^2/(7/4+3y^2)$ decreases on this interval. Its derivative has the sign of $7/2-18y$.

For $0<y<1/4$, suppose that $j\ge t$, or $j=0$, or $t\le b$. If $j\ge t$, (19) gives $D\le m(1-2y-m)$. If $j<t$, (18) improves the bound on $d$ by $q_L$. For $j=0$ we have $m q_L=mb\ge bt$. For $j<t\le b$ we have
$$
 m q_L\ge t(b-j)\ge b(t-j),
$$
as the last difference is $j(b-t)$. In all these cases
$$
 D\le m(1-2y-m)\le(1/2-y)^2. \tag{21}
$$
The upper bound $(3+y)^2/[2-(1/2-y)^2]$ increases up to $y=1/4$, since its derivative has the sign of $1/2+7y$.

At $y=1/4$ the two bounds agree. Thus the entire range covered by (20) and (21) satisfies
$$
 \frac{R(x)^2}{E}\le\frac{(13/4)^2}{2-1/16}
 =\frac{169}{31}<\frac{71}{13}. \tag{22}
$$

## 6. The sharp bound in the remaining AA case

### 6.1. Keeping the cost of the right-hand mass

The only case left is
$$
 0<j<t,\qquad t>b,\qquad 0<y<1/4. \tag{23}
$$
There must be positive unmarked mass of row 3 both before the early 2 and between that 2 and the early 4. We keep track of the term $d(n-s)$ in the identity
$$
 D=m(1-d)-bs-bj-d(n-s).
$$
By (18), $d\ge y+t+q_L$. Since $m\ge t>b$,
$$
 bj+m q_L\ge b^2. \tag{24}
$$
For $j\ge b$ this follows from $bj\ge b^2$. For $j<b$ the difference is $(m-b)(b-j)>0$.

Next, (17) and $q_R\ge d-n$ give
$$
 n\ge d+q_L+2y-1\ge t+3y-1+2q_L .
$$
Since also $n\ge s$, we obtain
$$
 d(n-s)\ge(y+t)(t+3y-1-s)_+ .
$$
Using (24) first and then $b\ge y+s$ gives
$$
 \begin{aligned}
 D&\le (t+s)(1-y-t)-bs-b^2-(y+t)(t+3y-1-s)_+\\
  &\le t(1-y-t)-y^2+s(1-4y-t-2s)\\
  &\hspace{18mm}-(y+t)(t+3y-1-s)_+
  =:\mathcal D(y,t,s).
 \end{aligned} \tag{25}
$$
The last line uses $-bs-b^2\le-(y+s)s-(y+s)^2$. We now bound this expression over relaxed ranges. A point giving equality in a relaxed bound still requires a physical word.

### 6.2. The range $0<y\le1/5$

Since $t>b\ge y+s$, we can discard the nonpositive last term of (25) and bound the term involving $s$ by $s(1-5y-3s)$. Completing squares in $t$ and $s$ separately gives
$$
 D\le\frac{(1-y)^2}{4}-y^2+\frac{(1-5y)^2}{12}
   =\frac{(1-2y)^2}{3}.
$$
The identity
$$
 256\left(2-\frac{(1-2y)^2}{3}\right)-47(3+y)^2
 =\frac{(1-5y)(11+233y)}{3}\ge0 \tag{26}
$$
therefore gives $R(x)^2/E\le256/47<169/31$.

### 6.3. The range $1/5\le y<1/4$

Put $w=t+3y-1-s$, so $t=1-3y+s+w$. Substituting in (25) and expanding gives two identities. For $w\le0$,
$$
 \begin{aligned}
 2y-7y^2-\mathcal D(y,t,s)
  &=(1-4y)s+(5y-1)(-w)\\
  &\quad+\left(w+\frac32s\right)^2+\frac74s^2 .
 \end{aligned} \tag{27}
$$
For $w\ge0$,
$$
 \begin{aligned}
 2y-7y^2-\mathcal D(y,t,s)
  &=(1-4y)s+4s^2\\
  &\quad+(2-7y+4s)w+2w^2 .
 \end{aligned} \tag{28}
$$
Every term on the right of the applicable identity is nonnegative. In particular, $2-7y+4s>0$ throughout this range. Thus $D\le2y-7y^2$. At the level of this relaxation the bound is sharp at $s=w=0$, or $s=0$ and $t=1-3y$.

The final comparison follows from the identity
$$
 71(2-2y+7y^2)-13(3+y)^2=(22y-5)^2. \tag{29}
$$
The denominator $2-2y+7y^2$ is positive. Combining (12), (25) and (27)–(29) yields
$$
 \frac{R(x)^2}{E}\le\frac{(3+y)^2}{2-2y+7y^2}\le\frac{71}{13}.
$$
All other cases have strictly smaller upper bounds. Equality here requires $y=5/22$ and $s=w=0$, hence $t=7/22$. These necessary conditions guide the construction below.

## 7. A positive ten-letter maximizer

Use the word $3234351342$ at positions $1,\ldots,10$. Mark indices 5 and 8. The table gives masses in units of $1/22$.

| Index | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Label | 3 | 2 | 3 | 4 | **3** | 5 | 1 | **3** | 4 | 2 |
| Mass numerator | 5 | 5 | 2 | 10 | **10** | 22 | 22 | **5** | 12 | 17 |

Every entry is positive and the sum on each row is 22 in these units. The gap consists of 5 followed by 1 and satisfies (2). The unmarked 3's are at indices 1 and 3, so $k=2$. The marked total is $a=15/22$ and the displayed split is $x=10/22$.

We compute the conditional optima directly. In numerator units, omitting both marks leaves an initial block $3,2,3,4$ of maximum weight 17 and a final block $4,2$ of maximum weight 17. The intervening 5 and 1 cannot both be selected. Taking the 5 excludes the final block, while taking the 1 excludes the initial block. Hence the maximum is $17+22=39$, attained for instance at indices 7 and 10. The optimum on labels at most 3 before the earlier mark is 7 and the optimum on labels at least 3 after the later mark is 12. With only the first mark, the gap 5 contributes 22 in place of the final 12. With only the second, the gap 1 contributes 22 in place of the initial 7. This proves
$$
 \begin{aligned}
 (A_{00},A_{10},A_{01},A_{11})&=\frac1{22}(39,29,34,19),\\
 B&=\frac{39}{22},\qquad U=\frac{44}{22},\qquad V=\frac{49}{22}.
 \end{aligned} \tag{30}
$$
In particular $B<\min(U,V)$, so this is an obstruction of length $8+k$. The crossing is $x_*=10/22$ and $T(x_*)=39/22$. At this split (J1) predicts $44/22$.

Directly summing inverted products gives
$$
 \begin{aligned}
 484E_{12}&=5\cdot22=110,\\
 484E_{23}&=5\cdot5+22\cdot17=399,\\
 484E_{34}&=10(10+5)=150,\\
 484E_{45}&=22\cdot12=264 .
 \end{aligned} \tag{31}
$$
The parameters are $(b,d,j,t,s,n)=(5,12,5,7,0,0)/22$, in the orientation $d\ge b$. In particular $0<j<t$ and $t>b$. We have $y=5/22$, $w=0$ and $D=45/484=2y-7y^2$. Thus the word realizes the sharp relaxed bound. Finally
$$
 R=\frac{71}{22},\qquad E=\frac{923}{484},\qquad
 \boxed{\displaystyle \frac{R^2}{E}=\frac{5041}{923}=\frac{71}{13}.} \tag{32}
$$
This proves Theorem 1. $\square$

## 8. Finite checks and their scope

The argument for arbitrary positive real masses is the proof in §§2–7. The following checks record how the numerical example and selected finite families were tested.

**Independent mathematical audit.** The audit of the result enumerated all $2^{10}=1{,}024$ subsets of the ten-letter example. There were $41,18,14,12$ nondecreasing selections in states $00,10,01,11$, respectively, including the empty selection in state $00$. Their conditional optima agreed with (30). A second check used all choices of ties preserving this expanded word. Only strict rises can be joined at a tie, and any set of such joins preserves the expanded order. The word has five strict rises, giving 32 patterns. With $d_0$ distinct positions, the check took the four weakly increasing internal cuts from these positions and the two infinities, for $\binom{d_0+5}{4}$ choices. All 32 patterns gave the same optimum and the same four costs. There were 20,330 cut tuples in total, including 1,365 for the all-distinct pattern.

The audit also tested a finite grid with each row scaled to four units. The unmarked weights and the combined marked mass were positive integers in these units. The split at the crossing was allowed to be fractional. The enumeration imposed the necessary gap with both 1 and 5 between two marked 3's and allowed every order of the six letters of the other four rows consistent with this gap and positive row totals. It placed the other $k$ occurrences of 3 anywhere outside the gap. Only after testing for obstruction did the audit check membership in the four types of (10).

| $k$ | Orders with marks specified | Weighted tests | Obstructions |
|---:|---:|---:|---:|
| 0 | 1,616 | 11,472 | 166 |
| 1 | 9,096 | 194,616 | 530 |
| 2 | 30,420 | 652,860 | 419 |
| 3 | 78,400 | 562,080 | 90 |
| Total | 119,532 | 1,421,028 | 1,205 |

For the single order in §7 with the same marked indices, using 22 units instead of four gave 92,610 weighted tests and 17,315 obstructions. The largest quotient on that grid was $71/13$.

**Checks during preparation of this manuscript.** A separate computation reproduced the grid counts by evaluating the two aggregates and the optimum at their crossing. For each evaluation, a letter of weight $z$ and label $i$ updated the best weight ending in $i$ by taking the maximum of the previous value and $z$ plus the largest previous weight ending at a label at most $i$. The empty subsequence supplied an initial value of zero. Cases with $|U-V|\ge a$ cannot be obstructions. For the rest, the test was $T(x_*)<\min(U,V)$ by (5)–(6). Doubling the weight units made each crossing integral. Inversion products were summed directly. The subset and closed-cut checks for §7 were repeated, and a recurrence retaining the last label and the two selection bits gave the same conditional maxima. Rational polynomial arithmetic also checked the two sign cases in (27)–(28) and the factorizations in (26) and (29). These calculations do not constitute independent review of the English manuscript.

## References and verification status

The following are the four English working manuscripts used here. All four cited editions are dated 25 December 2026. The file names and digests identify the exact editions consulted.

**[F]** *Equality in ordered trimming for five labels with at least thirteen excess atoms*. Section 1 gives the physical word and the four edge costs. Section 8, especially (14) and §8.1, treats the conditional maxima and the one-sided gap in the classified family.

File `05-five-label-budgets-thirteen-and-above-equality-reconstruction-physical-words-and-near-maximizers-english-audited-2026-12-25.md`

SHA-256 `98e5cda6d4c2eddc9a0bb0caf6309ca69c423b01c4fe57d11eb8bb7e6dbd87d8`

**[A]** *Recovering the split interval from two aggregate words in five-label ordered trimming*. Sections 1.1, 2 and 5.1 give the conventions, the aggregate identity and the obstruction test. Section 5.4 supplies the singleton argument.

File `05-five-label-split-interval-aggregate-criterion-and-two-mark-obstructions-english-audited-2026-12-25.md`

SHA-256 `0604ead11390d3d843f27b3167a233b3abe93613305df66353443ca5e378d755`

**[C]** *Tied positions and minimal obstructions with a prescribed split mass in five-label ordered trimming*. Sections 1–2 distinguish the index and coordinate conditions. Proposition 2 in §3 and equations (13)–(17) give the minimum for prescribed marked mass and an explicit construction.

File `05-five-label-coordinate-interval-obstruction-and-prescribed-split-total-minimal-words-english-audited-2026-12-25.md`

SHA-256 `ca83fcb767b427e09cb05d43ff68d3bb888ce14f2db39670001294891ed3f27a`

**[M]** *Minimum length with repeated labels and exact level sets for a two-mark split*. Sections 1–2 specify the counting and aggregation conventions. Theorem 1 in §3 gives the minimum for a prescribed number of unmarked occurrences.

File `05-five-label-two-mark-minimal-length-with-repeated-labels-and-exact-threshold-sets-english-audited-2026-12-25.md`

SHA-256 `9529979197f504eecb95b4f42768d32b98949c95d70013130b8c8cc01d0994ee`

**Verification status.** The main theorem and the corrected proof passed independent written mathematical review. The original English WIP required the correction in §4.2. A separate reviewer has yet to complete the final comparison of the two editions. This manuscript remains a WIP. Peer review, Lean verification, comparison with external primary sources, assessment of novelty and priority, and confirmation of public access to the cited editions and their dependencies remain open.
