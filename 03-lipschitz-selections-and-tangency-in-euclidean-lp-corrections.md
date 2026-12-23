# Lipschitz selections and tangency in Euclidean LP corrections

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

A ball can open a cap of diameter proportional to the square root of elapsed time. Does every admissible correction then have to move that fast? For a single Euclidean ball and piecewise polynomial data the answer is no, in any finite dimension. Whenever continuous selection is possible, a Lipschitz selection exists, even with compatible values prescribed at finitely many times. We also give an extension result for Lipschitz data on a closed set of times.

The square root has an exact geometric meaning for the **whole feasible set**. At contact its leading term is a ball in a critical cone, with a Hausdorff error of order elapsed time. We give a two-time test for when the square root occurs. A different effect of the curved boundary concerns polynomial paths. Persistent contact can force a rational function with a nonconstant denominator. Even an isolated contact can force arbitrarily high polynomial degree with the entire geometry and the allowance fixed.

## 1. The problem and the conclusions

Let $T$ be a compact real interval of positive length. Take fixed finite real matrices $A,H$ with $n$ columns and arbitrary ranks. The rows of $H$ are optional. Let $b,f,c,z,R,s$ be continuous and polynomial on the pieces of a finite subdivision of $T$, with $s,R\ge0$. Real coefficients are allowed. Write
\[
\begin{aligned}
 P_t&=\{x\in\mathbb R^n:x\ge0,\ Ax=b(t)\},&
 V(t)&=\inf_{x\in P_t}c(t)^\top x,\\
 Q_t&=P_t\cap\{Hx\le f(t)\},&
 B(t)&=V(t)+s(t),\\
 D_t&=\{x\in Q_t:c(t)^\top x\le B(t),\quad
                     \|x-z(t)\|\le R(t)\}.
\end{aligned}                                                    \tag{1}
\]
Use the Euclidean norm unless another norm is indicated. Assume that $P_t$ is feasible, $V(t)$ is finite and $D_t$ is nonempty **at every time**. The underlying LP may have unbounded feasible and optimal sets. The centre need not be feasible. The value in the ceiling is computed on the full $P_t$ before either geometric restriction. The examples below omit $H$.

A correction is a selection $x(t)\in D_t$. Lipschitz means a single finite constant for all pairs of times. At $\tau\in T$ put
\[
\begin{aligned}
 K_0(\tau)&=\{p\in D_\tau:\operatorname{dist}(p,D_t)\to0\},\\
 K_1(\tau)&=\{p\in D_\tau:\operatorname{dist}(p,D_t)=O(|t-\tau|)\}.
\end{aligned}                                                    \tag{2}
\]
Use all available sides as $t\to\tau$. A single value must work for both sides at an interior time. Neither an interpolation grid nor anchor values are fixed unless specified. Piecewise rational and piecewise polynomial mean finitely many pieces, with real coefficients. A rational selection on a closed piece uses a formula whose endpoint singularities, if any, are removable. Rationality of the numbers used as anchors is a separate question.

**Theorem 1 (selection).** We have $K_0=K_1$ everywhere. Off finitely many marks this common set is $D_t$. The following are equivalent.

1. A continuous correction exists.
2. At every mark $K_0$ is nonempty.
3. A continuous piecewise rational correction exists.
4. A Lipschitz correction exists.

In item 3 one may prescribe arbitrary values in $K_0$ at finitely many distinct times. In item 4 a prescription on *any closed subset* extends if and only if it is Lipschitz there and each value belongs to $K_0$, assuming item 2. The extension constant can change. Sections 2–3 prove the finite statements and §5 proves the closed-set assertion.

**Theorem 2 (variation of the sets).** On a suitable finite subdivision, extend each open cell by its own one-sided limiting sets. The field on this closed cell is Hausdorff $1/2$-Hölder. Section 4 gives a necessary and sufficient condition for it to be Hausdorff Lipschitz. If the test fails, the exponent $1/2$ is exact. This statement uses the side limits, which may differ from the actual sets at the marks.

**Theorem 3 (polynomial paths).** Assume item 2 of Theorem 1. On the subdivision in §2, inspect the open cells where the distance of the centre to the polyhedron cut out by the budget equals the radius throughout. A continuous piecewise polynomial correction exists exactly when the forced projection is polynomial on every such cell. Compatible finite prescriptions may be kept. If all input polynomials have degree at most an integer $m\ge1$, degree $16m+5$ suffices whenever a piecewise polynomial correction exists. The linear order in $m$ is necessary even for fixed geometry and constant allowance. See §§6–7.

## 2. Taking the budget cut first

**Minima and finite branches.** Also write $W(t)=\min_{Q_t}c(t)^\top x$ and $\sigma=B-W$. Here $W$ refers to the optional linear restrictions only. We justify attainment and the use of independent columns.

For $Q_t$ append nonnegative slacks $f(t)-Hx$ with zero cost. In either standard form a nonnegative kernel direction of negative cost is impossible by feasibility and the lower bound on $P_t$. On a dependent positive support take a nonzero kernel vector on the support with nonpositive cost. If this orientation is nonnegative its cost is zero, so reverse it. There is now a negative coordinate. Move to the first zero without increasing cost. Repeating gives independent positive support.

