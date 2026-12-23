# Sharp Hölder bounds for semialgebraic LP corrections in intersections of Euclidean balls

*Work in progress. The mathematical argument and the full English text have passed independent written checks. This note has not been peer reviewed or verified in Lean. External primary sources have not been checked. Priority is unconfirmed.* Written checks refer to the source manuscript. Links and version details refer to the prepared editions.

For a fixed standard-form LP, how much regularity can be lost when one imposes finitely many Euclidean distance bounds? With continuous semialgebraic data of scalar value degree at most $d$, the sharp guarantee for a continuously solvable problem depends on where the value in the budget is computed. Put $L_2=1$ for $d=1$ and $L_2=d(d-1)$ otherwise.

| Reference value for the budget | Largest guaranteed Hölder exponent |
|---|---|
| Minimum on the original LP, followed only by the balls | $1/L_2$ |
| Minimum after imposing all the balls | $1/\max(L_2,2d)$ |

Here kernel dimension means $\dim\ker A$ for the fixed matrix of the original equalities. Both bounds are attained with two balls in kernel dimension two. In dimension three there are sharp examples for which either ball alone allows a constant solution. No values are prescribed in these examples.

The denominator of an individual best exponent can exceed the reciprocal of the guarantee. With $d=5$ two balls give the exact best exponent $11/60$ under the first budget, even though $1/20$ is always guaranteed. We obtain a sharp three-index denominator bound in the range below $1/d$. A separate linear cut imposed after computing the LP value can change the guarantee itself to $1/L_3$, where $L_3$ is the largest least common multiple of three positive indices at most $d$.

## 1. Setting and results

Let $T$ be a compact real interval of positive length. Work in a fixed finite-dimensional Euclidean space $\mathbb R^n$ with $n\ge1$. Put
\[
 \begin{aligned}
 P_t&=\{x\ge0:Ax=b(t)\},&
 Q_t&=P_t\cap\{Hx\le f(t)\},\\
 F_t(x)&=\max_{1\le i\le m}\big(\|x-z_i(t)\|^2-R_i(t)^2\big),&
 G_t&=Q_t\cap\{F_t\le0\}.
 \end{aligned}                                                       \tag{1}
\]
The matrices are fixed and may have deficient rank. There are $m\ge1$ balls, all in the same Euclidean norm. Usually $H$ has no rows. Centres need not be feasible. Define
\[
 V_t=\min_{P_t}c(t)^\top x,\qquad U_t=\min_{Q_t}c(t)^\top x,\qquad
 W_t=\min_{G_t}c(t)^\top x,\qquad
 D_t=\{x\in G_t:c(t)^\top x\le\beta_t\}.                             \tag{2}
\]
Assume $G_t$ nonempty and the original LP feasible with finite infimum at every time. The minima exist as shown below. The original linear sets may be unbounded. All scalar inputs in $b,f,c,z_i,R_i,s$ are continuous and semialgebraic, with $R_i,s\ge0$. Our two ceilings are $\beta_t=V_t+s(t)$ and $\beta_t=W_t+s(t)$. In the first case also assume $W_t-V_t\le s(t)$ at **every** time. We also consider the linear variant $\beta_t=U_t+s(t)$, for which the pointwise hypothesis is $W_t-U_t\le s(t)$ everywhere. In all cases $D_t$ is pointwise nonempty. Continuous selection is a further condition.

**Degree convention.** On each of finitely many open pieces a scalar input $a$ satisfies a nonzero polynomial relation $P(t,a(t))=0$ with real coefficients and degree at most an integer \(d\ge1\) in the value variable. The same bounds below allow fixed affine combinations of continuous semialgebraic scalar generators with these degrees. In all the sharp examples the entries themselves satisfy the bound piece by piece. We count neither total degree nor the degree of an implicit system with auxiliary variables. Time degree is unrestricted. The derived values in (2) are not input scalars.

For a positive integer $j$ write
\[
 L_j=L_j(d)=\max_{1\le i_1,\ldots,i_j\le d}
                 \operatorname{lcm}(i_1,\ldots,i_j),\qquad
 \Lambda=\operatorname{lcm}(1,\ldots,d).
\]
Repetition is allowed. The largest two-index value is as stated above, since consecutive integers are coprime. The order of a nonzero one-sided Puiseux expansion in $h=|t-\tau|$ is its least exponent with nonzero coefficient. A reduced denominator always refers to a rational number in lowest terms.

A correction is a selection $x(t)\in D_t$. For exponent $0<\alpha\le1$ we require one finite constant in $\|x(t)-x(u)\|\le C|t-u|^\alpha$ for all pairs in $T$. No subdivision or number of joins is prescribed. Set
\[
 \begin{aligned}
 K_0(\tau)&=\{p\in D_\tau:\operatorname{dist}(p,D_t)\longrightarrow0\},\\
 K_\alpha(\tau)&=\{p\in D_\tau:\operatorname{dist}(p,D_t)
                                        =O(|t-\tau|^\alpha)\}.
 \end{aligned}                                                       \tag{3}
\]
Use every incident side as $t\to\tau$, with the same anchor $p$. The subscript zero denotes continuity.

**Theorem 1 (sharp guarantees).** In each row of the following table, $K_0=K_\alpha$ everywhere for the indicated $\alpha$. Whenever a continuous correction exists, an $\alpha$-Hölder one exists. Any finite set of values compatible with continuity can be retained. Each exponent is optimal as a guarantee for free selection.

| Ceiling | Linear constraints | $\alpha$ | Sharp examples |
|---|---|---|---|
| $V+s$ | $P=Q$ | $1/L_2$ | §6.1 |
| $W+s$ | $H$ optional | $1/\max(L_2,2d)$ | §§6.2–6.3 |
| $V+s$ | extra inequalities $Hx\le f$ allowed outside $V$ | $1/L_3$ | §7.2 |

The first row also holds with $U+s$ when $H$ is present. Thus putting the extra rows into the reference LP changes the comparison. The second row already attains its bound with $H$ absent. The first two rows are individually sharp with $m=2$ and $\dim\ker A=2$ and also with $m=2$ and $\dim\ker A=3$.

**Theorem 2 (attainment and denominators).** For free choice or finitely many prescribed values admitting a continuous selection, the best exponent in $(0,1]$ is attained. It belongs to the grid with step $1/\Lambda$ for $V+s$ and $1/(2\Lambda)$ for $W+s$. The following finer bounds hold for $V+s$.

1. If the best exponent is strictly below $1/d$, its reduced denominator is at most $L_3$. For every $d\ge5$ the full $L_3$ occurs in this range with two balls, $P=Q$, kernel dimension three and no prescriptions.
2. For $P=Q$, strictly below $1/(2d)$ the reduced denominator is at most $L_2$. This is attained for $d\ge4$.
3. Without a restriction on the exponent the denominator is at most $L_{2j+1}$ with $j=\min(\dim\ker A,m+1)$.

For $U+s$ the first two estimates apply with the linear constraints of $Q$ included in the reference LP, and the third follows with the same $j$. We do not claim sharpness of every bound for the entire spectrum.

