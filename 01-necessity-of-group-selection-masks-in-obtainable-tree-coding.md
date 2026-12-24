# Why the code for obtainable trees needs group selection information

**Extension 1 · Research note in progress · 24 December 2026**

The mathematical argument has passed an independent written check with the corrections incorporated below. The independent written mathematical audit of all 219 lines of the English draft, including equations (1)–(9), returned **PASS**. This note is unrefereed and has not been verified in Lean. The concrete N2 decoder remains unimplemented in Lean. Novelty and priority remain unconfirmed.

Two distinct obtainable scale trees have 340-bit codes that differ only at bits 224 and 225. Deleting the group masks makes the entire words identical. Replacing each mask by the number of selected edges also produces identical words. The ambiguity concerns the addresses that receive the numerical changes.

For a larger family, one group admits $\binom{2m}{m}$ selections with the same visible data, suffix length, selection count and numerical list. We determine the resulting lower bound for an independently readable selection field. A six-choice example shows how the bound changes when the reader can parse the whole stage at once. All conclusions concern the specified format or the stated decoding contracts. We make no optimality claim for encoding a whole tree.

## 1. The coding rules and the information available

We recall the parts of the obtainable-tree code used in the proof of (N2) in [N]. Fix an outer path, a depth parameter $d$ and a number $N\le d$ of real vertices. Each insertion uses a distinct candidate cell from a sibling subtree along this path. After erasing cell names, the ordered tree has exactly one integer scale in $[0,d]$ at each real address. An address is the sequence of child positions from the root. A tree is **obtainable** if some sequence of legal insertions gives it. The decoder is never given the insertion order.

The virtual root has depth, scale and incoming change zero. At a real vertex $v$ let $m_v$ be its depth, $\ell_v$ its scale and $\Delta_v$ its scale minus its parent's scale. The rank after subtracting the common $d$ is
$$
 J_v=12m_v+2\ell_v-|\Delta_v|,\qquad J_{\rm root}=0 .
$$
To insert a cell of scale $a$, maximize $J_v-P(\ell_v-a)$ over existing vertices, including the virtual root, where
$$
 P(g)=\begin{cases}0&g\le0,\\2^{g+1}&g>0.\end{cases}
$$
Take the first maximizer in the current preorder and append the new vertex as its last child.

Put $Q=2^{16}$, $K_0=\lfloor\log_Q(d+1)\rfloor$ and $k_e=\lfloor\log_Q(1+|\Delta_e|)\rfloor$. A forward edge has $\Delta_e\ge0$. Write $\operatorname{un}(a)=1^a0$ and $\operatorname{bin}_w(a)$ for the $w$-bit unsigned binary expansion, most significant bit first, padded on the left. Juxtaposition of binary words denotes concatenation.

The preliminary fields encode the shape by the $2N$ steps of a depth-first traversal, one bit per downward or return step. Send $N$ signs in final preorder of the children, then for each negative edge of magnitude $u$ send the word $\operatorname{un}(\lfloor u/8\rfloor)\operatorname{bin}_3(u\bmod8)$ in that order.

A call starts with a recovered entry $v$. Its limit $h_0$ is the incoming type at a real entry and $K_0$ at the virtual root. A leaf consumes no bits. A nonleaf sends $\operatorname{un}(h_0+1-a_0)$, where
$$
 a_0=\min\bigl(h_0+1,\min_{e\ {\rm out\ of}\ v}k_e\bigr).
$$
It starts with $C=\{v\}$ and runs stages $a_0,\ldots,h_0$. If there are no stages, the starting word is still one bit.

At stage $k$ freeze all edges from $C$ to children outside $C$. Select negative boundary edges of type $k$ using the preliminary fields. Traverse the recovered part $C$ in inherited child order, charging $12+2|\Delta_e|$ for each traversal of an internal edge. Let $s_p$ be the length up to the first visit to $p$, starting at $v$. Forward boundary edges are grouped by their parent's index
$$
 \left\lfloor 4s_p/Q^k\right\rfloor.