On any such support a fixed linear left inverse of the column map supplies the only possible point there, subject to checking the equations and signs. Include the empty support. The finite lists give attainment for both minima, uniformly bounded optimal choices and a finite subdivision by signs of feasibility tests and cost differences. On each open cell one may take polynomial optimizers. In particular $V,W$ have degree at most $2m$ there. No fixed optimal basis, nonsingular full row system, unique optimizer or nondegenerate pivot is assumed.

For continuity of the values, take a side with optimizer $u(t)$ on one fixed branch, using lifted coordinates if needed, and let $u(t)\to k$. For any feasible endpoint competitor $p$, put
\[
 \lambda(t)=\min\bigl(\{1\}\cup\{u_i(t)/k_i:k_i>0\}\bigr).
\]
Then $\lambda\to1$ and $u(t)+\lambda(t)(p-k)$ is feasible at $t$. Comparing costs and taking limits proves optimality of $k$ for the actual endpoint data. Thus the values are continuous and (1) has closed graph. We have $\sigma\ge0$. Refine for its zeros, separating identically zero pieces.

Choose a constant $M$ strictly above $\max_T(\|z\|+R)$ and the norms of the chosen $Q_t$ optimizers, including the finitely many marks. Work with
\[
 C_t=Q_t\cap\{c(t)^\top x\le B(t),\ \|x\|_\infty\le M\},
 \qquad w(t)=\operatorname{proj}_{C_t}z(t),\qquad
 \Delta(t)=R(t)^2-\|w(t)-z(t)\|^2 .                                \tag{3}
\]
The box leaves $D_t$ unchanged. A point of $D_t$ witnesses $\Delta\ge0$, and $w(t)\in D_t$. The projection onto the budget polyhedron without the box also lies within the radius by the same witness. It lies strictly inside the box and hence gives the same point. For $y\in C_t$,
\[
 \langle w-z,y-w\rangle\ge0,\qquad
 \|y-z\|^2-\|w-z\|^2\ge\|y-w\|^2.                                 \tag{4}
\]
Differentiate the squared distance on the segment from $w$ to $y$ to obtain the first inequality. In particular $\Delta=0$ forces $D_t=\{w(t)\}$.

**Rational description on one cell.** For the vertices of $C_t$ enumerate systems of $n$ independent active rows, using both signs for equations, and check feasibility. Every vertex has active rows spanning the ambient space. Otherwise a short segment through it is feasible in both directions. The same argument, continued to the two ends of such a segment in the bounded polyhedron, increases active rank at both ends. Induction expresses every point as a convex combination of vertices. This includes lower-dimensional polytopes.

For the projection of a polynomial target onto $C_t$, at the nearest point take independent rows spanning the active rows, with equations $N x=g$. Both signs of every direction in $\ker N$ are locally feasible. Orthogonality therefore gives the candidate
\[
 a-N^\top(NN^\top)^{-1}(Na-g)                                    \tag{5}
\]
for target $a$, with $a$ itself for the empty system. Among feasible candidates take a closest one. The true projection occurs and is unique. The procedure applies also to the projection of an individual fixed anchor.

Subdivide at the roots of the nonzero polynomials in these finite tests for the vertices and for target $z$, including determinants, feasibility, comparisons of squared distances and zeros of $\Delta$. Discard singular systems and keep ties. On an open cell there are rational paths $v_1,\ldots,v_j$ with $C_t=\operatorname{conv}\{v_i(t)\}$, a rational $w$, and either $\Delta>0$ throughout or $\Delta\equiv0$. Bounded rational paths have removable real poles at the ends, so each extends analytically and is Lipschitz there. Use the subdivision points, including both ends of $T$, as the **marks** of Theorems 1–3. Further finite subdivision is harmless.

Write $h\ge0$ for time measured into an incident cell from a mark $\tau$, so $t=\tau\pm h$. In side calculations a subscript $0$ denotes the *side limit*. In particular
\[
 C_0=\operatorname{conv}\{v_i(0)\},\qquad
 D_0=C_0\cap\overline B(z_0,R_0),\qquad w_0=w(0).                    \tag{6}
\]
Here and below $D_\tau$ denotes the actual fibre when the distinction matters. Keeping convex weights fixed proves Hausdorff Lipschitz variation of $C_h$ on this closed side. Passing (4) to the limit using those weights gives $w_0=\operatorname{proj}_{C_0}z_0$. We have $D_0\subseteq D_\tau$. The limit of the ball intersections will indeed be $D_0$.

## 3. A linear approach rate at every reachable point

A limit from $D_h$ must lie in $D_0$ by (6). Conversely, fix $p\in D_0$ and put $v(h)=\operatorname{proj}_{C_h}p$. Keeping convex weights for $p$ gives $\|v(h)-p\|=O(h)$. Formula (5) makes $v$ rational on a sufficiently short open side, with limit $p$.

If $p=w_0$, use $w(h)$. Otherwise (4) at the limit gives
\[
 \Delta(0)\ge\|p-w_0\|^2>0 .
\]
Take $a>0$ with $\Delta(h)\ge a$ near zero. The possible excess of $\|v(h)-z(h)\|^2$ over $R(h)^2$ is bounded above by $Lh$ for some $L\ge0$. Choose a short length $\delta>0$ with $L\delta<a$. On $[0,\delta]$ put
\[
 y(h)=(1-h/\delta)v(h)+(h/\delta)w(h).                             \tag{7}
\]
This lies in $C_h$. By convexity the signed squared-distance excess is at most $(1-h/\delta)Lh-(h/\delta)a$, strictly negative for $h>0$. Thus $y(0)=p$, $y(\delta)=w(\delta)$ and $y$ is rational and Lipschitz. In both cases there is strict ball slack for $h>0$ whenever the cell has $\Delta>0$.

