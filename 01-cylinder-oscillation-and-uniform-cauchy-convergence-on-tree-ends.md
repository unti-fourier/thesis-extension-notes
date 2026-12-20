# Cylinder oscillation and uniform convergence on the ends of a rooted tree

*Work in progress · 19 December 2026*

**Status.** The mathematical argument and the English text have passed an independent written check. This draft is unrefereed and has not been verified in Lean. Priority is unassessed.

**Question.** Suppose finite truncations of a rooted tree carry continuous centre functions whose values agree at every vertex retained from an earlier stage. When do the truncated functions converge uniformly on the compact space of vertices and ends?

If every vertex lies on an infinite ray, uniform convergence on the whole base is equivalent to the uniform Cauchy property on the ends. The Cauchy moduli on the whole base and on the ends agree after taking the supremum over both stage indices in a tail. Even on the binary tree, the end functions can be constant at each stage, or can converge pointwise to zero, while the full sequence has no continuous limit. Terminal leaves permit failure even when the end functions are identically zero at every stage. We give examples at the true critical error in the fully split Stacey model.

## 1. Truncations and norms

Let $T$ be an infinite locally finite rooted tree with vertex set $V$, root at depth zero and end space $X$. An end is an infinite ray from the root. In $L=V\sqcup X$ each vertex is isolated. The cylinder $U_v$ contains $v$, all its descendants and all ends passing through $v$. The cylinders along an end form its neighbourhood base. Write $[v]=U_v\cap X$.

Each level is finite by induction. Let $V_{\le n}$ be the finite discrete space of vertices of depth at most $n$. The map $\pi_n:L\to V_{\le n}$ fixes those vertices and sends every longer path to its depth-$n$ prefix. Its fibres are singletons at depths below $n$ and clopen cylinders at depth $n$. A compatible sequence of prefixes either stops at a vertex or follows an infinite ray. Thus $L$ is the inverse limit of the finite truncations, with the topology just described. It is compact metrizable, and $X$ is closed.

The target is the closed **Euclidean** disc $K=\{z\in\mathbb R^2:\|z\|_2\le1\}$. For distances, diameters and approximation errors use the **maximum norm** $|z|_\infty=\max(|z_1|,|z_2|)$. Write $\|h\|_Y=\sup_{x\in Y}|h(x)|_\infty$ and $\operatorname{osc}_A h=\operatorname{diam}_\infty h(A)$.

Take maps $F_n:V_{\le n}\to K$ with
$$
 F_{n+1}|_{V_{\le n}}=F_n,\qquad
 u_n=F_n\circ\pi_n,\qquad g_n=u_n|_X. \tag{1}
$$
In particular, the values at depth $n$ itself are retained at stage $n+1$. Each $u_n$ is continuous. The functions $g_n$ record the values at depth $n$ along the rays.

## 2. What the ends detect

**Proposition.** Suppose every vertex of $T$ lies on an infinite ray. For $k\ge0$ put
$$
 D_k=\sup_{m,n\ge k}\|g_m-g_n\|_X,\qquad
 \Omega_k=\sup_{n\ge k}\max_{|v|=k}\operatorname{osc}_{U_v}u_n.
$$
Then
$$
 \boxed{\sup_{m,n\ge k}\|u_m-u_n\|_L=D_k,\qquad
        D_k\le\Omega_k\le2D_k.} \tag{2}
$$
Consequently $\Omega_k\to0$, the uniform Cauchy property of $(g_n)$ on $X$, and uniform convergence of $u_n$ to a continuous function on $L$ are equivalent.

*Proof.* Fix $m\ge n$. The precise comparison for this pair is
$$
 \|u_m-u_n\|_L
   =\max_{n\le j\le m}\|g_j-g_n\|_X. \tag{3}
$$
At a vertex of depth less than $n$ the two values agree. A vertex of depth $j$ between $n$ and $m$ extends to a ray $\xi$, so the difference there is $g_j(\xi)-g_n(\xi)$. Longer paths give the case $j=m$. Conversely, every such difference occurs at the depth-$j$ prefix of $\xi$ by (1). Taking the supremum in (3) proves the equality in (2). It also yields
$$
 \sup_{m\ge k}\|u_m-u_k\|_L=\sup_{m\ge k}\|g_m-g_k\|_X.
$$
Intermediate depths in (3) matter even if $g_n=g_m$.

For $|v|=k$ and $n\ge k$, the same extension argument gives
$$
 u_n(U_v)=\{g_j(\xi):\xi\in[v],\ k\le j\le n\}. \tag{4}
$$
All these values are within $D_k$ of the common value of $g_k$ on $[v]$. This proves the upper bound. For the lower bound, take two depths $m,n\ge k$ on one ray. Both values occur in the same depth-$k$ cylinder at stage $\max(m,n)$. Taking suprema proves (2). Completeness of $C(L,K)$ proves the equivalence. $\square$

