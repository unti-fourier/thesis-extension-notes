# Compressed residual capacities for unit descent chains

**Extension 1 · D14.4 · English research note · Work in progress · 25 December 2026**

**Review status.** The mathematical design in (R1)–(R10) and the conditional cost analysis have received independent written review. The five supplementary derivations in §8 and the full English text of this note have passed a separate independent written mathematical audit. This work has not been peer reviewed or verified in Lean. External primary sources and priority have not been checked.

## Abstract

A branch consumes one unit at every integer scale in a closed interval. We represent the residual supply by maximal half-open intervals of constant value. A successful update can change the number of these intervals by at most two in either direction. A single update can also create arbitrarily many separate intervals of zero supply. This distinction determines which list to maintain and which list to extract during a search.

We give exact specifications for input validation, clipping, capacity tests, subtraction and recompression. Clipping once at the number of branches preserves every decision of the greedy search, even when the final set of saturated scales changes. With $m\ge1$ branches, $H$ initial runs and $B=\lceil\log_2(d+2)\rceil$, a sequential implementation uses $O(m(H+m)B)$ bit operations and $O((H+m)B)$ bits of working storage after normalization. We state the machine assumptions and account separately for reading and converting the original input.

## 1. Problem and scope

The sole reference is *Capacity-aware greedy completion and unfinished suffixes for unit descent chains*, audited English working paper of 24 December 2026, §§1–3, equations (1)–(10), denoted by [G]. We take its adjacent-pair test as part of the definition of the abstract problem. All arguments about the table, the search and the bit costs are given below. The derivation of that test from an insertion process lies outside this note.

Fix integers $0\le U\le d$ and $m\ge0$. There are $m$ branches in a prescribed order. Branch $i$ consists of a starting vertex followed by $L_i\ge0$ unit descents. The lengths are integers and
$$
N=\sum_{i=1}^m(1+L_i)\le d.
$$
The virtual root consumes no capacity. Branch $i$ may start at
$$
x\in J_i=[\alpha_i,\beta_i]\cap[L_i,U]\cap\mathbb Z .
$$
The optional integer bounds default to $0,U$. Their intersection with the scale bounds must be computed over the signed integers. Form $\ell=\max(\alpha_i,L_i)$ and $h=\min(\beta_i,U)$. If $h<\ell$, the branch has no admissible start. Otherwise both endpoints are nonnegative and may be stored as natural numbers. Converting $-1$ to zero before intersecting would give a spurious start for $\alpha_i=\beta_i=-1$ and $L_i=0$.

Write $\Omega=\{0,\ldots,U\}$. All intervals throughout the note consist of integers. For a start $x$ and length $L$ put
$$
I(L,x)=[x-L,x].
$$
The branch consumes one unit at every scale of $I(L,x)$, including both ends. A leaf consumes one unit at a single scale. The original capacity at $s\in\Omega$ is an arbitrary natural number $\nu_s$.

For successive starts $x,y$ with respective lengths $L,M$, write $\delta=x-y$. The pair passes if
$$
\begin{aligned}
 &\delta>0,\qquad 2^{\delta+1}\ge x+12,\\
 &L>0\ \Longrightarrow\ \delta\ge4,\\
 &L>0\ \text{and}\ M>0\ \Longrightarrow\ 2^{\delta+1}>x+\delta+13 .
\end{aligned}
\tag{P}
$$
The first numerical comparison admits equality. The last one is strict. A feasible vector has starts in their prescribed intervals, passes every adjacent test and has total demand at most $\nu_s$ at every $s$. The empty vector is feasible for an empty family. A single branch has no pair test.

At each step the abstract greedy rule chooses the largest allowed start that passes the preceding pair test, if present, and fits the remaining capacities. It fails if there is no candidate. We distinguish a malformed representation of the input from a well-formed instance having no feasible vector.

## 2. Clipping the initial capacities

Every branch visits a given scale at most once. Any full demand $D(s)$ therefore satisfies $0\le D(s)\le m$. Thus $D(s)\le\nu_s$ if and only if $D(s)\le\min(m,\nu_s)$. We clip once, before the first branch.

For a capacity-feasible prefix of $k$ branches, $0\le k\le m$, let $u_k(s)$ be its demand. Define
$$
c_0(s)=\min(m,\nu_s),\qquad
c_k(s)=c_0(s)-u_k(s),\qquad
r_k(s)=\nu_s-u_k(s).
$$
These differences are nonnegative because $u_k(s)\le k\le m$ and $u_k(s)\le\nu_s$. The table represents $c_k$. The original residual $r_k$ is useful for comparison.

**Remaining demand.** For every $s\in\Omega$,
$$
\boxed{\min(m-k,c_k(s))=\min(m-k,r_k(s)).}
\tag{R1}
$$
If $\nu_s<m$, the two residuals coincide. If $\nu_s\ge m$, both are at least $m-u_k(s)\ge m-k$. Every possible suffix has pointwise demand at most $m-k$, so it fits one residual exactly when it fits the other. The coordinate restrictions and pair tests are unchanged.

**Saturation before a decision.** Since $m-k>0$ at a proper prefix, (R1) yields
$$
\boxed{k<m\quad\Longrightarrow\quad
       \big(c_k(s)=0\ \Longleftrightarrow\ r_k(s)=0\big).}
