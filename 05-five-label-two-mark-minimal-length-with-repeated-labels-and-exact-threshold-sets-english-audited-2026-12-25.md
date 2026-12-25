# Minimum length with repeated labels and exact level sets for a two-mark split

*Extension 5 · English research note · Work in progress · 25 December 2026*

**Status.** The two additional results in Theorems 1 and 2 have passed an independent written mathematical audit. The complete English WIP has since passed an independent mathematical audit covering the full text. As of this edition, a separate reviewer’s final comparison with the original WIP is pending. Both the independent mathematical audit and the final comparison of [A] are complete. Its availability as a publication dependency remains unconfirmed. This note has not been peer reviewed or verified in Lean. External primary sources, novelty, priority and publication dependencies remain unverified.

## Abstract

Consider a weighted word with two marked occurrences of one label. The marks share a fixed positive mass. We ask when the two words obtained by putting the entire mass at either mark determine the maximum weight of a nondecreasing subsequence by the aggregate formula (J1). With five equal row totals, exclude the marked label and its neighbors from the open interval of indices between the marks. If exactly $k$ other occurrences have the marked label, the shortest failure of (J1) has $8+k$ letters. At this length two words can agree on both aggregate optima and on all four weighted neighboring-label projections yet have different sets of admissible splits. For general words we also determine every positive split at which the optimum equals a prescribed real threshold. A nonempty sublevel interval can have two, one or no points of equality, or it can consist entirely of equality points.

## 1. The physical word and the two questions

### 1.1. Counting atoms

Use the physical order of [F, §1] and [A, §1.1]. Combine masses of the same label at the same physical position and omit zero masses. List the remaining atoms by position, expanding a tie between different labels in increasing label order. The resulting weighted sequence is the **physical word**. Its length $n$ counts the positive labelled atoms. Consecutive occurrences of the same label at **distinct** physical positions count separately, even when they have identical comparisons with every neighboring label. All words constructed below can be placed at distinct increasing ranks.

A letter $i_s$ has label $i$ and weight $s$. Fix two marked occurrences of the same label $\lambda$ at indices $e<l$. Their positions are distinct. Their weights in that order are $x,a-x$ for a fixed total $a>0$ and a positive split $0<x<a$. Every other letter has a fixed positive weight. Write $T(x)$ for the maximum weight of a subsequence with nondecreasing labels. We allow the empty subsequence.

In the five-label problem the labels are $1,\ldots,5$. A row consists of all letters of one label. If each row has the same total mass $M>0$, dividing each weight by $M$ gives five probability laws. Choose cuts $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$ and retain row $i$ on the closed interval $[c_{i-1},c_i]$. The maximum total retained mass in probability units is $T(x)/M$. Indeed, the letters retained by the cuts have nondecreasing labels. Conversely, for each internal cut $i$, take the last selected position of label at most $i$, using $-\infty$ if there is none. These cuts retain the selection and may retain additional letters.

The weighted projection on an edge $i,i+1$ is the subsequence of all occurrences of those two labels, in order and with their weights. Let $C_{i,i+1}$ sum the products of weights of all inverted pairs on this edge, with $i+1$ before $i$. For independent draws from the row laws, the strict inversion probability on that edge is $C_{i,i+1}/M^2$. The expansion of ties gives them zero cost. We abbreviate the four edges as $12,23,34,45$.

### 1.2. What is already known

The candidate orders in the five-label extremal classification satisfy specific chain and comparison conditions [F, §§1.1, 7.1, 8]. For a proposed split in that family, the chains guarantee $T(x)\ge Q$ at the prescribed target $Q$ in the mass units of [F]. The labels between the two marks are confined to one side of the marked label [F, §8.1]. In that setting the aggregate test of [A, §3] determines the attaining interval.

For general words, [A, §5.1] characterizes failure of (J1). Sections 5.2–5.4 of [A] give the minimum length four for a general word and eight for five equal rows with the gap condition in Theorem 1, allowing the number of other occurrences of the marked label to vary. Section 5.5 of [A] gives the general sublevel set $T(x)\le Q$ and its nonemptiness test.

Here we fix the number of **unmarked** occurrences of the marked label in the five-label problem. We also ask for the exact level set $T(x)=Q$ in the general problem, where no lower bound $T(x)\ge Q$ is assumed. Our examples of failure range over the broader class of physical words. They do not contradict the classification in [F].

## 2. Four conditional optima and two aggregate words

