# Finding the greatest admissible start by scanning saturated intervals

**Extension 1 · D14.4 · Independent Lean verification of S1–S6 · English working paper (WIP) · 25 December 2026**

**Status.** The Lean module `D14SaturatedScan` passed independent verification within the scope described below. This English summary passed an independent full-text check against the formal statements and the verification records. The work has not been peer reviewed. External primary sources have not been checked, and priority has not been established.

## Result

A branch starts at a nonnegative integer scale $y$ and descends by one at each of $L$ steps, where $0\le L\le y$. It consumes one cell at every scale from $y-L$ through $y$, including both endpoints. A leaf with $L=0$ still consumes one cell. At a scale with no remaining cells, every start that would use that scale is forbidden.

Given a list of nonempty intervals covering exactly the saturated scales within the full scale domain $[0,U]$, the scan returns the greatest member of the current candidate set in `D14UnitGreedy`, or `none` exactly when that set is empty. The ordering hypothesis is **nonincreasing right endpoints**. Intervals may repeat, overlap or nest. The starting scales that survive the capacity test can have gaps.

For example, let the preceding branch start at 6 and descend five times. Use a capacity of one at scale 1 and two at every other scale in $0,\ldots,6$. The branch uses scales 1 through 6, saturating only scale 1. For a leaf with allowed starts $[0,2]$, all three starts pass the adjacent-pair test. The capacity test leaves $\{0,2\}$. The scan returns 2. Assuming that feasibility is monotone in the proposed start would fail on this example.

## The formal statements

### S1. From exhausted scales to closed forbidden intervals

Let $U\in\mathbb N$ be the largest scale, $r\colon\mathbb N\to\mathbb N$ the residual capacity function, and $\mathcal R$ a finite list of pairs with natural endpoints $[a,b]$, called runs. All intervals are over the integers, and $0\in\mathbb N$. The module separates four properties.

| Lean predicate | Meaning |
|---|---|
| `Valid` | Each run satisfies $a\le b$. |
| `Exact` | For every $0\le s\le U$, $r(s)=0$ if and only if some run contains $s$. |
| `Ordered` | For any earlier run and any later run, the later right endpoint is at most the earlier one. |
| `Bounded` | Each right endpoint is at most $U$. |

On natural numbers, `band L y` uses truncated subtraction. The identity in `band_iff` is valid even before imposing $L\le y$.

$$
s\in\operatorname{band}(L,y)
\quad\Longleftrightarrow\quad s\le y\le s+L.
$$

For a valid run, `run_forbidden_iff` gives

$$
[a,b]\cap\operatorname{band}(L,y)\ne\varnothing
\quad\Longleftrightarrow\quad a\le y\le b+L.
$$

For the reverse direction take $s=\min(b,y)$. Thus `fits_iff_avoids` proves, under `Valid` and `Exact` and for $y\le U$,

$$
\operatorname{fits}(r,L,y)
\quad\Longleftrightarrow\quad
\forall [a,b]\in\mathcal R,\quad y<a\ \lor\ b+L<y .
$$

Here `fits` requires at least one available cell at each scale in the band. Every scale tested is at most $y$, so the equivalence needs neither `Bounded` nor `Ordered`. The branch's start interval separately enforces $L\le y$.

### S2. The signed scan

For integer bounds $\ell,v$, let $\mathcal A$ consist of the integers $z$ with $\ell\le z\le v$ that satisfy the strict avoidance test above. In Lean this is the predicate `allowed L lo rs v`, where `lo` denotes $\ell$ and `rs` denotes $\mathcal R$. The lower bound, current upper bound and jumps in `scan` are signed. Read the runs in list order and apply the following rules in sequence.

| First applicable condition | Action |
|---|---|
| $v<\ell$ | Return `none`. |
| $v<a$ | Skip this run and continue with $v$ unchanged. |
| $b+L<v$ | Return `some v`. |
| Otherwise | Set $v$ to $a-1$ and continue. |

At the end of the list, return `none` if $v<\ell$ and `some v` otherwise. The implementation uses `List.foldlM` with `Except` for early return. The equations `scan_nil` and `scan_cons` specify both list cases.

With $L=0$, run $[0,0]$ and initial $v=0$, the jump lands at $-1$. The raw scan returns `some (-1)` for $\ell=-1$ and `none` for $\ell=0$. Truncating that jump to zero would reintroduce a forbidden start.

### S3. What the order alone proves

The only list hypothesis of `scan_correct` is `Ordered`. Its conclusion, `Best`, covers both failure and success. The corollaries `scan_none_iff` and `scan_some_iff` give the two equivalences

$$
\begin{aligned}
\operatorname{scan}(L,\ell,\mathcal R,v)=\mathrm{none}
&\iff \mathcal A=\varnothing,\\
\operatorname{scan}(L,\ell,\mathcal R,v)=\mathrm{some}(y)
&\iff y\in\mathcal A\ \land\ \forall z\in\mathcal A,\ z\le y .
\end{aligned}
$$