Consequently, at a mark the common set in (2) is precisely
\[
 D_\tau\ \cap\! \bigcap_{\text{incident sides}} C_0 .             \tag{8}
\]
For an interior time of an open cell the same proof on two shorter pieces uses $C_0=C_\tau$. In fact the $O(h)$ bound on the distance is uniform over $p$ in the side set $D_0$ at any fixed mark. If $\Delta(0)=0$ this set is a singleton. Otherwise use a common $a$, the uniform vertex bound for $\|v-p\|$, and boundedness for the squared-distance estimate. This proves the claimed Hausdorff limit in (6), since outer limits are contained in $D_0$ and the sets stay in a common compact box.

Choose compatible values at all marks, inserting any finitely many prescription times first. At each end of each cell use the construction on a length less than a third of the cell length. Take $w$ in between. All joins agree in the original coordinates. A finite continuous concatenation of Lipschitz pieces is Lipschitz by adding increments. Conversely a continuous correction supplies a common value in (8). This proves the equivalences of Theorem 1.

In particular, whenever a continuous correction exists, the largest attainable Hölder exponent among $0<\alpha\le1$ for unrestricted choice is one. Individual continuous corrections can be less regular. When all the sets in (8) are nonempty, the field $K_0$ is stable under repeating the approach test, since a punctured neighbourhood of a mark contains only ordinary times and each ordinary time has a neighbourhood without marks.

**Positive allowance.** If $\sigma(\tau)>0$, every $p\in D_\tau$ is in $K_0(\tau)$. Indeed the lifted construction with $\lambda$ in §2, using the optimizer of $Q_t$, approaches $p$ within $Q_t$ on each side. The positive part $e_h$ of its budget excess tends to zero by continuity. Mixing towards that optimizer with weight $e_h/(e_h+\sigma(t))$ corrects the budget and still tends to $p$, which is strictly inside the box. This puts $p$ in each $C_0$ in (8). In particular, with no $H$ rows and $s>0$ everywhere, pointwise feasibility suffices for Lipschitz selection, even with no distance margin.

**A switch.** A jump of $w$ need not obstruct selection. For $x=(u,1-u)\ge0$ on $[-1,1]$, cost $(t,0)$ and allowance $|t|/2$, take $z=(0,1)$ and $R=2$. The allowed intervals of $u$ are $[1/2,1]$ on the left, $[0,1/2]$ on the right and $[0,1]$ at zero. The nearest choices from $z$ jump, yet $u=1/2$ works throughout. The admissible intervals coincide with those in [D] §3 at \(a=1/2\) and in [H] §5. The redundant ball chosen here also makes the jump of the nearest-point rule explicit. It also shows why the next estimates use one-sided limits.

## 4. The exact effect of tangency on the whole set

Write $d_H$ for Hausdorff distance. On the closure of one open cell, always using (6) at the ends, the paths $v_i,w,z,R$ are Lipschitz. There is a simple repair for a transferred point $y\in C_k$ with positive excess $E=\|y-z_k\|^2-R_k^2$. Move from $y$ towards $w_k$ with weight $E/(E+\Delta_k)$. Convexity puts the result in $D_k$, and by (4) the displacement is at most
\[
 \frac{E}{E+\Delta_k}\|y-w_k\|\ \le
 \frac{E}{\sqrt{E+\Delta_k}}\ \le\ \sqrt E .                       \tag{9}
\]
For $E\le0$ keep $y$. From $x\in D_h$ transfer its convex weights in $C_h$ to $C_k$. This costs $O(|k-h|)$ and gives excess at most $O(|k-h|)$ by boundedness. Using (9) both ways proves the $1/2$ estimate. On a closed subinterval with $\Delta$ bounded away from zero it gives a Lipschitz estimate. Where $\Delta$ is identically zero the sets are singletons on the projection path.

### 4.1. An expansion at contact

Consider an end with $\Delta(0)=0$. Put
\[
 p=w_0,\quad n_0=p-z_0,\quad a=\Delta'(0+)\ge0,\quad
 \mathcal K=T_{C_0}(p)\cap n_0^\perp,\quad
 U=\{u\in\mathcal K:\|u\|\le\sqrt a\}.                              \tag{10}
\]
The tangent cone is the cone generated by $v_i(0)-p$. Indeed a nonnegative sum of those vectors gives a feasible short ray by convexity, and each direction to a point of $C_0$ is such a sum. Equivalently the cone is given by the homogeneous active constraints in a finite inequality description of the polytope. Such a description follows by eliminating its convex weights one at a time, pairing all lower bounds with all upper bounds. It is closed. The normal $n_0$ has nonnegative inner product with every generator by (4). The finite test for $\mathcal K\ne\{0\}$ is that some $v_i(0)\ne p$ has zero inner product with $n_0$ after subtracting $p$.

**Expansion.** As $h\downarrow0$,
\[
 d_H\bigl(D_h,\ p+\sqrt h\,U\bigr)=O(h).                            \tag{11}
\]
This includes $a=0$, a zero limiting radius and lower-dimensional $C_0$.