**Closed prescriptions.** For either ceiling, an $\alpha$-Hölder prescription on any closed subset extends with that exponent exactly when every mark of §2 has nonempty $K_\alpha$ and the prescribed values belong to $K_\alpha$ at their times. The extension constant may increase. The corresponding statement for continuity uses $K_0$. On an infinite closed set the prescribed data can carry their own modulus. For example, use $x\ge0$ with no equalities, the ball $[0,1]$, zero cost and zero allowance. Prescribe $t^\sigma$ on all of $T=[0,1]$ for any $0<\sigma<1$. The finite spectrum assertion in Theorem 2 concerns free or finitely prescribed values.

For orientation, these are some reciprocals of the guaranteed exponents.

| $d$ | $V+s$, no extra rows | $W+s$ | $V+s$, extra rows allowed | $\Lambda$ |
|---:|---:|---:|---:|---:|
| 1 | 1 | 2 | 1 | 1 |
| 2 | 2 | 4 | 2 | 2 |
| 3 | 6 | 6 | 6 | 6 |
| 4 | 12 | 12 | 12 | 12 |
| 5 | 20 | 20 | 60 | 60 |
| 6 | 30 | 30 | 60 | 60 |
| 7 | 42 | 42 | 210 | 420 |

At $d=7$, for instance, the common Puiseux grid for $W$ allows steps of $1/840$, whereas $1/42$ is guaranteed for the path. The common grid justifies finite comparisons. The sharp lower bounds use two different geometric arguments, a transfer preserving the original excess in §3 and a comparison of normalized objectives on the same linear face in §4.

## 2. Finite reduction and regularity on an interval

We combine the semialgebraic linear setting of [H] with the finite-ball argument of [M]. A single additional square root suffices for the value $W$. We use one-sided notation at $\tau$, writing $h=|t-\tau|$ and sometimes $c_h$ for $c(\tau\pm h)$, with the sign fixed on the side under study.

### 2.1. Expansion grids and finite lists

As in [H] §3, subdivide so that each scalar generator follows one simple analytic branch of an irreducible polynomial on an open piece. Factors independent of the value variable, degree drops, discriminants and intersections of distinct factors give only finitely many additional marks. At an end, on one side, the generator is analytic in $h^{1/e}$ for some $1\le e\le d$. Indeed in a sufficiently small punctured complex disc around the end the simple sheets continue and a loop permutes them. The chosen cycle has length $e\le d$. Substitution $h=u^e$ makes this sheet single-valued there. The root bound $1+\max_{j<k}|a_j/a_k|$ for $\sum_{j=0}^k a_j y^j$ gives at most a pole at zero. Boundedness along the positive real ray removes that pole. This also covers rational functions with removable singularities. In particular all input changes are $O(\eta)$, where
\[
                             \eta=h^{1/d}.                           \tag{4}
\]

Finite sums and products, together with divisions by nonzero germs, are meromorphic in $h^{1/\Lambda}$. Bounded quotients extend. Their signs are eventually constant, including the case of an identically zero germ. Finite sign subdivisions for the algebraic expressions below follow by analyticity in the interiors and these expansions at the ends, splitting also at poles and zeros of radicands.

We will use a more selective count. In a sum of products of at most $a$ scalar generators, any surviving power comes from a product on the grid of the least common multiple of at most $a$ indices. This is a **union** of grids. Constants use index one. Cancellation cannot add a power. A quotient with numerator and denominator of this type, with respective counts $a,b$, has initial order of reduced denominator at most $L_{a+b}$. Subtract the two initial orders after cancellation in each expression. Higher coefficients of the quotient need not satisfy the same bound. In particular, if a ratio of two linear combinations of generators tends to zero, that ratio is $O(h^{1/L_2})$. A zero numerator is allowed with the denominator nonzero.

For a fixed linear system in standard form, use the finite list of independent positive supports. At a feasible point with dependent positive support take a nonzero kernel direction on it, choosing the sign of nonpositive cost. If there is no negative component, finite infimum forces zero directional cost along this feasible ray, so reverse the direction. Move to the first zero. Repetition gives independent support without increasing cost. A fixed left inverse for those columns gives one candidate linear in the right-hand side. Include the empty support where applicable. Feasibility and cost comparisons complete the finite list. Apply this also to $Q$ by adding nonnegative slacks. This proves attainment of $V,U$ and allows bounded optimizer branches with one-sided errors $O(\eta)$. No basis is assumed to work at all times.

For continuity of either value, let $u_h$ be such an optimizer in standard form with limit $q$. For any feasible endpoint lift $p$, take
\[
 u_h+\lambda_h(p-q),\qquad
 \lambda_h=\min\big(\{1\}\cup\{u_{h,i}/q_i:q_i>0\}\big).
\]
The point is feasible by coordinate comparison and the kernel identity. Since $\lambda_h=1-O(\eta)$, the limiting cost of $u_h$ is at most the cost of $p$. The limit $q$ is feasible, proving continuity. The same argument transfers an arbitrary feasible endpoint point using a bounded feasible branch.

### 2.2. The balls, the reference value and the test LP

Take a common fixed box strictly containing every ball and all chosen bounded linear optimizers. Let $C_t$ be boxed $Q_t$ cut by the ceiling. On any nonempty compact convex linear part $C$, suppress time and put
\[
 F(x)=\|x\|^2+\max_i\ell_i(x),\qquad
 \ell_i(x)=-2z_i^\top x+\|z_i\|^2-R_i^2,\qquad
 w=\arg\min_C F,\qquad \Delta=-F(w).
\]
For any segment the convexity bound for $F$ has the subtraction $\lambda(1-\lambda)\|x-y\|^2$. It gives uniqueness of $w$ and $F(y)-F(w)\ge\|y-w\|^2$ by taking a short step from $w$. If $C$ meets all balls simultaneously, $\Delta\ge0$. A point $y\in C$ with $E=F(y)>0$ can be repaired by giving $w$ weight $E/(E+\Delta)$. This keeps all linear constraints and moves $y$ by at most
\[
          \frac{E}{E+\Delta}\|y-w\|\le\sqrt E .                    \tag{5}
\]
Keep $y$ if $E\le0$. Without the ceiling this proves continuity of $W$ by transferring each point of $G_\tau$ as above and then repairing an $O(\eta)$ excess. Compactness and the closed graph give the other value inequality.

To compute the constrained reference minimum, split boxed $Q_t$ according to which $\ell_i$ is largest. Each region is polyhedral. In region $i$ only its own ball is needed. Among the cost minimizers there select one nearest $z_i$, and take its flat of active linear rows. Write $a$ for the projection of $z_i$ onto that flat, $g$ for the projection of $c$ onto its direction space and $D=R_i^2-\|a-z_i\|^2$. On the full disk of the flat a better point would give a better short segment respecting inactive rows. For $g=0$ the tie break gives $a$ by the same argument. Consequently candidates and values have the form
\[
   a-\sqrt D\,g/\|g\|,\qquad c^\top a-\sqrt{D\|g\|^2}               \tag{6}
\]
when $g\ne0$, with $a,c^\top a$ when $g=0$. Enumerate independent row systems, require $D\ge0$, check every region inequality and take the smallest retained value. An empty set of active rows is allowed. Projections use only rational operations on the inputs, by inverting the row Gram matrix. Singular systems are discarded at the time in question. The Gram determinants can vanish at an end without invalidating the side formulas. Thus $W$ uses at most one square root on a chosen piece. A nonzero radicand is an integral power of $h^{1/\Lambda}$ times a positive analytic unit. Thus we can work with the common Puiseux indices
\[
       N=\Lambda\quad(V+s\text{ or }U+s),\qquad
       N=2\Lambda\quad(W+s).                                       \tag{7}
\]
The corresponding local variable is $h^{1/N}$. When $g\ne0$, the point in (6) can equally be written as $a-\sqrt{D\|g\|^2}\,g/\|g\|^2$, so the same index works for the optimizer. A zero radicand needs no refinement of the grid. In particular, multiple active balls do not introduce a tower of square roots.

