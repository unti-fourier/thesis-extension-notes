# The sharp ordered trimming inequality with three extra atoms and the classification of extremal words

**English research draft, 24 December 2026. Audited copy.**

**Independent written mathematical audit of the full English text (24 December 2026) — PASS.** The audit covered Theorems 1–3 and formulas (P1)–(P16). The count in the final corollary was independently rechecked. This draft has not been peer reviewed or verified in Lean. External sources have not been checked, and priority has not been established.

## Abstract

Let $n\ge5$ independent real random variables have finitely supported laws. Suppose that their supports have at most $n+3$ points in total, counting a shared point once for each label that uses it. Write $R$ for the least total mass deleted by ordered closed cuts and $E$ for the sum of the strict inversion probabilities of consecutive labels. We prove the sharp inequality $4R^2\le(n^2+1)E$. At positive energy every equality case uses exactly three atoms beyond the compulsory one per label. We determine their masses, describe all admissible physical orders by a prefix inequality, and count the resulting weighted words.

The proof separates the descents of the point masses by rotating the order in each intervening gap. At most three consecutive labels can have more than one atom. A local deletion estimate for such a triple has an exceptional range. Five labels already give extremizers in this range, so the exception matters for the equality classification. After the classification, deleting a prescribed set of steps turns the prefix condition into the Dyck path condition and gives a closed enumeration.

## 1. The problem and the results

### 1.1. Closed cuts and strict inversions

Fix integers $n\ge5$ and $N\ge n$. For $1\le i\le n$, let $P_i$ be a probability measure supported on a finite subset of $\mathbb R$, and take independent $X_i\sim P_i$. Each support consists of the points of strictly positive mass. The laws have no continuous part. Write

$$
 a_i=\#\operatorname{supp}P_i,\qquad
 \sum_{i=1}^n a_i\le N.
$$

Every $a_i$ is at least one. Two labels with an atom at the same point contribute two to the sum. We call $i$ a **point label** if $a_i=1$ and a **split label** if $a_i\ge2$.

Take cuts $-\infty=t_0\le t_1\le\cdots\le t_n=+\infty$. Intersect each interval with the real line. Put

$$
 \begin{aligned}
 T&=T_{\rm cl}=\max_t\sum_{i=1}^n P_i([t_{i-1},t_i]),\qquad R=n-T,\\
 E&=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\\
 C_{n,N}&=\sup\left\{\frac{R^2}{E}\,\middle|\,E>0,\ \sum_{i=1}^n a_i\le N\right\}.
 \end{aligned}
$$

The supremum ranges over laws consisting entirely of finitely many positive atoms. Repeated finite cuts allow a label to retain a whole singleton. Equal infinite endpoints give an empty interval. The retained portions stay in order across any number of empty portions. Ties have zero inversion cost. There is no comparison between labels $n$ and $1$. We write $T_{\rm ho}$ for the supremum obtained by using $[t_{i-1},t_i)$.

The assumption on the laws is essential. If continuous parts were allowed without being charged to the budget, even a family with zero atoms could attain $(n^2+2n-2)/4$ by the two-pass example of [B, Section 6]. This is strictly greater than the constant below. The proof for the finite problem here is self-contained.

### 1.2. The three results

**Theorem 1 (sharp constant).** For every integer $n\ge5$,

$$
 \boxed{\displaystyle C_{n,n+3}=\frac{n^2+1}{4}.}
 \tag{P1}
$$

In particular, every family with at most $n+3$ labelled atoms satisfies $4R^2\le(n^2+1)E$ for the minimum deletion $R$ over all closed cuts. A maximizing family can be placed at distinct integer positions. At $E=0$ the homogeneous inequality holds with $R=0$.

**Theorem 2 (extremal words).** At $E>0$ a family with at most $n+3$ labelled atoms attains (P1) if and only if its weighted word, defined in Section 1.3, has the form (P13)–(P15) of Section 7, up to simultaneous reflection of the line and reversal of the label order. Every extremizer has

$$
 \sum_i a_i=n+3,\qquad
 T=\frac{n-1/n}{2},\qquad E=1+\frac1{n^2}.
$$

The three extra atoms have the following possible distributions.

| Multiplicities above one | Even $n$ | Odd $n$ |
|---|---|---|
| One label with four atoms | Impossible | Impossible |
| One label with three atoms and another with two | Impossible | Possible |
| Three labels with two atoms each | Possible | Possible |

In every case two consecutive labels must both be split. The classification determines the masses of all atoms and the division of the central label between the two words.

**Theorem 3 (enumeration).** Let $\mathcal W_n$ be the set of distinct extremal weighted words at distinct positions with $E>0$ and at most $n+3$ labelled atoms. Positions themselves are disregarded, and the two orientations are counted separately. The number of words is
$4\binom{n}{n/2-2}$ for even $n$ and $2\binom{n+1}{(n-3)/2}$ for odd $n$. Section 8 proves this formula as (P16).

Sections 2–5 prove the upper bound in Theorem 1. Section 6 gives equality directly for both parities. Section 7 identifies all equality cases, including the exceptional five-label ones. The enumeration uses only the resulting word description. We compare the answer with smaller and larger budgets in Section 9.

### 1.3. Passage to a finite weighted word

Give one letter to each labelled atom. The letter carries its label and its positive mass. Sort the letters by increasing physical position, and at a tie use increasing label order. The resulting list is the **weighted word**. When writing a word, we indicate a nonunit mass by a subscript. A letter without a subscript has mass one unless otherwise stated.

The value $T$ equals the greatest weight of a weakly increasing subsequence of labels. Indeed, all atoms retained by a closed cut occur in such a subsequence, including all admissible ties. Conversely, given the selected letters of any such subsequence, take $t_i$ for $i<n$ to be the greatest position of a selected letter with label at most $i$, with $-\infty$ for the empty set. A selected letter of label $i$ lies between $t_{i-1}$ and $t_i$, inclusively. This also proves existence of the maximum. Each statement about retaining a subsequence gives a lower bound on $T$ even if the cuts also retain other atoms.

Replacing the physical positions by their distinct integer ranks in the word preserves $T$. It preserves $E$ as well, since at any original tie the smaller label comes first. At distinct positions, placing cuts in the gaps before, between or after selected groups gives $T_{\rm ho}=T_{\rm cl}$ with attainment. This observation applies to the examples on distinct positions. The inequality and classification for arbitrary shared positions use the closed rule.

For the rest of the proof we set $N=n+3$ and work with distinct ranks until we return to shared positions in Section 7. Simultaneously reversing the word and replacing each label $i$ by $n+1-i$ preserves $T$ and $E$. This is the reflection used below. At $E=0$, all positions of each label precede all positions of the next in the ranked word. Every label has positive mass, so the whole word is nondecreasing by transitivity and $R=0$. From now on, equality in a ratio always presupposes $E>0$.

## 2. Descents of point labels and rotation of the order

There are at most three split labels, since $\sum_i(a_i-1)\le3$. In particular there are at least two point labels. Read their positions in label order. If $j$ is the number of strict descents in this list, it has $j+1$ maximal nondecreasing runs.

A **gap** consists of the split labels between consecutive point labels, together with these points as fixed endpoints. We include a gap before the first point label and one after the last, with the missing endpoints fixed at $-\infty$ and $+\infty$ respectively. An empty gap between consecutive point labels still carries their comparison. The artificial outer comparisons cost zero. Thus the gaps partition the original adjacent comparisons, although a point label can serve as an endpoint twice.

### 2.1. An exact integer contribution

Write $a,b$ for the positions of the left and right endpoints of a gap. If $a\le b$, use the physical order. If $a>b$, read the positions in $[a,+\infty)$ first, then those in $(-\infty,a)$, preserving the order within each part. Call this the rotated order. For $\chi(x)=\mathbf1_{\{x\ge a\}}$, its strict inversion indicator is

