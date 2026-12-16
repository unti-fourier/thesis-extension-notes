# Lipschitz selection of critical centres on the standard Cantor binary tree

**Research note · Work in progress · 16 December 2026**

At every finite vertex and every infinite end of the binary tree, prescribe two arbitrary points of the Euclidean unit disc. Measure error in the maximum norm. In the fully split Stacey model, we select the continuous midpoint of a best affine approximant by a single $100$-Lipschitz rule on the space of prescriptions. Each prescription uses its own minimum error.

The key step is to replace a planar set of admissible centres by two intervals. One interval can depend on the other coordinate, with Lipschitz constant at most $1/10$. A single scalar insertion operator then gives a contraction on continuous functions. Iteration from a common initial function preserves the constant $100$.

The argument has been checked on paper, including an independent check of the interval construction. It has not been peer reviewed or verified in Lean. Priority is undetermined.

## 1. The base, the data and the theorem

Write $V=\{0,1\}^{<\mathbb N}$ for finite words, including the empty word, and $X=\{0,1\}^{\mathbb N}$ for infinite words. On $L=V\sqcup X$ every finite word is isolated. At an infinite word $x$, the sets $U_{x|n}$ form a neighbourhood base, where

$$
 U_v=\{y\in L:v\text{ is a prefix of }y\}
     =\{v\}\sqcup U_{v0}\sqcup U_{v1}.
$$

Each cylinder is clopen. Padding a finite word with repetitions of a terminal symbol $\ast$ identifies $L$ with the closed subspace of $\{0,1,\ast\}^{\mathbb N}$ in which every symbol after the first $\ast$ is also $\ast$. Thus $L$ is compact metrizable and $X$ is a closed Cantor subspace. A sequence converging to an end may contain both finite vertices and other ends.

Let

$$
 K=\{z\in\mathbb R^2:\|z\|_2\le1\},\qquad
 \|z\|=\max(|z_1|,|z_2|),\qquad B=[-1,1]^2 .
$$

Distances, diameters and Hausdorff distances $d_H$ use $\|\cdot\|$ throughout. Every $x\in L$ has two split tips. An **end** belongs to $X$, whereas a **tip** lies over a base point, which can itself be an end. A prescription $p$ assigns values $p_x^\sigma\in K$ to both tips, $\sigma\in\{+,-\}$. There is no continuity or measurability hypothesis on $p$. Put

