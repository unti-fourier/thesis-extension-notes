# Gap compression preserves the groups of a scale tree

*Extension 1 · Obtainable tree coding · Static counts for N2 · English working paper · 24 December 2026*

**Status.** Independent written mathematical audit of the full English manuscript — **PASS** (24 December 2026). The new bounds have not been implemented or verified in Lean. The paper has not been peer reviewed. External primary sources have not been checked, and novelty and priority remain unassessed.

**Abstract.** A weighted traversal of a partially recovered tree assigns integer bucket indices to the parents of forward boundary edges. Large jumps in these indices can leave many empty buckets. We replace every positive quotient in the individual edge weights by one and keep its entire remainder. The resulting indices induce exactly the same ordered partition of the parents. This also preserves each ordered group of child addresses, its selection mask and its value fields. We charge the first internal appearance of each edge separately and sum the later appearances with integer geometric weights. For a well-formed tree with \(N\) real edges, the number \(G\) of nonempty groups is at most the number \(S_{\rm st}\) of active stages plus \(5N\). In the finer estimate, only edges of type strictly below the prescribed cap \(K\) contribute to the term added to \(S_{\rm st}\). For a tree produced by the insertion rule, the static field length satisfies \(2^{B_{\rm stat}}\le 2^{31N+2K+3}\operatorname{costProd}(u)\). The proof concerns a completed tree and finite sums. Identifying those sums with the output of a recursive encoder requires further work.

## 1. Results and conventions

### 1.1. The tree and its scales

Fix \(d\in\mathbb N\), with zero allowed. A finite ordered rooted tree \(u\) has addresses that are finite lists of natural numbers. Its virtual root is \(o=[]\). Write \(V\) for its vertex set including \(o\), \(E=V\setminus\{o\}\) for its real edges indexed by their child addresses, and \(N=|E|\). For \(x\in E\), let \(p_x\) be its parent, obtained by dropping its last index. Let \(|x|\) denote the number of indices in the address. Use \(\preceq\) for the prefix relation and \(<\) for lexicographic order, with a proper prefix first. This order is preorder on the completed tree.

A well-formed scale tree has a record \((x,\ell_x)\) for each real address, with a unique scale in \(\{0,\ldots,d\}\), and no record for the root. The vertex set is prefix closed. Child indices at each vertex form an initial segment starting at zero. A subset of recovered vertices retains its original addresses even when some siblings are absent. Distinct addresses with the same scale contribute separately to sums and products. In the finite-set representation the projection of records onto addresses is injective by uniqueness of the scale, so \(N\) also equals the number of records.

Set \(\ell_o=\Delta_o=0\) and \(\Delta_x=\ell_x-\ell_{p_x}\in\mathbb Z\) for \(x\in E\). We use
\[
 Q=2^{16}=65536,\qquad K=\lfloor\log_Q(d+1)\rfloor,\qquad
 j_x=\lfloor\log_Q(1+|\Delta_x|)\rfloor,\qquad
 L_x=12+2|\Delta_x|.
\]
Here \(K\) is the type cap, denoted by \(K_0\) in the original coding argument. The symbol \(j_x\) denotes a type. We will write \(J_x\) for the relative rank used at insertion. In particular \(j_o=0\). For all real edges,
\[
 Q^{j_x}\le 1+|\Delta_x|<Q^{j_x+1},\qquad
 j_x\le K,\qquad |\Delta_x|\le Q^{j_x+1}-2.                 \tag{1}
\]
The upper bound on the type follows from \(|\Delta_x|\le d\). The last bound uses integrality.

Let \(E_+=\{x\in E:\Delta_x\ge0\}\), \(E_-=\{x\in E:\Delta_x<0\}\) and \(F=|E_+|\). A zero change is forward. Define
\[
 E_{<K}=\{x\in E:j_x<K\},\qquad N_{<K}=|E_{<K}|.
\]
Both signs are eligible for this count. With \(b_+=\max(b,0)\), the three quantities used to pay for the variable lengths are
\[
 K_+=\sum_{x\in E_+}j_x,\qquad
 D_\downarrow=\sum_{x\in E}(j_{p_x}-j_x)_+,\qquad
 L_-=\sum_{x\in E_-}|\Delta_x|.
\]
The edge costs and their product are
\[
 c_x=|\Delta_{p_x}|+
 \begin{cases}
  1+\Delta_x & x\in E_+,\\
  2^{|\Delta_x|} & x\in E_-,
 \end{cases}
 \qquad \operatorname{costProd}(u)=\prod_{x\in E}c_x .
\]
The empty product is one.

### 1.2. Stages and boundary rows

Write \(h_o=K\) and \(h_v=j_v\) for \(v\ne o\). The start level of \(v\) is
\[
 \alpha_v=\min\bigl(\{h_v+1\}\cup\{j_x:x\in E,\ p_x=v\}\bigr).
\]
We use \(\alpha_v\) for the quantity called \(a_v\) in [Count] and `a0` in the source, reserving \(a_x\) below for a traversal weight. Define
\[
 V_k=\{v\in V:\alpha_v\le k\le h_v\},\qquad
 \sum_{\rm st} f(v,k)=\sum_{k=0}^{K}\ \sum_{v\in V_k} f(v,k),
 \qquad S_{\rm st}=\sum_{\rm st}1 .
\]
An active stage is the pair \((v,k)\) with \(v\in V_k\). This is the static predicate `Run`. A stage can be active even if no row has type \(k\). The root's upper limit \(K\) is used for stages, while its type zero is used in \(D_\downarrow\).

For \(v\in V\), let \(C(v,k)\) consist of \(v\) and its descendants reached from \(v\) along edges of type strictly less than \(k\). Its internal edges are \(I(v,k)=C(v,k)\setminus\{v\}\). The incoming edge of \(v\) is excluded. Define
\[
 \partial C(v,k)=\{x\in E:p_x\in C(v,k),\ x\notin C(v,k)\},
 \qquad \partial_+ C(v,k)=\partial C(v,k)\cap E_+ .
\]
For a child of a vertex of \(C(v,k)\), being outside the component is equivalent to \(j_x\ge k\). A boundary edge is selected at this stage precisely when \(j_x=k\). All forward boundary rows participate in forming the groups before this selection. Negative edges do not form groups.

### 1.3. First arrivals, parents and groups

At fixed \(v,k\), abbreviate \(I=I(v,k)\), \(M=Q^k\). For \(p\in C(v,k)\) put
\[
 t_x(p)=
 \begin{cases}
  1 & x\preceq p,\\
  2 & x<p,\ x\npreceq p,\\
  0 & \text{otherwise},
 \end{cases}
 \qquad s(p)=\sum_{x\in I}L_x t_x(p),\qquad
 B(p)=\left\lfloor\frac{4s(p)}{M}\right\rfloor .          \tag{2}
\]
At first arrival at \(p\) in the depth-first walk of \(C(v,k)\), each edge on the path to \(p\) has been crossed once. Every earlier edge off that path has been crossed in both directions. None of the later edges has been crossed. This proves (2) using precisely the recovered component.