\tag{R2}
$$
At $k=m$ both minima in (R1) are zero regardless of the residuals. For $m=d=1$, $U=0$, $\nu_0=2$ and $L_1=x_1=0$, the final residuals are $c_1(0)=0$ and $r_1(0)=1$. When $m=0$, clipping gives a zero table immediately and there is no decision to make. Section 8.1 identifies the exact exceptional set.

## 3. A canonical table

### 3.1. Representation and uniqueness

A run $(a,e,v)$ represents capacity $v\in\mathbb N$ on $[a,e)$ with $0\le a<e$. The endpoint $e$ is exclusive. The closed input interval $[a,b]$ becomes $[a,b+1)$, and $U+1$ is the right sentinel. In particular $[a,a]$ is a singleton in the input and $[a,a)$ is empty in the internal convention.

Let $T$ be a finite list of runs. Define $\operatorname{Tiles}(h,l,T)$ by two exhaustive clauses.

* The empty list tiles $[l,h)$ exactly when $l=h$.
* A list with first run $(a,e,v)$ and tail $S$ tiles $[l,h)$ exactly when $a=l$, $l<e$ and $\operatorname{Tiles}(h,e,S)$.

Induction gives $l\le h$, strict order of left endpoints, disjointness, unique coverage of every scale in $[l,h)$, no coverage outside it and total interval length $h-l$. Define $\operatorname{Reduced}(T)$ to mean that consecutive capacities differ. A capacity may recur after an intervening different value. Define $\operatorname{Bounded}(m,T)$ by $v\le m$ on every run.

For a natural-valued function $f$ on $\Omega$, $\operatorname{Rep}(U,T,f)$ requires lookup at every $s\in\Omega$ to return a value and that value to be $f(s)$. Lookup uses the first covering run and reports absence if none exists. The invariant is
$$
\boxed{\begin{aligned}
\operatorname{Valid}(U,m,T,f)\ \Longleftrightarrow\ &
\operatorname{Tiles}(U+1,0,T)\ \land\ \operatorname{Reduced}(T)\\
&{}\land\ \operatorname{Bounded}(m,T)\ \land\ \operatorname{Rep}(U,T,f).
\end{aligned}}
\tag{R3}
$$
This is an extensional specification. The algorithm never tests it by looping through all scales.

For fixed $U,m,f$ there is at most one valid table. More generally, consider two reduced tilings on $[l,h)$ that agree pointwise. The empty domain forces both lists to be empty. Otherwise their first capacities agree at $l$. If one run ends strictly earlier, its successor has a different value at the earlier endpoint while the other tiling still has the initial value there. This is impossible. Remove the common first run and repeat on the shorter suffix. For $0\le f\le m$, existence follows by grouping consecutive equal values. Section 3.3 constructs the table directly from compressed input.

Lookup agreement alone can hide an overlapping second run. Without reduction, a run on $[0,2)$ can also be represented by two equal singleton runs. Both tiling and reduction are therefore relevant to uniqueness.

### 3.2. Coalescing

To coalesce a tiled list, process the tail first. Prepend the next run, merging it with the first output run exactly when their endpoints meet and their capacities agree. Such a merge retains the outer endpoints and the common value. If a third run follows, its capacity differs from the common value by reduction of the tail. A single comparison at this boundary suffices.

Induction gives a reduced tiling of the same domain, with the same values and capacity bound. The list length never increases during coalescence. Coalescing a reduced tiling fixes it. One may equivalently scan forward with a single pending run, writing it out on the next change of value. These conclusions concern tiled input. Coalescing cannot serve as validation of arbitrary raw records.

### 3.3. Normalization of complete and sparse inputs

A raw record $(a,b,v)$ describes the closed interval $[a,b]$. A complete input must cover $\Omega$. A sparse input assigns zero to each omitted scale. In both modes records must be ordered and disjoint. A separate input convention permitting unordered records must sort them before this check.

Use a cursor $p$ initially equal to zero. For every record carry out the following operations in order.

1. Check $0\le a\le b\le U$ and $v\ge0$. Reject $a<p$ as overlap or disorder, even if clipping would make the capacities agree.
2. If $p<a$, reject in complete mode. In sparse mode emit $(p,a,0)$.
3. Emit $(a,b+1,\min(m,v))$ and set $p=b+1$.

At the end, if $p<U+1$, reject in complete mode or emit $(p,U+1,0)$ in sparse mode. Coalesce adjacent equal values as they are emitted. A rejected input returns no table.

After each accepted record the emitted prefix, including any pending run, tiles $[0,p)$ with exactly the clipped input values and the specified gap values. The cursor test is necessary for order and disjointness, and the two gap tests detect every missing point in complete mode. This proves that normalization succeeds exactly for well-formed inputs of the chosen mode. On success it returns the unique valid table for $c_0$. Conversely, well-formedness and validity for $c_0$ characterize any claimed successful output by uniqueness. Converting the output back to closed records and normalizing again gives the same table, also if all zero runs are omitted in sparse mode.

For $q$ records and normalized length $H$,
$$
\boxed{1\le H\le \min(U+1,2q+1).}
\tag{R4}
$$
There are at most $q+1$ gaps, and every remaining run has positive integer length. An empty sparse input gives one all-zero run. An empty complete input is invalid, including when $U=0$. The closed intervals $[0,2]$ and $[2,3]$ overlap, whereas $[0,2]$ and $[3,4]$ are adjacent.

## 4. One exact update

### 4.1. Check before subtraction

