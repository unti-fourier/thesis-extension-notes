# Extremal physical words and unique masses for six labels with six or seven extra atoms

**Extension 5 · English research note · 25 December 2026 · Work in progress**

**Verification status.** The mathematical argument and exact calculations underlying this note passed an independent check against the audited reference [R]. The complete English text has passed a separate independent audit against the checked material, including reproduction of the calculations. This work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been established.

## Abstract

For six ordered labels and total atom budgets of twelve and thirteen, we classify the physical words attaining the sharp positive-energy trimming ratio. There are **482** words at the first budget and **238** at the second, counting a word and its reflection separately. Each word determines a unique vector of positive masses when every row has mass one. We use the sharp bounds and exhaustive reduced-order classification of [R]. We then solve the real stationarity equations for each reduced order and test all its linear extensions by physical closed cuts. The distinction between the two steps matters. Of the 10,210 extensions, only 720 retain the extremal value. The appendix gives an exact verifier for these steps.

## 1. What is counted

Let $X_i$ be independent real random variables with finitely supported probability laws $P_i$, $1\le i\le6$. Call a label a row. Discard zero mass and combine atoms of the same row at the same position. A position used by several rows counts once per row. Write $n=\sum_i\#\operatorname{supp}P_i$ and require $n\le6+b$, where $b=6$ or $7$. Put

$$
 E=\sum_{i=1}^5 \Pr(X_i>X_{i+1}),\qquad
 T=\max_{-\infty=c_0\le c_1\le\cdots\le c_6=+\infty}
    \sum_{i=1}^6 P_i([c_{i-1},c_i]),\qquad
 R=6-T .
 \tag{1}
$$

The intervals are closed on the real line. Equal cuts are allowed. For each budget write $C_{6,6+b}$ for the supremum of $R^2/E$ over the allowed inputs with $E>0$.

Sort the positive atoms by position and break ties by increasing label. We count the resulting **label strings**, called physical words here, and record the masses in the same order. Each label occurrence is identified by its row and its occurrence number within that row. Reflection sends a word $w$ to

$$
 w^\dagger=(7-w_n,\ldots,7-w_1)
$$

and reverses its mass vector. It preserves the tie convention, $T$ and $E$. For example, an ascending tied block remains ascending after both reversals.

Replacing the sorted positions by distinct increasing ranks preserves the statistics in (1). For each strict inversion contributing to $E$, the earlier letter has label exactly one larger than the later letter. Equal physical positions give no such pair. Every selection by closed cuts is a nondecreasing subsequence of labels. Conversely, for a nondecreasing subsequence take each internal cut to be the largest selected original position in the rows up to that cut, or $-\infty$ if there is none. Each selected atom is retained, including at ties. Thus $T$ is the maximum weight of a nondecreasing subsequence. This also explains why the count does not distinguish different spacings or different ways of producing the same expanded word.

**Theorem.** Under the sharp bounds and reduced-order exhaustion in [R], the complete equality classification at positive energy is as follows. Both budgets are exhausted at equality.

| Extra atoms $b$ | $n$ | Sharp $K=C_{6,6+b}$ | $T$ at equality | $E$ at equality | Words | Reflection pairs |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 12 | $29/3$ | $25/9$ | $87/81=29/27$ | 482 | 241 |
| 7 | 13 | $39/4$ | $33/12=11/4$ | $156/144=13/12$ | 238 | 119 |

No attaining word is fixed by reflection. For each attaining word the positive masses in physical order are unique. Table 1 and the extension test in §5 give a constructive description of all these words and masses. The result makes no uniqueness claim for real positions and no assertion about any other budget.

### Table 1. Representatives, mass numerators and numbers of extensions

The denominator $H$ is **9** in rows 1–7 of the table and **12** in rows 8–10. Read the numerator list from left to right in the displayed word. Each of the six label sums is $H$. Counts are for the displayed orientation alone. Each reflected class has the same counts.