The proof proceeds by induction on the remaining list. Skipping a run with $v<a$ preserves every possible answer. In the jump case, the current run forbids all the integers from $a$ through $v$. The tail with upper bound $a-1$ therefore has exactly the original permitted set. These are the predicate identities `allowed_skip` and `allowed_jump`. When $v>b+L$, every later right endpoint is at most $b$, so $v$ itself is the greatest permitted integer.

Two examples isolate the role of order. With $L=0$, $\ell=0$ and $v=3$, the list $[8,8],[2,3]$ requires skipping the first run and then jumping to 1. Keeping $L=0$ and $\ell=0$ but starting at $v=5$, the list $[4,4],[2,7]$ has decreasing left endpoints and would return the forbidden value 5. Ordering by the right endpoints gives 1.

For a malformed list, S3 still concerns the stated inequalities under `Ordered`. Interpreting those inequalities as capacity constraints requires S1. For example, with $U=2$ and all residual capacities one, the single reversed pair $[2,1]$ satisfies `Exact` and `Ordered`. With $L=1$ it excludes $y=2$ in the avoidance test even though the band fits. Conversely, if $U=L=0$ and $r(0)=0$, an empty list is valid and ordered but misses the saturated scale. It would admit 0. The two examples show the separate roles of `Valid` and `Exact`.

### S4. Existence of a representation

For every $U$ and every natural-valued capacity function $r$, `unitRuns` visits $U,U-1,\ldots,0$ and retains $[s,s]$ precisely when $r(s)=0$. The theorem `exists_unitRuns` proves all four properties in S1 together with the singleton property. If no scale in $[0,U]$ is saturated, the list is empty. This construction enumerates the entire finite domain. It establishes existence without any bound on how compactly a changing table can be maintained.

### S5. The exact cutoff from the preceding branch

Write $(M,x)$ for the preceding descent length and start, and $(L,y)$ for the current pair. The order of arguments in Lean is `adjacent M x L y`. For a natural gap $d$, `GapOK` requires

$$
\begin{aligned}
d&>0,\qquad 2^{d+1}\ge x+12,\\
M>0&\ \Longrightarrow\ d\ge4,\\
M>0\ \land\ L>0&\ \Longrightarrow\ 2^{d+1}\ge x+d+14 .
\end{aligned}
$$

The last inequality implements the strict comparison $2^{d+1}>x+d+13$ over integers. With both lengths positive, $(x,y)=(14,10)$ passes, whereas $(15,11)$ fails at equality in the strict comparison. The least gaps are 4 and 5 respectively.

The predicate `LogFloor n k` certifies $2^k\le n<2^{k+1}$. It gives $n+1\le 2^{d+1}$ exactly when $k\le d$. Set

$$
k_0=\lfloor\log_2(x+11)\rfloor,\qquad
k_1=\lfloor\log_2(x+13)\rfloor,\qquad g=\max(4,k_1).
$$

The least gap $\Delta=\operatorname{minGap}(M,x,L)$ is

$$
\Delta=
\begin{cases}
k_0 & M=0,\\
\max(4,k_0) & M>0,\ L=0,\\
g & M>0,\ L>0,\ x+g+14\le 2^{g+1},\\
g+1 & M>0,\ L>0,\ x+g+14>2^{g+1}.
\end{cases}
$$

When both lengths are positive, every feasible gap is at least $g$. If $g$ fails, the bounds $2^{g+1}\ge x+14$ and $2^{g+1}>g+1$ imply $2^{g+2}\ge x+(g+1)+14$. Larger gaps remain feasible by `gapOK_mono`. The theorem `gapWith_spec` uses the two certificates, and `logFloor_log2` supplies them from `Nat.log2` for the positive arguments above. The caller supplies no logarithm certificates.

Theorems `gapOK_iff` and `minGap_least` characterize the threshold before imposing the current branch interval. The theorem `adjacent_iff_gap` uses $d=x-y$ with natural subtraction. Positivity of the gap rules out $y\ge x$. The theorem `adjacent_cutSpec` then gives

$$
\operatorname{adjacent}(M,x,L,y)
\quad\Longleftrightarrow\quad
y\le x-\Delta ,
$$

where the subtraction on the right is in $\mathbb Z$. If $\Delta>x$, no natural start passes.

For a general relation $A$, `CutSpec A c` requires $A(M,x,L,y)\iff y\le c(M,x,L)$ for **every** natural $M,x,L,y$ and an integer cutoff. The greedy assumptions `Descending` and `RaiseLeft` together do not imply `CutSpec`. The decidable relation “$y<x$ and $y$ is even” enforces strict descent and remains true when $x$ increases. At $x=3$ it accepts 2 and rejects 1, so it admits no such cutoff.

### S6. Equality with the existing finite search

Let the branch $b$ have descent length $L$ and prescribed integer endpoints $\alpha,\beta$. Let $p$ record the preceding branch, if any. The signed search bounds are

$$
\ell=\max(L,\alpha),\qquad
v=\begin{cases}
\min(U,\beta) & p=\mathrm{none},\\
\min(U,\beta,c(M,x,L)) & p=\mathrm{some}(M,x).
\end{cases}
$$