Let
\[
 P_{v,k}=\{p_x:x\in\partial_+ C(v,k)\},\qquad
 \mathcal I_{v,k}=B(P_{v,k}),\qquad g_{v,k}=|\mathcal I_{v,k}|.
\]
For \(i\in\mathcal I_{v,k}\) set
\[
 R_{vki}=\{x\in\partial_+ C(v,k):B(p_x)=i\},\qquad
 R^{=}_{vki}=\{x\in R_{vki}:j_x=k\}.
\]
A group consists of child addresses. Several of these may have the same parent. Every attained index has a nonempty group and every forward boundary edge belongs to exactly one group. We always use
\[
 \sum_{\rm gr} f(v,k,i)=\sum_{\rm st}\sum_{i\in\mathcal I_{v,k}} f(v,k,i),
 \qquad G=\sum_{\rm gr}1=\sum_{\rm st}g_{v,k}.
\]
A gap in the index set contributes nothing. The same index at two different stages represents two separate terms.

### 1.4. Main statements

**Theorem 1 (ordered partition and group count).** On every well-formed tree the compressed index \(\widetilde B\) of §3 preserves equality and strict order of indices on each fixed component. In particular it gives a unique increasing bijection of the attained index sets that preserves their row sets. With the original group count,
\[
 \boxed{\displaystyle
 Q^{K+1}G+17\sum_{x\in E_{<K}}Q^{j_x+1}
 \le Q^K\bigl(QS_{\rm st}+(4Q+17)N_{<K}\bigr).}           \tag{3}
\]
Consequently
\[
 \boxed{\displaystyle
 G\le S_{\rm st}+4N_{<K}+\left\lfloor\frac{17N_{<K}}Q\right\rfloor
   \le S_{\rm st}+5N.}                                    \tag{4}
\]

**Theorem 2 (static length).** The field convention of §5 gives the exact identity (C21) on every well-formed tree. If a scale insertion sequence produces the tree by the rule of §6, then
\[
 \boxed{\displaystyle
 \begin{aligned}
 B_{\rm stat}\le{}&
 26N+4N_{<K}+\left\lfloor\frac{17N_{<K}}Q\right\rfloor+2K+3\\
 &{}+16K_++2D_\downarrow+\left\lfloor L_-/8\right\rfloor .
 \end{aligned}}                                           \tag{5}
\]
In particular,
\[
 \boxed{\displaystyle
 2^{B_{\rm stat}}\le 2^{31N+2K+3}\operatorname{costProd}(u).} \tag{6}
\]
Every obtainable tree with cell names erased has the required scale sequence. A sequence alone suffices for the upper bound. We will distinguish it from a witness using distinct cells of an externally prescribed path.

## 2. Static partitions and stage counts

We first prove the identities needed to sum the local bounds. The labels C1–C22 refer to [Count].

### 2.1. Components and the cutoff

For every natural \(k\),
\[
 \begin{aligned}
 \bigsqcup_{v\in V_k} C(v,k)
   &=\{p\in V:\alpha_p\le k,\ k\le K\},\\
 \bigsqcup_{v\in V_k} I(v,k)
   &=\{x\in E:j_x<k,\ k\le K\},\\
 \bigsqcup_{v\in V_k}\partial C(v,k)
   &=\{x\in E:\alpha_{p_x}\le k\le j_x\}.
 \end{aligned}                                            \tag{7}
\]
Here \(\bigsqcup\) denotes a disjoint union. For \(k>K\) all three unions are empty because every upper limit and every type is at most \(K\).

Let \(k\le K\). Delete the edges of type at least \(k\). Each remaining component has a unique top vertex \(v\), either the root or a vertex whose incoming edge has type at least \(k\). Thus \(k\le h_v\) and the component is \(C(v,k)\). Conversely every active entry is such a top vertex. Every component containing an edge has a direct child of its top vertex with type less than \(k\), so that top vertex is active. A singleton component contributes its vertex precisely if its start is at most \(k\). Each vertex \(p\) strictly below a component top has \(j_p<k\), hence \(\alpha_p\le j_p+1\le k\). These observations give the first equality and disjointness. Each retained edge belongs to exactly one nonsingleton component and enters a vertex other than the top. This gives the second equality. Finally, a boundary edge has type at least \(k\) and its parent must be covered by the first equality. Conversely these two conditions put the edge on the boundary of the unique active component containing the parent. Since \(k\le j_x\) implies \(k\le K\), the last equality needs no further cutoff.

In particular, for \(k\le K\) and any nonnegative integer weights \(w(x)\), the weighted C2 identity is
\[
 \sum_{v\in V_k}\sum_{x\in I(v,k)}w(x)
  =\sum_{x\in E}\mathbf 1_{\{j_x<k\}}w(x).                 \tag{8}
\]
We may choose different weights for different fixed \(k\). A real edge is internal at the levels \(j_x+1,\ldots,K\), exactly once at each. Its boundary levels are \(\alpha_{p_x},\ldots,j_x\), since \(\alpha_{p_x}\le j_x\) by the direct-child definition. The last of these levels selects it exactly once. Its entry at earlier boundary levels may differ from the entry that selects it. At level \(j_x\) the top of the component containing \(p_x\) is the deepest prefix of \(p_x\) that is the root or has incoming type at least \(j_x\). This is exactly the owner of \(x\) in [Count]. Indeed the edges below that prefix on the path to \(p_x\) have smaller type, and the component stops at that prefix on the way up. For a real edge, membership in the selected set at an active stage is therefore equivalent to using its owner at its own type. These are static multiplicities with no assumption on an execution trace.

### 2.2. Stages, leaves and start fields

Let \(s_v=h_v+1-\alpha_v\). There are precisely \(s_v\) active levels at \(v\), and \(S_{\rm st}=\sum_{v\in V}s_v\) by exchanging the two finite sums. The root contributes at most \(K+1\). If \(v\ne o\) and \(s_v>0\), the minimum defining \(\alpha_v\) is attained at a direct child \(x\) of type \(j_x=\alpha_v\le j_v\). Hence
\[
 s_v=1+j_v-j_x\le 1+\sum_{y:p_y=v}(j_v-j_y)_+ .
\]
The inequality also holds for \(s_v=0\). The child sums over \(v\ne o\) add to \(D_\downarrow\), because omitted edges from the root give \((j_o-j_y)_+=0\). Therefore
\[
 S_{\rm st}\le K+1+N+D_\downarrow.                         \tag{C7}
\]
Write \(H_{\rm nl}\) for the number of vertices with children, including the root if applicable. A leaf has \(s_v=0\) and no start field. A nonleaf has the unary start field \(1^{s_v}0\), of length \(s_v+1\). Their total length is \(H_{\rm nl}+S_{\rm st}\), with \(H_{\rm nl}\le N+1\). For example, in the chain of scales \(0,Q-1\) with \(d=Q-1\), the first real vertex has incoming type zero and its only child has type one. That vertex has no active level but still has the one-bit start field \(0\). The edge to its child lies on its boundary at level one in the local definition, yet only the root has an active level one containing that boundary edge.