In particular, if all $g_n$ coincide, (2) gives zero oscillation. More generally, equicontinuity of the family $(g_n)$ together with pointwise convergence suffices. For each $\epsilon>0$, cover the compact space $X$ by finitely many neighbourhoods on which every $g_n$ varies by less than $\epsilon/3$. Pointwise Cauchy convergence at one point of each neighbourhood now gives $D_k\le\epsilon$ for all sufficiently large $k$.

## 3. Critical centres and the quantifiers on the data

Each $x\in L$, including every end, has two tips. A prescription $p\in\mathcal D=(K\times K)^L$ assigns values $p_x^\pm$ without any regularity assumption. Use
$$
 \delta(p,p')=\sup_{x\in L,\,\sigma=\pm}|p_x^\sigma-{p'}_x^\sigma|_\infty,
 \qquad B=[-1,1]^2.
$$
Define the punctured cluster set and the admissible centres by
$$
 \begin{aligned}
 C_p(x)&=\bigcap_{U\ni x}
   \overline{\{p_y^\sigma:y\in U\setminus\{x\},\ \sigma=\pm\}}^{\,K},\\
 E_x^\sigma(p,r)&=K\cap(p_x^\sigma+rB),\\
 S_x(p,r)&=\tfrac12\big(E_x^+(p,r)+E_x^-(p,r)\big)
                \cap\bigcap_{a\in C_p(x)}(a+rB),\\
 r_p&=\sup_{x\in L}\min\{r\in[0,1]: S_x(p,r)\ne\varnothing\}.
 \end{aligned} \tag{5}
$$
The sum in (5) is the Minkowski sum. Here $U$ runs over open neighbourhoods in the full base $L$. At an isolated vertex the cluster set is empty and adds no constraint. The local minima exist by compactness of the realized tip pairs, and zero works at radius one. A critical centre is a continuous $f:L\to K$ with $f(x)\in S_x(p,r_p)$ everywhere.

**Passing a rule to the limit.** Let $F_n:\mathcal D\to K^{V_{\le n}}$ satisfy (1) for each prescription, with $u_{n,p}=F_n(p)\circ\pi_n$ and $g_{n,p}=u_{n,p}|_X$. Assume a common bound
$$
 \|F_n(p)-F_n(p')\|_{V_{\le n}}\le C\delta(p,p').