$$
Use increasing indices, omit empty groups and transmit no index. Within a group use increasing parent rank, then reverse final preorder for distinct tied parents, then child order at a single parent.

Select the forward edges of type $k$. In each group the suffix starts at the first such edge and is empty if none exists. Any edges before the suffix remain on the boundary. Let $F$ be the bit mask of the suffix, with a one exactly at the selected edges, and let $a=|F|$. If their forward changes in order are $\delta_1,\ldots,\delta_c$, the group word is
$$
 \operatorname{un}(a)\,F\,
 \operatorname{bin}_{16(k+1)}(\delta_1)\cdots
 \operatorname{bin}_{16(k+1)}(\delta_c).
 \tag{1}
$$
A nonempty mask starts with one. A nonempty group with empty suffix sends just $0$. The decoder aligns the $a$ flags with the **last** $a$ group positions. Each one consumes one value. A zero leaves the edge for later. After reading every group, recover each selected child's scale by adding its change to the parent scale. Call the selected children of both signs in final preorder with limit $k$, then merge their returns into $C$ for the next stage. Recompute the boundary and groups there. The stage invariant in [N, §6.6] identifies $C$ at its start with the vertices reachable downwards from the entry using only types less than $k$.

**Visible equality.** At the same call and stage, compare the public parameters $d,N$, entry, limit and starting stage, full ordered shape, recovered set, scales and incoming changes on that set, and the negative-or-forward record at every real address, including all negative magnitudes. The entry's incoming change is retained even if its parent is outside $C$. Initial traversal lengths use only edges within $C$. The full shape supplies addresses and order. These data fix the groups and their order. Equality of visible data imposes no equality of unknown forward changes or unrecovered scales. Implementations using total tables can set the unused entries to common defaults if literal table equality is desired.

We consider two changes to (1). One deletes $F$ outright. The other replaces $F$ by $\operatorname{un}(c)$. Both retain $\operatorname{un}(a)$ and every numerical value. In each case the encoder forms the groups and makes the selections on the original tree exactly as before.

## 2. Two obtainable trees

### 2.1. Realizing the required scales on an outer path

Throughout the constructions put $A=Q^{k+1}$ with $k\ge1$, take $d=16A$ and fix $\alpha=1/3$. Then $K_0=k+1$. We check the available scales because the abstract bound $\ell\le d$ alone does not guarantee a cell at that scale.

On the actual paths of [N, §§2.1–2.2 and 5.1], the sibling sizes are $L_{\max},L_{\max}/2,\ldots,Z$, with $L_{\max}=R/2$ or $R/4$. The scale at size $L$ is $\log_2(L_{\max}/L)$ and that sibling supplies $L$ cells. With $n=2^d$, $W=2^{-d/3}$ and $K=\lfloor10^{-4}d/\log_2d\rfloor\ge1$, the dyadic choices satisfy
$$
 R>2^{5d/6}/8,\qquad
 Z<2^{19}d\,m_b,\qquad
 m_b=2^{5d/8}(dK^2)^{-1/4}\le2^{5d/8}.
$$
The dyadic core size $r$ satisfies $2^{26}d\,m_b R/n\le r<2^{27}d\,m_b R/n$. The bounds $K\le d$ and $R>2^{5d/6}/8$ give $r>2^{23}d^{1/4}2^{11d/24}>2$. Also $Z\ge2^{18}d\,m_b$ and $R/n\le2^{-d/6}/4$ give $r/Z<2^{7-d/6}<1$. Even using the smaller $L_{\max}=R/4$, we obtain
$$
 \log_2(L_{\max}/Z)>
 \frac5{24}d-24-\log_2 d>2A.
 \tag{2}
$$
The last comparison follows from $d\ge2^{36}$ and $d/12>24+\log_2d$. Every integer scale through $2A$ is available. The constructions use distinct scales for real vertices, so one cell per used scale suffices. The smaller choice $d=A+78$ would allow the pair below in an abstract scale table. It fails on actual paths because the largest label would equal $d$ and $\log_2(L_{\max}/Z)<d$.

### 2.2. The insertions