The vertices of $C_t$ are obtained by independent active systems. For $w_t$ on $C_t$, split by the same affine comparisons and project the corresponding centre onto each active flat. Two signs of short kernel steps prove the projection rule. Keep feasible entries and minimize $F_t$. Thus the vertices, $w_t,\Delta_t$ are analytic on open pieces with analytic side extensions in the common variable. Include all data and list changes, the ends of $T$, and the divisions into $\Delta>0$ or $\Delta\equiv0$ among the marks. On compact subintervals inside an open piece $D_t$ is Hausdorff Lipschitz. In particular every $p\in D_\tau$ at an unmarked time belongs to $K_1(\tau)$. Transfer by convex weights on vertices of $C_t$ and use the first expression in (5) with a uniform positive margin, or use the singleton $w_t$ if $\Delta\equiv0$.

At a fixed proposed value $p\in D_\tau$ form
\[
 \begin{split}
 L_t(p)=\{x\in C_t:\ &\|p-z_i(t)\|^2-R_i(t)^2\\
             &+2(p-z_i(t))^\top(x-p)\le0\quad\text{for every }i\}.
 \end{split}
\]
Write $\rho(h)=\operatorname{dist}(p,D_t)$ in Euclidean norm, and let $\delta(h)$ be the maximum-norm distance from $p$ to $L_t(p)$. Then
\[
                     \delta\le\rho\le2\sqrt n\,\delta .             \tag{8}
\]
Indeed $D_t\subset L_t(p)$. A nearest point for $\delta$ has ball excess at most the square of its Euclidean displacement from $p$, by exact expansion. Apply (5) and add the displacements. This is the comparison in [M] §2.

The distance LP adds a scalar $a\ge0$ with $-a\mathbf1\le x-p\le a\mathbf1$ and minimizes $a$. Cap it at the box diameter in maximum norm. For fixed $p$ a minimizing vertex eventually has a single formula by finite sign comparison. Thus either $\delta=0$ identically near the end or it has an initial power in $\mathbb Z_{\ge0}/N$. We speak of the order of $\rho$ by (8), meaning two-sided comparability with that power of $h$. Use order $+\infty$ for identical zero. No assertion that the exact Euclidean distance is analytic on this grid is needed.

For an unassigned $p$ the local tests still amount to finite conditions. For each incident side require at least one eventually feasible vertex system whose distance component has the required order. This is equivalent to the rate bound on the minimum because an optimal system persists on a short side. Cramer's rule and the remaining feasibility tests, after clearing denominators with sign checks, involve polynomials in $p$ with analytic coefficients in $h^{1/N}$. In each such finite list the coefficient functions span a finite-dimensional space of analytic germs. There is a common finite Taylor order separating its nonzero germs from zero. Indeed the nested subspaces of germs with vanishing initial coefficients have intersection zero and are eventually constant by finite dimension. This bounds the possible determinant orders and the truncations needed for signs and rates. The continuity test asks for positive order or zero distance. The $\alpha$ test allows equality at order $\alpha$. Use the actual $D_\tau$ and one common anchor for both sides. The argument concerns finite tests over the given real data, without a claim about the computational cost of exact sign decisions.

### 2.3. From the side tests to a path

Suppose a common anchor has been chosen at each mark, passing the side tests. A passing vertex supplies $y_h\in L_t(p)$ with the desired approach rate. Repair by (5), choosing a largest affine term and a sign for the excess on a sufficiently short side. Bounded quotients have removable poles in $h^{1/N}$. Thus the repaired arc is analytic in that variable up to the end. Give $w_h$ weight $h/\epsilon$ to meet it at a small positive $\epsilon$, retaining the approach rate. Such an arc with error $O(h^\alpha)$ has derivative $O(h^{\alpha-1})$ in $h$ by its expansion. Integration gives the two-time Hölder bound including equality of exponents. Use disjoint short ends and $w$ between them. Finitely many pieces glue with a common Hölder constant. Insert prescribed times before applying this construction. For continuity alone, positive order on each side suffices, since there are only finitely many ends. The resulting paths for these finite prescriptions can be taken semialgebraic.

This proves necessity and sufficiency of the marked tests for free and finitely prescribed choices. Among the possible tuples of anchors the best attainable exponent is the maximum of the minima of one and the finitely many side orders. A continuous choice gives at least one tuple with all orders positive. After capping at one only a finite grid remains by (7)–(8), so a maximum exists without compactness of the faster anchor sets.

For completeness, we give the details needed to apply the closed-prescription argument of [M] §5 with the new indices. Add all marks to the closed set, choosing values in $K_\alpha$ at any missing marks. Adding finitely many points to a closed prescription in this way preserves some finite Hölder constant. On a short side at $p$ add the tube
\[
                   \|x-p\|_\infty\le L v,\qquad v=h^\alpha
\]
to $C_t$. For sufficiently large $L$ the tube cut by the balls is nonempty and contains all prescribed values on this side. Use its own $w,\Delta$. Lift the polyhedral part with an extra coordinate $y$ subject to $\ell_i(x)\le y\le Y$, with $Y$ strictly above all affine terms on the box. For $\nu=\max_i\ell_i(w)$ the lifted objective satisfies
\[
 \|x\|^2+y=-\Delta+\|x-w\|^2+g(x,y),\qquad
 g(x,y)=2w^\top(x-w)+y-\nu\ge0 .                                   \tag{9}
\]
The sign follows by taking a short step from the lifted minimizer $(w,\nu)$.

On any independent active system, lifted vertices and candidates for $w$ have entries of the form $A(h^{1/N})+vB(h^{1/N})$ with meromorphic coefficients. Only the right-hand sides of the tube depend separately on $v$. The comparisons, $\Delta$ and the values $g_j$ of $g$ on lifted vertices use finite sums of powers of $v$ times these meromorphic coefficients. Even for irrational $\alpha$, the convergent exponents in $v$ lie in a finite union of translates of $(1/(N\alpha))\mathbb Z$ with only finitely many negative exponents present. A nonzero expression has a first power $v^\gamma$ after cancellations and derivative $O(v^{\gamma-1})$. The lists therefore stabilize. The decision coordinates of the vertices and $w$ are Lipschitz in $v$ since they differ from $p$ by $O(v)$. For $G=\Delta,g_j$, if $1/2\le v'/v\le2$ and $d'=|v'-v|$, the leading powers give
\[
                  |G(v')-G(v)|\le C G(v)d'/v .
\]
Identical zeros are allowed.

Let $r_v$ denote the maximum distance to $w_v$ within the tube cut. Then $r_v=O(v)$ and $r_v^2\le\Delta_v$. If $d'\ge r_v$, transfer to $w_{v'}$. Otherwise, for comparable arguments, transfer a lowest lift of any feasible $x$ by keeping convex weights on lifted vertices. The new decision coordinate moves by $O(d')$. The weighted linear term at $v$ is bounded by $\Delta_v$ in (9). In (9) the change in squared distance is $O(r_v d')$ since $d'<r_v$. The changes in $\Delta$ and in the weighted sum of the $g_j$ are $O(\Delta_v d'/v)$. The new lifted objective, and hence the new excess, is at most $C(r_vd'+\Delta_v d'/v)$. The new decision point lies within $O(r_v)$ of $w_{v'}$. Since $\Delta_{v'}$ is comparable to $\Delta_v>0$, using the weight in (5) costs at most $C'(r_v^2/\Delta_v+r_v/v)d'=O(d')$. Reverse the roles of the times. For noncomparable times, including zero, use the tube and $\max(v,v')\le2d'$. This proves Hausdorff Lipschitz continuity in $v$ with limiting singleton $\{p\}$.

