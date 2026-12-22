# A sharp half-Hölder selection for all square-valued prescriptions on a convergent sequence

*Work in progress · 21 December 2026*

**Status.** The mathematical argument and English text have passed independent written checks, including the revised proof in §§5.2–5.3 and the improved bounds in §§1, 5 and 6. This work in progress is unrefereed and has not been verified in Lean. Priority and the optimality of the numerical constants are unassessed.

**Result.** On the fully split convergent sequence with one extra isolated point, take a fixed square as target and Euclidean distance for the errors. For every prescription we select a best continuous affine map with a uniform $1/2$-Hölder estimate in the prescription distance. The selection of centres has the same exponent. The earlier free-centre obstruction gives sharpness even on a compact subfamily of critical error one.

The main step is a rule for splitting a prescribed mean between two discs cut by the square. The rule is Lipschitz in the mean with the discs fixed, and has a square-root bound for changes of the discs. This separates the two sources of variation and avoids taking the square root of a centre estimate which already has exponent $1/2$.

## 1. The model and the theorem

Use the model of *Free centres for a square target with Euclidean errors*, §1. Put $K=[-2,2]^2$ and use $|\cdot|$ for the Euclidean norm. The compact base is
$$
 X=\{x_\ast\}\sqcup(\mathbb N\cup\{\infty\}),\qquad \mathbb N=\{1,2,\ldots\},
$$
with $x_\ast$ isolated and the second component the one-point compactification of the discrete positive integers. Put two tips over every point. The state space is
$$
 \mathcal S=\{(\mu,w):\mu\text{ is a Borel probability on }X,\quad
 w\in[-1,1]^X,\quad |w_x|\le\mu(\{x\})\text{ for all }x\}.
$$
The topology is weak convergence of the probabilities against continuous functions and coordinatewise convergence of $w$. Write
$$
 j_0(x)=(\delta_x,0),\qquad j_\pm(x)=(\delta_x,\pm\mathbf 1_{\{x\}}).
$$
The prescription space consists of all $p=(p_x^\pm)_{x\in X}$ with labels in $K$. Set
$$
 \delta(p,p')=\sup_{x,\sigma=\pm}|p_x^\sigma-{p'}_x^\sigma|,\quad
 \mathcal E_p(F)=\sup_{x,\sigma=\pm}|F(j_\sigma(x))-p_x^\sigma|,\quad
 r_p=\inf_F\mathcal E_p(F),
$$
where $F$ ranges over all continuous affine maps $\mathcal S\to K$. Its centre is $F\circ j_0$. We use $\|\cdot\|_\infty$ for uniform norms of Euclidean-valued maps. Neither label function needs to be continuous on $X$.

**Theorem.** There is one rule $p\mapsto F_p$ on this entire prescription space with $\mathcal E_p(F_p)=r_p$. Put $\delta=\delta(p,p')$, $R=\max(r_p,r_{p'})$ and
$$
 \beta=\delta+2\sqrt{R\delta+\delta^2},\qquad B(d)=d+\sqrt{28d}.
