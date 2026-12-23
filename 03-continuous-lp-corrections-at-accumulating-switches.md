# Continuous LP corrections at accumulating switches

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed. Separate Lean checks include the linear LP criterion under the formal regularity and pointwise feasibility and value hypotheses. The complete manuscript has not been verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

An admissible value at one time can be approachable from all nearby fibres yet incompatible with the values forced at nearby switches. We study this distinction for a scalar objective budget and a fixed finite system of geometric constraints. The parameter ranges over a compact interval, and the data need only be continuous.

Our test repeats the shared-value test at most $r$ times, where $r$ is the largest dimension of a minimizing face of the restricted LP at a time when the remaining budget vanishes. The same test handles unbounded feasible sets and continuous prescriptions on a closed set. The bound is sharp for every $r\ge1$, even for a simplex, a fixed polyhedral ball with feasible centre, a constant positive allowance, smooth costs and one strictly optimal basis for the full LP. We give a separate one-step test when only common optimal supports matter. A finite number of rounds does not imply a finite list of observation times.

## 1. Problem and result

Let $T$ be a compact real interval of positive length. Fix finite real matrices $A,H$ with $n$ columns, of arbitrary rank. Take continuous $b,f,c,s$ on $T$, with $s\ge0$, and put
\[
 \begin{aligned}
 P_t&=\{x\in\mathbb R^n:x\ge0,\ Ax=b(t)\},&
 Q_t&=P_t\cap\{Hx\le f(t)\},\\
 V(t)&=\min_{P_t} c(t)^\top x,& W(t)&=\min_{Q_t} c(t)^\top x,\\
 D_t&=\{x\in Q_t:c(t)^\top x\le V(t)+s(t)\},&
 \sigma(t)&=V(t)+s(t)-W(t).
 \end{aligned}
 \tag{1}
\]
The rows of $H$ can be absent. A moving ball for a fixed polyhedral norm is included by taking $f(t)=R(t)\mathbf1+Hz(t)$, with $R\ge0$. Assume $P_t$ is feasible with finite value and $Q_t$ is nonempty at every time. Both minima are then attained. Pointwise correction is possible exactly when $\sigma\ge0$ everywhere. Assume this from now on. No boundedness of $P_t,Q_t,D_t$ is assumed.

Set
\[
 Z=\{t:\sigma(t)=0\},\qquad
 r=\max\bigl(\{0\}\cup\{\dim\operatorname{aff}D_t:t\in Z\}\bigr).
 \tag{2}
\]
On $Z$ the set $D_t$ is the restricted minimizing face. In particular $r\le n-\operatorname{rank} A$. The set $Z$ records exhaustion of the budget after the geometric cut, even if $s$ is strictly positive.

For a field $F$ of sets, use the refinement
\[
 (\mathcal R F)(t)
 =\{p\in F(t):\lim_{u\to t}\operatorname{dist}(p,F(u))=0\},\qquad
 F_0(t)=D_t,\quad F_{i+1}=\mathcal R F_i .
 \tag{3}
\]
Distances are Euclidean and the limit is relative to $T$. Both sides must approach the same value at an interior time. All sequences count, even when a side has no Hausdorff limit. A point of the current value survives automatically at an isolated time. The distance to the empty set is infinite. An empty value at any step ends the test in failure.

**Theorem 1 (depth and prescribed values).** A continuous choice $x(t)\in D_t$ exists if and only if $F_r(t)\ne\varnothing$ for all $t$. In the affirmative case $F_r$ is lower semicontinuous and $F_{r+1}=F_r$. Under the same nonemptiness condition, a continuous prescription $p:S\to\mathbb R^n$ on any closed $S\subseteq T$ extends to a continuous correction exactly when $p(t)\in F_r(t)$ for every $t\in S$. In particular the values in $F_r(t)$ are precisely the individually prescribable values, and finitely many such prescriptions can be made simultaneously.

There is a second bound. For a time set $Y$ write $Y'$ for its set of accumulation points in $T$, $Y^{(0)}=Y$ and $Y^{(i+1)}=(Y^{(i)})'$. If $Z^{(k)}=\varnothing$, one can replace $r$ throughout by $\min(r,k)$. The same holds with $Z$ replaced by the possibly smaller exceptional set $\{t:F_1(t)\ne D_t\}$. Neither bound requires a finite subdivision.

**Theorem 2 (sharpness).** For every integer $r\ge1$ there are data as in (1) with $r$ as in (2), $Z^{(r)}=\varnothing$ and $Z^{(r-1)}$ a singleton. All values of $F_{r-1}$ are nonempty, but $F_r$ is empty at that singleton. The matrix, right-hand side, distance ball and positive allowance are constant. The objective is $C^\infty$, and the full LP has the same nondegenerate optimal basis with strictly positive nonbasic reduced costs throughout. In particular, when $r=2$ every first shared-value test succeeds and no continuous choice exists.

### Relation to the earlier notes

