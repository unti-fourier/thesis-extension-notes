# Recovering the split interval from two aggregate words in five-label ordered trimming

*Extension 5 · English research manuscript · Work in progress · 25 December 2026*

**Status.** Independent written mathematical audits returned **PASS** for the two rejection examples, the five-label criteria (J1)–(J3), and the general two-mark tests and minimal obstructions presented here. The complete English WIP has also passed an independent written mathematical audit. A separate reviewer’s final comparison of this edition with the original WIP is pending. This manuscript has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority, public availability of the cited edition and other publication dependencies remain unverified.

## Abstract

For a proposed division of one atom between two positions in the five-label classification, two maximum-weight nondecreasing subsequence calculations determine the entire interval of admissible masses. Put all the mass at the earlier position for the first problem and at the later position for the second. We prove the formula for every candidate order, including those for which no positive division works. Two examples isolate the two preliminary rejection tests in the original four-state method. For general words with two marks of the same label we determine exactly when the aggregate formula holds. Its smallest failure has four letters. With five equal row totals and no intervening letter of the marked or a neighboring label, the minimum is eight. At that length two words have identical aggregate optima and identical weighted projections onto every pair of neighboring labels but different sets of admissible masses.

## 1. Setting and scope

### 1.1. Closed cuts and the physical word

We use the conventions of [F, §1]. Let $X_1,\ldots,X_5$ be independent with finitely supported probability laws $P_1,\ldots,P_5$ on the real line. Combine masses of the same label at the same position and omit zero masses. Sort the remaining atoms by position, listing different labels at a tie in increasing order. The resulting list of labels and positive real masses is the **physical word**.

For weakly increasing cuts $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$, put
$$
 T_0=\max_c\sum_{i=1}^5 P_i([c_{i-1},c_i]\cap\mathbb R),\qquad
 R=5-T_0,\qquad E_i=\Pr(X_i>X_{i+1}),\qquad E=\sum_{i=1}^4 E_i .
$$
The index of $E_i$ ranges from 1 to 4. Equal finite cuts can retain a singleton. The extremal quotient $R^2/E$ is considered only for $E>0$.

Read in physical order, the atoms kept by the cuts form a subsequence with nondecreasing labels. Conversely, given such a subsequence, take each internal cut $c_i$ at the last selected position of label at most $i$, using $-\infty$ if there is none. These cuts keep the whole selection and may keep additional atoms. Thus $T_0$ is the maximum subsequence weight. On edge $i,i+1$ a strict inversion consists of an occurrence of $i+1$ before one of $i$. Independence gives $E_i$ by summing their mass products. Ties have zero cost. Both the optimum and the costs are preserved if the expanded word is placed at distinct increasing ranks.

For a word with mass $M$ in each row we use its displayed weights. Its maximum retained weight is $T=MT_0$ and its four sums of inverted products are $M^2E_i$. In particular
$$
 \frac{R^2}{E}=\frac{(5M-T)^2}{\sum_{i=1}^4 M^2 E_i}.
$$
Thresholds, split masses and retained weights in any one calculation always use the same units.

### 1.2. The candidate orders from the classification

The value and the reconstruction of the classes are inputs from [F, §§1, 1.1, 5.3]. We give the parts needed to specify the domain of the new test. The total atom budget is $5+b$ for an integer $b\ge13$. Write
$$
 K=\left\lfloor\frac{b-1}{2}\right\rfloor,\qquad
 g(j)=\frac{2j}{j+1},\qquad
 G=\sum_{i=0}^3g\left(\left\lfloor\frac{K+i}{4}\right\rfloor\right).
$$
The sharp quotient in [F] is $(25+G)/4$. The minimum support of an attaining word is $2K+6$. The extra atom considered here is available for $b=2K+2$, giving support $2K+7$.

Choose positive integers $(l,h,k,r)$ in edge order $12,23,34,45$, with sum $K$ and difference at most one between any two entries. Give each row mass five as in [F, (1)] and set
$$
 \lambda_j=\frac{2}{j+1},\qquad
 (d,u,v,f)=(g(l),g(h),g(k),g(r)),\qquad
 z=\frac{G-5}{2},\qquad Q=10-z .