**Outer bound.** For $x\in D_h$ let $n_h=w_h-z_h$. We have
\[
 0\le 2\langle n_h,x-w_h\rangle,\qquad
 \|x-w_h\|^2+2\langle n_h,x-w_h\rangle\le\Delta_h=ah+O(h^2).
                                                                    \tag{12}
\]
If $a=0$, (11) follows at once since $w_h=p+O(h)$ is feasible. Otherwise take $x'\in C_0$ at distance $O(h)$ from $x$ by keeping weights. Then $\langle n_0,x'-p\rangle=O(h)$ by (12). In the convex representation of $x'-p$ by the generators, drop those with strictly positive normal product. Their total weight is $O(h)$ by finiteness, with nothing to drop if all products are zero. This leaves a vector in $\mathcal K$ differing from $x-p$ by $O(h)$, of norm at most $\sqrt{ah}+O(h)$. Radial truncation to $\sqrt h\, U$ costs another $O(h)$, uniformly in $x$.

**Inner bound.** Suppose $a>0$. Choose one $\epsilon>0$ such that $p+\epsilon u\in C_0$ for all $u\in U$. The active rows permit these directions and the finitely many inactive rows have positive slack at $p$ while $U$ is bounded. Lift these points by the same weights to $q_h\in C_h$, so $q_h-w_h=\epsilon u+O(h)$ uniformly. Use
\[
 x_h=w_h+\frac{\beta\sqrt h}{\epsilon}(q_h-w_h),\qquad 0\le\beta\le1 .
\]
This is a convex combination for small $h$. Orthogonality in (10) gives $\langle n_h,q_h-w_h\rangle=O(h)$. The left side of the second inequality in (12) for $x_h$ is at most $\beta^2ah+C h^{3/2}$ with $C$ independent of $u,\beta$. Choose $\beta=1-K\sqrt h$ with $2Ka>C$, then decrease the side length. The expression is at most $\Delta_h$ and $x_h=p+\sqrt h\,u+O(h)$. This proves (11).

### 4.2. Why a linear bound at the end suffices here

If $U\ne\{0\}$, a ray in the cone attains norm $\sqrt a$ in $U$. Since $D_0=\{p\}$, (11) gives
\[
 d_H(D_h,D_0)=\sqrt{ah}+O(h).
                                                                    \tag{13}
\]
This rules out every exponent above $1/2$. If $U=\{0\}$ we need a bound for *two* times. A bound on distance to a single endpoint alone would leave a gap.

**Two-time lemma.** In the rational description of §2, if
\[
 r_h=\max_{x\in D_h}\|x-w_h\|=O(h)
                                                                    \tag{14}
\]
near an end and $D_0=\{w_0\}$, then $D_h$ is Hausdorff Lipschitz there. The proof also applies with extra fixed linear rows whose right-hand sides are polynomial in $h$.

For $h,k>0$ comparable, $1/2\le k/h\le2$, write $d=|k-h|$. The nonnegative functions
\[
 g_i(h)=\langle n_h,v_i(h)-w_h\rangle
\]
and $\Delta_h$ are rational and analytic up to zero. Each such function $G$ either vanishes identically near zero or equals $h^\ell u(h)$ with $u(0)>0$ analytic. On a sufficiently short side,
\[
 |G(k)-G(h)|\le C G(h)d/h .                                         \tag{15}
\]
Indeed the derivative between the two times is bounded by a constant times $h^{\ell-1}$, and the functions form a finite list.

Fix $x\in D_h$. If $d\ge r_h$, use $w_k$ directly at cost $O(d)$. Otherwise $d<r_h\le\sqrt{\Delta_h}$. Write $x=\sum_i\lambda_i v_i(h)$ and $y=\sum_i\lambda_i v_i(k)$ with the same convex weights. Then $\|x-y\|=O(d)$ and $\|y-w_k\|=O(r_h)$. By (4) and ball feasibility, $\sum_i\lambda_i g_i(h)\le\Delta_h/2$. The change in the squared norm of the displacement from the projection is $O(r_h d)$. Apply (15) to the normal products and to $\Delta$. This bounds the signed excess at $k$ by
\[
 E=\|y-w_k\|^2+2\sum_i\lambda_i g_i(k)-\Delta_k
       \le C\bigl(r_h d+\Delta_h d/h\bigr).
\]
If repair is needed, (15) with the times exchanged gives $\Delta_k\ge c_*\Delta_h$ for a constant $c_*>0$. The first expression in (9) now bounds the displacement by
\[
 C'\bigl(r_h^2/\Delta_h+r_h/h\bigr)d=O(d).
\]
Use the same argument in reverse. For noncomparable times, including zero, $\max(h,k)\le2d$ and (14) plus the Lipschitz bound for $w$ suffice. This proves the lemma.

If $U=\{0\}$, (11) gives (14). Combining the lemma, (13) and the interior estimates proves Theorem 2. On the cell closed by its own side limits, the Lipschitz criterion is that **no contact end has both $a>0$ and $\mathcal K\ne\{0\}$**. We glue estimates by summing along the interval. For the actual field on all of $T$, agreement of each side limit with its actual endpoint set is additionally necessary for continuity in Hausdorff distance. With agreement, the stated estimates glue over the finite subdivision.