- In [W] §§1–2 a hidden candidate is fixed and the task is to identify a queried time with negative slack. Here the unknown is an entire choice to be constructed. We impose no fixed interpolation grid, slope jump or observation model in (1).
- [X] and [D] §§4–5 concern a different test on supports with a common multiplier. Its admissible set can be a union of faces. Convexity of the fibres in (1) is essential to the proof below.
- [D] §§1–3 and [P] §3 give transfer and the **first** reachability test. [P] gives selection for finitely many exceptional times, including the case of piecewise polynomial costs with continuous right-hand data. [P] §5 treats a static condition guaranteeing selection for all positive-allowance inputs. We consider a given path of data, including cases where that universal guarantee fails.
- The arguments in [K] §§1–4 compute side limits and construct polygonal choices after finite refinement for piecewise affine data. [I] concerns rational anchors when the path must be affine on each cell of a prescribed grid. Here successive losses can themselves accumulate. The conclusion concerns real continuous choices and gives no bound on polygonal pieces or rationality.
- Section 4 below specifies when fixed-normal transfer alone closes the selection problem.

Equation (3) is a zeroth-order Glaeser-type refinement. Once the field is lower semicontinuous with nonempty closed convex values, the selection step falls within Michael’s convex-valued selection theorem. We give a direct proof, including the extension of continuous prescriptions on closed sets. The arguments below establish the depth bound in terms of the dimensions at first losses, the truncation identity (10) for unbounded LP fibres, and sharpness within the stated LP class. We make no claim of priority or of an improvement over the best bounds in the external literature.

## 2. The dimension argument for compact convex sets

We prove the abstract part directly. Start with nonempty compact convex values $F_0(t)$ in a common compact ball of a finite-dimensional Euclidean space. Assume the graph of $F_0$ is closed. Suppose that at each point of first loss, meaning $F_1(t)\ne F_0(t)$, the affine dimension of $F_0(t)$ is at most $r$. This formulation allows larger fibres everywhere else.

As long as $F_i$ has no empty value, let $\mathcal H_i(t)$ be the family of Hausdorff limits of $F_i(t_j)$ for sequences $t_j\to t$, including the constant sequence. Then
\[
 F_{i+1}(t)=\bigcap_{L\in\mathcal H_i(t)}L .
 \tag{4}
\]
Indeed every sequence of nonempty compact subsets of the common ball has a Hausdorff convergent subsequence. One proof takes a diagonal subsequence of their distance functions on a countable dense set. The functions are 1-Lipschitz, so convergence is uniform on the ball. The zero set of the limit is nonempty by compactness, and taking convergent subsequences of nearest points identifies the limit with distance to that zero set. Formula (4) now follows by testing convergence of the distance to each point. The limits and the intersections are convex, and each new value is closed. We do not assume polyhedrality of the refined values or closed graphs at later stages.

Say that $L\in\mathcal H_i(t)$ **cuts** $F_i(t)$ if $F_i(t)\not\subseteq L$. Write $E_i$ for the set of times admitting such a limit. In particular $E_i$ is precisely the set of losses from round $i$ to round $i+1$.

**Lemma 3 (dimension of a cutting limit).** Whenever $F_0,\ldots,F_i$ have nonempty values everywhere, every cutting $L\in\mathcal H_i(t)$ satisfies
\[
 \dim\operatorname{aff}\bigl(F_i(t)\cup L\bigr)\le r-i .
 \tag{5}
\]
For $i\ge1$ we also have $E_i\subseteq E_{i-1}'$.

*Proof.* At $i=0$ the closed graph puts every such $L$ inside $F_0(t)$, giving (5). Suppose the claim holds at $i-1$. Write $F_i(t_j)\to L$ in Hausdorff distance and take $p\in F_i(t)\setminus L$. The sets $F_{i-1}(t_j)$ approach $p$ in the sense of (3), whereas $F_i(t_j)$ stay a positive distance from $p$ for large $j$. Thus $t_j\ne t$ and $t_j\in E_{i-1}$ eventually. This proves the accumulation assertion.

Let $U_j=F_{i-1}(t_j)$ and $d=r-i+1$. To form $F_i(t_j)$, intersect $U_j$ with just the members $C$ of $\mathcal H_{i-1}(t_j)$ cutting $U_j$. There is at least one such $C$ for large $j$, and the induction hypothesis gives
\[
 \dim\operatorname{aff}(U_j\cup C)\le d\quad\text{for each of them}.
 \tag{6}
\]
Every fixed point of $F_i(t)\cup L$ has distance tending to zero from $U_j$ and from **all** these $C$, uniformly over the choice of $C$ for the given $j$. For a point of $L$ this follows from $F_i(t_j)\subseteq U_j\cap C$. For a point of $F_i(t)$, every $F_{i-1}(u)$ approximates that point when $u$ is sufficiently close to $t$. This estimate passes to every cluster limit at all sufficiently close $t_j$.

It follows by approximating an affinely independent list in $U_j$ that the left side of (5) is at most $d$. Equality is impossible. In fact, if equality holds, complete $p$ to the vertices of a $d$-simplex from $F_i(t)\cup L$. The two nonempty sets differ at $p$, so $d\ge1$ in the equality case. Choose a relative interior point $p_*$ of the simplex outside the closed set $L$, sufficiently close to $p$. For all large $j$, $U_j$ has dimension exactly $d$, and (6) puts every cutting $C$ in the same affine plane $\Pi_j=\operatorname{aff}U_j$. Each of $U_j$ and the cutting sets contains a simplex with vertices uniformly close to the chosen vertices.