$$
 I_{\rm rot}(x,y)=\mathbf1_{\{x>y\}}-\chi(x)+\chi(y).
$$

For two points on the same side the correction vanishes. Going from high to low removes one inversion and going from low to high adds one. The identity also holds at $x=y$ and puts $a$ itself on the high side. The corrections telescope from $a$ to $b$ to give $-\chi(a)+\chi(b)=-1$ for every realization in a descending gap.

In either local order the endpoints are nondecreasing. In a rotated gap the local interval between them consists of the high part $[a,+\infty)$ followed by the low part $(-\infty,b]$. The open interval $(b,a)$ is excluded. In a gap with $a\le b$ the admissible interval is the ordinary $[a,b]$. Inequalities between positions within a local problem refer to its local order.

### 2.2. How separate local choices give a bound on $T$

For a gap $g$, let $d_g$ be the minimum total mass of its internal labels that must be deleted to put the remaining atoms in local order while retaining both endpoints. This requires every retained atom to lie in the admissible interval and all retained positions to be nondecreasing by label. Whole atoms may be retained or deleted. The endpoints carry no deletion charge. Define $e_g$ as the sum of the local strict inversion probabilities including the endpoint comparisons, before any deletion. For an empty gap both $d_g$ and $e_g$ are zero, including after rotation in the case of an adjacent descent.

Write $D=\sum_g d_g$ and $e=\sum_g e_g$. Rotation gives the energy identity in

$$
 \boxed{\displaystyle
 E=j+e,\qquad (j+1)T\ge n-D,\qquad
 R\le\frac{nj+D}{j+1},\qquad 0\le D\le3.}
 \tag{P2}
$$

For the retention inequality, choose a minimizing deletion in each gap. In a gap between points in the same run, insert its retained atoms between the two points. Assign an outer gap to the run at that end. In a rotated gap attach the retained high part to the end of the run on the left and the retained low part to the beginning of the run on the right. These assignments are disjoint. The order in the gap ensures that the high part precedes the low part in label order, with a label possibly contributing to both. In each individual run the assigned atoms are a realizable nondecreasing subsequence in the original physical order. This remains true when the run consists of a single point with assignments on both sides.

Count each point label once. The sum of the $j+1$ resulting run weights is $n-D$, and each is at most $T$ by Section 1.3. Different runs may use different global cuts. Finally, erasing all the split labels is always locally feasible, so $D$ is at most their number.

## 3. Local deletion estimates

We shall compare the total local deletion with the increasing function

$$
 \boxed{\displaystyle
 \omega(x)=
 \begin{cases}
 x^2&0\le x\le1/3,\\[2pt]
 (7x-1)/12&1/3\le x\le1,\\[2pt]
 x/2&1\le x\le3 .
 \end{cases}}
 \tag{P3}
$$

The pieces agree at $1/3$ and $1$, with values $1/9$ and $1/2$. Their slopes are bounded above by $2/3$, so $\omega$ is $2/3$-Lipschitz. On $[0,3]$ we have

$$
 x^2/6\le\omega(x)\le\psi(x),\qquad
 \psi(x)=\min(x^2,x/2).
$$

For the upper comparison on the middle interval use $12x^2-7x+1=(3x-1)(4x-1)\ge0$ and $7x-1\le6x$. For the lower one, $7x-1-2x^2$ is concave and positive at the endpoints of that interval. On the last interval use $x\le3$.

**Local estimate.** The ordinary bound is

$$
 \boxed{\displaystyle e\ge\omega(D).}
 \tag{P4}
$$

If it fails, the only possibility is

$$
 \boxed{\begin{gathered}
 \text{Three consecutive split labels, each with exactly two atoms,}\\
 D>2,\qquad e\ge1 .
 \end{gathered}}
 \tag{P5}
$$

We call the case in which (P4) holds the ordinary case. We use (P5) for the remaining case. The weaker inequalities in (P5) can also hold when (P4) holds. Section 6.2 gives a family for which (P4) actually fails.

### 3.1. One internal label

In the local order write $a\le b$ for the fixed endpoints and $X$ for the internal sample. Then

$$
 d_g=e_g=\Pr(X<a)+\Pr(X>b).
$$

Exactly the atoms outside $[a,b]$ must be removed. This covers two, three or four atoms, a missing endpoint, and a singleton admissible interval. If all split labels are pairwise nonconsecutive, $e=D$.

In this last case a useful stronger result follows directly from (P2). When $j=0$ and $E>0$, $R^2/E\le D\le3<n^2/4$. When $j\ge1$,

$$
 n^2j(j+D)-(nj+D)^2=D\bigl(n(n-2)j-D\bigr)\ge0,
$$

and $R^2/E\le n^2j/(j+1)^2\le n^2/4$.

### 3.2. Two internal labels

For two adjacent split labels at least one has exactly two atoms. Reverse the local order and the label order together if needed so that the second sample $V$ has two atoms. Denote the sample from the first label by $U$. Local reversal preserves costs and feasible weights by reversing each pair and its order. We prove

$$
 \boxed{\displaystyle e_g\ge\psi(d_g)=\min(d_g^2,d_g/2).}
 \tag{P6}
$$

**Both atoms admissible.** Let $v_1<v_2$ have masses $p,1-p$ and set

$$
 x_i=\Pr(U<a)+\Pr(U>v_i),\qquad
 h=x_2,\quad A=x_1-x_2\ge0,\quad y=\min(A,p).
$$

Conditioning on $V$ gives $e_g=h+pA$. Keeping both atoms of $V$ costs $x_1$ in deletions of $U$. Keeping just $v_2$ costs $p+x_2$ in total. Thus $d_g\le h+y$ and $e_g\ge h+y^2$. The function $\psi$ is nondecreasing and $1$-Lipschitz, since it is $x^2$ up to $1/2$ and $x/2$ afterwards. It follows that

$$
 e_g\ge h+\psi(y)\ge\psi(h+y)\ge\psi(d_g).
$$

For use at equality, the corresponding bound with $\omega$ gives
$e_g\ge\omega(d_g)+h/3$.

**Exactly one atom outside.** Denote its mass by $p$ and the other position by $v$. Conditional on an outside position the sum of the local costs is at least one. If that position is below $a$, then for each value of $U$ at least one of the comparisons from $a$ to $U$ and from $U$ to the outside position is inverted. If it is above $b$, the last comparison is inverted. At $v$ the cost is $x=\Pr(U<a)+\Pr(U>v)\in[0,1]$. Deleting the outside atom and matching $U$ to $v$ gives

$$
 e_g\ge p+(1-p)x,\qquad d_g\le p+x.
$$

The difference $2[p+(1-p)x]-(p+x)=p(1-x)+x(1-p)$ is nonnegative. This gives $e_g\ge d_g/2$.

**Both atoms outside.** The same conditional argument gives $e_g\ge1\ge d_g/2$. This proves (P6), allowing the other label to have three atoms and the two outside positions to lie on different sides.

### 3.3. Three internal labels with both central atoms admissible

Three consecutive split labels exhaust the budget for extra atoms. Each has two atoms. Denote the samples in local label order by $U,V,W$. In this subsection the positions $v_1<v_2$ of $V$ both belong to the local interval $[a,b]$. Write $p,q$ for their masses, so $p+q=1$. Reversing both local orders if necessary, assume $p\le q$. Put

$$
 \begin{aligned}
 x_k&=\Pr(U<a)+\Pr(U>v_k),&
 z_k&=\Pr(W<v_k)+\Pr(W>b),\\
 h&=x_2+z_1,&
 A&=x_1-x_2,\qquad B=z_2-z_1.
 \end{aligned}
$$

Here $h,A,B$ are nonnegative. The two differences measure the masses of $U$ and $W$ between the central positions. The conditional costs at $v_k$ are $x_k+z_k$, so $e_g=h+pA+qB$.

