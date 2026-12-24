# Online prefix feasibility and streaming bounds for the ordered scale-tree code

**Extension 1 · Research work in progress · 24 December 2026**

**Review status.** O1–O20 received an independent written review with corrections. The complete English manuscript passed an independent mathematical audit with one required correction to the intermediate bound in O21. This version incorporates that correction. The time and space bounds in O2 are unchanged. The manuscript remains unpublished and has not been peer reviewed or verified in Lean. External primary sources have not been checked, and priority and novelty are unverified.

## Abstract

We give an exact one-pass test for whether a bit prefix extends to the code of a well-formed ordered tree with integer scales. The public data include the number of edges, the rank parameter and a scale ceiling. The test treats partially read magnitudes, start levels, masks and fixed-width fields. A negative component carries cumulative decreases. After the header, a new forward edge separates an untouched subtree whose possible root scales form an upper interval. This permits independent choices across a frozen boundary, with a single witness condition at the first stage of each call.

We show how to find the next bit request without expanding silent calls, traversing all skipped levels or enumerating every parent in a group. The accounting includes the construction of the indices during input. A signed correction for negative leaves and a queue with a bounded insertion budget give a near-linear total number of word operations, including on input that fails early. We also prove state lower bounds. For the more restrictive language of obtainable trees we give a criterion on a completed tree and a separate streaming lower bound. Fast online recognition for that language remains open.

## 1. Public data and the two languages

### 1.1. Scale trees

Fix integers $d,N,D$ with $0\le N\le d$ and $0\le D\le d$. The protocol uses
$$
 Q=2^{16},\qquad K=\lfloor\log_Q(d+1)\rfloor,\qquad
 \operatorname{kind}(z)=\lfloor\log_Q(1+|z|)\rfloor .
$$
The parameter $K$ is the type cap called $K_0$ in the original coding argument. Our $j_x$ denotes the edge type, and the rank called $j_x$ in the original insertion rule is written $R_x$ here. It depends on $d$ even when $D<d$. A well-formed tree in this paper is a finite plane rooted tree with a virtual root $o$, exactly $N$ real vertices and a single scale $\ell_x\in[0,D]\cap\mathbb Z$ at each real vertex. Repeated scales are allowed. The root has scale, depth and incoming change zero. We also allow $N=0$.

A vertex address is a list of child indices starting at zero. The root has the empty address. The full shape is prefix closed and the child indices of each parent form an initial segment. Write $p_x$ for the parent of $x$, $m_x$ for depth and $\pi(x)\in\{0,\ldots,N\}$ for the preorder index, with $\pi(o)=0$. Preorder is lexicographic address order with a proper prefix first. The cone at $x$ includes $x$ and all its descendants. Its indices are $[\pi(x),e(x)]$. Partial sets keep the original indices, including any gaps. Throughout, leaf and nonleaf refer to the full shape. A nonleaf can have no children yet in a recovered set.

For each real vertex use the following notation for its incoming edge and for the rank of the vertex.
$$
 \Delta_x=\ell_x-\ell_{p_x},\qquad j_x=\operatorname{kind}(\Delta_x),
 \qquad L_x=12+2|\Delta_x|,\qquad
 R_x=d+12m_x+2\ell_x-|\Delta_x|.
$$
Put $j_o=0$ and $R_o=d$. The call limits are $h_o=K$ and $h_x=j_x$ for $x\ne o$. Rank and change calculations use signed arithmetic. An edge is negative when $\Delta_x<0$ and forward when $\Delta_x\ge0$. Thus zero is forward. For $0\le k\le K$ the interval of nonnegative magnitudes of type $k$ is
$$
 I_k=[Q^k-1,Q^{k+1}-2]\cap\mathbb Z,\qquad w_k=16(k+1).
$$
In particular type zero includes 0 and ends at 65,534. The value 65,535 starts type one. An all-ones word of width $w_k$ is outside $I_k$.

Let $\mathcal W=\mathcal W(d,N,D)$ denote the well-formed trees above. A physical path can impose further conditions. It supplies a specified number of distinct cell names per scale and requires the ordered tree to arise by successive last-child insertions at maximizing parents. Write $\mathcal O$ for the trees obtained by erasing those names from such histories. In §§2–9 the completion language is $\mathcal W$. In particular, no multiplicity bound on a scale is imposed in those sections. Even if every scale has ample supply, the parent rule can still restrict $\mathcal O$. Section 10 treats that rule explicitly.

### 1.2. The canonical word

Write $\operatorname{un}(q)=1^q0$ and let $\operatorname{bin}_w(z)$ be the $w$-bit, most-significant-bit-first representation of $0\le z<2^w$. Concatenation is indicated by juxtaposition. The following definition extends the original code to the whole of $\mathcal W$.

1. Write the $2N$ depth-first shape steps, with 1 on descent and 0 on return. Write all $N$ signs in child preorder, with 1 for a negative edge. In that same order, for each negative edge write $u=-\Delta_x>0$ as $\operatorname{un}(\lfloor u/8\rfloor)\operatorname{bin}_3(u\bmod8)$.
2. Invoke the root. Every call enters a vertex $v$ whose scale and incoming change are known. A leaf returns its singleton without reading or writing a bit. A nonleaf writes $\operatorname{un}(h_v+1-a_v)$, where
   $$
    a_v=\min\bigl(\{h_v+1\}\cup\{j_x:p_x=v\}\bigr).
   $$
   Start with the recovered set $\{v\}$. Run stages $a_v,\ldots,h_v$ in order. If $a_v=h_v+1$, the start word is the single bit 0 and there are no stages.
3. At stage $k$ freeze the recovered set, its internal traversal lengths and the list of all edges leaving it. Select the negative boundary edges of type $k$ from the header. Use **all** forward boundary edges to form groups. In a depth-first walk of just the recovered tree, starting at $v$, let $s_p$ be the length at the first visit to $p$, counting $L_x$ per traversal of an internal edge. The group of a forward edge with parent $p$ is indexed by $\lfloor4s_p/Q^k\rfloor$. Visit occupied indices in increasing order. Within each group sort the child addresses by the lexicographic key
   $$
     (R_{p_x},-\pi(p_x),\pi(x)).
   $$
4. For one ordered group mark every type-$k$ edge by 1 and every other edge by 0. Remove exactly the leading zeros, obtaining a suffix $F$ that is empty or begins with 1. Write
   $$
     \operatorname{un}(|F|)\,F\,
       \operatorname{bin}_{w_k}(\Delta_{x_1})\cdots
       \operatorname{bin}_{w_k}(\Delta_{x_c}),
   $$
   where $x_1,\ldots,x_c$ are the ones in group order. All flags precede all values. The omitted zeros belong at the left. A group with no selection writes 0. An absent group has no field.
5. Finish every group before entering any selected child. Combine the selections of both signs, invoke their children in increasing **child preorder** with limit $k$, then adjoin all returned pieces and their entering edges together. Advance once. Never search the enlarged boundary again at $k$ in this call. Return the recovered piece after the last stage.

Call the result $W(U)$. For $\mathcal W$ the zero flags specify only a later type. In particular the two-type bound on a suffix of an obtainable tree is unnecessary here. The schedule uses no insertion history. Group indices can have gaps and can change when the recovered set changes. Neither a group index nor the concatenation of the group orders determines the call order.

### 1.3. Reference execution and a finite horizon

For a labelled tree define $C(v,k)$ to consist of $v$ and its descendants reached using only edges of type strictly below $k$. At the start of a running stage the recovered set is $C(v,k)$. Indeed, the definition of $a_v$ makes $C(v,a_v)=\{v\}$. A boundary edge has type at least $k$. The selected children have disjoint cones. Induction on strict cone size gives each child $x$ the return set $C(x,k+1)$. Adjoining the pieces gives exactly $C(v,k+1)$, by splitting each newly admitted path at its first edge of type $k$. The no-stage case gives $C(v,h_v+1)=\{v\}$ as well. The root returns $C(o,K+1)$, the entire tree. Distinct new calls are disjoint at selection, and inside a call previously admitted vertices never leave the recovered set. This proves by the same induction that every admitted real vertex is called exactly once. At most $N+1$ calls can be nested simultaneously, counting the root. A chain of zero changes attains this number.

For a fixed $k$ the sets at the starts of running stages $k$ in different calls are disjoint. Their entries are either incomparable or one lies below the other. In the latter case the descendant entry has incoming type at least $k$ because its call runs $k$. Its whole cone is outside the ancestor's $C(v,k)$. Consequently each edge can occur on a boundary at most once per level. This argument uses the stage limit. Having type $k$ on a formally defined boundary alone does not imply that the stage runs.

The sum of the group sizes over the execution is at most $N(K+1)$. Each occupied group of size $m$ spends at most $1+2m\le3m$ bits before its values. Every forward value is sent once. Hence all complete words have length at most
$$
 B_{\max}=3N+N(4+\lfloor D/8\rfloor)
       +(N+1)(K+2)+3N(K+1)+16N(K+1).
$$
This coarse bound applies also when the stronger static cost estimates for obtainable trees are unavailable.

## 2. Results and model

### O1. Exact prefix feasibility

For a finite string $b$, define
$$
 \operatorname{Live}(b)\quad\Longleftrightarrow\quad
 \exists U\in\mathcal W\quad b\text{ is a prefix of }W(U).
 \tag{O1}