Take $k=1$, so $A=2^{32}$. Insert a chain of scales $80,76,\ldots,4,0$. Immediately after inserting a chain vertex of scale $80,40$ or $0$, insert a long child at the scale shown below, before continuing the descent.

| Parent scale | Child in $U_0$ | Child in $U_1$ |
|---|---:|---:|
| $80$ | $A+78$ | $A+78$ |
| $40$ | $A+39$ | $A+38$ |
| $0$ | $A-2$ | $A-1$ |

The first chain vertex has relative rank $92$. After $i\ge1$ descents the rank is $12(i+1)+2(80-4i)-4=168+4i$. Thus the three designated parents have ranks $92,208,248$. At a descent the last chain vertex has penalty $32$ and positive score. Every earlier chain vertex has smaller rank and larger penalty. At a long insertion all chain vertices have zero penalty, so the last one wins among them. An earlier long child has rank at most $A+264$, and its scale exceeds that of a later long insertion by at least $39$. Its penalty is at least $2^{40}>A+264$, and is even larger at a descent. This proves the claimed parent choices by induction. Both trees have the same ordered shape with $N=21+3=24$ real vertices. Their scales differ at two addresses.

### 2.3. What the decoder sees

At root stage 1 the recovered part is exactly the root and chain. The three first visits have lengths $172,372,572$, since the initial edge costs $12+2\cdot80$ and a descent costs $20$. The three parents lie in group zero and the rank order is the table order. All visible data coincide.

| Tree | Forward changes in the group | Types | Mask | Sent values |
|---|---|---|---|---|
| $U_0$ | $A-2,A-1,A-2$ | $1,2,1$ | 101 | $A-2,A-2$ |
| $U_1$ | $A-2,A-2,A-1$ | $1,1,2$ | 110 | $A-2,A-2$ |

The suffix length is three and the count is two in both trees. At stage 2 a recovered long leaf before the remaining parent adds $2(12+2(A-2))=4A+16$ to the traversal. The remaining parent has first visit $4A+388$ in $U_0$ and $8A+604$ in $U_1$. The group indices are 16 and 32. Each tree has just one nonempty group and both send
$$
 \operatorname{un}(1)\,1\,\operatorname{bin}_{48}(A-1).
$$
The different indices cost no bits. All selected long children are leaves.

### 2.4. The complete words

At root stage 0 the only selected forward edge goes to scale 80. The call there and the next nineteen calls along the chain each run one stage of type zero, sending a two-bit starting word. The calls at 80 and 40 also send one empty suffix each. The scale-zero vertex has a long child, hence sends a one-bit starting word for a call with no stages. Every descent is negative with magnitude four.

| Field or collection of fields | Bits |
|---|---:|
| Shape | 48 |
| Signs | 24 |
| Twenty negative magnitudes | 80 |
| Root starting word | 4 |
| Root stage 0 group | 19 |
| Twenty chain starting words with one stage | 40 |
| Scale-zero starting word | 1 |
| Two empty suffixes | 2 |
| Root stage 1 group | 71 |
| Root stage 2 group | 51 |
| **Total** | **340** |

The first 218 bits agree through the end of the chain calls. Including the common unary length and the leading one of the mask, the longest common prefix has length 223. At stage 1 the four-bit unary length precedes the three-bit mask. With positions numbered from one, only bits **224 and 225** differ. The two original words distinguish the trees. Blanking each mask in place with zeros gives identical 340-bit strings. Deleting all masks removes $1+3+1=5$ bits and gives a common **335-bit** word. Replacing all masks, including empty ones, by unary counts adds $2+1+1+3+2=9$ bits to that word and gives a common **344-bit** word. Thus even the complete modified word, with all later calls included, fails to identify the tree.

## 3. A binomial family and the later groups

Fix an integer $m\ge1$. Choose an integer $k\ge1$ large enough that, with spacing $L=40(k+1)$ and starting scale $H=2mL$,
$$
 4(12+7H)<Q^k,\qquad A=Q^{k+1}.
 \tag{3}