**A dimension check.** If $\dim\ker A\le1$ and $Az(t)=b(t)$, every contact end passes the Lipschitz test. At positive limiting radius $n_0$ is a nonzero vector in $\ker A$, where the tangent directions also lie. At zero radius $0\le\Delta_h\le R(h)^2=O(h^2)$. Section 7 realizes the square root already for a two-dimensional kernel with feasible centre.

## 5. Extending Lipschitz data on a closed set of times

Suppose item 2 of Theorem 1 holds and a Lipschitz prescription on a closed set $S\subset T$ takes values in $K_0$. Add the finitely many marks, using chosen compatible values where needed. This preserves a finite Lipschitz constant since every added time outside the original closed set is a positive distance from it when it is nonempty.

At an end with assigned value $p$ impose a tube on the **polyhedral** part,
\[
 C'_h=C_h\cap\{\|x-p\|_\infty\le Lh\},\qquad
 D'_h=C'_h\cap\overline B(z_h,R_h).
                                                                    \tag{16}
\]
Use $C'_0=D'_0=\{p\}$. For large finite $L$ and small positive $h$, §3 supplies a point of $D'_h$, and the given Lipschitz bound puts every prescribed point there in $D'_h$. Formula (16) uses only fixed extra rows with affine right-hand sides before the ball cut. After shortening the side, §2 applies with one rational list and projection. Their limits are $p$. The diameter of $D'_h$ is at most $2\sqrt n\, Lh$, so (14) holds for its own projection. By the two-time lemma this tube of admissible points is Hausdorff Lipschitz even when the unrestricted $D_h$ has the square-root behaviour (13).

Use disjoint short end intervals on each cell and the original field between them. The latter is Hausdorff Lipschitz on this compact middle piece by §4. At the two joins add values from the tube if unassigned. If already assigned, the given values belong to the tube. There are only finitely many new times. We now have finitely many closed pieces, each with a Hausdorff Lipschitz compact convex field, a Lipschitz prescription in it on a closed subset and assigned ends.

Here is a direct filling argument. On any gap $(a,b)$ of the closed prescription in one piece, write $C$ for a Hausdorff Lipschitz constant of its field and $K$ for the prescription constant. From the assigned point at $a$, follow increasingly fine uniform grids on $[a,b]$, always choosing a nearest point of the next fibre. Each step is bounded by $C$ times the step length. The linear interpolants have Lipschitz constant $C$ and are uniformly bounded, so a subsequence converges uniformly by compactness for equicontinuous paths. At each time their distances from the required fibre are at most twice $C$ times the mesh, by comparison with a neighbouring grid point. The limit is a selection $l$ with the given left value.

Construct $r$ from $b$ in reverse. Put
\[
 x(t)=(1-\lambda(t))l(t)+\lambda(t)r(t),\qquad
 \lambda(t)=\frac{t-a}{b-a}.
\]
Convexity gives feasibility and both end values are respected. Since $\|l(t)-r(t)\|\le(K+2C)(b-a)$, the Lipschitz constant is at most $K+3C$ on every gap. For times in different gaps compare via the first and last assigned times between them. This gives a common bound even with infinitely many gaps. Joining the finitely many pieces completes Theorem 1. Necessity follows by restriction and (2).

## 6. Exactly when polynomial pieces suffice

We prove Theorem 3. If $\Delta\equiv0$ on an open cell, (4) forces $w$ there. Agreement with a polynomial on any open subinterval makes that rational formula polynomial on the cell by an identity of polynomials. Thus the condition in Theorem 3 is necessary. It can be checked by polynomial division.

**Degree accounting for projections.** The only moving normal in (3) is $c(t)$. For either target $z(t)$ or a fixed $p$, take an independent set spanning the active fixed rows, and let $a(t)$ be the projection of the target onto their affine flat. It is polynomial of degree at most $m$. If the budget supplies a further independent active row, write $N(t)$ for the projection of $c(t)$ onto the kernel of those fixed rows. In this case the projection in (5) is
\[
 a(t)+\frac{B(t)-c(t)^\top a(t)}{\|N(t)\|^2}N(t).
                                                                    \tag{17}
\]
If it supplies no further row use $a(t)$. This follows by taking the nearest point in the fixed-row flat to the additional hyperplane within that flat. On a piece with the chosen rows, numerator degrees are at most $3m$ with a common denominator of degree at most $2m$. All removable factors at an end can be cancelled. We may refine for active rows by the same finite sign tests. In particular a polynomial forced on a contact cell has degree at most $3m$.

**Local construction on a cell with $\Delta>0$.** Choose values at all marks as in §3. Work in the inward coordinate $h$ at an end, with its selected $p$. Start with the arc $y$ in §3, using $w$ if appropriate. For an ordinary interior time use $p=w$ at that time and the local projection arc on each side. The arc belongs to $C_h$ and has strictly positive squared ball slack for $h>0$ small. By (7) and (17) its coordinates have a common denominator of degree at most $4m$ and numerators of degree at most $5m+1$. The denominator can be taken nonzero at $h=0$. In particular
\[
 R_h^2-\|y(h)-z_h\|^2
\]
has a nonzero numerator of degree at most $10m+2$. Its order of vanishing is at most that number, allowing order zero.