| ID | $b$ | Representative | Numerators in physical order | All extensions | Attaining |
|---:|---:|:---|:---|---:|---:|
| 1 | 6 | `434545656123` | `2 2 6 1 1 7 1 1 8 9 9 7` | 170 | 5 |
| 2 | 6 | `454565612323` | `8 1 1 7 1 1 8 9 7 2 2 7` | 546 | 14 |
| 3 | 6 | `456561232343` | `8 8 1 1 8 9 7 2 2 6 1 1` | 453 | 10 |
| 4 | 6 | `434565612323` | `1 1 8 7 2 2 7 9 8 1 1 7` | 441 | 17 |
| 5 | 6 | `454561232343` | `7 1 1 8 9 9 7 2 2 6 1 1` | 216 | 3 |
| 6 | 6 | `454565612123` | `8 1 1 7 1 1 8 7 2 2 7 9` | 771 | 137 |
| 7 | 6 | `456561212343` | `8 8 1 1 8 7 2 2 7 8 1 1` | 501 | 55 |
| 8 | 7 | `3434545656123` | `1 2 2 8 2 2 8 2 2 10 12 12 9` | 200 | 5 |
| 9 | 7 | `3454565612323` | `1 10 2 2 8 2 2 10 12 10 2 2 9` | 721 | 9 |
| 10 | 7 | `3454565612123` | `1 10 2 2 8 2 2 10 10 2 2 10 11` | 1,086 | 105 |

For any extension, carry each numerator with its atom. Equivalently, the $j$th occurrence of a label receives the numerator of the $j$th occurrence of that label in the representative. For a reflected class start with the reflected representative and the reversed list. The final test is $HT=25$ for $b=6$ and $HT=33$ for $b=7$.

## 2. The input from the reduced problem

Fix the order within each row and all interleavings of consecutive rows. These data can be read from a word by projecting it onto each pair $i,i+1$. Take the transitive closure of the specified comparisons. A physical realization is a linear extension of this partial order. The inverted pairs contributing to $E$ are fixed.

A relaxed chain is a nonempty subsequence whose successive label differences are 0 or 1. Such a chain is present in every extension, since every step follows a prescribed comparison. Write $T_{\rm adj}$ for its largest weight. Thus $T_{\rm adj}\le T$. By [R, §9.1] the extension that always takes an available minimal atom of greatest label realizes $T=T_{\rm adj}$ for every positive mass assignment. In particular, the relaxed ratio is attainable by a physical order. At a physical maximum with $E>0$, a strict gap $T>T_{\rm adj}$ would give a strictly larger ratio in that realization.

If two successive atoms within one row have no neighboring-row atom between them, their comparisons with both neighboring rows agree. Combining them preserves $E$ and $T_{\rm adj}$, since a relaxed chain containing one can include both. Repeat until no such pair remains. A physical maximizer therefore gives a reduced order attaining the same value. Each reduced maximizer uses all $6+b$ atoms, as justified below. It follows that a maximizer could not have lost an atom in this process or started below budget.

**Dependence on [R].** We use Theorem 1 and §§9.1–9.5 of [R], including its Appendix A. At target $29/3$ its weak feasibility test covers all reduced sizes up to 12 and has seven distinct feasible reduced orders up to reflection. At target $39/4$ the smaller sizes are excluded by $29/3<39/4$, and size 13 has three distinct feasible reduced orders up to reflection. The weak test needs only one witness per feasible order for the structural conclusions of [R, §9.4]. Mass uniqueness requires a further argument.

Here is also a way to identify the orders without relying on the order of output of that test. Every representative in Table 1 is reduced, as one checks between consecutive occurrences of each label. Projecting onto the five neighboring pairs distinguishes their comparison data up to reflection. Equivalently, §5 verifies that the twenty oriented sets of extensions are disjoint. The mass and cut calculations below exhibit equality for every displayed representative. These seven and three distinct reduced classes therefore exhaust the respective counts in [R], and all have full size. This use of the counts requires only the upper bounds and coverage in [R]. The computations in §§3–5 can be performed on the ten displayed words before invoking exhaustiveness.

## 3. A finite test for all real masses

### 3.1. Coordinates and stationarity

