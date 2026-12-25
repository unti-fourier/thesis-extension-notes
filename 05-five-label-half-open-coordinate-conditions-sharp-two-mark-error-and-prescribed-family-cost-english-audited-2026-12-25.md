# Half-open intervals, a sharp two-mark error bound and the cost of a prescribed family in five-label ordered trimming

*Extension 5 · English research manuscript · Work in progress · 25 December 2026*

**Status.** Two independent written mathematical audits agreed on the three results presented here. The complete English WIP has since passed a separate independent mathematical audit and full-text review. At the time of this edition, a different reviewer’s final comparison with the original WIP is pending. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked. Novelty, priority and public access to the cited editions and their dependencies remain unverified.

## Abstract

Two marked atoms of row 3 occupy distinct positions $p<q$ and share a fixed mass $a$. We identify the exact coordinate conditions that exclude rows 2, 3 and 4 from the gap between the marks in the expanded word. The intervals for the neighboring rows are $(p,q]$ and $[p,q)$. Their masses also determine how the two adjacent inversion costs change when mass moves between the marks. For a general word, using the aggregate formula (J1) outside its guaranteed range can overestimate retention by at most $\min(x,a-x)$, where $x$ is the earlier mass. A six-letter example attains the bound at every positive split. Finally, for the prescribed family of minimum-length obstructions in [C, §3.2] with $0<a<1$, we compute the exact cost and obtain the sharp quotient $216/47$. A different assignment of masses to the same order gives $108/23$, so the bound does not extend to all minimum-length obstructions.

## 1. Definitions and the two aggregate words

### 1.1. Physical positions and strict inversions

Use the conventions of [F, §1], [A, §1.1] and [C, §1.1]. Let $X_1,\ldots,X_5$ be independent random variables with finitely supported probability laws $P_1,\ldots,P_5$ on the real line. We use mass one in each row. Combine masses of the same label at a common position and remove zero masses. Sort the resulting positive atoms by position, expanding ties in increasing order of label. This gives the **physical word**. Its length counts labelled atoms after combination.

For weakly increasing cuts $-\infty=c_0\le c_1\le\cdots\le c_5=+\infty$, set
$$
 \begin{aligned}
 T&=\max_c\sum_{i=1}^5P_i([c_{i-1},c_i]\cap\mathbb R),&
 R&=5-T,\\
 E_i&=\Pr(X_i>X_{i+1})\quad(1\le i\le4),&
 E&=\sum_{i=1}^4E_i .
 \end{aligned}
 \tag{1}
$$
The quotient $R^2/E$ is considered only for $E>0$. This $T$ is $T_0$ in [F]. A pair of equal finite cuts can retain a singleton. A tie contributes zero to a strict inversion cost. Each $E_i$ is the sum of products of masses over occurrences of $i+1$ preceding occurrences of $i$ in the word.

The retained atoms form a subsequence with nondecreasing labels. Conversely, given such a subsequence, put each internal cut $c_i$ at the greatest selected position of any label at most $i$, using $-\infty$ if no such position exists. These cuts retain the entire selection and possibly other atoms. Hence $T$ equals the maximum weight of a nondecreasing subsequence.

Write $i_w$ for an atom of label $i$ and mass $w$. A bare label in a displayed word has mass one. Parentheses around a comma-separated group of atoms denote a common position. Successive positions are strictly increasing. Mark two atoms of row 3 at $p<q$, with respective masses $x$ and $a-x$, where $0<x<a\le1$. The positions, all unmarked masses and $a$ are fixed as $x$ varies. We suppress the dependence of $P_3$ on $x$ when there is no ambiguity.

### 1.2. The exact formula and the formula under test

The subsequence calculation applies to any finite word over an ordered alphabet with two marks of the same label, positive unmarked weights and marked total $a>0$. For $\epsilon,\eta\in\{0,1\}$ let $A_{\epsilon\eta}$ be the greatest **unmarked** weight of a nondecreasing subsequence taking the first mark exactly when $\epsilon=1$ and the second exactly when $\eta=1$. Both marked weights are omitted in this calculation. All four states are feasible. The empty selection is allowed. The prescribed inclusions and exclusions apply to subsequences. The cuts that retain a given subsequence can keep extra letters.