The orthogonal projection of $p_*$ onto $\Pi_j$ belongs to every one of these simplices for all sufficiently large $j$. Indeed the projections tend to $p_*$ by taking the same convex combination of approximating vertices in $U_j$. The barycentric coordinates relative to any of the approximating simplices tend uniformly to the strictly positive coordinates of $p_*$. This follows by inverting the Gram matrix of the edge vectors near a nonsingular one. Thus the projected points belong to $F_i(t_j)$ and converge to $p_*$, contradicting $p_*\notin L$. This gives the strict dimension drop. $\square$

At $i=r$ a nonempty cutting limit and the current nonempty value would have to lie together in an affine space of dimension zero. This is impossible. Thus if all $F_r(t)$ are nonempty, (4) gives $F_{r+1}=F_r$. Equivalently $F_r$ is lower semicontinuous, meaning that every point of $F_r(t)$ is approximated by the sets at all nearby times. Iteration gives $E_i\subseteq E_0^{(i)}$. Hence the test can also stop as soon as the corresponding derived set is empty, provided no empty fibre has occurred.

**From stability to a choice.** Every continuous choice survives each refinement, by using its nearby values in (3). Conversely, in a stable nonempty field first restrict values at the prescribed closed set to the specified singletons. Lower semicontinuity persists by continuity of the prescription there and openness of the complement. Denote the resulting field by $G$.

For clarity, one can construct a selection without any further regularity theorem. At each $t$ pick a point of $G(t)$. It has distance less than 1 to every $G(u)$ in a neighbourhood of $t$. A finite cover and a continuous partition of unity give a continuous convex average $u_0$ of the chosen points with $\operatorname{dist}(u_0(t),G(t))<1$. Weights can be obtained by normalizing distances to the complements of the covering sets, with weight 1 before normalization for a set equal to $T$. Inductively, when the error of $u_j$ is less than $2^{-j}$, take at each $t$ a point of $G(t)$ within $2^{-j}$ of $u_j(t)$. In a sufficiently small neighbourhood this point is within $2^{1-j}$ of $u_j$ and has distance less than $2^{-j-1}$ to the local fibres. Repeat the averaging. Convexity gives both estimates for $u_{j+1}$. The uniform limit lies in the closed values of $G$.

## 3. Application to (1), including unbounded fibres

Lift $Q_t$ by $y=(x,f(t)-Hx)$ to
\[
 My=g(t),\quad y\ge0,\qquad
 M=\begin{pmatrix}A&0\\ H&I\end{pmatrix},\quad
 g(t)=\binom{b(t)}{f(t)},\qquad \widehat c(t)=(c(t),0).
 \tag{7}
\]
The lift and its inverse on each fibre preserve convergence along varying times, and the lift preserves affine dimensions. Thus (3) commutes with lifting.

**Fixed-matrix transfer.** We recall the elementary estimate in [D] §1 and [P] §3. For a fixed matrix $M$, a common linear objective $a^\top y$ bounded below on a nonempty fibre, and feasible right-hand sides $g,g'$, each feasible $y$ over $g$ can be moved to a feasible $\tilde y$ over $g'$ with
\[
 \|\tilde y-y\|_2\le C_M\|g'-g\|_2,\qquad
 a^\top\tilde y-m_{g'}(a)\le a^\top y-m_g(a).
 \tag{8}
\]
Here $m_g(a)$ is the minimum on the nonnegative fibre. A negative-cost nonnegative kernel vector is excluded by boundedness below. Within a dependent positive support orient a nonzero kernel vector to have nonpositive cost and a negative component. If the initially chosen nonascending orientation is nonnegative, it must have zero cost and can be reversed. Moving to the first vanishing coordinate reduces support without increasing cost. This proves attainment on every nonempty fibre by the finite list of independent supports, including the empty one.

For an optimizer $y'$ over $g'$, write $y'-y=Ev$, with $E$ diagonal with signs and $v\ge0$. Minimize $\|w\|_1$ subject to $0\le w\le v$ and $MEw=g'-g$. The positive support of a minimizer carries no nonzero nonnegative vector in $\ker ME$, since a small multiple could be subtracted. On every such nonempty support the minimum of $\|MEz\|_2$ on its nonnegative unit $\ell^1$ simplex is positive. Finitely many signs and supports give $\|w\|_1\le C_M\|g'-g\|_2$, including $w=0$. Both $y+Ew$ and $y'-Ew$ are nonnegative, with exchanged right-hand sides. Take $\tilde y=y+Ew$ and use $a^\top(\tilde y-y')=a^\top(y-(y'-Ew))$ to get (8).

In particular (8) gives a Hoffman-type bound for feasibility when $a=0$. For variation of the values, use (8) on optimizers in both directions to bound the change at a common objective by $C_M\|a\|_2\|g'-g\|_2$. At a fixed right-hand side the finite candidate list handles changes of cost. All the costs considered are bounded below on all nonempty fibres of the respective system, by the recession test just proved. Thus $V,W,\sigma$ are continuous and the graph of $D$ is closed.