$$
Here $d+u+v+f=G$. Subscripts denote weights and powers denote repetition. The base order is $\mathsf P\mathsf B\mathsf A\mathsf S$, where
$$
 \begin{aligned}
  \mathsf P&=3_{f-z}\,(4_{\lambda_k}\,3_{\lambda_k})^k\,4_{5-v-f},\\
  \mathsf B&=(5_{\lambda_r}\,4_{\lambda_r})^r\,5_{5-f},\\
  \mathsf A&=1_{5-d}\,(2_{\lambda_l}\,1_{\lambda_l})^l,\\
  \mathsf S&=2_{5-d-u}\,(3_{\lambda_h}\,2_{\lambda_h})^h\,3_{d-z}.
 \end{aligned}
$$
Letters in the repeated pairs are contact letters. The other six are main letters. Each row has mass five, using $f-z+d-z=5-u-v$ in row 3. All weights are positive. Indeed $d,u,v,f<2$ and for $K=4q+\eta$ with $0\le\eta<4$ one has
$$
 \min(d,u,v,f)-z=\frac12+\frac{2q+4-\eta}{(q+1)(q+2)}>\frac12 .
$$

Choose any one letter of mass $a$ and replace it by two successive occurrences of its own label. Call these the first and second marks. In this expanded reference order, keep every pairwise comparison between occurrences having equal labels or labels differing by one. Take **any linear extension** of these comparisons. In that extension give the marks masses $x,a-x$ in order, with $0<x<a$. The two positions must be distinct, since a common position would merge the two atoms. Letters of nonadjacent labels may intervene. We call every such order a candidate before applying any retention test.

The two chains $\mathsf P\mathsf B$ and $\mathsf A\mathsf S$ retain their internal orders, including both parts of a split within its chain. Indeed consecutive letters of each chain have equal or neighboring labels. Every pair of equal or neighboring labels across chains has its first-chain member first. Our test covers every balanced tuple, every choice of letter and every allowed extension, without assuming attainment.

## 2. What the two aggregate words measure

### 2.1. The four conditional maxima

For now take any finite word over an ordered alphabet with two marked occurrences of the same label. The other weights are fixed and positive, and the marked total $a$ is positive. For $\epsilon,\eta\in\{0,1\}$ let $A_{\epsilon\eta}$ be the maximum weight of a nondecreasing subsequence that takes the first mark exactly when $\epsilon=1$ and the second exactly when $\eta=1$. **Exclude both marked weights from the sum.** The empty subsequence is allowed. All four final states are feasible, since the two marks alone are compatible and either can be taken alone.

We retain the equation numbers of [F, §8] for the original test. Sorting the subsequences by the two decisions gives
$$
 T(x)=\max\{A_{00},\,A_{10}+x,\,A_{01}+a-x,\,A_{11}+a\}.
 \tag{14}
$$
The conditional problem ranges over subsequences. Requiring a closed cut to realize each precise inclusion and exclusion can change a conditional value. Only the final unrestricted maximum uses the equivalence in §1.1.

For clarity, an exact recurrence keeps the best unmarked weight for each pair of decisions already recorded and each last label. A bit equal to 1 records a selected mark. Start with the empty state of weight zero and a last label below the alphabet. Give every impossible prefix state value $-\infty$. Carry the states forward when skipping a letter. To take a letter of label $i$, maximize over old last labels at most $i$ and update the last label to $i$. Add the mass of an ordinary letter. For a mark, set its bit and add zero. Take maxima over competing updates and finally over last labels. This recurrence distinguishes a feasible selection of weight zero from an impossible one.

For a finite threshold $Q$, the inequality $T(x)\le Q$ requires both
$$
 A_{00}\le Q,\qquad A_{11}+a\le Q .
$$
If either test fails, no positive split works. If both pass, the two remaining inequalities in (14) give precisely
$$
 \boxed{(0,a)\cap[\,A_{01}+a-Q,\ Q-A_{10}\,].}
 \tag{15}
$$
In the five-label candidate family the lower bound $T(x)\ge Q$ will follow from the chains. In that case this test determines equality. The preliminary tests are logically independent even in that family, as shown in §4.

### 2.2. Aggregation without a restriction on the intervening letters

Put the whole mass $a$ at the first mark and delete the second. Let $U=T_{\rm early}$ be the resulting optimum. Put the whole mass at the second and delete the first to obtain $V=T_{\rm late}$. A zero-weight occurrence can be deleted from any subsequence without changing its weight, so $U=T(a)$ and $V=T(0)$. These endpoints are comparison words only.