Use these tubes near the ends and the unmodified field on the middle of each piece. Assign compatible values at the finitely many joins, choosing from the tube where needed. On each remaining gap of the prescription, start from one assigned end and follow nearest points on successively finer grids uniform in the local parameter $v$ or in middle-piece time. Linear interpolation in that parameter has a common Lipschitz bound, and distance to the field tends uniformly to zero by the Hausdorff estimate. Compactness for equicontinuous paths gives a selection from that end. Repeat from the other end. Both paths are $\alpha$-Hölder in time with a common constant $C$ independent of the gap. Blend with linear weights in original time. On a gap of length $l$ their separation is at most $(K+2C)l^\alpha$ for a prescription constant $K$. The changing weight costs at most $(K+2C)|t-u|^\alpha$ since $|t-u|\le l$. Across gaps use the first and last assigned times between the two arguments. The three increments have a common Hölder bound by concavity. This proves sufficiency on arbitrary closed sets. For continuity alone interpolate across gaps and project on the open cells. The projections are continuous there by compactness, uniqueness and Hausdorff continuity. At a mark (3) makes the projection displacement tend to zero. Necessity follows by restriction.

## 3. The LP budget with all linear constraints in the reference value

Take $P=Q$ and $\beta=V+s$. The argument also works if every fixed linear inequality is included in the reference LP, with $\beta=U+s$. In that case replace the linear feasible sets and linear minima throughout this section by $Q$ and $U$, using slacks for the linear transfers and keeping the balls and norms in the original coordinates.

Fix a side at $\tau$ and an approachable $p\in D_\tau$. Write $P_0=P_\tau$, $P_h=P_{\tau\pm h}$, and use analogous local notation. Subscript zero here refers to actual data. Take a bounded optimal branch $q_h=q+O(\eta)$ of the linear problem. Its limit $q\in P_0$ can be outside the balls. For every $y\in P_0$, $q_h+\lambda(y-q)$ is feasible at small positive $h$ for $\lambda=1-O(\eta)$ chosen from the coordinate ratios of $q_h,q$. Hence $c_h^\top(y-q)\ge0$ and $q$ minimizes the moving cost on $P_0$ for all sufficiently small $h$.

### 3.1. A two-way transfer without a budget error

There is a number $\lambda=1-C\eta$ in $(0,1]$ on a short side with both of the following properties.

- For any bounded $y\in P_0$ with $c_h^\top(y-q)\le s_h$, the point $q_h+\lambda(y-q)$ is in $P_h$ with cost at most $V_h+s_h$. The change is $O(\eta)$ uniformly on bounded sets.
- For every $x\in P_h$ in the common box with cost at most $V_h+s_h$, there is a $y\in P_0$ at distance $O(\eta)$ with $c_h^\top(y-q)\le s_h$.

For the first property $\lambda q\le q_h$ suffices. For the second, take the vertices $v_j(h)$ of boxed $P_h$ on the side. These are fixed linear expressions in the moving right-hand sides and box constants, with $v_j(h)-v_j(0)=O(\eta)$ where $v_j(0)$ denotes the side limit. Finiteness and nonnegativity give $v_j(h)\ge\lambda v_j(0)$ for all $j$ after increasing $C$. There is no division at a zero limiting coordinate. Write $x=\sum_j a_j v_j(h)$ with convex weights, put $\bar y=\sum_j a_j v_j(0)$ and set
\[
                  y=q+\lambda(\bar y-q).
\]
Then $x-\lambda(\bar y-q)\in P_h$, since $x\ge\lambda\bar y$ and $A(\bar y-q)=0$. Comparison with the true optimum on $P_h$ gives
\[
       c_h^\top(y-q)=\lambda c_h^\top(\bar y-q)
                      \le c_h^\top x-V_h\le s_h .                    \tag{10}
\]
The distance estimate follows from the vertex limits. With extra inequalities included in the reference LP, lift to nonnegative slacks in this proof, using a larger fixed box for the bounded slacks. The comparison point in (10) need not meet the balls. This is precisely where the domain of the reference minimum matters.

### 3.2. When the motion is larger than the square-root scale

Use the fixed linearized cone
\[
 \mathcal T=\{v:Av=0,\ v_j\ge0\ \text{if }p_j=0,\
       (p-z_i(0))^\top v\le0\ \text{if }\|p-z_i(0)\|=R_i(0)\}.
\]
Include the homogeneous active linear inequalities at $p$ if the reference problem is $Q$. Put
\[
 \begin{aligned}
 \Gamma(h)&=c_h^\top(p-q),&
 J(h)&=\max_{v\in\mathcal T,\ \|v\|_\infty\le1}(-c_h^\top v),\\
 B(h)&=(\Gamma(h)-s_h)_+,&
 \delta_0(h)&=B(h)/J(h).
 \end{aligned}                                                       \tag{11}
\]
Use $0/0=0$ and positive over zero equal to $+\infty$. The subscript in $\delta_0$ indicates the fixed endpoint geometry. The normals of the active spheres are evaluated at the endpoint. We only use the linearized inequalities. We do not require the cone to consist of realizable tangent directions. We claim that
\[
       \frac{\rho(h)}{\sqrt\eta}\longrightarrow\infty
        \quad\Longrightarrow\quad
       0<\delta_0(h)\asymp\rho(h)\longrightarrow0 .                 \tag{12}
\]
Here $\asymp$ means bounds in both directions by fixed positive factors on the side.

Take a nearest $x_h\in D_h$ and use (10). At its transferred point $y_h$ every squared excess for the endpoint balls is at most $C\eta$, by boundedness and the input changes. For each active ball,
\[
      2(p-z_i(0))^\top(y_h-p)\le C\eta-\|y_h-p\|^2 .
\]
Under the premise of (12) the right side is negative eventually. Hence $y_h-p\in\mathcal T$ and the cost inequality gives
\[
                  \delta_0\le\|y_h-p\|_\infty\le\rho+O(\eta).
\]
In particular the ratio in (11) is finite and tends to zero. Conversely, whenever $\delta_0$ is small and finite, take a maximizing direction $v$ in (11) and use $p+\delta_0 v$. For zero numerator use $p$. The fixed linear constraints hold since the directions are bounded, active rows allow the step and the remaining finitely many slacks are positive at $p$. The cost above $c_h^\top q$ is at most $s_h$. The active ball excesses at the endpoint are at most $n\delta_0^2$ by tangency, and inactive balls remain strict. Transfer forward by §3.1. The moving ball excess is now at most $C(\eta+\delta_0^2)$. Repair by (5) within the linear budget, giving
\[
                        \rho\le C'(\sqrt\eta+\delta_0).             \tag{13}
\]
The box has room for the transferred points near $p$. Equations (12)–(13) also handle a zero maximizing value and a cone with no improving direction. Under the premise of (12) the numerator and denominator must both eventually be positive.