At $\tau\notin Z$ every $p\in D_\tau$ is approachable. Mix it by an arbitrarily small positive amount with a restricted optimizer there to obtain strict objective slack. Move that mixture to nearby $Q_t$ by (8) with zero cost, and use continuity. Hence $E_0\subseteq Z$. For bounded cuts in a common ball, §2 already applies.

**A continuous truncation for unbounded cuts.** For each subset of the columns of $M$ that carries a nonzero nonnegative kernel vector, choose one such vector supported there and normalize its $\ell^1$ norm to one. Discard duplicates and keep this finite list in a fixed order. For each nonempty subset $J$ carrying no such vector take
\[
 \kappa_J=\min\{\|Mu\|_2:u\ge0,\ \|u\|_1=1,\ \operatorname{supp}u\subseteq J\}>0.
\]
Set $L_0=\max_T\|g(t)\|_2\,\max(\{0\}\cup\{1/\kappa_J\})$. For $L\ge L_0$ apply successively, once per listed vector $v$, the continuous map on the orthant
\[
 y\ \longmapsto\
 y-\min\left\{(\|y\|_1-L)_+,\ \min_{i:v_i>0}\frac{y_i}{v_i}\right\}v .
 \tag{9}
\]
Call the composition $T_L$. It preserves the equations and nonnegativity, does not increase any of our objectives and fixes every point already below or at the cap. If a final point were still above the cap, the support of each listed direction would contain a coordinate equal to zero at the end of its step. Later steps never increase a coordinate. The final support could therefore carry no nonzero nonnegative kernel vector. The bound from its $\kappa_J$ would put its mass at most $L_0$, a contradiction. The zero vector requires no support estimate.

Let $\widehat F_i$ be the lifted field at round $i$, and $F_i^L$ the field obtained by imposing $\|y\|_1\le L$ **before** round zero and then refining. At all rounds,
\[
 T_L(\widehat F_i(t))\subseteq F_i^L(t)
   =\widehat F_i(t)\cap\{\|y\|_1\le L\}.
 \tag{10}
\]
Indeed the inclusion follows by induction using the continuity of $T_L$ on approximating points in (3). Monotonicity of refinement gives one inclusion in the equality, and the fixed points of $T_L$ give the other. In particular clipping creates no new first losses. It also preserves nonemptiness at every round in both directions. The initial capped field has closed graph and every first loss there occurs at a time of first loss in the original field, with initial affine dimension at most $r$.

The compact argument now proves Theorem 1. For any closed-set prescription choose $L$ large enough to include its bounded lift. To see stabilization for the original unbounded values themselves, apply (10) at any cap large enough to include the individual point under consideration. This also proves the asserted lower semicontinuity. Choosing bounded optimizers pointwise alone would not supply (10). $\square$

The proof of Theorem 1 also works on any compact metric parameter space, with all limits and accumulation points relative to that space. Compactness gives the finite covers and bounded right-hand sides. The metric supplies the sequence tests and the partition weights. An interval is already sufficient for the sharp examples.

## 4. When the first test suffices

Here is a way to separate the exact optimal faces from the approach through positive remaining allowance. At $t\in Z$ let $I_t$ be the union of the positive supports of all lifted restricted optimizers. Define
\[
 J_t=\{i:\text{for some relative neighbourhood }U\text{ of }t,\
                  i\in I_u\text{ for every }u\in U\cap Z\},
 \qquad
 C_t=\{x\in Q_t:\operatorname{supp}\widehat x_t\subseteq J_t\},
 \tag{11}
\]
where $\widehat x_t=(x,f(t)-Hx)$. If $Z$ is empty, no such test is required. At any fixed $t\in Z$, the optimal face consists precisely of feasible lifts supported in $I_t$. Indeed a finite average of optimizers realizes this union. From the average one can move a short distance away from any feasible point supported there, retaining feasibility. Optimality therefore forces the latter point to have the same value. This works also for the empty support. A particular dual certificate may have tight columns which no feasible optimizer uses.

The values in $D_t$ approachable along $Z$ alone form exactly $C_t$. Necessity follows from persistence of each strictly positive coordinate of a limit. Conversely $J_t\subseteq I_u$ for all sufficiently close $u\in Z$, by finiteness of the coordinates. Apply (8) with zero cost to the columns in $I_u$, using the lift at $t$ and feasibility at $u$. The constants can be maximized over the finite support list. This gives optimal approximants at $u$.

For approach from outside \(Z\), define \(W_t(a)=\min_{x\in Q_t}a^\top x\) for \(a\in c(T)\). These minima are finite and attained by the recession argument following (8). The full first test is
\[
 F_1(t)=\left\{p\in C_t:
 \limsup_{\substack{u\to t\\u\notin Z}}
 \frac{c(u)^\top p-W_t(c(u))}{\sigma(u)}\le1\right\}\quad(t\in Z),
 \tag{12}
\]
with the extra test vacuous when there is no such approach. Off $Z$, $F_1(t)=D_t$. Formula (12) separates the two parts of the frozen-cut test of [P] §3.

