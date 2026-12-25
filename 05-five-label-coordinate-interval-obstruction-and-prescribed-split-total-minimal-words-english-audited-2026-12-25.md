# Tied positions and minimal obstructions with a prescribed split mass in five-label ordered trimming

*Extension 5 · English research manuscript · Work in progress · 25 December 2026*

**Status.** The two propositions below passed an independent written mathematical audit before this English WIP was prepared. The complete English WIP has since passed an independent mathematical audit and full-text review. As of this edition, a separate reviewer’s final comparison with the original WIP is pending. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty, priority, public availability of the cited editions and other publication dependencies remain unverified.

## Abstract

Two marked atoms of a common label share a prescribed mass. We ask when the two optima obtained by assigning the entire mass to one mark at a time fail to give the retention formula of [A, (J1)]. Give each of five rows mass one and exclude the marked label and its immediate neighbors from the gap between the marks. If the gap is defined by strict inequalities on the real coordinates, the minimum length over all admissible marked totals and counts is six, attained at $a=1$ and $k=0$. Atoms tied with the marks can intervene in the expanded word. If the exclusion applies between indices in that word, the minimum changes. For every prescribed total $0<a<1$ and every prescribed number $k\ge1$ of other atoms of the marked label, the minimum is $8+k$. A construction at this length realizes the entire closed interval $[a/4,3a/4]$ as the set of first masses giving retention two. It also works at $a=1$ with $k=0$.

## 1. The model and the formula being tested

### 1.1. Positions, letters and closed cuts

We use [F, §1] and [A, §1.1] with **row mass one** throughout. Let $X_1,\ldots,X_5$ be independent with finitely supported probability laws $P_1,\ldots,P_5$ on the real line. Combine masses of the same label at the same position and discard zero masses. Order the positive atoms by position, expanding ties in increasing order of label. The resulting **physical word** has one letter $i_w$ for each remaining atom of row $i$ and mass $w$. Its length counts labelled atoms. Several letters may share a position.

For weakly increasing cuts $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$, write
$$
 T=\max_c\sum_{i=1}^5 P_i([c_{i-1},c_i]\cap\mathbb R),\qquad
 E_i=\Pr(X_i>X_{i+1})\quad(1\le i\le4),\qquad E=\sum_{i=1}^4 E_i .
 \tag{1}
$$
In these units $T$ is the quantity denoted by $T_0$ in [F]. Equal finite cuts may retain a singleton. Ties contribute zero to the strict inversion probabilities.

The atoms retained by cuts form a subsequence with nondecreasing labels, including at a tie. Conversely, given such a subsequence, place each internal cut $c_i$ at the last selected position of label at most $i$, or at $-\infty$ if there is none. These cuts retain the selection and possibly more. Thus $T$ is the maximum weight of a nondecreasing subsequence.

Mark two occurrences of label $s$ at distinct positions $y<z$. In word order give them masses $x$ and $a-x$, with $0<x<a$. The order and the other positive weights are fixed. Let $k$ count the other letters of label $s$ after combination at common positions. The admissible pairs $(a,k)$ are exactly those satisfying
$$
  a=1,\ k=0
  \qquad\text{or}\qquad
  0<a<1,\ k\in\mathbb Z_{\ge1}.
 \tag{2}
$$
Indeed the unmarked mass of that row is $1-a$. It is zero precisely when there are no other letters in the row. Both ranges will be realized below.

We distinguish two restrictions.

* **Index condition.** No letter of label $i$ with $|i-s|\le1$ occurs strictly between the two marked indices in the expanded word.
* **Coordinate condition.** No atom of such a label has position strictly between $y$ and $z$.

The index condition implies the coordinate condition. A tie at a marked position can put a different letter inside the index gap.

### 1.2. Conditional maxima and aggregation

We recall the short argument from [F, §8] and [A, §§2, 3.2, 5.1]. For $\epsilon,\eta\in\{0,1\}$, let $A_{\epsilon\eta}$ be the maximum **unmarked** weight of a nondecreasing subsequence taking the first mark exactly when $\epsilon=1$ and the second exactly when $\eta=1$. A selected mark contributes zero to this conditional weight. All four states are feasible, including the empty selection for state $00$. The conditions are imposed on subsequences. Cuts realizing a selection may retain additional atoms.

Partitioning the selections gives
$$
 T(x)=\max\{A_{00},A_{10}+x,A_{01}+a-x,A_{11}+a\}.
 \tag{3}
$$
Extend this formula to $x=0,a$ for comparison only. For the early aggregate, put the entire mass at the first mark and delete the second. For the late aggregate, do the reverse. Their optima are $U=T(a)$ and $V=T(0)$, respectively, since a zero-weight letter may be deleted without changing the optimum. Deleting a selected mark preserves the unmarked weight, so
$$
 A_{00}\ge\max(A_{10},A_{01}),\qquad
 \min(A_{10},A_{01})\ge A_{11}.