Write $B=\max\{A_{00},A_{11}+a\}$. Deleting selected marks shows that
$$
 A_{00}\ge\max(A_{10},A_{01}),\qquad
 \min(A_{10},A_{01})\ge A_{11}.
$$
Consequently
$$
 U=\max(B,A_{10}+a),\qquad V=\max(B,A_{01}+a),\qquad
 B\le U,V\le B+a .
$$
For all real $0\le x\le a$ we obtain the unconditional identity
$$
 \boxed{T(x)=\max\{B,\,U-a+x,\,V-x\}.}
 \tag{*}
$$
Indeed substituting the two maxima for $U,V$ adds only the terms $B-a+x$ and $B-x$ to (14), and each is at most $B$. Computing both aggregate optima thus leaves just one constant term to determine.

## 3. The five-label aggregate criterion

### 3.1. The two chain bounds and the energy

In a block of $j$ descending pairs of common weight $\lambda_j$, a nondecreasing selection can take at most one letter of each pair. Keeping all occurrences of either one of the two labels gives $j\lambda_j=g(j)$. Each choice is compatible with the neighboring main letters. Thus the best weights of the separate chains in §1.2 are
$$
 \begin{aligned}
 T(\mathsf P\mathsf B)&=(f-z)+v+(5-v-f)+f+(5-f)=10-z,\\
 T(\mathsf A\mathsf S)&=(5-d)+d+(5-d-u)+u+(d-z)=10-z .
 \end{aligned}
$$
The chain untouched by the split gives $A_{00}\ge Q$. In the other chain we can take a maximizing selection containing the original letter. For a main letter keep all main letters, and for a contact letter choose its label throughout the block. Replacing the selected letter by both parts preserves the order and weight. Hence
$$
 A_{00}\ge Q,\qquad A_{11}+a\ge Q,\qquad T(x)\ge Q
 \quad(0\le x\le a).
$$
These lower bounds hold before any rejection test.

For the cost calculation of [F, §7.1], first put $\mathsf A\mathsf S$ before $\mathsf P\mathsf B$. All inversions of neighboring labels are within the four contact blocks, with cost $j(j+1)\lambda_j^2/2=g(j)$ per block. Let $\alpha_i$ be the mass of row $i$ in $\mathsf A\mathsf S$. Switching the order of the chains changes the cost by
$$
 \sum_{i=1}^4\{\alpha_i(5-\alpha_{i+1})-(5-\alpha_i)\alpha_{i+1}\}
 =5(\alpha_1-\alpha_5)=25 .
$$
All candidate extensions preserve the edge comparisons. Each neighboring atom of weight $m$ has the same comparison with both parts of the marked letter. Whenever the pair was inverted, its new products sum to $xm+(a-x)m=am$. The same reasoning applies to both aggregates. In probability units $E=(25+G)/25$ throughout. Since $T_0=T(x)/5$ and $5-Q/5=(25+G)/10$, a candidate attains $(25+G)/4$ exactly for $T(x)=Q$.

### 3.2. Why a single side suffices

The order restrictions exclude the marked label and both its neighbors, when present, from the open gap between the marks. The remaining possibilities in this family are one-sided [F, §8.1].

| Marked letter | Possible intervening labels |
|---|---|
| 1 or 2 | Only larger labels |
| 4 or 5 | Only smaller labels |
| An early 3 in $\mathsf P$ | Only 1 |
| A late 3 in $\mathsf S$ | Only 5 |

For an early 3 both marks precede the main 4, which precedes every 5. For a late 3 both marks follow the main 2, which follows every 1.

If all intervening labels are larger, any subsequence taking only the second mark among the two must skip the entire gap. Inserting the first mark preserves nondecreasing order, and deletion gives the converse. Thus $A_{01}=A_{11}$ and $V=B$. If all intervening labels are smaller, the first mark alone permits insertion of the second, giving $A_{10}=A_{11}$ and $U=B$. Both arguments hold for an empty gap. In every candidate $B=\min(U,V)$, so (*) gives
$$
 \boxed{T(x)=\max\{\min(U,V),\,U-a+x,\,V-x\}\qquad(0\le x\le a).}
 \tag{J1}
$$

### 3.3. Existence and the entire interval