Take any finite word over an ordered alphabet with the two marks specified in §1.1. For $i,j\in\{0,1\}$ define $A_{ij}$ by selecting the first mark exactly when $i=1$ and the second exactly when $j=1$, and maximizing the weight of the selected **unmarked** letters. Both marked weights are omitted. All four states are possible because the two marks have the same label. These decisions constrain subsequences. Requiring closed cuts to exclude a particular mark may change the conditional problem [F, §8].

As in [F, (14)] and [A, §§2.1–2.2], grouping the subsequences by their two decisions gives
$$
 T(x)=\max\{A_{00},A_{10}+x,A_{01}+a-x,A_{11}+a\}. \tag{1}
$$
Extend $T$ to $[0,a]$ for comparison. A zero-weight occurrence may be deleted without changing the optimum. Thus $U=T(a)$ puts the entire mass at the earlier mark and $V=T(0)$ puts it at the later one. Neither endpoint is a positive split.

Deleting selected marks gives $A_{00}\ge\max(A_{10},A_{01})$ and $\min(A_{10},A_{01})\ge A_{11}$. Consequently
$$
 \begin{aligned}
 B&=\max\{A_{00},A_{11}+a\},\\
 U&=\max\{B,A_{10}+a\},\qquad V=\max\{B,A_{01}+a\},\\
 B&\le U,V\le B+a .
 \end{aligned} \tag{2}
$$
By (2), replacing $A_{10}+x$ and $A_{01}+a-x$ in (1) by $U-a+x$ and $V-x$ introduces only two extra terms, $B-a+x$ and $B-x$. Both are at most $B$ on $[0,a]$. This yields the unconditional identity
$$
 \boxed{T(x)=\max\{B,U-a+x,V-x\}.} \tag{3}
$$

The aggregate formula in [A] is
$$
 T(x)=\max\{\min(U,V),U-a+x,V-x\}\qquad(0\le x\le a). \tag{J1}
$$
We say that (J1) **fails** when this identity is false for some positive split. For clarity, the criterion from [A, §5.1] is
$$
 \boxed{\text{(J1) fails}\ \Longleftrightarrow\ B<\min(U,V).} \tag{4}
$$
Indeed, equality $B=\min(U,V)$ gives (J1) by (3). Under strict inequality, (2) gives $|U-V|<a$. At the crossing of the two affine terms,
$$
 x_*=\frac{a+V-U}{2}\in(0,a),\qquad
 T(x_*)=\max\left\{B,\frac{U+V-a}{2}\right\}<\min(U,V).
$$
Here $|U-V|<a$ gives $U+V-a<2\min(U,V)$, whereas the right side of (J1) is at least $\min(U,V)$. Failure therefore forces $A_{10}+a>B$ and $A_{01}+a>B$ by (2). Since $B\ge A_{11}+a$, we obtain
$$
 A_{10}>A_{11},\qquad A_{01}>A_{11}. \tag{5}
$$

## 3. The shortest failure with a prescribed number of unmarked occurrences

**Theorem 1.** Fix an integer $k\ge0$. Consider expanded physical words on five labels with the same positive mass in every row. Let exactly $k$ unmarked letters have the marked label $\lambda$. Impose the gap condition
$$
 |\lambda_i-\lambda|>1\quad\text{for every index }e<i<l,
$$
where $\lambda_i$ is the label at index $i$. This condition concerns the open **index** interval in the expanded word, including any intervening entries from a tie. Among these words the minimum length for failure of (J1) is
$$
 \boxed{n_{\min}(k)=8+k.} \tag{6}
$$
The minimum ranges over orders and positive weights, including the choice of the combined mass $a$. Each individual test of (J1) keeps $a$ fixed. At the minimum length there are two words with the same $a$, the same $A_{00}$, the same $U,V$ and identical weighted projections on every neighboring pair for each $x$, but with different sets of positive splits at threshold $4$ in row mass two.

### 3.1. A lower bound independent of the number of other letters

We give the counting argument in full. The singleton argument from [A, §5.4] applies at **any** length. We show how to use it separately on rows 4 and 5 and on rows 1 and 2.

If no intervening label is larger than $\lambda$, a subsequence taking only the first mark among the two can insert the second. Every selected intervening label must equal $\lambda$. This gives $A_{10}=A_{11}$. If no intervening label is smaller, insertion of the first mark gives $A_{01}=A_{11}$. Thus (5) requires intervening labels on both sides. The gap condition now forces $\lambda=3$, and both 1 and 5 must occur in the gap. They are its only possible labels.

