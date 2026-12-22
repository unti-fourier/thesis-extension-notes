# Sharp selection exponents on Stacey bases of finite height at least two

*Work in progress · 21 December 2026*

**Status.** The mathematical argument and the full English draft have passed an independent written check. This note is unrefereed and has not been verified in Lean. Priority and the optimality of the numerical coefficients are unassessed.

**Result.** Fix an integer $n\ge2$. On the fully split base of type $\omega^n+1$, with square target $K=[-2,2]^2$ and Euclidean errors, the sharp uniform selection exponents are $1/2$ for optimal centres and $1/4$ for best continuous affine maps. One rule realizes both upper bounds at the true minimum error. The coefficients obtained here grow at most polynomially in the finite height.

We first combine the feasible sets on each path and then use the same reference point at every intermediate node. A fixed binary grouping of each path respects its prefixes. For continuity at a node we control the entire subtree of a distant child, including all its internal limit points.

## 1. Base, prescriptions and bounds

Let $\mathbb N=\{1,2,\ldots\}$. The points of $X=X_n$ are the words $s\in\mathbb N^{\le n}$, with root $o$ the empty word. Write $|s|$ for depth and $X_s$ for the cone consisting of $s$ and its extensions. Leaves are isolated. At $|s|<n$ a neighbourhood basis consists of
$$
 \{s\}\ \cup\ \bigcup_{k\notin J} X_{sk},\qquad J\subset\mathbb N\ \text{finite},
$$
where $sk$ appends the single index $k$. Recursively each nontrivial cone is the one-point compactification of the disjoint sum of its child cones. The cones are clopen. The resulting space is countable, compact Hausdorff and second countable by these bases, hence metrizable. In the order model, a cone of remaining height one is a convergent sequence with its limit. Taking the countable ordered sum of the child blocks and adjoining the final point gives $\omega^h+1$ at each positive remaining height $h$.

We use the model of *Sharp exponents for free centres and affine maps on a two-level Stacey base*, §1, abbreviated below as the two-level note. A state in $\mathcal S_X$ consists of a Radon probability $\mu$ on $X$ and real coordinates $|w_s|\le\mu(\{s\})$. Use the weak topology against continuous functions on the first factor and the coordinatewise topology on the second. Set
$$
 j_0(s)=(\delta_s,0),\qquad j_\pm(s)=(\delta_s,\pm\mathbf1_{\{s\}}).
$$
Every point, including every limit, carries two tips. Each tip is isolated relative to the set of all tips by its signed coordinate. The labels $p_s^\pm\in K$ are arbitrary. Neither label function needs to be continuous on $X$.