Write $d_e=U-Q$ and $d_l=V-Q$. Both excesses are nonnegative by §3.1. A positive split attains the target exactly when $\min(d_e,d_l)=0$ and $d_l\le x\le a-d_e$ with $0<x<a$. Once the minimum is zero, at most one bound can restrict the open interval. Hence
$$
 \boxed{\bigl(\exists x\in(0,a)\ \ T(x)=Q\bigr)
 \ \Longleftrightarrow\ \min(d_e,d_l)=0\ \text{ and }\ \max(d_e,d_l)<a.}
 \tag{J2}
$$
When (J2) holds, the full attaining set is
$$
 \boxed{(0,a)\cap[\,d_l,\ a-d_e\,].}
 \tag{J3}
$$
Otherwise it is empty. In particular one must check the minimum condition before using the interval alone.

| Earlier excess $d_e$ | Later excess $d_l$ | Admissible first mass |
|---|---|---|
| $0$ | $0$ | $(0,a)$ |
| $0<d_e<a$ | $0$ | $(0,a-d_e]$ |
| $0$ | $0<d_l<a$ | $[d_l,a)$ |
| $>0$ | $>0$ | Empty |
| $\ge a$ | $0$ | Empty |
| $0$ | $\ge a$ | Empty |

An interior endpoint is allowed. A zero part is excluded even if the corresponding aggregate attains the target. The formulas apply to arbitrary real divisions. With adjacent marks $U=V=B$, so either every positive split works or none does. Reversing the order and sending $i$ to $6-i$ exchanges $U,V$, preserves both cost and retention, and sends $x$ to $a-x$.

## 4. Two independent reasons for rejection

### 4.1. A common reference word

Use the example of [F, §8.2] with $K=6$ and $(l,h,k,r)=(1,1,2,2)$. With mass five per row, $G=14/3$ and $z=-1/6$. In this section we multiply those weights and thresholds by six. Each row has mass 30, $Q=61$ and the displayed weights are probability numerators over 30. Positions are numbered from one. Each display gives first the labels and then the weights.

```text
343434545451212323
9 4 4 4 4 14 4 4 4 4 22 24 6 6 18 6 6 7
```

The main 1 is at position 12 and the main 2 at position 15. For each occurrence of the larger label on an edge, multiply its weight by the total weight of the smaller label following it. Sum these products to check the edge cost.

| Edge | Numerator calculation | $900E_i$ |
|---|---|---:|
| $12$ | $6\cdot6$ | 36 |
| $23$ | $(9+4+4)\cdot30+6\cdot6$ | 546 |
| $34$ | $4\cdot8+4\cdot4+30\cdot13$ | 438 |
| $45$ | $4\cdot8+4\cdot4$ | 48 |

Thus $900E=1068$. The optimum $T=61$ gives $(150-61)^2/1068=89/12$. For example, starting at zero and updating the best weight ending in label $i$ by $m+\max_{j\le i}D_j$ for each ordinary letter $i_m$ gives the final vector $(30,54,61,39,61)$ in label order. Here $D_1,\ldots,D_5$ are the current best weights, with zero available for an empty start.

For the two examples below move the **whole** main 1 to just after the fifth letter. This crosses only 4's and 5's, so every same-row and neighboring-row comparison is preserved. The intermediate word is

```text
343431454545212323
9 4 4 4 4 24 14 4 4 4 4 22 6 6 18 6 6 7
```

We now subdivide either the moved main 1 or the main 2 into consecutive parts. Equivalently, double the appropriate letter first and use the indicated linear extension. Each subdivision keeps the row totals and the four energy numerators, by the comparison argument in §3.1.

### 4.2. Example (i). Selecting both marks exceeds the target

Split the moved main 1 at positions 6 and 7 with $a=24$.

```text
3434311454545212323
9 4 4 4 4 x (24-x) 14 4 4 4 4 22 6 6 18 6 6 7
```

Deleting both marks gives the final vector $(6,30,37,39,61)$, so $A_{00}=61$. With adjacent marks of label $i$, taking either one or both gives the sum of the best prefix weight on labels at most $i$ before the pair and the best suffix weight on labels at least $i$ after it, with the two marked masses omitted. The two selections concatenate through the chosen marks. Here these weights are $0$ and $44$. Thus, in the order $00,10,01,11$,
$$
 (A_{00},A_{10},A_{01},A_{11})=(61,44,44,44).
$$
Using (15) alone would give $[7,17]$. The test $A_{00}\le Q$ passes, but $A_{11}+a=68>61$. Formula (14) gives $T(x)=68$ for every $0<x<24$.