To verify it, transfer nearby corrections back to the lifted fibre at $t$ with cost $\widehat c(u)$ by (8). The resulting $y_u\to\widehat p_t$ have excess at most $\sigma(u)$. Let $\theta_u$ be the minimum of 1 and the ratios of their coordinates to the positive coordinates of $\widehat p_t$. Then $\theta_u\to1$ and $y_u-\theta_u\widehat p_t$ is nonnegative with right-hand side $(1-\theta_u)g(t)$. By scaling or the recession inequality when $\theta_u=1$,
\[
 \theta_u\bigl(c(u)^\top p-W_t(c(u))\bigr)\le\sigma(u).
\]
Conversely put $G_u=c(u)^\top p-W_t(c(u))$. Mix $p$ with a frozen minimizer at cost $c(u)$, giving $p$ weight 1 if $G_u=0$ and $\min(1,\sigma(u)/G_u)$ otherwise. The weight tends to 1. The frozen minimizers may be chosen bounded by (9), without a continuity requirement. The mixture has excess at most $\sigma(u)$, and (8) transfers it to $Q_u$ with this same bound. This proves (12).

**Reduction to the binding times.** Once (11)–(12) have been evaluated, all further tests take place on $Z$ alone. Write $\mathcal R_Z$ for (3) with limits relative to $Z$. For every $i\ge1$ up to the first failure,
\[
 F_i|_Z=\mathcal R_Z^{\,i-1}(F_1|_Z),
 \qquad F_i(t)=D_t\quad(t\notin Z).
\]
Indeed, away from $Z$ the field is lower semicontinuous on an open set, so its values there are unchanged at every round. Every point of $F_i(t)$ at $t\in Z$ already passes the test from outside $Z$ by membership in $F_1(t)$. The only remaining approach sequences to test are in $Z$, proving the formula by induction.

**Corollary 4 (persistent supports).** Suppose (12) accepts all of $C_t$ at every $t\in Z$. Then a continuous selection exists if and only if every \(C_t\) is nonempty. When these equivalent conditions hold, \(C_t\) is precisely the set of individually prescribable values at each \(t\in Z\). This covers $\sigma\equiv0$, even with infinitely many changes of basis. Another sufficient hypothesis for the extra test to be automatic is $\|c(u)-c(t)\|=o(\sigma(u))$ on approach from outside $Z$ at each $t\in Z$.

Indeed $J_t\subseteq J_u$ for all sufficiently close $u\in Z$. If the $C_u$ are nonempty, repeat (8) on $J_u$ to obtain lower semicontinuity of these sets on $Z$. From outside $Z$ the first test already gives approach by $F_1(u)=D_u$. Thus $F_1$ is stable, and §2 or (10) gives the assertion. For the small-change condition, compare $p$ with bounded frozen minimizers at cost $c(u)$, using that $p$ minimizes the cost at $t$.

A single primal and dual feasible basis for the **restricted lift** over the entire interval, after deleting dependent rows, suffices to furnish one continuous choice by evaluation on the continuous right-hand side. Such a basis is unnecessary. For instance, with $A=(1,-1)$, $b(t)=t\sin(1/t)$ extended by zero, cost $(1,1)$, no geometric cut and zero allowance, the unique choice $(b(t)_+,(-b(t))_+)$ is continuous while the feasible optimal basis switches infinitely often. A common basis for the **full** problem alone need not suffice, as the following construction shows.

## 5. A family requiring every round

Take $T=[0,1]$. We first construct nested time sets and simplex cuts. We then realize them inside the budget sets of a smooth LP. Write $\Delta_j=\{p\ge0:\sum_{i=0}^{j}p_i=1\}$. For a field on a compact subset of $T$ the limits in (3) use just that subset.

**The times.** Start at $t_\varnothing=1/2$ with $h_\varnothing=1/4$. For a finite word $w$ of positive integers and a positive integer $n$, use concatenation $wn$ and define
\[
 t_{wn}=t_w+h_w2^{-n},\qquad h_{wn}=h_w2^{-n-3},\qquad
 J_w=(t_w-h_w,t_w+h_w).
 \tag{13}
\]
The child intervals have disjoint closures inside their parent and tend to its centre from above. Let $X_j$ contain all $t_w$ for words of length at most $j$, including the empty word. It is countable and compact. Its isolated points have length $j$ and $X_j'=X_{j-1}$ for $j\ge1$. To verify this, a sequence with unbounded next index has a subsequence tending to the current parent. Otherwise pass to a constant next index and repeat for the finitely many levels. Every nonleaf is approached by its children.