$$
With $B=\max\{A_{00},A_{11}+a\}$ it follows that
$$
 \begin{aligned}
 U&=\max\{B,A_{10}+a\}, & V&=\max\{B,A_{01}+a\},\\
 B&\le U,V\le B+a, & T(x)&=\max\{B,U-a+x,V-x\}.
 \end{aligned}
 \tag{4}
$$
In the last maximum the extra terms from substituting for $U,V$ are $B-a+x$ and $B-x$, both at most $B$.

The formula to be tested is the following identity from [A, (J1)].
$$
 T(x)=\max\{\min(U,V),U-a+x,V-x\}.
 \tag{5}
$$
Call a word with its marked pair, fixed unmarked weights and total $a$ an **obstruction** if (5) fails for some $0<x<a$. By (4) this happens exactly when
$$
 B<\min(U,V).
 \tag{6}
$$
Indeed equality of $B$ and $\min(U,V)$ gives (5). Under (6) we have $|U-V|<a$, so the two affine terms cross at $x_*=(a+V-U)/2\in(0,a)$. Their common value $(U+V-a)/2$ is strictly below $\min(U,V)$, as is $B$. Thus (5) overestimates $T(x_*)$.

If every intervening label is at least $s$, a selection using the second mark alone among the two can use only labels equal to $s$ in the gap. It can insert the first mark. Thus $A_{01}=A_{11}$ and $V=B$. If every intervening label is at most $s$, insertion of the second mark gives $A_{10}=A_{11}$ and $U=B$. An obstruction therefore requires both a strictly smaller and a strictly larger intervening label.

In the candidate orders of [A, §1.2], all intervening labels lie strictly on one side of the marked label whenever the gap is nonempty [F, §8.1] [A, §3.2]. We study general words. Neither proposition contradicts the classification in [F] or the aggregate formula on its candidate orders.

## 2. Endpoint ties change the minimum

**Proposition 1.** Under the coordinate condition, the minimum length of a five-label obstruction with unit row totals is six. It is attained with $k=0$ at four positions, with no atoms strictly between the two marked positions.

**Proof.** Use the following four positions, marking both atoms of label 3.

| Position | Atoms in expansion order |
|---|---|
| $1$ | $5_1$ |
| $2$ | $3_x,\ 4_1$ |
| $3$ | $2_1,\ 3_{1-x}$ |
| $4$ | $1_1$ |

Here $0<x<1$. All rows have mass one and the marked total is $a=1$. The open coordinate interval $(2,3)$ contains no atom. The physical word is
$$
 5_1\quad 3_x\quad 4_1\quad 2_1\quad 3_{1-x}\quad 1_1 .
 \tag{7}
$$
The 4 at the first marked position and the 2 at the second are both strictly inside the index gap. Thus the index condition fails.

Omitting the marks leaves the strictly decreasing labels $5,4,2,1$. With only the first mark the sole compatible unmarked letter is 4. With only the second it is 2. With both marks no unmarked letter is compatible. Hence
$$
 (A_{00},A_{10},A_{01},A_{11})=(1,1,1,0),\qquad
 B=1,\qquad U=V=2 .
 \tag{8}
$$
The unrestricted optimum is
$$
 T(x)=1+\max\{x,1-x\}.
 \tag{9}
$$
This optimum is visible on the original real line. Put all four internal cuts at 2 to retain the first 3 and the 4, of combined mass $1+x$. Put all four at 3 to retain the 2 and the second 3, of combined mass $2-x$. Formula (3) proves that no cuts can retain more. At $x=1/2$ the true optimum is $3/2$, whereas (5) predicts 2. In fact the inequality is strict throughout $0<x<1$.

The outer edges are always inverted. On edge $2,3$ only the earlier 3 contributes, since the other 3 ties with the 2. On edge $3,4$ only the later 3 contributes, since the earlier one ties with the 4. Thus
$$
 (E_1,E_2,E_3,E_4)=(1,x,1-x,1),\qquad E=3 .
 \tag{10}
$$
Four positive rows other than the marked row require at least one letter each, and the two distinct marked positions require two more. This proves minimality in letters. $\square$

The example isolates the effect of replacing the index condition by the coordinate condition. Even in the absence of ties, the index condition alone does not guarantee (5), as the first example of [A, §5.3] shows. We next keep that condition and prescribe the marked total in advance.

## 3. Minimal words for every prescribed total

For a real threshold $Q$ define
$$
 I_{=}(Q)=\{x\in(0,a):T(x)=Q\},\qquad
 I_{\le}(Q)=\{x\in(0,a):T(x)\le Q\}.
$$

