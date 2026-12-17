# Lipschitz selection of critical centres over compact metrizable bases

*Research note · Work in progress · 17 December 2026*

**Abstract.** At every point of a nonempty compact metrizable space, prescribe two arbitrary points of the closed Euclidean unit disc. Measure approximation errors in the maximum norm. In the fully split Stacey model, a single $100$-Lipschitz rule selects the continuous centre of a best affine approximant at each prescription's own critical radius. A punctured neighbourhood controls both the nearby prescriptions and their cluster values. This removes the tree structure from the earlier proof. We also determine the strength of the scalar insertion step. On every infinite compact Hausdorff base, its input family already contains a fixed rescaling of every normalized semicontinuous interval pair.

**Status.** The compact-base argument and the interval encoding received an independent written check. This note includes direct proofs of the steps used below. It has not been peer reviewed or verified in Lean. Priority is undetermined.

## 1. Data and theorem

Let $L$ be a nonempty compact Hausdorff space. Use

$$
 K=\{z\in\mathbb R^2:\|z\|_2\le1\},\qquad
 \|z\|=\max(|z_1|,|z_2|),\qquad B=[-1,1]^2.
$$

All distances in the plane, including Hausdorff distances, use $\|\cdot\|$. The Euclidean norm defines the shape of the target. Each $x\in L$ carries two tips, with prescribed values $p_x^+,p_x^-\in K$. We impose no regularity or measurability on the prescription $p$. Write