If we retain both central atoms we may delete $x_1+z_2$ from the outside labels. Retaining only $v_1$ costs $x_1+z_1+q$ and retaining only $v_2$ costs $x_2+z_2+p$. In each choice the retained positions of $U$ precede those of $W$. These three feasible choices give

$$
 \boxed{\displaystyle d_g\le h+y,\qquad
 y=\min(A+B,A+q,B+p).}
 \tag{P7}
$$

This is an upper bound on the optimum, so a possible fourth choice deleting all of $V$ causes no difficulty. We have $h+y\le x_1+z_2\le2$.

**Minimization for $0\le y\le1$.** From $A+B\ge y$ and $B\ge(y-p)_+$, where $t_+=\max(t,0)$, we get

$$
 pA+qB=p(A+B)+(1-2p)B
 \ge py+(1-2p)(y-p)_+.
$$

For $p\ge y$ the last expression is at least $y^2$. On $0\le p\le\min(y,1/2)$ it equals

$$
 y-(1+y)p+2p^2
 =y-\frac{(1+y)^2}{8}+2\left(p-\frac{1+y}{4}\right)^2 .
$$

For $y\le1/3$ the vertex lies at or to the right of $y$, so the minimum on this interval is $y^2$ at $p=y$. For $1/3\le y\le1$ the vertex belongs to the interval. At this minimum $y^2-\bigl(y-(1+y)^2/8\bigr)=(3y-1)^2/8\ge0$. Thus

$$
 pA+qB\ge
 \begin{cases}
 y^2&0\le y\le1/3,\\
 y-(1+y)^2/8&1/3\le y\le1 .
 \end{cases}
$$

The second expression exceeds its chord in the interior, with exact difference

$$
 y-\frac{(1+y)^2}{8}-\frac{7y-1}{12}
 =\frac{(3y-1)(1-y)}{24}.
$$

For $0<y<1/3$ the unique minimizing mass is $p=y$. Equality then requires $A+B=y$ and $B=0$, since $p>0$ and $1-2p>0$.

**The range $y\ge1$.** The inequalities $A\ge y-q$ and $B\ge y-p$ give

$$
 pA+qB\ge y-2pq\ge y-\frac12\ge\frac y2 .
$$

Consequently $pA+qB\ge\omega(y)$ in every case. We record the slack in the estimate. Since $d_g\le h+y$,

$$
 e_g-\omega(d_g)\ge
 \frac h3+\bigl(pA+qB-\omega(y)\bigr)
       +\bigl(\omega(h+y)-\omega(d_g)\bigr)\ \ge\ 0 .
$$

Here the first term comes from the Lipschitz constant $2/3$. The last term is strictly positive if $d_g<h+y$. In particular, if $0<d_g<1/3$ and $e_g=d_g^2$, we must have $h=0$, $p=A=y=d_g$ and $B=0$ in the chosen orientation.

**Outer measures of smaller mass.** We will need this argument once with both endpoints absent. For two finite measures $\mu,\nu$, define

$$
 \mathcal I(\mu,\nu)=\iint\mathbf1_{\{x>y\}}\,d\mu(x)\,d\nu(y).
$$

Allow $U,W$ to denote finitely supported nonnegative measures of mass at most one, and keep $V$ a two-atom probability measure. Use $U((v_k,+\infty))$ and $W((-\infty,v_k))$ as $x_k,z_k$, and $\mathcal I(U,V)+\mathcal I(V,W)$ as the cost. The three deletions in (P7) use the actual masses, with no normalization of $U,W$. All the preceding identities and inequalities still hold, including the equality restrictions. In this application $V$ is entirely admissible and the only comparisons are the two internal ones.

### 3.4. A central atom outside the interval

If just one central atom lies outside $[a,b]$, now write $p$ for its mass, without the restriction $p\le1/2$. For a central position $v<a$ the first two comparisons have conditional cost at least one, because either $a>U$ or $U>v$. For $v>b$ the last two comparisons give the same conclusion. At the remaining position the conditional cost $x$ is the sum of the masses of the two outer labels incompatible with keeping that position and the endpoints. Thus $0\le x\le2$ and

$$
 d_g\le p+x,\qquad e_g\ge p+(1-p)x .
$$

For $p+x\le2$ we have $2px\le(p+x)^2/2\le p+x$. Hence $p+(1-p)x\ge(p+x)/2$. For $p+x>2$ we have $x>1$ and $p+(1-p)x\ge1$. If both central atoms lie outside, both conditional costs are at least one. We have proved

$$
 \boxed{\displaystyle e_g\ge\min(d_g/2,1).}
 \tag{P8}
$$

In particular, $d_g\le2$ gives $e_g\ge\omega(d_g)$, whereas $d_g>2$ gives $e_g\ge1$. These arguments include outside atoms in the excluded middle interval of a rotated gap.

### 3.5. Summing over gaps

There can be at most one gap with two or more internal labels. If it has three, every other gap is empty and Sections 3.3–3.4 give (P4) or (P5). If it has two, write $t$ for the total deletion in the remaining one-label gaps. They add exactly $t$ to the energy. Thus

$$
 e\ge\omega(d_g)+t\ge\omega(D)+t/3.
$$

When all nonempty gaps have one internal label, Section 3.1 already gives (P4). This finishes the local estimate.

## 4. The global bound outside the exceptional five-label case

### 4.1. The ordinary case with $j\ne1$

By (P2)–(P4), $E\ge j+D^2/6$. Cauchy–Schwarz applied to $(n\sqrt j,\sqrt6)$ and $(\sqrt j,D/\sqrt6)$ gives

$$
 \frac{R^2}{E}\le\frac{n^2j+6}{(j+1)^2}.
$$

For the nonnegative integers $j\ne1$ and $n\ge5$,

$$
 (n^2+1)(j+1)^2-4(n^2j+6)
 =n^2(j-1)^2+(j+1)^2-24\ge2.
$$

The upper bound is therefore strict. This argument includes $j=0$ and only divides by the positive energy $E$.

### 4.2. The ordinary case with one descent

Now $R\le(n+D)/2$ and $E\ge1+\omega(D)$. For every $n\ge5$ and every $0\le x\le3$ we have

$$
 \boxed{\displaystyle (n+x)^2\le(n^2+1)(1+\omega(x)).}
 \tag{P9}
$$

Indeed, the right side minus the left is $(nx-1)^2$ on $[0,1/3]$. On $[1/3,1]$ it is concave, with positive endpoint values $(n/3-1)^2$ and $(n^2+1)/2-2n$. On $[1,3]$ the difference is

$$
 1+x\left(\frac{n^2+1}{2}-2n-x\right)\ge1 ,
$$

since the parenthesis is nonnegative even for $n=5$. Hence (P9) gives the bound, with equality in the scalar inequality precisely at $x=1/n$.

It follows that **in the ordinary case** equality in Theorem 1 requires

$$
 \boxed{\displaystyle j=1,\qquad D=\frac1n,\qquad
 e=\frac1{n^2},\qquad T=\frac{n-1/n}{2}.}
 \tag{P10}
$$

Indeed both the energy estimate and the retention estimate must be exact. The scalar inequality (P9) will also be useful with a different argument $x$ in Section 5. Its use there does not imply (P10).

### 4.3. The exceptional case for $n\ge6$

Under (P5) all split labels occur in a single triple. From the $n-3$ point labels alone and the energy identity we have

$$
 T\ge\left\lceil\frac{n-3}{j+1}\right\rceil,\qquad E\ge j+1 .
$$

For $j=0$ this yields $R^2/E\le9<(n^2+1)/4$. For $j=1$ and $n=6$ we have $T\ge2$ and $R^2/E\le8<37/4$. For $j=1$ and $n\ge7$ we obtain

$$
 \frac{R^2}{E}\le\frac{(n+3)^2}{8},\qquad
 \frac{n^2+1}{4}-\frac{(n+3)^2}{8}=\frac{(n-7)(n+1)}8 .