Subsequences in state $01$ have maximum unmarked weight 44. A closed-cut selection keeping the second 1 necessarily keeps the earlier 1 as well, since the first row is retained on an initial interval. No such cut selection has state $01$. Thus the equivalence of the two unrestricted optima in §1.1 cannot be applied separately to the four states in (14).

### 4.3. Example (ii). Omitting both marks exceeds the target

Instead split the main 2 at positions 15 and 16 with $a=18$.

```text
3434314545452122323
9 4 4 4 4 24 14 4 4 4 4 22 6 6 x (18-x) 6 6 7
```

The unmarked final vector is $(30,36,43,46,68)$. For a selection through the adjacent marks, the restricted prefix and suffix weights are $30$ and $13$. Hence
$$
 (A_{00},A_{10},A_{01},A_{11})=(68,43,43,43).
$$
Using (15) alone would give $(0,18)$. Now $A_{11}+a=61$ passes, but $A_{00}=68>61$. Again $T(x)=68$ throughout the positive range.

Both examples have $U=V=68$. For either one, at every positive division,
$$
 T_0=\frac{68}{30},\qquad E=\frac{1068}{900},\qquad
 \frac{R^2}{E}=\frac{(150-68)^2}{1068}=\frac{1681}{267}<\frac{89}{12}.
$$
The examples show separately why each preliminary inequality is necessary for (15). In [F, §9.3 and Appendix B], the function `walk` inside `extensions` gives the marks zero weight and stops a branch as soon as the best unmarked prefix exceeds $Q$. Such a selection survives in every completion. In example (ii) the prefix through the main 5 already has unmarked optimum 68, so the branch stops before the two marks are reached. The mathematical condition on $A_{00}$ therefore still applies when this branch never reaches the final `interval` routine.

### 4.4. Why the endpoint inequality is strict

Return to the original reference word and give the main 1 an early part at the very beginning, leaving the rest at its original location. The marks now occupy positions 1 and 13.

```text
1343434545451212323
x 9 4 4 4 4 14 4 4 4 4 22 (24-x) 6 6 18 6 6 7
```

The early part has crossed only labels 3, 4 and 5. All neighboring comparisons and energies are unchanged. With neither mark the optimum is 61. Taking the first alone still allows this entire unmarked optimum. Taking the second requires skipping the intervening 3's, 4's and 5's, and the suffix then contributes 37, whether or not the first mark is used. Thus
$$
 (A_{00},A_{10},A_{01},A_{11})=(61,61,37,37),\qquad
 U=85,\qquad V=61,\qquad a=24 .
$$
Both preliminary tests hold with equality. Nevertheless $T(x)=61+x$ for $0\le x\le24$, so only $x=0$ meets the threshold. Replacing $<a$ in (J2) by $\le a$ would wrongly admit this candidate.

## 5. Limits of the aggregate criterion

In this section the word is arbitrary unless extra hypotheses are stated. Keep the two marks of the same label, their total $a>0$, positive weights elsewhere and the definitions in §2. We impose no five-label chain structure. Other occurrences of the marked label are allowed.

### 5.1. An exact test for the validity of (J1)

For a fixed order, fixed unmarked weights and fixed marked total, (J1) holds on the whole interval $[0,a]$ **if and only if**
$$
 B=\min(U,V).
$$
Sufficiency follows from (*). For necessity suppose $B<\min(U,V)$. Since $U,V\le B+a$, we have $|U-V|<a$. The two affine terms in (*) cross at the interior point
$$
 x_*=\frac{a+V-U}{2},\qquad
 T(x_*)=\max\left\{B,\frac{U+V-a}{2}\right\}<\min(U,V).
$$
The right side of (J1) is at least $\min(U,V)$ there. This also proves necessity if the identity is required only for positive splits.

One-sidedness is sufficient. The insertion argument still works if intervening occurrences of the marked label are allowed along with letters on just one side. For example, if all intervening labels are at least the marked label, a selection using only the second of the two marks can use only equal labels in the gap. It can therefore insert the first mark. Consequently a failure requires an intervening label strictly smaller and another strictly larger.

### 5.2. A smallest obstruction in a general word

Take the four letters
$$
 3_x\quad 1_1\quad 5_1\quad 3_{2-x},\qquad a=2,\qquad Q=2 .