$$
 \delta(p,p')=\sup_{x\in L,\,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|.
$$

For open neighbourhoods $U$ of $x$ put

$$
 P_{p,x}(U)=\overline{\{p_y^\sigma:y\in U\setminus\{x\},\ \sigma=\pm\}}^{\,K},
 \qquad C_p(x)=\bigcap_{U\ni x}P_{p,x}(U).
 \tag{1}
$$

Both labels at $x$ itself are omitted. We keep the whole base in (1), including all isolated points near $x$.

Local data have the form $D=(p^+,p^-,C,r)$ with $p^\pm\in K$, $C\subseteq K$ compact and possibly empty, and $0\le r\le2$. Define

$$
 \begin{aligned}
 E_D^\sigma &= K\cap(p^\sigma+rB),&
 M_D&=\tfrac12(E_D^++E_D^-),\\
 R_D&=\bigcap_{a\in C}(a+rB),&
 S_D&=M_D\cap R_D,\\
 A_D&=C\cup\{p^+,p^-\},&
 F_D&=K\cap\bigcap_{a\in A_D}(a+rB).
 \end{aligned} \tag{2}
$$

An empty intersection of boxes denotes the whole plane. The set $S_D$ consists of the admissible midpoints. Its subset $F_D$ consists of centres that allow both tips to take the same value. Call $D$ feasible when $S_D\ne\varnothing$. Write

$$
 D_x(p,t)=(p_x^+,p_x^-,C_p(x),t),\qquad
 r_p=\sup_{x\in L}\min\{t\in[0,1]:S_{D_x(p,t)}\ne\varnothing\}.
 \tag{3}
$$

For fixed $x$, the admissible triples of two realized tip values and a radius form a closed subset of $K^2\times[0,1]$. The zero pair works at radius $1$. Thus the minima exist, and monotonicity gives feasibility at $r_p$ everywhere. Set $D_x=D_x(p,r_p)$.

**Theorem 1.** For every nonempty compact metrizable $L$ there is one map $p\mapsto f_p\in C(L,K)$ such that

$$
 f_p(x)\in S_{D_x}\quad(x\in L),\qquad
 \|f_p-f_{p'}\|_\infty\le100\,\delta(p,p').
 \tag{4}
$$

For each $p$, the minimum uniform tip error of a continuous affine map into $K$ on the fully split state space of §5 is $r_p$. Some minimizer has centre $f_p$. These conclusions also hold on a monotonically normal compact Hausdorff base, as defined in §3.

The centre at $x$ is the midpoint of the two realized tip values above $x$. The Lipschitz estimate concerns only the choice of centres as the prescription varies. Each centre is continuous in $x$. We give no quantitative selection of realized tip pairs or of the affine maps themselves.

## 2. Local intervals and punctured neighbourhoods

For an interval $I=[a,b]$, let $\operatorname{clip}_I t=\min(b,\max(a,t))$. This median is nonexpansive in all three entries for the maximum norm. For two intervals, $d_I$ denotes the maximum of their two endpoint differences in absolute value. Use coordinatewise clipping on boxes. Write $\pi_k$ for projection onto coordinate $k$.

A useful retraction $P:\mathbb R^2\to K$ is given by

$$
 \phi(t)=\sqrt{1-\min(|t|,1/\sqrt2)^2},\qquad
 P(s,t)=\bigl(\operatorname{clip}_{[-\phi(t),\phi(t)]}s,\
               \operatorname{clip}_{[-\phi(s),\phi(s)]}t\bigr).
 \tag{5}
$$

The absolute slope of $\phi$ is at most one on each smooth piece. Thus $P$ is nonexpansive. If $|s|\le1/\sqrt2$, it keeps $s$ and bounds the other magnitude by $\sqrt{1-s^2}$. The symmetric case is identical. If both magnitudes exceed $1/\sqrt2$, both output magnitudes equal $1/\sqrt2$. This proves that $P$ maps into $K$ and fixes $K$ pointwise. In particular it preserves each box $a+tB$ centred at $a\in K$ for $t\ge0$.

For feasible $D,D'$ with both cluster sets empty or both nonempty, define

$$
 d(D,D')=\max\left\{\max_{\sigma=\pm}\|p^\sigma-{p'}^\sigma\|,\
             d_H(C,C'),\ |r-r'|\right\}.
$$

Use zero for the Hausdorff term when both sets are empty.

**Lemma 2 (local intervals).** One can assign to every feasible $D$ and $b\in B$ nonempty compact intervals $J_k(D,b)\subseteq\pi_k S_D$, $k=1,2$, with the following properties.

* If $F_D\ne\varnothing$, then $J_k(D,b)=\pi_k F_D$.
* If $b_k\in J_k(D,b)$ for both $k$, then $P(b)\in S_D$.
* For all comparable data and all $b,b'\in B$,

$$
 \begin{aligned}
 \max_k d_I(J_k(D,b),J_k(D,b'))&\le\tfrac1{10}\|b-b'\|,\\
 \max_k d_I(J_k(D,b),J_k(D',b'))&\le
                  \max\{\|b-b'\|,100d(D,D')\}.
 \end{aligned} \tag{6}
$$

The appendix gives the construction and all estimates. This is the planar part of the earlier binary-tree argument. We next isolate the topological step.

**Lemma 3 (one neighbourhood for all centres).** For any relatively open $O\subseteq K$ containing $C_p(x)$, there is an open neighbourhood $U$ of $x$ such that

$$
 A_{D_y}\subseteq P_{p,x}(U)\subseteq O
 \quad\text{for every }y\in U\setminus\{x\}.
 \tag{7}
$$

*Proof.* At an isolated point $C_p(x)=\varnothing$ and one takes $U=\{x\}$. At a nonisolated point the nonempty compact sets $P_{p,x}(U)$ are directed downwards, so $C_p(x)$ is nonempty. If none of them lies in $O$, their intersections with $K\setminus O$ have the finite intersection property, a contradiction. For the resulting $U$ and each $y\ne x$ in $U$, the set $U\setminus\{x\}$ is itself an open neighbourhood of $y$. It controls both labels at $y$ and every element of $C_p(y)$. This proves (7), including the case of isolated $y$. $\square$

In particular $x\mapsto C_p(x)$ is upper semicontinuous, allowing empty values. Fix $0<\epsilon\le1$. At a nonisolated $x$, apply (7) to the open $\epsilon$-neighbourhood of $C_p(x)$. Every $s\in S_{D_x}$ is within $r_p$ of all of $C_p(x)$. Hence the same $U$ works for **every** such $s$ and gives

$$
 S_{D_x}\subseteq F_{D_y^+},\qquad
 D_y^+=D_y(p,r_p+\epsilon),\qquad y\in U\setminus\{x\}.
 \tag{8}
$$

Here $r_p+\epsilon\le2$. Compare $D_y^+$ with $D_y$ at the same point and the same input $b$. Only the radius changes. By Lemma 2,

$$
 \sup_{t\in\pi_k S_{D_x}}\operatorname{dist}(t,J_k(D_y,b))
       \le100\epsilon\qquad(k=1,2,\ b\in B).
 \tag{9}
$$

In particular, for any function $b:L\to B$, put
$[l_k(x),u_k(x)]=J_k(D_x,b(x))$. Applying (9) at the two endpoints at $x$ gives $l_k(y)\le l_k(x)+100\epsilon$ and $u_k(y)\ge u_k(x)-100\epsilon$ on the punctured neighbourhood. At isolated $x$ the assertion is immediate. Thus **the lower endpoint is upper semicontinuous and the upper endpoint is lower semicontinuous**. Even discontinuous $b$ is allowed here. The auxiliary radius in (8) is used only in this proof.

**Changing the prescription.** Keep $x$ fixed and let $\delta=\delta(p,p')$. For $a\in C_p(x)$, each set $P_{p',x}(U)\cap(a+\delta B)$ is nonempty. Indeed, comparison at identical indices and signs gives $P_{p,x}(U)\subseteq P_{p',x}(U)+\delta B$ because the right side is compact. Taking the directed intersection and reversing the roles of the prescriptions bounds the Hausdorff distance of the two cluster sets by $\delta$. At isolated $x$ both sets are empty. Retain any feasible realized pair at radius $r_p$ and increase the radius by $\delta$ to cover the new labels and cluster constraints. If the trial radius exceeds $1$, the zero pair suffices at $1$. By symmetry,

$$
 |r_p-r_{p'}|\le\delta,\qquad
 d(D_x(p,r_p),D_x(p',r_{p'}))\le\delta\quad(x\in L).
 \tag{10}
$$

The comparisons (9) and (10) have different roles. Only (10) compares prescriptions. In (9) we never take a Hausdorff distance between an empty cluster set and a nonempty one.

## 3. One scalar insertion operator

Write $\mathcal I(L)$ for the pairs $q=(l,u)$ with $-1\le l\le u\le1$, $l$ upper semicontinuous and $u$ lower semicontinuous. Give them the distance
$\rho(q,q')=\max(\|l-l'\|_\infty,\|u-u'\|_\infty)$. We need one map satisfying

$$
 \Theta(q)\in C(L,\mathbb R),\qquad l\le\Theta(q)\le u,\qquad
 \|\Theta(q)-\Theta(q')\|_\infty\le\rho(q,q').
 \tag{11}
$$

We use the closed-set formulation of **monotone normality**. To disjoint closed sets $A,D$ assign an open set $V(A,D)$ with
$A\subseteq V(A,D)\subseteq\overline{V(A,D)}\subseteq L\setminus D$.
Enlarging $A$ or shrinking $D$ must enlarge the assigned set in the sense of inclusion. For a compatible metric of diameter at most one, take
$V(A,D)=\{x:d(x,A)<d(x,D)\}$ with $d(x,\varnothing)=2$.
Thus all metrizable bases here have this property.

**Lemma 4 (nonexpansive insertion).** Monotone normality gives (11).

*Proof.* We give the construction to make the simultaneous norm estimate explicit.

**Continuous separators.** For each disjoint closed pair construct nested open sets at dyadic levels. Start with $U_0=V(A,D)$ and $U_1=L\setminus D$. Between consecutive levels $a<b$ at each stage insert

$$
 U_{(a+b)/2}=V(\overline{U_a},L\setminus U_b).
$$

Induction gives $\overline{U_a}\subseteq U_b$ for all dyadic $a<b$, and all the sets grow when $A$ grows or $D$ shrinks. The function
$w(x)=\inf(\{t:x\in U_t,\ t\text{ dyadic in }[0,1]\}\cup\{1\})$
is continuous. Its strict sublevel sets at $0<s\le1$ are unions of $U_t$ for $t<s$, and its strict superlevel sets at $0\le s<1$ are unions of $L\setminus\overline{U_t}$ for $t>s$. Then $v_{A,D}=1-w$ equals one on $A$ and zero on $D$, takes values in $[0,1]$ and increases under the same changes of the pair.

**Approximate insertion.** For $\epsilon>0$ and $t\in\mathbb R$ define

$$
 v_t(q)=v_{\{l\ge t+\epsilon\},\,\{u\le t-\epsilon\}},\qquad
 H_\epsilon(q)(x)=-1+\int_{-1}^{1}v_t(q)(x)\,dt.
$$

The two closed sets are disjoint. The integrand decreases with $t$ at every $x$ and lies in $[0,1]$. Upper and lower Riemann sums on an equal mesh differ by at most the mesh size uniformly in $x$, so $H_\epsilon(q)$ is continuous. The integrand equals one for $t\le l(x)-\epsilon$ and zero for $t\ge u(x)+\epsilon$. This gives
$l-\epsilon\le H_\epsilon(q)\le u+\epsilon$, with values in $[-1,1]$.

Put $d=\rho(q,q')$. The first closed set at $(q,t)$ is contained in the first at $(q',t-d)$, and the second contains its counterpart at $(q',t-d)$. Hence $v_t(q)\le v_{t-d}(q')$. Shifting the interval of integration to $[-1-d,1-d]$ gains at most $d$, since $0\le v_t\le1$. Reversing the comparison proves that $H_\epsilon$ is nonexpansive.

**Exact insertion.** Let $\epsilon_n=2^{-n}$ and $g_0(q)=0$. Having $l-\epsilon_n\le g_n\le u+\epsilon_n$, set

$$
 q_n=\bigl(\max(l,g_n-\epsilon_n),\ \min(u,g_n+\epsilon_n)\bigr),
 \qquad g_{n+1}(q)=H_{\epsilon_{n+1}}(q_n).
$$

The intervals $[l,u]$ and $[g_n-\epsilon_n,g_n+\epsilon_n]$ overlap at every point, and $q_n\in\mathcal I(L)$. The next error is at most $\epsilon_{n+1}$. Also
$\|g_{n+1}-g_n\|_\infty\le\epsilon_n+\epsilon_{n+1}$.
Maxima and minima preserve the joint nonexpansive bound, so $q\mapsto g_n(q)$ is nonexpansive by induction. The uniform limit gives (11). $\square$

## 4. A continuous centre at the critical radius

Fix the same $\Theta$ for all prescriptions, both coordinates and every step of the iteration. On $C(L,B)$ define

$$
 (\mathcal U_p b)_k=\Theta(l_k,u_k),\qquad
 [l_k(x),u_k(x)]=J_k(D_x(p,r_p),b(x)).
$$

The endpoint orientations in §2 give legitimate inputs. By (6), (10) and (11),

$$
 \begin{aligned}
 \|\mathcal U_p b-\mathcal U_p b'\|_\infty
      &\le\tfrac1{10}\|b-b'\|_\infty,\\
 \|\mathcal U_p b-\mathcal U_{p'} b'\|_\infty
      &\le\max\{\|b-b'\|_\infty,100\delta(p,p')\}.
 \end{aligned} \tag{12}
$$

Start all iterations at the zero function. For each $p$ the first estimate bounds successive increments by a geometric sequence. Completeness gives a continuous fixed point $b_p$. By the second estimate the distance between two iterates of equal index is at most $100\delta(p,p')$ by induction. The bound passes to the limits. Keeping the iteration in the comparison matters because a direct comparison of two fixed points in the second line would only give $a\le\max(a,100\delta)$.

At each $x$ the coordinates of $b_p(x)$ lie in their own intervals. Lemma 2 now gives

$$
 f_p=P\circ b_p\in C(L,K),\qquad f_p(x)\in S_{D_x}.
$$

Nonexpansiveness of $P$ proves (4). We have used the original radius $r_p$ throughout the iteration.

## 5. Realization on the fully split state space

Take $\widehat L=L\times\{0,+1,-1\}$. The tips $(x,\pm1)$ are isolated. A basic neighbourhood of $(x,0)$ is

$$
 \{(x,0)\}\ \cup\ ((U\setminus\{x\})\times\{0,+1,-1\})
 \qquad(U\text{ open in }L,\ x\in U).
$$

Hausdorff separation follows from that of the base and the exclusion of the two tips above the centre of a basic neighbourhood. Finitely many such neighbourhoods covering the compact central layer leave at most the tips over their finitely many centres uncovered. Thus $\widehat L$ is compact. Its metrizability is never needed.

Form the real function system and its state space

$$
 \begin{aligned}
 E&=\{u\in C(\widehat L,\mathbb R):
              2u(x,0)=u(x,+1)+u(x,-1)\ \text{for every }x\},\\
 \mathcal S&=\{\omega\in E^\ast:\omega\ge0,\ \omega(1)=1\}
              \quad\text{with the weak-star topology}.
 \end{aligned}
$$

Write $j_0(x),j_+(x),j_-(x)$ for the evaluation states. Their midpoint relation is $2j_0=j_++j_-$. The centre of a continuous affine map $A:\mathcal S\to K$ is $A\circ j_0$. We claim

$$
 r_p=\min_{A:\mathcal S\to K\ \mathrm{continuous\ affine}}
       \ \sup_{x\in L,\,\sigma=\pm}\|A(j_\sigma(x))-p_x^\sigma\|.
 \tag{13}
$$

**Lower bound.** Let the displayed error of $A$ be $t$. Its centre at $x$ lies in $M_{D_x(p,t)}$. For $a\in C_p(x)$ direct the pairs of neighbourhoods of $x$ and $a$ by reverse inclusion. By (1) we can choose $y\ne x$ in the first and a label $p_y^\sigma$ in the second. Along this net $p_y^\sigma\to a$ and $j_\sigma(y)\to j_0(x)$ by the split topology. Hence $\|A(j_0(x))-a\|\le t$. This proves membership in $R_{D_x(p,t)}$ as well. For $t\le1$ use (3), and for $t>1$ use $r_p\le1$.

**Half-differences.** Write $f=f_p$ and $r=r_p$. For each $x$, set $z=f(x)$ and minimize $\|h_x\|$ subject to $z+h_x\in E_{D_x}^+$ and $z-h_x\in E_{D_x}^-$. Feasibility of $z$ makes the constraint set compact and nonempty. Put

$$
 d_x=\max_{\sigma=\pm}(\|f(x)-p_x^\sigma\|-r)_+,\qquad a_+=\max(a,0).
$$

For any $\tau>0$, (8) with $\epsilon<\min(1,\tau/2)$ and continuity of $f$ give each $x$ a neighbourhood on which $d_y<\tau$ for every $y\ne x$. Take a finite subcover. All points with $d_y\ge\tau$ lie among its finitely many centres.

To pass this property to $h_x$, let
$J=(p_x^+-z+rB)\cap(z-p_x^-+rB)$ and $k=\operatorname{clip}_J 0$.
The box contains $h_x$. In each coordinate the distance from zero to an intersection of overlapping intervals is the larger of the two distances to the intervals. Thus $\|k\|\le d_x$. If $z\pm k\in K$, minimality gives $\|h_x\|\le d_x$. Otherwise one of $\|z\pm k\|_2$ exceeds one. Averaging the squared Euclidean norms of $z\pm h_x$ and expanding the square for the offending sign gives

$$
 \|h_x\|_2^2\le1-\|z\|_2^2\le2\sqrt2\,d_x+2d_x^2 .
$$

Therefore $h\in c_0(L)$ on the discrete index set, meaning every positive superlevel set of $\|h_x\|$ is finite.

**Extension.** Put $f(x)$ on $(x,0)$ and $f(x)\pm h_x$ on the tips. The resulting function is continuous. At a central point one can exclude the finitely many other exceptional fibres, and the two tips at that point are already omitted. Its coordinates $u_1,u_2$ belong to $E$. The map
$A_p(\omega)=(\omega(u_1),\omega(u_2))$ is continuous affine and takes values in $K$, since every inequality $\theta_1u_1+\theta_2u_2\le1$ for a Euclidean unit vector $\theta$ survives application of a state. This proves (13) and realizes $f_p$. No values of the target prescription on other states have been assumed.

**Why the tips are the extreme boundary.** Identify $C(L,\mathbb R)$ with the functions constant on fibres. An extreme state $\omega$ satisfies $\omega(gu)=\omega(g)\omega(u)$ for $u\in E$ and $0\le g\le1$ in this subalgebra. Indeed, multiplication by $g$ and $1-g$ splits $\omega$ into two positive functionals. Normalize the nonzero summands and apply extremality. A positive summand of mass zero vanishes since $\pm u\le\|u\|_\infty 1$. By rescaling, the identity holds for every real $g$ in the subalgebra. Thus the restriction is evaluation at some $x$. Otherwise finitely many functions in its kernel would have sum of squares bounded below by a positive constant, contradicting multiplicativity and positivity.

The states restricting to evaluation at $x$ form a face, as one sees by testing $|g-g(x)|$ in any convex decomposition. Every such state kills $(g-g(x))u$ because $\pm(g-g(x))u\le\|u\|_\infty |g-g(x)|$. Each $u$ is the sum of its central function and opposite tip corrections in $c_0(L)$, by the same punctured-neighbourhood and finite-cover argument applied to its difference from the central function. A correction on a single fibre $y\ne x$ is killed by taking $g(x)=0$ and $g(y)=1$ in $C(L,\mathbb R)$. By uniform approximation with finite truncations, the state sees only the correction at $x$. The state assigns to the unit signed correction there a value in $[-1,1]$, so this face is precisely the segment from $j_-(x)$ to $j_+(x)$. Its two endpoints are extreme. This identifies the error in (13) using only the displayed function system.

## 6. How much scalar insertion does the construction require?

Let $\mathcal G_1(L)$ consist of the first-coordinate endpoint pairs of
$x\mapsto J_1(D_x(p,r_p),b(x))$ as $p$ varies over all prescriptions and $b$ over $C(L,B)$. By §2, $\mathcal G_1(L)\subseteq\mathcal I(L)$. We measure these pairs by $\rho$, independently of how they were produced.

**Proposition 5 (encoding all normalized pairs).** If $L$ is infinite, then
$\tfrac14\mathcal I(L)\subseteq\mathcal G_1(L)$. The same inclusion holds if only the initial input $b=0$ is used. All prescriptions in the encoding have the same true critical radius $1/4$.

*Proof.* Fix $q=(l,u)\in\mathcal I(L)$ and $s=1/4$. Use the two labels

$$
 p_x^+=\bigl(s(1+l(x)),s\bigr),\qquad
 p_x^-=\bigl(s(u(x)-1),-s\bigr).
 \tag{14}
$$

Their Euclidean norms are at most $\sqrt5\,s<1$. On the first axis the positive label is nonnegative and the negative one is nonpositive. Upper semicontinuity of $l$ bounds all positive cluster coordinates from above by $s(1+l(x))$. Lower semicontinuity of $u$ bounds all negative cluster coordinates from below by $s(u(x)-1)$. Consequently the first-coordinate extrema of $A_{D_x(p,s)}$ are precisely the two prescribed coordinates, even at isolated points. Its second-coordinate extrema are $-s,s$. Thus

$$
 \bigcap_{a\in A_{D_x(p,s)}}(a+sB)
       =[s\,l(x),s\,u(x)]\times\{0\}\subseteq K.
 \tag{15}
$$

In particular the radius $s$ works everywhere. An infinite compact space has a nonisolated point. There each sign separately has a cluster value by compactness, so $C_p(x)$ contains values of second coordinates $s$ and $-s$. The cluster constraints alone force $r_p\ge s$. This proves equality. The first clause of Lemma 2 now gives $J_1=[s\,l(x),s\,u(x)]$ for every input. $\square$

For finite Hausdorff $L$ all points are isolated and $r_p=0$ for every prescription. At that radius the auxiliary intervals are singletons. The encoding in Proposition 5 requires the nonisolated point, while insertion on a finite discrete space is immediate by taking midpoints.

**Corollary 6.** For a nonempty compact Hausdorff space $L$ the following are equivalent.

1. There is one nonexpansive scalar insertion operator on $\mathcal G_1(L)$ for the distance $\rho$.
2. There is such an operator on all of $\mathcal I(L)$.
3. The base $L$ is monotonically normal.

*Proof.* In the infinite case an operator $\Theta_1$ in item 1 gives
$\Theta(q)=4\Theta_1(q/4)$ by Proposition 5. Both rescalings cancel in the norm estimate. The finite case was just noted. Restriction gives the converse and Lemma 4 proves that 3 implies 2.

For necessity in item 3, suppose (11) holds. For disjoint closed sets $A,D$ write

$$
 q_{A,D}=(\mathbf1_A,1-\mathbf1_D),\qquad
 g_{A,D}=\Theta(q_{A,D}),\qquad
 h_{A,D}=\Theta(q_{A,D}-1/2)+1/2,
$$

where the shift acts on both endpoints. Both input pairs belong to $\mathcal I(L)$. The two continuous outputs $g,h$ are one on $A$ and zero on $D$. For disjoint closed $A',D'$ with $A'\subseteq A$ and $D'\supseteq D$, the endpoints of $q_{A',D'}$ are at most the corresponding endpoints of $q_{A,D}$ and all lie in $[0,1]$. Hence
$\rho(q_{A',D'},q_{A,D}-1/2)\le1/2$ and $g_{A',D'}\le h_{A,D}$. Define

$$
 V(A,D)=\bigcup_{\substack{A'\subseteq A,\ D'\supseteq D\\
                    A',D'\ {\rm closed},\ A'\cap D'=\varnothing}}
              \{x:g_{A',D'}(x)>1/2\}.
$$

The set is open, contains $A$ and grows under the required changes of the pair. Its closure lies in $\{h_{A,D}\ge1/2\}$ and misses $D$. This gives the property in §3 without assuming any order or translation rule for $\Theta$. $\square$

**Scope of necessity.** Corollary 6 concerns an operator whose inputs are intervals, with constant one for the endpoint distance. A rule choosing centres in $S_{D_x}$ may use all the original data. Even for (14), the common-tip constraint in (15) can be stricter than the midpoint constraint. For instance, take a convergent sequence with its limit, $l=u=0$ everywhere and (14). At a single isolated point realize the pair $(2s,0),(0,0)$, and use the zero pair elsewhere. This gives a continuous centre and a finitely supported half-difference at the minimum error $s$. Its midpoint $(s,0)$ at the exceptional point lies outside (15). Monotone normality as a necessary condition for a Lipschitz centre rule remains unresolved here.

## Appendix. Proof of the local interval lemma

The planar construction is included to make the proof independent of the base. First we choose points in box cuts of $M_D$. We use that choice twice near the ends of a segment obtained at an enlarged radius. Shortening the corrected segment at the original radius controls the slope of the coupled coordinate.

### A. A point in a box cut

For a closed coordinate box $J\subseteq B$ meeting $M=M_D$, we construct a choice $W\in M\cap J$ such that

$$
 \|W-W'\|\le5s,\qquad
 s=\max\left\{\max_{\sigma=\pm}\|p^\sigma-{p'}^\sigma\|+|r-r'|,
                  \ \max_{k=1,2}d_I(\pi_kJ,\pi_kJ')\right\}.
 \tag{A1}
$$

Each $E_D^\sigma$ changes in Hausdorff distance by at most $s$. Starting at $a\in E_D^\sigma$, move towards the new label up to first entry in its new box. This costs $(\|a-{p'}^\sigma\|-r')_+\le s$ and the segment stays in $K$. Reverse the roles for the other direction. Taking means gives $d_H(M,M')\le s$.

Choose right, left, top and bottom supporting points of $M$ moving by at most $s$. For example, in each $E=E_D^\sigma$ take the right support point
$(\max\pi_1 E,\operatorname{clip}_{\pi_2 E}0)$, then average the two choices. At the rightmost first coordinate, reducing the absolute value of the second coordinate in this manner preserves the disc and box constraints. The bound follows from the changes of projection endpoints. The other directions follow by symmetry.

Write $\pi_k M=[c_k-h_k,c_k+h_k]$. If $r=0$, take the only point of $M$. Otherwise $(1-r/2)p^\sigma+(r/2)K\subseteq E_D^\sigma$ by convexity and the diameter bound $2$. The prescription boxes give the other bound, so $r/2\le h_k\le r$. Normalize coordinate $k$ by subtracting $c_k$ and dividing by its own $h_k$. In the resulting square the segment joining the right and top support points meets the nonnegative diagonal ray. The coordinate sum stays nonnegative and the difference changes sign or vanishes. The left and bottom points give a point on the opposite ray. Hence $c=(c_1,c_2)\in M$ by convexity.

In original coordinates join the bottom support point through $c$ to the top point and write this path as $(\alpha(y),y)$. Join left through $c$ to right as $(x,\gamma(x))$. Both paths lie in $M$. The half-width ratio bounds both slopes in absolute value by two. In normalized coordinates the absolute value of each output is at most that of its input. Set

$$
 \begin{aligned}
 D_k^\circ&=\pi_k M\cap\pi_k J,\qquad b_k=\operatorname{clip}_{D_k^\circ}c_k,\\
 X_1&=\operatorname{clip}_{D_1^\circ}\alpha(b_2),\qquad
 X_2=\operatorname{clip}_{D_2^\circ}\gamma(b_1),\qquad W=(X_1,X_2).
 \end{aligned}
$$

In normalized coordinates suppose $|\bar b_1|\ge|\bar b_2|$. The first clip gives $\bar X_1=\bar b_1$, since $\bar b_1$ is the point of its interval nearest zero and the input has magnitude at most $|\bar b_1|$. The second output lies between its input and $\bar b_2$, hence $|\bar X_2|\le|\bar b_1|$. Using $\bar X_2$ in place of $\bar b_2$ preserves the first output. The reverse ordering exchanges the coordinates. Returning to original coordinates gives

$$
 X_1=\operatorname{clip}_{D_1^\circ}\alpha(X_2),\qquad
 X_2=\operatorname{clip}_{D_2^\circ}\gamma(X_1).
$$

For any $q\in M\cap J$, the displacements from $W$ to the two path points at $X_2,X_1$ and to $q$ are $(u,0),(0,v),(s_1,s_2)$ with $us_1,vs_2\le0$ by clipping. If either $u$ or $v$ vanishes, $W$ lies on a path. Otherwise the nonnegative weights $-s_1/u,-s_2/v,1$ give zero weighted displacement. Normalizing them proves $W\in M$. Its coordinates already lie in $J$.

When both radii are positive, the centre $c$, the four support points, the endpoints of $D_k^\circ$ and the values $b_k$ move by at most $s$. Transfer $(\alpha(b_2),b_2)$ to the matching primed path segment at the same interpolation fraction. The move costs at most $s$. The resulting second coordinate is within $2s$ of $b'_2$, so the slope bound gives
$|\alpha(b_2)-\alpha'(b'_2)|\le s+2(2s)=5s$. The same proof applies to $\gamma$. Clipping preserves this bound. If either radius is zero the Hausdorff estimate against a singleton suffices. This proves (A1), including degenerate cuts.

### B. Returning to the feasible set

For $z\in K$ and feasible $D$ we need

$$
 \operatorname{dist}(z,S_D)\le3\eta,\qquad
 \eta=\max_{a\in A_D}(\|z-a\|-r)_+ .
 \tag{A2}
$$

Number the labels by $k=1,2$. Move from $z$ towards each $p^k$ as in part A to get $q_k=(x_k,y_k)\in E_D^k$ within $\eta$ of $z$. If their mean $m$ belongs to $R_D$, we are done. This includes an empty $C$, and also $r=0$ by feasibility of the unique midpoint.

Otherwise follow the segment from $m$ to a point of $S_D$ until first entry into $R_D$. It stays in $M_D$. At least one active face was violated at $m$, since entry time is the largest lower endpoint of the four coordinate constraint intervals in the segment parameter. Exchange or reflect axes so that the face has first coordinate $c$ with $m_1<c=b_1-r$ for some $b\in C$. Such a $b$ exists by compactness. Then
$z_1-\eta\le m_1<c\le z_1+\eta$.

Choose $t_k\in[x_k,\max\pi_1 E_D^k]$ with $t_1+t_2=2c$. The sum of the lower endpoints is $2m_1<2c$, and the first entry point witnesses that the sum of the upper endpoints is at least $2c$.

For $t_k\le c+r$ interpolate from $q_k$ to $b$ at fraction
$\lambda_k=(t_k-x_k)/(c+r-x_k)$. The fraction lies in $[0,1]$ when the denominator is positive. In the only other case $x_k=t_k=c+r$, take $\lambda_k=0$. The new second coordinate is within $\eta+r\lambda_k$ of $z_2$ because $|b_2-z_2|\le r+\eta$. Clip it to $[p^k_2-r,p^k_2+r]$. This interval meets the vertical disc section at $t_k$ by the choice of $t_k$, so clipping stays inside that section. The interval has distance at most $\eta$ from $z_2$, which preserves the bound.

If both interpolations apply, then

$$
 r\lambda_k=t_k-c+(1-\lambda_k)(c-x_k),\qquad
 \sum_k r\lambda_k\le\sum_k(c-x_k)_+\le4\eta.
$$

The mean second coordinate is within $3\eta$ of $z_2$. If $t_1>c+r$, then $x_2\le t_2<c-r$ and $r<c-x_2\le2\eta$. Take any point of $E_D^1$ over $t_1$. Its second coordinate is within $2r+\eta$ of $z_2$ by comparison through $p^1$. For the other tip $r\lambda_2\le t_2-x_2\le2\eta-r$. The mean second-coordinate error is bounded by

$$
 \tfrac12\bigl((2r+\eta)+(\eta+2\eta-r)\bigr)=2\eta+r/2\le3\eta .
$$

Exchanging labels covers the other overshoot. We now have a point of $M_D$ over $c$. Clip its second coordinate to $\pi_2 R_D$. This interval meets the section of $M_D$ at $c$ by the first entry point, and its distance to $z_2$ is at most $\eta$. The final point lies in $S_D$, with first-coordinate error at most $\eta$. This proves (A2).

### C. Constructing the two intervals

For $A=A_D$ let

$$
 e=(\operatorname{diam}(A)/2-r)_+,\qquad
 \widehat r=r+e,\qquad Q=\bigcap_{a\in A}(a+\widehat r B),\qquad G=K\cap Q .
$$

The $k$th interval of $Q$ is
$[\max_{a\in A}a_k-\widehat r,\min_{a\in A}a_k+\widehat r]$.
Both are nonempty, since the diameter equals the larger coordinate width. By (5), $P\circ\operatorname{clip}_Q$ maps $K$ onto $G$ and fixes $G$. In particular $G$ is nonempty and $e=0$ exactly when $F_D$ is nonempty.

For two comparable inputs let $d=d(D,D')$. We have $d_H(A,A')\le d$, so the half-diameters differ by at most $d$. Taking the maximum with the radius bounds the change of $\widehat r$ by $d$. Comparing the endpoints of $Q$ and applying the two clipping maps followed by $P$ to the same argument gives

$$
 |e-e'|\le2d,\qquad
 \max_k d_I(\pi_k Q,\pi_k Q')\le2d,\qquad d_H(G,G')\le2d .
 \tag{A3}
$$

When $e=0$ put $J_k(D,b)=\pi_kG$. Any simultaneous choice of coordinates belongs to $Q$, so its image under $P$ belongs to $G=F_D\subseteq S_D$.

When $e>0$, some coordinate interval of $Q$ is a singleton. Choose such an axis $i$, preferring $1$ in a tie, and let $j$ be the other axis. Then $G$ is a segment, possibly a point, with coordinatewise lower and upper endpoints $a,b^\ast$. In particular $a_i=b_i^\ast$ and $\ell=b_j^\ast-a_j\ge0$. For any $z\in\{a,b^\ast\}$ the excess in (A2) is at most $e$. Thus the box

$$
 J(z)=B\cap R_D\cap(z+3eB)
$$

meets $M_D$. Apply part A to these two boxes at radius $r$, obtaining $u$ for $a$ and $v$ for $b^\ast$. Both lie in $S_D$ and
$\|u-a\|,\|v-b^\ast\|\le3e$.

If $e,e'>0$, the coordinatewise lower and upper endpoints of $G$ change by at most $2d$ by (A3), even if the axes switch. Each bound of $R_D$ changes by at most $2d$ when both cluster sets are nonempty. For two empty sets omit that constraint. The extra box bounds change by at most $2d+3(2d)=8d$. Taking the intersection preserves this estimate, and (A1) gives

$$
 \max(\|u-u'\|,\|v-v'\|)\le40d .
 \tag{A4}
$$

Put $m=(u+v)/2$, $w=(v-u)/2$, $h=(w_j-30e)_+$, $N=\max(w_j,30e)$ and $\beta=w_i/N$. For the argument $b\in B$ define

$$
 \begin{aligned}
 J_j(D,b)&=[m_j-h,m_j+h],\\
 J_i(D,b)&=\{m_i+\beta\operatorname{clip}_{[-h,h]}(b_j-m_j)\}.
 \end{aligned} \tag{A5}
$$

We have $|w_i|\le3e$, $|\beta|\le1/10$ and $0\le h\le\ell/2$ because $w_j\le\ell/2+3e$. For $h=0$ the graph is the point $m$, including when $w_j<0$. Otherwise $N=w_j$ and the graph
$(s_i,s_j)=(m_i+\beta t,m_j+t)$ for $|t|\le h$ lies in the segment $[u,v]\subseteq S_D$. Consequently each interval lies in the required projection. When both coordinates of $b$ belong to their intervals, $b$ itself lies on this graph and $P$ fixes it. The input estimate in the first line of (6) follows from the bound on $|\beta|$.

### D. Comparing the intervals

The case $e=e'=0$ follows from (A3). For $e>0$ the free interval in (A5) has endpoints

$$
 L_j=\min(m_j,u_j+30e),\qquad U_j=\max(m_j,v_j-30e).
 \tag{A6}
$$

**Same constrained axis, both enlargements positive.** Write $q=\|b-b'\|$ and $\Lambda=\max(q,100d)$. By (A3) and (A4), $m,w$ change by at most $40d$, $N$ by at most $60d$ and $h,L_j,U_j$ by at most $100d$. For $s=\operatorname{clip}_{[-h,h]}(b_j-m_j)$,

$$
 |s|\le N,\qquad |s-s'|\le\max(q+40d,100d),\qquad
 N|\beta-\beta'|\le |w_i-w'_i|+|\beta'|\,|N-N'|\le46d .
$$

The singleton coordinates differ by at most
$40d+46d+\tfrac1{10}\max(q+40d,100d)\le90d+\Lambda/10\le\Lambda$.
This comparison stays uniform as $N$ decreases to zero.

**Different constrained axes, both enlargements positive.** Each free projection of $G$ is within $2d$ of a singleton projection of $G'$ or conversely. Thus both lengths are at most $4d$. Every graph point is within $2d$ of its midpoint $m$, since $h\le\ell/2$ and $|\beta|\le1/10$. The two midpoints differ by at most $40d$, so arbitrary graph points are within $44d$. This bounds both interval distances.

**One positive enlargement.** Let $e>0=e'$ and use the axes of the positive side. We have $e\le2d$. Every value of the constrained coordinate is within $3e$ of $a_i$, while $\pi_iG'$ is within $2d$ of $\{a_i\}$. This costs at most $8d$. In (A6), $m_j\ge a_j-3e$ and $|u_j-a_j|\le3e$, so
$a_j-3e\le L_j\le a_j+33e$.
Likewise $b_j^\ast-33e\le U_j\le b_j^\ast+3e$. Comparing to $\pi_jG'$ by (A3) costs at most $33e+2d\le68d$. The comparison is symmetric in the two inputs. This proves the second line of (6) in all cases and completes Lemma 2. $\square$

## Relation to earlier work and limits of the result

* **Earlier centre estimates.** The [standard Cantor binary tree note](01-lipschitz-critical-centres-on-the-standard-cantor-binary-tree.md), Lemmas 2–4 and Theorem 1, gives the disc construction and the bound $100$ in that setting. The appendix here proves just the interval estimates needed for the iteration. Lemma 3 replaces the use of cylinders and subsequences. The theorem covers locally finite rooted trees with their vertex-and-end topology because the finite levels give a compact metrizable path space after padding finite paths with a terminal symbol. No representation by a tree is required for a general base.
* **Attainment for one prescription.** [Best uniform affine approximation on Stacey simplices over compact Hausdorff bases](01-best-affine-approximation-on-stacey-simplices-over-compact-hausdorff-bases.md), §1, treats the planar existence question for a wider range of targets and splitting sets. [The critical radius and two obstructions to attainment on Stacey simplices](01-stacey-simplices-critical-radius-and-two-obstructions.md), Theorem 1 and Proposition 2, separates the infimum from the conditions at equality. The additional requirement in (4) is one quantitative choice across all prescriptions.
* **Scalar insertion.** The metric input in §3 corresponds to N. J. Kalton, [*Extending Lipschitz maps into C(K)-spaces*](https://kaltonmemorial.missouri.edu/assets/docs/isrjm2007.pdf#page=8), Israel Journal of Mathematics **162** (2007), 275–315, Theorem 3.4, p. 282, applied with the endpoint pairs as parameters. For the monotonically normal case compare L. Candido (2026), [version 1, Definition 2 and Lemma 4](https://arxiv.org/html/2612.15848v1). The scalar estimate has constant one. The constant in (4) comes from the planar estimates.
* **Split model.** Compare O. F. K. Kalenda, J. Rondoš and J. Spurný (2023), [version 2, §§14.1–14.2, especially Proposition 14.1(a)](https://arxiv.org/pdf/2305.16920v2#page=98), and O. F. K. Kalenda and J. Spurný (2024), [version 2, §6.2, Proposition 6.13(b)–(c)](https://arxiv.org/pdf/2401.16100v2#page=32). The attribution of simplexhood to P. J. Stacey (1979), [*Choquet simplices with prescribed extreme and Šilov boundaries*](https://doi.org/10.1093/qmath/30.4.469), Theorem 3, is indirect through §14.1 of the first reference. We make no claim of direct verification of that theorem.

These references record the comparison from earlier source checks. The proofs above do not require the cited insertion or representation theorems. The best possible constant and the existence of a uniform Lipschitz centre rule on arbitrary compact Hausdorff bases remain open here.