$$
A deterministic reader, run until its first terminal answer, reports **NeedMore** on a proper live prefix, **Done** on a complete word, and **Invalid** on the first bit that makes a previously proper live prefix nonlive. It handles the empty prefix before requesting a bit. It returns a handle to the unique labelled tree at Done. On $W(U)t$, with arbitrary tail $t$, it stops immediately after $W(U)$ and leaves $t$ untouched. In particular $N=0$ gives Done immediately. Extending a completed word is a different operation from testing prefixes before the stopping time. If asked about one longer string as a single prefix, the extra bit after a complete word makes that string nonlive.

We prove O1 by local existence tests in §§3–5 and the completion argument of §6. In particular, EOF inside a field does not by itself certify the existence of a completion. While requesting bits, the reader tests a supplied bit even if no further bit will follow it. The finite horizon bounds the number of inspected bits by $B_{\max}+1$, including a possible rejecting bit.

### O2. Cost of the online test

Put
$$
 \lambda=\lceil\log_2(N+2)\rceil,\quad
 \tau=\lceil\log_2(d+2)\rceil,\quad
 H=\min\{K+1,\lceil\sqrt{N+1}\rceil\}.
$$
Use a word RAM with sufficiently large word width $w=\Theta(\lambda+\tau+16)$. The public integers are available in words. A bit request, indexed word access, comparisons, signed addition and subtraction, Boolean operations, variable shifts on a word and the position of the most significant set bit of a positive word have unit cost. We charge for initializing every index. Comparisons of addresses use preorder numbers once the shape is known. Output storage that can be reread by the recognizer counts as working memory. We allow random access to the working memory and one pass over the input. An earlier input bit can be used again only if it was retained in working memory.

If $B$ is the number of inspected bits, including the first rejected bit and excluding the untouched tail, there is a representation with the following bounds.
$$
 \begin{aligned}
 \text{total word operations}&=O((B+1)\lambda^3),\\
 \text{worst word operations for a bit and its ensuing control}
      &=O(\lambda^3+H\lambda^2),\\
 \text{working words}&=O((N+1)\lambda).
 \end{aligned}\tag{O2}
$$
The bounds apply to incomplete and failed inputs. They include reaching the next bit request or terminal state. There is also a linear-word alternative in O16. The proof is in §§7–8, with the queue accounting in O21. A handle at Done suffices. Materializing every label from the handle takes an additional $O(N+1)$ word operations. Copying a tail or emitting a full trace has its own output cost.

## 3. What local intervals can certify

All intervals of scales and changes below are integer intervals. An intersection with reversed endpoints is empty. An empty factor in a required product of choices makes that product empty. A minimum over no witness candidates cannot be used to certify a witness.

### O3. Parent intervals with independent child domains

Consider a local problem at $p$ with allowed parent interval $I_p\subseteq[0,D]$. A lock is a singleton interval. For each child $x$, let $[l_x,u_x]\subseteq[0,D]$ be the scales admitting its required continuation, and let $[\alpha_x,\beta_x]$ be the interval allowed for $\ell_x-\ell_p$. These intervals are fixed before testing the parent. Once its scale is fixed, the children have independent continuations. First reject an empty parent, child or change interval. Under these hypotheses the feasible parent interval is
$$
 \mathcal D_p^0=I_p\cap\bigcap_{p_x=p}
             [l_x-\beta_x,u_x-\alpha_x].
 \tag{O3}
$$
For a proposed scale $s$, the two nonempty intervals $[l_x,u_x]$ and $[s+\alpha_x,s+\beta_x]$ intersect exactly when both cross inequalities hold. Choose any integer in each intersection and then its continuation. Conversely any continuation supplies such points. This proves both directions including the childless case.

The nonemptiness check matters. With $[l_x,u_x]=[0,3]$ and an empty change interval $[3,2]$, the cross inequalities alone accept $s=0$. A single stored minimum is also insufficient for general parent domains. With $D=Q-1$, a free forward child required to have type at least one forces the parent to have scale zero. Removing this type requirement gives all of $[0,D]$. Both parent minima are zero, yet a later lock at 1 separates them.

A child domain must include all dependence on a proposed parent value. For example a child locked at $Q-1$ with an outgoing zero change has start level zero. Its start count is $h_x+1$. With incoming parent scale zero the count is 2, whereas with parent scale 1 it is 1. An already read count of 1 cannot be imposed using a child interval that ignores this change of incoming type. The protocol fixes the incoming change before asking for a child's start.

### O4. A minimum witness and a sharp gap threshold