$$
Writing $f_p=F_p\circ j_0$, the rule satisfies
$$
 \begin{aligned}
 |f_p(\infty)-f_{p'}(\infty)|&\le\beta,\\
 \|f_p-f_{p'}\|_\infty&\le\beta+3\delta,\\
 \|F_p-F_{p'}\|_\infty&\le14\beta+15B(\delta)\le235\sqrt{\delta}.
 \end{aligned} \tag{1}
$$
The constants are convenient upper bounds. The exponent $1/2$ is optimal for both selections in this model.

## 2. Reduction to one mean and two tips

Let $C_p$ consist of all limits of $p_{n_j}^{\sigma_j}$ along strictly increasing $n_j$, with the signs allowed to vary. This is a nonempty compact set. Define
$$
 \Phi_p(z)=\max_{a\in C_p}|z-a|
          =\limsup_{n\to\infty}\max_{\sigma=\pm}|z-p_n^\sigma|.
$$
Compactness of $K$ gives the equality by taking a subsequence realizing the limsup. In particular $|\Phi_p(z)-\Phi_{p'}(z)|\le\delta$. Each $\Phi_p$ is 1-Lipschitz in $z$.

For $d\in K$ and $r\ge0$, let $E(d,r)=K\cap\overline B(d,r)$ and put
$$
 M_p(r)=\tfrac12\big(E(p_\infty^+,r)+E(p_\infty^-,r)\big).
$$
The true free critical error is
$$
 r_p=\min_{u^+,u^-\in K}
 \max\left\{|u^+-p_\infty^+|,\ |u^--p_\infty^-|,\,
       \Phi_p\left(\tfrac{u^++u^-}{2}\right)\right\}. \tag{2}
$$

Indeed, $j_{\sigma_n}(n)$ converges to $j_0(\infty)$ for every sign sequence. Every competitor thus satisfies the cluster constraint at the mean of its two realized tips at infinity. This proves the lower bound.

For the reverse bound, take any pair in (2), with mean $z$ and objective value $r$. Use this pair at infinity. At the isolated points, including $x_\ast$, take
$$
 a_x^\sigma=\Pi(p_x^\sigma,r,z),\qquad
 \Pi(d,r,z)=d+\operatorname{proj}_{\overline B(0,r)}(z-d). \tag{3}
$$
The projection lies on $[d,z]$ after translation back, so it belongs to $K$. Its distance from $z$ is $(|z-d|-r)_+$. The cluster constraint implies $a_n^\sigma\to z$ uniformly in the two signs.

Set $a_\infty^\sigma=u^\sigma$, $f=(a^++a^-)/2$ and $h=(a^+-a^-)/2$. Then $f$ is continuous and $h\in c_0(X_{\mathrm d})$, meaning that each positive norm threshold is reached at only finitely many points. The formula
$$
 F(\mu,w)=\int_X f\,d\mu+\sum_{x\in X}w_xh(x) \tag{4}
$$
is continuous affine. The series converges uniformly since $\sum_x|w_x|\le1$ and $h$ vanishes at infinity on the discrete index set. Since $X$ is countable, (4) is a convex combination with weights $(\mu(\{x\})\pm w_x)/2$ on the tips. These weights show both that $F$ takes values in $K$ and that the uniform distance between two maps so constructed equals the supremum of their tip distances. Equality follows by evaluating at the tips. This proves (2), whose minimum exists by compactness.

We have $r_p\le 2\sqrt2<3$ by the zero map and $|r_p-r_{p'}|\le\delta$ by comparing the errors of each competitor.

## 3. What the minimum enclosing ball gives

Put $m=(p_\infty^++p_\infty^-)/2$ and $k=(p_\infty^+-p_\infty^-)/2$. Any feasible mean at error $r$ is within $r$ of $m$ as well as of $C_p$. Let $z_0$ be the centre of the smallest enclosing ball of $C_p\cup\{m\}$. It belongs to $K$, since projection to $K$ cannot increase distances to points of $K$ and the minimizer is unique by the squared-distance inequality below.

If $z_0\pm k\in K$, these two tips attain the enclosing radius in (2) because their common error is $|z_0-m|$. For two prescriptions in this class the respective maximal-distance functions differ by at most $\delta$ at any fixed point. Applying (5) below with the larger-radius problem first bounds the centre displacement by $\sqrt{2R\delta+\delta^2}$. The half-differences differ by at most $\delta$, so (3) and (4) give an estimate of the same exponent for the full maps.

This test can fail. Give all isolated tips the value $(2,0)$ and the two tips at infinity the values $(2,0)$ and $(-2,0)$ in that order. The enclosing ball has centre $(1,0)$ and radius one, but $z_0+k=(3,0)$ is outside $K$. For any feasible pair the first coordinate of its mean satisfies
$$
 2-r\le z_1\le \tfrac12(2+(-2+r))=r/2.
$$
Thus $r\ge4/3$. The pair $(2,0),(-2/3,0)$ attains $4/3$ by (2). The restriction to the mean set $M_p(r)$ is essential.

## 4. The mean at the true radius

For any nonempty compact set $C$ in a Euclidean space put $\Phi(z)=\max_{a\in C}|z-a|$. If $z$ minimizes $\Phi$ on a convex set $M$, then for every $y\in M$,
$$
 \Phi(y)^2\ge\Phi(z)^2+|y-z|^2. \tag{5}
$$
Indeed, for $0<t<1$ the squared distance from $(1-t)z+ty$ to each $a$ equals the convex combination of the two squared distances minus $t(1-t)|z-y|^2$. Taking the supremum, using minimality, dividing by $t$ and sending $t$ down to zero gives (5). This Hilbert space calculation concerns a single mean vector. It does not require strong convexity of the uniform norm on affine maps.

At $r=r_p$ we have
$$
 \min_{z\in M_p(r)}\Phi_p(z)=r .
$$
The minimum is at most $r$ by (2). If it were smaller, $r$ would be positive. Choose a realizing pair for such a mean and move both tips a small common fraction of the way towards their respective labels. Convexity keeps them in $K$, both tip errors become strictly less than $r$, and the cluster bound remains strict by continuity. This contradicts (2). The equality also covers $r=0$.

The set $M_p(r)$ is compact convex, so (5) forces the same mean $z_p$ at infinity for every optimum. Suppose $r_p\le r_{p'}=R$. Take any realizing pair at $z_p$ and project each tip to the new ball around the corresponding primed label of radius $R$. Formula (3) keeps the tips in $K$. Each moves by at most $\delta$. Their mean $y$ belongs to $M_{p'}(R)$ and satisfies
$$
 |y-z_p|\le\delta,\qquad \Phi_{p'}(y)\le r_p+2\delta\le R+2\delta .
$$
By (5), $|y-z_{p'}|^2\le4R\delta+4\delta^2$. This gives the first bound of (1). Projection to a fixed Euclidean ball is nonexpansive, and changing its radius about a fixed origin moves the projection by at most the radius change, by the radial formula. Thus the difference in (3) at every isolated tip is at most
$$
 |z_p-z_{p'}|+2\delta+|r_p-r_{p'}|\le\beta+3\delta .
$$
Averaging at each isolated point gives the second bound of (1). It remains to choose the realizing pair at infinity with controlled variation.

## 5. A section of the mean map for two clipped discs

**Lemma.** Take $d_+,d_-\in K$, $0\le r\le3$, $E_i=E(d_i,r)$ for $i=+,-$ and $M=(E_++E_-)/2$. There are simultaneous choices $U_i(z)\in E_i$ for $z\in M$ such that
$$
 \frac{U_+(z)+U_-(z)}2=z .
$$
For another such system, with primes, let
$$
 e=\max\{|d_+-d'_+|,\ |d_--d'_-|,\ |r-r'|\}.
$$
For all $z\in M$ and $z'\in M'$ the same rule gives
$$
 \max_i|U_i(z)-U'_i(z')|\le14|z-z'|+15B(e). \tag{6}
$$
In particular the constant in the mean variable stays bounded as the discs shrink.

### 5.1. Matched boundary points

First take $r>0$. Use a common unit supporting normal $n$ for the two summands. For normals parallel to a coordinate axis we also specify a fraction $\theta\in[0,1]$ along the exposed face, in increasing order of the free coordinate. The same fraction is used for both faces, including singleton faces. Denote the whole parameter by $\tau$, the two resulting points by $v_i(\tau)$ and their mean by $y(\tau)$.

Here is the explicit rule for one summand $E(d,r)$. For a normal with both coordinates nonzero, write $\epsilon_j=\operatorname{sign}(n_j)$, $b_j=2-\epsilon_j d_j$ and $T(b,r)=\sqrt{(r^2-b^2)_+}$. For $\{j,k\}=\{1,2\}$ the unique supporting point is
$$
 v_j=d_j+\epsilon_j\min\{b_j,\ \max\{r|n_j|,T(b_k,r)\}\}. \tag{7}
$$
To check this, measure the displacements in the signed directions. Both are nonnegative at a maximum, since a negative displacement can be reset to zero. The resulting rectangle $[0,b_1]\times[0,b_2]$ is cut by the radius-$r$ disc about zero. If its far corner lies in the disc, that corner maximizes the functional. If the circular maximizer $(r|n_1|,r|n_2|)$ fits, use it. Otherwise, with the far corner outside, just one cap is too small for the circular maximizer. In that coordinate the optimum reaches the cap and the other displacement is the remaining circular height. Indeed, up to the deficient cap the linear objective along the upper circular arc is increasing, as it is along any preceding horizontal segment in these coordinates. These cases give (7), including equality at the transitions.

For $n=\epsilon e_j$, with $e_j$ a coordinate unit vector and $\epsilon=\pm1$, the fixed coordinate is $d_j+\epsilon\min(2-\epsilon d_j,r)$. With $b_j=2-\epsilon d_j$ the other coordinate runs through
$$
 [\,\max(-2,d_k-T(b_j,r)),\ \min(2,d_k+T(b_j,r))\,].
$$
Interpolate at fraction $\theta$. At $r=0$ all these formulas give $d$.

For a fixed normal the exposed face of the mean set is the mean of the two exposed faces, since equality in the support bound requires equality for both summands. In the axial case, interpolating with the same fraction covers the entire mean segment. Every boundary point of $M$ has a supporting line. For example, project exterior points tending to it onto $M$ and pass to a convergent subsequence of their unit outward directions from the projections. The nearest-point inequalities give a supporting normal in the limit. Thus $y(\tau)$ covers the boundary. Moreover, $V_i(y(\tau))=v_i(\tau)$ is well defined. For a point admitting a nonaxial normal the decomposition is unique by (7). For a single axial normal the fraction is determined unless both faces are points. Two distinct supporting normals at a point give a nonaxial supporting direction by positive combination if both are axial, since opposite normals are impossible for a body with interior.

At a fixed parameter $\tau$ these formulas give
$$
 |v_i(\tau)-v'_i(\tau)|\le B(e),\qquad |y(\tau)-y'(\tau)|\le B(e). \tag{8}
$$
Indeed, $0\le b_j,b'_j\le4$, $r,r'\le3$, and
$$
 |T(b_j,r)-T(b'_j,r')|^2\le |r^2-{r'}^2|+|b_j^2-{b'_j}^2|\le14e .
$$
Each signed displacement in (7) therefore changes by at most $\sqrt{14e}$, since $e\le4\sqrt2<14$ and min and max preserve a common error bound. In the axial case, after subtracting $d_k$, the free interval has endpoints $\max(-2-d_k,-T)$ and $\min(2-d_k,T)$, with the same bound. A common fraction preserves it. Adding the translation of $d$ costs at most $e$ in Euclidean norm and the displacement vector costs at most $\sqrt{28e}$. This proves (8).

### 5.2. A finite cover of the boundary

For $r>0$ cover $\partial M$ by the images of the four open normal quadrants together with their respective one-sided limits, and by the four axial face segments. These pieces are compact, including when a piece reduces to a point. Formula (7) supplies the limits, which agree with the endpoint decompositions on the axial faces.

Both maps $V_i$ are 2-Lipschitz on each piece. Within a quadrant reflect coordinates so that both components of the normal are positive and write the supporting functional as $x_1+t x_2$, $t>0$. As $t$ increases, its maximizing point in each summand moves with nonincreasing first coordinate and nondecreasing second coordinate. This follows by adding the two maximizing inequalities at different slopes and substituting the resulting order of the second coordinates back into the first inequality. Thus in each coordinate the two summand increments have the same weak sign. The absolute value of each increment is at most twice the absolute value of the corresponding mean increment. This persists at the limits and holds on each axial segment by common interpolation. Taking Euclidean norms proves the claim.

### 5.3. Closed cones and comparison of systems

Still assuming $r>0$, put
$$
 c_i=(1-r/5)d_i,\qquad c=(c_++c_-)/2,\qquad \ell=2r/5 .
$$
We have
$$
 \overline B(c_i,\ell)\subset E_i\subset\overline B(c_i,4\ell),
 \qquad
 \overline B(c,\ell)\subset M\subset\overline B(c,4\ell). \tag{9}
$$
Indeed, $c_i$ is at least $\ell$ from every side of the square, and $|d_i-c_i|\le3r/5$. Averaging gives the inclusions for $M$.

Let $g$ be the gauge of $M-c$, so $g(x)=\inf\{t>0:x\in t(M-c)\}$. Subadditivity and the inner ball give $|g(x)-g(x')|\le |x-x'|/\ell$. For $z\in M$ take $t=g(z-c)$ and write $z=c+t(y-c)$ with $y\in\partial M$. Define
$$
 U_i(z)=c_i+t(V_i(y)-c_i). \tag{10}
$$
For $z\ne c$ the boundary point on this ray is unique. At $z=c$ every choice gives $c_i$. Thus (10) is well defined, belongs to $E_i$ by convexity and gives mean $z$.

For each boundary piece $P$ of §5.2 take the closed truncated cone
$$
 D_P=\{c+t(y-c): y\in P,\ 0\le t\le1\}.
$$
These sets are compact by continuous parametrization and cover $M$. If $z=c+t(y-c)$ and $w=c+s(y'-c)$ belong to the same $D_P$, use $y,y'\in P$ even when one point is the apex. By (9),
$$
 |t-s|\le |z-w|/\ell,\qquad
 t|y-y'|\le |z-w|+4\ell|t-s|\le5|z-w|.
$$
The estimate on $P$ now gives
$$
 |U_i(z)-U_i(w)|\le 2t|y-y'|+4\ell|t-s|\le14|z-w|. \tag{11}
$$

For arbitrary $z,w\in M$, pull the finite closed cover back to $[0,1]$ along the segment from $z$ to $w$. Start at zero. At time $a<1$ choose a member containing $a$ and some larger time. Such a member exists by taking times decreasing to $a$ from above and using finiteness and closedness. Advance to its last time. No member can be used twice, so this reaches one in finitely many steps. Each pair of successive points belongs to a single cone, even if that cone is not convex. Their distances sum to $|z-w|$ along the segment. Hence (11) holds throughout $M$.

If $r=0$, put $c_i=d_i$ and $c=(d_++d_-)/2$. The only mean is $c$ and $U_i(c)=d_i$. Then (11) is immediate. Represent this mean with $t=0$ and any parameter $\tau$ from §5.1.

For the comparison in (6), write $z=c+t(y(\tau)-c)$ and use the same $t,\tau$ in the primed system. This gives
$$
 \widetilde z'=c'+t(y'(\tau)-c'),\qquad
 U'_i(\widetilde z')=c'_i+t(v'_i(\tau)-c'_i).
$$
This identity also holds at the apex and when $r'=0$, since in the latter case $v'_i(\tau)=c'_i=d'_i$. The reference points move by at most $e+3e/5\le B(e)$ by the formula for $c_i$ and $|d'_i|\le3$. Thus (8) and convex interpolation give
$$
 |z-\widetilde z'|\le B(e),\qquad |U_i(z)-U'_i(\widetilde z')|\le B(e).
$$
Applying (11) in the primed system gives $B(e)+14(B(e)+|z-z'|)$ as an upper bound for $|U_i(z)-U'_i(z')|$, proving (6).

## 6. Completion and the source of the exponent

For each prescription take the unique mean $z_p$ of §4 at infinity, apply (6) there with $d_i=p_\infty^i$ and $r=r_p$, and use (3) at every isolated point. This rule attains the unrestricted minimum by (2) and (4). Since $e\le\delta$, the maximum of the two Euclidean tip differences at infinity is at most $14\beta+15B(\delta)$. This dominates the isolated-tip bound $\beta+3\delta$. Formula (4) transfers the estimate to all states. For $\delta>0$, using $R<3$ and $\delta\le4\sqrt2<6$, we obtain
$$
 \frac{\|F_p-F_{p'}\|_\infty}{\sqrt{\delta}}
 \le 14(\sqrt6+6)+15(\sqrt6+\sqrt{28})<235 .
$$
The last inequality follows from $\sqrt6<49/20$ and $\sqrt{28}<53/10$. When $\delta=0$ the selected maps agree. This proves (1).

For sharpness, *Free centres for a square target with Euclidean errors*, §§2–4, gives the following pairs in precisely this space. For $0<s\le1/2$ put $b_s=1-\sqrt{1-s^2}$ and $q_s=\sqrt{1-s^2/4}$. Use labels $(a,0)$ at both tips over $x_\ast$, $((-1)^na,0)$ at both tips over $n$, and $(a,0),(a-2b,2s)$ at the minus and plus tips over infinity. Take $(a,b)=(1,b_s)$ and $(q_s,0)$ respectively. The two critical errors are both one and the input distance is at most $2s^2$. In the first case the two alternating limits force the mean at infinity to be zero. In the second case $(-q_s,0)$ and the prescribed midpoint $(q_s,s)$ are two units apart, forcing $(0,s/2)$. In both cases translating the prescribed tips at infinity by the displacement of their midpoint realizes the stated radius by §3. Hence centres of all optimal choices, and therefore all optimal affine choices, are at least $s/2$ apart. This excludes every uniform exponent greater than $1/2$.

## 7. Comparison with fixed-centre estimates and scope

A direct comparison of half-difference sets illustrates the potential loss. For fixed feasible mean $z$ write
$$
 H=\{h:z+h\in E_+,\ z-h\in E_-\}
$$
and use primes for a second system with mean $z'$. Put $\alpha=|z-z'|$ and $D=2\alpha+\max_i|d_i-d'_i|+|r-r'|$. For $h\in H$ clip its coordinates to $[-(2-|z'_j|),2-|z'_j|]$. The resulting $\bar h$ moves by at most $\alpha$, preserves the two target constraints at $z'$, and gives both primed errors at most $r'+D$.

For any $k\in H'$ set $q=|\bar h-k|^2$ and $\Delta=(r'+D)^2-(r')^2$. When $q\le\Delta$ use $k$. Otherwise take $t=\Delta/q$ and use $(1-t)\bar h+tk$. Both squared errors in the latter case are at most $(r')^2+(1-t)(\Delta-tq)=(r')^2$. In either case the move from $\bar h$ is at most $\sqrt\Delta$. Thus the distance from $h$ to $H'$ is at most $\alpha+\sqrt\Delta$. Reversing the roles gives a Hausdorff estimate. With $\alpha$ controlled only at the scale $\sqrt{\delta}$ this calculation alone gives an order-$\delta^{1/4}$ bound on bounded data. It also leaves the approximating element dependent on the initial choice. The section in (6) has linear dependence on the mean and square-root dependence only on the disc parameters.

In *Forced tips for a square target with Euclidean errors*, §§2–4, the obstruction for a common prescribed centre concerns varying labels at a fixed mean. Estimate (6) allows square-root dependence on those labels. In that earlier example one map works for all inputs if the centre is free. The obstruction in §6 to exponents above $1/2$ for freely chosen centres uses the accumulation point.

*Hölder realization of prescribed critical centres on fully split Stacey spaces*, Theorem 1, uses a disc target and maximum-norm errors. Its estimate includes the distance between prescribed centres. *Lipschitz realization of prescribed centres for fixed polytope targets*, Theorems 1 and 4, also uses maximum-norm errors. Here the error balls are Euclidean, and all bounds in (1) depend only on the prescriptions and their true radii.

The boundary construction uses two planar coordinates and the fixed sides of the square. The global construction uses the single accumulation point. Only there is the mean split by §5. At all other points (3) supplies tips converging to that mean. The local section need not choose zero half-difference whenever zero is feasible. For example, at $r=1$, $d_\pm=\pm(1/2,0)$ and $z=0$ the reference mean is zero and the selected pair is $\pm(2/5,0)$, although the zero pair is feasible. The proof gives no general vanishing theorem for that section on a base with many accumulation points, and asserts no analogous all-prescription bound there.