The denominator $J$ is eventually a single linear combination of costs by the fixed polytope of directions. The positive numerator is a linear combination of costs and allowance. Thus in (12) the reduced denominator of the order is at most $L_2$. By (8) a positive distance tending to zero has a definite order. Either it is $O(\sqrt\eta)$ or (12) applies. We obtain at least $1/\max(2d,L_2)$ in every degree. For $d\ge3$ this is $1/L_2$. For $d=1,2$ the grid (7) for the LP budget has $\Lambda=L_2$, giving the stronger $1/L_2$ directly. This proves the first guarantee and the second denominator assertion of Theorem 2.

## 4. The reference minimum after imposing the balls

We now allow the optional $H$ and use $\beta=W+s$. Write
\[
                  r=h^{1/L_2},\qquad R_*=r+\sqrt\eta .
\]
Our aim is to find a constrained optimizer on the side with a limiting point and error $O(R_*)$, then to retain the same order for any compatible anchor. Different sides may use different optimizers.

### 4.1. Comparing optimizers on one linear face

Choose a branch $x_h$ attaining $W_h$ by (6), and shrink the side to fix the list of **linear** constraints of $Q_h$ active at $x_h$. No moving comparisons between balls are included in this list. The branch has a limit $q$ by the common grid and boundedness. The affine flat of these active equations is a translate $a_h+L$ of a fixed subspace, with $a_h=a_0+O(\eta)$ by an independent row system. Write $g_h=\operatorname{proj}_L c_h$.

First suppose $g_h$ is nonzero on the short open side. Its normalized direction $e_h=g_h/\|g_h\|$ has a limit $e_0$ and
\[
                        \|e_h-e_0\|=O(r).                           \tag{14}
\]
Indeed the scalar components before normalization are linear combinations of cost generators. After the first nonzero vector coefficient, the gap to any subsequent exponent is at least $1/L_2$ by the two grids carrying those two powers. Factor out the initial power and normalize near a nonzero vector. This includes arbitrarily high orders of vanishing of the projected cost.

The vector $u_h=x_h-a_h$ minimizes $e_h^\top u$ on the intersection of $L$ with the translated balls. A strict improvement on this larger set would give a better short segment from $x_h$, since all other linear rows are strict there. We compare two positive times $h,k$ on the side. Put $D=\|u_h-u_k\|$ and $\xi=h^{1/d}+k^{1/d}$. In $L$ the squared excess of either point for the other time's balls is at most $C\xi$, since the translated centres and radii change by $O(\xi)$ and the points are bounded. Thus their midpoint $m_*$ has every squared excess at both times at most
\[
                            C\xi-D^2/4 .
\]
If $D^2\le8C\xi$, the required square-root bound already holds. Otherwise the midpoint has margin at least $D^2/8$ at both times. For a fixed sufficiently small $\epsilon>0$, both $m_*-\epsilon D^2 e_h$ and $m_*-\epsilon D^2 e_k$ meet the respective balls in $L$. This follows from the uniform Lipschitz bound on the squared excesses on a bounded neighbourhood. Optimality at the two times now gives
\[
  e_h^\top(u_k-u_h)\ge2\epsilon D^2,\qquad
  e_k^\top(u_h-u_k)\ge2\epsilon D^2 .
\]
Add to obtain $4\epsilon D\le\|e_h-e_k\|$ for $D>0$. Let $k$ tend to zero, using the bound by the sum of the two alternatives. With (14) and the translations this proves $\|x_h-q\|=O(R_*)$. The argument needs neither a positive inradius nor a lower bound on angles between active spheres.

If $g_h$ vanishes identically, the cost is constant on the active flat at each time. Keep its equations as additional linear rows, together with the original inequalities. Intersect with the common box. The resulting linear system has a feasible point at every small time and $q$ is feasible in its endpoint limit. Use the transfer from §2.1 for this fixed matrix, with zero auxiliary objective, to get a point at distance $O(\eta)$ from $q$. Its ball excess is $O(\eta)$. Repair by (5) inside this restricted polytope, which meets the balls since it contains $x_h$. The repaired point is still optimal by constancy of cost on the flat. Its distance from $q$ is $O(\sqrt\eta)$. This argument includes a zero-dimensional flat. After either case we have optimizers $q_h$ with
\[
                      q_h=q+O(R_*),\qquad q\in G_\tau .             \tag{15}
\]

### 4.2. Transferring the budget to any other anchor

For $p\in D_\tau$ different from $q$ put
\[
 \Gamma=c_h^\top(p-q),\qquad
 B_*=\begin{cases}(\Gamma-s_h)_+/\Gamma,&\Gamma>0,\\
                  0,&\Gamma\le0 .
     \end{cases}
\]
Then $p$ is approachable from this side if and only if $B_*\to0$. When $p=q$, (15) suffices with no test.

Indeed for any fixed $0<\lambda<1$, the combinations of $p,q$ with these positive weights lie strictly in every endpoint ball. Their squared margins are at least $\lambda(1-\lambda)\|p-q\|^2$. If $y_h\in D_h$ tends to $p$, then $y_h-\lambda(p-q)$ is in $G_h$ for small $h$. The equalities hold exactly. A row tight at both endpoints has unchanged left-hand side and every other linear inequality is strict in the limiting combination. Comparison with $W_h$ yields $\lambda\Gamma\le s_h$. Letting $\lambda$ approach one proves necessity. In fact $q_h+\lambda(p-q)$ belongs to $G_h$ for any fixed such $\lambda$ at small times by the same strict margins. Comparing its cost with $W_h$ shows $\Gamma\ge0$ eventually for this fixed $p$.

If $B_*\to0$, the two-index count gives $B_*=O(r)$. Take $\lambda_h=1-K R_*$ with a sufficiently large fixed $K$ and use
\[
                         y_h=q_h+\lambda_h(p-q).                   \tag{16}
\]
The ceiling holds because $1-\lambda_h\ge B_*$. To verify the linear constraints compare with $\lambda_h p+(1-\lambda_h)q$. Rows strict at $p$ stay strict. Rows tight at $p$ and strict at $q$ have margin a positive constant times $K R_*$ in that combination. The $O(R_*)$ change from (15) and the $O(\eta)$ data error are absorbed by increasing $K$. Rows tight at both are inherited exactly from $q_h$. Each ball has squared margin at least $\lambda_h(1-\lambda_h)\|p-q\|^2$ before these changes. Again the error is $O(R_*)$ with constant independent of $K$ while $\lambda_h\in[0,1]$. Increase $K$ once and shorten the side. This proves feasibility and distance $O(R_*)$ from $p$, establishing the second row of Theorem 1.

This proof treats the change of direction and the opening of the intersection additively. A square root applied to the directional error in (14) would give a weaker estimate.

## 5. Denominator bounds for linear reference budgets