### 2.3. Forward rows at a level

The last partition of (7) and the partition by the attained indices give, for every \(k\) and every \(f:E\to\mathbb N\),
\[
 \sum_{v\in V_k}\sum_{i\in\mathcal I_{v,k}}\sum_{x\in R_{vki}} f(x)
 =\sum_{x\in E_+}\mathbf 1_{\{\alpha_{p_x}\le k\le j_x\}}f(x).
                                                               \tag{9}
\]
This is `forward_rows_at` with the address weight restricted to real edges. For the source declaration a weight may be extended by zero off \(E\). Summing (9) with \(f=1\) gives \(\sum_{\rm gr}|R_{vki}|=\sum_{x\in E_+}(j_x+1-\alpha_{p_x})\le F+K_+\), as in C9. Restricting to type \(k\) instead gives
\[
 \sum_{\rm gr}|R^{=}_{vki}|=F,\qquad
 \sum_{\rm gr}16(k+1)|R^{=}_{vki}|=16(F+K_+).              \tag{10}
\]
Indeed each forward edge enters the restricted sum at its unique last boundary level, with weight one or \(16(j_x+1)\), respectively. These are C10 and C11. The total number of boundary appearances can be much larger than the number of selections.

## 3. Compressing the gaps at a fixed stage

### 3.1. Monotone visit counts

Fix \(v\in V\) and \(k\in\mathbb N\). We use this section locally, before restricting any sum to active stages. For \(p,q\in C(v,k)\) with \(p\le q\) in address order,
\[
                0\le t_x(p)\le t_x(q)\le2\qquad(x\in I).   \tag{11}
\]
The descendants of \(x\), including \(x\), form an interval in lexicographic order. In fact a list larger than \(x\) that first differs at an index of \(x\) by taking a larger index is larger than every extension of \(x\). A proper prefix of \(x\) precedes \(x\). Thus the visit count is zero before that interval, one on it and two after it. Restricting to a subset of original addresses preserves this monotonicity. The order in (11) is the order of the parents in the traversal. The eventual order of rows inside a group has a different definition.

### 3.2. The common remainder term

Separate the internal edges as
\[
 H=\{x\in I:j_x+1=k\},\qquad J=\{x\in I:j_x+1<k\}.
\]
These sets partition \(I\), by the strict type cutoff. Put \(a_x=4L_x\) and take Euclidean quotients and remainders
\[
 a_x=M d_x+r_x,\qquad 0\le r_x<M,\qquad
 e_x=\mathbf 1_{\{d_x>0\}},\qquad b_x=M e_x+r_x.
\]
The local quotient \(d_x\) is unrelated to the ambient scale cap \(d\). From (1),
\[
 L_x\le 2Q^{j_x+1}+8,\qquad a_x\le8Q^{j_x+1}+32 .
\]
For \(x\in J\) this is strictly less than \(Q^{j_x+2}\le M\), as \(Q=65536\). Thus \(d_x=e_x=0\) and \(b_x=r_x=a_x\) on \(J\). On \(H\) we only need \(0\le b_x<2M\). An edge of \(H\) can also have zero quotient.

Define
\[
 \begin{aligned}
 D(p)&=\sum_{x\in I}d_x t_x(p),&
 D'(p)&=\sum_{x\in I}e_x t_x(p),\\
 T(p)&=\left\lfloor\frac{\sum_{x\in I}r_x t_x(p)}{M}\right\rfloor,&
 \widetilde B(p)&=\left\lfloor\frac{\sum_{x\in I}b_x t_x(p)}{M}\right\rfloor .
 \end{aligned}
\]
Extracting the integer parts from the two floors gives
\[
                B(p)=D(p)+T(p),\qquad
                \widetilde B(p)=D'(p)+T(p).               \tag{12}
\]
In particular a carry across several remainders contributes to both indices in exactly the same way.

### 3.3. Exact preservation of the ordered partition