Normalize every row to mass one, rescaling $a$ and all weights together. This preserves all strict comparisons by homogeneity. Suppose that rows 4 and 5 each contain a single atom. Let $u$ be the maximum weight before the first mark on labels at most 3 and $v$ the maximum weight after the second mark on labels at least 3. In both definitions the selection is nondecreasing. Selections attaining $u$ and $v$ concatenate through the two marks, and no intervening letter can contribute when both marks are taken. Hence
$$
 A_{11}=u+v.
$$

To exceed $u+v$ in state $10$, an optimal selection must use a 5 in the gap. From that 5 onward it can use only 5's. The contribution after the first mark is therefore at most one. It follows that
$$
 u+v<A_{10}\le u+1,\qquad v<1.
$$
The unique 4 would give $v\ge1$ if it followed the second mark. The gap excludes it, so it precedes the first mark. The unique 5 lies in the gap. Selecting the 4 and the 5 gives $A_{00}\ge2$.

After the second mark, every letter eligible for $v$ is now an unmarked 3. Thus $v\le1-a$. By (5), an optimal selection in state $01$ must use a 1 in the gap. Every letter selected before the second mark must then be a 1, with total weight at most one. We conclude that
$$
 A_{01}+a\le1+v+a\le2\le A_{00}\le B.
$$
Equation (2) gives $V=B$, contradicting (4).

Reversing the order and replacing each label $i$ by $6-i$ exchanges the marks and the aggregate optima and sends $x$ to $a-x$. It preserves the gap condition and failure of (J1). The same argument therefore excludes simultaneous singletons in rows 1 and 2. If $n_i$ counts the letters of row $i$, then
$$
 n_1+n_2\ge3,\qquad n_3=2+k,\qquad n_4+n_5\ge3.
$$
This proves $n\ge8+k$.

### 3.2. Two words at the minimum length

Use row mass two. For $k\ge1$, choose $0<\varepsilon<1$ and let $P_k$ be $k$ successive letters $3_{\varepsilon/k}$ at distinct positions. For $k=0$, set $\varepsilon=0$ and take the empty prefix $P_0$. In both cases put $a=2-\varepsilon$. The marks are the two displayed 3's following the prefix. Define
$$
 \begin{aligned}
 \mathsf{X}_k&=P_k\quad 4_1\quad 2_1\quad 3_x\quad 1_2\quad 5_2\quad 3_{a-x}\quad 4_1\quad 2_1,\\
 \mathsf{Y}_k&=P_k\quad 4_1\quad 2_1\quad 1_2\quad 5_2\quad 3_x\quad 3_{a-x}\quad 4_1\quad 2_1 .
 \end{aligned} \tag{7}
$$
Each word has length $8+k$. The third row has weight $\varepsilon+a=2$. The first and last rows each have a single letter of weight two, and each of the other two rows has two unit letters. The gap in $\mathsf{X}_k$ contains just 1 and 5. The gap in $\mathsf{Y}_k$ is empty. The two consecutive marks of $\mathsf{Y}_k$ occupy distinct physical positions, as do the successive letters of $P_k$.

Deleting both marks gives the same word in each case. The 1 and 5 together give weight four. A selection using the 1 can take nothing earlier and at most two more units from the decreasing tail $5_2,4_1,2_1$. A selection skipping the 1 takes at most $\varepsilon$ from $P_k$, at most one unit from $4_1,2_1$ and at most two from the tail. Its weight is at most $\varepsilon+3<4$. Hence $A_{00}=4$.

In $\mathsf{X}_k$, the best prefix on labels at most 3 before the first mark has weight $\max\{\varepsilon,1\}=1$. The best suffix on labels at least 3 after the second has weight one. Consequently $A_{11}=2$. In state $10$, taking the 5 in the gap allows the earlier 2 and precludes both letters of the suffix. The optimum is three, since skipping the gap gives at most two. In state $01$, taking the 1 in the gap precludes the earlier prefix and allows the later 4. This also gives three, with at most two available on skipping the gap.

In $\mathsf{Y}_k$, all three states selecting at least one mark permit the same prefix and suffix because the marks are adjacent. The prefix optimum on labels at most 3 is two, attained by the 1 alone. Skipping it leaves a choice between the initial 3's and the earlier 2. The suffix optimum on labels at least 3 is one. The table records the resulting conditional and aggregate optima.

