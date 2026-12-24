# Failure prefixes and sharp stage budgets for recursive scale-tree decoding

**Extension 1 · N2 · English research note · 24 December 2026**

**Status.** The corrected mathematical arguments E1–E12, including the completion and bit-prefix conditions, passed independent written audit. This is work in progress. The results concern the abstract protocol specified here. The full underlying recursion design and the full N2 argument remain on hold. Additional large-scale and multiple-group execution checks are incomplete. The protocol and its connections to the static counts have not been verified in Lean. This note has not been peer reviewed. External primary sources, novelty and priority have not been checked.

## 1. What can be bounded before a decoder stops?

A decoder can finish one child and fail while reading the next. Until the stage is committed, both children are still absent from the parent's recovered fragment. Counting only the fragment at the root loses these operations. We count events as they happen, including the final unsuccessful attempt. This gives a stage budget that is sharp even when compared with all complete well-formed trees of the same shape.

Let $\mathcal T$ be a finite ordered rooted shape. Write $H$ for its number of nonleaves, $L$ for the number of vertices with at least one leaf child, and $\nu$ for the maximum size of a matching of its underlying undirected tree. For an integer type cap $K\ge0$, the exact maximum stage count is
$$
 P_K(\mathcal T)=
 \begin{cases}
 H,&K=0,\\
 H+L+(K-1)\nu,&K\ge1 .
 \end{cases}
$$
Every prefix of the basic execution below obeys this bound, including a prefix ending in failure. The same budget pays for the start fields if one also charges one bit per nonleaf. The maximum allows the signs and scales to vary.

Two stronger statements need more information. Semantic checks on complete fields give one well-formed completion that simultaneously explains all accepted data and all recorded entry, freeze and group-attempt events, including an unsuccessful final attempt. This includes the ordered lists of groups that were planned but never tried. Feasibility checks after individual bits then identify the first bit that leaves no possible successful extension. At that stopping time even the final offending bit fits within the maximum static length. We give the exact hypotheses for these statements and examples showing why the distinctions matter.

### 1.1. Addresses, scales and types

Fix public integers $N,d\ge0$. A shape has $N$ real edges and $N+1$ vertices, including a virtual root $o=[]$. A vertex is its address, a finite list of child indices. Each parent's indices start at zero and form an initial segment. The vertex set $V$ is prefix closed. Let $x\preceq y$ mean that $x$ is an address prefix of $y$. The total order $<$ is lexicographic, with a proper prefix first, and equals preorder on the completed shape. Write $E=V\setminus\{o\}$ and index an edge by its child $x\in E$. Its parent $p_x$ is obtained by deleting the final index.

A well-formed scale tree $U$ assigns one integer $\ell_x\in[0,d]$ to each real address. The root is implicit, with $\ell_o=\Delta_o=0$. Repeated scale values at different addresses are counted separately. Put
$$
 \begin{gathered}
 Q=2^{16}=65536,\qquad K=\lfloor\log_Q(d+1)\rfloor,\qquad
 \Delta_x=\ell_x-\ell_{p_x},\\
 \operatorname{kind}(b)=\lfloor\log_Q(1+|b|)\rfloor,\qquad
 j_x=\operatorname{kind}(\Delta_x),\qquad j_o=0,\\
 h_o=K,\qquad h_x=j_x\quad(x\ne o).
 \end{gathered}
$$
In particular $Q^{j_x}-1\le|\Delta_x|\le Q^{j_x+1}-2$ and $0\le j_x\le K$. The root uses $K$ as its entry limit and zero as its incoming type. A forward edge has $\Delta_x\ge0$, including zero. A negative edge has $\Delta_x=-u_x<0$. Write $E_+,E_-$ for the two classes and $F=|E_+|$.

Only the conditions above define well-formedness here. We impose no insertion order, maximizing-parent rule, scale multiplicity bound or physical cell constraint. This distinction is essential in the maximization over shapes and in the completion theorem.

### 1.2. Normal stages and the static count

For a completed tree set
$$
 \alpha_v=\min\bigl(\{h_v+1\}\cup\{j_x:p_x=v\}\bigr),\qquad
 s_v^{\rm stat}=h_v+1-\alpha_v,\qquad
 S_{\rm st}(U)=\sum_{v\in V}s_v^{\rm stat}.
$$
The active stages at $v$ are the integers $\alpha_v\le k\le h_v$. When $\alpha_v=h_v+1$, the list is empty. This always holds for a leaf and may also hold for a nonleaf. We reserve $a_v$ for the start actually accepted in an execution.

Let $C_U(v,k)$ contain $v$ and precisely those descendants joined to $v$ by a path of types strictly below $k$. Its internal edges are $C_U(v,k)\setminus\{v\}$. In particular the incoming edge of $v$ is excluded. For any recovered fragment $R$ containing its entry $v$, contained in the subtree at $v$ and closed under paths from $v$, the boundary is
$$
 \partial R=\{x\in E:x\notin R,\ p_x\in R\}.
$$
The normal stage $(v,k)$ takes $R=C_U(v,k)$. This is a static component defined from the full tree. The procedure below builds its fragment from the available data. The selected rows are the boundary edges with $j_x=k$, of either sign. We identify an edge, its child address and a row of a boundary list when there is no ambiguity.

### 1.3. The frozen plan

A recovered fragment retains the original addresses, even when some siblings are missing. A nonroot entry brings its incoming signed difference as well as its scale. This determines its rank even if its parent is outside the fragment. For a stage at $(v,k)$ with fragment $R$, put $I=R\setminus\{v\}$, $M=Q^k$, and
$$
 \begin{aligned}
 w_x&=12+2|\Delta_x|,\qquad J_p=12|p|+2\ell_p-|\Delta_p|,\\
 t_x(p)&=\begin{cases}
 1,&x\preceq p,\\
 2,&x<p,\ x\npreceq p,\\
 0,&\text{otherwise},
 \end{cases}\\
 s(p)&=\sum_{x\in I}w_x t_x(p),\qquad
 \beta(p)=\left\lfloor4s(p)/M\right\rfloor .
 \end{aligned}
$$
Here $|p|$ is address depth. The length $s(p)$ is the distance traversed upon first visiting $p$ in the depth-first walk on the fragment, using the inherited child order. Each path edge has been crossed once and each earlier off-path edge twice. The common additive constant in the insertion rank has been omitted.

Each forward boundary edge belongs to the group with index $\beta(p_x)$. Enumerate attained indices in increasing order, skipping missing indices. Within a group sort by increasing $J_{p_x}$, breaking ties between distinct parents by reverse preorder of the parents and ties at a common parent by increasing child index. Negative edges have no group. Their type-$k$ selections are determined from the header. A plan contains the boundary, these negative selections, and **all** ordered forward group lists. It does not contain the unknown forward selections or their values.

The frozen plan is a function of the public shape, the header, the entry and its incoming data, the current recovered addresses and scales, and the level, as in [V]. The definition never probes an unknown forward change. In particular the plans agree if these data agree. The traversal order of parents, the order of rows in a group, and the final preorder of the selected children have different roles.

## 2. A sequential protocol with an execution record

### 2.1. Words

All words are finite binary strings. Concatenation is denoted by juxtaposition, and $\operatorname{un}(a)=1^a0$ for $a\in\mathbb N$. A fixed-width field is written most significant bit first with leading zeros. The value must be checked before writing. The public parameters $d,N$ need no field.

* **Header.** The depth-first descent and return word has $2N$ bits, with 1 for descent and 0 for return. Read the $N$ signs in final preorder of the children, with 1 for negative and 0 for forward. After all signs, in the same relative order, read each negative magnitude $u$ as $\operatorname{un}(\lfloor u/8\rfloor)$ and its three-bit remainder. Require $1\le u\le d$.
* **Entry.** A nonleaf of limit $h_v$ reads $\operatorname{un}(s_v)$ with $0\le s_v\le h_v+1$ and sets $a_v=h_v+1-s_v$. A leaf accepts $a_v=h_v+1$ implicitly, with $s_v=0$ and no bits. A nonleaf with no stages still reads the single bit 0.
* **Group.** In a nonempty ordered list of $m$ forward rows mark the selected positions by ones. Delete the initial string of zero flags, keeping every flag from the first one to the end. The resulting suffix has length $b$, with $b=0$ for an empty selection. Send $\operatorname{un}(b)$, the $b$ flags, and then the values at all ones in flag order. Each value at level $k$ has width $16(k+1)$ and belongs to $[Q^k-1,Q^{k+1}-2]$. No separate count of ones is sent.

