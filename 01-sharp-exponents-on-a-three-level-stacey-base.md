# Sharp exponents for free centres and affine maps on a three-level Stacey base

*Work in progress · 21 December 2026*

**Status.** The mathematical argument and the full English draft have passed an independent written check. This note is unrefereed and has not been verified in Lean. Priority and the optimality of the numerical constants are unassessed.

**Result.** On the standard base of type $\omega^3+1$ with two tips at every point, target $K=[-2,2]^2$ and Euclidean errors, the sharp uniform exponents for selecting optimal centres and best continuous affine maps are respectively $1/2$ and $1/4$. The same rule realizes both upper bounds. The additional level preserves both exponents from the two-level base.

We first impose compatibility on the sets of feasible means. This lets the two intermediate levels use a common reference point in parallel. The main estimates concern all points of each descending block, including the limit points inside it.

## 1. The base, data and claim

Write $|\cdot|$ for Euclidean norm and $\|\cdot\|_\infty$ for the associated uniform norm. All indices below are positive integers. Put
$$
 R_{mn}=\{v_{mn}\}\cup\{x_{mnk}:k\ge1\},\qquad
 B_m=\{u_m\}\cup\bigsqcup_{n\ge1}R_{mn},\qquad
 X=\{o\}\cup\bigsqcup_{m\ge1} B_m .
$$
Each row is a compact convergent sequence with isolated points $x_{mnk}\to v_{mn}$. Each block is the one-point compactification of its sum of rows, and $X$ is the one-point compactification of the sum of blocks. The rows and blocks are clopen. Basic neighbourhoods of $u_m$ contain all but finitely many entire rows of its block, and those of $o$ contain all but finitely many entire blocks. This gives the standard compact metrizable space of type $\omega^3+1$.

Use the model of *Sharp exponents for free centres and affine maps on a two-level Stacey base*, §1, here called the two-level note. States $(\mu,w)$ consist of a Radon probability on $X$ and coordinates $|w_x|\le\mu(\{x\})$. Use the weak topology against continuous functions for $\mu$ and coordinatewise convergence for $w$. Write $\mathcal S_X$ for this convex state space and
$$
 j_0(x)=(\delta_x,0),\qquad j_\pm(x)=(\delta_x,\pm\mathbf 1_{\{x\}}).
$$
A prescription gives arbitrary $p_x^\pm\in K$ at every point, including $o,u_m,v_{mn}$. Each tip is relatively isolated among the tips by its signed coordinate. There is no continuity assumption on the two functions on $X$ giving the labels. Define
$$
 \delta=\delta(p,p')=\sup_{x,\sigma=\pm}|p_x^\sigma-{p'}_x^\sigma|,\qquad
 r_p=\inf_{F:\mathcal S_X\to K}\ \sup_{x,\sigma=\pm}|F(j_\sigma(x))-p_x^\sigma|
$$
over all continuous affine maps. An optimal centre is $F\circ j_0$ for such a minimizer. The centre is free.