Suppose $\operatorname{Valid}(U,m,T,f)$. First check $0\le L\le x\le U$. Only after this check form
$$
A=x-L,\qquad C=x+1,\qquad 0\le A<C\le U+1 .
$$
Define $\operatorname{fits}(f,L,x)$ by $f(s)>0$ for every $s\in I(L,x)$. Define $\operatorname{TableFits}(T,A,C)$ by requiring $v>0$ on every $(a,e,v)\in T$ with $\max(a,A)<\min(e,C)$. Under the range guard,
$$
\boxed{\operatorname{TableFits}(T,A,C)
       \ \Longleftrightarrow\ \operatorname{fits}(f,L,x).}
\tag{R5}
$$
In one direction take the unique run containing each scale of the update. In the other direction take the witness $\max(a,A)$ in each nonempty intersection. This argument needs complete coverage. For example, a table containing only $[0,1)$ on the domain $[0,2)$ would pass the run test vacuously on $[1,2)$.

Reject a failed check before performing natural-number subtraction. Saturating subtraction would turn a forbidden debit of zero into a silent zero. Similarly, a saturated calculation of $x-L$ could hide $L>x$.

### 4.2. Split, lower and coalesce

The operation $\operatorname{cutAt}(z,T)$ splits $(a,e,v)$ into $(a,z,v),(z,e,v)$ exactly when $a<z<e$. Existing endpoints and exterior points cause no change. A cut preserves the tiling, the represented function and the capacity bound. It can temporarily break reduction. Cutting twice at the same point has the same effect as cutting once. Cuts commute because each original interval is partitioned at precisely the distinct cut points strictly inside it.

Apply cuts at $A$ and $C$. No resulting run crosses either boundary. Each is therefore either disjoint from $[A,C)$ or entirely contained in it. On the latter runs, characterized by $A\le a$ and $e\le C$, the positive capacity is replaced by $v-1$. Leave the other runs unchanged. Coalesce the result to obtain $T'$.

Writing $f'(s)=f(s)-\mathbf 1_{\{A\le s<C\}}$, the successful update satisfies
$$
\boxed{\operatorname{Valid}(U,m,T',f').}
\tag{R6}
$$
Indeed, cutting preserves the value at each scale, the uniform operation on the unique covering run makes exactly the indicated change, and coalescing preserves it again. No bound increases. In particular $f'(s)+\mathbf 1_{\{A\le s<C\}}=f(s)$ and the total supply decreases by $L+1$. The algorithm need not sum the table to use this identity.

The following pseudocode assumes a valid input table. Its failure value is distinct from any list.

~~~text
debitTable(U, T, L, x)
    if L < 0 or x < L or U < x then return failure
    A = x - L
    C = x + 1
    if TableFits(T, A, C) is false then return failure
    S = cutAt(C, cutAt(A, T))
    for each (a, e, v) in S in order
        if A <= a and e <= C then emit (a, e, v - 1)
        else emit (a, e, v)
    return coalesce(emitted runs)
~~~

Premature coalescing can erase the cuts. Starting from $(1,1,1)$, cutting around the middle scale and immediately rejoining restores a single run. A subsequent test for full containment would then lower nothing.

**Exact return contract.** On valid input the operation fails exactly when the range guard fails or, after that guard passes, the pointwise fit test fails. It returns a specified $T'$ exactly when the guard and fit test pass and $T'$ is valid for the indicated $f'$. The converse uses uniqueness in §3.1. This local operation does not test the prescribed start interval or adjacency. Those checks belong to the caller.

## 5. Counting all constant runs

