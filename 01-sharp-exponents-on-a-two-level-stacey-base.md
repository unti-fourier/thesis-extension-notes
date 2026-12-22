# Sharp exponents for free centres and affine maps on a two-level Stacey base

*Work in progress · 21 December 2026*

**Status.** The mathematical argument and the full English draft have passed an independent written check. This note is unrefereed and has not been verified in Lean. Priority and the optimality of the numerical constants are unassessed.

**Result.** Fix the square $K=[-2,2]^2$ and measure errors by the Euclidean norm. Put two tips over every base point. On the compact base of type $\omega^2+1$, optimal centres admit a uniform $1/2$-Hölder selection. Best continuous affine maps admit a uniform $1/4$-Hölder selection. Both exponents are sharp even for estimates from a single fixed prescription of critical error one to other prescriptions of critical error one.

The distinction comes from compatibility over infinitely many rows. In the lower-bound example every comparison pair even has a common best map. One choice at the fixed prescription must nevertheless serve all the rows simultaneously. For a finite clopen union of one-accumulation-point pieces, the earlier coefficient $235$ for full maps carries over unchanged.

## 1. Model and conventions

The main base is the one-point compactification
$$
 X=\{o\}\cup\bigsqcup_{m\ge1} R_m,\qquad
 R_m=\{\xi_m\}\cup\{x_{m,n}:n\ge1\}
$$
of the topological sum of compact convergent sequences. The points $x_{m,n}$ are isolated, $x_{m,n}\to\xi_m$ as $n\to\infty$, and each row $R_m$ is clopen. A neighbourhood basis at $o$ consists of $o$ together with all but finitely many whole rows. This is the topology of $\omega^2+1$ with the order topology.

Use the fully split coordinate model of *Best uniform affine approximation on Stacey simplices over compact Hausdorff bases*, §2. A state $(\mu,w)$ consists of a Radon probability on the base and coordinates $|w_x|\le\mu(\{x\})$. The topology is weak convergence against continuous functions for $\mu$ and coordinatewise convergence for $w$. Write $\mathcal S_X$ for this state space and put
$$
 j_0(x)=(\delta_x,0),\qquad j_\pm(x)=(\delta_x,\pm\mathbf 1_{\{x\}}).
$$
Each tip is isolated relative to the tips by its own signed coordinate. Arbitrary labels $p_x^\pm\in K$ are allowed, including at all the limits. No continuity of either label function on the base is assumed.

Write $|\cdot|$ for Euclidean norm and $\|\cdot\|_\infty$ for the corresponding uniform norm. With the conventions of *Free centres for a square target with Euclidean errors*, §1, define
$$
 \delta(p,p')=\sup_{x,\sigma=\pm}|p_x^\sigma-{p'}_x^\sigma|,\quad
 \mathcal E_p(F)=\sup_{x,\sigma=\pm}|F(j_\sigma(x))-p_x^\sigma|,\quad
 r_p=\inf_F\mathcal E_p(F).
$$
The infimum is over all continuous affine $F:\mathcal S_X\to K$. An optimal centre means $f=F\circ j_0$ for some minimizer. No centre is prescribed.

For realized tips $a_x^\pm=f(x)\pm h(x)\in K$, the requirements are continuity of $f$ and $h\in c_0(X_{\mathrm d})$. The latter means that for every $\epsilon>0$ only finitely many $x$ satisfy $|h(x)|\ge\epsilon$. Indeed, $f=F\circ j_0$ is continuous and affinity gives the midpoint identity. Along any sequence of pairwise distinct base points tending to $x$, both tips tend to $j_0(x)$. An infinite positive threshold set for $|h|$ would contain such a convergent sequence on this compact metric base. Conversely
$$
 F(\mu,w)=\int f\,d\mu+\sum_x w_x h(x) \tag{1}