$$
 \delta(p,p')=\sup_{x\in L,\,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|,\qquad
 C_p(x)=\bigcap_{U\ni x}
 \overline{\{p_y^\sigma:y\in U\setminus\{x\},\ \sigma=\pm\}}^{\,K}.
 \tag{1}
$$

The intersection uses open neighbourhoods in $L$. It is empty at isolated vertices and nonempty compact at ends. At an end both signs at the end itself are omitted, while prescriptions on finite extensions of every prefix contribute to the cluster set.

For local data $D=(p^+,p^-,C,r)$ with $p^\pm\in K$, $C\subseteq K$ compact, possibly empty, and $0\le r\le2$, set

$$
 \begin{aligned}
 E_D^\sigma&=K\cap(p^\sigma+rB),&
 M_D&=\tfrac12(E_D^++E_D^-),\\
 R_D&=\bigcap_{a\in C}(a+rB),&
 S_D&=M_D\cap R_D,\\
 A_D&=C\cup\{p^+,p^-\},&
 F_D&=K\cap\bigcap_{a\in A_D}(a+rB).
 \end{aligned}
 \tag{2}
$$

An empty intersection of boxes means $\mathbb R^2$. The compact convex set $S_D$ consists of midpoints of admissible tip pairs subject to the cluster constraints. The subset $F_D$ consists of points that can be used for both tips. Call $D$ feasible if $S_D\ne\varnothing$. Write

$$
 D_x(p,t)=(p_x^+,p_x^-,C_p(x),t),\qquad
 r_p=\sup_{x\in L}\min\{t\in[0,2]: S_{D_x(p,t)}\ne\varnothing\}.
 \tag{3}
$$

For fixed $x$ the triples consisting of two admissible tip values and a radius, with their midpoint satisfying the cluster constraints, form a closed subset of $K^2\times[0,2]$. The zero pair meets all the constraints at radius $1$. Hence the minimum exists, $0\le r_p\le1$, and monotonicity gives feasibility at $r_p$ everywhere. Abbreviate $D_x=D_x(p,r_p)$.

**Theorem 1.** There is one map $p\mapsto f_p\in C(L,K)$ such that

$$
 f_p(x)\in S_{D_x}\quad(x\in L),\qquad
 \|f_p-f_{p'}\|_\infty\le100\,\delta(p,p').
 \tag{4}
$$

In the Stacey state space of Section 5, $r_p$ equals the minimum uniform error on the split tips among continuous affine maps into $K$. For each $p$ there is such a minimizer with centre $f_p$.

The estimate compares **centres as the prescription varies**. The variable $x$ on the tree is subject only to continuity. It gives no Lipschitz bound for the realized tip values or the full affine maps. An earlier construction using a separate trial radius on each cylinder gave the comparison bound $300$. The proof here works at $r_p$ throughout the selection and uses no cylinder selection rule.

**Variation of the radius.** For feasible $D,D'$ with $C,C'$ either both nonempty or both empty, put

$$
 d(D,D')=\max\{\max_{\sigma=\pm}\|p^\sigma-{p'}^\sigma\|,\ d_H(C,C'),\ |r-r'|\},
 \tag{5}
$$

with the Hausdorff term zero for two empty sets. For an end $x$ and $a\in C_p(x)$, choose $y_n\in U_{x|n}\setminus\{x\}$ and signs $\sigma_n$ with $p_{y_n}^{\sigma_n}\to a$. Along the same indices and signs the primed labels have a convergent subsequence. Its limit belongs to $C_{p'}(x)$ and lies within $\delta=\delta(p,p')$ of $a$. Reversing the roles gives Hausdorff distance at most $\delta$. At a finite vertex both cluster sets are empty.

Keeping a feasible tip pair at each point at radius $r_p$ and increasing the radius by $\delta$ preserves both its tip constraints and the cluster constraints for its midpoint. If this trial radius exceeds $1$, use feasibility at $1$ instead. Interchanging the two prescriptions gives

$$
 |r_p-r_{p'}|\le\delta,\qquad
 d\bigl(D_x(p,r_p),D_x(p',r_{p'})\bigr)\le\delta\quad(x\in L).
 \tag{6}
$$

## 2. A smaller set of admissible centres

The full sets $S_D$ can vary too rapidly for direct coordinatewise insertion. Here is an example at the true minimum error. Fix $x_\ast\in X$ and $0\le t\le1/16$. Use the ordered pairs

$$
 \bigl((-1/2,0),(1,0)\bigr)\quad\text{at }x_\ast,\qquad
 \bigl((1-t,0),(-t,0)\bigr)\quad\text{elsewhere}.
$$

The cluster set at $x_\ast$ contains two points at distance $1$. Radius $1/2$ is feasible everywhere with constant centre $(1/2-t,0)$, using $(0,0),(1-2t,0)$ over $x_\ast$ and coinciding tips elsewhere. At $x_\ast$ the first coordinate of the midpoint is forced to be $1/2-t$. For an admissible ordered pair $u,v$ we have $u_1\le0$, hence $v_1\ge1-2t$. Thus $|u_2|\le1/2$ and $|v_2|\le2\sqrt{t(1-t)}$. Both bounds are attained together with either common sign by taking $u_1=0$ and $v_1=1-2t$. Convexity gives exactly

$$
 S_t=\{1/2-t\}\times[-1/4-\sqrt{t(1-t)},\,1/4+\sqrt{t(1-t)}].
$$

The prescription changes by $t$ from its value at zero, while $d_H(S_t,S_0)=\sqrt{t(1-t)}$. Any uniformly data-Lipschitz family of maps into $S_D$ fixing every point of $S_D$ would imply a Hausdorff Lipschitz bound by evaluating both maps at the same point and then interchanging them. We will fix only $F_D$ and choose a smaller image.

For an interval $I=[l,u]$ write $\operatorname{clip}_I t=\min(u,\max(l,t))$, with the coordinatewise convention for boxes. This median is nonexpansive in its three inputs for the maximum norm, including $l=u$. For intervals use $d_I([l,u],[l',u'])=\max(|l-l'|,|u-u'|)$.

Set $a_0=1/\sqrt2$ and $\phi(t)=\sqrt{1-\min(|t|,a_0)^2}$. Define

$$
 P(s,t)=\bigl(\operatorname{clip}_{[-\phi(t),\phi(t)]}s,\
              \operatorname{clip}_{[-\phi(s),\phi(s)]}t\bigr).
 \tag{7}
$$

The derivative bound on $(0,a_0)$, evenness and constancy on the two outer rays give $\operatorname{Lip}(\phi)\le1$. Thus $P$ is nonexpansive. If $|s|\le a_0$, it leaves $s$ unchanged and bounds the second coordinate by $\sqrt{1-s^2}$ in absolute value. The same holds with the coordinates interchanged. If both magnitudes exceed $a_0$, both output magnitudes equal $a_0$. It follows that $P$ maps the plane into $K$ and fixes $K$ pointwise. In particular it preserves every box $a+tB$ with $a\in K$ and $t\ge0$.

For nonempty compact $A\subseteq K$ and $t\ge\operatorname{diam}(A)/2$, let

$$
 Q(A,t)=\bigcap_{a\in A}(a+tB),\qquad
 Q(A,t)_k=[\max_{a\in A}a_k-t,\ \min_{a\in A}a_k+t].
$$

The box is nonempty since the diameter is the larger coordinate width. The map $P\circ\operatorname{clip}_{Q(A,t)}$ has image $K\cap Q(A,t)$ even when restricted to $K$, and fixes that intersection. Write

$$
 e_D=(\operatorname{diam}(A_D)/2-r)_+,\qquad
 \widehat r_D=r+e_D,\qquad Q_D=Q(A_D,\widehat r_D),
 \qquad u_+=\max(u,0).
$$

In particular $e_D=0$ exactly when $F_D\ne\varnothing$. A positive $e_D$ is used only to build an auxiliary box. All selected centres must satisfy the original radius $r$.

**Lemma 2 (local geometry).** For all feasible $D$ one can choose maps $T_D:K\to S_D$ with images $H_D=T_D(K)$ such that

$$
 T_D(s)=s\quad(s\in F_D),\qquad
 \|T_D(z)-T_{D'}(z')\|\le\max\{\|z-z'\|,100d(D,D')\}.
 \tag{8}
$$