**The cuts.** On $X_j$ let $A_j$ denote a field taking values in $\Delta_j$. At nonisolated times the value is the entire simplex. At a leaf $t_w$ it is the simplex cut by $L_w(p)\le0$, where $L_w(p)=l_w^\top p$. On the first level take
\[
 L_{(n)}(p)=\tfrac32 p_{n\bmod 2}-\tfrac12 .
 \tag{14}
\]
Constants on a simplex are absorbed into its coefficient vector by the sum equation. At subsequent levels, write $(x,y)\in\Delta_{j+1}$ with $x$ having $j+1$ coordinates. For each length-$j$ leaf $w$ of $X_j$, $j\ge1$, put
\[
 L_{wn}(x,y)=
 \begin{cases}
  \tfrac12-y & n\equiv0\pmod3,\\
  \tfrac12-y+h_w l_w^\top x & n\equiv1\pmod3,\\
  y-\tfrac12 & n\equiv2\pmod3 .
 \end{cases}
 \tag{15}
\]
The vector $x$ has mass $1-y$. Use the linear form $l_w^\top x$ on this actual mass. Each coefficient vector has minimum $-1/2$ and maximum at most 1. In the tilted row the old coefficients become $1/2+h_w l_{w,i}$ and the last one is $-1/2$.

Write $\iota(p)=(p/2,1/2)$, with dimension understood. At every old time $u\in X_j$ we have the identity
\[
 (\mathcal R A_{j+1})(u)=\iota(A_j(u)).
 \tag{16}
\]
For an old leaf the three recurring cuts intersect exactly in $y=1/2$ and $l_w^\top x\le0$. Near that leaf there are only its children and the leaf itself. At an older accumulation point the first and last rows still occur arbitrarily close and force $y=1/2$. For any $\iota(p)$ the tilted cuts can be approached using
\[
 (x,y)=\big((1/2-h_w)p,\ 1/2+h_w\big).
\]
Indeed $h_w l_w^\top x\le h_w(1/2-h_w)$. Along approaching children of distinct parents $h_w\to0$ by disjointness of the parent intervals. No fixed length-$j$ parent can supply a sequence tending to an older accumulation point. The other cuts and the full old values admit $\iota(p)$ directly. This proves (16) with approach along all sequences.

On $X_j$ the subsequent refinements satisfy
\[
 (\mathcal R^{i+1} A_{j+1})(u)=\iota\big((\mathcal R^i A_j)(u)\big)
 \quad(i\ge0)
 \tag{17}
\]
through the first failure. The new leaves stay unchanged since they are isolated. Once a value at an old time has passed (16), approach along the new leaves imposes no further restriction. Approach along the old times is exactly the next test for the embedded field, since $\iota$ multiplies distances by $1/2$. This proves (17) by induction.

At $t_\varnothing$ the two limits in (14) require $p_0,p_1\le1/3$, which is impossible. Thus by (17) the first empty value for $A_r$ occurs at round $r$ at $t_\varnothing$. Every value before that round is nonempty.

**The two-round case in coordinates.** At $r=2$, the first test at $t_\varnothing$ leaves all of $\{(p/2,1/2):p\in\Delta_1\}$. At $t_{(n)}$ it leaves the points of this same segment with $p_{n\bmod2}\le1/3$. The even and odd subsequences are separated by a fixed positive gap. A separate check at every single time therefore misses the obstruction to continuity. The second test detects it.

## 6. Smooth realization as a standard-form LP

Fix the desired depth $r\ge1$. For an interval $J=(l,u)$ let
\[
 \phi_J(t)=
 \begin{cases}
 \exp\!\bigl(-1/((t-l)(u-t))\bigr)& l<t<u,\\
 0 &\text{otherwise}.
 \end{cases}
\]
Let $\psi$ equal this bump on each complementary interval of $X_r$ in $(-1,2)$, and zero on $X_r$. For the length-$r$ leaves put $\phi_w=\phi_{J_w}$. Use
\[
 a(t)=\psi(t)+\sum_{|w|=r}\phi_w(t),\qquad
 d(t)=-\tfrac12\psi(t)\mathbf1+\sum_{|w|=r}\phi_w(t)l_w .
 \tag{18}
\]
There is at most one nonzero leaf term at any time. The common background $\psi$ keeps the remaining allowance positive even at the edges of leaf intervals. We have $0\le a\le2$, $a^{-1}(0)=X_r'=X_{r-1}$ and $\min_i d_i(t)=-a(t)/2$.

The functions in (18) are smooth, including at accumulation points. Indeed for intervals of length at most 3, write $v=(t-l)(u-t)$. On $0<v\le1$ a derivative of order $k$ of the bump is bounded by $C_k v^{-2k}\exp(-1/v)$, by differentiation with uniformly bounded first and second derivatives of $v$. At a point $z$ outside the interval, $v\le3|t-z|$. Thus each derivative inside a member of a disjoint family decays faster than every power of $|t-z|$ at any point outside the union. Extension by zero is smooth and flat there by induction on the derivative order. Apply this separately to the background and to the bounded-coefficient leaf terms.

**Fixed geometry and full optimum.** Use the simplex in $r+2$ variables
\[
 P=\{(u,x):u\ge0,\ x\ge0,\ u+\mathbf1^\top x=1\}.
\]
Take the unit ball of $N(v)=\max(2|v_u|,\|v_x\|_\infty)$ about the fixed feasible point $(0,\mathbf1/(r+1))$. It cuts $P$ exactly by $u\le1/2$. Use cost vector $c(t)=(0,2\mathbf1+d(t))$ and allowance $s=1$. Every nonbasic cost is at least 1. The column of $u$ forms a nondegenerate optimal basis for $P$ throughout, with strictly positive reduced costs on the other columns. The full optimum is $(1,0)$ and $V=0$.