Assume $h$ is fixed, the desired start lies in $[A,B']\subseteq[0,h+1]$, and the outgoing changes are either fixed negative integers or nonnegative intervals. Reject an empty start interval. Reject the parent candidate if any fixed negative edge has type below $A$. Raise every forward lower endpoint to at least $Q^A-1$. Apply O3 to the resulting intervals, including the empty-interval checks.

If $B'=h+1$, the cap itself witnesses the upper bound. If $B'<h+1$, some child must have type at most $B'$. A fixed negative edge of such a type already suffices. In the remaining case use the updated endpoints and set
$$
 \beta'_x=\min(\beta_x,Q^{B'+1}-2),\qquad
 \mathcal J=\{x\text{ forward at }p:\alpha_x\le\beta'_x\}.
$$
Reject if $\mathcal J$ is empty. Otherwise the exact answer is
$$
 \mathcal D_p^0\cap
 \left[\min_{x\in\mathcal J}(l_x-\beta'_x),\ \infty\right).
 \tag{O4}
$$
For a particular witness the upper inequality on $s$ is already present in O3. The new lower inequality is $s\ge l_x-\beta'_x$. The union of the resulting right rays starts at their smallest endpoint. The selected witness can be realized along with all other children by independence. This also proves sufficiency for an exact start with $A=B'$. A leaf uses the empty-child convention for the minimum and has no transmitted start field.

Allowing a still-variable negative magnitude while imposing that witness can destroy the interval conclusion. Take a parent scale $s\in[1,D]$, a negative child locked at zero and a forward child locked at $D$. Allow all magnitudes of the indicated signs. Require at least one type-zero edge. The possible values, clipped to $[1,D]$, form
$$
 [1,Q-2]\ \cup\ [D-(Q-2),D].
$$
The number of missing integers in the middle is $\max(0,D-2(Q-2)-1)$. The first genuine gap occurs at **$D=2Q-2$**. At $D=2Q-3$ the two intervals are adjacent. This is a local counterexample to changing the order of the constraints. In the actual protocol all negative magnitudes are fixed before any start test.

## 4. The header and negative components

### O5. Shape, signs and the component criterion

For the shape, let $n_1,n_0$ be counts of descents and returns. Require $0\le n_0\le n_1\le N$ after every bit and stop this field at length $2N$. Any such partial walk extends by taking all missing descents and then all remaining returns. Its completed shape admits the all-zero labelling. The ordered shape can be built by pushing one new child on a descent and finishing one subtree on a return.

Delete the forward edges of a signed shape. The remaining components have anchors at $o$ and at forward children. Write $a(y)$ for the anchor of $y$ in this section only. Give each negative edge a positive minimum magnitude, initially 1, or its exact value once fixed. For an incomplete magnitude use its least still permitted value when one exists. Set $C_y$ equal to the sum of those minima on the negative path from $a(y)$ to $y$. A complete sign assignment with independent such choices admits a labelling exactly when
$$
 \text{there is no negative edge out of }o,\qquad
 \max_{y:\,a(y)=a} C_y\le D
       \quad\text{for every nonroot anchor }a .
 \tag{O5}
$$
The root has scale zero. Every other anchor has at most $D$ units to spend on any path. Conversely choose scale $D$ at every forward child, take the minimum drops in each component and subtract along its paths. All scales lie in $[0,D]$ and every reset to $D$ is forward, including a possible zero change. These assignments prove the criterion before starts and masks impose any further constraints.

During the sign block the ancestors have already been seen. Write $r_y$ for negative depth since the last anchor. A forward sign resets it to zero. A negative sign at $x$ is allowed exactly when $p_x\ne o$ and $r_{p_x}+1\le D$, with $r_x=r_{p_x}+1$. All unread signs can be taken forward. These tests are thus exact at each bit, even for $D=0$.

### O6. Maximum allowed magnitude at the current edge

Let $T_x^-$ be the cone of $x$ restricted to its own negative component, including $x$. For the next negative edge $x$, all its negative ancestors have exact magnitudes and all its strict negative descendants still have minimum magnitude 1. Put
$$
 c_x=\max_{y\in T_x^-}(r_y-r_x),\qquad
 U_x=D-C_{p_x}-c_x.
 \tag{O6}
$$
Exactly the magnitudes $1\le u\le U_x$ are possible. Indeed, on every affected path the required total becomes $C_{p_x}+u+(r_y-r_x)$. The greatest such total gives the upper endpoint. No other component or path changes, and O5 supplies a completion. Earlier siblings and their already fixed descendants can consume a different amount on their own paths. Their drops do not subtract from $U_x$. The interval is empty if $U_x<1$.

### O7. Prefixes of a negative field

After $t$ unterminated unary ones, feasibility is equivalent to $\max(1,8t)\le U_x$. After the delimiter and a prefix of the remainder of value $z$, with $b\in\{0,1,2,3\}$ bits remaining and $0\le z<2^{3-b}$, require
$$
 [8t+z2^b,\ 8t+(z+1)2^b-1]\cap[1,U_x]\ne\varnothing .
 \tag{O7}
$$
Before the delimiter a final quotient $q\ge t$ is possible exactly when $\max(1,8q)\le U_x$. Afterwards the remaining bits fill precisely the integer block displayed. The least permissible magnitude can only increase. At $b=0$ the block is a singleton. In particular a zero quotient is allowed and a zero magnitude is excluded. Detect an empty block as soon as it occurs. For instance $U_x=1$ forbids the first unary 1 even if the input ends on that bit.

### O8. Maintaining the exact threshold of a fresh cone

Order component records by $(\pi(a(y)),\pi(y))$. The vertices of $T_x^-$ form a contiguous range in this order, obtained by restricting the second coordinate to $[\pi(x),e(x)]$ at the fixed anchor. Updating a minimum drop by $\delta$ adds $\delta$ to all $C_y$ in that range. Range addition, range maximum and a point query give
$$
 b_x=\max_{y\in T_x^-} C_y-C_x,\qquad
 \{\text{possible scales of a fresh real vertex }x\}=[b_x,D].
 \tag{O8}
$$
In the formula for $b_x$, the subtraction is from the maximum. The fresh-cone assertion is used with the header fixed, before imposing the entering edge or any body decisions in that cone. The virtual root always has scale zero. Necessity follows from the largest total drop below $x$. Given any scale at least $b_x$, realize the specified negative drops and set all new forward children to $D$ recursively. O5 ensures the remaining components fit. Thus every integer in the interval works.

There is no need to rewrite all ancestor minima. At a magnitude update only one component is affected. Within that component the only possible forward child reached by a forward edge from outside is its anchor. Refresh that single anchor's threshold in the forward-slot index of its parent. Thresholds at internal negative vertices can be queried when needed. At a locked vertex $p$ with scale at least $b_p$, every negative child satisfies $\ell_p-u_x\ge b_x$ because its paths contribute $u_x+b_x$ to the maximum defining $b_p$.

The signs can insert component records one at a time into an ordered tree with range maxima. Before the first magnitude all depths and cones are available, and the range sums of drops still equal negative depths. The value $c_x$ in O6 can be obtained on demand as the difference in O8 at the start of that field. During that field all affected sums shift together, leaving this difference unchanged. A forward anchor starts with threshold zero. While signs are still arriving, insertion of a negative descendant raises at most that one anchor's stored maximum. This deals with the transition from the last sign to the first magnitude without a bulk pass.

## 5. Decisions after the header

### O9. A forward slot at a locked parent

Let $p$ have known scale $s$ and let its forward child $x$ be unentered. Its cone is fresh. The allowed changes before a type restriction are exactly $[\max(0,b_x-s),D-s]$. At a stage $k$ the slot has already been constrained to have type at least $k$. Write $T_x(k)$ for the possibility of taking it now. Its numerical interval is
$$
 L=\max(0,b_x-s,Q^k-1),\qquad U=\min(D-s,Q^{k+1}-2),
 \qquad T_x(k)\ \Longleftrightarrow\ L\le U .
 \tag{O9}
$$
This follows by intersecting O8 after translation with the forward sign and $I_k$. Here $L,U$ are endpoints local to a field. The traversal length of the edge continues to be denoted $L_x$.

### O10. Deferral and negative edges

Write $Z_x(k)$ for the possibility of leaving the slot until a later type. The largest allowed change $D-s$ realizes the largest possible type. Hence
$$
 Z_x(k)\ \Longleftrightarrow\ D-s\ge Q^{k+1}-1 .
 \tag{O10}
$$
This uses $b_x\le D$ and the absence of any earlier upper restriction excluding that largest change. A previous deferral has imposed only a lower restriction. In a live open slot $T_x(k)\lor Z_x(k)$ holds. A negative edge instead requires $s-u_x\ge b_x$ and is selected exactly at $k=\operatorname{kind}(-u_x)$ when on the boundary. Its magnitude and type are fixed. In particular converting a negative signed change to a truncated natural before taking its type is unsound. The change $-65{,}535$ has type one, whereas a truncation to zero gives type zero.

### O11. A start declaration and its first witness

At entry the parent scale and the entering change are fixed. For each forward child the possible outgoing types form the whole integer interval
$$
 [l_x^*,u_x^*]=
 [\operatorname{kind}(\max(0,b_x-s)),\operatorname{kind}(D-s)].
$$
Consecutive nonnegative integer magnitudes increase type by at most one, which proves the assertion. For each negative child use its singleton type interval after testing feasibility. The set of possible starts for a nonleaf of limit $h$ is
$$
 [a_-,a_+]=
 \left[\min(h+1,\min_x l_x^*),\ \min(h+1,\min_x u_x^*)\right].
 \tag{O11}
$$
The extrema follow by monotonicity. For any $a$ in this interval all children can have type at least $a$. If $a\le h$, choose a child with $l_x^*\le a$ and use its attainable type $a$. If $a=h+1$, choose all types above $h$. Choices in different child cones are independent. Thus the transmitted count ranges over $[h+1-a_+,h+1-a_-]$. An unterminated count of $t$ ones is possible if $t$ is at most the upper endpoint of the count interval. The delimiter requires membership itself.

An accepted $a$ obliges every outgoing edge to have type at least $a$. When $a\le h$ it also requires a **witness** of equality. The first recovered set is the singleton entry, so all its forward children, if any, form just one group. If a negative child has type $a$, the witness is already supplied. Otherwise the first group must select a forward child. Denote this outstanding obligation by $W_{\rm first}$. It cannot be postponed beyond that group. If there is no forward group, O11 already guarantees that a required witness is negative. No witness is needed at a later stage, which can be empty. A no-stage declaration leaves all outgoing types strictly above the entry limit.

### O12. The exact set of suffix lengths

For a fixed occupied group in its frozen order, index slots by $i=1,\ldots,m$. Abbreviate the tests by $T_i,Z_i$. Require $T_i\lor Z_i$ for each slot. Put
$$
 f=\min(\{i:\neg Z_i\}\cup\{m+1\}),\qquad
 t_*=\min(\{i:T_i\}\cup\{m+1\}).
$$
Here $f$ is the first forced one. The possible suffix lengths are exactly
$$
 \mathcal A=
 \{m-i+1:T_i,\ i\le f,\ 1\le i\le m\}
 \ \cup\ \{0:f=m+1\text{ and } \neg W_{\rm first}\}.
 \tag{O12}
$$
For a nonempty suffix, all positions before its first slot must permit zero, that slot must permit one, and every later slot has some permitted bit. These requirements are sufficient by independence. The zero alternative defers all slots and is subject to the first-witness condition. This proves the formula.

Before a delimiter, zero unary ones require $\mathcal A\ne\varnothing$. For $r\ge1$ unary ones require $t_*\le f$ and $t_*\le m-r+1$. Indeed these inequalities say that some nonempty length is at least $r$. At the delimiter test the exact length, including the test at the actual first slot for a positive length. One cannot replace $\mathcal A$ by its convex hull. For positive length the first explicit flag must be 1. Each later flag must pass its own $T_i$ or $Z_i$ test. Retain the addresses of the ones in flag order for the numerical fields. A rejected first flag cannot be repaired by a later one. Implicit leading zeros have already passed the deferral test through the inequality $i\le f$. All later choices preserve a required first witness because that first 1 remains selected.

**A hole at length two.** Let $d=D=Q-1$. Give the root three forward children. Give just the middle child a negative leaf of magnitude $Q-1$. At root start zero the three thresholds are $0,Q-1,0$, the take pattern is $101$, the deferral pattern is $111$ and the first witness is required. The admissible lengths are $\{1,3\}$. The unary prefix $11$ is live, whereas $110$ is already dead. This example concerns $\mathcal W$. It requires no insertion rule.

### O13. A partial fixed-width value

First verify $0\le L\le U<2^{w_k}$. Let $b$ be the number of unread bits, $0\le b\le w_k$, and let the current prefix value $z$ satisfy $0\le z<2^{w_k-b}$. Then
$$
 [z2^b,(z+1)2^b-1]\cap[L,U]\ne\varnothing
 \quad\Longleftrightarrow\quad
 \left\lfloor L/2^b\right\rfloor\le z\le
 \left\lfloor U/2^b\right\rfloor .
 \tag{O13}
$$
The blocks of $2^b$ consecutive integers partition the width range. A nonempty interval meets every block from the block of its left endpoint to the block of its right endpoint, inclusive. This covers $b=w_k$ and $b=0$. With $L=1,U=0,b=1$ a shift-only test would accept $z=0$ although the interval is empty. Enforcing the width also prevents wraparound of an oversized value in a raw fixed-width writer. The completed value binds the scale to $s+z$ at its designated address. The same numerical value can legitimately occur more than once.

## 6. Proof of the live-prefix contract

### 6.1. What is fixed when the next bit is requested

Use the literal execution of §1 as a reference. Between requests it performs every necessary bit-free transition. Its state retains the original shape, known signs and magnitudes, the signed incoming change of each entered vertex, its scale, and the following distinctions.

* An unselected forward edge at a recovered parent has an untouched child cone and a lower type restriction. A deferred edge remains outside the parent's recovered set. A negative edge can have a completely known scale before its own selection.
* In a frozen group, the leading omissions and zero flags defer their slots. An accepted one reserves its slot. The change of a reserved edge can be an interval, a partially read block intersected with that interval, or a committed singleton. No reserved child has been entered in this stage while any group field is being read.
* After all fields of the stage, the selected children are fixed. Some can be waiting for entry, one can have the current descendant call, and some can have returned. A returned piece awaiting the joint merge is disjoint from the waiting cones. A call's return can leave higher-type outgoing edges at vertices of its piece unselected.
* The caller's frozen plan remains the plan for the entire stage. Arrival times, comparisons and groups use scales inside that plan, together with the known change of its entry. They cannot depend on scales behind open forward edges. Address-to-value correspondence uses the actual ordered flags. Agreement of just the selected address set and the multiset of values is insufficient.

These statements describe disjoint frontier cones at the current cut through the execution. An already entered child on the stack carries its own frontier. Its ancestor does not maintain a second free copy of the child's cone. Open cones of distinct frontier edges are disjoint because no decision inside such a cone has yet been made in the body. Header information about it is retained.

At a stage start in the currently executing frame the lower restriction on every open forward slot is the current level $k$, together with its threshold from O8. At the first stage this follows from O11. After a stage each deferral gives at least $k+1$. Every newly returned piece has exhausted all continuations up to its own limit $k$, so its remaining frontier also has lower restriction $k+1$. For a no-stage child this follows directly from its start. Fixed negative edges obey the same lower bounds. At an intermediate point of the frozen scan, apply the stronger deferral or reservation to processed slots only. During the first start use O11 until the delimiter. During its first group retain the witness requirement until a legal nonempty selection is assured. All negative witness information is already known. In particular, a header magnitude never substitutes for the act of incorporating its child. The two different decisions at a forward slot, take and defer, are complementary in a completed mask, although their possibilities $T_i,Z_i$ can both hold before the choice.

### 6.2. Necessity and completion

We argue inductively from the empty input up to the first terminal answer. Every complete word obeys the shape and header tests by O5–O8. In the body, every complete word supplies actual scales in the fresh intervals, an actual minimum at a nonempty first stage, a legal suffix and numerical values in the permitted blocks. This proves necessity, including rejection at the first failed partial-field test.

For sufficiency begin with a prefix that passes the checks so far. In the shape or sign part, finish it as in O5. In a magnitude field finish with an allowed value and use minimum drops on the rest. The remaining labels can be chosen by O5. In the body, maintain the frontier just described. Complete an unfinished start by O11. Complete an unfinished unary suffix by choosing a permitted length at least the number of ones already received, or its exact length if delimited. Complete the flags by O12, honouring the first witness. For a partially read number choose a point in the nonempty block of O13. Supply the rest of the reserved values independently from O9. In every open slot yet to be decided at the frozen stage choose a compatible type and change. At a deferral the upper endpoint in O10 is always available. For a pending selected child use its committed scale. Every fresh child can now be filled by O8, and the same argument applies to the free frontiers of the already entered pieces. At a partial start the choices of O11 take precedence over arbitrary choices for its outgoing edges. There is only one partially read field.

This constructs one complete scale assignment on the given shape. To check replay, proceed in order of the observations. Earlier start counts are exact because their lower restrictions and any needed equality witnesses have been preserved. Every earlier frozen group is reproduced from its recovered parents and their incoming changes. Edges already deferred have type above the corresponding level, and an edge eventually taken has its exact type and designated value. Therefore every previously sealed mask and numerical field agrees. The joint merge and the original child order then give the same next frame. This induction reaches the current partial field, where the chosen extension agrees bit for bit. No condition has been put on future group numbers. The canonical encoding of the assignment supplies the remaining bits. This proves that a passing incomplete prefix is live, without assuming the existence of a successful execution for an arbitrary local packet.

For a complete word, the reference induction of §1.3 forces all labels and returns the whole tree. Deterministic field boundaries and the bit-free control imply that any two complete words agreeing up to the earlier stop have the same stop, shape and labels. This proves prefix freedom at fixed public parameters and the tail assertion. For a nonterminal passing input the completion must require at least one more bit. A completed field followed only by silent control has already been advanced to Done. Finite cone depth, finite stage ranges, finite frozen lists and the finite live horizon exclude an infinite execution or a retry. A failed record is just a prefix of decisions ending in a failed test. There is no claim that the failing field occurs in a valid word or that such a record has visited every vertex.

### 6.3. Two different notions of success

A locally admissible type and a syntactically well-formed mask do not establish root success. For example a first stage at zero with only forward children must select at least one of them. A local empty suffix has a legal encoding but violates that declaration. Conversely a proper live prefix may be the entire input supplied to date. Returning NeedMore there records extendibility, while a batch reader that demands a whole word can fail for lack of bits. Finally, the completion just proved is in $\mathcal W$. Root success for this language leaves the constraints in §10 to be tested separately.

## 7. First arrivals and the next request

We now implement the control of O1 mathematically. A nonleaf is **active** from the time its call is entered, including while its start is read. It remains active after return. A child whose scale has just been reserved or committed becomes active only on actual entry, if it is a nonleaf. No leaf requires a start bit. Its contribution can be accounted for without visiting it in a bit-free loop. The active set records a lifetime property. A frame on the current call stack is a different object.

### O14. First arrivals from signed prefix sums

Fix a stage $(v,k)$ while its groups are being read. Let $\mathcal N$ be the nonleaves of the full shape. The active vertices in the cone of $v$ at this snapshot are exactly $\mathcal N\cap C(v,k)$. A parent with no child yet present in $C(v,k)$ is included if it belongs to $\mathcal N\cap C(v,k)$. At the first stage only $v$ is active there. In subsequent stages all newly entered nonleaves from previous selections are in returned pieces, and no child from the current selection has been entered. The induction in §1.3 proves the assertion for a complete word, and §6 allows the same reasoning on a live prefix by taking any completion. In particular the real nonleaf edges in this cone below $v$ have been recovered exactly when their lower endpoints are active at this snapshot. Every such internal edge has type below $k$. At an active parent in this cone, a negative leaf contributes internally precisely for $j_x<k$. A forward leaf already committed in this stage has $j_x=k$ and must still be excluded.

For an active vertex $p$ maintain $A_p$, the sum of lengths on the full root-to-$p$ path, with $A_o=0$. It is available by adding one edge length to the value of the already active parent on entry. Consider weighted points with a preorder coordinate, a type coordinate and a signed weight. To query $M(z,k)$ sum weights at positions at most $\pi(z)$ and types strictly below $k$. Use the following records.

* On entering a real nonleaf register $(\pi(x),j_x,L_x)$. On committing a forward leaf register the analogous point. The type filter keeps a new forward leaf out of its own frozen traversal.
* For every negative leaf $x$ of $r=p_x$, place the two static records $(\pi(x),j_x,L_x)$ and $(\pi(r),j_x,-L_x)$ during the header.
* On activation of $r$ add, logically at once, $(\pi(r),j,\sum L_x)$ for each occupied type $j$ of its negative leaf children, summing just those children of type $j$. Section 8 permits delayed physical insertion of these positive corrections by adding every outstanding contribution at query time.

At **active endpoints** $z$ the signed records of an inactive $r$ cancel in this query. In fact, if $\pi(r)\le\pi(z)<\pi(x)$, then $z$ lies in the cone of $r$. Activity of $z$ implies activity of every nonleaf on its path, including $r$. This rules out precisely the cut between the two records. At an active $r$ its correction cancels the static subtraction, leaving the actual leaf point. This reasoning does not apply at an arbitrary integer cut through an inactive subtree.

For every parent $p$ in the forward scan, the exact arrival time is
$$
 s_p=2\bigl(M(p,k)-M(v,k)\bigr)-(A_p-A_v).
 \tag{O14}
$$
Indeed the difference of prefixes counts the recovered **internal** edges whose child preorder is in $(\pi(v),\pi(p)]$. The open left endpoint excludes the incoming edge of the entry. Any earlier points cancel in the difference. Any edge on the path from $v$ to $p$ has been traversed once. The other counted edges have been traversed twice. Subtracting the path length once gives the formula. At $p=v$ this gives zero. No completed-tree traversal length from an unseen branch is used.

First arrivals strictly increase in preorder on distinct recovered parents. The walk has positive edge lengths and visits the parents in that order. Thus each occupied group is an interval of the ordered parents carrying open forward slots. To find the end of a group by binary search on preorder coordinates, always evaluate the arrival at the last actual eligible parent at or before the probe within the search range. Treat absence of such a parent as an empty prefix. The predicate that the prefix contains a parent beyond the present bucket is monotone. This method never evaluates a signed prefix at an arbitrary inactive probe. It also avoids iterating through missing bucket indices.

At the start of a stage put the cursor immediately before the entry, at signed position $\pi(v)-1$. Find the first remaining parent after the cursor and the last parent of its bucket. Retain these bounds for the full group. No parent receives new forward slots during this scan. A slot with a completed numerical field can be removed from its local open list after all flags of this group have been traversed. A deferred slot stays in its list. The cursor for the next group skips the entire just-processed parent range, including parents with deferred slots. Changes in this range have no effect on an unread group. Commitments of forward nonleaves do not activate them, and O14 filters new leaf points. Thus the cursor implements a single frozen plan. Reset the cursor just before the entry for a new stage.

### O15. Synchronization and silent execution

The global scheduling decision is made **only** just after a nonleaf start is complete or after sealing the full list of groups of a stage, before dispatching or resuming children. An empty list seals without input. We also use the corresponding control point after logical bit-free returns. In particular no such decision occurs between a suffix delimiter and its flags, between flags and numerical values, or between two groups of one stage. The root is entered directly upon completion of the header for $N>0$.

Maintain two registries indexed by parent preorder.

* $\mathcal U$ consists of active parents with at least one still open forward slot.
* $\mathcal Y$ represents pending nonleaf children of active parents with known change and no entry yet. Negative nonleaves become available when their parent is activated. A forward nonleaf is included on commitment. Remove a child on entry. Use the key $(j_x,\pi(x))$. Only a parent's minimum pending key is needed in the global index. Retain its whole local collection to recover the next minimum after removal.

The parent index matters. A future child of an inactive parent cannot be dispatched just because the header already identifies it. A known negative edge of higher type can be in $\mathcal Y$ without being selected in the current stage. No leaf is in $\mathcal Y$. A leaf has no effect on the order among nonleaf requests, and O14 accounts for its future traversal contribution.

At a synchronization point let the nonleaf call stack, from root to top, have entries $v_0,\ldots,v_l$ with limits $h_i=h_{v_i}$. Store $\kappa_i$ as the last level whose **fields** have been sealed. After a start set it to $a_{v_i}-1$, which can be $-1$ and equals $h_i$ for a no-stage start. When suspended at a child it is the dispatch level, so $\kappa_i=h_{i+1}$ for $i<l$. The limits are nonincreasing. For each frame let $\xi_i$ be the minimum pending key over parents in its cone, using type $K+1$ for absence. Use the tests
$$
 \begin{aligned}
 P_i&:\quad \operatorname{type}(\xi_i)\le h_i,\\
 U_i&:\quad \mathcal U\text{ meets the cone of }v_i,\\
 Q_i&:\quad U_i\ \text{and}\ \kappa_i<h_i .
 \end{aligned}\tag{O15}
$$
Take the deepest frame for which $P_i$ or $Q_i$ holds. Drop the deeper suffix of the stack logically, including any pending silent merges. If no such frame exists the reader is done. At the retained frame do the following, in order.

1. If the minimum has type $\kappa_i$, enter its child. This dispatches a selection from the sealed level.
2. Otherwise, if $Q_i$ holds, begin the forward scan at $\kappa_i+1$. Its first occupied group necessarily requests a bit, even for an empty suffix. Finish the entire scan and set $\kappa_i$ to the scanned level before scheduling again. This rule applies also when a negative nonleaf is due at this new level.
3. In the remaining case $P_i$ holds with minimum type $j>\kappa_i$. Jump to $j$, seal its empty forward scan, set $\kappa_i=j$ and enter the minimum child there.

**Why the choice is exact.** Consider the literal execution in a deepest frame at a synchronization point. After the start, every outgoing edge has type at least $\kappa_i+1$. After a seal, every still unentered nonleaf at that level is in the pending registry. Child calls that have already returned have left only types above their return limit. Thus there is no pending key of smaller type than $\kappa_i$. Equality identifies precisely a still waiting nonleaf from the sealed selection. Original preorder breaks ties, even when parents from several groups and both signs participate. In a nested call at the same level, a waiting sibling is outside the nested cone. Its key cannot compete there.

If no such key remains, all intervening selected leaves return silently. If the frame can advance and there is an open forward slot, the next level has a group. Its fields precede all child calls at that level. With no open forward slot, stages before the next eligible pending key can process only leaves, empty levels and returns. None can expose a nonleaf through an unentered parent without first entering a pending nonleaf, whose start would request a bit. This explains the jump. If $\kappa_i=h_i$ and no key is eligible, the frame can return even when it has deferred slots for an ancestor.

More generally, a frame with neither test true, once all deeper frames have silently finished, returns without a request. Its remaining pending keys are above its limit and its open slots, if any, have already been deferred beyond the limit. Its return makes no registry insertion. All nonleaf parents in the returned piece were active already. All remaining slots and keys are already indexed inside the enclosing cone. The leaf corrections are also in force. Induction from the top therefore justifies discarding the whole suffix before using the retained frame. In particular a pending key from a discarded child's cone must exceed the child's limit, which is the caller's sealed level. It cannot be mistaken for an unentered sibling at that level. The same argument covers a just-declared no-stage call with no sealed level actually executed. At the root there is no feasible type above $K$. Silent exhaustion there completes the tree.

**How to locate the frame.** The predicates $P_i$ and $U_i$ are each true on an initial segment of the stack, possibly empty. Cones shrink and limits do not increase on descent. Binary search finds the two last true indices using range queries. For $Q_i$, take the last index with $\kappa_i<h_i$ no later than the last true $U_i$. Maintain, at each stack index, a link to the most recent such index up to and including that index, with a null sentinel. Recompute it from the preceding link on push or change of the top. No older entry changes while suspended. A depth pointer truncates the stack in constant time and a later push overwrites a discarded position. Take the deeper of the resulting candidates for $P$ and $Q$.

The branch entering a nonleaf asks for its first start bit immediately. The branch finding a forward group asks for its first unary bit immediately. Every occupied group and every nonleaf start occupies at least one bit. Therefore between two bit requests there can be at most one new nonleaf activation and a bounded number of preparations for the next field or group. The many pending keys that one activation may reveal are handled by the single parent representative described below.

## 8. Indices, queue accounting and the proof of O2

### 8.1. Constructing the indices during input

All trees used below can be deterministic height-balanced ordered trees. A node stores a constant number of sums, minima, maxima or counts, with a lazy additive tag for the range-addition tree. These data recompute from its two children in constant word time. For a tagged subtree push the tag before splitting or rotating at that node. A key interval is covered by the subtrees between its two search paths and the individual path keys. Thus search, insertion, deletion, range addition, range maximum, prefix sum and descent to the first qualifying key each cost $O(\lambda)$ on a tree with $O(N+1)$ occupied keys. A minimum for an empty set uses a separate absence marker or a specified sentinel. No operation on type keys pays for a table of all $K+1$ possibilities.

Build the preorder array, parent and depth information, child order, leaf status and cone endpoints as the shape is read. The descent index is the next unused preorder number. On return the last allocated index is the end of that subtree. Each step allocates or finishes at most one record. Reserve address ranges implicitly and initialize records on demand. Keep the root record initially. The index $H$ need not be computed by a loop of length $\sqrt N$ at initialization. For example maintain the ceiling square root of the number of vertices allocated so far by advancing consecutive squares by odd differences. It is available by the last shape bit. Index heights or enclosing powers of two can be computed from the most significant bit of a positive integer.

During the sign pass do the following work for one child at a time.

* Insert its negative-component record as in O8. Maintain both the minimum-drop sums and the anchor identity. Insert each forward child in the ordered local slot tree of its parent, with its current threshold. Update the one possibly changed forward anchor on insertion of a negative descendant.
* Link negative children in sign order for the magnitude pass. This avoids any scan across a run of forward signs when a field finishes. The final shape already determines which children are leaves.

During a negative magnitude update use O6–O8, including the single possible local slot change. At the end of that field update the minimum **over all negative child types** of its parent, including leaves. For a negative nonleaf insert its key in that parent's local pending tree. For a negative leaf prepare the two static signed points and add its length to the local parent row indexed by type. Construct each row with prefix sums in type order. No activation or final header transition has to enumerate a high-degree vertex. When there are no negative fields, the last sign leads directly to the body.

At a nonleaf entry record the scale, incoming change, rank and $A_p$. The smallest forward lower type is obtained from the least threshold in the parent's slot tree because $b\mapsto\operatorname{kind}(\max(0,b-s))$ is nondecreasing. All the forward upper types of this parent equal $\gamma_p=\operatorname{kind}(D-s)$. The fixed negative minimum together with these two quantities gives O11. An absent sign class is ignored. The inequality in O8 verifies all fixed negative children at once. Link the local pending tree to the global range-minimum index by inserting its **one** minimum, if present. Insert just the parent summary of its open forward tree. The remaining activation cost for negative leaves is treated in O21.

At a positive numerical commitment the addressed slot is known. Remove it from the local open list and update the parent summary. Insert a committed nonleaf into the local pending tree and refresh the parent's one global minimum, or insert a committed leaf traversal point. On entry of a pending child remove its key, refresh its parent's representative and activate the child. Every such transition touches a bounded number of parents apart from the explicitly budgeted queue service.

### 8.2. Searching in two orders

Use an outer balanced interval tree on the known preorder universe, represented sparsely. Each active parent with open slots occurs in the secondary trees along one outer search path. Within a secondary tree order parents by $(R_p,-\pi(p))$. Store the number of open slots, the smallest forward lower type and the smallest upper type in each subtree, combining summaries from the individual local trees. Each local slot tree uses original child order and stores counts and minimum thresholds. Keep the preorder predecessor and successor structure for open parents and the range-minimum structure for pending representatives. The latter two need only one order.

An interval of parents in preorder is a disjoint union of $O(\lambda)$ outer pieces. The merged order of their secondary keys is the group order at the parent level. For a group at level $k$ all its still unprocessed slots have upper type at least $k$. A parent offers a take if its minimum lower type is at most $k$. A parent forces a take in its first slot if its upper type equals $k$. These tests locate the first possible and first forced positions by descending once in each relevant secondary tree and taking the earliest qualifying parent. Within that parent a local descent finds the first qualifying slot. Summing counts before a given key in the outer pieces gives its group position. Each operation costs $O(\lambda^2)$. When no key qualifies use the sentinel of O12. The property that every open slot has a feasible option follows from the invariant in §6. It requires no rescan at a new level.

One can move to the preceding or following slot in the merged order with the same bound. Move locally first, then query the relevant secondary trees for the preceding or following parent if the local list ends. Starting at the right end, move back one slot for each unary 1, using the first 1 to reach the last slot. Thus delimiting a long suffix does not require a search through its entire length at a single bit. Use O12 for the partial count and the exact cursor position for the delimiter. Traverse the explicit flags forward, appending one address to a temporary list for each 1. Traverse this list during the value fields. No change is needed at each omitted or explicitly deferred slot. Its new lower type restriction is implicit in the next stage of the schedule. Do not delete a true slot before the flag traversal ends. The number of addresses awaiting numerical fields is at most $N$. Reusing the list by resetting its length costs constant time.

An outer preorder tree with secondary trees on the **occupied** types stores the signed points of O14. Equal coordinate pairs can be combined additively. Point updates and type-restricted preorder prefixes cost $O(\lambda^2)$ without delayed corrections. Each stored point or open parent uses $O(\lambda)$ words over all outer levels. Static negative-leaf entries, all corrections, forward leaves and entered nonleaves together give $O(N+1)$ individual contributions before replication. Local trees, the stack, its links and the pending representative structure need only $O(N+1)$ additional words.

### 8.3. O21. Amortizing the signed corrections

For each parent $p$ let its correction row consist of the nonzero pairs $(j,\sum L_x)$ over its negative leaf children of type $j$. A row has at most $K+1$ records. Rows of distinct parents use disjoint sets of negative leaves, so the number $J$ of records ever enqueued is at most $N$. Keep the local ordered rows immutable during the body. A queue entry is a handle to such a row, with a cursor or an inclusive lower type for its uninserted suffix.

Assign to input step $t$ the consumption of one bit and all ensuing control before the next request or stop. The first root activation, when needed, belongs to the last header bit. By O15 **at most one nonempty parent row** is enqueued per step. Once enqueued it is logically in force. At each step serve up to $H$ individual records in first-in first-out order, using the full budget when that many are available. Let $u_t$ be the number served and $r_t$ the number of rows with a nonempty remainder after service. A query adds to the physical prefix sum the sums from the remaining row suffixes whose parent coordinate is in the prefix and whose type is below $k$. A prefix difference in each row suffices in $O(\lambda)$ time. Empty handles are removed. A served record is counted exactly once, either in the row remainder before transfer or in the physical tree after transfer.

Queries in a step can use the previous remainder before any new activation. On activation enqueue and serve before making another spatial query. If there is no activation, service may be performed at the end of the step. The scheduling queries themselves use the pending and open-parent indices. They do not ask for arrival times of an incompletely activated parent. Thus it suffices to charge $r_{t-1}+r_t$ rows in step $t$, with $r_0=0$.

In both cases let $L=\#\{t\in\{1,\ldots,B\}\mid r_t>0\}$. Each such step uses all $H$ insertions, so $LH\le J$. Since a step can introduce at most one row, $r_t$ is at most the number of steps with a positive remainder since the queue was last empty. Thus $r_t\le L$, and only $L$ terms contribute to the sum. We obtain
$$
 \sum_{t=1}^B u_t\le J\le N,\qquad
 \max_{0\le t\le B}r_t\le L\le J/H,\qquad
 \sum_{t=1}^B r_t\le L^2\le\min\{N,J^2/H^2\}.
 \tag{O21}
$$
If $H=K+1$, each arriving row fits within one service. The queue starts empty and $L=0$. Otherwise $H=\lceil\sqrt{N+1}\rceil$, so $H^2\ge N+1$ and $J^2/H^2\le N^2/(N+1)\le N$. These statements include a prefix cut off with work still queued. They charge rows once per input step, before multiplying by the number of spatial probes. An arbitrary number of new parent rows per bit would invalidate this argument.

### 8.4. Total time, worst step and word size

A first-arrival query costs $O(\lambda^2+(r_{t-1}+r_t)\lambda)$, including exact signed corrections. One group preparation uses $O(\lambda)$ probes by O14. The stack searches in O15 also use $O(\lambda)$ probes, each a preorder range query. There are only boundedly many field transitions and new group preparations in one step. Inserting the $u_t$ corrections costs $O(u_t\lambda^2)$, including local cursor movement. One step therefore costs at most
$$
 O\bigl(\lambda^3+(u_t+r_{t-1}+r_t)\lambda^2\bigr).
$$
Both $u_t$ and the maximum remainder are $O(H)$ by O21. A positive service or remainder cost implies that all $3N$ shape and sign bits have already been inspected. Thus the $O(N\lambda^2)$ total service and remainder cost can be charged to $B$ in that case. The indices are built incrementally, with no initial $\Theta(N)$ sweep. Initialization and the empty tree take constant work. This proves the two time bounds in O2, including abrupt failure. The space assertion follows from §8.2. There is no need to drain a queue merely to return a terminal status. At Done the committed forward scales and header drops recover the remaining leaf labels in a preorder pass.

All scale sums and differences can be handled by a fixed constant multiple of $\lambda+\tau+16$ bits. In particular $Q^{K+1}\le Q(d+1)$, $w_K\le\tau+16$, and the largest traversal time is at most $2N(12+2D)$. The total absolute mass of all signed contributions, including corrections, is $O((N+1)(D+1))$. Rank, bucket numerators, products by small constants, the length bound in §1.3 and intermediate square counters have the same word-size order. Use signed sentinels for $-1$ and the separate upper values $K+1$ and $N+1$. In particular the last allowed unary 1 in a start can give $K+1$ and the next candidate can be rejected before incrementing. Similarly length $N$ can be a real suffix length. Handle counters before overflow. Logarithmic types use a most-significant-bit position divided by 16, and divisions by powers of $Q$ use shifts. The exponential penalty of §10 is absent from the online upper bound.

These are counts of word operations. For the listed operations, ordinary bit arithmetic on one word can be charged $O(w)$ elementary bit operations per operation if word addressing is available separately. This gives the corresponding arithmetic accounting by multiplying the operation bounds by $O(w)$, and storage in bits by $w$. No constant-cost claim for arbitrary precision integers or a tape simulation follows. Reading public parameters from an external binary representation would also have an input cost.

The distinction between a returned handle and a full trace affects the worst step. In a chain of zero changes all real limits are zero. The last forward value can be followed by the return of the entire stack and the root's remaining $K$ empty levels. A demand to emit every such event before the next answer can require $\Omega(N+K)$ separate emissions on this step. O15 stores their logical effect.

### O16. A linear-space alternative

Partition preorder positions into contiguous blocks of length a power of two between $\sqrt{N+1}$ and $2\sqrt{N+1}$, rounded up as needed. There are $O(\sqrt{N+1})$ blocks. Keep the ordered summaries of §8.2 once per whole block, together with the per-parent structures. For signed points keep type-sum trees both for each individual position and for each block. This includes the aggregated subtraction and activation records at a parent, whose type list may be long. A partial-block probe visits positions and queries their type trees, without enumerating their leaves. Keep a pending minimum per parent and an aggregate per block.

For a range use the whole-block summaries and scan the positions in the at most two cut blocks. Finding the first qualifying parent in merged rank order, moving one slot, obtaining a positional count, or taking a signed prefix takes $O(\sqrt{N+1}\lambda)$ word operations. In whole blocks take the best among the matching local answers. In a cut block each visited position costs at most one local search of order $O(\lambda)$. Updates cost $O(\lambda)$ each. The queue service now costs $O(H\lambda)$ and uninserted row corrections cost $O(H\lambda)$ per spatial probe. Group and stack binary searches add a factor $O(\lambda)$. All block records are initialized lazily, or one at a block boundary as shape positions appear. Hence the alternative has
$$
 O(N+1)\text{ working words},\qquad
 O(\sqrt{N+1}\lambda^2)\text{ worst word operations per bit}.
 \tag{O16}
$$
This representation offers a space and latency tradeoff. The total-time bound in O2 was proved for the replicated indices of §8.2.

## 9. Lower bounds for maintaining information

### O17. One bit can change a linear chain of explicit minima

Take a forward anchor below the root with scale $c=h+2$, followed by $h\ge2$ negative edges on a chain. Assume $D\ge c$ and $d\ge D$. Fix the first $h-1$ drops to be 1. For the last drop use quotient zero and the two-bit remainder prefix $01$. The least possible last magnitude is 2. Appending a final 1 fixes it to 3. Both choices fit because $(h-1)+3=c$. The largest drop sum from each of the $h$ vertices from the anchor through the parent of the terminal leaf increases by one. Thus
$$
 \text{eager maintenance of a separate current minimum at each such vertex}
 \quad\text{can require }\Omega(h)\text{ rewrites for one bit}.
 \tag{O17}
$$
Here each minimum is explicitly stored in its own record and must be current without any decoding of a tag. The example does not lower-bound the cost of O8, which can represent all the changes by a range update.

For completeness the two full chains can also be obtained under the insertion rule of §10 when the indicated cells are available. Insert in chain order. Relative to $d$ the anchor rank is $12+c$. After $i$ unit drops the relative rank is $11+2c+10i$. These ranks strictly increase, while earlier vertices on the chain pay larger penalties at the next descending scale. The immediately preceding vertex pays 4 at a unit drop and at most 16 at the final drop. Its score exceeds the root score, including for $h=2$. The prescribed parent therefore wins. There are $h+1\le d$ real vertices and their scales in each tree are distinct.

### O18. Equal-length prefixes with different possible continuations

Consider a deterministic exact streaming recognizer with no rereading and fixed public parameters. If two live prefixes of the same length have a common continuation that completes one and leaves the other nonlive, their internal states must differ. A common input position, any already announced NeedMore answers and the public parameters cannot distinguish the two. The argument already applies to recognition, without a requirement to return the labels.

For this construction take $N=4m$, $m\ge1$, and a positive scale interval $[A,B']\subseteq[1,D]$ in one type band, with $A\equiv0$ and $B'\equiv7\pmod8$. Use $2m$ forward children of the root and a single negative leaf below each of them. In consecutive pairs of parents choose the drops
$$
 (u,A+B'-u),\qquad A\le u\le B',
$$
independently for each pair. Shape and signs are fixed. Each pair has the same length in the magnitude block since the remainders sum to 7 and the sum of the two quotients is $(A+B'-7)/8$. Stop just after the header. There are $(B'-A+1)^m$ such equal-length prefixes.

For one prefix, use the continuation assigning to each parent exactly its own prescribed drop as scale. The negative leaves then have scale zero. The parent scales all have the common type, and so do the negative magnitudes. Writing $j$ for the common type and $u_1,\ldots,u_{2m}$ for the first drop vector, the continuation is
$$
 \operatorname{un}(K+1-j)\,\operatorname{un}(2m)\,1^{2m}\,
 \operatorname{bin}_{w_j}(u_1)\cdots\operatorname{bin}_{w_j}(u_{2m})\,(10)^{2m}.
$$
Each parent has start count 1, its sole child being negative of type $j$. It has no forward group. Given two different prefixes, some coordinate of the second drop vector exceeds the corresponding coordinate of the first, since the pair sums agree. Use the first continuation on both. On the second it forces a negative leaf below zero. In particular it cannot be a live prefix with a different schedule. The root has all its forward children marked at the common level and the transmitted values bind them in child order.

Thus a recognizer for $\mathcal W$ requires at least
$$
 m\log_2(B'-A+1)\ \text{bits of state},
 \qquad\text{hence }\Omega(N\log(D+1))\text{ for bands of length }\Theta(D).
 \tag{O18}
$$
The asymptotic statement is for $N=4m$ and large $D$. One can take a long subinterval in the upper half of $[1,D]$ as in §10.3 and round the ends inward to the two prescribed residues. The construction concerns well-formed completions. It imposes no maximizing-parent requirement.

## 10. Obtainability of completed trees and a separate streaming obstruction

### 10.1. O19. A precedence graph on the completed tree

Let the path supply $\nu_l$ different available cell names of scale $l$ for $0\le l\le D$. A name belongs to a single scale, and distinct names at the same scale have the same effect on parent selection. Insertion is allowed up to size $d$. At a step the virtual root and every previously inserted real vertex compete. The first maximizer in current preorder is chosen, and the new site is appended as that parent's last child. Define
$$
 P(t)=\begin{cases}0&t\le0,\\2^{t+1}&t>0,\end{cases}
 \qquad
 K_x(y)=\bigl(R_y-P(\ell_y-\ell_x),-\pi(y)\bigr)
$$
with larger lexicographic key preferred. The root key is $(d,0)$. The order component uses the final preorder of the proposed tree. For a completed candidate, require well-formedness, $N\le d$, and
$$
 \#\{x\ne o:\ell_x=l\}\le\nu_l\qquad(0\le l\le D).
$$
If actual names are specified, also check that they are available, distinct and at their stated scales.

For every real $x$ compare the designated parent $p_x$ with the root. Reject if $K_x(o)>K_x(p_x)$. Build a directed graph on the real vertices by imposing the following precedences.

1. Put $p_x\to x$ when $p_x$ is real.
2. Put the immediate previous sibling of $x$ before $x$ whenever it exists. These arcs imply all earlier-sibling precedences.
3. For each real $y\notin\{x,p_x\}$ with $K_x(y)>K_x(p_x)$ put $x\to y$.

Then
$$
 U\in\mathcal O
 \quad\Longleftrightarrow\quad
 \text{the stated checks pass and the precedence graph is acyclic}.
 \tag{O19}
$$

**Necessity.** Every history respects parent and sibling precedence. Once a vertex is present its depth, scale, entering change and rank are fixed. The last-child rule preserves relative preorder on old vertices even if it inserts a new vertex before some old ones. The root is always present. A better real competitor could not have been present when $x$ was inserted. This includes an earlier vertex tied in score with the designated parent. The history consequently orders every arc forward.

**Sufficiency.** Choose distinct names independently at each scale using the capacity bounds. Take a topological ordering of the graph. At each step the vertices present are ancestor closed and the children already present at each parent form an initial segment of the proposed list. Inductively they have the proposed addresses, all data used in the ranks and the induced relative preorder. The designated parent is present. The root check and the competitor arcs exclude any present vertex with a larger key. This includes all tie decisions. The next insertion must therefore choose the designated parent, and its appended child occupies exactly the next intended slot. Induction gives the entire tree. The graph uses the completed shape and scale data only. It is a mathematical decision criterion, with no construction of a history needed by the online tests of §§3–8.

**Auxiliary illustrations of the graph checks.** Assume $D\ge4$ and supply at the indicated scales. After a root child of scale 4 the score of that child at scale 1 is $d+16-2^4=d$. The root wins the tie. The ordered root children of scales 4 and 1 are obtainable with those cells, while the chain with the same successive scales fails the root comparison. Prescribing root children of scales 0 then 4 gives the sibling arc from the first child to the second. The scale-zero child would beat the root at 4 by 12, forcing the reverse arc. The scale-four child would score $d+16-32<d$ at zero. Thus omitting sibling precedence would leave an acyclic graph and admit the reversed insertion order, which produces a different ordered tree.

### 10.2. O20. Distinguishable prefixes even among obtainable completions

Fix the public parameters, including the path, throughout each comparison. Assume a positive interval $[A,B']$ of a single type $j$, with the required scale supplies. We first work with $N=2m+1$, $m\ge1$. Put
$$
 g=\lceil\log_2(2d+25)\rceil,\qquad
 M=\left\lfloor\frac{B'-A}{2gm}\right\rfloor\ge2 .
$$
Give the root the ordered children $p_0,\ldots,p_m$. Let $p_0$ be a leaf and give every $p_i$, $i\ge1$, one forward leaf $f_i$. Give these parents scales
$$
 c_0=A+2gmM,\qquad
 c_i=A+2g\bigl((m-i)M+t_i\bigr),\quad
 0\le t_i<M,\quad 1\le i\le m .
$$
They lie in $[A,B']$, with $c_{i-1}-c_i\ge2g$. The header is common, all signs are forward, the root start is fixed and its first group selects all root children. All parents have incoming type $j$ and their root-group values have width $w_j$. Stop just after those values, before the first nonleaf child start. All $M^m$ prefixes have the same length.

For every prefix one possible completion uses change 1 on each $f_i$. To distinguish two prefixes, take the first differing coordinate $i$ and name the prefix with the smaller scale there the first one. The preceding scale $c_{i-1}$ is common. On the first prefix use
$$
 \delta_i=c_{i-1}-g-c_i,\qquad
 \delta_l=1\quad(1\le l\le m,\ l\ne i)
$$
as the leaf changes. The special change is at least $g$, and its target is exactly $c_{i-1}-g$. All targets lie in the interval, all chosen scales are distinct and each leaf change is positive and at most $c_0$. Thus its type is at most $j$. Each nonleaf parent receives its unique child within its own call, using the start for that child's type and one singleton forward group. There are no remaining open edges after these calls. More explicitly, for change $\delta_l$ put $k_l=\operatorname{kind}(\delta_l)$. The child call contributes $\operatorname{un}(j+1-k_l)\,101\,\operatorname{bin}_{w_{k_l}}(\delta_l)$, where $101$ encodes length one and its one flag. Its later stages have no groups. Concatenating these words in child preorder gives a common continuation to try on both prefixes.

To check actual generation, insert $p_0$, then $p_l,f_l$ in that order for $l=1,\ldots,m$. Just before $p_l$, all older real vertices have scales at least $c_l+2g$. Just before $f_l$, all real competitors other than $p_l$ have scales at least the target plus $g$. This includes the special target and the ordinary target $c_l+1$. Every real vertex in this construction has depth at most two and relative rank $R_y-d\le24+2d$. A positive scale excess of at least $g$ gives penalty at least $2^{g+1}>24+2d$. Consequently the root wins at each $p_l$, and $p_l$ wins at its leaf since its unpenalized relative rank is $12+c_l>0$. The same proof gives the ordinary completion of every prefix. At least one available cell at each used scale suffices.

In the other prefix $c'_i-c_i\ge2g$. With the common continuation the target at $f_i$ would be at least $c_{i-1}+g$. If a scale exceeds $D$ the extension is impossible. Otherwise the preceding sibling $p_{i-1}$ is necessarily present before $f_i$ in any generating order. Both it and $p_i$ are unpenalized at this target, and $12+c_{i-1}>12+c'_i$. Thus the prescribed parent cannot win. The decision is independent of which histories might be tried. The same start and field widths prescribe these very changes on both sides because the entry types are identical and all the changes fit under their limits. If a feasibility check already fails earlier on the crossed input, that input is dead as well. No extension by further bits can change this obstruction.

For $N=2m+2$ with $m\ge1$, use the same construction with $B'+1\le D$ and add the fixed leaf $f_0$ of scale $c_0+1$ under $p_0$. Require supply there too. Insert it immediately after $p_0$. At that insertion $p_0$ is the sole real parent candidate. Its score $d+12+c_0$ beats the root at zero penalty. Its scale makes it a penalized competitor at all the later targets. Its call data are common to the two completions. The separation argument is unchanged.

For $N=2$, take one root child of scale $c$ in a positive single-type interval inside $[\lceil D/2\rceil,D-1]$ and give it one forward leaf. Stop after the root value. For two choices $c<c'$ take the continuation with change $D-c$. It is positive and at most $c$, hence fits within the common parent limit. At target $D$ the prescribed parent wins against the root without penalty. The same change on the other prefix exceeds $D$. The construction needs supply at $c$ and $D$. It gives as many distinguishable states as there are choices of $c$.

### 10.3. Physical supply and the asymptotic quantifiers in O20

We spell out the public path regime to which the lower bound applies. For fixed $4/15<\alpha<4/7$, use the path parameters
$$
 n=2^d,\quad t=4^{-d},\quad W=t^{\alpha/2},\quad
 K_{\rm path}=\left\lfloor10^{-4}d/\log_2d\right\rfloor,\quad
 b_{\rm path}^4=\frac{t\sqrt W}{dK_{\rm path}^2},\qquad
 m_b=\frac{n b_{\rm path}}{\sqrt W}.
$$
Here $d$ is sufficiently large that $K_{\rm path}>0$. This parameter is separate from the type cap. Choose dyadic sizes with $n\sqrt W/8<R\le n\sqrt W/4$ and $2^{18}dm_b\le Z<2^{19}dm_b$. Taking binary logarithms gives $\log_2 b_{\rm path}=-(1/2+\alpha/8)d+O(\log d)$ and $\log_2 m_b=(1/2+3\alpha/8)d+O(\log d)$. In particular
$$
 \log_2 R=(1-\alpha/2)d+O(1),\qquad
 \log_2 Z=(1/2+3\alpha/8)d+O_\alpha(\log d).
$$
Here $R$ is the block size and $Z$ the zone size. The smaller inner region of a path is disjoint from all the outer sibling subtrees used here. The largest sibling size $L_{\max}$ is $R/2$ on an ordinary path and $R/4$ on either exceptional path. The siblings have sizes $L_{\max},L_{\max}/2,\ldots,Z$. Hence
$$
 D=\log_2(L_{\max}/Z)
   =(1/2-7\alpha/8)d+O_\alpha(\log d),\qquad
 \nu_l=L_{\max}/2^l\ge Z\quad(0\le l\le D).
$$
In particular $D=\Theta_\alpha(d)$ and every scale needed above is supplied for all sufficiently large $d$. The scale ceiling $D$ and the root limit $K$ retain their different definitions.

The interval $[\lceil D/2\rceil,D-1]$ meets at most two type bands for large $D$. Indeed $D/(1+\lceil D/2\rceil)<2$, while consecutive boundaries for $1+\ell$ are a factor $Q$ apart. The longer piece has length $\Theta(D)$ and leaves room for $c_0+1$. Use this one public interval for every prefix of a fixed comparison.

Fix $0<\varepsilon<1$ and a constant $C>0$. For all sufficiently large $d$ and **every integer** $2\le N\le\min(d,Cd^{1-\varepsilon})$, the deterministic one-pass state lower bound for exact prefix recognition of the obtainable language is
$$
 \boxed{\Omega_{\alpha,\varepsilon,C}\bigl(N\log_2(d+1)\bigr)
       \text{ bits}.}
 \tag{O20}
$$
For $N\ge3$ use $m\ge N/4$ in the appropriate parity case. Since $g=O(\log(d+1))$, the ratio inside the floor defining $M$ is at least a positive constant times $d^\varepsilon/\log(d+1)$. Eventually $M\ge2$ and $\log_2 M=\Omega_{\alpha,\varepsilon,C}(\log_2(d+1))$. The common-continuation argument gives at least $M^m$ states. For $N=2$ the separate construction gives $\Theta_\alpha(d)$ choices. These lower bounds are for recognizers even when the input position is known. They need no ability to reconstruct the output tree from the state.

The restriction $N\ge2$ is material. On the supplied path with $N=1$ the single edge is forward and every allowed scale has a name. For fixed public parameters a recognizer can store the unary start count, check the unique singleton mask and compare the value online with the lower and upper bounds of the indicated type clipped to $D$. Only a position and two three-way comparison results are needed in addition to the type and field indicator. This gives $O((K+1)^2)$ states, as the sum of the widths over types is of that order. The empty shape requires no data bits. No analogous small-state assertion is being made for outputting a whole scale value or for arbitrary sparse sets of supplied scales.

## 11. Mathematical checks and scope

### 11.1. Corrections incorporated in these statements

The initial interval tests require nonempty integer domains, and the gap in O4 first appears at $2Q-2$. O13 checks width and nonemptiness before shifting. O14 counts recovered internal edges at active endpoints and represents each negative leaf by signed records with its activation correction. O15 operates at complete starts and completely read stages, with no child entry during a frozen scan. The operation counts include incremental indexing, one exposed pending minimum per parent, and the service and query costs of the correction rows. O20 specifies the entire range starting at $N=2$ and distinguishes it from the one-edge case.

The status of these statements concerns the corrected mathematical arguments. The following two sets of checks are reported separately. The counts describe earlier finite checks and were not rerun in preparing this text. Their populations differ. They are evidence for boundary conditions and do not prove the general results.

### 11.2. Author's earlier checks

| Check | Reported population or outcome |
|---|---:|
| Local interval and minimum-witness cases | 87,219 |
| False positives when the empty-interval check was omitted, within that comparison | 1,747 |
| Canonical words in nine small parameter settings, including reduced test bases | 3,214 |
| Proper prefix states examined | 25,868 |
| Proper prefix states with one or two live next bits, respectively | 22,663 and 3,205 |
| Further trees with four tails per tree | 600 trees, 2,400 readings |
| Queue arrival streams | 59,191 |
| Completed trees tested against insertion enumeration | 52,870 |
| Insertion scale words and distinct obtainable trees | 1,881 and 1,776 |
| Obtainable trees with multiple histories in that comparison | 98 |
| O18 prefixes and pair comparisons | 272 and 32,760 |
| O20 prefixes and pair comparisons | 77 and 784 |
| O20 crossed continuations separated by a competitor or by the ceiling | 760 and 24 |

### 11.3. Separate independent written review

The earlier independent review reported a pass for O1–O20 after the corrections listed above. It supplied a separate derivation of the one-row arrival bound and the estimate $\sum_t r_t\le N$ via the $J/H$ bound on steps with a nonempty remainder. The subsequent full-text audit corrected the intermediate bound in O21 and confirmed this estimate.

| Independent check | Reported count |
|---|---:|
| O3 and O4 local cases | 588,750 |
| Canonical words | 17,884 |
| Prefix states | 145,200 |
| Bit checks by position | 658,827 |
| Trees compared under direct recursion and silent-step omission | 18,149 |
| Completed trees in the O19 check | 35,435 |
| O20 pairs at the actual base $Q=65{,}536$ | 780 |

### 11.4. Reference versions and dependencies

The following local research texts fix conventions. The descriptions of the design notes are in English. Hashes are SHA-256 digests of the complete reference files.

| Reference | Use here | SHA-256 |
|---|---|---|
| Sharp logarithmic bounds for hard randomized Stacey sampling by coding obtainable trees | §§1.1, 2.1–2.2, 5.1–5.3 and 6.1–6.6, path scales, insertion and the word | c7a01bdd1dfa2bdab5c8d95c91ac44212c94f345fbfb2de4971f38af918553d6 |
| Static Count design | §§2–4 and 8, components, stage limits and separate field charges | 04e82574d8988a1f1c3e5319b85150774145e00942429e650e6290e799ba0119 |
| Local mask parsing and canonical serialization design | §§2, 7–11, ordered flags, values, exact tails and header convention | de882b3ec347f19f1027cfed3df51077002e812f8c4a65519803433d9ca5d332 |
| Stage 4 View design | §§2–9, known data, occupied groups and the sign split | c91ea3c672ce7405f58b4d07a12eb1808dd051d03904ece2dfb13fada819f79b |
| Gap compression preserves the groups of a scale tree | §§1–3, 5–6, static conventions and the scope of the short suffix bound | 89668ef78c78dace4fff02635a610c747f75c61b0f78860ee23a17bd9023200a |

The local definitions for growth, type and limits appear in N2Growth, N2Edge and N2Owner. N2ViewData specifies the stage snapshot and N2ViewDispatch separates the signs and the static ownership conditions. BKBits, BKFixed, BKStage, BKSigns and BKHeader supply the corresponding local word conventions. Their use here is by inspection of the definitions. The analytical test may reject an impossible prefix earlier than a batch field parser. The data-structure bounds concern the analytical procedure specified here.

### 11.5. What remains open

The previously corrected sequential-execution arguments E1–E12 have a separate written review. The original text of the earlier recursive design R1–R17 still awaits full review. This paper gives its own reference execution and completion argument for the public well-formed language. It does not certify a complete implementation of that earlier design. O19 is a completed-tree criterion only. The shared state of a partially specified family of precedence graphs is outside its hypotheses. O20 proves a lower bound and leaves a fast online test with obtainability constraints open.

Formal implementation and verification of the online test, full recursive tree decoding, the connection to the weighted Kraft estimate and the complete N2 development remain on hold. In particular the elementary horizon in §1.3 gives no sharp weighted coding estimate. No new insertion-history software is part of this work. The independent full-text mathematical audit is complete, and this version includes the correction to O21. The manuscript is unrefereed and unverified in Lean. No external primary-source or priority check has been made.