Write $I_k(D)=\pi_k H_D$ for the two coordinate projections. These are compact intervals. The construction has the following additional properties.

**Zero enlargement.** For $e_D=0$, $T_D=P\circ\operatorname{clip}_{Q_D}$ on $K$ and $H_D=F_D=K\cap Q_D$.

**Positive enlargement.** For $e_D>0$, choose a singleton coordinate $i$ of $Q_D$, preferring $1$ in case of a tie, and let $j$ be the other coordinate. There are $m\in K$, $h\ge0$ and $|\beta|\le1/10$ such that

$$
 \begin{aligned}
 I_j(D)&=[m_j-h,m_j+h],\\
 \psi_D(t)&=m_i+\beta\,\operatorname{clip}_{[-h,h]}(t-m_j),\\
 T_D(z)_j&=\operatorname{clip}_{I_j(D)}z_j,\qquad T_D(z)_i=\psi_D(z_j),\\
 H_D&=\{s:s_j\in I_j(D),\ s_i=\psi_D(s_j)\},\qquad
 \operatorname{diam} I_i(D)\le6e_D .
 \end{aligned}
 \tag{9}
$$

Two comparisons will be useful when a coordinate changes roles. For $d=d(D,D')$ and **arbitrary** $s\in H_D$, $s'\in H_{D'}$,

$$
 \begin{aligned}
 \|s-s'\|&\le44d &&\text{if }e_D,e_{D'}>0\text{ and }i\ne i',\\
 |s_i-s'_i|&\le8d &&\text{if }e_D>0=e_{D'} .
 \end{aligned}
 \tag{10}
$$

The appendix proves the lemma, including the change from a segment to a common box. The shape in (9) matters. A Lipschitz choice of one point from each $S_D$ alone would give no reason for continuity in the base variable.

## 3. Two interval constraints

For $b\in B$ and $k=1,2$ define

$$
 J_k(D,b)=
 \begin{cases}
 \{\psi_D(b_j)\},& e_D>0\text{ and }k=i,\\
 I_k(D),&\text{otherwise}.
 \end{cases}
 \tag{11}
$$

Each $J_k$ is a nonempty subinterval of $I_k$. The point $b$ may lie outside the disc. When we use (8) to evaluate $\psi_D(b_j)$, the input has $j$-coordinate $b_j$ and $i$-coordinate zero, so it belongs to $K$.

**Lemma 3 (two estimates).** For all $b,b'\in B$,