Here $\beta=V+s$ or $U+s$. Extra fixed rows may be present. First we replace the moving tangent rows in (8) by fixed rows, controlling the error on the scale $\eta$. At the chosen side of $p$ put $n_i=p-z_i(0)$, $m_i=z_i(h)-z_i(0)$ and $a_i=R_i(h)-R_i(0)$. With $f_{ih}(x)=\|x-z_i(h)\|^2-R_i(h)^2$ one has
\[
 \begin{aligned}
 f_{ih}(x)&=T_i(x)+\|(x-p)-m_i\|^2-a_i^2,\\
 T_i(x)&= f_{i0}(p)+2 n_i^\top(x-p)-2n_i^\top m_i-2R_i(0)a_i .
 \end{aligned}                                                       \tag{17}
\]
Choose a fixed $K$ with $a_i^2\le K\eta^2$ for all $i$. Cut $C_h$ by $T_i(x)\le K\eta^2$ and let $\delta_f$ be the maximum-norm distance from $p$ to this outer polytope. It contains $D_h$. A nearest point has excess at most $C(\delta_f^2+\eta^2)$ by (17). Repair inside $C_h$ to get
\[
                    \delta_f\le\rho\le C'(\delta_f+\eta).           \tag{18}
\]
In particular if the order of $\rho$ is strictly below $1/d$, it equals the order of $\delta_f$. This includes degeneracy at a ball of radius zero. Keeping the $a_i^2$ error, or an upper bound on it, is important for the outer inclusion. At zero radius the linearized row may have zero normal. The inclusion and repair require no division by that normal.

In the distance LP for $\delta_f$, all rows have constant normals except possibly the budget. Their right-hand sides apart from the budget are affine in the generators and the single power $h^{2/d}$, whose index is at most $d$. On the side the budget uses a fixed linear optimizer formula, so its right-hand side is a sum of products of at most two generators. A nonsingular active system has determinant linear in the cost entries if the budget row occurs, constant otherwise. Replacing the distance column by right-hand sides gives a sum of products of at most two generators. A term using the budget right-hand side cannot also use a cost coefficient from that row. Thus $\delta_f$, when positive, has initial order with denominator at most $L_3$. If $\rho\to0$, (18) gives $\rho=O(h^{1/L_3})$ since $L_3\ge d$. This proves the remaining lower bound of Theorem 1 and the below-$1/d$ estimate of Theorem 2.

For an estimate without the order restriction, return to the exact test (8). Include a row basis of $A$ in a nonsingular active system in $(x,a)$, where $a$ is the distance variable. The moving rows are at most $m$ tangent rows and a budget row. They have zero distance coefficient. Together with the basis of $A$ they must be independent on the decision columns. Hence at most $j=\min(\dim\ker A,m+1)$ of them occur. Their coefficients are affine in the generators and their right-hand sides use products of at most two. The other rows have constant normals and right-hand sides affine in the generators. Determinants use at most $j$ factors per term, the replaced determinants at most $j+1$. The latter count follows by considering the single row supplying the right-hand side. This gives $L_{2j+1}$ for the denominator, also when $j=0$. All side estimates pass to the best exponent by §2.3. They concern its first power only.

The two approximations serve different purposes. Equation (17) permits a linear row outside the LP used for the price. Equation (10) exploits the absence of such a row to gain the stronger exponent of §3.

## 6. Sharpness with two balls and no extra linear rows

In all examples the LP has fixed equality matrix and fixed right-hand side. A notation used several times is
\[
     \Phi_M(y)=(M_1+y_1,M_1-y_1,\ldots,M_k+y_k,M_k-y_k).
\]
The LP has nonnegative coordinates and fixed pair sums $2M_j$, so $|y_j|\le M_j$ and the kernel has dimension $k$. The squared Euclidean distance in the original coordinates is $2\|y-y'\|^2$. Radii below are always in the original coordinates.

In §§6.1 and 6.3 put
\[
 (a,b)=\begin{cases}(1,2),&d=1,\\ (1/d,1/(d-1)),&d\ge2,\end{cases}
 \qquad r=h^{b-a}=h^{1/L_2}.
\]
The powers $h^a,h^b$ have value degrees at most $d$. They need not have small total degree. For the upper regularity assertions in the examples we use $|t^\gamma-u^\gamma|\le |t-u|^\gamma$ on the nonnegative axis for $0<\gamma\le1$, and Lipschitz continuity of smooth functions on the compact ranges used.

### 6.1. Original LP budget, a forced rate across a mark

Take $T=[-1,1]$, $h=t_+$, $l=(-t)_+$ and $M_j=2$. For $k=2$ use shifts $(u,v)$, for $k=3$ use $(u,v,w)$. Write $y$ for the shifts and $y_k$ for the last shift. Use centres $\Phi_M(-2,\pm2)$ or $\Phi_M(-2,0,\pm2)$ respectively and radius $4$ for both. The simultaneous ball condition is
\[
                        \|y\|^2+4u+4|y_k|\le0 .                    \tag{19}
\]
The first three physical cost entries are $h^a,l,h^b$, all remaining ones zero. We have $V=0$ by allocating to zero-cost members of the pairs. Set $s=2h^a+2l$. For $t<0$ the budget requires $u\ge0$, so (19) forces $y=0$. Continuity fixes this same value at zero even though the budget there is vacuous. For $t>0$ the budget is
\[
                            u+r(2+v)\le0 .
\]
In particular $\|y\|\ge2r/\sqrt{1+r^2}$. The path $y=(-2r,0,\ldots,0)$, taken as zero for $t\le0$, meets the entire box, budget and balls since $4r^2-8r\le0$. This proves exact optimal exponent $1/L_2$ on the whole interval, including the claimed denominator for $d\ge4$.

In kernel dimension three either ball alone admits the constant $(0,-2,\pm2)$ with the matching sign. Its squared distance to the corresponding centre in physical coordinates is $16$. On $[0,1]$ alone the full intersection in both dimensions admits the constant $(-2,0,\ldots,0)$. Prescribing zero shifts at the left endpoint of that shorter interval forces the displayed lower bound again. Hence for $d\ge2$ the loss on the shorter interval is only a prescription effect. On $[-1,1]$ the loss holds for every continuous choice.

### 6.2. Constrained reference value, opening at a tangency

Let $0\le t\le4^{-d}$, $\zeta=t^{1/d}$ and use
\[
 \begin{gathered}
 A=(1,2,2),\quad Ax=15,\quad x\ge0,\qquad p=(3,3,3),\\
 e=(2,-2,1)/3,\qquad f=(2,1,-2)/3,\qquad c=(1,1,0)=A^\top/3+f .
 \end{gathered}
\]
Here $e,f$ are orthonormal in the kernel. On $x=p+ue+vf$ the cost is $6+v$, and $V=0$ at $(0,0,15/2)$. The centres are $p\pm e+\zeta f$ and both radii are $1+\zeta$. In this plane the intersection is given by
\[
        u^2+(v-\zeta)^2+2|u|\le2\zeta+\zeta^2,\qquad
        W=6+\zeta-\sqrt{2\zeta+\zeta^2}.                            \tag{20}
\]
Indeed the unique lower tip has $u=0$, $v=\zeta-\sqrt{2\zeta+\zeta^2}$ and positive physical coordinates. At zero the intersection is $\{p\}$. For either separate ball the constant $p\pm e-f$ with matching sign is a minimizer of cost $5$.

