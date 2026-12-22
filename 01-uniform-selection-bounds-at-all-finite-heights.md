# Uniform selection bounds for square-valued Stacey data at all finite heights

*Work in progress · 21 December 2026*

**Status.** The mathematical argument and the full English text have passed an independent written check. The note is unrefereed and has not been verified in Lean. Priority and the optimality of the numerical coefficients are unassessed.

**Result.** At every finite height $n\ge2$, one rule on all prescriptions selects a best continuous affine map at the true critical error. Its centre has a $1/2$-Hölder bound with coefficient $280$, and the map on the whole state space has a $1/4$-Hölder bound with coefficient $2800$. Both coefficients are independent of $n$.

The question about the coefficients comes from *Sharp selection exponents on Stacey bases of finite height at least two*, §1, called the finite-height note below. Its balanced grouping actually fails to have any modulus of continuity uniform in the height. Section 6 gives pairs for which that rule moves a centre by $3/64$ even though the input distances tend to zero and a common best map exists for each pair.

The new rule uses the possibility of realizing both tips at their midpoint. Where that is feasible, a midpoint test for metric projections gives a maximum of two errors at each step. Where it is infeasible, we can discard the incoming point and make a local choice. Near the transition, the least enclosing radius controls both choices.

## 1. Prescriptions and the common radius

For a finite integer $n\ge2$ let $X=X_n=\mathbb N^{\le n}$ with root $o$ the empty word and $\mathbb N=\{1,2,\ldots\}$. Write $X_s$ for the cone of words extending $s$, including $s$ itself. Leaves are isolated. At an internal word $s$ use the neighbourhoods
$$
 \{s\}\cup\bigcup_{k\notin J}X_{sk},\qquad J\subset\mathbb N\text{ finite}.
$$
Here $sk$ appends the single index $k$. Each cone is clopen. Recursively a nontrivial cone is the one-point compactification of the disjoint sum of its child cones. This gives the countable compact metrizable base of type $\omega^n+1$.

Use the fully split state model of the finite-height note, §1. A state $(\mu,w)\in\mathcal S_X$ consists of a Radon probability on $X$ and coordinates $|w_s|\le\mu(\{s\})$. Give the first coordinate the weak topology against continuous functions and the second the topology of coordinatewise convergence. Write
$$
 j_0(s)=(\delta_s,0),\qquad
 j_\pm(s)=(\delta_s,\pm\mathbf1_{\{s\}}).