$$

For $j=2$ the upper bound is $(2n+3)^2/27<(n^2+1)/4$, since $11n^2-48n-9>0$ for $n\ge6$. For $j\ge3$ it suffices that $E\ge4$ and $R\le n$.

### 4.4. Exclusion of equality for seven labels in the exceptional case

The remaining possibility for equality at $n\ge6$ in this case is $n=7$, $j=1$, $T=2$, $E=2$. Here $e=1$ and (P2) implies $D=3$. All atoms of the three internal labels $U,V,W$ are outside their local admissible interval. A single admissible atom of positive mass could otherwise be kept with the endpoints, giving $D<3$.

If the gap has descending endpoints $a>b$, all its atoms lie in $(b,a)$ in the physical order. The comparisons $a>U$ and $W>b$ already contribute two to the original energy. The internal comparisons therefore have zero cost, so all three labels can be retained in order, contradicting $T=2$.

If the gap has finite endpoints $a\le b$, call positions above $b$ high and positions below $a$ low. These exhaust the internal atoms. Read the high positions first, then the low positions, using this order on the three internal labels alone. The sum of their two new inversion costs is

$$
 \Pr(U>V)+\Pr(V>W)-\Pr(U>b)+\Pr(W>b)=e-1=0 .
$$

Here the endpoint costs in the original gap are $\Pr(U<a)=1-\Pr(U>b)$ and $\Pr(W>b)$, and every other gap has zero local cost. All three labels have positive mass. Thus their positions are ordered in this new order. We can retain the high portions together with $a$ in one physical subsequence and the low portions together with $b$ in another. Their weights add to five, contrary to $2T=4$.

If one endpoint is missing, all atoms lie beyond the other endpoint on the same forbidden side. The comparison there uses the entire local cost of one. The three internal labels are again completely ordered. This excludes equality in all the exceptional cases with $n\ge6$.

## 5. The exceptional case for five labels

There are two point labels and three consecutive two-atom labels. We have $j=0$ or $j=1$. Up to reflection the positions and samples in label order have one of the forms

$$
 (a,U,V,W,b),\qquad (c_0,a,U,V,W).
$$

The letters $a,b,c_0$ here denote deterministic positions. Reflection preserves the descent count. In a descending gap it interchanges the two admissible parts and reverses their order, so it preserves the best retention with both ends fixed. In particular it preserves $D$ and $e$. In this section all comparisons in probabilities use the original physical order.

### 5.1. No descent, with a point at each end

For $j=0$ we have $E\ge1$ and $T\ge2$. If $T\ge5/2$, then $R^2/E\le25/4<13/2$. In the rest of the no-descent analysis write

$$
 T=2+z,\qquad 0\le z<1/2.
$$

First suppose $a\le b$ in the first configuration. For a central position $v$ of mass $p_v$, let $E_v$ denote the total energy conditional on $V=v$. If $v<a$, the first two comparisons together cost at least one. The central atom, the portion $v\le W\le b$ and the right endpoint give a feasible subsequence. Thus

$$
 \Pr(v\le W\le b)\le T-1-p_v,\qquad
 E_v\ge1+1-\Pr(v\le W\le b)\ge3+p_v-T .
$$

For $v>b$, retain the left endpoint, the part $a\le U\le v$ and the central atom. The last two comparisons then cost at least one in total, giving the same bound on $E_v$. If $a\le v\le b$, both endpoints, the two compatible outer portions and $v$ can be retained together. In that case

$$
 E_v=2-\Pr(a\le U\le v)-\Pr(v\le W\le b)\ge4+p_v-T.
$$

Averaging and using the two central atoms gives $E\ge3-T+\sum_v p_v^2\ge3/2-z$. Therefore

$$
 \frac{13}{2}E-R^2\ge\frac34-\frac z2-z^2>0 .
$$

### 5.2. No descent, with two points at the beginning

Now $c_0\le a$. Define

$$
 h_a=\Pr(U\ge a),\qquad q=\Pr(V\ge a),\qquad D_0=1-2z .
$$

The two initial points can be retained with the part at or above $a$ of any one later label. Hence

$$
 h_a,\ q,\ \Pr(W\ge a)\ \le z,\qquad
 0<D_0\le1,\qquad R=\frac{5+D_0}{2}.
$$

**A positive mass $q$.** Since $0<q<1/2$, $V$ has one atom $v_+\ge a$ of mass $q$ and one $v_-<a$ of mass $1-q$. Write $E_+,E_-$ for the corresponding conditional energies. At $v_+$ put

$$
 x_+=\Pr(a\le U\le v_+),\qquad y_+=\Pr(W\ge v_+).
$$

The initial two points and these portions with the atom at $v_+$ show that $x_++q+y_+\le z$. Therefore $E_+=2-x_+-y_+\ge2-z+q$.

At $v_-$ put

$$
 x_-=\Pr(v_-<U<a),\qquad y_-=\Pr(W<v_-).
$$

The part $U\le v_-$, the atom at $v_-$ and the part $W\ge v_-$ give

$$
 (1-h_a-x_-)+(1-q)+(1-y_-)\le T .
$$

Since $h_a\le z$, this implies $x_-+y_-\ge(D_0-q)_+$. Also $E_-=(1-h_a)+(h_a+x_-)+y_-=1+x_-+y_-$. Thus

$$
 E-1\ge F=q(1-z+q)+(1-q)(D_0-q)_+ .
$$

The following remainders show strictness, including the junction $q=D_0$.

$$
 2F-D_0=
 \begin{cases}
 (D_0-q)(1-q)+3q^2 & q\le D_0,\\
 (q-D_0)+qD_0+2q^2 & q\ge D_0 .
 \end{cases}
$$

Both are positive for $q>0$ in the indicated ranges. Consequently $E>1+D_0/2\ge1+\omega(D_0)$, and (P9) with $n=5$ and $x=D_0$ proves strict inequality.

**Zero mass $q$.** All of $V$ lies below $a$. Denote the restriction of the law of $U$ to $(-\infty,a)$ by $U_0$, of mass $1-h_a$. Use $V,W$ also for their laws when writing $\mathcal I$. The cost of $a>U$ is $1-h_a$ and the part of $U$ at or above $a$ contributes exactly $h_a$ against $V$. Hence

$$
 E=1+\mathcal I(U_0,V)+\mathcal I(V,W).
$$

Let $T'$ be the maximum ordered weight of the three measures $U_0,V,W$, without endpoints. Since $T'\le T$, their required deletion $d'$ satisfies

$$
 d'=3-h_a-T'\ge3-h_a-T=1-h_a-z\ge D_0 .
$$