**Theorem.** There is one rule $p\mapsto F_p$ attaining $r_p$ for every $p$ such that, with $f_p=F_p\circ j_0$,
$$
 \|f_p-f_{p'}\|_\infty\le 5000\sqrt\delta,\qquad
 \|F_p-F_{p'}\|_\infty\le 12000\,\delta^{1/4}. \tag{1}
$$
The second norm is over the whole state space. No larger exponent works for either problem, even if the selections for the two problems are made separately.

We recall the realization test. The tips of a continuous affine map have the form $f(x)\pm h(x)$ with $f$ continuous and $h\in c_0(X_{\mathrm d})$, meaning that every positive norm threshold is reached on a finite set. Indeed, $j_0(x)$ is the midpoint of its tips. Along any sequence of distinct base points converging to $x$, both tips converge to $j_0(x)$. Compact metrizability then gives the threshold condition. Conversely, when $f\pm h$ take values in $K$ and these regularity conditions hold, the realization is
$$
 F(\mu,w)=\int_X f\,d\mu+\sum_{x\in X}w_xh(x). \tag{2}
$$
The integral is continuous by the weak topology in each coordinate. The sum has uniformly small tails by the threshold condition and $\sum_x|w_x|\le1$, so (2) is continuous affine. The weights $(\mu(\{x\})\pm w_x)/2$ on the two tips represent the state because $X$ is countable. Finite truncations with remaining mass placed at $j_0(o)$ converge to it. Thus (2) takes values in $K$, and the uniform distance between realizations equals the supremum of the tip distances.

## 2. Imposing parent and child compatibility before selecting centres

Let $A,B$ be nonempty compact convex sets in the plane. Use $d_H$ for Hausdorff distance and $d(q,A)$ for distance to a set. Define the directed excess and a restriction of the child set by
$$
 e(A,B)=\max_{a\in A}d(a,B),\qquad
 C(A,B)=\{y\in B:d(y,A)\le2e(A,B)\}.
$$
For a parent set $A$ and a child set $B$ the direction from $A$ to $B$ matters. An individual point of $B$ may be far from every point of $A$.

**Lemma.** The set $C=C(A,B)$ is nonempty compact convex. For every $q$,
$$
 d_H(C,A)\le2e(A,B),\qquad
 d(q,C)\le2\max\{d(q,A),d(q,B)\}. \tag{3}
$$
For two pairs of inputs,
$$
 d_H(C(A,B),C(A',B'))\le10\big(d_H(A,A')+d_H(B,B')\big). \tag{4}
$$

**Proof.** Write $e=e(A,B)$. Every $a\in A$ has a nearest point in $B$ that lies in $C$. The closed $2e$-neighbourhood of $A$ is convex, giving the set assertions and the first bound. In particular $C=A$ when $e=0$. For the second bound choose nearest points $a\in A$ and $b\in B$ to $q$. If $|a-b|\le2e$, then $b\in C$. Otherwise $2e<d(q,A)+d(q,B)$ and a nearest point of $B$ to $a$ gives $d(q,C)\le d(q,A)+e$. Both cases imply (3).

To prove (4), put $u=d_H(A,A')+d_H(B,B')$ and $e'=e(A',B')$. The triangle inequality gives $|e-e'|\le u$. For $x\in C$ choose $a\in A$ with $|x-a|\le2e$. Choose $y\in B'$ and $a'\in A'$ within the respective Hausdorff distances of $x$ and $a$. Then
$$
 l=|y-a'|\le2e+u\le2e'+3u.
$$
If $l\le2e'$, use $y$. Otherwise move $y$ towards a nearest point of $B'$ to $a'$ by the fraction $(l-2e')/(l-e')$. The new point belongs to $B'$ and lies within $2e'$ of $a'$. The move costs at most
$$
 (l-2e')\frac{l+e'}{l-e'}\le3(l-2e')\le9u.
$$
This covers $e'=0$ as well. Including the move from $x$ to $y$ costs at most $10u$. Reversing the comparison proves (4).

Let $b(A)$ be the centre of the axis-parallel bounding rectangle of $A$. In the plane $b(A)\in A$. Indeed, after translating this centre to zero, for any linear functional with coefficients $v_i$ choose a coordinate maximizing $|v_i|$ times the corresponding half-width. A point of $A$ at the signed extreme of that coordinate has nonnegative functional value, since the other coordinate can subtract at most the same amount. Separation proves membership, also for degenerate rectangles. Coordinate extrema give $|b(A)-b(A')|\le\sqrt2\,d_H(A,A')$.

The point selector of the two-level note, §3, is exactly $T(A,q)=b(C(\{q\},A))$. Consequently
$$
 T(A,q)\in A,\qquad |T(A,q)-q|\le2d(q,A),\qquad
 |T(A,q)-T(A',q')|\le10\sqrt2\,\big(d_H(A,A')+|q-q'|\big). \tag{5}
$$

## 3. The common radius and the variation of the feasible sets

For a point $x$ let $L_p(x)$ be the set of limits of $p_{y_i}^{\sigma_i}$ along $y_i\to x$ with $y_i\ne x$ and arbitrary signs. Put
$$
 \Phi_{p,x}(z)=\max_{a\in L_p(x)}|z-a|,
$$
with value zero for an empty set. At an isolated point the set is empty. At every other point it is the intersection of the closed label tails over a decreasing countable punctured neighbourhood basis, hence nonempty and compact. At $o$ one has
$$
 \Phi_{p,o}(z)=\limsup_{m\to\infty}\ \sup_{y\in B_m,\,\sigma=\pm}|z-p_y^\sigma|.
$$
At $u_m$ replace the blocks by $R_{mn}$ and take $n\to\infty$. At $v_{mn}$ use the leaf pairs as $k\to\infty$. Compactness of the target gives these formulas by taking convergent subsequences of labels approaching the limsup. In particular $\Phi$ changes by at most $\delta$ with the prescription and is 1-Lipschitz in $z$.

Write $E(a,r)=K\cap\overline B(a,r)$ and set
$$
 \begin{aligned}
 r&=\sup_{x\in X}\ \min_{a^\pm\in K}
 \max\left\{|a^+-p_x^+|,\ |a^--p_x^-|,\ \Phi_{p,x}\left(\tfrac{a^++a^-}{2}\right)\right\},\\
 M_x&=\tfrac12\big(E(p_x^+,r)+E(p_x^-,r)\big),\\
 S_x&=M_x\cap\{z:\Phi_{p,x}(z)\le r\}.
 \end{aligned} \tag{6}
$$
Use the same $r$ throughout $X$. Each minimum exists by compactness, so all $S_x$ are nonempty compact convex. We have $r\le2\sqrt2<3$ by the zero pair and $|r-r'|\le\delta$ by comparing the objectives for the same pair. Any continuous affine competitor has error at least $r$ by convergence of the two tips to the central state along distinct approaching points. We show $r_p=r$ by construction.

We record the ball estimate from the two-level note, §3. In a convex set let $v$ satisfy any collection of closed radius-$r$ ball constraints and let $y$ satisfy them at radius $r+\eta$, where $\eta\ge0$. A feasible point on $[y,v]$ is within
$$
 W_r(\eta)=\sqrt{2r\eta+\eta^2}
$$
of $y$. Take $v$ if $|v-y|\le W_r(\eta)$. Otherwise take the fraction $t=W_r(\eta)^2/|v-y|^2$ towards $v$. For every ball the squared distance to its centre is at most $r^2+(1-t)(W_r(\eta)^2-t|v-y|^2)=r^2$. This works at zero radius and zero residual too.

**Prescription comparison.** With $R=\max(r,r')$,
$$
 d_H(S_x,S'_x)\le2\delta+W_R(4\delta)\le16\sqrt\delta. \tag{7}
$$
Indeed, a point of $S_x$ is the mean of a pair of feasible tips. Project those tips onto the corresponding primed balls. Both stay in $K$ by convexity and move by at most $\delta+|r-r'|\le2\delta$. The new mean $y$ belongs to $M'_x$ and satisfies $\Phi_{p',x}(y)\le r+3\delta\le r'+4\delta$. Use the ball estimate in $M'_x$ towards a point of $S'_x$, and reverse roles. Since $\delta\le4\sqrt2<6$, the coefficient is at most $2\sqrt6+\sqrt{120}<16$.

**Spatial comparison at a fixed prescription.** If $z\in K$ and all labels in a neighbourhood of $x$, including the labels at $x$, are within $r+\eta$ of $z$, then
$$
 d(z,S_x)\le g_r(\eta),\qquad g_r(\eta)=\eta+W_r(2\eta). \tag{8}
$$
Project $z$ onto each of the two balls at $x$. Their mean is in $M_x$ within $\eta$ of $z$. Every cluster label is within $r+\eta$ of $z$, so the mean has cluster excess at most $2\eta$. Use the ball estimate in $M_x$.

## 4. A common reference for both intermediate levels

Put
$$
 A_m=S_{u_m},\qquad D_{mn}=S_{v_{mn}},\qquad C_{mn}=C(A_m,D_{mn}).
$$
The sets $C_{mn}$ are fixed by the data before choosing any points. Choose
$$
 q=f(o)=b(S_o),\qquad
 y_m=f(u_m)=T(A_m,q),\qquad z_{mn}=f(v_{mn})=T(C_{mn},q). \tag{9}
$$
In particular the formula for $z_{mn}$ takes no selected $y_m$ as input. For a leaf $x=x_{mnk}$ put
$$
 \Pi(a,r,z)=a+\operatorname{proj}_{\overline B(0,r)}(z-a),\qquad
 f(x)=\tfrac12\sum_{\sigma=\pm}\Pi(p_x^\sigma,r,z_{mn}). \tag{10}
$$
Projection onto the translated ball keeps the result on the segment between $a$ and $z$. Thus $f(x)\in S_x$ for all $x$.

**Continuity at a row limit.** With $m,n$ fixed, the distances of the two projections in (10) to $z_{mn}$ equal $(|z_{mn}-p_x^\sigma|-r)_+$. Both tend to zero by the cluster constraints at $v_{mn}$.

**Continuity at a block limit.** For fixed $m$ let
$$
 \eta_{mn}=\sup_{a\in A_m,\,x\in R_{mn},\,\sigma=\pm}
 (|a-p_x^\sigma|-r)_+ .
$$
Then $\eta_{mn}\to0$ as $n\to\infty$. Otherwise choose witnesses along distinct rows with violation bounded away from zero. Take a subsequence on which the means converge in $A_m$ and the labels converge in $K$. The limiting label belongs to $L_p(u_m)$, contradicting feasibility of the limiting mean. The supremum includes the row-limit labels.

Applying (8) to the whole row as a neighbourhood of $v_{mn}$ gives $e(A_m,D_{mn})\le g_r(\eta_{mn})$. Hence by (3) and (5),
$$
 |z_{mn}-y_m|\le20\sqrt2\,g_r(\eta_{mn}).
$$
Projection is nonexpansive in the reference point. Comparing (10) with projections of $y_m\in A_m$ yields
$$
 \sup_{x\in R_{mn}}|f(x)-y_m|\le |z_{mn}-y_m|+\eta_{mn}\longrightarrow0.
$$

**Continuity at the top.** Put $\epsilon_m=\sup_{x\in B_m,\,\sigma=\pm}(|q-p_x^\sigma|-r)_+$. By the full top cluster constraint $\epsilon_m\to0$. Formula (8) with the entire block as neighbourhood gives
$$
 d(q,A_m)\le g_r(\epsilon_m),\qquad
 \sup_n d(q,D_{mn})\le g_r(\epsilon_m).
$$
Here we need the second bound in (3). It works even if $e(A_m,D_{mn})$ is large for some $n$. We obtain
$$
 |y_m-q|\le 2g_r(\epsilon_m),\qquad
 \sup_n|z_{mn}-q|\le4g_r(\epsilon_m),\qquad
 \sup_{x\in B_m}|f(x)-q|\le4g_r(\epsilon_m)+\epsilon_m\longrightarrow0 .
$$
The last estimate compares the leaf projections with those of $q$. All three continuity arguments fix the prescription. The convergence at the top is uniform over the points of each block, with no assertion of equicontinuity over prescriptions.

**Comparison of different prescriptions.** By (7), $|q-q'|\le16\sqrt{2\delta}$. Formula (4) gives $d_H(C_{mn},C'_{mn})\le320\sqrt\delta$. Apply (5) once at each intermediate point in (9), always with the top reference. In (10) translation of a label costs at most $2\delta$, and a radius change costs at most $|r-r'|\le\delta$ by radial projection. Hence
$$
 \alpha=\|f-f'\|_\infty
 \le \left[10\sqrt2(320+16\sqrt2)+3\sqrt6\right]\sqrt\delta
 \le5000\sqrt\delta. \tag{11}
$$
The spatial bound (8) ensures continuity for fixed data. Its square root is never applied to a displacement of selected centres in the comparison of two prescriptions.

**Comparison with successive choices.** One could also use $\widetilde z_{mn}=T(D_{mn},y_m)$ in place of $z_{mn}$. For fixed $m$ its distance to $y_m$ is at most $2e(A_m,D_{mn})$. At the top,
$$
 |\widetilde z_{mn}-q|\le3|y_m-q|+2d(q,D_{mn}).
$$
These bounds follow from (5) and the triangle inequality and give the same two continuity limits. Two successive uses of the Lipschitz estimate in (5) still preserve the power $\sqrt\delta$ in (7). Formula (9) shows that the dependence on the previously chosen intermediate point can itself be avoided. Both methods use the same global radius.

## 5. One passage to half-differences

Take the centres of §4 and at every $x$ form
$$
 H_x=\{h:f(x)\pm h\in K,\ |f(x)\pm h-p_x^\pm|\le r\ \text{for both signs}\},\qquad
 h(x)=T(H_x,0).
$$
This is the separate realization step of the two-level note, §5. The set is nonempty by (6) and the choice of $f(x)$. It is the intersection of the box $|h_i|\le2-|f_i(x)|$ with two Euclidean balls in the half-difference plane.

Let $\tau_x=\max_\sigma(|f(x)-p_x^\sigma|-r)_+$. At every positive threshold the exceptional set is finite. Indeed, from any infinite exceptional set take a convergent sequence of distinct points and a subsequence of witnessing labels converging in $K$. The limiting label contradicts the cluster constraint at the limit of the points by continuity of $f$. Starting at zero in the box, the ball estimate and (5) give $|h(x)|\le2d(0,H_x)\le2W_r(\tau_x)$. This proves $h\in c_0(X_{\mathrm d})$ over the whole base. Thus (2) realizes error at most $r$ and proves $r_p=r$.

For the quantitative comparison put $D=2\alpha+\delta+|r-r'|$. Clip the coordinates of any point of $H_x$ to the primed box. The motion is at most $\alpha$, since each changed half-width differs by at most the absolute change in the corresponding centre coordinate. The primed errors are now at most $r'+D$. Apply the ball estimate inside the primed box and reverse roles to get
$$
 d_H(H_x,H'_x)\le\alpha+W_R(D)\le8\sqrt D .
$$
Indeed $\alpha\le D/2$, $D\le24$ because $\alpha,\delta\le4\sqrt2<6$ and $|r-r'|\le\delta$, and $\sqrt6+\sqrt{30}<8$. From (11), $D\le10005\sqrt\delta$ and $\alpha\le\sqrt{6\alpha}\le174\,\delta^{1/4}$. Thus (2) and (5) give
$$
 \|F_p-F_{p'}\|_\infty
 \le\alpha+\|h-h'\|_\infty
 \le\big(174+80\sqrt{20010}\big)\delta^{1/4}
 \le12000\,\delta^{1/4}.
$$
This proves the upper bounds in (1). There is a single further square-root loss from the chosen centre to the realized pair.

## 6. Sharpness on one clopen block

The two-level note, §6, gives a fixed prescription and perturbations on a two-level base, all of critical error one. For clarity, identify that base with $B_1$. Partition the row indices $n$ into disjoint infinite sets $I_j$ for $j\ge1$. On $I_j$ put $s=2^{-j}$, $c=\sqrt{1-s^2}$, $d=1-c$ and $t=\sqrt{1-d^2}$. Use zero labels at $u_1$, the pair $(c,\pm s)$ at $v_{1n}$ and equal labels $(-d,(-1)^k t)$ at $x_{1nk}$. Each perturbation replaces $t$ by $1$ in just one row $n\in I_j$. The input distance is $1-t=d^2/(1+t)$.

The four vectors $(c,\pm s),(-d,\pm t)$ remain in the punctured cluster set at $u_1$. With weights $d/2,d/2,c/2,c/2$ they have barycentre zero and are unit vectors. Their weighted mean squared distance to any $z$ is $1+|z|^2$, forcing error at least one and centre zero at $u_1$ at equality. The zero map attains one on the original input. In the perturbed row, the two leaf limits $(-d,\pm1)$ force the centre $(-d,0)$ at $v_{1n}$. The average squared error of the two tips there is $1+|h-(0,s)|^2$, so the tips are forced to be $(-d,\pm s)$. The map
$$
 (\mu,w)\longmapsto -d\,\mu(R_{1n})\,e_1+s\,w_{v_{1n}}\,e_2
$$
with coordinate vectors $e_1,e_2$ attains error one on both inputs. On that row the leaf errors are $t$ and $1$ respectively, and the row-limit errors are one. Outside the row the realized tips are zero. The range lies in $[-1,1]^2$, and continuity uses clopenness of the row.

Extend all prescriptions by zero on $X\setminus B_1$. Restriction to states supported on $B_1$ cannot increase map distances or centre distances. Conversely a map on $B_1$ extends by multiplying its value on the normalized restriction by $\mu(B_1)$, using zero at mass zero. This is continuous affine by clopenness and boundedness and stays in $K$ by convexity. Consequently the true radii remain one and every global minimizer restricts to a block minimizer.

For any single selection at the fixed original input, the two tip values at $v_{1n}$ tend to zero as $n\to\infty$ through $I_j$ for each fixed $j$. The perturbed values at those tips are forced. Thus the supremum over $n\in I_j$ of the map displacements is at least $\sqrt{d^2+s^2}=\sqrt{2d}$. The corresponding centre lower bound is $d$, also for a separately selected optimal centre. As $j\to\infty$, these bounds have orders $(1-t)^{1/4}$ and $(1-t)^{1/2}$ respectively. This excludes larger exponents even for comparison with one fixed prescription. The pairwise common minimizers above are consistent with this conclusion because the value at the fixed input must serve every comparison.

The lower bounds are inherited from the two-level example. The additional step here is the simultaneous compatibility estimate in §§2–4 and its use at the true radius on the three-level base. No assertion about higher or unbounded levels is made.