If $\sigma>0$ on the cell, take a polynomial $Q_t$ optimizer $u$ from §2 and replace $y$ locally by
\[
 \widetilde y=(1-h^{10m+3})y+h^{10m+3}u .
                                                                    \tag{18}
\]
Use a short side of length less than one. The perturbation changes squared ball slack by $O(h^{10m+3})$, preserving its positive leading term. The budget is now strict for positive $h$, since the optimizer has budget slack $\sigma>0$. If $\sigma\equiv0$, keep $\widetilde y=y$. In either case the denominator degree is at most $4m$ and the numerator degrees at most $15m+4$.

Take the Taylor polynomial of $\widetilde y$ through degree $16m+4$ in $h$. Its error is $O(h^{16m+5})$. All fixed-row equalities are preserved exactly because their right-hand sides have degree at most $m$. This includes any fixed-row inequality that is identically active along the local arc. Each other fixed-row slack has nonzero numerator of degree at most $15m+4$, and in the strict budget case the budget slack has nonzero numerator of degree at most $16m+4$. They keep their positive leading terms on a sufficiently short positive side. The squared ball slack does too, by its order estimate before (18).

For $\sigma\equiv0$ one must take care with the moving budget row. On a short open side the fixed rows active at $\widetilde y$ are constant as a list by rationality. Every direction annihilated by these rows, including the equality rows, permits both signs of a small step at $\widetilde y$ in the linear geometry with the box. Since $\widetilde y$ minimizes cost on $Q_t$, the cost annihilates every such direction **at that time**. The Taylor point and $\widetilde y$ agree on the active equations, so their costs agree exactly. This argument avoids truncating a moving equality as if its normal were constant.

We have a polynomial selection on a short closed side with the required initial value. At an interior time combine its two sides at the chosen projection. At the ends use the prescribed marks. All joins at these centres have the specified values by construction.

**Finite gluing.** On the closed cell these local selections give a relatively open cover with each selection valid on its own neighbourhood. Take interior neighbourhoods avoiding both ends and end neighbourhoods avoiding the opposite end. Use a finite subcover and a fine enough mesh that each mesh node and its adjacent mesh intervals lie in one member of the cover. Such a mesh exists by the Lebesgue number property.

Assign that member's path to the node. On each mesh interval blend the two assigned paths with the linear interpolation weights of its ends. Convexity at the *same time* preserves every constraint. The paths match at mesh nodes and respect the original end values. Splitting at each local polynomial join gives degree at most $16m+5$. On the cells of identically zero $\Delta$ use the forced polynomial. This proves sufficiency and the degree bound, with no bound asserted on the number of pieces.

## 7. Examples with one simplex, a fixed centre and a constant radius

For the three principal examples we use the same standard-form feasible set and Euclidean ball,
\[
 \mathbf1^\top x=12,\quad x\ge0\quad(x\in\mathbb R^4),\qquad
 z=(2,2,2,6),\qquad R=1 .
\]
The ball stays in the strictly positive orthant. The centre satisfies the equation. Let
\[
 e=(-5,1,1,3)/6,\qquad f_*=(-1,-1,5,-3)/6,\qquad
 c^0=(0,6,6,8)=6e+5\mathbf1 .
\]
The two vectors $e,f_*$ are orthonormal and have coordinate sum zero. In the examples on this simplex the first cost component is zero and all the rest are strictly positive. The full LP has the same unique nondegenerate optimum $(12,0,0,0)$ with strictly positive nonbasic reduced costs throughout. Thus $V=0$.

### 7.1. A sharp square root together with a constant selection

For $0\le t\le1/24$ take $c(t)=(1-t)c^0$ and $s=66$. Put
\[
 p=z-e,\qquad \lambda=\frac{11t}{1-t},\qquad
 w=p+\lambda e,\qquad \Delta=2\lambda-\lambda^2 .
\]
Indeed $(c^0)^\top p=66$ and the budget on the affine hull is $\nu=\langle e,x-p\rangle\le\lambda$. Here $0\le\lambda\le11/23<1$. Projecting the centre onto this halfspace in the hull gives $w$, which is positive and in the ball. For every $x\in D_t$ the ball gives $\|x-p\|^2\le2\nu\le2\lambda$. The two points
\[
 x_\pm=w\pm\sqrt\Delta\, f_*
\]
meet both bounds with equality. Thus
\[
 D_0=\{p\},\qquad d_H(D_t,D_0)=\sqrt{2\lambda}
     =\sqrt{\frac{22t}{1-t}},\qquad
 \operatorname{diam}D_t=2\sqrt\Delta .                              \tag{19}
\]
The diameter upper bound follows from (4). This agrees with $a=22$ in (10). Yet $p$ is a **constant correction**. At any single time $t>0$, requiring the value $x_+(t)$ forces a Lipschitz constant at least $\sqrt{2\lambda}/t$. Each such finite prescription is possible, with no common constant as the time tends to zero.

A particular nearest-point rule can also exhibit the square root. The projection of the fixed target $z+f_*$ onto $D_t$ is $x_+(t)$. In the decomposition $x=p+\nu e+u$ with $u\perp e$, the ball gives $\nu\ge0$ and $\|u\|^2\le 2\nu-\nu^2$. The budget gives $\nu\le\lambda<1$, so $\|u\|\le\sqrt\Delta$. Hence the squared distance to the target is at least $(1-\lambda)^2+(1-\sqrt\Delta)^2$, attained at $x_+$. The centre used in (3) is $z$.