| Word | $(A_{00},A_{10},A_{01},A_{11})$ | $B$ | $U=V$ |
|---|---|---:|---:|
| $\mathsf{X}_k$ | $(4,3,3,2)$ | $4$ | $5-\varepsilon$ |
| $\mathsf{Y}_k$ | $(4,3,3,3)$ | $5-\varepsilon$ | $5-\varepsilon$ |

By (1),
$$
 \begin{aligned}
 T_{\mathsf{X}_k}(x)&=\max\{4,3+x,5-\varepsilon-x\},\\
 T_{\mathsf{Y}_k}(x)&=5-\varepsilon .
 \end{aligned} \tag{8}
$$
As $5-\varepsilon>4$, (4) gives failure of (J1) for $\mathsf{X}_k$. This attains (6). In $\mathsf{X}_k$ both $T(x)\le4$ and $T(x)=4$ have precisely the solution set
$$
 [1-\varepsilon,1]\subset(0,a). \tag{9}
$$
Both sets are empty in $\mathsf{Y}_k$. At $k=0$ the interval reduces to $\{1\}$ and (7) recovers the two eight-letter words in [A, §5.3]. For $k\ge1$ the interval has positive length.

### 3.3. What the neighboring projections retain

Moving the first mark across the 1 and the 5 changes no comparison with a 2 or a 4. For each positive split the two words give the following common projections and costs.

| Edge | Common weighted projection | Inverted products |
|---|---|---:|
| $12$ | $2_1\quad 1_2\quad 2_1$ | $1\cdot2=2$ |
| $23$ | $P_k\quad 2_1\quad 3_x\quad 3_{a-x}\quad 2_1$ | $2\varepsilon+a=2+\varepsilon$ |
| $34$ | $P_k\quad 4_1\quad 3_x\quad 3_{a-x}\quad 4_1$ | $1\cdot a=2-\varepsilon$ |
| $45$ | $4_1\quad 5_2\quad 4_1$ | $2\cdot1=2$ |

On edge $23$ each prefix letter precedes both 2's, while the marked mass precedes just the last 2. On edge $34$ only the first 4 precedes the marked mass, and neither 4 precedes the prefix. The vector in probability units is therefore
$$
 \frac14(2,2+\varepsilon,2-\varepsilon,2).
$$
The masses and retention thresholds themselves are divided by two in those units. The common projections and aggregate values leave $A_{11}$ undetermined, which accounts for the different split sets in (8)–(9). $\square$

## 4. Equality at an arbitrary real threshold

Return to any finite word on an ordered alphabet as in §2. There are no row or gap restrictions in this section. Let $Q$ be any finite real number and put
$$
 \begin{aligned}
 d_e&=U-Q,\qquad d_l=V-Q,\\
 I_{\le}(Q)&=\{x\in(0,a):T(x)\le Q\},\\
 I_{=}(Q)&=\{x\in(0,a):T(x)=Q\}.
 \end{aligned} \tag{10}
$$
The subscripts $e,l$ refer to the early and late aggregates. Each excess can be positive, zero or negative.

### 4.1. The sublevel interval

We recall [A, §5.5] with its endpoint conventions. The constant in (3) must be at most $Q$. The increasing term requires $x\le a-d_e$ and the decreasing term requires $x\ge d_l$. Thus
$$
 I_{\le}(Q)=
 \begin{cases}
 (0,a)\cap[d_l,a-d_e],&B\le Q,\\
 \varnothing,&B>Q .
 \end{cases} \tag{11}
$$
A closed interval with its left endpoint strictly above its right endpoint is empty. In particular,
$$
 I_{\le}(Q)\ne\varnothing
 \quad\Longleftrightarrow\quad
 B\le Q,\quad \max(d_e,d_l)<a,\quad d_e+d_l\le a. \tag{12}
$$
Indeed, $d_l<a$ and $a-d_e>0$ are necessary for a positive split. The sum condition orders the two closed endpoints. Together these conditions suffice. If the two endpoints coincide they give one point strictly inside $(0,a)$. If they differ, $\max(0,d_l)<\min(a,a-d_e)$, so an interior point works. An excess equal to $a$ would force a zero part, while an excess equal to zero puts a bound at an excluded endpoint.

### 4.2. The exact level set