$$
is continuous affine, since the series has uniformly small tails by $\sum_x|w_x|\le1$. On this countable base the weights $(\mu(\{x\})\pm w_x)/2$ on the tips sum to one and represent the state. Keeping finitely many atoms and placing the remaining mass at $j_0(o)$ gives finite convex combinations converging to it. Hence (1) takes values in $K$, is determined by its tips, and the uniform distance between two such maps equals the supremum of their tip distances.

**Theorem.** On the two-level base there is a single choice of minimizer $F_p$ for every prescription such that, with $f_p=F_p\circ j_0$ and $\delta=\delta(p,p')$,
$$
 \|f_p-f_{p'}\|_\infty\le560\sqrt{\delta},\qquad
 \|F_p-F_{p'}\|_\infty\le4000\,\delta^{1/4}. \tag{2}
$$
Section 6 excludes every larger exponent for the respective choices, including choices made independently for the two problems.

## 2. What finite clopen gluing already gives

For a finite clopen partition $X=\bigsqcup_{i=1}^N X_i$ one has
$$
 r_p=\max_i r_{p|X_i}.
$$
Restriction to states supported on a piece gives the lower bound. For the upper bound choose local approximants, allowing any common positive slack if needed. At a state $(\mu,w)$ use the sum of their values on the normalized restrictions $(\mu|_{X_i},w|_{X_i})/\mu(X_i)$ with weights $\mu(X_i)$, omitting zero weights. This is affine by the weighted restriction formula. Each weighted term is continuous where its mass is positive by clopenness and tends to zero with its mass by boundedness. The centres glue continuously and a finite union of exceptional sets for the half-differences is finite at every positive threshold. If all local minima are attained, use zero slack. Uniform errors and uniform distances of the glued maps are maxima over the pieces. This procedure preserves a common Hölder coefficient for a fixed partition independent of the prescription.

In particular, on a compact metrizable base with finitely many nonisolated points, take disjoint open neighbourhoods separating these points. Each is closed because it contains just its own nonisolated point and the other nonisolated points have disjoint neighbourhoods. The remaining compact discrete set is finite. Each infinite piece is a convergent sequence with its limit, since the complement of each neighbourhood of its limit in that piece is compact discrete and the isolated set is countable. Adding an isolated point to an infinite convergent sequence does not change its homeomorphism type. Thus *A sharp half-Hölder selection for all square-valued prescriptions on a convergent sequence*, §§1–6, gives coefficient $235$ for the maps, uniformly in the number of pieces. On finite pieces one realizes the labels exactly, with Lipschitz constant one, and $\delta\le4\sqrt2$ makes the same half-Hölder bound valid there.

The same finite-partition conclusion holds for compact Hausdorff bases with finitely many nonisolated points in the Radon model. An infinite piece is now the one-point compactification of a possibly uncountable discrete set $I$. In the cited proof replace the sequential limsup by
$$
 \inf_{J\subset I\ {\rm finite}}\ \sup_{i\in I\setminus J,\,\sigma=\pm}|z-p_i^\sigma|.
$$
It equals the largest distance from $z$ to the intersection of the closed cofinite label tails, by compactness. The tips converge to the central state along the cofinite filter, and the ball projections in that proof tend to the chosen mean along the same filter. This gives the finite-exception condition and leaves the planar estimates unchanged. A Radon probability on the discrete open part has its mass exhausted by finite subsets by inner regularity. Together with the finitely many limits this gives the same atomic formula. Whenever an infinite piece occurs, distribute the two alternating values of *Free centres for a square target with Euclidean errors*, §§2–4, on two infinite subsets partitioning its isolated points. Retain the two labels at the limit and use zero labels elsewhere on the other pieces. The two cofinite cluster constraints and the same feasible maps on the infinite piece give the earlier lower bound on exponents. On a finite base alone exact realization is Lipschitz.

## 3. A planar choice and a ball correction

Here $d_H$ denotes Euclidean Hausdorff distance. For a nonempty compact convex set $A\subset\mathbb R^2$, let $b(A)$ be the centre of its axis-parallel bounding rectangle, allowing degenerate rectangles. Then
$$
 b(A)\in A,\qquad |b(A)-b(B)|\le\sqrt2\,d_H(A,B).
$$
For the first assertion translate the rectangle centre to zero and let its half-widths be $a_1,a_2$. Given a linear functional $v$, choose $j$ maximizing $|v_j|a_j$. Take a point of $A$ attaining the corresponding signed coordinate extreme. Its value under $v$ is nonnegative, since the other coordinate can subtract at most $|v_j|a_j$. Separation proves membership. The second assertion follows from the bounds on the extrema in each coordinate.

For a reference point $q$ put
$$
 L(A,q)=A\cap\overline B(q,2\operatorname{dist}(q,A)),\qquad
 T(A,q)=b(L(A,q)).
$$
This point lies in $A$, fixes $q$ when feasible and satisfies
$$
 |T(A,q)-q|\le2\operatorname{dist}(q,A),\qquad
 |T(A,q)-T(B,q')|\le10\sqrt2\,(d_H(A,B)+|q-q'|). \tag{3}
$$
To prove the second estimate let $u=d_H(A,B)+|q-q'|$, $d=\operatorname{dist}(q,A)$ and $d'=\operatorname{dist}(q',B)$. For $x\in L(A,q)$ take $y\in B$ within $d_H(A,B)$ of $x$. Then $a=|y-q'|\le2d+u\le2d'+3u$. If $a>2d'$, move $y$ towards a nearest point of $B$ to $q'$ by fraction $(a-2d')/(a-d')$. Convexity puts the new point in $L(B,q')$. The move costs at most
$$
 (a-2d')\frac{a+d'}{a-d'}\le 3(a-2d')\le9u .
$$
This includes $d'=0$. For $a\le2d'$ no move is needed. Reversing the comparison gives the Hausdorff bound $10u$ for the two truncated sets and proves (3).

We also use a Euclidean correction inside a convex set $D$. If $y,v\in D$, $v$ lies in every ball in a family of closed radius-$r$ balls and $y$ lies in the corresponding balls of radius $r+\eta$, then $[y,v]$ contains a feasible point at distance at most
$$
 W_r(\eta)=\sqrt{2r\eta+\eta^2}
$$
from $y$. If $|v-y|\le W_r(\eta)$ take $v$. Otherwise use the fraction $t=W_r(\eta)^2/|v-y|^2$ towards $v$. For every ball centre the squared distance is at most $r^2+(1-t)(W_r(\eta)^2-t|v-y|^2)=r^2$. The move is at most $W_r(\eta)$. This proof also covers zero radius and zero residual.

## 4. A centre rule at the global critical error

Return to the two-level base. Let $C_p(x)$ be the punctured cluster set of both labels at $x$. At $\xi_m$ this uses $n\to\infty$ in row $m$. At $o$ it uses arbitrary points of rows with $m\to\infty$, including the points $\xi_m$ themselves. Write $\Phi_{p,x}(z)=\max_{b\in C_p(x)}|z-b|$, with value zero for an empty cluster set. In particular,
$$
 \Phi_{p,o}(z)=\limsup_{m\to\infty}\ \sup_{y\in R_m,\,\sigma=\pm}|z-p_y^\sigma|.
$$
Compactness gives this formula and the analogous row formula, hence $|\Phi_{p,x}(z)-\Phi_{p',x}(z)|\le\delta$. Each function is 1-Lipschitz in $z$.

Let $E(d,r)=K\cap\overline B(d,r)$ and
$$
 M_{p,x}(r)=\tfrac12(E(p_x^+,r)+E(p_x^-,r)),\qquad
 S_{p,x}(r)=M_{p,x}(r)\cap\{z:\Phi_{p,x}(z)\le r\}.
$$
Set
$$
 \rho_x(p)=\min_{u^\pm\in K}
 \max\left\{|u^+-p_x^+|,\ |u^--p_x^-|,\,
 \Phi_{p,x}\left((u^++u^-)/2\right)\right\},\qquad
 r=\sup_x\rho_x(p). \tag{4}
$$
Each minimum exists by compactness. Each $\rho_x$ and their supremum are 1-Lipschitz in the prescription. The zero pair gives $r\le2\sqrt2<3$. Every $S_{p,x}(r)$ is nonempty compact convex. Affinity and continuity of any competitor give $r_p\ge r$, since both realized tips above points approaching $x$ through distinct points tend to its central value. We will attain $r$.

Write $S_x=S_{p,x}(r)$ and use primes for the other prescription and its own value $r'$ in (4). Uniformly in $x$,
$$
 d_H(S_x,S'_x)\le2\delta+W_{r_{\max}}(4\delta)\le16\sqrt\delta,
 \qquad r_{\max}=\max(r,r'). \tag{5}
$$
Indeed, for $z\in S_x$ take a realizing pair and project each tip into the primed error ball. The projected tip stays in $K$ since it lies on the segment to the primed label. Each moves by at most $\delta+|r-r'|\le2\delta$. Their mean $y$ is in $M_{p',x}(r')$ with $\Phi_{p',x}(y)\le r+3\delta\le r'+4\delta$. Correct $y$ along a segment to a point of $S'_x$ inside that mean set by §3. Reverse the roles and use $\delta\le4\sqrt2<6$, so $2\sqrt6+\sqrt{120}<16$ suffices.

Choose
$$
 q=f(o)=b(S_o),\qquad z_m=f(\xi_m)=T(S_{\xi_m},q).
$$
At $x=x_{m,n}$ set
$$
 f(x)=\tfrac12\sum_{\sigma=\pm}\Pi(p_x^\sigma,r,z_m),\qquad
 \Pi(d,r,z)=d+\operatorname{proj}_{\overline B(0,r)}(z-d). \tag{6}
$$
These projections are used to define a mean. The final half-differences will be chosen separately. All means belong to their respective $S_x$.

For fixed $m$ both projections tend to $z_m$, since their distances to $z_m$ are $(|p_x^\sigma-z_m|-r)_+$ and $\Phi_{p,\xi_m}(z_m)\le r$. At the top let
$$
 e_m=\sup_{y\in R_m,\,\sigma=\pm} (|q-p_y^\sigma|-r)_+ .
$$
Then $e_m\to0$ by the full row formula for $\Phi_{p,o}$. Project $q$ to the two error balls at $\xi_m$. Their mean differs from $q$ by at most $e_m$ and violates the row cluster constraints by at most $2e_m$. The correction of §3 and (3) show
$$
 |z_m-q|\le 2(e_m+W_r(2e_m))\longrightarrow0 .
$$
For each leaf the projections in (6) differ from $q$ by at most $|z_m-q|+e_m$, using nonexpansiveness in the third argument and comparison with the projections of $q$. For each fixed prescription, the centre values converge to the top centre uniformly over all points of the row as $m\to\infty$. No equicontinuity across prescriptions is asserted.

Finally, (5) bounds the top displacement by $16\sqrt{2\delta}$. Formula (3) bounds row-limit displacements by $160(\sqrt2+2)\sqrt\delta$. At leaves, projection onto a fixed ball is nonexpansive, translation of the label costs at most $2\delta$ in (6), and the radius change costs at most $\delta$. Thus
$$
 \alpha=\|f-f'\|_\infty\le
 \big[160(\sqrt2+2)+3\sqrt6\big]\sqrt\delta\le560\sqrt\delta . \tag{7}
$$

## 5. Half-differences and continuous affine realization

With $f$ from §4, put $z=f(x)$ and define
$$
 H_x=\{h:z\pm h\in K,\ |z\pm h-p_x^\pm|\le r\text{ for both signs}\},
 \qquad h(x)=T(H_x,0).
$$
Each $H_x$ is nonempty compact convex by feasibility of its mean. Its target constraints form the box $|h_j|\le2-|z_j|$. Its two Euclidean error constraints are balls in the variable $h$.

Let $e_x=\max_\sigma(|f(x)-p_x^\sigma|-r)_+$. Then $e\in c_0(X_{\mathrm d})$. Otherwise take a sequence of distinct points with residual bounded below by a positive constant, pass to a convergent subsequence of points and witnessing labels, and use continuity of $f$. The limiting label violates the cluster constraint at the limit point. Starting from zero in the target box, the correction of §3 towards any point of $H_x$ gives
$$
 |h(x)|\le2\operatorname{dist}(0,H_x)\le2W_r(e_x).
$$
Thus $h\in c_0(X_{\mathrm d})$. The map (1) has error at most $r$, proving $r_p=r$ and exact attainment.

To compare inputs let $D=2\alpha+\delta+|r-r'|$. For $v\in H_x$ clip its two coordinates to the primed target box. This moves $v$ by at most $|f(x)-f'(x)|\le\alpha$, since the change in each half-width is at most the corresponding absolute coordinate change. The primed errors are then at most $r'+D$. Apply the same correction inside the primed box and reverse the comparison to obtain
$$
 d_H(H_x,H'_x)\le\alpha+W_{r_{\max}}(D)\le 8\sqrt D . \tag{8}
$$
Indeed $\alpha\le D/2$, $D\le24$ since $\alpha,\delta\le4\sqrt2<6$ and $|r-r'|\le\delta$, and $\sqrt6+\sqrt{30}<8$. By (7) we have $D\le1125\sqrt\delta$. Also $\alpha\le\sqrt{6\alpha}\le58\delta^{1/4}$. Equations (3) and (8) give
$$
 \|h-h'\|_\infty\le 10\sqrt2\cdot8\sqrt{1125}\,\delta^{1/4}
 \le2720\sqrt2\,\delta^{1/4}.
$$
Adding the centre estimate and using (1) proves (2), since $58+2720\sqrt2<4000$. All choices include the cases of singleton sets and zero radius. In particular no nonzero half-difference is selected when the diagonal pair is feasible at the chosen mean.

## 6. A single prescription forcing both exponents

Partition the row indices into disjoint infinite sets
$$
 I_j=\{2^{j-1}(2k-1):k\ge1\},\qquad j\ge1 .
$$
For a row $m\in I_j$ abbreviate
$$
 s=s_j=2^{-j},\qquad c=\sqrt{1-s^2},\qquad d=1-c,\qquad t=\sqrt{1-d^2}.
$$
Use **one fixed prescription** $p$, with zero labels at $o$ and
$$
 p_{\xi_m}^\pm=(c,\pm s),\qquad
 p_{x_{m,n}}^+=p_{x_{m,n}}^-=(-d,(-1)^nt).
$$
For each $j$ and $m\in I_j$ define $p^{j,m}$ by replacing $t$ by $1$ in the leaf labels of that row alone. Both tips remain present at every point. All labels lie in $[-1,1]^2$. The uniform input distance is independent of the chosen row in the block and equals
$$
 \delta_j=1-t=\frac{d^2}{1+t},\qquad
 d=\frac{s^2}{1+c},\qquad \frac{s^4}{8}\le\delta_j\le s^4. \tag{9}
$$

### The common top constraint

For any fixed block, the four unit vectors $(c,\pm s),(-d,\pm t)$ occur in the top cluster set for both prescriptions. Infinitely many rows in that block are untouched. The weights $d/2$ on each of the first two vectors and $c/2$ on each of the last two sum to one and give barycentre zero. The weighted mean squared distance from any $z$ to them is $1+|z|^2$. Hence every competitor has error at least one. At error one the top centre is forced to zero. The zero map attains one on $p$.

### Forced behaviour in the changed row

In the changed row the two leaf limits $(-d,\pm1)$ force the mean at $\xi_m$ to be $(-d,0)$ at error one. Write the realized tips as $(-d,0)\pm v$. The average of their two squared errors is
$$
 |(-d,0)-(c,0)|^2+|v-(0,s)|^2=1+|v-(0,s)|^2.
$$
Consequently the two tips must be $(-d,\pm s)$. These values are realized on the full state space by
$$
 G_{j,m}(\mu,w)=-d\,\mu(R_m)e_1+s\,w_{\xi_m}e_2, \tag{10}
$$
where $e_1,e_2$ are the coordinate unit vectors. The row is clopen, so the map is continuous affine. It takes values in $K$. It is zero off that row on tips and gives $(-d,0)$ at its leaves. The leaf errors there are $1$ for $p^{j,m}$ and $t$ for $p$. The row-limit errors are one for both. Thus both critical errors equal one and **the two sets of best maps intersect for every comparison pair**.

### A lower bound for any single rule

Let $A$ be any choice of best maps on these data. As $m\to\infty$ within $I_j$ for fixed $j$, both $A(p)(j_\pm(\xi_m))$ tend to zero, the forced top centre. For every $m\in I_j$, the two corresponding values of $A(p^{j,m})$ are forced to be $(-d,\pm s)$. It follows that
$$
 \sup_{m\in I_j}\|A(p^{j,m})-A(p)\|_\infty
 \ge\sqrt{d^2+s^2}=\sqrt{2d}.
$$
For any rule $f$ selecting optimal centres, the same argument at $j_0(\xi_m)$ gives
$$
 \sup_{m\in I_j}\|f(p^{j,m})-f(p)\|_\infty\ge d.
$$
The lower bounds hold simultaneously for every block and are attained as suprema on this subfamily by choosing zero at $p$ and (10) at each perturbed input. Indeed, (10) has uniform norm $\sqrt{2d}$ with equality at the changed row-limit tips, and its centre has uniform norm $d$.

Since $d=\sqrt{1+t}\,\delta_j^{1/2}$ and $\sqrt{2d}=\sqrt2(1+t)^{1/4}\delta_j^{1/4}$, no larger respective exponent works even for comparison with this fixed $p$. Every prescription neighbourhood of $p$ contains all the perturbations for every sufficiently large $j$. The order of the quantifiers matters. Choosing a common map separately for each pair as in (10) does not supply a single value at $p$ for all comparisons.

## 7. Why exact rowwise minimization fails

The same unperturbed $p$ shows the difference between a gluing failure and nonattainment. In a single row with its own radius, write its mean as $(-d+u,v)$. The prescribed midpoint at the row limit and the two leaf limits give the following lower bound for the squared error of every local competitor
$$
 \max\{(1-u)^2+v^2,\ u^2+(t+|v|)^2\}.
$$
At fixed $u$ both terms strictly increase with $|v|$, so every minimizer has $v=0$. The two terms at $v=0$ cross at $u=d^2/2$ in $[0,1]$. The first decreases up to this crossing and the second increases after it. The unique minimizing mean is therefore $(-d+d^2/2,0)$ and the minimum error is $1-d^2/2$. Use that mean at the leaves and add the two displacements $(0,\pm s)$ at the row limit to attain it. All outputs lie in $K$ and (1) applies on the row.

For fixed $j$ this nonzero minimizing mean repeats on infinitely many rows, whereas the global optimum forces zero at $o$. Thus gluing row minimizers fails even though their radii have supremum one and the global zero map is optimal. The upper construction spends the available global radius in every row. The obstruction to improving its exponent comes from the simultaneous comparisons in §6, independently of the failure of any particular gluing procedure.

The two-level assertions concern the specified base, the fixed square and Euclidean errors. No extension to arbitrary higher levels or optimality of the numerical coefficients is asserted.