**Proposition 2.** Fix any pair $(a,k)$ in (2). Among obstructions with unit row totals, the index condition, marked total exactly $a$ and exactly $k$ other letters of the marked label, the minimum length is $8+k$. Every obstruction in this class marks row 3. For each such pair there is a word of minimum length at distinct positions with
$$
 I_{=}(2)=I_{\le}(2)=[a/4,3a/4].
 \tag{11}
$$

### 3.1. Lower bound with the total fixed

We give the argument for each prescribed pair, using the exclusion of two singleton rows in [A, §5.4]. By §1.2 the gap must contain labels strictly below and strictly above the marked label. Under the index condition these must differ from it by at least two. With five labels this forces $s=3$. Both 1 and 5 occur in the gap and no other label can occur there.

Let $u$ be the best weight before the first mark on labels at most 3 and $v$ the best weight after the second mark on labels at least 3. Selecting both marks excludes the gap, and any two such optimal outer selections can be joined through the marks. Thus $A_{11}=u+v$. From (4) and (6),
$$
 A_{10}>u+v,\qquad A_{01}>u+v .
 \tag{12}
$$
Indeed $A_{10}+a=U>B\ge A_{11}+a$ and the same argument applies to $V$.

With only one mark, a selection skipping the gap contributes at most $u+v$ in unmarked weight. By (12) an optimum with only the first mark must take a 5 in the gap. Every selected letter after that mark is then a 5, with total weight at most one. Hence $A_{10}\le u+1$ and $v<1$. An optimum with only the second mark must take a 1 in the gap, so every selected letter before that mark is a 1. This gives $A_{01}\le1+v$.

Suppose rows 4 and 5 are both singletons. The sole 5 lies in the gap. The sole 4 has mass one and cannot follow the second mark because $v<1$. The index condition excludes it from the gap, so it precedes the first mark. The 4 followed by the 5 gives $A_{00}\ge2$. After the second mark, only unmarked 3's can have label at least 3. Their total there is at most $1-a$, irrespective of how the $k$ unmarked 3's are distributed. We obtain
$$
 A_{01}+a\le 1+v+a\le2\le A_{00}\le B ,
$$
contrary to $V>B$.

Reflecting the positions and replacing each label $i$ by $6-i$ reverses the word with the correct increasing expansion at ties. It sends nondecreasing selections to nondecreasing selections of the same weight, preserves $B$, exchanges $U,V$ and leaves $a,k$ unchanged. It rules out two singleton rows on the side $1,2$ as well. Thus each of the pairs of rows $1,2$ and $4,5$ needs at least three letters. Row 3 requires exactly $2+k$. The length is at least $3+(2+k)+3=8+k$.

### 3.2. A construction with the prescribed total

Put
$$
 h=\frac{3a}{4},\qquad c=1-h,\qquad p=1-a,\qquad
 \mathsf P=
 \begin{cases}
 (3_{p/k})^k & k\ge1,\\
 \text{the empty word} & k=0 .
 \end{cases}
 \tag{13}
$$
An exponent means repetition. Use successive distinct positions for the letters in the following word. The two 3's outside $\mathsf P$ are the marks.
$$
 \mathsf P\quad 4_h\quad 2_c\quad 3_x\quad 1_1\quad 5_1\quad
 3_{a-x}\quad 4_c\quad 2_h .
 \tag{14}
$$
For $k\ge1$ the $k$ letters of $\mathsf P$ have positive mass and total $p$. For $k=0$ we have $p=0$. Rows 2 and 4 each have mass $h+c=1$, row 3 has mass $p+a=1$, and the other two rows are unit singletons. The gap contains just 1 and 5. All $8+k$ letters are positive for $0<x<a$, and the distinct positions keep the $k$ prefix letters separate. We will use
$$
 c-p=a/4>0,\qquad p+h=1-a/4<1.
 \tag{15}
$$

**Neither mark.** The prefix $\mathsf P\,4_h\,2_c$ has optimum $\max\{p+h,c\}\le1$, since the final 2 cannot follow a 3 or 4. The suffix $4_c\,2_h$ has optimum $\max\{c,h\}\le1$. Taking the middle 1 excludes the prefix, and taking the middle 5 excludes the suffix. With both middle letters the optimum is two. With only one or neither it is at most two by the two bounds just proved. Hence $A_{00}=2$.

**Both marks.** The prefix restricted to labels at most 3 contributes $\max\{p,c\}=c$. The suffix restricted to labels at least 3 contributes $c$. The middle letters must be skipped, so $A_{11}=2c$.

**One mark.** With only the first mark, the best prefix contributes $c$. To its right the middle 5 gives one and precludes the suffix, while skipping it gives at most $c$. Thus $A_{10}=c+1$. With only the second mark, the best choice to its left is the middle 1 of weight one, since it excludes the prefix and the best compatible prefix without it has weight $c$. The suffix contributes $c$, so $A_{01}=1+c$.