**Theorem 2.** For every such word and every real threshold $Q$,
$$
 \boxed{
 I_{=}(Q)=
 \begin{cases}
 \varnothing,& B>Q,\\
 I_{\le}(Q),& B=Q,\\
 I_{\le}(Q)\cap\{d_l,a-d_e\},& B<Q .
 \end{cases}} \tag{13}
$$
There exists a positive split attaining $Q$ if and only if
$$
 \boxed{\begin{gathered}
 B\le Q,\qquad \max(d_e,d_l)<a,\qquad d_e+d_l\le a,\\
 \text{and}\qquad \bigl(B=Q\quad\text{or}\quad\max(d_e,d_l)>0\bigr).
 \end{gathered}} \tag{14}
$$

**Proof.** When $B>Q$, even the sublevel set is empty. When $B=Q$, the constant term in (3) realizes equality throughout the sublevel set. When $B<Q$, a point in the sublevel set realizes equality exactly when at least one of the affine terms equals $Q$. Solving these two equations gives the last line of (13).

Suppose now that (12) holds and $B<Q$. The bound $d_l$ is strictly below $a$ and satisfies $d_l\le a-d_e$. It belongs to the sublevel set exactly when $d_l>0$. The bound $a-d_e$ is strictly positive and at least $d_l$. It belongs exactly when $d_e>0$. This proves the additional disjunction in (14), including the case of two coincident endpoints. $\square$

The following table covers the signs of both excesses and possible coincidences when (12) holds and $B<Q$.

| Early excess | Late excess | Additional condition | $I_{=}(Q)$ |
|---|---|---|---|
| $d_e\le0$ | $d_l\le0$ | Any | $\varnothing$ |
| $d_e>0$ | $d_l\le0$ | Any | $\{a-d_e\}$ |
| $d_e\le0$ | $d_l>0$ | Any | $\{d_l\}$ |
| $d_e>0$ | $d_l>0$ | $d_e+d_l<a$ | $\{d_l,a-d_e\}$ with two distinct points |
| $d_e>0$ | $d_l>0$ | $d_e+d_l=a$ | $\{d_l\}=\{a-d_e\}$ |

A negative excess puts its candidate point outside $[0,a]$. A zero excess gives $0$ or $a$, also inadmissible. If $B=Q$, the interval in (11) can itself be empty, a singleton or an interval of positive length. Its internal endpoints are included, and $0,a$ are always excluded. If a separate argument ensures $T(x)\ge Q$ for every positive split, as in [F, §7.1], equality and the sublevel test agree automatically.

### 4.3. The same four letters at three thresholds

The four-letter example of [A, §5.2] is
$$
 3_x\quad 1_1\quad 5_1\quad 3_{2-x},\qquad 0<x<2.
$$
It belongs to the general problem. Taking neither mark allows both middle letters. Taking just the first permits only the 5, taking just the second permits only the 1, and taking both excludes the middle letters. Hence
$$
 (A_{00},A_{10},A_{01},A_{11})=(2,1,1,0),\quad
 B=2,\quad U=V=3,\quad T(x)=\max\{2,1+x,3-x\}.
$$

| $Q$ | $I_{\le}(Q)$ | $I_{=}(Q)$ |
|---|---|---|
| $2$ | $\{1\}$ | $\{1\}$ |
| $5/2$ | $[1/2,3/2]$ | $\{1/2,3/2\}$ |
| $3$ | $(0,2)$ | $\varnothing$ |

At $5/2$ every strictly intermediate point has value below the threshold. At $3$ equality occurs only in the two aggregate words, both excluded by positivity. The interval in (9) with $\varepsilon>0$ gives a complementary example in which an entire interval of positive length attains the threshold.

## 5. Attribution and finite checks

The original derivation proposed the sharp length for each $k$ and the exact level-set criterion. A separate mathematical reviewer independently checked both arguments and carried out the finite tests described below. Repeating the tests with integer and rational arithmetic for this note reproduced the counts with no discrepancies. Theorems 1 and 2 follow from the proofs in §§3–4 for arbitrary positive real weights. The finite tests concern the indicated samples only.

### 5.1. Short words

The length check used the necessary gap condition from §3.1. The marks were 3's and the gap consisted of 1's and 5's with at least one of each. The common row weight ranged over the integers 1 through 4. All unmarked weights and the combined marked mass $a$ were positive integers. For lengths 6 through 9 the test used every feasible $k$. For lengths 10 and 11 it used only $k\ge n-8$.