Fix one representative. List all inclusion-maximal relaxed chains $P$ and let $O_P$ be the row vector indicating the complement of $P$. With positive masses, each nonmaximal chain has smaller weight than some maximal one. The verifier enumerates all nonempty position masks in decreasing numerical order, accepts the step condition of §2, and discards a set already contained in a retained set. Every proper superset has a larger mask, so this produces exactly the required family.

Temporarily allow a common row sum $s>0$. Let $V$ be the $n$ by $d$ matrix with $d=n-5$ whose first column has a one at the last occurrence of each row and zeros elsewhere. For each nonfinal occurrence $j$ of a row with last occurrence $k$, include the column $e_j-e_k$. Thus $m=Vz$ parametrizes all mass vectors with equal row sums, and $z_1=s$. The code stores the columns as a list. Let $B$ be the symmetric zero-diagonal adjacency matrix of inverted consecutive-label pairs. With $O$ formed from the vectors $O_P$, put

$$
 G=V^{\mathsf T}BV,\qquad A=OV,\qquad
 E(z)=\tfrac12 z^{\mathsf T}Gz,\qquad
 D(z)=\min_P A_Pz=6s-T_{\rm adj}(Vz).
 \tag{2}
$$

We use the homogeneous energy, the sum of the products of the incident masses. At row sum one and physical equality we have $D=R$. The ratio $D^2/E$ is invariant under positive rescaling, so impose $D=1$ at equality. This is legitimate since $K>0$ and $E>0$.

Let $S$ be the set of indices with strictly positive multipliers. It can be a proper subset of the active chains. The exact system we test, for each nonempty $S$, is

$$
 \begin{aligned}
 Gz &= A_S^{\mathsf T}\lambda,&
 A_Sz &= \mathbf 1,&
 K\sum_{P\in S}\lambda_P &= 2,\\
 Vz &>0,& \lambda &>0,& Az &\ge\mathbf 1 .
 \end{aligned}
 \tag{3}
$$

The inequalities are componentwise. In particular an unselected chain may be tied, and its outside mass may never be smaller than one.

To prove necessity, consider a positive maximizer of $D^2/E$ in the common-row-sum coordinates. All sufficiently small variations in these coordinates preserve positivity. The directional derivative of $D$ in direction $v$ is the minimum of $A_Pv$ over the active chains. At $D=1$ we have $E=1/K$. Hence the derivative of $D^2/E$ has the sign of

$$
 \min_{P:A_Pz=1}\big((2/K)A_Pv-(Gz)^{\mathsf T}v\big).
$$

If $Gz$ lay outside the convex hull of the active vectors $(2/K)A_P^{\mathsf T}$, strict separation would make this expression positive for some $v$. This contradicts maximality. Taking the positive part of the resulting convex weights and multiplying by $2/K$ gives (3). This is the common-sum form of the stationarity argument in [R, (50)–(51)].

Conversely, any solution of (3) has $D=1$ and

$$
 2E=z^{\mathsf T}Gz=(A_Sz)^{\mathsf T}\lambda=2/K .
$$

It attains $K$ in the relaxation. Whether a particular extension attains $K$ for these masses is settled by its physical retention. All equations and inequalities are over the reals. Clearing the denominator of $K$ gives an integer linear system.

### 3.2. Why independent supports suffice

Call a support independent when the rows of $A_S$ are linearly independent. For a dependent feasible support choose $u\ne0$ with $A_S^{\mathsf T}u=0$. Then

$$
 \sum_{P\in S}u_P=u^{\mathsf T}A_Sz=0 .
$$

Thus $u$ has both signs. Keeping $z$ fixed, the vector $\lambda+tu$ is nonnegative on a bounded closed interval with zero in its interior. At each endpoint at least one coordinate vanishes. Drop the zero coordinates there. Each endpoint gives a smaller feasible support with the very same $z$, and the union of the two supports is $S$ because their interior convex combination is strictly positive on $S$. Induction expresses every feasible support as a union of feasible independent supports at that mass vector.