$$
Without either mark we can keep both middle letters. With the first mark alone only the 5 can contribute, with the second alone only the 1, and with both marks neither. Hence
$$
 (A_{00},A_{10},A_{01},A_{11})=(2,1,1,0),\qquad B=2,\qquad U=V=3 .
$$
Here $T(x)=\max\{2,1+x,3-x\}$. The admissible set for $T(x)\le2$ is the singleton $\{1\}$, while (J1) would give the constant 3 and (J2) would reject the split. Two marks and the intervening labels on both sides require at least four letters. There are no neighboring-label inversions in this example. It concerns the subsequence formula alone and gives no counterexample to the extremal classification.

The strict gap $A_{00}>\max(A_{10},A_{01})$ in this calculation also shows that one-sidedness need not hold for (J1) to be valid. These conditional weights are independent of $a$. For a sufficiently small positive marked total, both aggregates equal $A_{00}$ while the intervening labels remain on opposite sides.

### 5.3. Equal row totals and identical neighboring comparisons

Now require all five labels to have the same positive total mass. Forbid occurrences of the marked label or its neighbors strictly between the two marks. The following words have row mass two, $a=2$ and $Q=4$.

$$
 \begin{aligned}
 \text{42315342}\quad &4_1\quad 2_1\quad 3_x\quad 1_2\quad 5_2\quad 3_{2-x}\quad 4_1\quad 2_1,\\
 \text{42153342}\quad &4_1\quad 2_1\quad 1_2\quad 5_2\quad 3_x\quad 3_{2-x}\quad 4_1\quad 2_1 .
 \end{aligned}
$$

The four projections agree including the marked order and the weights. The last column gives sums of inverted products in the displayed units.

| Edge | Projection | Inverted products |
|---|---|---:|
| $12$ | $212$ | $1\cdot2=2$ |
| $23$ | $2332$ | $(x+2-x)\cdot1=2$ |
| $34$ | $4334$ | $1\cdot(x+2-x)=2$ |
| $45$ | $454$ | $2\cdot1=2$ |

Deleting both marks leaves the same unmarked word. Its final vector by the recurrence in §4.1 is $(2,3,0,3,4)$, with weight four attained by the 1 and 5. In the first word, a selection through both marks can keep the preceding 2 and the following 4, contributing two. With only the first mark it can keep the preceding 2 and the middle 5, contributing three. With only the second it can keep the middle 1 and the following 4, also contributing three. These values are maximal. A 5 in the gap precludes the final 4 and 2, and a 1 there precludes the initial 4 and 2. Skipping the gap leaves at most the preceding 2 and the following 4 compatible with a selected mark. In the second word a selection through the adjacent pair has prefix optimum two on labels at most 3 and suffix optimum one on labels at least 3.

| Word | $(A_{00},A_{10},A_{01},A_{11})$ | $B$ | $(U,V)$ | $T(x)$ | Positive splits with $T(x)\le4$ |
|---|---|---:|---|---|---|
| `42315342` | $(4,3,3,2)$ | 4 | $(5,5)$ | $\max\{4,3+x,5-x\}$ | $\{1\}$ |
| `42153342` | $(4,3,3,3)$ | 5 | $(5,5)$ | $5$ | Empty |

Thus even knowing $A_{00}$, the two aggregate optima, the marked total, all row totals and all neighboring comparisons and costs does not determine the admissible interval in this larger family.

### 5.4. Why seven letters cannot suffice

We prove minimality for a failure of (J1) under the restrictions of §5.3. Normalize each row total to one, rescaling $a$ with the weights. By §5.1 the gap must contain letters on both sides. Since the marked label and its neighbors are excluded, the marks must be 3's, and both 1 and 5 occur in the gap.

At length at most seven, rows 1 and 2 must both be singletons or rows 4 and 5 must both be singletons. Otherwise these two groups would require at least three letters each in addition to the two marks. By reflection assume rows 4 and 5 are singletons. Additional unmarked 3's are still allowed outside the gap.

Let $u$ be the optimum before the first mark on labels at most 3 and $v$ the optimum after the second on labels at least 3. The gap has no 3, so $A_{11}=u+v$. Failure forces $U,V>B$ and hence $A_{10},A_{01}>A_{11}$.