The lower bound is nonnegative. A negative upper bound or reversed search interval gives an empty set. The proof of `signed_candidates_iff` converts a permitted integer to a natural number only after deriving its nonnegativity. The executable conversion `asNat` rejects a negative result.

Write $C$ for the finite set `D14UnitGreedy.candidates U A p r b`. It tests the prescribed start interval, the previous pair when present, and residual capacity. For decidable $A$ satisfying `CutSpec A c`, `Valid` and `Exact` suffice to identify $\mathcal A$ with the integer image of $C$. Adding `Ordered` gives `scan_eq_finMax_of_cutSpec`. For the concrete relation `adjacent` and its function `cutoff`, `scan_eq_finMax` identifies the signed answer with the optional maximum of $C$ cast to the integers. Its natural-number version is `scan_eq_finMax_nat`. Using `unitRuns`, the concrete function `scanCandidate` returns `none` exactly for an empty $C$ and `some y` exactly when $y$ is its greatest element.

For the concrete adjacency rule, `greedy_cons_scan` gives a local equality for **one step** of the existing recursion with any valid, exact, ordered cover. If the scan fails, the step returns `none`. If it finds $y$, the step debits one cell throughout the band, passes $(L,y)$ as the previous branch to the existing greedy call on the remaining list, and prepends $y$ to a successful result. A later call may still fail.

In the notation of the module, the equality for a first branch `b` and tail `bs` reads

```lean
  greedy U adjacent p r (b :: bs) =
    (asNat (scan b.len (lower b) rs (top U cutoff p b))).bind (fun g =>
      (greedy U adjacent (some (b.len,g)) (debit r b.len g) bs).map (List.cons g))
```

The local equations accept an arbitrary residual table. To interpret that table as original supply minus earlier use, a separate argument must show that the earlier use never exceeded supply. Truncated natural subtraction would erase evidence of an earlier deficit.

## Independent verification

The implementation record and the subsequent independent audit cover the same module, `D14SaturatedScan`. It was built with Lean 4.27.0 and imports `D14UnitGreedy`. Its 68 explicit declarations comprise 44 theorems, 23 definitions and one structure. Including automatically generated declarations, the target module has 166 declarations. The count excludes the declarations of the earlier greedy module.

The independent audit used two routes. One replayed the saved compiled module directly. The other built the source afresh and replayed the resulting module. At trust level 0, each route passed **166 of 166 target declarations**. Both routes check the same target. The imported base environment was loaded for replay. The audit did not replay every declaration in that environment or verify the implementation of the Lean kernel.

The dependency analysis followed references in types and values, including proof terms. The resulting closure contained 4,079 declarations from 128 modules. The only axioms found were `propext`, `Quot.sound` and `Classical.choice`. The closure contained no `sorryAx`, additional axiom, unsafe declaration or partial declaration.

### Contracts and finite checks

All 68 explicit types were checked. The original 162 Lean examples comprised 68 type contracts, 25 definition checks, 56 concrete controls and 13 further checks of hypotheses and boundaries. The independent audit added 26 checks. These counts are separate from the theorem count.

The original comparison of Lean outputs with integer calculations covered 7,020 cases involving two runs, 5,376 capacity-table cases and 1,052 gap computations. All 13,448 matched. The independent audit confirmed the comparison and reported these additional finite checks, all of which passed.

| Independent finite check | Cases |
|---|---:|
| Signed scan | 126,720 |
| Capacity cases | 36,450 |
| Individual candidate membership | 218,700 |
| Power-of-two boundaries | 176 |

The finite checks exercise the interpretation and boundary conditions of the definitions. The general claims above rest on the proved statements.

### Artifact identity and preservation

The following SHA-256 digests identify the reviewed materials.

| Material | SHA-256 |
|---|---|
| `D14SaturatedScan.lean` | `769839c576fc26bcf99c2ff7f6afbce2248891bfb463c8c71908a014c2c0dadb` |
| `D14SaturatedScan.olean` | `3878abf1ec68ad13fd2661db39edc810a1b924606deeca6b8f2b530891cf0518` |
| Verification package manifest | `b33e1a7aa55681a46ebe98905e412cfb34e8ac1abe5f23e0ce4f114ebdfb543b` |

During the original implementation checks, the filesystem status-change timestamp (`ctime`) of a newly built compiled object changed between the first build and a later check. The cause is unknown. Its content digest, file identity and modification time agreed. In the separate independent audit, all 27 tracked inputs remained unchanged over the audit interval.

## Scope and open work

The mathematical reference is *Capacity-aware greedy completion and unfinished suffixes for unit descent chains* (24 December 2026), §§1–3, especially equations (1), (3) and (6)–(8). The verified result here concerns the interval scan, the least gap and the local replacement of the candidate search.

Further formalization is needed to connect the adjacent inequalities to the parent-selection rule for the ordered trees studied in N2, assign distinct physical cells, recover branch intervals from actual bit prefixes and decode the full tree. The module proves neither an update algorithm for a compressed capacity representation nor a bit-complexity bound. Those questions require separate proofs.

**Working-paper status.** Independent verification covers the Lean results identified above. Independent review of this summary is complete. Peer review, external source verification and priority assessment remain outstanding.