Conversely, if feasible independent supports have the same $z$, extend the multipliers by zero to their union and average them with positive coefficients summing to one. The average has exactly that union as positive support and satisfies (3). In each class the independent solutions below have one common row-normalized mass vector. They also have the same $z$ at $D=1$, since that normalization fixes the scale and $V$ is injective. Consequently all distinct nonempty unions count exactly the feasible supports in that class. This argument proves uniqueness of the masses even when multipliers are nonunique.

## 4. Exact elimination and its exceptional cases

### 4.1. Enumeration

In each class, with $p$ maximal chains, the verifier tests the rank of $A_S$ for all $2^p-1$ nonempty subsets. On independent supports it eliminates the equalities of (3). Using a pivot row $a$ at column $j$, replace another row $v$ with $a_jv-v_j a$ when $v_j\ne0$, followed by division by the positive common divisor if needed. The pivot is nonzero, so the operation preserves the solution set over the reals. Pivoting only in coefficient columns detects inconsistent right sides. For a consistent system of full column rank, division at the pivots gives the unique solution in rational numbers. All entries of $Vz$, the selected multipliers and every residual $A_Pz-1$ are then checked with their stated strictness.

The following counts refer to **one representative per reflection pair of classes**. A support mask uses bit $j-1$ for the $j$th chain in increasing numerical order of position masks. The first physical position has bit zero in a position mask.

| ID | $p$ | Nonempty | Independent | Feasible independent masks | Feasible after unions |
|---:|---:|---:|---:|:---|---:|
| 1 | 10 | 1,023 | 603 | 552, 642 | 3 |
| 2 | 6 | 63 | 59 | 54, 57 | 3 |
| 3 | 7 | 127 | 119 | 107, 115 | 3 |
| 4 | 7 | 127 | 119 | 103, 109 | 3 |
| 5 | 7 | 127 | 119 | 107, 115 | 3 |
| 6 | 6 | 63 | 59 | 54, 57 | 3 |
| 7 | 7 | 127 | 119 | 107, 115 | 3 |
| 8 | 10 | 1,023 | 603 | 536, 548, 578, 617, 641, 662 | 45 |
| 9 | 7 | 127 | 119 | 102, 105 | 3 |
| 10 | 7 | 127 | 119 | 102, 105 | 3 |

| $b$ | Nonempty | Independent | Inconsistent independent | Consistent independent with free variables | Feasible independent | All feasible |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 1,657 | 1,197 | 1,089 | 4 | 14 | 21 |
| 7 | 1,277 | 841 | 743 | 0 | 10 | 51 |
| Total | 2,934 | 2,038 | 1,832 | 4 | 24 | 72 |

For each ID, the set of mass vectors $Vz/z_1$ obtained from feasible independent supports has cardinality one and is exactly the entry of Table 1 divided by $H$. The 72 supports group multiplier choices by their positive index sets. Each class admits only one normalized mass vector.

### 4.2. Four singular systems

All four consistent rank-deficient systems **on independent supports** belong to ID 1. The ten maximal chain masks there, in order, are

$$
 365,\ 366,\ 373,\ 374,\ 429,\ 430,\ 437,\ 438,\ 2050,\ 3584.
$$

In the coordinate order $(z,\lambda_S)$ with increasing support indices, elimination leaves only the last multiplier $t=\lambda_{10}$ free. The following two entries of the affine solution already decide each case.

| Support mask | $S$ | Index $i$ with $\lambda_i=4/29-t$ | Chain $j$ with $A_jz-1=t-4/29$ |
|---:|:---|---:|---:|
| 553 | $\{1,4,6,10\}$ | 1 | 2 |
| 616 | $\{4,6,7,10\}$ | 7 | 8 |
| 646 | $\{2,3,8,10\}$ | 3 | 4 |
| 658 | $\{2,5,8,10\}$ | 5 | 6 |

Strict positivity forces $t<4/29$, while the residual condition forces $t\ge4/29$. At equality the vanishing multiplier must be removed, leaving mask 552 in the first two cases and 642 in the last two. The coefficient $4/29$ uses $D=1$. Normalizing row sums to one multiplies the masses and multipliers by $R=6-25/9=29/9$, so the corresponding boundary is $4/9$. No interval of additional positive mass solutions is lost at the boundary.