Let \(p\le q\). By (11) all three functions \(D,D',T\) are nondecreasing. The sum \(\sum_x d_x(t_x(q)-t_x(p))\) is zero precisely when the visit count is unchanged at every \(x\) with \(d_x>0\). The same condition characterizes equality of \(D'(p)\) and \(D'(q)\), since the positive supports of the two coefficient arrays agree. Thus
\[
 \begin{aligned}
 B(p)=B(q)
 &\ \Longleftrightarrow\ D(p)=D(q)\ \text{and}\ T(p)=T(q)\\
 &\ \Longleftrightarrow\ D'(p)=D'(q)\ \text{and}\ T(p)=T(q)\\
 &\ \Longleftrightarrow\ \widetilde B(p)=\widetilde B(q).
 \end{aligned}                                            \tag{13}
\]
Monotonicity gives equivalence of strict increases as well. Interchanging \(p\) and \(q\) when necessary proves both comparisons for arbitrary pairs. In particular,
\[
 \psi_{v,k}:\mathcal I_{v,k}\longrightarrow\widetilde B(P_{v,k}),
       \qquad B(p)\longmapsto\widetilde B(p)\quad(p\in P_{v,k})
\]
is well defined, injective, onto and strictly increasing. Its prescribed value on every attained index gives uniqueness. For each \(i\in\mathcal I_{v,k}\), a forward boundary row \(x\) has \(B(p_x)=i\) if and only if \(\widetilde B(p_x)=\psi_{v,k}(i)\). The row sets and their type-\(k\) subsets therefore agree under this bijection. The ordering rule in §5 uses only the tree and the rows, so the ordered lists, suffixes, flags and values also agree. Ordering groups by increasing attained index is preserved.

Compression need not preserve the labels themselves or fill every gap. We use it to estimate the cardinality of the image. No change of the tree, the walk used for geometric comparisons, the stage boundaries or the transmitted fields is required. The comparison holds for the same completed tree at a fixed entry and level. Inserting an edge can change the traversal and the partition.

### 3.4. The local bound

By \(t_x(p)\le2\), every compressed index is in the integer interval from zero to \(\lfloor 2\sum_{x\in I}b_x/M\rfloor\). Equation (13) identifies the sizes of the two images. Counting the integers in that interval and then multiplying by \(M>0\) gives
\[
 \boxed{\displaystyle
 M g_{v,k}\le M+2\sum_{x\in I} b_x
       \le M(1+4|H|)+8\sum_{x\in J}L_x .}                 \tag{14}
\]
The last step uses \(b_x<2M\) on \(H\) and \(b_x=4L_x\) on \(J\). The factor two is inside the floor in the preceding range estimate.

If \(P_{v,k}\) is empty, both images are empty and \(g_{v,k}=0\). If \(k=0\), then \(M=1\), \(C(v,0)=\{v\}\) and \(I=H=J=\varnothing\). The only possible parent index is zero, so there is at most one group. In the empty tree the root is a leaf and there are no active stages. These cases require no maximum over an empty set.

## 4. Summing the compressed bound

### 4.1. First and later internal appearances

For natural \(K,j\), write
\[
 U(K,j)=\sum_{\substack{0\le k\le K\\j<k}}Q^{K-k}.
\]
If \(j\ge K\) this sum is zero. For \(j\le K\) it has the terms \(Q^i\) for \(0\le i<K-j\), each once. Multiplying by \(Q-1\) telescopes the differences \(Q^{i+1}-Q^i\), which yields
\[
 (Q-1)U(K,j)+1=Q^{(K-j)_+},\qquad
 Q^j\bigl((Q-1)U(K,j)+1\bigr)=Q^K\quad(j\le K).             \tag{15}
\]
The first identity includes \(j>K\) with natural subtraction. The second needs its stated side condition.

Write \(H(v,k),J(v,k)\) for the two sets in §3. Applying (8) at a fixed \(k\le K\) with weight \(\mathbf 1_{\{j_x+1=k\}}\) counts the first internal appearances. Each \(x\) has exactly one such level if \(j_x<K\), and none if \(j_x=K\). Thus
\[
 \sum_{\rm st}|H(v,k)|=N_{<K}.
\]
For the later appearances, apply (8) with weight \(L_x\mathbf 1_{\{j_x+1<k\}}\), multiply by \(Q^{K-k}\), and interchange the finite sums. This gives
\[
 \sum_{\rm st}Q^{K-k}\sum_{x\in J(v,k)}L_x
   =\sum_{x\in E} L_x\sum_{\substack{0\le k\le K\\j_x+1<k}}Q^{K-k}
   =\sum_{x\in E}L_x U(K,j_x+1).
\]
Since \(Q^{K-k}M=Q^K\) for all levels in the sum, multiplying (14) by \(Q^{K-k}\) gives
\[
 Q^K G\le Q^K(S_{\rm st}+4N_{<K})
                +8\sum_{x\in E}L_x U(K,j_x+1).             \tag{16}
\]
The shift by one in the last sum is essential. The potentially large contribution at the first internal level is already covered by \(4N_{<K}\).

### 4.2. A positive term for each edge below the cap

For \(j=j_x\), the estimate `walk_factor_le17` follows from
\[
 8L_x\le16Q^{j+1}+64\le (16Q+64)Q^j\le17(Q-1)Q^j.         \tag{17}
\]
The last comparison has slack \(Q-81\) in the coefficient of \(Q^j\). If \(j<K\), multiply (17) by \(Q U(K,j+1)\) and add \(17Q^{j+1}\). The second identity of (15) with index \(j+1\le K\) gives
\[
 \begin{aligned}
 8Q L_x U(K,j+1)+17Q^{j+1}
 &\le 17Q^{j+1}\bigl((Q-1)U(K,j+1)+1\bigr)\\
 &=17Q^K .
 \end{aligned}                                            \tag{18}
\]
For \(K\ge1\) and \(j=K-1\) the shifted sum is empty and (18) is an equality. For \(j=K\) the shifted sum is also empty, but that edge contributes to neither side of the sum of (18). Extending its positive term to type \(K\) would be erroneous. For \(K=0\) the index set \(E_{<K}\) is empty.

Multiply (16) by \(Q\), add \(17\sum_{x\in E_{<K}}Q^{j_x+1}\) to both sides and apply the sum of (18). The right side is at most
\[
 Q^{K+1}(S_{\rm st}+4N_{<K})+17Q^K N_{<K}.
\]
This proves (3). Dropping the nonnegative term on the left and dividing by \(Q^K>0\) gives
\[
 QG\le Q(S_{\rm st}+4N_{<K})+17N_{<K}.
\]
Taking the floor after division by \(Q\) proves the first part of (4), since \(G,S_{\rm st},N_{<K}\) are integers. The second follows from \(17\le Q\) and \(N_{<K}\le N\). This proves Theorem 1.

### 4.3. Reusing the existing integer sum for (4)

There is a shorter route if the only goal is the bound with a floor. Shifting each level in the finite sum for \(Q U(K,j+1)\) down by one covers the terms of \(U(K,j)\) with \(j<k<K\). The remaining term is \(Q^0\) exactly when \(j<K\). Thus
\[
 Q U(K,j+1)+\mathbf 1_{\{j<K\}}=U(K,j).
\]
The existing `walkSum_scaled` gives
\[
 \sum_{x\in E}8L_x U(K,j_x)+17\sum_{x\in E}Q^{j_x}
 \le 17Q^K N .
\]
It follows directly by multiplying (17) by \(U(K,j_x)\), adding \(17Q^{j_x}\), using (15) at \(j_x\) and summing. Each edge with \(j_x=K\) uses exactly \(17Q^K\) on the left. Cancel those terms against the corresponding part of the right side. For the remaining edges the reindexing above implies \(Q U(K,j_x+1)\le U(K,j_x)\). Keeping only the shifted traversal terms now gives
\[
 8Q\sum_{x\in E} L_x U(K,j_x+1)\le17Q^K N_{<K}.
\]
This suffices in (16) for (4). The stronger positive term in (3) was proved separately by (18). In particular, the shorter argument does not justify replacing \(8L_x+17Q^{j_x}\) by the generally larger \(17Q^{j_x+1}\) on the left of an upper bound.

## 5. The exact static field length

### 5.1. Row order, suffixes and masks

The relative rank of a vertex is
\[
 J_x=12|x|+2\ell_x-|\Delta_x|,\qquad J_o=0 .
\]
The actual insertion rank adds the common term \(d\). Within \(R_{vki}\), sort by increasing rank of the parent. For distinct parents of equal rank use reverse preorder of those parents. For a common parent use increasing child index. These comparisons order the finite set without repetition. Let \(O_{vki}\) be the resulting list.

Drop the initial run of rows with type different from \(k\). The remaining list \(T_{vki}\) is the suffix from the first type-\(k\) row through the end. It is empty if there is no such row. Define
\[
 A_{\rm suf}=\sum_{\rm gr}|T_{vki}|.
\]
For each position in the suffix write a flag equal to one when \(j_x=k\) and zero otherwise. The first flag of a nonempty suffix is one. The omitted prefix has no type-\(k\) row, so the rows flagged one are exactly \(R^{=}_{vki}\), in the order inherited from \(O_{vki}\). This argument uses only the list of the completed tree.

The bijection of §3.3 preserves the row set and the comparison of every pair in it. Hence it preserves \(O_{vki}\), the suffix and the entire ordered sequence of flag and value fields after reindexing. In particular the compression does not select rows on the decoder's behalf. A group with no type-\(k\) row is still a group.

### 5.2. Summing the fields

Take \(d,N\) as known. Define \(B_{\rm stat}\) by adding the lengths in the following table, with each listed index used once. We count each start field by its vertex and each group field by its active stage and attained index.

| Field | Index | Length in bits |
|---|---|---:|
| Shape, descent and return | Real edge | \(2\) |
| Sign of the change | Real edge | \(1\) |
| Magnitude of a negative change | \(x\in E_-\) | \(1+\lfloor\lvert\Delta_x\rvert/8\rfloor+3\) |
| Start level | Nonleaf \(v\) | \(s_v+1\) |
| Suffix length and mask | Group with suffix length \(a\) | \((a+1)+a\) |
| Forward change | Each flag equal to one at level \(k\) | \(16(k+1)\) |

For a negative magnitude \(w\) the quotient \(\lfloor w/8\rfloor\) is unary and the remainder uses three bits. The magnitude is counted once in the preliminary information even if its edge appears on several boundaries. Each nonempty group contributes a unary suffix length, then the full mask, then the changes of the rows flagged one, in group order. Group indices have no transmitted field. An empty suffix in an attained group costs one bit. A missing group costs zero. For a selected forward edge, (1) gives \(0\le\Delta_x\le Q^{k+1}-2<2^{16(k+1)}\), so the stated width includes a possible zero.

The first two fields give \(3N\). Keep the negative magnitudes as a sum of individual lengths. The start sum is the identity of §2.2. The group length and mask fields give \(G+2A_{\rm suf}\). By (10) the forward fields give \(16(F+K_+)\). Thus, on every well-formed tree, the exact identity of [Count] remains
\[
 \boxed{\displaystyle
 \begin{aligned}
 B_{\rm stat}={}&3N+
   \sum_{x\in E_-}\left(4+\left\lfloor\frac{|\Delta_x|}{8}\right\rfloor\right)\\
 &{}+H_{\rm nl}+S_{\rm st}+G+2A_{\rm suf}+16(F+K_+).
 \end{aligned}}                                           \tag{C21}
\]
On the empty tree all six fields have total length zero. Equation (C21) retains the separate floors and every group contribution. It is independent of the improved estimate for \(G\).

## 6. What generation adds to the suffix estimate

### 6.1. Insertion witnesses

Start with the virtual root alone. At each insertion of a scale \(l\in\{0,\ldots,d\}\), choose the first vertex in the current preorder maximizing
\[
 J_p-\mathcal P(\ell_p-l),\qquad
 \mathcal P(g)=
 \begin{cases}
 0&g\le0,\\
 2^{g+1}&g>0.
 \end{cases}
\]
Append the new vertex as the last child of the chosen parent. This preserves all old addresses, their relative order, scales, incoming changes and ranks. It also preserves well-formedness, since a new last child has an unused next index, all its proper prefixes are already present and each new record has exactly one scale. Induction over the list proves well-formedness of every resulting tree.

A generation witness here is a list of scales that gives the completed tree by this rule. In the version with a prescribed path \(P\), each scale has a finite supply of cells. Membership in `scalesAt P N` requires \(N\le d\) and a list of \(N\) distinct cells whose scale list generates \(u\), as expressed by `scales_iff_order`. Projecting a cell to its scale supplies the witness needed here. Repeated scales are permitted when the corresponding cells are distinct. Neither the count of witnesses nor the names of the cells enter \(B_{\rm stat}\).

### 6.2. The order inside one group

We give the geometric and insertion arguments to specify exactly where generation is used. For \(p,q\in C(v,k)\) put
\[
 \operatorname{gap}(p,q)
    =12\bigl\lvert |p|-|q|\bigr\rvert+2|\ell_p-\ell_q|.
\]
For \(p\le q\) in preorder we have
\[
                \operatorname{gap}(p,q)\le s(q)-s(p).      \tag{19}
\]
To prove this, set \(I_x(p)=\mathbf 1_{\{x\preceq p\}}\) for \(x\in I\). Exactly the edges between \(v\) and \(p\) contribute, so
\[
 \sum_{x\in I} I_x(p)=|p|-|v|,\qquad
 \sum_{x\in I} \Delta_x I_x(p)=\ell_p-\ell_v .
\]
The latter sum telescopes along the path. By (11) the counts move only forward through \(0,1,2\). The indicator \(I_x\) equals one precisely at count one. Hence
\[
 |I_x(q)-I_x(p)|\le t_x(q)-t_x(p).
\]
Subtract the two path identities at \(p\) from those at \(q\), take absolute values and use the triangle inequality. Each edge contributes at most \((12+2|\Delta_x|)(t_x(q)-t_x(p))\), proving (19).

If \(p,q\) have the same original index in (2), both \(4s(p)\) and \(4s(q)\) are in the same interval of length \(Q^k\), with the right endpoint excluded. Equation (19) gives
\[
 4\operatorname{gap}(p,q)<Q^k,\qquad
 8|\ell_p-\ell_q|<Q^k .                                   \tag{20}
\]
This uses the original traversal lengths. Equation (13) allows the same conclusion for parents grouped by the compressed index. The first inequality of (20) has the correct strict meaning even for \(k=0\), when natural division of \(Q^k\) by four would give zero.

Consider a forward boundary row \(x\) with \(p=p_x\), and any parent \(q\) in its group. Since \(j_x\ge k\), we have \(\Delta_x\ge Q^k-1\). The nonnegative integer \(\operatorname{gap}(p,q)\) is at most \(Q^k-1\) by (20). Therefore \(\ell_q\le\ell_p+\Delta_x=\ell_x\), and
\[
 \begin{aligned}
 J_q&\le12|p|+2\ell_p+\operatorname{gap}(p,q),\\
 J_x&=12|p|+2\ell_p+12+\Delta_x\ge J_q+12 .
 \end{aligned}                                            \tag{21}
\]
This includes a zero change.

Fix a single generation witness. Suppose that rows \(x,y\) of this group were inserted in that order, with parents \(p,q\), respectively. When \(y\) is inserted, \(p\) is present and \(q\) is its chosen parent. Applying the preceding comparison to \(y\) gives \(\ell_p\le\ell_y\). Also \(\ell_q\le\ell_y\) by forwardness. Both parents are unpenalized. Thus \(J_p\le J_q\). If their ranks agree and they differ, \(q\) must precede \(p\) in preorder, by the tie rule. For \(p=q\), the last-child rule puts \(x\) before \(y\). In every case their insertion order agrees with the ordering in §5.1. If \(\ell_x\le\ell_y\), then \(x\) is itself an unpenalized candidate at that insertion, and (21) gives \(J_x\ge J_q+12\), a contradiction.

Consequently the ordered rows of a fixed group agree with the witness restricted to that group, and their child scales strictly decrease. The comparison requires both parents to be present when \(y\) is inserted. It does not require \(q\) to have been present when \(x\) was inserted. The proof imposes no constancy of past group indices, and makes no assertion that the concatenation of the different groups is the insertion history.

### 6.3. Two possible types in a suffix

Take the first row \(e\) of a nonempty suffix. It has \(j_e=k\) and \(\Delta_e\le Q^{k+1}-2\). For a later row \(x\), strict decrease and (20) give
\[
 \begin{aligned}
 1+\Delta_x
 &=1+\ell_x-\ell_{p_x}\\
 &< 1+\Delta_e+\ell_{p_e}-\ell_{p_x}\\
 &\le 1+\Delta_e+|\ell_{p_e}-\ell_{p_x}|.
 \end{aligned}
\]
It follows that \(8(1+\Delta_x)<8Q^{k+1}+Q^k<8Q^{k+2}\). The boundary condition gives \(j_x\ge k\), so the entire suffix satisfies
\[
             x\in T_{vki}\ \Longrightarrow\
                     j_x=k\ \text{or}\ j_x=k+1.            \tag{C17}
\]
Only the first type carries a one flag. For example, the flag-zero case cannot arise at \(k=0\) on a generated tree. The parents would all be \(v\) and a later larger change would contradict strict decrease. The length estimate below only needs the two alternatives in (C17).

### 6.4. Two routes to the bound on the mask length

Let \(\operatorname{occ}(x)\) count memberships of \(x\) in the suffix lists over all active groups. These lists have no repeated addresses, so summing the memberships over \(E\) gives \(A_{\rm suf}\). Each forward edge occurs exactly once as a row flagged one. Its type agrees with its unique stage of selection, and the omitted prefix has no row of that type. Any additional occurrence of an edge \(x\) must have \(k+1=j_x\) by (C17). There is at most one such natural level. At that level (7) gives at most one active entry, and the group partition and the absence of repeated rows give at most one occurrence there. Negative edges have no occurrence. Summing proves
\[
 1\le\operatorname{occ}(x)\le2\quad(x\in E_+),\qquad
 F\le A_{\rm suf}\le2F\le2N .                              \tag{C18}
\]

For a direct route to the length bound, one can avoid defining an occurrence function for individual edges. At level \(k\), the suffix length of a group equals its number of ones plus its number of zeros. The first number is \(|R^{=}_{vki}|\). By (C17) the second number is at most the number of rows of type \(k+1\) in the **whole** group. Use (10) for the former and apply (9) with \(f_k(x)=\mathbf 1_{\{j_x=k+1\}}\) for the latter. This gives
\[
 \begin{aligned}
 A_{\rm suf}
 &\le F+\sum_{k=0}^{K}\sum_{x\in E_+}
       \mathbf 1_{\{\alpha_{p_x}\le k\le j_x\}}
       \mathbf 1_{\{j_x=k+1\}}\\
 &= F+\bigl|\{x\in E_+:j_x>0,\ \alpha_{p_x}<j_x\}\bigr|
 \le2F .
 \end{aligned}                                            \tag{22}
\]
Indeed, when \(j_x>0\) the only candidate is \(k=j_x-1\), which lies within the cap and is admissible exactly when \(\alpha_{p_x}<j_x\). At \(j_x=0\) there is no candidate. The cardinality in (22) is an upper bound on the additional flags. For example, use \(d=Q^2-1\) and insert \(Q^2-1,0\). The penalty \(2^{Q^2}\) of the first vertex at the second insertion exceeds its relative rank \(Q^2+11\), so both are root children. The edge of type two lies before the selected edge at level zero. At level one it is alone in an attained group with empty suffix. It contributes to the cardinality in (22), but carries no zero flag. At level two it is selected. Both routes above dispense with the sharper estimate of [Count, C20] for the first two forward insertions.

## 7. The improved static charge

For the negative magnitudes,
\[
 \sum_{x\in E_-}\left\lfloor\frac{|\Delta_x|}{8}\right\rfloor
 \le \left\lfloor\frac{L_-}{8}\right\rfloor .
\]
Indeed, eight times the integer sum on the left is at most \(L_-\). Equality can fail. Inserting \(40,36,32\) gives two decreases of four, since the first descending step has relative score \(52-32=20>0\), and at the next step the latest vertex scores \(92-32=60\) while the earlier one scores \(52-512<0\). The two separate floors are zero and the floor of the total divided by eight is one.

Assume a generation witness for the rest of this proof. From (C18) or (22),
\[
           4(N-F)+2A_{\rm suf}\le 4(N-F)+4F=4N .
\]
This combines the constant parts of the negative fields and the suffix costs. Substitution in (C21), using \(H_{\rm nl}\le N+1\), \(F\le N\) and (4), gives
\[
 \begin{aligned}
 B_{\rm stat}
 &\le 3N+4N+(N+1)+2S_{\rm st}
       +4N_{<K}+\left\lfloor\frac{17N_{<K}}Q\right\rfloor
       +16N+16K_++\left\lfloor L_-/8\right\rfloor\\
 &=24N+1+2S_{\rm st}
       +4N_{<K}+\left\lfloor\frac{17N_{<K}}Q\right\rfloor
       +16K_++\left\lfloor L_-/8\right\rfloor .
 \end{aligned}
\]
Now \(2S_{\rm st}\le 2K+2+2N+2D_\downarrow\) by (C7), giving (5). Since \(4N_{<K}+\lfloor17N_{<K}/Q\rfloor\le5N\), we obtain the improved version of C22,
\[
 B_{\rm stat}\le31N+2K+3+\mathcal L,\qquad
 \mathcal L=16K_++2D_\downarrow+\lfloor L_-/8\rfloor .     \tag{23}
\]
For comparison, the uncompressed range in (2) gives \(Q^k g_{v,k}\le Q^k+8\sum_{x\in I(v,k)}L_x\). Multiplying by \(Q^{K-k}\) at active stages and applying (8) to all internal edges gives \(Q^K G\le Q^K S_{\rm st}+\sum_{x\in E}8L_x U(K,j_x)\). The estimate in §4.3 then gives the earlier bound \(G\le S_{\rm st}+17N\). Its use in the same length calculation gives \(26N+17N=43N\) in place of \(31N\).

For completeness, the integer estimate `L1_charge` used here is \(2^{\mathcal L}\le\operatorname{costProd}(u)\). We verify it directly in the present notation. Put \(m=j_{p_x}\), \(j=j_x\) and \(w=|\Delta_x|\). For either sign,
\(c_x\ge 1+|\Delta_{p_x}|\ge Q^m\).
For a forward edge \(c_x\ge1+w\ge Q^j\) as well. Hence
\[
 c_x\ge 2^{16\max(m,j)}\ge 2^{16j+2(m-j)_+}\qquad(x\in E_+).
\]
For a negative edge \(c_x\ge2^w\) in addition to \(c_x\ge2^{16m}\). Since \(c_x\ge1\),
\[
 c_x^8\ge c_x^2\ge2^{16m+w}\ge2^{16(m-j)_++w}\qquad(x\in E_-).
\]
Raising the forward bounds to the eighth power and multiplying all bounds yields
\[
 \operatorname{costProd}(u)^8\ge
  2^{128K_++16D_\downarrow+L_-}\ge (2^{\mathcal L})^8 .
\]
Monotonicity of the eighth power on nonnegative integers gives the estimate. This arithmetic uses no generation witness. Well-formedness identifies the address sums and product used here with the record expressions in [Count, §8.3]. Finally
\[
 2^{B_{\rm stat}}\le 2^{31N+2K+3}\,2^{\mathcal L}
                  \le 2^{31N+2K+3}\operatorname{costProd}(u),
\]
which proves Theorem 2. The same argument retains the finer overhead in (5) if desired.

## 8. Counterexamples and boundary checks

The examples in §§8.1–8.4 test the group calculation at a fixed stage. Well-formed trees suffice for that purpose. We use zero-based child indices and specify scales on the original addresses. No physical path capacity is asserted for an arbitrary table of addresses.

### 8.1. A positive quotient may be large

Take \(K=1\), \(j=0\) and a change \(Q-2=65534\). Then \(L=131080\) and \(U(1,0)=1\). Thus
\[
               8L U(1,0)=1048640>1048576=16Q .
\]
This refutes the old proposed estimate of \(16Q^K\) for each individual uncompressed edge term. The global inequality \(G\le S_{\rm st}+16N\) follows from (4), so it is important to specify which bound the example tests.

For an explicit realization of the gap take \(d=3Q-1\), with root children \([0]\), \([1]\) at scales \(3Q-1,Q-2\) and the child \([1,0]\) at scale \(2Q-3\). At the root's level one, \([1]\) is the sole internal edge. Both \([0]\) and \([1,0]\) have type one and are forward. Their parents are \(o,[1]\). The traversal weight of \([1]\) is
\[
               4L=524320=8Q+32,\qquad b=Q+32.
\]
The parent labels \(\{0,8\}\) become \(\{0,1\}\). The same two singleton groups remain. The scales in the displayed order also give an insertion witness. At the second insertion the first child loses to the root because its penalty is \(2^{2Q+2}\). At the last insertion its penalty is \(2^{Q+3}\), while \([1]\) has positive unpenalized rank \(Q+10\) and beats the root.

### 8.2. Clipping at the modulus loses a group

Let \(d=90104\). Use the following scales at the root's level one, where \(M=65536\).

| Address | Scale | Role at this stage |
|---|---:|---|
| \([0]\) | 24569 | Internal |
| \([0,0]\) | 24569 | Internal, change zero |
| \([0,1]\) | 90104 | Forward boundary |
| \([0,0,0]\) | 90104 | Forward boundary |

Both boundary changes are \(65535\). The two internal weights, in path order, are
\[
 a_1=196600=3M-8,\qquad a_2=48 .
\]
The two parents are reached after one and two path edges, respectively. Using \(b_1=2M-8\), \(b_2=48\) retains the carry caused by the second edge.

| Weights used | Index at \([0]\) | Index at \([0,0]\) |
|---|---:|---:|
| Original \(a_x\) | 2 | 3 |
| Quotient reduced to zero or one, remainder retained | 1 | 2 |
| \(\min(a_x,M)\) | 1 | 1 |

Indeed the clipped numerators are \(M,M+48\), which yield the same floor. Thus clipping can merge two groups that the quotient reduction with the full remainder keeps separate.

### 8.3. Doubling after taking the floor fails

Let \(d=Q-1\). Give \([0],[1],[2],[1,0]\) the respective scales \(4090,0,Q-1,Q-1\). At root level one the internal edges are \([0],[1]\) and the forward boundary rows are \([2],[1,0]\). The weights are \(32768,48\), unchanged by compression. The first parent is the root, with index zero. To reach the second parent \([1]\), the walk crosses \([0]\) twice and \([1]\) once. Its numerator is \(2\cdot32768+48=65584\), giving index one. Hence \(g_{o,1}=2\), whereas
\[
             1+2\left\lfloor\frac{32768+48}{65536}\right\rfloor=1 .
\]
Putting the two inside the floor as in §3.4 avoids this loss.

### 8.4. Separate floors on the later edges fail

Use a chain of \(m=8192\) internal edges, each of change \(Q-2\), starting at the root and ending at \(p\) of scale \(m(Q-2)\). Give the root a second child of scale \(Q^2-1\) and give \(p\) a child of scale \(m(Q-2)+Q^2-1\). Take this largest scale as \(d\). Since \(Q^2\le d+1<Q^3\), we have \(K=2\). At root level two the two extra edges are forward boundary rows of type two. Every chain edge has type zero and belongs to \(J\). Set \(M=Q^2\). Their common weight \(a=b=524320\) satisfies
\[
 2a=1048640<M=4294967296,\qquad
 ma=4295229440=M+262144 .
\]
The root and \(p\) have indices zero and one. Each term \(\lfloor 2a/M\rfloor\) vanishes. A proposed upper bound \(1+\sum_{x\in J}\lfloor 2a_x/M\rfloor\) would therefore give only one group. The path to \(p\) already crosses the threshold with just one visit to each edge. This is the reason for summing the contributions before applying a floor.

### 8.5. Well-formedness alone cannot justify the length bound

For \(N\ge2\), let \(K=N-1\) and \(d=Q^K-1\). Give the root \(N\) children and no other descendants. In child order the scales are \(Q^i-1\) for \(i=0,\ldots,K\). They have the respective types \(i\) and all changes are forward. This tree is well formed. In any witness for a star the root children must be inserted in their final child order. The first scale zero creates a vertex of relative rank 12. When the next scale \(Q-1\) is inserted, that vertex is unpenalized and beats the root of rank zero. Thus the required star cannot be generated.

The root starts at zero and has \(N\) active levels. The leaves contribute none. At level \(k\) the boundary rows have types \(k,\ldots,K\), all in one group with parent \(o\). Child order puts the selected row first, so the entire group is its suffix. Summing gives
\[
 \begin{gathered}
 S_{\rm st}=G=N,\quad F=N,\quad H_{\rm nl}=1,\quad
 A_{\rm suf}=\sum_{k=0}^{K}(N-k)=N(N+1)/2,\\
 K_+=N(N-1)/2,\qquad D_\downarrow=L_-=0 .
 \end{gathered}
\]
By (C21),
\[
 B_{\rm stat}=3N+1+2N+N(N+1)+16(N+K_+)
              =N^2+22N+1+16K_+ .
\]
The two proposed upper bounds after removing the generation hypothesis would be \(33N+1+16K_+\) from (23) and \(45N+1+16K_+\) from the earlier C22. Subtracting them from the actual static count gives \(N(N-11)\) and \(N(N-23)\), respectively.

| \(N\) | \(B_{\rm stat}\) | Earlier expression with \(43N\) | New expression with \(31N\) |
|---:|---:|---:|---:|
| 12 | 1465 | 1597 | 1453 |
| 24 | 5521 | 5497 | 5209 |

In particular \(1465>1453\) and \(5521>5497>5209\). Each cost is exactly \(Q^i\), since the parent is the root. Hence \(\operatorname{costProd}(u)=2^{16K_+}=2^{\mathcal L}\). The same excess disproves the unrestricted version of (6). The payment inequality `L1_charge` holds here with equality. The excess comes from the suffixes, while Theorem 1 and (C21) continue to hold.

## 9. Evidence, source correspondence and limits

### 9.1. Finite checks

The earlier independent mathematical audit reported 20,693 well-formed trees, 89,253 active stages and 55,000 attained groups. It recorded gaps at 4,132 stages and changes in the compressed indices at 4,128 stages. The correct compression preserved the partition throughout. The audit also reported 150,624 monotone comparisons at small denominators. The equivalence in (13) and the summations in §4 establish the general results.

A separate check for this draft used \(d=Q^2-1\) and all ordered shapes with zero through four real vertices. Each real scale was chosen independently from
\[
              0,\ 4090,\ 24569,\ Q-2,\ Q-1,\ Q^2-1.
\]
The numbers of shapes were \(1,1,2,5,14\), giving 19,303 scale trees. A second sample used the 11,111 insertion lists of length zero through four over
\[
           0,\ 4,\ 4090,\ 24569,\ Q-2,\ Q-1,\ 90104,\ 2Q-3,\ 3Q-1,\ Q^2-1 .
\]
In the second sample the author counted distinct insertion lists separately even if they produced the same tree. For each active stage a depth-first walk of the recovered component supplied original arrival times. A separate sum from prefix and order comparisons supplied the visit counts used for the compressed labels. The check compared equality and strict order for all pairs of forward parents. It also checked the internal and boundary partitions at each level, the local and global group inequalities and (C21). The generated sample additionally checked decrease in each group and the suffix and length bounds.

| Sample for this draft | Active stages | Attained groups | Stages with changed labels |
|---|---:|---:|---:|
| All indicated well-formed trees | 86,067 | 50,936 | 2,602 |
| Indicated insertion lists | 51,252 | 36,487 | 2,399 |

All comparisons agreed. During the full-text audit, an independent implementation reproduced both of the author’s samples, all six totals in the table and the stated checks. The 11,111 short insertion lists produced no zero flags. A separate independent check used longer insertion lists to realize all 126 masks of lengths two through seven beginning with a one. It verified the suffix and static length bounds across these examples, which contained 321 zero flags in total. The counts for these checks and the earlier audit are kept separate.

### 9.2. Source correspondence

**[Count]** *Extension 1, coding obtainable scale trees, design for the static N2 counts*, independently audited mathematical design, 24 December 2026. The version used has 63,513 bytes, 1,098 LF characters and SHA-256 `04e82574d8988a1f1c3e5319b85150774145e00942429e650e6290e799ba0119`. Sections 1–5 give the static definitions and C1–C16. Sections 6–8 give the order, suffix and field conventions through C22, including the statement of `L1_charge`. Section 10 records the star example as an additional candidate at the time of that design. Section 8.5 above calculates its consequences for both coefficients.

**[Count implementation]** *Static Count, Stage 1*, 24 December 2026. The following references identify existing declarations in namespace `N2`. Line numbers refer to the six source files in the version whose full inventory file `SHA256SUMS` has SHA-256 digest `cad7a4c9a30d3587005cda6a19eba12a06de81fa5c634a8b392ec55d9e1d77c3`.

| File | Lines | Use in this paper |
|---|---|---|
| `N2CountBase.lean` | 14–45, 71–105, 121–170 | Real addresses, signs, active stages, group sums, records and levels |
| `N2CountCover.lean` | 58–69, 102–143, 170–217 | Disjoint covers, `internal_sum` with its cap hypothesis, boundaries and final selection |
| `N2CountStages.lean` | 11–53, 55–80 | `Ddown_eq_children`, `stageCount_le`, `startCost_sum` and the nonleaf bound |
| `N2CountGroups.lean` | 12–27, 52–108, 110–129 | `forward_rows_at`, exact rows and widths, earlier local range and count |
| `N2CountGeom.lean` | 10–17, 31–63 | `geomTail`, empty tails, `geomTail_scaled`, `walk_factor_le17` |
| `N2CountGroupBound.lean` | 12–67 | Earlier scaling argument, `walkSum_scaled`, positive remainder and `groupCount_le17` |

The implementation report describes a self-check of C1–C16. The source comparison in this paper does not constitute a new Lean build, type check or kernel replay. For formalization one can first prove (11)–(14) and the image-cardinality equality. Next apply `internal_sum` with the two level-dependent weights of §4.1 and prove (18) using `geomTail_scaled` and `walk_factor_le17`. For (23) the short route (22) uses `forward_rows_at`, `exactRows_total` and the groupwise type restriction. The exact value-field accounting still uses `exactRows_bits`. None of these steps requires a decoder as an input.

### 9.3. Scope

The coefficient five in (4) is a convenient integer upper bound. We do not settle the least integer coefficient in \(G\le S_{\rm st}+cN\). With real coefficients, (4) already gives \(c=4+17/Q<5\). The length bound concerns the static sum over a completed tree. To use it for an actual code one must still identify the visible state and the frozen groups in each execution, prove that each required field occurs exactly once, justify recursive termination and recovery with an arbitrary trailing string, and match the emitted length to (C21). A Kraft argument for the intended family must then count distinct trees with the cell names erased, taking account of the prescribed public parameters. This paper leaves those steps and the full N2 result on hold.

**Audit record.** The independent written mathematical audit of the full English manuscript concluded **PASS** on 24 December 2026. The source comprised 47,737 bytes and 666 LF characters, with SHA-256 `6e3449115a17d979f09df22015646e9350c8c76f0db3534b7715e3d17443c674`. The audit confirmed preservation of the ordered partition, the direct route from (C17) through (22) and (C21) to the improved C22 bound (23), and the counterexamples. Section 9.1 records the independent finite checks. The new bounds remain unimplemented and unverified in Lean. Peer review, comparison with external primary sources, and assessments of novelty and priority remain outstanding.