Write $p=x/(1-u)$ on $Q$, so $p\in\Delta_r$ and $1-u\ge1/2$. The cost is $(1-u)(2+d(t)^\top p)$. Consequently
\[
 W(t)=1-a(t)/4,\qquad \sigma(t)=a(t)/4,\qquad Z=X_{r-1}.
 \tag{19}
\]
Every point of $D_t$ projects under this normalization to a point with $d(t)^\top p\le0$. Conversely every such $p$ gives a correction via the section
\[
 \Phi(p)=(1/2,p/2).
 \tag{20}
\]
In particular $D_t$ is nonempty for all $t$. At $t\in Z$ it is exactly $\Phi(\Delta_r)$ of affine dimension $r$. We have $Z^{(r-1)}=X_0$ and $Z^{(r)}=\varnothing$.

Thus **all binding times have the same restricted optimal face**. In (11) we have $C_t=D_t$ for every $t\in Z$. The obstruction enters through the extra test in (12). For $t\in Z$ and $v\notin Z$, since $Q$ is fixed, the ratio there at $\Phi(p)$ is
\[
 \frac{c(v)^\top\Phi(p)-W_t(c(v))}{\sigma(v)}
 =1+2\,d(v)^\top p/a(v).
\]
At a leaf centre this is exactly $1+2L_w(p)$. The descendants of a parent accumulate at that parent only from the right. Immediately to its left there is a gap free of leaf intervals by (13), and the entire section is available. The loss can thus develop within a single side of a knot.

**Why the gaps between the marked times create no extra losses.** At every leaf centre $t_w$ the background vanishes and $\phi_w(t_w)>0$. The normalized image of $D_{t_w}$ is exactly $A_r(t_w)$. At all times inside $J_w$, the section of that entire leaf cap remains admissible since the background contributes $-\psi/2$ in normalized coordinates. Outside the leaf intervals the section of the whole simplex is admissible. Off $Z$ the original field is lower semicontinuous on an open set, so all its values there survive every round.

Let $\pi(u,x)=x/(1-u)$. On $X_r$ the exact comparison through the first failure is
\[
 \Phi((\mathcal R^i A_r)(t))\subseteq F_i(t),\qquad
 \pi(F_i(t))\subseteq(\mathcal R^i A_r)(t).
 \tag{21}
\]
At round zero this follows from (18)–(20). The second inclusion propagates by continuity of $\pi$ and restriction of the approach sequences to $X_r$. For the first inclusion, leaves are stable. At an old time in $Z$, approach within $X_r$ follows by induction and the definition of refinement. For approach from outside $X_r$, a point outside all leaf intervals admits the whole section. If approaching times lie in leaf intervals, their centres tend to the same old time. Indeed closures of individual leaf intervals miss $Z$ and the lengths of distinct intervals tend to zero. The approaching leaf caps admit approximants by (3) on $X_r$, and their sections remain feasible throughout the corresponding intervals. All these outside times are off $Z$, so the same approximants are available at every round. This proves (21).

Thus no empty value occurs before round $r$ anywhere in $[0,1]$, and the value at $t_\varnothing$ is empty at round $r$. This proves Theorem 2. $\square$

**A separate continuity check.** If a continuous correction existed, normalize it by $\pi$ and restrict to $X_r$. Taking the three child subsequences at each parent forces (15) simultaneously at their common limit. Dropping the final coordinate and doubling the others then gives a continuous choice for the preceding level. Iterating down to $X_1$ contradicts the two caps in (14). At the first-level marks $t_{(n)}$ for $r\ge2$, in original coordinates we must have $x_0+x_1=2^{-r}$ and $x_{n\bmod 2}\le2^{-r}/3$. For $r=2$ this gives $x_0\le 1/12$ along the even subsequence and $x_0\ge 1/6$ along the odd one.

## 7. What a finite sample can miss

**Corollary 5.** For the failing example of Theorem 2 and any finite set of times there is a continuously selectable example with the same geometry, allowance, full optimal basis, functions $V,W,\sigma$ on the entire interval, and the same cost values and all cost derivatives at those sampled times.

*Proof.* Retain the finitely many leaf intervals containing sample times. On every other leaf interval replace $l_w$ in (18) by $-\mathbf1/2$. The minimum of the coefficients of $d(t)$ and (19) are unchanged. At sampled times outside the open intervals all modified terms are flat, including at accumulation points by the derivative bound. On each retained closed interval use a constant point of its cap, mapped by $\Phi$. Between these finitely many disjoint closed intervals the whole section is allowed. Join the constant values there by linear interpolation and use constant extensions to the ends. With no retained interval any fixed section point works. $\square$

A deterministic procedure that terminates on this failing input after finitely many point queries, even with derivatives at the queries and both scalar value functions supplied, has the same transcript on the modified input. Hence those data cannot decide continuous selectability for this smooth class. This is a statement about observation of LP data. It imposes no restriction on symbolic descriptions of the input functions. The finite depth of (3) counts operations on a field over all times, and each operation includes a limit.

## 8. Boundary and arithmetic checks