Following [M], the group reader requires $0\le b\le m$, a leading one for $b>0$, and exact alignment to the last $b$ addresses. It reads the entire flag string before any value. These rules uniquely recover the full mask and the address-to-value association. A present group with no selection costs one bit. With no group there is no call to the group reader and no group bit. For example, suffix flags 101 on a four-row list have full mask 0101. Values attach to rows two and four in that order. The type-zero value zero still takes 16 bits.

### 2.2. Frames, acceptance and failure

The **basic** execution checks the shape and header syntax, the bounds and alignment of §2.1, and the sign and type of every edge used for a call. Shape validity means nonnegative depth throughout the $2N$ steps and zero final depth. At entry to $x\ne o$ the decoder uses the actual signed difference to compute $\ell_x=\ell_{p_x}+\Delta_x$, rejecting an out-of-range result before installing the frame. All negative boundary edges of the current type are selected. Forward selections are exactly the rows flagged one. The stage discipline below is part of the specification. In particular no attempt is retried, no accepted row is selected twice in a plan, and no remaining field is scanned after failure. Later sections impose additional checks on the basic execution.

The following events describe a serial run. A prefix may stop between any two events or inside any bit field.

| Event | Operation |
|---|---|
| Header | Begin reading the header. No entry is made until the header has passed the relevant checks. |
| Enter | Install a fresh frame containing just the entry vertex, before reading its start. |
| StartOK | Record $a_v$ after acceptance, including the implicit start of a leaf. |
| Freeze | Record $(v,k,R,\mathrm{plan})$ at the start of the stage. |
| TryGroup | Begin a planned group, including an attempt that fails before its first bit is available. |
| PacketParsed | Complete the local syntax, address and type checks for a group. |
| GroupOK | Accept the packet at the current validation level before beginning another group. |
| Seal | Fix all selections of both signs and the list of child calls. |
| Return | Move the completed fragment to its caller or to the root result. |
| Commit | Merge all returned fragments for this stage into the parent and advance once. |
| Finish | Accept only after the root has returned with all addresses recovered. |
| Fail | Stop at the first failed check or unavailable required bit, retaining the record and the interrupted state. |

A local parser can emit PacketParsed before a semantic check fails. In the guarded version of §7 only a packet that passes the additional checks generates GroupOK. In every version there is at most one unresolved group attempt. A completed field is interpreted canonically, and a failed partial field has no accepted value. For an end of input the bitwise refinement in §8 distinguishes a possible continuation from an impossible one.

The first call is made at the virtual root with limit $K$, including for the root-only shape. After StartOK, execute exactly the levels $a_v,\ldots,h_v$ in order, stopping if an error occurs. At each level freeze the plan once, process the negative information and all groups, and form the union of both signs of selection. **At the first executed level the union must be nonempty.** Reject an empty union before advancing. This condition applies only when the entry has a stage. It can be met by a negative selection even with an empty forward mask. Subsequent stages may have no selection or even an empty boundary. Every stage reached has a logical Freeze and, on completion, a Commit, including a stage with no fields or children. For example, with $K=1$ and a single child of type zero, the root has two stages. The second has an empty boundary and contributes no bits.

After Seal invoke the children in final preorder of their original addresses, each with limit $k$. The caller waits. A returned fragment stays separate until every call in that stage has returned. Then a single Commit incorporates them all. A child may execute level $k$ in its own frame. The caller never searches its boundary again at that level. Success requires that all declared levels run, even when the current recovered fragment is already the entire tree. A program eliding empty work has to recover these logical events to claim the same event counts.

### 2.3. Entered addresses and reservations (E1)

For a prefix $\tau$, let $D_\tau$ be the set of entered addresses and $P_\tau$ the accepted selections reserved for future entry. A reservation fixes an address and its incoming data when those data are accepted. Reserve the selected negative addresses at Freeze and the selected forward addresses at GroupOK. By Seal they form a single list, which is consumed in child preorder. Knowing a negative change from the header alone is insufficient to reserve or enter its child. A partially read packet can have tentative choices outside both sets.

Write $R_f$ for the current fragment in a live frame $f$, $U_{f,i}$ for returned fragments waiting in its list of completed children, and $U_{\rm ret}$ for any separate return slot, including the root result. At all prefixes,
$$
 \boxed{D_\tau=\bigsqcup_f R_f\ \sqcup
           \bigsqcup_{f,i}U_{f,i}\ \sqcup\ U_{\rm ret},
        \qquad D_\tau\cap P_\tau=\varnothing .} \tag{E1}
$$
Empty slots contribute the empty set. A finished root result is retained for this identity. Frozen snapshots and pending lists are references and contribute no additional copies. Enter at a nonroot transfers one address from a pending reservation into a new singleton fragment. Return transfers ownership of the full fragment. Commit moves a disjoint family of completed fragments into the caller. Failure preserves the last allocation. These moves give the identity by induction together with the disjointness argument below.

For a concrete interruption, take the two children $[0],[1]$ of the root and one child of $[1]$. Use type zero throughout. At the root select both children, finish the leaf $[0]$, then encounter end of input at the nonleaf $[1]$ before its start bit. There are three entries, one freeze, one accepted group, one return and no commit. The root still holds just itself. The completed leaf and the interrupted frame account for the other two entered addresses.

### 2.4. No second entry and sufficient fuel (E2–E3)

Each fragment is closed under paths from its entry. Distinct boundary addresses are incomparable. If $x$ were a strict ancestor of another boundary address $y$, then $x$ would lie on the recovered path to $p_y$, contradicting $x\notin R$. Hence their full descendant subtrees are disjoint.

