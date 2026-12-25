# Greatest feasible starts for unit descending chains

**Extension 1 · D14.4 · Lean verification summary · 25 December 2026**

**Work in progress.** An independent audit of the Lean implementation confirmed the stated specifications of the abstract greedy procedure and its D14.4 specialization. This English summary has also passed an independent comparison with the verified statements and audit findings. It has not been peer reviewed. External primary sources and priority have not been assessed.

## The selection problem

Suppose several chains draw on a common supply indexed by scale. A chain starts at an integer scale and descends one unit at each step. The question is whether choosing the largest available start for each chain can prevent a feasible completion. Under two conditions on consecutive chains, Lean proves that this choice preserves every feasible continuation. Whenever a solution exists, the algorithm returns the greatest feasible vector of starts.

Fix a natural upper bound $U$, a finite ordered list of branches, and an arbitrary residual supply $r\colon\mathbb N\to\mathbb N$, which may vanish. Branch $i$ has a length $L_i\in\mathbb N$ and signed integer bounds $\ell_i,h_i$. Its allowed starts and the scales it uses are

$$
S_i=[L_i,U]\cap[\ell_i,h_i]\cap\mathbb N,
\qquad I_i(x)=[x-L_i,x]\cap\mathbb N.
$$

Each allowed start consumes one unit at every scale in $I_i(x)$, including both endpoints. Even a branch with $L_i=0$ consumes one unit.

A decidable relation $A(L,x,M,y)$ compares consecutive branches of lengths $L,M$ and starts $x,y$. An optional preceding pair $p$ imposes the same comparison with the first branch. Its consumption is already reflected in $r$. A feasible vector has exactly one allowed start per branch, satisfies all these comparisons, and obeys

$$
\sum_i \mathbf 1_{\{s\in I_i(x_i)\}}\le r(s)
\qquad(0\le s\le U).
$$

## The theorem and the exchange argument

The two hypotheses, for all natural arguments, are

$$
\begin{aligned}
A(L,x,M,y)&\Longrightarrow y<x,\\
A(L,x,M,y)\ \land\ x\le g&\Longrightarrow A(L,g,M,y).
\end{aligned}
$$

At each step, `greedy` enumerates the allowed starts, checks the preceding comparison and requires positive residual supply throughout the proposed interval. It selects the largest surviving start, subtracts its demand and proceeds to the next branch. The supply check is essential because subtraction on natural numbers truncates at zero. An empty candidate set gives failure. The empty branch list returns the empty vector.

For every $U,p,r$ and branch list, let $F$ be the resulting feasibility predicate. The theorems `greedy_correct`, `greedy_none_iff` and `greedy_some_iff` give the following specification.

- The algorithm returns `none` if and only if no vector satisfies $F$.
- For every vector $g$, it returns `some g` if and only if $F(g)$ holds and every $z$ satisfying $F(z)$ obeys $z_i\le g_i$ at every coordinate.

The comparison requires equal lengths. Several vectors may be feasible, but only one can be greatest.

The key lemma `exchange_head` starts with a feasible vector $(x,z)$ and any current candidate $g\ge x$. Raising $x$ to $g$ preserves the comparison with the first branch of $z$. Below $x$, every scale charged by the new interval was already charged by the old one. At or above $x$, strict descent makes the entire demand of $z$ zero. Thus $(g,z)$ is feasible with the **same suffix**. If the largest candidate has no feasible continuation, no smaller candidate can have one. Induction on the branch list proves the specification.

Two checked examples show what can go wrong if either hypothesis is dropped. Both use two branches of length zero, unit supply at every scale and no preceding branch.

- Allow every adjacent pair. With $U=1$ and bounds $[0,1],[1,1]$, choosing $1$ first exhausts the only scale available to the second branch. The vector $(0,1)$ works.
- Require $x=y+1$. With $U=2$ and bounds $[1,2],[0,0]$, choosing $2$ first prevents a continuation. The vector $(1,0)$ works.

## The D14.4 comparison

The concrete relation `adjacent` requires $y<x$ and, with $\delta=x-y$,

$$
\begin{aligned}
x+12&\le 2^{\delta+1},\\
L>0&\Longrightarrow \delta\ge4,\\
L>0\ \land\ M>0&\Longrightarrow x+\delta+13<2^{\delta+1}.
\end{aligned}
$$

Increasing $x$ by one doubles the exponential term. Lean proves both abstract hypotheses for `adjacent`. The theorems `solve_correct`, `solve_none_iff` and `solve_some_iff` give the same guarantees for `solve`, which starts with no preceding branch. The first exponential comparison allows equality at $(x,y)=(4,1)$ when $L=0$. The last rejects $(15,11)$ when both lengths are positive, since $15+4+13=32$.

For example, take $U=11$, lengths $(6,2,0)$ and bounds $[9,11],[5,7],[0,2]$. Supply is two at scales $4,5,7$ and one elsewhere. Of the 27 possible triples, exactly four are feasible, namely $\{10,11\}\times\{5\}\times\{0,1\}$. The solver returns $(11,5,1)$. Lowering supply at scale $5$ to one leaves no solution.

## Verification and limits

The implementation report records a byte-identical rebuild of the compiled module with Lean 4.27.0. The separate check suite contains 146 examples, including 54 exact type contracts and 35 concrete controls. The 54 explicit declarations in `D14UnitGreedy` include 29 theorems.

A subsequent independent implementation audit reports that both replay procedures checked all 105 module declarations, including generated declarations, at trust level zero. All 54 type contracts passed. The reviewer also reports 19 additional negative controls and 21,597 integer comparisons with no discrepancies. The finite checks supplement the general proof.

The dependency closure, including the 105 roots, contains 3,826 declarations across 121 modules. The only axioms found were `propext`, `Quot.sound` and `Classical.choice`. The audit found no use of `sorryAx` and no unsafe or partial declarations in this closure. Replay covered the target module. It did not replay the entire imported environment.

All 26 files remained unchanged during the independent audit. The compiled module's status-change timestamp differed between the earlier rebuild record and the start of that audit. The cause is unknown. The bytes, inode and modification time agreed.

The implementation uses direct finite enumeration. No bit-complexity bound has been formally proved here. The formalization leaves the N2 connection open. It does not encode the fixed tree shape, the virtual root or the N2 bounds $N\le d$ and $U\le d$ on the number of nonroot vertices and the maximum scale. Equivalence with the parent-selection rule, the assignment of distinct physical cells, completion of actual bitstream prefixes and the full N2 construction remain outside the verified scope.

**Verified module identifiers (SHA-256)**

- Lean source `76e2014633ce67076dccd67619f9d879dd9548a7df6794b10a48d25903e7bc00`
- Compiled module `99639ec98d83b9e188100393f2751824f25b76910832b5684c784a9dc0594d2b`

**Status.** Independent comparison of this English summary is complete. Peer review, external primary-source verification and priority assessment remain outstanding.