In particular,
$$
 (A_{00},A_{10},A_{01},A_{11})=(2,2-h,2-h,2-2h).
 \tag{16}
$$
Since $2c+a=2-a/2<2$, equations (3) and (4) give
$$
 \begin{aligned}
 B&=2,\qquad U=V=2+a/4,\\
 T(x)&=2+\max\{0,\ x-3a/4,\ a/4-x\}.
 \end{aligned}
 \tag{17}
$$
Here (5) predicts the constant $2+a/4$, strictly above the true value at $x=a/2$. The constant term in (17) gives $T(x)\ge2$, and the two affine terms in the maximum are both nonpositive exactly when $a/4\le x\le3a/4$. Both endpoints lie strictly inside $(0,a)$, proving (11) for all real splits.

At $a=1$ the block $\mathsf P$ is empty, $h=3/4$ and $c=1/4$. The eight-letter word then has $I_{=}(2)=I_{\le}(2)=[1/4,3/4]$. This completes the construction in every feasible case of (2). $\square$

### 3.3. Relation to the earlier eight-letter example

The order of the last eight letters in (14) is the first order in [A, §5.3]. After normalization to unit rows, that earlier example has $a=1$ and equal half-masses in rows 2 and 4. Its threshold-two set is the singleton $\{1/2\}$. The weights in (13) give a nondegenerate interval already at $a=1$. For every $0<a<1$ they leave room for the prescribed unmarked mass $1-a$ in row 3 while keeping the strict inequalities needed for the obstruction. The construction attains the lower bound for each fixed pair, including irrational $a$.

## 4. Finite checks and scope

The proofs in §§2–3 apply to real masses. As a separate check during preparation of this text, we compared subsequence enumeration with direct maximization over closed cuts at the original positions. The finite calculation used integer weights after scaling. It did not assume that the conditional subsequence choices could be enforced by cuts.

We used (7) and the following 91 instances of (14).

* Take $a=j/16$ for $j=1,\ldots,15$ and each $k=1,\ldots,6$.
* Include $a=1,\ k=0$.

In every instance, including (7), we took $x/a=i/8$ for $i=1,\ldots,7$ and checked the two aggregates separately. The common multiplier for each instance was $128\max(1,k)$. For each of the 92 words we enumerated every subset of indices, discarded each selection with a decreasing step and maximized the unmarked weight in each of the four states. For each split and aggregate we independently enumerated all weakly increasing quadruples of cuts on the occupied positions after deleting any zero atom. This suffices by the cut construction in §1.1, since all initial internal cuts at $-\infty$ can be moved together to the first occupied position without losing any selected atom. For (7) we also summed strict inversion products directly and checked the two explicit cut choices.

| Check | Count |
|---|---:|
| Subsets examined, including discarded subsets | 484,160 |
| Positive splits of (7) | 7 |
| Positive splits of (14) | 637 |
| Of these 637, splits with retention two | 455 |
| Aggregate evaluations | 184 |
| Cut quadruples for positive splits | 819,035 |
| Cut quadruples for aggregates | 172,270 |
| Discrepancies | 0 |

The finite comparisons test the displayed examples. The lower bounds on length and the interval for every prescribed total follow from the arguments above. This note makes no new assertion about the extremal quotient in [F].

## References

[F] *Equality in ordered trimming for five labels with at least thirteen excess atoms*. Extension 5, audited English edition, 25 December 2026, work in progress. Section 1 gives the conventions for physical words and closed cuts. Section 8 gives the four conditional maxima, and §8.1 explains the one-sided gaps in the classification.

File `05-five-label-budgets-thirteen-and-above-equality-reconstruction-physical-words-and-near-maximizers-english-audited-2026-12-25.md`

SHA-256 `98e5cda6d4c2eddc9a0bb0caf6309ca69c423b01c4fe57d11eb8bb7e6dbd87d8`

[A] *Recovering the split interval from two aggregate words in five-label ordered trimming*. Extension 5, audited English edition, 25 December 2026, work in progress. Sections 1–2 give the setting and the aggregate identity with $B$. Section 3.2 gives (J1) for the candidate orders. Sections 5.1 and 5.3–5.5 give the general obstruction criterion, the earlier example and lower bound, and the sublevel test.

File `05-five-label-split-interval-aggregate-criterion-and-two-mark-obstructions-english-audited-2026-12-25.md`

SHA-256 `0604ead11390d3d843f27b3167a233b3abe93613305df66353443ca5e378d755`<br><br>**Verification of the present manuscript.** The independent written mathematical audit and the review of the complete English WIP have both passed. A separate reviewer’s final comparison of this edition with the original WIP is pending. This manuscript remains a work in progress. It has not been peer reviewed or verified in Lean. External primary sources, priority and publication dependencies remain unverified.