### 4.3. Separate checks on the linear systems

An independent calculation directly treated all 2,934 supports, including dependent ones. It parametrized each consistent system by its free variables and eliminated the inequalities by pairing lower and upper bounds, retaining strictness if either bound was strict. For a variable bounded on only one side, that side imposes no further constraint after elimination. This procedure is exact over the reals. It gave the following counts.

| $b$ | Inconsistent | Consistent, full column rank | Consistent, rank deficient | Feasible |
|---:|---:|---:|---:|---:|
| 6 | 1,447 | 104 | 106 | 21 |
| 7 | 1,078 | 98 | 101 | 51 |

The feasible masks agreed with the unions in §4.1. At every feasible support the mass coordinates were constant on the affine solution space. Rank deficiency from dependent multipliers is compatible with this result. Repeating the calculation after reflection permuted the masks and reversed the mass vectors. A separate check on the 2,038 independent supports used the original atom coordinates, row sums one, within-row gradient differences and the zero sum of the six row constants from [R, (50)]. It confirmed the same mass vectors and the four excluded systems.

The appendix uses the rank and union argument of §3.2. It solves the independent systems in the displayed orientation and transports their masses to the reflected orientation. The direct elimination on dependent systems, the reflected linear solves and the separate row-sum-one calculation are independent checks outside that program.

## 5. From adjacent comparisons to physical equality

### 5.1. All extensions in both orientations

Start with the occurrence indices in a representative and interchange two consecutive entries whenever their labels differ by more than one. A swap preserves every prescribed comparison. Such consecutive entries cannot be linked by an indirect order relation, since an intermediate element of a path would have to lie between them. Conversely, given a target linear extension, move its first entry to the front of the current order. All entries it crosses are incomparable with it, hence have labels differing by more than one. Fix that entry and repeat on the suffix. This proves connectivity under the allowed swaps. A visited set of permutations therefore yields every extension exactly once.

Within-row order identifies all occurrence indices from the label string. The verifier additionally checks that no string recurs across classes or orientations and that no string is fixed by reflection. It generates both orientations explicitly. In a separate check, recursively deleting any available minimal atom gave the same extension sets for all twenty oriented classes.

### 5.2. Direct cuts, subsequences and energy

For an extension $u$ let $a_j$ be the transported mass numerators, so each row has sum $H$. Let $L_i(k)$ denote the sum of numerators of label $i$ among the first $k$ positions. On distinct ranks one can separate the six blocks by five weakly ordered gaps, allowing empty blocks. A nondecreasing subsequence fits such a partition, and all correctly labelled entries of any partition form such a subsequence. By §1, this computes the original closed-cut maximum even for expanded ties. Telescoping the block sums gives

$$
 \begin{aligned}
 HT &= H+\max_{0\le k_1\le\cdots\le k_5\le n}
           \sum_{i=1}^5\big(L_i(k_i)-L_{i+1}(k_i)\big),\\
 H^2 E &= \sum_{\substack{p<q\\ u_p=u_q+1}} a_p a_q .
 \end{aligned}
 \tag{4}
$$

The verifier evaluates every gap tuple in (4). Independently, initialize six best ending weights to zero. Reading an occurrence of label $j$ and numerator $a$, replace the entry for $j$ by $a+\max_{i\le j}\mathrm{best}_i$. Every earlier subsequence ending at a label at most $j$ can be extended, and positive weight makes this update at least as good as the previous entry for $j$. Induction gives the maximum subsequence weight as the largest final entry. It agrees with the cut maximum for each word. A separate calculation used a right-to-left recurrence indexed by starting position.

| $n$ | Extensions before reflection | Attaining before reflection | Extensions, both orientations | Attaining, both orientations | Tuples per word $\binom{n+5}{5}$ | Tuple evaluations |
|---:|---:|---:|---:|---:|---:|---:|
| 12 | 3,098 | 241 | 6,196 | 482 | 6,188 | 38,340,848 |
| 13 | 2,007 | 119 | 4,014 | 238 | 8,568 | 34,391,952 |
| Total | 5,105 | 360 | 10,210 | 720 | — | 72,732,800 |