$$
Such a $k$ exists by exponential growth. Use §2.1 for the common path and $d$. Descend from $H$ to zero in steps of four. Immediately after each parent at scale $H-iL$, $0\le i\le2m$, insert a long child. Give the first long edge change $A-2$. Choose exactly $m$ of the remaining $2m$ long edges to have change $A-2$ and give the others change $A-1$. The two changes have types $k$ and $k+1$ respectively.

All scales are distinct among the real vertices. Indeed the long scales exceed $H$ and decrease by at least $L-1$. They are less than $2A$ by (3). The number of real vertices is $N=H/4+2m+2<d$. The first chain rank is $H+12$ and the rank after $j\ge1$ descents is $2H+8+4j$. The same comparisons as in §2.2 apply. More explicitly, a long child born after $j$ descents has rank
$$
 12(j+2)+2(H-4j)+\Delta\le A+3H+24<2^L .
$$
The last inequality follows from $H<Q^k/28$ and $L=40(k+1)$. Its penalty at a later long insertion is at least $2^L$. At a later descent the scale gap is at least $A-2-H>L$, so the penalty again exceeds its rank. The last chain vertex wins each prescribed insertion. This gives
$$
 M=\binom{2m}{m}
 \tag{4}
$$
distinct obtainable scale trees on a single ordered shape.

### 3.1. The common prefix

The initial edge has type $\lfloor\log_Q(1+H)\rfloor<k$, and each descent has type zero. Thus at root stage $k$ the chain is recovered and all long children are still outside. The preliminary bits agree. The root starts at the common initial edge type. At every chain vertex with a descent the minimum outgoing type is zero. At the bottom the limit is zero and the only child has type at least one, so the starting word is also fixed.

In every earlier stage the long edges, when present on a boundary, are unselected. All groups are computed from the same recovered chain portions, signs and shape. In particular a group consisting entirely of such long edges emits just the empty-suffix word. Induction over the calls and stages before root stage $k$ now gives identical preceding bits and identical visible data at that stage. This argument allows $H\ge Q-1$, when the initial edge need not have type zero.

The first visits to the designated parents have lengths
$$
 s_i=12+2H+5iL\le12+7H.
$$
All lie in group zero by (3), in increasing parent rank. The first edge is selected, so the suffix is the entire group. In all $M$ cases its length is $2m+1$, its selection count is $m+1$ and the numerical list repeats $A-2$ exactly $m+1$ times. Only the assignment of those values to the ordered addresses varies.

### 3.2. Which choices give identical later words?

At root stage $k+1$, consider a zero of the stage-$k$ mask belonging to the designated parent indexed by $i$, with the parent indices starting at zero, and let $j$ count the preceding ones. Each earlier selected leaf adds a round trip of length $4A+16$. The group index is
$$
 \left\lfloor\frac{4(s_i+(4A+16)j)}{A}\right\rfloor=16j.
 \tag{5}
$$
Indeed $0\le4s_i+64j<Q^k+64H<A$ by (3) and $j\le m+1\le H$. The nonempty groups correspond exactly to the maximal consecutive runs of zeros, in their order in the mask. Every edge in one such group is now selected. The original code for a run of length $a$ is
$$
 \operatorname{un}(a)\,1^a\,\bigl(\operatorname{bin}_{16(k+2)}(A-1)\bigr)^a .
$$
The numerical list across the groups always consists of $m$ copies of $A-1$. The grouping can vary. For example, with $m=2$ the masks 11100 and 11010 yield a single group of two and two singleton groups, respectively.

Fix **the ordered lengths** of the zero runs, a composition of $m$ into $b$ positive parts. The mask starts with a one. There are $m+1$ gaps immediately after the successive ones, including the final gap. Choose $b$ of them and place the fixed runs in order. This gives exactly
$$
 \binom{m+1}{b}
 \tag{6}
$$
masks with the prescribed run lengths. Their stage-$k$ words agree after either modification in §1. Their later group words agree even before modification, since indices are omitted. All long children are leaves and $K_0=k+1$ ends the root call. The earlier words also agree under each modification. Hence (6) gives complete collisions for both modified encoders. The larger count (4) concerns choices at one stage. It does not require a common later group sequence.