For each choice of row counts, the check enumerated all orders of the gap, all orders of the other unmarked letters and every insertion position for the two marks enclosing the gap. Ordered positive integer compositions supplied the weights, with one part for the marked total in row 3. Distinct weight scales counted separately. The four conditional optima were computed by the subsequence recurrence of [A, §2.1]. The check computed both endpoint optima directly and tested for a drop below $\min(U,V)$ among the half-unit grid points strictly inside $(0,a)$. For these integer data, the crossing $x_*$ in §2 lies on that grid whenever (J1) fails.

| Length | Weighted cases | Failures of (J1) |
|---:|---:|---:|
| 6 | 48 | 0 |
| 7 | 1,368 | 0 |
| 8 | 30,080 | 260 |
| 9 | 477,204 | 6,686 |
| 10 | 763,740 | 442 |
| 11 | 562,080 | 90 |
| **Total** | **1,834,520** | **7,478** |

Among the 681,068 cases in which either rows 1 and 2 or rows 4 and 5 were both singletons, there were no failures. The minimum lengths observed for $k=0,1,2,3$ were $8,9,10,11$, respectively.

### 5.2. The paired words

The test of (7) used $k=0$ with $\varepsilon=0$ and each $1\le k\le6$ with
$$
 \varepsilon\in\{1/100,1/5,1/2,2/3,99/100\}.
$$
Direct enumeration of nondecreasing subsequences gave the four conditional optima for all 62 word instances. For each pair the check used the distinct values of $x$ in
$$
 \{0,(1-\varepsilon)/2,1-\varepsilon,1-\varepsilon/2,1,(a+1)/2,a\}.
$$
The values $0,a$ served only as aggregate comparisons. The 215 paired evaluations agreed on all weighted edge projections and inverted products. Enumerating weakly increasing quadruples of cuts among the $n+1$ gaps in each ranked word gave 728,820 cut tuples over 430 retention evaluations, in agreement with (8)–(9).

### 5.3. Threshold cases

An independent arithmetic check used integer quadruples satisfying
$$
 0\le A_{11}\le\min(A_{10},A_{01})\le\max(A_{10},A_{01})\le A_{00}\le8
$$
and $a=1,\ldots,6$. These 4,950 numerical systems serve as inputs to (1), with no assumption that each is realized by a word. For each system the threshold ran from $-1$ to $\max(U,V)+1$ in half-unit steps. Direct comparisons with (1) on a quarter-unit grid checked the sets and existence conditions in (11)–(14). Here $0,a,d_l,a-d_e$ all lie on the half-unit grid. The quarter-unit grid tests every interior boundary and a point in every open half-unit cell in $(0,a)$.

The 111,274 threshold tests covered all nine sign pairs of the two excesses. They included 2,788 instances with two distinct equality points under $B<Q$ and 305 with a singleton under $B=Q$.

## References and verification status

[F] *Equality in ordered trimming for five labels with at least thirteen excess atoms*. Extension 5, audited English edition, 25 December 2026, work in progress. Sections 1 and 1.1 specify the physical order and the reconstruction conventions. Sections 7.1 and 8 give the chain bound and the conditional split test, including (14)–(15) of that manuscript.

File `05-five-label-budgets-thirteen-and-above-equality-reconstruction-physical-words-and-near-maximizers-english-audited-2026-12-25.md`

SHA-256 `98e5cda6d4c2eddc9a0bb0caf6309ca69c423b01c4fe57d11eb8bb7e6dbd87d8`

[A] *Recovering the split interval from two aggregate words in five-label ordered trimming*. Extension 5, audited English edition, 25 December 2026, work in progress. Sections 2–3 give the aggregate identity and the criterion for candidate orders. Sections 5.1–5.5 give the general obstruction test, the four- and eight-letter examples, the singleton argument and the sublevel criterion.

File `05-five-label-split-interval-aggregate-criterion-and-two-mark-obstructions-english-audited-2026-12-25.md`

SHA-256 `0604ead11390d3d843f27b3167a233b3abe93613305df66353443ca5e378d755`

**Verification boundary.** This note remains a work in progress. The independent written mathematical audit of the results and the review of the complete English WIP have both passed. A separate reviewer’s final comparison of this edition with the original WIP is pending. When the original WIP was prepared, the final comparison of [A] was still pending. Both the independent mathematical audit and the final comparison of [A] have now passed. Public availability of the cited editions and other publication dependencies remain unconfirmed. This note has not been peer reviewed or verified in Lean. External primary sources and priority remain unchecked. No priority claim is made.