One may additionally impose the fixed equation $x_4=3x_2$. It preserves the centre, the full optimum, $p,w,x_\pm$ and both sides of (19), since it holds also for the directions $e,f_*$. The kernel now has dimension two. The optimum in this smaller affine hull is degenerate in the two-row standard form. Together with §4.2 this locates the dimension boundary for the square root under the feasible-centre condition.

**Two boundary checks.** Using the cost $(1-t^2)c^0$ on $[0,1/4]$ in the original simplex gives $\lambda=11t^2/(1-t^2)\le11/15<1$, so the same calculation applies. It keeps the nonzero critical directions but gives $a=0$ and distance $\sqrt{22}\,t/\sqrt{1-t^2}$ from the initial singleton. For a separate two-variable check, take $4x_1+3x_2=36$, $x\ge0$, $z=(3,8)$, $R=5$, $c=(0,(1-t)/4)$ and $s=1$ on $[0,1/4]$. In coordinates $x=(3(3-y),4y)$ the ball and budget give exactly $1\le y\le1/(1-t)$. The projection has the upper value of $y$, so
\[
 \Delta=25-25\bigl(2-1/(1-t)\bigr)^2
       =25t(2-3t)/(1-t)^2,\qquad d_H(D_t,D_0)=5t/(1-t).
\]
Here $a=50$ but the critical cone is zero. Each condition in the square-root test matters.

### 7.2. An interval of forced rational values

For $0\le t\le1/4$ put
\[
\begin{aligned}
 n(t)&=6\bigl((1-t^2)e+2t f_*\bigr),\\
 U(t)&=\frac{n(t)}{6(1+t^2)},\\
 c_0(t)&=n(t)-n_1(t)\mathbf1
       =(0,6(1-t^2),6(1-t^2)+12t,8(1-t^2)-4t),\\
 p_*(t)&=z-U(t),\\
 g(t)&=c_0(t)^\top z-\|n(t)\|=66-78t^2 .
\end{aligned}                                                       \tag{20}
\]
Here $n_1$ is the first coordinate. We have $\|U\|=1$ and $c_0^\top z=72(1-t^2)$. On the simplex cut by the ball the minimum of $c_0^\top x$ is $g(t)$, attained only at $p_*(t)$, by equality in the Euclidean inner product bound. This is the minimum **after** the distance cut. With $c=c_0$ and $s=g$ the full value remains zero and the unique correction is $p_*$. It is Lipschitz but cannot agree with a polynomial on any nontrivial interval, since $\langle e,z-p_*\rangle=(1-t^2)/(1+t^2)$. All input data are polynomial with rational coefficients.

### 7.3. An isolated contact with exact minimum polynomial degree

Retain (20), now with the **constant** allowance $s=66$. For each odd integer $N\ge1$ put
\[
 q=\frac{13}{11}t^2,\qquad
 F_N=\sum_{j=0}^{N-1} q^j,\qquad
 c_N=F_N c_0 .
\]
The cost has degree $2N$. The minimum on the ball cut is $F_Ng=66(1-q^N)$. Thus the minimum over the ball cut equals the budget only at zero. For $t>0$ the point $p_*$ has strict budget slack and can be moved slightly towards $z$ to have both bounds strict.

**Lower bound.** Every admissible point obeys
\[
 0\le c_0(t)^\top x-g(t)\le 66 q^N/F_N .                            \tag{21}
\]
On the first polynomial piece of a correction, of degree $k$, the middle polynomial has degree at most $k+2$ and vanishes to order at least $2N$ unless identically zero. Identity would force $x=p_*$ on an interval, which is impossible for a polynomial by §7.2. Hence $k\ge2N-2$, regardless of how the rest of the interval is subdivided.

**Attainment.** Identify the real plane with orthonormal basis $e,f_*$ with the complex plane, writing $\Phi(a+ib)=ae+b f_*$. Then $U=\Phi(u)$ with $u=(1+it)/(1-it)$. Set
\[
 k=2N-2,\qquad Y_k(t)=1+2\sum_{j=1}^{k}(it)^j,\qquad
 x(t)=z-\Phi(Y_k(t)).
\]
Since $k$ is a multiple of four, $u-Y_k=2i t^{k+1}/(1-it)$ and
$\operatorname{Re}(\overline u(u-Y_k))=2t^{k+2}/(1+t^2)$. It follows that
\[
\begin{aligned}
 (1+t^2)(1-|Y_k|^2)&=4(t^{k+2}-t^{2k+2})\ge0,\\
 c_0^\top x-g&=12t^{k+2}=12t^{2N}.
\end{aligned}                                                       \tag{22}
\]
The sum equation holds, and the ball guarantees positivity. On this interval $q\le13/176$, so $12F_N\le12\cdot176/163<13$ while $66(13/11)^N\ge78$. Thus $c_N^\top x\le66$ even at zero, with equality there. For $N=1$ the path is constant. For odd $N\ge3$ it has degree exactly $2N-2$. A single polynomial on the full interval attains the lower bound. The unbounded degree requirement concerns exact polynomial representation. The best selection exponent remains one.

## 8. Checks, comparisons and limits

**Alternative calculations and exact arithmetic.** These self-checks supplement the proofs above. Independent written checks of the mathematics and the full English text are complete.