Write $|\cdot|$ for Euclidean vector norm and $\|\cdot\|_\infty$ for its uniform norm. Define
$$
 \delta=\sup_{s,\sigma=\pm}|p_s^\sigma-{p'}_s^\sigma|,\qquad
 r_p=\inf_F\ \sup_{s,\sigma=\pm}|F(j_\sigma(s))-p_s^\sigma|,
$$
where $F$ ranges over all continuous affine maps $\mathcal S_X\to K$. Its centre is $F\circ j_0$. There is no prescribed centre.

**Theorem.** Put
$$
 \begin{aligned}
 m&=n-1,\qquad d=\lceil\log_2 m\rceil,\qquad P_n=m\,10^d,\\
 A_n&=160\sqrt2\,(P_n+\sqrt2)+3\sqrt6,\\
 B_n&=\sqrt{6A_n}+160\sqrt{A_n+\sqrt6}.
 \end{aligned} \tag{1}
$$
For each fixed $n$ there is a single rule $p\mapsto F_p$ on all prescriptions, attaining $r_p$ at every input. With $f_p=F_p\circ j_0$ it satisfies, for every pair $p,p'$,
$$
 \|f_p-f_{p'}\|_\infty\le A_n\sqrt\delta,\qquad
 \|F_p-F_{p'}\|_\infty\le B_n\,\delta^{1/4}. \tag{2}
$$
The second norm is over all states. For each fixed $n$ no larger exponent works for either problem, even if the optimal centre and the best map are selected separately.

At $n=2$ these coefficients are below $560$ and $4000$, and at $n=3$ they are below $5000$ and $12000$. Since $P_n\le10m^{\log_2 20}$, (1) gives polynomial upper bounds. This growth estimate concerns the construction. Whether coefficients uniform in the height can be obtained is left open. This note treats finite $n$ only.

## 2. A prefix estimate for a fixed binary grouping

We recall the operation from *Sharp exponents for free centres and affine maps on a three-level Stacey base*, §2, called the three-level note. For nonempty compact convex subsets $A,B$ of $K$, let
$$
 e(A,B)=\max_{a\in A}\operatorname{dist}(a,B),\qquad
 C(A,B)=\{b\in B:\operatorname{dist}(b,A)\le2e(A,B)\}.
$$
The set $C(A,B)$ is compact convex and contains a nearest point in $B$ to each $a\in A$. The following bounds and identities hold.
$$
 \begin{gathered}
 A\cap B\subseteq C(A,B)\subseteq B,\qquad
 C(A,B)=A\ \text{if }A\subseteq B,\\
 d_H(C(A,B),C(A',B'))\le10\big(d_H(A,A')+d_H(B,B')\big).
 \end{gathered} \tag{3}
$$
Here $d_H$ is Euclidean Hausdorff distance. The first two properties follow from the definition. For the last one put $u=d_H(A,A')+d_H(B,B')$, $e=e(A,B)$ and $e'=e(A',B')$. Then $|e-e'|\le u$. For $x\in C(A,B)$ choose $a\in A$ with $|x-a|\le2e$. Choose $y\in B'$ near $x$ and $a'\in A'$ near $a$ within the respective Hausdorff distances. Then $l=|y-a'|\le2e'+3u$. If $l>2e'$, move $y$ towards a nearest point in $B'$ to $a'$ by the fraction $(l-2e')/(l-e')$. The result lies within $2e'$ of $a'$, and this move costs at most
$$
 (l-2e')\frac{l+e'}{l-e'}\le3(l-2e')\le9u .
$$
This includes $e'=0$. For $l\le2e'$ use $y$ itself. Including the initial motion and reversing the comparison proves (3).

For an ordered list of $N=2^d$ sets, combine adjacent pairs using $C$, then repeat on the resulting list until one set remains. Denote this result by $\mathcal C_d$. At $d=0$ take the single input. Use the same grouping for every word and both prescriptions. The placement of parentheses matters even for segments on one coordinate axis. For $A=[-2,-1]$, $B=[-1,1]$ and $D=[-2,0]$ one obtains $C(C(A,B),D)=D$ and $C(A,C(B,D))=A$. In particular, appending $K$ to a list of three entries and using the four-entry grouping would change the second result. We fix all positions at the outset.

**Lemma (prefix estimate).** Let $V_1,\ldots,V_N$ be nonempty compact convex subsets of $K$. Write
$$
 U_j=\mathcal C_d(V_1,\ldots,V_j,K,\ldots,K),\qquad 1\le j\le N.
$$
All such sets are nonempty compact convex and satisfy $U_j\subseteq V_j$. For another list of the same length,
$$
 d_H(U_j,U'_j)\le10^d\sum_{i=1}^j d_H(V_i,V'_i).
 \tag{4}
$$
If $1\le j<t\le N$ and $e(V_j,V_i)\le\varepsilon$ for every $j<i\le t$, then
$$
 d_H(U_t,U_j)\le10^d(t-j)\varepsilon . \tag{5}
$$

**Proof.** First consider an exact extension. Replace every entry after $j$ by any compact convex subset of $K$ containing $V_j$. The result is exactly $U_j$ and lies in $V_j$. To see this, follow the binary groups containing position $j$, beginning at that position. The current result is a subset of $V_j$. If the group containing $j$ is the left child, its right sibling consists entirely of entries containing $V_j$. The sibling result contains $V_j$ by the intersection property in (3). Combining with it leaves the current result unchanged. If the group containing $j$ is the right child, the entire left sibling is unchanged, and combining with it produces a subset of the current result. Thus at each step the result agrees with the computation padded by $K$ and remains a subset of $V_j$. This proves the claimed inclusion and the exact extension identity.

At every binary combination the last estimate of (3) multiplies the sum of the two input variations by at most ten. Induction on $d$ gives (4), including for lists of length $N$ without padding.

To obtain (5), change only the entries $j<i\le t$ to
$$
 \widehat V_i=\operatorname{conv}(V_i\cup V_j).
$$
These compact convex sets stay in $K$. Each is within Hausdorff distance $\varepsilon$ of $V_i$, since the closed $\varepsilon$-neighbourhood of $V_i$ is convex and contains both sets. The changed computation returns $U_j$ by the exact identity. Comparing it with $U_t$ by (4) gives (5).

The invariant is one-sided before the computation and two-sided afterwards. A new entry may contain points at a fixed positive distance from the earlier set even when $\varepsilon=0$. Only the excess from the earlier set to each new entry is needed. Fixing the grouping and padding the missing positions ensure that the exact extension identity applies to every prefix.

## 3. Feasible means at a single global radius

For each node $s$ let $L_s$ be the set of limits of labels $p_{v_i}^{\sigma_i}$ along $v_i\to s$, $v_i\ne s$, with arbitrary signs. Define $\Phi_s(z)=\max_{a\in L_s}|z-a|$ with value zero when $L_s$ is empty. At a leaf this is zero. At every internal node,
$$
 \Phi_s(z)=\limsup_{k\to\infty}\ \sup_{v\in X_{sk},\,\sigma=\pm}|z-p_v^\sigma| .
 \tag{6}
$$
Indeed, a sequence tending to $s$ off $s$ eventually lies in its cone and leaves every finite collection of child cones. Conversely, labels approaching the limsup can be chosen from distinct child cones and have a convergent subsequence in $K$. This proves (6), including labels at the child roots and all deeper limits. Equivalently $L_s$ is the intersection of the closed label tails. Thus $\Phi_s$ is 1-Lipschitz in $z$ and changes by at most $\delta$ at fixed $z$ when $p$ changes to $p'$.

Let $E(a,r)=K\cap\overline B(a,r)$, where all balls are Euclidean. Use
$$
 \begin{aligned}
 r &= \sup_{s\in X}\ \min_{a^\pm\in K}
 \max\left\{|a^+-p_s^+|,\ |a^--p_s^-|,
 \Phi_s\left(\tfrac{a^++a^-}{2}\right)\right\},\\
 M_s &= \tfrac12\big(E(p_s^+,r)+E(p_s^-,r)\big),\\
 S_s &= M_s\cap\{z:\Phi_s(z)\le r\}.
 \end{aligned} \tag{7}
$$
Primes below denote the corresponding objects for $p'$. The minimum at each node exists by compactness. Every $S_s$ is nonempty compact convex. The zero pair gives $r\le2\sqrt2<3$ and comparison at the same pair gives $|r-r'|\le\delta$. The radius $r$ is used even on cones with a smaller local optimum. For any continuous affine competitor the realized mean at $s$ equals the midpoint of its two tip values. Along distinct points approaching $s$, either choice of tip converges to $j_0(s)$, so the cluster constraints in (7) are necessary. This proves $r_p\ge r$. Attainment will follow in §5.

We need two estimates from the three-level note, §3. Let $y,v$ lie in the same convex domain. Suppose $v$ satisfies a family of radius-$r$ closed ball constraints and $y$ satisfies the same constraints at radius $r+\eta$ with $\eta\ge0$. Then a feasible point on $[y,v]$ is within
$$
 W_r(\eta)=\sqrt{2r\eta+\eta^2}
$$
of $y$. Take $v$ if $|v-y|\le W_r(\eta)$. Otherwise use the fraction $t=W_r(\eta)^2/|v-y|^2$ towards $v$. The squared distance to every ball centre is at most $r^2+(1-t)(W_r(\eta)^2-t|v-y|^2)=r^2$. This covers zero radius and zero residual.

**Variation with the prescription.** With $R=\max(r,r')$ the uniform estimate is
$$
 d_H(S_s,S'_s)\le 2\delta+W_R(4\delta)\le16\sqrt\delta . \tag{8}
$$
Project a pair realizing $z\in S_s$ into the corresponding primed balls. Each projection stays in $K$ by convexity and moves by at most $\delta+|r-r'|\le2\delta$. The new mean $y$ lies in $M'_s$ and satisfies $\Phi'_s(y)\le r+3\delta\le r'+4\delta$. Apply the ball estimate in $M'_s$ towards a point of $S'_s$ and reverse the roles. The last bound uses $\delta\le4\sqrt2<6$ and $2\sqrt6+\sqrt{120}<16$.

**Variation over a whole child cone.** Fix $p$ and an internal node $s$. Set
$$
 \eta_{s,k}=\sup_{a\in S_s,\,v\in X_{sk},\,\sigma=\pm} (|a-p_v^\sigma|-r)_+,
 \qquad g_r(\eta)=\eta+W_r(2\eta).
$$
Then
$$
 \eta_{s,k}\longrightarrow0,\qquad
 \sup_{v\in X_{sk}} e(S_s,S_v)\le g_r(\eta_{s,k}). \tag{9}
$$
For the first assertion, a failure gives witnesses with a fixed positive violation in distinct child cones. Take a subsequence on which the means converge in $S_s$ and the labels converge in $K$. The limiting label belongs to $L_s$ and violates feasibility of the limiting mean. For the second assertion take any $a\in S_s$ and $v\in X_{sk}$. All labels in this clopen neighbourhood of $v$ are within $r+\eta_{s,k}$ of $a$. This includes the two labels at $v$ and the bound passes to every cluster label at $v$. Project $a$ into the two balls at $v$. Their mean lies in $M_v$ within $\eta_{s,k}$ of $a$ and has cluster excess at most $2\eta_{s,k}$. Apply the ball estimate towards any point of $S_v$ inside $M_v$. The resulting bound is independent of the depth and of the remaining indices of $v$.

## 4. Choosing points from the root after combining the sets

For a nonempty compact convex planar set $A\subseteq K$, let $b(A)$ be the centre of its axis-parallel bounding rectangle. Then $b(A)\in A$. To see this translate the rectangle centre to zero. For any linear functional choose a coordinate maximizing the absolute coefficient times the corresponding half-width. At the appropriately signed extreme of this coordinate in $A$ the functional is nonnegative, since the other coordinate can subtract at most that much. Separation gives membership, also for degenerate rectangles. The coordinate extrema give $|b(A)-b(A')|\le\sqrt2\,d_H(A,A')$.

Use the selector $T(A,q)=b(C(\{q\},A))$ for $q\in K$. It belongs to $A$, fixes $q$ when $q\in A$, and satisfies
$$
 |T(A,q)-q|\le2\operatorname{dist}(q,A),\qquad
 |T(A,q)-T(A',q')|\le10\sqrt2\big(d_H(A,A')+|q-q'|\big) . \tag{10}
$$
These follow from (3). We now separate the set and point choices.

**Set choice.** Use $d$ from (1) and $N=2^d$. For each internal word $s$ of depth $j\ge1$ write $s|i$ for its prefix of length $i$ and set
$$
 U_s=\mathcal C_d(S_{s|1},\ldots,S_{s|j},K,\ldots,K),\qquad U_o=K .
$$
There are exactly $N$ positions, with $K$ in each position after $j$. For $n=2$ there is only one position. For $n=3$ there are two, giving the parent and child restriction of the three-level note, §4. We have $U_s\subseteq S_s$ for $s\ne o$. By (4) and (8),
$$
 d_H(U_s,U'_s)\le16P_n\sqrt\delta. \tag{11}
$$
For $s\ne o$ and any internal descendant $v\in X_{sk}$, every added prefix is itself in $X_{sk}$. Thus (9) and (5) give
$$
 d_H(U_v,U_s)\le P_n g_r(\eta_{s,k}). \tag{12}
$$
This estimate compares $v$ directly with $s$. It uses no convergence rate at the intervening nodes.

**Point choice.** Set $q=b(S_o)$ and $f(s)=T(U_s,q)$ at all internal nodes. In particular $f(o)=q$. Every internal choice uses the same top reference. At a leaf $v$ with parent $v^-$ define
$$
 \Pi(a,r,z)=a+\operatorname{proj}_{\overline B(0,r)}(z-a),\qquad
 f(v)=\tfrac12\sum_{\sigma=\pm}\Pi(p_v^\sigma,r,f(v^-)). \tag{13}
$$
The projection lies on the segment between $a$ and $z$. Thus $f(s)\in S_s$ everywhere, including the leaves.

**Continuity at every node.** When $s\ne o$ is internal and $v\in X_{sk}$ is internal, (12) and (10) give
$$
 |f(v)-f(s)|\le10\sqrt2\,P_n g_r(\eta_{s,k}).
$$
At $s=o$ the list defining $U_o$ has no genuine entries. Instead, for each internal $v\in X_{ok}$ adjoin $q$ by convex hull to each genuine entry in the computation of $U_v$. By (9) each change costs at most $g_r(\eta_{o,k})$ in Hausdorff distance since $q\in S_o$. The resulting set contains $q$ by the intersection property in (3). Its selected point is therefore $q$. Applying (4) and (10) proves exactly the same bound at the root.

For any leaf $v\in X_{sk}$, its parent is either $s$ itself or an internal point of that cone. Compare (13) with the projections of $f(s)\in S_s$. Each such projection lies within $\eta_{s,k}$ of $f(s)$, and projection is nonexpansive in its reference point. We conclude that at every internal $s$,
$$
 \sup_{v\in X_{sk}}|f(v)-f(s)|
 \le10\sqrt2\,P_n g_r(\eta_{s,k})+\eta_{s,k}\longrightarrow0. \tag{14}
$$
This is continuity in the stated topology for each fixed prescription. The threshold for $k$ may depend on the node and the prescription.

**Comparison between prescriptions.** The top reference moves by at most $16\sqrt{2\delta}$ by (8). Use (10) and (11) once at each internal node. In (13) changing the label costs at most $2\delta$ by translation and nonexpansiveness. Changing the radius costs at most $|r-r'|\le\delta$ by radial projection. Hence
$$
 \alpha=\|f-f'\|_\infty
 \le 10\sqrt2(16P_n+16\sqrt2)\sqrt\delta+3\delta
 \le A_n\sqrt\delta. \tag{15}
$$
The square root in the spatial estimate (9) is used for continuity at fixed data. It is never applied successively to the changes of selected centres between two prescriptions.

## 5. One realization step for the entire base

At every $s$, with $z=f(s)$, define
$$
 H_s=\{h:z\pm h\in K,\ |z\pm h-p_s^\pm|\le r\ \text{for both signs}\},
 \qquad h(s)=T(H_s,0).
$$
The set is nonempty by (7) and the feasibility of the chosen mean. Its target constraints give the box $|h_i|\le2-|z_i|$ and its two error constraints give Euclidean balls. In particular $H_s$ is a compact convex subset of $K$, as required in (10). This is the half-difference step of the three-level note, §5, applied only after all centres have been fixed.

Let $\tau_s=\max_{\sigma=\pm}(|f(s)-p_s^\sigma|-r)_+$. Then $\tau\in c_0(X_{\mathrm d})$, where $X_{\mathrm d}$ denotes the discrete index set of all nodes. Indeed, if infinitely many nodes reached a fixed positive threshold, compact metrizability would give a convergent sequence of distinct such nodes. A subsequence of witnessing labels would converge to a cluster label contradicting (7) by continuity of $f$. Since zero lies in the target box, the ball estimate of §3 and (10) yield
$$
 |h(s)|\le2\operatorname{dist}(0,H_s)\le2 W_r(\tau_s).
$$
Thus each positive norm threshold for $h$ is reached at only finitely many nodes in the whole base.

The realization is
$$
 F_p(\mu,w)=\int_X f\,d\mu+\sum_{s\in X} w_s h(s). \tag{16}
$$
The integral is continuous in each coordinate, and the sum has uniformly small tails since $\sum_s|w_s|\le1$ and $h\in c_0(X_{\mathrm d})$. Hence $F_p$ is continuous affine. On this countable base the weights $(\mu(\{s\})\pm w_s)/2$ are nonnegative and sum over both signs and all nodes to one. They express (16) as a convex average of the tips $f(s)\pm h(s)\in K$. Consequently $F_p$ takes values in $K$ and realizes error at most $r$. With the lower bound in §3 this proves $r_p=r$. The same weights show that the uniform distance between two realizations equals the supremum of their tip distances.

To compare two inputs let $D=2\alpha+\delta+|r-r'|$. Clip any $h\in H_s$ to the primed box. This moves $h$ by at most $\alpha$ because each changed half-width differs by at most the change in the corresponding centre coordinate in absolute value. The primed errors are then at most $r'+D$. Apply the ball estimate inside the primed box towards any point of $H'_s$ and reverse roles to obtain
$$
 d_H(H_s,H'_s)\le\alpha+W_R(D)\le8\sqrt D .
$$
Indeed $\alpha\le D/2$, $D\le24$ because $\alpha,\delta\le4\sqrt2<6$ and $|r-r'|\le\delta$, and $\sqrt6+\sqrt{30}<8$. By (15),
$$
 D\le (2A_n+2\sqrt6)\sqrt\delta,\qquad
 \alpha\le\sqrt{6\alpha}\le\sqrt{6A_n}\,\delta^{1/4}.
$$
Equations (10) and (16) now give
$$
 \|F_p-F_{p'}\|_\infty
 \le \alpha+\|h-h'\|_\infty
 \le \big(\sqrt{6A_n}+160\sqrt{A_n+\sqrt6}\big)\delta^{1/4}.
$$
This proves (2). Only this last half-difference step takes a square root of the centre displacement.

## 6. The two-level obstruction persists

Choose one cone $Y=X_s$ with $|s|=n-2$, taking $Y=X$ when $n=2$. It is a clopen copy of the two-level base. Extend prescriptions there by zero on the complement. The critical radius stays exactly the same. Restricting to states supported on $Y$ gives one inequality. For the other, extend any continuous affine $G$ on $\mathcal S_Y$ by
$$
 \widetilde G(\mu,w)=
 \begin{cases}
 aG(\mu|_Y/a,w|_Y/a),&a=\mu(Y)>0,\\
 0,&a=0 .
 \end{cases}
$$
This is affine by the weighted restriction formula. It is continuous at positive mass by clopenness, and at zero mass by boundedness. It stays in $K$ by convexity and $0\in K$. Its tip error on the complement is zero. Restriction therefore sends every global minimizer to a minimizer on $Y$ and cannot increase map distances or centre distances. The zero extension of inputs preserves their uniform distances.

Specifically, §6 of the two-level note gives one fixed prescription and, for each $j\ge1$, a family of single-row perturbations indexed by an infinite set of rows. Write
$$
 s_j=2^{-j},\qquad d_j=1-\sqrt{1-s_j^2},\qquad
 t_j=\sqrt{1-d_j^2},\qquad \delta_j=1-t_j=d_j^2/(1+t_j).
$$
All these critical errors are one. The distance from the fixed input to each perturbation in the $j$th family is $\delta_j$. For any single optimal choice at the fixed input and arbitrary optimal choices at the perturbations, the supremum of the displacements in that family is at least $d_j$ for centres and $\sqrt{2d_j}$ for maps. Indeed the fixed choice has tips tending to zero at the row limits along the infinite index set (for centres alone, the midpoint values tend to zero), while each changed row forces the tips $(-d_j,\pm s_j)$ in the coordinates of that example. The two lower bounds equal $\sqrt{1+t_j}\,\delta_j^{1/2}$ and $\sqrt2(1+t_j)^{1/4}\delta_j^{1/4}$ respectively. By the restriction argument the same lower bounds hold on $X_n$, proving sharpness in (2) even for comparison with one fixed prescription.

The exponent obstruction is inherited from a clopen subspace. The finite-height upper bound uses the exact extension identity of §2 together with the uniform directed excess in (9). The height-dependent coefficients in (1) give no limiting estimate for unbounded depth. Selection at countably infinite height remains outside the scope of the proof.