Skipping the gap while using just one mark gives at most $u+v$. To improve on this with only the first mark, a maximizing selection must take a 5 in the gap. It can then use only 5's after the first mark, of total mass at most one. Thus $A_{10}\le u+1$ and $v<1$. The sole 4, of mass one, cannot follow the second mark. It cannot lie in the gap either, so it precedes the first mark. The sole 5 is in the gap. Taking the 4 and 5 gives $A_{00}\ge2$.

After the second mark the only possible letters of label at least 3 are unmarked 3's. Therefore $v\le1-a$. To improve on $u+v$ with only the second mark, a maximizing selection must take a 1 in the gap. All selected letters before that mark must then be 1's, of total mass at most one. We obtain
$$
 A_{01}+a\le 1+v+a\le2\le A_{00}\le B,
$$
contradicting $V>B$. The first word in §5.3 therefore has minimum length eight. The argument never assumes that the two marks exhaust the third row.

### 5.5. The general sublevel test

Return to the general two-mark setting and a finite real threshold $Q$. The excesses $d_e=U-Q$ and $d_l=V-Q$ may have either sign. By (*) the set of positive splits satisfying $T(x)\le Q$ is empty if $B>Q$. If $B\le Q$, it is
$$
 (0,a)\cap[\,d_l,\ a-d_e\,].
$$
The exact existence test is
$$
 \boxed{B\le Q,\qquad \max(d_e,d_l)<a,\qquad d_e+d_l\le a.}
$$
Indeed, the lower endpoint of the closed interval must be at most the upper endpoint, the lower endpoint must be less than $a$, and the upper endpoint must exceed zero. Together with $B\le Q$, these three endpoint conditions suffice because $a>0$. The sum inequality permits equality. Both closed endpoints can lie strictly inside the positive range. They can even coincide, as in §§5.2–5.3. A negative excess simply puts the corresponding bound beyond the open range. No lower bound on either aggregate relative to $Q$ is required. Whenever $T(x)\ge Q$ is known throughout the positive range, the same set describes attainment of $Q$.

## 6. Independent checks and their scope

The arguments above apply to all positive real masses in their stated domains. The proofs of (J1)–(J3) and both minimality results cover the continuous range of split masses.

A separate independent mathematical audit of (J1)–(J3) checked **all 1,667,004 extra-atom candidate orders** for $K=6,7,8$, before retention filtering. It compared the aggregate test with the four conditional optima and reported no discrepancies. The counts below agree with [F, §§9.1–9.3]. They count expanded label words. The generation includes every split class, which is uniquely recoverable from the word by [F, §5.3]. A continuum of mass choices for a given word counts once. Reflected words are counted separately when distinct. Physical spacings and choices of tie groups do not enter the counts.

| $K$ | $b$ | Candidates | All positive splits | Upper restriction | Lower restriction | Nonempty |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 14 | 450,840 | 12,518 | 2,173 | 2,173 | 16,864 |
| 7 | 16 | 766,692 | 17,220 | 3,068 | 3,068 | 23,356 |
| 8 | 18 | 449,472 | 6,822 | 1,335 | 1,335 | 9,492 |
| **Total** | | **1,667,004** | **36,560** | **6,576** | **6,576** | **49,712** |

That audit also recorded **2,728 candidates** passing both preliminary inequalities but failing the strict endpoint test in (J2). This last count comes from the independent comparison. Section 4.4 explains the obstruction at an endpoint. These finite checks supplement the proofs and do not limit the budgets covered by §3.

## Reference

[F] *Equality in ordered trimming for five labels with at least thirteen excess atoms*. Extension 5, audited English edition, 25 December 2026, work in progress. Sections 1 and 1.1 give the value and reconstruction rules, §5.3 the comparison classes, §7.1 the two chains and their costs, §8 the four-state test and physical example, and §9 and Appendix B the enumeration and prefix tests.

File `05-five-label-budgets-thirteen-and-above-equality-reconstruction-physical-words-and-near-maximizers-english-audited-2026-12-25.md`

SHA-256 `98e5cda6d4c2eddc9a0bb0caf6309ca69c423b01c4fe57d11eb8bb7e6dbd87d8`

**Verification boundary.** The independent mathematical checks of the results precede the preparation of this English WIP. The complete English text has since passed an independent written mathematical audit. A final comparison of this edition with the original WIP by a separate reviewer is pending. The paper has not been peer reviewed or verified in Lean. External primary sources, priority and publication dependencies, including public availability of [F], remain unverified.