With $W+s$ and $s=0$ the tip is forced. Even with $s=\zeta$, any solution has
\[
                 v\le 2\zeta-\sqrt{2\zeta+\zeta^2}.
\]
Its displacement from $p$ is at least $\sqrt{2\zeta+\zeta^2}-2\zeta$, which is bounded below by a positive constant times $\sqrt\zeta$ for all sufficiently small $t>0$. The tip path is $1/(2d)$-Hölder since the expression under the square root is Lipschitz in $\zeta$. The same statements hold in kernel dimension three upon adjoining a free nonnegative fourth coordinate, centred at $2$ in both balls with zero cost. Its squared deviation adds to the left side of (20). With $V+s$ and constant $s=6$, the constant $p$ works, with fourth coordinate $2$ if present. This contrasts the two definitions of the price while keeping the geometry and objective fixed. The square root is forced in the free problem with the constrained price, even with a positive allowance for every $t>0$ in the second choice of $s$.

### 6.3. Constrained reference value, a moving direction

Take $0\le h=t\le2^{-L_2}$, so $r\le1/2$. In kernel dimension three let $M=(5/4,1/2,2)$, with centres $\Phi_M(0,0,\pm1)$ and radius $2$. The cost is $(h^a,0,h^b,0,0,0)$ and $V=0$. The simultaneous condition and the constrained optimizer for $h>0$ are
\[
 \begin{aligned}
 &u^2+v^2+w^2+2|w|\le1,\\
 &y_*=\frac{(-1,-r,0)}{\sqrt{1+r^2}},\qquad
 W=h^a(5/4+r/2-\sqrt{1+r^2}).
 \end{aligned}                                                       \tag{21}
\]
The optimizer lies in the shift box. Cauchy–Schwarz on the unit ball gives the value and uniqueness. Both spheres are active. Each ball alone admits a constant zero-cost choice $(-5/4,-1/2,\pm1)$ in shifts, since its squared physical distance is $29/8<4$.

At $h=0$ the objective vanishes, but continuity for $s=0$ forces the limit $(-1,0,0)$. The magnitude of the second shift is at least $r/2$, and the formula is Lipschitz in $r$. For $s=h^4$ the same best exponent holds. Indeed for any allowed shift $y$,
\[
               \|y-y_*\|^2\le
               \frac{2s}{h^a\sqrt{1+r^2}}
\]
by $\|y\|\le1$ and the objective excess. This is $o(r^2)$ since $4>a+2(b-a)$. Thus the endpoint is still forced and the lower bound on motion persists.

For kernel dimension two an unbounded linear fibre suffices. In three physical coordinates take $x_3=1$, $x\ge0$, cost $(h^a,h^b,0)$, centres $(4,4,1),(4,13/4,1)$ and radii $1,5/4$. For $h>0$ the first disk alone has minimizer $(4+u,4+v,1)$ with $(u,v)=(-1,-r)/\sqrt{1+r^2}$. Its squared distance to the second centre is $25/16+3v/2\le25/16$, with equality in the limit. The minimum is $h^a(4+4r-\sqrt{1+r^2})$. The same unit-disk calculation gives exponent $1/L_2$ for both allowances. This version does not require both balls to be active throughout the open interval.

For $d=1,2$ the contact in §6.2 forces the smaller exponent, for $d=3$ the two effects tie, and for $d\ge4$ (21) forces the smaller one. These are free examples in the two stated dimensions. The mechanisms are distinct even though both can be expressed through (6).

## 7. A third input index

### 7.1. The full three-index denominator with the original LP and two balls

Take $0\le t\le1$, $h=t$. Let $\lambda,\mu,\nu$ be positive rational powers with reduced denominators at most $d$ and
\[
                0<\lambda-\mu<\nu/2,\qquad
                \gamma=\mu+\nu-\lambda .
\]
Use the original LP with five nonnegative coordinates
\[
               x=(u,4-u,v,5+w,5-w).
\]
Thus there are two fixed pair sums and kernel dimension three. Put $m_h=h^\nu$, use centres $(0,4,7+m_h,5\pm4,5\mp4)$ and radii $9$. The cost is $(0,h^\lambda,h^\mu,0,0)$, $V=0$ and $s=4h^\lambda$. At positive times the full conditions in addition to nonnegativity are
\[
   2u^2+(v-7-m_h)^2+2w^2+16|w|\le49,\qquad
                            v\le h^{\lambda-\mu}u.                 \tag{22}
\]
The first gives $v\ge m_h$. Hence $u\ge h^\gamma$. Conversely, by expanding the first inequality,
\[
   2u^2+2w^2+16|w|\le14(v-m_h)\le14h^{\lambda-\mu}u.
\]
In particular $u\le7h^{\lambda-\mu}$, and $u,v,w$ all tend to zero. This forces the limiting value even without a prescription. The path
\[
                      u=2h^\gamma,\quad v=2m_h,\quad w=0
\]
is admissible on the full closed interval. The budget is met with equality, and the excess over $49$ in (22) is $8h^{2\gamma}+m_h^2-14m_h\le-5m_h$, since $2\gamma>\nu$. Thus for $\gamma<1$ the exact best exponent is $\gamma$. Each ball alone admits the constant $(u,v,w)=(1,0,\pm4)$ with matching sign, since its squared physical distance is at most $66$. All entries of the data meet the degree convention even with the additive constants in the centres.

For $d=5$ the powers $(2/5,1/4,1/3)$ give $\gamma=11/60$. This exceeds $1/20$ and lies strictly between $1/10$ and $1/5$, where the two-index denominator estimate no longer applies. For **every** $d\ge5$ choose $(\lambda,\mu,\nu)=(1/i,1/j,1/k)$ from the following list.

| Case | $(i,j,k)$ | $L_3$ |
|---|---|---|
| $d$ odd | $(d-2,d-1,d)$ | $d(d-1)(d-2)$ |
| $d$ even, $3\nmid d$ | $(d-3,d-1,d)$ | $d(d-1)(d-3)$ |
| $6\mid d$ | $(d-3,d-2,d-1)$ | $(d-1)(d-2)(d-3)$ |

In the adjacent triples $k\ge5$ and $(k-2)(k-1)>2k$. In the middle row $d\ge8$ and $(d-3)(d-1)>4d$. These give the strict inequality in the hypothesis on the powers. Also $\gamma<1/d$, immediately when $k=d$ and because $1/((d-3)(d-2))>1/(d(d-1))$ in the last row. The three indices are pairwise coprime. Reducing $ik+ij-jk$ modulo each of $i,j,k$ gives a unit there, so the denominator of $\gamma$ is $ijk$.

To see maximality, the odd case achieves the largest product of three distinct indices. For even $d\ge6$ a triple of distinct indices sharing a factor in some pair has lcm at most $d(d-1)(d-2)/2\le(d-1)(d-2)(d-3)$. Repeated indices give at most $L_2$. The top three indices share a factor in the even case, and the next largest possible product is $d(d-1)(d-3)$. This settles the middle row. When $6\mid d$, a pairwise coprime triple containing $d$ has its other two indices at most $d-1,d-5$ in decreasing order, with product after including $d$ strictly below $(d-1)(d-2)(d-3)$. Omitting $d$ gives the last row. For $d\le4$, $L_3=L_2$ by inspection.

Thus the extreme denominator below $1/d$ is realized by an actual ball intersection. The lower estimate $u\ge h^\gamma$ comes from the shift of a spherical boundary combined with a ratio of two cost coefficients. It does not contradict the better two-index count below $1/(2d)$, since $\gamma>\nu/2\ge1/(2d)$.

### 7.2. What changes if a linear cut is outside the price