$$
Under the ray hypothesis of §2, suppose $D_k(p)\to0$ for each $p$. The whole sequence $u_{n,p}$ then converges uniformly on $L$ to a continuous $f_p$. Comparing the same stages for $p,p'$ and passing to the limit gives $\|f_p-f_{p'}\|_L\le C\delta(p,p')$. The rate of convergence may depend on $p$. For critical feasibility it suffices in addition that, for each $p,x$,
$$
 \operatorname{dist}_\infty(u_{n,p}(x),S_x(p,r_p))\longrightarrow0,
$$
since the set on the right is closed. The radius in this condition is computed on $L$. A finite discrete truncation taken by itself always has critical radius zero.

**The rule used below.** On the entire prescription space take
$$
 F_n(p)(v)=\tfrac12(p_v^++p_v^-)\qquad (|v|\le n). \tag{6}
$$
The triangle inequality gives the bound above with $C=1$, and (1) holds. We verify feasibility at the true full-base radius for each specified example. Rule (6) has no such guarantee for arbitrary prescriptions. For instance, set both labels to $e_1=(1,0)$ at one end and all other labels to zero. The end has cluster set $\{0\}$, so its centre must be within $r$ of both $0$ and $e_1$. This forces $r\ge1/2$, and the constant centre $e_1/2$ works. Every pullback in (6) vanishes at this end and fails its constraint at $r_p=1/2$.

**Checking the affine error in the examples.** For completeness, let $\widehat L=L\times\{0,+1,-1\}$ be the split space. The tips $(x,\pm1)$ are isolated. Take the sets
$$
 \{(x,0)\}\ \cup\ ((U\setminus\{x\})\times\{0,+1,-1\})
$$
as a neighbourhood base at $(x,0)$, where $U$ runs over open neighbourhoods of $x$ in $L$. Use the real continuous functions with the midpoint identity $2h(x,0)=h(x,+1)+h(x,-1)$. Their state space consists of positive unital linear functionals with the weak-star topology. Write $j_0,j_\pm$ for evaluations. The error of a continuous affine map into $K$ is the supremum of its distances from $p_x^\sigma$ at the states $j_\sigma(x)$.

If $y_i\to\xi$ with $y_i\ne\xi$ and $\xi\in X$, then $j_{\sigma_i}(y_i)\to j_0(\xi)$ for any signs $\sigma_i$ by the split topology. The value of any continuous competitor at $j_0(\xi)$ must lie within its uniform error of every member of $C_p(\xi)$. Two such labels at distance two force error at least one even with a free centre. Conversely, any $u_n$ below realizes both tips at each $x$ with the same value $u_n(x)$. Indeed, its finitely many clopen level sets give a partition of $L$. Lift their indicators by the projection $\widehat L\to L$. A state evaluates these indicators to nonnegative weights summing to one. The corresponding convex combination of the values of $u_n$ is a continuous affine map into $K$ with the stated evaluations. Together with the two cluster labels at distance two, an error bound of one for $u_n$ therefore proves optimality among all continuous affine maps.

## 4. Two examples on the full binary tree

Let $V=\{0,1\}^{<\mathbb N}$ include the empty word and let $X=\{0,1\}^{\mathbb N}$. Write $e_2=(0,1)$. Fix $0<t\le1$. For a set $A\subset V$ take
$$
 (p_x^+,p_x^-)=
 \begin{cases}
 (te_1,te_1)&x\in A,\\
 (e_2,-e_2)&x\in V\setminus A,\\
 (0,0)&x\in X.
 \end{cases} \tag{7}
$$
In both choices of $A$ below, each ray has arbitrarily deep prefixes outside $A$. Hence every end has both $e_2$ and $-e_2$ as cluster labels, forcing $r_p=1$ and affine error at least one.

Rule (6) gives
$$
 g_n(\xi)=te_1\,\mathbf 1_{\{\xi|_n\in A\}},
$$
where $\xi|_n$ is the depth-$n$ prefix. We have $u_n(L)\subseteq\{0,te_1\}$. Both possible values have maximum-norm distance at most one from **every** label in (7), since $|te_1\pm e_2|_\infty=1$. The Euclidean distance in this last comparison would be $\sqrt{1+t^2}$. In particular the two tips may coincide at $u_n(x)$, and the cluster constraints hold. Every stage therefore gives a continuous critical centre and extends to a continuous affine map on the state space with the minimum uniform tip error one.

**Example 1. Constant functions at each stage.** Let $A$ consist of the vertices of odd depth. The end functions alternate between the constants $0$ and $te_1$. They are equicontinuous, yet $D_k=\Omega_k=t$ for every $k$. In particular $\|g_2-g_0\|_X=0$ while $\|u_2-u_0\|_L=t$ because of the vertices at depth one. This explains the intermediate depths in (3). Along every ray the stabilized vertex values alternate, so they admit no continuous extension to its end.

**Example 2. Pointwise convergence to a continuous function.** Let
$$
 A=\{0^j1:j=0,1,2,\ldots\}.
$$
These words are pairwise incomparable under the prefix order. Every ray meets $A$ at most once, so $g_n(\xi)\to0$ for all $\xi$. But $\|g_n\|_X=t$ for $n\ge1$. The rays $0^{n-1}10^\infty$ tend to $0^\infty$, and their stage-$n$ values differ by $t$ from the value at $0^\infty$. Equicontinuity fails. Again $D_k=\Omega_k=t$ for every $k$. The vertices $0^j1$ themselves approach $0^\infty$ with value $te_1$, while the vertices $0^j$ approach it with value zero. No continuous extension exists.

## 5. What terminal leaves can hide

Start with the full binary tree. Attach $d+1$ new terminal children to every original vertex of depth $d$. The tree is locally finite with unbounded degrees and the same Cantor end space. Keep the zero labels at every end. At each original vertex of even depth assign $(e_1,-e_1)$, and at each original vertex of odd depth assign $(e_2,-e_2)$. Assign $(te_1,te_1)$ at every new leaf, with $0<t\le1$.

At each end $\xi$ the four cluster labels $\pm e_1,\pm e_2$ force $r_p=1$ and $S_\xi(p,1)=\{0\}$. In fact the two opposite labels on each axis force the corresponding coordinate to vanish. The zero function attains error one.

Rule (6) gives $u_n=te_1$ on the added leaves of depth at most $n$ and zero everywhere else. This is feasible at radius one on the full base. At a retained leaf the error is zero, at an omitted leaf it is $t$, at the original vertices it is one, and at the ends it is zero. The construction in §3 again realizes these values on the state space.

Now $g_n=0$ for every $n$. Nevertheless, for each $k$ a new leaf of depth $k+1$ differs from its parent by $t$ at stage $k+1$. Consequently
$$
 \sup_{m,n\ge k}\|g_m-g_n\|_X=0,\qquad
 \sup_{m,n\ge k}\|u_m-u_n\|_L=\Omega_k=t.
$$
Taking one new leaf at each successive vertex along a ray gives a sequence converging to the end of that ray. The stabilized values on those leaves and on their parents differ by $t$. The end values in (4) miss the leaves because no end passes through them. In particular, the hypothesis on rays in §2 cannot simply be dropped.

**Scope.** The examples concern the passage from compatible finite truncations to a continuous limit. Each of the three examples in §§4–5 also admits the constant zero critical centre. The existence of a different selection rule on the full base is consistent with all three examples. The companion notes *Lipschitz selection of critical centres on the standard Cantor binary tree* (§§1 and 4) and *Lipschitz selection of critical centres on locally finite rooted trees* (Proof, “Insertion”) construct centres by a common interval insertion and fixed point iteration on the full base. The convergence criterion here concerns the particular pullbacks in (1).