At entry the strict descendants in the new frame's subtree are fresh. At a freeze all descendants already entered in that subtree belong to its current fragment. Earlier child calls have been committed before this freeze. Incomparable pending or completed subtrees of a suspended ancestor lie outside the frame's subtree. Consequently all boundary subtrees are fresh **at the instant of the freeze**. As groups are accepted, their disjoint rows cannot collide with each other or with the negative selection. Until commit, invocations use distinct pending addresses once each. A pending address stays in $P_\tau$ until its own Enter. The descendants entered in one such call lie entirely in its reserved subtree. This proves the freshness assertion for recursive entries and preserves path closure at commit, proving (E1) and
$$
 \boxed{\text{the entry list has no repetition},\qquad
 C_\tau=\#\mathrm{Enter}=|D_\tau|\le N+1.} \tag{E2}
$$
The boundary snapshot of a suspended ancestor may still list a child that has since been entered. Freshness is not an invariant of that old snapshot.

Every child entry is a strict descendant of the current entry, though the two need not be adjacent in the original shape. With one unit of fuel per entry and the remaining depth budget reused for siblings,
$$
 \boxed{N+1\text{ units of depth fuel suffice and are sharp over shapes}.} \tag{E3}
$$
The remaining loops traverse finite level intervals, finite plans and finite child lists, with terminating readers on finite inputs. A chain of $N$ zero differences nests the root and all $N$ descendants at once. Even the final leaf needs an entry. The control depth bound makes no claim about the scan length of an unbounded unary reader.

## 3. Clocks and interval identities on unfinished runs

### 3.1. A clock per accepted start (E4)

Let $A_\tau\subseteq D_\tau$ be the addresses with StartOK, including leaves once their implicit start is accepted. Give each such $x$ a proof variable $\lambda_x$, initially $a_x$. Immediately before Freeze at level $k$ every vertex in its fragment $R$ has clock $k$. At that event advance each of those clocks to $k+1$. The update precedes all group attempts, even if the first attempt fails. It leaves the frozen fragment and plan unchanged.

To prove the rule, the initial fragment of a started frame is a singleton. After its freeze its own fragment has common clock $k+1$. A child entered at this stage has limit $k$. Any successful return from the child has common clock $k+1$ on its entire returned fragment. This holds for a zero-stage return by its start value and otherwise follows by induction on completed child calls and stages. In particular every child in the completed list of a suspended frame has this same clock. A live child still executing its stages can have a different clock. Commit therefore unites only fragments at the same clock and supplies the rule for the next freeze. The reasoning applies up to the first interruption, including after Return and before Commit.

For integers $a,b$ write $[a,b)$ for the increasing list of integers $k$ with $a\le k<b$, empty for $b\le a$. Let $O_\tau(x)$ list the levels in execution order at which a frozen fragment contains $x$. Then
$$
 \boxed{O_\tau(x)=[a_x,\lambda_x),\qquad
 a_x\le\lambda_x\le K+1\quad(x\in A_\tau).} \tag{E4}
$$
Outside $A_\tau$ the list is empty and the clock is undefined. In particular two freezes at the same level cannot both observe a given vertex. This conclusion holds even if the stream has no well-formed completion.

### 3.2. Internal edges and boundary edges (E5)

Let $I_\tau(x)$ and $B_\tau(x)$ be the corresponding lists of levels at which the real edge $x$ is internal and on the boundary, respectively. For $x\in A_\tau$,
$$
 \boxed{I_\tau(x)=[j_x+1,\lambda_x),\qquad
 m_x=|I_\tau(x)|=(\lambda_x-j_x-1)_+.} \tag{E5a}
$$
Here $b_+=\max(b,0)$. For $x\notin A_\tau$ use the empty list and $m_x=0$. Observations of $x$ in its own frame exclude its incoming edge. They end by $j_x$. A return from that frame has clock $j_x+1$, and any further observation is as an internal edge of a strict ancestor's fragment. Formula (E4) leaves no gaps. In particular an internal edge at level $k$ always has type strictly less than $k$.

With $p=p_x$ we have
$$
 \boxed{
 B_\tau(x)=
 \begin{cases}
 [a_p,j_x+1),&x\in D_\tau,\\
 [a_p,\lambda_p),&x\notin D_\tau,\ p\in A_\tau,\\
 \varnothing,&\text{otherwise}.
 \end{cases}} \tag{E5b}
$$
At each freeze observing the parent before the first entry to $x$, the edge is on the boundary. If entry has occurred, its triggering freeze was at level $j_x$. No later freeze can observe the parent until $x$ has been committed, at which point the edge is internal. A failed start at $x$ still has the triggering freeze. A reserved child that has not yet entered is in the second case. Even a known negative type does not justify truncating the second interval in the basic execution, which can have an inconsistent start.

It follows that
$$
 \boxed{\sum_{x\in E_+}|B_\tau(x)|\le(K+1)F.} \tag{E5c}
$$
Boundary membership counts the full list, including rows that will be omitted from a transmitted suffix. No bound on the number of suffix appearances of a generated tree is used here.

### 3.3. Actual stages and downward type changes (E6)

Let $S_\tau$ count all freezes, $S_v$ those issued by frame $v$, and put
$$
 D_{\downarrow,\tau}=\sum_{x\in D_\tau\setminus\{o\}}
                (j_{p_x}-j_x)_+ .
$$
Use actual incoming types at entry, including for a child that fails before its start is accepted. If a nonroot frame freezes at least twice then its first stage has already been committed. Its initial fragment was $\{v\}$. By the nonempty selection check at least one **direct** child $x$ has been entered at $j_x=a_v$. Thus $S_v\le1+j_v-j_x$. A frame with at most one freeze needs at most the unit term. The witnesses at distinct nonroot vertices are distinct, and the root has at most $K+1$ freezes. Therefore
$$
 \boxed{S_\tau\le K+1+N+D_{\downarrow,\tau}.} \tag{E6}
$$
For a completed normal run this has the static form of the stage estimate in [C, §3]. The right side of (E6) need not bound what a failed start has already cost. Section 6 gives an example.

## 4. The exact shape budget

### 4.1. A path bound that also pays for interrupted starts (E7)

Take vertex-disjoint downward paths, each containing at least one edge. The empty family is allowed. Define
$$
 P_K(\mathcal T)=\max_{\mathcal P}\sum_{\pi\in\mathcal P}(|E(\pi)|+K).
$$
For an execution with header shape $\mathcal T$, an entered nonleaf with an accepted start receives charge $b_v=h_v+1-a_v$. For an entered nonleaf still reading its start, including one stopped there, allow any charge in $[0,h_v+1]$. Other vertices have zero charge. A frame with an accepted start keeps its charge even if the first stage is interrupted. We claim
$$
 \boxed{ S_\tau\le\sum_v b_v\le P_K(\mathcal T)
 =\max_{\substack{U\ {\rm well\ formed}\\
                   \operatorname{shape}(U)=\mathcal T}}
       S_{\rm st}(U).} \tag{E7}
$$
Here the maximum uses the given $d$ and hence its $K$. A failed start without StartOK freezes nothing. Otherwise the number of freezes cannot exceed the declared number. This proves the first inequality.

From each positively charged vertex choose one outgoing edge. If it has already entered a child in its first stage, choose such a child. Otherwise choose any direct child. In the latter case no direct child has been entered. Indeed the first stage begins from a singleton, and the first stage cannot finish and advance without entering a direct child. An interruption in the start field precedes all child calls. The chosen child in this case has zero charge, even if it has already been reserved.

The chosen edges form vertex-disjoint downward paths, since each parent chooses at most one edge and each child has a unique parent. On a path $v_0,\ldots,v_b$ every target except the terminal vertex has positive charge. Therefore
$$
 b_{v_i}=1+h_{v_i}-h_{v_{i+1}}\quad(0\le i<b-1),\qquad
 b_{v_{b-1}}\le1+h_{v_{b-1}}.
$$
Summing gives at most $b+h_{v_0}\le b+K$. This argument never assigns a fictitious type to the terminal edge. In particular it preserves any already known magnitude or reserved scale there.

For the upper bound on the static maximum, apply the same path argument directly to each vertex with $s_v^{\rm stat}>0$, taking a child attaining $\alpha_v$. For the converse, choose a maximizing path family. Mark its edges. Let $D=Q^K-1\le d$ and start at scale zero. On a marked edge keep the parent scale and on every other edge use $D-\ell_{p_x}$. All scales lie in $\{0,D\}$, and the marked and unmarked types are respectively zero and $K$. Each path of length $b$ contributes $K+1$ at its head and one at each of its $b-1$ intermediate vertices. The head is the root or has an unmarked incoming edge. The contributions are disjoint, and the upper bound already proved excludes any excess. This proves attainment, also for $K=0$ and for an empty family.

### 4.2. A formula using a maximum matching (E7-M)

For **every finite rooted tree** and every integer $K\ge0$, with $H,L,\nu$ as in §1,
$$
 \boxed{P_K(\mathcal T)=
  \begin{cases}
   H,&K=0,\\
   H+L+(K-1)\nu,&K\ge1 .
  \end{cases}} \tag{E7-M}
$$
Child order plays no role in this formula.

**Upper bound.** For a family using $w$ vertices in $c$ paths the objective is $w+(K-1)c$. At most $H$ nonleaves can be used. A used leaf must be an endpoint reached from its own parent. Two such leaves cannot share a parent, so at most $L$ leaves occur. Selecting one edge per path gives a matching, hence $c\le\nu$. This proves the upper bound for $K\ge1$. At $K=0$ each used edge has a distinct nonleaf as its parent.

**Simultaneous attainment.** Process vertices in postorder. At each vertex, if a child is free after its descendants have been processed, match the vertex to one free child, giving priority to a leaf child. Write $A$ for the set of parents of the edges chosen. This is a matching because no vertex has yet been taken from above when it is processed, and only a free child can be used. It has size $|A|$. If a parent is outside $A$, each of its children was already matched downward and thus belongs to $A$. So $A$ covers every edge. Any matching has at most $|A|$ edges, proving $|A|=\nu$ without a separate matching theorem. Every parent with a leaf child uses one such leaf. Exactly $L$ leaves are covered.

For each unmatched nonleaf $v$, all its children belong to $A$. Choose one and extend that child's matching edge upward by the edge from $v$. The chosen child cannot be the endpoint of another matching edge from above. Different unmatched vertices have distinct children and extend distinct matching edges. The new starting vertices are outside the matching. The resulting $\nu$ paths are vertex-disjoint and cover all $H$ nonleaves and exactly $L$ leaves. This proves the lower bound for $K\ge1$. For $K=0$, choosing a child at every nonleaf gives $H$ edges in disjoint paths. Equivalently all zero scales give one stage at every nonleaf.

The root-only tree has $H=L=\nu=0$ and gives zero. For $K\ge1$ a nonempty star gives $K+1$, a two-edge chain gives $K+2$, and a three-edge chain gives $2K+2$.

### 4.3. An independent two-value recurrence (E7-DP)

In this subsection $f_v(t)$ is a **free type** maximum. Give the entry $v$ the external limit $0\le t\le K$ and allow the outgoing and lower edge types to be chosen independently in $\{0,\ldots,K\}$. Use the static start rule in this subtree. A leaf has $f_v(t)=0$. For a nonleaf define
$$
 B_v=\sum_{x:p_x=v} f_x(K),\qquad
 \mu_v=\min_{x:p_x=v}\{f_x(K)-f_x(0)\}.
$$
Then
$$
 \boxed{ f_v(t)=B_v+(t+1-\mu_v)_+.} \tag{E7-DP}
$$
Assume inductively that each child function is nondecreasing and 1-Lipschitz on its integer domain. Let $j$ be the minimum chosen outgoing type, attained at child $x$. If $j>t$, the entry has zero stages and the child sum is at most $B_v$. If $j\le t$, the entry gains $t+1-j$ stages, and
$$
 f_x(K)-f_x(j)\ge f_x(K)-f_x(0)-j\ge \mu_v-j.
$$
For $j\le t$ the sum is therefore at most $B_v+t+1-\mu_v$. If $t+1-\mu_v$ is nonnegative, give a child attaining $\mu_v$ type zero and all others type $K$. If it is negative, then $t<K$ because $\mu_v\le K$. Giving every child type $K$ realizes $B_v$ with no stage at $v$. This also proves monotonicity and the Lipschitz bound for the new function. Only $f_v(0),f_v(K)$ are needed at each vertex and the number of integer operations is linear in the tree size.

At the root $f_o(K)=P_K(\mathcal T)$. The upper path argument uses only types. The lower construction of §4.1 realizes its optimal choice by actual scales. This conclusion does not require every free assignment to be realizable with an arbitrary prescribed entry scale.

For example, take $d=Q-1$, $K=1$, a real entry $v$ of limit zero and fixed scale one, and two children of $v$, each with one leaf child. This entry is possible from the virtual root. Each child has free values $1,2$ at limits zero and one, so $f_v(0)=4$. Yet from scale one every allowed difference has magnitude at most $Q-2$, making both outgoing types zero. The entry and its two children then have at most one stage each. Keeping the scale one below $v$ attains three. Thus imposing a fixed middle scale can lower the subtree optimum.

### 4.4. If only the edge count is known (E7-N)

Over shapes with $N$ edges the maximum is
$$
 \boxed{
 P_{\max}(N,K)=
 \begin{cases}
 0,& N=0,\\
 N,& N\ge1,\ K=0,\\
 N+1+(K-1)\lfloor(N+1)/2\rfloor,&N\ge1,\ K\ge1 .
 \end{cases}} \tag{E7-N}
$$
For $K\ge1$ use $w\le N+1$ and $c\le\lfloor(N+1)/2\rfloor$. For a chain, partition the vertices into consecutive pairs if their number is even, and into one triple and consecutive pairs if their number is odd. For $K=0$ take the entire chain as one path when it has an edge.

**Why an empty first stage must be caught before advancement.** Suppose this test were delayed. Take $N=2$, $d=131070$, $K=1$ and a chain with both differences $65535$. At the root and at the first real vertex declare two stages, use the empty suffix at level zero and select the child at level one. The two start fields have length three each. Each call reads one bit for the empty suffix and $2+1+32$ bits for the other group. Including the six header bits, this has length $6+2(3+1+35)=84$. Before a late rejection there can be four freezes, even though $P_{\max}(2,1)=3$. Both actual types are one, so the normal starts would have been one. The example concerns the weakened execution rule.

## 5. Group counts up to failure (E8)

For a prefix with an accepted header let
$$
 G_{\rm plan}=\sum_{e\ {\rm freeze}}g_e,\qquad
 G_{\rm try}=\#\mathrm{TryGroup},\qquad
 G_{\rm ok}=\#\mathrm{GroupOK},
$$
where $g_e$ is the number of groups in the plan frozen at event $e$. Count all groups of a frozen plan even if many of them have not yet been attempted. The group cursor advances only after acceptance. Failure is terminal. Consequently
$$
 \boxed{0\le G_{\rm ok}\le G_{\rm try}\le G_{\rm plan},\qquad
             G_{\rm try}-G_{\rm ok}\le1.} \tag{E8a}
$$
The difference between freezes and commits can be much larger. Every suspended ancestor of an interrupted child may have one uncommitted stage.

Let $P_+$ be the number of distinct parents with a forward child. At one freeze each such parent gives at most one index. By (E4) it is observed at most once per level, so
$$
 \boxed{G_{\rm plan}\le(K+1)P_+\le(K+1)F.} \tag{E8b}
$$

### 5.1. Compression at a single freeze

We give the local argument of [G, §3] because it explains why a completed tree is unnecessary. At a freeze of level $k$, split the internal edges $I$ into
$$
 H_e=\{x\in I:j_x+1=k\},\qquad J_e=\{x\in I:j_x+1<k\}.
$$
This is a partition by (E5a). For $M=Q^k$ put
$$
 4w_x=M q_x+r_x,\quad 0\le r_x<M,\qquad
 w'_x=M\mathbf 1_{\{q_x>0\}}+r_x .
$$
For increasing parents $p$ each visit count $t_x(p)$ is nondecreasing. The descendants of $x$ form an interval in preorder, so the count goes from zero to one to two. Restricting to a fragment with missing siblings preserves this fact. The original and modified indices are
$$
 \begin{aligned}
 \beta(p)&=\sum_{x\in I}q_x t_x(p)+
          \left\lfloor\frac{\sum_{x\in I}r_x t_x(p)}{M}\right\rfloor,\\
 \beta'(p)&=\sum_{x\in I}\mathbf 1_{\{q_x>0\}}t_x(p)+
          \left\lfloor\frac{\sum_{x\in I}r_x t_x(p)}{M}\right\rfloor .
 \end{aligned}
$$
Both integer sums increase on exactly the same comparisons, because their positive supports are identical. The common floor term is nondecreasing. Thus equality and strict order of indices are preserved, including all carries from the remainders. This suffices for counting the same groups. Their numerical indices may change.

For $x\in J_e$ the bound $4w_x\le8Q^{j_x+1}+32<Q^{j_x+2}\le M$ gives $w'_x=4w_x$. For $x\in H_e$ we have $w'_x<2M$. Since $t_x(p)\le2$, the number of distinct compressed indices is at most $1+\lfloor2\sum_{x\in I}w'_x/M\rfloor$. The estimate is valid for an empty parent set as well. Hence
$$
 g_e\le1+4|H_e|+8\sum_{x\in J_e} w_x Q^{-k}.
$$

### 5.2. The last level actually observed

Let $\mathcal I_\tau=\{x\in E:m_x\ge1\}$. By (E5a) each such edge occurs exactly once in a first-appearance set $H_e$. Its remaining levels are exactly $j_x+2,\ldots,j_x+m_x$. The elementary estimate
$$
 8w_x\le16Q^{j_x+1}+64\le17Q^{j_x}(Q-1)
$$
uses $Q=65536$. The geometric sum therefore gives
$$
 8w_x\sum_{k=j_x+2}^{j_x+m_x}Q^{-k}
 \le\frac{17}{Q}\bigl(1-Q^{-(m_x-1)}\bigr),
$$
which is zero for $m_x=1$. Summing the local bounds proves
$$
 \boxed{G_{\rm plan}\le S_\tau+4|\mathcal I_\tau|+
       \frac{17}{Q}\sum_{x\in \mathcal I_\tau}\bigl(1-Q^{-(m_x-1)}\bigr).} \tag{E8c}
$$
Integrality, $|\mathcal I_\tau|\le N$ and (E7) give
$$
 \boxed{ G_{\rm try}\le G_{\rm plan}\le
      P_K(\mathcal T)+4N+\lfloor17N/Q\rfloor
      \le P_K(\mathcal T)+5N.} \tag{E8d}
$$
The argument uses the actual endpoint of each clock. No later observations have been assumed.

## 6. Bits inspected by a bounded one-way reader (E9)

A count of group attempts alone cannot bound an unbounded scan for the terminating zero of a unary word. An input consisting of arbitrarily many ones can force arbitrarily many bit inspections at a single field. In this section charge each inspected input bit once, including a bit that causes failure. There is no lookahead into the unconsumed tail, no repeated scanning and no bit charge for observing end of input without a bit. We make no statement about elapsed time, full-list length checks, sorting or integer arithmetic.

The bounded reader rejects on the first one beyond the appropriate cap.

| Unary field | Cap on the number of ones |
|---|---:|
| Quotient of a negative magnitude | $\lfloor d/8\rfloor$ |
| Start at a nonleaf $v$ | $h_v+1$ |
| Suffix of a group with $m$ rows | $m$ |

For a cap $b$, the rejected prefix $1^{b+1}$ and the longest allowed unary word $1^b0$ have identical length. No extra bit must be added for this rejection. Check the suffix length before reading flags and read no more than the announced number. Read value fields only for distinct selected forward addresses, each with its specified width. These rules respect all normal words with all finite tails.

If the header is incomplete or rejected during its own processing, the number of bits inspected satisfies
$$
 B_{\rm scan}\le3N+N(4+\lfloor d/8\rfloor).
$$
After header acceptance its exact length is
$$
 B_{\rm head}=3N+\sum_{x\in E_-}(4+\lfloor u_x/8\rfloor).
$$
For a nonleaf $v$ let $c_v$ be the inspected start bits and charge
$$
 b_v=\begin{cases}
 h_v+1-a_v,&\text{accepted start},\\
 (c_v-1)_+,&\text{entered but start not accepted},\\
 0,&\text{otherwise}.
 \end{cases}
$$
Give leaves zero charge. This satisfies the hypotheses of §4.1 even on overflow, and $c_v\le1+b_v$ for nonleaves. Thus all starts together cost at most $H+P_K(\mathcal T)$.

An attempted group of size $m$ costs at most $1+2m$ unary and flag bits. The sum of row counts over all attempted groups is bounded by the full forward boundary incidences in (E5c). Moreover, at most $F$ numerical fields can even be **started**. Within one plan, the lists are disjoint, each address occurs once and the cursor never returns to it. While the parent is suspended its other selected subtrees cannot contain that address. If execution continues to a later observation of the parent, a row already read as selected must have been called and committed. Any failure before that point terminates the run. This argument includes a partially read final value and also a value read before a later semantic rejection. Each value uses at most $16(K+1)$ bits. Hence
$$
 \boxed{B_{\rm scan}\le B_{\rm head}+H+P_K(\mathcal T)
           +G_{\rm try}+18(K+1)F.} \tag{E9}
$$

**Failed group.** For $N=1,d=65534,K=0$ take the string $100\,10\,101\,1^{16}$. The first three bits are the header. The next two declare a single stage and the next three give the suffix length and its one flag. The numerical field is $65535$, which exceeds the type-zero maximum. The last bit can be the first impossible one, since the preceding fifteen ones admit a final zero. At rejection the length is $24=3+1+1+1+18$. Replacing $G_{\rm try}$ by $G_{\rm ok}$ would give 23.

**Failed start.** The distinction from (E6) is visible by calculation alone. Put $K=3,d=Q^3-1$. The root has children $v,w$ in that order and $v$ has one child $x$. Give $v,x,w$ scales $d,d,0$. At the root declare four stages, selecting $w$ at zero and $v$ at three. At $v$ read five consecutive ones, the last causing start overflow. The root and $v$ have charges four each. Among entered edges $D_{\downarrow,\tau}=0$, so the right side of (E6) is $4+3=7$. It pays for the actual freezes but would undercount the eight units of start charge. Here $H=L=\nu=2$, giving $P_3=8$. This is a symbolic example, with no need to expand a large unary magnitude.

## 7. One completed tree for a guarded prefix (E10)

### 7.1. Two limits on unguarded comparisons

**A reference tree can be too small.** For $K\ge1$ put $M=Q^K$ and $d=2M-1$, so the cap is $K$. Take a root with two leaf children. The two ordered scale lists
$$
 (2M-1,M-1),\qquad (M-1,0)
$$
have identical headers. Their types are respectively $(K,K)$ and $(K,0)$. In the first tree the root has one stage with one group. In the second it has $K+1$ stages with one group at each, since the first child stays on the boundary through level $K$. Even a successful normal word can therefore exceed the counts of a fixed reference tree with the same header.

**The basic execution can exceed all completions of its header.** Take $d=65535$, $K=1$. A forward child $p$ of the root has three leaf children, in order a negative edge of magnitude $65535$ and two forward edges. The header forces $\ell_p=65535$, so both forward differences below $p$ must be zero. Every well-formed completion has one group at root level one and one at level zero of $p$. At level one of $p$ only the negative edge remains. Thus the maximum group count for this header is two.

A basic reader can receive the correct root group, then a start at zero for $p$, then a packet selecting just the last forward child of $p$ with value zero. This is locally legal and the first selection is nonempty. The reader will try a third forward group at level one for the deferred address. End the input just before its first bit. Now $G_{\rm try}=3$. The header has $12+4+8191=8207$ bits. The root contributes $2+3+32$ bits and $p$ contributes $3+3+16$, for a total of 8266. The deferred edge has no possible later type. Checking only the selected values misses this obstruction.

### 7.2. Feasibility of a header

For a syntactically accepted header compute, from the leaves upward,
$$
 \boxed{ L_v=\max\bigl(\{0\}\cup
      \{L_x+u_x:p_x=v,\ x\in E_-\}\bigr).} \tag{E10a}
$$
The indexed quantities $L_v$ are scale requirements, distinct from the leaf-parent count $L$ of (E7-M). Require $L_v\le d$ for **every** vertex and $L_o=0$. For a subtree considered on its own, its feasible entry scales are then exactly $[L_v,d]\cap\mathbb Z$. For the actual root intersect this interval with $\{0\}$.

Indeed a negative child requires $\ell_v-u_x\ge L_x$. A forward child may take $\max(\ell_v,L_x)$, which is at most $d$. Apply induction independently below the children. The global check on all $L_v$ is necessary because a forward edge breaks propagation of a descendant requirement to its parent. This proves that the header test is necessary and sufficient.

### 7.3. A start is a constraint on the minimum

When an entry starts, it has a feasible scale $e=\ell_v$ and its immediate children have not yet been processed. Denote their lower and upper type endpoints by $l_x,u_x^{\rm ty}$. For a negative child use the singleton type interval $l_x=u_x^{\rm ty}=\operatorname{kind}(-u_x)$. For a forward child put
$$
 l_x=\operatorname{kind}(\max(0,L_x-e)),\qquad u_x^{\rm ty}=\operatorname{kind}(d-e).
$$
The possible forward magnitudes form the full integer interval $[\max(0,L_x-e),d-e]$, and their types cannot skip a level. These choices are independent below different children. The possible starts are exactly
$$
 \boxed{
 \min\bigl(\{h_v+1\}\cup\{l_x:p_x=v\}\bigr)
 \le a_v\le
 \min\bigl(\{h_v+1\}\cup\{u_x^{\rm ty}:p_x=v\}\bigr).} \tag{E10b}
$$
Necessity follows by taking the capped minimum. For sufficiency, restrict every child to type at least $a_v$. Every interval still has an element. If $a_v\le h_v$, at least one child also has lower endpoint at most $a_v$ and can realize equality. If $a_v=h_v+1$, the cap itself attains the minimum. Require only the lower bounds in this case. In particular all direct children of a nonleaf declaring zero stages must be able to wait until at least $h_v+1$. A leaf uses the cap without reading a field.

On accepting a start impose these lower bounds immediately. When $a_v\le h_v$ keep the obligation to attain equality until the first selection has been settled. The first recovered set is a singleton, hence all forward children then belong to a single group if any exist. The obligation is met either by a fixed negative child of type $a_v$ or by a nonempty forward selection. If the former exists, an empty forward suffix can be valid if all its rows may wait. For instance, let $d=65536$, $\ell_v=1$ and the two child scales be $0,65536$. The negative edge of magnitude one meets the obligation at zero, and the forward edge has type one.

### 7.4. Accepted choices and temporary information

At every accepted event keep the following restrictions in force. New decisions may strengthen them.

1. All entered scales, including returned fragments, and the scales of all accepted reservations.
2. All negative changes from the header.
3. A type lower bound on each undecided forward edge. Use zero until its parent's start, impose the accepted start bound and raise it on deferral.
4. Any outstanding first-stage minimum obligation from §7.3.

At the instant of a level-$k$ freeze the accumulated stage bound for each forward boundary edge is $k$. Its feasible type may be forced strictly higher by its descendants. Unprocessed groups at this freeze keep the stage bound $k$ even if a processed group has raised the bounds of its own deferred rows to $k+1$. This is true at a first freeze by (E10b). For a retained boundary edge it follows from the preceding deferral. For a new boundary below a child returned with limit $k-1$, the child's execution has accounted for all types below $k$. This last fact follows inductively from the same rule and the zero-stage clause of (E10b). Known negative edges use their fixed types. Require each negative boundary type to be at least the current level at the freeze. This is automatic under the invariant.

For a forward boundary row $x$, parent scale $e=\ell_{p_x}$, a selected integer value must satisfy
$$
 \boxed{\max(0,L_x-e,Q^k-1)\le\Delta_x
           \le\min(d-e,Q^{k+1}-2).} \tag{E10c}
$$
An empty interval forbids selection. A deferred row must satisfy
$$
 \boxed{d-e\ge Q^{k+1}-1 .} \tag{E10d}
$$
Indeed it can then take scale $\max(L_x,e+Q^{k+1}-1)$, using $L_x\le d$. Thus (E10d) is exact, even when the known descendants impose a large requirement. This check applies to the omitted zero prefix of a mask as well as the transmitted zeros. At $k=K$ deferral is impossible.

For the guarded execution, accept a group only after its local packet, address alignment, all selected and deferred feasibility checks, the first-stage obligation where applicable and consistency with previous reservations have passed. Fix the new reserved scales and raise all deferred lower bounds to $k+1$ together at acceptance. Changes made while reading an unfinished packet are temporary. They impose no conditions on the E10 completion until accepted. If a failed packet would have fixed some plausible values, discard those tentative restrictions in the completion statement as well. The same convention applies to a partially read or rejected start.

**A locally valid empty packet can be impossible.** With $N=1,d=65535$, let the root start field be 110 and the level-zero group word be 0. Later type one is available and the empty suffix is syntactically valid. But the only child must have type zero to realize the accepted start. The packet cannot be counted as semantically accepted. The start alone can still be completed, for example by a child of scale zero.

### 7.5. Joint prefix domination

Let $\operatorname{acc}(\tau)$ retain the accepted header, accepted starts and accepted group packets with their addresses and values. Let $\operatorname{ctl}(\tau)$ retain Enter, Freeze with the entire plan, and TryGroup with its position, in order. Neither projection records a failed value, a temporary restriction, a failure reason or a physical cursor beyond the accepted fields. Denote by $\mathcal N(U)$ the normal run on a well-formed tree, using its static starts and all boundary edges of the current type. The stage and group counts $S_{\rm st}(U),G(U)$ are computed from the static components in §1, independently of executions.

**Theorem.** For every reachable prefix $\tau$ of the guarded protocol after header acceptance, there exists **one and the same** well-formed $U_\tau$ with the fixed $d,N$, shape, signs and negative magnitudes, respecting all accepted data in §7.4, such that
$$
 \begin{aligned}
 \operatorname{acc}(\tau)&\preceq
       \operatorname{acc}(\mathcal N(U_\tau)),\\
 \operatorname{ctl}(\tau)&\preceq
       \operatorname{ctl}(\mathcal N(U_\tau)).
 \end{aligned}
$$
Here $\preceq$ means ordered list prefix. In particular
$$
 \boxed{\begin{aligned}
 C_\tau&\le N+1,\qquad S_\tau\le S_{\rm st}(U_\tau),\\
 G_{\rm try}&\le G_{\rm plan}\le G(U_\tau).
 \end{aligned}} \tag{E10}
$$

**Proof.** One can maintain a nonempty set of completions using only the accepted restrictions. It is nonempty just after the header by (E10a). An unentered boundary subtree is disjoint from all the others at its frontier. At a fixed parent with scale $e$, a free forward edge with current lower type bound $b$ can be assigned
$$
 \ell_x=\max(L_x,e+Q^b-1)
$$
provided this does not exceed $d$. This is the least permitted scale. Every accepted lower bound has this feasibility property. On entering a reserved vertex the incoming value remains fixed, and its as yet unexplored descendants admit the completion in (E10a).

An accepted start restricts only the immediate children of that entry. Formula (E10b) supplies simultaneous choices including a witness to the minimum when one is required. Until the first group has been accepted, keep such a witness available. A fixed negative witness needs no further decision, including at a first stage without any forward group. If a forward witness is required, all possible forward witnesses are in that single first group. Its acceptance checks that at least one is selected. If there is no first stage, the cap witnesses the start and no equality on a child is needed. At any subsequent freeze there is no unresolved first-stage choice among the current groups. Earlier accepted selections and deferrals remain in force.

Within a plan, different groups involve disjoint boundary subtrees. Under (E10c) each accepted value fixes a feasible scale for a selected child, and (E10d) leaves an independent feasible interval for each deferred one. Negative selections have already been fixed. On commitment, every new boundary comes from a completed child call and can wait past the level just processed. To see this inductively, a zero-stage return supplies the bound $h_v+1$ at its first boundary. A completed last stage at $h_v$ has deferred every old unselected forward row beyond $h_v$, selected each negative of that type and incorporated all child returns with the same boundary guarantee. Thus no lower bound is lost when a fragment changes owner. When extending the current state, keep the fixed scales even for reservations, use the displayed least feasible choice on free edges subject to any outstanding witness, and use (E10a) below unexplored vertices. This constructs a completed tree.

It remains to verify the chronological assertion. Replay the normal procedure with this completion. An accepted start gives exactly the declared range of levels, and every accepted packet gives just the normal type-$k$ rows and values. Agreement of the current fragment and its incoming data forces agreement of **the entire plan at the instant of freezing**, by §1.3. Thus the next attempted group is the same even if its packet was rejected or incomplete. After every completed plan the selected children of both signs agree and are visited in the same preorder. Returns and commits are then determined by the earlier accepted choices. Induction over the recorded events proves both prefix assertions at once. No successful execution is required to contain a failure event or the rejected bit string.

The correspondence of normal and static stages is proved directly in §9. Each freeze of $\tau$ matches a distinct normal stage, and all its planned lists match, even for groups never tried. This proves the last inequality of (E10). The word contents of an untried group can still vary with the completion. The theorem asserts existence for each prefix separately, and gives no completion under an insertion or capacity constraint.

## 8. Detecting the first impossible bit (E11)

Guarding the completed fields gives (E10). To claim that a partial word has a continuation, also retain its unaccepted bits and test whether some choice consistent with those bits remains. Throughout this section the target language consists of normal words of **all well-formed trees** for the given $d,N$. Use the exact decoding contract proved independently in §9.

### 8.1. Shape, signs and negative magnitudes

During the first $2N$ bits require that every depth so far is nonnegative. If the current depth is $b$ with $r$ shape bits left, require $0\le b\le r$ and $r-b$ even. The parity follows automatically for this fixed total length. A completion can close the open edges and add $(r-b)/2$ leaf excursions at the root. This is a rooted ordered shape with a virtual root, so returns to zero before the end are allowed.

During the sign string, make every as yet unspecified sign forward and use magnitude one for every already required negative edge. Apply (E10a) with the root fixed to zero. This is exact. Replacing an unspecified negative change by a forward edge removes a lower requirement on the parent, and a smaller negative magnitude weakens that requirement. Once signs are fixed, use the same minimum-completion rule with the magnitudes already accepted.

A more explicit test works in the magnitude fields. Suppose the preceding header prefix is feasible. At negative edge $x$ let $A_x$ be the sum of the magnitudes of the consecutive negative strict ancestors immediately above $x$, stopping at the first forward edge. They are already known because magnitude order is preorder. Let $c_x$ be the maximum number of consecutive negative edges on a downward path starting at $x$, excluding the incoming edge of $x$. An empty path contributes zero. A negative edge out of the virtual root is impossible from the sign alone. For the other feasible components,
$$
 \boxed{1\le u_x\le d-A_x-c_x.} \tag{E11-H}
$$
Indeed the initial scale at the top of this negative chain is at most $d$, and every as yet unread negative edge below costs at least one. Conversely one can assign scale $d$ after each forward step, including at the top of each such chain. This is allowed even if the forward step has change zero. Below $x$ all negative magnitudes are still unread and can be one. The displayed inequality handles all paths through $x$, and paths avoiding $x$ still meet the preceding feasibility test. This proves sufficiency, including in a branching negative subtree.

Put $U=d-A_x-c_x$. If $U<1$ the interval is empty and must be rejected. Otherwise the quotient set is $\{0,\ldots,\lfloor U/8\rfloor\}$. After quotient $q$ the allowed three-bit remainder interval is
$$
 [\max(0,1-8q),\ \min(7,U-8q)]\cap\mathbb Z .
$$
Exclude zero magnitude even when the quotient is zero. For $d=8$ a forward edge followed by two consecutive negative edges requires the first magnitude to be at most seven. The first one in its unary quotient already makes continuation impossible. The general scan cap in §6 alone would still allow that bit.

### 8.2. Partial unary fields and starts

Given a finite set $J$ of feasible unary values, a run of $a$ ones without its zero can be completed exactly when some $q\in J$ satisfies $q\ge a$. At the terminating zero require $a\in J$. If $J$ is empty there is no continuation, even before inspecting a new bit. For a nonleaf start apply this rule to $s=h_v+1-a_v$ as $a_v$ ranges over the integers in (E10b), reversing endpoints. Leaves skip this field. Do not check membership of an unterminated run length when only the existence of a larger value is needed.

### 8.3. Suffix lengths can have gaps

Fix a group in plan order, with ordered rows $x_1,\ldots,x_m$. Write $T_i$ for nonemptiness of the integer interval (E10c), and $Z_i$ for (E10d). Let $\mathsf{Req}$ mean that this first group must provide a forward witness to the entry minimum. This is false if a negative selection already witnesses it or the stage is later. A first stage without a forward group must already have its negative witness.

The feasible set $J$ of suffix lengths is given exactly by
$$
 \begin{aligned}
 0\in J&\ \Longleftrightarrow\ \neg\mathsf{Req}\ \land\ \bigwedge_{i=1}^m Z_i,\\
 b\in J\ (1\le b\le m)&\ \Longleftrightarrow
 \left(\bigwedge_{i<r}Z_i\right)\land T_r
 \land\left(\bigwedge_{i>r}(T_i\lor Z_i)\right),\quad r=m-b+1 .
 \end{aligned}
$$
All earlier flags are implicitly zero. The first transmitted flag must actually be one. Each later flag has to leave its chosen alternative feasible. A partially read mask can be completed exactly when its already fixed choices pass these checks and each remaining position still has an allowed choice, with the leading one enforced. In particular $T_i=Z_i=\mathrm{false}$ at any position excludes the packet. Once all flags are fixed, the remaining numerical intervals belong to disjoint child subtrees.

For a gap example take $d=65535$ and three forward children of the root in order. Give the second child one negative child of magnitude $65535$. Its parent must have scale $65535$, so the second position cannot be selected at level zero. If the root declares start zero, a witness is necessary. The first or third child can provide one, and either can wait. Thus $J=\{1,3\}$. The unary prefix 11 can still be extended to 1110, but 110 terminates at an impossible length. An interval from the smallest to the largest feasible length would give a false answer.

### 8.4. Partial fixed-width values

Intersect the allowed integer interval with the field's representable range. First require $l\le u$ for the resulting interval $[l,u]$. If the already read high bits represent $z$ and $b$ bits remain, completion is equivalent to
$$
 [z2^b,(z+1)2^b-1]\cap[l,u]\ne\varnothing
 \quad\Longleftrightarrow\quad
 \left\lfloor l/2^b\right\rfloor\le z\le\left\lfloor u/2^b\right\rfloor .
$$
For integer endpoints this follows by comparing the first and last integers of the binary block. Checking nonemptiness before division matters because two reversed endpoints can have identical quotients. Use this test both for the three-bit remainder and for every selected forward value, including $b=0$.

For example, $N=1,d=1$ permits only zero and one in the 16-bit forward field. After the valid header, start and mask, an initial numerical bit 0 admits continuation. A bit 1 forces at least 32768. An ordinary fixed-width reader can report end of input in either situation. Only the first partial word has a successful extension.

### 8.5. Classification, tails and the scan bound

Let $\mathcal W_{d,N}=\{W(U): U\text{ well formed with }N\text{ edges at scale cap }d\}$. This set is finite and nonempty. Its prefix-freeness and the two directions of the exact decoding contract follow in §9 without using the bit tests. Let $\mathrm{Dec}$ denote that deterministic decoder, with $\mathrm{none}$ for failure to return success on a finite input. For a bit string $b$ the following alternatives are pairwise disjoint and exhaustive.

| Outcome | Exact condition |
|---|---|
| Success | Some $W\in\mathcal W_{d,N}$ is a prefix of $b$, including equality. Return its tree and the entire remaining tail. |
| NeedMore | $b$ is a proper prefix of some $W\in\mathcal W_{d,N}$. |
| Invalid | For every finite string $t$, $\mathrm{Dec}(bt)=\mathrm{none}$. |

Indeed a successful extension either ended its normal word at or before the end of $b$, or had to extend $b$ itself to finish that word. Both cannot occur because the normal language is prefix-free. The reverse implication from successful decoding to a normal word is necessary for the Invalid characterization.

Apply these tests after each bit, using the information already recorded and no inspection of the tail. Before success the tests in §§8.1–8.4 are necessary and sufficient for the current string to be a prefix of at least one normal word. For sufficiency complete the current field with the allowed choice, retain all corresponding temporary flag and value constraints, and use the independent choices and pending minimum of §7 to complete the tree. The normal execution agrees through the field by the frozen-plan argument. Before header completion the shape, sign and magnitude rules supply the same existence statement. Necessity follows by restricting a normal run. Between fields exhaust all deterministic operations that read no bits, including returns and successful termination, before requesting another bit. In particular, when a feasible prefix has no remaining field the decoder succeeds at once. A malformed input that ceases to be feasible is rejected at the first bit causing this change. At end of input a feasible unfinished word gives NeedMore.

If the first impossible bit is at position $i$ counted from one, the preceding $i-1$ bits extend to a normal word and are strictly shorter than it, since success would already have stopped the reader. Thus $i\le |W(U)|$ for at least one tree. At NeedMore the input is strictly shorter than a normal word, and at Success the scan stops exactly at its end. With $B_{\rm stat}$ as in §9 this proves
$$
 \boxed{B_{\rm scan}\le\max_{\substack{U\ {\rm well\ formed}\\|E(U)|=N}}
                    B_{\rm stat}(U).} \tag{E11}
$$
The scale cap $d$ is fixed throughout this maximum. The conclusion uses the first-impossible-bit rule. It does not follow from whole-field rejection alone. For $N=0$ the only normal word is empty, there is one implicit root call, and the entire input is returned without looking at its first bit. For $d=0$ every change is zero and a negative sign is already impossible.

## 9. Exact normal words and static accounting (E12)

### 9.1. From a completed tree to its ordered run

Define the encoder on a well-formed $U$ by the header in §2, the starts $\alpha_v$, the frozen lists of §1.3 and the type-$k$ selections from the completed tree. It writes all packets of a stage before any of its child words and then writes those child words in final child preorder across both signs. Denote the resulting word by $W(U)$. The decoder uses only its current data as described in §§1–2. We prove the forward and reverse contracts here without using the bitwise classification.

For a normal entry $v$, the fragment just before level $k$ is $C_U(v,k)$. At the first level there is no direct child of smaller type by the definition of $\alpha_v$. At any later stage suppose the stated identity holds. Every boundary type is at least $k$. After deleting the edges of type greater than $k$, a path starting at $v$ either stays inside the fragment or has a unique first edge of type $k$. Therefore
$$
 C_U(v,k+1)=C_U(v,k)\ \sqcup
      \bigsqcup_{\substack{x\in\partial C_U(v,k)\\j_x=k}} C_U(x,k+1).
$$
The boundary children form an antichain. Induction on subtree size gives precisely $C_U(x,k+1)$ as the return of a child of limit $k$, even when another edge of type $k$ occurs below it. Commit realizes the displayed disjoint union. This proves the stage assertion and the return formula $C_U(v,h_v+1)$. For a leaf or a zero-stage nonleaf this last set is just $\{v\}$. At the root the return is all of $V$.

Normal plans can be computed from the recovered data by §1.3. In particular the entry rank uses the actual incoming difference. Every normal packet is read unambiguously by §2.1, with its values attached to the indicated addresses, and every normal first stage selects a direct child. Each unary or fixed-width field consumes exactly its own bits. The induction just given therefore proves, for every finite tail $t$,
$$
 \mathrm{Dec}(W(U)t)=\operatorname{ok}(U,t,\mathcal N(U)).
$$
The guards of §7 also pass on these words, with $U$ itself as witness. Distinct normal words cannot stand in a prefix relation. Otherwise determinism applied to the longer word would return two different tails. Identical words give identical recovered trees by the same argument.

### 9.2. Every successful execution has a normal origin

Assume the basic or guarded decoder returns success. In particular the header specifies a complete shape, every installed scale is in $[0,d]$, every called edge has its prescribed sign, a negative edge has its header magnitude, each forward value has its announced type and all vertices have been recovered. These data give a well-formed $U$ by (E1)–(E2). Reservation alone never counts as recovery. No attempted packet is left unresolved on success.

The root returns after its last scheduled level or, for a leaf, its implicit empty interval. The clock rule therefore gives $\lambda_x=K+1$ for every vertex, including leaves. By (E5b) the actual entry of every real child $x$ was triggered by a freeze observing $p_x$ at $j_x$, whence $a_{p_x}\le j_x$. If the start of $v$ satisfies $a_v\le h_v$, its first stage began at a singleton and selected a nonempty set of direct children. Each has type $a_v$. If $a_v=h_v+1$, all direct children instead satisfy $j_x\ge h_v+1$ and the cap witnesses the minimum. This includes the leaf case. It follows in all cases that
$$
 a_v=\alpha_v.
$$
Using only the final sum of stage counts would not prove this vertexwise assertion.

For a frozen fragment in the successful run, a boundary edge that is not selected there must be called later. Its next possible selection occurs at a strictly larger observation level of the same parent by (E4)–(E5b). Its final type is therefore greater than the current level. Conversely every selected edge is called at the current level. Thus the completed tree's type-$k$ predicate selects exactly the recorded rows. The disjoint union in §9.1 now applies to the actual fragments. At each stage the computed list and its order are the static ones, so the recorded mask is exactly the canonical suffix starting at the first selected row, with the empty suffix when appropriate. The address assignments fix the complete value sequence. The header, starts and group fields all have their unique canonical encodings, and the prescribed child order fixes their concatenation.

Consequently, at fixed $d,N$ and for every $b,U,t,\rho$,
$$
 \mathrm{Dec}(b)=\operatorname{ok}(U,t,\rho)
 \quad\Longleftrightarrow\quad
 \begin{gathered}
 U\text{ is well formed for }d,N,\qquad b=W(U)t,\\
 \rho=\mathcal N(U).
 \end{gathered}
$$
Here $\rho$ records the normal successful events in the convention of §2. Temporary bit-inspection states are excluded. This reverse contract is about the stated protocol, conditional on the specified validation, all-level execution and final recovery check. It gives the language used in §8.

### 9.3. Exact counts and field length

For a successful run the interval lists of §§3.1–3.2 become
$$
 O(x)=[\alpha_x,K+1),\qquad
 I(x)=[j_x+1,K+1),\qquad
 B(x)=[\alpha_{p_x},j_x+1).
$$
The first list includes the root. The other two are for real edges. Every scheduled stage of every entry has run exactly once, including those with an empty plan. Let $G(U)$ sum the numbers of attained group indices over the static stages. Then
$$
 \boxed{ C=N+1,\qquad S=S_{\rm st}(U),\qquad
 G_{\rm ok}=G_{\rm try}=G_{\rm plan}=G(U).} \tag{E12a}
$$
The endpoint $j_x$ of the last boundary observation selects $x$ exactly once. Equivalently its selecting entry is the top of the type-below-$j_x$ component containing $p_x$, the deepest prefix of $p_x$ that is the root or has incoming type at least $j_x$. This is the static owner description. It identifies the selected stage even when a boundary row appeared earlier in another frame.

Let $A_{\rm suf}(U)$ sum the lengths from the first type-$k$ forward row to the end in each static ordered group, counting zero when there is no such row. Put $K_+=\sum_{x\in E_+}j_x$. Each nonleaf contributes one terminator plus its stage count. A group of suffix length $b$ contributes $1+2b$ before numerical values. Each forward edge contributes $16(j_x+1)$ exactly once. Negative magnitudes were transmitted only in the header. Therefore the consumed length, excluding the returned tail, is
$$
 \boxed{\begin{aligned}
 |W(U)|=B_{\rm stat}(U)={}&3N+\sum_{x\in E_-}
        \bigl(4+\lfloor|\Delta_x|/8\rfloor\bigr)\\
 &+H+S_{\rm st}(U)+G(U)+2A_{\rm suf}(U)+16(F+K_+).
 \end{aligned}} \tag{E12b}
$$
This derives the static field sum of [C, (C21)] from the ordered execution. For the empty tree both sides vanish. The equality uses no assumption about how the tree was generated.

## 10. Verification boundary and related working papers

The results concern the specified sequential relation, bounded one-way inspection and the all-well-formed language with $d,N$ fixed. The maximum matching argument, interval identities and examples are mathematical arguments. In particular the large-scale failed-start example is justified by the count on paper. The incomplete additional machine experiments on large scales, several simultaneous groups and associated boundary cases do not supply evidence for the theorems here.

The written audit covers the corrected scope of E1–E12. It does not settle a separate full audit of the earlier recursive design R1–R17, an implementation of this protocol, or a formal proof connecting its events to the existing static definitions. Obtaining a completion that also satisfies the insertion law or prescribed physical capacities is a different problem. The stronger suffix bounds for generated trees, the charge by a product of edge costs, a separate Kraft argument and the full N2 application are outside this result. No claim of Lean verification, external priority or peer review is made.

The following related working papers and design sections fix the conventions used above.

* **[N]** *Sharp logarithmic bounds for hard randomized Stacey sampling by coding obtainable trees*, §6, particularly §§6.3–6.7 on suffixes, preliminary information and traversal.
* **[C]** N2 static count design, audited version of 24 December 2026, §§1–4 and §8.1 on the static cover, stage count and field sum.
* **[V]** N2 stage view design, audited version of 24 December 2026, §§2–7 and §9.3 on information available at a freeze and the order of calls.
* **[M]** N2 mask parser design, audited version of 24 December 2026, §§2–8 on the canonical mask, alignment, numerical fields and exact local contracts.
* **[G]** *Gap compression preserves the groups of a scale tree*, audited English working paper of 24 December 2026, §§1–5 on first visits, the local compression argument and static lengths.