- For (19), solve the two active equations by the Gram matrix of $\mathbf1,c^0$ at $0,1/24$ and at $t=2/(11j^2+13)$, $2\le j\le65$ integers. All 66 feet equal $w$. At $1/24$, $\Delta=385/529$. At the 64 times indexed by $j$, $\lambda=2/(1+j^2)$ and $l=\sqrt\Delta=2j/(1+j^2)$. For both signs $\xi=\pm1$ the 128 tips $x_\xi$ satisfy the two equations, the additional equation $x_4=3x_2$, the ball equality and $\|x_\xi-p\|^2=2\lambda$. A second projection check uses the outward normals directly,
\[
 z+\xi f_*-x_\xi=\frac{1-\lambda}{l}e+
                         (1/l-1)(x_\xi-z).
\]
Both coefficients are nonnegative. For the boundary checks in §7.1 we also checked the motion of the foot in the first example and the squared distances in the second at $t=j/128$, $0\le j\le32$, using the Gram matrix for the substitution $t\mapsto t^2$ and the line parametrization for the two-variable example.
- For (20)–(22), expand in the four original coordinates. The identity $\|n(t)\|^2=36(1+t^2)^2$, the sum equation and the value $g$ were checked coefficient by coefficient after clearing denominators. For $N=1,3,\ldots,15$ compute the coefficients of $U$ recursively from $(1+t^2)U=n/6$, subtracting the coefficient two places earlier and taking missing coefficients as zero. Truncate after $2N-2$. The sum, both identities (22), $F_Ng=66(1-q^N)$ and the cost and path degrees agreed as polynomial identities in all eight cases. Direct checks of positivity, the ball and the budget also passed at $t=j/128$, $0\le j\le32$, for all eight $N$ (264 pairs). The odd parity is used in the attainment formula. No classification for even $N$ is needed here.

**Relation to the earlier notes.** The statements in this note use a single ordinary objective budget and a single Euclidean ball.

- [D] §§1–3 give a qualitative transfer and a finite reachability test with a Euclidean ball. Section 3 here gives a linear rate and a rational path through every compatible finite prescription. The fixed rows in [P] §3 and [H] §§1–4 permit vertex arguments for a polyhedral ball. Here vertices describe only the part before the ball. Equations (11) and (15) supply the missing control of a curved intersection, including in the tube used to extend a closed prescription. The power examples in [H] §6 allow nonpolynomial data.
- [S] §§1–4 concern stabilization with possibly accumulating changes. In the present setting there are finitely many marks. [K] §§2–4 and [I] §§1, 4–5 concern joining pieces and the additional restrictions imposed by a fixed interpolation grid. We permit further finite subdivision. The obstruction in (21) already applies on the first piece of any such subdivision.
- The moving budget row here is present before projection. Estimates for a particular nearest-point rule and for arbitrary reachable anchors have different quantifiers. The last example of [R] involves a prescribed endpoint and a nonpolynomial allowance. The existence statement here is for free choice as well as compatible finite prescriptions.
- The support-labelled test of [D] §§4–5 and the six-variable obstruction of [U] §§1–2 use a union of feasible sets. In (7), (9) and §5, convexity of the single budget cut is essential to the argument. We draw no inference for a union of supports, several simultaneous curved cuts, a fixed number of joins or arbitrary nonpolynomial inputs.

### Companion editions compared

- [H] [*Sharp Hölder exponents for continuous LP corrections*](03-sharp-holder-exponents-for-continuous-lp-corrections.md). SHA-256 ffb27832badae566b0b8ab0a01758cef0fd9131c677a08889c294a8f7b53acf5
- [D] [*When do pointwise LP corrections admit a continuous choice?*](03-continuous-lp-corrections-under-distance-budgets.md) SHA-256 e0ce969be031276e48f3609d63ea57c5f48841066be4b1efc1f54df064727d6b
- [P] [*Continuous LP corrections in polyhedral balls*](03-continuous-lp-corrections-in-polyhedral-balls.md). SHA-256 833c3f6f97bdb8db53e0eb81ba551a73ae27dd41d472301e9dfde11ae4c184dd
- [S] [*Continuous LP corrections at accumulating switches*](03-continuous-lp-corrections-at-accumulating-switches.md). SHA-256 2889a6e8bdea788fc4b921e29b071da215c890e312ac016c6d64e8ed4c04aa84
- [K] [*From one-sided limits to piecewise affine LP corrections*](03-one-sided-limits-and-piecewise-affine-lp-corrections.md). SHA-256 408ff7c644eeebf27f4c84f2f449a39a1e05809ab82feb8ac50041670038ee66
- [I] [*Irrational knot values for LP corrections with continuous rational data*](03-irrational-knot-values-with-continuous-rational-data.md). SHA-256 f0ff1ad12a360cb5340e00a90afa287cb3875936e88e39d8f100b384b93661c2
- [R] [*Budget recovery with a prescribed modulus of continuity*](03-budget-recovery-with-a-prescribed-modulus-of-continuity.md). SHA-256 2da2f4ac311e6b72b40a720cca9e256ab33e89866a694595e477bb2cd8573d8f
- [U] [*The cost of continuity in a six-variable correction problem*](03-six-variable-weighted-euclidean-continuous-correction-gap.md). SHA-256 b1d731e4264d565ff55ce9d24ad2c8d2293c3e09b1f3bfb5eba9b1f6da19c7c9