Section 3.3 with the outer subprobability measure $U_0$ gives $E\ge1+\omega(d')\ge1+\omega(D_0)$. Inequality (P9) proves the upper bound. It also locates every possible equality in this case. Strict increase of $\omega$, equality in the deletion inequalities, and equality in (P9) imply

$$
 D_0=d'=\frac15,\qquad h_a=z=\frac25,\qquad
 T'=T=\frac{12}{5},\qquad E=\frac{26}{25}.
$$

For clarity we identify the local order forced by this equality. The two atoms of $U$ now consist of one atom of mass $3/5$ below $a$ and one of mass $2/5$ above it. By the equality conditions of Section 3.3, one of the outer measures supplies mass exactly $1/5$ between the two positions of $V$. The sole atom of $U_0$ cannot do this. The mass must come from $W$, so the orientation used in Section 3.3 is reversed. In the physical order the three measures thus read

$$
 U_{3/5},\quad V_{4/5},\quad W_{1/5},\quad V_{1/5},\quad W_{4/5}.
$$

Indeed, in the reversed orientation the zero term $h$ and the condition $B=0$ in Section 3.3 put all of $U_0$ before the first $V$ in physical order and the remaining $W$ after the last $V$. The last $W$ is below $a$ since $\Pr(W\ge a)\le z=2/5$. The initial point $c_0$ can be interspersed among these positions subject to the global retention constraint. Section 7 incorporates this case into the classification.

### 5.3. One descent

Here $E\ge2$. If $T\ge7/5$, then $R^2/E\le(18/5)^2/2=162/25<13/2$. Otherwise put

$$
 T=1+z,\qquad 0\le z<2/5 .
$$

Consider two adjacent two-atom labels with samples $X,Y$. Suppose $X$ has positions $x_1<x_2$ with masses $1-t,t$. Retaining all of $X$ followed by the portion $Y\ge x_2$ gives $\Pr(Y<x_2)\ge1-z$. Retaining only $x_1$ from $X$ followed by $Y\ge x_1$ gives $\Pr(Y<x_1)\ge1-t-z$. Thus

$$
 \boxed{\displaystyle
 \Pr(X>Y)\ge t(1-z)+(1-t)(1-t-z)
 =\frac34-z+(t-1/2)^2\ge\frac34-z .}
 \tag{P11}
$$

A negative lower bound for the second tail still gives the displayed inequality.

If $c_0>a$ in the second configuration, these points contribute one. Retention with $a$ alone implies $\Pr(U\ge a)\le z$. Using (P11) twice gives

$$
 E\ge1+(1-z)+2(3/4-z)=7/2-3z .
$$

It remains to consider $a>b$ in the first configuration. Write $u=\Pr(U\ge a)$ and $w=\Pr(W\le b)$. Both are at most $z$ by retaining the corresponding endpoint. If either is zero, the two endpoint costs add to at least $2-z$ and the same bound $7/2-3z$ follows.

Suppose $u,w>0$. Each of $U,W$ then has one remaining atom of mass at least $1-z$. Both remaining positions belong to $(b,a)$. For example, the remaining $U$ is below $a$, and if it were at or below $b$ it could be retained together with $b$, giving at least $2-z>1+z$. The argument for $W$ uses $a$. A largest atom $v_*$ of $V$ has mass at least $1/2>z$ and must also be in $(b,a)$ by the same endpoint tests. The three specified atoms cannot occur in nondecreasing order, since their weight would be at least $2(1-z)+1/2>1+z$.

For every central position $v$,

$$
 \Pr(U>v)+\Pr(v>W)\ge u+w .
$$

Inside $(b,a)$ this follows from the two outside portions. At $v\le b$ the first probability is one and at $v\ge a$ the second is one, each sufficient since $u+w\le2z<1$. At $v_*$ at least one of the two remaining large outer atoms contributes an inversion in addition to the outside portions. This adds at least $1-z$ to that conditional bound. Averaging and restoring the endpoint costs gives

$$
 E\ge(2-u-w)+(u+w)+\frac{1-z}{2}=\frac52-\frac z2 .
$$

The earlier bound $7/2-3z$ is at least this large for $z\le2/5$. Consequently

$$
 \frac{13}{2}E-R^2\ge\frac14+\frac{19}{4}z-z^2>0 .
$$

This completes the upper bound in Theorem 1. The only possible equality outside the ordinary case is the one in Section 5.2 with $q=0$, or its reflection.

## 6. Attainment and the need for the exceptional case

### 6.1. Distinct positions for both parities

Write

$$
 m=\lfloor n/2\rfloor,\qquad s=m+1,\qquad
 d=\frac1n,\qquad c=\frac{n-2m+d}{2},\qquad T_*=\frac{n-d}{2}.
$$

Thus $c=d/2$ for even $n$ and $c=(1+d)/2$ for odd $n$. In particular $0<c<1$ and $0<d<1$. With the mass convention of Section 1.3, form two words

$$
 \begin{aligned}
 L&=(s_{1-c},\,s+1,\ldots,n),\\
 H&=(1_{1-d},\,2_d,\,1_d,\,2_{1-d},\,3,\ldots,m,\,s_c).
 \end{aligned}
$$

The range $3,\ldots,m$ is empty for $m=2$. Place $L$ followed by $H$ at successive distinct integers. Each label has total mass one. The labels $1,2,s$ are distinct and each contributes one extra atom. This uses exactly $n+3$ positive atoms.

The whole of $L$ is ordered and has weight $n-m-c=T_*$. The only inverted pair of letters in $H$ consists of $2_d$ and $1_d$. At least one of them must be omitted and deleting either suffices. The maximum ordered weight of $H$ is $m+c-d=T_*$. Any nondecreasing subsequence using letters from both words can use only label $s$, of total weight one. Hence $T_{\rm cl}=T_{\rm ho}=T_*$ for these positions.

The small inversion contributes $d^2$. All of label $m$ follows the first portion of $s$ and precedes its second portion, giving $1-c$ on the edge from $m$ to $s$. The last portion of $s$ follows all of $s+1$, giving $c$ on the next edge. There are no other adjacent inversions. We obtain

$$
 E=1+d^2,\qquad R=\frac{n+d}{2},\qquad
 \frac{R^2}{E}=\frac{(n+d)^2}{4(1+d^2)}=\frac{n^2+1}{4}.
$$

This proves attainment and completes Theorem 1.

### 6.2. An extremizer with no descent of point labels

For $n=5$ the word above at positions $1,\ldots,8$ is

$$
 \bigl(3_{2/5},\,4,\,5,\,1_{4/5},\,2_{1/5},\,1_{1/5},\,2_{4/5},\,3_{3/5}\bigr).
$$

The point labels $4,5$ occur in increasing physical order, so $j=0$. In the initial gap ending at label $4$, only the first atom of label $3$ is admissible. We therefore have

$$
 D=3-\frac25=\frac{13}{5},\qquad
 e=E=\frac{26}{25}<\omega(13/5)=\frac{13}{10}.
$$

Here $T=12/5$, $R=13/5$ and $R^2/E=13/2$. This disproves an unrestricted version of (P4) and an unrestricted assertion that every extremizer satisfies (P10). The exceptional estimate (P5) and the equality analysis in Section 5.2 are both needed.

## 7. All positive-energy equality cases

We retain the notation $m,s,d,c,T_*$ of Section 6. First assume ordinary equality. We will derive the form of the two words before imposing the constraint on their physical interleaving.

### 7.1. The only local inversion

By (P10), $e=D^2=d^2$ and $D=d<1/3$. The slack in Section 3.5 forces the total deletion in all one-label gaps to be zero. A gap with at least two internal labels must exist, since $D>0$ and otherwise $e=D$. There is exactly one such gap, and it has $d_g=d$ and $e_g=d^2$.

In the two-label case, an outside atom of the second label in the orientation of Section 3.2 would give $e_g\ge d/2>d^2$. Thus both atoms are admissible. The bound $e_g\ge\omega(d_g)+h/3$ forces $h=0$. Now $d\le y=\min(A,p)$ and $d^2=pA\ge y^2$. Hence $A=p=d$. The first label has mass $1-d$ before $v_1$, mass $d$ between $v_1,v_2$, and no mass outside $[a,v_2]$ in local order.

In the three-label case (P8) likewise excludes an outside central atom. By Section 3.3, $h=0$, $p=A=d$ and $B=0$ after a possible local reversal. The first two labels have exactly the order just described. The third has no mass before $v_2$ or beyond $b$, since $z_1=0$ and $z_2-z_1=0$.

Undoing a local reversal gives the same pattern on some consecutive labels $i,i+1$. The only inversion is between the middle two groups in the following local order.

$$
 \boxed{\displaystyle
 i_{1-d},\quad (i+1)_d,\quad i_d,\quad (i+1)_{1-d}.}
 \tag{P12}
$$

For now each entry represents the combined mass of a consecutive group of atoms of that label in the local word. All internal atoms are admissible, including the two small groups of mass $d$. The same is true in the zero-deletion gaps, because the atoms have positive mass. Deleting either small group in (P12) leaves all local orders nondecreasing and costs exactly $d$.

### 7.2. The two small groups lie on the same side

There is a single descent between point labels. Assign every atom to one of the two runs by the rule of Section 2.2 before deleting either small group. All atoms are admissible, so this assignment is defined. At this stage we record the physical order within each run. The two resulting words need not yet be nondecreasing. In the descending gap place its high part at the end of the first run and its low part at the beginning of the second. Denote by $H$ and $L$ the words of the first and second run, respectively, each read in physical order. The letters in either run retain that order in the original word. For instance all the letters inserted in an ordinary gap lie between its endpoints, and the two attachments of a rotated gap lie on the correct sides of their respective endpoints.

Consider the auxiliary concatenation $HL$. It reads the gaps in label order, each in its own local order, listing the shared point labels only once. The actual physical word can interleave $H$ and $L$. The concatenation is used only to locate the division and the inversion. Its labels are nondecreasing except for the inverted pair of groups in (P12).

Deleting either small group gives two separately realizable subsequences, one in each run. Their weights add to $n-d=2T_*$, and neither can exceed $T=T_*$. Thus for each choice both weights are exactly $T_*$. In particular the masses of the two small groups lying in $H$ are equal. In the auxiliary concatenation $H$ is a prefix, and the group $(i+1)_d$ occurs entirely before $i_d$. If any of the latter is in $H$, all of the former is in $H$. Equality of the two masses then puts both groups entirely in $H$. Otherwise neither has positive mass in $H$. This proves the same-side assertion even for groups that initially might consist of several atoms.

Reflect the line and reverse the labels together if needed to put both small groups in $H$. Under this operation the two runs exchange places, their internal orders reverse, and the high and low parts of the descending gap exchange roles. The pattern (P12) is preserved after relabelling.

### 7.3. The unique central division and the atom count

For a word $B$ let $w(B)$ be its total mass. Before deletion we now have

$$
 w(H)=T_*+d=\frac{n+d}{2},\qquad
 w(L)=T_*=\frac{n-d}{2}.
$$

The division is after both small groups in (P12). Interchanging them would sort the entire auxiliary word while leaving the two run weights unchanged. Thus $H$ contains all of labels $1,\ldots,i$ and at least mass $d$ of label $i+1$. In the sorted list of unit label masses the division is at $m+c$, strictly between $m$ and $m+1$. It cuts a single label, which is $s$. Equivalently,

$$
 s-1-d+c=T_*,\qquad n-s+1-c=T_*,
$$

and hence

$$
 \boxed{\displaystyle
 m=\lfloor n/2\rfloor,\qquad s=m+1,\qquad
 c=\frac{n-2m+d}{2},\qquad d=\frac1n .}
 \tag{P13}
$$

For even $n$, $c=d/2<d$ rules out $i=m$. For odd $n$, $c=(1+d)/2>d$ permits $i=m$. Since $i+d\le w(H)=m+c$, the possible indices are

$$
 1\le i\le
 \begin{cases}
 m-1 & n=2m,\\
 m & n=2m+1 .
 \end{cases}
$$

The sorted division, restored to the order of (P12), gives the following description. Start with

$$
 H_0=(1,\ldots,m,s_c),\qquad L=(s_{1-c},s+1,\ldots,n).
$$

In $H_0$ replace the two successive entries $i,(i+1)_\beta$ by

$$
 \boxed{\displaystyle
 i_{1-d},\quad(i+1)_d,\quad i_d,\quad(i+1)_{\beta-d},\qquad
 \beta=\begin{cases}c&i=m\text{ and }n\text{ odd},\\1&\text{otherwise}.\end{cases}}
 \tag{P14}
$$

Call the resulting word $H$. All listed masses are strictly positive. To see why each entry is exactly one atom, first suppose $i<m$. The two inversion labels need two separated portions each, and the separate label $s$ has a positive portion on each side of the division. If $i=m$ in the odd case, label $m$ needs two atoms and label $s$ needs three separate portions of masses $d,c-d,1-c$. The last two masses are equal, since $c-d=1-c=(1-d)/2$. The first two portions are separated by the letter $m_d$ in $H$ and the third lies in $L$. An atom cannot serve both runs, since the assignment is by whole positions. Within one run, groups separated by a letter of another label also require distinct positions in the ranked word. In either case the required portions already use $n+3$ positive atoms. No further subdivision is possible, either within (P12) or elsewhere. This proves necessity of the two words for ordinary equality.

### 7.4. The exceptional extremizers give the same two words

For $n=5$ in the exceptional case, Section 5.2 gives the only remaining equality possibility, up to reflection. In that section the labels in label order are $1,2,3,4,5$ at $c_0,a,U,V,W$, respectively. The atom of $U$ of mass $2/5$ is above $a$, and $c_0<a$. Thus $1,2,3_{2/5}$ occur in this physical order. The other five atoms occur in the order

$$
 3_{3/5},\ 4_{4/5},\ 5_{1/5},\ 4_{1/5},\ 5_{4/5}.
$$

Reflection turns the first list into $L=(3_{2/5},4,5)$ and the second into
$H=(1_{4/5},2_{1/5},1_{1/5},2_{4/5},3_{3/5})$. These are precisely (P13)–(P14) with $m=2$ and $i=1$. This argument uses the actual subsequences in Section 5.2 and requires no descent of the two point labels.

### 7.5. The physical order

A shuffle of $H,L$ is any interleaving that preserves each internal order. For a prefix $P$ of the physical word, including the empty and full prefixes, let $M_H(P)$ be the greatest weight of a nondecreasing subsequence of the $H$ letters in $P$. Let $M_L(P)$ be the weight of the $L$ letters in $P$. The sole inverted pair in $H$ has two equal weights $d$. The later of its letters is $i_d$. Hence

$$
 M_H(P)=w(H\cap P)-d\,\mathbf1_{\{i_d\in P\}},\qquad
 M_L(P)=w(L\cap P),
$$

where intersection means restriction to the indicated occurrences. The exact condition on the shuffle is

$$
 \boxed{\displaystyle M_H(P)\le M_L(P)\quad\text{for every prefix }P.}
 \tag{P15}
$$

**Necessity.** Every label of $H$ is at most every label of $L$. An optimal $H$ subsequence in $P$ can therefore be followed by all the $L$ letters after $P$, giving a subsequence of weight $M_H(P)+T_*-M_L(P)$. At equality this cannot exceed $T_*$. This reasoning also applies to Section 7.4.

**Sufficiency for retention.** The first letter must be the first letter of $L$, namely $s_{1-c}$, since the first $H$ letter has positive mass. In addition, every letter of $L$ must occur before the first occurrence of $s$ in $H$. Indeed, if $i<m$ then at this occurrence $M_H=T_*$ and (P15) requires the full weight of $L$. If $n$ is odd and $i=m$, the first $s$ in $H$ is $s_d$. The prefix ending there has

$$
 M_H=(m-1)+(1-d)+d=m>T_*-1 .
$$

Every proper prefix of $L$ has weight at most $T_*-1$, since the final letter of the full word $L$ has unit mass. This proves the assertion also when $s$ has three atoms.

A nondecreasing subsequence containing an $L$ letter followed by an $H$ letter can make that transition only at label $s$. The only $s$ of $L$ is the first physical letter, and by the first $s$ of $H$ all of $L$ has already appeared. Such a subsequence uses only $s$, of total weight at most one. Every other nondecreasing subsequence uses some $H$ letters followed by some $L$ letters, allowing either part to be empty. Taking the prefix ending at its last chosen $H$ letter, or the empty prefix if necessary, bounds its weight by

$$
 M_H(P)+T_*-M_L(P)\le T_* .
$$

Since $L$ itself has weight $T_*$ we get $T=T_*$.

**Sufficiency for energy.** The initial $s_{1-c}$ precedes every occurrence of $m$, contributing $1-c$ on the edge from $m$ to $s$. Every occurrence of $s$ in $H$ follows $s+1$, contributing $c$ on the edge from $s$ to $s+1$. These are the only possible inverted adjacent-label pairs between $H$ and $L$. The single inverted pair within $H$ adds $d^2$. When $i=m$ its cost is on the same edge as $1-c$ but involves a different atom of $s$. Thus $E=1+d^2$ and the ratio equals (P1).

Every allowed $i$ is realized, since placing all of $L$ before all of $H$ satisfies (P15). This proves both multiplicity possibilities for odd $n$ and the necessity of three distinct two-atom labels for even $n$.

For comparison with Section 6.2, take $n=5$ and $i=m=2$. An example in physical order is

$$
 3_{2/5},\ 4,\ 5,\ 1,\ 2_{4/5},\ 3_{1/5},\ 2_{1/5},\ 3_{2/5}.
$$

Here $s=3$ has two separate atoms of mass $2/5$ in addition to its small atom. At the first $s$ of $H$ we have $M_H=2$. The point labels $1,4,5$ have one descent, and the comparisons on edges $2$ and $3$ cost $2/5+1/25$ and $3/5$ respectively. This word attains the same value as the example with $j=0$.

### 7.6. Returning to coincident positions

For an original family, form its ranked word as in Section 1.3 and apply (P13)–(P15) in one of the two orientations. This is a necessary and sufficient test at positive energy. Equivalently, from an extremal word one may identify positions in any disjoint consecutive groups within which labels are strictly increasing, retaining the order between groups. Each such tie expands back to the same word. Strict increase prevents merging two positive atoms of one label. Conversely, each original tie produces exactly this kind of group. This completes Theorem 2.

## 8. Counting the extremal weighted words

We count words at distinct ranks, forgetting the numerical distances between the ranks. In particular we do not count the different ways of forming ties. The answer is

$$
 \boxed{\displaystyle
 \#\mathcal W_n=
 \begin{cases}
 4\binom{n}{n/2-2}& n\text{ even},\\[3pt]
 2\binom{n+1}{(n-3)/2}& n\text{ odd}.
 \end{cases}}
 \tag{P16}
$$

### 8.1. Uniqueness of the description and the two orientations

Take the orientation of (P14) first. The multiplicities identify $i$. When $i<m$ the split labels are exactly $i,i+1,s$ and all three have two atoms. For odd $n$ with $i=m$ the sole three-atom label is $s$ and the sole two-atom label is $m$. For a fixed $i$, every label below $s$ belongs to $H$, every label above $s$ belongs to $L$, and the first physical letter is the unique $s$ of $L$. All later occurrences of $s$ belong to $H$. Hence distinct shuffles satisfying (P15) give distinct words.

For even $n=2m$ the chosen orientation has two split labels at or below $m$, while its reflection has only one there. For odd $n=2m+1$ the split labels other than $s$ are all below $s$ in the chosen orientation and all above it in the reflected one. There is at least one such label. The two orientations therefore give disjoint sets of words of the same size. It suffices to count the chosen orientation and double the result.

### 8.2. The exact step thresholds

Encode an $L$ letter by an up step and an $H$ letter by a down step. Number the down steps by $r=1,\ldots,m+3$ in their original order. The number of up steps is $n-m$. If $k\ge1$ up steps have occurred, their mass is $k-c$. The weight $M_H$ after $r$ down steps depends only on $r$. Denote it by $f(r)$. Formula (P14) gives

$$
 f(r)=
 \begin{cases}
 r & 1\le r<i,\\
 i-d & r=i,\\
 i & r=i+1,\ i+2,\\
 r-2-d & i+3\le r\le m+2,\\
 T_* & r=m+3 .
 \end{cases}
$$

An empty range contributes no condition. In particular the penultimate range is empty when $i=m$. At the step $i+2$ the weight of the new small atom is exactly offset by the optimal deletion. Since $f(r)>0$ for $r\ge1$, the prefix condition states that the number of up steps by down step $r$ must be at least $\lceil f(r)+c\rceil$. Checking immediately after every down step suffices, since an up step only increases the available weight.

Define the sets of down-step indices

$$
 J_i=
 \begin{cases}
 \{i+1,i+2,m+3\} & n=2m+1,\\
 \{i,i+2,i+3,m+3\} & n=2m .
 \end{cases}
$$

Their entries are distinct by the range of $i$. For every $r$,

$$
 \lceil f(r)+c\rceil=1+r-\#\{a\in J_i:a\le r\}.
$$

Indeed the threshold before $i$ is $r+1$. At $i$ it is $i+1$ for odd $n$ and $i$ for even $n$, because $c-d$ is positive in the first case and negative in the second. At $i+1,i+2$ it is $i+1$ in both. For $i+3\le r\le m+2$ it is $r-1$ for odd $n$ and $r-2$ for even $n$. At the final down step it is $T_*+c=n-m$, the full number of up steps. Thus the first step is up and the last step is down.

Remove the first up step and the down steps of $J_i$, including the final step. The counts of remaining up and down steps are both

$$
 b=\begin{cases}m&n=2m+1,\\m-1&n=2m.\end{cases}
$$

The threshold identity says exactly that the remaining path is a Dyck path of semilength $b$, meaning that the number of down steps never exceeds the number of up steps and the two totals agree. In fact at any original down step the right side of the threshold is one plus the count of remaining down steps so far. Conversely, restore the first up step at the beginning and the final down step at the end, and reinsert the other deleted down steps at their prescribed down-step ranks. At each reinserted down step the reduced path stays at its current height, so the threshold condition holds there as well.

### 8.3. Reinsertion for a fixed Dyck path

In the reduced path let $r_0$ count the initial up steps and let $r_k$ for $1\le k\le b$ count the up steps after down step $k$ and before the next down step, or after the last down step if $k=b$. Then $r_b=0$ and $\sum_{k=0}^b r_k=b$. In both parities the possible contact indices are $1\le i\le b$.

The initial up step and final down step are restored at the ends. For odd $n$, the two further deleted down steps follow the $i$th retained down step and precede the next retained one, if present. There are $\binom{r_i+2}{2}$ ways to intersperse them with the $r_i$ up steps in that gap. For even $n$, original down step $i+1$ is the $i$th retained down step. Restore one down step in the preceding gap in any of $r_{i-1}+1$ slots, and two in the following gap as above. The two choices are independent, including $i=1$ or $i=b$. Thus the two path weights, summed over possible contacts, are

$$
 \sum_{i=1}^b\binom{r_i+2}{2}
 \quad\text{and}\quad
 \sum_{i=1}^b(r_{i-1}+1)\binom{r_i+2}{2}
$$

for odd and even $n$, respectively. Every restoration gives an admissible shuffle by Section 8.2. The known contact index and the down-step ranks recover the deletion, so each is counted once.

### 8.4. Cyclic marking

Temporarily include the index $i=0$ in both sums, with predecessor $r_b$. Consider all tuples of $b+1$ nonnegative integers with sum $b$. The increments $r_k-1$ sum to $-1$. The tuples coming from Dyck paths are exactly those for which the first $b$ partial sums are nonnegative. This follows by writing $r_0$ up steps, one down step, $r_1$ up steps, one down step, and so on, ending with $r_b$ up steps. The partial sums up to the $b$th down step are the heights there. Nonnegativity at the last down step forces $r_b=0$.

Each cyclic orbit contains exactly one such tuple. Write $S_h=\sum_{k=0}^{h-1}(r_k-1)$, including $S_0=0$. Start the rotation at $r_h$ where $S_h$ first takes the minimum of $S_0,\ldots,S_b$. A partial sum before wrapping is $S_k-S_h\ge0$ for $h<k\le b$. A wrapped partial sum before the final step is $-1+S_k-S_h\ge0$ for $0\le k<h$, by integrality and the first-minimum rule. Conversely those two inequalities force this very first minimum. No tuple can have a shorter period, since repetition would make the total $-1$ divisible by the number of repeats.

Summing over all cyclic marks of the unique good tuple in each orbit thus gives the same value as summing over all tuples with the marked index fixed at zero. The generating functions of a plain coordinate, a coordinate weighted by $r+1$, and one weighted by $\binom{r+2}{2}$ are respectively $(1-x)^{-1}$, $(1-x)^{-2}$ and $(1-x)^{-3}$. With the index zero included the two sums over all paths are therefore

$$
 \begin{aligned}
 {}[x^b](1-x)^{-b-3}&=\binom{2b+2}{b} &&(n\text{ odd}),\\
 {}[x^b](1-x)^{-b-4}&=\binom{2b+3}{b} &&(n\text{ even}).
 \end{aligned}
$$

### 8.5. Removing the mark at the root

The mark $i=0$ must be removed on the good tuples. In the even case its extra factor is $r_b+1=1$, so the same correction applies in both cases.

A good tuple is the outdegree list in preorder of an ordered rooted tree with $b$ edges. Start with one open place for the root, and fill the next place in preorder with a vertex having $r_k$ ordered children. This changes the number of open places by $r_k-1$. The partial sum condition gives at least one place until the last vertex, and the total $-1$ closes all places. The procedure and its inverse are unique.

Let $C(x)$ count these trees by edges. The root carries an ordered list of children, each giving one edge and a subtree, so

$$
 C(x)=(1-xC(x))^{-1}=1+xC(x)^2 .
$$

The cyclic argument above, without a mark, counts the good tuples as $\operatorname{Cat}_b=\binom{2b}{b}/(b+1)$, since there are $\binom{2b}{b}$ tuples and $b+1$ rotations. Thus $[x^b]C(x)=\operatorname{Cat}_b$.

The root weight $\binom{r_0+2}{2}$ counts the ways to divide its children into three consecutive lists, allowing empty lists. Each list contributes the factor $(1-xC(x))^{-1}=C(x)$. The correction is therefore

$$
 \begin{aligned}
 {}[x^b]C(x)^3
 &=[x^{b+1}]\bigl(C(x)^2-C(x)\bigr)\\
 &=\operatorname{Cat}_{b+2}-\operatorname{Cat}_{b+1}\\
 &=\binom{2b+2}{b}-\binom{2b+2}{b-1}.
 \end{aligned}
$$

The first two equalities use $xC^2=C-1$ and the last follows by substituting the binomial formula.

Subtracting the correction leaves $\binom{2b+2}{b-1}$ in the odd case. In the even case Pascal's identity gives $2\binom{2b+2}{b-1}$. Substituting $b=m$ or $b=m-1$, respectively, and doubling by Section 8.1 proves (P16) and Theorem 3.

| $n$ | $C_{n,n+3}$ | Number of weighted words |
|---:|---:|---:|
| 5 | $13/2$ | 12 |
| 6 | $37/4$ | 24 |
| 7 | $25/2$ | 56 |
| 8 | $65/4$ | 112 |
| 9 | $41/2$ | 240 |
| 10 | $101/4$ | 480 |
| 11 | $61/2$ | 990 |
| 12 | $145/4$ | 1,980 |
| 13 | $85/2$ | 4,004 |
| 14 | $197/4$ | 8,008 |
| 15 | $113/2$ | 16,016 |

## 9. Relation to the finite-budget problem

The model is that of [F, (F1)], with the closed convention of [A, Section 1]. In the finite setting the rank expansion of Section 1.3 is the word description of [F, Section 2.1]. Theorem 1 resolves the question about three extra atoms in [F, Section 17]. In particular it turns the lower bound in [F, (C5)] into an exact value. Together with [F, (B7)] this gives

$$
 C_{n,n+1}=C_{n,n+2}=\frac{n^2}{4},\qquad
 C_{n,n+3}-C_{n,n+2}=\frac14\qquad(n\ge5).
$$

By monotonicity in the budget and the construction in Section 6, the first strict excess over $n^2/4$ occurs at $n+3$. The present proof of (P1) is independent of the two smaller-budget bounds.

In the notation of [F, (F2)], at $N=n+3$ the allocation has $K=1$, quotient zero, remainder one and $A=1/2$. The correction $\mathcal P$ is $1/2$ for even $n$ and zero for odd $n$. The general lower bound [F, (S5)] therefore falls short by $1/4$ for even $n$ and is exact for odd $n$ at this budget. The equality formula [F, (F3)] assumes $N\ge10^{24}n^6$. None of the arguments here use that formula or give a general formula for intervening budgets.

For example, the even-chain word at $n=6$ from [F, Section 16.3] has labels
$(4,1,5,2,1,2,6,3,4)$ and masses $(11,10,12,2,2,10,12,12,1)/12$. This is a shuffle with $s=4$, $i=1$ and $c=1/12$. In twelfths the successive differences $M_L-M_H$ are

$$
 11,\ 1,\ 13,\ 11,\ 11,\ 1,\ 13,\ 1,\ 0 .
$$

They verify (P15). The result is $T=35/12$, $E=37/36$ and $R^2/E=37/4$. The odd-chain word of [F, (C3)] at parameter $1/n$ is the concatenation $LH$ of Section 6.

The distinction between closed and half-open cuts matters at ties. For instance, put labels $1,\ldots,n-1$ at zero and give the last label mass $1-\delta$ at zero and $\delta$ at $-1$, with $0<\delta<1$. Then $E=\delta$. In a half-open partition exactly one interval contains the point $0$. If the last interval contains $-1$ it also contains zero, and otherwise the mass at $-1$ contributes nothing. Thus at most one unit of mass can be kept, and a point label can keep its whole unit. Consequently $T_{\rm ho}=1$ and $(n-T_{\rm ho})^2/E$ is unbounded as $\delta$ tends to zero. Closed cuts at zero retain $n-\delta$. This example explains why agreement at the distinct-position witnesses does not imply a half-open upper bound for arbitrary shared positions.

### Related manuscripts

- [B] *Sharp trimming for five or more linearly ordered blocks*. Research manuscript, especially Sections 1 and 6.
- [A] *Sharp trimming on the line with atoms*. Research manuscript, especially Sections 1–3.
- [F] *Sharp constants for ordered trimming with a finite budget of labelled atoms*. English research draft, 24 December 2026, especially Sections 1, 2, 9 and 15–17.

## Corollary. The three-atom and two-atom pattern for odd chains

For odd $n=2m+1\ge5$, the number of words in $\mathcal W_n$ with one three-atom label and one two-atom label, counting both orientations, is

$$
 2\operatorname{Cat}_m=\frac{2}{m+1}\binom{2m}{m}.
$$

**Proof.** By Section 7.3 this pattern requires $i=m$ in the chosen orientation. By Section 8.2 the path has $m+1$ up steps and $m+3$ down steps. For $1\le r\le m$ the $r$th down step requires at least $r+1$ up steps before it. Thus the first step is up, all $m+1$ up steps have occurred by the $m$th down step, and the last three steps are down steps.

Removing the first up step and the last three down steps leaves $m$ steps of each kind. At the $r$th remaining down step at least $r$ up steps have occurred, so the reduced path is a Dyck path of semilength $m$. Conversely, prepend one up step and append three down steps to any such Dyck path. The first $m$ down steps meet the required thresholds, and each of the final three has all $m+1$ up steps before it. These operations are inverse. By Section 8.1 distinct shuffles give distinct words and the two orientations are disjoint. Each orientation therefore contributes $\operatorname{Cat}_m$ words. $\square$

**Audit record (24 December 2026).** The full English draft passed an independent written mathematical audit. The separate check of the odd-chain count above also passed. This manuscript has not been peer reviewed or verified in Lean. External sources have not been checked, and priority has not been established.