We use the order $A=(A_{00},A_{10},A_{01},A_{11})$. Partitioning by the two choices as in [F, (14)] gives the following formula in our units. All four terms scale together when converting the row mass of five in [F, §8] to one.
$$
 T(x)=\max\{A_{00},A_{10}+x,A_{01}+a-x,A_{11}+a\}.
 \tag{2}
$$
Define
$$
 B=\max\{A_{00},A_{11}+a\},\qquad U=T(a),\qquad V=T(0).
$$
The endpoints are comparison words. Put all the marked mass at the first position for $U$ and at the second for $V$, deleting the zero atom. Deleting marks from a selection shows
$$
 A_{00}\ge\max(A_{10},A_{01}),\qquad
 \min(A_{10},A_{01})\ge A_{11}.
$$
Consequently $U=\max(B,A_{10}+a)$, $V=\max(B,A_{01}+a)$ and $B\le U,V\le B+a$. Substitution in (2) gives the identity of [A, §2.2, (*)].
$$
 T(x)=\max\{B,U-a+x,V-x\}\qquad(0\le x\le a).
 \tag{3}
$$
Indeed the extra terms $B-a+x$ and $B-x$ are at most $B$.

Denote the right side of [A, (J1)] by
$$
 \widehat T(x)=\max\{\min(U,V),U-a+x,V-x\}.
 \tag{4}
$$
For the fixed order, unmarked weights and total, [A, §5.1] gives
$$
 \widehat T(x)=T(x)\ \text{for every }0<x<a
 \quad\Longleftrightarrow\quad B=\min(U,V).
 \tag{5}
$$
For completeness, equality of the constants suffices by (3). If $B<\min(U,V)$ then $|U-V|<a$. At $x_*=(a+V-U)/2\in(0,a)$ the two affine terms agree at $(U+V-a)/2<\min(U,V)$. Hence (4) is strictly too large there. We call a marked word with such a failure an **obstruction**.

The candidate orders of [F, §8.1] have intervening labels on only one side of the marked label when the gap is nonempty. If the intervening labels are all larger, a selection using the second mark alone among the marks must skip the gap and can insert the first mark. Thus $A_{01}=A_{11}$ and $V=B$. For smaller intervening labels the reversed argument gives $A_{10}=A_{11}$ and $U=B$. Both arguments apply to an empty gap. This gives $B=\min(U,V)$ on these orders [A, §3.2]. We study general marked words and, in §4, a particular family from [C]. The obstructions below do not challenge the classification in [F].

## 2. The exact endpoint convention

### 2.1. From word indices to coordinates

**Proposition 1.** Under the five-row conventions of §1.1, no letter of label 2, 3 or 4 occurs strictly between the marked indices in the physical word if and only if
$$
 \boxed{P_2((p,q])=0,\qquad P_3((p,q))=0,\qquad P_4([p,q))=0.}
 \tag{6}
$$

**Proof.** Every atom strictly between $p$ and $q$ in coordinate order occurs strictly between the two indices. At $p$ a 2 precedes the first mark and a 4 follows it. At $q$ a 2 precedes the second mark and a 4 follows it. The only occurrences of row 3 at the endpoints are the marks themselves, by combination within each row. Thus the intervening 2's lie exactly in $(p,q]$, the intervening 3's in $(p,q)$ and the intervening 4's in $[p,q)$. All remaining masses are positive, so vanishing of the indicated masses is equivalent to absence of the corresponding atoms. $\square$

The coordinate condition of [C, §1.1] uses the open interval $(p,q)$ for all three rows. Formula (6) specifies exactly which endpoint ties must be added to that test.

### 2.2. Changes in the two edge costs

**Cost statement.** With the same marks, allow arbitrary intervening letters. Writing $E_i(0)$ for the cost with all the marked mass at $q$, we have
$$
 \boxed{\begin{aligned}
 E_2(x)&=E_2(0)+xP_2((p,q]),\\
 E_3(x)&=E_3(0)-xP_4([p,q)).
 \end{aligned}}
 \tag{7}
$$
The other two costs are unchanged. In particular, $E_2$ and $E_3$ are simultaneously constant as separate functions of $x$ exactly when both neighboring interval masses vanish. The total cost $E$ is constant exactly when those masses are equal.

**Proof.** Moving $x$ from $q$ to $p$ changes the marked contribution on edge $2,3$ by
$$
 x\bigl(\Pr(X_2>p)-\Pr(X_2>q)\bigr)=xP_2((p,q]).