$$
The target is $K=[-2,2]^2$. Write $|\cdot|$ for Euclidean distance from zero and $\|\cdot\|_\infty$ for the supremum of Euclidean norms on the indicated domain. The labels $p_s^\pm\in K$ on the two tips of every node are arbitrary, including at the root and all other limit points. Set
$$
 \delta=\sup_{s,\sigma=\pm}|p_s^\sigma-{p'}_s^\sigma|,
 \qquad r_p=\inf_F\sup_{s,\sigma=\pm}|F(j_\sigma(s))-p_s^\sigma|,
$$
where $F$ ranges over continuous affine maps $\mathcal S_X\to K$ with centre free.

**Theorem.** There is a choice $p\mapsto F_p$ attaining $r_p$ with $f_p=F_p\circ j_0$ such that
$$
 \|f_p-f_{p'}\|_\infty\le280\sqrt\delta,\qquad
 \|F_p-F_{p'}\|_\infty\le2800\,\delta^{1/4}.                 \tag{1}
$$
The same inequalities hold at every finite $n\ge2$. The input pair in each comparison is on the same base.

Let $L_s$ be the set of limits of labels along points tending to $s$ off $s$, with either sign allowed at each point. Put $\Phi_s(z)=\max_{a\in L_s}|z-a|$, with value zero for the empty set. At an internal node,
$$
 \Phi_s(z)=\limsup_{k\to\infty}\ \sup_{v\in X_{sk},\,\sigma=\pm}|z-p_v^\sigma|.
                                                               \tag{2}
$$
Indeed, a sequence tending to $s$ off $s$ eventually avoids each fixed finite collection of child cones. Conversely, near maximizers from distinct cones have a subsequence of labels converging in $K$. Thus (2) includes all descendants. At a leaf $L_s$ is empty. In particular $|\Phi_s(z)-\Phi'_s(z)|\le\delta$ for fixed $z$.

As in the finite-height note, §3, use one radius on the whole base. With $E(a,r)=K\cap\overline B(a,r)$ put
$$
 \begin{aligned}
 r&=\sup_s\min_{u^+,u^-\in K}
   \max\big\{|u^+-p_s^+|,\ |u^--p_s^-|,\ \Phi_s((u^++u^-)/2)\big\},\\
 M_s&=\tfrac12\big(E(p_s^+,r)+E(p_s^-,r)\big),\\
 S_s&=M_s\cap\{z:\Phi_s(z)\le r\}.
 \end{aligned}                                                \tag{3}
$$
Each minimum is attained, so $S_s$ is nonempty compact convex. We have $r\le2\sqrt2<3$ by the zero pair, $\delta\le4\sqrt2<6$ and $|r-r'|\le\delta$ by comparing the objectives at identical pairs. Every continuous affine competitor has the midpoint of its two tip values as centre at $s$. Along distinct nodes approaching $s$ either tip converges to $j_0(s)$. The cluster restrictions in (3) are therefore necessary and $r_p\ge r$. Section 5 gives the reverse inequality.

## 2. Estimates for local choices

We recall the estimates of the finite-height note, §§2–4, with the portions of their proofs needed here. Define, for $\eta\ge0$,
$$
 W_r(\eta)=\sqrt{2r\eta+\eta^2},\qquad g_r(\eta)=\eta+W_r(2\eta).
$$
In any convex domain suppose $v$ satisfies a family of closed ball constraints at radius $r$ and $y$ satisfies them at radius $r+\eta$. There is a feasible point within $W_r(\eta)$ of $y$ on $[y,v]$. Use $v$ if $|y-v|\le W_r(\eta)$. Otherwise move from $y$ towards $v$ by the fraction $t=W_r(\eta)^2/|v-y|^2$. The squared distance to each ball centre is at most
$$
 r^2+(1-t)\big(W_r(\eta)^2-t|y-v|^2\big)=r^2.
$$

Write $R=\max(r,r')$ and $d_H$ for Euclidean Hausdorff distance. The first consequence is
$$
 d_H(S_s,S'_s)\le2\delta+W_R(4\delta)\le16\sqrt\delta.          \tag{4}
$$
Project the two ends realizing a mean in $S_s$ onto the respective primed error balls. They stay in $K$ since each move is towards a label in $K$, and each move costs at most $2\delta$. The new mean in $M'_s$ has cluster error at most $r+3\delta\le r'+4\delta$. Apply the ball estimate inside $M'_s$ towards any point of $S'_s$, and interchange the inputs. For the numerical bound use $2\sqrt6+\sqrt{120}<16$.

Define
$$
 \Psi_s(z)=\max\{\Phi_s(z),|z-p_s^+|,|z-p_s^-|\}.
$$
The second consequence, for $a\in K$, is
$$
 \Psi_s(a)\le r+\eta\quad\Longrightarrow\quad
 \operatorname{dist}(a,S_s)\le g_r(\eta).                     \tag{5}
$$
Project $a$ into the two error balls. Their mean lies in $M_s$ within $\eta$ of $a$, with cluster error at most $r+2\eta$. Apply the ball estimate in $M_s$.

For nonempty compact convex planar $A\subseteq K$, let $b(A)$ be the centre of its coordinate bounding rectangle, and use
$$
 T(A,q)=b\big(A\cap\overline B(q,2\operatorname{dist}(q,A))\big),\qquad q\in K.
$$
The point $b(A)$ lies in $A$. Translate the rectangle centre to zero. For any linear functional, take the coordinate maximizing the absolute coefficient times the half-width and a point attaining the signed extreme in that coordinate. The other coordinate can subtract at most that much, so separation proves membership. This includes degenerate rectangles. The coordinate extrema give $|b(A)-b(A')|\le\sqrt2\,d_H(A,A')$. Consequently $T(A,q)\in A$ and
$$
 \begin{aligned}
 |T(A,q)-q|&\le2\operatorname{dist}(q,A),\\
 |T(A,q)-T(A',q')|&\le10\sqrt2\big(d_H(A,A')+|q-q'|\big).
 \end{aligned}                                                 \tag{6}
$$
For the second inequality put $u=d_H(A,A')+|q-q'|$ and $d'=\operatorname{dist}(q',A')$. A point in the first truncated set can be moved by at most $d_H(A,A')$ to $y\in A'$ with $\ell=|y-q'|\le2d'+3u$. If $\ell>2d'$, move towards a nearest point of $A'$ to $q'$ by the fraction $(\ell-2d')/(\ell-d')$. This reaches the second truncated set at an additional cost at most $3(\ell-2d')\le9u$, also for $d'=0$. Reversing the comparison gives (6).

## 3. One update with no growth in the inherited error

At each node define the set of centres for which the two tips can coincide,
$$
 D_s=\{z\in K:\Psi_s(z)\le r\}\subseteq S_s,\qquad
 t_s=\min_{z\in K}\Psi_s(z),\qquad c_s=\arg\min_{z\in K}\Psi_s(z).
$$
The function $\Psi_s$ tests the two current labels as well as all cluster labels. Its square satisfies, for $0\le\lambda\le1$,
$$
 \Psi_s((1-\lambda)y+\lambda z)^2
 \le (1-\lambda)\Psi_s(y)^2+\lambda\Psi_s(z)^2
       -\lambda(1-\lambda)|y-z|^2.                            \tag{7}
$$
This follows by taking the maximum after the squared distance identity for each label. A minimizer exists by compactness. Taking $y=c_s$, using minimality on the left and letting $\lambda\downarrow0$ gives
$$
 \Psi_s(z)^2\ge t_s^2+|z-c_s|^2\quad(z\in K).                  \tag{8}
$$
In particular $c_s$ is unique. Since $|\Psi_s(z)-\Psi'_s(z)|\le\delta$ and $t_s,t'_s\le2\sqrt2$, we have
$$
 |t_s-t'_s|\le\delta,\qquad |c_s-c'_s|\le\sqrt{12\delta}.
$$
Indeed, if $t_s\ge t'_s$ then $\Psi_s(c'_s)\le t_s+\delta$, giving $|c_s-c'_s|\le W_{t_s}(\delta)$ by (8). Interchange the inputs in the other case.

Given any incoming $q\in K$, choose
$$
 U_s(p,q)=
 \begin{cases}
 \operatorname{proj}_{D_s}(q),&t_s\le r,\\
 T(S_s,c_s),&t_s>r .
 \end{cases}                                                  \tag{9}
$$
The projection is Euclidean. Both outputs belong to $S_s$. In the second case a feasible mean exists, the two realized tips must differ, and the choice of mean is independent of $q$.

**Local comparison.** For any two prescriptions and any $q,q'\in K$,
$$
 |U_s(p,q)-U_s(p',q')|
 \le\max\{|q-q'|,\ 280\sqrt\delta\}.                          \tag{10}
$$

*Both sets $D_s,D'_s$ are nonempty.* Write $z,z'$ for the outputs and $d=|z-z'|$. We have $\Psi_s(z')\le r'+\delta\le r+2\delta$. By (7),
$$
 \Psi_s((z+z')/2)^2\le r^2+2(r+\delta)\delta-d^2/4 .
$$
If $d^2\ge8(R+\delta)\delta$, the midpoint belongs to both sets by the same argument for the primed data. The two projection inequalities tested at the midpoint yield
$$
 \langle q-z,z'-z\rangle\le0,\qquad
 \langle q'-z',z-z'\rangle\le0 .
$$
Thus $d^2\le\langle q-q',z-z'\rangle$ and $d\le|q-q'|$. Below the threshold we have $d\le\sqrt{72\delta}$. This test avoids taking a further square root of a Hausdorff estimate.

*Both sets are empty.* Equations (4), (6) and (8) give an output difference at most
$$
 10\sqrt2(16+\sqrt{12})\sqrt\delta < 280\sqrt\delta
$$
for $\delta>0$, and zero for identical data.

*Exactly one set is empty.* Suppose $t_s>r$ and $z'=U_s(p',q')\in D'_s$. Then $r<t_s\le\Psi_s(z')\le r+2\delta$. By (8), $|c_s-z'|\le W_r(2\delta)$. By (5) and (6) the unprimed output is within $2g_r(2\delta)$ of $c_s$. The sum is at most $38\sqrt\delta$, since $W_r(2\delta)\le6\sqrt\delta$ and $g_r(2\delta)\le16\sqrt\delta$. The other ordering follows by symmetry. This also treats the transition at $t'_s=r'$. No division by a radius or a positive slack is needed.

## 4. Continuity over entire cones

For a fixed prescription define
$$
 f(o)=U_o(p,0),\qquad f(v)=U_v(p,f(v^-))\quad(v\ne o),
$$
where $v^-$ is the parent. Equation (10) immediately gives the centre estimate in (1) by induction. Continuity in the base variable needs a separate estimate because the inputs at different nodes need not be close as prescriptions.

Suppose $a\in K$ and $\Psi_v(a)\le r+\eta$. Then for every $q\in K$,
$$
 |U_v(p,q)-a|\le\max\{|q-a|,\ W_r(\eta)+2g_r(\eta)\}.         \tag{11}
$$
When $D_v$ is nonempty let $z=\operatorname{proj}_{D_v}(q)$. If $|z-a|^2\ge2W_r(\eta)^2$, (7) puts the midpoint of $z,a$ in $D_v$. The projection inequality gives $\langle q-z,a-z\rangle\le0$ and hence $|z-a|\le|q-a|$. Otherwise $|z-a|\le\sqrt2 W_r(\eta)$, covered by (11). When $D_v$ is empty we have $r<t_v\le r+\eta$. Equations (8), (5) and (6) give $|c_v-a|\le W_r(\eta)$ and $|U_v(p,q)-c_v|\le2g_r(\eta)$.

Fix an internal $s$ and take $a=f(s)\in S_s$. By (2),
$$
 \eta_{s,k}=\sup_{v\in X_{sk},\,\sigma=\pm}(|a-p_v^\sigma|-r)_+
 \longrightarrow0 .
$$
For every $v$ in this cone the same bound passes to all cluster labels at $v$, since the cone is a neighbourhood of $v$. Hence $\Psi_v(a)\le r+\eta_{s,k}$ throughout the cone. Applying (11) successively, starting with incoming point $a$ at $sk$, gives
$$
 \sup_{v\in X_{sk}}|f(v)-f(s)|
 \le W_r(\eta_{s,k})+2g_r(\eta_{s,k})\longrightarrow0 .        \tag{12}
$$
The same comparison point and the same error threshold work at every step below $s$. This proves continuity at all internal nodes for each fixed prescription. No common rate of convergence in $k$ across all prescriptions is required.

## 5. Realizing the selected centres

At $s$ put $z=f(s)$ and use the realization from the finite-height note, §5,
$$
 H_s=\{h:z\pm h\in K,\ |z\pm h-p_s^\pm|\le r
             \text{ for each matching sign}\},\qquad h(s)=T(H_s,0).
$$
The set $H_s$ is nonempty by $z\in S_s$. It is the intersection of the box $|h_i|\le2-|z_i|$ with two Euclidean balls, hence compact convex in $K$.

In fact the local deficits $\beta_s=(t_s-r)_+$ belong to $c_0(X_{\rm d})$, with the subscript denoting the discrete index set of **all** nodes. For $v\in X_{sk}$ we just proved $t_v\le\Psi_v(f(s))\le r+\eta_{s,k}$. Thus for any positive threshold every point admits a neighbourhood meeting the threshold set at most at the point itself. This is automatic at leaves, and compactness gives a finite subcover. When $\beta_s=0$ the chosen centre belongs to $D_s$. Otherwise $|f(s)-c_s|\le2g_r(\beta_s)$ by (5) and (6). In both cases
$$
 \tau_s=\max_{\sigma=\pm}(|f(s)-p_s^\sigma|-r)_+
       \le\beta_s+2g_r(\beta_s),\qquad
 |h(s)|\le2W_r(\tau_s).
$$
For the last estimate start at zero in the box and use the ball estimate towards a member of $H_s$, followed by (6). Thus $h\in c_0(X_{\rm d};\mathbb R^2)$, including the internal nodes.

Define
$$
 F_p(\mu,w)=\int_X f\,d\mu+\sum_{s\in X}w_s h(s).             \tag{13}
$$
The integral is continuous in each coordinate. The series converges uniformly over the states because $\sum_s|w_s|\le1$ and the half-differences vanish off finite sets at each positive threshold. The result is continuous affine. On the countable base each state gives nonnegative weights $(\mu(\{s\})\pm w_s)/2$ on the tips, summing to one. Thus (13) is a convex average of $f(s)\pm h(s)\in K$ and takes values in $K$. It realizes those tips and attains the lower bound $r_p=r$ from §1. The same weights show that the norm of a difference of two such maps on all states equals the supremum of the tip differences.

Write $\alpha=\|f-f'\|_\infty$ and $D=2\alpha+\delta+|r-r'|$. Clip any $h\in H_s$ into the primed box. Each coordinate moves by at most the absolute change of that centre coordinate, so the Euclidean cost is at most $\alpha$. The primed ball constraints now hold at radius $r'+D$. Correct inside the primed box by the ball estimate, then reverse the inputs. We obtain
$$
 d_H(H_s,H'_s)\le\alpha+W_R(D)\le8\sqrt D .
$$
Indeed $D\le24$, $\alpha\le D/2$ and $\sqrt6+\sqrt{30}<8$. Since $\alpha\le280\sqrt\delta$ and $\alpha\le6$,
$$
 D\le(560+2\sqrt6)\sqrt\delta,\qquad
 \alpha\le\sqrt{6\alpha}\le\sqrt{6\cdot280}\,\delta^{1/4}.
$$
By (6) and (13),
$$
 \|F_p-F_{p'}\|_\infty\le \alpha+80\sqrt2\sqrt D
 \le \big(\sqrt{6\cdot280}+160\sqrt{280+\sqrt6}\big)\delta^{1/4}
 \le2800\,\delta^{1/4}.
$$
This proves (1).

## 6. A height obstruction for the earlier balanced grouping

Here we examine exactly the rule in §§2 and 4 of the finite-height note. For nonempty compact convex sets $A,B\subseteq K$ it uses
$$
 e(A,B)=\max_{a\in A}\operatorname{dist}(a,B),\qquad
 C(A,B)=B\cap\{x:\operatorname{dist}(x,A)\le2e(A,B)\}.
$$
At height $n=N+1$ with $N=2^d$, the last internal node on a path has $N$ nonroot path sets $S_{s_1},\ldots,S_{s_N}$. The rule pairs adjacent sets by $C$ and repeats until one set $V$ remains. Its output there is $T(V,b(S_o))$. No padding occurs at this node.

The convex hull enlargement in the prefix estimate of that note, (5), gives exact agreement for a modified list. The following computation tests the original list. In particular, regrouping the estimates for the modifications cannot give the original outputs a common modulus.

**Proposition.** For each $d\ge1$ there are two prescriptions on $X_{2^d+1}$ at distance $\varepsilon=1/(16\cdot2^d)$ and critical error one for which the balanced rule moves a centre by $3/64$. The two prescriptions have a common best affine map.

### 6.1. Alternating cuts

Let $e_1,e_2$ be the coordinate unit vectors. For $\theta=0,\varepsilon$ start with the lens
$$
 B_0^\theta=\bigcap_{\sigma=\pm1}\overline B((\theta+\sigma\,3/4)e_1,1).
$$
Its horizontal projection is $[\theta-1/4,\theta+1/4]$. Each set in the computation is convex and symmetric about the horizontal axis. Its horizontal projection therefore agrees with its section on that axis, using scalar coordinates.

Put
$$
 w_i=\tfrac12-(2^{i+1}-2)\varepsilon\quad(0\le i\le d).
$$
Thus $w_0=1/2$, $w_i>3/8$ and $w_{i-1}-w_i=2^i\varepsilon$. If the unshifted section at the preceding step is $[l_{i-1},u_{i-1}]$, define the **same** point for both inputs by
$$
 a_i=
 \begin{cases}
 l_{i-1}-w_i,&i\text{ odd},\\
 u_{i-1}+w_i,&i\text{ even},
 \end{cases}
 \qquad B_i^\theta=C(\{a_i e_1\},B_{i-1}^\theta).             \tag{14}
$$
For a section $[l,u]$ and an exterior point $a<l$, the set is cut by a ball about $ae_1$ of radius $2(l-a)$, since $le_1$ is nearest. The new section is $[l,\min(u,2l-a)]$. For $a>u$ the analogous section is $[\max(l,2u-a),u]$. Thus the unshifted section $[l_i,u_i]$ has width $w_i$ and $|a_i|\le3/4$.

Write $[l'_i,u'_i]$ for the shifted section. Both endpoints initially move by $\varepsilon$. For $1\le i\le d$,
$$
 (l'_i-l_i,u'_i-u_i)=
 \begin{cases}
 (2^{i-1},2^i)\varepsilon,&i\text{ odd},\\
 (2^i,2^{i-1})\varepsilon,&i\text{ even}.
 \end{cases}                                                  \tag{15}
$$
Indeed, the endpoint facing $a_i$ has shifted by $2^{i-1}\varepsilon$ at the preceding step. The point stays exterior because $w_i>3/8$ and $2^i\varepsilon\le1/16$. At an odd step the right cut is $u_i+2^i\varepsilon=u_{i-1}\le u'_{i-1}$. At an even step the left cut is $l_i+2^i\varepsilon=l_{i-1}+2^{i+1}\varepsilon\ge l'_{i-1}$. The new widths are $w_i+2^{i-1}\varepsilon$ and $w_i-2^{i-1}\varepsilon$, respectively, both positive. This proves (15) inductively.

### 6.2. Realization by prescriptions at the true radius

Take the path $s_0=o,s_1,\ldots,s_N$ obtained by always taking child $1$. At each path node give both tips the same label. On each child cone leaving the path, give every tip in that cone a constant label, alternating between the two indicated values according to parity of the child index. At $s_N$ include all its child cones. Use the following labels.

| Path node | Both labels at the node | Alternating labels on the other child cones |
|---|---|---|
| $s_0$ | $2e_1$ | $2e_1\pm e_2$ |
| $s_j$ for $N-2^i+1\le j\le N-2^{i-1}$, $1\le i\le d$ | $a_i e_1$ | $a_i e_1\pm e_2$ |
| $s_N$ | $\theta e_1$ | $(\theta\pm3/4)e_1$ |

The blocks in the middle row partition $1,\ldots,N-1$. All labels lie in $K$. The prescriptions differ by exactly $\varepsilon$ in uniform distance. At each path node its cluster set consists exactly of the two alternating labels because a single continuing child cone can be discarded. The root cluster pair at distance two forces error at least one.

For both inputs use the same centre function. On each clopen piece $X_{s_j}\setminus X_{s_{j+1}}$ for $0\le j<N$, take the displayed label at $s_j$, and on $X_{s_N}$ take zero. Integrating this continuous function against $\mu$ realizes both tips at the centre everywhere. On the last cone the error is at most $3/4+\varepsilon$ and elsewhere it is at most one. Thus the common map is optimal and both critical radii equal one.

At this radius (3) gives $S_o=\{2e_1\}$ and each middle block consists of copies of the singleton $\{a_i e_1\}$ by tangency of the two cluster balls. At $s_N$ the feasible set is exactly $B_0^\theta$. The lens lies in $K$ and in the unit ball about $\theta e_1$ by convexity of the norm, so the current tip constraints do not shrink it.

Each block of $2^{i-1}$ identical singletons combines to that singleton. It is the left sibling of the final block of $2^{i-1}$ entries at the corresponding stage of the balanced grouping. Starting from the last entry, (14) therefore computes the final set $V=B_d^\theta$ exactly. It lies in $[-1/4,1/4+\varepsilon]\times[-1,1]$. Every point of this rectangle is at distance less than $3$ from $2e_1$, and the nearest distance is greater than $3/2$. Hence $T(V,2e_1)=b(V)$. Symmetry makes its second coordinate zero. By (15) the difference of the first coordinates is
$$
 \tfrac12(2^{d-1}+2^d)\varepsilon=\tfrac3{64}.
$$
This proves the proposition. Even the old map outputs differ by at least this amount, as the selected centres are values at states. The common optimum constructed above makes the dependence on the choice of rule explicit.

## 7. Scope

The lower bounds for arbitrary choices at each fixed $n\ge2$ in the finite-height note, §6, still apply via a clopen two-level cone. Thus the exponents in (1) are sharp in that setting. Section 6 here concerns the balanced algorithm alone. The maximum estimates (10) and (11) give height-independent coefficients for a different algorithm. Neither numerical coefficient is asserted to be optimal. Every recursion above is on a finite-height base. No statement about infinite height or added branch endpoints is made.