The pair sum in (4) is 87 for all the twelve-letter extensions and 156 for all the thirteen-letter extensions. The least retention numerators are 25 and 33, respectively. The ratios there are

$$
 \frac{(54-25)^2}{87}=\frac{29}{3},\qquad
 \frac{(72-33)^2}{156}=\frac{39}{4}.
$$

A larger retention numerator strictly decreases the ratio. Since each representative itself attains the indicated value, §2 identifies every possible reduced class. Section 3 and the exhaustive test of §4 force the masses. The physical test then gives exactly the words counted above. Conversely each counted word with its transported masses is realized at distinct increasing positions and attains the bound. This proves the theorem.

### 5.3. Two failures of equality within the same reduced classes

The following words keep the adjacent data of IDs 1 and 8, respectively. In each case the final occurrence of label 6 has moved to the right across labels 1 and 2. The order relative to its own row and to label 5 is unchanged.

| ID | Word | Numerators in physical order | $HT$ | $H^2E$ | $R^2/E$ |
|---:|:---|:---|---:|---:|---:|
| 1 | `434545651263` | `2 2 6 1 1 7 1 1 9 9 8 7` | 26 | 87 | $784/87$ |
| 8 | `3434545651263` | `1 2 2 8 2 2 8 2 2 12 12 10 9` | 34 | 156 | $361/39$ |

Both retain one extra numerator unit. Their ratios are strictly below the respective targets. By mass uniqueness in the relaxed problem, changing the masses cannot make either word extremal.

## 6. Reproduction and scope

Serialize one attaining set at a time by sorting its digit strings in lexicographic order, appending one LF to **each** string including the last, and concatenating as ASCII. The data contain only the expanded label strings. The masses are recovered by Table 1.

| $n$ | Lines | Bytes | SHA-256 of the serialized set |
|---:|---:|---:|:---|
| 12 | 482 | 6,266 | `8ae5d4fadcf7ef4ae2a37230f76a296b12669eec809f0cd25db530c2f8e74f71` |
| 13 | 238 | 3,332 | `eed09de0b746bad7fa92714194f54ab5f27ed7fc8b34a356533ba5ac4e204279` |

The verifier below uses only the Python standard library. Run the fenced source in Python 3.9 or later with assertions enabled. For each size it prints $n$, the six support counts in the summary table of §4.1, the number of oriented extensions, the number attaining equality, the number of cut tuples evaluated, the serialized byte count and the digest. The six counts in order are nonempty, independent, inconsistent independent, consistent singular independent, feasible independent and feasible after unions. It checks reduction of each input word, the feasible independent masks from §4.1 and the two controls in §5.3. Its input consists of ten representatives, the two target values and check data. It does not repeat the global search of [R]. The masses are solved before comparison with the tabulated numerators.

**Reference [R].** *Sharp ordered trimming for six labels with 6 to 191 extra atoms*. Extension 5, audited English research note, 25 December 2026, work in progress. The fixed version is `05-six-label-finite-atomic-budgets-six-through-one-hundred-ninety-one-english-audited-2026-12-25.md`, 93,338 bytes, 1,323 LF, SHA-256 `033e84876c0baee40e04332891d6054a7b01b53a33aa4d4a705f9b2521332882`. The dependencies are §1.1, Theorem 1 for $b=6,7$, §9 and Appendix A. In particular, the seven and three feasible leaves in §9.5 concern reduced orders. The positive multiplier supports and physical extensions counted here are different objects.

## Appendix. Compact exact verifier

The Python source between the fences, including its final LF and excluding both fence lines, has 6,905 ASCII bytes and 177 LF. Its SHA-256 is `d980f8f9bf0dc3b13d975906c13c3b7bf3d6ea5a10945be38620e225184016d7`.