## 4. What the selection field must convey

### 4.1. An independently decodable field

Fix the public parameters, shape, preceding bits, visible state, suffix length, count and common numerical list of §3.1. Let $S$ range over the $M$ possible selected address sets. Assume a binary field $E(S)$ and one deterministic reader $P$ with the following property for every $S$ and every finite binary tail $t$, including the empty tail,
$$
 P(E(S)t)=(S,t).
 \tag{7}
$$
All fixed side information is shared by the reader. It has no choice-dependent input outside the field. If $E(S')=E(S)u$ for distinct choices, the same input would have to return both $(S',\varepsilon)$ and $(S,u)$, where $\varepsilon$ denotes the empty word. Thus the fields are prefix-free. Counting their disjoint extensions to the maximum length gives
$$
 \max_S |E(S)|\ \ge\
 \left\lceil\log_2\binom{2m}{m}\right\rceil
 \ \ge\ 2m-\log_2(2m+1).
 \tag{8}
$$
The last estimate uses the largest term of the sum $\sum_{i=0}^{2m}\binom{2m}{i}=2^{2m}$. With length fixed, the $2m+1$ mask bits in (1) are independently readable and have the required linear order. The assertion applies to selection information under (7). It leaves room for other representations of that information.

### 4.2. A whole-stage reader can beat the ceiling

Consider a weaker requirement. A single variable-length word $E(S)$ precedes a fixed binary word $Y$, and only the concatenation $E(S)Y$ must be parsed with arbitrary tail preserved. A whole-stage reader can use bits of $Y$ to locate the boundary while returning the selection, the values and the untouched tail.

Take $m=2$, $k=1$ in §3. Then $L=80$, $H=320$ and (3) holds. The six selections have the same 96-bit numerical word
$$
 Y=\bigl(\operatorname{bin}_{32}(2^{32}-2)\bigr)^3=(1^{31}0)^3.
$$
Keep the common header fixed and associate the six choices bijectively with
$$
 0,\quad 1,\quad 00,\quad 01,\quad 10,\quad 11 .
$$
The six words $E(S)Y$ are prefix-free. Equal-length pairs differ in the initial field. For a one-bit field followed by $Y$ to give a prefix of a two-bit field followed by $Y$, the first 95 bits of $Y$ would have to equal its last 95 bits. This fails since bits 31 and 32 of $Y$ differ. A reader can therefore recognize the whole word and return the untouched tail. The prefix 000 is unused and can be reserved for an escape to a separate format if required.

The longest added word has length $2$, less than $\lceil\log_2 6\rceil=3$. Thus whole-stage tail preservation alone does not imply (8) for the added field.

If the only varying information is a single binary word and distinct choices must give distinct such words, injection alone still forces
$$
 M\le\sum_{j=0}^{B}2^j=2^{B+1}-1,\qquad
 B=\max_S|E(S)|\ge\lfloor\log_2 M\rfloor .
 \tag{9}
$$
The count includes the empty word. If $B<\lfloor\log_2 M\rfloor$, the right side would be at most $M-1$. Thus the linear order of the lower bound survives for the family (4). Neither counting argument assigns a separate cost to a field when a different code can redistribute information across stages or across the whole tree.

## Reference and limits

**[N]** *Sharp logarithmic bounds for hard randomized Stacey sampling by coding obtainable trees*. Audited companion working paper, 24 December 2026. Sections 1.1, 2.1–2.2 and 5.1 give the parameters and outer paths. Sections 5.2–5.3 and 6.1–6.6 give the insertion rule and coding conventions. Section 6.9 illustrates why suffix length alone can leave an edge unidentified. The pair in §2 here also fixes the count and numerical list and establishes equality of the complete modified words.

This note addresses the selection step of that code for obtainable ordered scale trees with cell names erased. It does not establish an optimal whole-tree code or a formal implementation of the N2 decoder. The complete English draft passed its independent written mathematical audit. Peer review and Lean verification remain outstanding. Novelty and priority remain unconfirmed.