Choose a triple $i,j,k$ attaining $D=L_3$, pairwise coprime as above or $(d,\max(1,d-1),1)$ for $d\le4$. We can choose positive exponents
\[
  \lambda\in \tfrac1i\mathbb Z,\quad \mu\in\tfrac1j\mathbb Z,\quad
  \nu\in\tfrac1k\mathbb Z,\qquad
  2\le\mu,\nu<3,\qquad \mu+\nu-\lambda=1/D .
\]
Indeed $D=ijk$, and the integer coefficients $ik,ij,jk$ have gcd one. Solve the integer identity by Bézout, shift $\mu,\nu$ by integers into the indicated ranges and adjust $\lambda$ accordingly.

Take $T=[-1,3^{-D}]$, $h=t_+$, $l=(-t)_+$, $r=h^{1/D}$ and $m_h=h^\nu$. Use three pair sums of four, written as
\[
                    x(u,v,w)=(2+u,2-u,v,4-v,2+w,2-w).
\]
Add the fixed-normal inequality $v\ge m_h$ in $Q$ only. Use cost $(h^\lambda,0,h^\mu,0,0,l)$, so $V=0$, and $s=2h^\lambda+2l$. The two balls have centres $x(\pm1,0,-1)$ and radius $2$. Together they require
\[
                     u^2+v^2+w^2+2w+2|u|\le0.                      \tag{23}
\]
On the negative side the ceiling forces $w\ge0$, hence zero shifts by (23). On the positive side
\[
                   -u\ge h^{\mu-\lambda}v\ge r .
\]
The path $(-r,m_h,-2r)$ works throughout the interval. It meets the new row and the budget with equality, and the left side of (23) is $5r^2+m_h^2-2r\le6r^2-2r\le0$ since $r\le1/3$. This proves sharpness of $1/L_3$ in the third row of Theorem 1.

Without the balls, $(-1,m_h,0)$ is Lipschitz and feasible. Without the extra row the constant zero shifts work. If the row is included in the price, the constrained linear minimum on the right increases to $h^\mu m_h$ and the former lower bound on $-u$ disappears. In particular, treating an external cut as part of the baseline can change the question.

## 8. Cross-checks and scope

### 8.1. Alternative calculations

A normal-vector check gives the tips independently of the reductions to a planar lens and a shift disk. In (20) the sum of the two displacements from the centres to the tip is $-2\sqrt{2\zeta+\zeta^2}\,f$. In (21) the physical cost projected onto the equality kernel equals
\[
             -\frac{h^a\sqrt{1+r^2}}4
                 \big((x_*-z_+)+(x_*-z_-)\big)
\]
with $x_*=\Phi_M(y_*)$. For a boundary point of a Euclidean ball and any other point in it, the scalar product of the outward displacement with the step is at most minus half the squared step. In both examples the negative projected cost is a positive combination of these displacements at positive times, giving strict optimality. At zero use the singleton in (20) and the objective tie in (21) separately.

For (22), with $w=0$ and $2u^2\le49$, the smallest permitted $v$ from the spheres is
\[
          m_h+\frac{2u^2}{7+\sqrt{49-2u^2}} .
\]
At $u=2h^\gamma$ the correction to $m_h$ is $O(h^{2\gamma})=o(m_h)$. This independently checks the direction of the strict scale inequality. A reversal can destroy feasibility. If $\lambda-\mu>\nu/2$, the lower and upper bounds on $u$ already contradict one another for small $h$. At equality one can use the same path, since $h^{2\gamma}=m_h$ still gives the required sign. The three-index examples above use the strict regime.

### 8.2. Exact arithmetic checks

I expanded the physical squared distances in (19)–(23) for both signs and checked the identities coefficient by coefficient over the rationals. I also checked the exact tangent remainder in (8), the outer expansion (17), and the identity $(1+r^2)(u^2+v^2)-(u+rv)^2=(v-ru)^2$ used in the lower bound of §6.1. I then recomputed the examples in their original nonnegative coordinates using rational arithmetic. These are self-checks of separate formulas and boundary values. The proofs above cover the continuous parameter ranges.

- Enumerating unordered pairs and triples with repetition for $1\le d\le40$ gave $11{,}480$ pairs and $123{,}410$ triples. The maxima agreed with $L_2,L_3$. For $5\le d\le40$ the proposed three-index powers gave $\nu/2<\gamma<1/d$ with the full denominator.
- For §6.1 I used $1\le d\le8$, $r=0,1/16,1/4,1/2,3/4,1$, times of magnitude $r^{L_2}$ and both dimensions, giving 96 cases. The pair sums, costs on both sides and squared distances agreed, including the one-ball witnesses in dimension three.
- For §6.2 I used zero and $\zeta=2/(j^2-1)$ for integers $3\le j\le66$. Then the square root is $2j/(j^2-1)$. All 65 cases gave the two sphere equalities and the normal sum, as well as the single-ball costs and the feasibility of $p$ under the stated original LP ceiling.
- For §6.3 I used zero and $r=2j/(j^2-1)$ for integers $5\le j\le36$. The normalizing factor is $(j^2+1)/(j^2-1)$. For $1\le d\le8$ this gives 264 checks in each dimension, including the distinct second-ball inequalities and the projected cost identity in dimension three.
- For §7.1 I used the triple family for $5\le d\le12$ and the additional $11/60$ example. With $h=y^{L_3}$ and $y=0,1/10,1/3,1/2,4/5,1$ all 54 cases gave the budget equality and both sphere bounds. For §7.2 I solved the integer relation by residues for $1\le d\le12$ and tested $r=0,1/16,1/8,1/4,1/3$ in 60 cases, including the upper endpoint.

### 8.3. Relation to the two earlier notes

[M] §§2–5 supply the simultaneous repair, the one-root construction for polynomial data, the approach test and the lifted two-time method. Its §6 studies the non-singleton side for polynomial data. Its §8.1 is the source of the plane and the lens in §6.2 here. The translated lens illustrates the contact exponent, which is also predictable by changing time in the polynomial example. The sharp bounds for independently varying generators require more than such a change of time.

[H] §§3–6 supply the scalar expansion and initial-order counts, the linear selection framework and three-index examples for linear cuts. With one common degree limit its sharp general linear bound is $1/L_3$. The extra-cut guarantee here has the same numerical value. In the absence of an external linear cut the comparison (10) and the curvature term in (12) give the stronger $1/L_2$ guarantee for the original LP price. In the full-denominator examples of §7.1, three indices are necessary to account for the reduced denominator of the individual best exponent. With the constrained price the normalized direction estimate and the midpoint comparison prevent multiplication of the angular denominator by the contact factor two in the worst rate. The conclusions concern the existence of a regular selection. They give no such sharp guarantee for the Hausdorff motion of the entire set or for an arbitrary optimizer rule.

Only a finite family of balls with a common Euclidean quadratic part is treated. We do not address differently shaped ellipsoids, moving equality matrices, several time parameters or sharp constants in Hölder estimates. No external literature comparison or claim of priority is made.

### Versions used

- [M] [*Lipschitz corrections in intersections of Euclidean balls*](03-lipschitz-corrections-in-intersections-of-euclidean-balls.md). SHA-256 8394673e7bf3681f9e1802c758086f1d3e74abfc639886171a58d02839b44091.
- [H] [*Sharp Hölder exponents for continuous LP corrections*](03-sharp-holder-exponents-for-continuous-lp-corrections.md). SHA-256 ffb27832badae566b0b8ab0a01758cef0fd9131c677a08889c294a8f7b53acf5.