$$
On edge $3,4$ the change is
$$
 x\bigl(\Pr(X_4<p)-\Pr(X_4<q)\bigr)=-xP_4([p,q)).
$$
All other contributions stay fixed. The two assertions about constancy follow from the slopes on the nonempty open interval $(0,a)$. $\square$

Condition (6) also examines the unmarked part of row 3. The cost tests in (7) involve only rows 2 and 4. Validity of (J1) for every positive split is governed by (5). The examples below and in §4 distinguish these questions.

### 2.3. Ties at the two forbidden endpoints

In the following three words $a=1$ and $0<x<1$. Each row has mass one. The first word places a 2 at $q$, the second places a 4 at $p$, and the third uses the two permitted ties.
$$
 \begin{aligned}
 W_q&=4\quad 1\quad 3_x\quad 5\quad (2,3_{1-x}),\\
 W_p&=(3_x,4)\quad 1\quad 3_{1-x}\quad 5\quad 2,\\
 W_0&=5\quad (2,3_x)\quad (3_{1-x},4)\quad 1 .
 \end{aligned}
 \tag{8}
$$

In $W_q$ the open coordinate interval contains only a 5. The 2 precedes the second mark at their common position. Without marks the word $4,1,5,2$ has optimum two. With the first mark alone one can use the 1 before it and the 5 after it. With the second alone one can take the 1 and 2 before it. No selection in these two states can improve on the unmarked optimum two. With both marks only the 1 is compatible. Only the earlier mark contributes to $E_2$. Both marks lie strictly after the 4, giving $E_3=1$. The two outside edges have zero cost.

Reversing position order and sending each label $i$ to $6-i$ maps $W_q$ with first mass $1-x$ to $W_p$ with first mass $x$. This reverses the edge list and interchanges the single-mark states. It also gives the correct increasing expansion at ties. In $W_p$ the open coordinate interval contains only a 1, and the 4 follows the first mark at $p$.

For $W_0$ the two marks are consecutive in the expansion. The unmarked word $5,2,4,1$ has optimum two. The 2 and 4 are compatible with every choice of the two marks. Only the two outside edges are inverted. These calculations give

| Word | $A$ | $B$ | $(U,V)$ | $(E_1,E_2,E_3,E_4)$ |
|---|---|---:|---|---|
| $W_q$ | $(2,2,2,1)$ | 2 | $(3,3)$ | $(0,x,1,0)$ |
| $W_p$ | $(2,2,2,1)$ | 2 | $(3,3)$ | $(0,1,1-x,0)$ |
| $W_0$ | $(2,2,2,2)$ | 3 | $(3,3)$ | $(1,0,0,1)$ |

Thus $W_q$ and $W_p$ have
$$
 T(x)=2+\max\{x,1-x\},\qquad
 E(W_q)=1+x,\qquad E(W_p)=2-x .
 \tag{9}
$$
For each of these two words, setting all four internal cuts to $p$ retains $2+x$ and setting them all to $q$ retains $3-x$. Each word violates just one of the three zero conditions in (6), and (4) gives 3 throughout. For $W_0$ the cuts $(p,p,q,q)$ retain the 2, both marks and the 4, so $T(x)=3$ and $E=2$.

## 3. Sharp error of the two-aggregate prediction

**Proposition 2.** For every finite weighted word with two marks of the same label as in §1.2,
$$
 \boxed{0\le\widehat T(x)-T(x)\le\min\{x,a-x\}\qquad(0<x<a).}
 \tag{10}
$$
A single six-letter word with five unit row totals and $a=1$ attains the upper bound for every positive split.

**Proof.** Since $B\le\min(U,V)$, (3)–(4) give the lower inequality. Each of $U-(a-x)$ and $V-x$ is at most $T(x)$. It follows that $\min(U,V)\le T(x)+(a-x)$ and also $\min(U,V)\le T(x)+x$. These two bounds control the constant term of (4), and its other terms already lie below or at $T(x)$. This proves (10).

Take the four positions
$$
 W_* = 1\quad (3_x,4)\quad (2,3_{1-x})\quad 5 .
 \tag{11}
$$
In the expansion the two outside letters 1 and 5 can be kept in every state. Omitting both marks leaves a choice of at most one of the intervening 4 and 2. With the first mark alone keep the 4, and with the second alone keep the 2. With both marks neither intervening letter can be kept. Hence
$$
 A=(3,3,3,2),\qquad B=3,\qquad U=V=4 .