The following finite checks use rational arithmetic. They test the linear constraints independently of the arguments about accumulation and smoothness.

**Why all three rows of (15) are used.** For $w=(1)$ we have $h_w=1/64$ and $l_w=(-1/2,1)$. Dropping the lower bound $y\ge1/2$ leaves the extra vertex $(64/127,0,63/127)$. It satisfies the tilted inequality at equality and the upper bound, but misses the desired section. With all three rows the vertices are exactly $(1/3,1/6,1/2)$ and $(1/2,0,1/2)$. This distinguishes the common section from a projection onto the old coordinates.

**Vertex check.** For word lengths 1 through 4 use indices in $\{1,2,3,4\}$. At each fixed length we checked disjointness of the closed time intervals. For each of the 84 parent words of lengths 1 through 3 we intersected the three child cuts for indices $1,2,3$. We enumerated vertices by adjoining enough active rows to the sum equation to form a square system, solving by rational elimination, discarding singular and infeasible solutions and merging duplicates. In all 84 intersections the vertex set equalled the image under $\iota$ of the parent cap's vertex set, for 348 intersection vertices counted across words. The base pair in (14) had empty intersection.

For all 340 words we enumerated the full simplex, its cut by $u\le1/2$, the normalized cap and the budget polytope for the coefficients in (18) with $(\psi,\phi_w)=(0,1)$. Here we supply rational test amplitudes directly to the linear systems. Values of the smooth bumps are not needed for this check. We checked the unique full optimum, the restricted minimum, the normalized inequalities on all 2,388 budget vertices and the section on all 1,820 cap vertices, counted across words. We also checked the restricted minimum and feasibility of the section of the leaf cap at $(0,0),(1/3,1/2),(1,0),(1,1)$, for 1,360 additional word and amplitude pairs. The zero-amplitude case includes the entire section.

**Unbounded check.** For $M=(1,1,-1)$ take $y=(a,b,c)\ge0$ with $|a+b-c|\le1$ and $L\ge1$. Process the two directions $(1,0,1)/2$ and $(0,1,1)/2$ in that order. This list covers every support carrying a nonnegative kernel direction. A direct formula for the output of (9) is
\[
 d_0=(a+b+c-L)_+/2,\qquad u=\min(a,d_0),\qquad
 (a-u,\ b-d_0+u,\ c-d_0).
\]
Indeed $d_0\le\min(c,a+b)$, and the output mass is $\min(a+b+c,L)$. On the 621 inputs with coordinates in $\{0,1/3,\ldots,4\}$ meeting the right-hand-side bound, and $L\in\{1,3/2,4\}$, we compared the sequential steps with this formula and checked nonnegativity and the equation. There were 224 unchanged and 1,639 reduced inputs. For costs $(1,1,-1),(2,1,-1),(-1,0,1),(1,2,0)$ all 7,452 comparisons gave nonincrease, including equality along zero-cost directions.

**Scope.** The proofs concern arbitrary continuous data in (1) with fixed geometric normals and a single scalar budget. They give neither a finite arithmetic decision procedure for arbitrary continuous inputs nor a result for nonconvex unions selected by support certificates. The dimension argument is stated and proved explicitly to isolate the selection step from the LP realization. The local comparisons below make no claim about the external literature.

### Versions compared

- [W] [*Two or three adaptive queries to identify a negative sample over a wide knot range*](03-six-cell-wide-range-two-or-three-adaptive-queries.md), §§1–2 and 7, the distinct problem of returning a sampled violation. SHA-256 53509a6eb8f373edb5e29f54771d006da299e0fb645734a5a7840cda05550cdd

- [X] [*Pointwise reduced-cost corrections without a continuous selection*](03-pointwise-reduced-cost-corrections-without-a-continuous-selection.md), the support conditions and the obstruction to continuous choice. SHA-256 26947675dc1073e8a384ce98d60400fdadbb889b7b56fcc9d5122a564a63d0ec

- [D] [*When do pointwise LP corrections admit a continuous choice?*](03-continuous-lp-corrections-under-distance-budgets.md), §§1–5, transfer, reachability, support-labelled unions and the obstruction under strict support margins. SHA-256 e0ce969be031276e48f3609d63ea57c5f48841066be4b1efc1f54df064727d6b

- [P] [*Continuous LP corrections in polyhedral balls*](03-continuous-lp-corrections-in-polyhedral-balls.md), §§1–3 and 5, the two values, first reachability and the static universal test. SHA-256 833c3f6f97bdb8db53e0eb81ba551a73ae27dd41d472301e9dfde11ae4c184dd

- [K] [*From one-sided limits to piecewise affine LP corrections*](03-one-sided-limits-and-piecewise-affine-lp-corrections.md), §§1–4, shared knots and polygonal connections after finite refinement. SHA-256 408ff7c644eeebf27f4c84f2f449a39a1e05809ab82feb8ac50041670038ee66

- [I] [*Irrational knot values for LP corrections with continuous rational data*](03-irrational-knot-values-with-continuous-rational-data.md), §§1 and 3–5, rationality on prescribed grids. SHA-256 f0ff1ad12a360cb5340e00a90afa287cb3875936e88e39d8f100b384b93661c2