$$
 \begin{aligned}
 \max_k d_I(J_k(D,b),J_k(D,b'))&\le\tfrac1{10}\|b-b'\|,\\
 \max_k d_I(J_k(D,b),J_k(D',b'))&\le
       \max\{\|b-b'\|,100d(D,D')\}.
 \end{aligned}
 \tag{12}
$$

*Proof.* The first bound follows from (9). For the second, taking the same input on both sides of (8) gives $d_H(H_D,H_{D'})\le100d$. This bounds the change of both ends of every unmodified projection interval. When the same coordinate is replaced by a singleton on both sides, evaluate (8) at the two axis inputs just described. For two positive enlargements with different axes the first line of (10) bounds all choices. If only one enlargement is positive, the second line of (10) applies to its singleton coordinate, and both intervals in the other coordinate are unmodified. This includes all degeneracies. $\square$

**Lemma 4 (semicontinuity on the full base).** Fix $p$ and any function $b:L\to B$. The lower endpoint of $J_k(D_x,b(x))$ is upper semicontinuous in $x$, and the upper endpoint is lower semicontinuous.

*Proof.* Fix $x\in L$, $s\in S_{D_x}$ and $0<\epsilon\le1$. On some open neighbourhood $U$ of $x$,

$$
 \|s-p_y^\sigma\|\le r_p+\epsilon
 \quad(y\in U\setminus\{x\},\ \sigma=\pm).
 \tag{13}
$$

At a finite vertex take $U=\{x\}$. At an end, failure would give a violating label from each punctured prefix cylinder. A convergent subsequence in $K$ would give a point of $C_p(x)$ at distance at least $r_p+\epsilon$ from $s$, contrary to $s\in R_{D_x}$. This argument tests finite vertices and infinite ends together.

For $y\in U\setminus\{x\}$ the same punctured open set is a neighbourhood of $y$. Hence (13) holds also for every element of $C_p(y)$ in place of $p_y^\sigma$. We obtain $e_{D_y}\le\epsilon$ and $s\in F_{D_y^+}$ for $D_y^+=D_y(p,r_p+\epsilon)$, where the trial radius is at most $2$. Applying (8) with input $s$ on both sides yields

$$
 \|T_{D_y}(s)-s\|\le100\epsilon .
 \tag{14}
$$

Now take $t\in J_k(D_x,b(x))$ and choose $s\in H_{D_x}\subseteq S_{D_x}$ with $s_k=t$. The $k$-coordinate of $T_{D_y}(s)$ lies in $I_k(D_y)$. If (11) shrinks this interval to a point, its original diameter was at most $6e_{D_y}$. Consequently

$$
 \operatorname{dist}\bigl(t,J_k(D_y,b(y))\bigr)\le106\epsilon
 \quad(y\in U\setminus\{x\}).
$$

Use the lower and upper endpoints for $t$ in turn and let $\epsilon$ decrease to zero. This proves the claimed orientations. The factor $106$ is used only to obtain semicontinuity in $x$. $\square$

## 4. A common insertion operator and the fixed point

We use [Kalton (2007), Theorem 3.4, p. 282](https://kaltonmemorial.missouri.edu/assets/docs/isrjm2007.pdf#page=8). Take as parameter space **all** pairs $(l,u)$ of bounded real functions on the compact metric space $L$ with $l\le u$, $l$ upper semicontinuous and $u$ lower semicontinuous. Equip this space with the maximum of the two uniform distances. Both coordinate maps are $1$-Lipschitz. The theorem provides a single operator $\Theta$ with

$$
 \begin{aligned}
 &\Theta(l,u)\in C(L,\mathbb R),\qquad l\le\Theta(l,u)\le u,\\
 &\|\Theta(l,u)-\Theta(l',u')\|_\infty
 \le\max\{\|l-l'\|_\infty,\|u-u'\|_\infty\}.
 \end{aligned}
 \tag{15}
$$

We fix this operator once for both coordinates, all prescriptions and all iterations. The compact metric space in this application is the unsplit base $L$.

For $b\in C(L,B)$ let $l_k,u_k$ be the endpoints of $x\mapsto J_k(D_x,b(x))$. By Lemma 4 we may define $(\mathcal U_p b)_k=\Theta(l_k,u_k)$. The result belongs to $C(L,B)$. From (6), (12) and (15),

$$
 \begin{aligned}
 \|\mathcal U_p b-\mathcal U_p b'\|_\infty
 &\le\tfrac1{10}\|b-b'\|_\infty,\\
 \|\mathcal U_p b-\mathcal U_{p'} b'\|_\infty
 &\le\max\{\|b-b'\|_\infty,100\delta(p,p')\}.
 \end{aligned}
 \tag{16}
$$

Start every iteration at $b_p^{(0)}=0$ and put $b_p^{(n+1)}=\mathcal U_p b_p^{(n)}$. The first estimate and completeness give uniform convergence to a unique fixed point $b_p$. Starting with the common zero function, the second estimate gives inductively

$$
 \|b_p^{(n)}-b_{p'}^{(n)}\|_\infty\le100\delta(p,p')
 \quad(n\ge0).
$$

This passes to the limit. Substituting the two fixed points directly in the second estimate would only give an inequality of the form $a\le\max(a,c)$.

**Returning to actual admissible centres.** Set $f_p=P\circ b_p$. Where $e_{D_x}>0$, the fixed point satisfies $(b_p(x))_j\in I_j(D_x)$ and $(b_p(x))_i=\psi_{D_x}((b_p(x))_j)$. Thus $b_p(x)\in H_{D_x}\subseteq S_{D_x}\subseteq K$, and $P$ leaves it unchanged. Where $e_{D_x}=0$,

$$
 b_p(x)\in I_1(D_x)\times I_2(D_x)\subseteq Q_{D_x}.
$$

Here the product of the projections may extend outside $K$. Formula (7) preserves the common box and sends the point into $K\cap Q_{D_x}=F_{D_x}\subseteq S_{D_x}$. Using the same continuous nonexpansive $P$ everywhere proves (4), including continuity at every end along the full base.

## 5. Why this is the true approximation radius

We use the fully split instance of the construction in [Kalenda, Rondoš and Spurný (2023), §§14.1–14.2](https://arxiv.org/pdf/2305.16920v2#page=98). On $\widehat L=L\times\{0,+1,-1\}$ the tips $(x,\pm1)$ are isolated. At $(x,0)$ the basic neighbourhoods are

$$
 \{(x,0)\}\cup\bigl((U\setminus\{x\})\times\{0,+1,-1\}\bigr)
 \quad(U\text{ open in }L,\ x\in U).
$$

This space is Hausdorff. Finitely many basic neighbourhoods covering the compact central copy of $L$ leave at most the tips above their finitely many centres uncovered, so $\widehat L$ is compact. No metrizability of $\widehat L$ is needed. Define the real function system and its state space by

$$
 \begin{aligned}
 E&=\{u\in C(\widehat L,\mathbb R):
       2u(x,0)=u(x,+1)+u(x,-1)\text{ for all }x\in L\},\\
 \mathcal S&=\{\omega\in E^\ast:\omega\ge0,\ \omega(1)=1\}
             \quad\text{with its weak-star topology}.
 \end{aligned}
$$

Write $j_0(x),j_+(x),j_-(x)$ for the evaluation states. The central map is continuous and $2j_0=j_++j_-$. The tip evaluations form the extreme boundary in this model, as recorded in the above §14.1 and [Kalenda and Spurný (2024), Proposition 6.13(b)–(c)](https://arxiv.org/pdf/2401.16100v2#page=32). The error below is measured on the tips. The prescription specifies no target values on other states.

**Lower bound.** Let $A:\mathcal S\to K$ be continuous affine with uniform tip error $t$. Its value at $j_0(x)$ is a midpoint of admissible tip values. For any $a\in C_p(x)$ take $y_n\to x$ with $y_n\ne x$ and $p_{y_n}^{\sigma_n}\to a$. By the displayed neighbourhoods, $j_{\sigma_n}(y_n)\to j_0(x)$ in the weak-star topology. Thus $\|A(j_0(x))-a\|\le t$. This gives both constraints in (2) and hence $t\ge r_p$.

**Realization without increasing the radius.** Fix $p$, write $f=f_p$, $r=r_p$, and at each $x$ put $z=f(x)$. Choose $h_x$ minimizing $\|h\|$ over the nonempty compact set

$$
 \{h:z+h\in E_{D_x}^+,\ z-h\in E_{D_x}^-\}.
$$

We show that $h$ belongs to $c_0$ on the discrete index set $L$. First let

$$
 b_x=\max_{\sigma=\pm}(\|f(x)-p_x^\sigma\|-r)_+.
$$

For each $\epsilon>0$, (13) with a smaller tolerance and continuity of $f$ give every $x$ a neighbourhood on which $b_y<\epsilon$ for $y\ne x$. A finite subcover shows that $b_y\ge\epsilon$ at only finitely many points.

The box $J=(p_x^+-z+rB)\cap(z-p_x^-+rB)$ contains $h_x$. The point $k=\operatorname{clip}_J0$ has $\|k\|\le b_x$, since in each coordinate the distance from zero to an intersection of overlapping intervals is the larger of the two distances. If $z+k,z-k\in K$, minimality gives $\|h_x\|\le b_x$. Otherwise one of $\|z\pm k\|_2$ exceeds $1$, and averaging the two squared norms of $z\pm h_x$ gives

$$
 \|h_x\|_2^2\le1-\|z\|_2^2\le2\sqrt2\,b_x+2b_x^2 .
$$

The last bound uses $\|z\|_2\le1$ and $\|k\|_2\le\sqrt2\,b_x$. In either case for every $\epsilon>0$ only finitely many $x$ satisfy $\|h_x\|\ge\epsilon$.

Assign $f(x)$ to $(x,0)$ and $f(x)\pm h_x$ to $(x,\pm1)$. This is continuous on $\widehat L$ because a neighbourhood at $(x,0)$ can omit the finitely many exceptional fibres other than the one at $x$, and already excludes the two tips at $x$. This is also the criterion in [Kalenda, Rondoš and Spurný, Proposition 14.1(a)](https://arxiv.org/pdf/2305.16920v2#page=99) applied coordinatewise. The two coordinates $u_1,u_2$ belong to $E$. The map

$$
 A_p(\omega)=(\omega(u_1),\omega(u_2))
$$

is continuous affine. For each Euclidean unit vector $\theta$ the inequality $\theta_1u_1+\theta_2u_2\le1$ survives application of every state, so $A_p$ takes values in $K$. It realizes $f_p$ on the central layer and has tip error at most $r_p$. Together with the lower bound this proves

$$
 \min_{A:\mathcal S\to K\ \mathrm{continuous\ affine}}
       \sup_{x\in L,\,\sigma=\pm}\|A(j_\sigma(x))-p_x^\sigma\|=r_p .
 \tag{17}
$$

This completes Theorem 1. The choices of half-differences were made separately for each prescription.

## Appendix. Proof of Lemma 2

We give the local construction in full. First we choose a point in the intersection of a box and a mean set. Then we control the cost of returning from the enlarged common box to the original feasible set. These two estimates allow us to construct a short segment with a shallow slope.

### A. Selecting a point from a cut of the mean set

Let $M=M_D$ and let a closed coordinate box $J$ meet $M$. Replace $J$ by $J\cap B$ at the outset, allowing originally unbounded boxes. Write $J_k$ for the resulting coordinate intervals. We construct $W(p^+,p^-,r,J)\in M\cap J$ satisfying

$$
 \begin{aligned}
 s&=\max\left\{\max_\sigma\|p^\sigma-{p'}^\sigma\|+|r-r'|,
                         \ \max_k d_I(J_k,J'_k)\right\},\\
 \|W-W'\|&\le5s .
 \end{aligned}
 \tag{A1}
$$

From $a\in E_D^\sigma$ move along the segment towards $(p')^\sigma$ until first reaching $(p')^\sigma+r'B$. This stays in $K$ and costs $(\|a-{p'}^\sigma\|-r')_+\le s$. Reversing the comparison yields $d_H(E_D^\sigma,E_{D'}^\sigma)\le s$, and averaging gives $d_H(M,M')\le s$.

For each tip set $E=E_D^\sigma$ choose its right support point to be

$$
 \bigl(\max\pi_1E,\ \operatorname{clip}_{\pi_2E}0\bigr).
$$

Indeed, at the maximal first coordinate we may reduce the absolute value of the second coordinate to the smallest one in its projection interval. This preserves membership in the disc and in the prescription box. The chosen support point moves by at most $s$ because each projection endpoint does. Choose the left, top and bottom points in the same way. Averaging the two points in each direction gives four support points of $M$ with the same bound.

Write $\pi_kM=[c_k-h_k,c_k+h_k]$. For $r=0$ return the unique point of $M$. For $0<r\le2$ the inclusion $(1-r/2)p^\sigma+(r/2)K\subseteq E_D^\sigma$ follows from convexity and $\operatorname{diam}K=2$. Hence $r\le2h_k\le2r$. Normalize **each coordinate by its own half-width** via $x_k\mapsto(x_k-c_k)/h_k$. In these coordinates the segment from the right support point to the top support point meets the nonnegative diagonal ray. Indeed the sum of the coordinates is nonnegative along the segment and their difference changes sign or vanishes at an endpoint. The left and bottom points give a point on the opposite ray. Convexity gives $c=(c_1,c_2)\in M$.

In the original coordinates join the bottom support point to $c$ and then to the top point, writing the path as $(\alpha(y),y)$. The analogous left-to-right path is $(x,\gamma(x))$. Both lie in $M$. Each scalar function is $2$-Lipschitz by the half-width bounds. Set

$$
 \begin{aligned}
 D_k^\circ&=\pi_kM\cap J_k,\qquad b_k=\operatorname{clip}_{D_k^\circ}c_k,\\
 X_1&=\operatorname{clip}_{D_1^\circ}\alpha(b_2),\qquad
 X_2=\operatorname{clip}_{D_2^\circ}\gamma(b_1),\qquad W=(X_1,X_2).
 \end{aligned}
$$

To verify membership, denote normalized quantities by bars. Then $|\bar\alpha(t)|,|\bar\gamma(t)|\le |t|$. Suppose $|\bar b_1|\ge|\bar b_2|$. Clipping a number of absolute value at most $|\bar b_1|$ to the first normalized interval gives $\bar b_1$, its point nearest zero. Thus $\bar X_1=\bar b_1$. Also $\bar X_2$ lies between $\bar\gamma(\bar b_1)$ and $\bar b_2$, so $|\bar X_2|\le|\bar b_1|$. Replacing $\bar b_2$ by $\bar X_2$ does not change the first output. Exchanging the coordinates covers the opposite ordering. Since increasing affine changes commute with clipping, we have

$$
 X_1=\operatorname{clip}_{D_1^\circ}\alpha(X_2),\qquad
 X_2=\operatorname{clip}_{D_2^\circ}\gamma(X_1).
$$

Take $q\in M\cap J$. The displacements from $W$ to $(\alpha(X_2),X_2)$, $(X_1,\gamma(X_1))$ and $q$ have the form $(u,0),(0,v),(s_1,s_2)$ with $us_1,vs_2\le0$ by clipping. If $u$ or $v$ vanishes, $W$ is already on a path in $M$. Otherwise the weights $-s_1/u,-s_2/v,1$ are nonnegative and give a zero weighted sum of displacements. Normalize these weights to obtain $W\in M$ by convexity. Its coordinates belong to $J$.

For two positive radii, $c$, all four support points, the endpoints of $D_k^\circ$ and $b_k$ move by at most $s$. Transfer $(\alpha(b_2),b_2)$ to the corresponding primed path segment at the same interpolation fraction. The displacement is at most $s$, so the new second coordinate is within $2s$ of $b'_2$. The slope bound yields $|\alpha(b_2)-\alpha'(b'_2)|\le s+2(2s)=5s$. The other path satisfies the same estimate, and the last clipping preserves it. If one radius is zero, one mean set is a singleton and the Hausdorff bound for $M,M'$ suffices. This proves (A1), including cuts of zero width.

### B. Distance to the original feasible set

For feasible $D$ and $z\in K$ we claim

$$
 \operatorname{dist}(z,S_D)\le3\eta,\qquad
 \eta=\max_{a\in A_D}(\|z-a\|-r)_+ .
 \tag{A2}
$$

Number the two signs by $k=1,2$. Moving from $z$ towards $p^k$ gives $q_k=(x_k,y_k)\in E^k_D$ within $\eta$ of $z$. If $m=(q_1+q_2)/2\in R_D$, this proves the claim. This covers $C=\varnothing$ and also $r=0$, when feasibility forces the unique midpoint into $R_D$.

Otherwise follow the segment from $m$ to a point of $S_D$ up to its first entry into $R_D$. This entry lies in $M_D$. At least one face active there was violated at $m$, since the entry time is the maximum of the lower endpoints of the four constraint intervals along the segment. By exchanging coordinates and reflecting, take that face to be $x=c$, where $m_1<c$ and $c=b_1-r$ for some $b\in C$. Compactness gives such a $b$. Then

$$
 z_1-\eta\le m_1<c\le z_1+\eta .
$$

Choose $t_k\in[x_k,\max\pi_1 E_D^k]$ with $t_1+t_2=2c$. The sum of the lower endpoints is $2m_1<2c$, and the entry point guarantees that the sum of the upper endpoints is at least $2c$.

For $t_k\le c+r$ move from $q_k$ towards $b$ until reaching first coordinate $t_k$. The fraction $\lambda_k=(t_k-x_k)/(c+r-x_k)$ lies in $[0,1]$ when the denominator is positive. In the remaining case $x_k=t_k=c+r$ use $\lambda_k=0$. The second coordinate is within $\eta+r\lambda_k$ of $z_2$. Clip it to $[p^k_2-r,p^k_2+r]$. This interval meets the vertical section of the disc at $t_k$ since $t_k\in\pi_1 E_D^k$. The clipped point stays in the disc and now belongs to $E_D^k$. The interval is within distance $\eta$ of $z_2$, so the error bound persists.

If both $t_k\le c+r$, then

$$
 r\lambda_k=t_k-c+(1-\lambda_k)(c-x_k),\qquad
 \sum_k r\lambda_k\le\sum_k(c-x_k)_+\le4\eta .
$$

The average second coordinate is within $3\eta$ of $z_2$.

If $t_1>c+r$, then $x_2\le t_2<c-r$, so $r<c-x_2\le2\eta$. For the first tip take any point of $E_D^1$ above $t_1$. Its second coordinate is within $2r+\eta$ of $z_2$ by comparison through $p^1$. The second tip admits the interpolation above, with $r\lambda_2\le t_2-x_2\le2\eta-r$. Hence the mean error in the second coordinate is at most

$$
 \tfrac12\bigl((2r+\eta)+(\eta+2\eta-r)\bigr)
 =2\eta+r/2\le3\eta .
$$

The other overshoot is symmetric. Both cannot occur together, and strict overshoot is impossible for $r=2\eta$.

We have a point of $M_D$ above $c$. Clip its second coordinate to the second interval of $R_D$. The first entry point witnesses that this interval meets the vertical section of $M_D$ there. Clipping preserves membership in that section, and $z_2$ is within $\eta$ of the interval by definition of $\eta$. Together with $|c-z_1|\le\eta$ this proves (A2).

### C. Correcting the endpoints of the enlarged box

Use $e=e_D$, $\widehat r=\widehat r_D$ and $G_D=P\circ\operatorname{clip}_{Q_D}$. Write $d=d(D,D')$. Since $d_H(A_D,A_{D'})\le d$, the half-diameters differ by at most $d$. Taking the maximum with the respective radii gives

$$
 \begin{aligned}
 |\widehat r-\widehat r'|&\le d,\qquad |e-e'|\le2d,\qquad
 \max_k d_I(Q_{D,k},Q_{D',k})\le2d,\\
 \|G_D(z)-G_{D'}(z')\|&\le\max\{\|z-z'\|,2d\}.
 \end{aligned}
 \tag{A3}
$$

The last estimate holds for all planar inputs by (7) and clipping. For $e=0$ take $T_D=G_D|_K$. This already proves (8) when both enlargements vanish.

For $e>0$ let $i,j$ be as in (9). The set $G_D(K)=K\cap Q_D$ is a segment parallel to the $j$-axis, possibly a point. Write $a,b$ for its coordinatewise minimum and maximum, so $a_i=b_i$ and $\ell=b_j-a_j\ge0$. For $e,e'>0$ the same-input bound in (A3) gives Hausdorff distance at most $2d$ between the segments. Thus even when the axes differ,

$$
 \max(\|a-a'\|,\|b-b'\|)\le2d .
 \tag{A4}
$$

Both $a$ and $b$ have $\eta\le e$ in (A2). As $S_D$ is compact, the following two boxes meet $M_D$. Apply (A1) at the **original** radius $r$ to obtain

$$
 \begin{aligned}
 J_a&=R_D\cap B\cap(a+3eB),\qquad u=W(p^+,p^-,r,J_a),\\
 J_b&=R_D\cap B\cap(b+3eB),\qquad v=W(p^+,p^-,r,J_b).
 \end{aligned}
$$

Then $u,v\in S_D$, $\|u-a\|\le3e$ and $\|v-b\|\le3e$. Finite interval endpoints of $R_D$ change by at most $2d$. When both cluster sets are empty this cut is omitted. The added boxes have endpoints changing by at most $2d+3(2d)=8d$ by (A3)–(A4). Taking intersections uses only maxima and minima. By (A1),

$$
 \max(\|u-u'\|,\|v-v'\|)\le40d \qquad(e,e'>0).
 \tag{A5}
$$

### D. A short segment and its slope

For $e>0$ set

$$
 m=(u+v)/2,\qquad w=(v-u)/2,\qquad
 h=(w_j-30e)_+,\qquad N=\max\{w_j,30e\},\qquad \beta=w_i/N .
$$

Here $N>0$. Define $T_D$ by (9), equivalently by

$$
 s=\operatorname{clip}_{[-h,h]}(z_j-m_j),\qquad
 T_D(z)_j=m_j+s,\qquad T_D(z)_i=m_i+\beta s .
 \tag{A6}
$$

If $h=0$, the output is $m$ even when $v_j<u_j$. Otherwise $N=w_j$ and the output is $m+(s/w_j)w$. Thus it always belongs to $[u,v]\subseteq S_D$ and applying the map twice has the same effect as applying it once. The fixed-point requirement on $F_D$ is vacuous here. We have

$$
 |w_i|\le3e,\qquad w_j\le\ell/2+3e,\qquad
 |\beta|\le1/10,\qquad 0\le h\le\ell/2.
$$

The whole graph in (9) lies in $[u,v]$, so its $j$-coordinates belong to $[-1,1]$. Each is reached by the corresponding axis input in $K$. The transverse width is at most $6e$ since $u_i,v_i$ are within $3e$ of $a_i=b_i$. The exact free interval is

$$
 I_j(D)=[m_j-h,m_j+h]
       =[\min(m_j,u_j+30e),\ \max(m_j,v_j-30e)].
 \tag{A7}
$$

### E. Comparing two positive enlargements

Put $q=\|z-z'\|$ and $\Lambda=\max(q,100d)$. First suppose $i=i'$. The changes in $m,w$ are at most $40d$ by (A5), in $N$ at most $60d$ and in $h$ at most $100d$. In (A7) each endpoint changes by at most $40d+30(2d)=100d$. Hence the change in the free output is at most $\Lambda$.

In the transverse coordinate,

$$
 N|\beta-\beta'|\le |w_i-w'_i|+|\beta'|\,|N-N'|\le46d .
$$

Using $|s|\le h\le N$ and $|s-s'|\le\max(q+40d,100d)$ gives

$$
 \begin{aligned}
 |T_D(z)_i-T_{D'}(z')_i|
 &\le40d+46d+\tfrac1{10}\max(q+40d,100d)\\
 &\le90d+\tfrac1{10}\Lambda\le\Lambda .
 \end{aligned}
$$

This estimate remains uniform as $N$ tends to zero.

If $i\ne i'$, the free coordinate of either enlarged segment is constant on the other. By (A4), $\ell,\ell'\le4d$. Each output lies within $2d$ of its corrected midpoint by (A6). Those midpoints are within $40d$ by (A5), so **any** two outputs differ by at most $44d$. This proves the first part of (10) and covers a switch involving a singleton.

### F. Comparing a positive enlargement with zero

Let $e>0=e'$, using the indices $i,j$ of the positive side throughout. We have $e\le2d$. Every point of $[u,v]$ has $i$-coordinate within $3e$ of $a_i$. Since $G_D(z')_i=a_i$, (A3) bounds the transverse difference by $3e+2d\le8d$ for arbitrary inputs. This proves the remaining part of (10).

For the free coordinate fix $\xi=z'_i$. For $\mathcal D=D,D'$ write $Q_{\mathcal D,j}=[q^-_{\mathcal D,j},q^+_{\mathcal D,j}]$ and define

$$
 \begin{aligned}
 g_{\mathcal D}(\xi)&=\phi(\operatorname{clip}_{Q_{\mathcal D,i}}\xi),\\
 L_{\mathcal D}(\xi)&=\operatorname{clip}_{[-g_{\mathcal D}(\xi),g_{\mathcal D}(\xi)]}q^-_{\mathcal D,j},\\
 U_{\mathcal D}(\xi)&=\operatorname{clip}_{[-g_{\mathcal D}(\xi),g_{\mathcal D}(\xi)]}q^+_{\mathcal D,j}.
 \end{aligned}
 \tag{A8}
$$

At input with coordinates $(z_i,z_j)=(\xi,t)$ the $j$-output of $G_{\mathcal D}$ is $t$ clipped to $[L_{\mathcal D}(\xi),U_{\mathcal D}(\xi)]$. Indeed, first clip to $Q_{\mathcal D,j}$ and then to the symmetric interval in (A8). Overlapping intervals give clipping to their intersection. For disjoint intervals the second clip maps the entire first interval to one point.

At fixed $\xi$ both effective endpoints change by at most $2d$ by (A3) and the Lipschitz bound on $\phi$. On the positive side $Q_{D,i}$ is a singleton, so varying $t$ over the real line at this fixed $\xi$ exhausts the full projected image $[a_j,b_j]$ of $G_D$. On the zero side we retain the dependence on $\xi$.

The lower endpoint in (A7) lies in $[a_j-3e,a_j+33e]$ since $m_j\ge a_j-3e$ and $|u_j-a_j|\le3e$. The upper endpoint lies in $[b_j-33e,b_j+3e]$. Comparing the two actual clipping operations gives

$$
 |T_D(z)_j-T_{D'}(z')_j|\le\max\{q,33e+2d\}\le\max\{q,68d\}.
$$

Swapping the data covers the reverse case. This proves Lemma 2. $\square$

## Sources, comparison and scope

* **Scalar insertion.** N. J. Kalton, [*Extending Lipschitz maps into C(K)-spaces*](https://kaltonmemorial.missouri.edu/assets/docs/isrjm2007.pdf#page=8), Israel Journal of Mathematics **162** (2007), 275–315. Theorem 3.4 on p. 282 gives (15) for the entire compact metric base, including the isolated vertices. Theorem 3.2 treats the Cantor set itself. The local disc estimates and the coupled intervals in (11) provide the additional input for the planar problem.
* **The split space.** O. F. K. Kalenda, J. Rondoš and J. Spurný, [*Boundary integral representation of multipliers of fragmented affine functions and other intermediate function spaces*](https://arxiv.org/pdf/2305.16920v2#page=98), 2023, version 2, §§14.1–14.2, pp. 98–99, especially Proposition 14.1(a). We take the splitting set to be all of $L$. See also O. F. K. Kalenda and J. Spurný, [*On simpliciality of function spaces not containing constants*](https://arxiv.org/pdf/2401.16100v2#page=32), 2024, version 2, §6.2, Proposition 6.13(b)–(c).
* **Historical attribution.** Kalenda, Rondoš and Spurný, §14.1, attribute simplexhood to Theorem 3 of P. J. Stacey, [*Choquet simplices with prescribed extreme and Šilov boundaries*](https://doi.org/10.1093/qmath/30.4.469), The Quarterly Journal of Mathematics **30** (1979), 469–482. This attribution is indirect. The original theorem text was unavailable for comparison. The proof of (17) uses the displayed state space directly.
* **Earlier approximation results.** The companion notes [*Best uniform affine approximation on Stacey simplices over compact Hausdorff bases*](01-best-affine-approximation-on-stacey-simplices-over-compact-hausdorff-bases.md), §1, and [*The critical radius and two obstructions to attainment on Stacey simplices*](01-stacey-simplices-critical-radius-and-two-obstructions.md), Theorem 1 and Proposition 2, address qualitative attainment in the plane and the role of the half-differences. For a fixed prescription the attainment statement in (17) is a special case of the planar result. Estimate (4) concerns how to choose the centres for all prescriptions at once.

The base here has uncountably many ends, with the specific compact metric topology of Section 1. The optimal Lipschitz constant and the extension to general spaces of uncountably many ends without the compact metric hypothesis remain open in this work. No claim of priority is made.