$$
Only the 2 against the earlier mark and the later mark against the 4 contribute strict inversions. In particular,
$$
 (E_1,E_2,E_3,E_4)=(0,x,1-x,0),\qquad E=1 .
$$
The two neighboring masses in (7) are both one. The two individual costs vary while their sum stays constant. Formula (J1) fails throughout $0<x<1$. Indeed
$$
 T(x)=3+\max\{x,1-x\},\qquad \widehat T(x)=4 .
$$
All four cuts at $p$ or all four at $q$ realize the two alternatives. The excess of the prediction is $\min\{x,1-x\}$ on the entire open interval. $\square$

The word in (11) meets the open coordinate condition used in [C, §2]. Both forbidden endpoint ties occur, so it fails (6). With five positive rows, the four other labels and two distinct marks already require six letters.

## 4. Cost of the family with prescribed total

### 4.1. The class and its minimum length

Fix $0<a<1$ and an integer $k\ge1$. All rows have mass one, there are exactly $k$ unmarked atoms of row 3, and the index condition (6) holds. We consider obstructions as defined in §1.2. The minimum length in this class is $8+k$ by [C, Proposition 2]. We recall the lower bound to make the comparison in §4.4 precise.

By (5) an obstruction satisfies $U,V>B$, so $A_{10},A_{01}>A_{11}$. Let $u$ be the optimum before the first mark using labels at most 3 and $v$ the optimum after the second using labels at least 3. Under (6) the gap contains only 1's and 5's. Thus $A_{11}=u+v$. A single-mark selection that skips the gap has unmarked weight at most $u+v$. An optimum through the first mark alone must therefore use a 5 in the gap, and then all selected letters after the mark are 5's. This gives $A_{10}\le u+1$ and $v<1$. An optimum through the second mark alone must use a 1 in the gap, giving $A_{01}\le1+v$.

If rows 4 and 5 were both singletons, the 5 would lie in the gap and the 4 would precede the first mark, by (6) and $v<1$. Thus $A_{00}\ge2$. After the second mark only other 3's can contribute to $v$, so $v\le1-a$. This gives $A_{01}+a\le2\le B$, contradicting $V>B$. Reflection preserves (6) and the length, interchanges $U,V$ and preserves $B$. It rules out singleton rows 1 and 2 occurring together as well. The required length is at least $3+(k+2)+3=8+k$.

### 4.2. The specified assignment of masses

Use [C, (13)–(14)] with the unmarked mass of row 3 denoted by $p_0$. Set
$$
 h=\frac{3a}{4},\qquad c=1-h,\qquad p_0=1-a,\qquad
 \mathsf P=(3_{p_0/k})^k .
 \tag{12}
$$
The exponent indicates repetition. Give successive letters of the following word distinct increasing positions.
$$
 \mathsf P\quad 4_h\quad 2_c\quad 3_x\quad 1_1\quad 5_1\quad
 3_{a-x}\quad 4_c\quad 2_h .
 \tag{13}
$$
The two 3's outside $\mathsf P$ are the marks. Every letter has positive mass for $0<x<a$. The prefix contributes $1-a$ to row 3, and each of rows 2 and 4 has mass $h+c=1$. The other two rows are unit singletons. Exactly 1 and 5 intervene between the marks, so (6) holds.

For clarity we verify the four retention states of [C, (16)–(17)]. Here $c-p_0=a/4>0$ and $p_0+h=1-a/4<1$. When both marks are omitted, the prefix $\mathsf P\,4_h\,2_c$ has optimum $\max(p_0+h,c)\le1$ and the suffix $4_c\,2_h$ has optimum $\max(c,h)\le1$. Keeping the middle 1 excludes the prefix. Keeping the middle 5 excludes the suffix. Hence the unmarked optimum is two, attained by keeping the middle 1 and 5.

With both marks selected, neither middle letter fits. The best compatible prefix has weight $\max(p_0,c)=c$ and the best compatible suffix has weight $c$. With only the first mark, the best prefix still has weight $c$, and the 5 of weight one is the best continuation. With only the second mark, the 1 of weight one is the best preceding selection and the suffix contributes $c$. Therefore
$$
 \begin{aligned}
 A&=(2,2-h,2-h,2-2h),\\
 B&=2,\qquad U=V=2+a/4,\\
 T(x)&=2+\max\{0,x-3a/4,a/4-x\}.
 \end{aligned}
 \tag{14}