A cut point can lie strictly inside at most one run of a tiling. Each cut therefore increases the length by at most one. Lowering preserves the number of pieces and coalescing cannot increase it. With $|T|$ denoting list length,
$$
\boxed{|T'|\le |T|+2.}
\tag{R7}
$$
For $T_0$ of length $H$, induction and the nonempty runs in a partition of $\Omega$ give
$$
\boxed{|T_k|\le\min(U+1,H+2k)}
\tag{R8}
$$
after $k$ successful updates. Intermediate split lists also have at most two more entries than the current input list.

**Boundary calculation.** Define the set of changes
$$
J(f)=\{s\in\{1,\ldots,U\}: f(s-1)\ne f(s)\}.
$$
A valid table has length $1+|J(f)|$. Two neighboring scales on the same side of the update boundary preserve their equality or inequality. Inside the update both values are positive before subtracting one. Hence
$$
J(f')\mathbin{\triangle}J(f)\subseteq\{A,C\}\cap\{1,\ldots,U\}.
$$
At each boundary in this intersection let $v$ be the value just inside and $w$ the value just outside, both before the update. The change in the number of runs at this boundary is
$$
\mathbf 1_{\{v-1\ne w\}}-\mathbf 1_{\{v\ne w\}}
=\mathbf 1_{\{v=w\}}-\mathbf 1_{\{v=w+1\}} .
$$
Sum over the eligible boundaries. There is no contribution at $0$ or $U+1$. In particular
$$
-2\le |T'|-|T|\le 2 .
$$
The sharpness of the decreasing bound is treated as a supplementary result in §8.4.

**Sharp increase under the pair test.** A debit of the middle scale in $(1,1,1)$ gives $(1,0,1)$, increasing the length from one to three. For attainment at every step, take any $m\ge1$ and put
$$
D=m+4,\qquad U=d=mD+1,\qquad x_i=(m+1-i)D .
$$
Use $m$ leaves, each with its start prescribed by a singleton interval, and unit supply everywhere. We have $N=m\le d$ and the gaps are $D$. The bound $2^{m+5}\ge m(m+4)+12$ holds at $m=1$ and persists because doubling the right side at $m$ exceeds its value at $m+1$ by $m^2+2m+7$. Thus (P) holds. Each new singleton lies in the interior of a positive run with positive immediate neighbors. The exact length is $1+2k$ after $k$ debits.

## 6. Extracting the saturated scales

Write $Z(f)=\{s\in\Omega:f(s)=0\}$. From a valid table, select the runs of capacity zero, replace each $[a,e)$ by $[a,e-1]$ and reverse the resulting list. Call it $\operatorname{zeroRunsDesc}(T)$. For every natural number $s$,
$$
\boxed{
\big(\exists [a,b]\in\operatorname{zeroRunsDesc}(T),\ a\le s\le b\big)
\ \Longleftrightarrow\ s\in Z(f).
}
\tag{R9}
$$
The domain restriction is part of the right side. The tiling gives unique coverage on $\Omega$ and excludes points outside it. Each listed interval has $0\le a\le b\le U$. Every in-domain neighbor just beyond either end has positive capacity by reduction. Thus the listed intervals are exactly the maximal consecutive zero intervals.

Writing the output in order as $[a_j,b_j]$, there is at least one positive scale between successive intervals, so $b_{j+1}+1<a_j$. Both endpoints are strictly decreasing. Coverage, ordering and maximality are separate assertions. Coverage alone would also hold for a permuted list or for an unnecessary subdivision of one zero interval.

For a successful debit, (R6) gives
$$
\boxed{Z(f')=Z(f)\ \cup\ \{s\in[A,C):f(s)=1\}.}
\tag{R10}
$$
The sets on the right are disjoint because the whole update passed (R5). Old zeros persist, though their maximal intervals can merge.

### 6.1. An unbounded increase in the number of zero runs

For an integer $j\ge2$, set $m=2$, $d=U=2j$, lengths $(2j-2,0)$ and prescribed starts $(2j,0)$. Give capacity two to the odd scales from $3$ through $2j-1$ and one to every other scale. Here $N=2j=d$. The gap is $2j\ge4$ and $2^{2j+1}\ge 2j+12$, starting at $j=2$ and increasing faster thereafter. The right length is zero. Thus (P) holds. The restriction $j\ge2$ matters for this two-branch example because at $j=1$ the first comparison fails with $8<14$.

The first branch debits $[2,2j]$. The $j$ even scales in that interval become isolated zeros and scale zero remains available for the second branch. The zero list grows from zero to $j$ entries, while the entire table goes from $2j-1$ to $2j$ runs. For $j=3$ the values in increasing scale order are
$$
(1,1,1,2,1,2,1)\ \longmapsto\ (1,1,0,1,0,1,0).
$$
The descending zero list is $[6,6],[4,4],[2,2]$. Maintaining the table of all values and extracting zeros by a scan accounts for this possibly large output.

## 7. Finding the largest start

### 7.1. The preceding pair gives an upper endpoint

For a positive integer $z$ write $\operatorname{logFloor}(z)=\lfloor\log_2 z\rfloor$. With the preceding start $x$ and lengths $L,M$ as in (P), put
$$
g_0=\operatorname{logFloor}(x+11),\qquad
g=\max(4,\operatorname{logFloor}(x+13)).
$$
The least gap imposed by (P) alone is
$$
\Delta(x,L,M)=
\begin{cases}
g_0 & L=0,\\
\max(4,g_0) & L>0,\ M=0,\\
g & L>0,\ M>0,\ 2^{g+1}\ge x+g+14,\\
g+1 & L>0,\ M>0,\ 2^{g+1}< x+g+14 .
\end{cases}
$$
Indeed $\lfloor\log_2(z-1)\rfloor=\lceil\log_2 z\rceil-1$ for integers $z\ge2$. This gives $g_0$ for the first comparison. With both lengths positive the strict comparison becomes $2^{\delta+1}\ge x+\delta+14$, which implies the first comparison. It forces $\delta\ge g$ together with the gap floor of four. If $g$ fails, then
$$
2^{g+2}\ge (x+14)+(g+1)
$$
because each summand on the right is at most $2^{g+1}$. Larger gaps continue to work since the exponential increment exceeds one. This proves the formula, equivalent to (7) of [G].

Reject the candidate interval if $\Delta>x$ before subtracting. Otherwise intersect the right start interval with $[0,x-\Delta]$. For the first branch use its own interval directly. A left leaf with $x=2$ requires gap three, so natural subtraction without a guard would introduce a false candidate at zero. With a left leaf $(x,y)=(4,1)$ passes by equality. With two positive lengths $(14,10)$ passes and $(15,11)$ fails at the same gap four.

### 7.2. A descending scan of closed forbidden intervals

Suppose the remaining candidate interval is $[\ell,h]$ with $L\le\ell\le h\le U$, where $L$ now denotes the length of the branch being placed. A saturated scale $s$ excludes precisely $[s,s+L]$ among possible starts, since $x-L\le s\le x$ exactly when $s\le x\le s+L$. A consecutive zero run $[a,b]$ therefore excludes $[a,b+L]$, also when $L=0$.

~~~text
largest(T, L, lo, hi)
    if hi < lo then return failure
    v = hi
    for each [a, b] in zeroRunsDesc(T)
        if v > b + L then return v
        if v < a then continue
        if a <= lo then return failure
        v = a - 1
    return v
~~~

At each iteration every start above $v$ up to $h$ has been excluded. Every previously passed interval has left endpoint greater than $v$. If $v>b+L$, all later right endpoints are smaller as well. If $v<a$, the run is irrelevant for this and all smaller candidates. Otherwise the entire segment $[\max(a,\ell),v]$ is forbidden. It exhausts the search when $a\le\ell$, and the jump to $a-1$ is safe in the other case. This proves the contract even when the expanded intervals overlap. The failure guard also covers $a=0$. The test for an empty candidate interval precedes the scan.

### 7.3. Why the abstract rule is greedy

A complete successful run meets all requirements by construction. Conversely, take any feasible vector and replace its entries from left to right by the abstract greedy choices, keeping the remaining entries unchanged. At a given step the current start $x$ is available by feasibility of the hybrid vector. Hence the chosen start $z$ exists and $z\ge x$. The preceding pair was checked directly. For the next pair, increasing the left start by one at a positive gap $\delta$ increases the first and last numerical margins of (P), when required, by $2^{\delta+1}-1$ and $2^{\delta+1}-2$ respectively. The minimum gap constraint is preserved.

The newly charged scales lie in $I(L,z)\setminus I(L,x)\subseteq(x,z]$. Every later start is strictly below $x$ by (P), and its branch only descends. Earlier demand at the new scales is covered by the residual test. On the other scales total demand stays the same or decreases. The hybrid vector remains feasible. Induction proves that every feasible vector is coordinatewise bounded by the greedy one and that failure precludes feasibility. Section 8.5 specifies the transfer of this result to the compressed procedure.

## 8. Five supplementary derivations that passed an independent audit

This section separates the additional arguments from the reviewed design (R1)–(R10). These five results are proposed with proofs here. Each has passed independent review.

### 8.1. Exact difference between the two zero sets

At any feasible prefix, $c_k\le r_k$, so $Z(r_k)\subseteq Z(c_k)$. More precisely,
$$
\boxed{Z(c_k)\setminus Z(r_k)
       =\{s\in\Omega:u_k(s)=m<\nu_s\}.}
\tag{A}
$$
If $c_k(s)=0<r_k(s)$, then $\min(m,\nu_s)=u_k(s)<\nu_s$, forcing the minimum to be $m$. The converse follows by substitution. Since $u_k(s)\le k\le m$, a discrepancy requires $k=m$. For $m>0$ the exceptional scales are exactly those used by every branch and supplied with more than $m$ units. For $m=0$ the formula gives every positive original scale.

The difference can occur with a genuine adjacent test in the abstract model. Take $m=2$, $d=6$, $U=4$, lengths $(4,0)$, starts $(4,0)$ and original capacities $(3,2,2,2,2)$. The gap is four and $32\ge16$. Only scale zero is used twice. Its clipped residual is zero and its original residual is one.

### 8.2. Change in the number of zero runs

Let $z(f)$ count maximal zero runs in $\Omega$. For a successful update on $[A,C)$ let $t$ count the maximal consecutive blocks of ones in the restriction of the old table to $[A,C)$. Define indicators with guarded neighbor tests
$$
\begin{aligned}
\epsilon_l&=\mathbf 1_{\{A>0,\ f(A-1)=0,\ f(A)=1\}},\\
\epsilon_r&=\mathbf 1_{\{C\le U,\ f(C-1)=1,\ f(C)=0\}} .
\end{aligned}
$$
An absent neighbor contributes zero. Then
$$
\boxed{z(f')-z(f)=t-\epsilon_l-\epsilon_r.}
\tag{B}
$$
There was no zero inside the update. By (R10) the new zeros there form precisely the $t$ blocks. Two such blocks remain separated by a positive value. The only possible joins to old zero runs occur at the indicated boundaries. Each join reduces the count by one. If the same new block touches both sides, it joins two distinct old runs, so both deductions apply. The change is at least $-1$, since $t=0$ forces both indicators to vanish. The middle debit in $(0,1,0)$ attains $-1$, while §6.1 gives no finite universal upper bound on the increase.

### 8.3. Counterexamples to changing the clipping convention

At a single scale $c_k=\min(m,\nu)-u$. Clipping the original residual again at the initial bound can give a different value. For $m=2,\nu=3,k=u=1$ one gets $c_k=1$ and $\min(m,\nu-u)=2$. Clipping to the number of remaining branches can also change the stored value. For $m=\nu=2,k=1,u=0$ one gets $c_k=2$ and $\min(m-k,\nu-u)=1$. Equation (R1) compares two truncated quantities.

A different scheme could replace every residual by its minimum with the number of remaining branches after each step. This preserves future feasibility since no remaining branch can consume twice at any scale. More explicitly, with $a\ge1$ branches left, a feasible charge $b\in\{0,1\}$ and $b\le v$,
$$
\min(a-1,\min(a,v)-b)=\min(a-1,v-b).
\tag{C}
$$
For $v<a$ the inner minimum is $v$. For $v\ge a$ both sides equal $a-1$. This proves the claim inductively.

Such global clipping destroys the two-sided run-count estimate for a single step. Take $m=2$, $U=d=2j$ with $j\ge2$, two leaves starting at $U,0$, and capacities alternating $2,1,2,1,\ldots,2$. The pair passes (P). The initial length is $2j+1$. The first ordinary debit changes the final entry from $2$ to $1$ and leaves $2j$ runs. Clipping every value to one now leaves a single run. The total decrease is $2j$. This counterexample concerns the lower bound on the change. Global clipping cannot create extra change points.

### 8.4. Sharp decrease for the fixed initial clipping rule

The lower bound from the boundary calculation gives
$$
\boxed{|T_k|\ge\max(1,H-2k).}
\tag{D}
$$
For a single update $(0,1,0)$ becomes $(0,0,0)$ when the middle scale is charged. For simultaneous sharpness at every step use the leaf starts $mD,(m-1)D,\ldots,D$ and the same $D,U,d$ as in §5. Give capacity one precisely at these sites and zero elsewhere. The sites are interior, pairwise separated and each has two zero neighbors. There are $1+2m$ runs initially. Each debit merges two distinct zero runs across one formerly positive singleton. The length is exactly $1+2m-2k$ after $k$ debits, ending at one. The same prescribed starts thus witness both extremal slopes for different initial tables.

### 8.5. Sequential equivalence contract

Fix well-formed branch data and a well-formed capacity input. Compare the abstract greedy rule on the original capacities with the following procedure on normalized records. Normalize once. At each branch restrict the start interval using §7.1, run the search of §7.2, and apply the checked update of §4 to the selected value. Stop at the first failure or after the last branch.

Let $\mathcal C_{k+1}(f)$ be the set of starts satisfying the current interval, the preceding pair test when present and the pointwise fit test for $f$. Write $\max_\bot$ for the maximum with failure on the empty set. The per-step return contract, conditional on a common successful prefix with $k<m$, is
$$
\boxed{\text{compressed choice at step } k+1
=\max_\bot\mathcal C_{k+1}(c_k)
=\max_\bot\mathcal C_{k+1}(r_k).}
\tag{E}
$$
The induction maintains the following assertions at every common successful prefix of length $k$.

* The starts produced so far agree, including the previous start needed for the next pair test.
* The original residual is $r_k$, and the compressed table is the unique valid table for $c_k$.
* The lengths satisfy (R8), and every remaining suffix has the same capacity feasibility in the two states.

Normalization and (R1) give the base case. At $k<m$ the two searches use identical interval and pair restrictions. By (R2) and (R9) their saturated scales agree. The forbidden-interval characterization and the scan prove equality of the candidate maxima, including simultaneous absence. A selected value necessarily passes (R5). The update (R6) represents $c_{k+1}$, and (R8) and (R1) restore the other assertions. Thus the procedures fail at the same first branch or return exactly the same vector. At $k=m$ the induction stops without comparing zero sets. For $m=0$ no transition is required.

Together with §7.3 this is a mathematical contract for computing the greatest feasible vector. Its dependencies are explicit. Normalization needs the tiling and coalescing lemmas. A debit needs coverage, cutting and coalescing. Extraction needs coverage, order and reduction. The search needs the pair and forbidden-interval results. The induction uses all four operations and the clipping invariant. This contract leaves the concrete formal interfaces and their composition open.

## 9. Bit cost and the cost of obtaining the input

### 9.1. A sequential implementation model

Use a fixed number of sequential binary tapes with a fixed finite control and a constant number of markers per tape alphabet. Reading or writing a symbol and moving a head one position cost constant time. Count working storage in bits up to a constant factor. The normalized data use fixed-width binary fields, allowing leading zeros. The algorithm keeps only a constant number of current records and arithmetic buffers in addition to sequential lists. Copying, comparing, adding and subtracting $O(B)$-bit quantities each take $O(B)$ operations including the necessary return scans.

Let
$$
B=\lceil\log_2(d+2)\rceil=\operatorname{bitLength}(d+1)\ge1 .
$$
Since $2^B\ge d+2$, even the exclusive endpoint $U+1$ fits in $B$ bits. We have $m\le d$, $L_i\le d$ and $H\le U+1$. Clipped capacities, clipped start bounds and lengths fit in $B$ bits. A forbidden right endpoint $b+L$ can reach $2d$ and needs at most $B+1$ bits. Taking $d=U=6$, $b=6$ and $L=3$ already requires four bits for this sum when $B=3$. Use a wider buffer or clip the sum safely. Check the guards on $x-L$, $x-\Delta$ and $a-1$ before natural subtraction.

The constants in the gap test also need headroom. The numbers $x+11$ and $x+13$ fit in $B+4$ bits. Thus $g\le B+3$ and the one power $2^{g+1}$ has at most $B+5$ bits. Also $x+g+14\le 2^B+B+15<2^{B+4}$ for $B\ge1$. These bounds allow a fixed additive number of guard bits. The power for a potentially enormous actual gap $\delta$ never has to be expanded.

### 9.2. Computing the logarithm in linear bit time

For a positive input to $\operatorname{logFloor}$, scan from the most significant end, ignore leading zeros and locate the first one. Count the remaining digits. This count is the required floor logarithm. The linear bound requires an appropriate counter implementation.

Keep a little-endian binary counter on a separate tape with the head returned to the least significant digit after each increment. In $a$ increments from zero, the total number of trailing ones traversed on the outward passes is
$$
\sum_{j\ge1}\left\lfloor\frac{a}{2^j}\right\rfloor\le a.
$$
Indeed, reaching at least $j$ trailing ones before an increment means the resulting integer is divisible by $2^j$. Including the return passes, the digit count with one terminating digit per increment is at most $a+2\sum_{j\ge1}\lfloor a/2^j\rfloor\le3a$. Constant control work per increment preserves the linear bound. Reading or padding the final binary counter costs $O(B)$ as well.

To produce $2^{g+1}$, write a one followed by $g+1$ zeros. A countdown from $g+1$ to zero has the analogous bound by counting trailing zeros at each positive counter value. A marked most significant one lets the implementation detect exhaustion and shorten the counter during the borrow pass. Thus the entire gap calculation is $O(B)$, conditional on these scans and amortized counter operations. Repeatedly copying the whole input while shifting it by one bit can take quadratic time. The name of a logarithm routine alone gives no such linear bound.

### 9.3. Normalized search cost

Let $H_k=|T_k|$. A stage takes a constant number of passes over $O(H_k+1)$ records. One can extract the zero runs in increasing order on a temporary tape and traverse it backwards with a record buffer. The candidate is held locally during this traversal. The fit check, two cuts, subtraction and coalescence use a constant number of additional sequential passes, each with at most $H_k+2$ pieces. Rewinding a tape or reversing record order costs only another linear scan. Branch data are consumed in order, retaining the preceding start and length. No repeated search from the beginning of a list is required for a single record.

Each stage costs $O((H_k+1)B)$ bit operations. With $m\ge1$, (R8) gives
$$
\sum_{k=0}^{m-1}(H_k+1)
\le \sum_{k=0}^{m-1}(H+2k+1)=m(H+m).
$$
An early failure uses at most the same budget. A constant number of tables, a zero list, the branch records, the chosen coordinates and a constant number of arithmetic buffers suffice. Recycle obsolete tables. These choices yield precisely the bounds of [G], equation (10),
$$
\boxed{\begin{aligned}
\text{time} &\quad O\big(m(H+m)B\big)\ \text{bit operations},\\
\text{working storage} &\quad O\big((H+m)B\big)\ \text{bits}.
\end{aligned}}
\tag{10}
$$
Here $H$ includes filled gaps and counts runs after coalescence. If the supplied clipped partition counts equal neighboring pieces separately, its length is at least $H$ and also works as an upper bound. With $m=0$ there are no search stages. Reading and validating the representation still has a cost.

Appending each new run by traversing an already written list can make a pass quadratic. Retaining every table can invalidate the stated storage estimate. A sequential writer with a pending run, or constant-time prepending followed by one traversal in reverse order, avoids the former issue. The proof counts operations in the specified model and gives no runtime guarantee for a particular library implementation.

### 9.4. Reading and converting the raw input

For clarity, consider one possible self-delimiting format. Encode a natural number $v$ with $\ell(v)=\max(1,\lceil\log_2(v+1)\rceil)$ binary digits, preceded by $\ell(v)$ unary marks and a separator. Its length is $\lambda(v)=2\ell(v)+1$. For a signed integer add one sign bit to the encoding of its magnitude. Take explicit coordinate bounds, two mode bits and a count $q$ for interval records. For well-formed interval data this choice gives
$$
\begin{aligned}
I_{\rm raw}={}&\lambda(d)+\lambda(U)+\lambda(m)\\
&+\sum_{i=1}^m\big(\lambda(L_i)+2+
\lambda(|\alpha_i|)+\lambda(|\beta_i|)\big)\\
&+2+\lambda(q)+\sum_{j=1}^{q}
\big(\lambda(a_j)+\lambda(b_j)+\lambda(v_j)\big).
\end{aligned}
$$
This encoding only illustrates input accounting. It imposes no condition on an external prefix code.

Each field can be scanned in time linear in its encoding length plus $O(B)$. For example, copy unary marks onto a work tape while reading the length and consume them while reading the body. Check the length, canonical digits and sign as appropriate. For values that may exceed any stored bound, use a bounded accumulator or record an overflow indication relative to the comparison needed. A significant length exceeding the buffer suffices to classify an oversized magnitude. Consume the remaining digits for validation. A very large positive capacity clips to $m$. A signed coordinate bound must be compared with the interval endpoints in its correct direction before conversion. Reject out-of-domain raw scale endpoints. Accumulate the shape size with a guarded addition against $d$. The record count of any disjoint nonempty-interval input satisfies $q\le U+1$. A larger count can be rejected before allocating records.

The following are separate input costs for straightforward implementations. For a dense representation $I_{\rm raw}$ denotes its own encoded length.

| Input | Processing before the normalized search |
|---|---|
| Ordered interval records | $O(I_{\rm raw}+(q+m+1)B)$ for scanning, checking, clipping and filling gaps |
| Unordered records when allowed | The preceding bound plus $O(q\log_2(q+1)B)$ for sorting bounded records |
| Explicit dense supplies | $O(I_{\rm raw}+(U+m+2)B)$ for reading and building runs |
| Fixed-width normalized records | $\Theta((H+m+1)B)$ input bits with a linear validation pass |

Sorted records can be processed with the cursor of §3.3. For the unordered option, first check individual endpoints and clip capacity values while preserving all interval boundaries. Sequential merge passes on fixed-width records take $O(qB)$ time per pass, with separate sorting space. Validate overlap and coverage before any fusion. Temporary decoding and sorting storage belongs to preprocessing. A dense input can be scanned using a scale counter and one pending run.

A dense table of all zeros and one with a single positive entry at an unexamined scale give opposite answers for one unrestricted leaf. On the all-zero input an exact decision procedure must inspect every entry in the worst case, even though $H=1$. Similarly, an unbounded raw field can cost more to read than its clipped value costs to use. Equation (10) concerns the normalized search.

## 10. Finite checks

These checks use exact integer arithmetic. They test the proposed contracts on finite domains and provide counterexamples to stronger claims. The proofs above establish the general statements. The counts below refer to the enumerations specified here.

### 10.1. Normalization and cuts

For $U=0,\ldots,3$, enumerate all lists of $q=0,\ldots,3$ records with $0\le a\le b\le U$ and values in $\{0,1,3\}$, allowing repetitions and disorder. Mark the raw record indices covering each scale. Check disjointness by multiplicity, order by the sequence of covering indices and coverage by nonempty marks. Compare this test with the cursor algorithm for both modes and $m=0,\ldots,3$. The 34,966 lists give 279,728 trials, with 2,572 accepted. In every accepted case both the complete serialization and the sparse serialization omitting zeros normalize back to the same table.

For $U=0,\ldots,5$, use every subset of the interior cut positions and every assignment of values in $\{0,1,2\}$ to the pieces. The 4,095 tiled lists have 1,092 distinct reduced forms across these domains. For each list check every $0\le A\le C\le U+1$ in both cut orders. All 105,585 pairs agree, including 27,306 with $A=C$. Equal cuts test the splitting operation alone. A branch always consumes a nonempty interval.

### 10.2. Single debits and searches

For $U=0,\ldots,5$, take every vector on $\Omega$ with entries in $\{0,1,2,3\}$. This gives 5,460 vectors. Test every pair $L,x\in\{0,\ldots,U+1\}$. For valid ranges compare the split algorithm with two independent calculations. One directly checks and decrements the dense vector. The other represents the initial values by signed changes from the previous scale, starting from zero, and adds changes $-1$ at $A$ and $+1$ at $C$. Sum changes in order within $\Omega$, reject a negative value and discard redundant boundaries.

| Outcome | Count |
|---|---:|
| All attempts | 245,152 |
| Failed range guard | 140,780 |
| Insufficient capacity in range | 50,840 |
| Successful debit | 53,532 |

Among the successes, the counts for changes $-2,-1,0,1,2$ in the entire table were respectively $1{,}776$, $13{,}110$, $23{,}760$, $13{,}110$ and $1{,}776$. The zero-run count increased by three in 72 trials. The boundary formula and (B) agreed with the actual counts throughout. On the same vectors, all 271,044 choices $0\le L\le\ell\le h\le U$ gave the same result for the descending scan and direct maximization.

The two extremal families of §§5 and 8.4 were checked for $m=1,\ldots,64$, giving 128 sequences and 4,160 updates. For every $j=2,\ldots,100$ in §6.1, the pair satisfied (P), the first debit produced $j$ zero runs and the second debit succeeded. The deliberately excluded case $j=1$ failed the adjacent test as predicted.

### 10.3. Prefixes and the greedy procedure

For $U=0,\ldots,2$, $m=0,\ldots,3$ and every original supply vector with entries in $\{0,\ldots,4\}$, recursively try every nonempty interval as the next charge until depth $m$. Recurse only on successful charges. This tests capacity prefixes independently of adjacency. Count a prefix once for each history, including the initial empty history. The 620 initial instances gave 14,764 feasible prefixes. All 3,841 proper prefixes had the same zero sets for both residuals. Of the 10,923 completed histories, 3,109 had different zero sets. In every case the difference was exactly (A).

For a separate test including (P), take $U=0,\ldots,4$, $m=0,1,2$, all lengths from $0$ through $U$, default bounds and every supply vector with entries in $\{0,1,2,3\}$. Choose $d=\max(U,N)$ for these abstract tests. Enumerate every allowed vector and check (P) and total demand directly. For 38,076 instances the compressed procedure succeeded exactly on the 8,060 feasible ones. In each such instance the output was feasible and equaled the vector of individual coordinate maxima. Of these, 3,474 instances had more than one feasible vector.

### 10.4. Gap arithmetic

For $0\le x\le511$, $L,M\in\{0,1\}$ and $0\le y\le x+1$, the interval from the computed gap agreed with (P) in 527,360 comparisons. These are pair tests without individual coordinate constraints.

For each $B=1,\ldots,12$ use $d=2^B-2$ and all $0\le x\le d$. For $B$ in $\{16,32,50,128,256,1024,8192,65536\}$ use the same $d$ and $x\in\{0,1,\lfloor d/2\rfloor,d-1,d\}$. Across 8,218 cases the padded scans for $x+11$ and $x+13$ and the countdown construction of $2^{g+1}$ agreed with integer arithmetic. The traversal counts for individual counters satisfied the bounds in §9.2. This exercise counts the indicated digit traversals only.

## 11. Scope of the conclusion

The table has a unique reduced representation after each successful checked debit. Only the two boundary comparisons can affect the length of this representation. The zero list can grow by an arbitrarily large amount, so its extraction is charged to a scan of the entire current table. The distinction between clipping initially and changing the clipping threshold later is essential to the two-sided length calculation.

The cost result concerns the sequential model of §9. Actual Lean bit counts, composition with the S1–S6 implementation, the connection to the full N2 growth and cell-assignment machinery, and applications to actual exterior paths and their encoded prefixes remain on hold.

**Research status.** This English WIP and the additional results in §8 have passed an independent full-text mathematical audit. The work has not been peer reviewed or verified in Lean. External primary sources have not been checked and priority has not been assessed.