```python
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations, combinations_with_replacement
from math import gcd, lcm

if not __debug__:
    raise RuntimeError("Enable assertions")
reps = ("434545656123 454565612323 456561232343 434565612323 "
        "454561232343 454565612123 456561212343 "
        "3434545656123 3454565612323 3454565612123").split()
expected = [(170,5),(546,14),(453,10),(441,17),(216,3),(771,137),
            (501,55),(200,5),(721,9),(1086,105)]
weights = [
    "2 2 6 1 1 7 1 1 8 9 9 7",
    "8 1 1 7 1 1 8 9 7 2 2 7",
    "8 8 1 1 8 9 7 2 2 6 1 1",
    "1 1 8 7 2 2 7 9 8 1 1 7",
    "7 1 1 8 9 9 7 2 2 6 1 1",
    "8 1 1 7 1 1 8 7 2 2 7 9",
    "8 8 1 1 8 7 2 2 7 8 1 1",
    "1 2 2 8 2 2 8 2 2 10 12 12 9",
    "1 10 2 2 8 2 2 10 12 10 2 2 9",
    "1 10 2 2 8 2 2 10 10 2 2 10 11",
]
masks = [[552,642],[54,57],[107,115],[103,109],[107,115],[54,57],[107,115],
         [536,548,578,617,641,662],[102,105],[102,105]]
controls = {"434545651263": (26,F(784,87)), "3434545651263": (34,F(361,39))}
special = {553:(1,2), 616:(7,8), 646:(3,4), 658:(5,6)}
digests = {12:"8ae5d4fadcf7ef4ae2a37230f76a296b12669eec809f0cd25db530c2f8e74f71",
           13:"eed09de0b746bad7fa92714194f54ab5f27ed7fc8b34a356533ba5ac4e204279"}

def pivots(M, k):
    X = [v[:] for v in M]
    p = []
    for j in range(k):
        r = len(p)
        h = next((i for i in range(r, len(X)) if X[i][j]), None)
        if h is None:
            continue
        X[r], X[h] = X[h], X[r]
        a = X[r]
        p.append(j)
        for i, v in enumerate(X):
            if i != r and v[j]:
                t = [a[j]*x - v[j]*y for x, y in zip(v, a)]
                f = gcd(*t) or 1
                X[i] = [x//f for x in t]
    return p, X

def dot(v, x):
    return sum(a*b for a, b in zip(v, x))

def masses(w, K, expected_masks):
    n = len(w)
    I = range(n)
    rows = [[j for j in I if w[j] == i] for i in range(1,7)]
    for r in rows:
        for j,k in zip(r,r[1:]):
            assert any(abs(w[i]-w[j]) == 1 for i in range(j+1,k))
    edges = [(i,j) for i,j in combinations(I,2) if w[i] == w[j]+1]
    V = [[int(i in [r[-1] for r in rows]) for i in I]]
    V += [[int(i==j)-int(i==r[-1]) for i in I] for r in rows for j in r[:-1]]
    d = len(V)
    G = [[sum(u[i]*v[j]+u[j]*v[i] for i,j in edges) for v in V] for u in V]
    P = []
    for s in range(2**n-1, 0, -1):
        z = [w[i] for i in I if s>>i & 1]
        if all(0 <= j-i <= 1 for i,j in zip(z,z[1:])) and not any(s&t == s for t in P):
            P.append(s)
    if w == tuple(map(int,reps[0])):
        assert P[::-1] == [365,366,373,374,429,430,437,438,2050,3584]
    A = [[sum(v[i] for i in I if not (s>>i & 1)) for v in V] for s in P[::-1]]
    total = 2**len(A)-1
    independent = empty = 0
    singular, good, unique = [], [], set()
    for b in range(1, total+1):
        J = [i for i in range(len(A)) if b>>i & 1]
        L = [A[i] for i in J]
        r = len(L)
        if len(pivots(L,d)[0]) < r:
            continue
        independent += 1
        k = d+r
        M = [g+[-t[i] for t in L]+[0] for i,g in enumerate(G)]
        M += [t+[0]*r+[1] for t in L] + [[0]*d+[K.numerator]*r+[2*K.denominator]]
        p, X = pivots(M,k)
        if any(t[-1] for t in X[len(p):]):
            empty += 1
            continue
        u = [F(t[-1],t[j]) for j,t in zip(p,X)]
        if len(p) < k:
            assert p == list(range(k-1)) and J[-1] == 9
            v = [F(-t[-2],t[j]) for j,t in zip(p,X)]
            i,j = special[b]
            h = d + J.index(i-1)
            assert (u[h],v[h]) == (F(4,29),-1)
            assert (dot(A[j-1],u[:d])-1,dot(A[j-1],v[:d])) == (-F(4,29),1)
            singular.append(b)
            continue
        m = [dot(t,u[:d]) for t in zip(*V)]
        if min(m)>0 and min(u[d:])>0 and min(dot(t,u[:d]) for t in A)>=1:
            good.append(b)
            unique.add(tuple(x/u[0] for x in m))
    assert singular == (sorted(special) if w == tuple(map(int,reps[0])) else [])
    assert good == expected_masks and len(unique) == 1
    unions = {0}
    for b in good:
        unions |= {z|b for z in unions}
    x = unique.pop()
    H = lcm(*(a.denominator for a in x))
    nums = tuple(int(a*H) for a in x)
    assert all(sum(nums[i] for i in r)==H for r in rows)
    return H, nums, (total,independent,empty,len(singular),len(good),len(unions)-1)

def reverse(w):
    return tuple(7-x for x in w[::-1])

def extensions(w):
    todo = [tuple(range(len(w)))]
    seen = set(todo)
    for z in todo:
        yield z
        for i in range(len(w)-1):
            if abs(w[z[i]]-w[z[i+1]]) > 1:
                t = z[:i]+(z[i+1],z[i])+z[i+2:]
                if t not in seen:
                    seen.add(t)
                    todo.append(t)

def physical(w, m, H, cuts):
    best = [0]*7
    pref = [[0] for _ in range(7)]
    for j,x in zip(w,m):
        best[j] = x + max(best[:j+1])
        for i in range(1,7):
            pref[i].append(pref[i][-1]+(x if j==i else 0))
    a,b,c,d,e = ([x-y for x,y in zip(pref[i],pref[i+1])] for i in range(1,6))
    T = H + max(a[i]+b[j]+c[k]+d[l]+e[t] for i,j,k,l,t in cuts)
    assert T == max(best)
    E = sum(m[i]*m[j] for i,j in combinations(range(len(w)),2) if w[i]==w[j]+1)
    return T,E

for n in (12,13):
    K, den, keep, cost = (F(29,3),9,25,87) if n==12 else (F(39,4),12,33,156)
    cuts = list(combinations_with_replacement(range(n+1),5))
    seen, hits, stats = set(), set(), [0]*6
    checked = 0
    for rep, counts, nums, target_masks in zip(reps,expected,weights,masks):
        if len(rep) != n:
            continue
        w = tuple(map(int,rep))
        H, m, s = masses(w,K,target_masks)
        assert H == den and m == tuple(map(int, nums.split()))
        stats = [a+b for a,b in zip(stats,s)]
        for y,v in ((w,m),(reverse(w),m[::-1])):
            count = equal = 0
            for z in extensions(y):
                u = tuple(y[i] for i in z)
                assert u not in seen and u != reverse(u)
                seen.add(u)
                T,E = physical(u,tuple(v[i] for i in z),H,cuts)
                ratio = F((6*H-T)**2,E)
                assert E == cost and ratio <= K and (ratio==K)==(T==keep)
                label = "".join(map(str,u))
                if label in controls:
                    assert (T,ratio) == controls[label] and rep in (reps[0],reps[7])
                    checked += 1
                count += 1
                if ratio == K:
                    hits.add(u)
                    equal += 1
            assert (count,equal)==counts and y in hits
    assert checked == 1 and {reverse(x) for x in hits} == hits
    data = "".join("".join(map(str,w))+"\n" for w in sorted(hits)).encode("ascii")
    digest = sha256(data).hexdigest()
    assert digest == digests[n]
    print(n, *stats, len(seen), len(hits), len(seen)*len(cuts), len(data), digest)
```