$$
In particular $2c+a=2-a/2<2$. This is an obstruction of minimum length. Its retention is at least two and equals two precisely on $[a/4,3a/4]$. Thus separate constancy of the edge costs under (6) does not ensure (J1).

### 4.3. Exact edge costs and sharp quotient

**Proposition 3.** For the family (12)–(13) and every $k\ge1$,
$$
 \boxed{\begin{aligned}
 (E_1,E_2,E_3,E_4)&=(c,(1-a)c+h,ah,c),\\
 E&=\frac{47}{24}+\frac{(6a-5)^2}{24},\\
 \frac{R^2}{E}&\le\frac{216}{47}.
 \end{aligned}}
 \tag{15}
$$
Equality in the quotient bound in (15) holds exactly when
$$
 a=\frac{5}{6},\qquad \frac{5}{24}\le x\le\frac{5}{8} .
 \tag{16}
$$

**Proof.** The sole 1 follows the first 2 of mass $c$ and precedes the last 2. The first 2 follows all the unmarked 3's, of total mass $1-a$, and the last 2 follows the entire third row. Only the two marked 3's follow the first 4, of mass $h$, and no 3 follows the last 4. The last 4, of mass $c$, follows the sole 5. These four comparisons give the edge vector in (15). The calculation uses only the total prefix mass and applies to every indicated $k$.

Adding the costs and substituting $h=3a/4$ gives
$$
 E=2c+(1-a)c+h+ah
   =3-\frac{5}{2}a+\frac{3}{2}a^2
   =\frac{47+(6a-5)^2}{24}.
$$
Since $2\le T(x)\le5$, we have $0\le R\le3$. Equality in $R^2/E\le9/(47/24)$ requires both $T(x)=2$ and $a=5/6$. At this total the interval in (14) is exactly the interval in (16), including both endpoints. This proves necessity and attainment. $\square$

### 4.4. Why minimum length alone is insufficient

Keep the order (13) and set
$$
 k=1,\qquad a=\frac{3}{4},\qquad p_0=\frac{1}{4},\qquad
 h=\frac{2}{3},\qquad c=\frac{1}{3} .
 \tag{17}
$$
This changes the prescription for $h$ in (12). The row totals, the index condition and the nine distinct positions are preserved. Here $c>p_0$ and $p_0+h=11/12<1$, so the same conditional selections and upper bounds in §4.2 give
$$
 \begin{aligned}
 A&=(2,4/3,4/3,2/3),\qquad B=2,\qquad U=V=25/12,\\
 T(x)&=2+\max\{0,x-2/3,1/12-x\}.
 \end{aligned}
 \tag{18}
$$
In particular $A_{11}+a=17/12<2$ and $B<\min(U,V)$. The word is an obstruction, and §4.1 proves minimality at these $a,k$.

Summing the same inverted pairs with the actual masses in (17) gives
$$
 (E_1,E_2,E_3,E_4)=(1/3,3/4,1/2,1/3),\qquad E=23/12 .
$$
Thus on the entire interval $[1/12,2/3]$ we have
$$
 T(x)=2,\qquad
 \boxed{\frac{R^2}{E}=\frac{108}{23}>\frac{216}{47}.}
 \tag{19}
$$
Outside that interval in $0<x<3/4$, (18) gives $T(x)>2$.

This nine-letter word disproves the extension of the quotient bound in (15) to all minimum-length obstructions. Its plateau $[1/12,2/3]$ strictly contains the prescribed interval $[3/16,9/16]$ at $a=3/4$. Whether the bound holds for all minimum-length obstructions whose set of splits with retention two is **exactly** $[a/4,3a/4]$ remains open here. We make no claim about the optimum over all minimum-length words.

## 5. Finite checks and scope of verification

The proofs apply to real masses. The following are separate exact calculations performed in preparing this English WIP. The counts refer to these calculations alone. The two earlier independent mathematical audits concerned the propositions. A separate independent review of the complete English WIP has confirmed the mathematics and the English text. The final comparison of the two editions remains pending.

For each fixed arrangement we enumerated all subsets of the expanded word, including the empty subset. We discarded selections with a decrease in labels and maximized the unmarked weight separately in the four states. For each positive split and each aggregate we also maximized the closed-cut sum directly on the original coordinate grid and summed the four strict inversion costs by pairs of positions. The closed-cut calculation checked the unrestricted value of $T$. It imposed no conditional exclusion of either mark.

We used the following grids.

* **Coordinates.** Choose $p<q$ from $\{1,2,3,4,5\}$. Place one unit atom of each of rows 1, 2, 4 and 5 independently at any of the five positions, allowing ties. Use $a=1$ with no other 3, or $a=2/3$ with the remaining $1/3$ at one of the three other positions. This gives $10\cdot5^4\cdot4=25{,}000$ arrangements. Use $x/a=j/6$ for $1\le j\le5$ and integer weights scaled by 18. We compared the intervening indices with (6), checked (7) and the error inequalities, and tested the interior crossing in §1.2 whenever the two constants differed.
* **Prescribed family.** Use (12)–(13) with $a=i/24$ for $1\le i\le23$ and $1\le k\le5$. For each pair take $x/a=j/36$ for $1\le j\le35$. This includes both boundaries of every interval in (14) and the equality cases in (16) on this grid.
* **Changed weights.** Use (17) with the same 35 split fractions. These include $x=1/12$ and $x=2/3$. For both families at distinct positions we scaled all masses by $24\cdot36\cdot60$. In every check inversion products scale by the square of the mass multiplier.

For each listed split and both aggregates, the table counts all $\binom{D+3}{4}$ weakly increasing quadruples of internal cuts on the same grid of $D$ positions. The counts exclude any additional evaluation at the interior crossing. This suffices by §1.1, since any initial cuts at $-\infty$ in the realizing construction can be moved together to the first grid position without losing selected atoms. Here $D=5$ for the coordinate grid and $D=8+k$ for (13).

| Check | Coordinate grid | Prescribed family | Changed weights |
|---|---:|---:|---:|
| Arrangements before choosing $x$ | 25,000 | 115 | 1 |
| Subsets examined | 2,800,000 | 365,056 | 512 |
| Positive splits | 125,000 | 4,025 | 35 |
| Aggregate evaluations | 50,000 | 230 | 2 |
| Cut quadruples, including aggregates | 12,250,000 | 4,591,996 | 18,315 |
| Discrepancies | 0 | 0 | 0 |

The finite checks support the examples and the arithmetic. The assertions for all real splits and unbounded $k$ follow from the proofs in §§1–4. The quotient calculation is confined to the family in (12)–(13) and the comparison in §4.4.

## References

[C] *Tied positions and minimal obstructions with a prescribed split mass in five-label ordered trimming*. Extension 5, audited English edition, 25 December 2026, work in progress. Sections 1–2 distinguish the index and coordinate conditions. Proposition 2 and §§3.1–3.2 give the minimum length at fixed total and count, the family and its retention. The relevant formulas in [C] are (13)–(14) and (16)–(17).

File `05-five-label-coordinate-interval-obstruction-and-prescribed-split-total-minimal-words-english-audited-2026-12-25.md`

SHA-256 `ca83fcb767b427e09cb05d43ff68d3bb888ce14f2db39670001294891ed3f27a`

[A] *Recovering the split interval from two aggregate words in five-label ordered trimming*. Extension 5, audited English edition, 25 December 2026, work in progress. Section 1.1 gives the physical conventions. Section 2 gives the conditional maxima and the identity (*). Section 3.2 proves (J1) for the candidate orders. Sections 5.1 and 5.3–5.4 give the general validity criterion and the obstruction and length arguments for equal rows.

File `05-five-label-split-interval-aggregate-criterion-and-two-mark-obstructions-english-audited-2026-12-25.md`

SHA-256 `0604ead11390d3d843f27b3167a233b3abe93613305df66353443ca5e378d755`

[F] *Equality in ordered trimming for five labels with at least thirteen excess atoms*. Extension 5, audited English edition, 25 December 2026, work in progress. Section 1 defines retention and the strict inversion cost. Section 8, in particular (14), gives the four conditional optima. Section 8.1 describes the one-sided gaps of candidate orders.

File `05-five-label-budgets-thirteen-and-above-equality-reconstruction-physical-words-and-near-maximizers-english-audited-2026-12-25.md`

SHA-256 `98e5cda6d4c2eddc9a0bb0caf6309ca69c423b01c4fe57d11eb8bb7e6dbd87d8`
